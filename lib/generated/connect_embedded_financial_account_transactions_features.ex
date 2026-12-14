defmodule Stripe.ConnectEmbeddedFinancialAccountTransactionsFeatures do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:card_spend_dispute_management]

    @typedoc "The `connect_embedded_financial_account_transactions_features` type.\n\n  * `card_spend_dispute_management` Whether to allow card spend dispute management features.\n"
    @type t :: %__MODULE__{card_spend_dispute_management: boolean}
  )
end