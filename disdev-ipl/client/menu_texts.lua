-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Texts of the in-game menu: locales/en.json, then the language of the game over it. Each file is read once.

DisDevIpl = DisDevIpl or {}
local Menu = DisDevIpl.ClientMenu or {}
DisDevIpl.ClientMenu = Menu

-- GetCurrentLanguage() -> file of locales/ (missing file = English only)
Menu.LANGUAGES = {
    [0] = 'en',
    [1] = 'fr',
    [2] = 'de',
    [3] = 'it',
    [4] = 'es',
    [5] = 'pt',
    [6] = 'pl',
    [7] = 'ru',
    [8] = 'ko',
    [9] = 'zh-TW',
    [10] = 'ja',
    [11] = 'es',
    [12] = 'zh-CN',
}

Menu.strings = nil -- texts of the menu in the language of the game
Menu.english = nil -- English texts

local function readStrings(lang)
    local raw = LoadResourceFile(GetCurrentResourceName(), ('locales/%s.json'):format(lang))
    if not raw then
        return nil
    end
    local ok, data = pcall(json.decode, raw)
    if not ok or type(data) ~= 'table' then
        DisDevIpl.Util.log('locales/%s.json is not valid JSON: English is used', lang)
        return nil
    end
    return data
end

local function englishTexts()
    Menu.english = Menu.english or readStrings('en') or {}
    return Menu.english
end

---Language of the game and the texts of the menu: English, then the game language over it.
---@return string lang
---@return table<string, string> strings
function Menu.texts()
    local lang = Menu.LANGUAGES[GetCurrentLanguage()] or 'en'
    if Menu.strings and Menu.askedLang == lang then
        return Menu.lang, Menu.strings
    end
    Menu.askedLang = lang
    local strings = DisDevIpl.Util.copy(englishTexts())
    local own = lang ~= 'en' and readStrings(lang) or nil
    for k, v in pairs(own or {}) do
        if type(v) == 'string' then
            strings[k] = v
        end
    end
    Menu.lang, Menu.strings = own and lang or 'en', strings
    return Menu.lang, strings
end

---One text of the locales without decoding the whole file (the key mapping label, needed at start): the game
---language, else English. Decoding both locale files at start cost several milliseconds in one frame.
---@param key string
---@return string|nil
function Menu.text(key)
    local lang = Menu.LANGUAGES[GetCurrentLanguage()] or 'en'
    for _, l in ipairs(lang == 'en' and { 'en' } or { lang, 'en' }) do
        local raw = LoadResourceFile(GetCurrentResourceName(), ('locales/%s.json'):format(l))
        local quoted = raw and raw:match('"' .. key:gsub('%p', '%%%0') .. '"%s*:%s*("[^"\\]*")')
        local ok, text = pcall(json.decode, quoted or 'null')
        if ok and type(text) == 'string' then
            return text
        end
    end
    return nil
end

---English name of a place, as the menu shows it in English (code comments are in English), or nil.
---@param id string
---@return string|nil
function Menu.englishName(id)
    local name = englishTexts()['interior.' .. id]
    return type(name) == 'string' and name or nil
end
