class Order < ApplicationRecord
  has_many :order_items
  accepts_nested_attributes_for :order_items

  has_many :products, through: :order_items
  belongs_to :user, optional: true
  before_create :set_uid

  scope :billed, -> { where.not(status: %i[created pending_payment cancelled]) }

  enum :status, {
    created: "created",
    pending_payment: "pending_payment",
    paid: "paid",
    preparing: "preparing",
    ready_for_pick_up: "ready_for_pick_up",
    out_for_delivery: "out_for_delivery",
    delivered: "delivered",
    cancelled: "cancelled"
  }, default: :created

  validates :status, presence: true

  def total_price
    order_items.sum { |item| item.product.price * item.quantity }
  end

  def total_quantity
    order_items.sum { |item| item.quantity }
  end

  def advance_order!
    new_status = next_preparation_status
    raise "Invalid status transition" unless new_status
    update!(status: new_status)

    if new_status == :out_for_delivery
      SimulateOrderProcessJob.set(wait: 5.seconds).perform_later(id, "delivered")
    end
  end

  def next_preparation_status
    case status.to_sym
      when :paid
        :preparing
      when :preparing
        :ready_for_pick_up
      when :ready_for_pick_up
        :out_for_delivery
    end
  end

  private

  def set_uid
    self.uid ||= SecureRandom.uuid
  end
end
