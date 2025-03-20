class OrdersController < ApplicationController
  def add_item
    @order = current_order
    @order_item = @order.order_items.new(product_id: params[:product_id], quantity: 1)
    @order.order_items << @order_item
    @order.save
    redirect_to products_path
  end

  def index
    @order = current_order
  end

  def clear
    session[:order_id] = nil
    redirect_to products_path
  end

  def current_order
    if session[:order_id].present?
      begin
        Order.find(session[:order_id])
      rescue ActiveRecord::RecordNotFound
        create_new_order
      end
    else
      create_new_order
    end

    Order.find(session[:order_id])
  end

  private

  def create_new_order
    order = Order.create(status: :created)
    session[:order_id] = order.id
  end
end
