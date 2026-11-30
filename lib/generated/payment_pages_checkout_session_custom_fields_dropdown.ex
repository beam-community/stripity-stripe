defmodule Stripe.PaymentPagesCheckoutSessionCustomFieldsDropdown do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:default_value, :options, :value]

    @typedoc "The `payment_pages_checkout_session_custom_fields_dropdown` type.\n\n  * `default_value` The value that pre-fills on the payment page.\n  * `options` The options available for the customer to select. Up to 200 options allowed.\n  * `value` The option selected by the customer. This will be the `value` for the option.\n"
    @type t :: %__MODULE__{default_value: binary | nil, options: term, value: binary | nil}
  )
end