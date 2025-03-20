class AddContactDetailsToOrders < ActiveRecord::Migration[8.0]
  def change
    add_column :orders, :phone, :string
    add_column :orders, :email, :string
    add_column :orders, :street, :string
    add_column :orders, :city, :string
    add_column :orders, :zip_code, :string
    add_column :orders, :country, :string
  end
end
