class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Rolify configuration
  rolify

  # Associations
  belongs_to :department, optional: true
  belongs_to :manager, class_name: "User", optional: true
  has_many :direct_reports, class_name: "User", foreign_key: :manager_id, dependent: :nullify
  has_many :time_off_requests, dependent: :destroy
  has_many :leave_balances, dependent: :destroy
  has_many :approvals, foreign_key: :actor_id, dependent: :nullify
  has_many :audit_logs, foreign_key: :actor_id, dependent: :nullify

  # Enums
  enum :role, { employee: "employee", manager: "manager", admin: "admin" }

  # Validations
  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
  validates :role, presence: true
  validates :active, inclusion: { in: [ true, false ] }
  validates :time_zone, presence: true

  # Callbacks
  before_validation :set_defaults, on: :create
  before_validation :set_default_password, on: :create
  after_create :send_generated_password_email, if: -> { @generated_password.present? }
  before_destroy :ensure_no_time_off_requests

  # Scopes
  scope :active, -> { where(active: true) }
  scope :by_role, ->(role) { where(role: role) }

  # Methods
  def admin?
    role == "admin"
  end

  def manager?
    role == "manager"
  end

  def employee?
    role == "employee"
  end

  def can_manage?(other_user)
    return true if admin?
    return true if manager? && direct_reports.include?(other_user)
    false
  end

  private

  def set_defaults
    self.role ||= "employee"
    self.active = true if active.nil?
    self.time_zone ||= "America/Bogota"
  end

  def set_default_password
    if self.encrypted_password.blank? && self.password.blank?
      @generated_password = Devise.friendly_token.first(12)
      self.password = @generated_password
      self.password_confirmation = @generated_password
    end
  end

  def send_generated_password_email
    UserMailer.send_generated_password(self, @generated_password).deliver_later
  end

  def ensure_no_time_off_requests
    if time_off_requests.exists?
      errors.add(:base, "Cannot delete user with time-off requests")
      throw(:abort)
    end
  end
end
