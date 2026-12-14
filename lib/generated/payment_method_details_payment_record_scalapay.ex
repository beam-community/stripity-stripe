defmodule Stripe.PaymentMethodDetailsPaymentRecordScalapay do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:transaction_id]

    @typedoc "The `payment_method_details_payment_record_scalapay` type.\n\n  * `transaction_id` The Scalapay transaction ID associated with this payment.\n"
    @type t :: %__MODULE__{transaction_id: binary | nil}
  )
end