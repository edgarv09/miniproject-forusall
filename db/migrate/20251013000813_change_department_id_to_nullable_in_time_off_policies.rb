class ChangeDepartmentIdToNullableInTimeOffPolicies < ActiveRecord::Migration[8.0]
  def change
    change_column_null :time_off_policies, :department_id, true
  end
end
