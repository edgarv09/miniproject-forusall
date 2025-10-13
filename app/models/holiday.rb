class Holiday < ApplicationRecord
  validates :date, presence: true, uniqueness: { scope: [ :country_code, :region ] }
  validates :name, presence: true
  validates :country_code, presence: true

  scope :for_country, ->(country) { where(country_code: country) }
  scope :for_region, ->(region) { where(region: region) }
  scope :in_year, ->(year) { where("EXTRACT(year FROM date) = ?", year) }
  scope :between_dates, ->(start_date, end_date) { where(date: start_date..end_date) }

  def self.is_holiday?(date, country_code = "CO", region = nil)
    scope = where(date: date, country_code: country_code)
    scope = scope.where(region: region) if region
    scope.exists?
  end

  def self.business_days_between(start_date, end_date, country_code = "CO", region = nil)
    total_days = (end_date - start_date + 1).to_i
    holidays = between_dates(start_date, end_date).for_country(country_code)
    holidays = holidays.for_region(region) if region

    weekend_days = (start_date..end_date).count { |d| d.saturday? || d.sunday? }
    holiday_days = holidays.count

    total_days - weekend_days - holiday_days
  end
end
