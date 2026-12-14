---
name: codebase-design
description: Design or improve module interfaces, concentrate changes in one place and make behaviour testable through callers' existing entry points.
---

# Codebase design

Use the project's own names. Explain what callers need to know, where behaviour lives and what can be replaced. For example, say which service accepts a clock and how a test supplies a fixed time.

A deep module gives callers substantial behaviour through a small interface. Count everything callers must learn, including ordering, invariants, configuration, failures and performance constraints. Judge the work saved across callers and how many places a fix touches. Counting lines of code misses both.

## Design checks

- Look for details callers repeatedly coordinate. Can a function, class or service handle them once and expose a simpler operation?
- Imagine deleting it. If the complexity disappears, the extra layer may be redundant. If the same rules return in several callers, keeping them together has value.
- Test observable behaviour through the same interface callers use. Keep internal collaborators private. If tests must reach inside, reconsider the shape of the interface.
- Introduce a way to substitute a dependency where something actually varies. Name both implementations and explain where the choice is made.

## Designing for testability

Good interfaces make testing natural:

1. **Accept dependencies, don't create them.**

   ```typescript
   // Testable
   function processOrder(order, paymentGateway) {}

   // Hard to test
   function processOrder(order) {
     const gateway = new StripeGateway();
   }
   ```

2. **Return results, don't produce side effects.**

   ```typescript
   // Testable
   function calculateDiscount(cart): Discount {}

   // Hard to test
   function applyDiscount(cart): void {
     cart.total -= discount;
   }
   ```

3. **Small surface area.** Fewer methods = fewer tests needed. Fewer params = simpler test setup.

## Combining modules

When several modules expose details their callers have to coordinate, consider one operation that hides those details. Choose how to test it according to what it depends on.

- **In-process computation or state.** Exercise the operation directly.
- **A local substitute exists.** Run it against a compatible database or in-memory filesystem in tests. Keep that choice private when callers have no reason to know about it.
- **A remote service you own.** Keep the rules in one place. Where substitution helps, describe the operations the caller needs and supply the network client in production and an in-memory implementation in tests.
- **A third-party service.** Pass in the client and simulate its responses in tests. Check that the simulation covers the relevant failure modes.

When combining modules, test the outcomes callers observe. Replace redundant tests of internal steps once the new tests cover the same behaviour, including failures.
