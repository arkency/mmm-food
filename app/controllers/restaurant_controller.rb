class RestaurantController < ApplicationController
  def index
    @orders = Order.all
    @total_income_today = Order.where("orders.created_at >= ?", Time.zone.now.beginning_of_day)
                               .where(status: "paid")
                               .joins(:order_items)
                               .joins(:products)
                                .sum("products.price * order_items.quantity")
  end
end
