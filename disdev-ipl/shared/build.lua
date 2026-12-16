-- DisDev IPL - every GTA V interior and map state for FiveM (standalone)
-- By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
-- MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

-- Game build and platform. `Build.check` is pure (tested offline); `Build.detect` reads the natives.

DisDevIpl = DisDevIpl or {}
local Build = DisDevIpl.Build or {}
DisDevIpl.Build = Build

-- Build used by FiveM when `sv_enforceGameBuild` is not set (1604 is the default Legacy build).
Build.DEFAULT = 1604
-- A model that exists only in the game files of GTA V Enhanced (pack mpg9ec).
Build.ENHANCED_PROBE = 's95'

Build.number = Build.number or Build.DEFAULT
Build.platform = Build.platform or 'legacy'

---Reads the build and the platform of this side.
---Client: GetGameBuildNumber() (compared with >= because internal builds exist).
---Server: the native returns 0, so the enforced build convar is read (0 or unset = FiveM default).
function Build.detect()
    if IsDuplicityVersion() then
        local enforced = GetConvarInt('sv_enforceGameBuild', 0)
        Build.number = enforced > 0 and enforced or Build.DEFAULT
        -- The server cannot see the game files: it assumes Legacy (every FiveM server today). Content marked
        -- enhancedOnly is still checked again by each client against its own game.
        Build.platform = 'legacy'
    else
        local n = GetGameBuildNumber()
        Build.number = (n and n > 0) and n or Build.DEFAULT
        Build.platform = IsModelInCdimage(GetHashKey(Build.ENHANCED_PROBE)) and 'enhanced' or 'legacy'
    end
    return Build.number, Build.platform
end

---Can this interior be used on this build and platform?
---@param entry table catalogue entry (minBuild, enhancedOnly)
---@param build? integer defaults to the detected build
---@param platform? string 'legacy' | 'enhanced'
---@return boolean ok
---@return string|nil reason 'needs_build' | 'enhanced_only'
---@return integer|nil needed build needed when the reason is 'needs_build'
function Build.check(entry, build, platform)
    build = build or Build.number
    platform = platform or Build.platform
    if entry.enhancedOnly and platform ~= 'enhanced' then
        return false, 'enhanced_only'
    end
    if (entry.minBuild or 1) > build then
        return false, 'needs_build', entry.minBuild
    end
    return true
end

---Text of the platform for the console.
---@return string
function Build.label()
    return Build.platform == 'enhanced' and 'Enhanced' or 'Legacy'
end
