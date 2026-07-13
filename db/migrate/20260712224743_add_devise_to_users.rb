class AddDeviseToUsers < ActiveRecord::Migration[8.1]
  def change

    # А вот эти колонки точно нужны, их добавляем:
    add_column :users, :sign_in_count, :integer, default: 0, null: false
    add_column :users, :current_sign_in_at, :datetime
    add_column :users, :last_sign_in_at, :datetime
    add_column :users, :current_sign_in_ip, :string
    add_column :users, :last_sign_in_ip, :string

    # Индексы добавляем только если соответствующих колонок еще нет в индексах.
    # Если миграция упадет на индексах (duplicate index), просто закомментируй эти строки.
    #add_index :users, :email, unique: true
    #add_index :users, :reset_password_token, unique: true
  end
end
