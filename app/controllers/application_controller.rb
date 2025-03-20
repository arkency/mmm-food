class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  def current_order
    # Próba znalezienia istniejącego zamówienia
    return @current_order if defined?(@current_order)

    # Sprawdź, czy istnieje zapisane ID zamówienia w sesji
    if session[:order_id]
      @current_order = Order.find_by(id: session[:order_id])
    end

    # Jeśli nie znaleziono zamówienia, utwórz nowe
    if @current_order.nil?
      @current_order = Order.create(status: :created)
      session[:order_id] = @current_order.id
    end

    @current_order
  end
end
