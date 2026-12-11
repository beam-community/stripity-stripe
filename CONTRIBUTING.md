# Contributing to stripity_stripe

Thanks for helping out! This guide covers what maintainers look for in a pull request.

## Before you start

- **Bugs and small fixes:** open a PR directly.
- **Large or architectural changes** (replacing a core dependency such as the HTTP client, new public API surface, behavior changes): open a [GitHub Discussion](https://github.com/beam-community/stripity-stripe/discussions) first. PRs that skip this step are usually closed and redirected there.

## Don't break existing users

Avoiding breaking changes is the maintainers' highest priority.

- Existing public functions keep their names, arities, and behavior.
- When a Stripe spec update renames or collides with an operation, keep the existing function pointing at its original endpoint and give the new operation a new name through the explicit operation mapping in the code generator.
- Don't remove or make optional a dependency that applications rely on (for example `hackney`).
- If a breaking change is unavoidable, mark it with `!` in the title (`feat!:`) or a `BREAKING CHANGE:` footer, and include migration notes in the PR description.

## Generated code

Most of `lib/generated` and `priv/openapi/spec3.sdk.json` is generated from Stripe's OpenAPI spec. **Do not edit these files by hand**; such PRs cannot be accepted.

- To change generated output, change the generator (`lib/openapi`) and regenerate with `make generate` (`mix stripe.generate` followed by `mix format`).
- To update to a new Stripe API version, use a tagged release of [stripe/openapi](https://github.com/stripe/openapi) and update `.latest-tag-stripe-openapi-sdk`.
- Keep the generated diff reviewable, and call out anything surprising in it.

## Before you open the PR

CI runs the following; please run them locally first:

```bash
mix deps.get
mix format --check-formatted
mix compile --warnings-as-errors
mix credo --strict
mix deps.unlock --check-unused
mix dialyzer
mix test
```

- Rebase on `main` and resolve conflicts. Failing CI and merge conflicts are the most common reasons a PR stalls.
- Tests run against [stripe-mock](https://github.com/stripe/stripe-mock) (see the README). Use `SKIP_STRIPE_MOCK_RUN=true mix test` if you run it yourself.
- `.github/workflows/*` and other files synced from [common-config](https://github.com/beam-community/common-config) are overwritten automatically. Propose changes there instead.

## Commits and PR titles

The PR title must follow [Conventional Commits](https://www.conventionalcommits.org/) (enforced by CI): `fix:`, `feat:`, `docs:`, `chore:`, `refactor:`, and so on, with `!` for breaking changes. Releases and the changelog are generated from these messages by release-please, so the type matters (`fix` = patch, `feat` = minor, `!` = major).

## Code conventions

- **Smallest useful diff.** Avoid incidental changes; reviewers will ask whether each one is required.
- **Options:** prefer an enum-style option (`response_as: :struct | :map | :raw`) over booleans.
- **No atoms from external data.** Don't convert Stripe-supplied strings into atoms or maintain hand-written lists of them.
- **Fail loudly on programmer errors.** An invalid option value should raise (for example `FunctionClauseError`); reserve `{:error, %Stripe.Error{}}` for runtime failures.
- **Keep `@spec` and `@doc` accurate.** If a return type or option changes, update both.
- **Supported Elixir.** `mix.exs` declares `elixir: "~> 1.11"`; don't use newer standard-library functions (for example `Kernel.then/2`).
- **Telemetry.**
  - Events are `[:stripe, :request, :start | :stop | :exception]`.
  - Metadata uses OpenTelemetry-style names (`http_method`, `http_url`, `http_status_code`, `http_retry_count`, ...).
  - Pass raw values and let handlers filter them.
  - Keep HTTP-level telemetry close to the HTTP client, not in Stripe-specific code.
- **Webhooks.** Verify the `stripe-signature` header before reading the body, and handle every return of `Plug.Conn.read_body/1`.

## Tests

- Bug fixes need a regression test that reproduces the reported problem. A fix that doesn't change the failing behavior will be sent back.
- Cover each new public branch or option.
- Detach telemetry handlers in `on_exit`, and restore any global config (such as `:http_module`) you change.
- Assert complete request URLs (scheme, host, path, and query), not only the path.

## Review etiquette

- Respond to every review comment, with a commit reference ("Done in abc1234") or a short reason for not changing it.
- Keep PRs focused; follow-up work can land separately.
- AI-assisted contributions are welcome, but you are responsible for verifying that they work.
- Maintainer time is limited, so reviews can take a while. If a PR stalls, offer to help fix CI or conflicts instead of only asking for an update.
