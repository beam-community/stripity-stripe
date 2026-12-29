defmodule Stripe.SourceTypeThreeDSecure do
  use Stripe.Entity
  @moduledoc nil
  (
    defstruct [
      :address_line1_check,
      :address_zip_check,
      :authenticated,
      :brand,
      :card,
      :country,
      :customer,
      :cvc_check,
      :description,
      :dynamic_last4,
      :exp_month,
      :exp_year,
      :fingerprint,
      :funding,
      :iin,
      :issuer,
      :last4,
      :name,
      :three_d_secure,
      :tokenization_method
    ]

    @typedoc "The `source_type_three_d_secure` type.\n\n  * `address_line1_check` \n  * `address_zip_check` \n  * `authenticated` \n  * `brand` \n  * `card` \n  * `country` \n  * `customer` \n  * `cvc_check` \n  * `description` \n  * `dynamic_last4` \n  * `exp_month` \n  * `exp_year` \n  * `fingerprint` \n  * `funding` \n  * `iin` \n  * `issuer` \n  * `last4` \n  * `name` \n  * `three_d_secure` \n  * `tokenization_method` \n"
    @type t :: %__MODULE__{
            address_line1_check: binary | nil,
            address_zip_check: binary | nil,
            authenticated: boolean | nil,
            brand: binary | nil,
            card: binary | nil,
            country: binary | nil,
            customer: binary | nil,
            cvc_check: binary | nil,
            description: binary,
            dynamic_last4: binary | nil,
            exp_month: integer | nil,
            exp_year: integer | nil,
            fingerprint: binary,
            funding: binary | nil,
            iin: binary,
            issuer: binary,
            last4: binary | nil,
            name: binary | nil,
            three_d_secure: binary,
            tokenization_method: binary | nil
          }
  )
end