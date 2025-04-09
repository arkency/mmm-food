class RestaurantController < ApplicationController
  def index
    @pagy, @records = pagy(Order.all)
    @total_income_today = Order.billed
                               .where("orders.created_at >= ?", Time.zone.now.beginning_of_day)
                               .joins(:order_items)
                               .joins(:products)
                                .sum("products.price * order_items.quantity")
    orders = Order.includes(:order_items).includes(:products)
    @to_do = orders.where(status: "paid").order(created_at: :desc)
    @preparing = orders.where(status: "preparing").order(created_at: :desc)
    @done = orders.where(status: "ready_for_pick_up").order(created_at: :desc)

    @daily_income = Order
      .includes(:order_items)
      .includes(:products)
      .billed
      .where("orders.created_at >= ?", 6.days.ago.beginning_of_day)
      .group_by_day("orders.created_at")
      .sum("order_items.quantity * products.price")
  end

  def advance_order
    @order = Order.find(params[:id])
    @order.advance_order!
    redirect_to restaurant_index_path
  end

  def edit_order
    @order = Order.includes(:order_items).includes(:products).find(params[:id])
  end

  def adjust_order
    @order = Order.find(params[:id])
    @order.update(params.expect(order: [ :street, :city, order_items_attributes: [ [ :id, :quantity ] ] ]))
    redirect_to restaurant_show_order_path(@order.id)
  end

  def show_order
    @order = Order.find(params[:id])
  end
end
