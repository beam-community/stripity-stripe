defmodule Stripe.OpenApi.Phases.BuildModules do
  @moduledoc false

  # Schemas whose generated module name would collide with a hand-written one in lib/stripe/.
  # "error" is the API error envelope, which would otherwise be generated as Stripe.Error and
  # clash with lib/stripe/error.ex. The spec's own x-stripeResource.class_name for it is
  # StripeErrorResponse, so defer to that rather than inventing a name.
  #
  # Deliberately a per-schema override and not a general "prefer class_name" rule: class_name
  # differs from the name derived here for 269 of 370 schemas, and 42 of its values are shared
  # by more than one schema, so a blanket rule would trade one collision for dozens.
  @renamed_schemas %{"error" => "stripe_error_response"}

  def run(blueprint, _options \\ []) do
    components =
      for {name, map} <- blueprint.source["components"]["schemas"],
          # map["x-stripeOperations"] != nil,
          map["x-resourceId"] != nil || map["x-stripeResource"] != nil || name == "api_errors",
          into: %{} do
        resource =
          (@renamed_schemas[name] || map["x-resourceId"] || name)
          |> String.split(".")
          |> Enum.map(&Macro.camelize/1)

        {name,
         %OpenApiGen.Blueprint.Schema{
           name: name,
           description: map["description"],
           operations:
             (map["x-stripeOperations"] || [])
             # see connect/account_test.exs
             |> Enum.uniq_by(& &1["method_name"])
             |> Enum.map(&%{&1 | "method_name" => Macro.underscore(&1["method_name"])}),
           # credo:disable-for-next-line Credo.Check.Warning.UnsafeToAtom
           module: Module.concat(["Stripe" | resource]),
           properties: map["properties"] || %{},
           expandable_fields:
             map
             |> Map.get("x-expandableFields", [])
             |> Enum.map(&String.to_atom/1)
         }}
      end

    {:ok, %{blueprint | components: components}}
  end
end
