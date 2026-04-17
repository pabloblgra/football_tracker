require 'json'

class FootballApiService
  BASE_URL = "https://v3.football.api-sports.io"
  API_KEY = "6eb9c90408301a0b2d575dd682573644"

  class ApiError < StandardError; end

  def self.search_teams(query)
    Rails.cache.fetch("teams_search_#{query.parameterize}", expires_in: 12.hours) do
      response = faraday_client.get("/teams", { search: query })
      handle_response(response)
    end
  rescue ApiError, Faraday::Error => e
    Rails.logger.error "API Search Error: #{e.message}"
    []
  end

  def self.get_fixtures(team_api_id)
    Rails.cache.fetch("fixtures_team_#{team_api_id}_2023", expires_in: 12.hours) do
      begin
        response = faraday_client.get("/fixtures", { team: team_api_id, season: 2023 })
        fixtures = handle_response(response)
        fixtures.is_a?(Array) ? fixtures.first(10) : []
      rescue ApiError => e
        Rails.logger.error "FootballApiService get_fixtures error: #{e.message}"
        []
      end
    end
  rescue => e
    Rails.logger.error "FootballApiService Cache fetch error: #{e.message}"
    []
  end

  def self.get_fixture_details(fixture_id)
    Rails.cache.fetch("fixture_details_#{fixture_id}", expires_in: 12.hours) do
      response = faraday_client.get("/fixtures", { id: fixture_id })
      handle_response(response)
    end
  rescue ApiError
    []
  end

  private

  def self.faraday_client
    Faraday.new(url: BASE_URL) do |conn|
      conn.headers["x-rapidapi-key"] = API_KEY
      conn.headers["x-rapidapi-host"] = "v3.football.api-sports.io"
      conn.options.timeout = 5
      conn.options.open_timeout = 2
    end
  end

  def self.handle_response(response)
    data = JSON.parse(response.body)
    
    if data["errors"].present? && data["errors"].any?
      error_msg = data["errors"].is_a?(Hash) ? data["errors"].values.join(", ") : data["errors"].to_s
      raise ApiError, error_msg
    end

    data["response"] || []
  rescue Faraday::Error => e
    raise ApiError, "Connection error: #{e.message}"
  end
end
