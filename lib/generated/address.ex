defmodule Stripe.Address do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:city, :country, :line1, :line2, :postal_code, :state]

    @typedoc "The `address` type.\n\n  * `city` City, district, suburb, town, or village.\n  * `country` Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).\n  * `line1` Address line 1, such as the street, PO Box, or company name.\n  * `line2` Address line 2, such as the apartment, suite, unit, or building.\n  * `postal_code` ZIP or postal code.\n  * `state` State, county, province, or region ([ISO 3166-2](https://en.wikipedia.org/wiki/ISO_3166-2)).\n"
    @type t :: %__MODULE__{
            city: binary | nil,
            country: binary | nil,
            line1: binary | nil,
            line2: binary | nil,
            postal_code: binary | nil,
            state: binary | nil
          }
  )
end