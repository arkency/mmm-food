class RestaurantController < ApplicationController
  def index
    @pagy, @records = pagy(Order.all.order(created_at: :desc))
    @total_income_today = Order.billed
                               .where("orders.created_at >= ?", Time.zone.now.beginning_of_day)
                               .joins(:order_items)
                               .joins(:products)
                                .sum("products.price * order_items.quantity")
    orders = Order.includes(:order_items).includes(:products).order(created_at: :desc)
    @to_do = orders.where(status: "paid")
    @preparing = orders.where(status: "preparing")
    @done = orders.where(status: "ready_for_pick_up")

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
    Turbo::StreamsChannel.broadcast_update_to(
      "order-progress",
      target: "order-progress-#{@order.id}",
      partial: "orders/progress",
      locals: { status: @order.status }
    )

    respond_to do |format|
      format.html { redirect_to restaurant_index_path }
      format.turbo_stream
      end
  end

  def edit_order
    @order = Order.includes(:order_items).includes(:products).find(params[:id])
  end

  def adjust_order
    @order = Order.find(params[:id])
    @order.update(params.expect(order: [ :street, :city, order_items_attributes: [ [ :id, :quantity ] ] ]))
    redirect_to restaurant_index_path(@order.id)
  end

  def show_order
    @order = Order.find(params[:id])
  end
end
