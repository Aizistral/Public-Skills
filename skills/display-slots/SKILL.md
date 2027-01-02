---
name: display-slots
description: Private virtual desktops for GUI work in a T3 Code thread on a Linux agent host, so that threads collide neither with each other nor with the user's screen. Use before starting any program that opens a window on such a machine, to see and operate that program, and when told to work on the machine's physical display.
---

# Display slots

A **display slot** is a virtual desktop that belongs to one thread: its own screen, pointer, keyboard focus and clipboard. Every program a thread opens a window for runs in that thread's slot. Programs in a slot are also silent: the user hears no sound from them, unless a program opens a sound device directly, and a crash in one reaches no crash reporter, so it is neither announced on the user's screen nor kept as a core dump. A slot isolates nothing else: files, ports and single-instance programs stay shared between threads.

The command is `slot`. It knows the thread from `T3CODE_THREAD_ID`, so only `slot status` and `slot release <thread>` work outside a T3 Code thread.

| Command | Does |
| --- | --- |
| `slot run [--resolution <width>x<height>] [--renderer <name>] [--detach <log file>] -- <command>` | Runs a command in this thread's slot, making the slot when the thread has none. Output and exit code are the command's own; detached, see below |
| `slot shot` | Takes a screenshot of the slot and prints its path |
| `slot click <x> <y> [left\|middle\|right]` | Clicks at a point of the screenshot, then takes a screenshot |
| `slot xdotool <arguments>` | Runs `xdotool` on the slot's display, then takes a screenshot |
| `slot status` | Lists every slot with its thread, memory use and programs, then the machine's free memory, free video memory, load average and renderers |
| `slot release` | Asks this thread's programs to exit, waits until they have, and closes its slot |

- **Start every windowed program through `slot run`.** Started any other way, it may open on the user's screen. Only through `slot run` does it land on the slot's display, count as the slot's program and stop with the slot. A background service that is already running, such as a Gradle daemon, starts its children outside the slot, so start the service inside the slot too: `slot run -- ./gradlew --no-daemon runClient`. Work that opens no window, such as a build, needs no slot.
- **`slot run` stays in the foreground.** For a program that keeps running, such as a game, add `--detach <log file>`: the command returns once the launch is out of the caller's reach in the slot, which does not mean the program started. Its output goes to the file, start errors included; `slot status` shows whether it runs. Never put `slot run` in the background yourself, with `&`, `nohup` or `setsid`: a tool may stop what its command leaves behind before it has detached, and nothing reports that.
- **Choose the resolution on the first run.** A new slot defaults to 1280×720. For Full HD, use `slot run --resolution 1920x1080 --detach client.log -- ./gradlew --no-daemon runClient`. This sets the desktop size. Once Minecraft is ready, use `slot xdotool key F11` if it is windowed, then `slot shot` once the game fills the screen.
- **Later runs share the same screen.** Omit `--resolution` or repeat the same size. A different size fails before the program starts. To change it, save your work, run `slot release` (which closes every program in the slot), then start a new slot with the size you want.
- **Renderers** are the machine's ways to draw OpenGL: its GPUs by name, and `cpu`. `slot status` lists them and names the default; the machine's notes on slots, which its global instructions name, say which suits what. The choice holds for one `slot run` and does not reach a program that draws with Vulkan.
- **File choosers escape the slot.** A slot shares the user's session bus, so a program that asks the desktop portal for its file chooser, as Chromium-based browsers do, gets the dialog on the user's screen, while nothing shows in the slot. Reach the file another way, as by a path typed into the program or a setting written to its files; where only the dialog will do, and the user has told you to work on their screen, answer it there with `desk`.
- **Release the slot when the GUI work is done.** A slot with nothing running closes by itself after about 30 minutes; the next `slot run` makes a new one with another number, since a number is not given out twice before a reboot. Slots do not survive a reboot.

## Seeing and operating a program

Work in a loop: act, then read the screenshot the action printed. A screenshot is the slot's whole screen at its current resolution, so a point in it is the point to click.

- **Click with `slot click`,** which rests the pointer on the point for 0.2 seconds before it presses. Many programs work out what the pointer is over once per frame, and give a press that arrives before the next frame to whatever was under the pointer before. That covers a program that draws six frames a second or more. For a slower one, as a game while it loads, move the pointer first with `slot xdotool mousemove <x> <y>`, then `slot click` the same point. Everything else is `xdotool`'s own vocabulary:

  ```sh
  slot xdotool key F3                              # a key or a combination, such as ctrl+s
  slot xdotool type 'some text'
  slot xdotool keydown w sleep 2 keyup w           # hold a key
  slot xdotool mousemove_relative -- 150 30        # turn the camera in a game
  slot xdotool click 5                             # scroll down one notch; 4 scrolls up
  ```

- **The screenshot comes half a second after the action.** When the result takes longer to show, as when a program starts, follow with `sleep` and `slot shot` in the same call.
- **An action whose screenshot shows no effect has usually gone elsewhere:** a key to a screen that an earlier key opened, a click to what the pointer was over before. Look for that in the screenshot before repeating the action, since repeating a key that toggles undoes it.
- **Chain a sequence you know** in one `slot xdotool` call, with a `sleep` wherever the program needs time. One screenshot follows the whole chain, where separate actions each cost their own and a turn to read it:

  ```sh
  slot xdotool key Escape sleep 1 mousemove 640 420 sleep 0.2 mousedown 1 sleep 0.3 mouseup 1 sleep 5 type 'some text'
  ```

  - **A click in a chain** is `mousemove <x> <y> sleep 0.2 mousedown 1 sleep 0.3 mouseup 1`. The first `sleep` has to outlast one frame of the program; `xdotool`'s own `click` waits for nothing.
  - **A chain stops at the first action that fails,** and the call fails with it.
  - **When a chain ends somewhere unexpected,** run its actions as separate calls and read the screenshot of each.
  - **A sequence to repeat** goes in a file of `xdotool` commands, run with `slot xdotool <file>`. Each line is a chain of its own, and a line that starts with `#` is a comment:

    ```
    # open the menu and choose its second entry
    key Escape sleep 1
    mousemove 640 420 sleep 0.2 mousedown 1 sleep 0.3 mouseup 1
    ```

    A line that fails does not stop the lines after it, and the call fails only when the last line does. Keep `$` out of the file: `xdotool` replaces a word that starts with it.
- **A function key that arrives with Alt held,** so that F4 closes the window, means the slot was made by an older `slot`. Release it and start the program again.
- **A keypad key,** such as `KP_1`, reaches the program with Num Lock pressed around it and leaves Num Lock changed for what follows. The next keypad key changes it back.
- **Screenshots are deleted with the slot.** Copy one that has to stay to a place of your own: `cp "$(slot shot)" <file>`, or `cp` with the path any action printed.

## Room on the machine

Nothing limits how many slots exist or what runs in them, so memory and processors are the limit, and the user's own session shares them. Before starting each heavy program, such as a game client, read `slot status` and compare the memory and video memory left, and the load on the processors, with what the program needs. The machine's notes say when these figures leave something out. When there is not enough room, start nothing: report to the user which thread holds what.

## Another thread's slot

`slot release <thread>` closes the slot of the thread with that ID, with everything in it; `slot status` prints the IDs. Do it only when that thread is not working: read its state with the T3 Code thread tools right before releasing, since a thread can resume. When it is working, or its state cannot be read, ask the user.

## The physical display

The machine's real screen is the user's. Use it only when the user explicitly tells you to work on it, to help with a program they have open or to act on something they see. The machine's notes say how to reach it and whether `desk` drives it.

`desk` drives the screen of a GNOME session on Wayland in the same loop as a slot: every action prints the path of a screenshot taken half a second after it, and a point in the screenshot is the point to click. `desk --help` lists the actions.

- **Type with `desk type`** only text the active keyboard layout can produce; it drops other characters without a word. Put any other text, and long text, in with `desk paste`, which pastes through the clipboard and replaces what it held.
- **A blanked screen refuses `desk`** with `Session creation inhibited`. Wake it, then repeat the action: `gdbus call --session --dest org.gnome.ScreenSaver --object-path /org/gnome/ScreenSaver --method org.gnome.ScreenSaver.SetActive false`. A screen that is locked asks for the user's password; leave it to them.
- **The user sees every action:** the pointer moves, and GNOME shows its screen sharing indicator in the top bar while a command runs. Work there only as long as the task needs, and leave their windows as you found them, save for what they asked you to change.
- **Screenshots stay for an hour,** in memory. Copy one that has to stay to a place of your own.

## When `slot` is missing or misbehaves

Setting the command up on a machine, and where to look when a slot misbehaves, is in [SETUP.md](SETUP.md).
