# Copilot Guidelines

Purpose
- Provide clear, actionable rules for using the Copilot assistant in this repository.

Rules

1) Follow a strict Test-Driven Development (TDD) workflow
- Write failing tests first that capture the expected behavior or bug to fix.
- Run the test suite (or the focused tests) and confirm the new test fails.
- Implement the minimal, focused code required to make the test pass.
- Run tests again and confirm all relevant tests are green.
- Refactor the implementation for clarity and maintainability while keeping tests green.
- When refactoring, add or improve tests if coverage gaps become apparent.
- Commit small, atomic changes with a brief rationale for non-obvious decisions.

2) Include unit tests that are fast, deterministic, and meaningful
- Tests should be fast: keep unit tests isolated and avoid external networks or slow I/O.
- Tests must be deterministic: control randomness, time, and external dependencies.
- Aim for clear coverage of:
  - Core business logic and rules (the "what the app does").
  - Boundary and edge cases, including off-by-one and empty inputs.
  - Input validation and error pathways (invalid params, exceptions, bad data).
  - Authorization and authentication checks for protected behavior.
  - Database model behavior: validations, associations, scopes, and transactions.
  - Serialization/deserialization and API contract expectations.
  - Regression tests for previously reported bugs or vulnerabilities.
  - Any performance-critical logic (unit-level micro-benchmarks where appropriate).
- Use test doubles (mocks/stubs/fakes) for external services and long-running integration points.
- Prefer deterministic fixtures or factories with explicitly seeded data over randomly generated state.
- Use time-freezing or time-travel helpers for time-dependent behavior.
- Keep test setup/teardown minimal and idempotent; prefer transactional tests where supported.

Practical guidance (Rails/RSpec examples)
- Focused test workflow (example):
  1. Add or modify a spec under `spec/` that asserts the desired failing behavior.
  2. Run `bundle exec rspec spec/path/to_spec.rb` and confirm failure.
  3. Implement the smallest change in the codebase to satisfy the test.
  4. Run the focused spec until it passes, then run `bundle exec rspec` to ensure no regressions.
  5. Refactor and run the suite again.
- When testing models/controllers/jobs, keep tests isolated: stub external HTTP calls, use in-memory adapters where possible.

Speed & determinism tactics
- Avoid network calls and external APIs in unit tests; use VCR or stub HTTP clients when integration testing.
- Freeze time (`Timecop`, `ActiveSupport::Testing::TimeHelpers`) for time-dependent tests.
- Seed random number generators when randomness is necessary for a test.
- Use factories/fixtures predictably and avoid heavy fixture graphs that slow tests.
- Prefer `let`/`let!`/factory usage that is explicit and easy to understand.

CI and review expectations
- All tests must pass in CI for PRs to be merged.
- Include concise notes in the PR about test strategy when behavior is complex.
- Request a human review when changes affect production, sensitive data, or critical business logic.

If you'd like, I can tailor this to stricter rules (e.g., require 100% unit test coverage for new modules) or add CI enforcement examples. Tell me which parts to expand or change.