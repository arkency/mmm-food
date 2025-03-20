class RestaurantController < ApplicationController
  def index
    @orders = Order.all
  end
end
