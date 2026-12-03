# Setting up `windows-desktop`

Read once by whoever installs the skill. An agent using the skill does not need this file.

The skill drives the desktop through the tools of [Windows-MCP](https://github.com/CursorTouch/Windows-MCP), an MCP server that runs on the Windows machine itself.

1. Install the server with [uv](https://docs.astral.sh/uv/), which puts `windows-mcp.exe` in `~/.local/bin`:

   ```powershell
   uv tool install windows-mcp
   ```

2. Register it with each agent under the name `windows-mcp`; the skill finds the tools by that name. For Claude Code:

   ```powershell
   claude mcp add --scope user windows-mcp -- windows-mcp serve
   ```

   For Codex, in `~/.codex/config.toml`:

   ```toml
   [mcp_servers.windows-mcp]
   command = 'windows-mcp'
   args = ["serve"]
   ```

   Give the full path to `windows-mcp.exe` when `~/.local/bin` is not on the `PATH` the agent starts with.

3. Say in the machine's global instructions when the screen belongs to an agent. The machine has one screen, and the skill sends the agent to those instructions for the answer: for example, only when a task says so, since the user is working at it.
