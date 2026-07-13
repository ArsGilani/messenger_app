class CreateFriends < ActiveRecord::Migration[8.1]
  def change
    create_table :friends do |t|
      t.references :user, null: false, foreign_key: true
      t.references :friend, null: false, foreign_key: { to_table: :users }
      t.integer :status, default: 0

      t.timestamps
    end
    add_index :friends, [:user_id, :friend_id], unique: true
  end
end
