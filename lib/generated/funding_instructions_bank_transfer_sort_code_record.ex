defmodule Stripe.FundingInstructionsBankTransferSortCodeRecord do
  use Stripe.Entity
  @moduledoc "Sort Code Records contain U.K. bank account details per the sort code format."
  (
    defstruct [
      :account_holder_address,
      :account_holder_name,
      :account_number,
      :bank_address,
      :sort_code
    ]

    @typedoc "The `funding_instructions_bank_transfer_sort_code_record` type.\n\n  * `account_holder_address` \n  * `account_holder_name` The name of the person or business that owns the bank account\n  * `account_number` The account number\n  * `bank_address` \n  * `sort_code` The six-digit sort code\n"
    @type t :: %__MODULE__{
            account_holder_address: Stripe.Address.t(),
            account_holder_name: binary,
            account_number: binary,
            bank_address: Stripe.Address.t(),
            sort_code: binary
          }
  )
end