-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Yacht superstructure (game script freemode): the game loads only the hull IPLs and creates the rest as objects at
-- the yacht position (z 20) with its heading. One style per model (Orion, Pisces, Aquarius = option1..3), then for
-- each model: the colour (tint of the model and of the jacuzzi water), the railings with the colour parts and the
-- three radar masts, and the lighting. An entry gives `"yacht": { "at": [x, y, z, heading], "jacuzzi": bool }`
-- and gets these choices, so the 41 yachts of the game share one description. Pure, no native.

DisDevIpl = DisDevIpl or {}
local Yacht = DisDevIpl.Yacht or {}
DisDevIpl.Yacht = Yacht

local MODELS = { 'orion', 'pisces', 'aquarius' }
-- colour parts of each model (func_1824), after the model itself
local PARTS = { { '_cola' }, { '_cola', '_colb' }, { '_cola', '_colb', '_colc', '_cold', '_cole' } }
local LIGHTS = { 'l1a', 'l1b', 'l1c', 'l1d', 'l2a', 'l2b', 'l2c', 'l2d' }
-- purchase order of the colours (net_tunable_check) = tint index 0..15
local COLOURS = {
    'pacific',
    'azure',
    'nautical',
    'continental',
    'battleship',
    'intrepid',
    'uniform',
    'classico',
    'mediterranean',
    'command',
    'mariner',
    'ruby',
    'vintage',
    'pristine',
    'merchant',
    'voyager',
}
-- radar masts of each model (func_1829): offset from the yacht, heading offset
local RADARS = {
    {
        { 0.953125, -2.17139, 9.60403, 90 },
        { 1.27979, -1.99268, 13.4305, -180 },
        { 5.48218, -1.98486, 18.1568, -90 },
    },
    {
        { -2.24878, -1.99268, 17.32, -90 },
        { 1.6189, -1.99268, 14.0505, -180 },
        { 7.63501, -1.99268, 10.3491, 90 },
    },
    {
        { 10.8328, -1.99268, 9.85299, 90 },
        { -0.226318, -1.96289, 12.8964, 180 },
        { -15.052, -1.99463, 9.06741, 90 },
    },
}
local JACUZZI = { -50.8065, -1.98013, 0.136816 } -- func_1832, Pisces and Aquarius only
local DECK_Z, LIGHT_Z = 20.0, 20.005

---One object of a yacht, as Parse.object returns it (key = its text form, used to compare objects).
local function object(model, x, y, z, heading, tint)
    heading = (heading % 360 + 360) % 360
    local text = ('%s@%.3f,%.3f,%.3f,%.3f'):format(model, x, y, z, heading)
    return {
        key = tint and ('%s~%d'):format(text, tint) or text,
        model = model,
        x = x,
        y = y,
        z = z,
        heading = heading,
        pitch = 0.0,
        roll = 0.0,
        tint = tint,
    }
end

---World position of an offset of the yacht.
---@param at number[] { x, y, z, heading }
---@param o number[] { right, forward, up }
local function offset(at, o)
    local rad = math.rad(at[4])
    local cos, sin = math.cos(rad), math.sin(rad)
    return at[1] + o[1] * cos - o[2] * sin, at[2] + o[1] * sin + o[2] * cos, at[3] + o[3]
end

---Variant value holding these objects.
local function value(objects)
    return { objects = DisDevIpl.Parse.markParsed(objects) }
end

---Colour values of model `m`: its body, and the jacuzzi water of the Pisces and Aquarius, in this tint.
local function colours(m, at, jacuzzi)
    local values = {}
    for i, name in ipairs(COLOURS) do
        local tint = i - 1
        local objects = { object(('apa_mp_apa_yacht_option%d'):format(m), at[1], at[2], DECK_Z, at[4], tint) }
        if jacuzzi and m > 1 then
            local x, y, z = offset(at, JACUZZI)
            objects[2] = object('apa_mp_apa_yacht_jacuzzi_ripple1', x, y, z, at[4], tint)
        end
        values['col_' .. name] = value(objects)
    end
    return values
end

---Railing values of model `m`. Each one also carries what the model always has: colour parts and radar masts.
local function rails(m, at)
    local fixed = {}
    for _, suffix in ipairs(PARTS[m]) do
        fixed[#fixed + 1] = object(('apa_mp_apa_yacht_option%d%s'):format(m, suffix), at[1], at[2], DECK_Z, at[4])
    end
    for _, radar in ipairs(RADARS[m]) do
        local x, y, z = offset(at, radar)
        fixed[#fixed + 1] = object('apa_mp_apa_yacht_radar_01a', x, y, z, at[4] + radar[4])
    end
    local values = {}
    for _, letter in ipairs({ 'a', 'b' }) do
        local rail = object(('apa_mp_apa_yacht_o%d_rail_%s'):format(m, letter), at[1], at[2], DECK_Z, at[4])
        values['rails' .. letter] = value({ rail, table.unpack(fixed) }) -- `fixed` shared by both values (read only)
    end
    return values
end

---Lighting values of model `m`.
local function lights(m, at)
    local values = {}
    for i, light in ipairs(LIGHTS) do
        values['mood' .. i] = value({ object(('apa_mp_apa_y%d_%s'):format(m, light), at[1], at[2], LIGHT_Z, at[4]) })
    end
    return values
end

---Styles and variants of a yacht built from its position and heading, objects already parsed.
---@param at number[] { x, y, z, heading } of the yacht (game table, not the IPL centre)
---@param jacuzzi boolean jacuzzi water on the Pisces and Aquarius
---@return table styles, table styleSets, table variants
function Yacht.choices(at, jacuzzi)
    local styleSets, variants = {}, {}
    for m, model in ipairs(MODELS) do
        styleSets[model] = {}
        variants[model .. '_colour'] = { default = 'col_pacific', styles = { model }, values = colours(m, at, jacuzzi) }
        variants[model .. '_rails'] = { default = 'railsa', styles = { model }, values = rails(m, at) }
        variants[model .. '_lights'] = { default = 'mood1', styles = { model }, values = lights(m, at) }
    end
    return { default = MODELS[1], values = MODELS }, styleSets, variants
end

---Copy of a raw entry with `yacht` turned into its styles and variants (the entry must not carry its own).
---@param raw table
---@return table
function Yacht.expand(raw)
    local Parse = DisDevIpl.Parse
    local yacht = raw.yacht
    if type(yacht) ~= 'table' then
        error('yacht must be an object { at, jacuzzi }', 0)
    end
    local at = Parse.numbers(yacht.at, 4, 'yacht.at')
    if Parse.optional(raw.styles) or Parse.optional(raw.styleSets) or Parse.optional(raw.variants) then
        error('a yacht gets its styles and variants from "yacht": leave styles, styleSets and variants out', 0)
    end
    local copy = {}
    for k, v in pairs(raw) do
        copy[k] = v
    end
    copy.styles, copy.styleSets, copy.variants = Yacht.choices(at, yacht.jacuzzi ~= false)
    return copy
end
