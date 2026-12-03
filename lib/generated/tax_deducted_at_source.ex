defmodule Stripe.TaxDeductedAtSource do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:id, :object, :period_end, :period_start, :tax_deduction_account_number]

    @typedoc "The `tax_deducted_at_source` type.\n\n  * `id` Unique identifier for the object.\n  * `object` String representing the object's type. Objects of the same type share the same value.\n  * `period_end` The end of the invoicing period. This TDS applies to Stripe fees collected during this invoicing period.\n  * `period_start` The start of the invoicing period. This TDS applies to Stripe fees collected during this invoicing period.\n  * `tax_deduction_account_number` The TAN that was supplied to Stripe when TDS was assessed\n"
    @type t :: %__MODULE__{
            id: binary,
            object: binary,
            period_end: integer,
            period_start: integer,
            tax_deduction_account_number: binary
          }
  )
end