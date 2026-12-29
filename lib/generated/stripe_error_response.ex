defmodule Stripe.StripeErrorResponse do
  use Stripe.Entity
  @moduledoc "An error response from the Stripe API"
  (
    defstruct [:error]
    @typedoc "The `error` type.\n\n  * `error` \n"
    @type t :: %__MODULE__{error: Stripe.ApiErrors.t()}
  )
end