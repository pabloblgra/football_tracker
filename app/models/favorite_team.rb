class FavoriteTeam < ApplicationRecord
  belongs_to :user
  belongs_to :team

  validate :user_team_limit, on: :create
  validates :user_id, uniqueness: { scope: :team_id, message: "ya está en tus favoritos" }

  before_create :set_selection_date

  private

  def user_team_limit
    if user.favorite_teams.count >= 5
      errors.add(:base, "No puedes tener más de 5 equipos favoritos.")
    end
  end

  def set_selection_date
    self.selection_date ||= Time.current
  end
end
