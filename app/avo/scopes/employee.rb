class Avo::Scopes::Employee < Avo::Advanced::Scopes::BaseScope
  self.name = "Employee"
  # self.description = "Employee description."
  self.scope = -> { query.all }
  self.visible = -> { true }
end
