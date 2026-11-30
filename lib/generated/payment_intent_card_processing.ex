defmodule Stripe.PaymentIntentCardProcessing do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:customer_notification]
    @typedoc "The `payment_intent_card_processing` type.\n\n  * `customer_notification` \n"
    @type t :: %__MODULE__{
            customer_notification: Stripe.PaymentIntentProcessingCustomerNotification.t()
          }
  )
end