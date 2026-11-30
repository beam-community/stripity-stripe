defmodule Stripe.SourceMandateNotification do
  use Stripe.Entity

  @moduledoc "Source mandate notifications should be created when a notification related to\na source mandate must be sent to the payer. They will trigger a webhook or\ndeliver an email to the customer."
  (
    defstruct [
      :acss_debit,
      :amount,
      :bacs_debit,
      :created,
      :id,
      :livemode,
      :object,
      :reason,
      :sepa_debit,
      :source,
      :status,
      :type
    ]

    @typedoc "The `source_mandate_notification` type.\n\n  * `acss_debit` \n  * `amount` A positive integer in the smallest currency unit (that is, 100 cents for $1.00, or 1 for ¥1, Japanese Yen being a zero-decimal currency) representing the amount associated with the mandate notification. The amount is expressed in the currency of the underlying source. Required if the notification type is `debit_initiated`.\n  * `bacs_debit` \n  * `created` Time at which the object was created. Measured in seconds since the Unix epoch.\n  * `id` Unique identifier for the object.\n  * `livemode` If the object exists in live mode, the value is `true`. If the object exists in test mode, the value is `false`.\n  * `object` String representing the object's type. Objects of the same type share the same value.\n  * `reason` The reason of the mandate notification. Valid reasons are `mandate_confirmed` or `debit_initiated`.\n  * `sepa_debit` \n  * `source` \n  * `status` The status of the mandate notification. Valid statuses are `pending` or `submitted`.\n  * `type` The type of source this mandate notification is attached to. Should be the source type identifier code for the payment method, such as `three_d_secure`.\n"
    @type t :: %__MODULE__{
            acss_debit: term,
            amount: integer | nil,
            bacs_debit: term,
            created: integer,
            id: binary,
            livemode: boolean,
            object: binary,
            reason: binary,
            sepa_debit: term,
            source: Stripe.Source.t(),
            status: binary,
            type: binary
          }
  )
end