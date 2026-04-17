class AddUniqueIndexToFavoriteTeams < ActiveRecord::Migration[7.2]
  def change
    add_index :favorite_teams, [:user_id, :team_id], unique: true
  end
end
