class UserPolicy < ApplicationPolicy
  def index?
    admin? || manager?
  end

  def show?
    admin? || record == user || can_manage?(record)
  end

  def create?
    admin?
  end

  def update?
    admin? || (record == user) || can_manage?(record)
  end

  def destroy?
    admin? && record != user
  end

  class Scope < Scope
    def resolve
      if user.admin?
        scope.all
      elsif user.manager?
        scope.where(
          "id = ? OR manager_id = ? OR department_id = ?",
          user.id,
          user.id,
          user.department_id
        )
      else
        scope.where(id: user.id)
      end
    end
  end
end
