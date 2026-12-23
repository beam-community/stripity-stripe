defmodule Stripe.TreasuryFinancialAccountsResourceAbaRecord do
  use Stripe.Entity
  @moduledoc "ABA Records contain U.S. bank account details per the ABA format."
  (
    defstruct [
      :account_holder_name,
      :account_number,
      :account_number_last4,
      :bank_name,
      :routing_number
    ]

    @typedoc "The `treasury_financial_accounts_resource_aba_record` type.\n\n  * `account_holder_name` The name of the person or business that owns the bank account.\n  * `account_number` The account number.\n  * `account_number_last4` The last four characters of the account number.\n  * `bank_name` Name of the bank.\n  * `routing_number` Routing number for the account.\n"
    @type t :: %__MODULE__{
            account_holder_name: binary,
            account_number: binary | nil,
            account_number_last4: binary,
            bank_name: binary,
            routing_number: binary
          }
  )
end