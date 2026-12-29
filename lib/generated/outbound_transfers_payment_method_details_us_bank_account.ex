defmodule Stripe.OutboundTransfersPaymentMethodDetailsUsBankAccount do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [
      :account_holder_type,
      :account_type,
      :bank_name,
      :fingerprint,
      :last4,
      :mandate,
      :network,
      :routing_number
    ]

    @typedoc "The `outbound_transfers_payment_method_details_us_bank_account` type.\n\n  * `account_holder_type` Account holder type: individual or company.\n  * `account_type` Account type: checkings or savings. Defaults to checking if omitted.\n  * `bank_name` Name of the bank associated with the bank account.\n  * `fingerprint` Uniquely identifies this particular bank account. You can use this attribute to check whether two bank accounts are the same.\n  * `last4` Last four digits of the bank account number.\n  * `mandate` ID of the mandate used to make this payment.\n  * `network` The network rails used. See the [docs](https://docs.stripe.com/treasury/money-movement/timelines) to learn more about money movement timelines for each network type.\n  * `routing_number` Routing number of the bank account.\n"
    @type t :: %__MODULE__{
            account_holder_type: binary | nil,
            account_type: binary | nil,
            bank_name: binary | nil,
            fingerprint: binary | nil,
            last4: binary | nil,
            mandate: binary | Stripe.Mandate.t(),
            network: binary,
            routing_number: binary | nil
          }
  )
end