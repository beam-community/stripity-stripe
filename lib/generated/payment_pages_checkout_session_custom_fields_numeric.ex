defmodule Stripe.PaymentPagesCheckoutSessionCustomFieldsNumeric do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:default_value, :maximum_length, :minimum_length, :value]

    @typedoc "The `payment_pages_checkout_session_custom_fields_numeric` type.\n\n  * `default_value` The value that pre-fills the field on the payment page.\n  * `maximum_length` The maximum character length constraint for the customer's input.\n  * `minimum_length` The minimum character length requirement for the customer's input.\n  * `value` The value entered by the customer, containing only digits.\n"
    @type t :: %__MODULE__{
            default_value: binary | nil,
            maximum_length: integer | nil,
            minimum_length: integer | nil,
            value: binary | nil
          }
  )
end