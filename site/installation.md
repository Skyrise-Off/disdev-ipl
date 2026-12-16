---
title: "Installation"
nav_order: 2
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Installation

{: .warning }
Not tested in game yet. These steps describe version 1.0.0, which is not released yet.

## Requirements

- A FiveM server (FXServer). No framework, no database and no other resource is needed.
- The interiors you get depend on the game build of your server, set by `sv_enforceGameBuild` in `server.cfg`. Each interior page gives its minimum build; build 3889 gives the full catalogue. See the [FiveM server commands](https://docs.fivem.net/docs/server-manual/server-commands/).

## Steps

1. Download the latest release on [GitHub](https://github.com/Skyrise-Off/disdev-ipl/releases).
2. Copy the `disdev-ipl` folder (the one that holds `fxmanifest.lua`) into your `resources` folder.
3. Stop any other IPL loader: remove or comment out `ensure bob74_ipl` (two IPL loaders fight over the same interiors).
4. Add this line to `server.cfg`:

   ```cfg
   ensure disdev-ipl
   ```

5. Start the server. The console prints one summary line, for example:

   ```text
   [disdev-ipl] 1.0.0 ready: 214 interiors on build 3889 (Legacy), 0 skipped, 0 conflicts.
   ```

   On a lower build, the line tells how many interiors need a newer build, for example `46 need a newer build (sv_enforceGameBuild 2944+). Details: ipl info`.

Nothing else to do: every interior of the normal world is loaded with its default style. The numbers above are examples; yours depend on your build.

## Check

Type `ipl info` in the server console: version, game build, number of active interiors, skipped interiors with the reason, and other IPL resources that are running. See [Console command](console-command.md).

## Give the command to your staff

The server console can always use `ipl`. To let a group of players use it from the F8 console, add an ACE rule to `server.cfg`:

```cfg
add_ace group.admin command.ipl allow
```

## Update

Replace the `disdev-ipl` folder with the new one and restart it. Choices made with the console command or the API are stored in the resource KVP and stay (see `Config.Persist` in [Configuration](configuration.md)).

## Uninstall

Type `ipl reset all` in the server console to remove the stored choices, then remove `ensure disdev-ipl`.
