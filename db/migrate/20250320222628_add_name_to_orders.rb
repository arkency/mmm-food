class AddNameToOrders < ActiveRecord::Migration[8.0]
  def change
    add_column :orders, :name, :string
  end
end
