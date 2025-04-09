class SimulateOrderProcessJob < ApplicationJob
  queue_as :default

  def perform(order_id, status)
    order = Order.find(order_id)
    order.status = status
    order.save!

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
      Turbo::StreamsChannel.broadcast_prepend_to("restaurant", target: "new-orders", partial: "restaurant/order", locals: { order: })
    end

    Turbo::StreamsChannel.broadcast_update_to(
      "order-progress",
      target: "order-progress-#{order_id}",
      partial: "orders/progress",
      locals: { status: status }
    )
  end
end
