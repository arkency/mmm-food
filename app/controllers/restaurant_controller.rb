class RestaurantController < ApplicationController
  def index
    @pagy, @records = pagy(Order.all)
    @total_income_today = Order.billed
                               .where("orders.created_at >= ?", Time.zone.now.beginning_of_day)
                               .joins(:order_items)
                               .joins(:products)
                                .sum("products.price * order_items.quantity")
    orders = Order.includes(:order_items).includes(:products)
    @to_do = orders.where(status: "paid")
    @preparing = orders.where(status: "preparing")
    @done = orders.where(status: "out_for_delivery")
  end

  def advance_order
    @order = Order.find(params[:id])
    @order.advance_order!
    head :ok
  end

  def show_order
    @order = Order.find(params[:id])
  end
end
