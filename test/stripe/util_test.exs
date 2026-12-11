defmodule Stripe.UtilTest do
  use ExUnit.Case

  import Stripe.Util

  describe "object_name_to_module/1" do
    test "converts all object names to their proper modules" do
      assert object_name_to_module("account") == Stripe.Account
      assert object_name_to_module("application_fee") == Stripe.ApplicationFee
      assert object_name_to_module("fee_refund") == Stripe.FeeRefund
      assert object_name_to_module("bank_account") == Stripe.BankAccount
      assert object_name_to_module("card") == Stripe.Card
      assert object_name_to_module("coupon") == Stripe.Coupon
      assert object_name_to_module("customer") == Stripe.Customer
      assert object_name_to_module("dispute") == Stripe.Dispute
      assert object_name_to_module("event") == Stripe.Event
      assert object_name_to_module("external_account") == Stripe.ExternalAccount
      assert object_name_to_module("file") == Stripe.File
      assert object_name_to_module("invoice") == Stripe.Invoice
      assert object_name_to_module("invoiceitem") == Stripe.Invoiceitem
      assert object_name_to_module("line_item") == Stripe.LineItem
      assert object_name_to_module("list") == Stripe.List
      assert object_name_to_module("order") == Stripe.Order
      assert object_name_to_module("payment_intent") == Stripe.PaymentIntent
      assert object_name_to_module("payment_link") == Stripe.PaymentLink
      assert object_name_to_module("plan") == Stripe.Plan
      assert object_name_to_module("price") == Stripe.Price
      assert object_name_to_module("product") == Stripe.Product
      assert object_name_to_module("refund") == Stripe.Refund
      assert object_name_to_module("setup_intent") == Stripe.SetupIntent
      assert object_name_to_module("subscription") == Stripe.Subscription
      assert object_name_to_module("subscription_item") == Stripe.SubscriptionItem
      assert object_name_to_module("topup") == Stripe.Topup
      assert object_name_to_module("transfer") == Stripe.Transfer
      assert object_name_to_module("transfer_reversal") == Stripe.TransferReversal
      assert object_name_to_module("token") == Stripe.Token

      assert object_name_to_module("billing_portal.session") == Stripe.BillingPortal.Session
      assert object_name_to_module("checkout.session") == Stripe.Checkout.Session

      assert object_name_to_module("identity.verification_report") ==
               Stripe.Identity.VerificationReport

      assert object_name_to_module("identity.verification_session") ==
               Stripe.Identity.VerificationSession

      assert object_name_to_module("issuing.authorization") == Stripe.Issuing.Authorization
      assert object_name_to_module("issuing.card") == Stripe.Issuing.Card
      assert object_name_to_module("issuing.cardholder") == Stripe.Issuing.Cardholder
      assert object_name_to_module("issuing.transaction") == Stripe.Issuing.Transaction
      assert object_name_to_module("radar.early_fraud_warning") == Stripe.Radar.EarlyFraudWarning
      assert object_name_to_module("reporting.report_type") == Stripe.Reporting.ReportType
      assert object_name_to_module("reporting.report_run") == Stripe.Reporting.ReportRun
      assert object_name_to_module("tax_id") == Stripe.TaxId
      assert object_name_to_module("terminal.reader") == Stripe.Terminal.Reader
      assert object_name_to_module("terminal.location") == Stripe.Terminal.Location
      assert object_name_to_module("terminal.connection_token") == Stripe.Terminal.ConnectionToken
      assert object_name_to_module("test_helpers.test_clock") == Stripe.TestHelpers.TestClock
      assert object_name_to_module("usage_record") == Stripe.UsageRecord
      assert object_name_to_module("usage_record_summary") == Stripe.UsageRecordSummary
    end
  end

  describe "multipart_key/1" do
    test "handle all multipart keys" do
      assert multipart_key(:file) == :file
      assert multipart_key(:foo) == "foo"
      assert multipart_key("foo") == "foo"
    end
  end

  describe "object_name_to_module/1 edge cases" do
    test "capitalizes each underscore-separated segment" do
      assert object_name_to_module("subscription_schedule") == Stripe.SubscriptionSchedule
      assert object_name_to_module("billing_portal.configuration") == Stripe.BillingPortal.Configuration
    end

    test "raises for object names without a module" do
      assert_raise ArgumentError, fn -> object_name_to_module("definitely_not_a_stripe_object") end
    end
  end

  describe "module_to_string/1" do
    test "drops the Elixir prefix" do
      assert module_to_string(Stripe.Customer) == "Stripe.Customer"
      assert module_to_string(Stripe.Checkout.Session) == "Stripe.Checkout.Session"
    end
  end

  describe "map_keys_to_atoms/1" do
    test "converts only the top-level string keys" do
      assert map_keys_to_atoms(%{"id" => 1, "nested" => %{"object" => 2}}) == %{id: 1, nested: %{"object" => 2}}
    end

    test "leaves atom keys alone" do
      assert map_keys_to_atoms(%{:id => 1, "object" => 2}) == %{id: 1, object: 2}
    end

    test "raises for keys without an existing atom" do
      assert_raise ArgumentError, fn -> map_keys_to_atoms(%{"zzz_no_such_atom_stripity_util_test" => 1}) end
    end
  end

  describe "atomize_keys/1" do
    test "recursively atomizes maps, including inside lists" do
      input = %{"id" => "x", "data" => [%{"object" => "a"}, %{"object" => "b"}], "nested" => %{"url" => "u"}}

      assert atomize_keys(input) == %{
               id: "x",
               data: [%{object: "a"}, %{object: "b"}],
               nested: %{url: "u"}
             }
    end

    test "passes non-map values through" do
      assert atomize_keys("string") == "string"
      assert atomize_keys(1) == 1
      assert atomize_keys(nil) == nil
      assert atomize_keys([]) == []
      assert atomize_keys([1, "a", nil]) == [1, "a", nil]
    end

    test "keeps atom keys that are already atoms" do
      assert atomize_keys(%{id: %{"object" => 1}}) == %{id: %{object: 1}}
    end
  end

  describe "atomize_key/1" do
    test "converts strings to existing atoms and leaves other keys alone" do
      assert atomize_key("id") == :id
      assert atomize_key(:id) == :id
      assert atomize_key(1) == 1
    end

    test "raises for strings without an existing atom" do
      assert_raise ArgumentError, fn -> atomize_key("zzz_no_such_atom_stripity_util_test_2") end
    end
  end

  describe "normalize_id/1" do
    test "accepts ids and structs or maps with ids" do
      assert normalize_id("cus_1") == "cus_1"
      assert normalize_id(%{id: "cus_2"}) == "cus_2"
      assert normalize_id(%Stripe.Customer{id: "cus_3"}) == "cus_3"
    end

    test "raises when there is no id" do
      assert_raise FunctionClauseError, fn -> normalize_id(%{id: nil}) end
      assert_raise FunctionClauseError, fn -> normalize_id(nil) end
    end
  end

  describe "log_deprecation/1" do
    import ExUnit.CaptureLog
    require Stripe.Util

    def deprecated_function(msg), do: Stripe.Util.log_deprecation(msg)

    test "logs the calling function and message" do
      log = capture_log(fn -> deprecated_function("Use something else.") end)

      assert log =~ "[DEPRECATION]"
      assert log =~ "Stripe.UtilTest.deprecated_function/1"
      assert log =~ "Use something else."
    end
  end
end
