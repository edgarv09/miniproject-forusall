class Avo::Scopes::Admin < Avo::Advanced::Scopes::BaseScope
  self.name = "Admin"
  # self.description = "Admin description."
  self.scope = -> { query.all }
  self.visible = -> { true }
end
