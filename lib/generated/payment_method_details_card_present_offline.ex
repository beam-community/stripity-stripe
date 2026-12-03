defmodule Stripe.PaymentMethodDetailsCardPresentOffline do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:stored_at, :type]

    @typedoc "The `payment_method_details_card_present_offline` type.\n\n  * `stored_at` Time at which the payment was collected while offline\n  * `type` The method used to process this payment method offline. Only deferred is allowed.\n"
    @type t :: %__MODULE__{stored_at: integer | nil, type: binary | nil}
  )
end