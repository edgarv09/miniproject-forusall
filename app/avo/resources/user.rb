class Avo::Resources::User < Avo::BaseResource
  self.title = :name
  # self.presenter = Avo::UserPresenter
  #
  def fields
    case view.to_sym
    when :index
      index_fields
    when :new, :edit
      index_fields
    when :show
      detail_fields
    end
  end

  def new_fields
    field :id, as: :id
    field :name, as: :text
    field :email, as: :text
    field :role, as: :select, enum: ::User.roles
    field :department, as: :belongs_to
    field :manager, as: :belongs_to
    field :active, as: :boolean
    field :hired_on, as: :date
    field :time_zone, as: :select, enum: ActiveSupport::TimeZone.all.map {
                                          |tz| [ "#{tz.name} (#{tz.formatted_offset})", tz.tzinfo.name ]
                                        },
    help:  "Used to calculate holidays and notifications in the user’s local time."
  end

  def index_fields
    field :id, as: :id
    field :name, as: :text
    field :email, as: :text
    field :role, as: :badge
    field :department, as: :belongs_to
    field :manager, as: :belongs_to
    field :active, as: :boolean
    field :hired_on, as: :date
  end

  def detail_fields
    panel "Account Information" do
      field :email, as: :text
      field :name, as: :text
      field :role, as: (view == :show ? :badge : :select), enum: ::User.roles
      field :active, as: :boolean
    end

    panel "Organization" do
      field :department, as: :belongs_to
      field :manager, as: :belongs_to, options: -> { User.by_role(:manager) }
      field :hired_on, as: :date
      field :time_zone, as: (view == :show ? :text : :select), enum: (view == :show ? nil : ActiveSupport::TimeZone.all.map { |tz| [ "#{tz.name} (#{tz.formatted_offset})", tz.tzinfo.name ] }), help: (view == :show ? nil : "Used to calculate holidays and notifications in the user’s local time.")
    end

    panel "Relations" do
      field :time_off_requests, as: :has_many
      field :leave_balances, as: :has_many
      field :approvals, as: :has_many
    end
  end
end
