# db/migrate/xxxxx_create_messages.rb
class CreateMessages < ActiveRecord::Migration[8.1]
  def change
    create_table :messages do |t|
      t.references :sender, null: false, foreign_key: { to_table: :users }
      t.references :receiver, null: false, foreign_key: { to_table: :users }
      t.text :content, null: false
      t.boolean :read, default: false

      t.timestamps
    end

    add_index :messages, :created_at
    add_index :messages, [:sender_id, :receiver_id]
  end
end