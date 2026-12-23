defmodule Stripe.PaymentMethodDetailsPaymentRecordSamsungPay do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:buyer_id, :transaction_id]

    @typedoc "The `payment_method_details_payment_record_samsung_pay` type.\n\n  * `buyer_id` A unique identifier for the buyer as determined by the local payment processor.\n  * `transaction_id` The Samsung Pay transaction ID associated with this payment.\n"
    @type t :: %__MODULE__{buyer_id: binary | nil, transaction_id: binary | nil}
  )
end