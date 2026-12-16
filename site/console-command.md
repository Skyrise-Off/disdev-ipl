---
title: "Console command"
icon: "list-details"
nav_order: 5
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Console command `ipl`

One server command changes any interior for every player. Changes are kept after a restart (`Config.Persist`). Each command checks its values and answers one line: success, or the error with the possible values.

Who can use it: the server console always; players only with the ACE `command.ipl` (they get the answer in their F8 console):

```cfg
add_ace group.admin command.ipl allow
```

## Commands

| Command | What it does |
|---|---|
| `ipl info` | Version, game build, Legacy or Enhanced, number of active interiors, skipped interiors with the reason, other IPL resources running, catalogue errors. |
| `ipl list [family]` | Every interior id with its state (`on`, `off` or the reason it is skipped) and its current style. |
| `ipl style <id> <style>` | Sets the style. |
| `ipl tint <id> <n>` | Sets the main tint. |
| `ipl tint <id> <group> <n>` | Sets one tint group. |
| `ipl variant <id> <group> <value>` | Sets a variant; `none` for no value. |
| `ipl option <id> <option> on` | Turns an option on (`off` to turn it off). |
| `ipl enable <id>` / `ipl disable <id>` | Loads or unloads an interior. |
| `ipl reset <id>` | Puts an interior back to its default (`config.lua`, then catalogue). |
| `ipl reset all` | Removes every change made with the console or the API. |

Ids, styles, groups and options are on each interior page of the [catalogue](interiors/index.md).

## Examples

```text
ipl style executive.office.arcadius cool
ipl option executive.office.arcadius booze on
ipl variant afterhours.nightclub.main clubname omega
ipl disable world.hospital.pillbox
ipl reset executive.office.arcadius
ipl list executive
```

## Answers

```text
executive.office.arcadius: style cool
"executive.office.arcadius" has no style "gold" (styles: warm, classical, vintage, contrast, rich, cool, ice, conservative, polished)
unknown interior "office.gold" (see ipl list)
"kortz.interior.exhibition" needs game build 3889 (sv_enforceGameBuild 3889+)
```

Typing `ipl` alone, or a command with a missing value, prints the usage line.
