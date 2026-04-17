class FavoriteTeamsController < ApplicationController
  before_action :authenticate_user!

  def create
    @team = Team.find_or_create_by(team_api_id: params[:team_api_id]) do |t|
      t.name = params[:name]
      t.logo = params[:logo] || params[:logo_url]
      t.country = params[:country]
    end

    @favorite = current_user.favorite_teams.build(team: @team)

    if @favorite.save
      redirect_to root_path, notice: 'Equipo añadido a favoritos.'
    else
      redirect_to root_path, alert: @favorite.errors.full_messages.to_sentence
    end
  end

  def destroy
    @team = Team.find_by(id: params[:id]) || Team.find_by(team_api_id: params[:id])
    current_user.favorite_teams.find_by(team: @team)&.destroy
    redirect_to root_path, notice: 'Equipo eliminado de favoritos.'
  end
end
