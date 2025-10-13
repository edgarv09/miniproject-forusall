class Avo::Resources::TimeOffRequest < Avo::BaseResource
  # self.includes = []
  # self.attachments = []
  # self.search = {
  #   query: -> { query.ransack(id_eq: q, m: "or").result(distinct: false) }
  # }
  
  def fields
    field :id, as: :id
    field :user_id, as: :number
    field :time_off_type_id, as: :number
    field :status, as: :select, enum: ::TimeOffRequest.statuses
    field :start_date, as: :date
    field :end_date, as: :date
    field :days, as: :number
    field :reason, as: :textarea
    field :manager_id, as: :number
    field :approved_at, as: :date_time
    field :denied_at, as: :date_time
    field :decision_comment, as: :textarea
    field :policy_snapshot, as: :code
    field :date_span, as: :text
    field :user, as: :belongs_to
    field :time_off_type, as: :belongs_to
    field :manager, as: :belongs_to
    field :approvals, as: :has_many
    field :notifications, as: :has_many
  end
end
