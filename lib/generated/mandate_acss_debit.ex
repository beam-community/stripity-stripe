defmodule Stripe.MandateAcssDebit do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:default_for, :interval_description, :payment_schedule, :transaction_type]

    @typedoc "The `mandate_acss_debit` type.\n\n  * `default_for` List of Stripe products where this mandate can be selected automatically.\n  * `interval_description` Description of the interval. Only required if the 'payment_schedule' parameter is 'interval' or 'combined'.\n  * `payment_schedule` Payment schedule for the mandate.\n  * `transaction_type` Transaction type of the mandate.\n"
    @type t :: %__MODULE__{
            default_for: term,
            interval_description: binary | nil,
            payment_schedule: binary,
            transaction_type: binary
          }
  )
end