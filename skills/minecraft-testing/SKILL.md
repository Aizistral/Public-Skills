---
name: minecraft-testing
description: Run Minecraft clients and servers to test a mod in the real game, for any version and mod loader - a development run from the mod's Gradle project, or built jars in a client installed by a launcher. Use when validating a mod in-game, checking that mixins apply, or reproducing client or server behaviour.
---

# Minecraft testing

There are two ways to get a running game:

- **A development run** starts the game from the mod's own Gradle project, as that project's instructions describe (`./gradlew runClient`, `runServer`). It tests the source as it is now. In a project with several loaders, name one loader's task, as `./gradlew :fabric:runClient`: a bare `runClient` runs the task of every project that has one.
- **A launcher client** is the game as players install it, with built jars in its `mods` folder. Use it to validate a built jar, to cover several versions or loaders, and for anything that differs outside development, such as remapped names.

## Game folders

Every client runs from a game folder of its own, which holds its options, mods, configs, saves and logs. A development run uses the project's run folder (`run`, or `eclipse` in a 1.7.10 project). For a launcher client, make a new folder for the task; it costs little, because the launcher keeps downloads elsewhere.

Before a client's first boot, write `options.txt` into its game folder:

```
onboardAccessibility:false
maxFps:10
pauseOnLostFocus:false
rawMouseInput:false
```

- `onboardAccessibility:false` skips the accessibility screen of a first boot. That screen comes before everything else: a client sent straight into a world or server stops on it and never arrives.
- `maxFps:10` is enough to test with and makes the client much cheaper to run.
- `pauseOnLostFocus:false` keeps a singleplayer world running when the window loses focus.
- `rawMouseInput:false` lets pointer movement sent by a tool turn the camera.

A version ignores the keys it does not know.

## Launcher clients

The launcher is `portablemc`, a command with no window of its own; on a machine that lacks it, see [SETUP.md](SETUP.md):

```sh
portablemc start fabric:1.21.11 --mc-dir <game folder> -u <player name> --jvm-arg=-Xmx2g
```

- **The version** is `<minecraft>` for the unmodded game, or `fabric:<minecraft>`, `forge:<minecraft>` and `neoforge:<minecraft>` with the latest stable loader. A loader build is named as `fabric:<minecraft>:<loader>`, `forge::<full forge version>` or `neoforge::<full neoforge version>`. `portablemc start --help` describes the rest and `portablemc search` lists versions.
- **Installing** happens on the first start of a version, into `~/.minecraft`, which all game folders share. `--dry` installs without starting.
- **Mods** are jars in the game folder's `mods`, put there before the start. Add every mod the build lists as required, such as Fabric API for most Fabric mods: a client that misses one stops at an error screen.
- **The command stays in the foreground** and prints the game's log until the game exits. A client takes one to two minutes to reach the title screen.
- **Straight into a world or server:** `--join-world <folder name>`, the name alone of the world's folder in the game folder's `saves`, as `World` for `saves/World`, or `--join-server <host> --join-server-port <port>`. Joining a world needs Quick Play, which came with 1.20; in an older version, open the world from the menu.
- **Mixin output:** `--jvm-arg=-Dmixin.debug.export=true` writes every transformed class to `.mixin.out` in the game folder. A mixin applied when its target class there contains the mod's package name. Delete the folder between boots.

## Accounts

`-u <name>` starts an offline player with that name. It is enough for singleplayer and for a server with `online-mode=false`. Give clients that run at the same time different names.

The launcher may also hold signed-in accounts, which a server with `online-mode=true` requires:

```sh
portablemc auth list
portablemc start <version> --mc-dir <game folder> -a -u <account name>
```

- **Join only servers you started for the test** with a signed-in account.
- **One account plays in one place at a time:** a second client that joins the same server with it replaces the first.
- **Signing in is the user's:** when a test needs an account that `auth list` does not show, ask them. Never forget an account.
- **Mojang limits logins.** Session authentication has returned HTTP 429 around 35 joins in 25 minutes. Leave 30 seconds between joins; after a 429, wait two minutes.

## Local servers

Give each server a folder of its own and ports nobody else uses: both are shared with everything else on the machine.

- **Unmodded:** download the server jar that Mojang's version manifest names, and run `java -Xmx1G -jar server.jar nogui` in the folder with the Java version the game version needs.
- **Modded:** install the loader's dedicated server, then the mod and what it requires, and use the start script the installer made. From a mod's project, `./gradlew runServer`.
- **Settings:** accept the EULA in `eula.txt`. In `server.properties`, set `server-ip=127.0.0.1` so that only this machine reaches the server, and `online-mode=false` for offline players.
- **Up** is the `Done` line in its log. To send commands without its console, enable RCON in `server.properties` with a port and a password of the test's own.
- **A check that depends on the server's status data,** such as an icon in the server list, needs the server saved in the list and pinged there: Direct Connection skips the ping.

## Evidence

- **A screenshot of a world** waits for the terrain to be drawn: the log reports the join some seconds before that.
- **`logs/latest.log`** in the game folder has the mod's log lines, mixin errors and crash causes. The graphics driver writes its own errors to the launcher's output instead, so keep that output too.
- **A crash of the Java process itself** leaves HotSpot's fatal error log, `hs_err_pid<number>.log`. The JVM writes it where `-XX:ErrorFile=<path>` says, if it was given one; failing that, in the game's working folder; failing that too, in the system's temporary folder, such as `/tmp`. portablemc exits with 0 even then, so look in each of those places when a clean exit matters.
- **Expected noise:** an offline player logs a 401 from `/player/attributes` and a Realms "Invalid session". A client without a sound device or narrator library logs their failures.
- **Names are not secrets:** leave the account name and player UUID visible in screenshots and logs. Keep tokens, session IDs and passwords out of every capture, and never read or copy `portablemc_msa.json`.

## Shutting down

Stop every client and server you started, also after a failed test: quit a client from its menu or stop its process, and send `stop` to a server. Check that the processes are gone, then delete the game and server folders you made for the task.
