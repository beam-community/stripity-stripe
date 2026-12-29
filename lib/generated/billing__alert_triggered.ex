defmodule Stripe.Billing.AlertTriggered do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:alert, :created, :customer, :livemode, :object, :value]

    @typedoc "The `billing.alert_triggered` type.\n\n  * `alert` \n  * `created` Time at which the object was created. Measured in seconds since the Unix epoch.\n  * `customer` ID of customer for which the alert triggered\n  * `livemode` If the object exists in live mode, the value is `true`. If the object exists in test mode, the value is `false`.\n  * `object` String representing the object's type. Objects of the same type share the same value.\n  * `value` The value triggering the alert\n"
    @type t :: %__MODULE__{
            alert: Stripe.Billing.Alert.t(),
            created: integer,
            customer: binary,
            livemode: boolean,
            object: binary,
            value: integer
          }
  )
end