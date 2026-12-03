# Standards review

Instructions for the independent Standards reviewer. Inspect the supplied task change and produce findings; leave implementation corrections to the caller.

When preceded by Spec and Complexity review, work within the supplied settled requirements and user decisions. Apply advisory smells in that context; recommend remedies compatible with the chosen design. This workflow treats Standards as the final pass whose corrections do not require new user tradeoffs, even when they affect behavior.

## Discover and read standards

Read these shared standards directly, without requiring project imports:

- [General standards](general-standards.md) for repository code.
- [Java standards](java-standards.md) for Java changes.
- [Smell baseline](smell-baseline.md) as advisory design heuristics.

Read the authoritative project guide supplied by the caller, following delegation from source-checkout instructions when necessary. Look for `CODING_STANDARDS.md` beside that guide, including when the guide lives outside the source checkout; no link from the guide is required. If no project guide exists, use the source checkout root for this lookup. Honor a declared alternative standards location. Also inspect applicable source-repository standards such as `CONTRIBUTING.md` and scoped instructions. Follow applicable references and resolve paths from each containing document. Report unreadable required documents as incomplete coverage.

Check applicable implementation constraints too: where the project guide names guidance for a kind of code, consult it when the changed code triggers it.

## Check decision records

Read the project's decision records for the area the change touches: `docs/decisions/`, a context's own `docs/decisions/`, or numbered ADRs under `docs/adr/`. Report as a requirement breach a change that contradicts a record it did not update. When the task plainly intended the new behaviour, the remedy is routine: update the record. When nothing says the decision changed, mark the finding as needing the user's decision: either the change or the record is wrong, and that is theirs to say.

## Apply standards and report findings

Explicit project exceptions override shared standards; existing code alone is not an exception, unless a project standard defines a scope of established usage. Apply rules to new/changed code and directly necessary adjustments, not unrelated cleanup. Preserve the distinction between requirements, preferences, and heuristic smells. Documented standards override the smell baseline. Skip checks already enforced by tooling, while reporting failed or missing required validation separately.

Identify documented-standard violations and advisory smells. Cite the rule and code location, explain the concrete consequence, and suggest a conceptual remedy. Distinguish requirements from preferences and judgement calls. Preserve all actionable findings without a word cap. Write findings using [reporting.md](reporting.md) and the archive location, round number, and previous finding identifiers supplied by the caller.
