class AddAddressToUsers < ActiveRecord::Migration[7.0]
  def change
  
    add_column :users, :address, :string, null: false

    add_index :users, :email, unique: true
  end
end