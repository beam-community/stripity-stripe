defmodule Stripe.SetupIntent do
  use Stripe.Entity

  @moduledoc "A SetupIntent guides you through the process of setting up and saving a customer's payment credentials for future payments.\nFor example, you can use a SetupIntent to set up and save your customer's card without immediately collecting a payment.\nLater, you can use [PaymentIntents](https://docs.stripe.com/api#payment_intents) to drive the payment flow.\n\nCreate a SetupIntent when you're ready to collect your customer's payment credentials.\nDon't maintain long-lived, unconfirmed SetupIntents because they might not be valid.\nThe SetupIntent transitions through multiple [statuses](https://docs.stripe.com/payments/intents#intent-statuses) as it guides\nyou through the setup process.\n\nSuccessful SetupIntents result in payment credentials that are optimized for future payments.\nFor example, cardholders in [certain regions](https://stripe.com/guides/strong-customer-authentication) might need to be run through\n[Strong Customer Authentication](https://docs.stripe.com/strong-customer-authentication) during payment method collection\nto streamline later [off-session payments](https://docs.stripe.com/payments/setup-intents).\nIf you use the SetupIntent with a [Customer](https://docs.stripe.com/api#setup_intent_object-customer),\nit automatically attaches the resulting payment method to that Customer after successful setup.\nWe recommend using SetupIntents or [setup_future_usage](https://docs.stripe.com/api#payment_intent_object-setup_future_usage) on\nPaymentIntents to save payment methods to prevent saving invalid or unoptimized payment methods.\n\nBy using SetupIntents, you can reduce friction for your customers, even as regulations change over time.\n\nRelated guide: [Setup Intents API](https://docs.stripe.com/payments/setup-intents)"
  (
    defstruct [
      :allowed_payment_method_types,
      :application,
      :attach_to_self,
      :automatic_payment_methods,
      :cancellation_reason,
      :client_secret,
      :created,
      :customer,
      :customer_account,
      :description,
      :excluded_payment_method_types,
      :flow_directions,
      :id,
      :last_setup_error,
      :latest_attempt,
      :livemode,
      :managed_payments,
      :mandate,
      :metadata,
      :next_action,
      :object,
      :on_behalf_of,
      :payment_method,
      :payment_method_configuration_details,
      :payment_method_options,
      :payment_method_types,
      :single_use_mandate,
      :status,
      :usage
    ]

    @typedoc "The `setup_intent` type.\n\n  * `allowed_payment_method_types` The list of payment method types to allow for this SetupIntent. Stripe will only use methods in this list when determining the payment methods to offer.\n  * `application` ID of the Connect application that created the SetupIntent.\n  * `attach_to_self` If present, the SetupIntent's payment method will be attached to the in-context Stripe Account.\n\nIt can only be used for this Stripe Account’s own money movement flows like InboundTransfer and OutboundTransfers. It cannot be set to true when setting up a PaymentMethod for a Customer, and defaults to false when attaching a PaymentMethod to a Customer.\n  * `automatic_payment_methods` Settings for dynamic payment methods compatible with this Setup Intent\n  * `cancellation_reason` Reason for cancellation of this SetupIntent, one of `abandoned`, `requested_by_customer`, or `duplicate`.\n  * `client_secret` The client secret of this SetupIntent. Used for client-side retrieval using a publishable key.\n\nThe client secret can be used to complete payment setup from your frontend. It should not be stored, logged, or exposed to anyone other than the customer. Make sure that you have TLS enabled on any page that includes the client secret.\n  * `created` Time at which the object was created. Measured in seconds since the Unix epoch.\n  * `customer` ID of the Customer this SetupIntent belongs to, if one exists.\n\nIf present, the SetupIntent's payment method will be attached to the Customer on successful setup. Payment methods attached to other Customers cannot be used with this SetupIntent.\n  * `customer_account` ID of the Account this SetupIntent belongs to, if one exists.\n\nIf present, the SetupIntent's payment method will be attached to the Account on successful setup. Payment methods attached to other Accounts cannot be used with this SetupIntent.\n  * `description` An arbitrary string attached to the object. Often useful for displaying to users.\n  * `excluded_payment_method_types` Payment method types that are excluded from this SetupIntent.\n  * `flow_directions` Indicates the directions of money movement for which this payment method is intended to be used.\n\nInclude `inbound` if you intend to use the payment method as the origin to pull funds from. Include `outbound` if you intend to use the payment method as the destination to send funds to. You can include both if you intend to use the payment method for both purposes.\n  * `id` Unique identifier for the object.\n  * `last_setup_error` The error encountered in the previous SetupIntent confirmation.\n  * `latest_attempt` The most recent SetupAttempt for this SetupIntent.\n  * `livemode` If the object exists in live mode, the value is `true`. If the object exists in test mode, the value is `false`.\n  * `managed_payments` \n  * `mandate` ID of the multi use Mandate generated by the SetupIntent.\n  * `metadata` Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format.\n  * `next_action` If present, this property tells you what actions you need to take in order for your customer to continue payment setup.\n  * `object` String representing the object's type. Objects of the same type share the same value.\n  * `on_behalf_of` The account (if any) for which the setup is intended.\n  * `payment_method` ID of the payment method used with this SetupIntent. If the payment method is `card_present` and isn't a digital wallet, then the [generated_card](https://docs.stripe.com/api/setup_attempts/object#setup_attempt_object-payment_method_details-card_present-generated_card) associated with the `latest_attempt` is attached to the Customer instead.\n  * `payment_method_configuration_details` Information about the [payment method configuration](https://docs.stripe.com/api/payment_method_configurations) used for this Setup Intent.\n  * `payment_method_options` Payment method-specific configuration for this SetupIntent.\n  * `payment_method_types` The list of payment method types (e.g. card) that this SetupIntent is allowed to set up. A list of valid payment method types can be found [here](https://docs.stripe.com/api/payment_methods/object#payment_method_object-type).\n  * `single_use_mandate` ID of the single_use Mandate generated by the SetupIntent.\n  * `status` [Status](https://docs.stripe.com/payments/intents#intent-statuses) of this SetupIntent, one of `requires_payment_method`, `requires_confirmation`, `requires_action`, `processing`, `canceled`, or `succeeded`.\n  * `usage` Indicates how the payment method is intended to be used in the future.\n\nUse `on_session` if you intend to only reuse the payment method when the customer is in your checkout flow. Use `off_session` if your customer may or may not be in your checkout flow. If not provided, this value defaults to `off_session`.\n"
    @type t :: %__MODULE__{
            allowed_payment_method_types: term | nil,
            application: (binary | Stripe.Application.t()) | nil,
            attach_to_self: boolean,
            automatic_payment_methods: term | nil,
            cancellation_reason: binary | nil,
            client_secret: binary | nil,
            created: integer,
            customer: (binary | Stripe.Customer.t() | Stripe.DeletedCustomer.t()) | nil,
            customer_account: binary | nil,
            description: binary | nil,
            excluded_payment_method_types: term | nil,
            flow_directions: term | nil,
            id: binary,
            last_setup_error: Stripe.ApiErrors.t() | nil,
            latest_attempt: (binary | Stripe.SetupAttempt.t()) | nil,
            livemode: boolean,
            managed_payments: term | nil,
            mandate: (binary | Stripe.Mandate.t()) | nil,
            metadata: term | nil,
            next_action: term | nil,
            object: binary,
            on_behalf_of: (binary | Stripe.Account.t()) | nil,
            payment_method: (binary | Stripe.PaymentMethod.t()) | nil,
            payment_method_configuration_details: term | nil,
            payment_method_options: term | nil,
            payment_method_types: term,
            single_use_mandate: (binary | Stripe.Mandate.t()) | nil,
            status: binary,
            usage: binary
          }
  )

  (
    @typedoc "If this is a `acss_debit` SetupIntent, this sub-hash contains details about the ACSS Debit payment method options."
    @type acss_debit :: %{
            optional(:currency) => :cad | :usd,
            optional(:mandate_options) => mandate_options,
            optional(:verification_method) => :automatic | :instant | :microdeposits
          }
  )

  (
    @typedoc nil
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
    @typedoc "If this is an `au_becs_debit` PaymentMethod, this hash contains details about the bank account."
    @type au_becs_debit :: %{optional(:account_number) => binary, optional(:bsb_number) => binary}
  )

  (
    @typedoc "When you enable this parameter, this SetupIntent accepts payment methods that you enable in the Dashboard and that are compatible with its other parameters."
    @type automatic_payment_methods :: %{
            optional(:allow_redirects) => :always | :never,
            optional(:enabled) => boolean
          }
  )

  (
    @typedoc "If this is a `bacs_debit` PaymentMethod, this hash contains details about the Bacs Direct Debit bank account."
    @type bacs_debit :: %{optional(:account_number) => binary, optional(:sort_code) => binary}
  )

  (
    @typedoc "Billing information associated with the PaymentMethod that may be used or required by particular types of payment methods."
    @type billing_details :: %{
            optional(:address) => address | binary,
            optional(:email) => binary | binary,
            optional(:name) => binary | binary,
            optional(:phone) => binary | binary,
            optional(:tax_id) => binary
          }
  )

  (
    @typedoc "If this is a `blik` PaymentMethod, this hash contains details about the BLIK payment method."
    @type blik :: %{optional(:code) => binary, optional(:mandate_options) => mandate_options}
  )

  (
    @typedoc "If this is a `boleto` PaymentMethod, this hash contains details about the Boleto payment method."
    @type boleto :: %{optional(:tax_id) => binary}
  )

  (
    @typedoc "Configuration for any card setup attempted on this SetupIntent."
    @type card :: %{
            optional(:mandate_options) => mandate_options,
            optional(:moto) => boolean,
            optional(:network) =>
              :amex
              | :cartes_bancaires
              | :diners
              | :discover
              | :eftpos_au
              | :girocard
              | :interac
              | :jcb
              | :link
              | :mastercard
              | :unionpay
              | :unknown
              | :visa,
            optional(:request_three_d_secure) => :any | :automatic | :challenge,
            optional(:setup_credential_usage) => :installment | :recurring | :unscheduled,
            optional(:three_d_secure) => three_d_secure
          }
  )

  (
    @typedoc "Cartes Bancaires-specific 3DS fields."
    @type cartes_bancaires :: %{
            optional(:cb_avalgo) => :"0" | :"1" | :"2" | :"3" | :"4" | :A,
            optional(:cb_exemption) => binary,
            optional(:cb_score) => integer
          }
  )

  (
    @typedoc nil
    @type created :: %{
            optional(:gt) => integer,
            optional(:gte) => integer,
            optional(:lt) => integer,
            optional(:lte) => integer
          }
  )

  (
    @typedoc "This hash contains details about the customer acceptance of the Mandate."
    @type customer_acceptance :: %{
            optional(:accepted_at) => integer,
            optional(:offline) => map(),
            optional(:online) => online,
            optional(:type) => :offline | :online
          }
  )

  (
    @typedoc "Customer's date of birth"
    @type dob :: %{
            optional(:day) => integer,
            optional(:month) => integer,
            optional(:year) => integer
          }
  )

  (
    @typedoc "If this is an `eps` PaymentMethod, this hash contains details about the EPS payment method."
    @type eps :: %{
            optional(:bank) =>
              :arzte_und_apotheker_bank
              | :austrian_anadi_bank_ag
              | :bank_austria
              | :bankhaus_carl_spangler
              | :bankhaus_schelhammer_und_schattera_ag
              | :bawag_psk_ag
              | :bks_bank_ag
              | :brull_kallmus_bank_ag
              | :btv_vier_lander_bank
              | :capital_bank_grawe_gruppe_ag
              | :deutsche_bank_ag
              | :dolomitenbank
              | :easybank_ag
              | :erste_bank_und_sparkassen
              | :hypo_alpeadriabank_international_ag
              | :hypo_bank_burgenland_aktiengesellschaft
              | :hypo_noe_lb_fur_niederosterreich_u_wien
              | :hypo_oberosterreich_salzburg_steiermark
              | :hypo_tirol_bank_ag
              | :hypo_vorarlberg_bank_ag
              | :marchfelder_bank
              | :oberbank_ag
              | :raiffeisen_bankengruppe_osterreich
              | :schoellerbank_ag
              | :sparda_bank_wien
              | :volksbank_gruppe
              | :volkskreditbank_ag
              | :vr_bank_braunau
          }
  )

  (
    @typedoc "Provide filters for the linked accounts that the customer can select for the payment method."
    @type filters :: %{optional(:account_subcategories) => list(:checking | :savings)}
  )

  (
    @typedoc "Additional fields for Financial Connections Session creation"
    @type financial_connections :: %{
            optional(:filters) => filters,
            optional(:permissions) =>
              list(:balances | :ownership | :payment_method | :transactions),
            optional(:prefetch) => list(:balances | :ownership | :transactions),
            optional(:return_url) => binary
          }
  )

  (
    @typedoc "If this is an `fpx` PaymentMethod, this hash contains details about the FPX payment method."
    @type fpx :: %{
            optional(:account_holder_type) => :company | :individual,
            optional(:bank) =>
              :affin_bank
              | :agrobank
              | :alliance_bank
              | :ambank
              | :bank_islam
              | :bank_muamalat
              | :bank_of_china
              | :bank_rakyat
              | :bnp_paribas
              | :bsn
              | :cimb
              | :citibank
              | :deutsche_bank
              | :hong_leong_bank
              | :hsbc
              | :kfh
              | :maybank2e
              | :maybank2u
              | :mbsb_bank
              | :ocbc
              | :pb_enterprise
              | :public_bank
              | :rhb
              | :standard_chartered
              | :uob
          }
  )

  (
    @typedoc "If this is an `ideal` PaymentMethod, this hash contains details about the iDEAL payment method."
    @type ideal :: %{
            optional(:bank) =>
              :abn_amro
              | :adyen
              | :asn_bank
              | :bunq
              | :buut
              | :finom
              | :handelsbanken
              | :ing
              | :knab
              | :mollie
              | :moneyou
              | :n26
              | :nn
              | :rabobank
              | :regiobank
              | :revolut
              | :sns_bank
              | :triodos_bank
              | :van_lanschot
              | :yoursafe
          }
  )

  (
    @typedoc "If this is a `klarna` PaymentMethod, this hash contains details about the Klarna payment method."
    @type klarna :: %{optional(:dob) => dob}
  )

  (
    @typedoc "If this is a `link` PaymentMethod, this sub-hash contains details about the Link payment method options (Link is also known as Onelink in the UK)."
    @type link :: %{optional(:persistent_token) => binary}
  )

  (
    @typedoc nil
    @type mandate_data :: %{optional(:customer_acceptance) => customer_acceptance}
  )

  (
    @typedoc "Additional fields for Mandate creation"
    @type mandate_options :: %{
            optional(:custom_mandate_url) => binary | binary,
            optional(:default_for) => list(:invoice | :subscription),
            optional(:interval_description) => binary,
            optional(:payment_schedule) => :combined | :interval | :sporadic,
            optional(:transaction_type) => :business | :personal
          }
  )

  (
    @typedoc "If this is a `naver_pay` PaymentMethod, this hash contains details about the Naver Pay payment method."
    @type naver_pay :: %{optional(:funding) => :card | :points}
  )

  (
    @typedoc "Network specific 3DS fields. Network specific arguments require an\nexplicit card brand choice. The parameter `payment_method_options.card.network``\nmust be populated accordingly"
    @type network_options :: %{optional(:cartes_bancaires) => cartes_bancaires}
  )

  (
    @typedoc "Additional fields for network related functions"
    @type networks :: %{optional(:requested) => list(:ach | :us_domestic_wire)}
  )

  (
    @typedoc "Describes the upcoming charge for this subscription."
    @type next_billing :: %{optional(:amount) => integer, optional(:date) => binary}
  )

  (
    @typedoc "If this is an nz_bank_account PaymentMethod, this hash contains details about the nz_bank_account payment method."
    @type nz_bank_account :: %{
            optional(:account_holder_name) => binary,
            optional(:account_number) => binary,
            optional(:bank_code) => binary,
            optional(:branch_code) => binary,
            optional(:reference) => binary,
            optional(:suffix) => binary
          }
  )

  (
    @typedoc "On-demand details if setting up a payment method for on-demand payments."
    @type on_demand :: %{
            optional(:average_amount) => integer,
            optional(:maximum_amount) => integer,
            optional(:minimum_amount) => integer,
            optional(:purchase_interval) => :day | :month | :week | :year,
            optional(:purchase_interval_count) => integer
          }
  )

  (
    @typedoc "If this is a Mandate accepted online, this hash contains details about the online acceptance."
    @type online :: %{optional(:ip_address) => binary, optional(:user_agent) => binary}
  )

  (
    @typedoc "If this is a `p24` PaymentMethod, this hash contains details about the P24 payment method."
    @type p24 :: %{
            optional(:bank) =>
              :alior_bank
              | :bank_millennium
              | :bank_nowy_bfg_sa
              | :bank_pekao_sa
              | :banki_spbdzielcze
              | :blik
              | :bnp_paribas
              | :boz
              | :citi_handlowy
              | :credit_agricole
              | :envelobank
              | :etransfer_pocztowy24
              | :getin_bank
              | :ideabank
              | :ing
              | :inteligo
              | :mbank_mtransfer
              | :nest_przelew
              | :noble_pay
              | :pbac_z_ipko
              | :plus_bank
              | :santander_przelew24
              | :tmobile_usbugi_bankowe
              | :toyota_bank
              | :velobank
              | :volkswagen_bank
          }
  )

  (
    @typedoc "When included, this hash creates a PaymentMethod that is set as the [`payment_method`](https://docs.stripe.com/api/setup_intents/object#setup_intent_object-payment_method)\nvalue in the SetupIntent."
    @type payment_method_data :: %{
            optional(:sofort) => sofort,
            optional(:customer_balance) => map(),
            optional(:satispay) => map(),
            optional(:boleto) => boleto,
            optional(:alipay) => map(),
            optional(:au_becs_debit) => au_becs_debit,
            optional(:amazon_pay) => map(),
            optional(:metadata) => %{optional(binary) => binary},
            optional(:bizum) => map(),
            optional(:scalapay) => map(),
            optional(:sunbit) => map(),
            optional(:bancontact) => map(),
            optional(:interac_present) => map(),
            optional(:upi) => upi,
            optional(:bacs_debit) => bacs_debit,
            optional(:affirm) => map(),
            optional(:billing_details) => billing_details,
            optional(:mobilepay) => map(),
            optional(:pay_by_bank) => map(),
            optional(:nz_bank_account) => nz_bank_account,
            optional(:grabpay) => map(),
            optional(:eps) => eps,
            optional(:billie) => map(),
            optional(:ideal) => ideal,
            optional(:pix) => map(),
            optional(:giropay) => map(),
            optional(:multibanco) => map(),
            optional(:revolut_pay) => map(),
            optional(:klarna) => klarna,
            optional(:sequra) => map(),
            optional(:mb_way) => map(),
            optional(:twint) => map(),
            optional(:naver_pay) => naver_pay,
            optional(:paypay) => map(),
            optional(:crypto) => map(),
            optional(:acss_debit) => acss_debit,
            optional(:payto) => payto,
            optional(:link) => map(),
            optional(:kr_card) => map(),
            optional(:konbini) => map(),
            optional(:blik) => map(),
            optional(:p24) => p24,
            optional(:paypal) => map(),
            optional(:fpx) => fpx,
            optional(:oxxo) => map(),
            optional(:paynow) => map(),
            optional(:alma) => map(),
            optional(:wechat_pay) => map(),
            optional(:promptpay) => map(),
            optional(:type) =>
              :acss_debit
              | :affirm
              | :afterpay_clearpay
              | :alipay
              | :alma
              | :amazon_pay
              | :au_becs_debit
              | :bacs_debit
              | :bancontact
              | :billie
              | :bizum
              | :blik
              | :boleto
              | :cashapp
              | :crypto
              | :customer_balance
              | :eps
              | :fpx
              | :giropay
              | :grabpay
              | :ideal
              | :kakao_pay
              | :klarna
              | :konbini
              | :kr_card
              | :link
              | :mb_way
              | :mobilepay
              | :multibanco
              | :naver_pay
              | :nz_bank_account
              | :oxxo
              | :p24
              | :pay_by_bank
              | :payco
              | :paynow
              | :paypal
              | :paypay
              | :payto
              | :pix
              | :promptpay
              | :revolut_pay
              | :samsung_pay
              | :satispay
              | :scalapay
              | :sepa_debit
              | :sequra
              | :sofort
              | :sunbit
              | :swish
              | :twint
              | :upi
              | :us_bank_account
              | :wechat_pay
              | :zip,
            optional(:samsung_pay) => map(),
            optional(:kakao_pay) => map(),
            optional(:radar_options) => radar_options,
            optional(:cashapp) => map(),
            optional(:sepa_debit) => sepa_debit,
            optional(:afterpay_clearpay) => map(),
            optional(:payco) => map(),
            optional(:allow_redisplay) => :always | :limited | :unspecified,
            optional(:us_bank_account) => us_bank_account,
            optional(:swish) => map(),
            optional(:zip) => map()
          }
  )

  (
    @typedoc "Payment method-specific configuration for this SetupIntent."
    @type payment_method_options :: %{
            optional(:acss_debit) => acss_debit,
            optional(:amazon_pay) => map(),
            optional(:bacs_debit) => bacs_debit,
            optional(:bizum) => map(),
            optional(:blik) => blik,
            optional(:card) => card,
            optional(:card_present) => map(),
            optional(:klarna) => klarna,
            optional(:link) => link,
            optional(:paypal) => paypal,
            optional(:payto) => payto,
            optional(:pix) => pix,
            optional(:sepa_debit) => sepa_debit,
            optional(:upi) => upi,
            optional(:us_bank_account) => us_bank_account
          }
  )

  (
    @typedoc "If this is a `paypal` PaymentMethod, this sub-hash contains details about the PayPal payment method options."
    @type paypal :: %{optional(:billing_agreement_id) => binary}
  )

  (
    @typedoc "If this is a `payto` SetupIntent, this sub-hash contains details about the PayTo payment method options."
    @type payto :: %{optional(:mandate_options) => mandate_options}
  )

  (
    @typedoc "If this is a `pix` SetupIntent, this sub-hash contains details about the Pix payment method options."
    @type pix :: %{optional(:mandate_options) => mandate_options}
  )

  (
    @typedoc "Options to configure Radar. See [Radar Session](https://docs.stripe.com/radar/radar-session) for more information."
    @type radar_options :: %{optional(:session) => binary}
  )

  (
    @typedoc "If this is a `sepa_debit` SetupIntent, this sub-hash contains details about the SEPA Debit payment method options."
    @type sepa_debit :: %{optional(:mandate_options) => mandate_options}
  )

  (
    @typedoc "If you populate this hash, this SetupIntent generates a `single_use` mandate after successful completion.\n\nSingle-use mandates are only valid for the following payment methods: `acss_debit`, `alipay`, `au_becs_debit`, `bacs_debit`, `bancontact`, `boleto`, `ideal`, `link`, `sepa_debit`, and `us_bank_account`."
    @type single_use :: %{optional(:amount) => integer, optional(:currency) => binary}
  )

  (
    @typedoc "If this is a `sofort` PaymentMethod, this hash contains details about the SOFORT payment method."
    @type sofort :: %{optional(:country) => :AT | :BE | :DE | :ES | :IT | :NL}
  )

  (
    @typedoc nil
    @type subscriptions :: %{
            optional(:interval) => :day | :month | :week | :year,
            optional(:interval_count) => integer,
            optional(:name) => binary,
            optional(:next_billing) => next_billing,
            optional(:reference) => binary
          }
  )

  (
    @typedoc "If 3D Secure authentication was performed with a third-party provider,\nthe authentication details to use for this setup."
    @type three_d_secure :: %{
            optional(:ares_trans_status) => :A | :C | :I | :N | :R | :U | :Y,
            optional(:cryptogram) => binary,
            optional(:electronic_commerce_indicator) => :"01" | :"02" | :"05" | :"06" | :"07",
            optional(:network_options) => network_options,
            optional(:requestor_challenge_indicator) => binary,
            optional(:transaction_id) => binary,
            optional(:version) => :"1.0.2" | :"2.1.0" | :"2.2.0" | :"2.3.0" | :"2.3.1"
          }
  )

  (
    @typedoc "If this is a `upi` PaymentMethod, this hash contains details about the UPI payment method."
    @type upi :: %{optional(:mandate_options) => mandate_options}
  )

  (
    @typedoc "If this is a `us_bank_account` SetupIntent, this sub-hash contains details about the US bank account payment method options."
    @type us_bank_account :: %{
            optional(:financial_connections) => financial_connections,
            optional(:mandate_options) => mandate_options,
            optional(:networks) => networks,
            optional(:verification_method) => :automatic | :instant | :microdeposits
          }
  )

  (
    nil

    @doc "<p>Returns a list of SetupIntents.</p>\n\n#### Details\n\n * Method: `get`\n * Path: `/v1/setup_intents`\n"
    (
      @spec list(
              params :: %{
                optional(:attach_to_self) => boolean,
                optional(:created) => created | integer,
                optional(:customer) => binary,
                optional(:customer_account) => binary,
                optional(:ending_before) => binary,
                optional(:expand) => list(binary),
                optional(:limit) => integer,
                optional(:payment_method) => binary,
                optional(:starting_after) => binary
              },
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.List.t(Stripe.SetupIntent.t())}
              | {:error, Stripe.ApiErrors.t()}
              | {:error, term()}
      def list(params \\ %{}, opts \\ []) do
        path = Stripe.OpenApi.Path.replace_path_params("/v1/setup_intents", [], [])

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

    @doc "<p>Retrieves the details of a SetupIntent that has previously been created. </p>\n\n<p>Client-side retrieval using a publishable key is allowed when the <code>client_secret</code> is provided in the query string. </p>\n\n<p>When retrieved with a publishable key, only a subset of properties will be returned. Please refer to the <a href=\"#setup_intent_object\">SetupIntent</a> object reference for more details.</p>\n\n#### Details\n\n * Method: `get`\n * Path: `/v1/setup_intents/{intent}`\n"
    (
      @spec retrieve(
              intent :: binary(),
              params :: %{optional(:client_secret) => binary, optional(:expand) => list(binary)},
              opts :: Keyword.t()
            ) :: {:ok, Stripe.SetupIntent.t()} | {:error, Stripe.ApiErrors.t()} | {:error, term()}
      def retrieve(intent, params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/setup_intents/{intent}",
            [
              %{
                __struct__: OpenApiGen.Blueprint.Parameter,
                in: "path",
                name: "intent",
                required: true,
                schema: %{
                  __struct__: OpenApiGen.Blueprint.Parameter.Schema,
                  any_of: [],
                  items: [],
                  name: "intent",
                  properties: [],
                  title: nil,
                  type: "string"
                }
              }
            ],
            [intent]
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

    @doc "<p>Creates a SetupIntent object.</p>\n\n<p>After you create the SetupIntent, attach a payment method and <a href=\"/docs/api/setup_intents/confirm\">confirm</a>\nit to collect any required permissions to charge the payment method later.</p>\n\n#### Details\n\n * Method: `post`\n * Path: `/v1/setup_intents`\n"
    (
      @spec create(
              params :: %{
                optional(:allowed_payment_method_types) =>
                  list(
                    :acss_debit
                    | :affirm
                    | :afterpay_clearpay
                    | :alipay
                    | :alma
                    | :amazon_pay
                    | :au_becs_debit
                    | :bacs_debit
                    | :bancontact
                    | :billie
                    | :bizum
                    | :blik
                    | :boku_promptpay
                    | :boleto
                    | :capchase_pay
                    | :card
                    | :card_present
                    | :cashapp
                    | :check_scan
                    | :click_to_pay
                    | :crypto
                    | :customer_balance
                    | :demo_pay
                    | :duitnow
                    | :dummy_auth_push
                    | :dummy_passthrough_card
                    | :edenred
                    | :eps
                    | :fpx
                    | :gcash
                    | :getbalance
                    | :gift_card
                    | :giropay
                    | :gopay
                    | :grabpay
                    | :id_bank_transfer
                    | :ideal
                    | :interac_present
                    | :kakao_pay
                    | :klarna
                    | :knet
                    | :konbini
                    | :kr_card
                    | :kr_market
                    | :kriya
                    | :link
                    | :mb_way
                    | :mobilepay
                    | :momo
                    | :mondu
                    | :multibanco
                    | :naver_pay
                    | :netbanking
                    | :ng_bank
                    | :ng_bank_transfer
                    | :ng_card
                    | :ng_market
                    | :ng_ussd
                    | :ng_wallet
                    | :nz_bank_account
                    | :octopus
                    | :oxxo
                    | :p24
                    | :paper_check
                    | :pay_by_bank
                    | :payco
                    | :paynow
                    | :paypal
                    | :paypay
                    | :payto
                    | :pix
                    | :promptpay
                    | :qris
                    | :rechnung
                    | :revolut_pay
                    | :samsung_pay
                    | :satispay
                    | :scalapay
                    | :sepa_debit
                    | :sequra
                    | :shop_pay
                    | :shopeepay
                    | :sofort
                    | :south_korea_market
                    | :stripe_balance
                    | :sunbit
                    | :swish
                    | :tamara
                    | :test_pay
                    | :touch_n_go
                    | :truemoney
                    | :twint
                    | :upi
                    | :us_bank_account
                    | :us_cash_voucher
                    | :vipps
                    | :wechat_pay
                    | :wero
                    | :zip
                  ),
                optional(:attach_to_self) => boolean,
                optional(:automatic_payment_methods) => automatic_payment_methods,
                optional(:confirm) => boolean,
                optional(:confirmation_token) => binary,
                optional(:customer) => binary,
                optional(:customer_account) => binary,
                optional(:description) => binary,
                optional(:excluded_payment_method_types) =>
                  list(
                    :acss_debit
                    | :affirm
                    | :afterpay_clearpay
                    | :alipay
                    | :alma
                    | :amazon_pay
                    | :au_becs_debit
                    | :bacs_debit
                    | :bancontact
                    | :billie
                    | :bizum
                    | :blik
                    | :boleto
                    | :card
                    | :cashapp
                    | :crypto
                    | :customer_balance
                    | :eps
                    | :fpx
                    | :giropay
                    | :grabpay
                    | :ideal
                    | :kakao_pay
                    | :klarna
                    | :konbini
                    | :kr_card
                    | :mb_way
                    | :mobilepay
                    | :multibanco
                    | :naver_pay
                    | :nz_bank_account
                    | :oxxo
                    | :p24
                    | :pay_by_bank
                    | :payco
                    | :paynow
                    | :paypal
                    | :paypay
                    | :payto
                    | :pix
                    | :promptpay
                    | :revolut_pay
                    | :samsung_pay
                    | :satispay
                    | :scalapay
                    | :sepa_debit
                    | :sequra
                    | :sofort
                    | :sunbit
                    | :swish
                    | :twint
                    | :upi
                    | :us_bank_account
                    | :wechat_pay
                    | :zip
                  ),
                optional(:expand) => list(binary),
                optional(:flow_directions) => list(:inbound | :outbound),
                optional(:mandate_data) => mandate_data | binary,
                optional(:metadata) => %{optional(binary) => binary},
                optional(:on_behalf_of) => binary,
                optional(:payment_method) => binary,
                optional(:payment_method_configuration) => binary,
                optional(:payment_method_data) => payment_method_data,
                optional(:payment_method_options) => payment_method_options,
                optional(:return_url) => binary,
                optional(:single_use) => single_use,
                optional(:usage) => :off_session | :on_session,
                optional(:use_stripe_sdk) => boolean
              },
              opts :: Keyword.t()
            ) :: {:ok, Stripe.SetupIntent.t()} | {:error, Stripe.ApiErrors.t()} | {:error, term()}
      def create(params \\ %{}, opts \\ []) do
        path = Stripe.OpenApi.Path.replace_path_params("/v1/setup_intents", [], [])

        opts
        |> Stripe.Request.new_request()
        |> Stripe.Request.put_endpoint(path)
        |> Stripe.Request.put_params(params)
        |> Stripe.Request.put_method(:post)
        |> Stripe.Request.make_request()
      end
    )
  )

  (
    nil

    @doc "<p>Updates a SetupIntent object.</p>\n\n#### Details\n\n * Method: `post`\n * Path: `/v1/setup_intents/{intent}`\n"
    (
      @spec update(
              intent :: binary(),
              params :: %{
                optional(:allowed_payment_method_types) =>
                  list(
                    :acss_debit
                    | :affirm
                    | :afterpay_clearpay
                    | :alipay
                    | :alma
                    | :amazon_pay
                    | :au_becs_debit
                    | :bacs_debit
                    | :bancontact
                    | :billie
                    | :bizum
                    | :blik
                    | :boku_promptpay
                    | :boleto
                    | :capchase_pay
                    | :card
                    | :card_present
                    | :cashapp
                    | :check_scan
                    | :click_to_pay
                    | :crypto
                    | :customer_balance
                    | :demo_pay
                    | :duitnow
                    | :dummy_auth_push
                    | :dummy_passthrough_card
                    | :edenred
                    | :eps
                    | :fpx
                    | :gcash
                    | :getbalance
                    | :gift_card
                    | :giropay
                    | :gopay
                    | :grabpay
                    | :id_bank_transfer
                    | :ideal
                    | :interac_present
                    | :kakao_pay
                    | :klarna
                    | :knet
                    | :konbini
                    | :kr_card
                    | :kr_market
                    | :kriya
                    | :link
                    | :mb_way
                    | :mobilepay
                    | :momo
                    | :mondu
                    | :multibanco
                    | :naver_pay
                    | :netbanking
                    | :ng_bank
                    | :ng_bank_transfer
                    | :ng_card
                    | :ng_market
                    | :ng_ussd
                    | :ng_wallet
                    | :nz_bank_account
                    | :octopus
                    | :oxxo
                    | :p24
                    | :paper_check
                    | :pay_by_bank
                    | :payco
                    | :paynow
                    | :paypal
                    | :paypay
                    | :payto
                    | :pix
                    | :promptpay
                    | :qris
                    | :rechnung
                    | :revolut_pay
                    | :samsung_pay
                    | :satispay
                    | :scalapay
                    | :sepa_debit
                    | :sequra
                    | :shop_pay
                    | :shopeepay
                    | :sofort
                    | :south_korea_market
                    | :stripe_balance
                    | :sunbit
                    | :swish
                    | :tamara
                    | :test_pay
                    | :touch_n_go
                    | :truemoney
                    | :twint
                    | :upi
                    | :us_bank_account
                    | :us_cash_voucher
                    | :vipps
                    | :wechat_pay
                    | :wero
                    | :zip
                  )
                  | binary,
                optional(:attach_to_self) => boolean,
                optional(:customer) => binary,
                optional(:customer_account) => binary,
                optional(:description) => binary,
                optional(:excluded_payment_method_types) =>
                  list(
                    :acss_debit
                    | :affirm
                    | :afterpay_clearpay
                    | :alipay
                    | :alma
                    | :amazon_pay
                    | :au_becs_debit
                    | :bacs_debit
                    | :bancontact
                    | :billie
                    | :bizum
                    | :blik
                    | :boleto
                    | :card
                    | :cashapp
                    | :crypto
                    | :customer_balance
                    | :eps
                    | :fpx
                    | :giropay
                    | :grabpay
                    | :ideal
                    | :kakao_pay
                    | :klarna
                    | :konbini
                    | :kr_card
                    | :mb_way
                    | :mobilepay
                    | :multibanco
                    | :naver_pay
                    | :nz_bank_account
                    | :oxxo
                    | :p24
                    | :pay_by_bank
                    | :payco
                    | :paynow
                    | :paypal
                    | :paypay
                    | :payto
                    | :pix
                    | :promptpay
                    | :revolut_pay
                    | :samsung_pay
                    | :satispay
                    | :scalapay
                    | :sepa_debit
                    | :sequra
                    | :sofort
                    | :sunbit
                    | :swish
                    | :twint
                    | :upi
                    | :us_bank_account
                    | :wechat_pay
                    | :zip
                  )
                  | binary,
                optional(:expand) => list(binary),
                optional(:flow_directions) => list(:inbound | :outbound),
                optional(:metadata) => %{optional(binary) => binary} | binary,
                optional(:payment_method) => binary,
                optional(:payment_method_configuration) => binary,
                optional(:payment_method_data) => payment_method_data,
                optional(:payment_method_options) => payment_method_options
              },
              opts :: Keyword.t()
            ) :: {:ok, Stripe.SetupIntent.t()} | {:error, Stripe.ApiErrors.t()} | {:error, term()}
      def update(intent, params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/setup_intents/{intent}",
            [
              %{
                __struct__: OpenApiGen.Blueprint.Parameter,
                in: "path",
                name: "intent",
                required: true,
                schema: %{
                  __struct__: OpenApiGen.Blueprint.Parameter.Schema,
                  any_of: [],
                  items: [],
                  name: "intent",
                  properties: [],
                  title: nil,
                  type: "string"
                }
              }
            ],
            [intent]
          )

        opts
        |> Stripe.Request.new_request()
        |> Stripe.Request.put_endpoint(path)
        |> Stripe.Request.put_params(params)
        |> Stripe.Request.put_method(:post)
        |> Stripe.Request.make_request()
      end
    )
  )

  (
    nil

    @doc "<p>You can cancel a SetupIntent object when it’s in one of these statuses: <code>requires_payment_method</code>, <code>requires_confirmation</code>, or <code>requires_action</code>. </p>\n\n<p>After you cancel it, setup is abandoned and any operations on the SetupIntent fail with an error. You can’t cancel the SetupIntent for a Checkout Session. <a href=\"/docs/api/checkout/sessions/expire\">Expire the Checkout Session</a> instead.</p>\n\n#### Details\n\n * Method: `post`\n * Path: `/v1/setup_intents/{intent}/cancel`\n"
    (
      @spec cancel(
              intent :: binary(),
              params :: %{
                optional(:cancellation_reason) =>
                  :abandoned | :duplicate | :requested_by_customer,
                optional(:expand) => list(binary)
              },
              opts :: Keyword.t()
            ) :: {:ok, Stripe.SetupIntent.t()} | {:error, Stripe.ApiErrors.t()} | {:error, term()}
      def cancel(intent, params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/setup_intents/{intent}/cancel",
            [
              %{
                __struct__: OpenApiGen.Blueprint.Parameter,
                in: "path",
                name: "intent",
                required: true,
                schema: %{
                  __struct__: OpenApiGen.Blueprint.Parameter.Schema,
                  any_of: [],
                  items: [],
                  name: "intent",
                  properties: [],
                  title: nil,
                  type: "string"
                }
              }
            ],
            [intent]
          )

        opts
        |> Stripe.Request.new_request()
        |> Stripe.Request.put_endpoint(path)
        |> Stripe.Request.put_params(params)
        |> Stripe.Request.put_method(:post)
        |> Stripe.Request.make_request()
      end
    )
  )

  (
    nil

    @doc "<p>Confirm that your customer intends to set up the current or\nprovided payment method. For example, you would confirm a SetupIntent\nwhen a customer hits the “Save” button on a payment method management\npage on your website.</p>\n\n<p>If the selected payment method does not require any additional\nsteps from the customer, the SetupIntent will transition to the\n<code>succeeded</code> status.</p>\n\n<p>Otherwise, it will transition to the <code>requires_action</code> status and\nsuggest additional actions via <code>next_action</code>. If setup fails,\nthe SetupIntent will transition to the\n<code>requires_payment_method</code> status or the <code>canceled</code> status if the\nconfirmation limit is reached.</p>\n\n#### Details\n\n * Method: `post`\n * Path: `/v1/setup_intents/{intent}/confirm`\n"
    (
      @spec confirm(
              intent :: binary(),
              params :: %{
                optional(:allowed_payment_method_types) =>
                  list(
                    :acss_debit
                    | :affirm
                    | :afterpay_clearpay
                    | :alipay
                    | :alma
                    | :amazon_pay
                    | :au_becs_debit
                    | :bacs_debit
                    | :bancontact
                    | :billie
                    | :bizum
                    | :blik
                    | :boku_promptpay
                    | :boleto
                    | :capchase_pay
                    | :card
                    | :card_present
                    | :cashapp
                    | :check_scan
                    | :click_to_pay
                    | :crypto
                    | :customer_balance
                    | :demo_pay
                    | :duitnow
                    | :dummy_auth_push
                    | :dummy_passthrough_card
                    | :edenred
                    | :eps
                    | :fpx
                    | :gcash
                    | :getbalance
                    | :gift_card
                    | :giropay
                    | :gopay
                    | :grabpay
                    | :id_bank_transfer
                    | :ideal
                    | :interac_present
                    | :kakao_pay
                    | :klarna
                    | :knet
                    | :konbini
                    | :kr_card
                    | :kr_market
                    | :kriya
                    | :link
                    | :mb_way
                    | :mobilepay
                    | :momo
                    | :mondu
                    | :multibanco
                    | :naver_pay
                    | :netbanking
                    | :ng_bank
                    | :ng_bank_transfer
                    | :ng_card
                    | :ng_market
                    | :ng_ussd
                    | :ng_wallet
                    | :nz_bank_account
                    | :octopus
                    | :oxxo
                    | :p24
                    | :paper_check
                    | :pay_by_bank
                    | :payco
                    | :paynow
                    | :paypal
                    | :paypay
                    | :payto
                    | :pix
                    | :promptpay
                    | :qris
                    | :rechnung
                    | :revolut_pay
                    | :samsung_pay
                    | :satispay
                    | :scalapay
                    | :sepa_debit
                    | :sequra
                    | :shop_pay
                    | :shopeepay
                    | :sofort
                    | :south_korea_market
                    | :stripe_balance
                    | :sunbit
                    | :swish
                    | :tamara
                    | :test_pay
                    | :touch_n_go
                    | :truemoney
                    | :twint
                    | :upi
                    | :us_bank_account
                    | :us_cash_voucher
                    | :vipps
                    | :wechat_pay
                    | :wero
                    | :zip
                  ),
                optional(:confirmation_token) => binary,
                optional(:expand) => list(binary),
                optional(:mandate_data) => mandate_data | binary | mandate_data,
                optional(:payment_method) => binary,
                optional(:payment_method_data) => payment_method_data,
                optional(:payment_method_options) => payment_method_options,
                optional(:return_url) => binary,
                optional(:use_stripe_sdk) => boolean
              },
              opts :: Keyword.t()
            ) :: {:ok, Stripe.SetupIntent.t()} | {:error, Stripe.ApiErrors.t()} | {:error, term()}
      def confirm(intent, params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/setup_intents/{intent}/confirm",
            [
              %{
                __struct__: OpenApiGen.Blueprint.Parameter,
                in: "path",
                name: "intent",
                required: true,
                schema: %{
                  __struct__: OpenApiGen.Blueprint.Parameter.Schema,
                  any_of: [],
                  items: [],
                  name: "intent",
                  properties: [],
                  title: nil,
                  type: "string"
                }
              }
            ],
            [intent]
          )

        opts
        |> Stripe.Request.new_request()
        |> Stripe.Request.put_endpoint(path)
        |> Stripe.Request.put_params(params)
        |> Stripe.Request.put_method(:post)
        |> Stripe.Request.make_request()
      end
    )
  )

  (
    nil

    @doc "<p>Verifies microdeposits on a SetupIntent object.</p>\n\n#### Details\n\n * Method: `post`\n * Path: `/v1/setup_intents/{intent}/verify_microdeposits`\n"
    (
      @spec verify_microdeposits(
              intent :: binary(),
              params :: %{
                optional(:amounts) => list(integer),
                optional(:descriptor_code) => binary,
                optional(:expand) => list(binary)
              },
              opts :: Keyword.t()
            ) :: {:ok, Stripe.SetupIntent.t()} | {:error, Stripe.ApiErrors.t()} | {:error, term()}
      def verify_microdeposits(intent, params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/setup_intents/{intent}/verify_microdeposits",
            [
              %{
                __struct__: OpenApiGen.Blueprint.Parameter,
                in: "path",
                name: "intent",
                required: true,
                schema: %{
                  __struct__: OpenApiGen.Blueprint.Parameter.Schema,
                  any_of: [],
                  items: [],
                  name: "intent",
                  properties: [],
                  title: nil,
                  type: "string"
                }
              }
            ],
            [intent]
          )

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