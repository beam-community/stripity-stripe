defmodule Stripe.TreasurySharedResourceInitiatingPaymentMethodDetailsUsBankAccount do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:bank_name, :last4, :routing_number]

    @typedoc "The `treasury_shared_resource_initiating_payment_method_details_us_bank_account` type.\n\n  * `bank_name` Bank name.\n  * `last4` The last four digits of the bank account number.\n  * `routing_number` The routing number for the bank account.\n"
    @type t :: %__MODULE__{
            bank_name: binary | nil,
            last4: binary | nil,
            routing_number: binary | nil
          }
  )
end