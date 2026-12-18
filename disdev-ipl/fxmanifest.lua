-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

fx_version('cerulean')
game('gta5')
lua54('yes')

name('disdev-ipl')
author('DisDev')
description('Every GTA V and GTA Online interior and map state, synced by the server (standalone)')
version('1.1.0')
repository('https://github.com/Skyrise-Off/disdev-ipl')

-- Free MIT library of the DisDev studio: never escrowed, no framework, no dependency.
disdev_kind('library')

-- In-game menu /ipl (docs/NUI.md): page built by web/ (Vite, minified, no source maps)
ui_page('web/build/index.html')

-- Catalogue of the interiors, read by both sides (LoadResourceFile); previews.json = names of the game pictures (client);
-- locales = texts of the menu (client); web/build/photos = in-game photos of the menu (WebP, sharp 1024x576 +
-- small 384x216 for the cards, about 30 MB, loaded by the page only when shown)
files({
    'data/*.json',
    'locales/*.json',
    'web/build/index.html',
    'web/build/**/*',
})

shared_scripts({
    'config.lua',
    'shared/util.lua',
    'shared/build.lua',
    'shared/choices.lua',
    'shared/parse.lua',
    'shared/yacht.lua',
    'shared/entry.lua',
    'shared/catalogue.lua',
    'shared/describe.lua',
    'shared/queue.lua',
})

server_scripts({
    'server/persist.lua',
    'server/conflicts.lua',
    'server/state.lua',
    'server/api.lua',
    'server/commands.lua',
    'server/debug.lua',
    'server/dump.lua',
    'server/menu_view.lua',
    'server/menu_actions.lua',
    'server/menu.lua',
    'server/main.lua',
})

client_scripts({
    'client/apply.lua',
    'client/watcher.lua',
    'client/signage.lua',
    'client/specials.lua',
    'client/api.lua',
    'client/debug.lua',
    'client/debug_teleport.lua',
    'client/dump.lua',
    'client/pictures.lua',
    'client/place.lua',
    'client/snippet.lua',
    'client/menu_texts.lua',
    'client/menu_pictures.lua',
    'client/menu_panel.lua',
    'client/menu.lua',
    'client/main.lua',
})
