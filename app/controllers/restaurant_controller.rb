class RestaurantController < ApplicationController
  def index
    @orders = Order.all
    @total_income_today = Order.where("orders.created_at >= ?", Time.zone.now.beginning_of_day)
                               .where(status: "paid")
                               .joins(:order_items)
                               .joins(:products)
                                .sum("products.price * order_items.quantity")
    orders = Order.includes(:order_items).includes(:products)
    @to_do = orders.where(status: "paid")
    @preparing = orders.where(status: "preparing")
    @done = orders.where(status: "out_for_delivery")
  end
end
