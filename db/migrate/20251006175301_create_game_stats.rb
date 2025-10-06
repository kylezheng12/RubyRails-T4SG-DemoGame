class CreateGameStats < ActiveRecord::Migration[8.0]
  def change
    create_table :game_stats do |t|
      t.integer :total_points
      t.integer :level
      t.integer :tasks_completed
      t.integer :streak

      t.timestamps
    end
  end
end
