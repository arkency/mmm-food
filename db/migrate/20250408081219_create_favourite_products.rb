class CreateFavouriteProducts < ActiveRecord::Migration[8.0]
  def change
    create_table :favourite_products do |t|
      t.bigint :product_id
      t.bigint :user_id

      t.timestamps

      t.index [:product_id, :user_id], unique: true
    end
  end
end
