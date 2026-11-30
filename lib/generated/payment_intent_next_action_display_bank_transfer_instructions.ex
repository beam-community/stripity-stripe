defmodule Stripe.PaymentIntentNextActionDisplayBankTransferInstructions do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [
      :amount_remaining,
      :currency,
      :financial_addresses,
      :hosted_instructions_url,
      :reference,
      :type
    ]

    @typedoc "The `payment_intent_next_action_display_bank_transfer_instructions` type.\n\n  * `amount_remaining` The remaining amount that needs to be transferred to complete the payment.\n  * `currency` Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).\n  * `financial_addresses` A list of financial addresses that can be used to fund the customer balance\n  * `hosted_instructions_url` A link to a hosted page that guides your customer through completing the transfer.\n  * `reference` A string identifying this payment. Instruct your customer to include this code in the reference or memo field of their bank transfer.\n  * `type` Type of bank transfer\n"
    @type t :: %__MODULE__{
            amount_remaining: integer | nil,
            currency: binary | nil,
            financial_addresses: term,
            hosted_instructions_url: binary | nil,
            reference: binary | nil,
            type: binary
          }
  )
end