class DashboardController < ApplicationController
  before_action :authenticate_user!

  def index
    @favorite_teams = current_user.teams
    @upcoming_fixtures = []
    @api_error = false

    @favorite_teams.each do |team|
      begin
        fixtures = FootballApiService.get_fixtures(team.team_api_id)
        @upcoming_fixtures += Array(fixtures)
      rescue FootballApiService::ApiError => e
        Rails.logger.error "API Error: #{e.message}"
        @api_error = true
      rescue => e
        Rails.logger.error "Unexpected Error: #{e.message}"
        @api_error = true
      end
    end

    if @api_error && @favorite_teams.any?
      @upcoming_fixtures = mock_fixtures
    end

    @upcoming_fixtures.compact!
    @upcoming_fixtures.sort_by! { |f| f.dig("fixture", "date") } if @upcoming_fixtures.any?
  end

  def search
    begin
      @teams = FootballApiService.search_teams(params[:query]) if params[:query].present?
      render partial: "search_results", locals: { teams: @teams, api_error: false }
    rescue FootballApiService::ApiError => e
      render partial: "search_results", locals: { teams: [], api_error: true }
    end
  end

  def fixture_details
    begin
      @fixture = mock_fixtures.find { |f| f.dig("fixture", "id").to_s == params[:id].to_s }
      @fixture ||= FootballApiService.get_fixture_details(params[:id])&.first
      
      if @fixture.present?
        render partial: "fixture_modal", locals: { fixture: @fixture }, layout: false
      else
        render partial: "fixture_modal_error", layout: false
      end
    rescue StandardError => e
      Rails.logger.error "Modal Error: #{e.message}"
      render partial: "fixture_modal_error", layout: false
    end
  end

  private

  def mock_fixtures
    [
      {
        "fixture" => { "id" => 9991, "date" => "2023-12-20T21:00:00+00:00", "status" => { "long" => "Partido Finalizado" }, "venue" => { "name" => "Santiago Bernabéu", "city" => "Madrid" }, "referee" => "C. Grande" },
        "league" => { "name" => "La Liga", "logo" => "https://media.api-sports.io/football/leagues/140.png", "round" => "Regular Season - 1" },
        "teams" => { "home" => { "name" => "Real Madrid", "logo" => "https://media.api-sports.io/football/teams/541.png" }, "away" => { "name" => "Barcelona", "logo" => "https://media.api-sports.io/football/teams/529.png" } },
        "goals" => { "home" => 3, "away" => 2 },
        "score" => { "halftime" => { "home" => 1, "away" => 1 } }
      },
      {
        "fixture" => { "id" => 9992, "date" => "2023-12-25T19:00:00+00:00", "status" => { "long" => "Partido Finalizado" }, "venue" => { "name" => "Anfield", "city" => "Liverpool" }, "referee" => "M. Oliver" },
        "league" => { "name" => "Champions League", "logo" => "https://media.api-sports.io/football/leagues/2.png", "round" => "Group Stage" },
        "teams" => { "home" => { "name" => "Liverpool", "logo" => "https://media.api-sports.io/football/teams/40.png" }, "away" => { "name" => "Real Madrid", "logo" => "https://media.api-sports.io/football/teams/541.png" } },
        "goals" => { "home" => 1, "away" => 2 },
        "score" => { "halftime" => { "home" => 0, "away" => 0 } }
      }
    ]
  end
end
