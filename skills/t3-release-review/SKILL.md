---
name: t3-release-review
description: Assess a stable T3 Code release against the installed version and identify changes relevant to the user's system and thread history. Use for release comparisons and whether an update is worthwhile.
---

# T3 release review

Give a personalized upgrade assessment. This task is read-only; installing updates or changing settings requires a separate request.

## Establish the comparison

- Use the requested stable release, or find the latest stable at [pingdotgg/t3code releases](https://github.com/pingdotgg/t3code/releases). Check release metadata and publication date. Scope the assessment to stable releases; exclude nightly and prerelease coverage.
- Verify the installed desktop app and running T3 server versions from current local evidence. Report any mismatch. Previous conversations are not evidence of what is installed now.
- Compare the installed version with the target, including intervening stable releases when versions were skipped. For a follow-up about another release, emphasize the newly added changes while retaining the verified installed baseline. If already current, say so.

## Determine personal relevance

Use T3's thread discovery/search and history-reading tools to sample recent work and relevant troubleshooting conversations. Read the actual discussions behind useful search hits. Combine that evidence with current system configuration; state gaps if either source is unavailable.

Establish the user's recurring interests from that evidence: the systems and providers they work with, how they delegate and review, where their merge requests live, and what has gone wrong for them before. Refresh these from current evidence each time.

Read official release notes, then linked PRs or source where applicability is unclear. For each important change, establish what changed, why it matters here, and any prerequisite or limitation. In particular:

- Distinguish T3-managed provider runtimes from independently installed ones; verify the active runtime and version when a bundled upgrade drives the recommendation.
- Separate a documented fix from a plausible benefit to a past incident. Similar symptoms alone do not establish that its root cause is fixed.
- Check affected versions and configuration before claiming a security fix applies. Keep performance figures tied to what was measured.
- Include removed behavior, changed defaults, compatibility constraints, and useful features requiring opt-in when relevant.

## Deliver the assessment

Lead with the installed-to-target versions and whether upgrading looks worthwhile. Rank the significant changes by practical value to this user, explaining the workflow connection in plain language. Include concise activation guidance where needed, relevant caveats, and low-relevance headlines only when their apparent importance warrants explaining why they do not apply.

Link official releases and supporting PRs beside claims; use thread links returned by T3 when citing personal history. Distinguish verified facts from inference and release-note assessment from hands-on testing. Finish when the user can judge the update without reading the full changelog.
