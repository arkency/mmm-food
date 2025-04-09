
module OrderHelper
    def status_icon(status)
        case status
        when "created"
            "🥑"
        when "pending_payment"
            "💳"
        when "paid"
            "💸"
        when "preparing"
            "🧑‍🍳"
        when "ready_for_pick_up"
            "🥡"
        when "out_for_delivery"
            "🚚"
        when "delivered"
            "🏠"
        when "cancelled"
            "🚫"
        end
    end

    def status_to_kitchen_kanban_id(status)
        case status.to_s
        when "paid"
            "new-orders"
        when "preparing"
            "preparing-orders"
        when "ready_for_pick_up"
            "done-orders"
        end
    end
end
