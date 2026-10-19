---
name: write-tests
description: Design and write high-signal functional tests that prove user flows and system stability without test bloat.
---

# Write Tests

AI tends to emit dozens of low-value micro-tests. Every test must earn its place.

## Level (bias to functional)

Pick the **highest level that pins the behavior and fails for exactly one reason.**

- **Functional** (default): drive inputs, assert observable flows, state transitions, and stability under errors.
- **Unit**: only for pure logic with many branches (parsers, money math, algorithms).
- **Integration**: when the risk is in the seams (db, HTTP, queues).
- **Acceptance**: sparingly, for critical user journeys.

## Rules

1. Match the repo: read 2–3 existing tests **of the same behavior type**, across every test source set, and copy their suite, harness, fixtures, and assertion style. A new harness or suite placement needs user sign-off. Java specifics: `java-engineering`.
2. List behaviors, not methods. Assert real outcomes, not mock interactions.
3. See every test fail on broken behavior before trusting it.

## Useless-test gate — flag, never delete without OK

Flag (with `file:line` and reason) tests that:
- assert on mocks/stubs, framework defaults, generated code, or trivial getters
- restate the implementation (change-detectors)
- are tautological or have no meaningful assertion
- snapshot large blobs no one reviews
- duplicate coverage a functional flow test already pins
