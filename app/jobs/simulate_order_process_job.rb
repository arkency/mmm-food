class SimulateOrderProcessJob < ApplicationJob
  queue_as :default

  def perform(order_id, status)
    Order.find(order_id).update(status: status)

    if status == "paid"
      daily_income = Order
        .includes(:order_items)
        .includes(:products)
        .billed
        .where("orders.created_at >= ?", 6.days.ago.beginning_of_day)
        .group_by_day("orders.created_at")
        .sum("order_items.quantity * products.price")

      Turbo::StreamsChannel.broadcast_replace_to("restaurant", target: "chart", partial: "restaurant/chart", locals: { daily_income:  })
      Turbo::StreamsChannel.broadcast_update_to("restaurant", target: "total-income-today", content: daily_income.to_a.last.last)
    end

    Turbo::StreamsChannel.broadcast_update_to(
      "order-progress",
      target: "order-progress-#{order_id}",
      partial: "orders/progress",
      locals: { status: status }
    )
  end
end
