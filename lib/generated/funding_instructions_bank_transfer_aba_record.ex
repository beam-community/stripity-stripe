defmodule Stripe.FundingInstructionsBankTransferAbaRecord do
  use Stripe.Entity
  @moduledoc "ABA Records contain U.S. bank account details per the ABA format."
  (
    defstruct [
      :account_holder_address,
      :account_holder_name,
      :account_number,
      :account_type,
      :bank_address,
      :bank_name,
      :routing_number
    ]

    @typedoc "The `funding_instructions_bank_transfer_aba_record` type.\n\n  * `account_holder_address` \n  * `account_holder_name` The account holder name\n  * `account_number` The ABA account number\n  * `account_type` The account type\n  * `bank_address` \n  * `bank_name` The bank name\n  * `routing_number` The ABA routing number\n"
    @type t :: %__MODULE__{
            account_holder_address: Stripe.Address.t(),
            account_holder_name: binary,
            account_number: binary,
            account_type: binary,
            bank_address: Stripe.Address.t(),
            bank_name: binary,
            routing_number: binary
          }
  )
end