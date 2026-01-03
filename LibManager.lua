-- Reuse existing table if defined to avoid skipping initialization when Library.lua loads first.
local LibManager = _G.LibManager or {}
_G.LibManager = LibManager

-- If already initialized, avoid redefining functions on subsequent loads.
if LibManager.NewLibrary ~= nil then return end


--- Compares two version objects to determine their order.
--- @param v1 table A version object with Major and Minor fields
--- @param v2 table A version object with Major and Minor fields
--- @return integer 1 if v1 is greater than v2, -1 if v1 is less than v2, 0 if they are equal
local function CompareVersions(v1, v2)
    if v1.Major > v2.Major then
        return 1
    elseif v1.Major < v2.Major then
        return -1
    else
        if v1.Minor > v2.Minor then
            return 1
        elseif v1.Minor < v2.Minor then
            return -1
        else
            return 0
        end
    end
end

--- Creates or retrieves a library with the specified name and version.
---@param LibName string
---@param MajorVersion number
---@param MinorVersion number
---@return Library
function LibManager.NewLibrary(LibName, MajorVersion, MinorVersion)
    if not LibName then
        error("LibManager: LibName is required to create a new library")
    end

    if not MajorVersion or type(MajorVersion) ~= "number" then
        error("LibManager: MajorVersion is required to create a new library")
    end

    if not MinorVersion or type(MinorVersion) ~= "number" then
        error("LibManager: MinorVersion is required to create a new library")
    end

    if not LibManager.Library or type(LibManager.Library.New) ~= "function" then
        error("LibManager: Library class is missing; ensure Library.lua loads before LibManager.NewLibrary")
    end

    local existingLib = _G[LibName]

    -- create the new library instance
    local newLib = LibManager.Library:New(LibName, MajorVersion, MinorVersion);

    -- determine if we should load the new library or keep the existing one
    if existingLib == nil then
        -- no previous older library exists, register new one
        _G[LibName] = newLib;

    elseif CompareVersions(existingLib.Version, newLib.Version) < 0 then
        -- existing library is older, replace it
        _G[LibName] = newLib;
    else
        -- existing library is newer or same version, do not load
        existingLib.ShouldLoad = false;
    end

    return _G[LibName];
end