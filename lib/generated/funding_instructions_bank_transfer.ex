defmodule Stripe.FundingInstructionsBankTransfer do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:country, :financial_addresses, :type]

    @typedoc "The `funding_instructions_bank_transfer` type.\n\n  * `country` The country of the bank account to fund\n  * `financial_addresses` A list of financial addresses that can be used to fund a particular balance\n  * `type` The bank_transfer type\n"
    @type t :: %__MODULE__{country: binary, financial_addresses: term, type: binary}
  )
end