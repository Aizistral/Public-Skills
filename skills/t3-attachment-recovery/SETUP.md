# Setting up `t3-attachment-recovery`

Read once by whoever installs the skill. An agent using the skill does not need this file.

- **Python 3** on the `PATH` as `python`. The helper uses the standard library only.
- **The skill folder under `~/.agents/skills`,** as a copy or a link: the skill runs its helper from `~/.agents/skills/t3-attachment-recovery/scripts/`.
- **The machine that holds the thread.** The helper reads T3 Code's own storage under `~/.t3/userdata`, so it recovers attachments of threads kept on the machine it runs on.
