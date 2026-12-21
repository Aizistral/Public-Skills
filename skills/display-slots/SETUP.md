# Display slots on a machine

How to set the `slot` command up on a Linux machine, and how a slot is built, for when one misbehaves. Using slots is in [SKILL.md](SKILL.md).

## Setting up

Needs `Xvfb`, `openbox`, `xprop`, `setxkbmap`, `xdotool`, ImageMagick's `import`, a systemd user session and, for GPU rendering, whatever the machine's renderers call.

1. Link the command where every thread finds it, from the clone of this source:

   ```sh
   sudo ln -sfn "$PWD/skills/display-slots/linux/slot" /usr/local/bin/slot
   ```

2. Name the machine's GPUs in `~/.config/display-slots.conf`, kept in the machine's repository and linked from there. The file is Bash, read by the command at every start:

   ```sh
   default_renderer=nvidia
   renderers[nvidia]="vglrun -d egl0"   # name -> command prefix that selects it
   ```

   Without the file, `cpu` is the only renderer.

3. On a machine whose physical display is a GNOME session on Wayland, link `desk` too. It needs Python's GObject bindings, `gst-launch-1.0` with GStreamer's PipeWire plugin and `libxkbcommon`, which a GNOME desktop already has:

   ```sh
   sudo ln -sfn "$PWD/skills/display-slots/linux/desk" /usr/local/bin/desk
   ```

   `desk` opens a remote desktop session through Mutter's own D-Bus API, as `gnome-remote-desktop` does, which asks for no consent. GNOME Shell's screenshot API and the desktop portals do not serve it: the first refuses callers it does not know, the second asks the user. Each command records the primary monitor into a PipeWire stream, which gives both the screenshot and the coordinates of the pointer, in physical pixels whatever the display scale.

4. Write the machine's notes on slots in its repository: which renderer suits what, what a heavy program costs there, and how to reach the physical display. Name that file in the machine's global instructions, next to the line that sends GUI work to the `display-slots` skill.

## How a slot is built

- **A slot is a systemd slice of the user,** `display-slot-<number>.slice`, which is where to look when one misbehaves: `systemctl --user status 'display-slot-*'`. Idle slots are closed by `display-slots-tidy.timer`.
- **Keyboard:** a slot's keymap is the default one with the option `srvrkeys:none`. Without it `xdotool` sends F1 to F12 with Alt held, so that its F4 closes the window; `setxkbmap -display :<display> -query` shows whether a slot still has the option. A slot keeps the keymap it was made with.
- **Sound:** programs in a slot cannot reach the machine's sound servers, through which the user would hear them.
- **Crashes:** programs in a slot run with a core size limit of one byte. A kernel that pipes core dumps to a crash reporter, as Ubuntu's apport, pipes none at that limit, so the reporter neither announces a crash on the user's screen nor keeps the program alive while it collects the dump.
