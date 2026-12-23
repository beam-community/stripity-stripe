defmodule Stripe.TreasurySharedResourceBillingDetails do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:address, :email, :name]

    @typedoc "The `treasury_shared_resource_billing_details` type.\n\n  * `address` \n  * `email` Email address.\n  * `name` Full name.\n"
    @type t :: %__MODULE__{address: Stripe.Address.t(), email: binary | nil, name: binary | nil}
  )
end