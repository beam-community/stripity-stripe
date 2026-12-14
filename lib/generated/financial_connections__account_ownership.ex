defmodule Stripe.FinancialConnections.AccountOwnership do
  use Stripe.Entity
  @moduledoc "Describes a snapshot of the owners of an account at a particular point in time."
  (
    defstruct [:created, :id, :object, :owners]

    @typedoc "The `financial_connections.account_ownership` type.\n\n  * `created` Time at which the object was created. Measured in seconds since the Unix epoch.\n  * `id` Unique identifier for the object.\n  * `object` String representing the object's type. Objects of the same type share the same value.\n  * `owners` A paginated list of owners for this account.\n"
    @type t :: %__MODULE__{created: integer, id: binary, object: binary, owners: term}
  )
end