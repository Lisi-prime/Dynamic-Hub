local cloneref = cloneref or function(x) return x end
local function getService(name)
    local ok, svc = pcall(function() return game:GetService(name) end)
    if ok and svc then
        return cloneref(svc)
    end
    return nil
end

if not game:IsLoaded() then
    game.Loaded:Wait()
end

print("Welcome to Dynamic Hub | Blade Ball Trade Plaza")

-- Unload any previous copy (this GUI or the old standalone Trade Plaza hub)
if _G.DynamicTradeHubCleanup then
    pcall(_G.DynamicTradeHubCleanup)
end
if _G.DynamicTradeHub and type(_G.DynamicTradeHub.Unload) == "function" then
    pcall(function() _G.DynamicTradeHub:Unload() end)
end

local syn = rawget(_G, "syn") or (getgenv and getgenv().syn)
local removefile = rawget(_G, "removefile") or (getgenv and getgenv().removefile)
local deletefile = rawget(_G, "deletefile") or (getgenv and getgenv().deletefile)

local Icons = {
    -- Lucide icon set (lucide.dev), Roblox decal ids from the Tarmac-generated Lucide map used by the Fluent UI library.
    -- Window chrome
    Search    = "rbxassetid://10734943674", -- search
    Close     = "rbxassetid://10747384394", -- x
    Config    = "rbxassetid://10723356830", -- file-cog
    Gear      = "rbxassetid://10734950020", -- settings-2 (bind button on toggles)
    Keyboard  = "rbxassetid://10723416765", -- keyboard (bind popup header)
    Fps       = "rbxassetid://10723395708", -- gauge
    Ping      = "rbxassetid://10747382504", -- wifi
    Save      = "rbxassetid://10734941499", -- save
    Load      = "rbxassetid://10723386277", -- folder-open
    Autoload  = "rbxassetid://10734966248", -- star
    Delete    = "rbxassetid://10747362241", -- trash-2
    -- Tabs
    TabMain     = "rbxassetid://10723407389", -- home
    TabTrade    = "rbxassetid://10709768019", -- arrow-left-right
    TabAuto     = "rbxassetid://10709782230", -- bot
    TabSettings = "rbxassetid://10734950309", -- settings
    -- Sections
    Player    = "rbxassetid://10747373176", -- user
    Server    = "rbxassetid://10734949856", -- server
    Booth     = "rbxassetid://10734909540", -- package
    Utilities = "rbxassetid://10747383470", -- wrench
    Watchlist = "rbxassetid://10723346959", -- eye
    Teleport  = "rbxassetid://10734906744", -- navigation
    Webhook   = "rbxassetid://10734943902", -- send
    AutoBuy   = "rbxassetid://10734952479", -- shopping-cart
    Tracker   = "rbxassetid://10747363465", -- trending-up
    Errors    = "rbxassetid://10709753149", -- alert-triangle
    AutoSell  = "rbxassetid://10734976528", -- tag
    HopTimer  = "rbxassetid://10734984606", -- timer
    Pin       = "rbxassetid://10723434711", -- lock
    Configs   = "rbxassetid://10709818996", -- database
    Menu      = "rbxassetid://10734963400", -- sliders
    Control   = "rbxassetid://10734982144", -- terminal
}

-- Tab ids stay English (configs and code use them); this is what the sidebar and search show.
local TabTitles = { Main = "Main", Trade = "Trade", ["Auto Trade"] = "Auto Trade", Settings = "Settings" }

-- One colour per section icon so cards are easy to find at a glance.
local IconColors = {
    Player    = Color3.fromRGB(110, 165, 255),
    Server    = Color3.fromRGB(90, 200, 255),
    Booth     = Color3.fromRGB(255, 190, 90),
    Utilities = Color3.fromRGB(175, 180, 200),
    Watchlist = Color3.fromRGB(180, 140, 255),
    Teleport  = Color3.fromRGB(80, 215, 215),
    Webhook   = Color3.fromRGB(125, 140, 255),
    AutoBuy   = Color3.fromRGB(80, 220, 120),
    Tracker   = Color3.fromRGB(70, 200, 170),
    Errors    = Color3.fromRGB(255, 85, 95),
    AutoSell  = Color3.fromRGB(255, 150, 60),
    HopTimer  = Color3.fromRGB(255, 215, 80),
    Pin       = Color3.fromRGB(240, 120, 200),
    Configs   = Color3.fromRGB(110, 165, 255),
    Menu      = Color3.fromRGB(200, 200, 220),
    Control   = Color3.fromRGB(255, 120, 120),
}

local Hub = {
    Services = {
        Players = getService("Players"),
        TweenService = getService("TweenService"),
        RunService = getService("RunService"),
        UserInputService = getService("UserInputService"),
        HttpService = getService("HttpService"),
        ReplicatedStorage = getService("ReplicatedStorage"),
        Workspace = getService("Workspace"),
        Lighting = getService("Lighting"),
        GuiService = getService("GuiService"),
        ContentProvider = getService("ContentProvider"),
        TeleportService = getService("TeleportService"),
        SoundService = getService("SoundService"),
        Stats = getService("Stats"),
        ScriptContext = getService("ScriptContext"),
        StarterGui = getService("StarterGui"),
        ReplicatedFirst = getService("ReplicatedFirst"),
        Debris = getService("Debris"),
        CoreGui = getService("CoreGui"),
    },
    Config = {
        ActiveTab = "Main",
        MenuKey = Enum.KeyCode.RightControl,
        FeatureKeybinds = {},
        FeatureKeybindModes = {},
        IsListeningKeybind = nil,
        Toggles = {
            -- Interface
            AutoConfig = true,      -- save every change to the "Default" config and load it on start
            KeybindsHUD = false,
            Watermark = false,
            CloseGuiOnStart = false,
            -- Script control / performance
            FastLoad = true,
            UltraFastLoad = true,
            -- Utilities
            AntiAFK = false,
            AutoRejoinOnKick = true,
            AutoServerHop = false,
            -- Booth modules
            AutoClaimBooth = false,
            EspMyBooth = false,
            MyBoothTracer = false,
            EspBooths = false,
            WatchlistEsp = true,
            WatchPanel = true,      -- side panel with the Watchlist lots on this server
            -- Webhook
            WebhookEnabled = false,
            WebhookSales = true,
            WebhookBuys = true,
            -- Auto Trade
            AutoBuy = false,
            BuyBudgetOn = false,
            AutoSell = false,
            AutoHopTimer = false,
            AutoPIN = false,
        },
        Values = {
            MinPlayersThreshold = 6,
            WatchlistItems = {},     -- old format (plain names), migrated to WatchlistEntries once
            TeleportItemName = "",   -- old format, migrated to TeleportList once
            WatchlistEntries = {},   -- { {Input, Type, Finisher, MinKills, Serial, MaxSerial, NoPrice = true} }
            TeleportList = {},       -- one entry in the same format: the item to find a seller for
            WebhookUrl = "",
            BuyBudget = 0,          -- tokens left to spend; Auto Buy subtracts every purchase
            AutoBuyList = {},       -- { {Input, Type, Price(max), Finisher, Serial, MaxSerial, MinKills} }
            AutoSellList = {},      -- { {Input, Type, Price, Finisher, Accessory, Serial, MaxSerial, MinKills} }
            AutoHopValue = 10,
            WatchPanelPos = "",     -- "x,y" in pixels after you drag the Watchlist panel; empty = default spot
            AutoHopUnit = "min",    -- "sec" | "min" | "hour"
            TradePIN = "",
            -- Binds are stored by name (KeyCode / UserInputType) so the JSON config can hold them
            Key_OpenIndex = "Q",
            Key_CopyName = "C",
            Key_AddBuy = "B",
            Key_AddSell = "N",
        },
    },
    Controls = {
        Toggles = {},
        Sliders = {},
        Dropdowns = {},
        Inputs = {},
        Keybinds = {},
        FeatureKeybinds = {},
    },
    FeatureTitles = {},
    HudSwitchUpdaters = {},
    Theme = {
        MainBg      = Color3.fromRGB(15, 15, 18),
        TopBarBg    = Color3.fromRGB(19, 19, 24),
        CardBg      = Color3.fromRGB(24, 24, 30),
        CardHover   = Color3.fromRGB(30, 30, 38),
        Border      = Color3.fromRGB(36, 36, 46),
        Accent      = Color3.fromRGB(255, 255, 255),
        AccentGlow  = Color3.fromRGB(240, 240, 255),
        TextPrimary = Color3.fromRGB(255, 255, 255),
        TextDim     = Color3.fromRGB(160, 160, 175),
        TextMuted   = Color3.fromRGB(105, 105, 118),
        -- used by the Trade Plaza widgets
        Action      = Color3.fromRGB(52, 52, 70),
        DangerRed   = Color3.fromRGB(255, 75, 90),
        DangerDark  = Color3.fromRGB(45, 18, 24),
        SuccessGreen = Color3.fromRGB(80, 220, 120),
        SurfaceLight = Color3.fromRGB(26, 24, 38),
    },
    State = {
        Gui = nil,
        MainFrame = nil,
        Shadow = nil,
        TopBar = nil,
        IsOpen = true,
        Tabs = {},
        TabButtons = {},
        Connections = {},
        ButtonsHolder = nil,
        WindowSize = nil,
        Device = nil,
        CurrentConfigName = "Default",
        -- Trade Plaza runtime state
        ConfigControls = {},
        IsRejoining = false,
        IsServerHopping = false,
        IsSearchingSellers = false,
        FastLoadWatcher = false,
        StrippedEffects = { Particles = {}, Lighting = {}, Terrain = {}, Sounds = {}, Leaderboard = nil },
        UltraFastLoadActive = false,
        NotifiedListings = {},
        BoothObserverSetup = false,
        AntiAfkConn = nil,
        EspFolder = nil,
        MyBoothHighlight = nil,
        MyBoothBillboard = nil,
        MyBoothBeam = nil,
        MyBoothAtt0 = nil,
        MyBoothAtt1 = nil,
        LastSelectedBoothItem = "",
        InStatsMode = false,
        StatsCloseConn = nil,
        WatchlistListingConn = nil,
        Unloaded = false,
        TradeModules = nil,
        AutoErrors = {},
        AutoErrorSeen = {},
        RefreshAutoErrorsUI = nil,
        TradeListRefresh = {},
        BuyAttempted = {},
        AutoBuyBusy = false,
        AutoBuyCount = 0,
        AutoBuySpent = 0,
        SessionSoldCount = 0,
        SessionSoldGross = 0,
        SessionSoldNet = 0,
        SessionBoughtCount = 0,
        SessionBoughtSpent = 0,
        TradeLog = {},
        PendingAutoBuys = {},
        ProcessedHistory = {},
        TradeEditors = {},
        RefreshTradeTracker = nil,
        RefreshAutoBuyStats = nil,
        AutoSellBusy = false,
        HopDeadline = nil,
        HopPending = false,
        HopStatusText = "",
        PinSubmitAt = nil,
        PinBusy = false,
    },
}

-- Config adapter: the Trade Plaza logic reads/writes self.Config.<Key>; the GUI framework keeps state in
-- Config.Toggles / Config.Values (that is what configs, export/import and the keybind HUD work with).
-- Bind keys are stored as names and resolved back to Enum items on read.
local TradeToggleKeys = {}
for k in pairs(Hub.Config.Toggles) do TradeToggleKeys[k] = true end
local TradeKeyKeys = { Key_OpenIndex = true, Key_CopyName = true, Key_AddBuy = true, Key_AddSell = true }
local TradeValueKeys = {}
for k in pairs(Hub.Config.Values) do
    if not TradeKeyKeys[k] then TradeValueKeys[k] = true end
end
local function resolveBindName(n)
    if typeof(n) == "EnumItem" then return n end
    if type(n) ~= "string" or n == "" or n == "Unknown" then return nil end
    local ok1, k1 = pcall(function() return Enum.KeyCode[n] end)
    if ok1 and k1 then return k1 end
    local ok2, k2 = pcall(function() return Enum.UserInputType[n] end)
    if ok2 and k2 then return k2 end
    return nil
end
setmetatable(Hub.Config, {
    __index = function(t, k)
        if TradeToggleKeys[k] then return rawget(t, "Toggles")[k] end
        if TradeKeyKeys[k] then return resolveBindName(rawget(t, "Values")[k]) end
        if TradeValueKeys[k] then return rawget(t, "Values")[k] end
        return nil
    end,
    __newindex = function(t, k, v)
        if TradeToggleKeys[k] then rawget(t, "Toggles")[k] = v return end
        if TradeKeyKeys[k] then
            rawget(t, "Values")[k] = (typeof(v) == "EnumItem" and v.Name) or "Unknown"
            return
        end
        if TradeValueKeys[k] then rawget(t, "Values")[k] = v return end
        rawset(t, k, v)
    end,
})


local CONFIG_ROOT = "Dynamic_Hub_TradePlaza"
local CONFIG_FOLDER = CONFIG_ROOT .. "/Dynamic_cfg/"

function Hub:EnsureDirectories()
    pcall(function()
        local isf = isfolder or (syn and syn.isfolder)
        local mkf = makefolder or (syn and syn.makefolder)
        if not (isf and mkf) then return end
        if not isf(CONFIG_ROOT) then mkf(CONFIG_ROOT) end
        if not isf(CONFIG_FOLDER:sub(1, -2)) then mkf(CONFIG_FOLDER:sub(1, -2)) end
    end)
end

function Hub:GetConfigDir()
    self:EnsureDirectories()
    return CONFIG_FOLDER
end

function Hub:SanitizeConfigName(name)
    local clean = tostring(name or "Default")
    clean = clean:gsub('[%c\\/:*?"<>|]', "")
    clean = clean:gsub("^[%.%s]+", ""):gsub("[%.%s]+$", "")
    if clean == "" then clean = "Default" end
    return clean
end

function Hub:GetConfigFilePath(name)
    local clean = self:SanitizeConfigName(name)
    return self:GetConfigDir() .. clean .. ".json", clean
end

function Hub:GetAutoloadFilePath()
    return self:GetConfigDir() .. "autoload.json"
end

function Hub:GetConfigsList()
    local configs = {}
    local seen = {}
    local function addCfg(cName)
        if cName and cName ~= "" and cName ~= "autoload" and cName ~= "values" and not seen[cName] then
            seen[cName] = true
            table.insert(configs, cName)
        end
    end
    pcall(function()
        local list = listfiles or (syn and syn.listfiles)
        if not list then return end
        local dir = self:GetConfigDir()
        local s, files = pcall(list, dir:sub(1, -2))
        if s and type(files) == "table" then
            for _, path in ipairs(files) do
                local fileName = tostring(path):match("([^/\\]+)%.json$")
                if fileName and fileName ~= "autoload" and fileName ~= "values" then
                    addCfg(fileName)
                end
            end
        end
    end)
    table.sort(configs)
    return configs
end

function Hub:BuildConfigData(cleanName)
    local cfgData = {
        Name = cleanName,
        Version = "1.0",
        SavedAt = os and os.date and os.date("!%Y-%m-%d %H:%M:%SZ") or "Unknown",
        Toggles = {},
        Values = {},
        MenuKey = self.Config.MenuKey and self.Config.MenuKey.Name or "RightControl",
        FeatureKeybinds = {},
        FeatureKeybindModes = {},
    }
    for k, v in pairs(self.Config.Toggles) do
        cfgData.Toggles[k] = v
    end
    for k, v in pairs(self.Config.Values) do
        cfgData.Values[k] = v
    end
    if type(self.Config.FeatureKeybinds) == "table" then
        for k, v in pairs(self.Config.FeatureKeybinds) do
            if typeof(v) == "EnumItem" then
                cfgData.FeatureKeybinds[k] = v.Name
            end
        end
    end
    if type(self.Config.FeatureKeybindModes) == "table" then
        for k, v in pairs(self.Config.FeatureKeybindModes) do
            cfgData.FeatureKeybindModes[k] = v
        end
    end
    return cfgData
end

function Hub:SaveConfig(name, force)
    local targetName = name or self.State.CurrentConfigName or "Default"
    if targetName == "Default" and not self.Config.Toggles.AutoConfig and not force then
        return false, "AutoConfig disabled"
    end
    local path, cleanName = self:GetConfigFilePath(targetName)
    local wf = writefile or (syn and syn.writefile)
    if not wf then return false, "writefile not supported" end

    local cfgData = self:BuildConfigData(cleanName)

    local okJson, encoded = pcall(function()
        return self.Services.HttpService:JSONEncode(cfgData)
    end)
    if not okJson or not encoded then return false, "JSON encode error" end
    local okWrite, err = pcall(wf, path, encoded)
    if not okWrite then return false, "Write error: " .. tostring(err) end
    return true, "Config '" .. cleanName .. "' saved!"
end

function Hub:LoadConfig(name)
    local path, cleanName = self:GetConfigFilePath(name or self.State.CurrentConfigName or "Default")
    local rf = readfile or (syn and syn.readfile)
    local isf = isfile or (syn and syn.isfile)
    if not (rf and isf) then return false, "readfile/isfile not supported" end
    if not isf(path) then return false, "Config file '" .. cleanName .. "' not found" end

    local okRead, content = pcall(rf, path)
    if not okRead or not content or content == "" then return false, "Failed to read file" end
    local okJson, data = pcall(function()
        return self.Services.HttpService:JSONDecode(content)
    end)
    if not okJson or type(data) ~= "table" then return false, "Corrupted config JSON" end

    if type(data.Toggles) == "table" then
        for k, v in pairs(data.Toggles) do
            if self.Config.Toggles[k] ~= nil then
                self.Config.Toggles[k] = v
                local controlFunc = self.Controls and self.Controls.Toggles and (self.Controls.Toggles[k] or self.Controls.Toggles[k:gsub("[^%w]", "")])
                if controlFunc then
                    pcall(controlFunc, v, true)
                end
            end
        end
    end
    if type(data.Values) == "table" then
        for k, v in pairs(data.Values) do
            if self.Config.Values[k] ~= nil then
                self.Config.Values[k] = v
                if self.Controls and self.Controls.Sliders and self.Controls.Sliders[k] then
                    pcall(self.Controls.Sliders[k], v, true)
                elseif self.Controls and self.Controls.Dropdowns and self.Controls.Dropdowns[k] then
                    pcall(self.Controls.Dropdowns[k], v, true)
                elseif self.Controls and self.Controls.Inputs and self.Controls.Inputs[k] then
                    pcall(self.Controls.Inputs[k], v, true)
                end
            end
        end
    end
    local function resolveEnumKey(kn)
        if type(kn) ~= "string" or kn == "" then return nil end
        local ok1, res1 = pcall(function() return Enum.KeyCode[kn] end)
        if ok1 and res1 then return res1 end
        local ok2, res2 = pcall(function() return Enum.UserInputType[kn] end)
        if ok2 and res2 then return res2 end
        return nil
    end
    local menuK = resolveEnumKey(data.MenuKey)
    if menuK and menuK.EnumType == Enum.KeyCode then
        self.Config.MenuKey = menuK
        if self.Controls and self.Controls.Keybinds and self.Controls.Keybinds["MenuKey"] then
            pcall(self.Controls.Keybinds["MenuKey"], self.Config.MenuKey, true)
        end
    end
    if type(data.FeatureKeybinds) == "table" then
        self.Config.FeatureKeybinds = self.Config.FeatureKeybinds or {}
        for k, keyName in pairs(data.FeatureKeybinds) do
            self.Config.FeatureKeybinds[k] = resolveEnumKey(keyName)
        end
    end
    if type(data.FeatureKeybindModes) == "table" then
        self.Config.FeatureKeybindModes = self.Config.FeatureKeybindModes or {}
        for k, v in pairs(data.FeatureKeybindModes) do
            self.Config.FeatureKeybindModes[k] = v
        end
    end
    if self.UpdateKeybindsHUD then pcall(function() self:UpdateKeybindsHUD() end) end
    if self.ApplyAllRuntimeMods then pcall(function() self:ApplyAllRuntimeMods() end) end
    return true, "Config '" .. cleanName .. "' loaded!"
end

local b64chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local function b64Encode(data)
    if crypt and type(crypt.base64encode) == "function" then
        local ok, res = pcall(crypt.base64encode, data)
        if ok and type(res) == "string" then return res end
    end
    if type(base64_encode) == "function" then
        local ok, res = pcall(base64_encode, data)
        if ok and type(res) == "string" then return res end
    end
    return ((data:gsub(".", function(x)
        local r, b = "", x:byte()
        for i = 8, 1, -1 do r = r .. (b % 2 ^ i - b % 2 ^ (i - 1) > 0 and "1" or "0") end
        return r
    end) .. "0000"):gsub("%d%d%d?%d?%d?%d?", function(x)
        if #x < 6 then return "" end
        local c = 0
        for i = 1, 6 do c = c + (x:sub(i, i) == "1" and 2 ^ (6 - i) or 0) end
        return b64chars:sub(c + 1, c + 1)
    end) .. ({ "", "==", "=" })[#data % 3 + 1])
end

local function b64Decode(data)
    data = tostring(data or ""):gsub("[^" .. b64chars .. "=]", "")
    if crypt and type(crypt.base64decode) == "function" then
        local ok, res = pcall(crypt.base64decode, data)
        if ok and type(res) == "string" and #res > 0 then return res end
    end
    if type(base64_decode) == "function" then
        local ok, res = pcall(base64_decode, data)
        if ok and type(res) == "string" and #res > 0 then return res end
    end
    return (data:gsub(".", function(x)
        if x == "=" then return "" end
        local r, f = "", (b64chars:find(x, 1, true) - 1)
        for i = 6, 1, -1 do r = r .. (f % 2 ^ i - f % 2 ^ (i - 1) > 0 and "1" or "0") end
        return r
    end):gsub("%d%d%d?%d?%d?%d?%d?%d?", function(x)
        if #x ~= 8 then return "" end
        local c = 0
        for i = 1, 8 do c = c + (x:sub(i, i) == "1" and 2 ^ (8 - i) or 0) end
        return string.char(c)
    end))
end

function Hub:ExportConfig(name)
    local targetName = (name and name ~= "") and name or self.State.CurrentConfigName or "SharedConfig"
    local path, cleanName = self:GetConfigFilePath(targetName)
    if cleanName == "" then cleanName = "SharedConfig" end
    local rf = readfile or (syn and syn.readfile)
    local isf = isfile or (syn and syn.isfile)
    local jsonStr = nil
    if isf and rf and isf(path) then
        local okR, content = pcall(rf, path)
        if okR and type(content) == "string" and #content > 2 then
            local okDec, dec = pcall(function() return self.Services.HttpService:JSONDecode(content) end)
            if okDec and type(dec) == "table" then
                dec.Name = cleanName
                local okEnc, enc = pcall(function() return self.Services.HttpService:JSONEncode(dec) end)
                if okEnc then jsonStr = enc end
            end
        end
    end
    if not jsonStr then
        local cfgData = self:BuildConfigData(cleanName)
        local okEnc, enc = pcall(function() return self.Services.HttpService:JSONEncode(cfgData) end)
        if okEnc and enc then jsonStr = enc end
    end
    if not jsonStr then return nil, "Export failed" end
    return "DH_CFG:" .. b64Encode(jsonStr), cleanName
end

function Hub:ImportConfig(rawText)
    local txt = tostring(rawText or ""):gsub("^%s+", ""):gsub("%s+$", "")
    if txt == "" then return false, "Empty text" end
    if txt:sub(1, 7) == "DH_CFG:" then
        txt = b64Decode(txt:sub(8))
    end
    local okDec, data = pcall(function()
        return self.Services.HttpService:JSONDecode(txt)
    end)
    if not okDec or type(data) ~= "table" or (type(data.Toggles) ~= "table" and type(data.Values) ~= "table") then
        return false, "Invalid config"
    end
    local rawName = tostring(data.Name or "SharedConfig"):gsub("^%s+", ""):gsub("%s+$", "")
    local cleanName = self:SanitizeConfigName(rawName)
    if cleanName == "" or cleanName:lower() == "default" then
        cleanName = "SharedConfig"
    end
    data.Name = cleanName
    local path = self:GetConfigFilePath(cleanName)
    local wf = writefile or (syn and syn.writefile)
    if not wf then return false, "writefile not supported" end
    local okEnc, encoded = pcall(function()
        return self.Services.HttpService:JSONEncode(data)
    end)
    if not okEnc or not encoded then return false, "JSON encode error" end
    local okW = pcall(wf, path, encoded)
    if not okW then return false, "Write failed" end
    self:LoadConfig(cleanName)
    return true, cleanName
end

function Hub:DeleteConfig(name)
    local path, cleanName = self:GetConfigFilePath(name)
    local df = delfile or (syn and syn.delfile) or removefile or deletefile
    local isf = isfile or (syn and syn.isfile)
    if not (df and isf) then return false, "delfile/isfile not supported" end
    if not isf(path) then return false, "Config does not exist" end
    local okDel, err = pcall(df, path)
    if not okDel then return false, "Delete failed: " .. tostring(err) end
    return true, "Config '" .. cleanName .. "' deleted!"
end

function Hub:GetAutoload()
    local path = self:GetAutoloadFilePath()
    local rf = readfile or (syn and syn.readfile)
    local isf = isfile or (syn and syn.isfile)
    if not (rf and isf and isf(path)) then return nil, false end
    local okRead, content = pcall(rf, path)
    if not okRead or not content or content == "" then return nil, false end
    local okJson, data = pcall(function()
        return self.Services.HttpService:JSONDecode(content)
    end)
    if okJson and type(data) == "table" then
        return data.ConfigName or "", data.Enabled == true
    end
    return nil, false
end

function Hub:SetAutoload(name, enabled)
    local path = self:GetAutoloadFilePath()
    local wf = writefile or (syn and syn.writefile)
    if not wf then return false, "writefile not supported" end
    local clean = self:SanitizeConfigName(name)
    local payload = {
        Enabled = enabled == true,
        ConfigName = (enabled == true) and clean or ""
    }
    local okJson, encoded = pcall(function()
        return self.Services.HttpService:JSONEncode(payload)
    end)
    if not okJson or not encoded then return false end
    pcall(wf, path, encoded)
    return true
end

function Hub:CheckAutoload()
    task.spawn(function()
        local autoName, isEnabled = self:GetAutoload()
        if isEnabled and autoName and autoName ~= "" then
            task.wait(0.6)
            self:LoadConfig(autoName)
        end
    end)
end

-- One-time migration from the old standalone Trade Plaza hub (Dynamic_Hub/autoconfig.json, flat keys).
local function migrateOldTradeConfig()
    local rf = readfile or (syn and syn.readfile)
    local isf = isfile or (syn and syn.isfile)
    if not (rf and isf) then return end
    local newPath = Hub:GetConfigFilePath("Default")
    if isf(newPath) then return end
    local oldPath = "Dynamic_Hub/autoconfig.json"
    if not isf(oldPath) then return end
    local okRead, content = pcall(rf, oldPath)
    if not okRead or type(content) ~= "string" then return end
    local okJson, data = pcall(function() return Hub.Services.HttpService:JSONDecode(content) end)
    if not okJson or type(data) ~= "table" or type(data.Config) ~= "table" then return end
    for k, v in pairs(data.Config) do
        if TradeToggleKeys[k] and type(v) == "boolean" then
            Hub.Config.Toggles[k] = v
        elseif TradeKeyKeys[k] and type(v) == "table" and type(v.Name) == "string" then
            Hub.Config.Values[k] = v.Name
        elseif TradeValueKeys[k] and v ~= nil then
            Hub.Config.Values[k] = v
        end
    end
    Hub:SaveConfig("Default", true)
    print("[Dynamic Hub] Migrated settings from the old Trade Plaza hub")
end
pcall(migrateOldTradeConfig)

-- Load the auto-saved "Default" config unless Auto Config was switched off last time.
do
    local rf = readfile or (syn and syn.readfile)
    local isf = isfile or (syn and syn.isfile)
    local path = Hub:GetConfigFilePath("Default")
    local autoOff = false
    if rf and isf and isf(path) then
        local okRead, content = pcall(rf, path)
        local okJson, data = pcall(function() return Hub.Services.HttpService:JSONDecode(content) end)
        if okRead and okJson and type(data) == "table" and type(data.Toggles) == "table" and data.Toggles.AutoConfig == false then
            autoOff = true
        end
    end
    if autoOff then
        Hub.Config.Toggles.AutoConfig = false
    else
        Hub:LoadConfig("Default")
    end
end
function Hub:GetSafeParent()
    local ok, res = pcall(function()
        if gethui then return gethui() end
        return self.Services.CoreGui
    end)
    if ok and res then return res end
    return self.Services.Players.LocalPlayer:WaitForChild("PlayerGui")
end
function Hub:Tween(instance, properties, duration, style, direction)
    style = style or Enum.EasingStyle.Quart
    direction = direction or Enum.EasingDirection.Out
    duration = duration or 0.25
    local tw = self.Services.TweenService:Create(instance, TweenInfo.new(duration, style, direction), properties)
    tw:Play()
    return tw
end
function Hub:Corner(parent, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = parent
    return c
end
function Hub:Stroke(parent, color, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color or self.Theme.Border
    s.Thickness = thickness or 1
    s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    s.Parent = parent
    return s
end
function Hub:DetectDevice()
    local uis = self.Services.UserInputService
    local cam = self.Services.Workspace.CurrentCamera
    local vp = (cam and cam.ViewportSize) or Vector2.new(1280, 720)
    local devType = "Desktop"
    local isTouch = uis.TouchEnabled
    if uis.TouchEnabled and not uis.KeyboardEnabled then
        local minDim = math.min(vp.X, vp.Y)
        local maxDim = math.max(vp.X, vp.Y)
        if minDim < 540 or maxDim < 860 then
            devType = "Mobile"
        else
            devType = "Tablet"
        end
    elseif uis.GamepadEnabled and not uis.KeyboardEnabled and not uis.MouseEnabled then
        devType = "Console"
    elseif uis.TouchEnabled and vp.X < 920 then
        devType = "Mobile"
    elseif uis.TouchEnabled and vp.X < 1200 then
        devType = "Tablet"
    else
        devType = "Desktop"
    end
    self.State.Device = {
        Type = devType,
        IsTouch = isTouch,
        Viewport = vp,
        IsMobile = (devType == "Mobile"),
        IsTablet = (devType == "Tablet"),
        IsConsole = (devType == "Console"),
        IsDesktop = (devType == "Desktop"),
    }
    return self.State.Device
end
function Hub:GetMobileScale()
    local dev = self.State.Device or self:DetectDevice()
    local cam = self.Services.Workspace.CurrentCamera
    local vp = (cam and cam.ViewportSize) or Vector2.new(1280, 720)
    if dev.IsMobile then

        local scale = math.clamp(vp.Y / 480 * 0.80, 0.70, 0.78)
        return scale
    elseif dev.IsTablet then
        return 0.88
    else
        return 1.0
    end
end

function Hub:GetAdaptiveWindowSize()
    local dev = self.State.Device or self:DetectDevice()
    local cam = self.Services.Workspace.CurrentCamera
    local vp = (cam and cam.ViewportSize) or Vector2.new(1280, 720)
    if dev.IsMobile then
        local scale = self:GetMobileScale()
        local w = math.clamp(math.floor(vp.X / scale * 0.68), 490, 540)
        local h = math.clamp(math.floor(vp.Y / scale * 0.74), 350, 400)
        return UDim2.new(0, w, 0, h), UDim2.new(0, w + 30, 0, h + 30)
    elseif dev.IsTablet then
        local w = math.clamp(math.floor(vp.X * 0.75), 520, 580)
        local h = math.clamp(math.floor(vp.Y * 0.78), 380, 440)
        return UDim2.new(0, w, 0, h), UDim2.new(0, w + 40, 0, h + 40)
    else
        local w = math.min(630, math.floor(vp.X - 50))
        local h = math.min(480, math.floor(vp.Y - 50))
        return UDim2.new(0, w, 0, h), UDim2.new(0, w + 40, 0, h + 40)
    end
end

function Hub:UpdateLayoutForDevice()
    self:DetectDevice()
    local scale = self:GetMobileScale()
    if self.State.MainScale then
        self.State.MainScale.Scale = scale
    end
    if self.State.ShadowScale then
        self.State.ShadowScale.Scale = scale
    end
    local winSize, shadowSize = self:GetAdaptiveWindowSize()
    self.State.WindowSize = winSize
    if self.State.MainFrame and self.State.IsOpen then
        self:Tween(self.State.MainFrame, { Size = winSize }, 0.2)
    end
    if self.State.Shadow then
        self.State.Shadow.Size = shadowSize
    end
end
function Hub:LoadRemoteImageAsset(rawUrl, genvKey, stateKey, legacyFile)
    local genv = (getgenv and getgenv()) or _G
    if genv and genvKey and genv[genvKey] and genv[genvKey] ~= "" then
        if self.State and stateKey then self.State[stateKey] = genv[genvKey] end
        return genv[genvKey], true
    end

    if self.State and stateKey and self.State[stateKey] and self.State[stateKey] ~= "" then
        return self.State[stateKey], true
    end

    local customFn = getcustomasset
        or getsynasset
        or (syn and syn.get_custom_asset)
        or (fluxus and fluxus.get_custom_asset)

    if type(customFn) ~= "function" or type(writefile) ~= "function" then
        return rawUrl, false
    end

    local dropFn = delfile or (syn and syn.delfile)

    if legacyFile and type(isfile) == "function" and isfile(legacyFile) and type(dropFn) == "function" then
        pcall(dropFn, legacyFile)
    end

    local data = nil
    local req = (syn and syn.request)
        or (http and http.request)
        or request
        or http_request

    if type(req) == "function" then
        local ok, res = pcall(req, { Url = rawUrl, Method = "GET" })
        if ok and res and (res.StatusCode == 200 or res.Success) and res.Body and #res.Body > 200 then
            data = res.Body
        end
    end

    if not data and game and game.HttpGet then
        pcall(function()
            local body = game:HttpGet(rawUrl)
            if body and #body > 200 then
                data = body
            end
        end)
    end

    if not data then
        return rawUrl, false
    end

    local tempName = string.format("dyn_%08x.png", math.random(10000000, 99999999))
    local writeOk = pcall(writefile, tempName, data)
    if not writeOk then
        return rawUrl, false
    end

    local assetOk, assetId = pcall(customFn, tempName)
    if assetOk and type(assetId) == "string" and assetId ~= "" then
        pcall(function()
            local cp = self.Services.ContentProvider or getService("ContentProvider")
            local holder = Instance.new("ImageLabel")
            holder.Image = assetId
            cp:PreloadAsync({ holder })
            holder:Destroy()
        end)

        if type(dropFn) == "function" then
            pcall(dropFn, tempName)
        end

        if genv and genvKey then genv[genvKey] = assetId end
        if self.State and stateKey then self.State[stateKey] = assetId end
        return assetId, true
    end

    if type(dropFn) == "function" then
        pcall(dropFn, tempName)
    end

    return rawUrl, false
end

function Hub:GetLogoAsset()
    local asset = self:LoadRemoteImageAsset(
        "https://raw.githubusercontent.com/Lisi-prime/Dynamic-Hub/main/Dynamic_logo.png",
        "DynamicHub_LogoAsset",
        "LogoAssetId",
        "Dynamic_logo.png"
    )
    return asset
end

function Hub:Init()
    local parentTarget = self:GetSafeParent()
    local old = parentTarget:FindFirstChild("Dynamic_Hub_TradePlaza")
    if old then old:Destroy() end
    local oldStandalone = parentTarget:FindFirstChild("Dynamic_Hub_BladeBall")
    if oldStandalone then oldStandalone:Destroy() end
    local screen = Instance.new("ScreenGui")
    screen.Name = "Dynamic_Hub_TradePlaza"
    screen.AutoLocalize = false
    screen.ResetOnSpawn = false
    screen.IgnoreGuiInset = true
    screen.DisplayOrder = 999999
    screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    screen.Parent = parentTarget
    self.State.Gui = screen

    local logoAsset = self:GetLogoAsset()
    task.spawn(function()
        pcall(function()
            local pImg = Instance.new("ImageLabel")
            pImg.Image = logoAsset
            self.Services.ContentProvider:PreloadAsync({ pImg })
            pImg:Destroy()
        end)
    end)
    local watermark = Instance.new("TextButton")
    watermark.Name = "DynamicWatermark"
    watermark.AnchorPoint = Vector2.new(0.5, 0)
    watermark.Position = UDim2.new(0.5, 0, 0, 12)
    watermark.Size = UDim2.new(0, 0, 0, 30)
    watermark.AutomaticSize = Enum.AutomaticSize.X
    watermark.BackgroundColor3 = Color3.fromRGB(15, 15, 19)
    watermark.BackgroundTransparency = 0
    watermark.BorderSizePixel = 0
    watermark.Text = ""
    watermark.AutoButtonColor = false
    watermark.Visible = false
    watermark.ZIndex = 50
    watermark.Parent = screen
    self.State.Watermark = watermark
    local wmScale = Instance.new("UIScale")
    wmScale.Scale = 1.0
    wmScale.Parent = watermark
    self:Corner(watermark, 15)
    self:Stroke(watermark, Color3.fromRGB(34, 34, 46), 1)
    local wmLayout = Instance.new("UIListLayout")
    wmLayout.FillDirection = Enum.FillDirection.Horizontal
    wmLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
    wmLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    wmLayout.SortOrder = Enum.SortOrder.LayoutOrder
    wmLayout.Padding = UDim.new(0, 9)
    wmLayout.Parent = watermark
    local wmPad = Instance.new("UIPadding")
    wmPad.PaddingLeft = UDim.new(0, 14)
    wmPad.PaddingRight = UDim.new(0, 14)
    wmPad.Parent = watermark
    local function makeDivider(order)
        local div = Instance.new("Frame")
        div.Name = "Div" .. order
        div.Size = UDim2.new(0, 1, 0, 13)
        div.BackgroundColor3 = Color3.fromRGB(48, 48, 62)
        div.BackgroundTransparency = 0.5
        div.BorderSizePixel = 0
        div.LayoutOrder = order
        div.Parent = watermark
        return div
    end
    local brandGroup = Instance.new("Frame")
    brandGroup.Name = "BrandGroup"
    brandGroup.Size = UDim2.new(0, 0, 1, 0)
    brandGroup.AutomaticSize = Enum.AutomaticSize.X
    brandGroup.BackgroundTransparency = 1
    brandGroup.LayoutOrder = 1
    brandGroup.Parent = watermark

    local brandLayout = Instance.new("UIListLayout")
    brandLayout.FillDirection = Enum.FillDirection.Horizontal
    brandLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    brandLayout.SortOrder = Enum.SortOrder.LayoutOrder
    brandLayout.Padding = UDim.new(0, 6)
    brandLayout.Parent = brandGroup

    local wmLogo = Instance.new("ImageLabel")
    wmLogo.Name = "WatermarkLogo"
    wmLogo.Size = UDim2.new(0, 16, 0, 16)
    wmLogo.BackgroundTransparency = 1
    wmLogo.Image = logoAsset
    wmLogo.ScaleType = Enum.ScaleType.Fit
    wmLogo.LayoutOrder = 1
    wmLogo.Parent = brandGroup

    local brandLbl = Instance.new("TextLabel")
    brandLbl.Name = "BrandLabel"
    brandLbl.Text = "DYNAMIC"
    brandLbl.Font = Enum.Font.GothamBold
    brandLbl.TextSize = 13
    brandLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    brandLbl.Size = UDim2.new(0, 0, 1, 0)
    brandLbl.AutomaticSize = Enum.AutomaticSize.X
    brandLbl.BackgroundTransparency = 1
    brandLbl.LayoutOrder = 2
    brandLbl.Parent = brandGroup

    makeDivider(2)
    local fpsFrame = Instance.new("Frame")
    fpsFrame.Name = "FPS"
    fpsFrame.BackgroundTransparency = 1
    fpsFrame.Size = UDim2.new(0, 0, 1, 0)
    fpsFrame.AutomaticSize = Enum.AutomaticSize.X
    fpsFrame.LayoutOrder = 3
    fpsFrame.Parent = watermark
    local fpsLayout = Instance.new("UIListLayout")
    fpsLayout.FillDirection = Enum.FillDirection.Horizontal
    fpsLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    fpsLayout.SortOrder = Enum.SortOrder.LayoutOrder
    fpsLayout.Padding = UDim.new(0, 5)
    fpsLayout.Parent = fpsFrame
    local fpsIcon = Instance.new("ImageLabel")
    fpsIcon.Name = "Icon"
    fpsIcon.Size = UDim2.new(0, 14, 0, 14)
    fpsIcon.BackgroundTransparency = 1
    fpsIcon.Image = Icons.Fps
    fpsIcon.ImageColor3 = Color3.fromRGB(255, 255, 255)
    fpsIcon.LayoutOrder = 1
    fpsIcon.Parent = fpsFrame
    local initFps = 0
    pcall(function() initFps = math.floor(workspace:GetRealPhysicsFPS()) end)
    if initFps <= 0 then initFps = 60 end

    local fpsLbl = Instance.new("TextLabel")
    fpsLbl.Name = "FPSLabel"
    fpsLbl.Text = string.format("%d fps", initFps)
    fpsLbl.Font = Enum.Font.GothamMedium
    fpsLbl.TextSize = 12
    fpsLbl.TextColor3 = Color3.fromRGB(205, 210, 220)
    fpsLbl.Size = UDim2.new(0, 0, 1, 0)
    fpsLbl.AutomaticSize = Enum.AutomaticSize.X
    fpsLbl.BackgroundTransparency = 1
    fpsLbl.LayoutOrder = 2
    fpsLbl.Parent = fpsFrame
    self.State.WatermarkFPSLabel = fpsLbl
    makeDivider(4)
    local pingFrame = Instance.new("Frame")
    pingFrame.Name = "Ping"
    pingFrame.BackgroundTransparency = 1
    pingFrame.Size = UDim2.new(0, 0, 1, 0)
    pingFrame.AutomaticSize = Enum.AutomaticSize.X
    pingFrame.LayoutOrder = 5
    pingFrame.Parent = watermark
    local pingLayout = Instance.new("UIListLayout")
    pingLayout.FillDirection = Enum.FillDirection.Horizontal
    pingLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    pingLayout.SortOrder = Enum.SortOrder.LayoutOrder
    pingLayout.Padding = UDim.new(0, 5)
    pingLayout.Parent = pingFrame
    local pingIcon = Instance.new("ImageLabel")
    pingIcon.Name = "Icon"
    pingIcon.Size = UDim2.new(0, 14, 0, 14)
    pingIcon.BackgroundTransparency = 1
    pingIcon.Image = Icons.Ping
    pingIcon.ImageColor3 = Color3.fromRGB(255, 255, 255)
    pingIcon.LayoutOrder = 1
    pingIcon.Parent = pingFrame

    local initPing = 0
    pcall(function()
        local lp = self.Services.Players.LocalPlayer
        if lp and lp.GetNetworkPing then
            initPing = math.floor(lp:GetNetworkPing() * 1000)
        end
    end)
    if initPing <= 0 then
        pcall(function()
            local stats = self.Services.Stats or getService("Stats")
            local perf = stats:FindFirstChild("PerformanceStats")
            local pingItem = perf and perf:FindFirstChild("Ping")
            if pingItem then
                initPing = math.floor(pingItem:GetValue())
            end
        end)
    end
    if initPing <= 0 then
        pcall(function()
            local stats = self.Services.Stats or getService("Stats")
            local net = stats:FindFirstChild("Network")
            local ssi = net and net:FindFirstChild("ServerStatsItem")
            local dp = ssi and ssi:FindFirstChild("Data Ping")
            if dp then
                initPing = math.floor(dp:GetValue())
            end
        end)
    end

    local pingLbl = Instance.new("TextLabel")
    pingLbl.Name = "PingLabel"
    pingLbl.Text = string.format("%d ms", initPing)
    pingLbl.Font = Enum.Font.GothamMedium
    pingLbl.TextSize = 12
    pingLbl.TextColor3 = Color3.fromRGB(205, 210, 220)
    pingLbl.Size = UDim2.new(0, 0, 1, 0)
    pingLbl.AutomaticSize = Enum.AutomaticSize.X
    pingLbl.BackgroundTransparency = 1
    pingLbl.LayoutOrder = 2
    pingLbl.Parent = pingFrame
    self.State.WatermarkPingLabel = pingLbl
    self.State.WatermarkLabel = fpsLbl
    local wmDragging = false
    local wmDragStart = Vector3.new(0, 0, 0)
    local wmStartPos = UDim2.new()
    local wmHasMoved = false
    local isHovered = false
    watermark.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            wmDragging = true
            wmDragStart = input.Position
            wmStartPos = watermark.Position
            wmHasMoved = false
            self.Services.TweenService:Create(wmScale, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Scale = 0.98
            }):Play()
            local conn
            conn = input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    wmDragging = false
                    if conn then
                        conn:Disconnect()
                    end
                    self.Services.TweenService:Create(wmScale, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Scale = isHovered and 1.05 or 1.0
                    }):Play()
                    if not wmHasMoved then
                        self:ToggleMenu()
                    end
                end
            end)
        end
    end)
    local dragMoveConn = self.Services.UserInputService.InputChanged:Connect(function(input)
        if wmDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - wmDragStart
            if delta.Magnitude > 4 then
                wmHasMoved = true
            end
            if wmHasMoved then
                watermark.Position = UDim2.new(
                    wmStartPos.X.Scale,
                    wmStartPos.X.Offset + delta.X,
                    wmStartPos.Y.Scale,
                    wmStartPos.Y.Offset + delta.Y
                )
            end
        end
    end)
    table.insert(self.State.Connections, dragMoveConn)
    watermark.MouseEnter:Connect(function()
        isHovered = true
        if not wmDragging then
            self.Services.TweenService:Create(wmScale, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Scale = 1.05
            }):Play()
        end
    end)
    watermark.MouseLeave:Connect(function()
        isHovered = false
        if not wmDragging then
            self.Services.TweenService:Create(wmScale, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Scale = 1.0
            }):Play()
        end
    end)
    self:DetectDevice()
    local winSize, shadowSize = self:GetAdaptiveWindowSize()
    self.State.WindowSize = winSize
    local shadow = Instance.new("ImageLabel")
    shadow.Name = "DropShadow"
    shadow.AnchorPoint = Vector2.new(0.5, 0.5)
    shadow.Position = UDim2.new(0.5, 0, 0.5, 0)
    shadow.Size = shadowSize
    shadow.BackgroundTransparency = 1
    shadow.Image = "rbxassetid://6014261993"
    shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
    shadow.ImageTransparency = 0.35
    shadow.ScaleType = Enum.ScaleType.Slice
    shadow.SliceCenter = Rect.new(49, 49, 450, 450)
    shadow.ZIndex = 8
    shadow.Visible = false
    shadow.Parent = screen
    self.State.Shadow = shadow

    local shadowScale = Instance.new("UIScale")
    shadowScale.Name = "ShadowScale"
    shadowScale.Scale = self:GetMobileScale()
    shadowScale.Parent = shadow
    self.State.ShadowScale = shadowScale

    local main = Instance.new("Frame")
    main.Name = "MainFrame"
    main.AnchorPoint = Vector2.new(0.5, 0.5)
    main.Position = UDim2.new(0.5, 0, 0.5, 0)
    main.Size = self.State.WindowSize
    main.BackgroundColor3 = self.Theme.MainBg
    main.BorderSizePixel = 0
    main.ClipsDescendants = false
    main.ZIndex = 10
    main.Visible = false
    main.Parent = screen
    self.State.MainFrame = main
    self:Corner(main, 14)
    self.State.MainStroke = self:Stroke(main, self.Theme.Border, 1)

    local mainScale = Instance.new("UIScale")
    mainScale.Name = "MainScale"
    mainScale.Scale = self:GetMobileScale()
    mainScale.Parent = main
    self.State.MainScale = mainScale

    local topbar = Instance.new("Frame")
    topbar.Name = "TopBar"
    topbar.Size = UDim2.new(1, 0, 0, 48)
    topbar.BackgroundColor3 = self.Theme.TopBarBg
    topbar.BorderSizePixel = 0
    topbar.ZIndex = 20
    topbar.Parent = main
    self.State.TopBar = topbar
    self:Corner(topbar, 14)

    local topGrad = Instance.new("UIGradient")
    topGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(25, 21, 36)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(18, 16, 26)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(13, 12, 18))
    })
    topGrad.Rotation = 90
    topGrad.Parent = topbar

    local topFiller = Instance.new("Frame")
    topFiller.Name = "TopFiller"
    topFiller.Position = UDim2.new(0, 0, 1, -14)
    topFiller.Size = UDim2.new(1, 0, 0, 14)
    topFiller.BackgroundColor3 = self.Theme.TopBarBg
    topFiller.BorderSizePixel = 0
    topFiller.ZIndex = 20
    topFiller.Parent = topbar

    local topFillerGrad = Instance.new("UIGradient")
    topFillerGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(18, 16, 26)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(13, 12, 18))
    })
    topFillerGrad.Rotation = 90
    topFillerGrad.Parent = topFiller

    local topDivider = Instance.new("Frame")
    topDivider.Name = "TopDivider"
    topDivider.Size = UDim2.new(1, 0, 0, 1)
    topDivider.Position = UDim2.new(0, 0, 1, -1)
    topDivider.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    topDivider.BorderSizePixel = 0
    topDivider.ZIndex = 21
    topDivider.Parent = topbar

    local topDivGrad = Instance.new("UIGradient")
    topDivGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, self.Theme.Accent),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(200, 160, 255)),
        ColorSequenceKeypoint.new(1, self.Theme.Accent)
    })
    topDivGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.9),
        NumberSequenceKeypoint.new(0.2, 0.25),
        NumberSequenceKeypoint.new(0.5, 0.05),
        NumberSequenceKeypoint.new(0.8, 0.25),
        NumberSequenceKeypoint.new(1, 0.9)
    })
    topDivGrad.Parent = topDivider

    local topLogo = Instance.new("ImageLabel")
    topLogo.Name = "TopBarLogo"
    topLogo.AnchorPoint = Vector2.new(0, 0.5)
    topLogo.Position = UDim2.new(0, 12, 0.5, 0)
    topLogo.Size = UDim2.new(0, 22, 0, 22)
    topLogo.BackgroundTransparency = 1
    topLogo.Image = logoAsset
    topLogo.ScaleType = Enum.ScaleType.Fit
    topLogo.ZIndex = 23
    topLogo.Parent = topbar

    local logoShadow = Instance.new("TextLabel")
    logoShadow.Name = "LogoShadow"
    logoShadow.Position = UDim2.new(0, 40, 0.5, 1)
    logoShadow.AnchorPoint = Vector2.new(0, 0.5)
    logoShadow.Size = UDim2.new(0, 130, 0, 26)
    logoShadow.BackgroundTransparency = 1
    logoShadow.Font = Enum.Font.GothamBold
    logoShadow.Text = "DYNAMIC"
    logoShadow.TextColor3 = self.Theme.Accent
    logoShadow.TextTransparency = 0.5
    logoShadow.TextSize = 17
    logoShadow.TextXAlignment = Enum.TextXAlignment.Left
    logoShadow.ZIndex = 22
    logoShadow.Parent = topbar

    local logoLabel = Instance.new("TextLabel")
    logoLabel.Name = "LogoLabel"
    logoLabel.Position = UDim2.new(0, 40, 0.5, 0)
    logoLabel.AnchorPoint = Vector2.new(0, 0.5)
    logoLabel.Size = UDim2.new(0, 130, 0, 26)
    logoLabel.BackgroundTransparency = 1
    logoLabel.Font = Enum.Font.GothamBold
    logoLabel.Text = "DYNAMIC"
    logoLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    logoLabel.TextSize = 17
    logoLabel.TextXAlignment = Enum.TextXAlignment.Left
    logoLabel.ZIndex = 23
    logoLabel.Parent = topbar

    local logoGlow = Instance.new("UIStroke")
    logoGlow.Color = Color3.fromRGB(255, 255, 255)
    logoGlow.Transparency = 0.65
    logoGlow.Thickness = 1.2
    logoGlow.Parent = logoLabel

    self.State.CurrentConfigName = self.State.CurrentConfigName or "Default"
    local cfgPill = Instance.new("TextButton")
    cfgPill.Name = "ConfigPill"
    cfgPill.Position = UDim2.new(0, 140, 0.5, 0)
    cfgPill.AnchorPoint = Vector2.new(0, 0.5)
    cfgPill.Size = UDim2.new(0, 108, 0, 26)
    cfgPill.BackgroundColor3 = Color3.fromRGB(24, 24, 32)
    cfgPill.AutoButtonColor = false
    cfgPill.Text = ""
    cfgPill.ZIndex = 23
    cfgPill.Parent = topbar
    self:Corner(cfgPill, 7)
    local cfgPillStroke = self:Stroke(cfgPill, Color3.fromRGB(42, 42, 58), 1)

    local cfgIcon = Instance.new("ImageLabel")
    cfgIcon.Name = "ConfigIcon"
    cfgIcon.Size = UDim2.new(0, 13, 0, 13)
    cfgIcon.Position = UDim2.new(0, 7, 0.5, -6.5)
    cfgIcon.BackgroundTransparency = 1
    cfgIcon.Image = Icons.Config
    cfgIcon.ImageColor3 = Color3.fromRGB(180, 185, 205)
    cfgIcon.ZIndex = 24
    cfgIcon.Parent = cfgPill

    local cfgLabel = Instance.new("TextLabel")
    cfgLabel.Name = "CurrentConfigLabel"
    cfgLabel.Position = UDim2.new(0, 24, 0, 0)
    cfgLabel.Size = UDim2.new(1, -40, 1, 0)
    cfgLabel.BackgroundTransparency = 1
    cfgLabel.Font = Enum.Font.GothamMedium
    cfgLabel.Text = self.State.CurrentConfigName
    cfgLabel.TextColor3 = Color3.fromRGB(225, 230, 240)
    cfgLabel.TextSize = 11
    cfgLabel.TextXAlignment = Enum.TextXAlignment.Left
    cfgLabel.TextTruncate = Enum.TextTruncate.AtEnd
    cfgLabel.ZIndex = 24
    cfgLabel.Parent = cfgPill
    self.State.CurrentConfigLabel = cfgLabel

    local cfgArrow = Instance.new("TextLabel")
    cfgArrow.Name = "ArrowLabel"
    cfgArrow.Position = UDim2.new(1, -15, 0, 0)
    cfgArrow.Size = UDim2.new(0, 12, 1, 0)
    cfgArrow.BackgroundTransparency = 1
    cfgArrow.Font = Enum.Font.GothamBold
    cfgArrow.Text = "▼"
    cfgArrow.TextColor3 = Color3.fromRGB(150, 155, 175)
    cfgArrow.TextSize = 10
    cfgArrow.ZIndex = 24
    cfgArrow.Parent = cfgPill

    cfgPill.MouseEnter:Connect(function()
        self:Tween(cfgPill, { BackgroundColor3 = Color3.fromRGB(30, 30, 42) }, 0.15)
        self:Tween(cfgPillStroke, { Color = self.Theme.Accent }, 0.15)
    end)
    cfgPill.MouseLeave:Connect(function()
        self:Tween(cfgPill, { BackgroundColor3 = Color3.fromRGB(24, 24, 32) }, 0.15)
        self:Tween(cfgPillStroke, { Color = Color3.fromRGB(42, 42, 58) }, 0.15)
    end)

    local cfgDropdown = Instance.new("Frame")
    cfgDropdown.Name = "ConfigDropdown"
    cfgDropdown.Position = UDim2.new(0, 140, 0, 50)
    cfgDropdown.Size = UDim2.new(0, 140, 0, 0)
    cfgDropdown.BackgroundColor3 = Color3.fromRGB(18, 18, 25)
    cfgDropdown.BorderSizePixel = 0
    cfgDropdown.ClipsDescendants = true
    cfgDropdown.ZIndex = 80
    cfgDropdown.Visible = false
    cfgDropdown.Parent = main
    self:Corner(cfgDropdown, 8)
    self:Stroke(cfgDropdown, Color3.fromRGB(45, 45, 62), 1)

    local cfgDropShadow = Instance.new("ImageLabel")
    cfgDropShadow.Name = "DropdownShadow"
    cfgDropShadow.AnchorPoint = Vector2.new(0.5, 0.5)
    cfgDropShadow.Position = UDim2.new(0.5, 0, 0.5, 0)
    cfgDropShadow.Size = UDim2.new(1, 20, 1, 20)
    cfgDropShadow.BackgroundTransparency = 1
    cfgDropShadow.Image = "rbxassetid://6014261993"
    cfgDropShadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
    cfgDropShadow.ImageTransparency = 0.4
    cfgDropShadow.ScaleType = Enum.ScaleType.Slice
    cfgDropShadow.SliceCenter = Rect.new(49, 49, 450, 450)
    cfgDropShadow.ZIndex = 79
    cfgDropShadow.Parent = cfgDropdown

    local cfgScroll = Instance.new("ScrollingFrame")
    cfgScroll.Name = "ConfigsList"
    cfgScroll.Position = UDim2.new(0, 2, 0, 2)
    cfgScroll.Size = UDim2.new(1, -4, 1, -4)
    cfgScroll.BackgroundTransparency = 1
    cfgScroll.BorderSizePixel = 0
    cfgScroll.ScrollBarThickness = 3
    cfgScroll.ScrollBarImageColor3 = self.Theme.Accent
    cfgScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    cfgScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
    cfgScroll.ZIndex = 81
    cfgScroll.Parent = cfgDropdown

    local cfgScrollPad = Instance.new("UIPadding")
    cfgScrollPad.PaddingTop = UDim.new(0, 4)
    cfgScrollPad.PaddingBottom = UDim.new(0, 4)
    cfgScrollPad.PaddingLeft = UDim.new(0, 4)
    cfgScrollPad.PaddingRight = UDim.new(0, 4)
    cfgScrollPad.Parent = cfgScroll

    local cfgLayout = Instance.new("UIListLayout")
    cfgLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    cfgLayout.Padding = UDim.new(0, 4)
    cfgLayout.SortOrder = Enum.SortOrder.LayoutOrder
    cfgLayout.Parent = cfgScroll

    local closeTopConfigDropdown
    local refreshTopConfigDropdown
    local openTopConfigDropdown

    closeTopConfigDropdown = function()
        if not cfgDropdown.Visible then return end
        local tw = self:Tween(cfgDropdown, { Size = UDim2.new(0, 140, 0, 0), BackgroundTransparency = 1 }, 0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        tw.Completed:Connect(function()
            if cfgDropdown.Size.Y.Offset <= 4 then
                cfgDropdown.Visible = false
            end
        end)
    end

    refreshTopConfigDropdown = function()
        for _, ch in ipairs(cfgScroll:GetChildren()) do
            if ch:IsA("TextButton") or ch:IsA("TextLabel") then
                ch:Destroy()
            end
        end
        local configs = self:GetConfigsList()
        local allItems = {}
        for _, c in ipairs(configs) do
            if c:lower() ~= "default" then
                table.insert(allItems, c)
            end
        end
        if #allItems == 0 then
            table.insert(allItems, "Default")
        end

        if #allItems == 0 then
            local emptyLbl = Instance.new("TextLabel")
            emptyLbl.Size = UDim2.new(1, -8, 0, 24)
            emptyLbl.BackgroundTransparency = 1
            emptyLbl.Font = Enum.Font.GothamMedium
            emptyLbl.Text = "Нет сохранённых конфигов"
            emptyLbl.TextColor3 = Color3.fromRGB(120, 125, 140)
            emptyLbl.TextSize = 10
            emptyLbl.ZIndex = 82
            emptyLbl.Parent = cfgScroll
            return
        end

        for idx, cName in ipairs(allItems) do
            local itemBtn = Instance.new("TextButton")
            itemBtn.Name = "CfgItem_" .. idx
            itemBtn.Size = UDim2.new(1, -6, 0, 24)
            local isCur = (cfgLabel.Text == cName)
            itemBtn.BackgroundColor3 = isCur and Color3.fromRGB(34, 34, 48) or Color3.fromRGB(22, 22, 30)
            itemBtn.Text = ""
            itemBtn.AutoButtonColor = false
            itemBtn.ZIndex = 82
            itemBtn.Parent = cfgScroll
            self:Corner(itemBtn, 6)

            self:Stroke(itemBtn, isCur and self.Theme.Accent or Color3.fromRGB(34, 34, 46), 1)

            local itemLbl = Instance.new("TextLabel")
            itemLbl.Position = UDim2.new(0, 8, 0, 0)
            itemLbl.Size = UDim2.new(1, -12, 1, 0)
            itemLbl.BackgroundTransparency = 1
            itemLbl.Font = isCur and Enum.Font.GothamBold or Enum.Font.GothamMedium
            itemLbl.Text = cName
            itemLbl.TextColor3 = isCur and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(175, 180, 195)
            itemLbl.TextSize = 10
            itemLbl.TextXAlignment = Enum.TextXAlignment.Left
            itemLbl.TextTruncate = Enum.TextTruncate.AtEnd
            itemLbl.ZIndex = 83
            itemLbl.Parent = itemBtn

            itemBtn.MouseEnter:Connect(function()
                if cfgLabel.Text ~= cName then
                    self:Tween(itemBtn, { BackgroundColor3 = Color3.fromRGB(28, 28, 38) }, 0.15)
                end
            end)
            itemBtn.MouseLeave:Connect(function()
                if cfgLabel.Text ~= cName then
                    self:Tween(itemBtn, { BackgroundColor3 = Color3.fromRGB(22, 22, 30) }, 0.15)
                end
            end)
            itemBtn.MouseButton1Click:Connect(function()
                cfgLabel.Text = cName
                self.State.CurrentConfigName = cName
                closeTopConfigDropdown()
                local ok, msg = self:LoadConfig(cName)
                if ok then
                    self:Notify("Config", "Загружен: " .. cName, 2)
                else
                    self:Notify("Config", "Применён: " .. cName, 2)
                end
            end)
        end
    end

    openTopConfigDropdown = function()
        if self.State.SearchDropdown then
            self.State.SearchDropdown.Visible = false
        end
        refreshTopConfigDropdown()
        cfgDropdown.Size = UDim2.new(0, 140, 0, 0)
        cfgDropdown.BackgroundTransparency = 1
        cfgDropdown.Visible = true
        self:Tween(cfgDropdown, { Size = UDim2.new(0, 140, 0, 140), BackgroundTransparency = 0 }, 0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    end

    cfgPill.MouseButton1Click:Connect(function()
        if cfgDropdown.Visible and cfgDropdown.Size.Y.Offset > 10 then
            closeTopConfigDropdown()
        else
            openTopConfigDropdown()
        end
    end)

    local cfgOutsideConn = self.Services.UserInputService.InputBegan:Connect(function(input)
        if not cfgDropdown.Visible or cfgDropdown.Size.Y.Offset <= 10 then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            local mPos = input.Position
            local dPos = cfgDropdown.AbsolutePosition
            local dSize = cfgDropdown.AbsoluteSize
            local pPos = cfgPill.AbsolutePosition
            local pSize = cfgPill.AbsoluteSize
            local inDrop = (mPos.X >= dPos.X and mPos.X <= dPos.X + dSize.X and mPos.Y >= dPos.Y and mPos.Y <= dPos.Y + dSize.Y)
            local inPill = (mPos.X >= pPos.X and mPos.X <= pPos.X + pSize.X and mPos.Y >= pPos.Y and mPos.Y <= pPos.Y + pSize.Y)
            if not inDrop and not inPill then
                closeTopConfigDropdown()
            end
        end
    end)
    table.insert(self.State.Connections, cfgOutsideConn)

    local closeBtn = Instance.new("ImageButton")
    closeBtn.Name = "CloseBtn"
    closeBtn.Size = UDim2.new(0, 24, 0, 24)
    closeBtn.Position = UDim2.new(1, -10, 0.5, 0)
    closeBtn.AnchorPoint = Vector2.new(1, 0.5)
    closeBtn.BackgroundColor3 = Color3.fromRGB(24, 24, 32)
    closeBtn.Image = Icons.Close
    closeBtn.ImageColor3 = self.Theme.TextDim
    closeBtn.AutoButtonColor = false
    closeBtn.ZIndex = 23
    closeBtn.Parent = topbar
    self:Corner(closeBtn, 7)
    self:Stroke(closeBtn, self.Theme.Border, 1)

    closeBtn.MouseEnter:Connect(function()
        self:Tween(closeBtn, { BackgroundColor3 = Color3.fromRGB(220, 50, 70), ImageColor3 = Color3.fromRGB(255, 255, 255) }, 0.2)
    end)
    closeBtn.MouseLeave:Connect(function()
        self:Tween(closeBtn, { BackgroundColor3 = Color3.fromRGB(24, 24, 32), ImageColor3 = self.Theme.TextDim }, 0.2)
    end)
    closeBtn.MouseButton1Click:Connect(function()
        self:ToggleMenu(false)
    end)

    local searchFrame = Instance.new("Frame")
    searchFrame.Name = "SearchFrame"
    searchFrame.Position = UDim2.new(1, -38, 0.5, 0)
    searchFrame.AnchorPoint = Vector2.new(1, 0.5)
    searchFrame.Size = UDim2.new(0, 125, 0, 24)
    searchFrame.BackgroundColor3 = Color3.fromRGB(22, 22, 30)
    searchFrame.BorderSizePixel = 0
    searchFrame.ZIndex = 23
    searchFrame.Parent = topbar
    self:Corner(searchFrame, 6)
    self:Stroke(searchFrame, Color3.fromRGB(38, 38, 52), 1)

    local searchIcon = Instance.new("ImageLabel")
    searchIcon.Name = "SearchIcon"
    searchIcon.Position = UDim2.new(0, 7, 0.5, -5.5)
    searchIcon.Size = UDim2.new(0, 11, 0, 11)
    searchIcon.BackgroundTransparency = 1
    searchIcon.Image = Icons.Search
    searchIcon.ImageColor3 = self.Theme.TextDim
    searchIcon.ZIndex = 24
    searchIcon.Parent = searchFrame

    local searchBox = Instance.new("TextBox")
    searchBox.Name = "SearchBox"
    searchBox.Position = UDim2.new(0, 23, 0, 0)
    searchBox.Size = UDim2.new(1, -27, 1, 0)
    searchBox.BackgroundTransparency = 1
    searchBox.Font = Enum.Font.GothamMedium
    searchBox.PlaceholderText = "Поиск..."
    searchBox.PlaceholderColor3 = self.Theme.TextMuted
    searchBox.Text = ""
    searchBox.TextColor3 = self.Theme.TextPrimary
    searchBox.TextSize = 10
    searchBox.TextXAlignment = Enum.TextXAlignment.Left
    searchBox.ClearTextOnFocus = false
    searchBox.ZIndex = 24
    searchBox.Parent = searchFrame
    self.State.SearchBox = searchBox

    local searchDropdown = Instance.new("Frame")
    searchDropdown.Name = "SearchDropdown"
    searchDropdown.Position = UDim2.new(1, -163, 0, 48)
    searchDropdown.Size = UDim2.new(0, 125, 0, 200)
    searchDropdown.BackgroundColor3 = Color3.fromRGB(20, 20, 26)
    searchDropdown.BorderSizePixel = 0
    searchDropdown.ZIndex = 80
    searchDropdown.Visible = false
    searchDropdown.Parent = main
    self:Corner(searchDropdown, 8)
    self:Stroke(searchDropdown, self.Theme.Border, 1)
    self.State.SearchDropdown = searchDropdown

    local searchDropShadow = Instance.new("ImageLabel")
    searchDropShadow.Name = "DropdownShadow"
    searchDropShadow.AnchorPoint = Vector2.new(0.5, 0.5)
    searchDropShadow.Position = UDim2.new(0.5, 0, 0.5, 0)
    searchDropShadow.Size = UDim2.new(1, 24, 1, 24)
    searchDropShadow.BackgroundTransparency = 1
    searchDropShadow.Image = "rbxassetid://6014261993"
    searchDropShadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
    searchDropShadow.ImageTransparency = 0.4
    searchDropShadow.ScaleType = Enum.ScaleType.Slice
    searchDropShadow.SliceCenter = Rect.new(49, 49, 450, 450)
    searchDropShadow.ZIndex = 79
    searchDropShadow.Parent = searchDropdown

    local searchHeader = Instance.new("Frame")
    searchHeader.Name = "SearchHeader"
    searchHeader.Size = UDim2.new(1, 0, 0, 26)
    searchHeader.BackgroundTransparency = 1
    searchHeader.ZIndex = 81
    searchHeader.Parent = searchDropdown

    local searchHeaderLbl = Instance.new("TextLabel")
    searchHeaderLbl.Position = UDim2.new(0, 10, 0, 0)
    searchHeaderLbl.Size = UDim2.new(1, -20, 1, 0)
    searchHeaderLbl.BackgroundTransparency = 1
    searchHeaderLbl.Font = Enum.Font.GothamMedium
    searchHeaderLbl.Text = "Результаты поиска"
    searchHeaderLbl.TextColor3 = self.Theme.TextMuted
    searchHeaderLbl.TextSize = 10
    searchHeaderLbl.TextXAlignment = Enum.TextXAlignment.Left
    searchHeaderLbl.ZIndex = 81
    searchHeaderLbl.Parent = searchHeader

    local searchDivider = Instance.new("Frame")
    searchDivider.Size = UDim2.new(1, 0, 0, 1)
    searchDivider.Position = UDim2.new(0, 0, 1, -1)
    searchDivider.BackgroundColor3 = self.Theme.Border
    searchDivider.BorderSizePixel = 0
    searchDivider.ZIndex = 81
    searchDivider.Parent = searchHeader

    local searchScroll = Instance.new("ScrollingFrame")
    searchScroll.Name = "ResultsList"
    searchScroll.Position = UDim2.new(0, 4, 0, 28)
    searchScroll.Size = UDim2.new(1, -8, 1, -32)
    searchScroll.BackgroundTransparency = 1
    searchScroll.BorderSizePixel = 0
    searchScroll.ScrollBarThickness = 3
    searchScroll.ScrollBarImageColor3 = self.Theme.Accent
    searchScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    searchScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
    searchScroll.ZIndex = 81
    searchScroll.Parent = searchDropdown

    local searchLayout = Instance.new("UIListLayout")
    searchLayout.Padding = UDim.new(0, 3)
    searchLayout.SortOrder = Enum.SortOrder.LayoutOrder
    searchLayout.Parent = searchScroll

    local function performGlobalSearch()
        local rawQ = searchBox.Text
        local q = rawQ:lower():gsub("^%s+", ""):gsub("%s+$", "")
        for _, ch in ipairs(searchScroll:GetChildren()) do
            if ch:IsA("TextButton") or ch:IsA("Frame") or ch:IsA("TextLabel") then
                ch:Destroy()
            end
        end
        if q == "" then
            searchDropdown.Visible = false
            for _, tabFrame in pairs(self.State.Tabs) do
                for _, obj in ipairs(tabFrame:GetDescendants()) do
                    if obj:IsA("Frame") and obj.Name:find("^Card_") then
                        obj.Visible = true
                    end
                end
            end
            return
        end
        local matches = {}
        local tabOrder = { "Main", "Trade", "Auto Trade", "Settings" }
        for _, tabName in ipairs(tabOrder) do
            local tabFrame = self.State.Tabs[tabName]
            if tabFrame then
                for _, obj in ipairs(tabFrame:GetDescendants()) do
                    if obj:IsA("Frame") and obj.Name:find("^Card_") then
                        local cardHeader = obj:FindFirstChild("CardHeader")
                        local titleObj = cardHeader and cardHeader:FindFirstChild("CardTitle")
                        local cardTitle = titleObj and titleObj:IsA("TextLabel") and titleObj.Text or obj.Name:gsub("^Card_", "")
                        local matched = false
                        local matchedSub = nil
                        local tabAliases = {
                            Main = "main главная player server jobid join rejoin hop ping fps игрок сервер",
                            Trade = "трейд booth лавка стенд esp index бинд bind copy watchlist seller продавец webhook вебхук anti afk rejoin hop",
                            ["Auto Trade"] = "авто трейд auto buy sell покупка продажа лимит budget tracker трекер ошибки errors hop таймер pin пин",
                            Settings = "настройки конфиги configs autoload keybinds watermark intro menu unload fast load fps",
                        }
                        local aliasText = tabAliases[tabName] or ""
                        if tabName:lower():find(q, 1, true) or aliasText:find(q, 1, true) then
                            matched = true
                        elseif cardTitle:lower():find(q, 1, true) then
                            matched = true
                        else
                            for _, desc in ipairs(obj:GetDescendants()) do
                                if desc:IsA("TextLabel") and desc ~= titleObj and desc.Text:lower():find(q, 1, true) then
                                    matched = true
                                    matchedSub = desc.Text
                                    break
                                end
                            end
                        end
                        if matched then
                            table.insert(matches, {
                                Tab = tabName,
                                Card = obj,
                                Title = cardTitle,
                                Sub = matchedSub
                            })
                        end
                        if tabName == self.Config.ActiveTab then
                            obj.Visible = matched
                        end
                    end
                end
            end
        end
        searchDropdown.Visible = true
        searchHeaderLbl.Text = "Найдено: " .. #matches
        if #matches == 0 then
            local emptyLbl = Instance.new("TextLabel")
            emptyLbl.Size = UDim2.new(1, 0, 0, 36)
            emptyLbl.BackgroundTransparency = 1
            emptyLbl.Font = Enum.Font.GothamMedium
            emptyLbl.Text = "Ничего не найдено"
            emptyLbl.TextColor3 = self.Theme.TextMuted
            emptyLbl.TextSize = 11
            emptyLbl.ZIndex = 82
            emptyLbl.Parent = searchScroll
        else
            for idx, item in ipairs(matches) do
                local itemBtn = Instance.new("TextButton")
                itemBtn.Name = "Result_" .. idx
                itemBtn.Size = UDim2.new(1, 0, 0, 30)
                itemBtn.BackgroundColor3 = Color3.fromRGB(26, 26, 34)
                itemBtn.BorderSizePixel = 0
                itemBtn.Text = ""
                itemBtn.AutoButtonColor = false
                itemBtn.ZIndex = 82
                itemBtn.Parent = searchScroll
                self:Corner(itemBtn, 6)

                local badge = Instance.new("Frame")
                badge.Size = UDim2.new(0, 48, 0, 16)
                badge.Position = UDim2.new(0, 6, 0.5, -8)
                badge.BackgroundColor3 = Color3.fromRGB(38, 38, 50)
                badge.BorderSizePixel = 0
                badge.ZIndex = 83
                badge.Parent = itemBtn
                self:Corner(badge, 4)

                local badgeLbl = Instance.new("TextLabel")
                badgeLbl.Size = UDim2.new(1, 0, 1, 0)
                badgeLbl.BackgroundTransparency = 1
                badgeLbl.Font = Enum.Font.GothamBold
                badgeLbl.Text = TabTitles[item.Tab] or item.Tab
                badgeLbl.TextColor3 = self.Theme.Accent
                badgeLbl.TextSize = 10
                badgeLbl.ZIndex = 84
                badgeLbl.Parent = badge

                local titleLbl = Instance.new("TextLabel")
                titleLbl.Position = UDim2.new(0, 58, 0, 0)
                titleLbl.Size = UDim2.new(1, -62, 1, 0)
                titleLbl.BackgroundTransparency = 1
                titleLbl.Font = Enum.Font.GothamMedium
                titleLbl.Text = item.Sub and (item.Title .. " > " .. item.Sub) or item.Title
                titleLbl.TextColor3 = self.Theme.TextPrimary
                titleLbl.TextSize = 10
                titleLbl.TextTruncate = Enum.TextTruncate.AtEnd
                titleLbl.TextXAlignment = Enum.TextXAlignment.Left
                titleLbl.ZIndex = 83
                titleLbl.Parent = itemBtn

                itemBtn.MouseEnter:Connect(function()
                    self:Tween(itemBtn, { BackgroundColor3 = self.Theme.CardHover }, 0.15)
                end)
                itemBtn.MouseLeave:Connect(function()
                    self:Tween(itemBtn, { BackgroundColor3 = Color3.fromRGB(26, 26, 34) }, 0.15)
                end)
                itemBtn.MouseButton1Click:Connect(function()
                    searchDropdown.Visible = false
                    searchBox.Text = ""
                    self:SwitchTab(item.Tab)
                    task.spawn(function()
                        task.wait(0.05)
                        local page = self.State.Tabs[item.Tab]
                        if page and page:IsA("ScrollingFrame") and item.Card then
                            local cardY = item.Card.AbsolutePosition.Y - page.AbsolutePosition.Y + page.CanvasPosition.Y
                            page.CanvasPosition = Vector2.new(0, math.clamp(cardY - 20, 0, 99999))
                            local stroke = item.Card:FindFirstChildOfClass("UIStroke")
                            if stroke then
                                local origColor = stroke.Color
                                local origThick = stroke.Thickness
                                stroke.Color = self.Theme.AccentGlow
                                stroke.Thickness = 2
                                task.wait(1.2)
                                self:Tween(stroke, { Color = origColor, Thickness = origThick }, 0.4)
                            end
                        end
                    end)
                end)
            end
        end
    end

    searchBox:GetPropertyChangedSignal("Text"):Connect(performGlobalSearch)
    searchBox.FocusLost:Connect(function(enterPressed)
        if not enterPressed then
            task.delay(0.25, function()
                if not searchBox:IsFocused() then
                    searchDropdown.Visible = false
                end
            end)
        end
    end)

    local sidebar = Instance.new("Frame")
    sidebar.Name = "Sidebar"
    sidebar.Position = UDim2.new(0, 0, 0, 48)
    sidebar.Size = UDim2.new(0, 128, 1, -48)
    sidebar.BackgroundColor3 = Color3.fromRGB(16, 16, 22)
    sidebar.BorderSizePixel = 0
    sidebar.ZIndex = 5
    sidebar.Parent = main
    self.State.Sidebar = sidebar

    local sideGrad = Instance.new("UIGradient")
    sideGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 18, 28)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(16, 15, 23)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 12, 17))
    })
    sideGrad.Rotation = 90
    sideGrad.Parent = sidebar

    local sidebarDivider = Instance.new("Frame")
    sidebarDivider.Name = "SidebarDivider"
    sidebarDivider.Position = UDim2.new(0, 128, 0, 48)
    sidebarDivider.Size = UDim2.new(0, 1, 1, -48)
    sidebarDivider.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    sidebarDivider.BorderSizePixel = 0
    sidebarDivider.ZIndex = 6
    sidebarDivider.Parent = main

    local sideDivGrad = Instance.new("UIGradient")
    sideDivGrad.Color = ColorSequence.new(self.Theme.Accent)
    sideDivGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.2),
        NumberSequenceKeypoint.new(0.35, 0.5),
        NumberSequenceKeypoint.new(1, 0.95)
    })
    sideDivGrad.Rotation = 90
    sideDivGrad.Parent = sidebarDivider

    local buttonsHolder = Instance.new("ScrollingFrame")
    buttonsHolder.Name = "ButtonsHolder"
    buttonsHolder.Size = UDim2.new(1, 0, 1, 0)
    buttonsHolder.BackgroundTransparency = 1
    buttonsHolder.BorderSizePixel = 0
    buttonsHolder.ScrollBarThickness = 2
    buttonsHolder.ScrollBarImageColor3 = Color3.fromRGB(45, 45, 60)
    buttonsHolder.ScrollingDirection = Enum.ScrollingDirection.Y
    buttonsHolder.CanvasSize = UDim2.new(0, 0, 0, 0)
    buttonsHolder.AutomaticCanvasSize = Enum.AutomaticSize.Y
    buttonsHolder.ZIndex = 7
    buttonsHolder.Parent = sidebar
    self.State.ButtonsHolder = buttonsHolder

    local navPad = Instance.new("UIPadding")
    navPad.PaddingLeft = UDim.new(0, 8)
    navPad.PaddingRight = UDim.new(0, 8)
    navPad.PaddingTop = UDim.new(0, 10)
    navPad.PaddingBottom = UDim.new(0, 10)
    navPad.Parent = buttonsHolder

    local navLayout = Instance.new("UIListLayout")
    navLayout.FillDirection = Enum.FillDirection.Vertical
    navLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    navLayout.VerticalAlignment = Enum.VerticalAlignment.Top
    navLayout.Padding = UDim.new(0, 5)
    navLayout.SortOrder = Enum.SortOrder.LayoutOrder
    navLayout.Parent = buttonsHolder

    local contentArea = Instance.new("Frame")
    contentArea.Name = "ContentArea"
    contentArea.Position = UDim2.new(0, 129, 0, 48)
    contentArea.Size = UDim2.new(1, -129, 1, -48)
    contentArea.BackgroundTransparency = 1
    contentArea.ClipsDescendants = true
    contentArea.ZIndex = 4
    contentArea.Parent = main


    local modalUnlock = Instance.new("TextButton")
    modalUnlock.Name = "ModalUnlock"
    modalUnlock.Size = UDim2.fromOffset(0, 0)
    modalUnlock.BackgroundTransparency = 1
    modalUnlock.Text = ""
    modalUnlock.Modal = true
    modalUnlock.Visible = false
    modalUnlock.Parent = screen
    self.State.ModalUnlock = modalUnlock

    local tabDefinitions = {
        { Name = "Main",       Title = TabTitles.Main,           Icon = Icons.TabMain,     LayoutOrder = 1 },
        { Name = "Trade",      Title = TabTitles.Trade,          Icon = Icons.TabTrade,    LayoutOrder = 2 },
        { Name = "Auto Trade", Title = TabTitles["Auto Trade"], Icon = Icons.TabAuto,     LayoutOrder = 3 },
        { Name = "Settings",   Title = TabTitles.Settings,       Icon = Icons.TabSettings, LayoutOrder = 4 },
    }

    for _, def in ipairs(tabDefinitions) do
        self:CreateTabButton(buttonsHolder, contentArea, def)
    end

    self:BuildMainTab(self.State.Tabs["Main"])
    self:BuildTradeHelperTab(self.State.Tabs["Trade"])
    self:BuildAutoTradeTab(self.State.Tabs["Auto Trade"])
    self:BuildSettingsTab(self.State.Tabs["Settings"])

    self:SwitchTab("Main")
    self:SetupWindowDragging()
    self:SetupKeybindsHUD()
    self:CheckAutoload()
    -- The engine runs in its own thread so nothing it calls can affect the rest of the window setup.
    task.spawn(function()
        local okEngine, errEngine = xpcall(function() self:StartTradeEngine() end, function(e) return tostring(e) .. " | " .. debug.traceback() end)
        if not okEngine then warn("[Dynamic Hub] engine start failed: " .. tostring(errEngine)) end
    end)

    local cam = self.Services.Workspace.CurrentCamera
    if cam then
        local vpConn = cam:GetPropertyChangedSignal("ViewportSize"):Connect(function()
            self:UpdateLayoutForDevice()
        end)
        table.insert(self.State.Connections, vpConn)
    end

    self:ApplyWindowFX()
    self:PlayIntroAnimation()
end
function Hub:PlayIntroAnimation()
    local screen = self.State.Gui
    local main = self.State.MainFrame or self.State.MainFrame
    local shadow = self.State.Shadow
    if not (screen and main) then
        if self.Config.Toggles.Watermark and self.State.Watermark then
            self:UpdateWatermarkValues()
            self.State.Watermark.Visible = true
        end
        if self.Config.Toggles.KeybindsHUD and self.State.KeybindsHUD then
            self:ToggleKeybindsHUD(true)
        end
        return
    end

    local speed = 1
    local function ITween(inst, props, dur, easeStyle, easeDir)
        return self:Tween(inst, props, (dur or 0.25) / speed, easeStyle, easeDir)
    end

    local logoAsset = self:GetLogoAsset()

    self.State.IntroActive = true
    task.delay(20, function()
        if self.State then self.State.IntroActive = false end
    end)

    local stage = Instance.new("Frame")
    stage.Name = "IntroStage"
    stage.AnchorPoint = Vector2.new(0.5, 0.5)
    stage.Position = UDim2.new(0.5, 0, 0.5, 0)
    stage.Size = UDim2.new(0, 100, 0, 100)
    stage.BackgroundColor3 = Color3.fromRGB(15, 16, 22)
    stage.BackgroundTransparency = 1
    stage.ClipsDescendants = true
    stage.ZIndex = 80
    stage.Parent = screen
    self:Corner(stage, 14)
    local stageStroke = self:Stroke(stage, Color3.fromRGB(38, 40, 54), 1.5)
    stageStroke.Transparency = 1

    local stageScale = Instance.new("UIScale")
    stageScale.Name = "IntroStageScale"
    stageScale.Scale = 1.0
    stageScale.Parent = stage

    local glow = Instance.new("ImageLabel")
    glow.Name = "AmbientGlow"
    glow.AnchorPoint = Vector2.new(0.5, 0.5)
    glow.Position = UDim2.new(0.5, 0, 0.5, 0)
    glow.Size = UDim2.new(0, 130, 0, 130)
    glow.BackgroundTransparency = 1
    glow.Image = "rbxassetid://5028857084"
    glow.ImageColor3 = Color3.fromRGB(230, 235, 255)
    glow.ImageTransparency = 1
    glow.ZIndex = 81
    glow.Parent = stage

    local logo = Instance.new("ImageLabel")
    logo.Name = "Logo"
    logo.AnchorPoint = Vector2.new(0.5, 0.5)
    logo.Position = UDim2.new(0.5, 0, 0.5, 0)
    logo.Size = UDim2.new(0, 20, 0, 20)
    logo.BackgroundTransparency = 1
    logo.Image = logoAsset
    logo.ScaleType = Enum.ScaleType.Fit
    logo.ImageTransparency = 1
    logo.ZIndex = 83
    logo.Parent = stage

    local textContainer = Instance.new("Frame")
    textContainer.Name = "TextContainer"
    textContainer.AnchorPoint = Vector2.new(0, 0.5)
    textContainer.Position = UDim2.new(0, 114, 0.5, 0)
    textContainer.Size = UDim2.new(0, 0, 0, 70)
    textContainer.BackgroundTransparency = 1
    textContainer.ClipsDescendants = true
    textContainer.ZIndex = 84
    textContainer.Parent = stage

    local titleHolder = Instance.new("Frame")
    titleHolder.Name = "TitleHolder"
    titleHolder.Position = UDim2.new(0, 6, 0, 4)
    titleHolder.Size = UDim2.new(1, -6, 0, 26)
    titleHolder.BackgroundTransparency = 1
    titleHolder.Parent = textContainer

    local titleLayout = Instance.new("UIListLayout")
    titleLayout.FillDirection = Enum.FillDirection.Horizontal
    titleLayout.SortOrder = Enum.SortOrder.LayoutOrder
    titleLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    titleLayout.Padding = UDim.new(0, 6)
    titleLayout.Parent = titleHolder

    local lblDynamic = Instance.new("TextLabel")
    lblDynamic.Name = "1_Dynamic"
    lblDynamic.LayoutOrder = 1
    lblDynamic.Size = UDim2.new(0, 96, 1, 0)
    lblDynamic.BackgroundTransparency = 1
    lblDynamic.Font = Enum.Font.GothamBold
    lblDynamic.Text = "DYNAMIC"
    lblDynamic.TextColor3 = Color3.fromRGB(255, 255, 255)
    lblDynamic.TextSize = 20
    lblDynamic.TextXAlignment = Enum.TextXAlignment.Left
    lblDynamic.Parent = titleHolder

    local lblHub = Instance.new("TextLabel")
    lblHub.Name = "2_Hub"
    lblHub.LayoutOrder = 2
    lblHub.Size = UDim2.new(0, 52, 1, 0)
    lblHub.BackgroundTransparency = 1
    lblHub.Font = Enum.Font.GothamBold
    lblHub.Text = "HUB"
    lblHub.TextColor3 = Color3.fromRGB(175, 180, 200)
    lblHub.TextSize = 20
    lblHub.TextXAlignment = Enum.TextXAlignment.Left
    lblHub.Parent = titleHolder

    local accentLine = Instance.new("Frame")
    accentLine.Name = "AccentLine"
    accentLine.Position = UDim2.new(0, 6, 0, 36)
    accentLine.Size = UDim2.new(0, 0, 0, 2)
    accentLine.BackgroundColor3 = Color3.fromRGB(240, 245, 255)
    accentLine.BorderSizePixel = 0
    accentLine.Parent = textContainer
    self:Corner(accentLine, 1)

    local lineGradient = Instance.new("UIGradient")
    lineGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(0.65, Color3.fromRGB(180, 185, 215)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(70, 75, 95))
    })
    lineGradient.Parent = accentLine

    local lblSubtitle = Instance.new("TextLabel")
    lblSubtitle.Name = "Subtitle"
    lblSubtitle.Position = UDim2.new(0, 6, 0, 44)
    lblSubtitle.Size = UDim2.new(1, -6, 0, 18)
    lblSubtitle.BackgroundTransparency = 1
    lblSubtitle.Font = Enum.Font.GothamMedium
    lblSubtitle.Text = "TRADE PLAZA  •  BLADE BALL"
    lblSubtitle.TextColor3 = Color3.fromRGB(120, 125, 145)
    lblSubtitle.TextSize = 10
    lblSubtitle.TextXAlignment = Enum.TextXAlignment.Left
    lblSubtitle.TextTransparency = 1
    lblSubtitle.Parent = textContainer

    local lblWelcome = Instance.new("TextLabel")
    lblWelcome.Name = "Welcome"
    lblWelcome.AnchorPoint = Vector2.new(0, 0.5)
    lblWelcome.Position = UDim2.new(0, 6, 0.5, 10)
    lblWelcome.Size = UDim2.new(1, -6, 0, 32)
    lblWelcome.BackgroundTransparency = 1
    lblWelcome.Font = Enum.Font.GothamBold
    local welcomeText = "Welcome"
    lblWelcome.Text = welcomeText
    lblWelcome.TextColor3 = Color3.fromRGB(255, 255, 255)
    lblWelcome.TextSize = 25
    lblWelcome.TextTruncate = Enum.TextTruncate.AtEnd
    lblWelcome.TextXAlignment = Enum.TextXAlignment.Left
    lblWelcome.TextTransparency = 1
    lblWelcome.ZIndex = 85
    lblWelcome.Parent = textContainer

    local welcomeGradient = Instance.new("UIGradient")
    welcomeGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(0.7, Color3.fromRGB(235, 240, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(180, 190, 220))
    })
    welcomeGradient.Parent = lblWelcome

    task.spawn(function()

        ITween(stage, { BackgroundTransparency = 0.05 }, 0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
        ITween(stageStroke, { Transparency = 0 }, 0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
        ITween(glow, { ImageTransparency = 0.5 }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

        ITween(logo, {
            Size = UDim2.new(0, 68, 0, 68),
            ImageTransparency = 0
        }, 0.55, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

        task.wait(0.65 / speed)

        ITween(stage, {
            Size = UDim2.new(0, 375, 0, 100)
        }, 0.65, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

        ITween(logo, {
            Position = UDim2.new(0, 52, 0.5, 0)
        }, 0.65, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

        ITween(glow, {
            Position = UDim2.new(0, 52, 0.5, 0)
        }, 0.65, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

        ITween(textContainer, {
            Size = UDim2.new(0, 250, 0, 70)
        }, 0.65, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

        task.delay(0.2 / speed, function()
            ITween(accentLine, { Size = UDim2.new(0, 230, 0, 2) }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
            ITween(lblSubtitle, { TextTransparency = 0 }, 0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
        end)

        task.wait(2.2 / speed)

        ITween(titleHolder, { Position = UDim2.new(0, 6, 0, -8) }, 0.32, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        ITween(lblDynamic, { TextTransparency = 1 }, 0.28, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        ITween(lblHub, { TextTransparency = 1 }, 0.28, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        ITween(accentLine, { Size = UDim2.new(0, 0, 0, 2), BackgroundTransparency = 1 }, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        ITween(lblSubtitle, { Position = UDim2.new(0, 6, 0, 38), TextTransparency = 1 }, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.In)

        task.wait(0.22 / speed)

        ITween(lblWelcome, {
            Position = UDim2.new(0, 6, 0.5, 0),
            TextTransparency = 0
        }, 0.42, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
        ITween(glow, { ImageTransparency = 0.35, Size = UDim2.new(0, 140, 0, 140) }, 0.42, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

        task.wait(1.1 / speed)

        ITween(logo, { ImageTransparency = 1 }, 0.28, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
        ITween(glow, { ImageTransparency = 1 }, 0.28, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
        ITween(lblWelcome, {
            Position = UDim2.new(0, 6, 0.5, -8),
            TextTransparency = 1
        }, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.In)

        local targetSize = self.State.WindowSize or UDim2.new(0, 630, 0, 480)
        local targetScale = self:GetMobileScale()
        ITween(stageScale, { Scale = targetScale }, 0.55, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
        local morphTween = ITween(stage, {
            Size = targetSize,
            BackgroundColor3 = self.Theme.MainBg
        }, 0.55, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

        task.delay(0.18 / speed, function()
            main.Visible = true
            main.BackgroundTransparency = 1
            if shadow then
                shadow.Visible = true
                shadow.ImageTransparency = 1
                ITween(shadow, { ImageTransparency = 0.35 }, 0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
            end
            ITween(main, { BackgroundTransparency = 0 }, 0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
        end)

        morphTween.Completed:Wait()
        stage:Destroy()
        self.State.IsOpen = true
        self.State.IntroActive = false
        if self.Config.Toggles.Watermark and self.State.Watermark then
            self:UpdateWatermarkValues()
            self.State.Watermark.Visible = true
        end
        if self.Config.Toggles.KeybindsHUD and self.State.KeybindsHUD then
            self:ToggleKeybindsHUD(true)
        end
    end)
end

function Hub:CreateTabButton(navContainer, contentArea, def)
    local name = def.Name
    local btn = Instance.new("TextButton")
    btn.Name = "TabBtn_" .. name
    btn.Size = UDim2.new(1, 0, 0, 36)
    btn.BackgroundColor3 = Color3.fromRGB(28, 30, 42)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.AutoButtonColor = false
    btn.LayoutOrder = def.LayoutOrder
    btn.ZIndex = 8
    btn.Parent = navContainer
    self:Corner(btn, 8)
    local btnStroke = self:Stroke(btn, Color3.fromRGB(42, 44, 60), 1)
    btnStroke.Transparency = 1

    local activeBar = Instance.new("Frame")
    activeBar.Name = "ActiveIndicator"
    activeBar.Size = UDim2.new(0, 3, 0.55, 0)
    activeBar.Position = UDim2.new(0, 4, 0.5, 0)
    activeBar.AnchorPoint = Vector2.new(0, 0.5)
    activeBar.BackgroundColor3 = self.Theme.Accent
    activeBar.BorderSizePixel = 0
    activeBar.BackgroundTransparency = 1
    activeBar.ZIndex = 9
    activeBar.Parent = btn
    self:Corner(activeBar, 2)

    local icon = Instance.new("ImageLabel")
    icon.Name = "TabIcon"
    icon.Size = UDim2.new(0, 16, 0, 16)
    icon.Position = UDim2.new(0, 14, 0.5, -8)
    icon.BackgroundTransparency = 1
    icon.Image = def.Icon or ""
    icon.ImageColor3 = Color3.fromRGB(150, 155, 175)
    icon.ZIndex = 9
    icon.Parent = btn

    local title = Instance.new("TextLabel")
    title.Name = "TabTitle"
    title.Position = UDim2.new(0, 38, 0, 0)
    title.Size = UDim2.new(1, -42, 1, 0)
    title.BackgroundTransparency = 1
    title.Font = Enum.Font.GothamMedium
    title.Text = def.Title or name
    title.TextColor3 = Color3.fromRGB(150, 155, 175)
    title.TextSize = 12
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.ZIndex = 9
    title.Parent = btn

    local page = Instance.new("ScrollingFrame")
    page.Name = "Page_" .. name
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 4
    page.ScrollBarImageColor3 = self.Theme.Accent
    page.Visible = false
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.ZIndex = 5
    page.Parent = contentArea

    local pagePad = Instance.new("UIPadding")
    pagePad.PaddingTop = UDim.new(0, 12)
    pagePad.PaddingBottom = UDim.new(0, 14)
    pagePad.PaddingLeft = UDim.new(0, 14)
    pagePad.PaddingRight = UDim.new(0, 14)
    pagePad.Parent = page

    local pageLayout = Instance.new("UIListLayout")
    pageLayout.Padding = UDim.new(0, 10)
    pageLayout.SortOrder = Enum.SortOrder.LayoutOrder
    pageLayout.Parent = page

    btn.MouseEnter:Connect(function()
        if self.Config.ActiveTab ~= name then
            self:Tween(btn, { BackgroundTransparency = 0.8 }, 0.15)
            self:Tween(title, { TextColor3 = Color3.fromRGB(225, 230, 245) }, 0.15)
            self:Tween(icon, { ImageColor3 = Color3.fromRGB(225, 230, 245) }, 0.15)
        end
    end)
    btn.MouseLeave:Connect(function()
        if self.Config.ActiveTab ~= name then
            self:Tween(btn, { BackgroundTransparency = 1 }, 1)
            self:Tween(title, { TextColor3 = Color3.fromRGB(150, 155, 175) }, 0.15)
            self:Tween(icon, { ImageColor3 = Color3.fromRGB(150, 155, 175) }, 0.15)
        end
    end)
    btn.MouseButton1Click:Connect(function()
        self:SwitchTab(name)
    end)

    self.State.Tabs[name] = page
    self.State.TabButtons[name] = {
        Button = btn,
        Stroke = btnStroke,
        ActiveBar = activeBar,
        Icon = icon,
        Title = title,
        LayoutOrder = def.LayoutOrder
    }
end

function Hub:PlayTabTransition(page)
    local area = page and page.Parent
    if not (area and area:IsA("GuiObject")) then return end
    local cover = area:FindFirstChild("TabFadeCover")
    if not cover then
        cover = Instance.new("Frame")
        cover.Name = "TabFadeCover"
        cover.Size = UDim2.new(1, 0, 1, -14)
        cover.BorderSizePixel = 0
        cover.Active = false
        cover.ZIndex = 30
        cover.Parent = area
    end
    cover.BackgroundColor3 = self.Theme.MainBg
    cover.BackgroundTransparency = 0.1
    cover.Visible = true
    page.Position = UDim2.new(0, 0, 0, 10)
    self:Tween(page, { Position = UDim2.new(0, 0, 0, 0) }, 0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    local tw = self:Tween(cover, { BackgroundTransparency = 1 }, 0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    tw.Completed:Connect(function()
        if cover.Parent and cover.BackgroundTransparency >= 0.99 then
            cover.Visible = false
        end
    end)
end

function Hub:SetupWindowFX()
    local main = self.State.MainFrame or self.State.MainFrame
    if not main or self.State.FX then return end
    local fx = { Flakes = {}, Gradients = {} }
    self.State.FX = fx
    local rng = Random.new()

    local layer = Instance.new("Frame")
    layer.Name = "WindowFX"
    layer.Position = UDim2.new(0, 6, 0, 6)
    layer.Size = UDim2.new(1, -12, 1, -12)
    layer.BackgroundTransparency = 1
    layer.BorderSizePixel = 0
    layer.ClipsDescendants = true
    layer.ZIndex = 1
    layer.Parent = main
    fx.Layer = layer

    local grid = Instance.new("Frame")
    grid.Name = "Grid"
    grid.Size = UDim2.new(1, 0, 1, 0)
    grid.BackgroundTransparency = 1
    grid.BorderSizePixel = 0
    grid.ZIndex = 1
    grid.Visible = false
    grid.Parent = layer
    fx.Grid = grid

    local function addLine(vertical, frac)
        local line = Instance.new("Frame")
        line.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        line.BackgroundTransparency = 0.3
        line.BorderSizePixel = 0
        line.ZIndex = 1
        if vertical then
            line.Size = UDim2.new(0, 1, 1, 0)
            line.Position = UDim2.new(frac, 0, 0, 0)
        else
            line.Size = UDim2.new(1, 0, 0, 1)
            line.Position = UDim2.new(0, 0, frac, 0)
        end
        line.Parent = grid
        local g = Instance.new("UIGradient")
        g.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.9),
            NumberSequenceKeypoint.new(0.5, 0.55),
            NumberSequenceKeypoint.new(1, 0.9)
        })
        g.Rotation = vertical and 90 or 0
        g.Offset = Vector2.new(-1, 0)
        g.Parent = line
        table.insert(fx.Gradients, g)
    end
    for i = 1, 12 do
        addLine(true, i / 13)
    end
    for i = 1, 8 do
        addLine(false, i / 9)
    end

    local snow = Instance.new("Frame")
    snow.Name = "Snow"
    snow.Size = UDim2.new(1, 0, 1, 0)
    snow.BackgroundTransparency = 1
    snow.BorderSizePixel = 0
    snow.ZIndex = 2
    snow.Visible = false
    snow.Parent = layer
    fx.Snow = snow

    local function resetFlake(f, initial)
        local depth = rng:NextNumber(0, 1)
        f.x = rng:NextNumber(0, 1)
        f.y = initial and rng:NextNumber(0, 1) or rng:NextNumber(-0.08, -0.02)
        f.size = math.floor(2 + depth * 3 + 0.5)
        f.speed = 0.04 + depth * 0.05
        f.alpha = 0.2 + depth * 0.4
        f.phase = rng:NextNumber(0, math.pi * 2)
        f.sway = rng:NextNumber(0.004, 0.012)
        f.obj.Size = UDim2.new(0, f.size, 0, f.size)
    end
    for i = 1, 26 do
        local obj = Instance.new("Frame")
        obj.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        obj.BorderSizePixel = 0
        obj.AnchorPoint = Vector2.new(0.5, 0.5)
        obj.ZIndex = 2
        obj.Parent = snow
        self:Corner(obj, 4)
        local f = { obj = obj }
        resetFlake(f, true)
        fx.Flakes[i] = f
    end

    local conn = self.Services.RunService.Heartbeat:Connect(function(dt)
        if not main.Parent or not main.Visible then return end
        dt = math.min(dt, 0.1)
        local t = os.clock()
        if fx.Grid.Visible then
            local scan = ((t * 0.18) % 2) - 1
            local off = Vector2.new(scan, scan)
            for _, g in ipairs(fx.Gradients) do
                g.Offset = off
            end
        end
        if fx.Snow.Visible then
            for _, f in ipairs(fx.Flakes) do
                f.y = f.y + f.speed * dt
                f.x = f.x + (0.014 + math.sin(t * 0.6 + f.phase) * f.sway) * dt
                if f.y > 1.04 then
                    resetFlake(f, false)
                end
                if f.x > 1.05 then
                    f.x = -0.05
                elseif f.x < -0.05 then
                    f.x = 1.05
                end
                local edge = math.clamp(math.min(f.y, 1 - f.y) / 0.14, 0, 1)
                f.obj.Position = UDim2.new(f.x, 0, f.y, 0)
                f.obj.BackgroundTransparency = 1 - f.alpha * edge
            end
        end
        if fx.BorderGradient and fx.BorderGradient.Enabled then
            fx.BorderGradient.Rotation = (t * 45) % 360
        end
    end)
    fx.Conn = conn
    table.insert(self.State.Connections, conn)
end

function Hub:ApplyWindowFX()
    if not self.State.FX then
        self:SetupWindowFX()
    end
    local fx = self.State.FX
    if not fx then return end
    fx.Snow.Visible = true
    fx.Grid.Visible = true
    local stroke = self.State.MainStroke
    -- The original LootySands GUI read an undefined global here, so the animated border was always off.
    local wantBorder = false
    if stroke then
        if wantBorder then
            if not fx.BorderGradient then
                local g = Instance.new("UIGradient")
                g.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255))
                g.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.85),
                    NumberSequenceKeypoint.new(0.2, 0.85),
                    NumberSequenceKeypoint.new(0.35, 0.35),
                    NumberSequenceKeypoint.new(0.5, 0),
                    NumberSequenceKeypoint.new(0.65, 0.35),
                    NumberSequenceKeypoint.new(0.8, 0.85),
                    NumberSequenceKeypoint.new(1, 0.85)
                })
                g.Parent = stroke
                fx.BorderGradient = g
            end
            fx.BorderGradient.Enabled = true
            stroke.Color = Color3.fromRGB(255, 255, 255)
            stroke.Thickness = 2
        else
            if fx.BorderGradient then
                fx.BorderGradient.Enabled = false
            end
            stroke.Color = self.Theme.Border
            stroke.Thickness = 1
        end
    end
end

function Hub:SwitchTab(tabName)
    if self.CloseDropdownPopup then pcall(function() self:CloseDropdownPopup() end) end
    local prevTab = self.State.LastTab
    self.Config.ActiveTab = tabName
    if self.State.SearchBox then
        self.State.SearchBox.Text = ""
    end

    for name, data in pairs(self.State.TabButtons) do
        local page = self.State.Tabs[name]
        if page then
            if name == tabName then
                page.Visible = true
                if prevTab and prevTab ~= tabName then
                    self:PlayTabTransition(page)
                end
                task.defer(function()
                    local wrapper = page:FindFirstChild("DualColWrapper")
                    if wrapper then
                        local leftCol = wrapper:FindFirstChild("LeftCol")
                        local rightCol = wrapper:FindFirstChild("RightCol")
                        local leftLayout = leftCol and leftCol:FindFirstChildOfClass("UIListLayout")
                        local rightLayout = rightCol and rightCol:FindFirstChildOfClass("UIListLayout")
                        local lh = (leftLayout and leftLayout.AbsoluteContentSize.Y) or (leftCol and leftCol.AbsoluteSize.Y) or 0
                        local rh = (rightLayout and rightLayout.AbsoluteContentSize.Y) or (rightCol and rightCol.AbsoluteSize.Y) or 0
                        local maxH = math.max(lh, rh)
                        if maxH > 40 then
                            wrapper.Size = UDim2.new(1, 0, 0, maxH + 20)
                            page.CanvasSize = UDim2.new(0, 0, 0, maxH + 50)
                        end
                    end
                end)
                task.delay(0.08, function()
                    local wrapper = page:FindFirstChild("DualColWrapper")
                    if wrapper then
                        local leftCol = wrapper:FindFirstChild("LeftCol")
                        local rightCol = wrapper:FindFirstChild("RightCol")
                        local leftLayout = leftCol and leftCol:FindFirstChildOfClass("UIListLayout")
                        local rightLayout = rightCol and rightCol:FindFirstChildOfClass("UIListLayout")
                        local lh = (leftLayout and leftLayout.AbsoluteContentSize.Y) or (leftCol and leftCol.AbsoluteSize.Y) or 0
                        local rh = (rightLayout and rightLayout.AbsoluteContentSize.Y) or (rightCol and rightCol.AbsoluteSize.Y) or 0
                        local maxH = math.max(lh, rh)
                        if maxH > 40 then
                            wrapper.Size = UDim2.new(1, 0, 0, maxH + 20)
                            page.CanvasSize = UDim2.new(0, 0, 0, maxH + 50)
                        end
                    end
                end)

                data.Title.Font = Enum.Font.GothamBold
                data.Button.BackgroundColor3 = Color3.fromRGB(28, 30, 44)
                self:Tween(data.Button, { BackgroundTransparency = 0 }, 0.2)
                if data.Stroke then
                    self:Tween(data.Stroke, { Transparency = 0 }, 0.2)
                end
                if data.ActiveBar then
                    self:Tween(data.ActiveBar, { BackgroundTransparency = 0 }, 0.2)
                end
                self:Tween(data.Title, { TextColor3 = Color3.fromRGB(255, 255, 255) }, 0.2)
                if data.Icon then
                    self:Tween(data.Icon, { ImageColor3 = self.Theme.Accent }, 0.2)
                end
            else
                page.Visible = false
                data.Title.Font = Enum.Font.GothamMedium
                self:Tween(data.Button, { BackgroundTransparency = 1 }, 0.2)
                if data.Stroke then
                    self:Tween(data.Stroke, { Transparency = 1 }, 0.2)
                end
                if data.ActiveBar then
                    self:Tween(data.ActiveBar, { BackgroundTransparency = 1 }, 0.2)
                end
                self:Tween(data.Title, { TextColor3 = Color3.fromRGB(150, 155, 175) }, 0.2)
                if data.Icon then
                    self:Tween(data.Icon, { ImageColor3 = Color3.fromRGB(150, 155, 175) }, 0.2)
                end
            end
        end
    end

    self.State.LastTab = tabName
end
function Hub:CreateDualColumnPage(container)
    local wrapper = Instance.new("Frame")
    wrapper.Name = "DualColWrapper"
    wrapper.Size = UDim2.new(1, 0, 0, 0)
    wrapper.AutomaticSize = Enum.AutomaticSize.Y
    wrapper.BackgroundTransparency = 1
    wrapper.LayoutOrder = 1
    wrapper.Parent = container
    local leftCol = Instance.new("Frame")
    leftCol.Name = "LeftCol"
    leftCol.Size = UDim2.new(0.5, -6, 0, 0)
    leftCol.AutomaticSize = Enum.AutomaticSize.Y
    leftCol.BackgroundTransparency = 1
    leftCol.Parent = wrapper
    local leftLayout = Instance.new("UIListLayout")
    leftLayout.Padding = UDim.new(0, 10)
    leftLayout.SortOrder = Enum.SortOrder.LayoutOrder
    leftLayout.Parent = leftCol
    local rightCol = Instance.new("Frame")
    rightCol.Name = "RightCol"
    rightCol.Size = UDim2.new(0.5, -6, 0, 0)
    rightCol.Position = UDim2.new(0.5, 6, 0, 0)
    rightCol.AutomaticSize = Enum.AutomaticSize.Y
    rightCol.BackgroundTransparency = 1
    rightCol.Parent = wrapper
    local rightLayout = Instance.new("UIListLayout")
    rightLayout.Padding = UDim.new(0, 10)
    rightLayout.SortOrder = Enum.SortOrder.LayoutOrder
    rightLayout.Parent = rightCol
    local function syncHeight()
        task.defer(function()
            if not (leftCol and rightCol and wrapper) then return end
            local function calcColHeight(col, layout)
                local h = (layout and layout.AbsoluteContentSize.Y) or 0
                for _, ch in ipairs(col:GetChildren()) do
                    if ch:IsA("GuiObject") and ch.Visible then
                        local chH = ch.AbsoluteSize.Y
                        if chH <= 0 and ch:FindFirstChildOfClass("UIListLayout") then
                            chH = ch:FindFirstChildOfClass("UIListLayout").AbsoluteContentSize.Y + 40
                        end
                        h = math.max(h, (ch.Position.Y.Offset or 0) + chH)
                    end
                end
                return math.max(h, col.AbsoluteSize.Y)
            end
            local lh = calcColHeight(leftCol, leftLayout)
            local rh = calcColHeight(rightCol, rightLayout)
            local maxH = math.max(lh, rh)
            if maxH > 40 then
                wrapper.Size = UDim2.new(1, 0, 0, maxH + 20)
                if container and container:IsA("ScrollingFrame") then
                    local above = 0
                    for _, ch in ipairs(container:GetChildren()) do
                        if ch ~= wrapper and ch:IsA("GuiObject") and ch.Visible then
                            above += ch.AbsoluteSize.Y + 10
                        end
                    end
                    container.AutomaticCanvasSize = Enum.AutomaticSize.None
                    container.CanvasSize = UDim2.new(0, 0, 0, maxH + 50 + above)
                end
            end
        end)
    end
    leftLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(syncHeight)
    rightLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(syncHeight)
    leftCol:GetPropertyChangedSignal("AbsoluteSize"):Connect(syncHeight)
    rightCol:GetPropertyChangedSignal("AbsoluteSize"):Connect(syncHeight)
    wrapper:GetPropertyChangedSignal("AbsoluteSize"):Connect(syncHeight)
    if container then
        container:GetPropertyChangedSignal("Visible"):Connect(syncHeight)
    end
    task.delay(0.1, syncHeight)
    task.delay(0.3, syncHeight)
    return leftCol, rightCol
end
function Hub:CreateSection(parent, title, icon, iconColor)
    local sec = Instance.new("Frame")
    sec.Name = "Card_" .. ((title and title ~= "") and title:gsub("%s+", "") or "Section")
    sec.Size = UDim2.new(1, 0, 0, 0)
    sec.AutomaticSize = Enum.AutomaticSize.Y
    sec.BackgroundColor3 = self.Theme.CardBg
    sec.BorderSizePixel = 0
    sec.Parent = parent
    self:Corner(sec, 12)
    self:Stroke(sec, self.Theme.Border, 1)
    local secPad = Instance.new("UIPadding")
    secPad.PaddingTop = UDim.new(0, 8)
    secPad.PaddingBottom = UDim.new(0, 8)
    secPad.PaddingLeft = UDim.new(0, 10)
    secPad.PaddingRight = UDim.new(0, 10)
    secPad.Parent = sec
    local secLayout = Instance.new("UIListLayout")
    secLayout.Padding = UDim.new(0, 5)
    secLayout.SortOrder = Enum.SortOrder.LayoutOrder
    secLayout.Parent = sec
    if title and title ~= "" then
        local headerContainer = Instance.new("Frame")
        headerContainer.Name = "CardHeader"
        headerContainer.Size = UDim2.new(1, 0, 0, 20)
        headerContainer.BackgroundTransparency = 1
        headerContainer.Parent = sec
        local textX = 0
        if type(icon) == "string" and icon ~= "" then
            local ic = Instance.new("ImageLabel")
            ic.Name = "CardIcon"
            ic.Size = UDim2.new(0, 14, 0, 14)
            ic.Position = UDim2.new(0, 0, 0.5, -7)
            ic.BackgroundTransparency = 1
            ic.Image = icon
            ic.ImageColor3 = iconColor or self.Theme.TextDim
            ic.Parent = headerContainer
            textX = 20
        end
        local header = Instance.new("TextLabel")
        header.Name = "CardTitle"
        header.Position = UDim2.new(0, textX, 0, 0)
        header.Size = UDim2.new(1, -textX, 1, 0)
        header.BackgroundTransparency = 1
        header.Font = Enum.Font.GothamBold
        header.Text = title
        header.TextColor3 = self.Theme.TextPrimary
        header.TextSize = 12
        header.TextXAlignment = Enum.TextXAlignment.Left
        header.Parent = headerContainer
    end
    return sec
end
function Hub:FormatKeyName(key)
    if not key or key == Enum.KeyCode.Unknown then return "None" end
    local n = typeof(key) == "EnumItem" and key.Name or tostring(key)
    local shortNames = {
        RightControl = "RCtrl",
        LeftControl = "LCtrl",
        RightShift = "RShift",
        LeftShift = "LShift",
        RightAlt = "RAlt",
        LeftAlt = "LAlt",
        MouseButton1 = "M1",
        MouseButton2 = "M2",
        MouseButton3 = "M3",
        Backquote = "`",
        CapsLock = "Caps",
        PageUp = "PgUp",
        PageDown = "PgDn",
        Insert = "Ins",
        Delete = "Del",
    }
    return shortNames[n] or n
end

function Hub:ResolveToggleKey(title, configKey)
    if configKey and configKey ~= "" then
        return configKey
    end
    local baseTitle = title:gsub("%b()", ""):gsub("%b[]", ""):match("^%s*(.-)%s*$")
    local genKey = (baseTitle and baseTitle ~= "" and baseTitle:gsub("[^%w]", "")) or title:gsub("[^%w]", "")
    if genKey and genKey ~= "" then
        return genKey
    end
    return title
end
local BindableFeatures = {
    ["AutoBuy"] = true,
    ["AutoSell"] = true,
    ["AutoHopTimer"] = true,
    ["AutoClaimBooth"] = true,
    ["EspMyBooth"] = true,
    ["MyBoothTracer"] = true,
    ["EspBooths"] = true,
    ["WatchlistEsp"] = true,
    ["AntiAFK"] = true,
    ["WatchPanel"] = true,
}

function Hub:CreateToggle(section, title, defaultState, callback, configKey, hasKeybind, gearCallback)
    local regKey = self:ResolveToggleKey(title, configKey)
    if regKey and self.Config.Toggles[regKey] == nil then
        self.Config.Toggles[regKey] = defaultState
    end
    self.FeatureTitles = self.FeatureTitles or {}
    if regKey then
        self.FeatureTitles[regKey] = title
    end

    local canBind = false
    if hasKeybind ~= nil then
        canBind = hasKeybind
    else
        local regCheck = regKey or ""
        local titleCheck = title:gsub("[^%w]", "")
        if BindableFeatures[title] or BindableFeatures[regCheck] or BindableFeatures[titleCheck] then
            canBind = true
        end
    end

    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 26)
    row.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
    row.ClipsDescendants = true
    row.Parent = section
    self:Corner(row, 6)
    self:Stroke(row, Color3.fromRGB(32, 32, 42), 1)

    local lblRightReserve = canBind and 78 or 50

    local lbl = Instance.new("TextLabel")
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.Size = UDim2.new(1, -lblRightReserve, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.GothamMedium
    lbl.Text = title
    lbl.TextColor3 = defaultState and self.Theme.TextPrimary or self.Theme.TextDim
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.TextTruncate = Enum.TextTruncate.AtEnd
    lbl.Parent = row

    local switch = Instance.new("TextButton")
    switch.Size = UDim2.new(0, 32, 0, 15)
    switch.Position = UDim2.new(1, -40, 0.5, -8)
    switch.BackgroundColor3 = defaultState and self.Theme.Accent or Color3.fromRGB(34, 34, 44)
    switch.Text = ""
    switch.AutoButtonColor = false
    switch.Parent = row
    self:Corner(switch, 10)

    local circle = Instance.new("Frame")
    circle.Size = UDim2.new(0, 14, 0, 14)
    circle.Position = defaultState and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7)
    circle.BackgroundColor3 = defaultState and Color3.fromRGB(20, 22, 30) or Color3.fromRGB(210, 215, 225)
    circle.Parent = switch
    self:Corner(circle, 7)

    local state = defaultState

    local function setVisual(newState, fireCallback)
        local changed = (newState ~= state)
        state = newState
        if not changed then fireCallback = false end
        if regKey then
            self.Config.Toggles[regKey] = state
        end
        local targetColor = state and self.Theme.Accent or Color3.fromRGB(34, 34, 44)
        local targetPos = state and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7)
        local knobColor = state and Color3.fromRGB(20, 22, 30) or Color3.fromRGB(210, 215, 225)
        local textColor = state and self.Theme.TextPrimary or self.Theme.TextDim
        self:Tween(switch, { BackgroundColor3 = targetColor }, 0.2)
        self:Tween(circle, { Position = targetPos, BackgroundColor3 = knobColor }, 0.2)
        self:Tween(lbl, { TextColor3 = textColor }, 0.2)
        if fireCallback and callback then
            callback(state)
        end
        if self.HudSwitchUpdaters and (self.HudSwitchUpdaters[regKey] or self.HudSwitchUpdaters[title]) then
            local upFn = self.HudSwitchUpdaters[regKey] or self.HudSwitchUpdaters[title]
            pcall(upFn, state)
        elseif self.UpdateKeybindsHUD and self.Config.Toggles.KeybindsHUD then
            pcall(function() self:UpdateKeybindsHUD() end)
        end
    end

    switch.MouseButton1Click:Connect(function()
        setVisual(not state, true)
    end)

    if canBind then
        local gearBtn = Instance.new("TextButton")
        gearBtn.Size = UDim2.new(0, 20, 0, 18)
        gearBtn.Position = UDim2.new(1, -68, 0.5, -9)
        gearBtn.BackgroundColor3 = Color3.fromRGB(24, 24, 32)
        gearBtn.Text = ""
        gearBtn.AutoButtonColor = false
        gearBtn.Parent = row
        self:Corner(gearBtn, 4)
        local gearStroke = self:Stroke(gearBtn, Color3.fromRGB(36, 36, 48), 1)

        local gearIcon = Instance.new("ImageLabel")
        gearIcon.Size = UDim2.new(0, 12, 0, 12)
        gearIcon.AnchorPoint = Vector2.new(0.5, 0.5)
        gearIcon.Position = UDim2.new(0.5, 0, 0.5, 0)
        gearIcon.BackgroundTransparency = 1
        gearIcon.Image = Icons.Gear
        gearIcon.ImageColor3 = Color3.fromRGB(150, 155, 170)
        gearIcon.Parent = gearBtn

        gearBtn.MouseEnter:Connect(function()
            self:Tween(gearBtn, { BackgroundColor3 = Color3.fromRGB(32, 34, 46) }, 0.15)
            self:Tween(gearStroke, { Color = Color3.fromRGB(55, 55, 75) }, 0.15)
            self:Tween(gearIcon, { ImageColor3 = Color3.fromRGB(240, 240, 255) }, 0.15)
        end)
        gearBtn.MouseLeave:Connect(function()
            self:Tween(gearBtn, { BackgroundColor3 = Color3.fromRGB(24, 24, 32) }, 0.15)
            self:Tween(gearStroke, { Color = Color3.fromRGB(36, 36, 48) }, 0.15)
            self:Tween(gearIcon, { ImageColor3 = Color3.fromRGB(150, 155, 170) }, 0.15)
        end)

        gearBtn.MouseButton1Click:Connect(function()
            if gearCallback then
                gearCallback(gearBtn)
            else
                self:OpenKeybindPopup(regKey, title, gearBtn)
            end
        end)
    end

    if self.Controls and self.Controls.Toggles and regKey then
        self.Controls.Toggles[regKey] = setVisual
        self.Controls.Toggles[title] = setVisual
        local clean = title:gsub("[^%w]", "")
        if clean ~= "" then
            self.Controls.Toggles[clean] = setVisual
        end
        local base = title:gsub("%b()", ""):gsub("%b[]", ""):match("^%s*(.-)%s*$")
        if base and base ~= "" then
            self.Controls.Toggles[base] = setVisual
            local baseClean = base:gsub("[^%w]", "")
            if baseClean ~= "" then
                self.Controls.Toggles[baseClean] = setVisual
            end
        end
    end
    return row
end

function Hub:CloseDropdownPopup()
    if Hub._ActiveDropdownClose then
        local fn = Hub._ActiveDropdownClose
        Hub._ActiveDropdownClose = nil
        pcall(fn)
    end
end

function Hub:CreateDropdown(section, title, options, default, callback, configKey)
    local row = Instance.new("Frame")
    row.Name = "Dropdown_" .. title:gsub("%s+", "")
    row.Size = UDim2.new(1, 0, 0, 30)
    row.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
    row.Parent = section
    self:Corner(row, 6)
    local rowStroke = self:Stroke(row, Color3.fromRGB(32, 32, 42), 1)

    local lbl = Instance.new("TextLabel")
    lbl.Name = "Title"
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.Size = UDim2.new(0.47, -6, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.GothamMedium
    lbl.Text = title
    lbl.TextColor3 = self.Theme.TextDim
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.TextTruncate = Enum.TextTruncate.AtEnd
    lbl.Parent = row

    local btn = Instance.new("TextButton")
    btn.Name = "SelectButton"
    btn.Size = UDim2.new(0.53, -10, 0, 22)
    btn.Position = UDim2.new(0.47, 4, 0.5, -11)
    btn.BackgroundColor3 = Color3.fromRGB(24, 25, 34)
    btn.Text = ""
    btn.AutoButtonColor = false
    btn.Parent = row
    self:Corner(btn, 5)
    local btnStroke = self:Stroke(btn, Color3.fromRGB(40, 44, 60), 1)

    local valLbl = Instance.new("TextLabel")
    valLbl.Name = "ValueText"
    valLbl.Position = UDim2.new(0, 8, 0, 0)
    valLbl.Size = UDim2.new(1, -24, 1, 0)
    valLbl.BackgroundTransparency = 1
    valLbl.Font = Enum.Font.GothamBold
    valLbl.Text = tostring(default or "Select")
    valLbl.TextColor3 = self.Theme.Accent
    valLbl.TextSize = 10
    valLbl.TextXAlignment = Enum.TextXAlignment.Left
    valLbl.TextTruncate = Enum.TextTruncate.AtEnd
    valLbl.Parent = btn

    local arrowLbl = Instance.new("TextLabel")
    arrowLbl.Name = "Arrow"
    arrowLbl.Size = UDim2.fromOffset(14, 14)
    arrowLbl.AnchorPoint = Vector2.new(0.5, 0.5)
    arrowLbl.Position = UDim2.new(1, -11, 0.5, 0)
    arrowLbl.BackgroundTransparency = 1
    arrowLbl.Font = Enum.Font.GothamBold
    arrowLbl.Text = "▼"
    arrowLbl.TextColor3 = Color3.fromRGB(150, 155, 175)
    arrowLbl.TextSize = 10
    arrowLbl.Parent = btn

    local curr = default
    local isOpen = false
    local popupBackdrop, popupFrame = nil, nil

    local function closePopup()
        if not isOpen then return end
        isOpen = false
        self:Tween(arrowLbl, { Rotation = 0 }, 0.16, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
        self:Tween(btnStroke, { Color = Color3.fromRGB(40, 44, 60) }, 0.14)
        self:Tween(rowStroke, { Color = Color3.fromRGB(32, 32, 42) }, 0.14)
        self:Tween(lbl, { TextColor3 = self.Theme.TextDim }, 0.14)
        if popupBackdrop then
            pcall(function() popupBackdrop:Destroy() end)
            popupBackdrop = nil
        end
        if popupFrame then
            local p = popupFrame
            popupFrame = nil
            local tw = self:Tween(p, { Size = UDim2.fromOffset(p.AbsoluteSize.X, 0), BackgroundTransparency = 1 }, 0.14, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
            tw.Completed:Connect(function()
                pcall(function() p:Destroy() end)
            end)
        end
        if Hub._ActiveDropdownClose == closePopup then
            Hub._ActiveDropdownClose = nil
        end
    end

    local function openPopup()
        local screen = self.State.Gui
        if not screen then return end
        if Hub._ActiveDropdownClose and Hub._ActiveDropdownClose ~= closePopup then
            pcall(Hub._ActiveDropdownClose)
        end
        Hub._ActiveDropdownClose = closePopup

        local opts = (type(options) == "function") and options() or options
        if not opts or #opts == 0 then return end

        isOpen = true
        self:Tween(arrowLbl, { Rotation = 180 }, 0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
        self:Tween(btnStroke, { Color = self.Theme.Accent }, 0.14)
        self:Tween(rowStroke, { Color = Color3.fromRGB(50, 54, 72) }, 0.14)
        self:Tween(lbl, { TextColor3 = self.Theme.TextPrimary }, 0.14)

        popupBackdrop = Instance.new("TextButton")
        popupBackdrop.Name = "DropdownBackdrop"
        popupBackdrop.Size = UDim2.fromScale(1, 1)
        popupBackdrop.BackgroundTransparency = 1
        popupBackdrop.Text = ""
        popupBackdrop.AutoButtonColor = false
        popupBackdrop.ZIndex = 90
        popupBackdrop.Parent = screen
        popupBackdrop.MouseButton1Click:Connect(function()
            closePopup()
        end)

        local absPos = btn.AbsolutePosition
        local absSize = btn.AbsoluteSize
        local vpSize = (self.Services.Workspace.CurrentCamera and self.Services.Workspace.CurrentCamera.ViewportSize) or Vector2.new(1280, 720)
        local popW = math.max(132, math.floor(absSize.X))
        local itemCount = #opts
        local targetH = math.clamp(itemCount * 24 + 10, 34, 178)

        local posY = absPos.Y + absSize.Y + 4
        if posY + targetH > vpSize.Y - 10 then
            posY = math.max(10, absPos.Y - targetH - 4)
        end
        local posX = math.clamp(absPos.X, 10, math.max(10, vpSize.X - popW - 10))

        popupFrame = Instance.new("Frame")
        popupFrame.Name = "DropdownPopup"
        popupFrame.Position = UDim2.fromOffset(posX, posY)
        popupFrame.Size = UDim2.fromOffset(popW, 0)
        popupFrame.ClipsDescendants = true
        popupFrame.BackgroundColor3 = Color3.fromRGB(16, 17, 23)
        popupFrame.BorderSizePixel = 0
        popupFrame.ZIndex = 100
        popupFrame.Parent = screen
        self:Corner(popupFrame, 7)
        self:Stroke(popupFrame, Color3.fromRGB(50, 54, 72), 1)

        local listPad = Instance.new("UIPadding")
        listPad.PaddingTop = UDim.new(0, 4)
        listPad.PaddingBottom = UDim.new(0, 4)
        listPad.PaddingLeft = UDim.new(0, 4)
        listPad.PaddingRight = UDim.new(0, 4)
        listPad.Parent = popupFrame

        local scroll = Instance.new("ScrollingFrame")
        scroll.Size = UDim2.fromScale(1, 1)
        scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
        scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
        scroll.ScrollBarThickness = 3
        scroll.ScrollBarImageColor3 = self.Theme.Accent
        scroll.BackgroundTransparency = 1
        scroll.BorderSizePixel = 0
        scroll.ZIndex = 101
        scroll.Parent = popupFrame

        local scrollLayout = Instance.new("UIListLayout")
        scrollLayout.FillDirection = Enum.FillDirection.Vertical
        scrollLayout.SortOrder = Enum.SortOrder.LayoutOrder
        scrollLayout.Padding = UDim.new(0, 2)
        scrollLayout.Parent = scroll

        for idx, optName in ipairs(opts) do
            local isSelected = (optName == curr)
            local itemBtn = Instance.new("TextButton")
            itemBtn.Name = "Item_" .. tostring(optName)
            itemBtn.Size = UDim2.new(1, -4, 0, 22)
            itemBtn.BackgroundColor3 = isSelected and Color3.fromRGB(36, 40, 58) or Color3.fromRGB(22, 23, 30)
            itemBtn.AutoButtonColor = false
            itemBtn.Font = isSelected and Enum.Font.GothamBold or Enum.Font.GothamMedium
            itemBtn.Text = tostring(optName)
            itemBtn.TextColor3 = isSelected and self.Theme.Accent or Color3.fromRGB(185, 190, 208)
            itemBtn.TextSize = 10
            itemBtn.TextXAlignment = Enum.TextXAlignment.Left
            itemBtn.TextTruncate = Enum.TextTruncate.AtEnd
            itemBtn.LayoutOrder = idx
            itemBtn.ZIndex = 102
            itemBtn.Parent = scroll
            self:Corner(itemBtn, 4)

            local itemPad = Instance.new("UIPadding")
            itemPad.PaddingLeft = UDim.new(0, 16)
            itemPad.PaddingRight = UDim.new(0, 6)
            itemPad.Parent = itemBtn

            if isSelected then
                local dot = Instance.new("Frame")
                dot.Size = UDim2.fromOffset(3, 12)
                dot.Position = UDim2.new(0, -11, 0.5, -6)
                dot.BackgroundColor3 = self.Theme.Accent
                dot.BorderSizePixel = 0
                dot.ZIndex = 103
                dot.Parent = itemBtn
                self:Corner(dot, 2)
            end

            itemBtn.MouseEnter:Connect(function()
                if optName ~= curr then
                    self:Tween(itemBtn, { BackgroundColor3 = Color3.fromRGB(30, 32, 44), TextColor3 = Color3.fromRGB(235, 238, 250) }, 0.1)
                end
            end)
            itemBtn.MouseLeave:Connect(function()
                if optName ~= curr then
                    self:Tween(itemBtn, { BackgroundColor3 = Color3.fromRGB(22, 23, 30), TextColor3 = Color3.fromRGB(185, 190, 208) }, 0.1)
                end
            end)
            itemBtn.MouseButton1Click:Connect(function()
                curr = optName
                valLbl.Text = tostring(curr)
                closePopup()
                if callback then callback(curr) end
            end)
        end

        self:Tween(popupFrame, { Size = UDim2.fromOffset(popW, targetH) }, 0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    end

    local function toggleDropdown()
        if isOpen then
            closePopup()
        else
            openPopup()
        end
    end

    local function setVisual(newVal, fireCallback)
        curr = newVal
        valLbl.Text = tostring(newVal)
        if fireCallback and callback then
            callback(curr)
        end
    end

    btn.MouseEnter:Connect(function()
        self:Tween(btn, { BackgroundColor3 = Color3.fromRGB(32, 34, 46) }, 0.14)
    end)
    btn.MouseLeave:Connect(function()
        self:Tween(btn, { BackgroundColor3 = Color3.fromRGB(24, 25, 34) }, 0.14)
    end)
    btn.MouseButton1Click:Connect(function()
        toggleDropdown()
    end)

    local regKey = configKey or title:gsub("%b()", ""):gsub("[^%w]", "")
    if regKey and self.Controls and self.Controls.Dropdowns then
        self.Controls.Dropdowns[regKey] = setVisual
        self.Controls.Dropdowns[title] = setVisual
    end
    return btn
end
function Hub:EnsureSliderInputConns()
    if self.State.SliderInputReady then return end
    self.State.SliderInputReady = true
    local uis = self.Services.UserInputService
    table.insert(self.State.Connections, uis.InputChanged:Connect(function(input)
        local fn = self.State.ActiveSliderUpdate
        if fn and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            fn(input)
        end
    end))
    table.insert(self.State.Connections, uis.InputEnded:Connect(function(input)
        if self.State.ActiveSliderUpdate and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
            self.State.ActiveSliderUpdate = nil
        end
    end))
end

function Hub:CreateSlider(section, title, minVal, maxVal, defaultVal, suffix, callback, configKey)
    if type(suffix) == "function" then
        configKey = callback
        callback = suffix
        suffix = ""
    end
    suffix = tostring(suffix or "")
    minVal = tonumber(minVal) or 0
    maxVal = tonumber(maxVal) or 100
    if maxVal == minVal then maxVal = minVal + 1 end
    defaultVal = tonumber(defaultVal) or minVal

    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 32)
    row.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
    row.Parent = section
    self:Corner(row, 6)
    self:Stroke(row, Color3.fromRGB(32, 32, 42), 1)
    local lbl = Instance.new("TextLabel")
    lbl.Position = UDim2.new(0, 10, 0, 2)
    lbl.Size = UDim2.new(0.65, 0, 0, 15)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.GothamMedium
    lbl.Text = title
    lbl.TextColor3 = self.Theme.TextDim
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row
    local badge = Instance.new("Frame")
    badge.Size = UDim2.new(0, 44, 0, 14)
    badge.Position = UDim2.new(1, -52, 0, 2)
    badge.BackgroundColor3 = Color3.fromRGB(26, 26, 34)
    badge.Parent = row
    self:Corner(badge, 4)
    self:Stroke(badge, Color3.fromRGB(38, 43, 58), 1)
    local valLbl = Instance.new("TextLabel")
    valLbl.Size = UDim2.new(1, 0, 1, 0)
    valLbl.BackgroundTransparency = 1
    valLbl.Font = Enum.Font.GothamBold
    valLbl.Text = tostring(defaultVal) .. (suffix or "")
    valLbl.TextColor3 = self.Theme.Accent
    valLbl.TextSize = 10
    valLbl.TextXAlignment = Enum.TextXAlignment.Center
    valLbl.Parent = badge
    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1, -20, 0, 4)
    bar.Position = UDim2.new(0, 10, 0, 20)
    bar.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
    bar.Parent = row
    self:Corner(bar, 3)
    local fill = Instance.new("Frame")
    local pct = math.clamp((defaultVal - minVal) / (maxVal - minVal), 0, 1)
    fill.Size = UDim2.new(pct, 0, 1, 0)
    fill.BackgroundColor3 = self.Theme.Accent
    fill.Parent = bar
    self:Corner(fill, 3)
    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 10, 0, 10)
    knob.AnchorPoint = Vector2.new(0.5, 0.5)
    knob.Position = UDim2.new(1, 0, 0.5, 0)
    knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    knob.Parent = fill
    self:Corner(knob, 5)
    local function setVisual(newVal, fireCallback)
        local clamped = math.clamp(math.floor(newVal), minVal, maxVal)
        local ratio = math.clamp((clamped - minVal) / (maxVal - minVal), 0, 1)
        fill.Size = UDim2.new(ratio, 0, 1, 0)
        valLbl.Text = tostring(clamped) .. (suffix or "")
        if fireCallback and callback then
            callback(clamped)
        end
    end
    self:EnsureSliderInputConns()
    local function update(input)
        local x = input.Position.X - bar.AbsolutePosition.X
        local ratio = math.clamp(x / bar.AbsoluteSize.X, 0, 1)
        local val = math.floor(minVal + (maxVal - minVal) * ratio)
        fill.Size = UDim2.new(ratio, 0, 1, 0)
        valLbl.Text = tostring(val) .. (suffix or "")
        if callback then callback(val) end
    end
    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            self.State.ActiveSliderUpdate = update
            update(input)
        end
    end)
    local regKey = configKey or title:gsub("%b()", ""):gsub("[^%w]", "")
    if regKey and self.Controls and self.Controls.Sliders then
        self.Controls.Sliders[regKey] = setVisual
        self.Controls.Sliders[title] = setVisual
    end
    return row
end

function Hub:CreateButton(section, text, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 26)
    btn.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
    btn.Text = text
    btn.Font = Enum.Font.GothamMedium
    btn.TextColor3 = self.Theme.TextPrimary
    btn.TextSize = 11
    btn.AutoButtonColor = false
    btn.Parent = section
    self:Corner(btn, 6)
    self:Stroke(btn, Color3.fromRGB(36, 36, 48), 1)
    btn.MouseEnter:Connect(function()
        self:Tween(btn, { BackgroundColor3 = Color3.fromRGB(32, 32, 42), TextColor3 = Color3.fromRGB(255, 255, 255) }, 0.15)
    end)
    btn.MouseLeave:Connect(function()
        self:Tween(btn, { BackgroundColor3 = Color3.fromRGB(22, 22, 28), TextColor3 = self.Theme.TextPrimary }, 0.15)
    end)
    btn.MouseButton1Click:Connect(function()
        if callback then callback(btn) end
    end)
    return btn
end
function Hub:CreateKeybind(section, title, defaultKey, callback, configKey)
    local bindRow = Instance.new("Frame")
    bindRow.Size = UDim2.new(1, 0, 0, 30)
    bindRow.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
    bindRow.Parent = section
    self:Corner(bindRow, 6)
    self:Stroke(bindRow, Color3.fromRGB(32, 32, 42), 1)
    local bLbl = Instance.new("TextLabel")
    bLbl.Position = UDim2.new(0, 10, 0, 0)
    bLbl.Size = UDim2.new(0.6, 0, 1, 0)
    bLbl.BackgroundTransparency = 1
    bLbl.Font = Enum.Font.GothamMedium
    bLbl.Text = title
    bLbl.TextColor3 = self.Theme.TextDim
    bLbl.TextSize = 11
    bLbl.TextXAlignment = Enum.TextXAlignment.Left
    bLbl.Parent = bindRow
    local bBtn = Instance.new("TextButton")
    bBtn.Size = UDim2.new(0, 60, 0, 20)
    bBtn.Position = UDim2.new(1, -68, 0.5, -10)
    bBtn.BackgroundColor3 = Color3.fromRGB(26, 26, 34)
    bBtn.Font = Enum.Font.GothamBold
    local keyName = (defaultKey == Enum.KeyCode.Unknown or not defaultKey) and "None" or (typeof(defaultKey) == "EnumItem" and defaultKey.Name or tostring(defaultKey))
    bBtn.Text = keyName
    bBtn.TextColor3 = self.Theme.TextPrimary
    bBtn.TextSize = 10
    bBtn.AutoButtonColor = false
    bBtn.Parent = bindRow
    self:Corner(bBtn, 5)
    self:Stroke(bBtn, Color3.fromRGB(40, 40, 52), 1)
    local function setVisual(newKey, fireCallback)
        local kn = (newKey == Enum.KeyCode.Unknown or not newKey) and "None" or (typeof(newKey) == "EnumItem" and newKey.Name or tostring(newKey))
        bBtn.Text = kn
        if fireCallback and callback then
            callback(newKey)
        end
    end
    local isListening = false
    bBtn.MouseButton1Click:Connect(function()
        isListening = true
        bBtn.Text = "..."
    end)
    self.Services.UserInputService.InputBegan:Connect(function(input)
        if isListening then
            if input.UserInputType == Enum.UserInputType.Keyboard then
                local chosen = input.KeyCode
                if chosen == Enum.KeyCode.Escape or chosen == Enum.KeyCode.Backspace then
                    chosen = Enum.KeyCode.Unknown
                    bBtn.Text = "None"
                else
                    bBtn.Text = chosen.Name
                end
                isListening = false
                if callback then callback(chosen) end
            elseif input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.MouseButton2
                or input.UserInputType == Enum.UserInputType.MouseButton3 then
                bBtn.Text = input.UserInputType.Name
                isListening = false
                if callback then callback(input.UserInputType) end
            end
        end
    end)
    local regKey = configKey or (title:find("Menu") and "MenuKey" or (title:find("Shoot") and "ShootKey" or nil))
    if regKey and self.Controls and self.Controls.Keybinds then
        self.Controls.Keybinds[regKey] = setVisual
    end
    return bindRow
end
function Hub:ToggleMenu(state)
    if self.State.IntroActive then return end
    if state == nil then state = not self.State.IsOpen end
    if not state then
            if self.CloseDropdownPopup then pcall(function() self:CloseDropdownPopup() end) end
    end
    self.State.IsOpen = state
    local targetSize = self.State.WindowSize or UDim2.new(0, 630, 0, 480)
    if state then
        self.State.MainFrame.Visible = true
        if self.State.Shadow then self.State.Shadow.Visible = true end
        self:Tween(self.State.MainFrame, { Size = targetSize }, 0.25)
    else
        if self.State.Shadow then self.State.Shadow.Visible = false end
        local tw = self:Tween(self.State.MainFrame, { Size = UDim2.new(0, targetSize.X.Offset, 0, 0) }, 0.2)
        tw.Completed:Connect(function()
            if not self.State.IsOpen then
                self.State.MainFrame.Visible = false
            end
        end)
    end
end
function Hub:SetupWindowDragging()
    local drag = { Dragging = false, Start = Vector3.new(0, 0, 0), Pos = UDim2.new() }
    local topbar = self.State.TopBar
    local main = self.State.MainFrame or self.State.MainFrame
    local shadow = self.State.Shadow
    topbar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            drag.Dragging = true
            drag.Start = input.Position
            drag.Pos = main.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    drag.Dragging = false
                end
            end)
        end
    end)
    local dragConn = self.Services.UserInputService.InputChanged:Connect(function(input)
        if drag.Dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - drag.Start
            local newPos = UDim2.new(
                drag.Pos.X.Scale,
                drag.Pos.X.Offset + delta.X,
                drag.Pos.Y.Scale,
                drag.Pos.Y.Offset + delta.Y
            )
            main.Position = newPos
            if shadow then shadow.Position = newPos end
        end
    end)
    table.insert(self.State.Connections, dragConn)
end

function Hub:CloseKeybindPopup()
    if self.State.KeybindListeningConn then
        pcall(function() self.State.KeybindListeningConn:Disconnect() end)
        self.State.KeybindListeningConn = nil
    end
    self.State.IsListeningPopup = false
    self.Config.IsListeningKeybind = nil

    local dim = self.State.PopupDim
    if dim then
        self.State.PopupDim = nil
        local dtw = self:Tween(dim, { BackgroundTransparency = 1 }, 0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        dtw.Completed:Connect(function()
            pcall(function() dim:Destroy() end)
        end)
    end

    if self.State.KeybindPopupBackdrop then
        pcall(function() self.State.KeybindPopupBackdrop:Destroy() end)
        self.State.KeybindPopupBackdrop = nil
    end
    if self.State.KeybindPopup then
        local popup = self.State.KeybindPopup
        self.State.KeybindPopup = nil
        local ps = popup:FindFirstChild("PopupScale")
        if ps then
            self:Tween(ps, { Scale = 0.9 }, 0.14, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        end
        local tw = self:Tween(popup, { Position = UDim2.new(popup.Position.X.Scale, popup.Position.X.Offset, popup.Position.Y.Scale, popup.Position.Y.Offset - 6), BackgroundTransparency = 1 }, 0.14, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        tw.Completed:Connect(function()
            pcall(function() popup:Destroy() end)
        end)
    end
end

function Hub:OpenKeybindPopup(regKey, title, anchorObj)
    self:CloseKeybindPopup()
    if self.CloseDropdownPopup then self:CloseDropdownPopup() end
    local screen = self.State.Gui
    if not screen then return end

    local backdrop = Instance.new("TextButton")
    backdrop.Name = "KeybindPopupBackdrop"
    backdrop.Size = UDim2.new(1, 0, 1, 0)
    backdrop.Position = UDim2.new(0, 0, 0, 0)
    backdrop.BackgroundTransparency = 1
    backdrop.Text = ""
    backdrop.AutoButtonColor = false
    backdrop.ZIndex = 90
    backdrop.Parent = screen
    self.State.KeybindPopupBackdrop = backdrop

    local mainFrame = self.State.MainFrame
    if mainFrame then
        local dimFrame = Instance.new("Frame")
        dimFrame.Name = "PopupDim"
        dimFrame.Size = UDim2.new(1, 0, 1, 0)
        dimFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        dimFrame.BackgroundTransparency = 1
        dimFrame.BorderSizePixel = 0
        dimFrame.Active = false
        dimFrame.ZIndex = 60
        dimFrame.Parent = mainFrame
        self:Corner(dimFrame, 14)
        self.State.PopupDim = dimFrame
        self:Tween(dimFrame, { BackgroundTransparency = 0.55 }, 0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    end

    backdrop.MouseButton1Click:Connect(function()
        self:CloseKeybindPopup()
    end)

    local popup = Instance.new("Frame")
    popup.Name = "KeybindSettingsPopup"
    popup.Size = UDim2.new(0, 150, 0, 124)
    popup.BackgroundColor3 = Color3.fromRGB(16, 17, 22)
    popup.BorderSizePixel = 0
    popup.ZIndex = 100
    popup.Parent = screen
    self.State.KeybindPopup = popup
    popup.AnchorPoint = Vector2.new(0.5, 0.5)
    local popScale = Instance.new("UIScale")
    popScale.Name = "PopupScale"
    popScale.Scale = 0.8
    popScale.Parent = popup

    self:Corner(popup, 8)
    self:Stroke(popup, Color3.fromRGB(38, 42, 54), 1)

    local header = Instance.new("Frame")
    header.Name = "Header"
    header.Size = UDim2.new(1, 0, 0, 26)
    header.BackgroundTransparency = 1
    header.ZIndex = 101
    header.Parent = popup

    local hdrIcon = Instance.new("ImageLabel")
    hdrIcon.Size = UDim2.new(0, 12, 0, 12)
    hdrIcon.Position = UDim2.new(0, 9, 0.5, -6)
    hdrIcon.BackgroundTransparency = 1
    hdrIcon.Image = Icons.Keyboard
    hdrIcon.ImageColor3 = self.Theme.Accent
    hdrIcon.ZIndex = 102
    hdrIcon.Parent = header

    local titleLbl = Instance.new("TextLabel")
    titleLbl.Position = UDim2.new(0, 26, 0, 0)
    titleLbl.Size = UDim2.new(1, -50, 1, 0)
    titleLbl.BackgroundTransparency = 1
    titleLbl.Font = Enum.Font.GothamBold
    titleLbl.Text = title
    titleLbl.TextColor3 = Color3.fromRGB(245, 245, 255)
    titleLbl.TextSize = 11
    titleLbl.TextXAlignment = Enum.TextXAlignment.Left
    titleLbl.TextTruncate = Enum.TextTruncate.AtEnd
    titleLbl.ZIndex = 102
    titleLbl.Parent = header

    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0, 16, 0, 16)
    closeBtn.Position = UDim2.new(1, -20, 0.5, -8)
    closeBtn.BackgroundColor3 = Color3.fromRGB(24, 25, 32)
    closeBtn.Text = "×"
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextColor3 = Color3.fromRGB(180, 185, 200)
    closeBtn.TextSize = 12
    closeBtn.AutoButtonColor = false
    closeBtn.ZIndex = 102
    closeBtn.Parent = header
    self:Corner(closeBtn, 4)
    local closeStroke = self:Stroke(closeBtn, Color3.fromRGB(38, 40, 52), 1)

    closeBtn.MouseEnter:Connect(function()
        self:Tween(closeBtn, { BackgroundColor3 = Color3.fromRGB(34, 36, 46) }, 0.15)
        self:Tween(closeStroke, { Color = Color3.fromRGB(60, 65, 85) }, 0.15)
        closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    end)
    closeBtn.MouseLeave:Connect(function()
        self:Tween(closeBtn, { BackgroundColor3 = Color3.fromRGB(24, 25, 32) }, 0.15)
        self:Tween(closeStroke, { Color = Color3.fromRGB(38, 40, 52) }, 0.15)
        closeBtn.TextColor3 = Color3.fromRGB(180, 185, 200)
    end)
    closeBtn.MouseButton1Click:Connect(function()
        self:CloseKeybindPopup()
    end)

    local div = Instance.new("Frame")
    div.Size = UDim2.new(1, -16, 0, 1)
    div.Position = UDim2.new(0, 8, 1, -1)
    div.BackgroundColor3 = Color3.fromRGB(26, 28, 38)
    div.BorderSizePixel = 0
    div.ZIndex = 101
    div.Parent = header

    local body = Instance.new("Frame")
    body.Position = UDim2.new(0, 7, 0, 28)
    body.Size = UDim2.new(1, -14, 1, -32)
    body.BackgroundTransparency = 1
    body.ZIndex = 101
    body.Parent = popup

    local bodyLayout = Instance.new("UIListLayout")
    bodyLayout.SortOrder = Enum.SortOrder.LayoutOrder
    bodyLayout.Padding = UDim.new(0, 5)
    bodyLayout.Parent = body

    local modeContainer = Instance.new("Frame")
    modeContainer.Size = UDim2.new(1, 0, 0, 24)
    modeContainer.BackgroundTransparency = 1
    modeContainer.LayoutOrder = 1
    modeContainer.ZIndex = 102
    modeContainer.Parent = body

    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Size = UDim2.new(0.5, -3, 1, 0)
    toggleBtn.Position = UDim2.new(0, 0, 0, 0)
    toggleBtn.Text = "Toggle"
    toggleBtn.Font = Enum.Font.GothamBold
    toggleBtn.TextSize = 10
    toggleBtn.AutoButtonColor = false
    toggleBtn.ZIndex = 103
    toggleBtn.Parent = modeContainer
    self:Corner(toggleBtn, 4)
    local toggleStroke = self:Stroke(toggleBtn, Color3.fromRGB(36, 38, 50), 1)

    local holdBtn = Instance.new("TextButton")
    holdBtn.Size = UDim2.new(0.5, -3, 1, 0)
    holdBtn.Position = UDim2.new(0.5, 3, 0, 0)
    holdBtn.Text = "Hold"
    holdBtn.Font = Enum.Font.GothamBold
    holdBtn.TextSize = 10
    holdBtn.AutoButtonColor = false
    holdBtn.ZIndex = 103
    holdBtn.Parent = modeContainer
    self:Corner(holdBtn, 4)
    local holdStroke = self:Stroke(holdBtn, Color3.fromRGB(36, 38, 50), 1)

    local function updateModeVisuals()
        local curMode = (self.Config.FeatureKeybindModes and self.Config.FeatureKeybindModes[regKey]) or "Toggle"
        if curMode == "Hold" then
            holdBtn.BackgroundColor3 = Color3.fromRGB(36, 40, 56)
            holdBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
            holdStroke.Color = Color3.fromRGB(80, 90, 120)
            toggleBtn.BackgroundColor3 = Color3.fromRGB(20, 21, 28)
            toggleBtn.TextColor3 = Color3.fromRGB(125, 130, 145)
            toggleStroke.Color = Color3.fromRGB(32, 34, 44)
        else
            toggleBtn.BackgroundColor3 = Color3.fromRGB(36, 40, 56)
            toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
            toggleStroke.Color = Color3.fromRGB(80, 90, 120)
            holdBtn.BackgroundColor3 = Color3.fromRGB(20, 21, 28)
            holdBtn.TextColor3 = Color3.fromRGB(125, 130, 145)
            holdStroke.Color = Color3.fromRGB(32, 34, 44)
        end
    end
    updateModeVisuals()

    toggleBtn.MouseButton1Click:Connect(function()
        self.Config.FeatureKeybindModes = self.Config.FeatureKeybindModes or {}
        self.Config.FeatureKeybindModes[regKey] = "Toggle"
        updateModeVisuals()
        if self.UpdateKeybindsHUD then self:UpdateKeybindsHUD() end
        self:SaveConfig("Default")
    end)
    holdBtn.MouseButton1Click:Connect(function()
        self.Config.FeatureKeybindModes = self.Config.FeatureKeybindModes or {}
        self.Config.FeatureKeybindModes[regKey] = "Hold"
        updateModeVisuals()
        if self.UpdateKeybindsHUD then self:UpdateKeybindsHUD() end
        self:SaveConfig("Default")
    end)

    local keyBtn = Instance.new("TextButton")
    keyBtn.Size = UDim2.new(1, 0, 0, 24)
    keyBtn.BackgroundColor3 = Color3.fromRGB(22, 24, 32)
    keyBtn.Font = Enum.Font.GothamBold
    keyBtn.TextSize = 10
    keyBtn.AutoButtonColor = false
    keyBtn.TextTruncate = Enum.TextTruncate.AtEnd
    keyBtn.LayoutOrder = 2
    keyBtn.ZIndex = 103
    keyBtn.Parent = body
    self:Corner(keyBtn, 4)
    local keyStroke = self:Stroke(keyBtn, Color3.fromRGB(38, 42, 54), 1)

    local function updateKeyVisual()
        local curKey = self.Config.FeatureKeybinds and self.Config.FeatureKeybinds[regKey]
        if curKey and curKey ~= Enum.KeyCode.Unknown then
            keyBtn.Text = self:FormatKeyName(curKey)
            keyBtn.TextColor3 = Color3.fromRGB(245, 245, 255)
        else
            keyBtn.Text = "None"
            keyBtn.TextColor3 = Color3.fromRGB(130, 135, 150)
        end
    end
    updateKeyVisual()

    keyBtn.MouseButton1Click:Connect(function()
        self.State.IsListeningPopup = true
        self.Config.IsListeningKeybind = regKey
        keyBtn.Text = "..."
        keyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        self:Tween(keyBtn, { BackgroundColor3 = Color3.fromRGB(30, 34, 46) }, 0.15)
        self:Tween(keyStroke, { Color = Color3.fromRGB(80, 95, 130) }, 0.15)
    end)

    local keyInputConn
    keyInputConn = self.Services.UserInputService.InputBegan:Connect(function(input)
        if not self.State.IsListeningPopup then return end
        local chosen = nil
        if input.UserInputType == Enum.UserInputType.Keyboard then
            if input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.Backspace then
                chosen = "CLEAR"
            elseif input.KeyCode ~= Enum.KeyCode.Unknown then
                chosen = input.KeyCode
            end
        elseif input.UserInputType == Enum.UserInputType.MouseButton2 or input.UserInputType == Enum.UserInputType.MouseButton3 then
            chosen = input.UserInputType
        end

        if chosen == "CLEAR" then
            self.Config.FeatureKeybinds[regKey] = nil
            self.State.IsListeningPopup = false
            self.State.IgnoreKeybindUntil = tick() + 0.35
            task.delay(0.08, function()
                self.Config.IsListeningKeybind = nil
            end)
            self:Tween(keyBtn, { BackgroundColor3 = Color3.fromRGB(22, 24, 32) }, 0.15)
            self:Tween(keyStroke, { Color = Color3.fromRGB(38, 42, 54) }, 0.15)
            updateKeyVisual()
            if self.UpdateKeybindsHUD then self:UpdateKeybindsHUD() end
            self:SaveConfig("Default")
        elseif chosen then
            self.Config.FeatureKeybinds[regKey] = chosen
            self.State.IsListeningPopup = false
            self.State.IgnoreKeybindUntil = tick() + 0.35
            task.delay(0.08, function()
                self.Config.IsListeningKeybind = nil
            end)
            self:Tween(keyBtn, { BackgroundColor3 = Color3.fromRGB(22, 24, 32) }, 0.15)
            self:Tween(keyStroke, { Color = Color3.fromRGB(38, 42, 54) }, 0.15)
            updateKeyVisual()
            if self.UpdateKeybindsHUD then self:UpdateKeybindsHUD() end
            self:SaveConfig("Default")
        end
    end)
    self.State.KeybindListeningConn = keyInputConn

    local resetBtn = Instance.new("TextButton")
    resetBtn.Size = UDim2.new(1, 0, 0, 22)
    resetBtn.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
    resetBtn.Text = "Reset"
    resetBtn.Font = Enum.Font.GothamBold
    resetBtn.TextColor3 = Color3.fromRGB(175, 180, 195)
    resetBtn.TextSize = 10
    resetBtn.AutoButtonColor = false
    resetBtn.LayoutOrder = 3
    resetBtn.ZIndex = 103
    resetBtn.Parent = body
    self:Corner(resetBtn, 4)
    local resetStroke = self:Stroke(resetBtn, Color3.fromRGB(34, 36, 46), 1)

    resetBtn.MouseEnter:Connect(function()
        self:Tween(resetBtn, { BackgroundColor3 = Color3.fromRGB(30, 32, 40) }, 0.15)
        self:Tween(resetStroke, { Color = Color3.fromRGB(55, 58, 72) }, 0.15)
        resetBtn.TextColor3 = Color3.fromRGB(245, 245, 255)
    end)
    resetBtn.MouseLeave:Connect(function()
        self:Tween(resetBtn, { BackgroundColor3 = Color3.fromRGB(22, 22, 28) }, 0.15)
        self:Tween(resetStroke, { Color = Color3.fromRGB(34, 36, 46) }, 0.15)
        resetBtn.TextColor3 = Color3.fromRGB(165, 170, 185)
    end)
    resetBtn.MouseButton1Click:Connect(function()
        self.State.IsListeningPopup = false
        self.Config.IsListeningKeybind = nil
        self.Config.FeatureKeybinds[regKey] = nil
        self.Config.FeatureKeybindModes = self.Config.FeatureKeybindModes or {}
        self.Config.FeatureKeybindModes[regKey] = "Toggle"
        updateModeVisuals()
        updateKeyVisual()
        if self.UpdateKeybindsHUD then self:UpdateKeybindsHUD() end
        self:SaveConfig("Default")
    end)

    local anchorPos = (typeof(anchorObj) == "Instance" and anchorObj:IsA("GuiObject") and anchorObj.AbsolutePosition) or (typeof(anchorObj) == "Vector2" and anchorObj) or Vector2.new(300, 200)
    local anchorSize = (typeof(anchorObj) == "Instance" and anchorObj:IsA("GuiObject") and anchorObj.AbsoluteSize) or Vector2.new(20, 20)
    local vpSize = self.Services.Workspace.CurrentCamera and self.Services.Workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)

    local targetX = anchorPos.X - 156
    if targetX < 12 then
        targetX = anchorPos.X + anchorSize.X + 6
    end
    local targetY = math.clamp(anchorPos.Y - 10, 12, math.max(12, vpSize.Y - 135))

    local cx, cy = targetX + 75, targetY + 62
    popup.Position = UDim2.new(0, cx, 0, cy - 6)
    popup.BackgroundTransparency = 1
    self:Tween(popup, { Position = UDim2.new(0, cx, 0, cy), BackgroundTransparency = 0 }, 0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    self:Tween(popScale, { Scale = 1 }, 0.34, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
end

function Hub:ToggleKeybindsHUD(state)
    if state == nil then
        state = not (self.Config.Toggles.KeybindsHUD or false)
    end
    self.Config.Toggles.KeybindsHUD = state
    local hud = self.State.KeybindsHUD
    if not hud then return end
    local scale = hud:FindFirstChild("HUDScale")
    if state then
        self:UpdateKeybindsHUD()
        hud.Visible = true
        if scale then
            scale.Scale = 0.92
            self:Tween(scale, { Scale = 1 }, 0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
        end
        hud.GroupTransparency = 1
        self:Tween(hud, { GroupTransparency = 0 }, 0.2)
    else
        if scale then
            self:Tween(scale, { Scale = 0.92 }, 0.16, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        end
        local tw = self:Tween(hud, { GroupTransparency = 1 }, 0.16)
        tw.Completed:Connect(function()
            if not self.Config.Toggles.KeybindsHUD then
                hud.Visible = false
            end
        end)
    end
end

-- Floating panel with every bound feature: status dot, name, key. Click a row to toggle the feature.
-- Drag it by the header.
function Hub:SetupKeybindsHUD()
    if self.State.KeybindsHUD then
        pcall(function() self.State.KeybindsHUD:Destroy() end)
        self.State.KeybindsHUD = nil
    end
    local screen = self.State.Gui
    if not screen then return end

    local hud = Instance.new("CanvasGroup")
    hud.Name = "DynamicKeybindsHUD"
    hud.Size = UDim2.new(0, 210, 0, 0)
    hud.AutomaticSize = Enum.AutomaticSize.Y
    hud.Position = UDim2.new(0, 20, 0, 220)
    hud.BackgroundColor3 = Color3.fromRGB(14, 14, 19)
    hud.BackgroundTransparency = 0.06
    hud.BorderSizePixel = 0
    hud.ZIndex = 2
    hud.Visible = self.Config.Toggles.KeybindsHUD or false
    hud.Parent = screen
    self.State.KeybindsHUD = hud
    self:Corner(hud, 10)
    self:Stroke(hud, Color3.fromRGB(40, 40, 54), 1)

    local hudScale = Instance.new("UIScale")
    hudScale.Name = "HUDScale"
    hudScale.Parent = hud

    local layout = Instance.new("UIListLayout")
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = hud

    -- thin accent line on top
    local topLine = Instance.new("Frame")
    topLine.Size = UDim2.new(1, 0, 0, 2)
    topLine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    topLine.BorderSizePixel = 0
    topLine.LayoutOrder = 0
    topLine.Parent = hud
    local lineGrad = Instance.new("UIGradient")
    lineGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(110, 165, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(180, 140, 255)),
    })
    lineGrad.Parent = topLine

    local header = Instance.new("Frame")
    header.Name = "Header"
    header.Size = UDim2.new(1, 0, 0, 30)
    header.BackgroundTransparency = 1
    header.LayoutOrder = 1
    header.Active = true
    header.Parent = hud

    local hIcon = Instance.new("ImageLabel")
    hIcon.Size = UDim2.new(0, 14, 0, 14)
    hIcon.Position = UDim2.new(0, 10, 0.5, -7)
    hIcon.BackgroundTransparency = 1
    hIcon.Image = Icons.Keyboard
    hIcon.ImageColor3 = Color3.fromRGB(150, 170, 255)
    hIcon.Parent = header

    local titleLbl = Instance.new("TextLabel")
    titleLbl.Position = UDim2.new(0, 30, 0, 0)
    titleLbl.Size = UDim2.new(1, -80, 1, 0)
    titleLbl.BackgroundTransparency = 1
    titleLbl.Font = Enum.Font.GothamBold
    titleLbl.Text = "Keybinds"
    titleLbl.TextColor3 = Color3.fromRGB(240, 242, 255)
    titleLbl.TextSize = 12
    titleLbl.TextXAlignment = Enum.TextXAlignment.Left
    titleLbl.Parent = header

    local counter = Instance.new("TextLabel")
    counter.Name = "Counter"
    counter.AnchorPoint = Vector2.new(1, 0.5)
    counter.Position = UDim2.new(1, -10, 0.5, 0)
    counter.Size = UDim2.new(0, 0, 0, 18)
    counter.AutomaticSize = Enum.AutomaticSize.X
    counter.BackgroundColor3 = Color3.fromRGB(26, 28, 40)
    counter.Font = Enum.Font.GothamBold
    counter.Text = "0"
    counter.TextColor3 = Color3.fromRGB(170, 175, 200)
    counter.TextSize = 10
    counter.Parent = header
    self:Corner(counter, 9)
    local cPad = Instance.new("UIPadding")
    cPad.PaddingLeft = UDim.new(0, 7)
    cPad.PaddingRight = UDim.new(0, 7)
    cPad.Parent = counter
    self.State.KeybindsHUDCounter = counter

    local itemsHolder = Instance.new("Frame")
    itemsHolder.Name = "ItemsHolder"
    itemsHolder.Size = UDim2.new(1, 0, 0, 0)
    itemsHolder.AutomaticSize = Enum.AutomaticSize.Y
    itemsHolder.BackgroundTransparency = 1
    itemsHolder.LayoutOrder = 2
    itemsHolder.Parent = hud
    self.State.KeybindsHUDItems = itemsHolder

    local listLayout = Instance.new("UIListLayout")
    listLayout.SortOrder = Enum.SortOrder.LayoutOrder
    listLayout.Padding = UDim.new(0, 2)
    listLayout.Parent = itemsHolder

    local pad = Instance.new("UIPadding")
    pad.PaddingLeft = UDim.new(0, 6)
    pad.PaddingRight = UDim.new(0, 6)
    pad.PaddingBottom = UDim.new(0, 6)
    pad.Parent = itemsHolder

    local drag = { Dragging = false, Start = Vector3.new(0, 0, 0), Pos = UDim2.new() }
    header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            drag.Dragging = true
            drag.Start = input.Position
            drag.Pos = hud.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    drag.Dragging = false
                end
            end)
        end
    end)
    local dragConn = self.Services.UserInputService.InputChanged:Connect(function(input)
        if drag.Dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - drag.Start
            hud.Position = UDim2.new(drag.Pos.X.Scale, drag.Pos.X.Offset + delta.X, drag.Pos.Y.Scale, drag.Pos.Y.Offset + delta.Y)
        end
    end)
    table.insert(self.State.Connections, dragConn)

    self:UpdateKeybindsHUD()
end

function Hub:UpdateKeybindsHUD()
    local holder = self.State.KeybindsHUDItems
    if not holder then return end
    self.HudSwitchUpdaters = {}
    for _, child in ipairs(holder:GetChildren()) do
        if child:IsA("GuiObject") then child:Destroy() end
    end

    local binds = {}
    for featKey, code in pairs(self.Config.FeatureKeybinds or {}) do
        if code and typeof(code) == "EnumItem" and code ~= Enum.KeyCode.Unknown then
            table.insert(binds, {
                Key = featKey,
                Code = code,
                Mode = (self.Config.FeatureKeybindModes and self.Config.FeatureKeybindModes[featKey]) or "Toggle",
                Title = (self.FeatureTitles and self.FeatureTitles[featKey]) or featKey,
            })
        end
    end
    table.sort(binds, function(a, b) return a.Title:lower() < b.Title:lower() end)

    local counter = self.State.KeybindsHUDCounter
    local function refreshCounter()
        if not counter then return end
        local on = 0
        for _, b in ipairs(binds) do
            if self.Config.Toggles[b.Key] then on += 1 end
        end
        counter.Text = string.format("%d / %d", on, #binds)
        counter.TextColor3 = on > 0 and Color3.fromRGB(120, 230, 150) or Color3.fromRGB(170, 175, 200)
    end

    if #binds == 0 then
        local emptyLbl = Instance.new("TextLabel")
        emptyLbl.Size = UDim2.new(1, 0, 0, 0)
        emptyLbl.AutomaticSize = Enum.AutomaticSize.Y
        emptyLbl.BackgroundTransparency = 1
        emptyLbl.Font = Enum.Font.GothamMedium
        emptyLbl.TextWrapped = true
        emptyLbl.Text = "Пока нет биндов. Нажми шестерёнку у функции, чтобы назначить клавишу."
        emptyLbl.TextColor3 = Color3.fromRGB(120, 125, 145)
        emptyLbl.TextSize = 10
        emptyLbl.TextXAlignment = Enum.TextXAlignment.Left
        emptyLbl.Parent = holder
        local ePad = Instance.new("UIPadding")
        ePad.PaddingLeft = UDim.new(0, 4)
        ePad.PaddingRight = UDim.new(0, 4)
        ePad.PaddingBottom = UDim.new(0, 4)
        ePad.Parent = emptyLbl
        refreshCounter()
        return
    end

    local OFF_TEXT = Color3.fromRGB(140, 145, 165)
    local ON_TEXT = Color3.fromRGB(245, 246, 255)
    local OFF_DOT = Color3.fromRGB(70, 72, 88)
    local ON_DOT = Color3.fromRGB(80, 220, 120)

    for idx, item in ipairs(binds) do
        local featKey = item.Key
        local curState = self.Config.Toggles[featKey] or false

        local row = Instance.new("TextButton")
        row.Size = UDim2.new(1, 0, 0, 26)
        row.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        row.BackgroundTransparency = curState and 0.96 or 1
        row.AutoButtonColor = false
        row.Text = ""
        row.LayoutOrder = idx
        row.Parent = holder
        self:Corner(row, 6)

        local dot = Instance.new("Frame")
        dot.Size = UDim2.new(0, 6, 0, 6)
        dot.Position = UDim2.new(0, 8, 0.5, -3)
        dot.BackgroundColor3 = curState and ON_DOT or OFF_DOT
        dot.BorderSizePixel = 0
        dot.Parent = row
        self:Corner(dot, 3)

        local nameLbl = Instance.new("TextLabel")
        nameLbl.Position = UDim2.new(0, 22, 0, 0)
        nameLbl.Size = UDim2.new(1, -90, 1, 0)
        nameLbl.BackgroundTransparency = 1
        nameLbl.Font = Enum.Font.GothamMedium
        nameLbl.Text = item.Title
        nameLbl.TextColor3 = curState and ON_TEXT or OFF_TEXT
        nameLbl.TextSize = 11
        nameLbl.TextXAlignment = Enum.TextXAlignment.Left
        nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
        nameLbl.Parent = row

        local keyChip = Instance.new("TextLabel")
        keyChip.AnchorPoint = Vector2.new(1, 0.5)
        keyChip.Position = UDim2.new(1, -6, 0.5, 0)
        keyChip.Size = UDim2.new(0, 0, 0, 18)
        keyChip.AutomaticSize = Enum.AutomaticSize.X
        keyChip.BackgroundColor3 = Color3.fromRGB(28, 30, 42)
        keyChip.Font = Enum.Font.GothamBold
        keyChip.Text = self:FormatKeyName(item.Code) .. (item.Mode == "Hold" and "  hold" or "")
        keyChip.TextColor3 = Color3.fromRGB(210, 215, 240)
        keyChip.TextSize = 10
        keyChip.Parent = row
        self:Corner(keyChip, 5)
        self:Stroke(keyChip, Color3.fromRGB(48, 52, 72), 1)
        local kPad = Instance.new("UIPadding")
        kPad.PaddingLeft = UDim.new(0, 6)
        kPad.PaddingRight = UDim.new(0, 6)
        kPad.Parent = keyChip

        local function animateSwitch(newState)
            self:Tween(dot, { BackgroundColor3 = newState and ON_DOT or OFF_DOT }, 0.18)
            self:Tween(nameLbl, { TextColor3 = newState and ON_TEXT or OFF_TEXT }, 0.18)
            self:Tween(row, { BackgroundTransparency = newState and 0.96 or 1 }, 0.18)
            task.defer(refreshCounter)
        end

        row.MouseEnter:Connect(function()
            self:Tween(row, { BackgroundTransparency = 0.93 }, 0.12)
        end)
        row.MouseLeave:Connect(function()
            self:Tween(row, { BackgroundTransparency = (self.Config.Toggles[featKey] and 0.96) or 1 }, 0.12)
        end)

        self.HudSwitchUpdaters[featKey] = animateSwitch
        if item.Title and item.Title ~= "" then
            self.HudSwitchUpdaters[item.Title] = animateSwitch
        end

        row.MouseButton1Click:Connect(function()
            local toggleFn = self.Controls.Toggles[featKey]
            if toggleFn then
                local nextState = not (self.Config.Toggles[featKey] or false)
                animateSwitch(nextState)
                toggleFn(nextState, true)
            end
        end)
    end
    refreshCounter()
end

-- ==================== TRADE PLAZA LOGIC ====================
local AutoTradeTypes = { "Sword", "Emote", "Explosion" }
local AutoTradeTypeRu = { Sword = "Меч", Emote = "Эмоция", Explosion = "Взрыв" }
local HopUnitSeconds = { sec = 1, min = 60, hour = 3600 }
local HopUnitRu = { sec = "sec", min = "min", hour = "hour" }
local HOP_MIN_SECONDS = 10
local SELL_MAX_FAILS = 3
local BUY_RETRY_SECONDS = 15
local BUY_PARALLEL = 3          -- purchases sent at the same time
local BUY_FAST_RETRY = 1.5      -- retry delay when the server says "too fast"
local SELL_GAP = 0.12           -- pause between two listings

-- Server answers that mean "slow down", not "this cannot work": they never count as a failure.
local function isRateLimitMsg(msg)
    msg = tostring(msg or ""):lower()
    return msg:find("too fast") or msg:find("slow down") or msg:find("cooldown") or msg:find("wait")
        or msg:find("rate") or msg:find("too many") or msg:find("try again")
end

local function trimStr(s)
    return (tostring(s or ""):gsub("^%s+", ""):gsub("%s+$", ""))
end

local function isTradeType(t)
    return t == "Sword" or t == "Emote" or t == "Explosion"
end

local LocalPlayer = Hub.Services.Players.LocalPlayer or Hub.Services.Players.PlayerAdded:Wait()

-- ESP folder lives next to the GUI in the hidden container
do
    local espParent = Hub:GetSafeParent()
    local espContainer = espParent:FindFirstChild("Dynamic_Hub_ESP")
    if espContainer then espContainer:Destroy() end
    espContainer = Instance.new("Folder")
    espContainer.Name = "Dynamic_Hub_ESP"
    espContainer.Parent = espParent
    Hub.State.EspFolder = espContainer
end

-- Hub notifications: own toasts in the bottom-right corner. Text wraps, height grows with the message,
-- colour strip matches the section, click to close. Roblox's built-in notification cut long texts off.
local NotifyColors = {
    ["Auto Buy"] = "AutoBuy", ["Auto Sell"] = "AutoSell", ["Watchlist"] = "Watchlist", ["Teleport"] = "Teleport",
    ["Server Hop"] = "HopTimer", ["Trade PIN"] = "Pin", ["Webhook"] = "Webhook", ["Sale"] = "Tracker",
    ["Index"] = "Booth", ["Copy Name"] = "Booth", ["Booth"] = "Booth", ["Booths"] = "Booth",
    ["Config"] = "Configs", ["Auto Config"] = "Configs", ["Anti-AFK"] = "Utilities",
}

function Hub:Notify(title, message)
    title = tostring(title or "Dynamic Hub")
    message = tostring(message or "")
    -- callers can be game threads: build the toast on the hub thread
    if self.State.Gui and self.State.HubDispatchConn and not self.State.Unloaded then
        self:OnHubThread(function() self:ShowToast(title, message) end)
        return
    end
    task.spawn(function()
        pcall(function()
            local sg = self.Services.StarterGui or getService("StarterGui")
            if sg then sg:SetCore("SendNotification", { Title = title, Text = message, Duration = 4 }) end
        end)
    end)
end

function Hub:ShowToast(title, message)
    local gui = self.State.Gui
    if not gui then return end
    local holder = self.State.ToastHolder
    if not (holder and holder.Parent) then
        holder = Instance.new("Frame")
        holder.Name = "Toasts"
        holder.AnchorPoint = Vector2.new(1, 1)
        holder.Position = UDim2.new(1, -16, 1, -150)
        holder.Size = UDim2.new(0, 290, 1, -220)
        holder.BackgroundTransparency = 1
        holder.ZIndex = 450
        holder.Parent = gui
        local l = Instance.new("UIListLayout")
        l.SortOrder = Enum.SortOrder.LayoutOrder
        l.VerticalAlignment = Enum.VerticalAlignment.Bottom
        l.Padding = UDim.new(0, 6)
        l.Parent = holder
        self.State.ToastHolder = holder
        self.State.ToastOrder = 0
    end

    -- same toast again within a few seconds: bump a counter instead of stacking copies
    local last = self.State.LastToast
    if last and last.Frame.Parent and last.Title == title and last.Message == message and os.clock() - last.At < 4 then
        last.Count += 1
        last.At = os.clock()
        last.TitleLabel.Text = string.format("%s  <font color=\"#8C90A8\">x%d</font>", title, last.Count)
        last.Restart()
        return
    end

    local key = NotifyColors[title]
    local accent = (key and IconColors[key]) or Color3.fromRGB(170, 175, 200)
    self.State.ToastOrder = (self.State.ToastOrder or 0) + 1

    local toast = Instance.new("CanvasGroup")
    toast.Name = "Toast"
    toast.Size = UDim2.new(1, 0, 0, 0)
    toast.AutomaticSize = Enum.AutomaticSize.Y
    toast.BackgroundColor3 = Color3.fromRGB(14, 14, 19)
    toast.GroupTransparency = 1
    toast.LayoutOrder = self.State.ToastOrder
    toast.ZIndex = 450
    toast.Parent = holder
    self:Corner(toast, 8)
    self:Stroke(toast, Color3.fromRGB(42, 42, 56), 1)

    local strip = Instance.new("Frame")
    strip.Size = UDim2.new(0, 3, 1, 0)
    strip.BackgroundColor3 = accent
    strip.BorderSizePixel = 0
    strip.ZIndex = 451
    strip.Parent = toast

    local body = Instance.new("Frame")
    body.Size = UDim2.new(1, 0, 0, 0)
    body.AutomaticSize = Enum.AutomaticSize.Y
    body.BackgroundTransparency = 1
    body.ZIndex = 451
    body.Parent = toast
    local pad = Instance.new("UIPadding")
    pad.PaddingTop = UDim.new(0, 8)
    pad.PaddingBottom = UDim.new(0, 10)
    pad.PaddingLeft = UDim.new(0, 12)
    pad.PaddingRight = UDim.new(0, 10)
    pad.Parent = body
    local bl = Instance.new("UIListLayout")
    bl.SortOrder = Enum.SortOrder.LayoutOrder
    bl.Padding = UDim.new(0, 3)
    bl.Parent = body

    local t = Instance.new("TextLabel")
    t.Size = UDim2.new(1, 0, 0, 0)
    t.AutomaticSize = Enum.AutomaticSize.Y
    t.BackgroundTransparency = 1
    t.Font = Enum.Font.GothamBold
    t.RichText = true
    t.Text = title
    t.TextColor3 = accent
    t.TextSize = 11
    t.TextWrapped = true
    t.TextXAlignment = Enum.TextXAlignment.Left
    t.LayoutOrder = 1
    t.ZIndex = 452
    t.Parent = body

    if message ~= "" then
        local m = Instance.new("TextLabel")
        m.Size = UDim2.new(1, 0, 0, 0)
        m.AutomaticSize = Enum.AutomaticSize.Y
        m.BackgroundTransparency = 1
        m.Font = Enum.Font.GothamMedium
        m.Text = message
        m.TextColor3 = Color3.fromRGB(220, 222, 235)
        m.TextSize = 10
        m.TextWrapped = true
        m.TextXAlignment = Enum.TextXAlignment.Left
        m.LayoutOrder = 2
        m.ZIndex = 452
        m.Parent = body
    end

    local bar = Instance.new("Frame")
    bar.AnchorPoint = Vector2.new(0, 1)
    bar.Position = UDim2.new(0, 0, 1, 0)
    bar.Size = UDim2.new(1, 0, 0, 2)
    bar.BackgroundColor3 = accent
    bar.BackgroundTransparency = 0.4
    bar.BorderSizePixel = 0
    bar.ZIndex = 453
    bar.Parent = toast

    local click = Instance.new("TextButton")
    click.Size = UDim2.new(1, 0, 1, 0)
    click.BackgroundTransparency = 1
    click.Text = ""
    click.ZIndex = 454
    click.Parent = toast

    -- longer text stays longer: 3 s + reading time, at most 9 s
    local duration = math.clamp(3 + #message / 30, 3, 9)
    local gone = false
    local token = 0
    local function dismiss()
        if gone then return end
        gone = true
        local tw = self:Tween(toast, { GroupTransparency = 1 }, 0.2)
        tw.Completed:Connect(function() toast:Destroy() end)
    end
    local function restart()
        token += 1
        local my = token
        bar.Size = UDim2.new(1, 0, 0, 2)
        self:Tween(bar, { Size = UDim2.new(0, 0, 0, 2) }, duration, Enum.EasingStyle.Linear)
        task.delay(duration, function()
            if my == token then dismiss() end
        end)
    end
    click.MouseButton1Click:Connect(dismiss)

    self:Tween(toast, { GroupTransparency = 0 }, 0.18)
    restart()

    self.State.LastToast = { Frame = toast, Title = title, Message = message, Count = 1, At = os.clock(), TitleLabel = t, Restart = restart }

    -- keep at most 5 on screen
    local list = {}
    for _, ch in ipairs(holder:GetChildren()) do
        if ch:IsA("CanvasGroup") then table.insert(list, ch) end
    end
    table.sort(list, function(a, b) return a.LayoutOrder < b.LayoutOrder end)
    for i = 1, #list - 5 do list[i]:Destroy() end
end

-- ISOLATED GAME CALLS
-- Some game code (sleitnick Net: Connect / Invoke, booth remotes) leaves the calling thread without access to
-- the hidden GUI container ("lacking capability Plugin"). Run such calls in their own coroutine and wait
-- for the result here; returns pcall-style (ok, ...).
function Hub:Isolated(fn)
    local results, done = nil, false
    task.spawn(function()
        results = table.pack(pcall(fn))
        done = true
    end)
    local t0 = os.clock()
    while not done do
        if os.clock() - t0 > 30 then return false, "timeout" end
        task.wait()
    end
    return table.unpack(results, 1, results.n)
end

-- HUB THREAD DISPATCH
-- Game signals (Replion OnDataChange, Net:Connect) call back on the game's own threads, which cannot touch
-- instances under gethui() ("lacking capability Plugin"). Such callbacks only enqueue work here; a Heartbeat
-- connection made from the hub's init thread runs it with the hub's capabilities.
function Hub:SetupHubDispatcher()
    if self.State.HubDispatchConn then return end
    self.State.HubQueue = self.State.HubQueue or {}
    self.State.HubDispatchConn = self.Services.RunService.Heartbeat:Connect(function()
        local q = self.State.HubQueue
        if #q == 0 then return end
        self.State.HubQueue = {}
        for _, job in ipairs(q) do
            task.spawn(function()
                local ok, err = pcall(job)
                if not ok then warn("[Dynamic Hub] hub job failed: " .. tostring(err)) end
            end)
        end
    end)
    table.insert(self.State.Connections, self.State.HubDispatchConn)
end

function Hub:OnHubThread(job)
    if self.State.Unloaded then return end
    self.State.HubQueue = self.State.HubQueue or {}
    table.insert(self.State.HubQueue, job)
end

-- UNLOAD SCRIPT (Clean Exit)
function Hub:Unload()
    self.State.IsOpen = false
    self.State.Unloaded = true
    self.Config.AutoBuy = false
    self.Config.AutoSell = false
    self.Config.AutoHopTimer = false
    self.Config.AutoPIN = false
    if self.State.Connections then
        for _, c in ipairs(self.State.Connections) do
            pcall(function() c:Disconnect() end)
        end
        self.State.Connections = {}
    end
    -- Restores the game's own Idled handlers if our Anti-AFK hook was active
    pcall(function() self:SetAntiAFK(false) end)
    -- Background loops check these flags; stop them doing work after unload.
    self.Config.AutoClaimBooth = false
    self.Config.AutoServerHop = false
    self.Config.FastLoad = false

    if self.State.StatsCloseConn then
        pcall(function() self.State.StatsCloseConn:Disconnect() end)
        self.State.StatsCloseConn = nil
    end
    if self.State.WatchlistListingConn then
        pcall(function() self.State.WatchlistListingConn:Disconnect() end)
        self.State.WatchlistListingConn = nil
    end
    if self.State.EspFolder then
        pcall(function() self.State.EspFolder:Destroy() end)
        self.State.EspFolder = nil
    end
    if self.State.MyBoothTracerConn then
        pcall(function() self.State.MyBoothTracerConn:Disconnect() end)
        self.State.MyBoothTracerConn = nil
    end
    if self.State.MyBoothTracerHolder then
        pcall(function() self.State.MyBoothTracerHolder:Destroy() end)
        self.State.MyBoothTracerHolder = nil
    end
    self.State.MyBoothTracerTarget = nil
    if self.State.MyBoothBeam then
        pcall(function() self.State.MyBoothBeam:Destroy() end)
        self.State.MyBoothBeam = nil
    end
    if self.State.MyBoothAtt0 then
        pcall(function() self.State.MyBoothAtt0:Destroy() end)
        self.State.MyBoothAtt0 = nil
    end
    if self.State.MyBoothAtt1 then
        pcall(function() self.State.MyBoothAtt1:Destroy() end)
        self.State.MyBoothAtt1 = nil
    end
    pcall(function() self:CloseDropdownPopup() end)
    pcall(function() self:CloseKeybindPopup() end)
    pcall(function()
        local banner = self:GetSafeParent():FindFirstChild("DynamicPlazaTopBanner")
        if banner then banner:Destroy() end
    end)
    if self.State.Gui then
        pcall(function() self.State.Gui:Destroy() end)
        self.State.Gui = nil
    end
    _G.DynamicTradeHubCleanup = nil
    if _G.DynamicTradeHub == self then _G.DynamicTradeHub = nil end
    print("[Dynamic Hub] Unloaded successfully.")
end

-- ANTI-AFK (idempotent: safe to call from the toggle and from config loading)
function Hub:SetAntiAFK(enabled, notify)
    self.Config.AntiAFK = enabled == true
    if enabled then
        if self.State.AntiAfkConn then return end
        -- Disable native Roblox idle kicker connections
        if getconnections then
            pcall(function()
                for _, conn in ipairs(getconnections(LocalPlayer.Idled)) do
                    conn:Disable()
                end
            end)
        end
        self.State.AntiAfkConn = LocalPlayer.Idled:Connect(function()
            pcall(function()
                if mouse1click then
                    mouse1click()
                elseif keypress and keyrelease then
                    keypress(0x20)
                    task.wait(0.04)
                    keyrelease(0x20)
                end
            end)
        end)
        if notify then self:Notify("Anti-AFK", "Включен") end
    else
        if not self.State.AntiAfkConn then return end
        self.State.AntiAfkConn:Disconnect()
        self.State.AntiAfkConn = nil
        if getconnections then
            pcall(function()
                for _, conn in ipairs(getconnections(LocalPlayer.Idled)) do
                    conn:Enable()
                end
            end)
        end
        if notify then self:Notify("Anti-AFK", "Выключен") end
    end
end

-- REJOIN LOGIC
function Hub:TriggerRejoin(reason)
    if self.State.IsRejoining then return end
    self.State.IsRejoining = true
    print("[Dynamic Hub] Rejoining due to: " .. tostring(reason))

    task.wait(1.2)
    local placeId = game.PlaceId or 16581637217
    local success, err = pcall(function()
        self.Services.TeleportService:Teleport(placeId, LocalPlayer)
    end)
    if not success then
        warn("[Dynamic Hub] Teleport retry in 2s:", err)
        task.wait(2)
        local ok2, err2 = pcall(function()
            self.Services.TeleportService:Teleport(placeId, LocalPlayer)
        end)
        if not ok2 then
            warn("[Dynamic Hub] Rejoin failed:", err2)
            self.State.IsRejoining = false
        end
    end
end

function Hub:SetupErrorShield()
    if not getconnections then return end
    local sc = self.Services.ScriptContext
    if not sc then return end
    local ok, conns = pcall(getconnections, sc.Error)
    if not ok or type(conns) ~= "table" then return end
    for _, conn in ipairs(conns) do
        pcall(function()
            local fn = conn.Function
            local info = fn and debug.getinfo(fn)
            local src = info and info.source or ""
            if src:find("GameAnalytics", 1, true) then
                conn:Disable()
            end
        end)
    end
end

function Hub:SetupKickWatcher()
    local function logKick(source, msg)
        local text = "[" .. tostring(source) .. "] " .. tostring(msg)
        warn("[Dynamic Hub] Kick/Disconnect: " .. text)
        pcall(function()
            if writefile then
                writefile("trade_plaza_last_kick.txt", text)
            end
        end)
    end

    local errConn = self.Services.GuiService.ErrorMessageChanged:Connect(function(msg)
        if not msg or msg == "" then return end
        logKick("GuiService", msg)
        if not self.Config.AutoRejoinOnKick then return end
        local lower = msg:lower()
        if lower:find("teleport failed") then return end
        if lower:find("kick") or lower:find("disconnect") or lower:find("lost connection") or lower:find("idle") or lower:find("267") or lower:find("268") or lower:find("277") then
            self:TriggerRejoin("GuiService Kick: " .. msg)
        end
    end)
    table.insert(self.State.Connections, errConn)

    pcall(function()
        local promptGui = self.Services.CoreGui and self.Services.CoreGui:FindFirstChild("RobloxPromptGui")
        local overlay = promptGui and promptGui:FindFirstChild("promptOverlay")
        if overlay then
            local pConn = overlay.ChildAdded:Connect(function(child)
                if child.Name ~= "ErrorPrompt" then return end
                task.wait(0.15)
                local parts = {}
                pcall(function()
                    for _, d in ipairs(child:GetDescendants()) do
                        if d:IsA("TextLabel") and d.Text and d.Text ~= "" then
                            table.insert(parts, d.Text)
                        end
                    end
                end)
                logKick("ErrorPrompt", table.concat(parts, " | "))
            end)
            table.insert(self.State.Connections, pConn)
        end
    end)
end

function Hub:SetupAutoServerHopWatcher()
    task.spawn(function()
        task.wait(35)
        while not self.State.Unloaded and task.wait(12) do
            if self.Config.AutoServerHop and not self.State.IsServerHopping and not self.State.Unloaded then
                local currentPlayers = #Hub.Services.Players:GetPlayers()
                local threshold = self.Config.MinPlayersThreshold or 6
                if currentPlayers < threshold and not self.State.HopPending then
                    self:Notify("Server Hop", "Игроков мало: " .. tostring(currentPlayers) .. " при минимуме " .. tostring(threshold) .. ". Ищу сервер...")
                    self:RequestAutoHop("мало игроков")
                end
            end
        end
    end)
end

-- ==================== BOOTH & PLAZA FEATURES ====================

function Hub:HasClaimedBooth()
    local stands = Hub.Services.Workspace:FindFirstChild("Spawn") and Hub.Services.Workspace.Spawn:FindFirstChild("Hub") and Hub.Services.Workspace.Spawn.Hub:FindFirstChild("Stands")
    if not stands then return false end
    for _, s in ipairs(stands:GetChildren()) do
        if s:GetAttribute("Owner") == LocalPlayer.UserId then
            return true, s
        end
    end
    return false
end

-- 1. Teleport Directly to My Booth (Native Left HUD Button or Coordinates)
function Hub:ClaimNearestBooth()
    local stands = Hub.Services.Workspace:FindFirstChild("Spawn") and Hub.Services.Workspace.Spawn:FindFirstChild("Hub") and Hub.Services.Workspace.Spawn.Hub:FindFirstChild("Stands")
    if not stands then return false end

    -- Check if we already own a booth
    if self:HasClaimedBooth() then
        return true, "Already own booth"
    end

    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return false end

    local nearestStand, nearestDist = nil, math.huge
    for _, s in ipairs(stands:GetChildren()) do
        local owner = s:GetAttribute("Owner")
        if owner == nil or owner == 0 then
            local rootPart = s:FindFirstChild("Root") or s:FindFirstChildOfClass("BasePart")
            if rootPart then
                local dist = (rootPart.Position - root.Position).Magnitude
                if dist < nearestDist then
                    nearestDist = dist
                    nearestStand = s
                end
            end
        end
    end

    if nearestStand then
        local prompt = nearestStand:FindFirstChildWhichIsA("ProximityPrompt", true)
        local rootPart = nearestStand:FindFirstChild("Root") or nearestStand:FindFirstChildOfClass("BasePart")
        if prompt and rootPart then
            local holder = rootPart:FindFirstChild("ProximityPromptHolder")
            -- Teleport directly to the owner spot behind the counter (where To Booth teleports)
            local ownerPos = (rootPart.CFrame * CFrame.new(-1, 2.76, -6)).Position
            local lookTarget = holder and holder.WorldPosition or (rootPart.Position + Vector3.new(4, 2, 0))
            local standOwnerCF = CFrame.lookAt(ownerPos, Vector3.new(lookTarget.X, ownerPos.Y, lookTarget.Z))

            root.CFrame = standOwnerCF
            task.wait(0.15)

            if typeof(fireproximityprompt) == "function" then
                fireproximityprompt(prompt)
            else
                prompt:InputHoldBegin()
                task.wait(0.05)
                prompt:InputHoldEnd()
            end

            task.wait(0.35)

            self:Notify("Booth", "Захвачен стенд: " .. nearestStand.Name)
            if self.Config.MyBoothTracer then
                task.delay(0.5, function() self:UpdateMyBoothTracer(true) end)
            end
            if self.Config.EspMyBooth then
                task.delay(0.5, function() self:UpdateMyBoothEsp(true) end)
            end
            return true, "Claimed"
        end
    end
    return false, "No free stands found"
end

-- 3. Smart Server Hop (Filter active public servers with players)
function Hub:SmartServerHop()
    if self.State.IsServerHopping then return end
    self.State.IsServerHopping = true
    self:Notify("Server Hop", "Поиск подходящего сервера...")

    local placeId = game.PlaceId or 16581637217
    local req = request or http_request or (syn and syn.request)

    if typeof(req) == "function" then
        task.spawn(function()
            local success, res = pcall(req, {
                Url = "https://games.roblox.com/v1/games/" .. tostring(placeId) .. "/servers/Public?sortOrder=Desc&limit=100",
                Method = "GET"
            })
            if success and res and res.StatusCode == 200 and res.Body then
                local okJson, data = pcall(function() return Hub.Services.HttpService:JSONDecode(res.Body) end)
                if okJson and data and data.data then
                    local targetServer = nil
                    local threshold = self.Config.MinPlayersThreshold or 6
                    for _, s in ipairs(data.data) do
                        if s.id ~= game.JobId and s.playing and s.maxPlayers and s.playing < s.maxPlayers and s.playing >= threshold then
                            targetServer = s.id
                            break
                        end
                    end
                    if targetServer then
                        self:Notify("Server Hop", "Подключение к серверу: " .. targetServer:sub(1, 8) .. "...")
                        pcall(function()
                            Hub.Services.TeleportService:TeleportToPlaceInstance(placeId, targetServer, LocalPlayer)
                        end)
                        task.wait(4)
                        self.State.IsServerHopping = false
                        return
                    end
                end
            end

            -- Fallback
            self:Notify("Server Hop", "Смена сервера через TeleportService...")
            pcall(function()
                Hub.Services.TeleportService:Teleport(placeId, LocalPlayer)
            end)
            task.wait(4)
            self.State.IsServerHopping = false
        end)
    else
        pcall(function()
            Hub.Services.TeleportService:Teleport(placeId, LocalPlayer)
        end)
        task.wait(4)
        self.State.IsServerHopping = false
    end
end

-- 2. ESP My Booth (Highlight Only, No Text)
function Hub:UpdateMyBoothEsp(enabled)
    if self.State.MyBoothHighlight then
        self.State.MyBoothHighlight:Destroy()
        self.State.MyBoothHighlight = nil
    end
    if self.State.MyBoothBillboard then
        self.State.MyBoothBillboard:Destroy()
        self.State.MyBoothBillboard = nil
    end

    if not enabled or not self.State.EspFolder then return end

    local stands = Hub.Services.Workspace:FindFirstChild("Spawn") and Hub.Services.Workspace.Spawn:FindFirstChild("Hub") and Hub.Services.Workspace.Spawn.Hub:FindFirstChild("Stands")
    if not stands then return end

    for _, s in ipairs(stands:GetChildren()) do
        if s:GetAttribute("Owner") == LocalPlayer.UserId then
            local hl = Instance.new("Highlight")
            hl.Name = "MyBooth_HL"
            hl.FillColor = self.Theme.Accent
            hl.OutlineColor = self.Theme.AccentGlow
            hl.FillTransparency = 0.45
            hl.OutlineTransparency = 0.1
            hl.Adornee = s
            hl.Parent = self.State.EspFolder
            self.State.MyBoothHighlight = hl
            return
        end
    end
end

-- 3. My Booth Tracer (3D Beam hosted in CurrentCamera; never parents instances to HumanoidRootPart or Stands)
function Hub:UpdateMyBoothTracer(enabled)
    local function cleanup()
        if self.State.MyBoothTracerConn then
            pcall(function() self.State.MyBoothTracerConn:Disconnect() end)
            self.State.MyBoothTracerConn = nil
        end
        if self.State.MyBoothTracerHolder then
            pcall(function() self.State.MyBoothTracerHolder:Destroy() end)
            self.State.MyBoothTracerHolder = nil
        end
        if self.State.MyBoothBeam then
            pcall(function() self.State.MyBoothBeam:Destroy() end)
            self.State.MyBoothBeam = nil
        end
        if self.State.MyBoothAtt0 then
            pcall(function() self.State.MyBoothAtt0:Destroy() end)
            self.State.MyBoothAtt0 = nil
        end
        if self.State.MyBoothAtt1 then
            pcall(function() self.State.MyBoothAtt1:Destroy() end)
            self.State.MyBoothAtt1 = nil
        end
        self.State.MyBoothTracerTarget = nil
    end

    if not enabled then
        cleanup()
        return
    end

    local hasBooth, myStand = self:HasClaimedBooth()
    local rootPart = (hasBooth and myStand) and (myStand:FindFirstChild("Root") or myStand:FindFirstChildOfClass("BasePart")) or nil
    if not rootPart then
        cleanup()
        return
    end

    self.State.MyBoothTracerTarget = rootPart

    -- Already active and valid: target updated in place
    if self.State.MyBoothTracerHolder and self.State.MyBoothTracerHolder.Parent and self.State.MyBoothBeam and self.State.MyBoothTracerConn then
        return
    end

    cleanup()
    self.State.MyBoothTracerTarget = rootPart

    local cam = self.Services.Workspace.CurrentCamera
    if not cam then return end

    local holder = Instance.new("Part")
    holder.Name = "Hub_BoothTracer_Anchor"
    holder.Anchored = true
    holder.CanCollide = false
    holder.CanTouch = false
    holder.CanQuery = false
    holder.CastShadow = false
    holder.Transparency = 1
    holder.Size = Vector3.new(0.1, 0.1, 0.1)
    holder.CFrame = CFrame.new(0, 0, 0)
    holder.Parent = cam
    self.State.MyBoothTracerHolder = holder

    local att0 = Instance.new("Attachment")
    att0.Name = "Hub_BoothTracer_Att0"
    att0.Parent = holder
    self.State.MyBoothAtt0 = att0

    local att1 = Instance.new("Attachment")
    att1.Name = "Hub_BoothTracer_Att1"
    att1.WorldPosition = rootPart.Position + Vector3.new(0, 1, 0)
    att1.Parent = holder
    self.State.MyBoothAtt1 = att1

    local beam = Instance.new("Beam")
    beam.Name = "Hub_BoothTracer_Beam"
    beam.Attachment0 = att0
    beam.Attachment1 = att1
    beam.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, self.Theme.Accent),
        ColorSequenceKeypoint.new(1, self.Theme.AccentGlow)
    })
    beam.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.2),
        NumberSequenceKeypoint.new(0.5, 0.0),
        NumberSequenceKeypoint.new(1, 0.2)
    })
    beam.Width0 = 0.2
    beam.Width1 = 0.2
    beam.FaceCamera = true
    beam.Segments = 10
    beam.Parent = holder
    self.State.MyBoothBeam = beam

    self.State.MyBoothTracerConn = self.Services.RunService.RenderStepped:Connect(function()
        if self.State.Unloaded or not self.Config.MyBoothTracer then
            cleanup()
            return
        end
        local target = self.State.MyBoothTracerTarget
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not (target and target.Parent and hrp and hrp.Parent) then
            beam.Enabled = false
            return
        end
        local curCam = self.Services.Workspace.CurrentCamera
        if curCam and holder.Parent ~= curCam then
            holder.Parent = curCam
        end
        att0.WorldPosition = hrp.Position + Vector3.new(0, -1, 0)
        att1.WorldPosition = target.Position + Vector3.new(0, 1, 0)
        beam.Enabled = true
    end)
end

-- 4. ESP All Claimed Booths (Dynamic Billboard Owner Names)
function Hub:UpdateBoothsEsp(enabled)
    if not self.State.EspFolder then return end

    if not enabled then
        for _, ch in ipairs(self.State.EspFolder:GetChildren()) do
            if ch.Name:find("StandOwner_") then
                ch:Destroy()
            end
        end
        return
    end

    local stands = Hub.Services.Workspace:FindFirstChild("Spawn") and Hub.Services.Workspace.Spawn:FindFirstChild("Hub") and Hub.Services.Workspace.Spawn.Hub:FindFirstChild("Stands")
    if not stands then return end

    local activeNames = {}
    for i, s in ipairs(stands:GetChildren()) do
        local ownerId = s:GetAttribute("Owner")
        local bbName = "StandOwner_" .. tostring(i)

        if ownerId and ownerId ~= 0 and ownerId ~= LocalPlayer.UserId then
            local rootPart = s:FindFirstChild("Root") or s:FindFirstChildOfClass("BasePart")
            if rootPart then
                activeNames[bbName] = true
                local ownerName = "ID: " .. tostring(ownerId)
                local p = Hub.Services.Players:GetPlayerByUserId(ownerId)
                if p then
                    ownerName = p.DisplayName
                else
                    for _, d in ipairs(s:GetDescendants()) do
                        if d:IsA("TextLabel") and (d.Name == "Username" or d.Name == "PlayerName" or d.Name == "Owner") and d.Text ~= "" then
                            ownerName = d.Text:gsub("'s Booth", ""):gsub("'s Stand", "")
                            break
                        end
                    end
                end

                local bb = self.State.EspFolder:FindFirstChild(bbName)
                if not bb then
                    bb = Instance.new("BillboardGui")
                    bb.Name = bbName
                    bb.Size = UDim2.new(0, 115, 0, 22)
                    bb.AlwaysOnTop = true
                    bb.MaxDistance = 0
                    bb.LightInfluence = 0
                    bb.ResetOnSpawn = false
                    bb.StudsOffset = Vector3.new(0, 4.5, 0)
                    bb.Adornee = rootPart
                    bb.Parent = self.State.EspFolder

                    local frame = Instance.new("Frame")
                    frame.Name = "BgFrame"
                    frame.Size = UDim2.new(1, 0, 1, 0)
                    frame.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
                    frame.BackgroundTransparency = 0.2
                    frame.Parent = bb
                    self:Corner(frame, 5)
                    self:Stroke(frame, Color3.fromRGB(50, 50, 70), 1)

                    local icon = Instance.new("ImageLabel")
                    icon.Name = "UserIcon"
                    icon.Size = UDim2.new(0, 12, 0, 12)
                    icon.Position = UDim2.new(0, 5, 0.5, -6)
                    icon.BackgroundTransparency = 1
                    icon.Image = Icons.Player
                    icon.ImageColor3 = Color3.fromRGB(180, 180, 210)
                    icon.Parent = frame

                    local title = Instance.new("TextLabel")
                    title.Name = "OwnerTitle"
                    title.Size = UDim2.new(1, -22, 1, 0)
                    title.Position = UDim2.new(0, 20, 0, 0)
                    title.BackgroundTransparency = 1
                    title.Font = Enum.Font.GothamMedium
                    title.Text = ownerName
                    title.TextColor3 = Color3.fromRGB(220, 220, 240)
                    title.TextSize = 10
                    title.TextXAlignment = Enum.TextXAlignment.Left
                    title.Parent = frame
                else
                    bb.Adornee = rootPart
                    bb.MaxDistance = 0
                    local frame = bb:FindFirstChild("BgFrame") or bb:FindFirstChildOfClass("Frame")
                    if frame then
                        local title = frame:FindFirstChild("OwnerTitle") or frame:FindFirstChildOfClass("TextLabel")
                        if title and title.Text ~= ownerName then
                            title.Text = ownerName
                        end
                    end
                end
            end
        end
    end

    for _, ch in ipairs(self.State.EspFolder:GetChildren()) do
        if ch.Name:find("StandOwner_") and not activeNames[ch.Name] then
            ch:Destroy()
        end
    end
end

local ItemInfoModule = nil
pcall(function()
    ItemInfoModule = require(Hub.Services.ReplicatedStorage.Shared.ItemInfo)
end)

local function FormatNumber(n)
    if not n or type(n) ~= "number" then return tostring(n or 0) end
    local str = tostring(math.floor(n))
    local k
    while true do
        str, k = string.gsub(str, "^(-?%d+)(%d%d%d)", "%1,%2")
        if k == 0 then break end
    end
    return str
end

function Hub:ResolveItemDisplayName(rawName, itemType)
    if not rawName or rawName == "" then return "" end
    if not ItemInfoModule then
        pcall(function()
            ItemInfoModule = require(Hub.Services.ReplicatedStorage.Shared.ItemInfo)
        end)
    end
    if not ItemInfoModule then return rawName end
    if itemType and ItemInfoModule[itemType] and ItemInfoModule[itemType][rawName] then
        local entry = ItemInfoModule[itemType][rawName]
        return entry.DisplayName or entry.Name or rawName
    end
    for _, cat in ipairs({"Emote", "Sword", "Explosion", "Ability", "Booth", "Character", "Title"}) do
        if ItemInfoModule[cat] and ItemInfoModule[cat][rawName] then
            local entry = ItemInfoModule[cat][rawName]
            return entry.DisplayName or entry.Name or rawName
        end
    end
    return rawName
end

local WATCH_KEYS = { "WatchlistEntries", "TeleportList" }

-- True when a booth listing is one of the Watchlist / Teleport items: same type, same internal name,
-- and its variant (finisher, kills, serial) passes the entry's filter.
function Hub:MatchesWatchlist(itemData, keys)
    if type(itemData) ~= "table" then return false end
    local name = itemData.ItemName or (type(itemData.Item) == "table" and itemData.Item.Name)
    if not name then return false end
    local item = type(itemData.Item) == "table" and itemData.Item or { Name = name }
    for _, key in ipairs(keys or WATCH_KEYS) do
        for _, e in ipairs(self.Config[key] or {}) do
            if e.Resolved and not e.Error and e.Type == itemData.Type and e.Resolved == name
                and self:ItemMatchesVariant(e, item) then
                return true, e
            end
        end
    end
    return false
end

function Hub:HasWatchEntries(keys)
    for _, key in ipairs(keys or WATCH_KEYS) do
        if #(self.Config[key] or {}) > 0 then return true end
    end
    return false
end

-- 5. ESP Watchlist Items (Dynamic Billboard above Booths listing Item Name, Amount, Price)
function Hub:UpdateWatchlistEsp(enabled)
    if not self.State.EspFolder then return end

    if not enabled or not self.Config.WatchlistEsp or not self:HasWatchEntries({ "WatchlistEntries" }) then
        for _, ch in ipairs(self.State.EspFolder:GetChildren()) do
            if ch.Name:find("WatchlistStand_") then
                ch:Destroy()
            end
        end
        return
    end

    local stands = Hub.Services.Workspace:FindFirstChild("Spawn") and Hub.Services.Workspace.Spawn:FindFirstChild("Hub") and Hub.Services.Workspace.Spawn.Hub:FindFirstChild("Stands")
    if not stands then return end

    local bc = nil
    pcall(function()
        bc = require(Hub.Services.ReplicatedStorage.Controllers.Booth.BoothController)
    end)
    if not bc or not bc.BoothListings then return end
    local allListings = bc.BoothListings:Get()
    if not allListings then return end

    local activeWatchBillboards = {}

    for i, s in ipairs(stands:GetChildren()) do
        local ownerId = s:GetAttribute("Owner")
        local bbName = "WatchlistStand_" .. tostring(i)

        if ownerId and ownerId ~= 0 and allListings[tostring(ownerId)] then
            local userListings = allListings[tostring(ownerId)]
            local matching = {}

            for listId, itemData in pairs(userListings) do
                local rawName = itemData.ItemName or (itemData.Item and itemData.Item.Name) or ""
                local dispName = self:ResolveItemDisplayName(rawName, itemData.Type)
                if self:MatchesWatchlist(itemData, { "WatchlistEntries" }) then
                    table.insert(matching, {
                        Name = dispName ~= "" and dispName or rawName,
                        Amount = itemData.Amount or 1,
                        Price = itemData.Price or 0
                    })
                end
            end

            if #matching > 0 then
                local rootPart = s:FindFirstChild("Root") or s:FindFirstChildOfClass("BasePart")
                if rootPart then
                    activeWatchBillboards[bbName] = true

                    -- Sort by price ascending
                    table.sort(matching, function(a, b)
                        return (a.Price or 0) < (b.Price or 0)
                    end)

                    local maxDisplay = 6
                    local totalMatches = #matching
                    local displayRows = math.min(totalMatches, maxDisplay)
                    local bbHeight = 22 + (displayRows * 18) + (totalMatches > maxDisplay and 14 or 0) + 6
                    local bbWidth = 230

                    local bb = self.State.EspFolder:FindFirstChild(bbName)
                    if not bb then
                        bb = Instance.new("BillboardGui")
                        bb.Name = bbName
                        bb.Size = UDim2.new(0, bbWidth, 0, bbHeight)
                        bb.AlwaysOnTop = true
                        bb.MaxDistance = 0
                        bb.LightInfluence = 0
                        bb.ResetOnSpawn = false
                        bb.StudsOffset = Vector3.new(0, 7.2, 0)
                        bb.Adornee = rootPart
                        bb.Parent = self.State.EspFolder

                        local frame = Instance.new("Frame")
                        frame.Name = "BgFrame"
                        frame.Size = UDim2.new(1, 0, 1, 0)
                        frame.BackgroundColor3 = Color3.fromRGB(15, 15, 22)
                        frame.BackgroundTransparency = 0.12
                        frame.BorderSizePixel = 0
                        frame.Parent = bb
                        self:Corner(frame, 6)
                        self:Stroke(frame, Color3.fromRGB(255, 205, 50), 1.5)

                        local header = Instance.new("Frame")
                        header.Name = "Header"
                        header.Size = UDim2.new(1, 0, 0, 20)
                        header.BackgroundTransparency = 1
                        header.Parent = frame

                        local badge = Instance.new("TextLabel")
                        badge.Name = "Badge"
                        badge.Size = UDim2.new(1, -12, 1, 0)
                        badge.Position = UDim2.new(0, 8, 0, 2)
                        badge.BackgroundTransparency = 1
                        badge.Font = Enum.Font.GothamBold
                        badge.Text = "НАЙДЕНО В ЛАВКЕ"
                        badge.TextColor3 = Color3.fromRGB(255, 215, 0)
                        badge.TextSize = 10
                        badge.TextXAlignment = Enum.TextXAlignment.Left
                        badge.Parent = header

                        local itemsContainer = Instance.new("Frame")
                        itemsContainer.Name = "ItemsContainer"
                        itemsContainer.Size = UDim2.new(1, -16, 1, -24)
                        itemsContainer.Position = UDim2.new(0, 8, 0, 20)
                        itemsContainer.BackgroundTransparency = 1
                        itemsContainer.Parent = frame

                        local listLayout = Instance.new("UIListLayout")
                        listLayout.Name = "Layout"
                        listLayout.FillDirection = Enum.FillDirection.Vertical
                        listLayout.SortOrder = Enum.SortOrder.LayoutOrder
                        listLayout.Padding = UDim.new(0, 2)
                        listLayout.Parent = itemsContainer
                    else
                        bb.Adornee = rootPart
                        bb.Size = UDim2.new(0, bbWidth, 0, bbHeight)
                    end

                    local frame = bb:FindFirstChild("BgFrame")
                    local itemsContainer = frame and frame:FindFirstChild("ItemsContainer")
                    if itemsContainer then
                        for _, child in ipairs(itemsContainer:GetChildren()) do
                            if child:IsA("TextLabel") then
                                child:Destroy()
                            end
                        end

                        for idx = 1, displayRows do
                            local item = matching[idx]
                            local row = Instance.new("TextLabel")
                            row.Name = "Row_" .. tostring(idx)
                            row.LayoutOrder = idx
                            row.Size = UDim2.new(1, 0, 0, 16)
                            row.BackgroundTransparency = 1
                            row.Font = Enum.Font.GothamMedium
                            row.RichText = true
                            row.Text = string.format("<b><font color=\"#FFFFFF\">%s</font></b> <font color=\"#80C0FF\">x%s</font>  <font color=\"#FFD700\"><b>%s токенов</b></font>",
                                item.Name,
                                tostring(item.Amount),
                                FormatNumber(item.Price)
                            )
                            row.TextSize = 11
                            row.TextXAlignment = Enum.TextXAlignment.Left
                            row.TextStrokeTransparency = 0.5
                            row.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                            row.Parent = itemsContainer
                        end

                        if totalMatches > maxDisplay then
                            local moreRow = Instance.new("TextLabel")
                            moreRow.Name = "MoreRow"
                            moreRow.LayoutOrder = maxDisplay + 1
                            moreRow.Size = UDim2.new(1, 0, 0, 14)
                            moreRow.BackgroundTransparency = 1
                            moreRow.Font = Enum.Font.GothamMedium
                            moreRow.Text = string.format("... и еще %d предм.", totalMatches - maxDisplay)
                            moreRow.TextColor3 = Color3.fromRGB(180, 180, 195)
                            moreRow.TextSize = 10
                            moreRow.TextXAlignment = Enum.TextXAlignment.Left
                            moreRow.Parent = itemsContainer
                        end
                    end
                end
            end
        end
    end

    for _, ch in ipairs(self.State.EspFolder:GetChildren()) do
        if ch.Name:find("WatchlistStand_") and not activeWatchBillboards[ch.Name] then
            ch:Destroy()
        end
    end
end

-- Safe Real-time ESP & Booth Watcher (Passive polling without hooking workspace instances)
function Hub:SetupEspUpdater()
    if self.State.EspWatcherRunning then return end
    self.State.EspWatcherRunning = true

    -- Real-time BoothListings change hook for instant watchlist updates.
    -- Replion: OnChange(path, cb) needs a path; OnDataChange(cb) fires on any change of the whole table.
    if not self.State.WatchlistListingConn then
        pcall(function()
            local bc = require(Hub.Services.ReplicatedStorage.Controllers.Booth.BoothController)
            if bc and bc.BoothListings and bc.BoothListings.OnDataChange then
                self.State.WatchlistListingConn = bc.BoothListings:OnDataChange(function()
                    if self.Config.WatchlistEsp then
                        self:OnHubThread(function()
                            self:UpdateWatchlistEsp(true)
                        end)
                    end
                end)
            end
        end)
    end

    -- A player who joins already has listings, but the stand gets its Owner only when they claim it.
    -- BoothListings does not change at that moment, so watch the stands' Owner attribute as well.
    pcall(function()
        local stands = Hub.Services.Workspace.Spawn.Hub.Stands
        local pending = false
        local function queue(stand)
            if stand then
                local o = stand:GetAttribute("Owner")
                if o and o ~= 0 then
                    self.State.BoothClaimedAt = self.State.BoothClaimedAt or {}
                    self.State.BoothClaimedAt[tostring(o)] = os.clock()
                    -- a seller just sat down: buy immediately, no 0.25 s wait
                    if self.Config.AutoBuy then self:OnHubThread(function() self:AutoBuyScan() end) end
                end
            end
            if pending or self.State.Unloaded then return end
            pending = true
            task.delay(0.25, function()
                pending = false
                self:OnHubThread(function()
                    if self.Config.WatchlistEsp then pcall(function() self:UpdateWatchlistEsp(true) end) end
                    if self.Config.EspBooths then pcall(function() self:UpdateBoothsEsp(true) end) end
                    self:RefreshWatchPanel()
                end)
            end)
        end
        local function hook(stand)
            table.insert(self.State.Connections, stand:GetAttributeChangedSignal("Owner"):Connect(function() queue(stand) end))
        end
        for _, st in ipairs(stands:GetChildren()) do hook(st) end
        table.insert(self.State.Connections, stands.ChildAdded:Connect(function(st)
            hook(st)
            queue(st)
        end))
    end)

    task.spawn(function()
        while not self.State.Unloaded and task.wait(3.5) do
            if self.State.Unloaded then break end
            if self.Config.EspMyBooth then
                pcall(function() self:UpdateMyBoothEsp(true) end)
            end
            if self.Config.MyBoothTracer then
                pcall(function() self:UpdateMyBoothTracer(true) end)
            end
            if self.Config.EspBooths then
                pcall(function() self:UpdateBoothsEsp(true) end)
            end
            if self.Config.WatchlistEsp then
                pcall(function() self:UpdateWatchlistEsp(true) end)
            end
            if self.Config.AutoClaimBooth and not self:HasClaimedBooth() then
                pcall(function() self:ClaimNearestBooth() end)
            end
        end
    end)
end

-- Helper: Extract Booth/Inventory Item & Metadata under Mouse or Click Position (100% passive)
function Hub:GetBoothItemAtPosition(posX, posY)
    local pg = LocalPlayer:FindFirstChild("PlayerGui")
    if not pg then return nil, nil end
    local guis = pg:GetGuiObjectsAtPosition(posX, posY)

    local function inferHintCategory(inst)
        local p = inst
        for _ = 1, 10 do
            if not p or p == pg then break end
            local attr = p:GetAttribute("ItemType") or p:GetAttribute("Type") or p:GetAttribute("Category")
            if attr == "Sword" or attr == "Emote" or attr == "Explosion" then
                return attr
            end
            local n = p.Name:lower()
            if n == "emotes" or n == "emote" then return "Emote"
            elseif n == "explosions" or n == "explosion" then return "Explosion"
            elseif n == "swords" or n == "sword" then return "Sword"
            end
            p = p.Parent
        end
        return nil
    end

    local function cleanItemText(txt)
        local raw = tostring(txt):gsub("<[^>]->", ""):gsub("[\r\n\t]+", " ")
        raw = raw:gsub("%s*%(x%d+%)", "")
        raw = raw:gsub("^\"(.-)\"%s*RAP History$", "%1")
        raw = raw:match("^%s*(.-)%s*$") or raw
        return raw
    end

    for _, g in ipairs(guis) do
        local current = g
        for _ = 1, 5 do
            if not current or current == pg or current:IsA("ScreenGui") then break end
            -- Never climb into a list/grid container that holds multiple cards
            if current:IsA("ScrollingFrame") or current:FindFirstChildOfClass("UIGridLayout") or current:FindFirstChildOfClass("UIListLayout") then
                break
            end

            local lbl = current:FindFirstChild("ItemName", true)
            if lbl and lbl:IsA("TextLabel") and lbl.Visible then
                -- Skip hidden UI templates inside UIGridLayout/UIListLayout
                local inLayoutTemplate = false
                local checkP = lbl.Parent
                while checkP and checkP ~= current do
                    if checkP:IsA("UIGridLayout") or checkP:IsA("UIListLayout") then
                        inLayoutTemplate = true
                        break
                    end
                    checkP = checkP.Parent
                end

                if not inLayoutTemplate and lbl.Text ~= "" and lbl.Text ~= "ItemName" and lbl.Text ~= "Booth Name" and lbl.Text ~= "Explosion Name" then
                    local rawText = cleanItemText(lbl.Text)
                    if rawText ~= "" then
                        local iconImg = nil
                        local vec = current:FindFirstChild("Vector", true) or current:FindFirstChild("Icon", true)
                        if vec and (vec:IsA("ImageLabel") or vec:IsA("ImageButton")) and vec.Image ~= "" then
                            iconImg = vec.Image
                        end

                        local listingId = nil
                        if current.Parent and current.Parent ~= pg and not current.Parent:IsA("ScreenGui") then
                            listingId = current.Parent.Name
                        end

                        local meta = {
                            Icon = iconImg,
                            ListingId = listingId,
                            CardName = current.Name,
                            HintCategory = inferHintCategory(current),
                        }
                        return rawText, meta
                    end
                end
            end
            current = current.Parent
        end
    end
    return nil, nil
end

function Hub:GetHoveredBoothItem()
    local mousePos = self.Services.UserInputService:GetMouseLocation()
    return self:GetBoothItemAtPosition(mousePos.X, mousePos.Y)
end

-- 5. Passive Item Selection Tracker on Booths (Zero interference with game purchase buttons)
function Hub:SetupBoothItemTracker()
    local conn = self.Services.UserInputService.InputEnded:Connect(function(input, gpe)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            local exact = self:GetHoveredItemExact()
            if exact then
                self.State.LastSelectedExact = exact
                self.State.LastSelectedBoothItem = exact.Display
                self.State.LastSelectedBoothMeta = nil
                local variant = self:DescribeVariant(exact.Type, exact.Item)
                self:Notify("Index", string.format("Выбран: %s, %s%s", exact.Display, AutoTradeTypeRu[exact.Type] or exact.Type,
                    variant ~= "" and (", " .. variant) or ""))
                return
            end
            local itemName, meta = self:GetBoothItemAtPosition(input.Position.X, input.Position.Y)
            if itemName and itemName ~= "" then
                self.State.LastSelectedExact = nil
                self.State.LastSelectedBoothItem = itemName
                self.State.LastSelectedBoothMeta = meta
                self:Notify("Index", "Выбран: " .. itemName)
            end
        end
    end)
    table.insert(self.State.Connections, conn)
end

-- Helper: Fast Load & Anti-Freeze (Skips intro cutscenes, blackouts & popups)
function Hub:ApplyFastLoad()
    if not self.Config.FastLoad then return end

    local function dismissCutscenes(pg)
        if not pg then return end

        -- 1. Remove native loading screens safely
        pcall(function()
            local rf = self.Services.ReplicatedFirst or getService("ReplicatedFirst")
            if rf then
                rf:RemoveDefaultLoadingScreen()
                if rf:FindFirstChild("TeleportUI") then
                    rf.TeleportUI.Enabled = false
                end
            end
        end)

        -- 2. SkipCutscene button (ONLY fire if enabled and visible to prevent click sound spam!)
        local sc = pg:FindFirstChild("SkipCutscene")
        if sc and sc.Enabled and sc:FindFirstChild("Skip") and sc.Skip.Visible then
            pcall(function()
                if firesignal then
                    firesignal(sc.Skip.Activated)
                else
                    for _, c in ipairs(getconnections(sc.Skip.Activated)) do c:Fire() end
                end
            end)
            pcall(function() sc.Enabled = false end)
        end

        -- 3. Cutscene with Skip button (ONLY fire if enabled and visible!)
        local cs = pg:FindFirstChild("Cutscene")
        if cs and cs.Enabled and cs:FindFirstChild("Skip") and cs.Skip.Visible then
            pcall(function()
                if firesignal then
                    firesignal(cs.Skip.Activated)
                else
                    for _, c in ipairs(getconnections(cs.Skip.Activated)) do c:Fire() end
                end
            end)
            pcall(function() cs.Enabled = false end)
        end

        -- 4. CutsceneOutside & CutsceneWaiting
        local co = pg:FindFirstChild("CutsceneOutside")
        if co and co.Enabled then co.Enabled = false end
        local cw = pg:FindFirstChild("CutsceneWaiting")
        if cw and cw.Enabled then cw.Enabled = false end

        -- 5. Tutorial & Popups
        local tsp = pg:FindFirstChild("TutorialSkipPrompt")
        if tsp and tsp.Enabled then tsp.Enabled = false end
        local dlg = pg:FindFirstChild("Dialogue")
        if dlg and dlg.Enabled then dlg.Enabled = false end
        local wb = pg:FindFirstChild("WelcomeBack")
        if wb and wb.Enabled then wb.Enabled = false end
        local nwb = pg:FindFirstChild("NewWelcomeBack")
        if nwb and nwb.Enabled then nwb.Enabled = false end
        local rtp = pg:FindFirstChild("RegionalTournamentPopups")
        if rtp and rtp.Enabled then rtp.Enabled = false end

        -- 6. Blackouts (NEVER touch IndexScreenBlackout while searching sellers!)
        if not self.State.IsSearchingSellers then
            local isb = pg:FindFirstChild("IndexScreenBlackout")
            if isb and isb.Enabled then
                local index = pg:FindFirstChild("Index")
                if not index or not index.Enabled then
                    isb.Enabled = false
                end
            end
        end
        local rpb = pg:FindFirstChild("RobloxPurchaseScreenBlackout")
        if rpb and rpb.Enabled then rpb.Enabled = false end

        -- 7. Restore Camera if frozen in cinematic/scriptable
        pcall(function()
            local cam = Hub.Services.Workspace.CurrentCamera
            if cam and cam.CameraType == Enum.CameraType.Scriptable and LocalPlayer.Character then
                local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                if hum then
                    cam.CameraType = Enum.CameraType.Custom
                    cam.CameraSubject = hum
                end
            end
        end)

        -- 8. Disable heavy post-processing effects for instant performance
        pcall(function()
            local lighting = Hub.Services.Lighting
            lighting.GlobalShadows = false
            for _, eff in ipairs(lighting:GetChildren()) do
                if eff:IsA("BlurEffect") or eff:IsA("BloomEffect") or eff:IsA("DepthOfFieldEffect") or eff:IsA("ColorCorrectionEffect") then
                    eff.Enabled = false
                end
            end
        end)

        -- 9. Ultra Fast Load: Strip particles, beams, water waves, leaderboards
        if self.Config.UltraFastLoad then
            self:ApplyUltraFastLoad(true)
        end
    end

    -- Run immediate pass
    pcall(function()
        local pg = LocalPlayer:FindFirstChild("PlayerGui")
        dismissCutscenes(pg)
    end)

    -- Persistent Watcher: fast pass during first 8s + ChildAdded hook
    if not self.State.FastLoadWatcher then
        self.State.FastLoadWatcher = true

        -- Hook PlayerGui.ChildAdded
        pcall(function()
            local pg = LocalPlayer:FindFirstChild("PlayerGui")
            if pg then
                local conn = pg.ChildAdded:Connect(function(child)
                    if self.Config.FastLoad then
                        task.defer(function()
                            dismissCutscenes(pg)
                        end)
                    end
                end)
                table.insert(self.State.Connections, conn)
            end
        end)

        -- Polling loop (slow and silent after initial 8 seconds)
        task.spawn(function()
            local startTime = tick()
            while not self.State.Unloaded do
                local elapsed = tick() - startTime
                local waitTime = (elapsed < 8) and 0.25 or 2.0
                task.wait(waitTime)

                if self.Config.FastLoad then
                    pcall(function()
                        local pg = LocalPlayer:FindFirstChild("PlayerGui")
                        dismissCutscenes(pg)
                    end)
                end
            end
        end)
    end
end

-- Helper: Ultra Fast Load & FPS Booster (Strips particles, beams, shaders, leaderboards for max FPS & instant load)
function Hub:ApplyUltraFastLoad(enable)
    if enable then
        if self.State.UltraFastLoadActive then return end
        self.State.UltraFastLoadActive = true

        pcall(function()
            local ws = Hub.Services.Workspace
            local lighting = Hub.Services.Lighting

            -- 1. Lighting post-processing
            if self.State.StrippedEffects.Shadows == nil then
                self.State.StrippedEffects.Shadows = lighting.GlobalShadows
            end
            lighting.GlobalShadows = false

            for _, fx in ipairs(lighting:GetChildren()) do
                if fx:IsA("PostProcessEffect") then
                    if self.State.StrippedEffects.Lighting[fx] == nil then
                        self.State.StrippedEffects.Lighting[fx] = fx.Enabled
                    end
                    fx.Enabled = false
                elseif fx:IsA("Atmosphere") then
                    if self.State.StrippedEffects.Lighting[fx] == nil then
                        self.State.StrippedEffects.Lighting[fx] = fx.Density
                    end
                    fx.Density = 0
                end
            end

            -- 2. Workspace Particles, Beams, Trails, Fire, Smoke, Sparkles
            for _, d in ipairs(ws:GetDescendants()) do
                if d:IsA("ParticleEmitter") or d:IsA("Beam") or d:IsA("Trail") or d:IsA("Fire") or d:IsA("Smoke") or d:IsA("Sparkles") then
                    if self.State.StrippedEffects.Particles[d] == nil then
                        self.State.StrippedEffects.Particles[d] = d.Enabled
                    end
                    d.Enabled = false
                end
            end

            -- 3. Leaderboards (11,400 decorative parts in Plaza)
            local lb = ws:FindFirstChild("Leaderboards")
            if lb and lb.Parent == ws then
                self.State.StrippedEffects.Leaderboard = lb
                lb.Parent = nil
            end

            -- 4. Terrain water waves & reflections
            local terrain = ws.Terrain
            if terrain then
                if self.State.StrippedEffects.Terrain.WaterWaveSpeed == nil then
                    self.State.StrippedEffects.Terrain.WaterWaveSpeed = terrain.WaterWaveSpeed
                    self.State.StrippedEffects.Terrain.WaterWaveSize = terrain.WaterWaveSize
                    self.State.StrippedEffects.Terrain.WaterReflectance = terrain.WaterReflectance
                end
                terrain.WaterWaveSpeed = 0
                terrain.WaterWaveSize = 0
                terrain.WaterReflectance = 0
            end

            -- 5. Mute background 3D Plaza music/ambient sounds (keep UI sounds)
            for _, s in ipairs(ws:GetDescendants()) do
                if s:IsA("Sound") and s.Playing and s.Looped then
                    if self.State.StrippedEffects.Sounds[s] == nil then
                        self.State.StrippedEffects.Sounds[s] = s.Volume
                    end
                    s.Volume = 0
                end
            end
        end)
    else
        if not self.State.UltraFastLoadActive then return end
        self.State.UltraFastLoadActive = false

        pcall(function()
            local ws = Hub.Services.Workspace
            local lighting = Hub.Services.Lighting

            -- 1. Restore Lighting
            if self.State.StrippedEffects.Shadows ~= nil then
                lighting.GlobalShadows = self.State.StrippedEffects.Shadows
            end
            for fx, orig in pairs(self.State.StrippedEffects.Lighting or {}) do
                if fx and fx.Parent then
                    if fx:IsA("PostProcessEffect") then
                        fx.Enabled = orig
                    elseif fx:IsA("Atmosphere") then
                        fx.Density = orig
                    end
                end
            end

            -- 2. Restore Particles
            for d, orig in pairs(self.State.StrippedEffects.Particles or {}) do
                if d and d.Parent then d.Enabled = orig end
            end

            -- 3. Restore Leaderboards
            if self.State.StrippedEffects.Leaderboard and self.State.StrippedEffects.Leaderboard.Parent == nil then
                self.State.StrippedEffects.Leaderboard.Parent = ws
            end

            -- 4. Restore Terrain
            local terrain = ws.Terrain
            if terrain and self.State.StrippedEffects.Terrain.WaterWaveSpeed ~= nil then
                terrain.WaterWaveSpeed = self.State.StrippedEffects.Terrain.WaterWaveSpeed
                terrain.WaterWaveSize = self.State.StrippedEffects.Terrain.WaterWaveSize
                terrain.WaterReflectance = self.State.StrippedEffects.Terrain.WaterReflectance
            end

            -- 5. Restore Sounds
            for s, orig in pairs(self.State.StrippedEffects.Sounds or {}) do
                if s and s.Parent then s.Volume = orig end
            end

            -- Reset storage
            self.State.StrippedEffects = {
                Particles = {},
                Lighting = {},
                Terrain = {},
                Sounds = {},
                Leaderboard = nil,
            }
        end)
    end
end

-- Helper: Match all current listings against Watchlist & TeleportItem
function Hub:CollectMatchingListings(allListings)
    local watchItems = {}
    for _, key in ipairs(WATCH_KEYS) do
        for _, e in ipairs(self.Config[key] or {}) do
            table.insert(watchItems, e)
        end
    end

    local foundList = {}
    if not allListings or #watchItems == 0 then
        return foundList, watchItems
    end

    local boothOwners = self:GetBoothOwners()
    for ownerId, items in pairs(allListings) do
        local sellerName = nil
        local pl = Hub.Services.Players:GetPlayerByUserId(tonumber(ownerId))
        if pl then
            sellerName = pl.Name
        else
            pcall(function()
                sellerName = Hub.Services.Players:GetNameFromUserIdAsync(tonumber(ownerId))
            end)
        end
        sellerName = sellerName or ("ID:" .. tostring(ownerId))

        for listId, itemData in pairs(items) do
            local rawName = itemData.ItemName or (itemData.Item and itemData.Item.Name) or ""
            local dispName = self:ResolveItemDisplayName(rawName, itemData.Type)
            if self:MatchesWatchlist(itemData) then
                table.insert(foundList, {
                    Id = tostring(ownerId) .. "_" .. tostring(listId),
                    Name = dispName ~= "" and dispName or rawName,
                    Variant = self:DescribeVariant(itemData.Type, type(itemData.Item) == "table" and itemData.Item or {}),
                    Amount = itemData.Amount or 1,
                    Price = itemData.Price or 0,
                    Seller = sellerName,
                    HasBooth = boothOwners[tostring(ownerId)] == true,
                })
            end
        end
    end

    -- sellers sitting in a booth first (those can be bought now), then cheapest first
    table.sort(foundList, function(a, b)
        if a.HasBooth ~= b.HasBooth then return a.HasBooth end
        return (a.Price or 0) < (b.Price or 0)
    end)

    return foundList, watchItems
end

-- Helper: Top Banner Notification on Server Join / Rescan for Watchlist items

-- Helper: Permanent Live Observer for new booth listings while on server
-- ==================== WATCHLIST PANEL ====================
-- Always-open side panel (black and white) with every lot on this server that matches Watchlist / Seller Teleport.
-- Updates live: a lot appears when someone lists it or sits down with it, disappears when it is sold, removed
-- or the seller leaves. Drag it by the header; toggle it with the Watchlist Panel switch or its keybind.
local WP_W, WP_ROW, WP_VISIBLE = 300, 22, 10
local WP_PRICE_W, WP_SELLER_W = 66, 104
local WP = {
    Bg = Color3.fromRGB(10, 10, 12), Line = Color3.fromRGB(58, 58, 62), White = Color3.fromRGB(245, 245, 245),
    Light = Color3.fromRGB(200, 200, 204), Grey = Color3.fromRGB(130, 130, 136), Dark = Color3.fromRGB(85, 85, 90),
}

function Hub:SetupWatchPanel()
    local gui = self.State.Gui
    if not gui or (self.State.WatchPanel and self.State.WatchPanel.Parent) then return end

    local panel = Instance.new("Frame")
    panel.Name = "WatchlistPanel"
    panel.AnchorPoint = Vector2.new(1, 0.5)
    panel.Position = UDim2.new(1, -16, 0.5, 0)
    panel.Size = UDim2.new(0, WP_W, 0, 0)
    panel.AutomaticSize = Enum.AutomaticSize.Y
    panel.BackgroundColor3 = WP.Bg
    panel.Visible = self.Config.WatchPanel ~= false
    panel.ZIndex = 300
    panel.Parent = gui
    self:Corner(panel, 8)
    self:Stroke(panel, WP.Line, 1)
    self.State.WatchPanel = panel

    self:ApplyWatchPanelPos()

    local layout = Instance.new("UIListLayout")
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = panel

    -- header: title, counter, close; drag handle
    local header = Instance.new("Frame")
    header.Size = UDim2.new(1, 0, 0, 30)
    header.BackgroundTransparency = 1
    header.Active = true
    header.LayoutOrder = 1
    header.Parent = panel
    local hIcon = Instance.new("ImageLabel")
    hIcon.Size = UDim2.new(0, 14, 0, 14)
    hIcon.Position = UDim2.new(0, 10, 0.5, -7)
    hIcon.BackgroundTransparency = 1
    hIcon.Image = Icons.Watchlist
    hIcon.ImageColor3 = WP.White
    hIcon.Parent = header
    local title = Instance.new("TextLabel")
    title.Position = UDim2.new(0, 30, 0, 0)
    title.Size = UDim2.new(1, -110, 1, 0)
    title.BackgroundTransparency = 1
    title.Font = Enum.Font.GothamBold
    title.Text = "Watchlist"
    title.TextColor3 = WP.White
    title.TextSize = 12
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = header
    local counter = Instance.new("TextLabel")
    counter.AnchorPoint = Vector2.new(1, 0.5)
    counter.Position = UDim2.new(1, -34, 0.5, 0)
    counter.Size = UDim2.new(0, 0, 0, 18)
    counter.AutomaticSize = Enum.AutomaticSize.X
    counter.BackgroundColor3 = Color3.fromRGB(28, 28, 31)
    counter.Font = Enum.Font.GothamBold
    counter.Text = "0"
    counter.TextColor3 = WP.Light
    counter.TextSize = 10
    counter.Parent = header
    self:Corner(counter, 9)
    local cPad = Instance.new("UIPadding")
    cPad.PaddingLeft = UDim.new(0, 7)
    cPad.PaddingRight = UDim.new(0, 7)
    cPad.Parent = counter
    local closeBtn = Instance.new("TextButton")
    closeBtn.AnchorPoint = Vector2.new(1, 0.5)
    closeBtn.Position = UDim2.new(1, -8, 0.5, 0)
    closeBtn.Size = UDim2.new(0, 20, 0, 20)
    closeBtn.BackgroundColor3 = Color3.fromRGB(28, 28, 31)
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.Text = "×"
    closeBtn.TextColor3 = WP.Light
    closeBtn.TextSize = 12
    closeBtn.Parent = header
    self:Corner(closeBtn, 4)
    closeBtn.MouseButton1Click:Connect(function()
        local setter = self.Controls.Toggles.WatchPanel
        if setter then setter(false, true) else self:ToggleWatchPanel(false) end
    end)

    local sep = Instance.new("Frame")
    sep.Size = UDim2.new(1, 0, 0, 1)
    sep.BackgroundColor3 = WP.Line
    sep.BorderSizePixel = 0
    sep.LayoutOrder = 2
    sep.Parent = panel

    local body = Instance.new("Frame")
    body.Size = UDim2.new(1, 0, 0, 0)
    body.AutomaticSize = Enum.AutomaticSize.Y
    body.BackgroundTransparency = 1
    body.LayoutOrder = 3
    body.Parent = panel
    local bPad = Instance.new("UIPadding")
    bPad.PaddingTop = UDim.new(0, 6)
    bPad.PaddingBottom = UDim.new(0, 8)
    bPad.PaddingLeft = UDim.new(0, 8)
    bPad.PaddingRight = UDim.new(0, 8)
    bPad.Parent = body
    local bLayout = Instance.new("UIListLayout")
    bLayout.SortOrder = Enum.SortOrder.LayoutOrder
    bLayout.Padding = UDim.new(0, 4)
    bLayout.Parent = body

    local function cell(parent, text, xs, xo, ws, wo, color, font, align)
        local l = Instance.new("TextLabel")
        l.Position = UDim2.new(xs, xo, 0, 0)
        l.Size = UDim2.new(ws, wo, 1, 0)
        l.BackgroundTransparency = 1
        l.Font = font or Enum.Font.GothamMedium
        l.RichText = true
        l.Text = text
        l.TextColor3 = color
        l.TextSize = 10
        l.TextXAlignment = align or Enum.TextXAlignment.Left
        l.TextTruncate = Enum.TextTruncate.AtEnd
        l.Parent = parent
        return l
    end
    local NAME_W = -(WP_PRICE_W + WP_SELLER_W + 10)

    local colHead = Instance.new("Frame")
    colHead.Size = UDim2.new(1, 0, 0, 14)
    colHead.BackgroundTransparency = 1
    colHead.LayoutOrder = 1
    colHead.Parent = body
    cell(colHead, "Предмет", 0, 6, 1, NAME_W, WP.Grey)
    cell(colHead, "Цена", 1, -(WP_PRICE_W + WP_SELLER_W), 0, WP_PRICE_W - 6, WP.Grey, nil, Enum.TextXAlignment.Right)
    cell(colHead, "Продавец", 1, -WP_SELLER_W, 0, WP_SELLER_W - 4, WP.Grey)

    local scroll = Instance.new("ScrollingFrame")
    scroll.Size = UDim2.new(1, 0, 0, WP_ROW)
    scroll.BackgroundTransparency = 1
    scroll.BorderSizePixel = 0
    scroll.ScrollBarThickness = 3
    scroll.ScrollBarImageColor3 = WP.Dark
    scroll.ScrollingDirection = Enum.ScrollingDirection.Y
    scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
    scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    scroll.LayoutOrder = 2
    scroll.Parent = body
    local sLayout = Instance.new("UIListLayout")
    sLayout.SortOrder = Enum.SortOrder.LayoutOrder
    sLayout.Padding = UDim.new(0, 2)
    sLayout.Parent = scroll

    local empty = Instance.new("TextLabel")
    empty.Size = UDim2.new(1, 0, 0, 0)
    empty.AutomaticSize = Enum.AutomaticSize.Y
    empty.BackgroundTransparency = 1
    empty.Font = Enum.Font.GothamMedium
    empty.TextColor3 = WP.Grey
    empty.TextSize = 10
    empty.TextWrapped = true
    empty.TextXAlignment = Enum.TextXAlignment.Left
    empty.LayoutOrder = 3
    empty.Parent = body

    self.State.WatchPanelParts = { Scroll = scroll, Empty = empty, Counter = counter, ColHead = colHead, Cell = cell, NameW = NAME_W }

    -- drag by the header; the spot is remembered in the config
    local dragging, dragStart, startPos = false, nil, nil
    header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            -- AbsolutePosition is measured below the top bar even though this ScreenGui ignores the inset,
            -- so convert relative to the ScreenGui itself; otherwise the panel jumps up by the top bar height.
            local rel = panel.AbsolutePosition - gui.AbsolutePosition
            panel.AnchorPoint = Vector2.new(0, 0)
            panel.Position = UDim2.fromOffset(math.floor(rel.X + 0.5), math.floor(rel.Y + 0.5))
            startPos = panel.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End and dragging then
                    dragging = false
                    self.Config.WatchPanelPos = string.format("p:%d,%d", panel.Position.X.Offset, panel.Position.Y.Offset)
                end
            end)
        end
    end)
    table.insert(self.State.Connections, self.Services.UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local d = input.Position - dragStart
            -- keep at least the header on screen
            local view = gui.AbsoluteSize
            local x = math.clamp(startPos.X.Offset + d.X, -WP_W + 60, view.X - 60)
            local y = math.clamp(startPos.Y.Offset + d.Y, 0, view.Y - 30)
            panel.Position = UDim2.fromOffset(x, y)
        end
    end))

    -- players leaving / joining change seller names and booths; the 2 s loop is a safety net for anything missed
    local function soon() self:OnHubThread(function() self:RefreshWatchPanel() end) end
    table.insert(self.State.Connections, self.Services.Players.PlayerRemoving:Connect(soon))
    table.insert(self.State.Connections, self.Services.Players.PlayerAdded:Connect(soon))
    task.spawn(function()
        while not self.State.Unloaded and panel.Parent do
            task.wait(2)
            self:RefreshWatchPanel()
        end
    end)
    self:RefreshWatchPanel(true)
end

-- Puts the panel where the config says: "p:x,y" = offsets inside the ScreenGui, empty = default spot
-- (right edge, vertical middle). Older saves without the "p:" prefix used another origin and are ignored.
function Hub:ApplyWatchPanelPos()
    local panel = self.State.WatchPanel
    if not panel then return end
    local px, py = tostring(self.Config.WatchPanelPos or ""):match("^p:(-?%d+),(-?%d+)$")
    if px then
        panel.AnchorPoint = Vector2.new(0, 0)
        panel.Position = UDim2.fromOffset(tonumber(px), tonumber(py))
    else
        panel.AnchorPoint = Vector2.new(1, 0.5)
        panel.Position = UDim2.new(1, -16, 0.5, 0)
    end
end

function Hub:ResetWatchPanelPos()
    self.Config.WatchPanelPos = ""
    self:ApplyWatchPanelPos()
end

function Hub:ToggleWatchPanel(state)
    if state == nil then state = not self.Config.WatchPanel end
    self.Config.WatchPanel = state
    if not (self.State.WatchPanel and self.State.WatchPanel.Parent) then self:SetupWatchPanel() end
    if self.State.WatchPanel then
        self.State.WatchPanel.Visible = state
        if state then self:RefreshWatchPanel(true) end
    end
end

-- Rebuilds the list when the set of lots changed (or force). New lots play a short sound.
function Hub:RefreshWatchPanel(force)
    local parts = self.State.WatchPanelParts
    if not parts or self.State.WatchPanelBusy or self.State.Unloaded then return end
    self.State.WatchPanelBusy = true
    task.spawn(function()
        local ok, err = pcall(function()
            local m = self:GetTradeModules()
            local all = m and m.Booth.BoothListings:Get()
            local list, watchItems = self:CollectMatchingListings(all)

            local newOne = false
            for _, f in ipairs(list) do
                if not self.State.NotifiedListings[f.Id] then
                    self.State.NotifiedListings[f.Id] = true
                    newOne = true
                end
            end
            if newOne and self.State.WatchPanelPrimed then
                pcall(function()
                    local sound = Instance.new("Sound")
                    sound.SoundId = "rbxassetid://1053296915"
                    sound.Volume = 0.55
                    sound.Parent = self.Services.SoundService
                    sound:Play()
                    local debris = self.Services.Debris or getService("Debris")
                    if debris then debris:AddItem(sound, 3) end
                end)
            end
            self.State.WatchPanelPrimed = true

            local ids = {}
            for _, f in ipairs(list) do ids[#ids + 1] = f.Id .. ":" .. tostring(f.Price) .. ":" .. tostring(f.HasBooth) .. ":" .. tostring(f.Seller) end
            local sig = table.concat(ids, "|") .. "#" .. tostring(#watchItems)
            if sig == self.State.WatchPanelSig and not force then return end
            self.State.WatchPanelSig = sig

            local scroll, cell, NAME_W = parts.Scroll, parts.Cell, parts.NameW
            for _, ch in ipairs(scroll:GetChildren()) do
                if ch:IsA("Frame") then ch:Destroy() end
            end
            local inBooth = 0
            for _, f in ipairs(list) do if f.HasBooth then inBooth += 1 end end
            parts.Counter.Text = (#list > inBooth) and string.format("%d / %d", inBooth, #list) or tostring(#list)
            parts.Counter.TextColor3 = #list > 0 and WP.White or WP.Grey

            local scrollable = #list > WP_VISIBLE
            for i, f in ipairs(list) do
                local r = Instance.new("Frame")
                r.Size = UDim2.new(1, scrollable and -6 or 0, 0, WP_ROW)
                r.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                r.BackgroundTransparency = f.HasBooth and 0.95 or 0.985
                r.LayoutOrder = i
                r.Parent = scroll
                self:Corner(r, 4)
                local name = string.format("<b>%s</b>", f.Name)
                if f.Variant and f.Variant ~= "" then
                    name = name .. string.format(" <font color=\"#828288\">%s</font>", f.Variant)
                end
                if (f.Amount or 1) > 1 then
                    name = name .. string.format(" <font color=\"#C8C8CC\">x%d</font>", f.Amount)
                end
                local nameColor = f.HasBooth and WP.White or WP.Grey
                cell(r, name, 0, 6, 1, NAME_W, nameColor)
                cell(r, FormatNumber(f.Price), 1, -(WP_PRICE_W + WP_SELLER_W), 0, WP_PRICE_W - 6,
                    f.HasBooth and WP.White or WP.Grey, Enum.Font.GothamBold, Enum.TextXAlignment.Right)
                local seller = f.HasBooth and f.Seller or string.format("%s <font color=\"#55555A\">без лавки</font>", f.Seller)
                cell(r, seller, 1, -WP_SELLER_W, 0, WP_SELLER_W - 4, f.HasBooth and WP.Light or WP.Dark)
            end
            local shown = math.min(#list, WP_VISIBLE)
            scroll.Visible = shown > 0
            parts.ColHead.Visible = shown > 0
            scroll.Size = UDim2.new(1, 0, 0, shown * WP_ROW + math.max(0, shown - 1) * 2)
            parts.Empty.Visible = shown == 0
            if #watchItems == 0 then
                parts.Empty.Text = "Watchlist пуст. Добавь предметы во вкладке Trade."
            else
                parts.Empty.Text = "Сейчас на сервере нет лотов из списка. Как только кто-то выставит их, они появятся здесь."
            end
        end)
        self.State.WatchPanelBusy = false
        if not ok then warn("[Dynamic Hub] watch panel: " .. tostring(err)) end
    end)
end

function Hub:SetupBoothObserver()
    if self.State.BoothObserverSetup then return end
    self.State.BoothObserverSetup = true

    task.spawn(function()
        local bc = nil
        while not bc do
            pcall(function()
                bc = require(Hub.Services.ReplicatedStorage.Controllers.Booth.BoothController)
            end)
            if not bc or not bc.BoothListings then
                task.wait(0.5)
            end
        end

        pcall(function()
            if bc and bc.BoothListings and bc.BoothListings.OnDataChange then
                local conn = bc.BoothListings:OnDataChange(function()
                    self:OnHubThread(function()
                    if self.State.Unloaded then return end
                    self:RefreshWatchPanel()
                    if self.Config.WatchlistEsp then
                        pcall(function() self:UpdateWatchlistEsp(true) end)
                    end
                    end)
                end)
                table.insert(self.State.Connections, conn)
            end
        end)
    end)
end

-- Helper: Auto-Teleport to Seller's Server via Index
function Hub:TeleportToSeller(entry)
    entry = entry or (self.Config.TeleportList or {})[1]
    local itemName
    if entry then
        if entry.Error or not entry.Resolved then
            self:Notify("Teleport", "Предмет не распознан: " .. tostring(entry.Error or entry.Input))
            return
        end
        itemName = entry.Resolved
    end
    if not itemName then
        -- Check if player already opened an item in Index
        local pg = LocalPlayer:FindFirstChild("PlayerGui")
        local prev = pg and pg:FindFirstChild("Index") and pg.Index:FindFirstChild("Main") and pg.Index.Main:FindFirstChild("Left") and pg.Index.Main.Left:FindFirstChild("MainLabel") and pg.Index.Main.Left.MainLabel:FindFirstChild("ItemPreview")
        if prev and prev.Visible and prev:FindFirstChild("ItemName") and prev.ItemName.Text ~= "" then
            itemName = prev.ItemName.Text
        else
            self:Notify("Teleport", "Добавь предмет в Seller Teleport или выбери его в Index")
            return
        end
    end

    local cat, exactName
    if entry then
        cat, exactName = entry.Type, entry.Resolved
    else
        cat, exactName = self:FindItemCategory(itemName)
    end
    self:Notify("Teleport", "Поиск продавца: " .. exactName .. ", " .. cat .. "...")

    local okIdx, ic = pcall(function()
        return require(Hub.Services.ReplicatedStorage.Controllers.Trading.IndexController)
    end)

    if not okIdx or not ic then
        self:Notify("Teleport", "Ошибка контроллеров игры")
        return
    end

    self.State.IsSearchingSellers = true

    task.spawn(function()
        -- 1. Open Index and preview the item with (cat, exactName)
        pcall(function()
            ic:Open()
            ic:Preview(cat, exactName)
        end)

        task.wait(0.4)

        local pg = LocalPlayer:FindFirstChild("PlayerGui")
        local right = pg and pg:FindFirstChild("Index") and pg.Index:FindFirstChild("Main") and pg.Index.Main:FindFirstChild("Right")
        local btn = right and right:FindFirstChild("ShowSellers")

        if not btn then
            self.State.IsSearchingSellers = false
            self:Notify("Teleport", "Кнопка 'Find Seller' не найдена")
            return
        end

        -- 2. Safely trigger Find Seller via IndexController connection (bypassing Analytics kick)
        local fired = false
        pcall(function()
            for _, c in ipairs(getconnections(btn.Activated)) do
                local inf = debug.getinfo(c.Function)
                if inf and inf.source and inf.source:find("IndexController") then
                    fired = true
                    task.spawn(function()
                        pcall(c.Function)
                    end)
                end
            end
        end)
        if not fired and firesignal then
            pcall(function() firesignal(btn.Activated) end)
        end

        -- 3. Wait for search to complete naturally.
        -- DO NOT touch IndexScreenBlackout.Enabled! The game manages it!
        -- Search remote typically takes 3 to 12 seconds.
        local startTime = tick()
        local clicked = false
        local sawBlackout = false

        while (tick() - startTime < 22) and not clicked do
            task.wait(0.2)
            if pg then
                local isb = pg:FindFirstChild("IndexScreenBlackout")
                if isb and isb.Enabled then
                    sawBlackout = true
                end

                -- Check Prompt (Accept or Ok)
                local prompts = pg:FindFirstChild("Prompts")
                if prompts then
                    local accept = prompts:FindFirstChild("Accept")
                    if accept and accept.Visible then
                        local desc = accept:FindFirstChild("Description")
                        local descText = (desc and desc.Text or ""):lower()
                        if descText:find("seller") or descText:find("teleport") then
                            local yesBtn = accept:FindFirstChild("Yes")
                            if yesBtn and yesBtn.Visible then
                                pcall(function()
                                    if firesignal then
                                        firesignal(yesBtn.Activated)
                                    else
                                        for _, c in ipairs(getconnections(yesBtn.Activated)) do
                                            pcall(c.Function)
                                        end
                                    end
                                end)
                                clicked = true
                                self:Notify("Teleport", "Продавец найден, телепортация...")
                                break
                            end
                        end
                    end

                    local okPrompt = prompts:FindFirstChild("Ok")
                    if okPrompt and okPrompt.Visible then
                        local okDesc = okPrompt:FindFirstChild("Description")
                        local okText = (okDesc and okDesc.Text or ""):lower()
                        if okText:find("no users") or okText:find("no seller") or okText:find("seller") then
                            local okBtn = okPrompt:FindFirstChild("Ok") or okPrompt:FindFirstChild("Close")
                            if okBtn then
                                pcall(function()
                                    if firesignal then firesignal(okBtn.Activated) else for _, c in ipairs(getconnections(okBtn.Activated)) do pcall(c.Function) end end
                                end)
                            end
                            self:Notify("Teleport", "Продавцы онлайн для этого предмета не найдены")
                            self.State.IsSearchingSellers = false
                            return
                        end
                    end
                end

                -- Check OnlineSellers list for cards with Join buttons
                local ml = right and right:FindFirstChild("MainLabel")
                local os = ml and ml:FindFirstChild("OnlineSellers")
                if os and os.Visible then
                    for _, card in ipairs(os:GetChildren()) do
                        if card:IsA("ImageButton") and card.Name ~= "Template" and card.Visible then
                            local joinBtn = card:FindFirstChild("Join") or card:FindFirstChildWhichIsA("ImageButton")
                            if joinBtn and joinBtn.Visible then
                                pcall(function()
                                    if firesignal then
                                        firesignal(joinBtn.Activated)
                                    else
                                        for _, c in ipairs(getconnections(joinBtn.Activated)) do
                                            pcall(c.Function)
                                        end
                                    end
                                end)
                                clicked = true
                                self:Notify("Teleport", "Сервер найден, подключение...")
                                break
                            end
                        end
                    end
                end

                -- If blackout finished after being seen, give a brief grace period (1.5s) for prompts
                if sawBlackout and (not isb or not isb.Enabled) and (tick() - startTime > 2.5) then
                    task.wait(1.5)
                    -- Re-check prompt one last time
                    if prompts then
                        local accept = prompts:FindFirstChild("Accept")
                        if accept and accept.Visible and accept:FindFirstChild("Yes") then
                            pcall(function()
                                if firesignal then
                                    firesignal(accept.Yes.Activated)
                                else
                                    for _, c in ipairs(getconnections(accept.Yes.Activated)) do pcall(c.Function) end
                                end
                            end)
                            clicked = true
                            self:Notify("Teleport", "Продавец найден, телепортация...")
                        end
                    end
                    break
                end
            end
        end

        self.State.IsSearchingSellers = false

        if not clicked then
            self:Notify("Teleport", "Продавцы онлайн для этого предмета не найдены")
        end
    end)
end

-- Helper: Look up item category, internal key name and display name from game database (supports all 5,394+ items & duplicate names)
function Hub:FindItemCategory(targetName, meta)
    if not targetName or targetName == "" then
        return "Sword", targetName, targetName
    end

    -- 0. Exact lookup via active BoothListings (resolves 100% of duplicate names like Sword vs Emote vs Explosion)
    if type(meta) == "table" and (meta.ListingId or meta.CardName) then
        local okBC, bc = pcall(function()
            return require(Hub.Services.ReplicatedStorage.Controllers.Booth.BoothController)
        end)
        if okBC and bc and bc.BoothListings and type(bc.BoothListings.Get) == "function" then
            local allListings = bc.BoothListings:Get()
            if type(allListings) == "table" then
                for _, userListings in pairs(allListings) do
                    if type(userListings) == "table" then
                        local itemData = (meta.ListingId and userListings[meta.ListingId]) or (meta.CardName and userListings[meta.CardName])
                        if type(itemData) == "table" and (itemData.Type == "Sword" or itemData.Type == "Emote" or itemData.Type == "Explosion") then
                            local intName = itemData.ItemName or (itemData.Item and itemData.Item.Name)
                            if intName and intName ~= "" then
                                local disp = self:ResolveItemDisplayName(intName, itemData.Type)
                                return itemData.Type, intName, (disp ~= "" and disp or intName)
                            end
                        end
                    end
                end
            end
        end
    end

    local rawTrimmed = tostring(targetName):gsub("<[^>]->", ""):gsub("[\r\n\t]+", " "):gsub("[%z\1-\31]", "")
    rawTrimmed = rawTrimmed:gsub("^\"(.-)\"%s*RAP History$", "%1")
    rawTrimmed = rawTrimmed:match("^%s*(.-)%s*$") or rawTrimmed

    local cleanName = rawTrimmed:gsub("%s*%(x%d+%)", ""):gsub("%s*%[.-%]", ""):gsub("%s*#%d+", "")
    cleanName = cleanName:match("^%s*(.-)%s*$") or cleanName
    if cleanName == "" then cleanName = rawTrimmed end

    -- Strip leading/trailing decorative symbols (stars, bullets, emojis)
    local stripped = cleanName:gsub("^[^%w%s]+%s*", ""):gsub("%s*[^%w%s]+$", ""):match("^%s*(.-)%s*$")
    if not stripped or stripped == "" then
        stripped = cleanName
    end

    local candidates = { rawTrimmed }
    if cleanName ~= rawTrimmed then table.insert(candidates, cleanName) end
    if stripped ~= cleanName and stripped ~= rawTrimmed then table.insert(candidates, stripped) end

    local candidateLowers = {}
    for _, c in ipairs(candidates) do
        table.insert(candidateLowers, c:lower())
    end

    local function normStr(s)
        return tostring(s):lower():gsub("[%p%s]+", "")
    end
    local targetNorm = normStr(cleanName)

    local ok, ItemInfo = pcall(function()
        return require(Hub.Services.ReplicatedStorage.Shared.ItemInfo)
    end)

    if ok and type(ItemInfo) == "table" then
        local baseCats = {"Sword", "Explosion", "Emote"}
        local validCats = {}
        if type(meta) == "table" and type(meta.HintCategory) == "string" and meta.HintCategory ~= "" then
            table.insert(validCats, meta.HintCategory)
            for _, c in ipairs(baseCats) do
                if c ~= meta.HintCategory then
                    table.insert(validCats, c)
                end
            end
        else
            validCats = baseCats
        end

        -- 1. Exact Icon match (distinguishes Sword vs Emote vs Explosion when DisplayNames are identical)
        if type(meta) == "table" and type(meta.Icon) == "string" and meta.Icon ~= "" then
            local iconMatches = {}
            for _, cat in ipairs(validCats) do
                local items = ItemInfo[cat]
                if type(items) == "table" then
                    for k, v in pairs(items) do
                        if type(v) == "table" and v.Icon == meta.Icon then
                            local intName = v.Name or tostring(k)
                            local disp = v.DisplayName or v.Name or tostring(k)
                            table.insert(iconMatches, { Cat = cat, Name = intName, Disp = disp })
                        end
                    end
                end
            end
            if #iconMatches == 1 then
                return iconMatches[1].Cat, iconMatches[1].Name, iconMatches[1].Disp
            elseif #iconMatches > 1 then
                for _, m in ipairs(iconMatches) do
                    local dLow = m.Disp:lower()
                    local nLow = m.Name:lower()
                    for _, cLow in ipairs(candidateLowers) do
                        if dLow == cLow or nLow == cLow then
                            return m.Cat, m.Name, m.Disp
                        end
                    end
                end
                return iconMatches[1].Cat, iconMatches[1].Name, iconMatches[1].Disp
            end
        end

        -- 2. Exact key match
        for _, cat in ipairs(validCats) do
            local items = ItemInfo[cat]
            if type(items) == "table" then
                for _, cand in ipairs(candidates) do
                    if items[cand] then
                        local entry = items[cand]
                        local intName = (type(entry) == "table" and entry.Name) or cand
                        local disp = (type(entry) == "table" and (entry.DisplayName or entry.Name)) or cand
                        return cat, intName, disp
                    end
                end
            end
        end

        -- 3. Case-insensitive key match
        for _, cat in ipairs(validCats) do
            local items = ItemInfo[cat]
            if type(items) == "table" then
                for k, v in pairs(items) do
                    local kLower = tostring(k):lower()
                    for _, cLow in ipairs(candidateLowers) do
                        if kLower == cLow then
                            local intName = (type(v) == "table" and v.Name) or tostring(k)
                            local disp = (type(v) == "table" and (v.DisplayName or v.Name)) or tostring(k)
                            return cat, intName, disp
                        end
                    end
                end
            end
        end

        -- 4. Case-insensitive DisplayName or Name match
        for _, cat in ipairs(validCats) do
            local items = ItemInfo[cat]
            if type(items) == "table" then
                for k, v in pairs(items) do
                    if type(v) == "table" then
                        local d = v.DisplayName and tostring(v.DisplayName):lower() or ""
                        local n = v.Name and tostring(v.Name):lower() or ""
                        for _, cLow in ipairs(candidateLowers) do
                            if (d ~= "" and d == cLow) or (n ~= "" and n == cLow) then
                                local intName = v.Name or tostring(k)
                                local disp = v.DisplayName or v.Name or tostring(k)
                                return cat, intName, disp
                            end
                        end
                    end
                end
            end
        end

        -- 5. Full ItemInfos catalog (all 5,394+ items, using ItemType directly)
        local allItems = ItemInfo.ItemInfos
        if type(allItems) == "table" then
            local function detectCat(item, n, d)
                if item.ItemType == "Sword" or item.ItemType == "Emote" or item.ItemType == "Explosion" then
                    return item.ItemType
                end
                if ItemInfo.Explosion and (ItemInfo.Explosion[n] or ItemInfo.Explosion[d]) then return "Explosion"
                elseif ItemInfo.Emote and (ItemInfo.Emote[n] or ItemInfo.Emote[d]) then return "Emote"
                end
                return "Sword"
            end

            -- Exact name/display in catalog
            for _, item in ipairs(allItems) do
                local n = item.Name and tostring(item.Name) or ""
                local d = item.DisplayName and tostring(item.DisplayName) or ""
                local nLower, dLower = n:lower(), d:lower()
                for _, cLow in ipairs(candidateLowers) do
                    if nLower == cLow or dLower == cLow then
                        local intName = n ~= "" and n or d
                        local disp = d ~= "" and d or n
                        return detectCat(item, n, d), intName, disp
                    end
                end
            end

            -- Punctuation/whitespace-normalized match
            if targetNorm ~= "" then
                for _, item in ipairs(allItems) do
                    local n = item.Name and tostring(item.Name) or ""
                    local d = item.DisplayName and tostring(item.DisplayName) or ""
                    if (d ~= "" and normStr(d) == targetNorm) or (n ~= "" and normStr(n) == targetNorm) then
                        local intName = n ~= "" and n or d
                        local disp = d ~= "" and d or n
                        return detectCat(item, n, d), intName, disp
                    end
                end
            end

            -- Substring / partial match on full catalog
            for _, item in ipairs(allItems) do
                local n = item.Name and tostring(item.Name) or ""
                local d = item.DisplayName and tostring(item.DisplayName) or ""
                local nLower, dLower = n:lower(), d:lower()
                for _, cLow in ipairs(candidateLowers) do
                    if #cLow >= 3 and ((dLower ~= "" and (dLower:find(cLow, 1, true) or cLow:find(dLower, 1, true)))
                        or (nLower ~= "" and (nLower:find(cLow, 1, true) or cLow:find(nLower, 1, true)))) then
                        local intName = n ~= "" and n or d
                        local disp = d ~= "" and d or n
                        return detectCat(item, n, d), intName, disp
                    end
                end
            end
        end
    end

    return "Sword", stripped, cleanName
end

-- 6. Close Isolated Index Statistics cleanly
function Hub:CloseIndexStats()
    self.State.InStatsMode = false

    local okRap, RAPChartController = pcall(function()
        return require(Hub.Services.ReplicatedStorage.Controllers.Trading.RAPChartController)
    end)
    local okIdx, IndexController = pcall(function()
        return require(Hub.Services.ReplicatedStorage.Controllers.Trading.IndexController)
    end)

    pcall(function()
        if okRap and RAPChartController then
            RAPChartController:Close("Index")
        end
    end)
    pcall(function()
        if okIdx and IndexController and type(IndexController.SetPage) == "function" then
            IndexController:SetPage("Sword")
        end
        if okIdx and IndexController and type(IndexController.Close) == "function" then
            IndexController:Close()
        end
    end)
    pcall(function()
        local cam = Hub.Services.Workspace.CurrentCamera
        local indexModel = cam and cam:FindFirstChild("Index")
        if indexModel then
            indexModel:Destroy()
        end
        if cam then
            cam.CameraType = Enum.CameraType.Custom
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                cam.CameraSubject = LocalPlayer.Character.Humanoid
            end
        end
    end)

    local indexGui = LocalPlayer.PlayerGui:FindFirstChild("Index")
    if indexGui then
        indexGui.Enabled = false
        indexGui.DisplayOrder = 0

        pcall(function()
            local main = indexGui:FindFirstChild("Main")
            if main then
                main.BackgroundTransparency = 1
                main.Visible = true
                if main:FindFirstChild("Right") then main.Right.Visible = true end
                if main:FindFirstChild("Close") then main.Close.Visible = true end
                local left = main:FindFirstChild("Left")
                local ml = left and left:FindFirstChild("MainLabel")
                if ml then
                    ml.ImageTransparency = 0
                    for _, c in ipairs(ml:GetChildren()) do
                        if c:IsA("GuiObject") and c.Name ~= "RapChart" and c.Name ~= "UIAspectRatioConstraint" then
                            if c.Name == "ItemPreview" then
                                c.Visible = false
                            else
                                c.Visible = true
                            end
                        end
                    end
                    local rc = ml:FindFirstChild("RapChart")
                    if rc then
                        rc.Visible = false
                        local frame = rc:FindFirstChild("Frame")
                        if frame then
                            if frame:FindFirstChild("BackButton") then
                                frame.BackButton.Visible = true
                            end
                            if frame:FindFirstChild("CustomCloseBtn") then
                                frame.CustomCloseBtn.Visible = false
                            end
                            if frame:FindFirstChild("CustomDarkBg") then
                                frame.CustomDarkBg.Visible = false
                            end
                        end
                    end
                end
            end
        end)
    end

    if self.State.StatsCloseConn then
        pcall(function() self.State.StatsCloseConn:Disconnect() end)
        self.State.StatsCloseConn = nil
    end
end

-- 7. Open Selected Item in Index (Opens isolated RAP Chart with snug dark background)
function Hub:OpenSelectedItemInIndex(overrideItem, overrideMeta, overrideExact)
    -- 0. Exact type + item (with Finisher/Serial/...) from the game's own hover registry
    local exact = overrideExact
    if not exact and not (overrideItem and overrideItem ~= "") then
        exact = self:GetHoveredItemExact()
    end

    -- 1. Check currently hovered item on screen (text fallback)
    local itemName, meta
    if exact then
        itemName = exact.Display
    elseif overrideItem and overrideItem ~= "" then
        itemName = overrideItem
        meta = overrideMeta
    else
        itemName, meta = self:GetHoveredBoothItem()
    end

    -- 2. Fallback to last selected booth item (exact if the click hit a registered card)
    if not itemName or itemName == "" then
        exact = self.State.LastSelectedExact
        itemName = self.State.LastSelectedBoothItem
        meta = self.State.LastSelectedBoothMeta
    end

    -- 3. Fallback to any visible item in open PlayersBooth
    if not itemName or itemName == "" then
        local pg = LocalPlayer:FindFirstChild("PlayerGui")
        local boothGui = pg and pg:FindFirstChild("Booth")
        if boothGui then
            local pb = boothGui:FindFirstChild("PlayersBooth")
            if pb and pb.Visible then
                for _, d in ipairs(pb:GetDescendants()) do
                    if d:IsA("TextLabel") and d.Name == "ItemName" and d.Visible and d.Text ~= "" and d.Text ~= "ItemName" and d.Text ~= "Booth Name" then
                        itemName = d.Text
                        local card = d.Parent
                        local vec = card and (card:FindFirstChild("Vector", true) or card:FindFirstChild("Icon", true))
                        meta = {
                            Icon = vec and (vec:IsA("ImageLabel") or vec:IsA("ImageButton")) and vec.Image or nil,
                            ListingId = card and card.Parent and card.Parent.Name or nil,
                            CardName = card and card.Name or nil,
                        }
                        break
                    end
                end
            end
        end
    end

    if not itemName or itemName == "" then
        self:Notify("Index", "Наведи и нажми бинд!")
        return
    end

    local cat, exactName, dispName
    local rapKey
    if exact then
        cat, exactName, dispName = exact.Type, exact.Name, exact.Display
        -- Same key the game uses for RAP: includes Finisher (own market), drops Kills/Serial.
        pcall(function()
            local rapCtl = require(Hub.Services.ReplicatedStorage.Controllers.Trading.RAPController)
            rapKey = rapCtl:GetFilteredItemKey(cat, exact.Item)
        end)
        if not isTradeType(cat) then
            self:Notify("Index", "Index поддерживает только мечи, эмоции и взрывы, а это: " .. tostring(cat))
            return
        end
    else
        cat, exactName, dispName = self:FindItemCategory(itemName, meta)
    end
    dispName = dispName or exactName or itemName

    local okRap, RAPChartController = pcall(function()
        return require(Hub.Services.ReplicatedStorage.Controllers.Trading.RAPChartController)
    end)
    local okShop, ShopAPI = pcall(function()
        return require(Hub.Services.ReplicatedStorage.Controllers.UI.ShopControllerAPI)
    end)

    -- Guessed path only: verify ShopAPI recognizes (cat, exactName); if not, try other categories
    if not exact and okShop and ShopAPI and type(ShopAPI.GetItemInfo) == "function" then
        local info = ShopAPI:GetItemInfo(cat, exactName)
        if not info then
            for _, altCat in ipairs({"Sword", "Emote", "Explosion"}) do
                if altCat ~= cat then
                    local altInfo = ShopAPI:GetItemInfo(altCat, exactName) or (dispName ~= exactName and ShopAPI:GetItemInfo(altCat, dispName))
                    if altInfo then
                        cat = altCat
                        exactName = altInfo.Name or exactName
                        dispName = altInfo.DisplayName or altInfo.Name or dispName
                        break
                    end
                end
            end
        end
    end

    if type(rapKey) ~= "string" or rapKey == "" then
        rapKey = Hub.Services.HttpService:JSONEncode({ { "Name", exactName } })
    end

    local renderOk = false
    if okRap and RAPChartController and type(RAPChartController.Render) == "function" then
        local s, res = pcall(function()
            return RAPChartController:Render("Index", cat, rapKey)
        end)
        renderOk = s and res == true
    end

    self.State.InStatsMode = true

    local indexGui = LocalPlayer.PlayerGui:FindFirstChild("Index")
    if indexGui and indexGui:FindFirstChild("Main") then
        indexGui.DisplayOrder = 1000
        indexGui.Enabled = true

        local main = indexGui.Main
        main.Visible = true
        main.BackgroundTransparency = 1
        if main:FindFirstChild("Right") then main.Right.Visible = false end
        if main:FindFirstChild("Close") then main.Close.Visible = false end

        local left = main:FindFirstChild("Left")
        local ml = left and left:FindFirstChild("MainLabel")
        if ml then
            ml.ImageTransparency = 1

            for _, c in ipairs(ml:GetChildren()) do
                if c:IsA("GuiObject") and c.Name ~= "RapChart" and c.Name ~= "UIAspectRatioConstraint" then
                    c.Visible = false
                end
            end
            local rc = ml:FindFirstChild("RapChart")
            if rc then
                rc.Visible = true
                local frame = rc:FindFirstChild("Frame")
                if frame then
                    -- If Render returned false (e.g. item has 0 RAP history), stop infinite spinner cleanly
                    if not renderOk then
                        local loading = frame:FindFirstChild("Loading")
                        local noData = frame:FindFirstChild("NoData")
                        if loading then loading.Visible = false end
                        if noData then noData.Visible = true end
                    end

                    -- 1. Custom Solid Dark Card Background (Snug ~6px top padding, no large forehead)
                    local darkBg = frame:FindFirstChild("CustomDarkBg")
                    if not darkBg then
                        darkBg = Instance.new("Frame")
                        darkBg.Name = "CustomDarkBg"
                        darkBg.BackgroundColor3 = Color3.fromRGB(15, 15, 22)
                        darkBg.BackgroundTransparency = 0.04
                        darkBg.BorderSizePixel = 0
                        darkBg.ZIndex = 0

                        local corner = Instance.new("UICorner")
                        corner.CornerRadius = UDim.new(0, 12)
                        corner.Parent = darkBg

                        local stroke = Instance.new("UIStroke")
                        stroke.Color = Color3.fromRGB(48, 50, 68)
                        stroke.Thickness = 1.5
                        stroke.Parent = darkBg

                        darkBg.Parent = frame
                    end
                    darkBg.Position = UDim2.new(-0.04, 0, -0.04, 0)
                    darkBg.Size = UDim2.new(1.08, 0, 1.14, 0)
                    darkBg.Visible = true

                    -- 2. Hide BackButton arrow
                    local backBtn = frame:FindFirstChild("BackButton")
                    if backBtn then
                        backBtn.Visible = false
                    end

                    -- 3. Custom Close Button [X]
                    local closeBtn = frame:FindFirstChild("CustomCloseBtn")
                    if not closeBtn then
                        closeBtn = Instance.new("TextButton")
                        closeBtn.Name = "CustomCloseBtn"
                        closeBtn.Size = UDim2.new(0, 24, 0, 24)
                        closeBtn.Position = UDim2.new(1, -2, 0, 0)
                        closeBtn.AnchorPoint = Vector2.new(1, 0)
                        closeBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
                        closeBtn.Text = "X"
                        closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
                        closeBtn.Font = Enum.Font.GothamBold
                        closeBtn.TextSize = 12
                        closeBtn.ZIndex = 100
                        closeBtn.AutoButtonColor = true

                        local corner = Instance.new("UICorner")
                        corner.CornerRadius = UDim.new(0, 6)
                        corner.Parent = closeBtn
                        closeBtn.Parent = frame
                    end
                    closeBtn.Visible = true

                    if self.State.StatsCloseConn then
                        self.State.StatsCloseConn:Disconnect()
                    end
                    self.State.StatsCloseConn = closeBtn.MouseButton1Click:Connect(function()
                        self:CloseIndexStats()
                    end)
                end
            end
        end
    end

    local catLabels = {
        Sword = "Меч",
        Emote = "Эмоция",
        Explosion = "Взрыв",
    }
    local catRu = catLabels[cat] or cat
    local variant = exact and self:DescribeVariant(cat, exact.Item) or ""
    self:Notify("Index", "Открыто: " .. dispName .. ", " .. catRu .. (variant ~= "" and (", " .. variant) or "")
        .. (exact and "" or " — тип угадан по названию"))
end

-- 6. Discord Webhook Sender
-- Booth tax is read from TradeInfo.TradeBoothTax (0.01 on the 2026-12-14 build); net is an estimate, the
-- server's exact rounding is not visible to the client.
function Hub:GetBoothTax()
    local tax
    pcall(function() tax = require(Hub.Services.ReplicatedStorage.Shared.Trading.TradeInfo).TradeBoothTax end)
    tax = tonumber(tax)
    if not tax or tax < 0 or tax >= 1 then return nil end
    return tax
end

function Hub:EstimateNet(price)
    local tax = self:GetBoothTax()
    if not tax then return nil end
    return math.floor(price - price * tax)
end

-- rbxassetid -> CDN png via the public thumbnails API (cached). Returns nil if unavailable.
function Hub:GetItemThumbnailUrl(itemType, name)
    self.State.ThumbCache = self.State.ThumbCache or {}
    local cacheKey = tostring(itemType) .. "|" .. tostring(name)
    if self.State.ThumbCache[cacheKey] ~= nil then
        return self.State.ThumbCache[cacheKey] or nil
    end
    local req = request or http_request or (syn and syn.request)
    local icon
    pcall(function()
        local info = require(Hub.Services.ReplicatedStorage.Shared.ItemInfo)[itemType]
        icon = info and info[name] and info[name].Icon
    end)
    local id = icon and tostring(icon):match("%d+")
    local url = false
    if id and typeof(req) == "function" then
        local ok, res = pcall(req, {
            Url = "https://thumbnails.roblox.com/v1/assets?assetIds=" .. id .. "&returnPolicy=PlaceHolder&size=420x420&format=Png&isCircular=false",
            Method = "GET",
        })
        if ok and res and res.StatusCode == 200 and res.Body then
            local okJson, data = pcall(function() return Hub.Services.HttpService:JSONDecode(res.Body) end)
            local row = okJson and type(data) == "table" and type(data.data) == "table" and data.data[1]
            if row and type(row.imageUrl) == "string" and row.imageUrl:find("^https://") then
                url = row.imageUrl
            end
        end
    end
    self.State.ThumbCache[cacheKey] = url
    return url or nil
end

-- ev = { Kind = "sale" | "buy", Type, Name, Item, Price, Counterparty, Auto = bool, Test = bool }
function Hub:SendDiscordWebhook(ev)
    if not self.Config.WebhookEnabled or not self.Config.WebhookUrl or self.Config.WebhookUrl == "" then
        return
    end
    if ev.Kind == "sale" and self.Config.WebhookSales == false then return end
    if ev.Kind == "buy" and self.Config.WebhookBuys == false then return end
    local req = request or http_request or (syn and syn.request)
    if typeof(req) ~= "function" then
        self:LogAutoError("Webhook", "Экзекутор не поддерживает request")
        return
    end

    task.spawn(function()
        local price = tonumber(ev.Price) or 0
        local display = self:ResolveItemDisplayName(ev.Name, ev.Type)
        local variant = self:DescribeVariant(ev.Type, ev.Item)
        local itemLine = "**" .. display .. "**" .. (variant ~= "" and (", " .. variant) or "")
            .. "\n" .. (AutoTradeTypeRu[ev.Type] or tostring(ev.Type))
        local me = LocalPlayer.DisplayName .. " @" .. LocalPlayer.Name
        local who = tostring(ev.Counterparty or "?")
        local tokens = nil
        pcall(function()
            local m = self:GetTradeModules()
            tokens = m and self:GetTokens(m)
        end)
        local st = self.State
        local fields
        local title, color
        if ev.Kind == "sale" then
            local net = self:EstimateNet(price)
            local tax = self:GetBoothTax()
            title, color = "Продажа на стенде", 5763719
            fields = {
                { name = "Предмет", value = itemLine, inline = false },
                { name = "Цена", value = FormatNumber(price) .. " токенов", inline = true },
                { name = "Чистыми", value = net and ("+" .. FormatNumber(net) .. ", налог " .. tostring(tax * 100) .. "%") or "?", inline = true },
                { name = "Покупатель", value = who, inline = true },
                { name = "Продавец", value = me, inline = true },
                { name = "За сессию", value = string.format("%d продаж | %s чистыми", st.SessionSoldCount or 0, FormatNumber(st.SessionSoldNet or 0)), inline = false },
            }
        else
            title, color = ev.Auto and "Покупка через Auto Buy" or "Покупка", 15844367
            fields = {
                { name = "Предмет", value = itemLine, inline = false },
                { name = "Цена", value = FormatNumber(price) .. " токенов", inline = true },
                { name = "Продавец", value = who, inline = true },
                { name = "Покупатель", value = me, inline = true },
                { name = "За сессию", value = string.format("%d покупок | потрачено %s", st.SessionBoughtCount or 0, FormatNumber(st.SessionBoughtSpent or 0)), inline = false },
            }
            if self.Config.BuyBudgetOn then
                table.insert(fields, { name = "Остаток лимита", value = FormatNumber(tonumber(self.Config.BuyBudget) or 0), inline = true })
            end
        end
        if tokens then
            table.insert(fields, { name = "Баланс", value = FormatNumber(tokens) .. " токенов", inline = true })
        end
        if ev.Test then title = title .. ", тест" end

        local embed = {
            title = title,
            color = color,
            fields = fields,
            footer = { text = "Dynamic Hub | Blade Ball Trade Plaza" },
            timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
        }
        local thumb = self:GetItemThumbnailUrl(ev.Type, ev.Name)
        if thumb then embed.thumbnail = { url = thumb } end

        local okEnc, body = pcall(function()
            return Hub.Services.HttpService:JSONEncode({ username = "Dynamic Hub | Plaza", embeds = { embed } })
        end)
        if not okEnc then
            self:LogAutoError("Webhook", "Не удалось собрать JSON: " .. tostring(body))
            return
        end
        local ok, res = pcall(req, {
            Url = self.Config.WebhookUrl,
            Method = "POST",
            Headers = { ["Content-Type"] = "application/json" },
            Body = body,
        })
        if not ok then
            self:LogAutoError("Webhook", "Запрос упал: " .. tostring(res))
        elseif res and res.StatusCode and (res.StatusCode < 200 or res.StatusCode >= 300) then
            self:LogAutoError("Webhook", "Discord ответил " .. tostring(res.StatusCode) .. ": " .. tostring(res.Body):sub(1, 150))
        end
    end)
end

-- ==================== AUTO TRADE: Auto Buy / Auto Sell / Timer Hop / PIN ====================
-- Game API measured on PlaceId 16581637217 (Trade Plaza) on 2026-12-14 with Potassium (decompiled client modules):
--   BoothController:PurchaseListing(ownerPlayer: Player, listingId: string) -> (success, errorMessage)
--   BoothController:CreateListing(itemType, itemKey, amount (server always gets 1), price) -> (success, errorMessage)
--   BoothController.BoothListings (Replion): [ownerUserIdString][listingId] = { Type, ItemName, Item = {Name, ...}, Price, Amount }
--   Replion "Inventory": Inventory[Type][uuid] = item, Tokens (number), Listings (my listings)
--   Listing key: Inventory.Client:ItemToKey(type, item, {"Id"}); items carrying TradeLock are not listable (game skips them)
--   TradeInfo.MaxListingInBooth (50 on this build) is read at runtime, not hardcoded
--   PIN: Net "RequestPINCheck" -> TradeSetPIN.Main.Pin.Label.Boxes["1".."4"] + Main.Buttons.Confirm -> Net:Invoke("RespondPINCheck", pin)

function Hub:ClearAutoErrors()
    self.State.AutoErrors = {}
    self.State.AutoErrorSeen = {}
    self.State.AutoErrorViewed = self.State.AutoErrorTotal or 0
    if self.State.RefreshAutoErrorsUI then pcall(self.State.RefreshAutoErrorsUI) end
end

function Hub:LogAutoError(source, text)
    local key = tostring(source) .. "|" .. tostring(text)
    local now = os.clock()
    local last = self.State.AutoErrorSeen[key]
    if last and now - last < 30 then return end
    self.State.AutoErrorSeen[key] = now

    self.State.AutoErrorTotal = (self.State.AutoErrorTotal or 0) + 1
    table.insert(self.State.AutoErrors, 1, {
        Time = os.date("%H:%M:%S"),
        Source = tostring(source),
        Text = tostring(text),
    })
    while #self.State.AutoErrors > 100 do
        table.remove(self.State.AutoErrors)
    end
    warn("[Dynamic Hub][" .. tostring(source) .. "] " .. tostring(text))
    if self.State.RefreshAutoErrorsUI then
        pcall(self.State.RefreshAutoErrorsUI)
    end
end

local function makeSafeNet(RS)
    local netContainer = nil
    pcall(function()
        local pkgs = RS:FindFirstChild("Packages")
        local idx = pkgs and pkgs:FindFirstChild("_Index")
        if idx then
            local exact = idx:FindFirstChild("sleitnick_net@0.1.0")
            if exact and exact:FindFirstChild("net") then
                netContainer = exact.net
            else
                for _, child in ipairs(idx:GetChildren()) do
                    if child.Name:find("sleitnick_net", 1, true) and child:FindFirstChild("net") then
                        netContainer = child.net
                        break
                    end
                end
            end
        end
    end)

    local function findRemote(prefix, name)
        if not netContainer then return nil end
        return netContainer:FindFirstChild(prefix .. tostring(name))
            or netContainer:WaitForChild(prefix .. tostring(name), 5)
    end

    return {
        Connect = function(_, name, callback)
            local re = findRemote("RE/", name)
            if not (re and re:IsA("RemoteEvent")) then
                error("RemoteEvent not found: RE/" .. tostring(name))
            end
            return re.OnClientEvent:Connect(callback)
        end,
        Invoke = function(_, name, ...)
            local rf = findRemote("RF/", name)
            if not (rf and rf:IsA("RemoteFunction")) then
                error("RemoteFunction not found: RF/" .. tostring(name))
            end
            return rf:InvokeServer(...)
        end,
    }
end

function Hub:GetTradeModules()
    if self.State.TradeModules then return self.State.TradeModules end
    local RS = self.Services.ReplicatedStorage
    local ok, res = pcall(function()
        return {
            Booth = require(RS.Controllers.Booth.BoothController),
            Inventory = require(RS.Shared.Inventory).Client,
            Replion = require(RS.Packages.Replion).Client,
            ItemInfo = require(RS.Shared.ItemInfo),
            TradeInfo = require(RS.Shared.Trading.TradeInfo),
            Net = makeSafeNet(RS),
        }
    end)
    if not ok or type(res) ~= "table" then
        self:LogAutoError("Init", "Не удалось загрузить модули игры: " .. tostring(res))
        return nil
    end
    if type(res.Booth) ~= "table" or type(res.Booth.PurchaseListing) ~= "function" or type(res.Booth.CreateListing) ~= "function" then
        self:LogAutoError("Init", "BoothController изменился: нет PurchaseListing/CreateListing")
        return nil
    end
    if not res.Booth.BoothListings then
        self:LogAutoError("Init", "BoothListings пуст: это не сервер Trade Plaza?")
        return nil
    end
    self.State.TradeModules = res
    return res
end

function Hub:GetInventoryReplion(m)
    local ok, r = pcall(function() return m.Replion:GetReplion("Inventory") end)
    return ok and r or nil
end

function Hub:GetTokens(m)
    local r = self:GetInventoryReplion(m)
    if not r then return nil end
    local ok, t = pcall(function() return r:Get("Tokens") end)
    return (ok and type(t) == "number") and t or nil
end

function Hub:GetMaxListings(m)
    local n = m.TradeInfo and tonumber(m.TradeInfo.MaxListingInBooth)
    return (n and n > 0) and n or nil
end

-- Resolve what the user typed into the internal item name of the chosen category.
-- Returns internalName, errorText, displayName.
function Hub:ResolveTradeItem(itemInfo, itemType, input)
    local q = trimStr(input)
    if q == "" then return nil, "Пустое название" end
    local cat = type(itemInfo) == "table" and itemInfo[itemType]
    if type(cat) ~= "table" then
        return nil, "В ItemInfo нет категории " .. tostring(itemType)
    end
    local typeRu = AutoTradeTypeRu[itemType] or itemType

    -- "#Name" = exact internal name, used to pick one of several items that share a display name.
    if q:sub(1, 1) == "#" then
        local iq = trimStr(q:sub(2)):lower()
        for k, v in pairs(cat) do
            if type(v) == "table" then
                local n = tostring(v.Name or k)
                if n:lower() == iq or tostring(k):lower() == iq then
                    return n, nil, tostring(v.DisplayName or n) .. " #" .. n
                end
            end
        end
        return nil, string.format("Внутреннее имя «%s» не найдено в категории «%s».", trimStr(q:sub(2)), typeRu)
    end

    local ql = q:lower()
    local byDisplay, byInternal = {}, nil
    for k, v in pairs(cat) do
        if type(v) == "table" then
            local n = tostring(v.Name or k)
            local d = tostring(v.DisplayName or n)
            if d:lower() == ql then
                table.insert(byDisplay, { Name = n, Display = d })
            end
            if not byInternal and (n:lower() == ql or tostring(k):lower() == ql) then
                byInternal = { Name = n, Display = d }
            end
        end
    end

    if #byDisplay > 1 then
        local names = {}
        for i = 1, math.min(#byDisplay, 6) do table.insert(names, "#" .. byDisplay[i].Name) end
        return nil, string.format("Неоднозначно: %d предм. категории «%s» называются «%s». Впиши одно из: %s",
            #byDisplay, typeRu, byDisplay[1].Display, table.concat(names, ", "))
    elseif #byDisplay == 1 then
        return byDisplay[1].Name, nil, byDisplay[1].Display
    elseif byInternal then
        return byInternal.Name, nil, byInternal.Display
    end

    local otherCats = {}
    for _, t in ipairs(AutoTradeTypes) do
        if t ~= itemType and type(itemInfo[t]) == "table" then
            for k, v in pairs(itemInfo[t]) do
                if type(v) == "table" then
                    local n = tostring(v.Name or k)
                    local d = tostring(v.DisplayName or n)
                    if n:lower() == ql or d:lower() == ql then
                        table.insert(otherCats, AutoTradeTypeRu[t] or t)
                        break
                    end
                end
            end
        end
    end

    local suggestions = {}
    if #ql >= 3 then
        for k, v in pairs(cat) do
            if type(v) == "table" then
                local d = tostring(v.DisplayName or v.Name or k)
                if d:lower():find(ql, 1, true) then
                    table.insert(suggestions, d)
                    if #suggestions >= 3 then break end
                end
            end
        end
    end

    local msg = string.format("«%s» не найден в категории «%s».", q, typeRu)
    if #otherCats > 0 then
        msg = msg .. " Есть в: " .. table.concat(otherCats, ", ") .. "."
    end
    if #suggestions > 0 then
        msg = msg .. " Похожие: " .. table.concat(suggestions, ", ") .. "."
    end
    return nil, msg
end

function Hub:ResolveTradeEntry(entry)
    entry.Resolved, entry.Display, entry.Error = nil, nil, nil
    entry.FailCount, entry.Blocked = 0, nil
    if not isTradeType(entry.Type) then
        entry.Error = "Неизвестный тип: " .. tostring(entry.Type)
        return
    end
    local price = tonumber(entry.Price)
    if entry.NoPrice then
        price = 1
    elseif not price or price < 1 or price ~= math.floor(price) or price ~= price or price == math.huge then
        entry.Error = "Цена должна быть целым числом ≥ 1"
        return
    end
    if not entry.NoPrice then entry.Price = price end
    local m = self:GetTradeModules()
    if not m then
        entry.Error = "Модули игры не загружены"
        return
    end
    local name, err, disp = self:ResolveTradeItem(m.ItemInfo, entry.Type, entry.Input)
    entry.Resolved, entry.Error, entry.Display = name, err, disp
end

local TradeListSource = {
    AutoBuyList = "Auto Buy", AutoSellList = "Auto Sell",
    WatchlistEntries = "Watchlist", TeleportList = "Teleport",
}

-- Old configs kept the Watchlist / Teleport item as a plain name: give it a type once, the way the Index guesses it.
function Hub:MigrateWatchConfig()
    local old = self.Config.WatchlistItems
    if type(old) == "table" and #old > 0 and #(self.Config.WatchlistEntries or {}) == 0 then
        self.Config.WatchlistEntries = {}
        for _, name in ipairs(old) do
            if type(name) == "string" and name ~= "" then
                local ok, cat = pcall(function() return self:FindItemCategory(name) end)
                table.insert(self.Config.WatchlistEntries, { Input = name, Type = (ok and isTradeType(cat)) and cat or "Sword", NoPrice = true })
            end
        end
    end
    self.Config.WatchlistItems = {}
    local tp = self.Config.TeleportItemName
    if type(tp) == "string" and tp:gsub("%s+", "") ~= "" and #(self.Config.TeleportList or {}) == 0 then
        local ok, cat = pcall(function() return self:FindItemCategory(tp) end)
        self.Config.TeleportList = { { Input = tp, Type = (ok and isTradeType(cat)) and cat or "Sword", NoPrice = true } }
    end
    self.Config.TeleportItemName = ""
end

function Hub:ResolveAllTradeLists()
    pcall(function() self:MigrateWatchConfig() end)
    for key, source in pairs(TradeListSource) do
        if type(self.Config[key]) ~= "table" then self.Config[key] = {} end
        for _, e in ipairs(self.Config[key]) do
            if key == "WatchlistEntries" or key == "TeleportList" then e.NoPrice = true end
            self:ResolveTradeEntry(e)
            if e.Error then
                self:LogAutoError(source, tostring(e.Input) .. ": " .. e.Error)
            end
        end
        local refresh = self.State.TradeListRefresh[key]
        if refresh then pcall(refresh) end
    end
    if self.Config.WatchlistEsp then pcall(function() self:UpdateWatchlistEsp(true) end) end
    self:RefreshWatchPanel(true)
end

-- ---------- EXACT HOVER LOOKUP (HoverInfoController registry) ----------
-- Measured 2026-12-14 (decompiled ReplicatedStorage.Controllers.HoverInfoController):
--   HoverInfoController.Add upvalues: 1 Client, 2 u16 = frame under cursor (nil when none), 3 u27, 4 HoverInfo.Item, 5 fullUpdateObject,
--   6 u15 = registry { [GuiObject] = { Item = {Name, Finisher?, Accessory?, Kills?, Serial?, ...}, Key = string, ItemType = string } }
--   Booth windows, 3D booth SurfaceGuis, BoothInventory and the Index all register their cards here.
-- The registry is found by shape, not slot number; slot 2 is only trusted if that frame is a registry key.
local HOVER_CURRENT_SLOT = 2

function Hub:GetHoverRegistry()
    local ok, hc = pcall(function()
        return require(self.Services.ReplicatedStorage.Controllers.HoverInfoController)
    end)
    if not ok or type(hc) ~= "table" or type(hc.Add) ~= "function" then return nil end
    local reg
    local okUp, ups = pcall(debug.getupvalues, hc.Add)
    if okUp and type(ups) == "table" then
        for _, v in pairs(ups) do
            if type(v) == "table" then
                local k, val = next(v)
                if typeof(k) == "Instance" and type(val) == "table" and val.ItemType ~= nil and type(val.Item) == "table" then
                    reg = v
                    break
                end
            end
        end
    end
    if not reg then return nil end
    local okCur, cur = pcall(debug.getupvalue, hc.Add, HOVER_CURRENT_SLOT)
    if not okCur or typeof(cur) ~= "Instance" or reg[cur] == nil then
        cur = nil
    end
    return reg, cur
end

-- Returns { Type, Item, Key, Name, Display } for the item card under the cursor, or nil.
function Hub:GetHoveredItemExact()
    local reg, cur = self:GetHoverRegistry()
    if not reg then return nil end

    local data = cur and reg[cur]
    if not data then
        local pg = LocalPlayer:FindFirstChild("PlayerGui")
        if pg then
            local mouse = self.Services.UserInputService:GetMouseLocation()
            local inset = self.Services.GuiService:GetGuiInset()
            for _, y in ipairs({ mouse.Y - inset.Y, mouse.Y }) do
                local okHit, objs = pcall(pg.GetGuiObjectsAtPosition, pg, mouse.X, y)
                if okHit and type(objs) == "table" then
                    for _, g in ipairs(objs) do
                        local node = g
                        for _ = 1, 8 do
                            if not node or node == pg then break end
                            if reg[node] then data = reg[node] break end
                            node = node.Parent
                        end
                        if data then break end
                    end
                end
                if data then break end
            end
        end
    end
    if not data or type(data.Item) ~= "table" or data.Item.IsCustom then return nil end

    local name = tostring(data.Item.Name or "")
    if name == "" then return nil end
    return {
        Type = tostring(data.ItemType),
        Item = data.Item,
        Key = data.Key,
        Name = name,
        Display = self:ResolveItemDisplayName(name, data.ItemType),
    }
end

function Hub:DescribeVariant(itemType, item)
    local tags = {}
    if type(item) ~= "table" then return "" end
    if itemType == "Sword" then
        if item.Finisher then table.insert(tags, "финишер") end
        if item.Accessory then table.insert(tags, "аксессуар") end
        if tonumber(item.Kills) then
            local req
            pcall(function() req = require(self.Services.ReplicatedStorage.Shared.SecretAwakenData).Requirement end)
            table.insert(tags, "убийств " .. FormatNumber(item.Kills) .. (tonumber(req) and ("/" .. FormatNumber(req)) or ""))
        end
    end
    if tonumber(item.Serial) then table.insert(tags, "#" .. FormatNumber(item.Serial)) end
    return table.concat(tags, ", ")
end

-- Text that the Auto Buy/Sell resolver maps back to exactly this item: display name if unique, else "#internal".
function Hub:GetCopyableName(itemType, name)
    local m = self:GetTradeModules()
    local disp = self:ResolveItemDisplayName(name, itemType)
    if m and isTradeType(itemType) then
        local resolved = self:ResolveTradeItem(m.ItemInfo, itemType, disp)
        if resolved ~= name then
            return "#" .. name
        end
    end
    return disp
end

function Hub:CopyHoveredItemName()
    local setclip = setclipboard or toclipboard or (syn and syn.write_clipboard)
    if not setclip then
        self:Notify("Copy Name", "Экзекутор не поддерживает setclipboard")
        return
    end
    local exact = self:GetHoveredItemExact()
    local text, info
    if exact then
        text = self:GetCopyableName(exact.Type, exact.Name)
        local variant = self:DescribeVariant(exact.Type, exact.Item)
        info = string.format("%s (%s%s)", text, AutoTradeTypeRu[exact.Type] or exact.Type, variant ~= "" and (", " .. variant) or "")
    else
        -- Fallback for cards the game does not register: plain visible name, type unknown.
        local raw = self:GetHoveredBoothItem()
        if raw and raw ~= "" then
            text = raw
            info = raw .. ", тип не определён"
        end
    end
    if not text then
        self:Notify("Copy Name", "Наведи мышку на предмет")
        return
    end
    pcall(setclip, text)
    self:Notify("Copy Name", info)
end

-- Hover bind: put the item under the cursor into Auto Buy / Auto Sell with its exact type and finisher.
-- Price: whatever is typed in that editor's price box, otherwise the item's current RAP (finisher-aware key).
function Hub:AddHoveredToList(configKey)
    local sourceName = configKey == "AutoBuyList" and "Auto Buy" or "Auto Sell"
    local editor = self.State.TradeEditors[configKey]
    if not editor then
        self:Notify(sourceName, "Вкладка Auto Trade ещё не готова")
        return
    end
    local exact = self:GetHoveredItemExact()
    if not exact then
        self:Notify(sourceName, "Наведи мышку на карточку предмета в стенде, инвентаре или Index")
        return
    end
    if not isTradeType(exact.Type) then
        self:Notify(sourceName, "Этот тип нельзя торговать на стенде: " .. tostring(exact.Type))
        return
    end
    if editor.SkipAccessory and exact.Item.Accessory then
        self:Notify(sourceName, "У этой копии аксессуар — Auto Sell такие не выставляет")
        return
    end

    -- Suggested price: the typed price box, otherwise the item's RAP. The prompt lets you change it.
    local suggested = editor.GetTypedPrice()
    -- game modules strip the calling thread's capability: look the RAP up in its own thread
    local okRap, rap = self:Isolated(function()
        local rapCtl = require(self.Services.ReplicatedStorage.Controllers.Trading.RAPController)
        local key = rapCtl:GetFilteredItemKey(exact.Type, exact.Item)
        return tonumber(rapCtl:FastGetRAP(exact.Type, exact.Item, key))
    end)
    if not okRap then rap = nil end
    suggested = suggested or rap

    local variant = self:DescribeVariant(exact.Type, exact.Item)
    local isBuy = configKey == "AutoBuyList"
    -- the window is built on the hub thread, whatever thread the bind fired on
    self:OnHubThread(function() self:OpenPricePrompt({
        Title = "Add to " .. sourceName,
        Item = string.format("%s, %s%s", self:ResolveItemDisplayName(exact.Name, exact.Type),
            AutoTradeTypeRu[exact.Type] or exact.Type, variant ~= "" and (", " .. variant) or ""),
        Hint = isBuy and "Максимальная цена: купит за неё и дешевле" or "Цена продажи за 1 штуку",
        Rap = rap,
        Default = suggested and math.floor(suggested) or nil,
        Accent = isBuy and IconColors.AutoBuy or IconColors.AutoSell,
        VariantType = exact.Type,
        VariantItem = exact.Item,
    }, function(price, v)
        v = v or {}
        local entry = {
            Input = self:GetCopyableName(exact.Type, exact.Name),
            Type = exact.Type,
            Price = price,
            Finisher = exact.Type == "Sword" and (v.Finisher or (exact.Item.Finisher and "yes" or "no")) or nil,
            Accessory = (exact.Type == "Sword" and editor.SkipAccessory) and "no" or nil,
            MinKills = exact.Type == "Sword" and v.MinKills or nil,
            Serial = v.MaxSerial and "yes" or nil,
            MaxSerial = v.MaxSerial,
        }
        local added = editor.AddEntry(entry)
        if added and not added.Error then
            print(string.format("[Dynamic Hub] %s: added %s/%s price %d", sourceName, exact.Type, exact.Name, price))
        end
    end) end)
end

-- Small window in the middle of the screen: item, RAP, price box, Add / Cancel.
-- onConfirm(price) is called with a whole number >= 1.
function Hub:OpenPricePrompt(opts, onConfirm)
    local gui = self.State.Gui
    if not gui then return end
    if self.State.PricePrompt then
        pcall(function() self.State.PricePrompt:Destroy() end)
        self.State.PricePrompt = nil
    end
    local accent = opts.Accent or self.Theme.TextPrimary

    local frame = Instance.new("CanvasGroup")
    frame.Name = "PricePrompt"
    frame.AnchorPoint = Vector2.new(0.5, 0.5)
    frame.Position = UDim2.new(0.5, 0, 0.5, 0)
    frame.Size = UDim2.new(0, 300, 0, 0)
    frame.AutomaticSize = Enum.AutomaticSize.Y
    frame.BackgroundColor3 = Color3.fromRGB(14, 14, 19)
    frame.ZIndex = 400
    frame.GroupTransparency = 1
    frame.Parent = gui
    self.State.PricePrompt = frame
    self:Corner(frame, 10)
    self:Stroke(frame, Color3.fromRGB(44, 44, 58), 1)
    local scale = Instance.new("UIScale")
    scale.Scale = 0.92
    scale.Parent = frame

    local pad = Instance.new("UIPadding")
    pad.PaddingTop = UDim.new(0, 12)
    pad.PaddingBottom = UDim.new(0, 12)
    pad.PaddingLeft = UDim.new(0, 12)
    pad.PaddingRight = UDim.new(0, 12)
    pad.Parent = frame
    local layout = Instance.new("UIListLayout")
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Padding = UDim.new(0, 8)
    layout.Parent = frame

    local function label(order, text, size, color, font, wrap)
        local l = Instance.new("TextLabel")
        l.Size = UDim2.new(1, 0, 0, 0)
        l.AutomaticSize = Enum.AutomaticSize.Y
        l.BackgroundTransparency = 1
        l.Font = font or Enum.Font.GothamMedium
        l.Text = text
        l.TextSize = size
        l.TextColor3 = color
        l.TextWrapped = wrap ~= false
        l.RichText = true
        l.TextXAlignment = Enum.TextXAlignment.Left
        l.LayoutOrder = order
        l.Parent = frame
        return l
    end

    local head = Instance.new("Frame")
    head.Size = UDim2.new(1, 0, 0, 18)
    head.BackgroundTransparency = 1
    head.LayoutOrder = 1
    head.Parent = frame
    local dot = Instance.new("Frame")
    dot.Size = UDim2.new(0, 8, 0, 8)
    dot.Position = UDim2.new(0, 0, 0.5, -4)
    dot.BackgroundColor3 = accent
    dot.Parent = head
    self:Corner(dot, 4)
    local title = Instance.new("TextLabel")
    title.Position = UDim2.new(0, 16, 0, 0)
    title.Size = UDim2.new(1, -40, 1, 0)
    title.BackgroundTransparency = 1
    title.Font = Enum.Font.GothamBold
    title.Text = opts.Title or "Price"
    title.TextSize = 12
    title.TextColor3 = self.Theme.TextPrimary
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = head
    local closeX = Instance.new("TextButton")
    closeX.AnchorPoint = Vector2.new(1, 0.5)
    closeX.Position = UDim2.new(1, 0, 0.5, 0)
    closeX.Size = UDim2.new(0, 18, 0, 18)
    closeX.BackgroundTransparency = 1
    closeX.Font = Enum.Font.GothamBold
    closeX.Text = "×"
    closeX.TextSize = 12
    closeX.TextColor3 = self.Theme.TextDim
    closeX.Parent = head

    label(2, opts.Item or "", 11, self.Theme.TextPrimary)
    local info = opts.Hint or ""
    if opts.Rap then
        info = info .. string.format("\nRAP: <b>%s</b>", FormatNumber(opts.Rap))
    elseif opts.Rap == nil and opts.ShowRap ~= false then
        info = info .. "\nRAP: нет данных, впиши цену сам"
    end
    label(3, info, 10, self.Theme.TextDim)

    -- Variant filters, same as in the list editor: swords get finisher + min kills, every type gets serial.
    local getFinisher, getMinKills, getSerialOn, getMaxSerial
    if opts.VariantType then
        local item = type(opts.VariantItem) == "table" and opts.VariantItem or {}
        local function prefill(holder, value)
            local b = holder:FindFirstChildWhichIsA("TextBox")
            if b and value then b.Text = tostring(value) end
        end
        local facts = {}
        if opts.VariantType == "Sword" then
            -- finisher is taken from the hovered copy itself, nothing to choose
            local isFin = item.Finisher == true
            getFinisher = function() return isFin end
            table.insert(facts, isFin and "финишер" or "без финишера")
            local row = self:CreateCellRow(frame, 24)
            row.LayoutOrder = 4
            local killsHolder, gK = self:CreateNumberCell(row, 1, "Минимум убийств, необязательно")
            killsHolder.Size = UDim2.new(1, 0, 1, 0)
            getMinKills = gK
            self:Tooltip(killsHolder, "Пусто: подойдёт любое число убийств.")
            if tonumber(item.Kills) then table.insert(facts, "убийств " .. FormatNumber(tonumber(item.Kills))) end
        end
        -- serial options only when this copy actually has a serial number
        if tonumber(item.Serial) then
            local rowS = self:CreateCellRow(frame, 24)
            rowS.LayoutOrder = 5
            local serialHolder, gMax = self:CreateNumberCell(rowS, 2, "Макс. номер серийника")
            local _, gOn = self:CreateSwitchCell(rowS, 1, "Serial: Any", "Serial: Required", false, function(on)
                serialHolder.Visible = on
            end)
            getSerialOn, getMaxSerial = gOn, gMax
            prefill(serialHolder, item.Serial)
            table.insert(facts, "серийник #" .. tostring(item.Serial))
        end
        if #facts > 0 then
            label(6, "У этой копии: " .. table.concat(facts, ", "), 10, self.Theme.TextMuted)
        end
    end

    local boxHolder = Instance.new("Frame")
    boxHolder.Size = UDim2.new(1, 0, 0, 30)
    boxHolder.BackgroundColor3 = Color3.fromRGB(20, 20, 27)
    boxHolder.LayoutOrder = 7
    boxHolder.Parent = frame
    self:Corner(boxHolder, 6)
    local boxStroke = self:Stroke(boxHolder, Color3.fromRGB(44, 44, 58), 1)
    local box = Instance.new("TextBox")
    box.Size = UDim2.new(1, -16, 1, 0)
    box.Position = UDim2.new(0, 8, 0, 0)
    box.BackgroundTransparency = 1
    box.ClearTextOnFocus = false
    box.Font = Enum.Font.GothamBold
    box.PlaceholderText = "Цена в токенах"
    box.PlaceholderColor3 = self.Theme.TextMuted
    box.Text = opts.Default and tostring(opts.Default) or ""
    box.TextSize = 12
    box.TextColor3 = Color3.fromRGB(255, 210, 74)
    box.TextXAlignment = Enum.TextXAlignment.Left
    box.Parent = boxHolder

    local errLbl = label(8, "", 10, self.Theme.DangerRed)
    errLbl.Visible = false

    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 28)
    row.BackgroundTransparency = 1
    row.LayoutOrder = 9
    row.Parent = frame
    local function button(text, xScale, xOff, bg, fg)
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(0.5, -4, 1, 0)
        b.Position = UDim2.new(xScale, xOff, 0, 0)
        b.BackgroundColor3 = bg
        b.AutoButtonColor = true
        b.Font = Enum.Font.GothamBold
        b.Text = text
        b.TextSize = 11
        b.TextColor3 = fg
        b.Modal = true -- frees the mouse while the prompt is open
        b.Parent = row
        self:Corner(b, 6)
        return b
    end
    local cancelBtn = button("Cancel", 0, 0, Color3.fromRGB(28, 28, 36), self.Theme.TextDim)
    local addBtn = button("Add", 0.5, 4, accent, Color3.fromRGB(12, 12, 16))

    local closed = false
    local function close()
        if closed then return end
        closed = true
        if self.State.PricePrompt == frame then self.State.PricePrompt = nil end
        self:Tween(scale, { Scale = 0.92 }, 0.12)
        local tw = self:Tween(frame, { GroupTransparency = 1 }, 0.12)
        tw.Completed:Connect(function() frame:Destroy() end)
    end
    local function confirm()
        if closed then return end
        local price = tonumber((box.Text:gsub("[%s,]", "")))
        if not price or price < 1 or price ~= price then
            errLbl.Text = "Впиши цену: целое число от 1"
            errLbl.Visible = true
            boxStroke.Color = self.Theme.DangerRed
            return
        end
        local variant = {}
        if getFinisher then variant.Finisher = getFinisher() and "yes" or "no" end
        if getMinKills then variant.MinKills = getMinKills() end
        if getSerialOn and getSerialOn() then
            local m = getMaxSerial()
            if not m or m < 1 then
                errLbl.Text = "Serial: Required включён, впиши макс. номер серийника"
                errLbl.Visible = true
                return
            end
            variant.MaxSerial = m
        end
        close()
        onConfirm(math.floor(price), variant)
    end
    addBtn.MouseButton1Click:Connect(confirm)
    cancelBtn.MouseButton1Click:Connect(close)
    closeX.MouseButton1Click:Connect(close)
    box.FocusLost:Connect(function(enter) if enter then confirm() end end)
    box:GetPropertyChangedSignal("Text"):Connect(function()
        if errLbl.Visible then
            errLbl.Visible = false
            boxStroke.Color = Color3.fromRGB(44, 44, 58)
        end
    end)

    self:Tween(frame, { GroupTransparency = 0 }, 0.15)
    self:Tween(scale, { Scale = 1 }, 0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    -- focus after the bind key is released, so the key letter does not land in the box
    task.delay(0.15, function()
        if not closed and box.Parent then
            pcall(function()
                box:CaptureFocus()
                box.CursorPosition = #box.Text + 1
            end)
        end
    end)
end

-- ---------- VARIANT FILTERS ----------
-- Entry fields (nil = any): Finisher/Accessory/Serial = "any" | "yes" | "no"; MinKills, MaxSerial = number

local function triOk(mode, value)
    local has = value ~= nil and value ~= false
    if mode == "yes" then return has end
    if mode == "no" then return not has end
    return true
end

function Hub:ItemMatchesVariant(entry, item)
    item = type(item) == "table" and item or {}
    if entry.Type == "Sword" then
        if not triOk(entry.Finisher, item.Finisher) then return false end
        if not triOk(entry.Accessory, item.Accessory) then return false end
        if tonumber(entry.MinKills) and (tonumber(item.Kills) or 0) < tonumber(entry.MinKills) then return false end
    end
    if not triOk(entry.Serial, item.Serial) then return false end
    if tonumber(entry.MaxSerial) then
        local s = tonumber(item.Serial)
        if not s or s > tonumber(entry.MaxSerial) then return false end
    end
    return true
end

function Hub:VariantSignature(entry)
    local isSword = entry.Type == "Sword"
    return table.concat({
        isSword and tostring(entry.Finisher or "any") or "-",
        isSword and tostring(entry.Accessory or "any") or "-",
        isSword and tostring(tonumber(entry.MinKills) or "") or "-",
        tostring(entry.Serial or "any"),
        tostring(tonumber(entry.MaxSerial) or ""),
    }, "|")
end

function Hub:VariantTags(entry)
    local t = {}
    if entry.Type == "Sword" then
        if entry.Finisher == "yes" then table.insert(t, "с финишером") elseif entry.Finisher == "no" then table.insert(t, "без финишера") end
        if tonumber(entry.MinKills) then table.insert(t, "убийств ≥" .. FormatNumber(tonumber(entry.MinKills))) end
    end
    if tonumber(entry.MaxSerial) then table.insert(t, "серийник ≤" .. FormatNumber(tonumber(entry.MaxSerial))) end
    return table.concat(t, " ")
end

-- ---------- SALES / PURCHASES TRACKER ----------
-- Measured 2026-12-14 (BoothHistoryUIController + GetBoothHistoryPage):
--   Net "AddToBoothHistory"(pageString, record) pushes new history rows to the client.
--   record = { Id, Listing = {Price, Type, ItemName, Amount}, Item = {Name, Finisher?, Serial?...}, From = sellerUserId,
--              To = buyerUserId, ToUsername, FromUsername?, Status ("Completed" or numeric via TradeInfo.TradeIdToStatus), Time }
--   From == LocalPlayer.UserId -> sale ("Sold to"), otherwise -> purchase. Replion Inventory.BoothSalesIds = { [page] = { [Id] = {Time, Status} } }.
--   Net:Invoke("GetBoothHistoryPage", pageString) -> (ok, { records }); the game allows TradeInfo.HistoryRequestsPerMinute (3) per minute.
local HISTORY_FETCH_GAP = 21

function Hub:IsCompletedStatus(status)
    if status == "Completed" then return true end
    local map
    pcall(function() map = require(Hub.Services.ReplicatedStorage.Shared.Trading.TradeInfo).TradeIdToStatus end)
    return type(map) == "table" and map[status] == "Completed"
end

function Hub:RecordTrade(kind, ev)
    local st = self.State
    ev.Kind = kind
    ev.Time = ev.Time or os.time()
    if kind == "sale" then
        st.SessionSoldCount = (st.SessionSoldCount or 0) + 1
        st.SessionSoldGross = (st.SessionSoldGross or 0) + ev.Price
        st.SessionSoldNet = (st.SessionSoldNet or 0) + (self:EstimateNet(ev.Price) or ev.Price)
    else
        st.SessionBoughtCount = (st.SessionBoughtCount or 0) + 1
        st.SessionBoughtSpent = (st.SessionBoughtSpent or 0) + ev.Price
    end
    st.TradeLog = st.TradeLog or {}
    table.insert(st.TradeLog, 1, ev)
    while #st.TradeLog > 40 do table.remove(st.TradeLog) end
    if st.RefreshTradeTracker then pcall(st.RefreshTradeTracker) end

    local display = self:ResolveItemDisplayName(ev.Name, ev.Type)
    if kind == "sale" then
        local net = self:EstimateNet(ev.Price)
        self:Notify("Sale", string.format("%s за %s, чистыми ≈%s, покупатель %s", display, FormatNumber(ev.Price), FormatNumber(net or ev.Price), tostring(ev.Counterparty)))
    end
    print(string.format("[Dynamic Hub][Tracker] %s %s/%s %d %s", kind, tostring(ev.Type), tostring(ev.Name), ev.Price, tostring(ev.Counterparty)))
    self:SendDiscordWebhook(ev)
end

function Hub:HandleBoothHistory(record)
    if type(record) ~= "table" then return end
    local st = self.State
    st.ProcessedHistory = st.ProcessedHistory or {}
    local id = record.Id and tostring(record.Id)
    if id and st.ProcessedHistory[id] then return end
    if not self:IsCompletedStatus(record.Status) then return end
    local listing = type(record.Listing) == "table" and record.Listing or {}
    local item = type(record.Item) == "table" and record.Item or { Name = listing.ItemName }
    local itemType = listing.Type
    local name = item.Name or listing.ItemName
    local price = tonumber(listing.Price)
    if not (itemType and name and price) then return end
    if id then st.ProcessedHistory[id] = true end

    local myId = LocalPlayer.UserId
    if tonumber(record.From) == myId then
        self:RecordTrade("sale", { Type = itemType, Name = name, Item = item, Price = price, Counterparty = record.ToUsername or record.To })
    elseif tonumber(record.To) == myId then
        -- Purchases made by Auto Buy are matched here so they are not counted twice.
        local auto = false
        for i, p in ipairs(st.PendingAutoBuys or {}) do
            if not p.Done and p.Type == itemType and p.Name == name and p.Price == price then
                p.Done = true
                table.remove(st.PendingAutoBuys, i)
                auto = true
                break
            end
        end
        self:RecordTrade("buy", { Type = itemType, Name = name, Item = item, Price = price, Counterparty = record.FromUsername or record.From, Auto = auto })
    end
end

-- Called by Auto Buy on success. If the game does not push a history row for it within 8 s, record it ourselves.
function Hub:NoteAutoBuy(c, sellerName)
    local st = self.State
    st.PendingAutoBuys = st.PendingAutoBuys or {}
    local p = { Type = c.Type, Name = c.Name, Price = c.Price, Item = c.Item, Seller = sellerName }
    table.insert(st.PendingAutoBuys, p)
    task.delay(8, function()
        if p.Done or st.Unloaded then return end
        p.Done = true
        local i = table.find(st.PendingAutoBuys, p)
        if i then table.remove(st.PendingAutoBuys, i) end
        self:RecordTrade("buy", { Type = p.Type, Name = p.Name, Item = p.Item, Price = p.Price, Counterparty = p.Seller, Auto = true })
    end)
end

function Hub:FetchHistoryPage(page)
    local st = self.State
    local now = os.clock()
    if st.LastHistoryFetch and now - st.LastHistoryFetch < HISTORY_FETCH_GAP then
        task.wait(HISTORY_FETCH_GAP - (now - st.LastHistoryFetch))
    end
    st.LastHistoryFetch = os.clock()
    local m = self:GetTradeModules()
    if not m then return end
    local ok, success, records = self:Isolated(function() return m.Net:Invoke("GetBoothHistoryPage", tostring(page)) end)
    if not ok or not success or type(records) ~= "table" then
        self:LogAutoError("Tracker", "Не удалось загрузить историю стенда: " .. tostring(ok and records or success))
        return
    end
    for key, rec in pairs(records) do
        if type(rec) == "table" then
            rec.Id = rec.Id or key
            self:HandleBoothHistory(rec)
        end
    end
end

function Hub:SetupTradeTracker()
    local m = self:GetTradeModules()
    if not m then return end
    local st = self.State
    st.ProcessedHistory = st.ProcessedHistory or {}

    local okConn, conn = self:Isolated(function()
        return m.Net:Connect("AddToBoothHistory", function(_, record)
            if st.Unloaded then return end
            self:OnHubThread(function() self:HandleBoothHistory(record) end)
        end)
    end)
    if okConn and conn then
        table.insert(st.Connections, conn)
    else
        self:LogAutoError("Tracker", "Не удалось подписаться на AddToBoothHistory: " .. tostring(conn))
    end

    -- Backup: new sale ids in Inventory.BoothSalesIds that the event did not deliver.
    local function readSaleIds()
        local r = self:GetInventoryReplion(m)
        local okGet, ids = pcall(function() return r and r:Get({ "BoothSalesIds" }) end)
        return (okGet and type(ids) == "table") and ids or {}
    end
    local known = {}
    for _, ids in pairs(readSaleIds()) do
        if type(ids) == "table" then for id in pairs(ids) do known[id] = true end end
    end
    task.spawn(function()
        while not st.Unloaded do
            task.wait(5)
            for page, ids in pairs(readSaleIds()) do
                if type(ids) == "table" then
                    for id, info in pairs(ids) do
                        if not known[id] then
                            known[id] = true
                            local status = type(info) == "table" and info.Status
                            if self:IsCompletedStatus(status) then
                                task.delay(6, function()
                                    if not st.Unloaded and not st.ProcessedHistory[id] then
                                        self:FetchHistoryPage(page)
                                    end
                                end)
                            end
                        end
                    end
                end
            end
        end
    end)
end

-- ---------- AUTO BUY ----------
-- UserIds (as strings) of players who sit in a booth right now. Listings of anyone else cannot be bought:
-- the server answers "Invalid listing!" until the seller claims a stand.
function Hub:GetBoothOwners()
    local owners = {}
    pcall(function()
        for _, st in ipairs(self.Services.Workspace.Spawn.Hub.Stands:GetChildren()) do
            local o = st:GetAttribute("Owner")
            if o and o ~= 0 then owners[tostring(o)] = true end
        end
    end)
    return owners
end

function Hub:AutoBuyScan()
    if not self.Config.AutoBuy or self.State.Unloaded then return end
    if self.State.AutoBuyBusy then
        -- a listing change arrived while we were buying: scan again as soon as this pass ends
        self.State.AutoBuyRescan = true
        return
    end
    self.State.AutoBuyRescan = false
    local m = self:GetTradeModules()
    if not m then return end
    self.State.AutoBuyBusy = true

    local ok, err = pcall(function()
        -- [Type][internalName] = { entries } ; a listing's limit is the highest price among entries whose variant filter matches it
        local wanted, any = {}, false
        for _, e in ipairs(self.Config.AutoBuyList or {}) do
            if e.Resolved and not e.Error and isTradeType(e.Type) and type(e.Price) == "number" then
                wanted[e.Type] = wanted[e.Type] or {}
                wanted[e.Type][e.Resolved] = wanted[e.Type][e.Resolved] or {}
                table.insert(wanted[e.Type][e.Resolved], e)
                any = true
            end
        end
        if not any then return end

        local function limitFor(entries, item)
            local best
            for _, e in ipairs(entries) do
                if self:ItemMatchesVariant(e, item) and (not best or e.Price > best) then
                    best = e.Price
                end
            end
            return best
        end

        local all = m.Booth.BoothListings:Get()
        if type(all) ~= "table" then return end

        local now = os.clock()
        local myId = tostring(LocalPlayer.UserId)
        local boothOwners = self:GetBoothOwners()
        local candidates = {}
        for ownerId, items in pairs(all) do
            -- sellers without a stand are skipped (no attempt, no error); the stand watcher rescans the moment they claim one
            if tostring(ownerId) ~= myId and type(items) == "table" and boothOwners[tostring(ownerId)] then
                for listingId, d in pairs(items) do
                    if type(d) == "table" and isTradeType(d.Type) then
                        local name = d.ItemName or (type(d.Item) == "table" and d.Item.Name)
                        local entries = name and wanted[d.Type] and wanted[d.Type][name]
                        local maxPrice = entries and limitFor(entries, type(d.Item) == "table" and d.Item or { Name = name })
                        local price = tonumber(d.Price)
                        if maxPrice and price and price >= 0 and price <= maxPrice then
                            local lastTry = self.State.BuyAttempted[listingId]
                            if not lastTry or now - lastTry >= BUY_RETRY_SECONDS then
                                table.insert(candidates, {
                                    Owner = tostring(ownerId),
                                    Id = tostring(listingId),
                                    Type = d.Type,
                                    Name = name,
                                    Item = type(d.Item) == "table" and d.Item or nil,
                                    Price = price,
                                })
                            end
                        end
                    end
                end
            end
        end
        if #candidates == 0 then return end
        table.sort(candidates, function(a, b) return a.Price < b.Price end)

        -- Tokens and budget are reserved locally before a purchase is sent, so parallel purchases never overspend.
        local tokens = self:GetTokens(m)
        local reservedTokens, reservedBudget = 0, 0
        local inFlight = 0

        local function buy(c, owner, display)
            local callOk, success, errMsg = self:Isolated(function() return m.Booth:PurchaseListing(owner, c.Id) end)
            if callOk and success then
                self.State.AutoBuyCount += 1
                self.State.AutoBuySpent += c.Price
                if self.Config.BuyBudgetOn then
                    self.Config.BuyBudget = math.max(0, (tonumber(self.Config.BuyBudget) or 0) - c.Price)
                    local setter = self.State.ConfigControls.BuyBudget
                    if setter then self:OnHubThread(function() pcall(setter, self.Config.BuyBudget) end) end
                end
                self:NoteAutoBuy(c, owner.Name)
                self:Notify("Auto Buy", string.format("Куплено: %s, %s, за %s", display, AutoTradeTypeRu[c.Type] or c.Type, FormatNumber(c.Price)))
                print(string.format("[Dynamic Hub][Auto Buy] bought %s/%s listing %s from %s for %d", c.Type, c.Name, c.Id, owner.Name, c.Price))
                if self.State.RefreshAutoBuyStats then self:OnHubThread(function() pcall(self.State.RefreshAutoBuyStats) end) end
                -- a bought item may be on the Auto Sell list: list it right away
                if self.Config.AutoSell then self:RequestAutoSellPass() end
            else
                local reason = callOk and tostring(errMsg or "сервер отказал без текста") or tostring(success)
                local claimedAt = self.State.BoothClaimedAt and self.State.BoothClaimedAt[c.Owner]
                local justClaimed = claimedAt and os.clock() - claimedAt < 5
                if isRateLimitMsg(reason) or justClaimed then
                    -- try this listing again shortly instead of waiting the normal retry time
                    self.State.BuyAttempted[c.Id] = os.clock() - BUY_RETRY_SECONDS + BUY_FAST_RETRY
                    self.State.AutoBuyRescan = true
                else
                    self:LogAutoError("Auto Buy", string.format("Покупка «%s» за %s у %s не прошла: %s", display, FormatNumber(c.Price), owner.Name, reason))
                end
            end
            inFlight -= 1
        end

        for _, c in ipairs(candidates) do
            if not self.Config.AutoBuy or self.State.Unloaded then break end
            local display = self:ResolveItemDisplayName(c.Name, c.Type)
            local variant = self:DescribeVariant(c.Type, c.Item)
            if variant ~= "" then display = display .. " [" .. variant .. "]" end
            if tokens and tokens - reservedTokens < c.Price then
                self:LogAutoError("Auto Buy", string.format("Не хватает токенов на «%s» за %s, есть %s", display, FormatNumber(c.Price), FormatNumber(tokens - reservedTokens)))
                break -- sorted cheapest first: nothing further is affordable either
            end
            if self.Config.BuyBudgetOn then
                local budget = (tonumber(self.Config.BuyBudget) or 0) - reservedBudget
                if budget < c.Price then
                    self:LogAutoError("Auto Buy", string.format("Лимит трат: на «%s» за %s не хватает, осталось %s", display, FormatNumber(c.Price), FormatNumber(budget)))
                    break -- sorted cheapest first: nothing further fits the budget either
                end
            end
            local owner = self.Services.Players:GetPlayerByUserId(tonumber(c.Owner) or -1)
            if owner then
                while inFlight >= BUY_PARALLEL do task.wait() end
                self.State.BuyAttempted[c.Id] = os.clock()
                reservedTokens += c.Price
                if self.Config.BuyBudgetOn then reservedBudget += c.Price end
                inFlight += 1
                task.spawn(buy, c, owner, display)
            end
        end
        local t0 = os.clock()
        while inFlight > 0 and os.clock() - t0 < 30 do task.wait() end
    end)

    self.State.AutoBuyBusy = false
    if not ok then
        self:LogAutoError("Auto Buy", "Ошибка скана: " .. tostring(err))
    end
    if self.State.AutoBuyRescan and self.Config.AutoBuy and not self.State.Unloaded then
        self.State.AutoBuyRescan = false
        task.defer(function() self:AutoBuyScan() end)
    end
end

function Hub:SetupAutoBuy()
    local m = self:GetTradeModules()
    if m then
        local okConn, conn = pcall(function()
            return m.Booth.BoothListings:OnDataChange(function()
                if self.Config.AutoBuy then
                    self:OnHubThread(function() self:AutoBuyScan() end)
                end
            end)
        end)
        if okConn and conn then
            table.insert(self.State.Connections, conn)
        end
    end
    task.spawn(function()
        while not self.State.Unloaded do
            task.wait(0.5)
            if self.Config.AutoBuy then
                self:AutoBuyScan()
            end
        end
    end)
end

-- ---------- AUTO SELL ----------
-- Counts unlocked inventory copies per sell entry. Returns list of {Entry, Items = {item...}}.
function Hub:CollectSellWork(m)
    local work = {}
    local r = self:GetInventoryReplion(m)
    if not r then return work end
    local okInv, inv = pcall(function() return r:Get({ "Inventory" }) end)
    if not okInv or type(inv) ~= "table" then return work end

    local claimed = {} -- each inventory copy belongs to the first entry (list order) that matches it
    for _, e in ipairs(self.Config.AutoSellList or {}) do
        if e.Resolved and not e.Error and not e.Blocked and isTradeType(e.Type) and type(e.Price) == "number" then
            local items = {}
            for uuid, item in pairs(inv[e.Type] or {}) do
                if not claimed[uuid] and type(item) == "table" and item.Name == e.Resolved and item.TradeLock == nil and self:ItemMatchesVariant(e, item) then
                    claimed[uuid] = true
                    table.insert(items, item)
                end
            end
            if #items > 0 then
                table.insert(work, { Entry = e, Items = items })
            end
        end
    end
    return work
end

function Hub:GetMyListingCount(m)
    local r = self:GetInventoryReplion(m)
    if not r then return nil end
    local ok, listings = pcall(function() return r:Get({ "Listings" }) end)
    if not ok or type(listings) ~= "table" then return nil end
    local n = 0
    for _ in pairs(listings) do n += 1 end
    return n
end

-- True while Auto Sell still has something it can actually list right now (used to defer automatic hops).
function Hub:HasPendingSell()
    if not self.Config.AutoSell or self.State.Unloaded then return false end
    if self.State.AutoSellBusy then return true end
    local m = self:GetTradeModules()
    if not m then return false end
    if LocalPlayer:GetAttribute("HasBooth") ~= true then return false end
    local maxL, cur = self:GetMaxListings(m), self:GetMyListingCount(m)
    if maxL and cur and cur >= maxL then return false end
    return #self:CollectSellWork(m) > 0
end

-- Ask for a pass now (inventory changed, item bought, list edited). Repeated requests merge into one.
function Hub:RequestAutoSellPass()
    if self.State.AutoSellBusy then
        self.State.AutoSellRepass = true
        return
    end
    if self.State.AutoSellQueued then return end
    self.State.AutoSellQueued = true
    task.delay(0.1, function()
        self.State.AutoSellQueued = false
        if self.Config.AutoSell and not self.State.Unloaded then self:AutoSellPass() end
    end)
end

function Hub:AutoSellPass()
    if not self.Config.AutoSell or self.State.Unloaded then return end
    if self.State.AutoSellBusy then
        self.State.AutoSellRepass = true
        return
    end
    self.State.AutoSellRepass = false
    local m = self:GetTradeModules()
    if not m then return end

    if LocalPlayer:GetAttribute("HasBooth") ~= true then
        if #self:CollectSellWork(m) > 0 then
            self:LogAutoError("Auto Sell", "Нет своего стенда — выставлять некуда. Займи стенд или включи Auto Claim Booth.")
        end
        return
    end

    self.State.AutoSellBusy = true
    local ok, err = pcall(function()
        local maxL = self:GetMaxListings(m)
        local cur = self:GetMyListingCount(m) or 0
        local work = self:CollectSellWork(m)

        for _, job in ipairs(work) do
            local e = job.Entry
            for _, item in ipairs(job.Items) do
                if not self.Config.AutoSell or self.State.Unloaded or e.Blocked then break end
                if maxL and cur >= maxL then
                    self:LogAutoError("Auto Sell", string.format("Стенд заполнен, максимум %d лотов. Удали лишние, чтобы выставить остальное", maxL))
                    return
                end
                local okKey, key = pcall(m.Inventory.ItemToKey, m.Inventory, e.Type, item, { "Id" })
                if not okKey or type(key) ~= "string" or key == "" then
                    self:LogAutoError("Auto Sell", string.format("Не получил ключ предмета «%s»: %s", tostring(e.Display or e.Input), tostring(key)))
                    break
                end
                local callOk, success, errMsg = self:Isolated(function() return m.Booth:CreateListing(e.Type, key, 1, e.Price) end)
                if callOk and success then
                    cur += 1
                    e.FailCount = 0
                    self:Notify("Auto Sell", string.format("Выставлено: %s за %s", tostring(e.Display or e.Resolved), FormatNumber(e.Price)))
                    print(string.format("[Dynamic Hub][Auto Sell] listed %s/%s key=%s price=%d", e.Type, e.Resolved, key, e.Price))
                    task.wait(SELL_GAP)
                else
                    local reason = callOk and tostring(errMsg or "сервер отказал без текста") or tostring(success)
                    if isRateLimitMsg(reason) then
                        -- server wants a pause: wait and go on with the next pass, this is not a failure
                        self.State.AutoSellRepass = true
                        task.wait(1)
                        return
                    end
                    e.FailCount = (e.FailCount or 0) + 1
                    self:LogAutoError("Auto Sell", string.format("«%s» за %s не выставлен, попытка %d из %d: %s",
                        tostring(e.Display or e.Input), FormatNumber(e.Price), e.FailCount, SELL_MAX_FAILS, reason))
                    if e.FailCount >= SELL_MAX_FAILS then
                        e.Blocked = true
                        self:LogAutoError("Auto Sell", string.format("«%s» отключён после %d отказов подряд. Удали и добавь заново, чтобы повторить.",
                            tostring(e.Display or e.Input), SELL_MAX_FAILS))
                        local refresh = self.State.TradeListRefresh.AutoSellList
                        if refresh then pcall(refresh) end
                    end
                    task.wait(1)
                    break
                end
            end
        end
    end)
    self.State.AutoSellBusy = false
    if not ok then
        self:LogAutoError("Auto Sell", "Ошибка прохода: " .. tostring(err))
    end
    if self.State.AutoSellRepass and self.Config.AutoSell and not self.State.Unloaded then
        self.State.AutoSellRepass = false
        task.delay(0.2, function() self:AutoSellPass() end)
    end
end

function Hub:SetupAutoSell()
    -- new item in the inventory (bought, traded, unboxed): list it at once instead of waiting for the poll
    local m = self:GetTradeModules()
    local r = m and self:GetInventoryReplion(m)
    if r then
        local okConn, conn = pcall(function()
            return r:OnDataChange(function()
                -- game-thread callback: hand over to the hub thread before touching anything
                if self.Config.AutoSell then self:OnHubThread(function() self:RequestAutoSellPass() end) end
            end)
        end)
        if okConn and conn then table.insert(self.State.Connections, conn) end
    end
    task.spawn(function()
        while not self.State.Unloaded do
            task.wait(1.5)
            if self.Config.AutoSell then
                self:AutoSellPass()
            end
        end
    end)
end

-- ---------- TIMED / DEFERRED SERVER HOP ----------
function Hub:GetHopIntervalSeconds()
    local v = tonumber(self.Config.AutoHopValue) or 0
    local mul = HopUnitSeconds[self.Config.AutoHopUnit] or 60
    return math.max(HOP_MIN_SECONDS, math.floor(v * mul))
end

function Hub:ResetHopTimer()
    if self.Config.AutoHopTimer then
        self.State.HopDeadline = os.clock() + self:GetHopIntervalSeconds()
    else
        self.State.HopDeadline = nil
    end
end

-- Automatic hops wait here while Auto Sell still has items to list or a buy is in flight.
function Hub:RequestAutoHop(reason)
    if self.State.HopPending or self.State.IsServerHopping then return end
    self.State.HopPending = true
    task.spawn(function()
        local announced = false
        while not self.State.Unloaded do
            local sellPending = self:HasPendingSell()
            if not sellPending and not self.State.AutoBuyBusy then break end
            if not announced then
                announced = true
                self:Notify("Server Hop", "Хоп отложен: сначала выставлю предметы")
            end
            self.State.HopStatusText = sellPending and "Хоп отложен: выставляю предметы..." or "Хоп отложен: идёт покупка..."
            if sellPending and not self.State.AutoSellBusy then
                self:AutoSellPass()
            end
            task.wait(1)
        end
        if self.State.Unloaded then
            self.State.HopPending = false
            return
        end
        self.State.HopStatusText = "Смена сервера: " .. tostring(reason) .. "..."
        print("[Dynamic Hub] Auto hop: " .. tostring(reason))
        self:SmartServerHop()
        -- If we are still here after the teleport window, the hop failed: start a new countdown.
        task.wait(20)
        self.State.HopPending = false
        self:ResetHopTimer()
    end)
end

function Hub:SetupTimedHop()
    self:ResetHopTimer()
    task.spawn(function()
        while not self.State.Unloaded do
            task.wait(1)
            if not self.Config.AutoHopTimer then
                self.State.HopDeadline = nil
                if not self.State.HopPending then self.State.HopStatusText = "Выключен" end
            else
                if not self.State.HopDeadline then self:ResetHopTimer() end
                if not self.State.HopPending then
                    local left = math.max(0, math.ceil(self.State.HopDeadline - os.clock()))
                    self.State.HopStatusText = string.format("До хопа: %02d:%02d:%02d", left // 3600, (left % 3600) // 60, left % 60)
                    if left <= 0 then
                        self:RequestAutoHop("таймер")
                    end
                end
            end
        end
    end)
end

-- ---------- TRADE PIN AUTOFILL ----------
function Hub:SubmitTradePin(pin)
    if self.State.PinBusy then return end
    self.State.PinBusy = true
    local m = self:GetTradeModules()
    local ok, err = pcall(function()
        local pg = LocalPlayer:WaitForChild("PlayerGui", 5)
        local gui = pg and pg:FindFirstChild("TradeSetPIN")
        local t0 = os.clock()
        while gui and not gui.Enabled and os.clock() - t0 < 3 do task.wait(0.1) end

        local main = gui and gui:FindFirstChild("Main")
        local boxes = main and main:FindFirstChild("Pin") and main.Pin:FindFirstChild("Label") and main.Pin.Label:FindFirstChild("Boxes")
        local confirm = main and main:FindFirstChild("Buttons") and main.Buttons:FindFirstChild("Confirm")

        if gui and gui.Enabled and boxes and confirm then
            for i = 1, 4 do
                local holder = boxes:FindFirstChild(tostring(i))
                local tb = holder and holder:FindFirstChildWhichIsA("TextBox")
                if not tb then error("нет поля PIN №" .. i) end
                tb.Text = pin:sub(i, i)
            end
            task.wait(0.1)
            local fired = false
            if getconnections then
                for _, c in ipairs(getconnections(confirm.Activated)) do
                    local info = c.Function and debug.getinfo(c.Function)
                    if info and info.source and info.source:find("TradePINCodeController") then
                        fired = true
                        task.spawn(c.Function)
                    end
                end
            end
            if not fired and firesignal then
                fired = true
                firesignal(confirm.Activated)
            end
            if not fired then error("не удалось нажать Confirm: нет getconnections или firesignal") end
            self:Notify("Trade PIN", "PIN введён автоматически")
        elseif m and m.Net then
            -- UI did not open: answer the server directly, same call the game's Confirm makes.
            local okInv, success, msg = self:Isolated(function() return m.Net:Invoke("RespondPINCheck", pin) end)
            if not okInv then error(tostring(success)) end
            if not success then error("сервер отклонил PIN: " .. tostring(msg)) end
            self:Notify("Trade PIN", "PIN отправлен без окна")
        else
            error("окно PIN не открылось и Net недоступен")
        end
    end)
    self.State.PinBusy = false
    if not ok then
        self:LogAutoError("Trade PIN", tostring(err))
    end
end

function Hub:SetupPinAutoFill()
    local m = self:GetTradeModules()
    if not m or not m.Net or type(m.Net.Connect) ~= "function" then
        self:LogAutoError("Trade PIN", "Net.Connect недоступен — авто-PIN не подключён")
        return
    end
    local okConn, conn = self:Isolated(function()
        return m.Net:Connect("RequestPINCheck", function(arg)
            self:OnHubThread(function()
            if arg == false then return end
            if not self.Config.AutoPIN or self.State.Unloaded then return end
            local pin = tostring(self.Config.TradePIN or "")
            if not pin:match("^%d%d%d%d$") then
                self:LogAutoError("Trade PIN", "Игра просит PIN, но в поле нет 4 цифр")
                return
            end
            -- A second request right after our answer usually means the PIN was wrong.
            -- Attempts per day are limited, so stop instead of burning them.
            if self.State.PinSubmitAt and os.clock() - self.State.PinSubmitAt < 20 then
                self.Config.AutoPIN = false
                local setter = self.Controls.Toggles.AutoPIN
                if setter then pcall(setter, false, false) end
                self:LogAutoError("Trade PIN", "PIN запрошен повторно сразу после ввода — похоже, PIN неверный. Авто-PIN выключен, чтобы не тратить попытки.")
                return
            end
            self.State.PinSubmitAt = os.clock()
            self:SubmitTradePin(pin)
            end)
        end)
    end)
    if okConn and conn then
        table.insert(self.State.Connections, conn)
    else
        self:LogAutoError("Trade PIN", "Не удалось подписаться на RequestPINCheck: " .. tostring(conn))
    end
end


-- ==================== TRADE PLAZA TABS ====================
function Hub:CreateInfoRow(parent, labelText, valueText, valueColor)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 24)
    row.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
    row.BorderSizePixel = 0
    row.Parent = parent
    self:Corner(row, 6)
    self:Stroke(row, Color3.fromRGB(30, 30, 40), 1)

    local titleLbl = Instance.new("TextLabel")
    titleLbl.Position = UDim2.new(0, 10, 0, 0)
    titleLbl.Size = UDim2.new(0.42, -10, 1, 0)
    titleLbl.BackgroundTransparency = 1
    titleLbl.Font = Enum.Font.GothamMedium
    titleLbl.Text = labelText
    titleLbl.TextColor3 = self.Theme.TextDim
    titleLbl.TextSize = 11
    titleLbl.TextXAlignment = Enum.TextXAlignment.Left
    titleLbl.Parent = row

    local valLbl = Instance.new("TextLabel")
    valLbl.Position = UDim2.new(0.42, 0, 0, 0)
    valLbl.Size = UDim2.new(0.58, -10, 1, 0)
    valLbl.BackgroundTransparency = 1
    valLbl.Font = Enum.Font.GothamBold
    valLbl.Text = tostring(valueText or "")
    valLbl.TextColor3 = valueColor or self.Theme.TextPrimary
    valLbl.TextSize = 11
    valLbl.TextXAlignment = Enum.TextXAlignment.Right
    valLbl.Parent = row

    return valLbl
end

-- ==================== TAB 1: MAIN ====================
function Hub:BuildMainTab(page)
    local left, right = self:CreateDualColumnPage(page)

    -- CARD 1: PLAYER INFO
    local secPlayer = self:CreateSection(left, "Player", Icons.Player, IconColors.Player)
    self:CreateInfoRow(secPlayer, "Username", LocalPlayer.Name, self.Theme.TextPrimary)
    self:CreateInfoRow(secPlayer, "Display Name", LocalPlayer.DisplayName, self.Theme.TextPrimary)
    self:CreateInfoRow(secPlayer, "User ID", tostring(LocalPlayer.UserId), self.Theme.AccentGlow)

    local pingLabel = self:CreateInfoRow(secPlayer, "Ping", "... ms", self.Theme.SuccessGreen)
    local fpsLabel = self:CreateInfoRow(secPlayer, "FPS", "... FPS", self.Theme.SuccessGreen)

    local frameCount, timeAcc = 0, 0
    local renderConn = Hub.Services.RunService.RenderStepped:Connect(function(dt)
        frameCount = frameCount + 1
        timeAcc = timeAcc + (dt or 0.016)
        if timeAcc >= 0.5 then
            local currentFps = math.round(frameCount / timeAcc)
            fpsLabel.Text = tostring(currentFps) .. " FPS"
            frameCount = 0
            timeAcc = 0

            pcall(function()
                if LocalPlayer and LocalPlayer.GetNetworkPing then
                    local p = math.floor(LocalPlayer:GetNetworkPing() * 1000)
                    pingLabel.Text = tostring(p) .. " ms"
                end
            end)
        end
    end)
    table.insert(self.State.Connections, renderConn)

    -- CARD 2: SERVER INFO & JOIN BY JOBID
    local secServer = self:CreateSection(right, "Server", Icons.Server, IconColors.Server)
    self:CreateInfoRow(secServer, "Game", "Blade Ball Trade Plaza", self.Theme.TextPrimary)
    self:CreateInfoRow(secServer, "Place ID", tostring(game.PlaceId or 16581637217), self.Theme.TextDim)
    
    local playersCountLabel = self:CreateInfoRow(secServer, "Players", tostring(#Hub.Services.Players:GetPlayers()) .. " / " .. tostring(Hub.Services.Players.MaxPlayers), self.Theme.SuccessGreen)
    
    local pConn = Hub.Services.Players.PlayerAdded:Connect(function()
        playersCountLabel.Text = tostring(#Hub.Services.Players:GetPlayers()) .. " / " .. tostring(Hub.Services.Players.MaxPlayers)
    end)
    local pRemConn = Hub.Services.Players.PlayerRemoving:Connect(function()
        playersCountLabel.Text = tostring(#Hub.Services.Players:GetPlayers()) .. " / " .. tostring(Hub.Services.Players.MaxPlayers)
    end)
    table.insert(self.State.Connections, pConn)
    table.insert(self.State.Connections, pRemConn)

    local jobIdFull = tostring(game.JobId or "")
    local jobIdShort = #jobIdFull > 12 and (jobIdFull:sub(1, 12) .. "...") or jobIdFull

    local jobRow = Instance.new("Frame")
    jobRow.Size = UDim2.new(1, 0, 0, 26)
    jobRow.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
    jobRow.Parent = secServer
    self:Corner(jobRow, 6)
    self:Stroke(jobRow, Color3.fromRGB(30, 30, 40), 1)

    local jobTitle = Instance.new("TextLabel")
    jobTitle.Position = UDim2.new(0, 10, 0, 0)
    jobTitle.Size = UDim2.new(0.35, -10, 1, 0)
    jobTitle.BackgroundTransparency = 1
    jobTitle.Font = Enum.Font.GothamMedium
    jobTitle.Text = "JobId"
    jobTitle.TextColor3 = self.Theme.TextDim
    jobTitle.TextSize = 11
    jobTitle.TextXAlignment = Enum.TextXAlignment.Left
    jobTitle.Parent = jobRow

    local jobVal = Instance.new("TextLabel")
    jobVal.Position = UDim2.new(0.35, 0, 0, 0)
    jobVal.Size = UDim2.new(0.44, 0, 1, 0)
    jobVal.BackgroundTransparency = 1
    jobVal.Font = Enum.Font.GothamBold
    jobVal.Text = jobIdShort
    jobVal.TextColor3 = self.Theme.AccentGlow
    jobVal.TextSize = 10
    jobVal.TextXAlignment = Enum.TextXAlignment.Left
    jobVal.Parent = jobRow

    local copyBtn = Instance.new("TextButton")
    copyBtn.Size = UDim2.new(0, 46, 0, 18)
    copyBtn.Position = UDim2.new(1, -52, 0.5, -9)
    copyBtn.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
    copyBtn.Font = Enum.Font.GothamBold
    copyBtn.Text = "Copy"
    copyBtn.TextColor3 = Color3.fromRGB(220, 220, 240)
    copyBtn.TextSize = 10
    copyBtn.AutoButtonColor = false
    copyBtn.Parent = jobRow
    self:Corner(copyBtn, 4)
    self:Stroke(copyBtn, Color3.fromRGB(45, 45, 60), 1)

    copyBtn.MouseEnter:Connect(function()
        self:Tween(copyBtn, { BackgroundColor3 = self.Theme.Action, TextColor3 = Color3.fromRGB(255, 255, 255) }, 0.15)
    end)
    copyBtn.MouseLeave:Connect(function()
        self:Tween(copyBtn, { BackgroundColor3 = Color3.fromRGB(28, 28, 38), TextColor3 = Color3.fromRGB(220, 220, 240) }, 0.15)
    end)
    copyBtn.MouseButton1Click:Connect(function()
        local setclip = setclipboard or toclipboard or (syn and syn.write_clipboard)
        if setclip then
            setclip(tostring(game.JobId))
            self:Notify("JobId", "Скопирован в буфер!")
        end
    end)

    -- JOIN TO JOBID ROW
    local joinBoxFrame = Instance.new("Frame")
    joinBoxFrame.Size = UDim2.new(1, 0, 0, 30)
    joinBoxFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
    joinBoxFrame.Parent = secServer
    self:Corner(joinBoxFrame, 6)
    self:Stroke(joinBoxFrame, Color3.fromRGB(34, 34, 44), 1)

    local joinJobBox = Instance.new("TextBox")
    joinJobBox.Size = UDim2.new(1, -78, 1, 0)
    joinJobBox.Position = UDim2.new(0, 8, 0, 0)
    joinJobBox.BackgroundTransparency = 1
    joinJobBox.Font = Enum.Font.GothamMedium
    joinJobBox.PlaceholderText = "Вставь JobId сервера"
    joinJobBox.PlaceholderColor3 = self.Theme.TextMuted
    joinJobBox.Text = ""
    joinJobBox.TextColor3 = self.Theme.TextPrimary
    joinJobBox.TextSize = 11
    joinJobBox.TextXAlignment = Enum.TextXAlignment.Left
    joinJobBox.ClearTextOnFocus = false
    joinJobBox.Parent = joinBoxFrame

    local joinBtn = Instance.new("TextButton")
    joinBtn.Size = UDim2.new(0, 64, 1, -4)
    joinBtn.Position = UDim2.new(1, -66, 0, 2)
    joinBtn.BackgroundColor3 = self.Theme.Action
    joinBtn.Font = Enum.Font.GothamBold
    joinBtn.Text = "Join"
    joinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    joinBtn.TextSize = 11
    joinBtn.AutoButtonColor = false
    joinBtn.Parent = joinBoxFrame
    self:Corner(joinBtn, 4)

    joinBtn.MouseButton1Click:Connect(function()
        local targetJob = joinJobBox.Text:gsub("%s+", "")
        if targetJob ~= "" then
            self:Notify("Teleport", "Подключение к JobId: " .. targetJob:sub(1, 10) .. "...")
            local placeId = game.PlaceId or 16581637217
            pcall(function()
                Hub.Services.TeleportService:TeleportToPlaceInstance(placeId, targetJob, LocalPlayer)
            end)
        else
            self:Notify("Teleport", "Введи корректный JobId!")
        end
    end)

    -- REJOIN & SERVER HOP
    self:CreateButton(secServer, "Rejoin", function()
        self:TriggerRejoin("Manual Rejoin")
    end, Color3.fromRGB(90, 180, 255))

    self:CreateButton(secServer, "Server Hop", function()
        self:SmartServerHop()
    end, self.Theme.AccentGlow)
end

-- ==================== TAB 2: TRADE HELPER ====================
function Hub:BuildTradeHelperTab(page)
    local left, right = self:CreateDualColumnPage(page)

    -- CARD 1: BOOTH MODULES & INDEX
    local secBooth = self:CreateSection(left, "Booth", Icons.Booth, IconColors.Booth)

    self:CreateButton(secBooth, "Open Selected in Index", function()
        self:OpenSelectedItemInIndex()
    end, self.Theme.AccentGlow)

    self:CreateKeybind(secBooth, "Open in Index", self.Config.Key_OpenIndex, function(newKey)
        self.Config.Key_OpenIndex = newKey
    end, "Key_OpenIndex")

    self:CreateKeybind(secBooth, "Copy Name", self.Config.Key_CopyName, function(newKey)
        self.Config.Key_CopyName = newKey
    end, "Key_CopyName")

    self:CreateKeybind(secBooth, "Add to Auto Buy", self.Config.Key_AddBuy, function(newKey)
        self.Config.Key_AddBuy = newKey
    end, "Key_AddBuy")

    self:CreateKeybind(secBooth, "Add to Auto Sell", self.Config.Key_AddSell, function(newKey)
        self.Config.Key_AddSell = newKey
    end, "Key_AddSell")


    self:Tooltip(self:CreateToggle(secBooth, "Auto Claim Booth", self.Config.AutoClaimBooth, function(val)
        self.Config.AutoClaimBooth = val
        if val then
            self:ClaimNearestBooth()
        end
    end, "AutoClaimBooth"), "Сам занимает ближайшую свободную лавку, если у тебя её нет.")

    self:CreateToggle(secBooth, "ESP My Booth", self.Config.EspMyBooth, function(val)
        self.Config.EspMyBooth = val
        self:UpdateMyBoothEsp(val)
    end, "EspMyBooth")

    self:Tooltip(self:CreateToggle(secBooth, "My Booth Tracer", self.Config.MyBoothTracer, function(val)
        self.Config.MyBoothTracer = val
        self:UpdateMyBoothTracer(val)
    end, "MyBoothTracer"), "Рисует линию от персонажа до твоей лавки.")

    self:CreateToggle(secBooth, "ESP Booths", self.Config.EspBooths, function(val)
        self.Config.EspBooths = val
        self:UpdateBoothsEsp(val)
    end, "EspBooths")

    -- CARD 2: UTILITIES
    local secUtil = self:CreateSection(left, "Utilities", Icons.Utilities, IconColors.Utilities)

    self:Tooltip(self:CreateToggle(secUtil, "Anti-AFK", self.Config.AntiAFK, function(val)
        self:SetAntiAFK(val, true)
    end, "AntiAFK"), "Не даёт игре кикнуть за бездействие.")

    self:Tooltip(self:CreateToggle(secUtil, "Auto Rejoin on Kick", self.Config.AutoRejoinOnKick, function(val)
        self.Config.AutoRejoinOnKick = val
    end, "AutoRejoinOnKick"), "После кика сам заходит обратно на сервер.")

    self:Tooltip(self:CreateToggle(secUtil, "Low Player Hop", self.Config.AutoServerHop, function(val)
        self.Config.AutoServerHop = val
    end, "AutoServerHop"), "Меняет сервер, если игроков меньше минимума ниже. Ждёт, пока Auto Sell выставит предметы.")

    self:CreateSlider(secUtil, "Min Players", 2, 20, self.Config.MinPlayersThreshold or 6, "", function(val)
        self.Config.MinPlayersThreshold = val
    end, "MinPlayersThreshold")

    -- CARD 3: ITEM WATCHLIST: same editor as Auto Buy, without a price
    local secWatch = self:CreateSection(right, "Watchlist", Icons.Watchlist, IconColors.Watchlist)

    self:Tooltip(self:CreateToggle(secWatch, "Watchlist ESP", self.Config.WatchlistEsp, function(val)
        self.Config.WatchlistEsp = val
        self:UpdateWatchlistEsp(val)
    end, "WatchlistEsp"), "Подсвечивает лавки, где продаются предметы из списка ниже, с учётом финишера и серийника.")

    self:Tooltip(self:CreateToggle(secWatch, "Watchlist Panel", self.Config.WatchPanel ~= false, function(val)
        self:ToggleWatchPanel(val)
    end, "WatchPanel", true), "Панель справа со всеми лотами из списка на этом сервере. Обновляется сама, двигается мышкой за шапку. Клавишу можно назначить шестерёнкой.")

    self:Tooltip(self:CreateButton(secWatch, "Reset Panel Position", function()
        self:ResetWatchPanelPos()
        self:Notify("Watchlist", "Панель возвращена на место по умолчанию: справа посередине")
    end, self.Theme.TextPrimary, self.Theme.SurfaceLight), "Возвращает панель Watchlist на место по умолчанию. Место панели хранится в конфиге.")

    local function watchChanged()
        self:UpdateWatchlistEsp(self.Config.WatchlistEsp)
        self:RefreshWatchPanel(true)
    end
    self:CreateTradeListEditor(secWatch, "WatchlistEntries", "Watchlist", "", "", {
        NoPrice = true,
        ListHeight = 90,
        EmptyText = "Список пуст. Добавь предмет, и его будет видно в лавках.",
        OnChange = watchChanged,
    })
    self:CreateButton(secWatch, "Clear All", function()
        if #(self.Config.WatchlistEntries or {}) > 0 then
            self.Config.WatchlistEntries = {}
            local r = self.State.TradeListRefresh.WatchlistEntries
            if r then pcall(r) end
            watchChanged()
            self:Notify("Watchlist", "Список очищен")
        end
    end, self.Theme.DangerRed, Color3.fromRGB(40, 18, 22))

    -- CARD 3.5: SELLER TELEPORT: one item with type and variant, then Find Seller
    local secTp = self:CreateSection(right, "Seller Teleport", Icons.Teleport, IconColors.Teleport)
    self:CreateTradeListEditor(secTp, "TeleportList", "Teleport", "", "", {
        NoPrice = true,
        Single = true,
        ListHeight = 30,
        AddText = "Set Target",
        EmptyText = "Цель не выбрана.",
    })

    self:Tooltip(self:CreateButton(secTp, "Find Seller & Teleport", function()
        self:TeleportToSeller()
    end, self.Theme.SuccessGreen, Color3.fromRGB(18, 36, 26)),
        "Открывает предмет в Index и жмёт поиск продавца игры. Поиск по другим серверам делает игра: финишер и серийник она может не учитывать, на этом сервере фильтр работает точно.")

    self:Tooltip(self:CreateButton(secTp, "Rescan Booths", function()
        local setter = self.Controls.Toggles.WatchPanel
        if setter then setter(true, true) else self:ToggleWatchPanel(true) end
        self:RefreshWatchPanel(true)
    end, self.Theme.AccentGlow, self.Theme.SurfaceLight), "Заново проверяет все лавки сервера и открывает панель Watchlist.")

    -- CARD 4: DISCORD WEBHOOK
    local secWebhook = self:CreateSection(right, "Discord Webhook", Icons.Webhook, IconColors.Webhook)

    self:CreateToggle(secWebhook, "Send Receipts", self.Config.WebhookEnabled, function(val)
        self.Config.WebhookEnabled = val
        self:Notify("Webhook", val and "Включен" or "Выключен")
    end, "WebhookEnabled")

    self:Tooltip(self:CreateToggle(secWebhook, "Sale Receipts", self.Config.WebhookSales ~= false, function(val)
        self.Config.WebhookSales = val
    end, "WebhookSales"), "Сообщение в Discord о каждой продаже из твоей лавки.")

    self:Tooltip(self:CreateToggle(secWebhook, "Purchase Receipts", self.Config.WebhookBuys ~= false, function(val)
        self.Config.WebhookBuys = val
    end, "WebhookBuys"), "Сообщение в Discord о каждой покупке: и через Auto Buy, и ручной.")

    local whBoxFrame = Instance.new("Frame")
    whBoxFrame.Size = UDim2.new(1, 0, 0, 26)
    whBoxFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
    whBoxFrame.Parent = secWebhook
    self:Corner(whBoxFrame, 6)
    self:Stroke(whBoxFrame, Color3.fromRGB(34, 34, 44), 1)

    local whUrlBox = Instance.new("TextBox")
    whUrlBox.Size = UDim2.new(1, -16, 1, 0)
    whUrlBox.Position = UDim2.new(0, 8, 0, 0)
    whUrlBox.BackgroundTransparency = 1
    whUrlBox.Font = Enum.Font.GothamMedium
    whUrlBox.PlaceholderText = "Ссылка на вебхук Discord"
    whUrlBox.PlaceholderColor3 = self.Theme.TextMuted
    whUrlBox.Text = self.Config.WebhookUrl or ""
    whUrlBox.TextColor3 = self.Theme.TextPrimary
    whUrlBox.TextSize = 10
    whUrlBox.TextXAlignment = Enum.TextXAlignment.Left
    whUrlBox.ClearTextOnFocus = false
    whUrlBox.Parent = whBoxFrame

    whUrlBox:GetPropertyChangedSignal("Text"):Connect(function()
        self.Config.WebhookUrl = (whUrlBox.Text:gsub("%s+", ""))
    end)
    self.State.ConfigControls.WebhookUrl = function(v)
        if whUrlBox.Text ~= tostring(v or "") then whUrlBox.Text = tostring(v or "") end
    end

    self:CreateButton(secWebhook, "Test Webhook", function()
        if not self.Config.WebhookUrl or self.Config.WebhookUrl == "" then
            self:Notify("Webhook", "Сначала вставь ссылку вебхука!")
            return
        end
        local oldState, oldSales = self.Config.WebhookEnabled, self.Config.WebhookSales
        self.Config.WebhookEnabled, self.Config.WebhookSales = true, true
        self:SendDiscordWebhook({
            Kind = "sale",
            Type = "Sword",
            Name = "Witch's Curse",
            Item = { Name = "Witch's Curse" },
            Price = 1000,
            Counterparty = "TestBuyer_123",
            Test = true,
        })
        self.Config.WebhookEnabled, self.Config.WebhookSales = oldState, oldSales
        self:Notify("Webhook", "Тестовый чек отправлен. Если не пришёл, смотри Error Log во вкладке Auto Trade")
    end, self.Theme.AccentGlow)
end

-- ==================== TAB: AUTO TRADE ====================
-- UI redraws can be requested from any thread (game events, executor threads with fewer capabilities).
-- They only mark the panel dirty; the redraw itself runs on a Heartbeat connection created while building the UI.
function Hub:MakeDeferredRefresher(drawFn)
    if not self.State.DeferredRefreshers then
        self.State.DeferredRefreshers = {}
        local conn = self.Services.RunService.Heartbeat:Connect(function()
            for _, r in ipairs(self.State.DeferredRefreshers) do
                if r.Dirty then
                    r.Dirty = false
                    local ok, err = pcall(r.Draw)
                    if not ok then warn("[Dynamic Hub] UI refresh failed: " .. tostring(err)) end
                end
            end
        end)
        table.insert(self.State.Connections, conn)
    end
    local r = { Dirty = true, Draw = drawFn }
    table.insert(self.State.DeferredRefreshers, r)
    return function() r.Dirty = true end
end
-- Hover tooltip: short explanation instead of grey text inside the cards.
function Hub:Tooltip(obj, text)
    if not (obj and text and text ~= "") then return obj end
    local token = 0
    obj.MouseEnter:Connect(function()
        token += 1
        local my = token
        task.delay(0.35, function()
            if my ~= token or not obj.Parent then return end
            self:ShowTooltip(text)
        end)
    end)
    obj.MouseLeave:Connect(function()
        token += 1
        self:HideTooltip()
    end)
    return obj
end

function Hub:ShowTooltip(text)
    local gui = self.State.Gui
    if not gui then return end
    local tip = self.State.TooltipFrame
    if not (tip and tip.Parent) then
        tip = Instance.new("TextLabel")
        tip.Name = "Tooltip"
        tip.Size = UDim2.new(0, 0, 0, 0)
        tip.AutomaticSize = Enum.AutomaticSize.XY
        tip.BackgroundColor3 = Color3.fromRGB(22, 22, 30)
        tip.Font = Enum.Font.GothamMedium
        tip.TextColor3 = Color3.fromRGB(220, 222, 235)
        tip.TextSize = 10
        tip.TextWrapped = true
        tip.TextXAlignment = Enum.TextXAlignment.Left
        tip.ZIndex = 500
        tip.Visible = false
        tip.Parent = gui
        self:Corner(tip, 6)
        self:Stroke(tip, Color3.fromRGB(52, 54, 72), 1)
        local pad = Instance.new("UIPadding")
        pad.PaddingTop = UDim.new(0, 6)
        pad.PaddingBottom = UDim.new(0, 6)
        pad.PaddingLeft = UDim.new(0, 8)
        pad.PaddingRight = UDim.new(0, 8)
        pad.Parent = tip
        local limit = Instance.new("UISizeConstraint")
        limit.MaxSize = Vector2.new(240, 400)
        limit.Parent = tip
        self.State.TooltipFrame = tip
        local moveConn = self.Services.UserInputService.InputChanged:Connect(function(input)
            if tip.Visible and input.UserInputType == Enum.UserInputType.MouseMovement then
                self:PlaceTooltip()
            end
        end)
        table.insert(self.State.Connections, moveConn)
    end
    tip.Text = text
    tip.Visible = true
    self:PlaceTooltip()
end

function Hub:PlaceTooltip()
    local tip = self.State.TooltipFrame
    if not tip then return end
    local m = self.Services.UserInputService:GetMouseLocation()
    local view = (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize) or Vector2.new(1920, 1080)
    local size = tip.AbsoluteSize
    local x = math.min(m.X + 14, view.X - size.X - 6)
    local y = m.Y + 18
    if y + size.Y > view.Y - 6 then y = m.Y - size.Y - 10 end
    tip.Position = UDim2.fromOffset(x, y)
end

function Hub:HideTooltip()
    local tip = self.State.TooltipFrame
    if tip then tip.Visible = false end
end

function Hub:CreateTextInputRow(parent, placeholder, initialText, height)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, height or 28)
    row.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
    row.Parent = parent
    self:Corner(row, 6)
    self:Stroke(row, Color3.fromRGB(34, 34, 44), 1)

    local box = Instance.new("TextBox")
    box.Size = UDim2.new(1, -16, 1, 0)
    box.Position = UDim2.new(0, 8, 0, 0)
    box.BackgroundTransparency = 1
    box.Font = Enum.Font.GothamMedium
    box.PlaceholderText = placeholder or ""
    box.PlaceholderColor3 = self.Theme.TextMuted
    box.Text = initialText or ""
    box.TextColor3 = self.Theme.TextPrimary
    box.TextSize = 10
    box.TextXAlignment = Enum.TextXAlignment.Left
    box.ClearTextOnFocus = false
    box.Parent = row
    return row, box
end

function Hub:CreateTypeSelector(parent, onChange)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 22)
    row.BackgroundTransparency = 1
    row.Parent = parent

    local layout = Instance.new("UIListLayout")
    layout.FillDirection = Enum.FillDirection.Horizontal
    layout.Padding = UDim.new(0, 4)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = row

    local current = "Sword"
    local buttons = {}
    local function paint()
        for t, b in pairs(buttons) do
            local active = (t == current)
            b.BackgroundColor3 = active and self.Theme.Action or Color3.fromRGB(22, 22, 28)
            b.TextColor3 = active and Color3.fromRGB(255, 255, 255) or self.Theme.TextDim
        end
    end
    for i, t in ipairs(AutoTradeTypes) do
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(1 / 3, -3, 1, 0)
        b.LayoutOrder = i
        b.Font = Enum.Font.GothamBold
        b.Text = t
        b.TextSize = 10
        b.AutoButtonColor = false
        b.Parent = row
        self:Corner(b, 5)
        self:Stroke(b, Color3.fromRGB(36, 36, 48), 1)
        buttons[t] = b
        b.MouseButton1Click:Connect(function()
            current = t
            paint()
            if onChange then onChange(current) end
        end)
    end
    paint()
    return row, function() return current end
end

-- Two-cell row helper for the variant filter controls.
function Hub:CreateCellRow(parent, height)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, height or 22)
    row.BackgroundTransparency = 1
    row.Parent = parent
    local layout = Instance.new("UIListLayout")
    layout.FillDirection = Enum.FillDirection.Horizontal
    layout.Padding = UDim.new(0, 4)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = row
    return row
end

function Hub:CreateSwitchCell(row, order, offText, onText, defaultOn, onChange)
    local on = defaultOn == true
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0.5, -2, 1, 0)
    b.LayoutOrder = order
    b.Font = Enum.Font.GothamMedium
    b.TextSize = 10
    b.AutoButtonColor = false
    b.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
    b.Parent = row
    self:Corner(b, 5)
    self:Stroke(b, Color3.fromRGB(36, 36, 48), 1)
    local function paint()
        b.Text = on and onText or offText
        b.TextColor3 = on and self.Theme.SuccessGreen or self.Theme.TextDim
        if onChange then onChange(on) end
    end
    b.MouseButton1Click:Connect(function()
        on = not on
        paint()
    end)
    paint()
    return b, function() return on end
end

function Hub:CreateNumberCell(row, order, placeholder)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(0.5, -2, 1, 0)
    holder.LayoutOrder = order
    holder.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
    holder.Parent = row
    self:Corner(holder, 5)
    self:Stroke(holder, Color3.fromRGB(34, 34, 44), 1)
    local box = Instance.new("TextBox")
    box.Size = UDim2.new(1, -12, 1, 0)
    box.Position = UDim2.new(0, 6, 0, 0)
    box.BackgroundTransparency = 1
    box.Font = Enum.Font.GothamMedium
    box.PlaceholderText = placeholder
    box.PlaceholderColor3 = self.Theme.TextMuted
    box.Text = ""
    box.TextColor3 = self.Theme.TextPrimary
    box.TextSize = 10
    box.TextXAlignment = Enum.TextXAlignment.Left
    box.ClearTextOnFocus = false
    box.Parent = holder
    return holder, function()
        local n = tonumber((box.Text:gsub("[%s,]", "")))
        if n and n >= 0 then return math.floor(n) end
        return nil
    end
end

-- Editor for AutoBuyList / AutoSellList: name + type + price, list with status and delete.
function Hub:CreateTradeListEditor(section, configKey, sourceName, pricePlaceholder, priceSign, defaults)
    if type(self.Config[configKey]) ~= "table" then self.Config[configKey] = {} end
    defaults = defaults or {}

    local nameRow, nameBox = self:CreateTextInputRow(section, "Название или #внутреннее имя")
    self:Tooltip(nameRow, "Название как в игре. Если у нескольких предметов одно название, впиши #внутреннее имя: Error Log подскажет варианты.")
    local swordOnly = {}
    local _, getType = self:CreateTypeSelector(section, function(t)
        for _, inst in ipairs(swordOnly) do inst.Visible = (t == "Sword") end
    end)

    -- Variant filters. Sword: finisher has/hasn't (always set) + min kills. Any type: serial needed with max number.
    local rowSword = self:CreateCellRow(section, 22)
    local _, getFinisherOn = self:CreateSwitchCell(rowSword, 1, "Finisher: No", "Finisher: Yes", false)
    local killsHolder, getMinKills = self:CreateNumberCell(rowSword, 2, "Минимум убийств")
    self:Tooltip(killsHolder, "Необязательно. Счётчик убийств на мече, до пробуждения нужно 1500.")
    table.insert(swordOnly, rowSword)

    local rowSerial = self:CreateCellRow(section, 22)
    local serialHolder, getMaxSerial = self:CreateNumberCell(rowSerial, 2, "Макс. номер серийника")
    local _, getSerialOn = self:CreateSwitchCell(rowSerial, 1, "Serial: Any", "Serial: Required", false, function(on)
        serialHolder.Visible = on
    end)

    local priceRow = Instance.new("Frame")
    priceRow.Size = UDim2.new(1, 0, 0, 28)
    priceRow.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
    priceRow.Parent = section
    self:Tooltip(priceRow, defaults.PriceTip)
    self:Corner(priceRow, 6)
    self:Stroke(priceRow, Color3.fromRGB(34, 34, 44), 1)

    local priceBox = Instance.new("TextBox")
    priceBox.Visible = not defaults.NoPrice
    priceBox.Size = UDim2.new(1, -84, 1, 0)
    priceBox.Position = UDim2.new(0, 8, 0, 0)
    priceBox.BackgroundTransparency = 1
    priceBox.Font = Enum.Font.GothamMedium
    priceBox.PlaceholderText = pricePlaceholder
    priceBox.PlaceholderColor3 = self.Theme.TextMuted
    priceBox.Text = ""
    priceBox.TextColor3 = self.Theme.TextPrimary
    priceBox.TextSize = 10
    priceBox.TextXAlignment = Enum.TextXAlignment.Left
    priceBox.ClearTextOnFocus = false
    priceBox.Parent = priceRow

    local addBtn = Instance.new("TextButton")
    addBtn.Size = defaults.NoPrice and UDim2.new(1, -6, 0, 22) or UDim2.new(0, 72, 0, 22)
    addBtn.Position = defaults.NoPrice and UDim2.new(0, 3, 0.5, -11) or UDim2.new(1, -75, 0.5, -11)
    addBtn.BackgroundColor3 = self.Theme.Action
    addBtn.Font = Enum.Font.GothamBold
    addBtn.Text = defaults.AddText or "+ Add"
    addBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    addBtn.TextSize = 10
    addBtn.Parent = priceRow
    self:Corner(addBtn, 4)

    local list = Instance.new("ScrollingFrame")
    list.Size = UDim2.new(1, 0, 0, defaults.ListHeight or 110)
    list.BackgroundColor3 = Color3.fromRGB(14, 14, 18)
    list.BorderSizePixel = 0
    list.ScrollBarThickness = 3
    list.ScrollBarImageColor3 = self.Theme.Border
    list.CanvasSize = UDim2.new(0, 0, 0, 0)
    list.AutomaticCanvasSize = Enum.AutomaticSize.Y
    list.Parent = section
    self:Corner(list, 6)
    self:Stroke(list, Color3.fromRGB(28, 28, 36), 1)

    local listLayout = Instance.new("UIListLayout")
    listLayout.Padding = UDim.new(0, 3)
    listLayout.SortOrder = Enum.SortOrder.LayoutOrder
    listLayout.Parent = list

    local listPad = Instance.new("UIPadding")
    listPad.PaddingTop = UDim.new(0, 4)
    listPad.PaddingBottom = UDim.new(0, 4)
    listPad.PaddingLeft = UDim.new(0, 4)
    listPad.PaddingRight = UDim.new(0, 6)
    listPad.Parent = list

    local function refresh()
        for _, ch in ipairs(list:GetChildren()) do
            if ch:IsA("GuiObject") then ch:Destroy() end
        end
        local entries = self.Config[configKey]
        if #entries == 0 then
            local empty = Instance.new("TextLabel")
            empty.Size = UDim2.new(1, 0, 0, 36)
            empty.BackgroundTransparency = 1
            empty.Font = Enum.Font.GothamMedium
            empty.Text = defaults.EmptyText or "Список пуст."
            empty.TextColor3 = self.Theme.TextMuted
            empty.TextSize = 10
            empty.Parent = list
            return
        end
        for idx, e in ipairs(entries) do
            local bad = e.Error ~= nil or e.Blocked
            local row = Instance.new("TextButton")
            row.Size = UDim2.new(1, 0, 0, 22)
            row.LayoutOrder = idx
            row.BackgroundColor3 = bad and Color3.fromRGB(38, 20, 24) or Color3.fromRGB(22, 22, 30)
            row.Text = ""
            row.AutoButtonColor = false
            row.Parent = list
            self:Corner(row, 4)

            local dot = Instance.new("Frame")
            dot.Size = UDim2.new(0, 5, 0, 5)
            dot.Position = UDim2.new(0, 6, 0.5, -2)
            dot.BackgroundColor3 = bad and self.Theme.DangerRed or self.Theme.SuccessGreen
            dot.BorderSizePixel = 0
            dot.Parent = row
            self:Corner(dot, 3)

            local lbl = Instance.new("TextLabel")
            lbl.Size = UDim2.new(1, -40, 1, 0)
            lbl.Position = UDim2.new(0, 16, 0, 0)
            lbl.BackgroundTransparency = 1
            lbl.Font = Enum.Font.GothamMedium
            lbl.RichText = true
            local shownName = tostring(e.Display or e.Input or "?"):gsub("[<>&]", "")
            local status = bad and "<font color=\"#FF6070\">ошибка</font>"
                or (defaults.NoPrice and "" or string.format("<font color=\"#FFD24A\">%s %s</font>", priceSign, FormatNumber(e.Price)))
            local tags = self:VariantTags(e)
            lbl.Text = string.format("<b>%s</b>  <font color=\"#9A9AB0\">%s%s</font>  %s",
                shownName, AutoTradeTypeRu[e.Type] or tostring(e.Type),
                tags ~= "" and (" " .. tags) or "", status)
            lbl.TextColor3 = Color3.fromRGB(240, 240, 250)
            lbl.TextSize = 10
            lbl.TextXAlignment = Enum.TextXAlignment.Left
            lbl.TextTruncate = Enum.TextTruncate.AtEnd
            lbl.Parent = row

            local del = Instance.new("TextButton")
            del.Size = UDim2.new(0, 18, 0, 18)
            del.Position = UDim2.new(1, -20, 0.5, -9)
            del.BackgroundColor3 = Color3.fromRGB(36, 18, 22)
            del.Font = Enum.Font.GothamBold
            del.Text = "×"
            del.TextColor3 = Color3.fromRGB(255, 90, 100)
            del.TextSize = 10
            del.Parent = row
            self:Corner(del, 3)

            row.MouseButton1Click:Connect(function()
                if e.Error then
                    self:Notify(sourceName, e.Error)
                elseif e.Blocked then
                    self:Notify(sourceName, "Отключён после отказов сервера — смотри Error Log")
                else
                    self:Notify(sourceName, string.format("%s → внутр. имя «%s»", tostring(e.Display), tostring(e.Resolved)))
                end
            end)
            del.MouseButton1Click:Connect(function()
                local i = table.find(self.Config[configKey], e)
                if i then table.remove(self.Config[configKey], i) end
                refresh()
                if defaults.OnChange then pcall(defaults.OnChange) end
            end)
        end
    end
    local drawList = refresh
    refresh = self:MakeDeferredRefresher(drawList)
    self.State.TradeListRefresh[configKey] = refresh

    -- Insert or update an entry (same item + type + variant filter = price update). Shared with the hover binds.
    local function addEntry(entry)
        local input = trimStr(entry.Input)
        if defaults.NoPrice then entry.NoPrice = true end
        if defaults.Single then self.Config[configKey] = {} end
        self:ResolveTradeEntry(entry)
        local sig = self:VariantSignature(entry)
        local result
        for _, e in ipairs(self.Config[configKey]) do
            if e.Type == entry.Type and self:VariantSignature(e) == sig
                and ((entry.Resolved and e.Resolved == entry.Resolved) or trimStr(e.Input):lower() == input:lower()) then
                e.Input, e.Price = entry.Input, entry.Price
                self:ResolveTradeEntry(e)
                entry = nil
                if e.Error then
                    self:LogAutoError(sourceName, input .. ": " .. e.Error)
                    self:Notify(sourceName, "Ошибка — смотри Error Log")
                elseif defaults.NoPrice then
                    self:Notify(sourceName, "Уже в списке: " .. tostring(e.Display))
                else
                    self:Notify(sourceName, "Цена обновлена: " .. tostring(e.Display) .. " → " .. FormatNumber(e.Price))
                end
                result = e
                break
            end
        end
        if entry then
            table.insert(self.Config[configKey], entry)
            if entry.Error then
                self:LogAutoError(sourceName, input .. ": " .. entry.Error)
                self:Notify(sourceName, "Добавлено с ошибкой — смотри Error Log")
            else
                local tags = self:VariantTags(entry)
                self:Notify(sourceName, string.format("Добавлено: %s, %s%s%s", tostring(entry.Display),
                    AutoTradeTypeRu[entry.Type] or entry.Type, tags ~= "" and (", " .. tags) or "",
                    defaults.NoPrice and "" or (", " .. priceSign .. " " .. FormatNumber(entry.Price))))
            end
            result = entry
        end
        self.State.BuyAttempted = {}
        refresh()
        if defaults.OnChange then pcall(defaults.OnChange) end
        return result
    end
    self.State.TradeEditors[configKey] = {
        AddEntry = addEntry,
        GetTypedPrice = function() return tonumber((priceBox.Text:gsub("[%s,]", ""))) end,
        SkipAccessory = defaults.SkipAccessory == true,
    }

    local function add()
        local input = trimStr(nameBox.Text)
        local price = tonumber((priceBox.Text:gsub("[%s,]", "")))
        if input == "" then
            self:Notify(sourceName, "Впиши название предмета")
            return
        end
        if not price and not defaults.NoPrice then
            self:Notify(sourceName, "Впиши цену числом")
            return
        end
        local t = getType()
        local maxSerial = nil
        if getSerialOn() then
            maxSerial = getMaxSerial()
            if not maxSerial or maxSerial < 1 then
                self:Notify(sourceName, "Серийник включён — впиши макс. номер")
                return
            end
        end
        local entry = {
            Input = input,
            Type = t,
            Price = price,
            Finisher = (t == "Sword") and (getFinisherOn() and "yes" or "no") or nil,
            -- Accessory copies have their own RAP: Auto Sell never lists them; Auto Buy does not care.
            Accessory = (t == "Sword" and defaults.SkipAccessory) and "no" or nil,
            MinKills = (t == "Sword") and getMinKills() or nil,
            Serial = maxSerial and "yes" or nil,
            MaxSerial = maxSerial,
        }
        addEntry(entry)
        nameBox.Text = ""
        priceBox.Text = ""
    end
    addBtn.MouseButton1Click:Connect(add)
    priceBox.FocusLost:Connect(function(enter) if enter then add() end end)
    if defaults.NoPrice then
        nameBox.FocusLost:Connect(function(enter) if enter then add() end end)
    end

    refresh()
    return refresh
end

-- One line with the state of the whole tab: Auto Buy, budget, hop countdown, purchases, Auto Sell, errors.
function Hub:BuildAutoTradeStatusBar(page)
    local bar = Instance.new("Frame")
    bar.Name = "StatusBar"
    bar.Size = UDim2.new(1, 0, 0, 0)
    bar.AutomaticSize = Enum.AutomaticSize.Y
    bar.BackgroundColor3 = self.Theme.CardBg
    bar.LayoutOrder = -1
    bar.Parent = page
    self:Corner(bar, 10)
    self:Stroke(bar, self.Theme.Border, 1)
    local pad = Instance.new("UIPadding")
    pad.PaddingTop = UDim.new(0, 7)
    pad.PaddingBottom = UDim.new(0, 7)
    pad.PaddingLeft = UDim.new(0, 8)
    pad.PaddingRight = UDim.new(0, 8)
    pad.Parent = bar
    local layout = Instance.new("UIListLayout")
    layout.FillDirection = Enum.FillDirection.Horizontal
    layout.Wraps = true
    layout.Padding = UDim.new(0, 6)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.VerticalAlignment = Enum.VerticalAlignment.Center
    layout.Parent = bar

    local function chip(order, label)
        local c = Instance.new("Frame")
        c.Size = UDim2.new(0, 0, 0, 22)
        c.AutomaticSize = Enum.AutomaticSize.X
        c.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
        c.LayoutOrder = order
        c.Parent = bar
        self:Corner(c, 6)
        self:Stroke(c, Color3.fromRGB(34, 34, 46), 1)
        local cp = Instance.new("UIPadding")
        cp.PaddingLeft = UDim.new(0, 8)
        cp.PaddingRight = UDim.new(0, 8)
        cp.Parent = c
        local cl = Instance.new("UIListLayout")
        cl.FillDirection = Enum.FillDirection.Horizontal
        cl.VerticalAlignment = Enum.VerticalAlignment.Center
        cl.Padding = UDim.new(0, 6)
        cl.SortOrder = Enum.SortOrder.LayoutOrder
        cl.Parent = c
        local dot = Instance.new("Frame")
        dot.Size = UDim2.new(0, 6, 0, 6)
        dot.BorderSizePixel = 0
        dot.LayoutOrder = 1
        dot.Parent = c
        self:Corner(dot, 3)
        local t = Instance.new("TextLabel")
        t.Size = UDim2.new(0, 0, 1, 0)
        t.AutomaticSize = Enum.AutomaticSize.X
        t.BackgroundTransparency = 1
        t.Font = Enum.Font.GothamMedium
        t.RichText = true
        t.TextSize = 10
        t.TextColor3 = self.Theme.TextDim
        t.LayoutOrder = 2
        t.Parent = c
        return function(value, color, labelOverride)
            dot.BackgroundColor3 = color
            t.Text = string.format("%s <font color=\"#%s\"><b>%s</b></font>", labelOverride or label, color:ToHex(), value)
        end
    end

    local GREEN = Color3.fromRGB(80, 220, 120)
    local GREY = Color3.fromRGB(120, 124, 140)
    local YELLOW = Color3.fromRGB(255, 210, 74)
    local RED = Color3.fromRGB(255, 85, 95)
    local setBuy = chip(1, "Auto Buy")
    local setBudget = chip(2, "Budget")
    local setHop = chip(3, "Hop in")
    local setBought = chip(4, "Bought")
    local setSell = chip(5, "Auto Sell")
    local setErr = chip(6, "Errors")

    local function fmtLeft(sec)
        sec = math.max(0, math.floor(sec))
        if sec >= 3600 then
            return string.format("%d:%02d:%02d", sec // 3600, (sec % 3600) // 60, sec % 60)
        end
        return string.format("%d:%02d", sec // 60, sec % 60)
    end

    local tabBadge
    local function updateBadge(n)
        if not tabBadge then
            local btn = self.State.Gui and self.State.Gui:FindFirstChild("TabBtn_Auto Trade", true)
            if not btn then return end
            tabBadge = Instance.new("TextButton")
            tabBadge.Name = "ErrorBadge"
            tabBadge.AutoButtonColor = false
            tabBadge.AnchorPoint = Vector2.new(1, 0.5)
            tabBadge.Position = UDim2.new(1, -8, 0.5, 0)
            tabBadge.Size = UDim2.new(0, 0, 0, 16)
            tabBadge.AutomaticSize = Enum.AutomaticSize.X
            tabBadge.BackgroundColor3 = RED
            tabBadge.Font = Enum.Font.GothamBold
            tabBadge.TextColor3 = Color3.fromRGB(255, 255, 255)
            tabBadge.TextSize = 10
            tabBadge.ZIndex = 10
            tabBadge.Parent = btn
            self:Corner(tabBadge, 8)
            local bp = Instance.new("UIPadding")
            bp.PaddingLeft = UDim.new(0, 5)
            bp.PaddingRight = UDim.new(0, 5)
            bp.Parent = tabBadge
            local sz = Instance.new("UISizeConstraint")
            sz.MinSize = Vector2.new(16, 16)
            sz.Parent = tabBadge
            self:Tooltip(tabBadge, "Новые ошибки. Открой вкладку, чтобы посмотреть, или кликни сюда, чтобы очистить журнал.")
            tabBadge.MouseButton1Click:Connect(function()
                self:ClearAutoErrors()
            end)
        end
        tabBadge.Visible = n > 0
        tabBadge.Text = n > 99 and "99+" or tostring(n)
    end

    local function update()
        local cfg = self.Config
        local st = self.State
        setBuy(cfg.AutoBuy and "ON" or "OFF", cfg.AutoBuy and GREEN or GREY)
        if cfg.BuyBudgetOn then
            local b = tonumber(cfg.BuyBudget) or 0
            setBudget(FormatNumber(b), b > 0 and YELLOW or RED)
        else
            setBudget("No limit", GREY)
        end
        if st.HopPending then
            setHop("now", YELLOW, "Hop")
        elseif cfg.AutoHopTimer and st.HopDeadline then
            setHop(fmtLeft(st.HopDeadline - os.clock()), YELLOW)
        else
            setHop("OFF", GREY, "Hop")
        end
        setBought(tostring(st.AutoBuyCount or 0), (st.AutoBuyCount or 0) > 0 and GREEN or GREY)
        setSell(cfg.AutoSell and "ON" or "OFF", cfg.AutoSell and GREEN or GREY)
        local n = #(st.AutoErrors or {})
        setErr(tostring(n), n > 0 and RED or GREY)
        -- errors are "seen" while the Auto Trade tab is open in the menu
        if cfg.ActiveTab == "Auto Trade" and st.IsOpen and st.MainFrame and st.MainFrame.Visible then
            st.AutoErrorViewed = st.AutoErrorTotal or 0
        end
        local unseen = math.max(0, (st.AutoErrorTotal or 0) - (st.AutoErrorViewed or 0))
        updateBadge(math.min(unseen, n))
    end
    update()
    task.spawn(function()
        while not self.State.Unloaded and bar.Parent do
            task.wait(0.5)
            local ok, err = pcall(update)
            if not ok then warn("[Dynamic Hub] status bar: " .. tostring(err)) task.wait(5) end
        end
    end)
end

function Hub:BuildAutoTradeTab(page)
    self:BuildAutoTradeStatusBar(page)
    local left, right = self:CreateDualColumnPage(page)

    -- AUTO BUY
    local secBuy = self:CreateSection(left, "Auto Buy", Icons.AutoBuy, IconColors.AutoBuy)
    self:Tooltip(self:CreateToggle(secBuy, "Auto Buy", self.Config.AutoBuy, function(val)
        self.Config.AutoBuy = val
        self.State.BuyAttempted = {}
        if val then
            task.spawn(function() self:AutoBuyScan() end)
        end
        self:Notify("Auto Buy", val and "Включен" or "Выключен")
    end, "AutoBuy"), "Покупает предметы из списка во всех лавках сервера дистанционно, по цене не выше указанной.")
    self:CreateTradeListEditor(secBuy, "AutoBuyList", "Auto Buy", "Максимальная цена", "≤",
        { PriceTip = "Купит за эту цену и дешевле." })

    local buyStats = Instance.new("TextLabel")
    buyStats.Size = UDim2.new(1, 0, 0, 16)
    buyStats.BackgroundTransparency = 1
    buyStats.Font = Enum.Font.GothamMedium
    buyStats.TextColor3 = self.Theme.TextDim
    buyStats.TextSize = 10
    buyStats.TextXAlignment = Enum.TextXAlignment.Left
    buyStats.Parent = secBuy
    self.State.RefreshAutoBuyStats = function()
        buyStats.Text = string.format("Куплено за сессию: %d | Потрачено: %s", self.State.AutoBuyCount, FormatNumber(self.State.AutoBuySpent))
    end
    self.State.RefreshAutoBuyStats = self:MakeDeferredRefresher(self.State.RefreshAutoBuyStats)

    -- Spend limit: remaining budget is edited here and Auto Buy subtracts each purchase from it.
    self:Tooltip(self:CreateToggle(secBuy, "Spend Limit", self.Config.BuyBudgetOn, function(val)
        self.Config.BuyBudgetOn = val
        self.State.BuyAttempted = {}
    end, "BuyBudgetOn"), "Выключено: Auto Buy тратит весь баланс токенов. Включено: не больше суммы ниже, после каждой покупки она уменьшается.")
    local _, budgetBox = self:CreateTextInputRow(secBuy, "Сколько токенов можно потратить", tostring(self.Config.BuyBudget or 0))
    budgetBox.FocusLost:Connect(function()
        local v = tonumber((budgetBox.Text:gsub("[%s,]", "")))
        if v and v >= 0 then
            self.Config.BuyBudget = math.floor(v)
            self.State.BuyAttempted = {}
        end
        budgetBox.Text = tostring(self.Config.BuyBudget or 0)
    end)
    self.State.ConfigControls.BuyBudget = function(v)
        if not budgetBox:IsFocused() then budgetBox.Text = tostring(v or 0) end
    end

    -- SALES / PURCHASES TRACKER
    local secTrack = self:CreateSection(left, "Session Trades", Icons.Tracker, IconColors.Tracker)
    local totals = Instance.new("TextLabel")
    totals.Size = UDim2.new(1, 0, 0, 0)
    totals.AutomaticSize = Enum.AutomaticSize.Y
    totals.BackgroundTransparency = 1
    totals.Font = Enum.Font.GothamMedium
    totals.RichText = true
    totals.TextWrapped = true
    totals.TextColor3 = self.Theme.TextPrimary
    totals.TextSize = 10
    totals.TextXAlignment = Enum.TextXAlignment.Left
    totals.Parent = secTrack

    local logList = Instance.new("ScrollingFrame")
    logList.Size = UDim2.new(1, 0, 0, 120)
    logList.BackgroundColor3 = Color3.fromRGB(14, 14, 18)
    logList.BorderSizePixel = 0
    logList.ScrollBarThickness = 3
    logList.ScrollBarImageColor3 = self.Theme.Border
    logList.CanvasSize = UDim2.new(0, 0, 0, 0)
    logList.AutomaticCanvasSize = Enum.AutomaticSize.Y
    logList.Parent = secTrack
    self:Corner(logList, 6)
    self:Stroke(logList, Color3.fromRGB(28, 28, 36), 1)
    local logLayout = Instance.new("UIListLayout")
    logLayout.Padding = UDim.new(0, 2)
    logLayout.SortOrder = Enum.SortOrder.LayoutOrder
    logLayout.Parent = logList
    local logPad = Instance.new("UIPadding")
    logPad.PaddingTop = UDim.new(0, 4)
    logPad.PaddingLeft = UDim.new(0, 6)
    logPad.PaddingRight = UDim.new(0, 6)
    logPad.Parent = logList

    self.State.RefreshTradeTracker = function()
        local st = self.State
        local profit = (st.SessionSoldNet or 0) - (st.SessionBoughtSpent or 0)
        totals.Text = string.format(
            "Продано: <b>%d</b> на %s, чистыми ≈<font color=\"#50DC78\">%s</font>\nКуплено: <b>%d</b> на <font color=\"#FFD24A\">%s</font>\nИтог: <b><font color=\"%s\">%s%s</font></b>",
            st.SessionSoldCount or 0, FormatNumber(st.SessionSoldGross or 0), FormatNumber(st.SessionSoldNet or 0),
            st.SessionBoughtCount or 0, FormatNumber(st.SessionBoughtSpent or 0),
            profit >= 0 and "#50DC78" or "#FF6070", profit >= 0 and "+" or "-", FormatNumber(math.abs(profit)))
        for _, ch in ipairs(logList:GetChildren()) do
            if ch:IsA("GuiObject") then ch:Destroy() end
        end
        if #(st.TradeLog or {}) == 0 then
            local empty = Instance.new("TextLabel")
            empty.Size = UDim2.new(1, 0, 0, 30)
            empty.BackgroundTransparency = 1
            empty.Font = Enum.Font.GothamMedium
            empty.Text = "Пока нет сделок."
            empty.TextColor3 = self.Theme.TextMuted
            empty.TextSize = 10
            empty.Parent = logList
            return
        end
        for i, ev in ipairs(st.TradeLog) do
            local row = Instance.new("TextLabel")
            row.Size = UDim2.new(1, 0, 0, 0)
            row.AutomaticSize = Enum.AutomaticSize.Y
            row.LayoutOrder = i
            row.BackgroundTransparency = 1
            row.Font = Enum.Font.GothamMedium
            row.RichText = true
            row.TextWrapped = true
            row.TextSize = 10
            row.TextColor3 = Color3.fromRGB(225, 225, 238)
            row.TextXAlignment = Enum.TextXAlignment.Left
            local name = tostring(self:ResolveItemDisplayName(ev.Name, ev.Type)):gsub("[<>&]", "")
            local variant = self:DescribeVariant(ev.Type, ev.Item)
            local who = tostring(ev.Counterparty or "?"):gsub("[<>&]", "")
            row.Text = string.format("<font color=\"#7A7A90\">%s</font> %s <b>%s</b>%s %s %s",
                os.date("%H:%M", ev.Time or os.time()),
                ev.Kind == "sale" and "<font color=\"#50DC78\">продано</font>" or (ev.Auto and "<font color=\"#FFD24A\">Auto Buy</font>" or "<font color=\"#FFD24A\">куплено</font>"),
                name, variant ~= "" and (", " .. variant) or "",
                FormatNumber(ev.Price), ev.Kind == "sale" and ("→ " .. who) or ("у " .. who))
            row.Parent = logList
        end
    end
    self.State.RefreshTradeTracker = self:MakeDeferredRefresher(self.State.RefreshTradeTracker)

    -- ERROR LOG
    local secErr = self:CreateSection(left, "Error Log", Icons.Errors, IconColors.Errors)
    local errList = Instance.new("ScrollingFrame")
    errList.Size = UDim2.new(1, 0, 0, 120)
    errList.BackgroundColor3 = Color3.fromRGB(14, 14, 18)
    errList.BorderSizePixel = 0
    errList.ScrollBarThickness = 3
    errList.ScrollBarImageColor3 = self.Theme.Border
    errList.CanvasSize = UDim2.new(0, 0, 0, 0)
    errList.AutomaticCanvasSize = Enum.AutomaticSize.Y
    errList.Parent = secErr
    self:Corner(errList, 6)
    self:Stroke(errList, Color3.fromRGB(28, 28, 36), 1)

    local errLayout = Instance.new("UIListLayout")
    errLayout.Padding = UDim.new(0, 3)
    errLayout.SortOrder = Enum.SortOrder.LayoutOrder
    errLayout.Parent = errList

    local errPad = Instance.new("UIPadding")
    errPad.PaddingTop = UDim.new(0, 4)
    errPad.PaddingBottom = UDim.new(0, 4)
    errPad.PaddingLeft = UDim.new(0, 6)
    errPad.PaddingRight = UDim.new(0, 6)
    errPad.Parent = errList

    self.State.RefreshAutoErrorsUI = function()
        for _, ch in ipairs(errList:GetChildren()) do
            if ch:IsA("GuiObject") then ch:Destroy() end
        end
        if #self.State.AutoErrors == 0 then
            local empty = Instance.new("TextLabel")
            empty.Size = UDim2.new(1, 0, 0, 30)
            empty.BackgroundTransparency = 1
            empty.Font = Enum.Font.GothamMedium
            empty.Text = "Ошибок нет."
            empty.TextColor3 = self.Theme.TextMuted
            empty.TextSize = 10
            empty.Parent = errList
            return
        end
        for i, rec in ipairs(self.State.AutoErrors) do
            local lbl = Instance.new("TextLabel")
            lbl.Size = UDim2.new(1, 0, 0, 0)
            lbl.AutomaticSize = Enum.AutomaticSize.Y
            lbl.LayoutOrder = i
            lbl.BackgroundTransparency = 1
            lbl.Font = Enum.Font.GothamMedium
            lbl.RichText = true
            lbl.TextWrapped = true
            lbl.Text = string.format("<font color=\"#7A7A90\">%s</font> <font color=\"#FF8090\"><b>%s:</b></font> %s",
                rec.Time, (rec.Source:gsub("[<>&]", "")), (rec.Text:gsub("[<>&]", "")))
            lbl.TextColor3 = Color3.fromRGB(220, 220, 235)
            lbl.TextSize = 10
            lbl.TextXAlignment = Enum.TextXAlignment.Left
            lbl.Parent = errList
        end
    end
    self.State.RefreshAutoErrorsUI = self:MakeDeferredRefresher(self.State.RefreshAutoErrorsUI)

    self:Tooltip(self:CreateButton(secErr, "Clear Log", function()
        self:ClearAutoErrors()
    end, self.Theme.DangerRed, self.Theme.DangerDark), "Очищает журнал и убирает красный счётчик с вкладки.")

    -- AUTO SELL
    local secSell = self:CreateSection(right, "Auto Sell", Icons.AutoSell, IconColors.AutoSell)
    self:Tooltip(self:CreateToggle(secSell, "Auto Sell", self.Config.AutoSell, function(val)
        self.Config.AutoSell = val
        if val then
            for _, e in ipairs(self.Config.AutoSellList) do
                e.FailCount, e.Blocked = 0, nil
            end
            local refresh = self.State.TradeListRefresh.AutoSellList
            if refresh then refresh() end
            task.spawn(function() self:AutoSellPass() end)
        end
        self:Notify("Auto Sell", val and "Включен" or "Выключен")
    end, "AutoSell"), "Выставляет предметы из списка из инвентаря по указанной цене. Копии с аксессуаром не выставляет.")
    -- Accessory copies have their own RAP, so Auto Sell never lists them automatically.
    self:CreateTradeListEditor(secSell, "AutoSellList", "Auto Sell", "Цена продажи за 1 шт.", "→",
        { SkipAccessory = true, PriceTip = "Цена за одну штуку, по ней предмет выставится в лавку." })

    -- TIMED SERVER HOP
    local secHop = self:CreateSection(right, "Hop Timer", Icons.HopTimer, IconColors.HopTimer)
    self:Tooltip(self:CreateToggle(secHop, "Timed Hop", self.Config.AutoHopTimer, function(val)
        self.Config.AutoHopTimer = val
        self:ResetHopTimer()
    end, "AutoHopTimer"), "Меняет сервер через заданное время. Если Auto Sell ещё выставляет предметы, хоп ждёт, пока он закончит.")

    local hopRow = Instance.new("Frame")
    hopRow.Size = UDim2.new(1, 0, 0, 28)
    hopRow.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
    hopRow.Parent = secHop
    self:Corner(hopRow, 6)
    self:Stroke(hopRow, Color3.fromRGB(34, 34, 44), 1)

    local hopBox = Instance.new("TextBox")
    hopBox.Size = UDim2.new(1, -70, 1, 0)
    hopBox.Position = UDim2.new(0, 8, 0, 0)
    hopBox.BackgroundTransparency = 1
    hopBox.Font = Enum.Font.GothamMedium
    hopBox.PlaceholderText = "Интервал"
    hopBox.PlaceholderColor3 = self.Theme.TextMuted
    hopBox.Text = tostring(self.Config.AutoHopValue or 10)
    hopBox.TextColor3 = self.Theme.TextPrimary
    hopBox.TextSize = 10
    hopBox.TextXAlignment = Enum.TextXAlignment.Left
    hopBox.ClearTextOnFocus = false
    hopBox.Parent = hopRow

    local unitBtn = Instance.new("TextButton")
    unitBtn.Size = UDim2.new(0, 56, 0, 22)
    unitBtn.Position = UDim2.new(1, -59, 0.5, -11)
    unitBtn.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
    unitBtn.Font = Enum.Font.GothamBold
    unitBtn.TextColor3 = self.Theme.AccentGlow
    unitBtn.TextSize = 10
    unitBtn.Parent = hopRow
    self:Corner(unitBtn, 4)
    self:Stroke(unitBtn, Color3.fromRGB(44, 44, 58), 1)

    local function paintUnit()
        if not HopUnitSeconds[self.Config.AutoHopUnit] then self.Config.AutoHopUnit = "min" end
        unitBtn.Text = HopUnitRu[self.Config.AutoHopUnit]
    end
    paintUnit()
    unitBtn.MouseButton1Click:Connect(function()
        local order = { "sec", "min", "hour" }
        local i = table.find(order, self.Config.AutoHopUnit) or 2
        self.Config.AutoHopUnit = order[i % #order + 1]
        paintUnit()
        self:ResetHopTimer()
    end)
    hopBox.FocusLost:Connect(function()
        local v = tonumber((hopBox.Text:gsub("%s", ""):gsub(",", ".")))
        if v and v > 0 then
            self.Config.AutoHopValue = v
            if self:GetHopIntervalSeconds() == HOP_MIN_SECONDS and v * (HopUnitSeconds[self.Config.AutoHopUnit] or 60) < HOP_MIN_SECONDS then
                self:Notify("Server Hop", "Минимум " .. HOP_MIN_SECONDS .. " сек")
            end
        end
        hopBox.Text = tostring(self.Config.AutoHopValue)
        self:ResetHopTimer()
    end)
    self.State.ConfigControls.AutoHopValue = function(v) hopBox.Text = tostring(v) end
    self.State.ConfigControls.AutoHopUnit = function() paintUnit() end

    local hopStatus = Instance.new("TextLabel")
    hopStatus.Size = UDim2.new(1, 0, 0, 16)
    hopStatus.BackgroundTransparency = 1
    hopStatus.Font = Enum.Font.GothamMedium
    hopStatus.TextColor3 = self.Theme.TextDim
    hopStatus.TextSize = 10
    hopStatus.TextXAlignment = Enum.TextXAlignment.Left
    hopStatus.Text = "Выключен"
    hopStatus.Parent = secHop


    task.spawn(function()
        while not self.State.Unloaded and hopStatus.Parent do
            hopStatus.Text = self.State.HopStatusText ~= "" and self.State.HopStatusText or "Выключен"
            task.wait(0.5)
        end
    end)

    -- TRADE PIN
    local secPin = self:CreateSection(right, "Trade PIN", Icons.Pin, IconColors.Pin)
    self:Tooltip(self:CreateToggle(secPin, "Auto PIN", self.Config.AutoPIN, function(val)
        self.Config.AutoPIN = val
        self.State.PinSubmitAt = nil
        if val and not tostring(self.Config.TradePIN or ""):match("^%d%d%d%d$") then
            self:Notify("Trade PIN", "Впиши 4 цифры в поле ниже")
        end
    end, "AutoPIN"), "PIN хранится в конфиге открытым текстом. Если он окажется неверным, авто-ввод выключится сам, чтобы не тратить попытки.")

    local _, pinBox = self:CreateTextInputRow(secPin, "PIN из 4 цифр", "")
    local editing = false
    local function showMasked()
        local pin = tostring(self.Config.TradePIN or "")
        pinBox.Text = (#pin > 0) and string.rep("•", #pin) or ""
    end
    pinBox.Focused:Connect(function()
        editing = true
        pinBox.Text = tostring(self.Config.TradePIN or "")
    end)
    pinBox:GetPropertyChangedSignal("Text"):Connect(function()
        if not editing then return end
        local clean = pinBox.Text:gsub("%D", ""):sub(1, 4)
        if clean ~= pinBox.Text then
            pinBox.Text = clean
        end
    end)
    pinBox.FocusLost:Connect(function()
        editing = false
        local clean = pinBox.Text:gsub("%D", ""):sub(1, 4)
        if clean ~= "" and #clean ~= 4 then
            self:Notify("Trade PIN", "Нужно ровно 4 цифры")
        else
            self.Config.TradePIN = clean
            self.State.PinSubmitAt = nil
        end
        showMasked()
    end)
    self.State.ConfigControls.TradePIN = function() if not editing then showMasked() end end
    showMasked()

end


function Hub:BuildSettingsTab(container)
    local leftCol, rightCol = self:CreateDualColumnPage(container)

    local cfgSec = Instance.new("Frame")
    cfgSec.Name = "Card_Configs"
    cfgSec.Size = UDim2.new(1, 0, 0, 0)
    cfgSec.AutomaticSize = Enum.AutomaticSize.Y
    cfgSec.BackgroundColor3 = self.Theme.CardBg
    cfgSec.BorderSizePixel = 0
    cfgSec.Parent = leftCol
    self:Corner(cfgSec, 12)
    self:Stroke(cfgSec, self.Theme.Border, 1)
    local secPad = Instance.new("UIPadding")
    secPad.PaddingTop = UDim.new(0, 10)
    secPad.PaddingBottom = UDim.new(0, 10)
    secPad.PaddingLeft = UDim.new(0, 12)
    secPad.PaddingRight = UDim.new(0, 12)
    secPad.Parent = cfgSec
    local secLayout = Instance.new("UIListLayout")
    secLayout.Padding = UDim.new(0, 8)
    secLayout.SortOrder = Enum.SortOrder.LayoutOrder
    secLayout.Parent = cfgSec
    do
        local hdr = Instance.new("Frame")
        hdr.Name = "CardHeader"
        hdr.Size = UDim2.new(1, 0, 0, 20)
        hdr.BackgroundTransparency = 1
        hdr.LayoutOrder = -1
        hdr.Parent = cfgSec
        local ic = Instance.new("ImageLabel")
        ic.Name = "CardIcon"
        ic.Size = UDim2.new(0, 14, 0, 14)
        ic.Position = UDim2.new(0, 0, 0.5, -7)
        ic.BackgroundTransparency = 1
        ic.Image = Icons.Configs
        ic.ImageColor3 = IconColors.Configs
        ic.Parent = hdr
        local t = Instance.new("TextLabel")
        t.Name = "CardTitle"
        t.Position = UDim2.new(0, 20, 0, 0)
        t.Size = UDim2.new(1, -20, 1, 0)
        t.BackgroundTransparency = 1
        t.Font = Enum.Font.GothamBold
        t.Text = "Configs"
        t.TextColor3 = self.Theme.TextPrimary
        t.TextSize = 12
        t.TextXAlignment = Enum.TextXAlignment.Left
        t.Parent = hdr
    end

    local inputRow = Instance.new("Frame")
    inputRow.Size = UDim2.new(1, 0, 0, 30)
    inputRow.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
    inputRow.Parent = cfgSec
    self:Corner(inputRow, 6)
    self:Stroke(inputRow, Color3.fromRGB(34, 34, 44), 1)
    local nameBox = Instance.new("TextBox")
    nameBox.Size = UDim2.new(1, -16, 1, 0)
    nameBox.Position = UDim2.new(0, 10, 0, 0)
    nameBox.BackgroundTransparency = 1
    nameBox.Font = Enum.Font.GothamMedium
    nameBox.PlaceholderText = "Название конфига"
    nameBox.PlaceholderColor3 = self.Theme.TextMuted
    nameBox.Text = ""
    nameBox.TextColor3 = self.Theme.TextPrimary
    nameBox.TextSize = 11
    nameBox.TextXAlignment = Enum.TextXAlignment.Left
    nameBox.ClearTextOnFocus = false
    nameBox.Parent = inputRow

    local listContainer = Instance.new("Frame")
    listContainer.Size = UDim2.new(1, 0, 0, 146)
    listContainer.BackgroundColor3 = Color3.fromRGB(16, 16, 21)
    listContainer.Parent = cfgSec
    self:Corner(listContainer, 6)
    self:Stroke(listContainer, Color3.fromRGB(28, 28, 38), 1)
    local listScroll = Instance.new("ScrollingFrame")
    listScroll.Size = UDim2.new(1, -6, 1, -6)
    listScroll.Position = UDim2.new(0, 3, 0, 3)
    listScroll.BackgroundTransparency = 1
    listScroll.BorderSizePixel = 0
    listScroll.ScrollBarThickness = 3
    listScroll.ScrollBarImageColor3 = Color3.fromRGB(60, 60, 75)
    listScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    listScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
    listScroll.Parent = listContainer
    local listLayout = Instance.new("UIListLayout")
    listLayout.Padding = UDim.new(0, 3)
    listLayout.SortOrder = Enum.SortOrder.LayoutOrder
    listLayout.Parent = listScroll
    local listPad = Instance.new("UIPadding")
    listPad.PaddingTop = UDim.new(0, 2)
    listPad.PaddingBottom = UDim.new(0, 2)
    listPad.PaddingLeft = UDim.new(0, 2)
    listPad.PaddingRight = UDim.new(0, 4)
    listPad.Parent = listScroll

    local iconsRow = Instance.new("Frame")
    iconsRow.Size = UDim2.new(1, 0, 0, 32)
    iconsRow.BackgroundTransparency = 1
    iconsRow.ClipsDescendants = false
    iconsRow.Parent = cfgSec
    local iconLayout = Instance.new("UIListLayout")
    iconLayout.FillDirection = Enum.FillDirection.Horizontal
    iconLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    iconLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    iconLayout.Padding = UDim.new(0, 8)
    iconLayout.SortOrder = Enum.SortOrder.LayoutOrder
    iconLayout.Parent = iconsRow

    local function createIconButton(order, iconAsset, defaultTooltip)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0.25, -6, 1, 0)
        btn.BackgroundColor3 = Color3.fromRGB(20, 20, 26)
        btn.Text = ""
        btn.AutoButtonColor = false
        btn.LayoutOrder = order
        btn.ClipsDescendants = false
        btn.Parent = iconsRow
        self:Corner(btn, 6)
        local stroke = self:Stroke(btn, Color3.fromRGB(34, 34, 44), 1)
        local img = Instance.new("ImageLabel")
        img.Size = UDim2.new(0, 16, 0, 16)
        img.Position = UDim2.new(0.5, -8, 0.5, -8)
        img.BackgroundTransparency = 1
        img.Image = iconAsset
        img.ImageColor3 = Color3.fromRGB(215, 215, 225)
        img.Parent = btn
        local tip = Instance.new("Frame")
        tip.Size = UDim2.new(0, 0, 0, 20)
        tip.AutomaticSize = Enum.AutomaticSize.X
        tip.AnchorPoint = Vector2.new(0.5, 1)
        tip.Position = UDim2.new(0.5, 0, 0, -6)
        tip.BackgroundColor3 = Color3.fromRGB(12, 12, 16)
        tip.BorderSizePixel = 0
        tip.ZIndex = 50
        tip.Visible = false
        tip.Parent = btn
        self:Corner(tip, 4)
        self:Stroke(tip, Color3.fromRGB(48, 48, 62), 1)
        local tipPad = Instance.new("UIPadding")
        tipPad.PaddingLeft = UDim.new(0, 6)
        tipPad.PaddingRight = UDim.new(0, 6)
        tipPad.PaddingTop = UDim.new(0, 2)
        tipPad.PaddingBottom = UDim.new(0, 2)
        tipPad.Parent = tip
        local tipLbl = Instance.new("TextLabel")
        tipLbl.Size = UDim2.new(1, 0, 1, 0)
        tipLbl.AutomaticSize = Enum.AutomaticSize.X
        tipLbl.BackgroundTransparency = 1
        tipLbl.Font = Enum.Font.GothamMedium
        tipLbl.Text = defaultTooltip
        tipLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
        tipLbl.TextSize = 10
        tipLbl.ZIndex = 51
        tipLbl.Parent = tip
        btn.MouseEnter:Connect(function()
            tip.Visible = true
            self:Tween(btn, { BackgroundColor3 = Color3.fromRGB(28, 28, 36) }, 0.15)
            self:Tween(stroke, { Color = Color3.fromRGB(55, 55, 70) }, 0.15)
            self:Tween(img, { ImageColor3 = Color3.fromRGB(255, 255, 255) }, 0.15)
        end)
        btn.MouseLeave:Connect(function()
            tip.Visible = false
            self:Tween(btn, { BackgroundColor3 = Color3.fromRGB(20, 20, 26) }, 0.15)
            self:Tween(stroke, { Color = Color3.fromRGB(34, 34, 44) }, 0.15)
            self:Tween(img, { ImageColor3 = Color3.fromRGB(215, 215, 225) }, 0.15)
        end)
        return btn, img, stroke, tip, tipLbl
    end

    local saveBtn, saveImg, saveStroke, saveTip, saveTipLbl = createIconButton(1, Icons.Save, "Save")
    local loadBtn, loadImg, loadStroke, loadTip, loadTipLbl = createIconButton(2, Icons.Load, "Load")
    local autoBtn, autoImg, autoStroke, autoTip, autoTipLbl = createIconButton(3, Icons.Autoload, "Autoload")
    local delBtn, delImg, delStroke, delTip, delTipLbl   = createIconButton(4, Icons.Delete, "Delete")

    local function updateAutoloadBtnVisual()
        local curName = nameBox.Text
        local autoName, isAuto = self:GetAutoload()
        if isAuto and autoName and autoName ~= "" and autoName == curName then
            autoTipLbl.Text = "Remove Autoload"
            autoImg.ImageColor3 = Color3.fromRGB(255, 255, 255)
            autoBtn.BackgroundColor3 = Color3.fromRGB(34, 34, 46)
            autoStroke.Color = Color3.fromRGB(80, 80, 100)
        else
            autoTipLbl.Text = "Autoload"
            autoImg.ImageColor3 = Color3.fromRGB(215, 215, 225)
            autoBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 26)
            autoStroke.Color = Color3.fromRGB(34, 34, 44)
        end
    end

    local function refreshConfigList()
        for _, child in ipairs(listScroll:GetChildren()) do
            if child:IsA("TextButton") or child:IsA("TextLabel") then
                child:Destroy()
            end
        end
        local rawConfigs = self:GetConfigsList()
        local configs = {}
        for _, c in ipairs(rawConfigs) do
            if c:lower() ~= "default" then
                table.insert(configs, c)
            end
        end
        local curName = nameBox.Text
        local autoName, isAuto = self:GetAutoload()
        if #configs == 0 then
            local emptyLbl = Instance.new("TextLabel")
            emptyLbl.Size = UDim2.new(1, 0, 0, 24)
            emptyLbl.BackgroundTransparency = 1
            emptyLbl.Font = Enum.Font.GothamMedium
            emptyLbl.Text = "Конфигов нет"
            emptyLbl.TextColor3 = Color3.fromRGB(100, 100, 115)
            emptyLbl.TextSize = 11
            emptyLbl.Parent = listScroll
            return
        end
        for _, cfgName in ipairs(configs) do
            local isSelected = (cfgName == curName)
            local isItemAuto = (isAuto and autoName == cfgName)
            local itemBtn = Instance.new("TextButton")
            itemBtn.Size = UDim2.new(1, 0, 0, 24)
            itemBtn.BackgroundColor3 = isSelected and Color3.fromRGB(28, 30, 40) or Color3.fromRGB(18, 18, 24)
            itemBtn.Text = ""
            itemBtn.AutoButtonColor = false
            itemBtn.Parent = listScroll
            self:Corner(itemBtn, 4)
            self:Stroke(itemBtn, isSelected and Color3.fromRGB(55, 60, 80) or Color3.fromRGB(28, 28, 36), 1)
            local ind = Instance.new("Frame")
            ind.Size = UDim2.new(0, 3, 0.65, 0)
            ind.Position = UDim2.new(0, 3, 0.5, 0)
            ind.AnchorPoint = Vector2.new(0, 0.5)
            ind.BackgroundColor3 = isSelected and Color3.fromRGB(240, 240, 255) or Color3.fromRGB(42, 42, 54)
            ind.BorderSizePixel = 0
            ind.Parent = itemBtn
            self:Corner(ind, 2)
            local titleLbl = Instance.new("TextLabel")
            titleLbl.Size = UDim2.new(1, -65, 1, 0)
            titleLbl.Position = UDim2.new(0, 12, 0, 0)
            titleLbl.BackgroundTransparency = 1
            titleLbl.Font = isSelected and Enum.Font.GothamBold or Enum.Font.GothamMedium
            titleLbl.Text = cfgName
            titleLbl.TextColor3 = isSelected and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(160, 160, 175)
            titleLbl.TextSize = 11
            titleLbl.TextXAlignment = Enum.TextXAlignment.Left
            titleLbl.Parent = itemBtn
            if isItemAuto then
                local autoBadge = Instance.new("Frame")
                autoBadge.Size = UDim2.new(0, 48, 0, 16)
                autoBadge.Position = UDim2.new(1, -52, 0.5, -8)
                autoBadge.BackgroundColor3 = Color3.fromRGB(26, 26, 34)
                autoBadge.BorderSizePixel = 0
                autoBadge.Parent = itemBtn
                self:Corner(autoBadge, 3)
                self:Stroke(autoBadge, Color3.fromRGB(45, 45, 60), 1)
                local badgeText = Instance.new("TextLabel")
                badgeText.Size = UDim2.new(1, 0, 1, 0)
                badgeText.BackgroundTransparency = 1
                badgeText.Font = Enum.Font.GothamBold
                badgeText.Text = "AUTO"
                badgeText.TextColor3 = Color3.fromRGB(200, 200, 215)
                badgeText.TextSize = 10
                badgeText.Parent = autoBadge
            end
            itemBtn.MouseEnter:Connect(function()
                if not (nameBox.Text == cfgName) then
                    self:Tween(itemBtn, { BackgroundColor3 = Color3.fromRGB(24, 24, 32) }, 0.15)
                end
            end)
            itemBtn.MouseLeave:Connect(function()
                if not (nameBox.Text == cfgName) then
                    self:Tween(itemBtn, { BackgroundColor3 = Color3.fromRGB(18, 18, 24) }, 0.15)
                end
            end)
            itemBtn.MouseButton1Click:Connect(function()
                nameBox.Text = cfgName
                updateAutoloadBtnVisual()
                refreshConfigList()
            end)
        end
    end

    saveBtn.MouseButton1Click:Connect(function()
        local name = nameBox.Text:gsub("^%s+", ""):gsub("%s+$", "")
        if name == "" then return end
        local ok = self:SaveConfig(name)
        if ok then
            self.State.CurrentConfigName = name
            if self.State.CurrentConfigLabel then self.State.CurrentConfigLabel.Text = name end
            refreshConfigList()
            updateAutoloadBtnVisual()
        end
    end)
    loadBtn.MouseButton1Click:Connect(function()
        local name = nameBox.Text:gsub("^%s+", ""):gsub("%s+$", "")
        if name == "" then return end
        local ok = self:LoadConfig(name)
        if ok then
            self.State.CurrentConfigName = name
            if self.State.CurrentConfigLabel then self.State.CurrentConfigLabel.Text = name end
            refreshConfigList()
            updateAutoloadBtnVisual()
        end
    end)
    autoBtn.MouseButton1Click:Connect(function()
        local name = nameBox.Text:gsub("^%s+", ""):gsub("%s+$", "")
        if name == "" then return end
        local autoName, isAuto = self:GetAutoload()
        if isAuto and autoName == name then
            self:SetAutoload(name, false)
        else
            local path = self:GetConfigFilePath(name)
            local isf = isfile or (syn and syn.isfile)
            if not (isf and isf(path)) then
                self:SaveConfig(name)
            end
            self:SetAutoload(name, true)
        end
        refreshConfigList()
        updateAutoloadBtnVisual()
    end)
    delBtn.MouseButton1Click:Connect(function()
        local name = nameBox.Text:gsub("^%s+", ""):gsub("%s+$", "")
        if name == "" then return end
        local ok = self:DeleteConfig(name)
        if ok then
            nameBox.Text = ""
            refreshConfigList()
            updateAutoloadBtnVisual()
        end
    end)

    local shareRow = Instance.new("Frame")
    shareRow.Size = UDim2.new(1, 0, 0, 28)
    shareRow.BackgroundTransparency = 1
    shareRow.Parent = cfgSec

    local copyCfgBtn = Instance.new("TextButton")
    copyCfgBtn.Size = UDim2.new(1, 0, 1, 0)
    copyCfgBtn.BackgroundColor3 = Color3.fromRGB(24, 25, 34)
    copyCfgBtn.Font = Enum.Font.GothamBold
    copyCfgBtn.Text = "Copy Config"
    copyCfgBtn.TextColor3 = Color3.fromRGB(230, 232, 245)
    copyCfgBtn.TextSize = 11
    copyCfgBtn.AutoButtonColor = false
    copyCfgBtn.Parent = shareRow
    self:Corner(copyCfgBtn, 6)
    local copyStroke = self:Stroke(copyCfgBtn, Color3.fromRGB(40, 42, 56), 1)
    copyCfgBtn.MouseEnter:Connect(function()
        self:Tween(copyCfgBtn, { BackgroundColor3 = Color3.fromRGB(32, 34, 46) }, 0.14)
        self:Tween(copyStroke, { Color = Color3.fromRGB(65, 68, 90) }, 0.14)
    end)
    copyCfgBtn.MouseLeave:Connect(function()
        self:Tween(copyCfgBtn, { BackgroundColor3 = Color3.fromRGB(24, 25, 34) }, 0.14)
        self:Tween(copyStroke, { Color = Color3.fromRGB(40, 42, 56) }, 0.14)
    end)

    local importRow = Instance.new("Frame")
    importRow.Size = UDim2.new(1, 0, 0, 28)
    importRow.BackgroundTransparency = 1
    importRow.Parent = cfgSec

    local importBox = Instance.new("TextBox")
    importBox.Size = UDim2.new(1, -76, 1, 0)
    importBox.Position = UDim2.new(0, 0, 0, 0)
    importBox.BackgroundColor3 = Color3.fromRGB(16, 16, 22)
    importBox.Font = Enum.Font.GothamMedium
    importBox.PlaceholderText = "Вставь конфиг друга"
    importBox.PlaceholderColor3 = Color3.fromRGB(95, 95, 110)
    importBox.Text = ""
    importBox.TextColor3 = Color3.fromRGB(235, 235, 245)
    importBox.TextSize = 10
    importBox.TextXAlignment = Enum.TextXAlignment.Left
    importBox.ClearTextOnFocus = false
    importBox.ClipsDescendants = true
    importBox.Parent = importRow
    self:Corner(importBox, 6)
    self:Stroke(importBox, Color3.fromRGB(34, 34, 44), 1)
    local impPad = Instance.new("UIPadding")
    impPad.PaddingLeft = UDim.new(0, 8)
    impPad.PaddingRight = UDim.new(0, 8)
    impPad.Parent = importBox

    local importBtn = Instance.new("TextButton")
    importBtn.Size = UDim2.new(0, 70, 1, 0)
    importBtn.Position = UDim2.new(1, -70, 0, 0)
    importBtn.BackgroundColor3 = Color3.fromRGB(30, 32, 46)
    importBtn.Font = Enum.Font.GothamBold
    importBtn.Text = "Import"
    importBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    importBtn.TextSize = 11
    importBtn.AutoButtonColor = false
    importBtn.Parent = importRow
    self:Corner(importBtn, 6)
    self:Stroke(importBtn, Color3.fromRGB(52, 56, 78), 1)

    copyCfgBtn.MouseButton1Click:Connect(function()
        local name = nameBox.Text:gsub("^%s+", ""):gsub("%s+$", "")
        if name == "" then name = self.State.CurrentConfigName or "SharedConfig" end
        local code, usedName = self:ExportConfig(name)
        if code then
            local setClip = setclipboard or toclipboard or (syn and syn.write_clipboard)
            if typeof(setClip) == "function" then
                pcall(setClip, code)
                copyCfgBtn.Text = "Copied: " .. tostring(usedName)
            else
                importBox.Text = code
                copyCfgBtn.Text = "No Clipboard"
            end
            task.delay(1.8, function()
                if copyCfgBtn and copyCfgBtn.Parent then copyCfgBtn.Text = "Copy Config" end
            end)
        end
    end)

    importBtn.MouseButton1Click:Connect(function()
        local ok, res = self:ImportConfig(importBox.Text)
        if ok then
            importBox.Text = ""
            nameBox.Text = res
            self.State.CurrentConfigName = res
            if self.State.CurrentConfigLabel then self.State.CurrentConfigLabel.Text = res end
            refreshConfigList()
            updateAutoloadBtnVisual()
            importBtn.Text = "Added"
        else
            importBtn.Text = "Invalid"
        end
        task.delay(1.8, function()
            if importBtn and importBtn.Parent then importBtn.Text = "Import" end
        end)
    end)
    nameBox.FocusLost:Connect(function()
        updateAutoloadBtnVisual()
        refreshConfigList()
    end)
    nameBox:GetPropertyChangedSignal("Text"):Connect(function()
        updateAutoloadBtnVisual()
    end)
    refreshConfigList()
    updateAutoloadBtnVisual()

    local menuSec = self:CreateSection(rightCol, "Menu & Keybinds", Icons.Menu, IconColors.Menu)
    self:Tooltip(self:CreateToggle(menuSec, "Auto Config", self.Config.Toggles.AutoConfig, function(v)
        self.Config.Toggles.AutoConfig = v
        -- Written even when switching off, so the choice itself survives a restart.
        self:SaveConfig("Default", true)
        self:Notify("Auto Config", v and "Включено" or "Выключено")
    end, "AutoConfig", false), "Сохраняет каждое изменение в конфиг Default и загружает его при запуске.")
    self:CreateToggle(menuSec, "Watermark", self.Config.Toggles.Watermark, function(v)
        if self.State.Watermark then
            self:UpdateWatermarkValues()
            self.State.Watermark.Visible = v
        end
    end, "Watermark", false)
    self:Tooltip(self:CreateToggle(menuSec, "Keybinds HUD", self.Config.Toggles.KeybindsHUD, function(v)
        self:ToggleKeybindsHUD(v)
        self:SaveConfig("Default")
    end, "KeybindsHUD", false), "Плавающая панель со всеми функциями на клавишах. Клик по строке включает или выключает функцию.")
    self:CreateKeybind(menuSec, "Menu Key", self.Config.MenuKey, function(key)
        self.Config.MenuKey = key
        self:SaveConfig("Default")
    end, "MenuKey")

    local actSec = self:CreateSection(rightCol, "Script", Icons.Control, IconColors.Control)
    self:CreateToggle(actSec, "Close GUI on Start", self.Config.CloseGuiOnStart, function(val)
        self.Config.CloseGuiOnStart = val
    end, "CloseGuiOnStart", false)
    self:Tooltip(self:CreateToggle(actSec, "Fast Load", self.Config.FastLoad, function(val)
        self.Config.FastLoad = val
        if val then self:ApplyFastLoad() end
    end, "FastLoad", false), "Пропускает заставки игры при входе.")
    self:Tooltip(self:CreateToggle(actSec, "Ultra Fast Load", self.Config.UltraFastLoad, function(val)
        self.Config.UltraFastLoad = val
        self:ApplyUltraFastLoad(val)
        self:Notify("Ultra Fast Load", val and "Мир очищен" or "Графика восстановлена")
    end, "UltraFastLoad", false), "Убирает частицы, шейдеры, декорации и фоновую музыку, чтобы поднять FPS.")
    self:CreateButton(actSec, "Clear World", function()
        self:ApplyUltraFastLoad(true)
        self:Notify("Ultra Fast Load", "Частицы, шейдеры и декорации отключены")
    end)
    self:CreateButton(actSec, "Restore Graphics", function()
        self:ApplyUltraFastLoad(false)
        self:Notify("Graphics", "Графика и эффекты восстановлены")
    end)
    self:CreateButton(actSec, "Rejoin Server", function()
        self:TriggerRejoin("Settings Rejoin")
    end)
    self:CreateButton(actSec, "Unload Script", function()
        self:Unload()
    end)
end


-- ==================== TRADE PLAZA ENGINE ====================
local function inputMatchesBind(input, bound)
    if not bound or typeof(bound) ~= "EnumItem" or bound == Enum.KeyCode.Unknown then return false end
    if bound.EnumType == Enum.KeyCode then
        return input.KeyCode == bound
    elseif bound.EnumType == Enum.UserInputType then
        return input.UserInputType == bound
    end
    return false
end

-- Called by LoadConfig (framework) after a config is applied: push values into the custom widgets and
-- re-apply runtime state that a plain flag does not cover.
function Hub:ApplyAllRuntimeMods()
    for key, fn in pairs(self.State.ConfigControls or {}) do
        pcall(fn, self.Config[key])
    end
    for _, key in ipairs({ "Key_OpenIndex", "Key_CopyName", "Key_AddBuy", "Key_AddSell" }) do
        local setter = self.Controls and self.Controls.Keybinds and self.Controls.Keybinds[key]
        if setter then pcall(setter, self.Config[key], false) end
    end
    if self.ResolveAllTradeLists then pcall(function() self:ResolveAllTradeLists() end) end
    self.State.BuyAttempted = {}
    if self.ResetHopTimer then pcall(function() self:ResetHopTimer() end) end
    if self.SetAntiAFK then pcall(function() self:SetAntiAFK(self.Config.AntiAFK == true) end) end
    if self.Config.WatchlistEsp and self.UpdateWatchlistEsp then pcall(function() self:UpdateWatchlistEsp(true) end) end
    -- a loaded config can carry another panel spot and visibility
    if self.State.WatchPanel then
        pcall(function()
            self:ApplyWatchPanelPos()
            self.State.WatchPanel.Visible = self.Config.WatchPanel ~= false
        end)
    end
end

function Hub:SetupTradeInput()
    local uis = self.Services.UserInputService
    local function setFeatureByKeybind(featKey, nextState)
        local fn = self.Controls and self.Controls.Toggles and self.Controls.Toggles[featKey]
        if fn then
            pcall(fn, nextState, true)
        else
            self.Config.Toggles[featKey] = nextState
        end
    end
    table.insert(self.State.Connections, uis.InputBegan:Connect(function(input, gp)
        if self.State.Unloaded then return end
        if self.State.IsListeningPopup or self.Config.IsListeningKeybind then return end
        if self.State.IgnoreKeybindUntil and tick() < self.State.IgnoreKeybindUntil then return end
        if uis:GetFocusedTextBox() then return end
        if gp then return end

        if input.KeyCode == self.Config.MenuKey then
            self:ToggleMenu()
            if self.State.ModalUnlock then self.State.ModalUnlock.Visible = self.State.IsOpen end
            return
        end

        if inputMatchesBind(input, self.Config.Key_CopyName) then
            self:CopyHoveredItemName()
        elseif inputMatchesBind(input, self.Config.Key_AddBuy) then
            self:AddHoveredToList("AutoBuyList")
        elseif inputMatchesBind(input, self.Config.Key_AddSell) then
            self:AddHoveredToList("AutoSellList")
        elseif inputMatchesBind(input, self.Config.Key_OpenIndex) then
            local exact = self:GetHoveredItemExact()
            local hovered, hoveredMeta = self:GetHoveredBoothItem()
            if exact then
                self:OpenSelectedItemInIndex(nil, nil, exact)
            elseif hovered and hovered ~= "" then
                self:OpenSelectedItemInIndex(hovered, hoveredMeta)
            elseif self.State.InStatsMode then
                self:CloseIndexStats()
            else
                self:OpenSelectedItemInIndex()
            end
        end

        for featKey, bound in pairs(self.Config.FeatureKeybinds or {}) do
            if inputMatchesBind(input, bound) then
                local mode = (self.Config.FeatureKeybindModes and self.Config.FeatureKeybindModes[featKey]) or "Toggle"
                if mode == "Hold" then
                    setFeatureByKeybind(featKey, true)
                else
                    setFeatureByKeybind(featKey, not (self.Config.Toggles[featKey] or false))
                end
            end
        end
    end))
    table.insert(self.State.Connections, uis.InputEnded:Connect(function(input)
        if self.State.Unloaded then return end
        if self.State.IsListeningPopup or self.Config.IsListeningKeybind then return end
        for featKey, bound in pairs(self.Config.FeatureKeybinds or {}) do
            local mode = (self.Config.FeatureKeybindModes and self.Config.FeatureKeybindModes[featKey]) or "Toggle"
            if mode == "Hold" and inputMatchesBind(input, bound) then
                setFeatureByKeybind(featKey, false)
            end
        end
    end))
end

-- Auto Config: save "Default" whenever anything that a config holds has changed (checked every 3 s).
function Hub:SnapshotConfig()
    local snap = { T = {}, V = {}, K = {}, M = {}, Menu = self.Config.MenuKey and self.Config.MenuKey.Name or "" }
    for k, v in pairs(self.Config.Toggles) do snap.T[k] = v end
    for k, v in pairs(self.Config.Values) do
        if typeof(v) == "Color3" then
            snap.V[k] = { math.floor(v.R * 255 + 0.5), math.floor(v.G * 255 + 0.5), math.floor(v.B * 255 + 0.5) }
        else
            snap.V[k] = v
        end
    end
    for k, v in pairs(self.Config.FeatureKeybinds or {}) do
        if typeof(v) == "EnumItem" then snap.K[k] = v.Name end
    end
    for k, v in pairs(self.Config.FeatureKeybindModes or {}) do snap.M[k] = v end
    local ok, enc = pcall(function() return self.Services.HttpService:JSONEncode(snap) end)
    return ok and enc or nil
end

function Hub:SetupAutoConfigSaver()
    task.spawn(function()
        local last = nil -- first tick writes the file, so a fresh install gets one right away
        while not self.State.Unloaded do
            task.wait(3)
            if self.State.Unloaded then break end
            if self.Config.Toggles.AutoConfig then
                local snap = self:SnapshotConfig()
                if snap and snap ~= last then
                    local ok = self:SaveConfig("Default")
                    if ok then last = snap end
                end
            end
        end
    end)
end

-- Watermark FPS / ping (the framework only had a stub)
function Hub:UpdateWatermarkValues()
    local st = self.State
    if st.WatermarkLabel and st.WmFps then
        st.WatermarkLabel.Text = tostring(st.WmFps) .. " fps"
    end
    if st.WatermarkPingLabel then
        local ping = 0
        pcall(function() ping = math.floor(self.Services.Players.LocalPlayer:GetNetworkPing() * 1000) end)
        st.WatermarkPingLabel.Text = string.format("%d ms", ping)
    end
end

function Hub:SetupWatermarkUpdater()
    local frames, acc = 0, 0
    table.insert(self.State.Connections, self.Services.RunService.RenderStepped:Connect(function(dt)
        frames += 1
        acc += dt
        if acc >= 0.5 then
            self.State.WmFps = math.floor(frames / acc + 0.5)
            frames, acc = 0, 0
            if self.State.Watermark and self.State.Watermark.Visible then
                self:UpdateWatermarkValues()
            end
        end
    end))
end

function Hub:StartTradeEngine()
    self:SetupErrorShield()
    self:SetupHubDispatcher()
    self:SetupKickWatcher()
    self:SetupEspUpdater()
    self:SetupBoothItemTracker()
    self:SetupAutoServerHopWatcher()
    self:SetupTradeInput()
    self:SetupWatermarkUpdater()

    -- Fast Load optimizations (skip cutscenes, popups & blackouts)
    self:ApplyFastLoad()
    if self.Config.UltraFastLoad then
        self:ApplyUltraFastLoad(true)
    end

    self:SetupWatchPanel()
    self:SetupBoothObserver()

    self:ResolveAllTradeLists()
    self:SetupAutoBuy()
    self:SetupAutoSell()
    self:SetupTimedHop()
    self:SetupPinAutoFill()
    self:SetupTradeTracker()
    self:SetupAutoConfigSaver()
    self:ApplyAllRuntimeMods()

    -- Ensure native Index starts clean (ItemPreview hidden, ItemsList visible)
    pcall(function()
        local pg = LocalPlayer:FindFirstChild("PlayerGui")
        local indexGui = pg and pg:FindFirstChild("Index")
        local ml = indexGui and indexGui:FindFirstChild("Main") and indexGui.Main:FindFirstChild("Left") and indexGui.Main.Left:FindFirstChild("MainLabel")
        if ml then
            if ml:FindFirstChild("ItemPreview") then ml.ItemPreview.Visible = false end
            if ml:FindFirstChild("ItemsList") then ml.ItemsList.Visible = true end
            if ml:FindFirstChild("RapChart") then ml.RapChart.Visible = false end
        end
    end)

    if self.Config.CloseGuiOnStart then
        task.spawn(function()
            -- Wait until the intro has really finished (it opens the window at the end), then close it.
            local t0 = os.clock()
            repeat task.wait(0.2) until (self.State.IsOpen and not self.State.IntroActive and self.State.MainFrame and self.State.MainFrame.Visible)
                or os.clock() - t0 > 15 or self.State.Unloaded
            task.wait(0.3)
            if not self.State.Unloaded and self.Config.CloseGuiOnStart then self:ToggleMenu(false) end
        end)
    end
end

_G.DynamicTradeHubCleanup = function()
    pcall(function() Hub:Unload() end)
end

Hub:Init()
_G.DynamicTradeHub = Hub
print("[Dynamic Hub] Blade Ball Trade Plaza loaded. Menu: [" .. tostring(Hub.Config.MenuKey and Hub.Config.MenuKey.Name) .. "]")
