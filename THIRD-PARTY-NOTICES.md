# Third-party notices

disdev-ipl is released under the MIT License (see [LICENSE](LICENSE)). This file lists what it builds on.

## Game facts

- Names of IPLs, interiors (MLO archetypes), entity sets, timecycles and coordinates are **facts of the game** Grand Theft Auto V. They are used as names only: the resource ships **no file of the game** and loads everything from the player's own game. Grand Theft Auto, GTA V and related names are trademarks and/or © Take-Two Interactive / Rockstar Games. disdev-ipl is not affiliated with, approved, sponsored or endorsed by Rockstar Games or Take-Two Interactive.
- IPL positions, packs and MLO archetypes were read in the public GTA V data dumps of DurtyFree (game version 3717). Facts only; no file of these dumps is included.
- Which entity sets the game uses was checked against decompiled game scripts (facts only, nothing copied).
- Place names and updates were checked on the [GTA Wiki](https://gta.fandom.com/) (CC BY-SA). Facts are reworded; pictures are only linked, never stored.

## bob74_ipl

[bob74_ipl](https://github.com/Bob74/bob74_ipl), MIT License, Copyright (c) 2024 Bob74.

bob74_ipl version 2.7.1 (code, README, wiki and issues) was studied as a **source of facts**: names of IPLs and entity sets, style names, default choices, coordinates, and the names of its exports (used in the migration guide). **No code of bob74_ipl is included** in disdev-ipl. Thank you to Bob74 and the contributors of bob74_ipl for years of work on FiveM interiors.

## Documentation site

- [Just the Docs](https://github.com/just-the-docs/just-the-docs) v0.12.0, MIT License, Copyright (c) 2016 Patrick Marsceill. Some theme includes are copied and changed in `site/_includes/` (marked "Override of Just the Docs").
- [Tabler Icons](https://github.com/tabler/tabler-icons), MIT License, Copyright (c) 2020-2024 Paweł Kuna, in `site/assets/images/icons.svg`. The GitHub, Discord and Patreon logos in that file belong to their owners and are used only to link to them.
- The look, scripts and build tools of the site come from DisDev GTA Docs (same studio).

## In-game menu (`disdev-ipl/web`)

The menu page is built with Vite into `disdev-ipl/web/build` (shipped in the release zip). It bundles:

- [Inter](https://github.com/rsms/inter) by The Inter Project Authors, through [@fontsource/inter](https://github.com/fontsource/font-files) 5.x, **SIL Open Font License 1.1** (full text below). Latin and Latin Extended subsets, weights 400, 500 and 600, unchanged.
- [Phosphor Icons](https://github.com/phosphor-icons/core) (`@phosphor-icons/core` 2.x), MIT License, Copyright (c) 2023 Phosphor Icons. The paths of the icons used are copied into the page at build time (`web/scripts/gen-glyphs.mjs`).
- [React and React DOM](https://github.com/react/react) 19.x (with its dependency `scheduler`), MIT License, Copyright (c) Meta Platforms, Inc. and affiliates.

The in-game photos of the places (`disdev-ipl/web/public/photos`, copied into `web/build/photos`; the same photos as the site in `site/assets/images/places`) are screenshots of Grand Theft Auto V made by DisDev. They show game content © Rockstar Games / Take-Two Interactive and are **not under the MIT License**: they ship with disdev-ipl to illustrate its menu and site only.

### MIT License (Phosphor Icons, React, React DOM, scheduler)

```
MIT License

Copyright (c) Meta Platforms, Inc. and affiliates.

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

The same text applies to Phosphor Icons with "Copyright (c) 2023 Phosphor Icons".

### SIL Open Font License 1.1 (Inter)

```
Copyright 2016 The Inter Project Authors (https://github.com/rsms/inter) Inter-Italic[opsz,wght].ttf: Copyright 2016 The Inter Project Authors (https://github.com/rsms/inter)

This Font Software is licensed under the SIL Open Font License, Version 1.1.
This license is copied below, and is also available with a FAQ at:
http://scripts.sil.org/OFL


-----------------------------------------------------------
SIL OPEN FONT LICENSE Version 1.1 - 26 February 2007
-----------------------------------------------------------

PREAMBLE
The goals of the Open Font License (OFL) are to stimulate worldwide
development of collaborative font projects, to support the font creation
efforts of academic and linguistic communities, and to provide a free and
open framework in which fonts may be shared and improved in partnership
with others.

The OFL allows the licensed fonts to be used, studied, modified and
redistributed freely as long as they are not sold by themselves. The
fonts, including any derivative works, can be bundled, embedded,
redistributed and/or sold with any software provided that any reserved
names are not used by derivative works. The fonts and derivatives,
however, cannot be released under any other type of license. The
requirement for fonts to remain under this license does not apply
to any document created using the fonts or their derivatives.

DEFINITIONS
"Font Software" refers to the set of files released by the Copyright
Holder(s) under this license and clearly marked as such. This may
include source files, build scripts and documentation.

"Reserved Font Name" refers to any names specified as such after the
copyright statement(s).

"Original Version" refers to the collection of Font Software components as
distributed by the Copyright Holder(s).

"Modified Version" refers to any derivative made by adding to, deleting,
or substituting -- in part or in whole -- any of the components of the
Original Version, by changing formats or by porting the Font Software to a
new environment.

"Author" refers to any designer, engineer, programmer, technical
writer or other person who contributed to the Font Software.

PERMISSION & CONDITIONS
Permission is hereby granted, free of charge, to any person obtaining
a copy of the Font Software, to use, study, copy, merge, embed, modify,
redistribute, and sell modified and unmodified copies of the Font
Software, subject to the following conditions:

1) Neither the Font Software nor any of its individual components,
in Original or Modified Versions, may be sold by itself.

2) Original or Modified Versions of the Font Software may be bundled,
redistributed and/or sold with any software, provided that each copy
contains the above copyright notice and this license. These can be
included either as stand-alone text files, human-readable headers or
in the appropriate machine-readable metadata fields within text or
binary files as long as those fields can be easily viewed by the user.

3) No Modified Version of the Font Software may use the Reserved Font
Name(s) unless explicit written permission is granted by the corresponding
Copyright Holder. This restriction only applies to the primary font name as
presented to the users.

4) The name(s) of the Copyright Holder(s) or the Author(s) of the Font
Software shall not be used to promote, endorse or advertise any
Modified Version, except to acknowledge the contribution(s) of the
Copyright Holder(s) and the Author(s) or with their explicit written
permission.

5) The Font Software, modified or unmodified, in part or in whole,
must be distributed entirely under this license, and must not be
distributed under any other license. The requirement for fonts to
remain under this license does not apply to any document created
using the Font Software.

TERMINATION
This license becomes null and void if any of the above conditions are
not met.

DISCLAIMER
THE FONT SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,
EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO ANY WARRANTIES OF
MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT
OF COPYRIGHT, PATENT, TRADEMARK, OR OTHER RIGHT. IN NO EVENT SHALL THE
COPYRIGHT HOLDER BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY,
INCLUDING ANY GENERAL, SPECIAL, INDIRECT, INCIDENTAL, OR CONSEQUENTIAL
DAMAGES, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING
FROM, OUT OF THE USE OR INABILITY TO USE THE FONT SOFTWARE OR FROM
OTHER DEALINGS IN THE FONT SOFTWARE.
```

## Site pictures

- `site/assets/images/cards/` (home and section banners) and `site/assets/images/placeholders/` (icons shown when an entry has no picture) were generated with AI (ChatGPT, OpenAI) by DisDev for [DisDev GTA Docs](https://github.com/Skyrise-Off/disdev-gta-docs), where they are released under CC0 1.0. They are not Rockstar artwork.
- `site/assets/images/menu-en.png` and `menu-fr.png` are captures of our own menu page in a browser test render; the game pictures are placeholders there.
- `site/assets/images/brand/` is the DisDev logo.
