defmodule Stripe.FinancialConnections.Authorization do
  use Stripe.Entity

  @moduledoc "An Authorization represents the set of credentials used to connect a group of Financial Connections Accounts."
  (
    defstruct [:id, :institution_name, :livemode, :object, :status, :status_details]

    @typedoc "The `financial_connections.authorization` type.\n\n  * `id` Unique identifier for the object.\n  * `institution_name` The name of the institution that this authorization belongs to.\n  * `livemode` If the object exists in live mode, the value is `true`. If the object exists in test mode, the value is `false`.\n  * `object` String representing the object's type. Objects of the same type share the same value.\n  * `status` The status of the connection to the Authorization.\n  * `status_details` \n"
    @type t :: %__MODULE__{
            id: binary,
            institution_name: binary,
            livemode: boolean,
            object: binary,
            status: binary,
            status_details: term
          }
  )
end