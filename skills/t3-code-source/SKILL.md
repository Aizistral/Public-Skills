---
name: t3-code-source
description: Read T3 Code's source from its GitHub repository. Use when analysing or explaining how T3 Code behaves under the hood.
---

# T3 Code source

T3 Code is open source at `pingdotgg/t3code` on GitHub. Answer questions about its behaviour from that repository, read at the tag of the installed version. The installed application holds only minified bundles of the same code.

## Version

Tags are `v<version>`, such as `v0.1.11`. The installed version is in the details of each machine's entry in the application's Environments settings; on Windows it is also the product version of the executable in `%LOCALAPPDATA%\Programs\t3code`. Machines can run different versions, so use the version of the machine the question is about.

## Reading

```bash
# List a directory at a tag
gh api "repos/pingdotgg/t3code/contents/apps/web/src?ref=v0.1.11" -q '.[].name'

# Fetch a file at a tag
gh api "repos/pingdotgg/t3code/contents/<path>?ref=v0.1.11" -H "Accept: application/vnd.github.raw"

# Find where an identifier or a UI string lives
gh api "search/code?q=<term>+repo:pingdotgg/t3code" -q '.items[].path'
```

When `gh` is missing or not signed in, tell the user, and point them to [SETUP.md](SETUP.md).

Code search covers the default branch only: use it to find paths, then read those paths at the tag. For a question that spans many files, clone the tag into a temporary folder and search it locally.

A string the user saw on screen is the fastest way in: search for it, then follow the code around it.

## Where things are

- `apps/web`: the interface, including the chat view and composer.
- `apps/server`: the server each machine runs.
- `apps/desktop`: the desktop application's shell.
- `packages/client-runtime`: how the application connects to environments, including retries and routes.
- `packages/contracts`: types shared between server and clients.

## Reporting

State the tag the answer was read from, and say when a conclusion comes from reading code rather than from running it.
