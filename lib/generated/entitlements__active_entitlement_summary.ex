defmodule Stripe.Entitlements.ActiveEntitlementSummary do
  use Stripe.Entity
  @moduledoc "A summary of a customer's active entitlements."
  (
    defstruct [:customer, :entitlements, :livemode, :object]

    @typedoc "The `entitlements.active_entitlement_summary` type.\n\n  * `customer` The customer that is entitled to this feature.\n  * `entitlements` The list of entitlements this customer has.\n  * `livemode` If the object exists in live mode, the value is `true`. If the object exists in test mode, the value is `false`.\n  * `object` String representing the object's type. Objects of the same type share the same value.\n"
    @type t :: %__MODULE__{
            customer: binary,
            entitlements: term,
            livemode: boolean,
            object: binary
          }
  )
end