defmodule Stripe.PaymentMethodOptionsCardPresentRouting do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:requested_priority]

    @typedoc "The `payment_method_options_card_present_routing` type.\n\n  * `requested_priority` Requested routing priority\n"
    @type t :: %__MODULE__{requested_priority: binary | nil}
  )
end