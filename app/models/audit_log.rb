class AuditLog < ApplicationRecord
  belongs_to :actor, class_name: "User", optional: true

  validates :entity_type, :action, presence: true
  validates :entity_id, presence: true, if: -> { entity_type.present? }

  scope :recent, -> { order(created_at: :desc) }
  scope :by_actor, ->(actor) { where(actor: actor) }
  scope :by_entity, ->(type, id) { where(entity_type: type, entity_id: id) }
  scope :by_action, ->(action) { where(action: action) }

  def self.log!(actor, entity, action, metadata = {})
    create!(
      actor: actor,
      entity_type: entity.class.name,
      entity_id: entity.id,
      action: action,
      metadata: metadata
    )
  end

  def entity
    return nil unless entity_type && entity_id

    entity_type.constantize.find_by(id: entity_id)
  rescue NameError
    nil
  end
end
