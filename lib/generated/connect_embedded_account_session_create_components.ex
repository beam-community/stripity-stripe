defmodule Stripe.ConnectEmbeddedAccountSessionCreateComponents do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [
      :account_management,
      :account_onboarding,
      :balance_report,
      :balances,
      :disputes_list,
      :documents,
      :financial_account,
      :financial_account_transactions,
      :instant_payouts_promotion,
      :issuing_card,
      :issuing_cards_list,
      :notification_banner,
      :payment_details,
      :payment_disputes,
      :payment_method_settings,
      :payments,
      :payout_details,
      :payout_reconciliation_report,
      :payouts,
      :payouts_list,
      :reporting_chart,
      :tax_registrations,
      :tax_settings,
      :terminal_hardware_orders,
      :terminal_hardware_shop
    ]

    @typedoc "The `connect_embedded_account_session_create_components` type.\n\n  * `account_management` \n  * `account_onboarding` \n  * `balance_report` \n  * `balances` \n  * `disputes_list` \n  * `documents` \n  * `financial_account` \n  * `financial_account_transactions` \n  * `instant_payouts_promotion` \n  * `issuing_card` \n  * `issuing_cards_list` \n  * `notification_banner` \n  * `payment_details` \n  * `payment_disputes` \n  * `payment_method_settings` \n  * `payments` \n  * `payout_details` \n  * `payout_reconciliation_report` \n  * `payouts` \n  * `payouts_list` \n  * `reporting_chart` \n  * `tax_registrations` \n  * `tax_settings` \n  * `terminal_hardware_orders` \n  * `terminal_hardware_shop` \n"
    @type t :: %__MODULE__{
            account_management: Stripe.ConnectEmbeddedAccountConfigClaim.t(),
            account_onboarding: Stripe.ConnectEmbeddedAccountConfigClaim.t(),
            balance_report: Stripe.ConnectEmbeddedBaseConfigClaim.t(),
            balances: Stripe.ConnectEmbeddedPayoutsConfig.t(),
            disputes_list: Stripe.ConnectEmbeddedDisputesListConfig.t(),
            documents: Stripe.ConnectEmbeddedBaseConfigClaim.t(),
            financial_account: Stripe.ConnectEmbeddedFinancialAccountConfigClaim.t(),
            financial_account_transactions:
              Stripe.ConnectEmbeddedFinancialAccountTransactionsConfigClaim.t(),
            instant_payouts_promotion: Stripe.ConnectEmbeddedInstantPayoutsPromotionConfig.t(),
            issuing_card: Stripe.ConnectEmbeddedIssuingCardConfigClaim.t(),
            issuing_cards_list: Stripe.ConnectEmbeddedIssuingCardsListConfigClaim.t(),
            notification_banner: Stripe.ConnectEmbeddedNotificationBannerConfig.t(),
            payment_details: Stripe.ConnectEmbeddedPaymentsConfigClaim.t(),
            payment_disputes: Stripe.ConnectEmbeddedPaymentDisputesConfig.t(),
            payment_method_settings: Stripe.ConnectEmbeddedPaymentMethodSettingsConfigClaim.t(),
            payments: Stripe.ConnectEmbeddedPaymentsConfigClaim.t(),
            payout_details: Stripe.ConnectEmbeddedBaseConfigClaim.t(),
            payout_reconciliation_report: Stripe.ConnectEmbeddedBaseConfigClaim.t(),
            payouts: Stripe.ConnectEmbeddedPayoutsConfig.t(),
            payouts_list: Stripe.ConnectEmbeddedBaseConfigClaim.t(),
            reporting_chart: Stripe.ConnectEmbeddedBaseConfig.t(),
            tax_registrations: Stripe.ConnectEmbeddedBaseConfigClaim.t(),
            tax_settings: Stripe.ConnectEmbeddedBaseConfigClaim.t(),
            terminal_hardware_orders: Stripe.ConnectEmbeddedBaseConfig.t(),
            terminal_hardware_shop: Stripe.ConnectEmbeddedBaseConfig.t()
          }
  )
end