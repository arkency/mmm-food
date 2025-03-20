class OrdersController < ApplicationController
  def add_item
    @order = current_order
    @order_item = @order.order_items.new(product_id: params[:product_id], quantity: 1)
    @order.order_items << @order_item
    @order.save
    redirect_to products_path
  end

  def index
  end

  def show
    @order = Order.find_by(uid: params[:uid])
    puts "================================================"
    puts "================================================"
    puts "================================================"
    puts "================================================"
    puts "Order: #{params}"
    puts "================================================"
    puts "================================================"
    puts "================================================"
    puts "================================================"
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
