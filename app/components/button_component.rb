# frozen_string_literal: true

class ButtonComponent < ViewComponent::Base
    def initialize(type: "button", css: "") 
        @type = type
        @css = css
    end
end
