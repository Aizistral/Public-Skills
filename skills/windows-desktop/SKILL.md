---
name: windows-desktop
description: Drive the Windows desktop of the machine the agent runs on through its windows-mcp tools - launch applications, read the screen, click and type. Use for GUI testing, screenshots and visual checks on a Windows agent host.
---

# Driving a Windows desktop

The machine has one real screen, shared by every thread on it and by whoever sits at it. Its global instructions say when the screen is yours; work in the shell for everything that needs no window.

The tools belong to the MCP server `windows-mcp`. They finish loading after the session starts: when they are not listed yet, search for them by the server's name. When the search finds none, the server is not set up on this machine: tell the user, and point them to [SETUP.md](SETUP.md).

## Seeing

- `Screenshot` is the default look: an image with the cursor position and display size. Judge the state of a GUI from the image itself. Pixels of a full-screen image are screen coordinates; with `region=[left, top, right, bottom]` the reply names an origin to add to every image coordinate.
- `Snapshot` lists the open windows with their handles and stacking order, and the interactive elements with coordinates. Use it to find a window hidden behind another one, or to locate a control by name. Custom-rendered applications such as games expose no elements: there, work from screenshots and coordinates.
- `WaitFor` polls for a text, a window or an element inside one call.

## Acting

- `App` launches with `mode="launch"` and a Start Menu `name`, or with an absolute executable path, separate arguments and a working directory. A window started from the shell appears on the same desktop, behind the window in front.
- `App` with `mode="switch"` matches titles loosely and reports success for the nearest match. Among similar titles, confirm from a screenshot which window came forward, or minimise the one in front.
- `Click` and `Type` take `loc=[x, y]`; `Type` clicks there first, then types.
- `Shortcut` sends key combinations such as `ctrl+s`.
- Coordinates go stale when a window moves or resizes: take a fresh screenshot before the next click.

## Limits

- The shell and everything it starts run without elevation. A UAC prompt and the lock screen sit on a secure desktop that input cannot reach: ask the user to deal with them.
- While an agent drives the desktop, the server shows a glowing screen edge and cursor. A person who moves the mouse takes the desktop back, and further input calls are refused until they have been idle for ten seconds; `ControlStatus` tells who holds it.

## Finishing

Close the windows you opened. Ending a process with the `Process` tool or `Stop-Process` avoids a save prompt for content nobody needs. Then call `ControlStatus` with `release=true`.
