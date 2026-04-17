require 'rails_helper'

RSpec.describe FavoriteTeam, type: :model do
  let(:user) { User.create!(name: "Test User", email: "test@example.com", password: "password") }
  
  def create_team(id)
    Team.create!(team_api_id: id, name: "Team #{id}")
  end

  it "allows a user to have up to 5 favorite teams" do
    5.times do |i|
      team = create_team(i)
      expect(FavoriteTeam.new(user: user, team: team)).to be_valid
      FavoriteTeam.create!(user: user, team: team)
    end
    expect(user.favorite_teams.count).to eq(5)
  end

  it "does not allow a user to have more than 5 favorite teams" do
    5.times do |i|
      FavoriteTeam.create!(user: user, team: create_team(i))
    end
    
    extra_team = create_team(100)
    favorite = FavoriteTeam.new(user: user, team: extra_team)
    
    expect(favorite).not_to be_valid
    expect(favorite.errors[:base]).to include("You can only have up to 5 favorite teams.")
  end

  it "prevents adding the same team twice to favorites" do
    team = create_team(1)
    FavoriteTeam.create!(user: user, team: team)
    
    duplicate = FavoriteTeam.new(user: user, team: team)
    expect(duplicate).not_to be_valid
    expect(duplicate.errors[:user_id]).to include("already in favorites")
  end
end
