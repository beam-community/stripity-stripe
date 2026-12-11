defmodule Stripe.SearchResultTest do
  use ExUnit.Case, async: true

  alias Stripe.Converter

  test "decodes a search result payload into typed structs" do
    payload = %{
      "object" => "search_result",
      "url" => "/v1/customers/search",
      "has_more" => true,
      "next_page" => "page_2_token",
      "total_count" => 5,
      "data" => [%{"object" => "customer", "id" => "cus_1"}]
    }

    assert %Stripe.SearchResult{
             object: "search_result",
             url: "/v1/customers/search",
             has_more: true,
             next_page: "page_2_token",
             total_count: 5,
             data: [%Stripe.Customer{id: "cus_1"}]
           } = Converter.convert_result(payload)
  end

  test "decodes an exhausted search with no next page" do
    payload = %{
      "object" => "search_result",
      "url" => "/v1/customers/search",
      "has_more" => false,
      "next_page" => nil,
      "data" => []
    }

    assert %Stripe.SearchResult{data: [], has_more: false, next_page: nil} = Converter.convert_result(payload)
  end

  test "defaults every field to nil" do
    assert %Stripe.SearchResult{next_page: nil, data: nil, has_more: nil} = %Stripe.SearchResult{}
  end
end
