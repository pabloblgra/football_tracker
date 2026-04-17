class Team < ApplicationRecord
  has_many :favorite_teams, dependent: :destroy
  has_many :users, through: :favorite_teams

  validates :team_api_id, presence: true, uniqueness: true
  validates :name, presence: true
end
