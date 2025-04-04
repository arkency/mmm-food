# frozen_string_literal: true

class BroadcastTotalIncome < ApplicationJob

  queue_as :default

  def perform
    total_income_today = Order.where("orders.created_at >= ?", Time.zone.now.beginning_of_day)
                              .where(status: "paid")
                              .joins(:order_items)
                              .joins(:products)
                              .sum("products.price * order_items.quantity")

    Turbo::StreamsChannel.broadcast_replace_to(
      "restaurant",
      target: "total_income_today",
      content: <<~HTML
        <p id="total_income_today>#{total_income_today}</p>
      HTML
    )
  end
end
