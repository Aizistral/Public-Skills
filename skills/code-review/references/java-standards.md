# Java code standards

- **Question mutable objects** including non-final fields and classes. Immutability is the default; mutability must be earned and justified.
- **Explicitly mark interface methods public** - this is a hard rule, and it applies indiscriminately.
- **Use explicit multiline `if`/`else`** instead of ternary operators - hard rule.
- **Keep block bodies multiline** - hard rule. Put method and constructor statements on indented lines between the opening and closing braces, including trivial getters, delegating constructors, and empty bodies. Use the same layout for control-flow blocks and block-bodied lambdas, and put switch-case statements on separate lines.
- **Use enum for singletons** with a single `INSTANCE` constant, unless there is a tangible constraint that precludes that approach - in which case the second choice is a `static final` field with a private constructor, followed by remaining situational solutions. For our purposes a singleton is not just something that defines its present contract as such - this covers all classes that are only instantiated once, accept no arguments, and offer no current or solid future reason to want multiple copies of. Mere presence of an accessible constructor does not preclude a class from being identified as a singleton under this standard.
- **Favor `computeIfAbsent`** for maps, especially where method references can be used.
- Empty method bodies and constructors should contain a `// NO-OP` comment. This is an exception to the general comment policy.

Preserve behavior when applying preferences; identify cases where a suggested substitution would change semantics rather than applying it mechanically.
