defmodule Stripe.SourceTypeMultibanco do
  use Stripe.Entity
  @moduledoc nil
  (
    defstruct [
      :entity,
      :reference,
      :refund_account_holder_address_city,
      :refund_account_holder_address_country,
      :refund_account_holder_address_line1,
      :refund_account_holder_address_line2,
      :refund_account_holder_address_postal_code,
      :refund_account_holder_address_state,
      :refund_account_holder_name,
      :refund_iban
    ]

    @typedoc "The `source_type_multibanco` type.\n\n  * `entity` \n  * `reference` \n  * `refund_account_holder_address_city` \n  * `refund_account_holder_address_country` \n  * `refund_account_holder_address_line1` \n  * `refund_account_holder_address_line2` \n  * `refund_account_holder_address_postal_code` \n  * `refund_account_holder_address_state` \n  * `refund_account_holder_name` \n  * `refund_iban` \n"
    @type t :: %__MODULE__{
            entity: binary | nil,
            reference: binary | nil,
            refund_account_holder_address_city: binary | nil,
            refund_account_holder_address_country: binary | nil,
            refund_account_holder_address_line1: binary | nil,
            refund_account_holder_address_line2: binary | nil,
            refund_account_holder_address_postal_code: binary | nil,
            refund_account_holder_address_state: binary | nil,
            refund_account_holder_name: binary | nil,
            refund_iban: binary | nil
          }
  )
end