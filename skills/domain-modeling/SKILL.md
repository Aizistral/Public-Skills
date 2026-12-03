---
name: domain-modeling
description: Build and sharpen a project's domain model. Use when discussing codebase terminology, writing or editing a GLOSSARY.md, or recording or editing a decision record (ADR).
---

# Domain Modeling

Actively build and sharpen the project's domain model as you design. This is the *active* discipline: challenging terms, inventing edge-case scenarios, and writing the glossary and decisions down the moment they crystallise. (Merely *reading* `docs/GLOSSARY.md` for vocabulary is not this skill: that's a one-line habit any skill can do. This skill is for when you're changing the model, not just consuming it.)

## File structure

Most repos have a single context. Paths are relative to the project guide (`AGENTS.md` or `CLAUDE.md`), wherever that guide is kept:

```
/
├── docs/
│   ├── GLOSSARY.md
│   └── decisions/
│       ├── ORDER_STORAGE.md
│       └── WRITE_MODEL_DATABASE.md
└── src/
```

If `docs/GLOSSARY_MAP.md` exists, the repo has multiple contexts. The map points to where each one lives:

```
/
├── docs/
│   ├── GLOSSARY_MAP.md
│   └── decisions/                    ← system-wide decisions
├── src/
│   ├── ordering/
│   │   └── docs/
│   │       ├── GLOSSARY.md
│   │       └── decisions/           ← context-specific decisions
│   └── billing/
│       └── docs/
│           ├── GLOSSARY.md
│           └── decisions/
```

Create files lazily: only when you have something to write. If no `docs/GLOSSARY.md` exists, create one when the first term is resolved. If no `docs/decisions/` exists, create it when the first decision record is needed.

## During the session

### Challenge against the glossary

When the user uses a term that conflicts with the existing language in `docs/GLOSSARY.md`, call it out immediately. "Your glossary defines 'cancellation' as X, but you seem to mean Y. Which is it?"

### Sharpen fuzzy language

When the user uses vague or overloaded terms, propose a precise canonical term. "You're saying 'account': do you mean the Customer or the User? Those are different things."

### Discuss concrete scenarios

When domain relationships are being discussed, stress-test them with specific scenarios. Invent scenarios that probe edge cases and force the user to be precise about the boundaries between concepts.

### Cross-reference with code

When the user states how something works, check whether the code agrees. If you find a contradiction, surface it: "Your code cancels entire Orders, but you just said partial cancellation is possible. Which is right?"

### Update the glossary inline

When a term is resolved, update `docs/GLOSSARY.md` right there. Don't batch these up: capture them as they happen. Use the format in [GLOSSARY-FORMAT.md](./GLOSSARY-FORMAT.md).

`docs/GLOSSARY.md` should be totally devoid of implementation details. Do not treat `docs/GLOSSARY.md` as a spec, a scratch pad, or a repository for implementation decisions. It is a glossary and nothing else.

### Offer decision records sparingly

A **decision record** is the project's standing decision on one subject: one file per subject, rewritten in place when the decision changes. Where another skill says ADR, it means a decision record.

Only offer to record a decision when all three are true:

1. **Hard to reverse**: the cost of changing your mind later is meaningful
2. **Surprising without context**: a future reader will wonder "why did they do it this way?"
3. **The result of a real trade-off**: there were genuine alternatives and you picked one for specific reasons

If any of the three is missing, skip it. Use the format in [DECISION-RECORD-FORMAT.md](./DECISION-RECORD-FORMAT.md): it also says what a record leaves to tickets and code comments.

### Keep records current

A change to decided behaviour updates its record in the same change. When a change contradicts a record and nothing says the decision changed, tell the user before going on: either the change or the record is wrong, and that is theirs to say.

### Tell the project guide

Other agents meet the glossary and the records through the project guide (`AGENTS.md` or `CLAUDE.md`). When you create a project's glossary or its first record and the project has a guide, add the matching line to it, with the path the document has there:

```md
[Glossary](docs/GLOSSARY.md): the project's terms. Use them in code, tickets and documents.

[Decisions](docs/decisions/): one record per subject, stating what is decided now and why. Read the records for the area you change. A change to decided behaviour updates its record in the same change; say so when a change contradicts one.
```

A project without a guide gets nothing added.
