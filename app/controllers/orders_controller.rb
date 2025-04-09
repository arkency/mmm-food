class OrdersController < ApplicationController
  before_action :authenticate_user!

  def add_item
    @order = current_order
    @order_item = @order.order_items.new(product_id: params[:product_id], quantity: params[:quantity])
    @order.order_items << @order_item
    @order.save

    respond_to do |format|
      format.html { redirect_to products_path }
      format.turbo_stream do
        render turbo_stream: [
          turbo_stream.update("total-quantity", @order.total_quantity),
          turbo_stream.update("modal", ""),
          turbo_stream.update("sidebar-container", partial: "products/sidebar", locals: { order: @order })
        ]
      end
    end
  end

  def remove_item
    @order = current_order
    @order_item = @order.order_items.find(params[:item_id])
    @order_item.destroy
    respond_to do |format|
      format.html { redirect_to products_path }
      format.turbo_stream do
        render turbo_stream: [
          turbo_stream.update("total-quantity", @order.total_quantity),
          turbo_stream.remove(@order_item)
        ]
      end
    end
  end

  def index
  end

  def my_orders
    @orders = Order
      .includes(:order_items)
      .includes(:products)
      .where(user_id: current_user.id)
      .order(created_at: :desc)
  end

  def show
    @order = Order.find_by(uid: params[:uid])
  end

  def update
    @order = Order.find_by(uid: params[:id])
    redirect_to order_path(@order.uid)
  end

  def order
    @order = Order.find_by(uid: params[:uid])
    @order.update(params.permit(:name, :street, :city, :zip_code, :phone, :email).merge(status: :pending_payment, user_id: current_user.id))
    SimulateOrderProcessJob.set(wait: 5.seconds).perform_later(@order.id, "paid")
    session[:order_uid] = nil
    redirect_to order_path(@order.uid)
  end

  def clear
    session[:order_uid] = nil
    redirect_to products_path
  end

  def current_order
    if session[:order_uid].present?
      begin
        Order.find_by(uid: session[:order_uid])
      rescue ActiveRecord::RecordNotFound
        create_new_order
      end
    else
      create_new_order
    end

    Order.find_by(uid: session[:order_uid])
  end

  private

  def create_new_order
    order = Order.create(status: :created)
    session[:order_uid] = order.uid
  end
end
