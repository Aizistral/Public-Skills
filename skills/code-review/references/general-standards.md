# General code standards

Apply to code intended for the project repository, not disposable task harnesses. Review new/changed code and directly necessary adjustments.

## Comments

Make sure comments are reserved for **why** the code does something, and minimize those that explain **what** or **how**. Avoid comments that just repeat what the code does, or fail to add substance where the purpose is self-explanatory.

A few notable exceptions to this rule include:

- Exported API documentation (with API boundaries as the project's standards define them). An API exists to enable use by external consumers - therefore, it should carefully document its intended contracts in a way that minimizes the neccessity for such consumers to examine the implementation.

- Genuinely obscure behavior, odd workarounds and unintuitive contracts. This can include not just why the code does its thing, but what the intended result of its execution is (in those cases where it may not be self-evident);

More specific standards, such as for concrete languages or frameworks, may define additional rules and exceptions around comments. In that case they take precedence over this generalized document.