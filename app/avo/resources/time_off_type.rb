class Avo::Resources::TimeOffType < Avo::BaseResource
  # self.includes = []
  # self.attachments = []
  # self.search = {
  #   query: -> { query.ransack(id_eq: q, m: "or").result(distinct: false) }
  # }
  
  def fields
    field :id, as: :id
    field :key, as: :text
    field :name, as: :text
    field :paid, as: :boolean
    field :requires_approval, as: :boolean
    field :time_off_requests, as: :has_many
    field :leave_balances, as: :has_many
    field :time_off_policies, as: :has_many
  end
end
