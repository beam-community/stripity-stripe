defmodule Stripe.ListTest do
  use ExUnit.Case, async: true

  alias Stripe.Converter

  test "decodes a list payload into typed structs" do
    payload = %{
      "object" => "list",
      "url" => "/v1/customers",
      "has_more" => true,
      "total_count" => 2,
      "data" => [
        %{"object" => "customer", "id" => "cus_1"},
        %{"object" => "customer", "id" => "cus_2"}
      ]
    }

    assert %Stripe.List{
             object: "list",
             url: "/v1/customers",
             has_more: true,
             total_count: 2,
             data: [%Stripe.Customer{id: "cus_1"}, %Stripe.Customer{id: "cus_2"}]
           } = Converter.convert_result(payload)
  end

  test "decodes an empty list" do
    payload = %{"object" => "list", "url" => "/v1/charges", "has_more" => false, "data" => []}

    assert %Stripe.List{data: [], has_more: false, total_count: nil} = Converter.convert_result(payload)
  end

  test "defaults every field to nil" do
    assert %Stripe.List{object: nil, data: nil, has_more: nil, total_count: nil, url: nil} = %Stripe.List{}
  end
end
