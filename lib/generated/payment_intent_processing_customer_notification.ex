defmodule Stripe.PaymentIntentProcessingCustomerNotification do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:approval_requested, :completes_at]

    @typedoc "The `payment_intent_processing_customer_notification` type.\n\n  * `approval_requested` Whether customer approval has been requested for this payment. For payments greater than INR 15000 or mandate amount, the customer must provide explicit approval of the payment with their bank.\n  * `completes_at` If customer approval is required, they need to provide approval before this time.\n"
    @type t :: %__MODULE__{approval_requested: boolean | nil, completes_at: integer | nil}
  )
end