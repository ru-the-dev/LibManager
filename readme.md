
# LibManager

Lightweight embedded library registration and management for World of Warcraft addons.

## Overview

LibManager is a small framework for registering, loading, and managing embedded Lua libraries in WoW addons. It prevents duplicate loads, resolves version mismatches, and keeps only the newest library version active.

## Features

- **Easy registration**: Simple API to register libraries
- **Lightweight**: Minimal overhead and memory footprint
- **Conflict prevention**: Prevents duplicate library loading
- **Version management**: Handles conflicts gracefully and keeps only the latest version loaded



## Usage

### Let the library initialize itself within the addon

```lua
-- load MyLib V1.0
local VERSION_MAJOR = 1
local VERSION_MINOR = 0
local lib = LibManager.NewLibrary("MyLib", VERSION_MAJOR, VERSION_MINOR)

-- check if we have to load the library
if not lib.ShouldLoad then
    -- Library is already loaded, or a newer version is already present; skip further loading.
    return
end

print("Loading Library: " .. lib.Name .. " V" .. lib.Version.Major .. "." .. lib.Version.Major)

```
> [!NOTE]  
> When `LibManager.NewLibrary("MyLib", VERSION_MAJOR, VERSION_MINOR)` successfully loads, it adds the library to the global namespace (e.g., `local myLib = _G["MyLib"]`). If that version already exists, the existing instance is returned.


### Prevent duplicate loading of other library files


```lua
-- Initialization file already registered the library; grab it from the global namespace and check whether this file should load.
local lib = _G["MyLib"];

if not lib.ShouldLoad then
    -- prevent further loading of the file
   return
end
```


### Practical examples

File: MyLibV1.lua
```lua
-- load MyLib V1.0
local VERSION_MAJOR = 1
local VERSION_MINOR = 0
local Lib = LibManager.NewLibrary("MyLib", VERSION_MAJOR, VERSION_MINOR)

-- check if we have to load the library
if not Lib.ShouldLoad then
    -- Library is already loaded, or a newer version is already present; skip further loading.
    return
end

print("Loading Library: " .. Lib.Name .. " V" .. Lib.Version.Major .. "." .. Lib.Version.Major)

function Lib.Foo()
    print("Bar!")
end
```

File: MyLibV2.lua
```lua
-- load MyLib V2.0
local VERSION_MAJOR = 2
local VERSION_MINOR = 0
local Lib = LibManager.NewLibrary("MyLib", VERSION_MAJOR, VERSION_MINOR)

-- check if we have to load the library
if not Lib.ShouldLoad then
    -- Library is already loaded, or a newer version is already present; skip further loading.
    return
end

print("Loading Library: " .. Lib.Name .. " V" .. Lib.Version.Major .. "." .. Lib.Version.Major)

function Lib.Foo()
    print("Bar!")
    print("Bar!")
    print("Bar!")
end
```

#### Example 1:
If `MyLibV1.lua` is present and loaded in two separate addons, the print runs once and `Foo` is defined once.

#### Example 2:
If the `MyLibV1.lua` is present in 1 AddOn and `MyLibV2.lua` in another AddOn: 

- If `MyLibV1.lua` loads first, it registers the library; when `MyLibV2.lua` runs later, it replaces the older version with the newer one.
- If `MyLibV2.lua` loads first, it registers the newer library; when the addon with the older version runs later, it skips loading.



## Installation

Embed and load LibManager inside your library, then let your library initialize itself as shown above.