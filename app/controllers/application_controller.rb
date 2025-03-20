class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  def current_order
    # Próba znalezienia istniejącego zamówienia
    return @current_order if defined?(@current_order)

    # Sprawdź, czy istnieje zapisane ID zamówienia w sesji
    if session[:order_uid]
      @current_order = Order.find_by(uid: session[:order_uid])
    end

    # Jeśli nie znaleziono zamówienia, utwórz nowe
    if @current_order.nil?
      @current_order = Order.create(status: :created)
      session[:order_uid] = @current_order.uid
    end

    @current_order
  end
end
