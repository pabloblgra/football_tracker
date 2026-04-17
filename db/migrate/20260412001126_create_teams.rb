class CreateTeams < ActiveRecord::Migration[7.2]
  def change
    create_table :teams do |t|
      t.integer :team_api_id
      t.string :name
      t.string :logo
      t.string :country

      t.timestamps
    end
  end
end
