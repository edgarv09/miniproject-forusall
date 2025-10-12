# ⚙️ Domain Services

This document describes the main domain services that support business logic in the Mini Project (Rails Full + HTML).
Each service encapsulates specific responsibilities related to core processes — improving testability, maintainability, and scalability.

---

## 🧮 WorkingDaysCalculator

**Purpose:**
Calculates the total number of *business days* between two dates, excluding weekends and public holidays, based on the country (and optionally region) of the user.

**Responsibilities:**

- Count working days between `start_date` and `end_date`.
- Exclude weekends (Saturday, Sunday) and imported holidays.
- Provide an extensible base for future integrations with custom work calendars.

**Signature Example:**

```ruby
WorkingDaysCalculator.business_days_between(start_date, end_date, country: "CO", region: nil)
```

**Implementation Sketch:**

```ruby
class WorkingDaysCalculator
  def self.business_days_between(start_date, end_date, country: "CO", region: nil)
    holidays = Holiday.for_country(country)
                      .yield_self { |scope| region ? scope.for_region(region) : scope }
                      .where(date: start_date..end_date)
                      .pluck(:date)

    (start_date..end_date).count do |date|
      !date.saturday? && !date.sunday? && !holidays.include?(date)
    end
  end
end
```

**Dependencies:**

- `Holiday` model
- ActiveRecord for queries

**Used By:**

- `TimeOffRequest` model (callback `before_save :calculate_days`)
- Reports or analytics related to attendance or absences.

---

## 🌐 HolidayImporter

**Purpose:**
Automates the import and synchronization of public holidays from the **Nager.Date API** with a **fallback** to the local Ruby gem `holidays`.
Ensures up-to-date and accurate holiday data for business-day calculations.

**Responsibilities:**

- Fetch holiday data by year and country from the Nager.Date API.
- Use the `holidays` gem as fallback when the API is unavailable or fails.
- Insert or update `Holiday` records with appropriate metadata (`source`, `year`, `imported_at`).
- Prevent duplicate records (unique `date + country_code` pairs).

**Implementation Sketch:**

```ruby
require "net/http"
require "json"
require "holidays"

class HolidayImporter
  API_URL = "https://date.nager.at/api/v3/PublicHolidays"

  def self.import(year: Date.today.year, country: "CO")
    holidays = fetch_from_api(year, country) || fetch_from_gem(year, country)
    save_holidays(holidays, year, country)
  end

  def self.fetch_from_api(year, country)
    uri = URI("#{API_URL}/#{year}/#{country}")
    response = Net::HTTP.get_response(uri)
    return nil unless response.is_a?(Net::HTTPSuccess)

    JSON.parse(response.body).map do |holiday|
      { date: Date.parse(holiday["date"]), name: holiday["localName"], source: "nager_api" }
    end
  rescue StandardError => e
    Rails.logger.warn("Nager API failed: #{e.message}")
    nil
  end

  def self.fetch_from_gem(year, country)
    Rails.logger.info("Using holidays gem fallback for #{country} #{year}")
    Holidays.between(Date.new(year, 1, 1), Date.new(year, 12, 31), country.downcase.to_sym)
            .map { |h| { date: h[:date], name: h[:name], source: "local_gem" } }
  end

  def self.save_holidays(list, year, country)
    list.each do |h|
      Holiday.find_or_create_by!(date: h[:date], country_code: country) do |record|
        record.name = h[:name]
        record.source = h[:source]
        record.imported_at = Time.current
        record.year = year
      end
    end
  end
end
```

**Dependencies:**

- External API: [Nager.Date](https://date.nager.at/api/v3/PublicHolidays)
- Ruby Gem: [`holidays`](https://github.com/holidays/holidays)
- `Holiday` model
- `Rails.logger` for observability

**Used By:**

- `HolidayImportJob` (Sidekiq/ActiveJob)
- Admin dashboard actions (`Import Holidays`)
- Scheduled jobs (`whenever`, `sidekiq-cron`).

---

## 🧱 Summary

| Service | Purpose | Dependencies |
|----------|----------|---------------|
| `WorkingDaysCalculator` | Computes business days excluding weekends and holidays | `Holiday` |
| `HolidayImporter` | Imports and syncs holiday data from API or local gem | `Nager.Date`, `holidays`, `Holiday` |
