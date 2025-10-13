class HomeController < ApplicationController
  before_action :authenticate_user!

  def index
    @user = current_user
    @recent_requests = current_user.time_off_requests.limit(5) if current_user.respond_to?(:time_off_requests)
  end
end
