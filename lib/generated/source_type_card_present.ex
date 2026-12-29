defmodule Stripe.SourceTypeCardPresent do
  use Stripe.Entity
  @moduledoc nil
  (
    defstruct [
      :application_cryptogram,
      :application_preferred_name,
      :authorization_code,
      :authorization_response_code,
      :brand,
      :country,
      :cvm_type,
      :data_type,
      :dedicated_file_name,
      :description,
      :emv_auth_data,
      :evidence_customer_signature,
      :evidence_transaction_certificate,
      :exp_month,
      :exp_year,
      :fingerprint,
      :funding,
      :iin,
      :issuer,
      :last4,
      :pos_device_id,
      :pos_entry_mode,
      :read_method,
      :reader,
      :terminal_verification_results,
      :transaction_status_information
    ]

    @typedoc "The `source_type_card_present` type.\n\n  * `application_cryptogram` \n  * `application_preferred_name` \n  * `authorization_code` \n  * `authorization_response_code` \n  * `brand` \n  * `country` \n  * `cvm_type` \n  * `data_type` \n  * `dedicated_file_name` \n  * `description` \n  * `emv_auth_data` \n  * `evidence_customer_signature` \n  * `evidence_transaction_certificate` \n  * `exp_month` \n  * `exp_year` \n  * `fingerprint` \n  * `funding` \n  * `iin` \n  * `issuer` \n  * `last4` \n  * `pos_device_id` \n  * `pos_entry_mode` \n  * `read_method` \n  * `reader` \n  * `terminal_verification_results` \n  * `transaction_status_information` \n"
    @type t :: %__MODULE__{
            application_cryptogram: binary,
            application_preferred_name: binary,
            authorization_code: binary | nil,
            authorization_response_code: binary,
            brand: binary | nil,
            country: binary | nil,
            cvm_type: binary,
            data_type: binary | nil,
            dedicated_file_name: binary,
            description: binary,
            emv_auth_data: binary,
            evidence_customer_signature: binary | nil,
            evidence_transaction_certificate: binary | nil,
            exp_month: integer | nil,
            exp_year: integer | nil,
            fingerprint: binary,
            funding: binary | nil,
            iin: binary,
            issuer: binary,
            last4: binary | nil,
            pos_device_id: binary | nil,
            pos_entry_mode: binary,
            read_method: binary | nil,
            reader: binary | nil,
            terminal_verification_results: binary,
            transaction_status_information: binary
          }
  )
end