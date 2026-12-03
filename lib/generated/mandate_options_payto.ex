defmodule Stripe.MandateOptionsPayto do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [
      :amount,
      :amount_type,
      :end_date,
      :payment_schedule,
      :payments_per_period,
      :purpose,
      :start_date
    ]

    @typedoc "The `mandate_options_payto` type.\n\n  * `amount` Amount that will be collected. It is required when `amount_type` is `fixed`.\n  * `amount_type` The type of amount that will be collected. The amount charged must be exact or up to the value of `amount` param for `fixed` or `maximum` type respectively. Defaults to `maximum`.\n  * `end_date` Date, in YYYY-MM-DD format, after which payments will not be collected. Defaults to no end date.\n  * `payment_schedule` The periodicity at which payments will be collected. Defaults to `adhoc`.\n  * `payments_per_period` The number of payments that will be made during a payment period. Defaults to 1 except for when `payment_schedule` is `adhoc`. In that case, it defaults to no limit.\n  * `purpose` The purpose for which payments are made. Has a default value based on your merchant category code.\n  * `start_date` Date, in YYYY-MM-DD format, from which payments will be collected. Defaults to confirmation time.\n"
    @type t :: %__MODULE__{
            amount: integer | nil,
            amount_type: binary | nil,
            end_date: binary | nil,
            payment_schedule: binary | nil,
            payments_per_period: integer | nil,
            purpose: binary | nil,
            start_date: binary | nil
          }
  )
end