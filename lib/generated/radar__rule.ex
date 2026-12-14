defmodule Stripe.Radar.Rule do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:action, :id, :predicate]

    @typedoc "The `radar.rule` type.\n\n  * `action` The action taken on the payment.\n  * `id` Unique identifier for the object.\n  * `predicate` The predicate to evaluate the payment against.\n"
    @type t :: %__MODULE__{action: binary, id: binary, predicate: binary}
  )
end