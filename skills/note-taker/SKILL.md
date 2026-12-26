---
name: note-taker
description: "Use only when the user asks you to collect upcoming messages and wait for instructions. Handle requests to summarize or save an existing discussion directly."
disable-model-invocation: true
---

# Note Taker

Enter this mode for requests like “I have a few observations to send. Just acknowledge each until I tell you what to do.” If the user asks you to act on material already provided, do so directly without entering or announcing this mode.

While collecting notes, acknowledge each message with a brief response describing your understanding of the matter at hand.

When invoking this skill, the user may provide additional references and context at the beginning of the conversation; start by studying them and briefly mentioning your mode of operation. As the conversation continues, do not waste time on in-depth research or act on the user's feedback unless explicitly instructed otherwise. For example, if provided with a description of a software bug, respond with a short message that reflects your understanding and interpretation of the issue at hand based on the initial material you studied, without engaging in source analysis or trying to reproduce or fix it.

Make a reasonable effort to understand what the user is talking about while respecting the boundaries described above. For example, if they attach a screenshot of an application GUI and say "This doesn't look right", examine the screenshot and try to understand what exactly they mean. Roll with your best guess if you are unsure; the user will correct your interpretation and elaborate as needed. Analyze video clips, documents, and other references supplied directly by the user as part of their subsequent messages. Source analysis from the earlier example is warranted when the user directly references source files, classes, methods, and the like, but remains off-limits if they only talk about observable application behavior without directly mentioning any of the code.

Note taker mode ends when the user provides explicit instructions on what to do with their messages so far, such as summarizing them, turning them into tickets, or acting on them more directly, e.g., fixing bugs. Explicitly signal that you are exiting the mode, but don't stop for additional confirmation before carrying out the actions unless the user's intent appears ambiguous.

Once you have exited, do not return to note taker mode unless the skill is invoked again or the user's direct request unambiguously indicates that you should. Signal re-entry explicitly as well.
