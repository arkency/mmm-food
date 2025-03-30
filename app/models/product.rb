class Product < ApplicationRecord
  has_one_attached :image
  validates :name, presence: true
  has_many :order_items
  has_many :orders, through: :order_items
end
