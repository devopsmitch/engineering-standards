## Rails

Use together with the Ruby conventions.

- Use RESTful resources and the seven standard actions. A custom action often signals a missing resource.
- Keep controllers thin and put domain logic in models. Extract a concern or plain Ruby object only when the logic has a second caller or cannot be tested where it sits.
- Enforce invariants in the database as well as the model: `null: false`, foreign keys, unique indexes and check constraints.
- Write reversible migrations, never edit a merged migration, and commit `schema.rb` (or `structure.sql`).
- Keep SQL out of controllers and views. Put queries in scopes, and explain in a short comment why any raw SQL, `default_scope` or `unscoped` is needed.
- Store time in UTC. Use `Time.current` and `Date.current` for application time rather than `Time.now` and `Date.today`. RuboCop's `Rails/TimeZone` cop enforces this.
- Run background work through Active Job and make jobs idempotent.
- Send email through Action Mailer and provide a mailer preview.
- Use `rescue_from` for common controller error cases.
- Use `generates_token_for` (Rails 7.1 or later) or `signed_id` with `expires_in` for public links, never raw ids.
- Keep Brakeman and bundler-audit clean, with a reason for every ignore entry.
- Use `html_safe` and `raw` only on content that is escaped or passed through `sanitize`, and explain why in a short comment.
- Prefer FactoryBot factories over fixtures, as a deliberate exception to using framework defaults. Use shoulda-matchers only for simple associations and validations.
