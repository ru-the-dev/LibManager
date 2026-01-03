
-- Define the Library class for intellisense
---@class Library
---@field Name string
---@field Version { Major:number, Minor:number }
---@field ShouldLoad boolean

local Library = {};
Library.__index = Library


--- Creates a new library instance with the specified name and version.
--- @param name string: The name of the library.
--- @param major number: The major version number.
--- @param minor number: The minor version number.
--- @return Library: A new library instance with Name, Version, and ShouldLoad fields.
function Library:New(name, major, minor)
    local instance = setmetatable({}, Library)
    instance.Name = name
    instance.Version = { Major = major, Minor = minor }
    instance.ShouldLoad = true
    return instance
end


_G.LibManager = _G.LibManager or {}
_G.LibManager.Library = _G.LibManager.Library or Library