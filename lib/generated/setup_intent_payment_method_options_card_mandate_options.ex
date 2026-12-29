defmodule Stripe.SetupIntentPaymentMethodOptionsCardMandateOptions do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [
      :amount,
      :amount_type,
      :currency,
      :description,
      :end_date,
      :interval,
      :interval_count,
      :reference,
      :start_date,
      :supported_types
    ]

    @typedoc "The `setup_intent_payment_method_options_card_mandate_options` type.\n\n  * `amount` Amount to be charged for future payments, specified in the presentment currency.\n  * `amount_type` One of `fixed` or `maximum`. If `fixed`, the `amount` param refers to the exact amount to be charged in future payments. If `maximum`, the amount charged can be up to the value passed for the `amount` param.\n  * `currency` Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).\n  * `description` A description of the mandate or subscription that is meant to be displayed to the customer.\n  * `end_date` End date of the mandate or subscription. If not provided, the mandate will be active until canceled. If provided, end date should be after start date.\n  * `interval` Specifies payment frequency. One of `day`, `week`, `month`, `year`, or `sporadic`.\n  * `interval_count` The number of intervals between payments. For example, `interval=month` and `interval_count=3` indicates one payment every three months. Maximum of one year interval allowed (1 year, 12 months, or 52 weeks). This parameter is optional when `interval=sporadic`.\n  * `reference` Unique identifier for the mandate or subscription.\n  * `start_date` Start date of the mandate or subscription. Start date should not be lesser than yesterday.\n  * `supported_types` Specifies the type of mandates supported. Possible values are `india`.\n"
    @type t :: %__MODULE__{
            amount: integer,
            amount_type: binary,
            currency: binary,
            description: binary | nil,
            end_date: integer | nil,
            interval: binary,
            interval_count: integer | nil,
            reference: binary,
            start_date: integer,
            supported_types: term | nil
          }
  )
end