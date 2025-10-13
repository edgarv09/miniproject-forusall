class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Make Devise controller helpers available in all controllers
  # (provides authenticate_user!, current_user, etc.).
  include Devise::Controllers::Helpers
end
