defmodule Stripe.CardMandatePaymentMethodDetailsIndia do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:inactive_reason]

    @typedoc "The `card_mandate_payment_method_details_india` type.\n\n  * `inactive_reason` The reason why the mandate has an `inactive` status. This field is only populated if the mandate is inactive.\n"
    @type t :: %__MODULE__{inactive_reason: binary | nil}
  )
end