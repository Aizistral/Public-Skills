# Combining modules

When several modules expose details their callers have to coordinate, consider one operation that hides those details. Choose how to test it according to what it depends on.

- **In-process computation or state.** Exercise the operation directly.
- **A local substitute exists.** Run it against a compatible database or in-memory filesystem in tests. Keep that choice private when callers have no reason to know about it.
- **A remote service you own.** Keep the rules in one place. Where substitution helps, describe the operations the caller needs and supply the network client in production and an in-memory implementation in tests.
- **A third-party service.** Pass in the client and simulate its responses in tests. Check that the simulation covers the relevant failure modes.

## Testing strategy: replace, don't layer

- Old unit tests on shallow modules become waste once tests at the deepened module's interface exist; delete them.
- Write new tests at the deepened module's interface. The **interface is the test surface**.
- Tests assert on observable outcomes through the interface, not internal state.
- Tests should survive internal refactors, since they describe behaviour, not implementation. If a test has to change when the implementation changes, it's testing past the interface.
