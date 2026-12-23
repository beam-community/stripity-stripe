defmodule Stripe.MandateOptionsUpi do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:amount, :amount_type, :description, :end_date]

    @typedoc "The `mandate_options_upi` type.\n\n  * `amount` Amount to be charged for future payments.\n  * `amount_type` One of `fixed` or `maximum`. If `fixed`, the `amount` param refers to the exact amount to be charged in future payments. If `maximum`, the amount charged can be up to the value passed for the `amount` param.\n  * `description` A description of the mandate or subscription that is meant to be displayed to the customer.\n  * `end_date` End date of the mandate or subscription.\n"
    @type t :: %__MODULE__{
            amount: integer | nil,
            amount_type: binary | nil,
            description: binary | nil,
            end_date: integer | nil
          }
  )
end