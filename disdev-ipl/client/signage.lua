-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Signs: names drawn by a scaleform movie on a render target of the interior (organization, club). The render
-- target is claimed and the movie loaded when the player comes within the radius of an interior with a sign text;
-- it is drawn every frame only while he is inside (checked every 500 ms), and both are given back when he leaves
-- the radius. Nothing runs when no sign text is set. Drawn the way the game scripts draw them (am_mp_property_int).
-- The link between the prop model and the render target is made once the model is in memory, and checked again
-- every 500 ms while drawing: the game scripts link when the player has long been inside, with the prop loaded;
-- right after a teleport (interior just ready, entity sets just refreshed) a link made too early shows nothing.
-- The definition comes from the catalogue (shared/catalogue.lua, data/*.json "signage"):
--   { renderTarget, model, scaleform, method, params, styleParam?, rect?, gfxAlign?, largeRt? }
--   params: "$text" = the sign text (literal string), "$style" = styleParam[style of the interior] (0 if absent),
--   whole numbers, decimal numbers, booleans and other strings, in order.
--   rect: { x, y, width, height } of DRAW_SCALEFORM_MOVIE on the render target (default { 0.5, 0.5, 1.0, 1.0 }).
--   gfxAlign: { horizontal, vertical } of SET_SCRIPT_GFX_ALIGN around the draw.
--   largeRt: SET_SCALEFORM_MOVIE_TO_USE_LARGE_RT once the movie is set.

DisDevIpl = DisDevIpl or {}
local Signage = DisDevIpl.Signage or {}
DisDevIpl.Signage = Signage

Signage.LOAD_TIMEOUT_MS = 15000 -- right after a teleport the game streams a lot: the movie can take seconds
Signage.RETRY_MS = 5000 -- a movie that did not load is tried again while the player stays near
Signage.DEFAULT_RECT = { 0.5, 0.5, 1.0, 1.0 }
-- [id] = { stop, text, style, target, renderId, phase, linked, inside, interior, model? (requested by us) }
Signage.active = Signage.active or {}
-- [render target name] = { users = n, owned = boolean }. A render target name exists once in the game: it is
-- shared by the signs that use it and released (only if we registered it) when the last one stops, at once, so a
-- sign started right after (teleport from one office to another) never loses its target.
Signage.targets = Signage.targets or {}

local function isNumber(v)
    return type(v) == 'number' and v == v and v ~= math.huge and v ~= -math.huge
end

local function numbers(t, n, integer)
    if type(t) ~= 'table' or #t ~= n then
        return false
    end
    for i = 1, n do
        if not isNumber(t[i]) or (integer and math.type(t[i]) ~= 'integer') then
            return false
        end
    end
    return true
end

---Is a sign definition usable? Pure (tested offline).
---@param def any
---@return boolean
function Signage.validDefinition(def)
    return type(def) == 'table'
        and type(def.renderTarget) == 'string'
        and type(def.model) == 'string'
        and type(def.scaleform) == 'string'
        and type(def.method) == 'string'
        and (def.params == nil or type(def.params) == 'table')
        and (def.styleParam == nil or type(def.styleParam) == 'table')
        and (def.rect == nil or numbers(def.rect, 4, false))
        and (def.gfxAlign == nil or numbers(def.gfxAlign, 2, true))
end

---Values given to the scaleform method, in order, as { kind, value }. Pure (tested offline).
---@param def table
---@param text string
---@param style string|nil style of the interior
---@return table[]
function Signage.params(def, text, style)
    local out = {}
    for _, param in ipairs(type(def.params) == 'table' and def.params or { '$text' }) do
        local p = param --[[@as any]]
        if p == '$text' then
            out[#out + 1] = { 'literal', text }
        elseif p == '$style' then
            local v = type(def.styleParam) == 'table' and style and def.styleParam[style]
            out[#out + 1] = { 'int', math.type(v) == 'integer' and v or 0 }
        elseif math.type(p) == 'integer' then
            out[#out + 1] = { 'int', p }
        elseif isNumber(p) then
            out[#out + 1] = { 'float', p }
        elseif type(p) == 'boolean' then
            out[#out + 1] = { 'bool', p }
        elseif type(p) == 'string' then
            out[#out + 1] = { 'string', p }
        end
    end
    return out
end

local function push(kind, value)
    if kind == 'literal' then
        ScaleformMovieMethodAddParamLiteralString(value)
    elseif kind == 'int' then
        ScaleformMovieMethodAddParamInt(value)
    elseif kind == 'float' then
        ScaleformMovieMethodAddParamFloat(value)
    elseif kind == 'bool' then
        ScaleformMovieMethodAddParamBool(value)
    else
        ScaleformMovieMethodAddParamTextureNameString(value)
    end
end

---Links the prop model of a sign to its render target, once the model is in memory (the game looks for the texture
---to replace in the loaded model: a link made before does nothing). Asks for the model while it is not loaded.
---@param def table
---@param state table sign state: state.model is set when the model was requested here (released on stop)
---@param force boolean link even if a link answers (target registered again: an old link does not draw)
---@return boolean linked
function Signage.link(def, state, force)
    local model = GetHashKey(def.model)
    if not force and IsNamedRendertargetLinked(model) then
        return true
    end
    if not HasModelLoaded(model) then
        if IsModelInCdimage(model) then
            RequestModel(model)
            state.model = model
        end
        return false
    end
    LinkNamedRendertarget(model)
    return IsNamedRendertargetLinked(model)
end

---Claims the render target of a definition (registers it if nobody did, links the model when it is loaded) and
---returns its id.
---@param def table
---@param state table sign state (state.relink = the link must be made again, state.linked)
---@return integer renderId
function Signage.claim(def, state)
    local slot = Signage.targets[def.renderTarget]
    if not slot then
        slot = { users = 0, owned = false }
        Signage.targets[def.renderTarget] = slot
    end
    if not IsNamedRendertargetRegistered(def.renderTarget) then
        RegisterNamedRendertarget(def.renderTarget, false)
        slot.owned = true
        -- a target registered again (after a release) is linked again: the game scripts link right after they
        -- register, never with an older link (am_mp_property_int)
        state.relink = true
    end
    state.linked = Signage.link(def, state, state.relink)
    if state.linked then
        state.relink = false
    end
    slot.users = slot.users + 1
    return GetNamedRendertargetRenderId(def.renderTarget)
end

---Check made every 500 ms while the sign is drawn: target still registered, model linked (linked again when the
---game dropped it or it was not loaded yet), render id read again.
---@param def table
---@param state table
function Signage.check(def, state)
    local slot = Signage.targets[def.renderTarget]
    if not IsNamedRendertargetRegistered(def.renderTarget) then
        RegisterNamedRendertarget(def.renderTarget, false)
        if slot then
            slot.owned = true
        end
        state.relink = true
    end
    state.linked = Signage.link(def, state, state.relink)
    if state.linked then
        state.relink = false
    end
    local renderId = GetNamedRendertargetRenderId(def.renderTarget)
    if renderId ~= 0 then
        state.renderId = renderId
    end
end

---Gives back a render target claimed by `Signage.claim`: released when its last user stops, if we registered it.
---@param name string
function Signage.unclaim(name)
    local slot = Signage.targets[name]
    if not slot then
        return
    end
    slot.users = slot.users - 1
    if slot.users > 0 then
        return
    end
    Signage.targets[name] = nil
    if slot.owned and IsNamedRendertargetRegistered(name) then
        ReleaseNamedRendertarget(name)
    end
end

---Draws the movie on its render target for one frame, as the game scripts do.
---@param def table
---@param movie integer
---@param renderId integer
function Signage.drawFrame(def, movie, renderId)
    local r = def.rect or Signage.DEFAULT_RECT
    SetTextRenderId(renderId)
    SetScriptGfxDrawOrder(4)
    SetScriptGfxDrawBehindPausemenu(true)
    if def.gfxAlign then
        SetScriptGfxAlign(def.gfxAlign[1], def.gfxAlign[2])
    end
    DrawScaleformMovie(movie, r[1], r[2], r[3], r[4], 255, 255, 255, 255, 0)
    SetTextRenderId(GetDefaultScriptRendertargetRenderId())
    if def.gfxAlign then
        ResetScriptGfxAlign()
    end
end

---Requests the movie until it is loaded, as the game scripts do (they request it again on every frame until it is
---there), or until LOAD_TIMEOUT_MS / the sign is stopped.
---@return integer movie
---@return boolean loaded
local function loadMovie(def, state)
    local movie = RequestScaleformMovie(def.scaleform)
    local deadline = GetGameTimer() + Signage.LOAD_TIMEOUT_MS
    while not HasScaleformMovieLoaded(movie) and not state.stop do
        if GetGameTimer() >= deadline then
            return movie, false
        end
        Wait(100)
        movie = RequestScaleformMovie(def.scaleform)
    end
    return movie, HasScaleformMovieLoaded(movie)
end

local function run(id, interior, def, state)
    local movie, loaded
    while not state.stop do
        state.phase = 'loading'
        movie, loaded = loadMovie(def, state)
        if loaded or state.stop then
            break
        end
        state.phase = 'retrying'
        DisDevIpl.Util.logOnce('sign:' .. id, 'sign of "%s": %s still loading, trying again', id, def.scaleform)
        SetScaleformMovieAsNoLongerNeeded(movie)
        Wait(Signage.RETRY_MS)
    end
    if loaded and not state.stop then
        BeginScaleformMovieMethod(movie, def.method)
        for _, p in ipairs(Signage.params(def, state.text, state.style)) do
            push(p[1], p[2])
        end
        EndScaleformMovieMethod()
        if def.largeRt then
            SetScaleformMovieToUseLargeRt(movie, true)
        end
        -- link and render id checked once the movie is there (the prop is loaded by now), then every 500 ms
        Signage.check(def, state)
        state.phase = 'drawing'
        -- loaded once while within the radius; drawn only while the player is inside
        DisDevIpl.Apply.whileInside(interior, state, function()
            Signage.drawFrame(def, movie, state.renderId)
        end, function()
            Signage.check(def, state)
        end)
    end
    if movie then
        SetScaleformMovieAsNoLongerNeeded(movie)
    end
end

---Starts, changes or stops the sign of an interior the player is in.
---@param entry table
---@param interior integer interior handle
---@param choices table effective choices (choices.sign = text, choices.style = style)
function Signage.update(entry, interior, choices)
    local text, style = choices.sign, choices.style
    local def = DisDevIpl.Catalogue.signageOf(entry)
    local current = Signage.active[entry.id]
    local wanted = DisDevIpl.Apply.global.s and Signage.validDefinition(def) and type(text) == 'string' and text ~= ''
    if current and (not wanted or current.text ~= text or current.style ~= style) then
        Signage.stop(entry.id)
        current = nil
    end
    if wanted and def and not current then
        -- claimed here, synchronously: a sign stopped earlier on the same watcher tick (teleport) gave its target back
        local state = { stop = false, text = text, style = style, target = def.renderTarget, interior = interior }
        state.renderId = Signage.claim(def, state)
        Signage.active[entry.id] = state
        CreateThread(function()
            run(entry.id, interior, def, state)
        end)
    end
end

---Stops the sign of an interior: its render target is given back at once, the thread ends on its next frame.
---@param id string
function Signage.stop(id)
    local state = Signage.active[id]
    if state then
        state.stop = true
        Signage.active[id] = nil
        Signage.unclaim(state.target)
        if state.model then
            SetModelAsNoLongerNeeded(state.model)
            state.model = nil
        end
    end
end

---Stops every sign (resource stop).
function Signage.stopAll()
    for id in pairs(Signage.active) do
        Signage.stop(id)
    end
end
