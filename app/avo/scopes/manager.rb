class Avo::Scopes::Manager < Avo::Advanced::Scopes::BaseScope
  self.name = "Manager"
  # self.description = "Manager description."
  self.scope = -> { query.all }
  self.visible = -> { true }
end
