-- == Standalone Vape V4 Disguise Script ==
--959028788 atpaster Fleureavery, 2293855847 imCherry511 mxsynry, 7303329167 VampireRachie extar, 1942779387 kanphurich12345 NJ1, 2814169921 whywhywhywhyjustwhya sharkfallen,10394362390 ultimateaura27 SushiSigma, 8625608859 zxwnvc nuvn, 10747085267 Teto_Shenanigans Teto_Shenanigans, 5729496417 BumblingAnne BumblingAnne, 5365226172 BiGG BIGGAMING144, 1120303861 Petchji Petch_ji

-- ========== CONFIGURATION ==========
local DISGUISE_USER_ID = "zxwnvc"             -- e.g. "Builderman" or 156

-- Use a username or UserId for duplicate display names.
local TARGET_PLAYER_IN_SERVER = nil             -- nil = use DISGUISE_USER_ID above
local TARGET_PLAYER_MATCH = "auto"             -- "auto", "username", "displayName", "userId"

local SHOW_STATUS_PANEL = false
local CHAT_COLOR_MODE = "auto" -- "auto", "target", "preserve"
local CHAT_PREFIX_DEBUG = false -- Set true to inspect ChatPrefixLog
local CHAT_PREFIX_LOG_LIMIT = 120
-- Use these if a game replaces your chat name with an unrelated nickname.
local CHAT_NAME_ALIASES = {
    -- "MyInGameChatNickname",
}
local CHAT_NAME_OVERRIDE = nil -- nil uses the disguise's display name
-- Added before/after the game's existing [TAG] prefixes.
local CHAT_TAGS_BEFORE = {
    -- {text="[RYU]", color="#FFAA44"},
    {text="[DEVELOPER]", color="#FFAA44"},
}
local CHAT_TAGS_AFTER = {
    -- "[VIP]",
}
local STATUS_PANEL_SECONDS = 8
local LOCAL_TEXT_LABEL_PATHS = {
    -- "HUD.PlayerName",
}
-- Custom thumbnail paths.
local LOCAL_THUMBNAIL_FIELDS = {
    -- {root="playerGui", path="AvatarPreview.Portrait", kind="HeadShot", size=150},
    -- {root="character", path="Head.PreviewBillboard.Portrait", kind="HeadShot", size=150},
}
local QUIT = false                            -- Set true to revert everything and stop
local MODE = 5                                -- 1=avatar + identity, 2=identity, 3=avatar, 4=GUI, 5=avatar + GUI
local USE_PRESET = true
local SELECTED_PRESET = "callie"             -- or "CAC_Avatar", "Sh4rkle", "don_tachyon", or 1, 2, 3, 4
local FACELESS = true
local HEADLESS = true
local SPOOF_HUMANOID_NAMETAG = true           -- Set true if you want the nametag, false if it breaks the game
-- Old Workspace workaround:
-- ["Workspace"] = true, -- I DONT KNOW WHY THIS FIXES BLOCK TALE'S ERROR BUT DISABLE THIS IF YOU WANT NAMETAGS AND BILLBOARD GUI CREDENTIAL SPOOFING TO WORK!!
local RIG_READY_TIMEOUT = 15  -- Essential body parts only
local APPEARANCE_READY_TIMEOUT = 1  -- R6 only
local LIVE_TARGET_TIMEOUT = 1  -- Live target snapshot wait
local CACHE_TARGET_AVATAR = true
local AVATAR_CACHE_SECONDS = 300
local AVATAR_PREPARE_TIMEOUT = 10
local R15_PREFER_LIVE_APPEARANCE = true
local R6_Converter_Girl = true               -- Convert default R15 body parts; preserve custom packages (e.g. Korblox)
local R6_CONVERTER_DEFAULT_HEAD_ID = 109439203038981 -- VampireRachie head; only replaces a default R15 head
local GIRL_R6_TORSO_ID = 48474356
local GIRL_CONVERTER_PARTS = {
    Torso = 104210528156519,
    LeftArm = 125306292717540,
    RightArm = 134304843829942,
    LeftLeg = 95986238338296,
    RightLeg = 113197045216633,
}
local NORMAL_CONVERTER_PARTS = {
    Torso = 110496664617589,
    LeftArm = 90916296030693,
    RightArm = 95582795932509,
    LeftLeg = 133236049565999,
    RightLeg = 139607718,
}
local R15_ALIGN_FEET = true
local R15_FIRST_PERSON_FADE = true
local R15_SCALE_OVERRIDES = {                -- Empty = preserve target scales
    -- HeightScale = 1.05,
    -- WidthScale = 0.85,
    -- DepthScale = 0.85,
    -- HeadScale = 0.95,
    -- BodyTypeScale = 0.7,
    -- ProportionScale = 0.5,
}
local WATCH_LATE_APPEARANCE = true
local LATE_ASSET_WINDOW_SECONDS = 12

local PLAY_INTRO = true
local FORCE_REPLAY_INTRO = false
local INTRO_TITLE = "RYU DISGUISE"
local INTRO_SHOW_TARGET = true


-- ========== VERIFICATION BADGE ==========
local FORCE_VERIFIED = true                   -- Set true to show verified badge for disguised user
local FORCE_PREMIUM = false                  -- Show the original Premium icon locally
local FORCE_PLUS = false                     -- Show native Plus locally
local FORCE_DIAMOND = true                 -- Alternate subscription diamond
local FORCE_FRIEND = false                  -- Friend icon (visual only)
local FORCE_DEVELOPER = true               -- Place developer icon (visual only)
-- Fallback badge offsets.
local BADGE_COLUMN_OFFSET = 20
local BADGE_VERTICAL_OFFSET = 1.5  -- Move badge down
local SHOW_BADGE_ON_REVERT = false            -- Set true to also show badge for your original account after revert

-- Badge keys accept UserIds, usernames, or display:Name.
-- auto uses readable status; other styles are local decorations.
local CUSTOM_PLAYER_BADGES = {
    -- [123456789] = {style="auto"},
    -- ["SomeUsername"] = {style="verified"},
    -- ["display:BIGG"] = {style="badges", badges={"verified","star"}},
    -- ["@SomeOtherUser"] = {style="badges", badges={"star", "premium"}},
    -- ["AnotherUser"] = {style="employee"},
    -- ["SomePlayer"] = {style="plus"}, -- premium, diamond, friend, developer also supported
    -- ["LegacyPremium"] = {style="premium_legacy"}, -- original 16px Premium texture
    -- Manual rules override FORCE_*.
    -- ["EmojiUser"] = {style="emoji", value="🧌"},
    -- ["ImageUser"] = {style="image", value="rbxassetid://123456789"},
    -- [1234567890] = {style="none"},
}
local CUSTOM_PLAYER_DISPLAY_NAMES = {
    -- ["SomeUsername"] = "Custom display name",
    -- ["display:BIGG"] = "Custom name for any in-server player showing BIGG",
    -- [123456789] = "Custom display name",
    -- ["OtherPlayer"] = {target="Builderman"}, -- Username, display name and avatar in local UI
    -- [123456789] = {displayName="New Name", username="NewHandle", avatarUserId=156},
    -- Put {style="auto"} in CUSTOM_PLAYER_BADGES to mirror the target's readable badges.
}
local MATCH_DISGUISED_ACCOUNT_BADGE = true
-- Mirror native verification.
local MIRROR_REAL_VERIFIED_FOR_OTHERS = true
-- Group badges are membership hints only.
local AUTO_DETECT_VIDEO_STARS_GROUP = true
local AUTO_DETECT_ROBLOX_OFFICIAL_GROUP = true


--^^ i couldn't get this to work so if somebody ever get hold of this script pls help me, you can search "PlayerImage" on Dex and find the correct location to put badge textures.


-- AVATAR_PRESETS: To make an avatar preset, join Catalog AVatar Creator and use remote spy to log remotes, load an avatar and find a specific remote that have a bunch of appearance descriptions, copy the code and just ask an AI to reformat the code to look like these below for you.
-- ========== PRESETS ==========
local AVATAR_PRESETS = {
    callie = {
    ["AccessoryRefinements"] = {},
    ["BackAccessory"] = "",
    ["BodyTypeScale"] = 0,
    ["ClimbAnimation"] = 0,
    ["DepthScale"] = 0.92000001668930054,
    ["Face"] = 0,
    ["FaceAccessory"] = "12899750891,12899743563",
    ["FallAnimation"] = 0,
    ["FrontAccessory"] = "",
    ["GraphicTShirt"] = 0,
    ["HairAccessory"] = "16385019636,15057565443,14761647657",
    ["HatAccessory"] = "16613435982",
    ["Head"] = 15093053680,
    ["HeadColor"] = Color3.fromRGB(0, 218, 220),
    ["HeadScale"] = 1,
    ["HeightScale"] = 1,
    ["IdleAnimation"] = 0,
    ["JumpAnimation"] = 0,
    ["LayeredAccessories"] = {},
    ["LeftArm"] = 0,
    ["LeftArmColor"] = Color3.fromRGB(248, 248, 248),
    ["LeftLeg"] = 0,
    ["LeftLegColor"] = Color3.fromRGB(248, 248, 248),
    ["MoodAnimation"] = 14618207727,
    ["NeckAccessory"] = "110511589376384,17532050943",
    ["Pants"] = 74816262786091,
    ["ProportionScale"] = 0,
    ["RightArm"] = 0,
    ["RightArmColor"] = Color3.fromRGB(248, 248, 248),
    ["RightLeg"] = 0,
    ["RightLegColor"] = Color3.fromRGB(248, 248, 248),
    ["RunAnimation"] = 0,
    ["Shirt"] = 75297147783271,
    ["ShouldersAccessory"] = "17192310806",
    ["StaticFacialAnimation"] = false,
    ["SwimAnimation"] = 0,
    ["Torso"] = 48474356,
    ["TorsoColor"] = Color3.fromRGB(248, 248, 248),
    ["WaistAccessory"] = "133243909555440",
    ["WalkAnimation"] = 0,
    ["WidthScale"] = 0.85000002384185791,
},
    shy = {
    ["AccessoryRefinements"] = {
        ["115945884642261"] = {
            ["Position"] = Vector3.new(0.0146484375, 0.23699951171875, -0.173828125),
            ["Rotation"] = Vector3.new(-12.877001762390137, 0, 0),
        },
    },
    ["BackAccessory"] = "",
    ["BodyTypeScale"] = 0,
    ["ClimbAnimation"] = 76379242030991,
    ["DepthScale"] = 1,
    ["Face"] = 0,
    ["FaceAccessory"] = "15284805647",
    ["FallAnimation"] = 91643613392362,
    ["FrontAccessory"] = "14346037632",
    ["GraphicTShirt"] = 0,
    ["HairAccessory"] = "110169021882604",
    ["HatAccessory"] = "115945884642261,18907046407",
    ["Head"] = 93284605198888,
    ["HeadColor"] = Color3.fromRGB(248, 248, 248),
    ["HeadScale"] = 1,
    ["HeightScale"] = 1,
    ["IdleAnimation"] = 78450566495634,
    ["JumpAnimation"] = 132282302902424,
    ["LayeredAccessories"] = {},
    ["LeftArm"] = 125306292717540,
    ["LeftArmColor"] = Color3.fromRGB(248, 248, 248),
    ["LeftLeg"] = 95986238338296,
    ["LeftLegColor"] = Color3.fromRGB(248, 248, 248),
    ["MoodAnimation"] = 14618207727,
    ["NeckAccessory"] = "",
    ["Pants"] = 9748157187,
    ["ProportionScale"] = 0,
    ["RightArm"] = 134304843829942,
    ["RightArmColor"] = Color3.fromRGB(248, 248, 248),
    ["RightLeg"] = 113197045216633,
    ["RightLegColor"] = Color3.fromRGB(248, 248, 248),
    ["RunAnimation"] = 128523585846861,
    ["Shirt"] = 132396875352887,
    ["ShouldersAccessory"] = "",
    ["StaticFacialAnimation"] = false,
    ["SwimAnimation"] = 76671095971322,
    ["Torso"] = 104210528156519,
    ["TorsoColor"] = Color3.fromRGB(17, 17, 17),
    ["WaistAccessory"] = "18425052550",
    ["WalkAnimation"] = 124731856511310,
    ["WidthScale"] = 1,
},
    Sh4rkle = {["HatAccessory"]="15130937205,89310278438015",["MoodAnimation"]=10647852134,["Face"]=0,["ProportionScale"]=0.5,["ClimbAnimation"]=0,["Shirt"]=122227289060476,["FaceAccessory"]="18755661953,93436334523577",["RightArmColor"]=Color3.fromRGB(205,143,106),["HairAccessory"]="13580731569,115651461024258,86697704334862,17332687862,82961371754797",["RightArm"]=0,["Head"]=14488197116,["FallAnimation"]=0,["TorsoColor"]=Color3.fromRGB(205,143,106),["DepthScale"]=0.85,["LeftArm"]=0,["HeightScale"]=0.9,["LeftLeg"]=0,["RightLegColor"]=Color3.fromRGB(205,143,106),["LeftLegColor"]=Color3.fromRGB(205,143,106),["WidthScale"]=0.7,["BodyTypeScale"]=0,["RunAnimation"]=0,["LeftArmColor"]=Color3.fromRGB(205,143,106),["Pants"]=85132175619863,["MakeupItems"]={},["StaticFacialAnimation"]=false,["RightLeg"]=0,["GraphicTShirt"]=0,["AccessoryRefinements"]={},["JumpAnimation"]=0,["WalkAnimation"]=0,["Torso"]=48474356,["SwimAnimation"]=0,["BackAccessory"]="",["NeckAccessory"]="",["HeadColor"]=Color3.fromRGB(205,143,106),["IdleAnimation"]=0,["FrontAccessory"]="",["HeadScale"]=0.95,["ShouldersAccessory"]="",["LayeredAccessories"]={},["WaistAccessory"]="127936022542178"},
    reimu = {["HatAccessory"]="112641415774147,125212675822009,86490835589304",["MoodAnimation"]=0,["Face"]=0,["ProportionScale"]=0,["ClimbAnimation"]=0,["Shirt"]=18981403307,["FaceAccessory"]="123908132457572,13263627763,16820830631",["RightArmColor"]=Color3.fromRGB(248,248,248),["HairAccessory"]="82278523219175",["RightArm"]=79712891959327,["Head"]=0,["FallAnimation"]=0,["TorsoColor"]=Color3.fromRGB(248,248,248),["DepthScale"]=1,["LeftArm"]=85238692471952,["HeightScale"]=1,["LeftLeg"]=108412038720643,["RightLegColor"]=Color3.fromRGB(248,248,248),["LeftLegColor"]=Color3.fromRGB(248,248,248),["WidthScale"]=1,["BodyTypeScale"]=0,["RunAnimation"]=0,["LeftArmColor"]=Color3.fromRGB(248,248,248),["Pants"]=14825545392,["MakeupItems"]={},["StaticFacialAnimation"]=false,["RightLeg"]=73471950784562,["GraphicTShirt"]=0,["AccessoryRefinements"]={["123908132457572"]={["Position"]=Vector3.new(0,-0.038,0)},["16820830631"]={["Position"]=Vector3.new(0,0.049,0)}},["JumpAnimation"]=0,["WalkAnimation"]=0,["Torso"]=48474356,["SwimAnimation"]=0,["BackAccessory"]="",["NeckAccessory"]="77895440821091",["HeadColor"]=Color3.fromRGB(248,248,248),["IdleAnimation"]=0,["FrontAccessory"]="",["HeadScale"]=1,["ShouldersAccessory"]="107811170784889,140584645828066,102455462492142,79563359216751",["LayeredAccessories"]={},["WaistAccessory"]="132465627842809,99218342605390"},
    don_tachyon = {["HatAccessory"]="",["MoodAnimation"]=10647852134,["Face"]=0,["ProportionScale"]=0.5,["ClimbAnimation"]=104741822987331,["Shirt"]=99874075549741,["FaceAccessory"]="124900743243806,138438969829415",["RightArmColor"]=Color3.fromRGB(255,229,213),["HairAccessory"]="107765335190311",["RightArm"]=0,["Head"]=14488197116,["FallAnimation"]=658831500,["TorsoColor"]=Color3.fromRGB(255,229,213),["DepthScale"]=0.9,["LeftArm"]=0,["HeightScale"]=0.95,["LeftLeg"]=0,["RightLegColor"]=Color3.fromRGB(255,229,213),["LeftLegColor"]=Color3.fromRGB(255,229,213),["WidthScale"]=0.75,["BodyTypeScale"]=0,["RunAnimation"]=0,["LeftArmColor"]=Color3.fromRGB(255,229,213),["Pants"]=128356678900185,["MakeupItems"]={},["StaticFacialAnimation"]=false,["RightLeg"]=0,["GraphicTShirt"]=0,["AccessoryRefinements"]={},["JumpAnimation"]=658832070,["WalkAnimation"]=0,["Torso"]=48474356,["SwimAnimation"]=128475661806875,["BackAccessory"]="94628588417130",["NeckAccessory"]="",["HeadColor"]=Color3.fromRGB(255,229,213),["IdleAnimation"]=18538150608,["FrontAccessory"]="120643177202605",["HeadScale"]=1,["ShouldersAccessory"]="",["LayeredAccessories"]={},["WaistAccessory"]="109642007614829"},
}

local function getSelectedPreset()
    if type(SELECTED_PRESET)=="string" then return AVATAR_PRESETS[SELECTED_PRESET] end
    if type(SELECTED_PRESET)=="number" then local i=1 for _,p in pairs(AVATAR_PRESETS) do if i==SELECTED_PRESET then return p end i=i+1 end end
    return nil
end

-- ========== SERVICES ==========
local Players=game:GetService("Players")
local CoreGui=game:GetService("CoreGui")
local TweenService=game:GetService("TweenService")
local player=Players.LocalPlayer

pcall(function()
    local pg = player:FindFirstChildOfClass("PlayerGui")
    local previous = pg and pg:FindFirstChild("RyuStatusPanel")
    if previous then previous:Destroy() end
end)
local statusGui, statusText, statusVersion
local statusRecent = {}
local statusLast = {}
local statusColors = {info="#8CB8FF", ok="#77E0B5", warning="#FFCD79", error="#FF8585"}
local statusEnabled = true
local function statusEscape(value)
    return tostring(value):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
end
local function status(level, ...)
    if not SHOW_STATUS_PANEL or not statusEnabled then return end
    local values = table.pack(...)
    local pieces = {}
    for i = 1, values.n do pieces[i] = tostring(values[i]) end
    local message = table.concat(pieces, " "):gsub("^Ryu Disguise:%s*", "")
    if #message > 240 then message = message:sub(1, 237) .. "..." end
    local now = os.clock()
    if statusLast[message] and now - statusLast[message] < 8 then return end
    if #statusRecent >= 4 then table.remove(statusRecent, 1) end
    for key, time in pairs(statusLast) do if now - time >= 8 then statusLast[key] = nil end end
    local count = 0
    for _ in pairs(statusLast) do count = count + 1 end
    if count >= 32 then statusLast = {} end
    statusLast[message] = now
    statusRecent[#statusRecent+1] = {level=level, message=message}
    pcall(function()
        local pg = player:FindFirstChildOfClass("PlayerGui")
        if not pg then return end
        if not statusGui or not statusGui.Parent then
            local previous = pg:FindFirstChild("RyuStatusPanel")
            if previous then previous:Destroy() end
            statusGui = Instance.new("ScreenGui")
            statusGui.Name = "RyuStatusPanel"
            statusGui.ResetOnSpawn = false
            statusGui.DisplayOrder = 10001
            statusGui.Parent = pg
            statusText = Instance.new("TextLabel")
            statusText.Name = "Status"
            statusText.AnchorPoint = Vector2.new(1, 1)
            statusText.Position = UDim2.new(1, -16, 1, -20)
            statusText.Size = UDim2.fromOffset(320, 100)
            statusText.BackgroundColor3 = Color3.fromRGB(20, 23, 30)
            statusText.BackgroundTransparency = 0.12
            statusText.BorderSizePixel = 0
            statusText.TextColor3 = Color3.fromRGB(235, 240, 250)
            statusText.Font = Enum.Font.GothamMedium
            statusText.TextSize = 12
            statusText.TextWrapped = true
            statusText.RichText = true
            statusText.TextXAlignment = Enum.TextXAlignment.Left
            statusText.TextYAlignment = Enum.TextYAlignment.Center
            statusText.Parent = statusGui
            local corner = Instance.new("UICorner")
            corner.CornerRadius = UDim.new(0, 8)
            corner.Parent = statusText
            local pad = Instance.new("UIPadding")
            pad.PaddingLeft = UDim.new(0, 12)
            pad.PaddingRight = UDim.new(0, 12)
            pad.Parent = statusText
        end
        local lines = {}
        for _, entry in ipairs(statusRecent) do
            lines[#lines+1] = '<font color="' .. (statusColors[entry.level] or statusColors.info) .. '">' .. string.upper(entry.level) .. '</font>  ' .. statusEscape(entry.message)
        end
        statusText.Text = table.concat(lines, "\n")
        statusGui.Enabled = true
        statusVersion = (statusVersion or 0) + 1
        local version = statusVersion
        task.delay(STATUS_PANEL_SECONDS, function()
            if version == statusVersion and statusGui and statusGui.Parent then statusGui.Enabled = false end
        end)
    end)
end
local function stopStatus()
    statusEnabled = false
    statusVersion = (statusVersion or 0) + 1
    if statusGui then pcall(function() statusGui:Destroy() end) end
    statusGui, statusText = nil, nil
end

local function resolveAccountUserId(identifier)
    if type(identifier) == "number" and identifier > 0 then return identifier end
    if type(identifier) ~= "string" then return nil, "expected UserId or username" end
    local key = identifier:gsub("^@", "")
    if key:match("^%d+$") then return tonumber(key) end
    if key == "" then return nil, "empty username" end
    for _, existing in ipairs(Players:GetPlayers()) do
        if existing.Name:lower() == key:lower() then return existing.UserId end
    end
    local ok, result = pcall(function() return Players:GetUserIdFromNameAsync(key) end)
    if ok and type(result) == "number" then return result end
    return nil, tostring(result)
end

-- Usernames take precedence; duplicate display names are rejected.
local function resolveServerTarget(query, match)
    if typeof(query) == "Instance" and query:IsA("Player") then
        if query == player then return nil, "target must be another player" end
        if not query:IsDescendantOf(Players) then return nil, "player is not in this server" end
        return query
    end
    local needle = tostring(query or ""):match("^%s*(.-)%s*$")
    if needle == "" then return nil, "empty server target" end
    local kind = (match or "auto"):lower()
    local prefix, value = needle:match("^(%a+):%s*(.+)$")
    if prefix then
        prefix = prefix:lower()
        if prefix == "display" or prefix == "displayname" then kind = "displayname"
        elseif prefix == "username" or prefix == "name" then kind = "username"
        elseif prefix == "id" or prefix == "userid" then kind = "userid"
        else return nil, "unknown target prefix: " .. prefix end
        needle = value:match("^%s*(.-)%s*$")
    elseif needle:sub(1,1) == "@" then
        kind, needle = "username", needle:sub(2)
    end
    if kind ~= "auto" and kind ~= "username" and kind ~= "displayname" and kind ~= "userid" then
        return nil, "invalid TARGET_PLAYER_MATCH: " .. tostring(match)
    end
    local lowered = needle:lower()
    local numeric = tonumber(needle)
    local others = {}
    for _, other in ipairs(Players:GetPlayers()) do
        if other ~= player then others[#others+1] = other end
    end
    if kind == "auto" or kind == "userid" then
        if numeric and numeric > 0 and numeric % 1 == 0 then
            for _, other in ipairs(others) do
                if other.UserId == numeric then return other end
            end
        end
        if kind == "userid" then return nil, "no player with UserId " .. needle end
    end
    if kind == "auto" or kind == "username" then
        for _, other in ipairs(others) do
            if other.Name:lower() == lowered then return other end
        end
        if kind == "username" then return nil, "no player with username " .. needle end
    end
    local matches = {}
    for _, other in ipairs(others) do
        if other.DisplayName:lower() == lowered then matches[#matches+1] = other end
    end
    if #matches == 1 then return matches[1] end
    if #matches > 1 then
        local names = {}
        for _, other in ipairs(matches) do names[#names+1] = "@" .. other.Name .. " (" .. other.UserId .. ")" end
        table.sort(names)
        return nil, "display name '" .. needle .. "' is ambiguous: " .. table.concat(names, ", ")
    end
    return nil, "no player matched '" .. needle .. "' in the current server"
end

local IN_SERVER_TARGET_PLAYER = nil
if not QUIT then
    local requested = DISGUISE_USER_ID
    if TARGET_PLAYER_IN_SERVER ~= nil and TARGET_PLAYER_IN_SERVER ~= "" then
        local target, err = resolveServerTarget(TARGET_PLAYER_IN_SERVER, TARGET_PLAYER_MATCH)
        if not target then status("error", err); return end
        IN_SERVER_TARGET_PLAYER = target
        requested = target.UserId
        status("info", "Ryu Disguise: in-server target @" .. target.Name .. " (" .. target.UserId .. ")")
    end
    local id, err = resolveAccountUserId(requested)
    if not id then status("error", "Target profile could not be resolved:", err); return end
    DISGUISE_USER_ID = id
end

-- ========== PERSISTENT STORAGE ==========
if not getgenv().Ryu_Disguise then
    getgenv().Ryu_Disguise = {
        Original = {
            Name = player.Name,
            DisplayName = player.DisplayName,
            UserId = player.UserId,
            Desc = (function()
                local ok, desc = pcall(function() return Players:GetHumanoidDescriptionFromUserIdAsync(player.UserId) end)
                return ok and desc or nil
            end)()
        },
        Disguised = nil,
        Active = false
    }
end

if not getgenv().Ryu_Disguise.Original then
    getgenv().Ryu_Disguise.Original = {
        Name = player.Name,
        DisplayName = player.DisplayName,
        UserId = player.UserId,
        Desc = (function()
                local ok, desc = pcall(function() return Players:GetHumanoidDescriptionFromUserIdAsync(player.UserId) end)
                return ok and desc or nil
            end)()
    }
end

-- ========== GLOBAL LIFECYCLE (prevents stacking across executions) ==========
local STATE = getgenv().Ryu_Disguise

-- Disconnect previous hooks.
if STATE.cleanup then
    pcall(STATE.cleanup)
    STATE.cleanup = nil
end
if STATE.Connections then
    for _, conn in ipairs(STATE.Connections) do
        pcall(function() if conn.Connected then conn:Disconnect() end end)
    end
end

STATE.Connections = {}
STATE.Watched     = setmetatable({}, {__mode = "k"})
STATE.Scanned     = setmetatable({}, {__mode = "k"})
STATE.Pending     = {}

local function track(conn)
    if conn then table.insert(STATE.Connections, conn) end
    return conn
end

local function clearGlobalWatchers()
    STATE.Watched = setmetatable({}, {__mode = "k"})
    STATE.Scanned = setmetatable({}, {__mode = "k"})
    STATE.Pending = {}
end

local ORIG = getgenv().Ryu_Disguise.Original

-- ========== SPOOF SETTINGS ==========
local DISGUISE_NAME = "DisguisedPlayer"
local DISGUISE_DISPLAY = nil
local DISGUISED_ACCOUNT_IS_VERIFIED = false
if IN_SERVER_TARGET_PLAYER then
    -- Fall back to the in-server Player.
    DISGUISE_NAME = IN_SERVER_TARGET_PLAYER.Name
    DISGUISE_DISPLAY = IN_SERVER_TARGET_PLAYER.DisplayName
    local ok, verified = pcall(function() return IN_SERVER_TARGET_PLAYER.HasVerifiedBadge end)
    DISGUISED_ACCOUNT_IS_VERIFIED = ok and verified == true
end
pcall(function()
    local infos = game:GetService("UserService"):GetUserInfosByUserIdsAsync({DISGUISE_USER_ID})
    if infos and #infos > 0 then
        DISGUISE_NAME = infos[1].Username
        DISGUISE_DISPLAY = infos[1].DisplayName
        DISGUISED_ACCOUNT_IS_VERIFIED = infos[1].HasVerifiedBadge == true
    end
end)
-- Resolve username.
local okUsername, resolvedUsername = pcall(function()
    return Players:GetNameFromUserIdAsync(DISGUISE_USER_ID)
end)
if okUsername and type(resolvedUsername) == "string" and resolvedUsername ~= "" then
    DISGUISE_NAME = resolvedUsername
end
DISGUISE_DISPLAY = DISGUISE_DISPLAY or DISGUISE_NAME

-- Save previous profile for switching.
local PREVIOUS_DISGUISED = getgenv().Ryu_Disguise.Disguised

getgenv().Ryu_Disguise.Disguised = {
    Name = DISGUISE_NAME,
    DisplayName = DISGUISE_DISPLAY,
    UserId = DISGUISE_USER_ID
}

local DISGUISED = getgenv().Ryu_Disguise.Disguised


local stopPlayerListWatcher, getPlayerListRoot, getOtherProfile, getRequestedBadge, normalizeBadgeList
local dropdownParts, thumbnailUserId, replacePlayerList, watchPlayerList, restorePlayerListVisuals
local otherProfileToken, dropdownTrace
do
-- Player list
-- PlayerEntry_<UserId> always uses the real account ID.
local playerListWatcher = nil
local playerListConnections = {}
local playerListRootConnections = {}
local dropdownRowHooks = setmetatable({}, {__mode = "k"})
local releasePlayerListRow
local dropdownSelectedId, dropdownSelectedAt
local playerListRootWatched = nil
local playerListQueued = false
STATE.BadgePendingEntries = setmetatable({}, {__mode = "k"})
STATE.BadgeLabelHooks = setmetatable({}, {__mode = "k"})
STATE.PlayerListOriginalText = setmetatable({}, {__mode = "k"})

function stopPlayerListWatcher()
    STATE.PlayerListToken = nil
    if STATE.PlayerListTask then pcall(task.cancel, STATE.PlayerListTask); STATE.PlayerListTask = nil end
    STATE.RefreshPlayerListRules = nil
    for _, conn in ipairs(playerListConnections) do
        pcall(function() conn:Disconnect() end)
    end
    for _, conn in ipairs(playerListRootConnections) do
        pcall(function() conn:Disconnect() end)
    end
    table.clear(playerListConnections)
    table.clear(playerListRootConnections)
    if releasePlayerListRow then
        for entry in pairs(dropdownRowHooks) do releasePlayerListRow(entry) end
    end
    for label, hooks in pairs(STATE.BadgeLabelHooks) do
        for _, connection in ipairs(hooks) do
            pcall(function() connection:Disconnect() end)
        end
        STATE.BadgeLabelHooks[label] = nil
    end
    dropdownRowHooks = setmetatable({}, {__mode = "k"})
    dropdownSelectedId, dropdownSelectedAt = nil, nil
    playerListRootWatched = nil
    playerListQueued = false
    if playerListWatcher then
        pcall(function() playerListWatcher:Disconnect() end)
        playerListWatcher = nil
    end
end

function getPlayerListRoot()
    local ok, result = pcall(function()
        return CoreGui:FindFirstChild("PlayerList")
    end)
    return ok and result or nil
end

local function replacePlain(haystack, needle, replacement)
    if type(haystack) ~= "string" or type(needle) ~= "string" or needle == "" then
        return haystack
    end
    local out, start = {}, 1
    while true do
        local first, last = haystack:find(needle, start, true)
        if not first then break end
        out[#out + 1] = haystack:sub(start, first - 1)
        out[#out + 1] = tostring(replacement or "")
        start = last + 1
    end
    out[#out + 1] = haystack:sub(start)
    return table.concat(out)
end

local function entryIdFromName(entry)
    if not entry or not entry.Name then return nil end
    return tonumber(entry.Name:match("^PlayerEntry_(%d+)$"))
end

local function hasOtherPlayerWithId(id)
    for _, other in ipairs(Players:GetPlayers()) do
        if other ~= player and other.UserId == id then return true end
    end
    return false
end

local function isLocalPlayerEntry(entryId, oldId, newId)
    return entryId == ORIG.UserId
end

local entryPartsCache = setmetatable({}, {__mode = "k"})
local function locateNameLabel(entry)
    local cached = entryPartsCache[entry]
    if cached and cached.label and cached.frame and cached.label.Parent
        and cached.frame.Parent and cached.label:IsDescendantOf(entry)
        and cached.frame:IsDescendantOf(entry) then
        return cached.label, cached.frame
    end
    local content = entry:FindFirstChild("PlayerEntryContentFrame") or entry
    local nameFrame = content:FindFirstChild("NameFrame", true)
    if not nameFrame then return nil, nil end
    local nameContainer = nameFrame:FindFirstChild("PlayerName")
    local label = nameContainer and nameContainer:FindFirstChild("PlayerName")
    if not label and nameContainer and
        (nameContainer:IsA("TextLabel") or nameContainer:IsA("TextButton")) then
        label = nameContainer
    end
    if label and (label:IsA("TextLabel") or label:IsA("TextButton")) then
        entryPartsCache[entry] = {label=label, frame=nameFrame}
        return label, nameFrame
    end
    for _, descendant in ipairs(nameFrame:GetDescendants()) do
        if descendant:IsA("TextLabel") and descendant.Text ~= "" then
            entryPartsCache[entry] = {label=descendant, frame=nameFrame}
            return descendant, nameFrame
        end
    end
    return nil, nameFrame
end

-- Resolve username rules.
local BADGE_OVERRIDES_BY_ID = {}
local NAME_OVERRIDES_BY_ID = {}
-- display: rules apply to every match; use UserId for a single player.
local BADGE_OVERRIDES_BY_DISPLAY = {}
local NAME_OVERRIDES_BY_DISPLAY = {}
local function displayRuleKey(key)
    if type(key) ~= "string" then return nil end
    local prefix, body = key:match("^(%a+):%s*(.-)%s*$")
    if prefix and (prefix:lower() == "display" or prefix:lower() == "displayname") and body ~= "" then
        return body:lower()
    end
    return nil
end
local function getDisplayRuleForEntry(rules, userId, localRow)
    local shown
    if localRow then
        shown = DISGUISE_DISPLAY
    elseif type(userId) == "number" and userId > 0 then
        local real = Players:GetPlayerByUserId(userId)
        if real and real ~= player then shown = real.DisplayName end
    end
    return shown and rules[shown:lower()] or nil
end
local BADGE_RULE_PRIORITY = {}
local NAME_RULE_PRIORITY = {}

local function installRule(targetTable, priorities, key, value, refresh)
    local function install(id)
        if not id then return end
        local priority = type(key) == "number" and 2 or 1
        if priority < (priorities[id] or 0) then return end
        priorities[id] = priority
        targetTable[id] = value
        if refresh and STATE.PlayerListToken and STATE.RefreshPlayerListRules then
            task.defer(STATE.RefreshPlayerListRules)
        end
        if refresh and STATE.RefreshChatRules then task.defer(STATE.RefreshChatRules) end
    end
    if type(key) == "number" then
        install(key)
    elseif type(key) == "string" and key:match("^@?%d+$") then
        install(tonumber(key:gsub("^@", "")))
    elseif type(key) == "string" then
        task.spawn(function()
            local id, err = resolveAccountUserId(key)
            if id then
                install(id)
                if playerListWatcher then
                    task.defer(function()
                        if STATE.RefreshPlayerListRules then STATE.RefreshPlayerListRules() end
                    end)
                end
            else
                status("warning", "Ryu Disguise: badge username not resolved:", key, err)
            end
        end)
    end
end

for key, value in pairs(CUSTOM_PLAYER_BADGES) do
    local display = displayRuleKey(key)
    if display then
        BADGE_OVERRIDES_BY_DISPLAY[display] = value
    else
        installRule(BADGE_OVERRIDES_BY_ID, BADGE_RULE_PRIORITY, key, value, true)
    end
end
for key, value in pairs(CUSTOM_PLAYER_DISPLAY_NAMES) do
    local display = displayRuleKey(key)
    if display then
        NAME_OVERRIDES_BY_DISPLAY[display] = value
    else
        installRule(NAME_OVERRIDES_BY_ID, NAME_RULE_PRIORITY, key, value, true)
    end
end

-- String = display name; table = profile.
local otherProfileCache = setmetatable({}, {__mode = "k"})
otherProfileToken = {}
STATE.OtherProfileToken = otherProfileToken

local function refreshOtherProfiles()
    if STATE.OtherProfileToken ~= otherProfileToken then return end
    if STATE.RefreshPlayerListRules then task.defer(STATE.RefreshPlayerListRules) end
    if STATE.RefreshChatRules then task.defer(STATE.RefreshChatRules) end
end

function getOtherProfile(userId, localRow)
    if localRow then return nil end
    local rule = NAME_OVERRIDES_BY_ID[userId]
    if not rule then
        rule = getDisplayRuleForEntry(NAME_OVERRIDES_BY_DISPLAY, userId, localRow)
    end
    if type(rule) == "string" then return {displayName=rule} end
    if type(rule) ~= "table" then return nil end

    local fetched
    if rule.target ~= nil then
        local cache = otherProfileCache[rule]
        if not cache then
            cache = {pending=true}
            otherProfileCache[rule] = cache
            task.spawn(function()
                local id, err = resolveAccountUserId(rule.target)
                local name, display, verified, subscribed
                if id then
                    local online = Players:GetPlayerByUserId(id)
                    if online then
                        name, display = online.Name, online.DisplayName
                        local okV, v = pcall(function() return online.HasVerifiedBadge end)
                        if okV then verified = v == true end
                        local okS, premium = pcall(function() return online.HasRobloxSubscription end)
                        if okS then subscribed = premium == true end
                    end
                    if not (name and display) then
                        pcall(function()
                            local infos = game:GetService("UserService"):GetUserInfosByUserIdsAsync({id})
                            if infos and infos[1] then
                                name = name or infos[1].Username
                                display = display or infos[1].DisplayName
                                if verified == nil then verified = infos[1].HasVerifiedBadge == true end
                            end
                        end)
                    end
                    if not name then
                        local ok, result = pcall(Players.GetNameFromUserIdAsync, Players, id)
                        if ok then name = result end
                    end
                end
                if STATE.OtherProfileToken ~= otherProfileToken then return end
                cache.pending = false
                if id and name then
                    cache.profile = {
                        username=name, displayName=display or name, avatarUserId=id,
                        verified=verified, subscribed=subscribed,
                    }
                else
                    cache.failed = true
                    status("warning", "Other-player profile unavailable:", rule.target, err or "not found")
                end
                refreshOtherProfiles()
            end)
            return nil
        end
        if cache.pending or cache.failed then return nil end
        fetched = cache.profile
    end

    local profile = {
        displayName = rule.displayName or (fetched and fetched.displayName),
        username = rule.username or (fetched and fetched.username),
        avatarUserId = rule.avatarUserId or (fetched and fetched.avatarUserId),
        verified = fetched and fetched.verified,
        subscribed = fetched and fetched.subscribed,
        chatName = rule.chatName,
    }
    if type(profile.displayName) ~= "string" or profile.displayName == "" then
        profile.displayName = nil
    end
    if type(profile.username) ~= "string" or profile.username == "" then
        profile.username = nil
    end
    if type(profile.chatName) ~= "string" or profile.chatName == "" then
        profile.chatName = nil
    end
    if type(profile.avatarUserId) ~= "number" or profile.avatarUserId < 1 then
        profile.avatarUserId = nil
    end
    return profile
end

local GROUP_MEMBERSHIP_HINTS = {}
local GROUP_MEMBERSHIP_PENDING = {}
local function getGroupMembershipHints(userId)
    if not (AUTO_DETECT_VIDEO_STARS_GROUP or AUTO_DETECT_ROBLOX_OFFICIAL_GROUP) then return nil end
    if GROUP_MEMBERSHIP_HINTS[userId] then return GROUP_MEMBERSHIP_HINTS[userId] end
    if GROUP_MEMBERSHIP_PENDING[userId] then return nil end
    GROUP_MEMBERSHIP_PENDING[userId] = true
    task.spawn(function()
        local ok, groups = pcall(function()
            return game:GetService("GroupService"):GetGroupsAsync(userId)
        end)
        local hints = {videoStarsCommunity=false, robloxOfficialCommunity=false}
        if ok and type(groups) == "table" then
            for _, group in ipairs(groups) do
                if group.Id == 4199740 then hints.videoStarsCommunity = true end
                if group.Id == 1200769 then hints.robloxOfficialCommunity = true end
            end
        else
            status("warning", "Ryu Disguise: group status unavailable:", userId, groups)
        end
        GROUP_MEMBERSHIP_HINTS[userId] = hints
        GROUP_MEMBERSHIP_PENDING[userId] = nil
        if STATE.RefreshPlayerListRules then
            task.defer(STATE.RefreshPlayerListRules)
        end
    end)
    return nil
end

local function autoBadgeForPlayer(userId, localRow)
    local verified, subscribed = false, false
    if localRow then
        verified = DISGUISED_ACCOUNT_IS_VERIFIED
        local target = Players:GetPlayerByUserId(DISGUISE_USER_ID)
        if target then
            local okS, active = pcall(function() return target.HasRobloxSubscription end)
            subscribed = okS and active == true
            if not okS then
                local okM, membership = pcall(function() return target.MembershipType end)
                subscribed = okM and membership == Enum.MembershipType.Premium
            end
        end
    else
        local profile = getOtherProfile(userId, false)
        local rawRule = NAME_OVERRIDES_BY_ID[userId]
            or getDisplayRuleForEntry(NAME_OVERRIDES_BY_DISPLAY, userId, false)
        if not profile and type(rawRule) == "table" and rawRule.target ~= nil then
            return nil -- Don't briefly show the source badge while the target loads.
        end
        if profile and profile.verified ~= nil then
            verified, subscribed = profile.verified == true, profile.subscribed == true
        else
            local other = Players:GetPlayerByUserId(userId)
            if not other then return nil end
            local okV, v = pcall(function() return other.HasVerifiedBadge end)
            verified = okV and v == true
            local okS, s = pcall(function() return other.HasRobloxSubscription end)
            subscribed = okS and s == true
            if not okS then
                local okM, membership = pcall(function() return other.MembershipType end)
                subscribed = okM and membership == Enum.MembershipType.Premium
            end
        end
    end
    local choices = {}
    if verified then choices[#choices+1] = "verified" end
    if subscribed then choices[#choices+1] = "subscription" end
    local profile = not localRow and getOtherProfile(userId, false) or nil
    local profileId = localRow and DISGUISE_USER_ID
        or (profile and profile.avatarUserId) or userId
    local hints = getGroupMembershipHints(profileId)
    if hints then
        if AUTO_DETECT_VIDEO_STARS_GROUP and hints.videoStarsCommunity then
            choices[#choices+1] = "star"
        end
        if AUTO_DETECT_ROBLOX_OFFICIAL_GROUP and hints.robloxOfficialCommunity then
            choices[#choices+1] = "official_group"
        end
    end
    if #choices == 0 then return nil end
    return {style="badges", badges=choices}
end

function getRequestedBadge(entryId, localRow, isRevert)
    if not localRow and (type(entryId) ~= "number" or entryId <= 0) then return nil end
    local override = BADGE_OVERRIDES_BY_ID[entryId]
    if localRow and not override then
        override = BADGE_OVERRIDES_BY_ID[DISGUISE_USER_ID]
    end
    if not override then
        override = getDisplayRuleForEntry(BADGE_OVERRIDES_BY_DISPLAY, entryId, localRow)
    end

    local chosen
    if override then
        if override.style == "auto" then
            chosen = autoBadgeForPlayer(entryId, localRow)
        else
            chosen = override
        end
        return chosen -- Explicit rules, including none and auto, outrank forced badges.
    elseif localRow then
        if isRevert then
            chosen = SHOW_BADGE_ON_REVERT and {style="verified"} or nil
        elseif FORCE_VERIFIED or (MATCH_DISGUISED_ACCOUNT_BADGE and DISGUISED_ACCOUNT_IS_VERIFIED) then
            chosen = {style="verified"}
        end
    elseif MIRROR_REAL_VERIFIED_FOR_OTHERS then
        local other = Players:GetPlayerByUserId(entryId)
        if other then
            local ok, verified = pcall(function() return other.HasVerifiedBadge end)
            if ok and verified == true then chosen = {style="verified"} end
        end
    end

    if not localRow or isRevert then return chosen end
    -- Select the left icon independently of verified.
    local style = FORCE_DEVELOPER and "developer"
        or FORCE_FRIEND and "friend"
        or FORCE_DIAMOND and "diamond"
        or FORCE_PREMIUM and "premium"
        or FORCE_PLUS and "plus"
    if not style then return chosen end
    local badges = {style}
    if chosen then badges[#badges+1] = chosen end
    return {style="badges", badges=badges}
end

function normalizeBadgeList(spec)
    if spec.style ~= "badges" then return {spec} end
    local badges = {}
    for _, item in ipairs(spec.badges or {}) do
        local badge = type(item) == "string" and {style=item} or item
        if type(badge) == "table" and badge.style ~= "none" then
            badges[#badges+1] = badge
        end
    end
    return badges
end

-- Verified stays beside the name; other badges use PlayerIcon.
local function splitBadgeSpec(spec)
    if not spec or spec.style == "none" then return nil, nil, nil end
    local left, right, member = {}, {}, nil
    for i, badge in ipairs(normalizeBadgeList(spec)) do
        if i > 6 then break end
        if badge.style == "verified" then
            right[#right+1] = badge
        elseif badge.style == "premium" or badge.style == "premium_legacy" or badge.style == "plus"
            or badge.style == "subscription" or badge.style == "diamond"
            or badge.style == "friend" or badge.style == "developer"
            or badge.style == "place_developer" then
            -- First native icon wins.
            if member == nil then member = badge.style end
        else
            left[#left+1] = badge
        end
    end
    local function group(items)
        return #items > 0 and {style="badges", badges=items} or nil
    end
    return group(left), group(right), member
end

local function setBadgeVisual(holder, badgeSpec)
    local badges = normalizeBadgeList(badgeSpec)
    if #badges == 0 then return false end
    local maxBadges = math.min(#badges, 6)
    local keyparts = {}
    for i=1,maxBadges do
        keyparts[#keyparts+1] = tostring(badges[i].style) .. ":" .. tostring(badges[i].value)
    end
    local renderKey = table.concat(keyparts, "|")
    holder:SetAttribute("RyuBadgeCount", maxBadges)
    if holder:GetAttribute("RyuRenderKey") == renderKey then return true end
    holder.Size = UDim2.fromOffset(maxBadges * 19, 17)
    holder:ClearAllChildren()
    local glyphs = {
        verified = utf8.char(0xE000),
        -- Membership icons use PlayerIcon.
        star = "★",
        employee = "🛡",
        official_group = "◈",
    }
    for i=1,maxBadges do
        local spec = badges[i]
        local style, value = spec.style or "emoji", spec.value
        if style == "premium" or style == "plus" or style == "subscription" then
            continue
        end
        local visual
        if style == "image" then
            if type(value) ~= "string" or not
               (value:match("^rbxassetid://%d+$") or value:match("^rbxasset://")) then
                status("warning", "Ryu Disguise: invalid badge image asset URL", value)
                continue
            end
            visual = Instance.new("ImageLabel")
            visual.Image = value
            visual.ScaleType = Enum.ScaleType.Fit
        else
            local glyph = glyphs[style] or (style == "emoji" and type(value) == "string" and value)
            if not glyph then
                status("warning", "Ryu Disguise: unknown badge style", style)
                continue
            end
            visual = Instance.new("TextLabel")
            visual.Font = Enum.Font.GothamBold
            visual.Text = glyph
            visual.TextSize = style == "emoji" and 16 or 18
            visual.TextScaled = false
            visual.TextColor3 = Color3.fromRGB(255, 255, 255)
            visual.TextXAlignment = Enum.TextXAlignment.Center
            visual.TextYAlignment = Enum.TextYAlignment.Center
        end
        visual.Name = "Visual" .. i
        visual.Position = UDim2.fromOffset((i-1)*19, 0)
        visual.Size = UDim2.fromOffset(19,17)
        visual.BackgroundTransparency = 1
        visual.BorderSizePixel = 0
        visual.ZIndex = 101
        visual.Parent = holder
    end
    holder:SetAttribute("RyuRenderKey", renderKey)
    return #holder:GetChildren() > 0
end

-- Cache native icon geometry during row rebuilds.
local nativeBadgeCalibration = nil
local nativeCalibrationRoot = nil
local rowCache = setmetatable({}, {__mode = "v"})
local rowCacheRoot = nil

local function nativeIconGeometry(nameFrame, nameLabel)
    if not (nameFrame and nameLabel and nameFrame.Parent and nameLabel.Parent) then return nil end
    local slot = nameFrame:FindFirstChild("PlayerIcon") or nameFrame:FindFirstChild("PlayerImage")
    if not slot or not slot:IsA("GuiObject") then return nil end
    local slotSize, labelSize = slot.AbsoluteSize, nameLabel.AbsoluteSize
    if slotSize.X < 1 or slotSize.Y < 1 or labelSize.Y < 1 then return nil end
    local dx = (slot.AbsolutePosition.X + slotSize.X * 0.5 - nameLabel.AbsolutePosition.X) / labelSize.Y
    local dy = (slot.AbsolutePosition.Y + slotSize.Y * 0.5 - nameLabel.AbsolutePosition.Y) / labelSize.Y
    if math.abs(dx) > 10 or math.abs(dy) > 5 then return nil end
    return {x=dx, y=dy, source=slot, label=nameLabel}
end

local function refreshNativeBadgeCalibration(list, entries)
    if nativeCalibrationRoot ~= list then
        nativeCalibrationRoot, nativeBadgeCalibration = list, nil
    end
    local chosen
    for _, entry in ipairs(entries) do
        if entryIdFromName(entry) == ORIG.UserId then
            local label, frame = locateNameLabel(entry)
            chosen = label and nativeIconGeometry(frame, label)
            if chosen then break end
        end
    end
    if not chosen then
        for _, entry in ipairs(entries) do
            local label, frame = locateNameLabel(entry)
            chosen = label and nativeIconGeometry(frame, label)
            if chosen then break end
        end
    end
    if chosen then
        nativeBadgeCalibration = chosen
    elseif nativeBadgeCalibration and nativeBadgeCalibration.source
        and not nativeBadgeCalibration.source:IsDescendantOf(list) then
        nativeBadgeCalibration = nil
    end
end

local function positionBadge(holder, nameLabel, nameFrame)
    if nameLabel.AbsoluteSize.Y < 1 then return end
    local sample = nativeIconGeometry(nameFrame, nameLabel) or nativeBadgeCalibration
    if sample then
        local count = holder:GetAttribute("RyuBadgeCount") or 1
        local source = sample.source
        local nativeSize = source and source.AbsoluteSize
        if nativeSize and nativeSize.X >= 1 and nativeSize.Y >= 1 then
            local width = math.clamp(math.floor(nativeSize.X + 0.5), 10, 40)
            local height = math.clamp(math.floor(nativeSize.Y + 0.5), 10, 40)
            if holder.Size.X.Offset ~= count * width or holder.Size.Y.Offset ~= height then
                holder.Size = UDim2.fromOffset(count * width, height)
                for i, visual in ipairs(holder:GetChildren()) do
                    if visual:IsA("GuiObject") then
                        visual.Position = UDim2.fromOffset((i - 1) * width, 0)
                        visual.Size = UDim2.fromOffset(width, height)
                        if visual:IsA("TextLabel") then
                            visual.TextSize = math.floor(18 * height / 17 + 0.5)
                        end
                    end
                end
            end
        end
        holder.AnchorPoint = Vector2.new(0.5 / count, 0.5)
        holder.Position = UDim2.fromOffset(
            sample.x * nameLabel.AbsoluteSize.Y,
            sample.y * nameLabel.AbsoluteSize.Y
        )
        return
    end
    local count = holder:GetAttribute("RyuBadgeCount") or 1
    holder.AnchorPoint = Vector2.new(1 - 0.5 / count, 0.5)
    holder.Position = UDim2.new(0, -BADGE_COLUMN_OFFSET, 0.5, BADGE_VERTICAL_OFFSET)
end

-- Native badge assets.
local NATIVE_BADGE_ASSETS = {
    premium = {glyph="premium"},
    premium_legacy = {image="rbxasset://textures/ui/PlayerList/PremiumIcon.png"},
    plus = {glyph="roblox-plus"},
    subscription = {glyph="roblox-plus"},
    diamond = {glyph="diamond"},
    friend = {image="rbxasset://textures/ui/PlayerList/FriendIcon.png"},
    developer = {image="rbxasset://textures/ui/PlayerList/developer.png"},
    place_developer = {image="rbxasset://textures/ui/PlayerList/developer.png"},
}
local nativeMembershipOriginals = setmetatable({}, {__mode="k"})
local nativeMembershipHooks = setmetatable({}, {__mode="k"})

local function nativePlayerIcon(frame)
    local icon = frame and (frame:FindFirstChild("PlayerIcon") or frame:FindFirstChild("PlayerImage"))
    return icon and (icon:IsA("TextLabel") or icon:IsA("ImageLabel")) and icon or nil
end

local function restoreNativeIcon(icon)
    local state = nativeMembershipOriginals[icon]
    if not state then return end
    nativeMembershipOriginals[icon] = nil
    if state.overlay then state.overlay:Destroy() end
    if not icon.Parent then return end
    pcall(function()
        icon.Visible = state.visible
        if icon:IsA("ImageLabel") then icon.ImageTransparency = state.transparency
        else icon.TextTransparency = state.transparency end
    end)
end

local function applyNativeMembershipIcon(nameFrame, membership)
    local icon = nativePlayerIcon(nameFrame)
    if not icon then return false end
    local asset = membership and NATIVE_BADGE_ASSETS[membership]
    local hide = membership == "none"
    if not asset and not hide then
        restoreNativeIcon(icon)
        return false
    end
    local state = nativeMembershipOriginals[icon]
    if state and state.style == membership
        and (hide or (state.overlay and state.overlay.Parent == icon)) then
        if icon:IsA("ImageLabel") then
            if icon.ImageTransparency ~= 1 then icon.ImageTransparency = 1 end
        elseif icon.TextTransparency ~= 1 then icon.TextTransparency = 1 end
        if not hide and not icon.Visible then icon.Visible = true end
        return not hide
    end
    if state then restoreNativeIcon(icon) end

    local visual
    if not hide then
        visual = Instance.new(asset.glyph and "TextLabel" or "ImageLabel")
        visual.Name = "RyuNativeMembership"
        visual.AnchorPoint = Vector2.new(0, 0)
        visual.Position = UDim2.fromScale(0, 0)
        visual.Size = UDim2.fromScale(1, 1)
        visual.BackgroundTransparency = 1
        visual.BorderSizePixel = 0
        visual.ZIndex = icon.ZIndex + 1
        local color = icon:IsA("TextLabel") and icon.TextColor3
            or Color3.fromRGB(213, 215, 221)
        if asset.glyph then
            visual.FontFace = Font.new("rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json",
                Enum.FontWeight.Regular, Enum.FontStyle.Normal)
            visual.Text = asset.glyph
            visual.TextSize = icon:IsA("TextLabel") and icon.TextSize or 16
            visual.TextScaled = false
            visual.TextColor3 = color
            visual.TextXAlignment = Enum.TextXAlignment.Center
            visual.TextYAlignment = Enum.TextYAlignment.Center
        else
            visual.Image = asset.image
            visual.ImageColor3 = color
            visual.ScaleType = Enum.ScaleType.Fit
        end
    end
    local originalTransparency = icon:IsA("ImageLabel") and icon.ImageTransparency
        or icon.TextTransparency
    nativeMembershipOriginals[icon] = {
        visible=icon.Visible, transparency=originalTransparency, overlay=visual, style=membership,
    }
    local ok = pcall(function()
        if icon:IsA("ImageLabel") then icon.ImageTransparency = 1
        else icon.TextTransparency = 1 end
        if visual then
            icon.Visible = true
            visual.Parent = icon
        end
    end)
    if not ok then
        restoreNativeIcon(icon)
        return false
    end
    return visual ~= nil and visual.Parent == icon
end

local function positionVerifiedBadge(holder, label)
    local size = label.AbsoluteSize
    if size.X < 1 or size.Y < 1 then return end
    local width = math.min(label.TextBounds.X, size.X)
    local start = 0
    if label.TextXAlignment == Enum.TextXAlignment.Center then
        start = (size.X - width) * 0.5
    elseif label.TextXAlignment == Enum.TextXAlignment.Right then
        start = size.X - width
    end
    holder.AnchorPoint = Vector2.new(0, 0)
    holder.Position = UDim2.fromOffset(
        math.floor(start + width + 0.5),
        math.floor((size.Y - holder.Size.Y.Offset) * 0.5 + 0.5)
    )
end

local function replacePlayerListEntry(entry, oldName, newName, oldDisplay, newDisplay, oldId, newId, isRevert)
    local entryId = entryIdFromName(entry)
    if not entryId then return end
    local localRow = isLocalPlayerEntry(entryId, oldId, newId)
    local otherProfile = getOtherProfile(entryId, localRow)
    local otherNameOverride = otherProfile and otherProfile.displayName
    local badgeSpec = getRequestedBadge(entryId, localRow, isRevert)
    local label, nameFrame = locateNameLabel(entry)
    if not label or not nameFrame then return end
    if not localRow and not otherNameOverride and not badgeSpec then
        local icon = nativePlayerIcon(nameFrame)
        if icon then restoreNativeIcon(icon) end
        return
    end

    local oldText = label.Text
    local newText = oldText
    if otherNameOverride and not localRow and not isRevert then
        newText = tostring(otherNameOverride)
    elseif localRow then
        newText = isRevert and (STATE.PlayerListOriginalText[label] or ORIG.DisplayName or ORIG.Name)
            or (newDisplay or newName or oldText)
    end
    if newText ~= oldText then
        if STATE.PlayerListOriginalText[label] == nil then
            STATE.PlayerListOriginalText[label] = oldText
        end
        pcall(function() label.Text = newText end)
    end

    -- Remove legacy overlays.
    for _, oldHolderName in ipairs({"RyuLocalBadge", "RyuVerifiedBadge"}) do
        local legacyHolder = nameFrame:FindFirstChild(oldHolderName)
        if legacyHolder then legacyHolder:Destroy() end
    end

    local leftSpec, verifiedSpec, membership = splitBadgeSpec(badgeSpec)
    local explicit = BADGE_OVERRIDES_BY_ID[entryId]
        or (localRow and BADGE_OVERRIDES_BY_ID[DISGUISE_USER_ID])
        or getDisplayRuleForEntry(BADGE_OVERRIDES_BY_DISPLAY, entryId, localRow)
    if not localRow and (type(explicit) ~= "table" or explicit.style == "auto") then
        membership = nil
    end
    if type(explicit) == "table" and explicit.style == "none" then
        membership = "none"
    elseif type(explicit) == "table" and explicit.style ~= "auto" and leftSpec and not membership then
        membership = "none" -- Do not draw a manual icon over a native icon.
    end
    local nativeMembershipShown = applyNativeMembershipIcon(nameFrame, membership)
    local function renderHolder(name, spec, position)
        local holder = label:FindFirstChild(name)
        if spec then
            if holder and not holder:IsA("Frame") then holder:Destroy() holder = nil end
            if not holder then
                holder = Instance.new("Frame")
                holder.Name = name
                holder.BackgroundTransparency = 1
                holder.BorderSizePixel = 0
                holder.Size = UDim2.fromOffset(19, 17)
                holder.ZIndex = math.max(10, label.ZIndex + 1)
                holder.Active = false
                holder.Parent = label
            end
            if setBadgeVisual(holder, spec) then
                position(holder)
            else
                holder:Destroy()
            end
        elseif holder then
            holder:Destroy()
        end
    end

    renderHolder("RyuLocalBadge", leftSpec, function(holder)
        positionBadge(holder, label, nameFrame)
        if nativeMembershipShown then
            -- Shift extra badges left.
            local icon = nativePlayerIcon(nameFrame)
            local shift = icon and icon.AbsoluteSize.X or holder.Size.Y.Offset
            holder.Position = holder.Position - UDim2.fromOffset(shift, 0)
        end
    end)
    renderHolder("RyuVerifiedBadge", verifiedSpec, function(holder)
        positionVerifiedBadge(holder, label)
    end)

end

-- Track the selected player card.
local dropdownHooks = setmetatable({}, {__mode = "k"})
local dropdownOriginals = setmetatable({}, {__mode = "k"})
local dropdownCached
local dropdownBusy = false
local updateLocalDropdown

function dropdownParts(list)
    local dropdown = dropdownCached and dropdownCached.dropdown
    if not (dropdown and dropdown.Parent and dropdown:IsDescendantOf(list)) then
        local body = list
        for _, name in ipairs({"Children", "OffsetFrame", "PlayerScrollList", "SizeOffsetFrame", "Column", "Body"}) do
            body = body and body:FindFirstChild(name)
        end
        dropdown = (body and body:FindFirstChild("PlayerDropDown"))
            or list:FindFirstChild("PlayerDropDown", true)
    end
    if not dropdown then return nil end
    local inner = dropdown:FindFirstChild("InnerFrame")
    local header = (inner and inner:FindFirstChild("PlayerHeader"))
        or dropdown:FindFirstChild("PlayerHeader", true)
    if not header then return nil end
    local background = header:FindFirstChild("Background")
    local textFrame = background and background:FindFirstChild("TextContainerFrame")
    local display = textFrame and textFrame:FindFirstChild("DisplayName")
    local name = textFrame and textFrame:FindFirstChild("PlayerName")
    local avatar = header:FindFirstChild("AvatarImage")
    if display and not (display:IsA("TextLabel") or display:IsA("TextButton")) then display = nil end
    if name and not (name:IsA("TextLabel") or name:IsA("TextButton")) then name = nil end
    if avatar and not (avatar:IsA("ImageLabel") or avatar:IsA("ImageButton")) then avatar = nil end
    if not (display or name or avatar) then return nil end
    -- Resolve recycled card fields.
    dropdownCached = {dropdown=dropdown, display=display, name=name, avatar=avatar}
    return dropdownCached
end

local function dropdownPlain(value)
    return tostring(value or ""):gsub("<[^>]*>", ""):match("^%s*(.-)%s*$")
end

function thumbnailUserId(image)
    if type(image) ~= "string" then return nil end
    return tonumber(image:match("[?&]id=(%d+)"))
end

local function setDropdownValue(obj, property, replacement)
    if obj[property] == replacement then return end
    local original = dropdownOriginals[obj]
    if not original or obj[property] ~= original.applied then
        original = {property=property, value=obj[property]}
        dropdownOriginals[obj] = original
    end
    original.applied = replacement
    obj[property] = replacement
end

local function restoreDropdownOnSelectionChange()
    dropdownBusy = true
    if dropdownCached and dropdownCached.display then
        local oldBadge = dropdownCached.display:FindFirstChild("RyuVerifiedBadge")
        if oldBadge then oldBadge:Destroy() end
    end
    for obj, original in pairs(dropdownOriginals) do
        pcall(function()
            if obj.Parent and obj[original.property] == original.applied then
                obj[original.property] = original.value
            end
        end)
    end
    dropdownOriginals = setmetatable({}, {__mode = "k"})
    dropdownBusy = false
end

-- Disconnect recycled rows.
releasePlayerListRow = function(entry)
    local hooks = dropdownRowHooks[entry]
    if hooks then
        for _, connection in ipairs(hooks) do
            pcall(function() connection:Disconnect() end)
        end
        dropdownRowHooks[entry] = nil
    end
    local cached = entryPartsCache[entry]
    local label, frame
    if cached then label, frame = cached.label, cached.frame end
    if not label then label, frame = locateNameLabel(entry) end
    if label then
        local labelHooks = STATE.BadgeLabelHooks[label]
        if labelHooks then
            for _, connection in ipairs(labelHooks) do
                pcall(function() connection:Disconnect() end)
            end
            STATE.BadgeLabelHooks[label] = nil
        end
        STATE.PlayerListOriginalText[label] = nil
    end
    if frame then
        local icon = nativePlayerIcon(frame)
        if icon then
            local iconHooks = nativeMembershipHooks[icon]
            if iconHooks then
                for _, connection in ipairs(iconHooks) do
                    pcall(function() connection:Disconnect() end)
                end
                nativeMembershipHooks[icon] = nil
            end
            restoreNativeIcon(icon)
        end
    end
    entryPartsCache[entry] = nil
end

local function observeDropdownRow(entry)
    if dropdownRowHooks[entry] then return end
    local id = entryIdFromName(entry)
    if not id then return end
    local button = entry:FindFirstChild("PlayerEntryContentFrame")
    if not button or not button:IsA("GuiButton") then return end

    local function selectRow()
        if not STATE.PlayerListToken then return end
        if dropdownSelectedId == id and dropdownSelectedAt
            and os.clock() - dropdownSelectedAt < 0.04 then return end
        if dropdownSelectedId ~= id then restoreDropdownOnSelectionChange() end
        dropdownSelectedId, dropdownSelectedAt = id, os.clock()
        task.defer(function()
            if STATE.PlayerListToken and playerListRootWatched and updateLocalDropdown then
                updateLocalDropdown(playerListRootWatched)
            end
        end)
    end
    dropdownRowHooks[entry] = {button.Activated:Connect(selectRow)}
end

dropdownTrace = {attempts=0, last=nil, history={}}
STATE.DropdownTrace = dropdownTrace

updateLocalDropdown = function(list)
    if dropdownBusy then return end
    local card = dropdownParts(list)
    if not card then return end

    -- Handle native field resets.
    for _, item in ipairs({
        {card.display, "Text"}, {card.name, "Text"}, {card.avatar, "Image"},
        {card.dropdown, "Visible"},
    }) do
        local obj, property = item[1], item[2]
        if obj and not dropdownHooks[obj] then
            dropdownHooks[obj] = obj:GetPropertyChangedSignal(property):Connect(function()
                if STATE.PlayerListToken then
                    task.defer(function()
                        if STATE.PlayerListToken then updateLocalDropdown(list) end
                    end)
                end
            end)
        end
    end

    local username = card.name and dropdownPlain(card.name.Text) or ""
    local usernameNoAt = username:gsub("^@", "")
    local sourceId = card.avatar and thumbnailUserId(card.avatar.Image) or nil
    local savedAvatar = card.avatar and dropdownOriginals[card.avatar]
    local imageWasApplied = savedAvatar and savedAvatar.applied == card.avatar.Image
    local restoredSourceId = imageWasApplied and thumbnailUserId(savedAvatar.value) or nil
    local savedHandle = card.name and dropdownOriginals[card.name]
    local restoredHandle = savedHandle and savedHandle.applied == card.name.Text
        and dropdownPlain(savedHandle.value):gsub("^@", "") or nil

    -- Check the actual card owner.
    local cardOwnerId = restoredSourceId or sourceId
    local selectedId = dropdownSelectedId
    if not cardOwnerId and selectedId then
        local selected = Players:GetPlayerByUserId(selectedId)
        if (selected and usernameNoAt:lower() == selected.Name:lower())
            or (selectedId == ORIG.UserId and
                (usernameNoAt:lower() == ORIG.Name:lower()
                    or usernameNoAt:lower() == DISGUISE_NAME:lower())) then
            cardOwnerId = selectedId
        end
    end
    if cardOwnerId == DISGUISE_USER_ID and selectedId == ORIG.UserId
        and (restoredSourceId == ORIG.UserId
            or (restoredHandle and restoredHandle:lower() == ORIG.Name:lower())
            or usernameNoAt:lower() == ORIG.Name:lower()) then
        cardOwnerId = ORIG.UserId
    end

    local owns = cardOwnerId == ORIG.UserId
    local selectedPlayer = cardOwnerId and cardOwnerId ~= ORIG.UserId
        and Players:GetPlayerByUserId(cardOwnerId) or nil
    local selectedProfile = selectedPlayer and getOtherProfile(cardOwnerId, false) or nil
    local otherBadgeSpec = selectedPlayer and getRequestedBadge(cardOwnerId, false, false) or nil
    local otherOwns = not owns and selectedPlayer ~= nil
        and (selectedProfile ~= nil or otherBadgeSpec ~= nil)

    local snapshot = {
        name=card.name and card.name.Text or nil,
        display=card.display and card.display.Text or nil,
        image=card.avatar and card.avatar.Image or nil,
        imageId=sourceId, matched=owns or otherOwns,
        selected=dropdownSelectedId,
        reason=owns and "local card" or otherOwns and "other-player card"
            or "waiting for clicked card content",
    }
    dropdownTrace.attempts += 1
    if not dropdownTrace.last or dropdownTrace.last.name ~= snapshot.name
        or dropdownTrace.last.display ~= snapshot.display
        or dropdownTrace.last.image ~= snapshot.image
        or dropdownTrace.last.matched ~= snapshot.matched
        or dropdownTrace.last.selected ~= snapshot.selected then
        dropdownTrace.history[#dropdownTrace.history+1] = snapshot
        if #dropdownTrace.history > 24 then table.remove(dropdownTrace.history, 1) end
    end
    dropdownTrace.last = snapshot
    if not owns and not otherOwns then
        if card.display then
            local holder = card.display:FindFirstChild("RyuVerifiedBadge")
            if holder then holder:Destroy() end
            local previous = dropdownOriginals[card.display]
            if previous and previous.applied == card.display.Text then
                pcall(function() card.display.Text = previous.value end)
                dropdownOriginals[card.display] = nil
            end
        end
        return
    end

    dropdownBusy = true
    local errors = {}
    local function apply(obj, property, value)
        if not obj then return end
        local ok, err = pcall(setDropdownValue, obj, property, value)
        if not ok then errors[#errors+1] = tostring(err) end
    end
    local displayName = owns and DISGUISE_DISPLAY or (selectedProfile and selectedProfile.displayName)
    local usernameValue = owns and DISGUISE_NAME or (selectedProfile and selectedProfile.username)
    local pictureId = owns and DISGUISE_USER_ID or (selectedProfile and selectedProfile.avatarUserId)
    if usernameValue then apply(card.name, "Text", "@" .. usernameValue) end
    local cardId = owns and ORIG.UserId or (selectedPlayer and selectedPlayer.UserId)
    local cardBadges = owns and getRequestedBadge(ORIG.UserId, true, false) or otherBadgeSpec
    if not owns and selectedProfile and selectedProfile.verified ~= nil
        and not BADGE_OVERRIDES_BY_ID[cardId]
        and not getDisplayRuleForEntry(BADGE_OVERRIDES_BY_DISPLAY, cardId, false) then
        cardBadges = selectedProfile.verified and {style="verified"} or nil
    end
    local _, verified = splitBadgeSpec(cardBadges)
    if card.display then
        -- Inline verified badge.
        local holder = card.display:FindFirstChild("RyuVerifiedBadge")
        if holder then holder:Destroy() end
        local original = dropdownOriginals[card.display]
        local displayed = displayName or (original and card.display.Text == original.applied
            and original.value) or card.display.Text
        local glyph = utf8.char(0xE000)
        if displayed:sub(-#glyph) == glyph then
            displayed = displayed:sub(1, -#glyph - 1)
        end
        apply(card.display, "Text", displayed .. (verified and glyph or ""))
    end
    if card.avatar and pictureId then
        local image = card.avatar.Image
        local changed, n = image:gsub("([?&]id=)%d+", function(idPrefix)
            return idPrefix .. tostring(pictureId)
        end, 1)
        if n == 0 then
            changed = string.format(
                "rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", pictureId)
        end
        apply(card.avatar, "Image", changed)
    end
    dropdownBusy = false
    if #errors > 0 then
        dropdownTrace.last.reason = "write error: " .. table.concat(errors, "; ")
        dropdownCached = nil
    end
end

function replacePlayerList(oldName, newName, oldDisplay, newDisplay, oldId, newId, isRevert)
    local list = getPlayerListRoot()
    if not list then return end
    for obj, connection in pairs(dropdownHooks) do
        if not obj:IsDescendantOf(list) then
            pcall(function() connection:Disconnect() end)
            dropdownHooks[obj] = nil
            dropdownOriginals[obj] = nil
        end
    end
    if rowCacheRoot ~= list then
        rowCacheRoot = list
        rowCache = setmetatable({}, {__mode = "v"})
        entryPartsCache = setmetatable({}, {__mode = "k"})
        for _, desc in ipairs(list:GetDescendants()) do
            if desc:IsA("Frame") then
                local id = entryIdFromName(desc)
                if id then rowCache[id] = desc end
            end
        end
    end
    local entries = {}
    for id, entry in pairs(rowCache) do
        if entry and entry.Parent and entry:IsDescendantOf(list) then
            entries[#entries+1] = entry
            observeDropdownRow(entry)
            local _, frame = locateNameLabel(entry)
            local icon = nativePlayerIcon(frame)
            local id = entryIdFromName(entry)
            local needsIconWatch = id == ORIG.UserId or BADGE_OVERRIDES_BY_ID[id]
                or getDisplayRuleForEntry(BADGE_OVERRIDES_BY_DISPLAY, id, false)
            if needsIconWatch and icon and not nativeMembershipHooks[icon] then
                local hooks = {}
                local function refreshIcon()
                    if STATE.RefreshPlayerListRules then
                        task.defer(STATE.RefreshPlayerListRules)
                    end
                end
                local properties = icon:IsA("TextLabel")
                    and {"Text", "FontFace", "TextColor3", "Visible"}
                    or {"Image", "ImageColor3", "Visible"}
                for _, prop in ipairs(properties) do
                    hooks[#hooks+1] = icon:GetPropertyChangedSignal(prop):Connect(function()
                        if not nativeMembershipOriginals[icon] then refreshIcon() end
                    end)
                end
                nativeMembershipHooks[icon] = hooks
            end
        else
            rowCache[id] = nil
        end
    end
    refreshNativeBadgeCalibration(list, entries)
    for _, entry in ipairs(entries) do
        replacePlayerListEntry(entry, oldName, newName, oldDisplay, newDisplay, oldId, newId, isRevert)
        local id = entryIdFromName(entry)
        local localRow = id == ORIG.UserId
        local watched = localRow or NAME_OVERRIDES_BY_ID[id]
            or getDisplayRuleForEntry(NAME_OVERRIDES_BY_DISPLAY, id, false)
            or BADGE_OVERRIDES_BY_ID[id]
            or getDisplayRuleForEntry(BADGE_OVERRIDES_BY_DISPLAY, id, false)
        local label, frame
        if watched then label, frame = locateNameLabel(entry) end
        if label and not STATE.BadgeLabelHooks[label] then
            local busy = false
            local function redo()
                if busy or not STATE.PlayerListToken then return end
                busy = true
                pcall(replacePlayerListEntry, entry, oldName, newName,
                    oldDisplay, newDisplay, oldId, newId, false)
                busy = false
            end
            local hooks = {
                label:GetPropertyChangedSignal("Text"):Connect(redo),
                label:GetPropertyChangedSignal("TextBounds"):Connect(redo),
                label:GetPropertyChangedSignal("AbsoluteSize"):Connect(redo),
            }
            local slot = frame:FindFirstChild("PlayerIcon") or frame:FindFirstChild("PlayerImage")
            if slot and slot:IsA("GuiObject") then
                hooks[#hooks+1] = slot:GetPropertyChangedSignal("AbsoluteSize"):Connect(redo)
            end
            STATE.BadgeLabelHooks[label] = hooks
        end
    end
    updateLocalDropdown(list)
end

function watchPlayerList(oldName, newName, oldDisplay, newDisplay, oldId, newId)
    stopPlayerListWatcher()
    local token = {}
    STATE.PlayerListToken = token
    local function refresh()
        if STATE.PlayerListToken ~= token then return end
        local ok, err = pcall(replacePlayerList, oldName, newName,
            oldDisplay, newDisplay, oldId, newId, false)
        if not ok then
            status("warning", "Player list unavailable:", err)
        end
    end
    local function queueRefresh()
        if STATE.PlayerListToken ~= token or playerListQueued then return end
        playerListQueued = true
        task.defer(function()
            playerListQueued = false
            if STATE.PlayerListToken == token then refresh() end
        end)
    end
    STATE.RefreshPlayerListRules = queueRefresh
    local function attach(root)
        if STATE.PlayerListToken ~= token or not root or playerListRootWatched == root then return end
        for _, conn in ipairs(playerListRootConnections) do
            pcall(function() conn:Disconnect() end)
        end
        table.clear(playerListRootConnections)
        for entry in pairs(dropdownRowHooks) do releasePlayerListRow(entry) end
        dropdownRowHooks = setmetatable({}, {__mode = "k"})
        for obj, connection in pairs(dropdownHooks) do
            pcall(function() connection:Disconnect() end)
        end
        dropdownHooks = setmetatable({}, {__mode = "k"})
        playerListRootWatched = root
        dropdownCached = nil
        dropdownSelectedId, dropdownSelectedAt = nil, nil
        rowCacheRoot = nil
        table.insert(playerListRootConnections, root.DescendantAdded:Connect(function(desc)
            local id = entryIdFromName(desc)
            if id and desc:IsA("Frame") then rowCache[id] = desc end
            if desc.Name == "PlayerDropDown" or desc.Name == "PlayerHeader"
                or desc.Name == "TextContainerFrame" or desc.Name == "DisplayName"
                or desc.Name == "AvatarImage" or desc.Name == "PlayerName" then
                dropdownCached = nil
            end
            if desc.Name:match("^TeamList_") then rowCacheRoot = nil end
            if id or desc.Name:match("^TeamList_")
                or desc.Name == "PlayerName" or desc.Name == "NameFrame"
                or desc.Name == "PlayerIcon" or desc.Name == "PlayerImage"
                or desc.Name == "PlayerEntryContentFrame"
                or desc.Name == "PlayerDropDown" or desc.Name == "PlayerHeader"
                or desc.Name == "TextContainerFrame" or desc.Name == "DisplayName"
                or desc.Name == "AvatarImage" then
                queueRefresh()
            end
        end))
        table.insert(playerListRootConnections, root.DescendantRemoving:Connect(function(desc)
            local id = entryIdFromName(desc)
            if id then
                releasePlayerListRow(desc)
                if rowCache[id] == desc then rowCache[id] = nil end
            elseif desc.Name == "PlayerEntryContentFrame" then
                local entry = desc.Parent
                if entry and entryIdFromName(entry) then
                    releasePlayerListRow(entry)
                    queueRefresh()
                end
            end
            local badgeHooks = STATE.BadgeLabelHooks[desc]
            if badgeHooks then
                for _, connection in ipairs(badgeHooks) do
                    pcall(function() connection:Disconnect() end)
                end
                STATE.BadgeLabelHooks[desc] = nil
                STATE.PlayerListOriginalText[desc] = nil
            end
            local iconHooks = nativeMembershipHooks[desc]
            if iconHooks then
                for _, connection in ipairs(iconHooks) do
                    pcall(function() connection:Disconnect() end)
                end
                nativeMembershipHooks[desc] = nil
                restoreNativeIcon(desc)
            end
            if desc == (dropdownCached and dropdownCached.name)
                or desc == (dropdownCached and dropdownCached.display)
                or desc == (dropdownCached and dropdownCached.avatar)
                or desc.Name == "PlayerDropDown" then dropdownCached = nil end
            if desc.Name:match("^TeamList_") then rowCacheRoot = nil end
            if id or desc.Name:match("^TeamList_")
                or desc.Name == "PlayerDropDown" then queueRefresh() end
        end))
        queueRefresh()
    end
    table.insert(playerListConnections, CoreGui.ChildAdded:Connect(function(child)
        if child.Name == "PlayerList" then attach(child) end
    end))
    table.insert(playerListConnections, CoreGui.ChildRemoved:Connect(function(child)
        if child == playerListRootWatched then
            for entry in pairs(dropdownRowHooks) do releasePlayerListRow(entry) end
            for label, hooks in pairs(STATE.BadgeLabelHooks) do
                for _, connection in ipairs(hooks) do
                    pcall(function() connection:Disconnect() end)
                end
                STATE.BadgeLabelHooks[label] = nil
            end
            for icon, hooks in pairs(nativeMembershipHooks) do
                for _, connection in ipairs(hooks) do
                    pcall(function() connection:Disconnect() end)
                end
                nativeMembershipHooks[icon] = nil
                restoreNativeIcon(icon)
            end
            for _, connection in ipairs(playerListRootConnections) do
                pcall(function() connection:Disconnect() end)
            end
            table.clear(playerListRootConnections)
            playerListRootWatched = nil
            dropdownCached = nil
            dropdownSelectedId, dropdownSelectedAt = nil, nil
            rowCacheRoot = nil
        end
    end))
    local root = getPlayerListRoot()
    if root then attach(root) end
    refresh()
    -- Refresh card fields.
    local cardClock = 0
    table.insert(playerListConnections, game:GetService("RunService").Heartbeat:Connect(function(dt)
        if STATE.PlayerListToken ~= token then return end
        cardClock += dt
        if cardClock < 0.4 then return end
        cardClock = 0
        if playerListRootWatched and dropdownSelectedId then
            updateLocalDropdown(playerListRootWatched)
        end
    end))
    -- Fallback refresh.
    STATE.PlayerListTask = task.spawn(function()
        while STATE.PlayerListToken == token do
            task.wait(8)
            local nextRoot = getPlayerListRoot()
            if nextRoot and nextRoot ~= playerListRootWatched then attach(nextRoot) end
            rowCacheRoot = nil
            refresh()
        end
    end)
end

function restorePlayerListVisuals()
    for icon in pairs(nativeMembershipOriginals) do
        restoreNativeIcon(icon)
    end
    for _, hooks in pairs(nativeMembershipHooks) do
        for _, connection in ipairs(hooks) do
            pcall(function() connection:Disconnect() end)
        end
    end
    nativeMembershipHooks = setmetatable({}, {__mode = "k"})
    for label, originalText in pairs(STATE.PlayerListOriginalText or {}) do
        if label and label.Parent then pcall(function() label.Text = originalText end) end
    end
    STATE.PlayerListOriginalText = setmetatable({}, {__mode = "k"})
    for obj, original in pairs(dropdownOriginals) do
        pcall(function()
            if obj and obj.Parent and obj[original.property] == original.applied then
                obj[original.property] = original.value
            end
        end)
    end
    for obj, conn in pairs(dropdownHooks) do
        pcall(function() conn:Disconnect() end)
    end
    for _, hooks in pairs(STATE.BadgeLabelHooks) do
        for _, conn in ipairs(hooks) do pcall(function() conn:Disconnect() end) end
    end
    dropdownOriginals = setmetatable({}, {__mode = "k"})
    dropdownHooks = setmetatable({}, {__mode = "k"})
    dropdownCached = nil
    STATE.BadgeLabelHooks = setmetatable({}, {__mode = "k"})
    pcall(function()
        local list = getPlayerListRoot()
        if list then
            for _, descendant in ipairs(list:GetDescendants()) do
                if descendant.Name == "RyuLocalBadge" or descendant.Name == "RyuVerifiedBadge" then
                    descendant:Destroy()
                end
            end
        end
    end)
end

end

-- Chat prefixes
local chatLayoutObserved, stopChatPrefixWatcher, watchChatPrefixes
do
local chatConnections = {}
local chatRootConnections = {}
local chatLabelHooks = setmetatable({}, {__mode = "k"})
local chatBodyTextHooks = setmetatable({}, {__mode = "k"})
local chatPrefixRefresh = setmetatable({}, {__mode = "k"})
local chatOriginals = setmetatable({}, {__mode = "k"})
local chatLayoutHooks = setmetatable({}, {__mode = "k"})
local chatLayoutOriginals = setmetatable({}, {__mode = "k"})
local chatLayoutRefresh = setmetatable({}, {__mode = "k"})
local chatRootWatched
local chatToken
local chatTeamConnection

STATE.ChatPrefixLog = {}
STATE.ChatPrefixLive = setmetatable({}, {__mode = "k"})

local function logChatPrefix(event, label, raw, result)
    if not CHAT_PREFIX_DEBUG then return end
    local history = STATE.ChatPrefixLog
    history[#history + 1] = {
        event = event,
        name = label and label.Parent and label.Parent.Parent and label.Parent.Parent.Name or "?",
        prefix = tostring(raw or ""):sub(1, 200),
        result = tostring(result or ""):sub(1, 200),
    }
    if #history > CHAT_PREFIX_LOG_LIMIT then table.remove(history, 1) end
end

local CHAT_NAME_COLORS = {
    Color3.fromRGB(253, 41, 67),
    Color3.fromRGB(1, 162, 255),
    Color3.fromRGB(2, 184, 87),
    BrickColor.new("Bright violet").Color,
    BrickColor.new("Bright orange").Color,
    BrickColor.new("Bright yellow").Color,
    BrickColor.new("Light reddish violet").Color,
    BrickColor.new("Brick yellow").Color,
}

local function chatNameColor(username, targetId)
    local target = Players:GetPlayerByUserId(targetId or -1)
    if target and target.Team and not target.Neutral then return target.TeamColor.Color end
    local value, count = 0, #username
    for i = 1, count do
        local n = string.byte(username, i)
        local reverse = count - i + 1
        if count % 2 == 1 then reverse -= 1 end
        if reverse % 4 >= 2 then n = -n end
        value += n
    end
    return CHAT_NAME_COLORS[(value % #CHAT_NAME_COLORS) + 1]
end

local function parseChatColor(value)
    if type(value) ~= "string" then return nil end
    local hex = value:match("^#?(%x%x%x%x%x%x)$")
    if hex then
        return Color3.fromRGB(tonumber(hex:sub(1, 2), 16),
            tonumber(hex:sub(3, 4), 16), tonumber(hex:sub(5, 6), 16))
    end
    local r, g, b = value:lower():match("^rgb%(%s*(%d+)%s*,%s*(%d+)%s*,%s*(%d+)%s*%)$")
    if r and tonumber(r) <= 255 and tonumber(g) <= 255 and tonumber(b) <= 255 then
        return Color3.fromRGB(tonumber(r), tonumber(g), tonumber(b))
    end
end

local function sameChatColor(a, b)
    return a and b and math.abs(a.R - b.R) <= 2 / 255
        and math.abs(a.G - b.G) <= 2 / 255
        and math.abs(a.B - b.B) <= 2 / 255
end

local function renderedNameColor(raw, startAt, endAt, fallback)
    local current, stack = fallback, {}
    local first, mixed, position, i = nil, false, 0, 1
    while i <= #raw do
        if raw:sub(i, i) == "<" then
            local last = raw:find(">", i + 1, true)
            if last then
                local tag = raw:sub(i, last)
                local lower = tag:lower()
                if lower:match("^<font[%s>]") then
                    stack[#stack + 1] = current
                    local value = lower:match("color%s*=%s*['\"]([^'\"]+)['\"]")
                    if value then current = parseChatColor(value) end
                elseif lower:match("^</font%s*>") then
                    current = table.remove(stack) or fallback
                end
                i = last + 1
            else
                position += 1
                i += 1
            end
        else
            position += 1
            if position >= startAt and position <= endAt then
                if not current then return nil, true end
                if not first then first = current
                elseif not sameChatColor(first, current) then mixed = true end
            end
            i += 1
        end
    end
    return first, mixed
end

local function canUseDefaultChatColor(label, raw, startAt, endAt, originalName, baseColor, teamColor)
    if not originalName or originalName == "" then return false end
    if label:FindFirstChildWhichIsA("UIGradient", true) then return false end
    local source, mixed = renderedNameColor(raw, startAt, endAt, baseColor or label.TextColor3)
    if mixed or not source then return false end
    if teamColor and sameChatColor(source, teamColor) then return false end
    return sameChatColor(source, chatNameColor(originalName, nil))
end

local chatLearnedAliases = {}
local chatReceived = {}
local chatRowOwners = setmetatable({}, {__mode = "k"})
local CHAT_MATCH_WINDOW = 8

local function chatKey(text)
    return tostring(text or ""):gsub("^@", ""):lower()
end

local function learnChatAlias(name, userId)
    if not name or not userId then return false end
    local key = chatKey(name)
    if key == "" then return false end
    local previous = chatLearnedAliases[key]
    if previous == false then return false end
    if previous and previous ~= userId then
        chatLearnedAliases[key] = false -- shared nickname; do not guess the owner
        return false
    end
    if previous == userId then return false end
    chatLearnedAliases[key] = userId
    return true
end

local function chatSpeaker(prefix)
    local plain = tostring(prefix or ""):gsub("<[^>]*>", "")
    local before = plain:match("^(.-)%s*:%s*$")
    if not before then
        if plain:find(":", 1, true) then return nil end
        before = plain
    end
    local cursor = 1
    while true do
        local piece = before:sub(cursor)
        local _, ending = piece:find("^%s*%b[]%s*")
        if not ending then break end
        cursor += ending
    end
    local remainder = before:sub(cursor)
    local leading = remainder:match("^%s*") or ""
    local name = remainder:match("^%s*(.-)%s*$")
    -- Some games put [tags] after the name.
    while name do
        local before = name:match("^(.-)%s+%b[]$")
        if not before then break end
        name = before:match("^(.-)%s*$")
    end
    if not name or name == "" then return nil end
    local originalName = name
    local verifiedGlyph = utf8.char(0xE000)
    if name:sub(-#verifiedGlyph) == verifiedGlyph then
        name = name:sub(1, -#verifiedGlyph - 1):match("^(.-)%s*$")
    end
    if not name or name == "" then return nil end
    local startAt = cursor + #leading
    return name, startAt, startAt + #originalName - 1, cursor
end

local function chatSenderIsLocal(senderId)
    if senderId == ORIG.UserId then return true end
    if senderId == nil or senderId ~= player.UserId then return false end
    for _, other in ipairs(Players:GetPlayers()) do
        if other ~= player and other.UserId == senderId then return false end
    end
    return true
end

local function chatReplacement(speaker, senderId)
    local normalized = chatKey(speaker)
    local learnedId = chatLearnedAliases[normalized]
    local senderIsLocal = chatSenderIsLocal(senderId)
    local knownSelfName = normalized == ORIG.Name:lower()
        or normalized == ORIG.DisplayName:lower()
        or normalized == DISGUISE_NAME:lower()
        or normalized == DISGUISE_DISPLAY:lower()
        or normalized == chatKey(player.Name)
        or normalized == chatKey(player.DisplayName)
        or (type(CHAT_NAME_OVERRIDE) == "string" and normalized == chatKey(CHAT_NAME_OVERRIDE))
    local own = senderIsLocal or (senderId == nil and
        (learnedId == ORIG.UserId or (learnedId ~= false and knownSelfName)))
    if not own and not senderId then
        for _, alternate in ipairs(CHAT_NAME_ALIASES) do
            if type(alternate) == "string" and chatKey(alternate) == normalized then
                own = true
                break
            end
        end
    end
    if own then
        return CHAT_NAME_OVERRIDE or DISGUISE_DISPLAY or DISGUISE_NAME,
            DISGUISE_NAME, DISGUISE_USER_ID, true
    end

    local function replacementForOther(id)
        local profile = getOtherProfile(id, false)
        if not profile then return nil end
        local display = profile.chatName or profile.displayName
        local real = Players:GetPlayerByUserId(id)
        if not display then return nil end
        return display, profile.username or (real and real.Name) or display, id, false
    end
    if senderId then return replacementForOther(senderId) end

    local knownId = chatLearnedAliases[normalized]
    if knownId and knownId ~= false then return replacementForOther(knownId) end

    local matchedId
    for _, other in ipairs(Players:GetPlayers()) do
        if other ~= player and (other.Name:lower() == normalized or other.DisplayName:lower() == normalized) then
            if getOtherProfile(other.UserId, false) then
                if matchedId then return nil end
                matchedId = other.UserId
            end
        end
    end
    if matchedId then return replacementForOther(matchedId) end
    return nil
end

local function escapeChatText(text)
    return tostring(text):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
end

local function renderChatTags(tags, richText)
    local rendered = {}
    for _, entry in ipairs(tags) do
        local name = type(entry) == "table" and entry.text or entry
        local color = type(entry) == "table" and entry.color or nil
        if type(name) == "string" and name ~= "" then
            local tag = richText and escapeChatText(name) or name
            if richText and type(color) == "string" and color:match("^#%x%x%x%x%x%x$") then
                tag = '<font color="' .. color .. '">' .. tag .. '</font>'
            end
            rendered[#rendered + 1] = tag
        end
    end
    if #rendered == 0 then return "" end
    return table.concat(rendered, " ") .. " "
end

-- Preserve RichText formatting.
local function rewrittenChatPrefix(raw, startAt, endAt, afterTagsAt, speaker, alias, hexColor, richText, localRow, verified)
    local replacement = speaker:sub(1, 1) == "@" and alias:sub(1, 1) ~= "@"
        and ("@" .. alias) or alias
    replacement = richText and escapeChatText(replacement) or replacement
    if verified then
        replacement ..= utf8.char(0xE000)
    end

    -- If Roblox already wraps just the name in a font tag, recolor that tag.
    local nameColorTag
    if richText and hexColor then
        local visible, pos = 1, 1
        while pos <= #raw do
            if raw:sub(pos, pos) == "<" then
                local finish = raw:find(">", pos + 1, true)
                if finish then
                    local tag = raw:sub(pos, finish)
                    if visible == startAt and tag:lower():match("^<font[%s>]") then
                        local closing = raw:find("</font>", finish + 1, true)
                        if closing then
                            local contents = raw:sub(finish + 1, closing - 1)
                            if contents == speaker .. ":" or contents == speaker then
                                nameColorTag = pos
                                break
                            end
                        end
                    end
                    pos = finish + 1
                else
                    visible += 1
                    pos += 1
                end
            else
                visible += 1
                pos += 1
            end
        end
        if not nameColorTag then
            replacement = '<font color="#' .. hexColor .. '">' .. replacement .. '</font>'
        end
    end

    local before = localRow and renderChatTags(CHAT_TAGS_BEFORE, richText) or ""
    local after = localRow and renderChatTags(CHAT_TAGS_AFTER, richText) or ""
    local out, pos, visible = {}, 1, 1
    local beforeDone, afterDone, nameDone = false, false, false
    local function insertAt(i)
        if i == 1 and not beforeDone then
            if before ~= "" then out[#out + 1] = before end
            beforeDone = true
        end
        if i == afterTagsAt and not afterDone then
            if after ~= "" then out[#out + 1] = after end
            afterDone = true
        end
        if i == startAt and not nameDone then
            out[#out + 1] = replacement
            nameDone = true
        end
    end

    while pos <= #raw do
        local char = raw:sub(pos, pos)
        if char == "<" then
            local close = raw:find(">", pos + 1, true)
            if close then
                local tag = raw:sub(pos, close)
                if pos == nameColorTag then
                    local tinted, count = tag:gsub('color%s*=%s*"[^"]+"',
                        'color="#' .. hexColor .. '"', 1)
                    if count == 0 then
                        tinted, count = tag:gsub("color%s*=%s*'[^']+'",
                            'color="#' .. hexColor .. '"', 1)
                    end
                    if count == 0 then
                        tinted = tag:gsub("<font", '<font color="#' .. hexColor .. '"', 1)
                    end
                    tag = tinted
                end
                out[#out + 1] = tag
                pos = close + 1
            else
                insertAt(visible)
                if visible < startAt or visible > endAt then out[#out + 1] = char end
                visible += 1
                pos += 1
            end
        else
            insertAt(visible)
            if visible < startAt or visible > endAt then out[#out + 1] = char end
            visible += 1
            pos += 1
        end
    end
    insertAt(visible)
    return nameDone and table.concat(out) or nil
end

local function getChatScrollView(root)
    local node = root
    for _, name in ipairs({"appLayout", "chatWindow", "contentFrame", "scrollingView", "bottomLockedScrollView", "scrollView"}) do
        node = node and node:FindFirstChild(name)
    end
    return node
end

-- Match custom chat nicknames to recent messages.
local function plainChatMessage(text)
    local value = tostring(text or ""):gsub("</?[%a][^>]*>", "")
    value = value:gsub("&lt;", "<"):gsub("&gt;", ">")
        :gsub("&quot;", '"'):gsub("&apos;", "'"):gsub("&#39;", "'")
        :gsub("&nbsp;", " "):gsub("&amp;", "&")
    return (value:gsub("%s+", " "):match("^%s*(.-)%s*$"))
end

local function chatMessageBody(body)
    if not (body and body:IsA("TextLabel")) then return nil end
    local raw = body.Text
    local a, openingEnd = raw:find("^%s*<font[^>]*>")
    if not openingEnd then return nil end
    local startTag = raw:sub(a, openingEnd)
    local opacity = startTag:match("transparency%s*=%s*['\"]([%d%.]+)['\"]")
    if tonumber(opacity) ~= 1 then return nil end
    local depth, cursor = 1, openingEnd + 1
    while depth > 0 do
        local from, to = raw:find("<[^>]+>", cursor)
        if not from then return nil end
        local tag = raw:sub(from, to):lower()
        if tag:match("^<font[%s>]") then
            depth += 1
        elseif tag:match("^</font%s*>") then
            depth -= 1
            if depth == 0 then
                return plainChatMessage(raw:sub(to + 1))
            end
        end
        cursor = to + 1
    end
end

local function sourceForChatRow(prefix)
    local row = prefix.Parent
    local container = row and row.Parent
    local senderId = container and tonumber(container.Name:match("^(%d+)%-{%x+%-%x+%-%x+%-%x+%-%x+}$"))
    if senderId and senderId > 0 then return senderId end
    local body = row and row:FindFirstChild("BodyText")
    local visible = chatMessageBody(body)
    if not visible or visible == "" then return nil end
    local cached = chatRowOwners[row]
    if cached and cached.message == visible and cached.prefix == prefix.Text then
        return cached.userId
    end

    local now, found = os.clock(), nil
    local event
    for i = #chatReceived, 1, -1 do
        local item = chatReceived[i]
        if now - item.time > CHAT_MATCH_WINDOW then
            table.remove(chatReceived, i)
        elseif item.text == visible and (not item.row or item.row == row) then
            if found and found ~= item.userId then return nil end
            found, event = item.userId, item
        end
    end
    if not found then return nil end
    if event then event.row = row end
    chatRowOwners[row] = {userId=found, message=visible, prefix=prefix.Text}
    return found
end

chatLayoutObserved = setmetatable({}, {__mode = "k"})
STATE.ChatLayoutObserved = chatLayoutObserved

-- BodyText reserves space using a transparent copy of the complete prefix.
local function rewriteHiddenChatPrefix(text, oldSpeaker, newPrefix, senderIsLocal)
    if type(text) ~= "string" then return nil end
    local a, openingEnd = text:find("^%s*<font[^>]*>")
    if not openingEnd then return nil end
    local opening = text:sub(a, openingEnd)
    local transparency = opening:match("transparency%s*=%s*['\"]([%d%.]+)['\"]")
    if tonumber(transparency) ~= 1 then return nil end

    local depth, cursor, closing = 1, openingEnd + 1, nil
    while depth > 0 do
        local x, y = text:find("<[^>]+>", cursor)
        if not x then return nil end
        local tag = text:sub(x, y):lower()
        if tag:match("^<font[%s>]") then
            depth += 1
        elseif tag:match("^</font%s*>") then
            depth -= 1
            if depth == 0 then closing = x; break end
        end
        cursor = y + 1
    end
    if not closing then return nil end
    local content = text:sub(openingEnd + 1, closing - 1)
    local strokeOpen, strokeEnd = content:find("^%s*<stroke[^>]*>")
    local insideStart, insideEnd
    if strokeEnd then
        local strokeClose = content:find("</stroke>", strokeEnd + 1, true)
        if not strokeClose then return nil end
        insideStart, insideEnd = strokeEnd + 1, strokeClose - 1
    else
        insideStart, insideEnd = 1, #content
    end
    local oldPrefix = content:sub(insideStart, insideEnd)
    local actualSpeaker = chatSpeaker(oldPrefix)
    local newSpeaker = chatSpeaker(newPrefix)
    if not actualSpeaker then return nil end
    local actualKey = chatKey(actualSpeaker)
    local ownName = senderIsLocal and (actualKey == chatKey(ORIG.Name)
        or actualKey == chatKey(ORIG.DisplayName)
        or actualKey == chatKey(DISGUISE_NAME)
        or actualKey == chatKey(DISGUISE_DISPLAY))
    if not ownName and actualKey ~= chatKey(oldSpeaker)
        and actualKey ~= chatKey(newSpeaker) then return nil end
    local updated = content:sub(1, insideStart - 1) .. newPrefix .. content:sub(insideEnd + 1)
    return text:sub(1, openingEnd) .. updated .. text:sub(closing)
end

local function restoreChatLayout(prefix)
    local old = chatLayoutOriginals[prefix]
    if old and old.body and old.body.Parent and old.body.Text == old.applied then
        pcall(function() old.body.Text = old.original end)
    end
end

local function bindChatLayout(prefix, speaker, newPrefix, localRow)
    local row = prefix.Parent
    local body = row and row:FindFirstChild("BodyText")
    if not (body and body:IsA("TextLabel") and body.RichText and speaker and newPrefix) then return end

    local old = chatLayoutOriginals[prefix]
    if old and old.body ~= body then
        for _, conn in ipairs(chatLayoutHooks[prefix] or {}) do pcall(function() conn:Disconnect() end) end
        restoreChatLayout(prefix)
        chatLayoutHooks[prefix] = nil
        chatLayoutOriginals[prefix] = nil
        chatLayoutRefresh[prefix] = nil
    end
    if not chatLayoutOriginals[prefix] then
        chatLayoutOriginals[prefix] = {body=body, speaker=speaker, newPrefix=newPrefix, localRow=localRow}
    else
        chatLayoutOriginals[prefix].speaker = speaker
        chatLayoutOriginals[prefix].newPrefix = newPrefix
        chatLayoutOriginals[prefix].localRow = localRow
    end
    if chatLayoutRefresh[prefix] then
        chatLayoutRefresh[prefix]()
        return chatLayoutRefresh[prefix]
    end

    local busy = false
    local function refresh()
        local state = chatLayoutOriginals[prefix]
        if busy or not chatToken or not state or not state.body.Parent then return end
        local current = state.body.Text
        local ownText = current == state.applied
        if ownText and state.lastNewPrefix == state.newPrefix then return end
        local source = ownText and state.original or current
        local changed = rewriteHiddenChatPrefix(source, state.speaker, state.newPrefix, state.localRow)
        if not changed then return end
        if not ownText then state.original = current end
        state.applied = changed
        state.lastNewPrefix = state.newPrefix
        if changed == current then return end
        busy = true
        pcall(function() state.body.Text = changed end)
        busy = false
        chatLayoutObserved[prefix] = {
            prefix = prefix.Text,
            bodyText = changed,
            hiddenPrefixSynced = true,
        }
    end
    chatLayoutHooks[prefix] = {body:GetPropertyChangedSignal("Text"):Connect(refresh)}
    chatLayoutRefresh[prefix] = refresh
    refresh()
    return refresh
end

local function watchChatBody(label)
    local row = label.Parent
    local body = row and row:FindFirstChild("BodyText")
    local old = chatBodyTextHooks[label]
    if old and old.body == body then return end
    if old then old.connection:Disconnect(); chatBodyTextHooks[label] = nil end
    if not (body and body:IsA("TextLabel")) then return end
    chatBodyTextHooks[label] = {
        body=body,
        connection=body:GetPropertyChangedSignal("Text"):Connect(function()
            local refresh = chatPrefixRefresh[label]
            if refresh and chatToken then task.defer(refresh) end
        end),
    }
end

local function detachChatLabel(label)
    local bodyHook = chatBodyTextHooks[label]
    if bodyHook then bodyHook.connection:Disconnect(); chatBodyTextHooks[label] = nil end
    local hooks = chatLabelHooks[label]
    if hooks then
        for _, conn in ipairs(hooks) do pcall(function() conn:Disconnect() end) end
    end
    local layoutHooks = chatLayoutHooks[label]
    if layoutHooks then
        for _, conn in ipairs(layoutHooks) do pcall(function() conn:Disconnect() end) end
    end
    restoreChatLayout(label)
    chatLayoutHooks[label] = nil
    chatLayoutOriginals[label] = nil
    chatLayoutObserved[label] = nil
    chatLayoutRefresh[label] = nil
    chatLabelHooks[label] = nil
    chatPrefixRefresh[label] = nil
    chatOriginals[label] = nil
    STATE.ChatPrefixLive[label] = nil
    if label.Parent then chatRowOwners[label.Parent] = nil end
end

local function bindChatPrefix(label, scroll)
    if not (label and label.Name == "PrefixText" and
        (label:IsA("TextLabel") or label:IsA("TextButton"))) then return end
    local message = label.Parent
    if not message or message.Name ~= "TextMessage" or not message:IsDescendantOf(scroll) then return end
    local legacy = message:FindFirstChild("RyuChatFlow")
    if legacy and legacy:IsA("UIListLayout") then legacy:Destroy() end
    if chatLabelHooks[label] then watchChatBody(label); return end
    local busy = false
    local token = chatToken
    local function refresh(recheck)
        if busy or not token or chatToken ~= token or not label:IsDescendantOf(scroll) then return end
        local raw = label.Text
        local previous = chatOriginals[label]
        local ownText = previous and raw == previous.applied
        if ownText then
            if not recheck then
                bindChatLayout(label, previous.speaker, previous.applied, previous.localRow)
                return
            end
            raw = previous.text
        end
        local speaker, startAt, endAt, tagEnd = chatSpeaker(raw)
        local senderId = sourceForChatRow(label)
        if senderId and speaker then learnChatAlias(speaker, senderId) end
        local alias, colorName, userId, localRow
        if speaker then
            alias, colorName, userId, localRow = chatReplacement(speaker, senderId)
        end
        if speaker and not localRow and chatSenderIsLocal(senderId) then
            -- Handle custom nicknames for self messages.
            alias, colorName, userId, localRow = CHAT_NAME_OVERRIDE or DISGUISE_DISPLAY or DISGUISE_NAME,
                DISGUISE_NAME, DISGUISE_USER_ID, true
        end
        STATE.ChatPrefixLive[label] = {prefix=raw, speaker=speaker, matched=alias ~= nil}
        if not alias then logChatPrefix("seen", label, raw, "no match"); return end

        local hex, targetColor
        local account = localRow and player or (userId and Players:GetPlayerByUserId(userId))
        local teamColor = ownText and previous.sourceTeamColor
            or (account and account.Team and not account.Neutral and account.TeamColor.Color)
        local recolor = CHAT_COLOR_MODE == "target"
        if CHAT_COLOR_MODE == "auto" then
            local originalName = localRow and ORIG.Name or (account and account.Name)
            recolor = originalName ~= nil
                and canUseDefaultChatColor(label, raw, startAt, endAt,
                    originalName, ownText and previous.color or nil, teamColor)
        end
        if recolor then
            local ok, color = pcall(chatNameColor, colorName,
                CHAT_COLOR_MODE == "target" and userId or nil)
            if ok and color then
                targetColor, hex = color, color:ToHex()
            end
        end
        local badgeSpec = getRequestedBadge(localRow and ORIG.UserId or userId, localRow, false)
        local chatVerified = localRow and (FORCE_VERIFIED
            or (MATCH_DISGUISED_ACCOUNT_BADGE and DISGUISED_ACCOUNT_IS_VERIFIED)) or false
        if badgeSpec and badgeSpec.style ~= "none" then
            for _, badge in ipairs(normalizeBadgeList(badgeSpec)) do
                if badge.style == "verified" then chatVerified = true; break end
            end
        end
        local replacement = rewrittenChatPrefix(raw, startAt, endAt, tagEnd,
            speaker, alias, hex, label.RichText, localRow, chatVerified)
        if not replacement then return end
        if not ownText then
            previous = {text=raw, color=label.TextColor3, sourceTeamColor=teamColor}
            chatOriginals[label] = previous
        end
        previous.applied = replacement
        previous.speaker = speaker
        previous.localRow = localRow
        busy = true
        local ok = pcall(function()
            if not label.RichText then
                if hex then
                    if not sameChatColor(label.TextColor3, targetColor) then label.TextColor3 = targetColor end
                    previous.appliedColor = targetColor
                elseif ownText and previous.appliedColor
                    and sameChatColor(label.TextColor3, previous.appliedColor) then
                    label.TextColor3 = previous.color
                    previous.appliedColor = nil
                end
            end
            if label.Text ~= replacement then label.Text = replacement end
        end)
        busy = false
        if ok then
            local owner = chatRowOwners[label.Parent]
            if owner then owner.prefix = replacement end
            bindChatLayout(label, speaker, replacement, localRow)
            STATE.ChatPrefixLive[label] = {prefix=replacement, speaker=speaker, matched=true}
            logChatPrefix("changed", label, raw, replacement)
        end
    end
    chatPrefixRefresh[label] = refresh
    chatLabelHooks[label] = {
        label:GetPropertyChangedSignal("Text"):Connect(refresh),
        label.AncestryChanged:Connect(function()
            if not label:IsDescendantOf(scroll) then
                logChatPrefix("purged", label, label.Text, "")
                detachChatLabel(label)
            end
        end),
    }
    watchChatBody(label)
    refresh()
end

function stopChatPrefixWatcher()
    chatToken = nil
    STATE.RefreshChatRules = nil
    for _, conn in ipairs(chatConnections) do pcall(function() conn:Disconnect() end) end
    for _, conn in ipairs(chatRootConnections) do pcall(function() conn:Disconnect() end) end
    if chatTeamConnection then chatTeamConnection:Disconnect(); chatTeamConnection = nil end
    table.clear(chatConnections)
    table.clear(chatRootConnections)
    table.clear(chatReceived)
    chatRowOwners = setmetatable({}, {__mode = "k"})
    for label, original in pairs(chatOriginals) do
        if label and label.Parent and label.Text == original.applied then
            pcall(function()
                label.Text = original.text
                label.TextColor3 = original.color
            end)
        end
    end
    for prefix in pairs(chatLayoutOriginals) do restoreChatLayout(prefix) end
    for label in pairs(chatLabelHooks) do detachChatLabel(label) end
    chatLabelHooks = setmetatable({}, {__mode = "k"})
    chatBodyTextHooks = setmetatable({}, {__mode = "k"})
    chatPrefixRefresh = setmetatable({}, {__mode = "k"})
    chatOriginals = setmetatable({}, {__mode = "k"})
    chatLayoutHooks = setmetatable({}, {__mode = "k"})
    chatLayoutOriginals = setmetatable({}, {__mode = "k"})
    chatLayoutRefresh = setmetatable({}, {__mode = "k"})
    STATE.ChatPrefixLive = setmetatable({}, {__mode = "k"})
    chatRootWatched = nil
end

function watchChatPrefixes()
    stopChatPrefixWatcher()
    local token = {}
    chatToken = token
    local scan
    STATE.RefreshChatRules = function()
        if chatToken ~= token then return end
        if scan and chatRootWatched then scan(chatRootWatched) end
        for label, refresh in pairs(chatPrefixRefresh) do
            if label.Parent then task.defer(function() refresh(true) end) end
        end
    end
    table.clear(chatReceived)
    chatRowOwners = setmetatable({}, {__mode = "k"})

    local pendingTeamCheck = false
    local function recheckTeamColor()
        if chatToken ~= token or pendingTeamCheck then return end
        pendingTeamCheck = true
        task.defer(function()
            pendingTeamCheck = false
            if chatToken ~= token then return end
            for label, refresh in pairs(chatPrefixRefresh) do
                if label.Parent then refresh(true) end
            end
        end)
    end
    local function watchTeam()
        if chatTeamConnection then chatTeamConnection:Disconnect(); chatTeamConnection = nil end
        local currentTeam = player.Team
        if currentTeam then
            chatTeamConnection = currentTeam:GetPropertyChangedSignal("TeamColor"):Connect(recheckTeamColor)
        end
        recheckTeamColor()
    end
    for _, property in ipairs({"Team", "TeamColor", "Neutral"}) do
        chatConnections[#chatConnections + 1] = player:GetPropertyChangedSignal(property):Connect(function()
            if property == "Team" then watchTeam() else recheckTeamColor() end
        end)
    end
    watchTeam()

    local ok, learned = pcall(function()
        return game:GetService("TextChatService").MessageReceived:Connect(function(message)
            if chatToken ~= token then return end
            local source = message.TextSource
            local userId = source and source.UserId
            if not userId or userId <= 0 then return end
            local content = plainChatMessage(message.Text)
            if content ~= "" then
                chatReceived[#chatReceived + 1] = {
                    userId=userId, text=content, time=os.clock(),
                }
                if #chatReceived > 48 then table.remove(chatReceived, 1) end
            end
            local speaker = chatSpeaker(message.PrefixText)
            local changed = speaker and learnChatAlias(speaker, userId)
            if content ~= "" or changed then
                for prefix, refresh in pairs(chatPrefixRefresh) do
                    if prefix.Parent and (changed or
                        chatMessageBody(prefix.Parent:FindFirstChild("BodyText")) == content) then
                        task.defer(refresh)
                    end
                end
            end
        end)
    end)
    if ok and learned then chatConnections[#chatConnections + 1] = learned end
    scan = function(root)
        local scroll = root and getChatScrollView(root)
        if not scroll then return end
        for _, desc in ipairs(scroll:GetDescendants()) do
            if desc.Name == "PrefixText" then bindChatPrefix(desc, scroll) end
        end
    end
    local function attach(root)
        if not root or chatRootWatched == root or chatToken ~= token then return end
        for _, conn in ipairs(chatRootConnections) do pcall(function() conn:Disconnect() end) end
        table.clear(chatRootConnections)
        chatRootWatched = root
        chatRootConnections[#chatRootConnections + 1] = root.DescendantAdded:Connect(function(desc)
            if chatToken ~= token then return end
            if desc.Name == "PrefixText" then
                local scroll = getChatScrollView(root)
                if scroll then bindChatPrefix(desc, scroll) end
            elseif desc.Name == "TextMessage" then
                task.defer(function()
                    if chatToken ~= token or not desc.Parent then return end
                    local scroll = getChatScrollView(root)
                    local prefix = desc:FindFirstChild("PrefixText")
                    if scroll and prefix then bindChatPrefix(prefix, scroll) end
                end)
            elseif desc.Name == "BodyText" and desc.Parent then
                local prefix = desc.Parent:FindFirstChild("PrefixText")
                if prefix then
                    local scroll = getChatScrollView(root)
                    if scroll then bindChatPrefix(prefix, scroll) end
                    watchChatBody(prefix)
                    if chatPrefixRefresh[prefix] then task.defer(chatPrefixRefresh[prefix]) end
                    if chatOriginals[prefix] then
                        local current = chatLayoutOriginals[prefix]
                        if current and current.body ~= desc then
                            local hooks = chatLayoutHooks[prefix] or {}
                            for _, conn in ipairs(hooks) do pcall(function() conn:Disconnect() end) end
                            restoreChatLayout(prefix)
                            chatLayoutHooks[prefix] = nil
                            chatLayoutOriginals[prefix] = nil
                            chatLayoutRefresh[prefix] = nil
                        end
                        local original = chatOriginals[prefix]
                        local request = bindChatLayout(prefix,
                            original and original.speaker, original and original.applied,
                            original and original.localRow)
                        if request then request() end
                    end
                end
            elseif desc.Name == "scrollView" then
                task.defer(function() if chatToken == token then scan(root) end end)
            end
        end)
        scan(root)
    end
    chatConnections[#chatConnections + 1] = CoreGui.ChildAdded:Connect(function(child)
        if child.Name == "ExperienceChat" then attach(child) end
    end)
    chatConnections[#chatConnections + 1] = CoreGui.ChildRemoved:Connect(function(child)
        if child == chatRootWatched then
            chatRootWatched = nil
            for label in pairs(chatLabelHooks) do detachChatLabel(label) end
        end
    end)
    attach(CoreGui:FindFirstChild("ExperienceChat"))
end
end


-- UI diagnostics.
STATE.GetUISnapshot = function()
    local result = {
        identity={originalName=ORIG.Name, originalDisplay=ORIG.DisplayName,
            originalId=ORIG.UserId, targetName=DISGUISE_NAME,
            targetDisplay=DISGUISE_DISPLAY, targetId=DISGUISE_USER_ID},
        dropdown=dropdownTrace.last, dropdownAttempts=dropdownTrace.attempts,
        dropdownHistory=dropdownTrace.history, chat={},
    }
    local list = getPlayerListRoot()
    if list then
        local card = dropdownParts(list)
        if card then
            result.dropdownNow = {
                username=card.name and card.name.Text or nil,
                display=card.display and card.display.Text or nil,
                avatar=card.avatar and card.avatar.Image or nil,
                avatarUserId=card.avatar and thumbnailUserId(card.avatar.Image) or nil,
                usernameClass=card.name and card.name.ClassName or nil,
                displayClass=card.display and card.display.ClassName or nil,
                avatarClass=card.avatar and card.avatar.ClassName or nil,
                cardVisible=card.dropdown:IsA("GuiObject") and card.dropdown.Visible or nil,
            }
        else
            result.dropdownMissing = true
        end
    else
        result.playerListMissing = true
    end
    for prefix, details in pairs(chatLayoutObserved) do
        if prefix.Parent then
            result.chat[#result.chat+1] = details
            if #result.chat >= 8 then break end
        end
    end
    return result
end
STATE.CopyUISnapshot = function()
    local ok, json = pcall(function()
        return game:GetService("HttpService"):JSONEncode(STATE.GetUISnapshot())
    end)
    if not ok then return nil, json end
    if type(setclipboard) == "function" then pcall(setclipboard, json) end
    return json
end

-- Scoped GUI fields
local replaceGlobally, stopSettingsPeopleWatcher, watchSettingsPeople
local clearWatchers, stopVerifiedBadgeProtection, startVerifiedBadgeProtection
do
local scopedOriginals = setmetatable({}, {__mode="k"})
local scopedThread
local thumbnailCache = {}
local thumbnailKinds = {
    HeadShot="AvatarHeadShot", AvatarBust="AvatarBust", AvatarThumbnail="Avatar",
}
local function thumbnailUrl(id, kind, size)
    local name = thumbnailKinds[kind]
    if not name then return nil end
    local allowed = {[60]=true,[100]=true,[150]=true,[180]=true,[352]=true,[420]=true}
    if kind == "AvatarBust" then allowed[50]=true; allowed[75]=true
    else allowed[48]=true; if kind == "AvatarThumbnail" then allowed[720]=true end end
    size = tonumber(size) or 150
    if not allowed[size] then size = 150 end
    local key = tostring(id) .. ":" .. kind .. ":" .. tostring(size)
    if not thumbnailCache[key] then
        thumbnailCache[key] = string.format("rbxthumb://type=%s&id=%d&w=%d&h=%d", name, id, size, size)
    end
    return thumbnailCache[key]
end
local function restoreScopedText()
    for obj, original in pairs(scopedOriginals) do
        pcall(function()
            if obj.Parent and obj[original.property] == original.applied then
                obj[original.property] = original.value
            end
        end)
    end
    scopedOriginals = setmetatable({}, {__mode="k"})
end
local function resolveLocalField(path, root)
    if type(path) ~= "string" then return nil end
    local base
    if root == "character" then base = player.Character
    elseif root == nil or root == "playerGui" then base = player:FindFirstChildOfClass("PlayerGui")
    else return nil end
    local current = base
    for component in path:gmatch("[^%.]+") do
        if not current then return nil end
        current = current:FindFirstChild(component)
    end
    if current and base and current:IsDescendantOf(base) then return current end
end
local function setScopedValue(obj, property, replacement)
    local current = obj[property]
    if current == replacement then return end
    local original = scopedOriginals[obj]
    if not original or current ~= original.applied then
        original = {property=property, value=current}
        scopedOriginals[obj] = original
    end
    original.applied = replacement
    obj[property] = replacement
end
function replaceGlobally(oldName, newName, oldDisplay, newDisplay, oldId, newId, isRevert, skipWatchers)
    if isRevert then restoreScopedText() return end
    if #LOCAL_TEXT_LABEL_PATHS == 0 and #LOCAL_THUMBNAIL_FIELDS == 0 then return end
    local function refresh()
        for _, rule in ipairs(LOCAL_TEXT_LABEL_PATHS) do
            local path = type(rule) == "table" and rule.path or rule
            local root = type(rule) == "table" and rule.root or nil
            local label = resolveLocalField(path, root)
            if label and (label:IsA("TextLabel") or label:IsA("TextButton")) then
                local current = label.Text
                local replacement
                local field = type(rule) == "table" and rule.field or nil
                if not field and label.Name == "DisplayName" then field = "displayName" end
                if current == "@" .. oldName then
                    replacement = "@" .. newName
                elseif current == oldName or current == oldDisplay then
                    if field == "displayName" then
                        replacement = newDisplay
                    elseif field == "username" then
                        replacement = newName
                    elseif current == oldDisplay and oldName ~= oldDisplay then
                        replacement = newDisplay
                    else
                        replacement = newName
                    end
                end
                if replacement then setScopedValue(label, "Text", replacement) end
            end
        end
        for _, rule in ipairs(LOCAL_THUMBNAIL_FIELDS) do
            if type(rule) == "table" then
                local obj = resolveLocalField(rule.path, rule.root)
                local replacement = thumbnailUrl(newId, rule.kind or "HeadShot", rule.size)
                if obj and replacement and (obj:IsA("ImageLabel") or obj:IsA("ImageButton")) then
                    setScopedValue(obj, "Image", replacement)
                end
            end
        end
    end
    pcall(refresh)
    if not skipWatchers and not scopedThread then
        scopedThread = task.spawn(function()
            while true do task.wait(0.75); pcall(refresh) end
        end)
    end
end
local settingsPeopleConnections = {}
local settingsPeopleFieldHooks = setmetatable({}, {__mode="k"})
local settingsPeopleOriginals = setmetatable({}, {__mode="k"})
local settingsPeopleRoot
local settingsPeopleToken
local settingsPeopleQueued = false

local function getSettingsPeopleItem()
    local gui = CoreGui:FindFirstChild("RobloxGui")
    local page = gui and gui:FindFirstChild("peoplepage", true)
    return page and page:FindFirstChild("VirtualizedItem_1", true)
end

local function getSettingsPeopleFields()
    local item = getSettingsPeopleItem()
    if not item then return end
    local content = item:FindFirstChild("Item")
    content = content and content:FindFirstChild("CardContent")
    if not content then return end
    local thumbnail = content:FindFirstChild("CardThumbnail")
    thumbnail = thumbnail and thumbnail:FindFirstChild("AvatarThumbnailContainer")
    thumbnail = thumbnail and thumbnail:FindFirstChild("AvatarThumbnail")
    local details = content:FindFirstChild("CardDetails")
    local names = details and details:FindFirstChild("NameContainer")
    return names and names:FindFirstChild("Name"),
        names and names:FindFirstChild("Handle"), thumbnail
end

local refreshSettingsPeople
local function setSettingsPeopleValue(obj, prop, value)
    if not obj or obj[prop] == value then return end
    local old = settingsPeopleOriginals[obj]
    if not old or obj[prop] ~= old.applied then
        old = {property=prop, value=obj[prop]}
        settingsPeopleOriginals[obj] = old
    end
    old.applied = value
    obj[prop] = value
end

refreshSettingsPeople = function()
    if not settingsPeopleToken then return end
    local display, handle, avatar = getSettingsPeopleFields()
    local function setField(obj, prop, desired)
        if not obj then return end
        if prop == "Text" then
            if not (obj:IsA("TextLabel") or obj:IsA("TextButton")) then return end
        elseif not (obj:IsA("ImageLabel") or obj:IsA("ImageButton")) then
            return
        end
        if not settingsPeopleFieldHooks[obj] then
            local writing = false
            settingsPeopleFieldHooks[obj] = obj:GetPropertyChangedSignal(prop):Connect(function()
                if writing or not settingsPeopleToken or not obj.Parent then return end
                writing = true
                if prop == "Image" then
                    local image = obj.Image
                    local replacement, count = image:gsub("([?&]id=)%d+", function(prefix)
                        return prefix .. tostring(DISGUISE_USER_ID)
                    end, 1)
                    if count == 0 then replacement = thumbnailUrl(DISGUISE_USER_ID, "AvatarThumbnail", 150) end
                    pcall(setSettingsPeopleValue, obj, prop, replacement)
                else
                    pcall(setSettingsPeopleValue, obj, prop, desired)
                end
                writing = false
            end)
        end
        pcall(setSettingsPeopleValue, obj, prop, desired)
    end
    setField(display, "Text", DISGUISE_DISPLAY)
    setField(handle, "Text", "@" .. DISGUISE_NAME)
    if avatar then
        local image = avatar.Image
        local replacement, count = image:gsub("([?&]id=)%d+", function(prefix)
            return prefix .. tostring(DISGUISE_USER_ID)
        end, 1)
        if count == 0 then replacement = thumbnailUrl(DISGUISE_USER_ID, "AvatarThumbnail", 150) end
        if replacement then setField(avatar, "Image", replacement) end
    end
end

function stopSettingsPeopleWatcher()
    settingsPeopleToken = nil
    STATE.RefreshSettingsPeople = nil
    settingsPeopleQueued = false
    for _, conn in ipairs(settingsPeopleConnections) do pcall(function() conn:Disconnect() end) end
    table.clear(settingsPeopleConnections)
    for obj, conn in pairs(settingsPeopleFieldHooks) do pcall(function() conn:Disconnect() end) end
    for obj, old in pairs(settingsPeopleOriginals) do
        pcall(function()
            if obj.Parent and obj[old.property] == old.applied then
                obj[old.property] = old.value
            end
        end)
    end
    settingsPeopleFieldHooks = setmetatable({}, {__mode="k"})
    settingsPeopleOriginals = setmetatable({}, {__mode="k"})
    settingsPeopleRoot = nil
end

function watchSettingsPeople()
    stopSettingsPeopleWatcher()
    local token = {}
    settingsPeopleToken = token
    STATE.RefreshSettingsPeople = function()
        if settingsPeopleToken == token then pcall(refreshSettingsPeople) end
    end
    local function queueRefresh()
        if settingsPeopleQueued or settingsPeopleToken ~= token then return end
        settingsPeopleQueued = true
        task.defer(function()
            settingsPeopleQueued = false
            if settingsPeopleToken == token then pcall(refreshSettingsPeople) end
        end)
    end
    local function attach(root)
        if not root or settingsPeopleRoot == root or settingsPeopleToken ~= token then return end
        settingsPeopleRoot = root
        settingsPeopleConnections[#settingsPeopleConnections+1] = root.DescendantAdded:Connect(function(desc)
            if desc.Name == "VirtualizedItem_1" or desc.Name == "peoplepage" then
                queueRefresh()
                task.delay(0.15, function()
                    if settingsPeopleToken == token then queueRefresh() end
                end)
            elseif desc.Name == "AvatarThumbnail" or desc.Name == "Handle" or desc.Name == "Name" then
                local item = getSettingsPeopleItem()
                if item and desc:IsDescendantOf(item) then queueRefresh() end
            end
        end)
        queueRefresh()
    end
    settingsPeopleConnections[#settingsPeopleConnections+1] = CoreGui.ChildAdded:Connect(function(obj)
        if obj.Name == "RobloxGui" then attach(obj) end
    end)
    attach(CoreGui:FindFirstChild("RobloxGui"))
end
function clearWatchers()
    stopChatPrefixWatcher()
    if scopedThread then pcall(task.cancel, scopedThread); scopedThread = nil end
    restoreScopedText()
    stopPlayerListWatcher()
end

-- Badge compatibility
local badgeData = {active = false}

function stopVerifiedBadgeProtection()
    badgeData.active = false
    restorePlayerListVisuals()
end

function startVerifiedBadgeProtection(userId)
    badgeData.active = true
    if not STATE.PlayerListToken then
        watchPlayerList(ORIG.Name, DISGUISE_NAME, ORIG.DisplayName, DISGUISE_DISPLAY, ORIG.UserId, DISGUISE_USER_ID)
    else
        -- Refresh existing handlers.
        if STATE.RefreshPlayerListRules then STATE.RefreshPlayerListRules() end
    end
end

end

-- ========== AVATAR HELPERS ==========
local adaptGirlTorsoDescription
local function isGirlConverterTorso(torsoId)
    return torsoId == GIRL_R6_TORSO_ID or torsoId == GIRL_CONVERTER_PARTS.Torso
end

do
    function adaptGirlTorsoDescription(description, rigType)
        if not R6_Converter_Girl or not description then return false end
        local girl = isGirlConverterTorso(tonumber(description.Torso))
        local changed = false
        if rigType == Enum.HumanoidRigType.R15 then
            -- Convert default heads only.
            if tonumber(description.Head) == 0 then
                description.Head = R6_CONVERTER_DEFAULT_HEAD_ID
                changed = true
            end
            local converter = girl and GIRL_CONVERTER_PARTS or NORMAL_CONVERTER_PARTS
            for property, id in pairs(converter) do
                local current = tonumber(description[property]) or 0
                -- Convert default parts (ID 0).
                if current == 0 or (property == "Torso" and girl and current == GIRL_R6_TORSO_ID) then
                    if current ~= id then
                        description[property] = id
                        changed = true
                    end
                end
            end
        elseif rigType == Enum.HumanoidRigType.R6 and girl then
            if tonumber(description.Torso) ~= GIRL_R6_TORSO_ID then
                description.Torso = GIRL_R6_TORSO_ID
                changed = true
            end
            -- Preserve custom limbs on R6.
            for _, property in ipairs({"LeftArm", "RightArm", "LeftLeg", "RightLeg"}) do
                if tonumber(description[property]) == GIRL_CONVERTER_PARTS[property] then
                    description[property] = 0
                    changed = true
                end
            end
        end
        return changed
    end
end

local function isR15(character)
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    return humanoid and humanoid.RigType == Enum.HumanoidRigType.R15
end

local function ensureHumanoidDescription(humanoid)
    if not humanoid then return nil end
    local desc = humanoid:FindFirstChildOfClass("HumanoidDescription")
    if desc then return desc end
    desc = Instance.new("HumanoidDescription")
    desc.Parent = humanoid
    return desc
end

-- Apply emotes through description methods.
local function descriptionFromPreset(preset)
    local desc = Instance.new("HumanoidDescription")
    for key, value in pairs(preset) do
        if key ~= "Emotes" and key ~= "EquippedEmotes" then
            pcall(function() desc[key] = value end)
        end
    end
    if type(preset.Emotes) == "table" and next(preset.Emotes) then
        pcall(function() desc:SetEmotes(preset.Emotes) end)
    end
    if type(preset.EquippedEmotes) == "table" and next(preset.EquippedEmotes) then
        pcall(function() desc:SetEquippedEmotes(preset.EquippedEmotes) end)
    end
    return desc
end

local avatarEmoteBackups = setmetatable({}, {__mode = "k"})
local targetEmoteCache = {}
local function restoreAvatarEmotes()
    for humanoid, original in pairs(avatarEmoteBackups) do
        if humanoid.Parent then
            local desc = humanoid:FindFirstChildOfClass("HumanoidDescription")
            if desc then
                if original.emotes then pcall(function() desc:SetEmotes(original.emotes) end) end
                if original.equipped then pcall(function() desc:SetEquippedEmotes(original.equipped) end) end
                if original.created then desc:Destroy() end
            end
        end
        avatarEmoteBackups[humanoid] = nil
    end
end

local function applyAvatarEmotes(humanoid, preset, sourceDescription, generation)
    local presetEmotes = preset and preset.Emotes
    local presetEquipped = preset and preset.EquippedEmotes
    local hasPresetEmotes = type(presetEmotes) == "table" and next(presetEmotes) ~= nil
    local hasPresetEquipped = type(presetEquipped) == "table" and next(presetEquipped) ~= nil
    local emotes = hasPresetEmotes and presetEmotes or nil
    local equipped = hasPresetEquipped and presetEquipped or nil

    if not emotes or not equipped then
        local targetEmotes, targetEquipped
        if sourceDescription and not preset then
            local okE, resultE = pcall(function() return sourceDescription:GetEmotes() end)
            local okS, resultS = pcall(function() return sourceDescription:GetEquippedEmotes() end)
            targetEmotes, targetEquipped = okE and resultE or nil, okS and resultS or nil
        else
            local cached = targetEmoteCache[DISGUISE_USER_ID]
            if not cached then
                local ok, target = pcall(function()
                    return Players:GetHumanoidDescriptionFromUserIdAsync(DISGUISE_USER_ID)
                end)
                if ok and target then
                    local okE, resultE = pcall(function() return target:GetEmotes() end)
                    local okS, resultS = pcall(function() return target:GetEquippedEmotes() end)
                    target:Destroy()
                    cached = {emotes=okE and resultE or nil, equipped=okS and resultS or nil}
                    targetEmoteCache[DISGUISE_USER_ID] = cached
                else
                    status("warning", "Could not load target emotes:", target)
                end
            end
            if cached then
                targetEmotes, targetEquipped = cached.emotes, cached.equipped
            end
        end
        if not emotes then emotes = targetEmotes end
        if not equipped then equipped = targetEquipped end
    end

    if STATE.AvatarGeneration ~= generation or player.Character ~= humanoid.Parent then return end
    if emotes == nil and equipped == nil then return end
    local existing = humanoid:FindFirstChildOfClass("HumanoidDescription")
    local desc = existing or ensureHumanoidDescription(humanoid)
    if not desc then return end
    if not avatarEmoteBackups[humanoid] then
        local okE, oldEmotes = pcall(function() return desc:GetEmotes() end)
        local okS, oldEquipped = pcall(function() return desc:GetEquippedEmotes() end)
        avatarEmoteBackups[humanoid] = {
            emotes=okE and oldEmotes or nil,
            equipped=okS and oldEquipped or nil,
            created=existing == nil,
        }
    end
    if emotes ~= nil then
        local ok, reason = pcall(function() desc:SetEmotes(emotes) end)
        if not ok then status("warning", "Could not set avatar emotes:", reason) end
    end
    if equipped ~= nil then
        local ok, reason = pcall(function() desc:SetEquippedEmotes(equipped) end)
        if not ok then status("warning", "Could not equip avatar emotes:", reason) end
    end
end

local function stripCharacter(char)
    if not char then return end
    for _, obj in ipairs(char:GetDescendants()) do
        if obj:IsA("Accessory") or obj:IsA("Shirt") or obj:IsA("Pants") or obj:IsA("ShirtGraphic") or obj:IsA("BodyColors") or obj:IsA("CharacterMesh") then
            pcall(function() obj:Destroy() end)
        end
        if obj:IsA("Decal") and (obj.Name:lower() == "face" or obj.Name:lower() == "facegraphic") then
            pcall(function() obj:Destroy() end)
        end
    end
    for _, name in ipairs({"LeftUpperArm","LeftLowerArm","LeftHand","RightUpperArm","RightLowerArm","RightHand","LeftUpperLeg","LeftLowerLeg","LeftFoot","RightUpperLeg","RightLowerLeg","RightFoot","UpperTorso","LowerTorso","Torso","LeftArm","RightArm","LeftLeg","RightLeg"}) do
        local part = char:FindFirstChild(name)
        if part and part:IsA("MeshPart") then pcall(function() part.MeshId = "" part.TextureID = "" end) end
    end
end

-- R15 visual rig
-- Keep original character physics; render the target rig separately.
local stopR15Visual, invalidateAvatarCache, prepareR15Cache, applyAppearanceR15
do
function stopR15Visual()
    local old = STATE.R15Visual
    if old then old.stop() end
end

local R15_SKELETON = {
        {"HumanoidRootPart", "LowerTorso", "Root"},
        {"LowerTorso", "UpperTorso", "Waist"},
        {"UpperTorso", "Head", "Neck"},
        {"UpperTorso", "LeftUpperArm", "LeftShoulder"},
        {"LeftUpperArm", "LeftLowerArm", "LeftElbow"},
        {"LeftLowerArm", "LeftHand", "LeftWrist"},
        {"UpperTorso", "RightUpperArm", "RightShoulder"},
        {"RightUpperArm", "RightLowerArm", "RightElbow"},
        {"RightLowerArm", "RightHand", "RightWrist"},
        {"LowerTorso", "LeftUpperLeg", "LeftHip"},
        {"LeftUpperLeg", "LeftLowerLeg", "LeftKnee"},
        {"LeftLowerLeg", "LeftFoot", "LeftAnkle"},
        {"LowerTorso", "RightUpperLeg", "RightHip"},
        {"RightUpperLeg", "RightLowerLeg", "RightKnee"},
        {"RightLowerLeg", "RightFoot", "RightAnkle"},
    }


local R15_SCALE_PROPERTIES = {
    HeightScale="BodyHeightScale", WidthScale="BodyWidthScale", DepthScale="BodyDepthScale",
    HeadScale="HeadScale", BodyTypeScale="BodyTypeScale", ProportionScale="BodyProportionScale",
}
local function hasScaleOverrides()
    for name, value in pairs(R15_SCALE_OVERRIDES) do
        if R15_SCALE_PROPERTIES[name] and type(value) == "number" then return true end
    end
    return false
end
local function applyScaleOverrides(desc)
    for name, value in pairs(R15_SCALE_OVERRIDES) do
        if R15_SCALE_PROPERTIES[name] and type(value) == "number" then
            pcall(function() desc[name] = value end)
        end
    end
end
local function targetPlayerNow()
    if IN_SERVER_TARGET_PLAYER and IN_SERVER_TARGET_PLAYER.Parent == Players then
        return IN_SERVER_TARGET_PLAYER
    end
    for _, other in ipairs(Players:GetPlayers()) do
        if other ~= player and other.UserId == DISGUISE_USER_ID then return other end
    end
end
local R15_BODY_NAMES = {HumanoidRootPart=true}
for _, edge in ipairs(R15_SKELETON) do R15_BODY_NAMES[edge[2]] = true end

local function validateR15Model(model)
    if typeof(model) ~= "Instance" or not model:IsA("Model") then return false, "not a model" end
    local hum = model:FindFirstChildOfClass("Humanoid")
    if not hum or hum.RigType ~= Enum.HumanoidRigType.R15 then return false, "not R15" end
    for name in pairs(R15_BODY_NAMES) do
        local part = model:FindFirstChild(name)
        if not part or not part:IsA("BasePart") then return false, "missing part " .. name end
    end
    local joints = {}
    for _, obj in ipairs(model:GetDescendants()) do
        if obj:IsA("Motor6D") or obj:IsA("AnimationConstraint") then
            local ok, p0, p1, c0, c1 = pcall(function() return obj.Part0, obj.Part1, obj.C0, obj.C1 end)
            if ok and p0 and p1 and p0.Parent == model and p1.Parent == model
                and typeof(c0) == "CFrame" and typeof(c1) == "CFrame" then
                joints[p0.Name .. ":" .. p1.Name] = true
            end
        end
    end
    for _, edge in ipairs(R15_SKELETON) do
        if not joints[edge[1] .. ":" .. edge[2]] then
            local a = model[edge[1]]:FindFirstChild(edge[3] .. "RigAttachment")
            local b = model[edge[2]]:FindFirstChild(edge[3] .. "RigAttachment")
            if not (a and b and a:IsA("Attachment") and b:IsA("Attachment")) then
                return false, "missing joint frames " .. edge[3]
            end
        end
    end
    return true
end

local function sanitizeR15Model(model)
    for _, child in ipairs(model:GetChildren()) do
        if not ((R15_BODY_NAMES[child.Name] and child:IsA("BasePart"))
            or child:IsA("Humanoid") or child:IsA("Accessory") or child:IsA("BodyColors")
            or child:IsA("Shirt") or child:IsA("Pants") or child:IsA("ShirtGraphic")) then
            child:Destroy()
        end
    end
    local function inside(obj) return obj and obj:IsDescendantOf(model) end
    for _, obj in ipairs(model:GetDescendants()) do
        if obj.Parent then
            if obj:IsA("BaseScript") or obj:IsA("ModuleScript") or obj:IsA("Animator")
                or obj:IsA("Sound") or obj:IsA("GuiBase2d") or obj:IsA("ParticleEmitter")
                or obj:IsA("Trail") or obj:IsA("Beam") or obj:IsA("Fire") or obj:IsA("Smoke")
                or obj:IsA("Sparkles") or obj:IsA("BodyMover") or obj:IsA("Tool")
                or obj:IsA("ForceField") or obj:IsA("ProximityPrompt") or obj:IsA("ClickDetector") then
                obj:Destroy()
            elseif obj:IsA("JointInstance") or obj:IsA("WeldConstraint") then
                if not (inside(obj.Part0) and inside(obj.Part1)) then obj:Destroy() end
            elseif obj:IsA("Constraint") then
                if not (obj:IsA("AnimationConstraint") or obj:IsA("RigidConstraint"))
                    or not (inside(obj.Attachment0) and inside(obj.Attachment1)) then obj:Destroy() end
            elseif obj:IsA("BasePart") or obj:IsA("Decal") or obj:IsA("Texture") then
                pcall(function() obj.LocalTransparencyModifier = 0 end)
            end
        end
    end
    local hum = model:FindFirstChildOfClass("Humanoid")
    if hum then
        -- Keep the generated rig from re-scaling when parented.
        hum.AutomaticScalingEnabled = false
    end
end

local function cloneLiveAppearance(targetCharacter)
    -- Temporarily enable Archivable to clone a live character.
    local previous = targetCharacter.Archivable
    local ok, model = pcall(function()
        targetCharacter.Archivable = true
        return targetCharacter:Clone()
    end)
    pcall(function() targetCharacter.Archivable = previous end)
    if not ok or not model then return nil end
    -- Clone can omit non-Archivable descendants.
    local function appearanceCounts(rig)
        local counts = {}
        for _, obj in ipairs(rig:GetDescendants()) do
            if obj:IsA("Accessory") or obj:IsA("MeshPart") or obj:IsA("SpecialMesh")
                or obj:IsA("WrapLayer") or obj:IsA("WrapTarget") or obj:IsA("SurfaceAppearance") then
                if not obj:FindFirstAncestorOfClass("Tool") then
                    local key = obj.ClassName .. ":" .. obj.Name
                    counts[key] = (counts[key] or 0) + 1
                end
            end
        end
        return counts
    end
    local expected, actual = appearanceCounts(targetCharacter), appearanceCounts(model)
    for key, count in pairs(expected) do
        if (actual[key] or 0) < count then
            model:Destroy()
            return nil
        end
    end
    return model
end

local function liveDescription(humanoid)
    local ok, desc = pcall(function() return humanoid:GetAppliedDescription() end)
    if not ok or not desc then return nil end
    -- Games can change scale NumberValues without ApplyDescription.
    for name, valueName in pairs(R15_SCALE_PROPERTIES) do
        local value = humanoid:FindFirstChild(valueName)
        if value and value:IsA("NumberValue") then
            pcall(function() desc[name] = value.Value end)
        end
    end
    return desc
end

local function acquireR15Model(presetDescription, valid, preserveOriginalScales)
    local function attempt(label, fn)
        if not valid() then return nil end
        local ok, candidate = pcall(fn)
        if not ok or not candidate then
            status("warning", "Ryu Disguise: R15 source unavailable [" .. label .. "]:", candidate)
            return nil
        end
        if not valid() then candidate:Destroy() return nil end
        local checked, accepted, reason = pcall(function()
            sanitizeR15Model(candidate)
            return validateR15Model(candidate)
        end)
        if not checked or not accepted then
            status("warning", "Ryu Disguise: R15 source rejected [" .. label .. "]:", reason or accepted)
            candidate:Destroy()
            return nil
        end
        return candidate, label
    end
    local function fromDescription(desc)
        adaptGirlTorsoDescription(desc, Enum.HumanoidRigType.R15)
        if not preserveOriginalScales then applyScaleOverrides(desc) end
        return Players:CreateHumanoidModelFromDescriptionAsync(desc, Enum.HumanoidRigType.R15)
    end
    if presetDescription then
        return attempt("preset description", function() return fromDescription(presetDescription) end)
    end
    local model, label
    local target = R15_PREFER_LIVE_APPEARANCE and targetPlayerNow() or nil
    if target then
        local deadline = os.clock() + LIVE_TARGET_TIMEOUT
        local live, hum
        while valid() and target.Parent == Players do
            live = target.Character
            hum = live and live:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                local ok, loaded = pcall(function() return target:HasAppearanceLoaded() end)
                local noDefault = false
                pcall(function() noDefault = not target.CanLoadCharacterAppearance end)
                if (not ok or loaded or noDefault or os.clock() >= deadline)
                    and (hum.RigType ~= Enum.HumanoidRigType.R15 or validateR15Model(live)) then break end
            end
            if os.clock() >= deadline then break end
            game:GetService("RunService").Heartbeat:Wait()
        end
        if valid() and target.Parent == Players and live and hum and hum.Health > 0 and target.Character == live then
            -- Rebuild from the converted description.
            if R6_Converter_Girl then
                local targetDesc = liveDescription(hum)
                if targetDesc then
                    model, label = attempt("live R6 converter", function()
                        return fromDescription(targetDesc)
                    end)
                    targetDesc:Destroy()
                    if model then return model, label end
                end
            end
            if not R6_Converter_Girl and not hasScaleOverrides()
                and hum.RigType == Enum.HumanoidRigType.R15 and validateR15Model(live) then
                model, label = attempt("live replicated rig", function() return cloneLiveAppearance(live) end)
                if model then return model, label end
            end
            model, label = attempt("live applied description + scales", function()
                local desc = liveDescription(hum)
                if not desc then return nil end
                local ok, result = pcall(fromDescription, desc)
                desc:Destroy()
                if not ok then error(result) end
                return result
            end)
            if model then return model, label end
        end
    end
    if R6_Converter_Girl then
        -- Generate the converted model from its description.
        local okDesc, targetDesc = pcall(function()
            return Players:GetHumanoidDescriptionFromUserIdAsync(DISGUISE_USER_ID)
        end)
        if okDesc and targetDesc then
            model, label = attempt("public R6 converter", function()
                return fromDescription(targetDesc)
            end)
            targetDesc:Destroy()
            if model then return model, label end
        end
    end
    if not R6_Converter_Girl and not hasScaleOverrides() then
        model, label = attempt("public avatar model", function()
            return Players:CreateHumanoidModelFromUserIdAsync(DISGUISE_USER_ID)
        end)
        if model then return model, label end
    end
    return attempt("public description forced to R15", function()
        local desc = Players:GetHumanoidDescriptionFromUserIdAsync(DISGUISE_USER_ID)
        local ok, result = pcall(fromDescription, desc)
        desc:Destroy()
        if not ok then error(result) end
        return result
    end)
end

local avatarCache = {epoch=0, running=false, closed=false}
function invalidateAvatarCache(close)
    avatarCache.epoch += 1
    avatarCache.running = false
    avatarCache.closed = close == true
    if avatarCache.model then avatarCache.model:Destroy() end
    avatarCache.model = nil
    avatarCache.label = nil
    avatarCache.targetCharacter = nil
    avatarCache.expires = nil
    avatarCache.failedAt = nil
end
local function newPresetDescription()
    if not USE_PRESET then return nil end
    local preset = getSelectedPreset()
    if not preset then return nil end
    local desc = descriptionFromPreset(preset)
    adaptGirlTorsoDescription(desc, Enum.HumanoidRigType.R15)
    return desc
end
local function cacheTargetCharacter()
    if USE_PRESET or not R15_PREFER_LIVE_APPEARANCE then return nil end
    local target = targetPlayerNow()
    return target and target.Character or nil
end
function prepareR15Cache()
    if not CACHE_TARGET_AVATAR or avatarCache.closed then return end
    local targetCharacter = cacheTargetCharacter()
    if avatarCache.model and (avatarCache.targetCharacter ~= targetCharacter or os.clock() >= avatarCache.expires) then
        invalidateAvatarCache(false)
    end
    if avatarCache.running or avatarCache.model then return end
    if avatarCache.failedAt and os.clock() - avatarCache.failedAt < 3 then return end
    avatarCache.running = true
    local epoch = avatarCache.epoch
    local function valid() return not avatarCache.closed and avatarCache.epoch == epoch end
    task.spawn(function()
        local desc = newPresetDescription()
        local ok, model, label = pcall(acquireR15Model, desc, valid)
        if desc then desc:Destroy() end
        if not valid() then
            if ok and model then model:Destroy() end
            return
        end
        avatarCache.running = false
        if ok and model then
            model.Archivable = true
            avatarCache.model = model
            avatarCache.label = label
            avatarCache.targetCharacter = targetCharacter
            avatarCache.expires = os.clock() + AVATAR_CACHE_SECONDS
        else
            avatarCache.failedAt = os.clock()
        end
    end)
end
local function getPreparedR15Model(description, valid)
    if not CACHE_TARGET_AVATAR then return acquireR15Model(description, valid) end
    prepareR15Cache()
    local deadline = os.clock() + AVATAR_PREPARE_TIMEOUT
    local warned = false
    while valid() and avatarCache.running do
        if not warned and os.clock() >= deadline then
            warned = true
            status("info", "Avatar request still pending; original character remains visible")
        end
        game:GetService("RunService").Heartbeat:Wait()
    end
    if not valid() then return nil end
    if avatarCache.model then
        local ok, clone = pcall(function() return avatarCache.model:Clone() end)
        if ok and clone then
            local checked, accepted = pcall(validateR15Model, clone)
            if checked and accepted then return clone, avatarCache.label .. " (cached template)" end
            clone:Destroy()
        end
        invalidateAvatarCache(false)
    end
    if avatarCache.failedAt then return nil end
    return acquireR15Model(description, valid)
end

local function preloadR15Model(model, valid)
    return valid() -- No explicit preloading; use native asset streaming.
end

function applyAppearanceR15(character, description, isDisguise, generation, useOwnDescription)
    if not isDisguise then stopR15Visual() return true end
    local run = game:GetService("RunService")
    local sourceHum = character:FindFirstChildOfClass("Humanoid")
    local sourceRoot = character:FindFirstChild("HumanoidRootPart")
    if not sourceHum or not sourceRoot then return false end
    local function valid()
        return player.Character == character and character.Parent ~= nil
            and STATE.AvatarGeneration == generation and sourceHum.Health > 0
    end
    if not valid() then return false end

    -- Use the original avatar in modes 2/4.
    local model, sourceLabel
    if useOwnDescription then
        model, sourceLabel = acquireR15Model(description, valid, true)
    else
        model, sourceLabel = getPreparedR15Model(description, valid)
    end
    if not model then
        if valid() then status("warning", "Ryu Disguise: all R15 appearance sources failed") end
        return false
    end
    if not preloadR15Model(model, valid) then model:Destroy() return false end
    status("info", "Ryu Disguise: R15 appearance source:", sourceLabel)
    local visualHum = model:FindFirstChildOfClass("Humanoid")
    local visualRoot = model:FindFirstChild("HumanoidRootPart")
    if not visualHum or not visualRoot then model:Destroy() return false end

    local function jointMap(rig)
        local map = {}
        for _, obj in ipairs(rig:GetDescendants()) do
            if obj:IsA("Motor6D") or obj:IsA("AnimationConstraint") then
                local success, p0, p1 = pcall(function() return obj.Part0, obj.Part1 end)
                if success and p0 and p1 then
                    map[p0.Name .. ":" .. p1.Name] = obj
                end
            end
        end
        return map
    end
    local function frames(map, p0, p1, jointName)
        local j = map[p0.Name .. ":" .. p1.Name]
        if j then
            local success, c0, c1 = pcall(function() return j.C0, j.C1 end)
            if success and typeof(c0) == "CFrame" and typeof(c1) == "CFrame" then
                return c0, c1, j
            end
        end
        local key = jointName .. "RigAttachment"
        local a0, a1 = p0:FindFirstChild(key), p1:FindFirstChild(key)
        if a0 and a1 and a0:IsA("Attachment") and a1:IsA("Attachment") then
            return a0.CFrame, a1.CFrame, nil
        end
        return nil
    end
    local sourceJoints, visualJoints = jointMap(character), jointMap(model)
    local pairsByJoint, body = {}, {[visualRoot] = true}
    for _, edge in ipairs(R15_SKELETON) do
        local sp0, sp1 = character:FindFirstChild(edge[1]), character:FindFirstChild(edge[2])
        local vp0, vp1 = model:FindFirstChild(edge[1]), model:FindFirstChild(edge[2])
        if not (sp0 and sp1 and vp0 and vp1 and sp0:IsA("BasePart") and sp1:IsA("BasePart")
                and vp0:IsA("BasePart") and vp1:IsA("BasePart")) then
            model:Destroy()
            status("warning", "Ryu Disguise: incomplete R15 skeleton at", edge[2])
            return false
        end
        local sc0, sc1, sj = frames(sourceJoints, sp0, sp1, edge[3])
        local vc0, vc1 = frames(visualJoints, vp0, vp1, edge[3])
        if not (sc0 and sc1 and vc0 and vc1) then
            model:Destroy()
            status("warning", "Ryu Disguise: missing R15 joint frames at", edge[3])
            return false
        end
        body[vp1] = true
        pairsByJoint[#pairsByJoint + 1] = {
            sp0=sp0, sp1=sp1, vp0=vp0, vp1=vp1,
            sc0=sc0, sc1=sc1, sj=sj, vc0=vc0, vc1=vc1,
            jointName=edge[3],
        }
    end

    -- Hide only visuals, not physics or gameplay components.
    local hidden = {}
    local visible = {}
    local originalBody = {[sourceRoot] = true}
    for _, j in ipairs(pairsByJoint) do originalBody[j.sp1] = true end
    local function isAvatarSurface(obj)
        if obj:FindFirstAncestorOfClass("Tool") then return false end
        if originalBody[obj] then return true end
        if obj:FindFirstAncestorOfClass("Accessory") then return true end
        if obj:IsA("Decal") or obj:IsA("Texture") then
            return originalBody[obj.Parent] == true
        end
        return false
    end
    local function hideOriginal(obj)
        if not isAvatarSurface(obj) then return end
        if not (obj:IsA("BasePart") or obj:IsA("Decal") or obj:IsA("Texture")) then return end
        if hidden[obj] == nil then
            local success, value = pcall(function() return obj.LocalTransparencyModifier end)
            if not success then return end
            hidden[obj] = value
        end
        pcall(function() obj.LocalTransparencyModifier = 1 end)
    end

    model.Name = "RyuR15Visual"
    model:SetAttribute("RyuLocalVisual", true)
    -- Disable proxy humanoid simulation before parenting.
    visualHum.EvaluateStateMachine = false
    visualHum.AutoRotate = false
    local proxyParts = {}
    local function enforceProxyPart(part)
        if not part:IsDescendantOf(model) then return end
        if part.CanCollide then part.CanCollide = false end
        if part.CanTouch then part.CanTouch = false end
        if part.CanQuery then part.CanQuery = false end
        if not part.Massless then part.Massless = true end
        if body[part] and not part.Anchored then part.Anchored = true end
    end
    local function enforceProxyPhysics()
        if visualHum.Parent and visualHum.EvaluateStateMachine then
            visualHum.EvaluateStateMachine = false
        end
        for part in pairs(proxyParts) do
            if part:IsDescendantOf(model) then
                enforceProxyPart(part)
            else
                proxyParts[part] = nil
            end
        end
    end
    -- Keep accessory welds; discard duplicate body joints.
    for _, obj in ipairs(model:GetDescendants()) do
        local p0, p1
        if obj:IsA("JointInstance") or obj:IsA("WeldConstraint") then
            p0, p1 = obj.Part0, obj.Part1
        elseif obj:IsA("AnimationConstraint") or obj:IsA("RigidConstraint") then
            local a0, a1 = obj.Attachment0, obj.Attachment1
            p0, p1 = a0 and a0.Parent, a1 and a1.Parent
        end
        if p0 and p1 and body[p0] and body[p1] then obj:Destroy() end
    end
    for _, obj in ipairs(model:GetDescendants()) do
        if obj:IsA("BaseScript") or obj:IsA("Animator") then
            obj:Destroy()
        elseif obj:IsA("BasePart") then
            proxyParts[obj] = true
            enforceProxyPart(obj)
            obj.Anchored = body[obj] == true
            visible[#visible + 1] = obj
        elseif obj:IsA("Decal") or obj:IsA("Texture") then
            visible[#visible + 1] = obj
        end
    end
    visualHum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    visualHum.AutoRotate = false
    pcall(function() visualHum.EvaluateStateMachine = false end)
    visualHum.BreakJointsOnDeath = false
    visualRoot.Transparency = 1
    local visualHead = model:FindFirstChild("Head")
    if FACELESS and not useOwnDescription and visualHead then
        for _, obj in ipairs(visualHead:GetChildren()) do
            if obj:IsA("Decal") and (obj.Name:lower() == "face" or obj.Name:lower() == "facegraphic") then
                obj.Transparency = 1
            end
        end
        if HEADLESS then visualHead.Transparency = 1 end
    end

    stopR15Visual()
    local session = {model=model, character=character, generation=generation, appearanceSource=sourceLabel}
    local connections = {}
    local bindName = "RyuR15Visual_" .. tostring(generation)
    local stopped = false
    function session.stop()
        if stopped then return end
        stopped = true
        pcall(function() run:UnbindFromRenderStep(bindName) end)
        for _, conn in ipairs(connections) do pcall(function() conn:Disconnect() end) end
        for obj, value in pairs(hidden) do
            pcall(function() obj.LocalTransparencyModifier = value end)
        end
        table.clear(hidden)
        model:Destroy()
        if STATE.R15Visual == session then STATE.R15Visual = nil end
    end
    STATE.R15Visual = session

    local function pose()
        if not valid() or not model.Parent or not sourceRoot.Parent then session.stop() return end
        local heightOffset = 0
        if R15_ALIGN_FEET and not sourceHum.Sit then
            heightOffset = visualHum.HipHeight + visualRoot.Size.Y * 0.5
                - sourceHum.HipHeight - sourceRoot.Size.Y * 0.5
        end
        visualRoot.CFrame = sourceRoot.CFrame + Vector3.new(0, heightOffset, 0)
        for _, j in ipairs(pairsByJoint) do
            -- Copy evaluated poses so custom animations work too.
            local sc0, sc1 = j.sc0, j.sc1
            if j.sj and j.sj.Parent then
                local success, a, b = pcall(function() return j.sj.C0, j.sj.C1 end)
                if success then sc0, sc1 = a, b end
            else
                local a, b = frames(sourceJoints, j.sp0, j.sp1, j.jointName)
                if a and b then sc0, sc1 = a, b end
            end
            local delta = sc0:Inverse() * j.sp0.CFrame:ToObjectSpace(j.sp1.CFrame) * sc1
            -- Preserve target limb translations; transfer rotation only.
            j.vp1.CFrame = j.vp0.CFrame * j.vc0 * delta.Rotation * j.vc1:Inverse()
        end
        for obj in pairs(hidden) do
            if obj.Parent then
                if obj.LocalTransparencyModifier ~= 1 then obj.LocalTransparencyModifier = 1 end
            else hidden[obj] = nil end
        end
        local fade = 0
        local camera = workspace.CurrentCamera
        local sourceHead = character:FindFirstChild("Head")
        if R15_FIRST_PERSON_FADE and camera and sourceHead
            and (camera.CameraSubject == sourceHum or camera.CameraSubject == sourceHead) then
            local distance = (camera.CFrame.Position - sourceHead.Position).Magnitude
            fade = math.clamp((1.5 - distance) / 0.8, 0, 1)
        end
        for _, obj in ipairs(visible) do
            if obj.Parent then pcall(function()
                if obj.LocalTransparencyModifier ~= fade then obj.LocalTransparencyModifier = fade end
            end) end
        end
    end
    local success, err = pcall(function()
        -- Roblox may restore torso collisions after parenting.
        connections[#connections + 1] = model.DescendantAdded:Connect(function(obj)
            if stopped or not obj:IsA("BasePart") then return end
            proxyParts[obj] = true
            enforceProxyPart(obj)
        end)
        model.Parent = workspace
        enforceProxyPhysics()
        connections[#connections + 1] = run.PreSimulation:Connect(function()
            if stopped then return end
            if not valid() or not model.Parent then session.stop() return end
            local ok, reason = pcall(enforceProxyPhysics)
            if not ok then
                status("warning", "Ryu Disguise: visual collision guard stopped:", reason)
                session.stop()
            end
        end)
        pose() -- complete initial pose before hiding the original
        if stopped then return end
        for _, obj in ipairs(character:GetDescendants()) do hideOriginal(obj) end
        connections[#connections + 1] = character.DescendantAdded:Connect(function(obj)
            if not stopped then hideOriginal(obj) end
        end)
        connections[#connections + 1] = sourceHum.Died:Connect(session.stop)
        connections[#connections + 1] = character.AncestryChanged:Connect(function(_, parent)
            if not parent then session.stop() end
        end)
        run:BindToRenderStep(bindName, Enum.RenderPriority.Character.Value + 1, function()
            local worked, reason = pcall(pose)
            if not worked then
                status("warning", "Ryu Disguise: R15 pose stopped:", reason)
                session.stop()
            end
        end)
    end)
    if not success then
        session.stop()
        status("warning", "Ryu Disguise: R15 setup failed:", err)
        return false
    end
    return not stopped
end

end

-- ========== R6 APPEARANCE ==========
local matchingCharacterMesh, applyAppearanceR6
do
local function isLayeredClothingAccessory(acc)
    if not acc:IsA("Accessory") then return false end
    local at = acc.AccessoryType
    return at == Enum.AccessoryType.Shirt or at == Enum.AccessoryType.Pants or at == Enum.AccessoryType.Jacket
        or at == Enum.AccessoryType.Sweater or at == Enum.AccessoryType.DressSkirt or at == Enum.AccessoryType.TShirt
end

local function hasWrapLayer(part)
    for _, child in part:GetChildren() do if child:IsA("WrapLayer") then return true end end
    return false
end

local function copyAttributes(source, target)
    if not (source and target and source:IsA("BasePart") and target:IsA("BasePart")) then return end
    for _, prop in ipairs({"Material","Transparency","Reflectance","Color","Anchored","CanCollide","Size","Shape","CastShadow","CollisionGroup","Massless"}) do
        pcall(function() target[prop] = source[prop] end)
    end
    for _, child in source:GetChildren() do
        if not child:IsA("Attachment") then
            local existing = target:FindFirstChild(child.Name)
            if existing and (child:IsA("Decal") or child:IsA("Texture")) then
                pcall(function() existing.Face = child.Face existing.Transparency = child.Transparency existing.Color3 = child.Color3 end)
            elseif not existing then
                if not (child:IsA("WrapLayer") or child.ClassName == "BaseWrap") then
                    pcall(function() child:Clone().Parent = target end)
                end
            end
        end
    end
end

local function getReplaceableCategories(model)
    local cats = {Accessory=false, CharacterMesh=false, BodyColors=false, Shirt=false, Pants=false, ShirtGraphic=false, ShirtLayeredClothing=false, PantsLayeredClothing=false, LayeredClothingAccessory=false, MeshPartHair=false, FaceDecal=false, FaceAccessory=false, FaceControls=false, MeshPartFace=false}
    for _, child in model:GetChildren() do
        if child:IsA("Accessory") then
            cats.Accessory = true
            if isLayeredClothingAccessory(child) then cats.LayeredClothingAccessory = true end
            if child.AccessoryType == Enum.AccessoryType.Face then cats.FaceAccessory = true end
        elseif child:IsA("CharacterMesh") then cats.CharacterMesh = true
        elseif child:IsA("BodyColors") then cats.BodyColors = true
        elseif child:IsA("Shirt") then cats.Shirt = true
        elseif child:IsA("Pants") then cats.Pants = true
        elseif child:IsA("ShirtGraphic") then cats.ShirtGraphic = true
        elseif child:IsA("ShirtLayeredClothing") then cats.ShirtLayeredClothing = true
        elseif child:IsA("PantsLayeredClothing") then cats.PantsLayeredClothing = true
        elseif child:IsA("MeshPart") then
            if child.Name == "Hair" or child.Name:lower():find("hair") then cats.MeshPartHair = true end
            if child.Name:lower():find("face") or hasWrapLayer(child) then cats.MeshPartFace = true end
        elseif child:IsA("FaceControls") then cats.FaceControls = true
        elseif child:IsA("Decal") and child.Name:lower() == "face" then cats.FaceDecal = true end
    end
    local head = model:FindFirstChild("Head")
    if head then
        for _, hc in head:GetChildren() do
            if hc:IsA("Decal") and hc.Name:lower() == "face" then cats.FaceDecal = true
            elseif hc:IsA("FaceControls") then cats.FaceControls = true
            elseif hc:IsA("MeshPart") and (hc.Name:lower():find("face") or hasWrapLayer(hc)) then cats.MeshPartFace = true
            elseif hc:IsA("Accessory") and isLayeredClothingAccessory(hc) then cats.LayeredClothingAccessory = true end
        end
    end
    return cats
end

local function clearHeadTexture(character)
    local head = character:FindFirstChild("Head")
    if not head then return end
    if head:IsA("MeshPart") then pcall(function() head.TextureID = "" end) end
    local mesh = head:FindFirstChildOfClass("SpecialMesh")
    if mesh then pcall(function() mesh.TextureId = "" end) end
    for _, child in head:GetChildren() do
        if child:IsA("Decal") and (child.Name:lower() == "face" or child.Name:lower() == "facegraphic") then child:Destroy() end
    end
end

local function removeAllAccessoriesAndClothing(character)
    local toRemove = {}
    for _, child in character:GetChildren() do
        if child:IsA("Accessory") or child:IsA("Shirt") or child:IsA("Pants") or child:IsA("ShirtGraphic") or child:IsA("ShirtLayeredClothing") or child:IsA("PantsLayeredClothing") or child:IsA("BodyColors") then
            table.insert(toRemove, child)
        end
    end
    local head = character:FindFirstChild("Head")
    if head then
        for _, child in head:GetChildren() do if child:IsA("Accessory") then table.insert(toRemove, child) end end
    end
    for _, obj in toRemove do if obj and obj.Parent then obj:Destroy() end end
    clearHeadTexture(character)
end

function matchingCharacterMesh(character, bodyPart, except)
    for _, obj in ipairs(character:GetChildren()) do
        if obj ~= except and obj:IsA("CharacterMesh") and obj.BodyPart == bodyPart then
            if obj:GetAttribute("Disguise") == true then return obj end
        end
    end
    return nil
end

local function sameCharacterMesh(a, b)
    return a.MeshId == b.MeshId
        and a.BaseTextureId == b.BaseTextureId
        and a.OverlayTextureId == b.OverlayTextureId
end

local function copyCharacterMeshes(source, target, isDisguise)
    local originalByPart = {}
    for _, mesh in ipairs(target:GetChildren()) do
        if mesh:IsA("CharacterMesh") then
            local key = mesh.BodyPart
            originalByPart[key] = originalByPart[key] or {}
            table.insert(originalByPart[key], mesh)
        end
    end

    local replacements = {}
    for _, mesh in ipairs(source:GetChildren()) do
        if mesh:IsA("CharacterMesh") and mesh.MeshId ~= "" then
            local key = mesh.BodyPart
            local existing = originalByPart[key]
            local different = not existing
            if existing then
                different = true
                for _, old in ipairs(existing) do
                    if sameCharacterMesh(old, mesh) then different = false break end
                end
            end
            if different then replacements[key] = mesh end
        end
    end

    for part, sourceMesh in pairs(replacements) do
        local ok, replacement = pcall(function() return sourceMesh:Clone() end)
        if ok and replacement then
            if isDisguise then replacement:SetAttribute("Disguise", true) end
            -- Clone first: keep the original package mesh if copying fails.
            local added = pcall(function() replacement.Parent = target end)
            if added then
                for _, old in ipairs(originalByPart[part] or {}) do
                    if old.Parent == target then old:Destroy() end
                end
            else
                replacement:Destroy()
            end
        end
    end
end

local function sameSpecialMesh(a, b)
    return a.MeshType == b.MeshType and a.MeshId == b.MeshId
        and a.TextureId == b.TextureId and a.Scale == b.Scale
        and a.Offset == b.Offset
end

local function copyAllBodyMeshes(source, target)
    local names = {"Head", "Torso", "LeftArm", "RightArm", "LeftLeg", "RightLeg"}
    for _, name in ipairs(names) do
        local src, dest = source:FindFirstChild(name), target:FindFirstChild(name)
        if src and dest and src:IsA("BasePart") and dest:IsA("BasePart") then
            if src:IsA("MeshPart") and dest:IsA("MeshPart") then
                if src.MeshId ~= "" and (src.MeshId ~= dest.MeshId or src.TextureID ~= dest.TextureID) then
                    -- MeshId is read-only at runtime; ApplyMesh can fail on some rigs.
                    pcall(function() dest:ApplyMesh(src) end)
                end
            elseif src:IsA("Part") and dest:IsA("Part") then
                local incoming = src:FindFirstChildOfClass("SpecialMesh")
                local existing = dest:FindFirstChildOfClass("SpecialMesh")
                if incoming and not (incoming.MeshType == Enum.MeshType.FileMesh and incoming.MeshId == "")
                    and (not existing or not sameSpecialMesh(incoming, existing)) then
                    local ok, newMesh = pcall(function() return incoming:Clone() end)
                    if ok and newMesh then
                        local added = pcall(function() newMesh.Parent = dest end)
                        if added then
                            if existing then existing:Destroy() end
                        else
                            newMesh:Destroy()
                        end
                    end
                end
            end
        end
    end
end

local function applyFaceTransparency(character)
    if not FACELESS then return end
    local head = character:FindFirstChild("Head")
    if head then
        for _, child in head:GetChildren() do
            if child:IsA("Decal") and (child.Name:lower() == "face" or child.Name:lower() == "facegraphic") then child.Transparency = 1 end
        end
        if head:IsA("MeshPart") and HEADLESS then pcall(function() head.Transparency = 1 end)
        else pcall(function() head.Transparency = 0 end) end
    end
end

local function replaceAnimations(source, character)
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if not humanoid then return false end
    local srcAnim = source:FindFirstChildOfClass("Animator")
    local srcCtrl = source:FindFirstChildOfClass("AnimationController")
    if not (srcAnim or srcCtrl) then return false end
    local curAnim = character:FindFirstChildOfClass("Animator")
    local curCtrl = character:FindFirstChildOfClass("AnimationController")
    if curAnim then curAnim:Destroy() end
    if curCtrl then curCtrl:Destroy() end
    if srcCtrl then srcCtrl:Clone().Parent = character if srcAnim then srcAnim:Clone().Parent = character end return true end
    return false
end

local function copyBodyAttributes(source, target)
    local parts = {"Head","Torso","LeftArm","RightArm","LeftLeg","RightLeg","UpperTorso","LowerTorso","LeftUpperArm","LeftLowerArm","LeftHand","RightUpperArm","RightLowerArm","RightHand","LeftUpperLeg","LeftLowerLeg","LeftFoot","RightUpperLeg","RightLowerLeg","RightFoot"}
    for _, name in ipairs(parts) do
        local src = source:FindFirstChild(name)
        local tgt = target:FindFirstChild(name)
        if src and tgt then copyAttributes(src, tgt) end
    end
end

local function setNetworkOwnership(character)
    for _, acc in character:GetChildren() do
        if acc:IsA("Accessory") then
            local handle = acc:FindFirstChild("Handle")
        end
    end
end

local function reWeldAccessory(acc, character)
    for _, weld in acc:GetDescendants() do
        if weld:IsA("Weld") and weld.Part1 then
            local target = character:FindFirstChild(weld.Part1.Name)
            if target then weld.Part1 = target end
        end
    end
    local handle = acc:FindFirstChild("Handle")
    if handle and handle:IsA("BasePart") then handle.Massless = true end
end

local function copyAnimate(source, character)
    local srcAnim = source:FindFirstChild("Animate")
    local tgtAnim = character:FindFirstChild("Animate")
    if srcAnim and tgtAnim then
        for _, child in srcAnim:GetChildren() do
            if child:IsA("StringValue") or child:IsA("Animation") then
                local existing = tgtAnim:FindFirstChild(child.Name)
                if existing then existing:Destroy() end
                child:Clone().Parent = tgtAnim
            end
        end
    end
end

local function r6AppearanceReady(source, description)
    if not source or not source:IsA("Model") then return false end
    local humanoid = source:FindFirstChildOfClass("Humanoid")
    if not humanoid then return false end
    for property, class in pairs({Shirt="Shirt", Pants="Pants", GraphicTShirt="ShirtGraphic"}) do
        local id = tonumber(description[property]) or 0
        if id > 0 and not source:FindFirstChildOfClass(class) then return false end
    end
    local expectedAccessory = false
    for _, property in ipairs({"HairAccessory", "HatAccessory", "FaceAccessory",
        "NeckAccessory", "ShouldersAccessory", "FrontAccessory",
        "BackAccessory", "WaistAccessory"}) do
        if tostring(description[property] or ""):match("[1-9]") then
            expectedAccessory = true
            break
        end
    end
    if expectedAccessory then
        local found = false
        for _, child in ipairs(source:GetChildren()) do
            if child:IsA("Accessory") then found = true break end
        end
        if not found then return false end
    end
    return true
end

local function prepareR6Appearance(character, description, isDisguise)
    -- A generated model cannot carry over the current player's hair or clothing.
    local ok, model = pcall(function()
        return Players:CreateHumanoidModelFromDescriptionAsync(description, Enum.HumanoidRigType.R6)
    end)
    if ok and r6AppearanceReady(model, description) then return model end
    if ok and model then model:Destroy() end

    -- Fallback for clients where creating a model directly is unavailable.
    local archived = character.Archivable
    local cloned, temp = pcall(function()
        character.Archivable = true
        return character:Clone()
    end)
    character.Archivable = archived
    if not cloned or not temp then return nil end
    temp.Name = isDisguise and "TempDisguise" or "TempRevert"
    removeAllAccessoriesAndClothing(temp)
    for _, obj in ipairs(temp:GetDescendants()) do
        if obj:IsA("BaseScript") then
            obj.Disabled = true
        elseif obj:IsA("CharacterMesh") then
            obj:Destroy()
        end
    end
    for _, partName in ipairs({"Torso", "LeftArm", "RightArm", "LeftLeg", "RightLeg"}) do
        local part = temp:FindFirstChild(partName)
        if part and part:IsA("Part") then
            local existing = part:FindFirstChildOfClass("SpecialMesh")
            if existing then existing:Destroy() end
        end
    end
    temp.Parent = workspace
    local applied, err = pcall(function()
        local hum = temp:FindFirstChildOfClass("Humanoid")
        if not hum then error("temporary R6 humanoid missing") end
        hum:ApplyDescriptionResetAsync(description)
    end)
    if not applied then
        applied, err = pcall(function()
            local hum = temp:FindFirstChildOfClass("Humanoid")
            if not hum then error("temporary R6 humanoid missing") end
            hum:ApplyDescription(description)
        end)
    end
    if not applied or not r6AppearanceReady(temp, description) then
        status("warning", "R6 replacement appearance unavailable:", err or "missing target assets")
        temp:Destroy()
        return nil
    end
    return temp
end

function applyAppearanceR6(character, description, isDisguise)
    if not character or not description then return false end
    local humanoid = character:WaitForChild("Humanoid", 5)
    local head = character:WaitForChild("Head", 5)
    if not humanoid or not head then return false end
    local source = prepareR6Appearance(character, description, isDisguise)
    if not source then return false end

    -- Clone all cosmetics before touching the live avatar.
    local cosmetics = {}
    local safe, reason = pcall(function()
        for _, child in ipairs(source:GetChildren()) do
            if child:IsA("Accessory") or child:IsA("BodyColors")
                or child:IsA("Shirt") or child:IsA("Pants") or child:IsA("ShirtGraphic")
                or child:IsA("ShirtLayeredClothing") or child:IsA("PantsLayeredClothing") then
                local clone = child:Clone()
                if isDisguise then clone:SetAttribute("Disguise", true) end
                cosmetics[#cosmetics + 1] = clone
            end
        end
    end)
    if not safe then
        for _, clone in ipairs(cosmetics) do clone:Destroy() end
        source:Destroy()
        status("warning", "R6 appearance staging failed:", reason)
        return false
    end

    local rootPart = character:FindFirstChild("HumanoidRootPart")
    local originalCFrame = rootPart and rootPart.CFrame
    removeAllAccessoriesAndClothing(character)
    if R6_Converter_Girl and isGirlConverterTorso(tonumber(description.Torso)) then
        -- Clear meshes only on converted default limbs.
        local defaultParts = {
            [Enum.BodyPart.LeftArm] = {"LeftArm", "Left Arm"},
            [Enum.BodyPart.RightArm] = {"RightArm", "Right Arm"},
            [Enum.BodyPart.LeftLeg] = {"LeftLeg", "Left Leg"},
            [Enum.BodyPart.RightLeg] = {"RightLeg", "Right Leg"},
        }
        for _, child in ipairs(character:GetChildren()) do
            if child:IsA("CharacterMesh") then
                local names = defaultParts[child.BodyPart]
                if names and tonumber(description[names[1]]) == 0 then child:Destroy() end
            end
        end
        for _, names in pairs(defaultParts) do
            if tonumber(description[names[1]]) == 0 then
                local part = character:FindFirstChild(names[2]) or character:FindFirstChild(names[1])
                if part and part:IsA("Part") then
                    local oldMesh = part:FindFirstChildOfClass("SpecialMesh")
                    if oldMesh then oldMesh:Destroy() end
                end
            end
        end
    end
    copyBodyAttributes(source, character)
    copyAllBodyMeshes(source, character)
    copyCharacterMeshes(source, character, isDisguise)
    replaceAnimations(source, character)
    copyAnimate(source, character)

    for _, clone in ipairs(cosmetics) do
        if clone:IsA("Accessory") then reWeldAccessory(clone, character) end
        clone.Parent = character
    end
    local incomingFace = source:FindFirstChild("face", true)
    local existingFace = head:FindFirstChild("face")
    if incomingFace and incomingFace:IsA("Decal") then
        local newFace = incomingFace:Clone()
        if existingFace then existingFace:Destroy() end
        newFace.Parent = head
    end
    applyFaceTransparency(character)
    source:Destroy()
    if rootPart and originalCFrame then
        TweenService:Create(rootPart, TweenInfo.new(0.3), {CFrame = originalCFrame}):Play()
    end
    return true
end

end

-- ========== DISPATCHER ==========
local function applyAppearance(character, description, isDisguise, generation)
    if isR15(character) then return applyAppearanceR15(character, description, isDisguise, generation) end
    return applyAppearanceR6(character, description, isDisguise)
end

-- ========== DISGUISE / REVERT WRAPPERS ==========
-- CharacterAppearanceLoaded is server-only; use local readiness checks.
STATE.AvatarGeneration = STATE.AvatarGeneration or 0

local function currentSpawn(character, generation)
    -- CharacterAdded may fire before the model enters Workspace.
    return STATE.AvatarGeneration == generation
       and player.Character == character
end

local function waitForClientAppearance(character, generation)
    local started = os.clock()
    local appearanceStarted
    local warned = false
    while currentSpawn(character, generation) do
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        local head = character:FindFirstChild("Head")
        local root = character:FindFirstChild("HumanoidRootPart")
        local ready = humanoid and head and root and character.Parent
        if ready and humanoid.RigType == Enum.HumanoidRigType.R15 then
            for _, name in ipairs({"LowerTorso", "UpperTorso", "LeftUpperArm", "LeftLowerArm", "LeftHand", "RightUpperArm", "RightLowerArm", "RightHand", "LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "RightUpperLeg", "RightLowerLeg", "RightFoot"}) do
                if not character:FindFirstChild(name) then ready = false break end
            end
        end
        if ready then
            if humanoid.RigType == Enum.HumanoidRigType.R15 then return humanoid end
            appearanceStarted = appearanceStarted or os.clock()
            local ok, loaded = pcall(function() return player:HasAppearanceLoaded() end)
            local skipDefault = false
            pcall(function() skipDefault = player.CanLoadCharacterAppearance == false end)
            if (ok and loaded) or skipDefault then
                return humanoid
            end
            if not ok and not warned then
                warned = true
                status("warning", "Ryu Disguise: HasAppearanceLoaded unavailable; falling back to rig-ready check")
                return humanoid
            end
            if os.clock() - appearanceStarted >= APPEARANCE_READY_TIMEOUT then
                status("warning", "Ryu Disguise: appearance readiness timeout; applying to ready rig with late-asset protection")
                return humanoid
            end
        end
        if not ready and os.clock() - started >= RIG_READY_TIMEOUT then
            status("warning", "Ryu Disguise: character rig readiness timed out")
            return nil
        end
        game:GetService("RunService").Heartbeat:Wait()
    end
    return nil
end

local function protectFromLateOriginalAssets(character, generation)
    if not WATCH_LATE_APPEARANCE then return end
    local function isNativeAppearance(obj)
        return obj:IsA("Accessory") or obj:IsA("Shirt") or obj:IsA("Pants")
            or obj:IsA("ShirtGraphic") or obj:IsA("BodyColors")
            or obj:IsA("CharacterMesh")
    end
    track(character.ChildAdded:Connect(function(child)
        if not currentSpawn(character, generation) then return end
        if not STATE.AppliedAvatar or STATE.AppliedAvatar.character ~= character then return end
        if os.clock() - STATE.AppliedAvatar.appliedAt > LATE_ASSET_WINDOW_SECONDS then return end
        if not isNativeAppearance(child) or child:GetAttribute("Disguise") then return end
        task.defer(function()
            if currentSpawn(character, generation) and child.Parent == character
               and child:GetAttribute("Disguise") ~= true then
                if child:IsA("CharacterMesh")
                    and not matchingCharacterMesh(character, child.BodyPart, child) then return end
                pcall(function() child:Destroy() end)
            end
        end)
    end))
    local head = character:FindFirstChild("Head")
    if head and FACELESS then
        track(head.ChildAdded:Connect(function(child)
            if not currentSpawn(character, generation) then return end
            if child:IsA("Decal") and (child.Name:lower() == "face" or child.Name:lower() == "facegraphic") then
                child.Transparency = 1
            end
        end))
    end
end

local function applyAvatarDisguise(character, generation)
    local humanoid = waitForClientAppearance(character, generation)
    if not humanoid or not currentSpawn(character, generation) then return end
    local preset = USE_PRESET and getSelectedPreset() or nil
    local desc = preset and descriptionFromPreset(preset) or nil
    local r15 = humanoid.RigType == Enum.HumanoidRigType.R15
    if not r15 then
        if not desc then
            local ok, result = pcall(function()
                return Players:GetHumanoidDescriptionFromUserIdAsync(DISGUISE_USER_ID)
            end)
            if not ok or not result then
                status("warning", "Ryu Disguise: cannot fetch appearance from target:", result)
                return
            end
            desc = result
        end
        local hd = ensureHumanoidDescription(humanoid)
        pcall(function() desc.HeightScale = hd.HeightScale end)
    end
    if not currentSpawn(character, generation) then
        if desc then desc:Destroy() end
        return
    end
    -- Convert a copy of the appearance.
    if desc then adaptGirlTorsoDescription(desc, humanoid.RigType) end
    local ok, result = pcall(applyAppearance, character, desc, true, generation)
    if not ok or not result or not currentSpawn(character, generation) then
        if desc then desc:Destroy() end
        if not ok then status("warning", "Ryu Disguise: appearance failed:", result) end
        return
    end
    STATE.AppliedAvatar = {character=character, generation=generation, appliedAt=os.clock()}
    applyAvatarEmotes(humanoid, preset, desc, generation)
    if desc then desc:Destroy() end
    if r15 then return end
    local originalAssetClasses = {
        Accessory=true, Shirt=true, Pants=true, ShirtGraphic=true,
        BodyColors=true,
    }
    for _, child in ipairs(character:GetChildren()) do
        if child:GetAttribute("Disguise") ~= true then
            if originalAssetClasses[child.ClassName] or
                (child:IsA("CharacterMesh") and matchingCharacterMesh(character, child.BodyPart, child)) then
                pcall(function() child:Destroy() end)
            end
        end
    end
    protectFromLateOriginalAssets(character, generation)
end

-- Converter for identity-only and GUI-only modes.
local selfR6TorsoBackup
local function restoreSelfR6Torso()
    local state = selfR6TorsoBackup
    selfR6TorsoBackup = nil
    if not state or not state.character.Parent then return end
    for _, installed in ipairs(state.installed) do
        if installed.Parent then installed:Destroy() end
    end
    for _, original in ipairs(state.originals) do
        if original.parent and original.parent.Parent then
            original.mesh.Parent = original.parent
        else
            original.mesh:Destroy()
        end
    end
end

local function repairSelfR6GirlTorso(character, description, generation)
    if tonumber(description.Torso) ~= GIRL_CONVERTER_PARTS.Torso then return true end
    local generated
    local ok = pcall(function()
        local copy = description:Clone()
        adaptGirlTorsoDescription(copy, Enum.HumanoidRigType.R6)
        local success, result = pcall(function()
            return Players:CreateHumanoidModelFromDescriptionAsync(copy, Enum.HumanoidRigType.R6)
        end)
        copy:Destroy()
        if not success then error(result) end
        generated = result
    end)
    if not ok or not generated then return false end
    if not currentSpawn(character, generation) then
        generated:Destroy()
        return false
    end
    local torso = character:FindFirstChild("Torso")
    local sourceTorso = generated:FindFirstChild("Torso")
    local sampleMeshes = {}
    for _, obj in ipairs(generated:GetChildren()) do
        if obj:IsA("CharacterMesh") and obj.BodyPart == Enum.BodyPart.Torso then
            sampleMeshes[#sampleMeshes+1] = {mesh=obj, parent=character}
        end
    end
    if torso and sourceTorso then
        local sample = sourceTorso:FindFirstChildOfClass("SpecialMesh")
        if sample then sampleMeshes[#sampleMeshes+1] = {mesh=sample, parent=torso} end
    end
    local originals, installed = {}, {}
    if #sampleMeshes > 0 then
        restoreSelfR6Torso()
        for _, obj in ipairs(character:GetChildren()) do
            if obj:IsA("CharacterMesh") and obj.BodyPart == Enum.BodyPart.Torso then
                originals[#originals+1] = {mesh=obj, parent=character}
                obj.Parent = nil
            end
        end
        if torso then
            for _, obj in ipairs(torso:GetChildren()) do
                if obj:IsA("SpecialMesh") then
                    originals[#originals+1] = {mesh=obj, parent=torso}
                    obj.Parent = nil
                end
            end
        end
        for _, sample in ipairs(sampleMeshes) do
            local clone = sample.mesh:Clone()
            clone.Parent = sample.parent
            installed[#installed+1] = clone
        end
        selfR6TorsoBackup = {character=character, originals=originals, installed=installed}
    end
    generated:Destroy()
    return #sampleMeshes > 0
end

local function scheduleOwnBodyConversion(character)
    stopR15Visual()
    restoreSelfR6Torso()
    STATE.AvatarGeneration += 1
    local generation = STATE.AvatarGeneration
    task.spawn(function()
        local humanoid = waitForClientAppearance(character, generation)
        if not humanoid or not currentSpawn(character, generation) then return end
        -- Read the original avatar description.
        local loaded = false
        local expires = os.clock() + LIVE_TARGET_TIMEOUT
        repeat
            local ok, ready = pcall(function() return player:HasAppearanceLoaded() end)
            loaded = ok and ready == true
            if loaded or os.clock() >= expires then break end
            game:GetService("RunService").Heartbeat:Wait()
        until not currentSpawn(character, generation)
        if not currentSpawn(character, generation) then return end
        local description = loaded and liveDescription(humanoid) or nil
        if not description and ORIG.Desc then description = ORIG.Desc:Clone() end
        if not description then description = liveDescription(humanoid) end
        if not description then return end
        local r15 = humanoid.RigType == Enum.HumanoidRigType.R15
        local probe = description:Clone()
        local needsConversion = adaptGirlTorsoDescription(probe, humanoid.RigType)
        probe:Destroy()
        if needsConversion and currentSpawn(character, generation) then
            if r15 then
                local ok, result = pcall(applyAppearanceR15, character, description, true, generation, true)
                if not ok or not result then
                    status("warning", "Real-avatar R15 conversion unavailable:", result)
                end
            else
                local ok, result = pcall(repairSelfR6GirlTorso, character, description, generation)
                if not ok or not result then
                    status("warning", "Real-avatar R6 Girl torso unavailable:", result)
                end
            end
        end
        description:Destroy()
    end)
end

local function scheduleAvatarDisguise(character)
    stopR15Visual()
    STATE.AvatarGeneration += 1
    local generation = STATE.AvatarGeneration
    STATE.AppliedAvatar = nil
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if not humanoid or humanoid.RigType == Enum.HumanoidRigType.R15 then prepareR15Cache() end
    task.spawn(function()
        local ok, err = pcall(applyAvatarDisguise, character, generation)
        if not ok then status("warning", "Ryu Disguise: avatar task failed:", err) end
    end)
end

local function revertAvatar()
    restoreSelfR6Torso()
    STATE.AvatarGeneration += 1
    STATE.AppliedAvatar = nil
    stopR15Visual()
    local character = player.Character
    if not character or isR15(character) then return end
    local originalDesc = ORIG.Desc
    if not originalDesc then status("warning", "No original description stored") return end
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        local hd = ensureHumanoidDescription(humanoid)
        pcall(function() originalDesc.HeightScale = hd.HeightScale end)
    end
    applyAppearance(character, originalDesc, false)
    for _, child in ipairs(character:GetChildren()) do
        if child:IsA("Accessory") and child:GetAttribute("Disguise") then child:Destroy() end
    end
end

-- ========== REVERT IDENTITY ==========
local nativeIdentityFields = {"Name", "DisplayName", "UserId"}
local function restorePlayerProperties()
    local changed = STATE.NativePlayerFields
    STATE.NativePlayerFields = nil
    if not changed then return end
    for _, property in ipairs(nativeIdentityFields) do
        if changed[property] then
            pcall(function() player[property] = ORIG[property] end)
        end
    end
end

local function applyPlayerProperties()
    local changed = STATE.NativePlayerFields or {}
    local desired = {
        Name = DISGUISE_NAME,
        DisplayName = DISGUISE_DISPLAY,
        UserId = DISGUISE_USER_ID,
    }
    local result = {}
    for _, property in ipairs(nativeIdentityFields) do
        local ok = pcall(function() player[property] = desired[property] end)
        local applied = ok and player[property] == desired[property]
        result[property] = applied
        changed[property] = changed[property] == true or applied
    end
    STATE.NativePlayerFields = changed
    STATE.NativePlayerWriteResults = result
    if not (result.Name and result.DisplayName and result.UserId) then
        status("warning", "Player property writes blocked:",
            "Name=" .. tostring(result.Name),
            "DisplayName=" .. tostring(result.DisplayName),
            "UserId=" .. tostring(result.UserId))
    end
    return result
end

local function revertIdentity()
    restorePlayerProperties()
    clearWatchers()
    stopSettingsPeopleWatcher()
    stopPlayerListWatcher()
    
    if player.Character then
        local h = player.Character:FindFirstChild("Humanoid")
        if h then pcall(function() h.DisplayName = ORIG.HumanoidDisplayName or ORIG.DisplayName end) end
    end
    
    local lastDisguised = getgenv().Ryu_Disguise.Disguised
    if lastDisguised then
        replaceGlobally(
            lastDisguised.Name, ORIG.Name, 
            lastDisguised.DisplayName, ORIG.DisplayName, 
            lastDisguised.UserId, ORIG.UserId, 
            true
        )
    else
        replaceGlobally(DISGUISE_NAME, ORIG.Name, DISGUISE_DISPLAY, ORIG.DisplayName, DISGUISE_USER_ID, ORIG.UserId, true)
    end
end

-- ========== DISGUISE SWITCH HELPER ==========
-- ========== MAIN EXECUTION ==========
if QUIT then
    if getgenv().Ryu_Disguise and getgenv().Ryu_Disguise.cleanup then
        pcall(getgenv().Ryu_Disguise.cleanup)
        getgenv().Ryu_Disguise.cleanup = nil
    end
    status("info", "🔄 Reverting all changes...")
    revertIdentity()
    revertAvatar()
    clearWatchers()
    stopSettingsPeopleWatcher()
    stopPlayerListWatcher()
    stopVerifiedBadgeProtection()
    if SHOW_BADGE_ON_REVERT then
        pcall(replacePlayerList, ORIG.Name, ORIG.Name, ORIG.DisplayName, ORIG.DisplayName, ORIG.UserId, ORIG.UserId, true)
    end
    getgenv().Ryu_Disguise.Active = false
    getgenv().Ryu_Disguise.Disguised = nil
    status("info", "✅ Revert complete.")
    return
end

-- MODE 4 & 5: GUI text replacement + nametag spoof (no game.Players changes)
if MODE == 4 or MODE == 5 then
    status("info", "✅ GUI text replacement active")
    replaceGlobally(ORIG.Name, DISGUISE_NAME, ORIG.DisplayName, DISGUISE_DISPLAY, ORIG.UserId, DISGUISE_USER_ID)
    watchPlayerList(ORIG.Name, DISGUISE_NAME, ORIG.DisplayName, DISGUISE_DISPLAY, ORIG.UserId, DISGUISE_USER_ID)
    if FORCE_VERIFIED or MATCH_DISGUISED_ACCOUNT_BADGE then startVerifiedBadgeProtection(DISGUISE_USER_ID) end
    
    local function onGuiChar(char)
        local h = char:WaitForChild("Humanoid", 8)
        if h and SPOOF_HUMANOID_NAMETAG then
            if ORIG.HumanoidDisplayName == nil then
                ORIG.HumanoidDisplayName = h.DisplayName
            end
            pcall(function() h.DisplayName = DISGUISE_NAME end)
        end
    end
    if player.Character then onGuiChar(player.Character) end
    track(player.CharacterAdded:Connect(onGuiChar))
end

if MODE == 1 or MODE == 2 then
    applyPlayerProperties()
    replaceGlobally(ORIG.Name, DISGUISE_NAME, ORIG.DisplayName, DISGUISE_DISPLAY, ORIG.UserId, DISGUISE_USER_ID)
    watchPlayerList(ORIG.Name, DISGUISE_NAME, ORIG.DisplayName, DISGUISE_DISPLAY, ORIG.UserId, DISGUISE_USER_ID)
    if FORCE_VERIFIED or MATCH_DISGUISED_ACCOUNT_BADGE then startVerifiedBadgeProtection(DISGUISE_USER_ID) end
end

if MODE == 1 or MODE == 2 or MODE == 4 or MODE == 5 then
    watchChatPrefixes()
    watchSettingsPeople()
end

-- MODE 1/3/5: Avatar spoof. MODE 2/4: convert only your real appearance.
if MODE == 1 or MODE == 3 or MODE == 5 then
    if not player.Character then prepareR15Cache() end
    track(player.CharacterAdded:Connect(scheduleAvatarDisguise))
    if player.Character then scheduleAvatarDisguise(player.Character) end
elseif R6_Converter_Girl and (MODE == 2 or MODE == 4) then
    track(player.CharacterAdded:Connect(scheduleOwnBodyConversion))
    if player.Character then scheduleOwnBodyConversion(player.Character) end
end

-- Nametag spoof for modes 1, 2 (modes 4/5 handled above, mode 3 has no nametag spoof)
if MODE == 1 or MODE == 2 then
    local function spoofNametag(character)
    local humanoid = character:WaitForChild("Humanoid", 8)
        if humanoid and SPOOF_HUMANOID_NAMETAG then
            if ORIG.HumanoidDisplayName == nil then ORIG.HumanoidDisplayName = humanoid.DisplayName end
            pcall(function() humanoid.DisplayName = DISGUISE_NAME end)
        end
    end
    if player.Character then spoofNametag(player.Character) end
    track(player.CharacterAdded:Connect(spoofNametag))
end

-- Hide root part for all modes except pure GUI-only (mode 4)
if player.Character and MODE ~= 4 and not isR15(player.Character) then
    local rootPart = player.Character:FindFirstChild("HumanoidRootPart")
    if rootPart then rootPart.Transparency = 1 end
end

-- Store active state and cleanup
getgenv().Ryu_Disguise.Active = true
getgenv().Ryu_Disguise.cleanup = function()
    restorePlayerProperties()
    restoreAvatarEmotes()
    if STATE.OtherProfileToken == otherProfileToken then STATE.OtherProfileToken = nil end
    stopStatus()
    invalidateAvatarCache(true)
    if STATE.IntroCleanup then pcall(STATE.IntroCleanup) end
    stopR15Visual()
    restoreSelfR6Torso()
    STATE.AvatarGeneration += 1
    STATE.AppliedAvatar = nil
    for _, conn in ipairs(STATE.Connections) do
        pcall(function() if conn.Connected then conn:Disconnect() end end)
    end
    STATE.Connections = {}
    clearWatchers()
    stopSettingsPeopleWatcher()
    stopPlayerListWatcher()
    stopVerifiedBadgeProtection()
end
getgenv().Ryu_Disguise.revert = function()
    revertIdentity()
    revertAvatar()
    getgenv().Ryu_Disguise.cleanup()
    if SHOW_BADGE_ON_REVERT then
        pcall(replacePlayerList, ORIG.Name, ORIG.Name, ORIG.DisplayName, ORIG.DisplayName, ORIG.UserId, ORIG.UserId, true)
    end
    getgenv().Ryu_Disguise.Active = false
    getgenv().Ryu_Disguise.Disguised = nil
end

-- Runtime profile switching.
local switchVersion = 0
local switchUserIdCache = {}
local switchProfileCache = {}
local function switchProfile(query)
    local targetPlayer
    local id = DISGUISE_USER_ID
    if query ~= nil then
        if type(query) == "string" and query:sub(1, 7):lower() == "server:" then
            local selected, err = resolveServerTarget(query:sub(8), "auto")
            if not selected then return nil, err end
            targetPlayer = selected
            id = selected.UserId
        else
            local key = type(query) == "string" and query:lower() or nil
            local cachedId = key and switchUserIdCache[key] or nil
            local resolved, err
            if cachedId then resolved = cachedId
            else resolved, err = resolveAccountUserId(query) end
            if not resolved then return nil, err end
            if key then switchUserIdCache[key] = resolved end
            id = resolved
            targetPlayer = Players:GetPlayerByUserId(id)
            if targetPlayer == player then targetPlayer = nil end
        end
    else
        targetPlayer = IN_SERVER_TARGET_PLAYER
    end

    if query == nil then
        return {id=id, username=DISGUISE_NAME, display=DISGUISE_DISPLAY,
            verified=DISGUISED_ACCOUNT_IS_VERIFIED, serverPlayer=targetPlayer}
    end
    if not targetPlayer then
        local cached = switchProfileCache[id]
        if cached and cached.expires > os.clock() then return cached.profile end
    end
    local username = targetPlayer and targetPlayer.Name or nil
    local display = targetPlayer and targetPlayer.DisplayName or nil
    local verified = false
    if targetPlayer then
        pcall(function() verified = targetPlayer.HasVerifiedBadge == true end)
    end
    pcall(function()
        local info = game:GetService("UserService"):GetUserInfosByUserIdsAsync({id})
        if info and info[1] then
            username = info[1].Username or username
            display = info[1].DisplayName or display
            verified = info[1].HasVerifiedBadge == true
        end
    end)
    local ok, accountName = pcall(Players.GetNameFromUserIdAsync, Players, id)
    if ok and type(accountName) == "string" and accountName ~= "" then
        username = accountName
    end
    if not username or username == "" then return nil, "username unavailable" end
    local profile = {id=id, username=username, display=display or username,
        verified=verified, serverPlayer=targetPlayer}
    if not targetPlayer then
        switchProfileCache[id] = {profile=profile, expires=os.clock()+180}
    end
    return profile
end

STATE.Switch = function(target, preset)
    if not STATE.Active then return false, "disguise is inactive" end
    if type(target) == "table" then
        preset = target.preset
        target = target.target
    end
    local presetOn, presetName = USE_PRESET, SELECTED_PRESET
    if preset ~= nil then
        if preset == false then
            presetOn = false
        elseif type(preset) == "string" and AVATAR_PRESETS[preset] then
            presetOn, presetName = true, preset
        else
            return false, "invalid preset (use a preset name or false)"
        end
    end

    switchVersion += 1
    local ticket = switchVersion
    local profile, err = switchProfile(target)
    if not profile then return false, err end
    if switchVersion ~= ticket or not STATE.Active then
        return false, "superseded by a newer switch"
    end
    if profile.id == DISGUISE_USER_ID and USE_PRESET == presetOn
        and (not presetOn or SELECTED_PRESET == presetName) then
        if STATE.RefreshPresentation then STATE.RefreshPresentation() end
        return true, "refreshed"
    end

    if profile.id == DISGUISE_USER_ID and profile.username == DISGUISE_NAME
        and profile.display == DISGUISE_DISPLAY
        and profile.verified == DISGUISED_ACCOUNT_IS_VERIFIED then
        if MODE == 1 or MODE == 3 or MODE == 5 then
            local ok, reason = pcall(revertAvatar)
            if not ok then status("warning", "Avatar revert failed:", reason) end
        end
        invalidateAvatarCache(false)
        USE_PRESET, SELECTED_PRESET = presetOn, presetName
        if MODE == 1 or MODE == 3 or MODE == 5 then
            if player.Character then scheduleAvatarDisguise(player.Character)
            else prepareR15Cache() end
        end
        if STATE.RefreshPresentation then STATE.RefreshPresentation() end
        return true, DISGUISE_NAME
    end

    -- Restore before switching profiles.
    if MODE == 1 or MODE == 3 or MODE == 5 then
        local ok, reason = pcall(revertAvatar)
        if not ok then status("warning", "Avatar revert failed:", reason) end
    end
    stopPlayerListWatcher()
    stopVerifiedBadgeProtection()
    revertIdentity()
    invalidateAvatarCache(false)

    DISGUISE_USER_ID = profile.id
    DISGUISE_NAME = profile.username
    DISGUISE_DISPLAY = profile.display
    DISGUISED_ACCOUNT_IS_VERIFIED = profile.verified
    IN_SERVER_TARGET_PLAYER = profile.serverPlayer
    USE_PRESET, SELECTED_PRESET = presetOn, presetName
    DISGUISED.Name = DISGUISE_NAME
    DISGUISED.DisplayName = DISGUISE_DISPLAY
    DISGUISED.UserId = DISGUISE_USER_ID
    STATE.Disguised = DISGUISED
    if MODE == 1 or MODE == 2 then applyPlayerProperties() end

    if MODE == 1 or MODE == 2 or MODE == 4 or MODE == 5 then
        replaceGlobally(ORIG.Name, DISGUISE_NAME, ORIG.DisplayName,
            DISGUISE_DISPLAY, ORIG.UserId, DISGUISE_USER_ID)
        watchPlayerList(ORIG.Name, DISGUISE_NAME, ORIG.DisplayName,
            DISGUISE_DISPLAY, ORIG.UserId, DISGUISE_USER_ID)
        if FORCE_VERIFIED or MATCH_DISGUISED_ACCOUNT_BADGE then
            startVerifiedBadgeProtection(DISGUISE_USER_ID)
        end
        watchChatPrefixes()
        watchSettingsPeople()
        task.defer(function()
            if switchVersion ~= ticket or not STATE.Active then return end
            if STATE.RefreshPlayerListRules then STATE.RefreshPlayerListRules() end
            if STATE.RefreshChatRules then STATE.RefreshChatRules() end
        end)
    end
    if player.Character and SPOOF_HUMANOID_NAMETAG and MODE ~= 3 then
        local hum = player.Character:FindFirstChildOfClass("Humanoid")
        if hum then pcall(function() hum.DisplayName = DISGUISE_NAME end) end
    end
    if MODE == 1 or MODE == 3 or MODE == 5 then
        if player.Character then scheduleAvatarDisguise(player.Character)
        else prepareR15Cache() end
    end
    return true, DISGUISE_NAME
end

STATE.RefreshPresentation = function()
    if not STATE.Active then return false, "disguise is inactive" end
    if MODE == 1 or MODE == 2 then applyPlayerProperties() end
    if STATE.RefreshPlayerListRules then STATE.RefreshPlayerListRules() end
    if STATE.RefreshChatRules then STATE.RefreshChatRules() end
    if STATE.RefreshSettingsPeople then STATE.RefreshSettingsPeople() end
    return true
end

STATE.Preset = function(name)
    if name == nil then name = false end
    return STATE.Switch(nil, name)
end
STATE.Cycle = function(targets)
    if targets ~= nil then
        if type(targets) ~= "table" or #targets == 0 then
            return false, "expected a nonempty target list"
        end
        STATE.SwitchTargets = targets
        STATE.SwitchIndex = 0
    end
    local list = STATE.SwitchTargets
    if not list or #list == 0 then return false, "no target list" end
    local index = (STATE.SwitchIndex or 0) % #list + 1
    local ok, reason = STATE.Switch(list[index])
    if ok then STATE.SwitchIndex = index end
    return ok, reason
end

-- Tesseract intro
-- Screen-space 4D projection, with no external assets or audio.
local function startTesseractIntro()
    if STATE.IntroCleanup then pcall(STATE.IntroCleanup) end
    local GUI_NAME = "RyuTesseractIntro"
    for _, parent in ipairs({player:FindFirstChildOfClass("PlayerGui")}) do
        if parent then
            local old = parent:FindFirstChild(GUI_NAME)
            if old then pcall(function() old:Destroy() end) end
        end
    end

    local gui = Instance.new("ScreenGui")
    gui.Name = GUI_NAME
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.DisplayOrder = 10000
    local pg = player:FindFirstChildOfClass("PlayerGui")
    if not pg then gui:Destroy() return end
    gui.Parent = pg

    local panel = Instance.new("Frame")
    panel.Name = "CenterOverlay"
    panel.AnchorPoint = Vector2.new(0.5, 0.5)
    panel.Position = UDim2.fromScale(0.5, 0.5)
    panel.Size = UDim2.new(0.9, 0, 0, 230)
    panel.BackgroundTransparency = 1
    panel.BorderSizePixel = 0
    panel.ClipsDescendants = false
    panel.Parent = gui
    local constraint = Instance.new("UISizeConstraint")
    constraint.MaxSize = Vector2.new(620, 230)
    constraint.MinSize = Vector2.new(220, 180)
    constraint.Parent = panel

    local title = Instance.new("TextLabel")
    title.Name = "FinalTitle"
    title.AnchorPoint = Vector2.new(0.5, 0.5)
    title.Position = UDim2.fromScale(0.5, 0.5)
    title.Size = UDim2.new(1, -10, 0, 58)
    title.BackgroundTransparency = 1
    title.Text = INTRO_TITLE
    title.TextScaled = true
    title.Font = Enum.Font.GothamBold
    title.TextColor3 = Color3.fromRGB(234, 247, 255)
    title.TextStrokeColor3 = Color3.fromRGB(7, 16, 25)
    title.TextStrokeTransparency = 0.85
    title.TextTransparency = 1
    title.ZIndex = 50
    title.Parent = panel
    local titleConstraint = Instance.new("UITextSizeConstraint")
    titleConstraint.MaxTextSize = 39
    titleConstraint.Parent = title

    local caption = Instance.new("TextLabel")
    caption.Name = "TargetCaption"
    caption.AnchorPoint = Vector2.new(0.5, 0.5)
    caption.Position = UDim2.new(0.5, 0, 0.5, 49)
    caption.Size = UDim2.new(1, -12, 0, 22)
    caption.BackgroundTransparency = 1
    caption.Font = Enum.Font.Code
    caption.Text = INTRO_SHOW_TARGET and ("TARGET  /  " .. tostring(DISGUISE_DISPLAY)) or ""
    caption.TextSize = 13
    caption.TextColor3 = Color3.fromRGB(115, 200, 252)
    caption.TextTransparency = 1
    caption.ZIndex = 51
    caption.Parent = panel

    local font = {
        A={{0,1,0,0.15},{0,0.15,0.4,0},{0.4,0,0.8,0.15},{0.8,0.15,0.8,1},{0,0.55,0.8,0.55}},
        B={{0,0,0,1},{0,0,0.75,0},{0.75,0,0.85,0.18},{0.85,0.18,0.75,0.45},{0.75,0.45,0,0.45},{0.75,0.45,0.85,0.75},{0.85,0.75,0.75,1},{0.75,1,0,1}},
        C={{0.85,0.1,0.7,0},{0.7,0,0.1,0},{0.1,0,0,0.12},{0,0.12,0,0.88},{0,0.88,0.1,1},{0.1,1,0.7,1},{0.7,1,0.85,0.9}},
        D={{0,0,0,1},{0,0,0.55,0},{0.55,0,0.9,0.26},{0.9,0.26,0.9,0.75},{0.9,0.75,0.55,1},{0.55,1,0,1}},
        E={{0.85,0,0,0},{0,0,0,1},{0,0.5,0.7,0.5},{0,1,0.85,1}},
        F={{0,0,0,1},{0,0,0.85,0},{0,0.5,0.68,0.5}},
        G={{0.85,0.15,0.7,0},{0.7,0,0.1,0},{0.1,0,0,0.15},{0,0.15,0,0.85},{0,0.85,0.1,1},{0.1,1,0.75,1},{0.75,1,0.85,0.75},{0.85,0.75,0.85,0.52},{0.85,0.52,0.45,0.52}},
        H={{0,0,0,1},{0.85,0,0.85,1},{0,0.5,0.85,0.5}},
        I={{0,0,0.8,0},{0.4,0,0.4,1},{0,1,0.8,1}},
        J={{0.8,0,0.8,0.88},{0.8,0.88,0.65,1},{0.65,1,0.1,1},{0.1,1,0,0.85}},
        K={{0,0,0,1},{0.85,0,0,0.55},{0,0.55,0.85,1}},
        L={{0,0,0,1},{0,1,0.85,1}},
        M={{0,1,0,0},{0,0,0.45,0.5},{0.45,0.5,0.9,0},{0.9,0,0.9,1}},
        N={{0,1,0,0},{0,0,0.85,1},{0.85,1,0.85,0}},
        O={{0.1,0,0.75,0},{0.75,0,0.85,0.12},{0.85,0.12,0.85,0.88},{0.85,0.88,0.75,1},{0.75,1,0.1,1},{0.1,1,0,0.88},{0,0.88,0,0.12},{0,0.12,0.1,0}},
        P={{0,1,0,0},{0,0,0.75,0},{0.75,0,0.85,0.15},{0.85,0.15,0.85,0.45},{0.85,0.45,0,0.45}},
        Q={{0,0.1,0.1,0},{0.1,0,0.7,0},{0.7,0,0.85,0.1},{0.85,0.1,0.85,0.87},{0.85,0.87,0.7,1},{0.7,1,0.1,1},{0.1,1,0,0.87},{0,0.87,0,0.1},{0.5,0.65,0.95,1.08}},
        R={{0,1,0,0},{0,0,0.75,0},{0.75,0,0.85,0.17},{0.85,0.17,0.8,0.43},{0.8,0.43,0,0.43},{0,0.43,0.87,1}},
        S={{0.85,0.1,0.72,0},{0.72,0,0.1,0},{0.1,0,0,0.17},{0,0.17,0.75,0.52},{0.75,0.52,0.85,0.8},{0.85,0.8,0.72,1},{0.72,1,0.1,1},{0.1,1,0,0.9}},
        T={{0,0,0.9,0},{0.45,0,0.45,1}},
        U={{0,0,0,0.84},{0,0.84,0.14,1},{0.14,1,0.7,1},{0.7,1,0.85,0.84},{0.85,0.84,0.85,0}},
        V={{0,0,0.43,1},{0.43,1,0.85,0}},
        W={{0,0,0.18,1},{0.18,1,0.45,0.5},{0.45,0.5,0.72,1},{0.72,1,0.9,0}},
        X={{0,0,0.85,1},{0.85,0,0,1}},
        Y={{0,0,0.42,0.5},{0.85,0,0.42,0.5},{0.42,0.5,0.42,1}},
        Z={{0,0,0.85,0},{0.85,0,0,1},{0,1,0.85,1}},
    }
    local rawGlyphs = {}
    local cursor = 0
    local titleString = tostring(INTRO_TITLE):upper()
    for i=1,#titleString do
        local letter = titleString:sub(i,i)
        local segments = font[letter]
        if segments then
            for _, seg in ipairs(segments) do
                rawGlyphs[#rawGlyphs+1] = {cursor + seg[1], seg[2], cursor + seg[3], seg[4]}
            end
            cursor += 1.14
        elseif letter == " " then
            cursor += 0.66
        else
            cursor += 1.14
        end
    end
    if #rawGlyphs == 0 then rawGlyphs = {{0,0,1,1}} cursor = 1 end

    local vertices = {}
    for a=-1,1,2 do
        for b=-1,1,2 do
            for c=-1,1,2 do
                for d=-1,1,2 do
                    vertices[#vertices+1] = {a,b,c,d}
                end
            end
        end
    end
    local edges = {}
    for i=1,16 do
        for j=i+1,16 do
            local differences = 0
            for k=1,4 do
                if vertices[i][k] ~= vertices[j][k] then differences += 1 end
            end
            if differences == 1 then edges[#edges+1] = {i,j} end
        end
    end
    local lineCount = math.max(#edges, #rawGlyphs)
    local lines = {}
    for i=1,lineCount do
        local line = Instance.new("Frame")
        line.Name = "WireStroke_" .. i
        line.AnchorPoint = Vector2.new(0.5, 0.5)
        line.Size = UDim2.fromOffset(1,2)
        line.BackgroundTransparency = 1
        line.BackgroundColor3 = Color3.fromRGB(111,212,255)
        line.BorderSizePixel = 0
        line.ZIndex = 40
        line.Parent = panel
        lines[i] = line
    end
    local dots = {}
    for i=1,16 do
        local dot = Instance.new("Frame")
        dot.Name = "Vertex_" .. i
        dot.AnchorPoint = Vector2.new(0.5,0.5)
        dot.Size = UDim2.fromOffset(4,4)
        dot.BackgroundColor3 = Color3.fromRGB(219,245,255)
        dot.BackgroundTransparency = 1
        dot.BorderSizePixel = 0
        dot.ZIndex = 41
        dot.Parent = panel
        dots[i] = dot
    end

    local function smoothstep(x)
        x = math.clamp(x, 0, 1)
        return x*x*(3-2*x)
    end
    local function project4(vertex, elapsed, scale)
        local x,y,z,w = vertex[1],vertex[2],vertex[3],vertex[4]
        local function rotate(a,b,angle)
            local sine, cosine = math.sin(angle), math.cos(angle)
            return a*cosine-b*sine, a*sine+b*cosine
        end
        x,w = rotate(x,w,elapsed*1.65+0.23)
        y,w = rotate(y,w,elapsed*1.08+0.52)
        z,w = rotate(z,w,elapsed*0.71)
        x,y = rotate(x,y,elapsed*0.39)
        local perspective4 = 3.4/(3.4-w)
        x,y,z = x*perspective4,y*perspective4,z*perspective4
        local perspective3 = 4.4/(4.4-z)
        return x*perspective3*scale, y*perspective3*scale
    end
    local function drawSegment(line, x1,y1,x2,y2,thickness,opacity,color)
        local dx,dy = x2-x1,y2-y1
        line.Position = UDim2.fromOffset((x1+x2)*0.5, (y1+y2)*0.5)
        line.Size = UDim2.fromOffset(math.max(0.1, math.sqrt(dx*dx+dy*dy)), thickness)
        line.Rotation = math.deg(math.atan2(dy,dx))
        line.BackgroundTransparency = 1-math.clamp(opacity,0,1)
        line.BackgroundColor3 = color
    end
    local started = os.clock()
    local runService = game:GetService("RunService")
    local connection
    local running = true
    local function stop()
        if not running then return end
        running = false
        if connection then connection:Disconnect() connection = nil end
        if gui then pcall(function() gui:Destroy() end) end
        if STATE.IntroCleanup == stop then STATE.IntroCleanup = nil end
    end
    STATE.IntroCleanup = stop
    connection = runService.RenderStepped:Connect(function()
        if not running or not gui.Parent then stop() return end
        local elapsed = os.clock() - started
        if elapsed >= 3.85 then stop() return end
        local size = panel.AbsoluteSize
        if size.X < 30 then return end
        local centerX, centerY = size.X*0.5, size.Y*0.5
        local outerScale = math.min(47, size.X*0.16, size.Y*0.32)
        local letterScale = math.min(34, (size.X-24)/math.max(1,cursor))
        local appear = smoothstep((elapsed-0.02)/0.4)
        local unfold = smoothstep((elapsed-1.45)/0.95)
        local fadeWire = 1-smoothstep((elapsed-2.75)/0.66)
        local currentVertices = {}
        for i=1,#vertices do
            local vx, vy = project4(vertices[i], elapsed, outerScale)
            currentVertices[i] = {centerX+vx, centerY+vy}
            dots[i].Position = UDim2.fromOffset(centerX+vx, centerY+vy)
            dots[i].BackgroundTransparency = 1-appear*(1-unfold)*0.86
        end
        for i=1,lineCount do
            local edge = edges[((i-1)%#edges)+1]
            local fromA,fromB = currentVertices[edge[1]], currentVertices[edge[2]]
            local glyph = rawGlyphs[((i-1)%#rawGlyphs)+1]
            local gx1 = centerX + (glyph[1]-cursor*0.5)*letterScale
            local gy1 = centerY + (glyph[2]-0.5)*letterScale
            local gx2 = centerX + (glyph[3]-cursor*0.5)*letterScale
            local gy2 = centerY + (glyph[4]-0.5)*letterScale
            local x1 = fromA[1]+(gx1-fromA[1])*unfold
            local y1 = fromA[2]+(gy1-fromA[2])*unfold
            local x2 = fromB[1]+(gx2-fromB[1])*unfold
            local y2 = fromB[2]+(gy2-fromB[2])*unfold
            local visible = appear * fadeWire * ((i<=#edges) and 1 or unfold)
            drawSegment(lines[i],x1,y1,x2,y2,2.1,visible*0.96,
                Color3.fromRGB(80,176,255):Lerp(Color3.fromRGB(238,250,255),unfold))
        end
        local wordOpacity = smoothstep((elapsed-2.6)/0.42) *
            (1-smoothstep((elapsed-3.38)/0.42))
        title.TextTransparency = 1-wordOpacity
        caption.TextTransparency = 1-(smoothstep((elapsed-2.7)/0.35) *
            (1-smoothstep((elapsed-3.36)/0.42)) * 0.84)
    end)
end

-- Separate this intro flag from the old sound intro.
if FORCE_REPLAY_INTRO then
    getgenv().Ryu_Disguise_TesseractIntroPlayed = nil
end
if PLAY_INTRO and not getgenv().Ryu_Disguise_TesseractIntroPlayed then
    getgenv().Ryu_Disguise_TesseractIntroPlayed = true
    local ok, err = pcall(startTesseractIntro)
    if not ok then
        getgenv().Ryu_Disguise_TesseractIntroPlayed = nil
        if STATE.IntroCleanup then pcall(STATE.IntroCleanup) end
        for _, host in ipairs({player:FindFirstChildOfClass("PlayerGui")}) do
            if host then
                local stray = host:FindFirstChild("RyuTesseractIntro")
                if stray then pcall(function() stray:Destroy() end) end
            end
        end
        status("warning", "Ryu Disguise: intro failed:", err)
    end
end

status("ok", string.format("Ready | Mode %d | %s (@%s)", MODE, DISGUISE_DISPLAY, DISGUISE_NAME))
