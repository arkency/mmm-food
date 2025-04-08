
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
end
