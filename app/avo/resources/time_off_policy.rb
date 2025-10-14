class Avo::Resources::TimeOffPolicy < Avo::BaseResource
  # self.includes = []
  # self.attachments = []
  # self.search = {
  #   query: -> { query.ransack(id_eq: q, m: "or").result(distinct: false) }
  # }
  
  def fields
    field :id, as: :id
    field :time_off_type_id, as: :number
    field :department_id, as: :number
    field :yearly_allowance_days, as: :number
    field :accrual_period, as: :select, enum: ::TimeOffPolicy.accrual_periods
    field :accrual_rate_per_period, as: :number
    field :allow_negative_balance, as: :boolean
    field :effective_from, as: :date
    field :effective_to, as: :date
    field :time_off_type, as: :belongs_to
    field :department, as: :belongs_to
  end
end
