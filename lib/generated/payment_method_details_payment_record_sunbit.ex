defmodule Stripe.PaymentMethodDetailsPaymentRecordSunbit do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:transaction_id]

    @typedoc "The `payment_method_details_payment_record_sunbit` type.\n\n  * `transaction_id` The Sunbit transaction ID associated with this payment.\n"
    @type t :: %__MODULE__{transaction_id: binary | nil}
  )
end