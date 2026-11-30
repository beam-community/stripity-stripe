defmodule Stripe.SourceTypeKlarna do
  use Stripe.Entity
  @moduledoc nil
  (
    defstruct [
      :background_image_url,
      :client_token,
      :first_name,
      :last_name,
      :locale,
      :logo_url,
      :page_title,
      :pay_later_asset_urls_descriptive,
      :pay_later_asset_urls_standard,
      :pay_later_name,
      :pay_later_redirect_url,
      :pay_now_asset_urls_descriptive,
      :pay_now_asset_urls_standard,
      :pay_now_name,
      :pay_now_redirect_url,
      :pay_over_time_asset_urls_descriptive,
      :pay_over_time_asset_urls_standard,
      :pay_over_time_name,
      :pay_over_time_redirect_url,
      :payment_method_categories,
      :purchase_country,
      :purchase_type,
      :redirect_url,
      :shipping_delay,
      :shipping_first_name,
      :shipping_last_name
    ]

    @typedoc "The `source_type_klarna` type.\n\n  * `background_image_url` \n  * `client_token` \n  * `first_name` \n  * `last_name` \n  * `locale` \n  * `logo_url` \n  * `page_title` \n  * `pay_later_asset_urls_descriptive` \n  * `pay_later_asset_urls_standard` \n  * `pay_later_name` \n  * `pay_later_redirect_url` \n  * `pay_now_asset_urls_descriptive` \n  * `pay_now_asset_urls_standard` \n  * `pay_now_name` \n  * `pay_now_redirect_url` \n  * `pay_over_time_asset_urls_descriptive` \n  * `pay_over_time_asset_urls_standard` \n  * `pay_over_time_name` \n  * `pay_over_time_redirect_url` \n  * `payment_method_categories` \n  * `purchase_country` \n  * `purchase_type` \n  * `redirect_url` \n  * `shipping_delay` \n  * `shipping_first_name` \n  * `shipping_last_name` \n"
    @type t :: %__MODULE__{
            background_image_url: binary,
            client_token: binary | nil,
            first_name: binary,
            last_name: binary,
            locale: binary,
            logo_url: binary,
            page_title: binary,
            pay_later_asset_urls_descriptive: binary,
            pay_later_asset_urls_standard: binary,
            pay_later_name: binary,
            pay_later_redirect_url: binary,
            pay_now_asset_urls_descriptive: binary,
            pay_now_asset_urls_standard: binary,
            pay_now_name: binary,
            pay_now_redirect_url: binary,
            pay_over_time_asset_urls_descriptive: binary,
            pay_over_time_asset_urls_standard: binary,
            pay_over_time_name: binary,
            pay_over_time_redirect_url: binary,
            payment_method_categories: binary,
            purchase_country: binary,
            purchase_type: binary,
            redirect_url: binary,
            shipping_delay: integer,
            shipping_first_name: binary,
            shipping_last_name: binary
          }
  )
end