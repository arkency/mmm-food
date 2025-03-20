class Order < ApplicationRecord
  has_many :order_items
  has_many :products, through: :order_items
  before_create :set_uid

  enum :status, {
    created: "created",
    pending_payment: "pending_payment",
    paid: "paid",
    preparing: "preparing",
    out_for_delivery: "out_for_delivery",
    delivered: "delivered",
    cancelled: "cancelled"
  }, default: :created

  validates :status, presence: true

  private

  def set_uid
    self.uid ||= SecureRandom.uuid
  end
end
