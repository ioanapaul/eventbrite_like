class UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :correct_user, only: [:show]

  def show
    @user = current_user
    @events = @user.administered_events
  end

  private

  def correct_user
    unless params[:id].to_i == current_user.id
      redirect_to root_path, alert: "Accès non autorisé."
    end
  end
end

