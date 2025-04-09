class SimulateOrderProcessJob < ApplicationJob
  queue_as :default

  def perform(order_id, status)
    Order.find(order_id).update(status: status)
    Turbo::StreamsChannel.broadcast_update_to(
      "order-progress",
      target: "order-progress-#{order_id}",
      partial: "orders/progress",
      locals: { status: status }
    )
  end
end
