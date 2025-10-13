class Avo::Resources::User < Avo::BaseResource
  # self.includes = []
  # self.attachments = []
  # self.search = {
  #   query: -> { query.ransack(id_eq: q, m: "or").result(distinct: false) }
  # }

  def fields
    field :id, as: :id
    field :email, as: :text
    field :name, as: :text
    field :role, as: :select, enum: ::User.roles
    field :department_id, as: :select, options: -> { Department.all.pluck(:name, :id) }
    field :manager_id, as: :select, options: -> { User.by_role(:manager).pluck(:name, :id) }
    field :hired_on, as: :date
    field :active, as: :boolean
    field :time_zone, as: :select, enum: ActiveSupport::TimeZone.all.map { |tz|
                                          [ "#{tz.name} (#{tz.formatted_offset})", tz.tzinfo.name ]
                                        }, help: "Used to calculate holidays and notifications in the user’s local time."
    field :roles, as: :has_and_belongs_to_many
    field :department, as: :belongs_to
    field :manager, as: :belongs_to
    field :direct_reports, as: :has_many
    field :time_off_requests, as: :has_many
    field :leave_balances, as: :has_many
    field :approvals, as: :has_many
    field :audit_logs, as: :has_many
  end
end
