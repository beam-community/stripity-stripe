defmodule Stripe.RefundTest do
  use Stripe.StripeCase, async: true

  test "charge refunds is listable" do
    assert {:ok, %Stripe.List{data: refunds}} = Stripe.Refund.list("ab123")
    assert_stripe_requested(:get, "/v1/charges/ab123/refunds")
    assert is_list(refunds)
    assert %Stripe.Refund{} = hd(refunds)
  end

  test "charge refund is retrievable" do
    assert {:ok, %Stripe.Refund{}} = Stripe.Refund.retrieve("ch123", "re_123")
    assert_stripe_requested(:get, "/v1/charges/ch123/refunds/re_123")
  end

  test "is listable without a charge" do
    assert {:ok, %Stripe.List{data: refunds}} = Stripe.Refund.list_all(%{limit: 3})
    assert_stripe_requested(:get, "/v1/refunds", query: %{limit: 3})
    assert %Stripe.Refund{} = hd(refunds)
  end

  test "is retrievable without a charge" do
    assert {:ok, %Stripe.Refund{}} = Stripe.Refund.retrieve_by_id("re_123")
    assert_stripe_requested(:get, "/v1/refunds/re_123")
  end

  test "is creatable" do
    assert {:ok, %Stripe.Refund{}} = Stripe.Refund.create(%{charge: "ch_123"})
    assert_stripe_requested(:post, "/v1/refunds")
  end

  test "is updateable" do
    assert {:ok, refund} = Stripe.Refund.update("re_123", %{metadata: %{foo: "bar"}})
    assert_stripe_requested(:post, "/v1/refunds/#{refund.id}")
  end

  test "is cancellable" do
    assert {:ok, refund} = Stripe.Refund.cancel("re_123")
    assert_stripe_requested(:post, "/v1/refunds/#{refund.id}/cancel")
  end
end
