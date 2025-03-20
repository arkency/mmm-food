class AddUidToOrder < ActiveRecord::Migration[8.0]
  def change
    add_column :orders, :uid, :string
    add_index :orders, :uid, unique: true
  end
end
