defmodule Stripe.PaymentMethodDetailsCrypto do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:buyer_address, :network, :token_currency, :transaction_hash]

    @typedoc "The `payment_method_details_crypto` type.\n\n  * `buyer_address` The wallet address of the customer.\n  * `network` The blockchain network that the transaction was sent on.\n  * `token_currency` The token currency that the transaction was sent with.\n  * `transaction_hash` The blockchain transaction hash of the crypto payment.\n"
    @type t :: %__MODULE__{
            buyer_address: binary,
            network: binary,
            token_currency: binary,
            transaction_hash: binary
          }
  )
end