# frozen_string_literal: true

class InputComponent < ViewComponent::Base
  def initialize(type: "text", name: "", value: "", placeholder: "", label: "", css: "", variant: "default", required: false)
    @type = type
    @name = name
    @value = value
    @placeholder = placeholder
    @label = label
    @css = css
    @variant = variant
    @required = required
  end
end
