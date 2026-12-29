defmodule Stripe.PaymentIntentNextActionCardAwaitNotification do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:charge_attempt_at, :customer_approval_required]

    @typedoc "The `payment_intent_next_action_card_await_notification` type.\n\n  * `charge_attempt_at` The time that payment will be attempted. If customer approval is required, they need to provide approval before this time.\n  * `customer_approval_required` For payments greater than INR 15000, the customer must provide explicit approval of the payment with their bank. For payments of lower amount, no customer action is required.\n"
    @type t :: %__MODULE__{
            charge_attempt_at: integer | nil,
            customer_approval_required: boolean | nil
          }
  )
end