defmodule Stripe.Token do
  use Stripe.Entity

  @moduledoc "Tokenization is the process Stripe uses to collect sensitive card or bank\naccount details, or personally identifiable information (PII), directly from\nyour customers in a secure manner. A token representing this information is\nreturned to your server to use. Use our\n[recommended payments integrations](https://docs.stripe.com/payments) to perform this process\non the client-side. This guarantees that no sensitive card data touches your server,\nand allows your integration to operate in a PCI-compliant way.\n\nIf you can't use client-side tokenization, you can also create tokens using\nthe API with either your publishable or secret API key. If\nyour integration uses this method, you're responsible for any PCI compliance\nthat it might require, and you must keep your secret API key safe. Unlike with\nclient-side tokenization, your customer's information isn't sent directly to\nStripe, so we can't determine how it's handled or stored.\n\nYou can't store or use tokens more than once. To store card or bank account\ninformation for later use, create [Customer](https://docs.stripe.com/api#customers)\nobjects or [External accounts](/api#external_accounts).\n[Radar](https://docs.stripe.com/radar), our integrated solution for automatic fraud protection,\nperforms best with integrations that use client-side tokenization."
  (
    defstruct [:bank_account, :card, :client_ip, :created, :id, :livemode, :object, :type, :used]

    @typedoc "The `token` type.\n\n  * `bank_account` \n  * `card` \n  * `client_ip` IP address of the client that generates the token.\n  * `created` Time at which the object was created. Measured in seconds since the Unix epoch.\n  * `id` Unique identifier for the object.\n  * `livemode` If the object exists in live mode, the value is `true`. If the object exists in test mode, the value is `false`.\n  * `object` String representing the object's type. Objects of the same type share the same value.\n  * `type` Type of the token: `account`, `bank_account`, `card`, or `pii`.\n  * `used` Determines if you have already used this token (you can only use tokens once).\n"
    @type t :: %__MODULE__{
            bank_account: Stripe.BankAccount.t(),
            card: Stripe.Card.t(),
            client_ip: binary | nil,
            created: integer,
            id: binary,
            livemode: boolean,
            object: binary,
            type: binary,
            used: boolean
          }
  )

  (
    @typedoc "Information for the account this token represents."
    @type account :: %{
            optional(:business_type) => :company | :government_entity | :individual | :non_profit,
            optional(:company) => company,
            optional(:individual) => individual,
            optional(:tos_shown_and_accepted) => boolean
          }
  )

  (
    @typedoc "A document showing address, either a passport, local ID card, or utility bill from a well-known utility company."
    @type additional_document :: %{optional(:back) => binary, optional(:front) => binary}
  )

  (
    @typedoc "Details on the legal guardian's or authorizer's acceptance of the required Stripe agreements."
    @type additional_tos_acceptances :: %{optional(:account) => account}
  )

  (
    @typedoc "The individual's primary address."
    @type address :: %{
            optional(:city) => binary,
            optional(:country) => binary,
            optional(:line1) => binary,
            optional(:line2) => binary,
            optional(:postal_code) => binary,
            optional(:state) => binary
          }
  )

  (
    @typedoc "The Kana variation of the person's address (Japan only)."
    @type address_kana :: %{
            optional(:city) => binary,
            optional(:country) => binary,
            optional(:line1) => binary,
            optional(:line2) => binary,
            optional(:postal_code) => binary,
            optional(:state) => binary,
            optional(:town) => binary
          }
  )

  (
    @typedoc "The Kanji variation of the company's primary address (Japan only)."
    @type address_kanji :: %{
            optional(:city) => binary,
            optional(:country) => binary,
            optional(:line1) => binary,
            optional(:line2) => binary,
            optional(:postal_code) => binary,
            optional(:state) => binary,
            optional(:town) => binary
          }
  )

  (
    @typedoc "The location where the business is administered."
    @type administrative_address :: %{
            optional(:city) => binary,
            optional(:country) => binary,
            optional(:line1) => binary,
            optional(:line2) => binary,
            optional(:postal_code) => binary,
            optional(:state) => binary
          }
  )

  (
    @typedoc "The bank account this token will represent."
    @type bank_account :: %{
            optional(:account_holder_name) => binary,
            optional(:account_holder_type) => :company | :individual,
            optional(:account_number) => binary,
            optional(:account_type) => :checking | :futsu | :savings | :toza,
            optional(:country) => binary,
            optional(:currency) => binary,
            optional(:payment_method) => binary,
            optional(:routing_number) => binary
          }
  )

  (
    @typedoc nil
    @type card :: %{
            optional(:address_city) => binary,
            optional(:address_country) => binary,
            optional(:address_line1) => binary,
            optional(:address_line2) => binary,
            optional(:address_state) => binary,
            optional(:address_zip) => binary,
            optional(:currency) => binary,
            optional(:cvc) => binary,
            optional(:exp_month) => binary,
            optional(:exp_year) => binary,
            optional(:name) => binary,
            optional(:networks) => networks,
            optional(:number) => binary
          }
  )

  (
    @typedoc "Information about the company or business."
    @type company :: %{
            optional(:address) => address,
            optional(:address_kana) => address_kana,
            optional(:address_kanji) => address_kanji,
            optional(:administrative_address) => administrative_address,
            optional(:directors_provided) => boolean,
            optional(:directorship_declaration) => directorship_declaration,
            optional(:executives_provided) => boolean,
            optional(:export_license_id) => binary,
            optional(:export_purpose_code) => binary,
            optional(:name) => binary,
            optional(:name_kana) => binary,
            optional(:name_kanji) => binary,
            optional(:owners_provided) => boolean,
            optional(:ownership_declaration) => ownership_declaration,
            optional(:ownership_declaration_shown_and_signed) => boolean,
            optional(:ownership_exemption_reason) =>
              :qualified_entity_exceeds_ownership_threshold | :qualifies_as_financial_institution,
            optional(:phone) => binary,
            optional(:physical_address) => physical_address,
            optional(:principal_place_of_business) => principal_place_of_business,
            optional(:registration_date) => registration_date | binary,
            optional(:registration_number) => binary,
            optional(:representative_declaration) => representative_declaration,
            optional(:structure) =>
              :free_zone_establishment
              | :free_zone_llc
              | :government_instrumentality
              | :governmental_unit
              | :incorporated_non_profit
              | :incorporated_partnership
              | :limited_liability_partnership
              | :llc
              | :multi_member_llc
              | :private_company
              | :private_corporation
              | :private_partnership
              | :public_company
              | :public_corporation
              | :public_partnership
              | :registered_charity
              | :single_member_llc
              | :sole_establishment
              | :sole_proprietorship
              | :tax_exempt_government_instrumentality
              | :unincorporated_association
              | :unincorporated_non_profit
              | :unincorporated_partnership,
            optional(:tax_id) => binary,
            optional(:tax_id_registrar) => binary,
            optional(:vat_id) => binary,
            optional(:verification) => verification
          }
  )

  (
    @typedoc "One or more documents that demonstrate proof that this person is authorized to represent the company."
    @type company_authorization :: %{optional(:files) => list(binary | binary)}
  )

  (
    @typedoc "The updated CVC value this token represents."
    @type cvc_update :: %{optional(:cvc) => binary}
  )

  (
    @typedoc "This hash is used to attest that the directors information provided to Stripe is both current and correct."
    @type directorship_declaration :: %{
            optional(:date) => integer,
            optional(:ip) => binary,
            optional(:user_agent) => binary
          }
  )

  (
    @typedoc nil
    @type dob :: %{
            optional(:day) => integer,
            optional(:month) => integer,
            optional(:year) => integer
          }
  )

  (
    @typedoc "A document verifying the business."
    @type document :: %{optional(:back) => binary, optional(:front) => binary}
  )

  (
    @typedoc "Documents that may be submitted to satisfy various informational requests."
    @type documents :: %{
            optional(:company_authorization) => company_authorization,
            optional(:passport) => passport,
            optional(:visa) => visa
          }
  )

  (
    @typedoc "The persons ethnicity details"
    @type ethnicity_details :: %{
            optional(:ethnicity) =>
              list(
                :cuban
                | :hispanic_or_latino
                | :mexican
                | :not_hispanic_or_latino
                | :other_hispanic_or_latino
                | :prefer_not_to_answer
                | :puerto_rican
              ),
            optional(:ethnicity_other) => binary
          }
  )

  (
    @typedoc "Information about the person represented by the account."
    @type individual :: %{
            optional(:address) => address,
            optional(:address_kana) => address_kana,
            optional(:address_kanji) => address_kanji,
            optional(:dob) => dob | binary,
            optional(:email) => binary,
            optional(:first_name) => binary,
            optional(:first_name_kana) => binary,
            optional(:first_name_kanji) => binary,
            optional(:full_name_aliases) => list(binary) | binary,
            optional(:gender) => binary,
            optional(:id_number) => binary,
            optional(:id_number_secondary) => binary,
            optional(:last_name) => binary,
            optional(:last_name_kana) => binary,
            optional(:last_name_kanji) => binary,
            optional(:maiden_name) => binary,
            optional(:metadata) => %{optional(binary) => binary} | binary,
            optional(:phone) => binary,
            optional(:political_exposure) => :existing | :none,
            optional(:registered_address) => registered_address,
            optional(:relationship) => relationship,
            optional(:ssn_last_4) => binary,
            optional(:verification) => verification
          }
  )

  (
    @typedoc "Contains information about card networks used to process the payment."
    @type networks :: %{optional(:preferred) => :cartes_bancaires | :mastercard | :visa}
  )

  (
    @typedoc "This hash is used to attest that the beneficial owner information provided to Stripe is both current and correct."
    @type ownership_declaration :: %{
            optional(:date) => integer,
            optional(:ip) => binary,
            optional(:user_agent) => binary
          }
  )

  (
    @typedoc "One or more documents showing the person's passport page with photo and personal data."
    @type passport :: %{optional(:files) => list(binary | binary)}
  )

  (
    @typedoc "Information for the person this token represents."
    @type person :: %{
            optional(:additional_tos_acceptances) => additional_tos_acceptances,
            optional(:address) => address,
            optional(:address_kana) => address_kana,
            optional(:address_kanji) => address_kanji,
            optional(:dob) => dob | binary,
            optional(:documents) => documents,
            optional(:email) => binary,
            optional(:first_name) => binary,
            optional(:first_name_kana) => binary,
            optional(:first_name_kanji) => binary,
            optional(:full_name_aliases) => list(binary) | binary,
            optional(:gender) => binary,
            optional(:id_number) => binary,
            optional(:id_number_secondary) => binary,
            optional(:last_name) => binary,
            optional(:last_name_kana) => binary,
            optional(:last_name_kanji) => binary,
            optional(:maiden_name) => binary,
            optional(:metadata) => %{optional(binary) => binary} | binary,
            optional(:nationality) => binary,
            optional(:phone) => binary,
            optional(:political_exposure) => :existing | :none,
            optional(:registered_address) => registered_address,
            optional(:relationship) => relationship,
            optional(:ssn_last_4) => binary,
            optional(:us_cfpb_data) => us_cfpb_data,
            optional(:verification) => verification
          }
  )

  (
    @typedoc "A location where the business has a meaningful physical operating presence."
    @type physical_address :: %{
            optional(:city) => binary,
            optional(:country) => binary,
            optional(:line1) => binary,
            optional(:line2) => binary,
            optional(:postal_code) => binary,
            optional(:state) => binary
          }
  )

  (
    @typedoc "The PII this token represents."
    @type pii :: %{optional(:id_number) => binary}
  )

  (
    @typedoc "The primary location where the business conducts operations."
    @type principal_place_of_business :: %{
            optional(:city) => binary,
            optional(:country) => binary,
            optional(:line1) => binary,
            optional(:line2) => binary,
            optional(:postal_code) => binary,
            optional(:state) => binary
          }
  )

  (
    @typedoc "The persons race details"
    @type race_details :: %{
            optional(:race) =>
              list(
                :african_american
                | :american_indian_or_alaska_native
                | :asian
                | :asian_indian
                | :black_or_african_american
                | :chinese
                | :ethiopian
                | :filipino
                | :guamanian_or_chamorro
                | :haitian
                | :jamaican
                | :japanese
                | :korean
                | :native_hawaiian
                | :native_hawaiian_or_other_pacific_islander
                | :nigerian
                | :other_asian
                | :other_black_or_african_american
                | :other_pacific_islander
                | :prefer_not_to_answer
                | :samoan
                | :somali
                | :vietnamese
                | :white
              ),
            optional(:race_other) => binary
          }
  )

  (
    @typedoc "The individual's registered address."
    @type registered_address :: %{
            optional(:city) => binary,
            optional(:country) => binary,
            optional(:line1) => binary,
            optional(:line2) => binary,
            optional(:postal_code) => binary,
            optional(:state) => binary
          }
  )

  (
    @typedoc nil
    @type registration_date :: %{
            optional(:day) => integer,
            optional(:month) => integer,
            optional(:year) => integer
          }
  )

  (
    @typedoc "The relationship that this person has with the account's legal entity."
    @type relationship :: %{
            optional(:authorizer) => boolean,
            optional(:director) => boolean,
            optional(:executive) => boolean,
            optional(:legal_guardian) => boolean,
            optional(:owner) => boolean,
            optional(:percent_ownership) => number | binary,
            optional(:representative) => boolean,
            optional(:title) => binary
          }
  )

  (
    @typedoc "This hash is used to attest that the representative is authorized to act as the representative of their legal entity."
    @type representative_declaration :: %{
            optional(:date) => integer,
            optional(:ip) => binary,
            optional(:user_agent) => binary
          }
  )

  (
    @typedoc "Demographic data related to the person."
    @type us_cfpb_data :: %{
            optional(:ethnicity_details) => ethnicity_details,
            optional(:race_details) => race_details,
            optional(:self_identified_gender) => binary
          }
  )

  (
    @typedoc "The person's verification status."
    @type verification :: %{
            optional(:additional_document) => additional_document,
            optional(:document) => document
          }
  )

  (
    @typedoc "One or more documents showing the person's visa required for living in the country where they are residing."
    @type visa :: %{optional(:files) => list(binary | binary)}
  )

  (
    nil

    @doc "<p>Retrieves the token with the given ID.</p>\n\n#### Details\n\n * Method: `get`\n * Path: `/v1/tokens/{token}`\n"
    (
      @spec retrieve(
              token :: binary(),
              params :: %{optional(:expand) => list(binary)},
              opts :: Keyword.t()
            ) :: {:ok, Stripe.Token.t()} | {:error, Stripe.ApiErrors.t()} | {:error, term()}
      def retrieve(token, params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/tokens/{token}",
            [
              %{
                __struct__: OpenApiGen.Blueprint.Parameter,
                in: "path",
                name: "token",
                required: true,
                schema: %{
                  __struct__: OpenApiGen.Blueprint.Parameter.Schema,
                  any_of: [],
                  items: [],
                  name: "token",
                  properties: [],
                  title: nil,
                  type: "string"
                }
              }
            ],
            [token]
          )

        opts
        |> Stripe.Request.new_request()
        |> Stripe.Request.put_endpoint(path)
        |> Stripe.Request.put_params(params)
        |> Stripe.Request.put_method(:get)
        |> Stripe.Request.make_request()
      end
    )
  )

  (
    nil

    @doc "<p>Creates a single-use token that represents a bank account’s details.\nYou can use this token with any v1 API method in place of a bank account dictionary. You can only use this token once. To do so, attach it to a <a href=\"#accounts\">connected account</a> where <a href=\"/api/accounts/object#account_object-controller-requirement_collection\">controller.requirement_collection</a> is <code>application</code>, which includes Custom accounts.</p>\n\n#### Details\n\n * Method: `post`\n * Path: `/v1/tokens`\n"
    (
      @spec create(
              params :: %{
                optional(:account) => account,
                optional(:bank_account) => bank_account,
                optional(:card) => card | binary,
                optional(:customer) => binary,
                optional(:cvc_update) => cvc_update,
                optional(:expand) => list(binary),
                optional(:person) => person,
                optional(:pii) => pii
              },
              opts :: Keyword.t()
            ) :: {:ok, Stripe.Token.t()} | {:error, Stripe.ApiErrors.t()} | {:error, term()}
      def create(params \\ %{}, opts \\ []) do
        path = Stripe.OpenApi.Path.replace_path_params("/v1/tokens", [], [])

        opts
        |> Stripe.Request.new_request()
        |> Stripe.Request.put_endpoint(path)
        |> Stripe.Request.put_params(params)
        |> Stripe.Request.put_method(:post)
        |> Stripe.Request.make_request()
      end
    )
  )
end