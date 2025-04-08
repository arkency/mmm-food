class SimulateOrderProcessJob < ApplicationJob
  queue_as :default

  def perform(order_id, status)
    Order.find(order_id).update(status: status)
  end
end
