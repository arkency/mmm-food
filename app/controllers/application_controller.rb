class ApplicationController < ActionController::Base
  include Pagy::Backend
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  helper_method :current_order

  def current_order
    return @current_order if defined?(@current_order)

    if session[:order_uid]
      @current_order = Order.find_by(uid: session[:order_uid])
    end

    if @current_order.nil?
      @current_order = Order.create(status: :created)
      session[:order_uid] = @current_order.uid
    end

    @current_order
  end
end
