defmodule Stripe.PaymentPagesPrivateCardPaymentMethodOptionsResourceRestrictions do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:brands_blocked, :funding_types_blocked]

    @typedoc "The `payment_pages_private_card_payment_method_options_resource_restrictions` type.\n\n  * `brands_blocked` The card brands to block. If a customer enters or selects a card belonging to a blocked brand, they can't complete the payment.\n  * `funding_types_blocked` Card funding types to block for this Checkout Session. Supported values are `credit`, `debit`, and `prepaid`.\n"
    @type t :: %__MODULE__{brands_blocked: term, funding_types_blocked: term}
  )
end