if not game:IsLoaded() then
    game.Loaded:Wait()
end

print("Welcome to Dynamic Hub")

if _G.LootyHubCleanup then
    pcall(_G.LootyHubCleanup)
end

local syn = rawget(_G, "syn") or (getgenv and getgenv().syn)
local removefile = rawget(_G, "removefile") or (getgenv and getgenv().removefile)
local deletefile = rawget(_G, "deletefile") or (getgenv and getgenv().deletefile)

local Icons = {
    Combat   = "rbxassetid://10734975692",
    Visuals  = "rbxassetid://10723346959",
    Avatar   = "rbxassetid://10747373176",
    Misc     = "rbxassetid://10709782497",
    Maps     = "rbxassetid://10723395215",
    Settings = "rbxassetid://10734950309",
    Config   = "rbxassetid://10734950309",
    Search   = "rbxassetid://10734883986",
    Close    = "rbxassetid://10747384394",
}

local Hub = {
    Services = {
        Players = game:GetService("Players"),
        TweenService = game:GetService("TweenService"),
        RunService = game:GetService("RunService"),
        UserInputService = game:GetService("UserInputService"),
        HttpService = game:GetService("HttpService"),
        ReplicatedStorage = game:GetService("ReplicatedStorage"),
        Workspace = game:GetService("Workspace"),
        Lighting = game:GetService("Lighting"),
        GuiService = game:GetService("GuiService"),
        ContentProvider = game:GetService("ContentProvider"),
        ProximityPromptService = game:GetService("ProximityPromptService"),
        VirtualUser = game:GetService("VirtualUser"),
        CoreGui = (function() local cg; pcall(function() cg = game:GetService("CoreGui") end); return cg end)(),
    },
    Icons = Icons,
    Config = {
        ActiveTab = "Combat",
        MenuKey = Enum.KeyCode.RightControl,
        IsListeningMenuKey = false,
        AimbotKey = Enum.UserInputType.MouseButton2,
        CarFastExitKey = Enum.KeyCode.E,
        CarFastStopKey = Enum.KeyCode.LeftControl,
        ColorModes = {},
        FeatureKeybinds = {},
        FeatureKeybindModes = {},
        IsListeningKeybind = nil,
        Toggles = {
            Aimbot = false,
            AimbotHoldRMB = false,
            AimbotWallcheck = false,
            AimbotTeamCheck = false,
            AimbotPartyCheck = false,
            AimbotIgnoreKnocked = false,
            AimbotIgnoreArrested = false,
            AimbotIgnoreCivilians = false,
            TriggerBot = false,
            SilentAim = false,
            SilentAim360 = false,
            CornerWallbang = false,
            SilentWallcheck = false,
            SilentTeamCheck = false,
            SilentPartyCheck = false,
            IgnoreKnocked = false,
            IgnoreArrested = false,
            SilentIgnoreCivilians = false,
            AutoShot = false,
            NoRecoil = false,
            NoSpread = false,

            ESP_Players = false,
            ESP_Skeleton = false,
            Chams_Players = false,
            ESP_Loot = false,
            ESP_DeathBags = false,
            ESP_Fence = false,
            ESP_Vehicles = false,
            Chams_Vehicles = false,
            VehChamsAlwaysOnTop = false,

            TargetLine = false,
            HitSound = false,
            KillSound = false,
            BulletTracers = false,
            KillEffect = false,
            CustomTime = false,
            CustomFOV = false,
            CustomSky = false,

            Arrows_Enabled = false,
            Arrows_OnlyOffscreen = false,
            Arrows_ShowPolice = false,
            Arrows_ShowCriminals = false,
            Arrows_ShowCivilians = false,
            Arrows_ShowVehicles = false,
            Arrows_ShowName = false,
            Arrows_ShowDist = false,
            Arrows_ColorByRole = false,

            SelfChams = false,
            SelfChamsAlwaysOnTop = false,
            WeaponChams = false,
            WeaponChamsAlwaysOnTop = false,
            MyCarChams = false,
            MyCarChamsAlwaysOnTop = false,

            PlayerSpeed = false,
            PlayerFly = false,
            PlayerWalkOnWater = false,
            PlayerNoclip = false,
            Spinbot = false,
            FakeLie = false,
            NoFallDamage = false,

            CarSpeedMod = false,
            CarMaxHandling = false,
            CarAntiShake = false,
            CarAntiVoid = false,
            CarDriveOnWater = false,
            CarFastStop = false,
            CarFastExit = false,
            CarNoclip = false,
            CarFly = false,

            AntiAFK = false,
            FPSBoost = false,
            InstantInteract = false,

            AutoConfig = false,
            KeybindsHUD = false,
            Watermark = false,
            UISounds = false,
            TabAnimations = false,
        },
        Values = {
            AimbotFOV = 140,
            AimbotSmooth = 4,
            SilentFOV = 180,
            SilentPart = "Head",
            PlayerSpeedValue = 28,
            PlayerFlySpeed = 50,
            SpinSpeed = 25,
            CarVmax = 38,
            CarHandling = 1.2,
            CarFlySpeed = 80,
            IntroStyle = "Classic",
            IntroSpeed = 100,
            SelfChamsStyle = "ForceField",
            SelfChamsFillColor = Color3.fromRGB(160, 60, 255),
            WeaponChamsStyle = "ForceField",
            WeaponChamsFillColor = Color3.fromRGB(0, 235, 255),
            MyCarChamsStyle = "ForceField",
            MyCarChamsFillColor = Color3.fromRGB(80, 235, 255),
            VehChamsStyle = "ForceField",
            VehChamsFillColor = Color3.fromRGB(185, 150, 255),
            Arrows_MaxDist = 250,
            Arrows_Radius = 180,
            Arrows_Size = 14,
            Arrows_Color = Color3.fromRGB(255, 85, 110),
            ESP_MaxDist = 300,
            TargetLineColor = Color3.fromRGB(255, 85, 110),
            HitSoundType = "Neverlose",
            HitSoundVolume = 5,
            KillSoundType = "Bell",
            KillSoundVolume = 6,
            BulletTracerColor = Color3.fromRGB(130, 175, 255),
            BulletTracerLife = 1,
            KillEffectType = "Lightning",
            KillEffectColor = Color3.fromRGB(160, 120, 255),
            TimeOfDay = 14,
            CameraFOV = 80,
            SkyboxPreset = "Purple",
        },
    },
    Controls = {
        Toggles = {},
        Sliders = {},
        Dropdowns = {},
        Inputs = {},
        Keybinds = {},
        Colors = {},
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
    },
}

function Hub:Notify() end
function Hub:PlayUISound() end
function Hub:UpdateKeybindsHUD() end
function Hub:UpdateWatermarkValues() end
function Hub:OpenKeybindPopup() end
function Hub:ToggleKeybindsHUD() end

local CONFIG_ROOT = "Dynamic_Hub_RobRush"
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

function Hub:SaveConfig(name)
    local targetName = name or self.State.CurrentConfigName or "Default"
    if targetName == "Default" and not self.Config.Toggles.AutoConfig then
        return false, "AutoConfig disabled"
    end
    local path, cleanName = self:GetConfigFilePath(targetName)
    local wf = writefile or (syn and syn.writefile)
    if not wf then return false, "writefile not supported" end

    local cfgData = {
        Name = cleanName,
        Version = "1.0",
        SavedAt = os and os.date and os.date("!%Y-%m-%d %H:%M:%SZ") or "Unknown",
        Toggles = {},
        Values = {},
        MenuKey = self.Config.MenuKey and self.Config.MenuKey.Name or "RightControl",
        AimbotKey = self.Config.AimbotKey and (typeof(self.Config.AimbotKey) == "EnumItem" and self.Config.AimbotKey.Name or tostring(self.Config.AimbotKey)) or "MouseButton2",
        CarFastExitKey = self.Config.CarFastExitKey and (typeof(self.Config.CarFastExitKey) == "EnumItem" and self.Config.CarFastExitKey.Name or tostring(self.Config.CarFastExitKey)) or "E",
        CarFastStopKey = self.Config.CarFastStopKey and (typeof(self.Config.CarFastStopKey) == "EnumItem" and self.Config.CarFastStopKey.Name or tostring(self.Config.CarFastStopKey)) or "LeftControl",
        FeatureKeybinds = {},
        FeatureKeybindModes = {},
    }
    for k, v in pairs(self.Config.Toggles) do
        cfgData.Toggles[k] = v
    end
    for k, v in pairs(self.Config.Values) do
        if typeof(v) == "Color3" then
            cfgData.Values[k] = { __color3 = { math.floor(v.R * 255 + 0.5), math.floor(v.G * 255 + 0.5), math.floor(v.B * 255 + 0.5) } }
        else
            cfgData.Values[k] = v
        end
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
            if type(v) == "table" and type(v.__color3) == "table" then
                v = Color3.fromRGB(v.__color3[1] or 255, v.__color3[2] or 255, v.__color3[3] or 255)
            end
            if self.Config.Values[k] ~= nil then
                self.Config.Values[k] = v
                if self.Controls and self.Controls.Sliders and self.Controls.Sliders[k] then
                    pcall(self.Controls.Sliders[k], v, true)
                elseif self.Controls and self.Controls.Dropdowns and self.Controls.Dropdowns[k] then
                    pcall(self.Controls.Dropdowns[k], v, true)
                elseif self.Controls and self.Controls.Inputs and self.Controls.Inputs[k] then
                    pcall(self.Controls.Inputs[k], v, true)
                elseif self.Controls and self.Controls.Colors and self.Controls.Colors[k] then
                    pcall(self.Controls.Colors[k], v, false)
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
    for _, keyField in ipairs({ "AimbotKey", "CarFastExitKey", "CarFastStopKey" }) do
        local kObj = resolveEnumKey(data[keyField])
        if kObj then
            self.Config[keyField] = kObj
            if self.Controls and self.Controls.Keybinds and self.Controls.Keybinds[keyField] then
                pcall(self.Controls.Keybinds[keyField], kObj, true)
            end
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
        local cfgData = {
            Name = cleanName,
            Version = "1.0",
            SavedAt = os and os.date and os.date("!%Y-%m-%d %H:%M:%SZ") or "Unknown",
            Toggles = {},
            Values = {},
            MenuKey = self.Config.MenuKey and self.Config.MenuKey.Name or "RightControl",
            AimbotKey = self.Config.AimbotKey and (typeof(self.Config.AimbotKey) == "EnumItem" and self.Config.AimbotKey.Name or tostring(self.Config.AimbotKey)) or "MouseButton2",
            CarFastExitKey = self.Config.CarFastExitKey and (typeof(self.Config.CarFastExitKey) == "EnumItem" and self.Config.CarFastExitKey.Name or tostring(self.Config.CarFastExitKey)) or "E",
            CarFastStopKey = self.Config.CarFastStopKey and (typeof(self.Config.CarFastStopKey) == "EnumItem" and self.Config.CarFastStopKey.Name or tostring(self.Config.CarFastStopKey)) or "LeftControl",
            FeatureKeybinds = {},
            FeatureKeybindModes = {},
        }
        for k, v in pairs(self.Config.Toggles) do cfgData.Toggles[k] = v end
        for k, v in pairs(self.Config.Values) do
            if typeof(v) == "Color3" then
                cfgData.Values[k] = { __color3 = { math.floor(v.R * 255 + 0.5), math.floor(v.G * 255 + 0.5), math.floor(v.B * 255 + 0.5) } }
            else
                cfgData.Values[k] = v
            end
        end
        if type(self.Config.FeatureKeybinds) == "table" then
            for k, v in pairs(self.Config.FeatureKeybinds) do
                if typeof(v) == "EnumItem" then cfgData.FeatureKeybinds[k] = v.Name end
            end
        end
        if type(self.Config.FeatureKeybindModes) == "table" then
            for k, v in pairs(self.Config.FeatureKeybindModes) do cfgData.FeatureKeybindModes[k] = v end
        end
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

Hub:LoadConfig("Default")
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
            local cp = game:GetService("ContentProvider")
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

function Hub:GetArrowAsset()
    local asset, isCustom = self:LoadRemoteImageAsset(
        "https://raw.githubusercontent.com/Lisi-prime/Dynamic-Hub/main/arrow.png",
        "DynamicHub_ArrowAsset",
        "ArrowAssetId",
        nil
    )
    if isCustom and type(asset) == "string" and asset ~= "" then
        return asset
    end
    return nil
end

function Hub:Init()
    local parentTarget = self:GetSafeParent()
    local old = parentTarget:FindFirstChild("Dynamic_Hub_LootySands")
    if old then old:Destroy() end
    local screen = Instance.new("ScreenGui")
    screen.Name = "Dynamic_Hub_LootySands"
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
    fpsIcon.Image = "rbxassetid://10734934585"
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
    pingIcon.Image = "rbxassetid://7733799969"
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
            local stats = game:GetService("Stats")
            local perf = stats:FindFirstChild("PerformanceStats")
            local pingItem = perf and perf:FindFirstChild("Ping")
            if pingItem then
                initPing = math.floor(pingItem:GetValue())
            end
        end)
    end
    if initPing <= 0 then
        pcall(function()
            local stats = game:GetService("Stats")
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
    cfgArrow.TextSize = 9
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
            emptyLbl.Text = "No saved configs"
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

            local itemStroke = self:Stroke(itemBtn, isCur and self.Theme.Accent or Color3.fromRGB(34, 34, 46), 1)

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
                self:PlayUISound()
                cfgLabel.Text = cName
                self.State.CurrentConfigName = cName
                closeTopConfigDropdown()
                local ok, msg = self:LoadConfig(cName)
                if ok then
                    self:Notify("Config", "Loaded config: " .. cName, 2)
                else
                    self:Notify("Config", "Applied: " .. cName, 2)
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
        self:PlayUISound()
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
    searchBox.Font = Enum.Font.Gotham
    searchBox.PlaceholderText = "Search..."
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
    searchHeaderLbl.Text = "Search Results (All Tabs)"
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
        local tabOrder = { "Combat", "Visuals", "Misc", "Farm", "Skins", "Animation", "Maps", "Colors", "Settings" }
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
                            Combat   = "aimbot silent aim trigger bot wallbang 360 auto shot team party knocked arrested civilians fov",
                            Visual   = "esp skeleton loot death bag fence sell vehicle world sky time fov chams arrows hit sound tracers target line",
                            Player   = "speed fly jesus water noclip spinbot spin fake lie fall damage",
                            Car      = "car speed handling anti shake void water fast stop exit noclip fly",
                            Misc     = "anti afk fps boost low graphics no recoil no spread weapon",
                            Settings = "configs autoload keybinds watermark sounds theme menu",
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
        searchHeaderLbl.Text = "Results: " .. #matches .. " found"
        if #matches == 0 then
            local emptyLbl = Instance.new("TextLabel")
            emptyLbl.Size = UDim2.new(1, 0, 0, 36)
            emptyLbl.BackgroundTransparency = 1
            emptyLbl.Font = Enum.Font.Gotham
            emptyLbl.Text = "No modules found"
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
                badgeLbl.Text = item.Tab
                badgeLbl.TextColor3 = self.Theme.Accent
                badgeLbl.TextSize = 9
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
        { Name = "Combat",   Icon = Icons.Combat,   LayoutOrder = 1 },
        { Name = "Visual",   Icon = Icons.Visuals,  LayoutOrder = 2 },
        { Name = "Player",   Icon = Icons.Avatar,   LayoutOrder = 3 },
        { Name = "Car",      Icon = Icons.Maps,     LayoutOrder = 4 },
        { Name = "Misc",     Icon = Icons.Misc,     LayoutOrder = 5 },
        { Name = "Settings", Icon = Icons.Settings, LayoutOrder = 6 },
    }

    for _, def in ipairs(tabDefinitions) do
        self:CreateTabButton(buttonsHolder, contentArea, def)
    end

    self:BuildCombatTab(self.State.Tabs["Combat"])
    self:BuildVisualTab(self.State.Tabs["Visual"])
    self:BuildPlayerTab(self.State.Tabs["Player"])
    self:BuildCarTab(self.State.Tabs["Car"])
    self:BuildMiscTab(self.State.Tabs["Misc"])
    self:BuildSettingsTab(self.State.Tabs["Settings"])

    self:SwitchTab("Combat")
    self:SetupWindowDragging()
    self:SetupKeybindsHUD()
    self:StartLootyEngine()
    self:CheckAutoload()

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

    local introStyle = self.Config.Values.IntroStyle or "Classic"
    local speed = math.clamp((self.Config.Values.IntroSpeed or 100) / 100, 0.4, 3)
    if introStyle == "Quick" then
        speed = speed * 1.8
    elseif introStyle == "Slow Cinematic" then
        speed = speed * 0.7
    end
    if introStyle == "Off" then
        main.Visible = true
        main.BackgroundTransparency = 0
        if shadow then
            shadow.Visible = true
            shadow.ImageTransparency = 0.35
        end
        self.State.IsOpen = true
        if self.Config.Toggles.Watermark and self.State.Watermark then
            self:UpdateWatermarkValues()
            self.State.Watermark.Visible = true
        end
        if self.Config.Toggles.KeybindsHUD and self.State.KeybindsHUD then
            self:ToggleKeybindsHUD(true)
        end
        return
    end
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
    lblSubtitle.Text = "ROB RUSH  •  LOADED"
    lblSubtitle.TextColor3 = Color3.fromRGB(120, 125, 145)
    lblSubtitle.TextSize = 9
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
    icon.Image = def.Icon or Icons[name] or Icons.Combat
    icon.ImageColor3 = Color3.fromRGB(150, 155, 175)
    icon.ZIndex = 9
    icon.Parent = btn

    local title = Instance.new("TextLabel")
    title.Name = "TabTitle"
    title.Position = UDim2.new(0, 38, 0, 0)
    title.Size = UDim2.new(1, -42, 1, 0)
    title.BackgroundTransparency = 1
    title.Font = Enum.Font.GothamMedium
    title.Text = name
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
    self:PlayUISound()
    if self.CloseColorPopup then pcall(function() self:CloseColorPopup() end) end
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
                if prevTab and prevTab ~= tabName and self.Config.Toggles.TabAnimations ~= false then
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
                    container.AutomaticCanvasSize = Enum.AutomaticSize.None
                    container.CanvasSize = UDim2.new(0, 0, 0, maxH + 50)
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
function Hub:CreateSection(parent, title, description)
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
        local header = Instance.new("TextLabel")
        header.Name = "CardTitle"
        header.Position = UDim2.new(0, 0, 0, 0)
        header.Size = UDim2.new(1, 0, 1, 0)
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
    ["Aimbot"] = true,
    ["TriggerBot"] = true,
    ["SilentAim"] = true,
    ["SilentAim360"] = true,
    ["CornerWallbang"] = true,
    ["AutoShot"] = true,
    ["NoRecoil"] = true,
    ["NoSpread"] = true,
    ["PlayerSpeed"] = true,
    ["PlayerFly"] = true,
    ["PlayerWalkOnWater"] = true,
    ["PlayerNoclip"] = true,
    ["Spinbot"] = true,
    ["FakeLie"] = true,
    ["CarSpeedMod"] = true,
    ["CarFly"] = true,
    ["CarNoclip"] = true,
    ["CarDriveOnWater"] = true,
    ["ESP_Players"] = true,
    ["ESP_Skeleton"] = true,
    ["ESP_Vehicles"] = true,
    ["ESP_Loot"] = true,
}

function Hub:CreateToggle(section, title, defaultState, callback, configKey, hasKeybind, gearCallback, colorSpec)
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

    local hasColor = type(colorSpec) == "table"

    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 26)
    row.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
    row.ClipsDescendants = true
    row.Parent = section
    self:Corner(row, 6)
    self:Stroke(row, Color3.fromRGB(32, 32, 42), 1)

    local lblRightReserve = 50
    if hasColor and canBind then
        lblRightReserve = 96
    elseif hasColor then
        lblRightReserve = 72
    elseif canBind then
        lblRightReserve = 78
    end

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
    switch.Position = hasColor and UDim2.new(1, -62, 0.5, -8) or UDim2.new(1, -40, 0.5, -8)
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

    if hasColor then
        local colorKey = colorSpec.key
        local defCol = colorSpec.default or Color3.fromRGB(255, 255, 255)
        local curCol = (colorKey and self.Config.Values[colorKey]) or defCol

        local swatchBtn = Instance.new("TextButton")
        swatchBtn.Name = "ColorSwatch"
        swatchBtn.Size = UDim2.new(0, 16, 0, 16)
        swatchBtn.Position = UDim2.new(1, -24, 0.5, -8)
        swatchBtn.BackgroundColor3 = curCol
        swatchBtn.Text = ""
        swatchBtn.AutoButtonColor = false
        swatchBtn.Parent = row
        self:Corner(swatchBtn, 4)
        local swStroke = self:Stroke(swatchBtn, Color3.fromRGB(255, 255, 255), 1)
        swStroke.Transparency = 0.65

        local function setSwatchColor(newCol, fireCb)
            curCol = newCol
            swatchBtn.BackgroundColor3 = newCol
            if colorKey and self.Config.Values then
                self.Config.Values[colorKey] = newCol
            end
            if fireCb and colorSpec.callback then
                colorSpec.callback(newCol)
            end
        end

        swatchBtn.MouseEnter:Connect(function()
            self:Tween(swStroke, { Transparency = 0.15 }, 0.14)
        end)
        swatchBtn.MouseLeave:Connect(function()
            self:Tween(swStroke, { Transparency = 0.65 }, 0.14)
        end)
        swatchBtn.MouseButton1Click:Connect(function()
            self:PlayUISound()
            local latestCol = (colorKey and self.Config.Values and self.Config.Values[colorKey]) or curCol
            self:OpenColorPopup(colorSpec.title or (title .. " Color"), defCol, latestCol, function(c)
                setSwatchColor(c, true)
            end, swatchBtn)
        end)

        if colorKey and self.Controls and self.Controls.Colors then
            self.Controls.Colors[colorKey] = setSwatchColor
        end
    end

    local state = defaultState

    local function setVisual(newState, fireCallback)
        state = newState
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
        self:PlayUISound()
        setVisual(not state, true)
    end)

    if canBind then
        local gearBtn = Instance.new("TextButton")
        gearBtn.Size = UDim2.new(0, 20, 0, 18)
        gearBtn.Position = hasColor and UDim2.new(1, -88, 0.5, -9) or UDim2.new(1, -68, 0.5, -9)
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
        gearIcon.Image = Icons.Settings or "rbxassetid://10734950309"
        gearIcon.ImageColor3 = Color3.fromRGB(150, 155, 170)
        gearIcon.Parent = gearBtn

        gearBtn.MouseEnter:Connect(function()
            self:Tween(gearBtn, { BackgroundColor3 = Color3.fromRGB(32, 34, 46) }, 0.15)
            self:Tween(gearStroke, { Color = Color3.fromRGB(55, 55, 75) }, 0.15)
            self:Tween(gearIcon, { ImageColor3 = Color3.fromRGB(240, 240, 255) }, 0.15)
            if self.State.ActiveGearIcon ~= gearIcon then
                self:Tween(gearIcon, { Rotation = 90 }, 0.25)
            end
        end)
        gearBtn.MouseLeave:Connect(function()
            self:Tween(gearBtn, { BackgroundColor3 = Color3.fromRGB(24, 24, 32) }, 0.15)
            self:Tween(gearStroke, { Color = Color3.fromRGB(36, 36, 48) }, 0.15)
            self:Tween(gearIcon, { ImageColor3 = Color3.fromRGB(150, 155, 170) }, 0.15)
            if self.State.ActiveGearIcon ~= gearIcon then
                self:Tween(gearIcon, { Rotation = 0 }, 0.25)
            end
        end)

        gearBtn.MouseButton1Click:Connect(function()
            self:PlayUISound()
            if gearCallback then
                gearCallback(gearBtn)
            else
                self:OpenKeybindPopup(regKey, title, gearBtn)
            end
            if self.State.KeybindPopup then
                self.State.ActiveGearIcon = gearIcon
                self:Tween(gearIcon, { Rotation = 180 }, 0.34, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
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

function Hub:CloseColorPopup()
    if self.State.ColorPopupConns then
        for _, c in ipairs(self.State.ColorPopupConns) do
            pcall(function() c:Disconnect() end)
        end
        self.State.ColorPopupConns = nil
    end
    if self.State.ColorPopupBackdrop then
        pcall(function() self.State.ColorPopupBackdrop:Destroy() end)
        self.State.ColorPopupBackdrop = nil
    end
    if self.State.ColorPopup then
        local pop = self.State.ColorPopup
        self.State.ColorPopup = nil
        local ps = pop:FindFirstChild("PopupScale")
        if ps then
            self:Tween(ps, { Scale = 0.9 }, 0.13, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        end
        local tw = self:Tween(pop, { BackgroundTransparency = 1 }, 0.13, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        tw.Completed:Connect(function()
            pcall(function() pop:Destroy() end)
        end)
    end
end

function Hub:OpenColorPopup(title, defaultColor, initialColor, callback, anchorObj)
    self:CloseColorPopup()
    if self.CloseDropdownPopup then self:CloseDropdownPopup() end
    local screen = self.State.Gui
    if not screen then return end

    local curColor = initialColor or defaultColor or Color3.fromRGB(160, 60, 255)
    local curH, curS, curV = curColor:ToHSV()

    local backdrop = Instance.new("TextButton")
    backdrop.Name = "ColorPopupBackdrop"
    backdrop.Size = UDim2.new(1, 0, 1, 0)
    backdrop.BackgroundTransparency = 1
    backdrop.Text = ""
    backdrop.AutoButtonColor = false
    backdrop.ZIndex = 90
    backdrop.Parent = screen
    self.State.ColorPopupBackdrop = backdrop
    backdrop.MouseButton1Click:Connect(function()
        self:PlayUISound()
        self:CloseColorPopup()
    end)

    local popW, popH = 212, 198
    local popup = Instance.new("Frame")
    popup.Name = "ColorPickerPopup"
    popup.Size = UDim2.fromOffset(popW, popH)
    popup.AnchorPoint = Vector2.new(0.5, 0.5)
    popup.BackgroundColor3 = Color3.fromRGB(16, 17, 23)
    popup.BorderSizePixel = 0
    popup.ZIndex = 100
    popup.Parent = screen
    self.State.ColorPopup = popup
    self:Corner(popup, 9)
    self:Stroke(popup, Color3.fromRGB(46, 50, 66), 1)

    local popScale = Instance.new("UIScale")
    popScale.Name = "PopupScale"
    popScale.Scale = 0.85
    popScale.Parent = popup

    local header = Instance.new("Frame")
    header.Size = UDim2.new(1, 0, 0, 28)
    header.BackgroundTransparency = 1
    header.ZIndex = 101
    header.Parent = popup

    local hdrSwatch = Instance.new("Frame")
    hdrSwatch.Size = UDim2.fromOffset(12, 12)
    hdrSwatch.Position = UDim2.new(0, 10, 0.5, -6)
    hdrSwatch.BackgroundColor3 = curColor
    hdrSwatch.BorderSizePixel = 0
    hdrSwatch.ZIndex = 102
    hdrSwatch.Parent = header
    self:Corner(hdrSwatch, 3)
    self:Stroke(hdrSwatch, Color3.fromRGB(255, 255, 255), 1).Transparency = 0.7

    local titleLbl = Instance.new("TextLabel")
    titleLbl.Position = UDim2.new(0, 28, 0, 0)
    titleLbl.Size = UDim2.new(1, -54, 1, 0)
    titleLbl.BackgroundTransparency = 1
    titleLbl.Font = Enum.Font.GothamBold
    titleLbl.Text = title or "Color"
    titleLbl.TextColor3 = Color3.fromRGB(240, 242, 255)
    titleLbl.TextSize = 11
    titleLbl.TextXAlignment = Enum.TextXAlignment.Left
    titleLbl.TextTruncate = Enum.TextTruncate.AtEnd
    titleLbl.ZIndex = 102
    titleLbl.Parent = header

    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.fromOffset(18, 18)
    closeBtn.Position = UDim2.new(1, -24, 0.5, -9)
    closeBtn.BackgroundColor3 = Color3.fromRGB(25, 27, 35)
    closeBtn.Text = "×"
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextColor3 = Color3.fromRGB(175, 180, 198)
    closeBtn.TextSize = 12
    closeBtn.AutoButtonColor = false
    closeBtn.ZIndex = 102
    closeBtn.Parent = header
    self:Corner(closeBtn, 5)
    closeBtn.MouseButton1Click:Connect(function()
        self:PlayUISound()
        self:CloseColorPopup()
    end)

    local div = Instance.new("Frame")
    div.Size = UDim2.new(1, -16, 0, 1)
    div.Position = UDim2.new(0, 8, 0, 28)
    div.BackgroundColor3 = Color3.fromRGB(32, 34, 46)
    div.BorderSizePixel = 0
    div.ZIndex = 101
    div.Parent = popup

    local content = Instance.new("Frame")
    content.Size = UDim2.new(1, -16, 1, -36)
    content.Position = UDim2.new(0, 8, 0, 34)
    content.BackgroundTransparency = 1
    content.ZIndex = 101
    content.Parent = popup

    local svCanvas = Instance.new("ImageButton")
    svCanvas.Size = UDim2.new(1, 0, 0, 102)
    svCanvas.BackgroundColor3 = Color3.fromHSV(curH, 1, 1)
    svCanvas.AutoButtonColor = false
    svCanvas.ZIndex = 102
    svCanvas.Parent = content
    self:Corner(svCanvas, 6)
    self:Stroke(svCanvas, Color3.fromRGB(44, 47, 62), 1)

    local satOverlay = Instance.new("Frame")
    satOverlay.Size = UDim2.fromScale(1, 1)
    satOverlay.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    satOverlay.BorderSizePixel = 0
    satOverlay.ZIndex = 103
    satOverlay.Parent = svCanvas
    self:Corner(satOverlay, 6)
    local satGrad = Instance.new("UIGradient")
    satGrad.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) })
    satGrad.Parent = satOverlay

    local valOverlay = Instance.new("Frame")
    valOverlay.Size = UDim2.fromScale(1, 1)
    valOverlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    valOverlay.BorderSizePixel = 0
    valOverlay.ZIndex = 104
    valOverlay.Parent = svCanvas
    self:Corner(valOverlay, 6)
    local valGrad = Instance.new("UIGradient")
    valGrad.Color = ColorSequence.new(Color3.fromRGB(0, 0, 0))
    valGrad.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) })
    valGrad.Rotation = 90
    valGrad.Parent = valOverlay

    local svCursor = Instance.new("Frame")
    svCursor.Size = UDim2.fromOffset(12, 12)
    svCursor.AnchorPoint = Vector2.new(0.5, 0.5)
    svCursor.Position = UDim2.new(curS, 0, 1 - curV, 0)
    svCursor.BackgroundTransparency = 1
    svCursor.ZIndex = 105
    svCursor.Parent = svCanvas
    self:Corner(svCursor, 6)
    self:Stroke(svCursor, Color3.fromRGB(255, 255, 255), 2)

    local hueSlider = Instance.new("ImageButton")
    hueSlider.Size = UDim2.new(1, 0, 0, 12)
    hueSlider.Position = UDim2.new(0, 0, 0, 112)
    hueSlider.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    hueSlider.AutoButtonColor = false
    hueSlider.ZIndex = 102
    hueSlider.Parent = content
    self:Corner(hueSlider, 6)
    self:Stroke(hueSlider, Color3.fromRGB(44, 47, 62), 1)
    local hueGrad = Instance.new("UIGradient")
    hueGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
        ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
        ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
        ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 255, 255)),
        ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
        ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 0)),
    })
    hueGrad.Parent = hueSlider

    local hueThumb = Instance.new("Frame")
    hueThumb.Size = UDim2.fromOffset(14, 14)
    hueThumb.AnchorPoint = Vector2.new(0.5, 0.5)
    hueThumb.Position = UDim2.new(curH, 0, 0.5, 0)
    hueThumb.BackgroundColor3 = Color3.fromHSV(curH, 1, 1)
    hueThumb.ZIndex = 103
    hueThumb.Parent = hueSlider
    self:Corner(hueThumb, 7)
    self:Stroke(hueThumb, Color3.fromRGB(255, 255, 255), 2)

    local botRow = Instance.new("Frame")
    botRow.Size = UDim2.new(1, 0, 0, 24)
    botRow.Position = UDim2.new(0, 0, 0, 132)
    botRow.BackgroundTransparency = 1
    botRow.ZIndex = 102
    botRow.Parent = content

    local hexBox = Instance.new("TextBox")
    hexBox.Size = UDim2.new(0, 96, 1, 0)
    hexBox.BackgroundColor3 = Color3.fromRGB(12, 13, 18)
    hexBox.Font = Enum.Font.GothamBold
    hexBox.Text = "#" .. curColor:ToHex():upper()
    hexBox.TextColor3 = Color3.fromRGB(235, 238, 248)
    hexBox.TextSize = 11
    hexBox.ClearTextOnFocus = false
    hexBox.ZIndex = 103
    hexBox.Parent = botRow
    self:Corner(hexBox, 5)
    self:Stroke(hexBox, Color3.fromRGB(38, 40, 54), 1)

    local resetBtn = Instance.new("TextButton")
    resetBtn.Size = UDim2.new(0, 68, 1, 0)
    resetBtn.Position = UDim2.new(1, -68, 0, 0)
    resetBtn.BackgroundColor3 = Color3.fromRGB(24, 26, 35)
    resetBtn.Font = Enum.Font.GothamBold
    resetBtn.Text = "Reset"
    resetBtn.TextColor3 = Color3.fromRGB(175, 180, 200)
    resetBtn.TextSize = 10
    resetBtn.AutoButtonColor = false
    resetBtn.ZIndex = 103
    resetBtn.Parent = botRow
    self:Corner(resetBtn, 5)
    self:Stroke(resetBtn, Color3.fromRGB(38, 40, 54), 1)

    local function applyColor()
        local newColor = Color3.fromHSV(curH, curS, curV)
        curColor = newColor
        svCanvas.BackgroundColor3 = Color3.fromHSV(curH, 1, 1)
        svCursor.Position = UDim2.new(curS, 0, 1 - curV, 0)
        hueThumb.Position = UDim2.new(curH, 0, 0.5, 0)
        hueThumb.BackgroundColor3 = Color3.fromHSV(curH, 1, 1)
        hdrSwatch.BackgroundColor3 = newColor
        hexBox.Text = "#" .. newColor:ToHex():upper()
        if callback then callback(newColor) end
    end

    local isDraggingSV, isDraggingHue = false, false
    local uis = self.Services.UserInputService

    local function updateSV(pos)
        local ap, as = svCanvas.AbsolutePosition, svCanvas.AbsoluteSize
        if as.X <= 0 or as.Y <= 0 then return end
        curS = math.clamp((pos.X - ap.X) / as.X, 0, 1)
        curV = 1 - math.clamp((pos.Y - ap.Y) / as.Y, 0, 1)
        applyColor()
    end

    local function updateHue(pos)
        local ap, as = hueSlider.AbsolutePosition, hueSlider.AbsoluteSize
        if as.X <= 0 then return end
        curH = math.clamp((pos.X - ap.X) / as.X, 0, 1)
        applyColor()
    end

    svCanvas.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            isDraggingSV = true
            updateSV(input.Position)
        end
    end)
    hueSlider.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            isDraggingHue = true
            updateHue(input.Position)
        end
    end)
    local c1 = uis.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            if isDraggingSV then updateSV(input.Position) end
            if isDraggingHue then updateHue(input.Position) end
        end
    end)
    local c2 = uis.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            isDraggingSV = false
            isDraggingHue = false
        end
    end)
    self.State.ColorPopupConns = { c1, c2 }

    hexBox.FocusLost:Connect(function()
        local txt = hexBox.Text:gsub("%s+", ""):gsub("^#", "")
        if #txt == 6 then
            local ok, parsed = pcall(function() return Color3.fromHex("#" .. txt) end)
            if ok and parsed then
                curH, curS, curV = parsed:ToHSV()
                applyColor()
                return
            end
        end
        hexBox.Text = "#" .. curColor:ToHex():upper()
    end)

    resetBtn.MouseButton1Click:Connect(function()
        self:PlayUISound()
        curColor = defaultColor or Color3.fromRGB(160, 60, 255)
        curH, curS, curV = curColor:ToHSV()
        applyColor()
    end)

    local anchorPos = (typeof(anchorObj) == "Instance" and anchorObj:IsA("GuiObject") and anchorObj.AbsolutePosition) or Vector2.new(400, 250)
    local anchorSize = (typeof(anchorObj) == "Instance" and anchorObj:IsA("GuiObject") and anchorObj.AbsoluteSize) or Vector2.new(18, 18)
    local vpSize = (self.Services.Workspace.CurrentCamera and self.Services.Workspace.CurrentCamera.ViewportSize) or Vector2.new(1280, 720)

    local targetX = anchorPos.X - popW - 8
    if targetX < 12 then
        targetX = math.min(vpSize.X - popW - 12, anchorPos.X + anchorSize.X + 8)
    end
    local targetY = math.clamp(anchorPos.Y - 12, 12, math.max(12, vpSize.Y - popH - 12))
    local cx, cy = targetX + popW * 0.5, targetY + popH * 0.5

    popup.Position = UDim2.fromOffset(cx, cy - 6)
    popup.BackgroundTransparency = 1
    self:Tween(popup, { Position = UDim2.fromOffset(cx, cy), BackgroundTransparency = 0 }, 0.16, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    self:Tween(popScale, { Scale = 1 }, 0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
end

function Hub:CreateColorPicker(parent, title, defaultColor, callback)
    local curColor = defaultColor or Color3.fromRGB(160, 60, 255)

    local row = Instance.new("Frame")
    row.Name = "ColorPicker_" .. title:gsub("%s+", "")
    row.Size = UDim2.new(1, 0, 0, 26)
    row.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
    row.BorderSizePixel = 0
    row.Parent = parent
    self:Corner(row, 6)
    self:Stroke(row, Color3.fromRGB(32, 32, 42), 1)

    local titleLbl = Instance.new("TextLabel")
    titleLbl.Position = UDim2.new(0, 10, 0, 0)
    titleLbl.Size = UDim2.new(1, -46, 1, 0)
    titleLbl.BackgroundTransparency = 1
    titleLbl.Font = Enum.Font.GothamMedium
    titleLbl.Text = title
    titleLbl.TextColor3 = self.Theme.TextDim
    titleLbl.TextSize = 11
    titleLbl.TextXAlignment = Enum.TextXAlignment.Left
    titleLbl.TextTruncate = Enum.TextTruncate.AtEnd
    titleLbl.Parent = row

    local swatchBtn = Instance.new("TextButton")
    swatchBtn.Name = "Swatch"
    swatchBtn.Size = UDim2.fromOffset(16, 16)
    swatchBtn.Position = UDim2.new(1, -24, 0.5, -8)
    swatchBtn.BackgroundColor3 = curColor
    swatchBtn.Text = ""
    swatchBtn.AutoButtonColor = false
    swatchBtn.Parent = row
    self:Corner(swatchBtn, 4)
    local swStroke = self:Stroke(swatchBtn, Color3.fromRGB(255, 255, 255), 1)
    swStroke.Transparency = 0.65

    swatchBtn.MouseEnter:Connect(function()
        self:Tween(swStroke, { Transparency = 0.15 }, 0.14)
    end)
    swatchBtn.MouseLeave:Connect(function()
        self:Tween(swStroke, { Transparency = 0.65 }, 0.14)
    end)
    swatchBtn.MouseButton1Click:Connect(function()
        self:PlayUISound()
        self:OpenColorPopup(title, defaultColor, curColor, function(newCol)
            curColor = newCol
            swatchBtn.BackgroundColor3 = newCol
            if callback then callback(newCol) end
        end, swatchBtn)
    end)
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
    arrowLbl.TextSize = 8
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
        if self.CloseColorPopup then self:CloseColorPopup() end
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
            self:PlayUISound()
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
                self:PlayUISound()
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
        self:PlayUISound()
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
        self:PlayUISound()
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
        if self.CloseColorPopup then pcall(function() self:CloseColorPopup() end) end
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

    local gi = self.State.ActiveGearIcon
    if gi then
        self.State.ActiveGearIcon = nil
        pcall(function() self:Tween(gi, { Rotation = 0 }, 0.25) end)
    end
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
    if self.CloseColorPopup then self:CloseColorPopup() end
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
        self:PlayUISound()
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
    hdrIcon.Image = Icons.Settings or "rbxassetid://10734950309"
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
        self:PlayUISound()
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
        self:PlayUISound()
        self.Config.FeatureKeybindModes = self.Config.FeatureKeybindModes or {}
        self.Config.FeatureKeybindModes[regKey] = "Toggle"
        updateModeVisuals()
        if self.UpdateKeybindsHUD then self:UpdateKeybindsHUD() end
        self:SaveConfig("Default")
    end)
    holdBtn.MouseButton1Click:Connect(function()
        self:PlayUISound()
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
            keyBtn.Text = "[ " .. self:FormatKeyName(curKey) .. " ]"
            keyBtn.TextColor3 = Color3.fromRGB(245, 245, 255)
        else
            keyBtn.Text = "[ None ]"
            keyBtn.TextColor3 = Color3.fromRGB(130, 135, 150)
        end
    end
    updateKeyVisual()

    keyBtn.MouseButton1Click:Connect(function()
        self:PlayUISound()
        self.State.IsListeningPopup = true
        self.Config.IsListeningKeybind = regKey
        keyBtn.Text = "[ ... ]"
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
            self:PlayUISound()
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
            self:PlayUISound()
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
        self:PlayUISound()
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
            scale.Scale = 0.85
            self:Tween(scale, { Scale = 1.0 }, 0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        end
        self:Tween(hud, { BackgroundTransparency = 0.25 }, 0.2)
    else
        if scale then
            local tw = self:Tween(scale, { Scale = 0.85 }, 0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
            self:Tween(hud, { BackgroundTransparency = 1 }, 0.18)
            tw.Completed:Connect(function()
                if not self.Config.Toggles.KeybindsHUD then
                    hud.Visible = false
                end
            end)
        else
            hud.Visible = false
        end
    end
end

function Hub:SetupKeybindsHUD()
    if self.State.KeybindsHUD then
        pcall(function() self.State.KeybindsHUD:Destroy() end)
        self.State.KeybindsHUD = nil
    end
    local screen = self.State.Gui
    if not screen then return end

    local hud = Instance.new("Frame")
    hud.Name = "DynamicKeybindsHUD"
    hud.Size = UDim2.new(0, 224, 0, 0)
    hud.AutomaticSize = Enum.AutomaticSize.Y
    hud.Position = UDim2.new(0, 20, 0, 220)
    hud.BackgroundColor3 = Color3.fromRGB(13, 14, 21)
    hud.BackgroundTransparency = 0.18
    hud.BorderSizePixel = 0
    hud.ZIndex = 2
    hud.Visible = self.Config.Toggles.KeybindsHUD or false
    hud.Parent = screen
    self.State.KeybindsHUD = hud

    self:Corner(hud, 8)
    self:Stroke(hud, Color3.fromRGB(45, 50, 70), 1)

    local hudShadow = Instance.new("ImageLabel")
    hudShadow.Name = "HUDShadow"
    hudShadow.AnchorPoint = Vector2.new(0.5, 0.5)
    hudShadow.Position = UDim2.new(0.5, 0, 0.5, 0)
    hudShadow.Size = UDim2.new(1, 26, 1, 26)
    hudShadow.BackgroundTransparency = 1
    hudShadow.Image = "rbxassetid://6014261993"
    hudShadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
    hudShadow.ImageTransparency = 0.5
    hudShadow.ScaleType = Enum.ScaleType.Slice
    hudShadow.SliceCenter = Rect.new(49, 49, 450, 450)
    hudShadow.ZIndex = 1
    hudShadow.Parent = hud

    local hudScale = Instance.new("UIScale")
    hudScale.Name = "HUDScale"
    hudScale.Scale = 1.0
    hudScale.Parent = hud

    local header = Instance.new("Frame")
    header.Name = "Header"
    header.Size = UDim2.new(1, 0, 0, 30)
    header.BackgroundTransparency = 1
    header.ZIndex = 3
    header.Parent = hud

    local titleLbl = Instance.new("TextLabel")
    titleLbl.Position = UDim2.new(0, 12, 0, 0)
    titleLbl.Size = UDim2.new(1, -24, 1, 0)
    titleLbl.BackgroundTransparency = 1
    titleLbl.Font = Enum.Font.GothamBold
    titleLbl.Text = "KEYBINDS"
    titleLbl.TextColor3 = Color3.fromRGB(240, 242, 255)
    titleLbl.TextSize = 10
    titleLbl.TextXAlignment = Enum.TextXAlignment.Left
    titleLbl.ZIndex = 4
    titleLbl.Parent = header

    local hDiv = Instance.new("Frame")
    hDiv.Size = UDim2.new(1, -16, 0, 1)
    hDiv.Position = UDim2.new(0, 8, 1, -1)
    hDiv.BackgroundColor3 = Color3.fromRGB(50, 56, 78)
    hDiv.BorderSizePixel = 0
    hDiv.ZIndex = 3
    hDiv.Parent = header

    local hDivGrad = Instance.new("UIGradient")
    hDivGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.8),
        NumberSequenceKeypoint.new(0.5, 0),
        NumberSequenceKeypoint.new(1, 0.8)
    })
    hDivGrad.Parent = hDiv

    local itemsHolder = Instance.new("Frame")
    itemsHolder.Name = "ItemsHolder"
    itemsHolder.Position = UDim2.new(0, 0, 0, 32)
    itemsHolder.Size = UDim2.new(1, 0, 0, 0)
    itemsHolder.AutomaticSize = Enum.AutomaticSize.Y
    itemsHolder.BackgroundTransparency = 1
    itemsHolder.ZIndex = 3
    itemsHolder.Parent = hud
    self.State.KeybindsHUDItems = itemsHolder

    local listLayout = Instance.new("UIListLayout")
    listLayout.SortOrder = Enum.SortOrder.LayoutOrder
    listLayout.Padding = UDim.new(0, 4)
    listLayout.Parent = itemsHolder

    local pad = Instance.new("UIPadding")
    pad.PaddingLeft = UDim.new(0, 8)
    pad.PaddingRight = UDim.new(0, 8)
    pad.PaddingBottom = UDim.new(0, 8)
    pad.PaddingTop = UDim.new(0, 4)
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
            hud.Position = UDim2.new(
                drag.Pos.X.Scale,
                drag.Pos.X.Offset + delta.X,
                drag.Pos.Y.Scale,
                drag.Pos.Y.Offset + delta.Y
            )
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
        if child:IsA("GuiObject") and not child:IsA("UIListLayout") and not child:IsA("UIPadding") then
            child:Destroy()
        end
    end

    local binds = {}
    for featKey, code in pairs(self.Config.FeatureKeybinds or {}) do
        if code and typeof(code) == "EnumItem" and code ~= Enum.KeyCode.Unknown then
            local mode = (self.Config.FeatureKeybindModes and self.Config.FeatureKeybindModes[featKey]) or "Toggle"
            table.insert(binds, {
                Key = featKey,
                Code = code,
                Mode = mode,
                Title = (self.FeatureTitles and self.FeatureTitles[featKey]) or featKey
            })
        end
    end

    table.sort(binds, function(a, b)
        return a.Title:lower() < b.Title:lower()
    end)

    if #binds == 0 then
        local emptyBox = Instance.new("Frame")
        emptyBox.Size = UDim2.new(1, 0, 0, 36)
        emptyBox.BackgroundColor3 = Color3.fromRGB(16, 18, 25)
        emptyBox.BackgroundTransparency = 0.5
        emptyBox.ZIndex = 4
        emptyBox.Parent = holder
        self:Corner(emptyBox, 6)
        self:Stroke(emptyBox, Color3.fromRGB(34, 38, 52), 1)

        local emptyLbl = Instance.new("TextLabel")
        emptyLbl.Size = UDim2.new(1, 0, 0, 18)
        emptyLbl.Position = UDim2.new(0, 0, 0, 2)
        emptyLbl.BackgroundTransparency = 1
        emptyLbl.Font = Enum.Font.GothamMedium
        emptyLbl.Text = "No active keybinds"
        emptyLbl.TextColor3 = Color3.fromRGB(140, 145, 165)
        emptyLbl.TextSize = 10
        emptyLbl.ZIndex = 5
        emptyLbl.Parent = emptyBox

        local emptySub = Instance.new("TextLabel")
        emptySub.Size = UDim2.new(1, 0, 0, 14)
        emptySub.Position = UDim2.new(0, 0, 0, 18)
        emptySub.BackgroundTransparency = 1
        emptySub.Font = Enum.Font.Gotham
        emptySub.Text = "Press ⚙ on any toggle to bind"
        emptySub.TextColor3 = Color3.fromRGB(90, 95, 115)
        emptySub.TextSize = 8
        emptySub.ZIndex = 5
        emptySub.Parent = emptyBox
        return
    end

    for idx, item in ipairs(binds) do
        local featKey = item.Key
        local curState = self.Config.Toggles[featKey]
        if curState == nil then
            curState = self.Config.Toggles[featKey:gsub("[^%w]", "")] or false
        end

        local row = Instance.new("Frame")
        row.Size = UDim2.new(1, 0, 0, 28)
        row.BackgroundColor3 = Color3.fromRGB(18, 20, 29)
        row.BackgroundTransparency = 0.35
        row.LayoutOrder = idx
        row.ZIndex = 4
        row.Parent = holder
        self:Corner(row, 6)
        local rowStroke = self:Stroke(row, Color3.fromRGB(38, 42, 60), 1)

        row.MouseEnter:Connect(function()
            self:Tween(row, { BackgroundColor3 = Color3.fromRGB(24, 27, 40) }, 0.15)
            self:Tween(rowStroke, { Color = Color3.fromRGB(58, 66, 92) }, 0.15)
        end)
        row.MouseLeave:Connect(function()
            self:Tween(row, { BackgroundColor3 = Color3.fromRGB(18, 20, 29) }, 0.15)
            self:Tween(rowStroke, { Color = Color3.fromRGB(38, 42, 60) }, 0.15)
        end)

        local keyBadge = Instance.new("Frame")
        keyBadge.Size = UDim2.new(0, 26, 0, 18)
        keyBadge.Position = UDim2.new(0, 6, 0.5, -9)
        keyBadge.BackgroundColor3 = Color3.fromRGB(26, 29, 42)
        keyBadge.ZIndex = 5
        keyBadge.Parent = row
        self:Corner(keyBadge, 4)
        self:Stroke(keyBadge, Color3.fromRGB(52, 58, 82), 1)

        local keyLbl = Instance.new("TextLabel")
        keyLbl.Size = UDim2.new(1, 0, 1, 0)
        keyLbl.BackgroundTransparency = 1
        keyLbl.Font = Enum.Font.GothamBold
        keyLbl.Text = self:FormatKeyName(item.Code)
        keyLbl.TextColor3 = Color3.fromRGB(245, 245, 255)
        keyLbl.TextSize = 9
        keyLbl.ZIndex = 6
        keyLbl.Parent = keyBadge

        local isHold = (item.Mode == "Hold")
        if isHold then
            local holdTag = Instance.new("Frame")
            holdTag.Size = UDim2.new(0, 32, 0, 14)
            holdTag.Position = UDim2.new(1, -74, 0.5, -7)
            holdTag.BackgroundColor3 = Color3.fromRGB(30, 30, 46)
            holdTag.ZIndex = 5
            holdTag.Parent = row
            self:Corner(holdTag, 3)
            self:Stroke(holdTag, Color3.fromRGB(60, 58, 88), 1)

            local holdLbl = Instance.new("TextLabel")
            holdLbl.Size = UDim2.new(1, 0, 1, 0)
            holdLbl.BackgroundTransparency = 1
            holdLbl.Font = Enum.Font.GothamBold
            holdLbl.Text = "HOLD"
            holdLbl.TextColor3 = Color3.fromRGB(185, 180, 225)
            holdLbl.TextSize = 8
            holdLbl.ZIndex = 6
            holdLbl.Parent = holdTag
        end

        local nameLbl = Instance.new("TextLabel")
        nameLbl.Position = UDim2.new(0, 38, 0, 0)
        nameLbl.Size = isHold and UDim2.new(1, -116, 1, 0) or UDim2.new(1, -80, 1, 0)
        nameLbl.BackgroundTransparency = 1
        nameLbl.Font = Enum.Font.GothamMedium
        nameLbl.Text = item.Title
        nameLbl.TextColor3 = curState and Color3.fromRGB(245, 245, 255) or Color3.fromRGB(150, 155, 170)
        nameLbl.TextSize = 10
        nameLbl.TextXAlignment = Enum.TextXAlignment.Left
        nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
        nameLbl.ZIndex = 5
        nameLbl.Parent = row

        local switch = Instance.new("TextButton")
        switch.Size = UDim2.new(0, 32, 0, 16)
        switch.Position = UDim2.new(1, -38, 0.5, -8)
        switch.BackgroundColor3 = curState and self.Theme.Accent or Color3.fromRGB(32, 34, 46)
        switch.Text = ""
        switch.AutoButtonColor = false
        switch.ZIndex = 5
        switch.Parent = row
        self:Corner(switch, 8)

        local knob = Instance.new("Frame")
        knob.Size = UDim2.new(0, 12, 0, 12)
        knob.Position = curState and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6)
        knob.BackgroundColor3 = curState and Color3.fromRGB(20, 22, 30) or Color3.fromRGB(210, 215, 225)
        knob.ZIndex = 6
        knob.Parent = switch
        self:Corner(knob, 6)

        local function animateSwitch(newState)
            local targetBg = newState and self.Theme.Accent or Color3.fromRGB(32, 34, 46)
            local targetPos = newState and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6)
            local targetKnobCol = newState and Color3.fromRGB(20, 22, 30) or Color3.fromRGB(210, 215, 225)
            local targetTextCol = newState and Color3.fromRGB(245, 245, 255) or Color3.fromRGB(150, 155, 170)

            self:Tween(switch, { BackgroundColor3 = targetBg }, 0.2)
            self:Tween(knob, { Position = targetPos, BackgroundColor3 = targetKnobCol }, 0.2)
            self:Tween(nameLbl, { TextColor3 = targetTextCol }, 0.2)
        end

        self.HudSwitchUpdaters[featKey] = animateSwitch
        local cleanKey = featKey:gsub("[^%w]", "")
        if cleanKey ~= "" then
            self.HudSwitchUpdaters[cleanKey] = animateSwitch
        end
        if item.Title and item.Title ~= "" then
            self.HudSwitchUpdaters[item.Title] = animateSwitch
            local cleanTitle = item.Title:gsub("[^%w]", "")
            if cleanTitle ~= "" then
                self.HudSwitchUpdaters[cleanTitle] = animateSwitch
            end
        end

        switch.MouseButton1Click:Connect(function()
            local toggleFn = self.Controls.Toggles[featKey] or self.Controls.Toggles[featKey:gsub("[^%w]", "")]
            if toggleFn then
                local nextState = not (self.Config.Toggles[featKey] or false)
                self:PlayUISound()
                animateSwitch(nextState)
                toggleFn(nextState, true)
            end
        end)
    end
end
-- ================= LOOTY SANDS TABS =================
function Hub:BuildCombatTab(container)
    local left, right = self:CreateDualColumnPage(container)

    local sAim = self:CreateSection(left, "Aimbot")
    self:CreateToggle(sAim, "Aimbot", self.Config.Toggles.Aimbot, function(v)
        self.Config.Toggles.Aimbot = v; self:SaveConfig("Default")
    end, "Aimbot")
    self:CreateToggle(sAim, "Trigger Bot", self.Config.Toggles.TriggerBot, function(v)
        self.Config.Toggles.TriggerBot = v; self:SaveConfig("Default")
    end, "TriggerBot")
    self:CreateToggle(sAim, "Hold Key", self.Config.Toggles.AimbotHoldRMB, function(v)
        self.Config.Toggles.AimbotHoldRMB = v; self:SaveConfig("Default")
    end, "AimbotHoldRMB")
    self:CreateKeybind(sAim, "Aimbot Key", self.Config.AimbotKey, function(key)
        self.Config.AimbotKey = key; self:SaveConfig("Default")
    end, "AimbotKey")
    self:CreateToggle(sAim, "Wallcheck", self.Config.Toggles.AimbotWallcheck, function(v)
        self.Config.Toggles.AimbotWallcheck = v; self:SaveConfig("Default")
    end, "AimbotWallcheck")
    self:CreateToggle(sAim, "Team Check (Police Only)", self.Config.Toggles.AimbotTeamCheck, function(v)
        self.Config.Toggles.AimbotTeamCheck = v; self:SaveConfig("Default")
    end, "AimbotTeamCheck")
    self:CreateToggle(sAim, "Party Check", self.Config.Toggles.AimbotPartyCheck, function(v)
        self.Config.Toggles.AimbotPartyCheck = v; self:SaveConfig("Default")
    end, "AimbotPartyCheck")
    self:CreateToggle(sAim, "Ignore Knocked", self.Config.Toggles.AimbotIgnoreKnocked, function(v)
        self.Config.Toggles.AimbotIgnoreKnocked = v; self:SaveConfig("Default")
    end, "AimbotIgnoreKnocked")
    self:CreateToggle(sAim, "Ignore Arrested", self.Config.Toggles.AimbotIgnoreArrested, function(v)
        self.Config.Toggles.AimbotIgnoreArrested = v; self:SaveConfig("Default")
    end, "AimbotIgnoreArrested")
    self:CreateToggle(sAim, "Ignore Civilians", self.Config.Toggles.AimbotIgnoreCivilians, function(v)
        self.Config.Toggles.AimbotIgnoreCivilians = v; self:SaveConfig("Default")
    end, "AimbotIgnoreCivilians")
    self:CreateSlider(sAim, "Aimbot FOV", 40, 400, self.Config.Values.AimbotFOV, "px", function(v)
        self.Config.Values.AimbotFOV = v; self:SaveConfig("Default")
    end, "AimbotFOV")
    self:CreateSlider(sAim, "Smoothness", 1, 15, self.Config.Values.AimbotSmooth, "", function(v)
        self.Config.Values.AimbotSmooth = v; self:SaveConfig("Default")
    end, "AimbotSmooth")

    local sSilent = self:CreateSection(right, "Silent Aim")
    self:CreateToggle(sSilent, "Silent Aim", self.Config.Toggles.SilentAim, function(v)
        self.Config.Toggles.SilentAim = v; self:SaveConfig("Default")
    end, "SilentAim")
    self:CreateToggle(sSilent, "360° Silent Aim", self.Config.Toggles.SilentAim360, function(v)
        self.Config.Toggles.SilentAim360 = v; self:SaveConfig("Default")
    end, "SilentAim360")
    self:CreateToggle(sSilent, "Corner Wallbang", self.Config.Toggles.CornerWallbang, function(v)
        self.Config.Toggles.CornerWallbang = v; self:SaveConfig("Default")
    end, "CornerWallbang")
    self:CreateToggle(sSilent, "Auto Shot", self.Config.Toggles.AutoShot, function(v)
        self.Config.Toggles.AutoShot = v; self:SaveConfig("Default")
    end, "AutoShot")
    self:CreateDropdown(sSilent, "Target Part", { "Head", "Body" }, self.Config.Values.SilentPart, function(v)
        self.Config.Values.SilentPart = v; self:SaveConfig("Default")
    end, "SilentPart")
    self:CreateToggle(sSilent, "Silent Wallcheck", self.Config.Toggles.SilentWallcheck, function(v)
        self.Config.Toggles.SilentWallcheck = v; self:SaveConfig("Default")
    end, "SilentWallcheck")
    self:CreateToggle(sSilent, "Team Check (Police Only)", self.Config.Toggles.SilentTeamCheck, function(v)
        self.Config.Toggles.SilentTeamCheck = v; self:SaveConfig("Default")
    end, "SilentTeamCheck")
    self:CreateToggle(sSilent, "Party Check", self.Config.Toggles.SilentPartyCheck, function(v)
        self.Config.Toggles.SilentPartyCheck = v; self:SaveConfig("Default")
    end, "SilentPartyCheck")
    self:CreateToggle(sSilent, "Ignore Knocked", self.Config.Toggles.IgnoreKnocked, function(v)
        self.Config.Toggles.IgnoreKnocked = v; self:SaveConfig("Default")
    end, "IgnoreKnocked")
    self:CreateToggle(sSilent, "Ignore Arrested", self.Config.Toggles.IgnoreArrested, function(v)
        self.Config.Toggles.IgnoreArrested = v; self:SaveConfig("Default")
    end, "IgnoreArrested")
    self:CreateToggle(sSilent, "Ignore Civilians", self.Config.Toggles.SilentIgnoreCivilians, function(v)
        self.Config.Toggles.SilentIgnoreCivilians = v; self:SaveConfig("Default")
    end, "SilentIgnoreCivilians")
    self:CreateSlider(sSilent, "Silent FOV", 40, 500, self.Config.Values.SilentFOV, "px", function(v)
        self.Config.Values.SilentFOV = v; self:SaveConfig("Default")
    end, "SilentFOV")
end

function Hub:BuildVisualTab(container)
    local subDefs = {
        { Key = "ESP",    Title = "ESP",    Order = 1 },
        { Key = "World",  Title = "World",  Order = 2 },
        { Key = "Chams",  Title = "Chams",  Order = 3 },
        { Key = "Arrows", Title = "Arrows", Order = 4 },
    }
    local subCount = #subDefs
    local ACTIVE_TEXT = Color3.fromRGB(18, 18, 24)

    local subBar = Instance.new("Frame")
    subBar.Name = "VisualSubTabs"
    subBar.Size = UDim2.new(1, 0, 0, 38)
    subBar.BackgroundColor3 = Color3.fromRGB(14, 14, 19)
    subBar.BorderSizePixel = 0
    subBar.LayoutOrder = 1
    subBar.Parent = container
    self:Corner(subBar, 10)
    self:Stroke(subBar, self.Theme.Border, 1)

    local track = Instance.new("Frame")
    track.Name = "Track"
    track.Size = UDim2.new(1, -8, 1, -8)
    track.Position = UDim2.new(0, 4, 0, 4)
    track.BackgroundTransparency = 1
    track.Parent = subBar

    local indicator = Instance.new("Frame")
    indicator.Name = "Indicator"
    indicator.Size = UDim2.new(1 / subCount, -4, 1, 0)
    indicator.Position = UDim2.new(0, 2, 0, 0)
    indicator.BackgroundColor3 = self.Theme.Accent
    indicator.BorderSizePixel = 0
    indicator.ZIndex = 1
    indicator.Parent = track
    self:Corner(indicator, 7)
    local indGrad = Instance.new("UIGradient")
    indGrad.Rotation = 90
    indGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(205, 208, 222)),
    })
    indGrad.Parent = indicator

    local subPages = {}
    local subButtons = {}
    local subIndexOf = {}
    local currentSub = nil
    local indicatorPlaced = false

    local function selectVisualSubTab(key)
        currentSub = key
        if self.CloseColorPopup then pcall(function() self:CloseColorPopup() end) end
        if self.CloseDropdownPopup then pcall(function() self:CloseDropdownPopup() end) end
        for k, pageFrame in pairs(subPages) do
            pageFrame.Visible = (k == key)
        end
        local idx = subIndexOf[key] or 1
        local target = UDim2.new((idx - 1) / subCount, 2, 0, 0)
        if indicatorPlaced then
            self:Tween(indicator, { Position = target }, 0.28, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
        else
            indicator.Position = target
            indicatorPlaced = true
        end
        for k, info in pairs(subButtons) do
            local active = (k == key)
            self:Tween(info.btn, {
                TextColor3 = active and ACTIVE_TEXT or self.Theme.TextMuted,
            }, 0.2)
        end
        if container and container:IsA("ScrollingFrame") then
            container.CanvasPosition = Vector2.new(0, 0)
        end
    end

    for i, def in ipairs(subDefs) do
        local btn = Instance.new("TextButton")
        btn.Name = "SubTab_" .. def.Key
        btn.Size = UDim2.new(1 / subCount, -4, 1, 0)
        btn.Position = UDim2.new((i - 1) / subCount, 2, 0, 0)
        btn.BackgroundTransparency = 1
        btn.BorderSizePixel = 0
        btn.AutoButtonColor = false
        btn.Font = Enum.Font.GothamBold
        btn.Text = def.Title
        btn.TextColor3 = self.Theme.TextMuted
        btn.TextSize = 12
        btn.ZIndex = 2
        btn.Parent = track

        local pageFrame = Instance.new("Frame")
        pageFrame.Name = "SubPage_" .. def.Key
        pageFrame.Size = UDim2.new(1, 0, 0, 0)
        pageFrame.AutomaticSize = Enum.AutomaticSize.Y
        pageFrame.BackgroundTransparency = 1
        pageFrame.Visible = false
        pageFrame.LayoutOrder = 2
        pageFrame.Parent = container

        subPages[def.Key] = pageFrame
        subButtons[def.Key] = { btn = btn }
        subIndexOf[def.Key] = i

        btn.MouseEnter:Connect(function()
            if currentSub ~= def.Key then
                self:Tween(btn, { TextColor3 = self.Theme.TextDim }, 0.12)
            end
        end)
        btn.MouseLeave:Connect(function()
            if currentSub ~= def.Key then
                self:Tween(btn, { TextColor3 = self.Theme.TextMuted }, 0.12)
            end
        end)
        btn.MouseButton1Click:Connect(function()
            if currentSub ~= def.Key then
                self:PlayUISound()
                selectVisualSubTab(def.Key)
            end
        end)
    end

    -- 1) ESP
    local espLeft, espRight = self:CreateDualColumnPage(subPages["ESP"])
    local sEsp = self:CreateSection(espLeft, "ESP")
    self:CreateToggle(sEsp, "Player ESP", self.Config.Toggles.ESP_Players, function(v)
        self.Config.Toggles.ESP_Players = v; self:SaveConfig("Default")
    end, "ESP_Players")
    self:CreateToggle(sEsp, "Skeleton ESP", self.Config.Toggles.ESP_Skeleton, function(v)
        self.Config.Toggles.ESP_Skeleton = v; self:SaveConfig("Default")
    end, "ESP_Skeleton")
    self:CreateToggle(sEsp, "Loot ESP", self.Config.Toggles.ESP_Loot, function(v)
        self.Config.Toggles.ESP_Loot = v; self:SaveConfig("Default")
    end, "ESP_Loot")
    self:CreateToggle(sEsp, "Death Bag ESP", self.Config.Toggles.ESP_DeathBags, function(v)
        self.Config.Toggles.ESP_DeathBags = v; self:SaveConfig("Default")
    end, "ESP_DeathBags")
    self:CreateToggle(sEsp, "Sell / Fence ESP", self.Config.Toggles.ESP_Fence, function(v)
        self.Config.Toggles.ESP_Fence = v; self:SaveConfig("Default")
    end, "ESP_Fence")
    self:CreateToggle(sEsp, "Vehicle ESP", self.Config.Toggles.ESP_Vehicles, function(v)
        self.Config.Toggles.ESP_Vehicles = v; self:SaveConfig("Default")
    end, "ESP_Vehicles")
    self:CreateSlider(sEsp, "ESP Max Distance", 25, 1000, self.Config.Values.ESP_MaxDist or 300, "m", function(v)
        self.Config.Values.ESP_MaxDist = v; self:SaveConfig("Default")
    end, "ESP_MaxDist")

    local sInd = self:CreateSection(espLeft, "Indicators")
    self:CreateToggle(sInd, "Target Line", self.Config.Toggles.TargetLine, function(v)
        self.Config.Toggles.TargetLine = v; self:SaveConfig("Default")
    end, "TargetLine", nil, nil, {
        key = "TargetLineColor",
        title = "Target Line Color",
        default = Color3.fromRGB(255, 85, 110),
        callback = function(col)
            self.Config.Values.TargetLineColor = col; self:SaveConfig("Default")
        end,
    })
    self:CreateToggle(sInd, "Bullet Tracers", self.Config.Toggles.BulletTracers, function(v)
        self.Config.Toggles.BulletTracers = v; self:SaveConfig("Default")
    end, "BulletTracers", nil, nil, {
        key = "BulletTracerColor",
        title = "Bullet Tracer Color",
        default = Color3.fromRGB(130, 175, 255),
        callback = function(col)
            self.Config.Values.BulletTracerColor = col; self:SaveConfig("Default")
        end,
    })
    self:CreateSlider(sInd, "Bullet Tracer Lifetime", 1, 10, self.Config.Values.BulletTracerLife or 1, "s", function(v)
        self.Config.Values.BulletTracerLife = v; self:SaveConfig("Default")
    end, "BulletTracerLife")

    local sEffects = self:CreateSection(espRight, "Effects")
    self:CreateToggle(sEffects, "Kill Effect", self.Config.Toggles.KillEffect, function(v)
        self.Config.Toggles.KillEffect = v; self:SaveConfig("Default")
    end, "KillEffect", nil, nil, {
        key = "KillEffectColor",
        title = "Kill Effect Color",
        default = Color3.fromRGB(160, 120, 255),
        callback = function(col)
            self.Config.Values.KillEffectColor = col; self:SaveConfig("Default")
        end,
    })
    self:CreateDropdown(sEffects, "Kill Effect Type", { "Lightning", "Explosion", "Soul", "Beams" }, self.Config.Values.KillEffectType or "Lightning", function(v)
        self.Config.Values.KillEffectType = v; self:SaveConfig("Default")
    end, "KillEffectType")

    local sSounds = self:CreateSection(espRight, "Sounds")
    self:CreateToggle(sSounds, "Hit Sound", self.Config.Toggles.HitSound, function(v)
        self.Config.Toggles.HitSound = v; self:SaveConfig("Default")
    end, "HitSound")
    self:CreateDropdown(sSounds, "Hit Sound Type", { "Neverlose", "Skeet", "Bell", "Bubble", "Rust", "Revolver", "UwU", "COD Hitmarker" }, self.Config.Values.HitSoundType or "Neverlose", function(v)
        self.Config.Values.HitSoundType = v; self:SaveConfig("Default")
        if self.PreviewHitSound then pcall(self.PreviewHitSound) end
    end, "HitSoundType")
    self:CreateSlider(sSounds, "Hit Sound Volume", 1, 10, self.Config.Values.HitSoundVolume or 5, "", function(v)
        self.Config.Values.HitSoundVolume = v; self:SaveConfig("Default")
    end, "HitSoundVolume")
    self:CreateToggle(sSounds, "Kill Sound", self.Config.Toggles.KillSound, function(v)
        self.Config.Toggles.KillSound = v; self:SaveConfig("Default")
    end, "KillSound")
    self:CreateDropdown(sSounds, "Kill Sound Type", { "Neverlose", "Skeet", "Bell", "Bubble", "Rust", "Revolver", "UwU", "COD Hitmarker" }, self.Config.Values.KillSoundType or "Bell", function(v)
        self.Config.Values.KillSoundType = v; self:SaveConfig("Default")
        if self.PreviewKillSound then pcall(self.PreviewKillSound) end
    end, "KillSoundType")
    self:CreateSlider(sSounds, "Kill Sound Volume", 1, 10, self.Config.Values.KillSoundVolume or 6, "", function(v)
        self.Config.Values.KillSoundVolume = v; self:SaveConfig("Default")
    end, "KillSoundVolume")

    -- 2) World
    local worldLeft, worldRight = self:CreateDualColumnPage(subPages["World"])
    local sWorldTime = self:CreateSection(worldLeft, "Time")
    self:CreateToggle(sWorldTime, "Custom Time of Day", self.Config.Toggles.CustomTime, function(v)
        self.Config.Toggles.CustomTime = v; self:SaveConfig("Default")
    end, "CustomTime")
    self:CreateSlider(sWorldTime, "Time of Day", 0, 24, self.Config.Values.TimeOfDay or 14, "h", function(v)
        self.Config.Values.TimeOfDay = v; self:SaveConfig("Default")
    end, "TimeOfDay")

    local sWorldSky = self:CreateSection(worldLeft, "Sky")
    self:CreateToggle(sWorldSky, "Custom Sky", self.Config.Toggles.CustomSky, function(v)
        self.Config.Toggles.CustomSky = v
        if v then
            if self.ApplySkybox then self:ApplySkybox(self.Config.Values.SkyboxPreset or "Purple") end
        else
            if self.RestoreSkybox then self:RestoreSkybox() end
        end
        self:SaveConfig("Default")
    end, "CustomSky")
    self:CreateDropdown(sWorldSky, "Skybox Preset", { "Purple", "Red night", "Blossom", "Jungle", "Foggy", "Storm", "Twilight", "Sunset Gradient", "Galaxy", "Anime" }, self.Config.Values.SkyboxPreset or "Purple", function(v)
        self.Config.Values.SkyboxPreset = v
        if self.Config.Toggles.CustomSky and self.ApplySkybox then
            self:ApplySkybox(v)
        end
        self:SaveConfig("Default")
    end, "SkyboxPreset")

    local sWorldCam = self:CreateSection(worldRight, "Camera")
    self:CreateToggle(sWorldCam, "Custom Camera FOV", self.Config.Toggles.CustomFOV, function(v)
        self.Config.Toggles.CustomFOV = v; self:SaveConfig("Default")
    end, "CustomFOV")
    self:CreateSlider(sWorldCam, "Camera FOV", 60, 120, self.Config.Values.CameraFOV or 80, "°", function(v)
        self.Config.Values.CameraFOV = v; self:SaveConfig("Default")
    end, "CameraFOV")

    -- 3) Chams
    local chamsLeft, chamsRight = self:CreateDualColumnPage(subPages["Chams"])
    local chamsStyles = { "ForceField", "Flat", "Chromatic", "Rainbow" }

    local sPlrChams = self:CreateSection(chamsLeft, "Player Chams")
    self:CreateToggle(sPlrChams, "Player Chams", self.Config.Toggles.Chams_Players, function(v)
        self.Config.Toggles.Chams_Players = v; self:SaveConfig("Default")
    end, "Chams_Players")

    local sVehChams = self:CreateSection(chamsLeft, "Vehicle Chams (Others)")
    self:CreateToggle(sVehChams, "Enable Vehicle Chams", self.Config.Toggles.Chams_Vehicles, function(v)
        self.Config.Toggles.Chams_Vehicles = v; self:SaveConfig("Default")
    end, "Chams_Vehicles", nil, nil, {
        key = "VehChamsFillColor",
        title = "Vehicle Chams Color",
        default = Color3.fromRGB(185, 150, 255),
        callback = function(col)
            self.Config.Values.VehChamsFillColor = col; self:SaveConfig("Default")
        end,
    })
    self:CreateToggle(sVehChams, "Always On Top", self.Config.Toggles.VehChamsAlwaysOnTop, function(v)
        self.Config.Toggles.VehChamsAlwaysOnTop = v; self:SaveConfig("Default")
    end, "VehChamsAlwaysOnTop")
    self:CreateDropdown(sVehChams, "Vehicle Style", chamsStyles, self.Config.Values.VehChamsStyle or "ForceField", function(v)
        self.Config.Values.VehChamsStyle = v; self:SaveConfig("Default")
    end, "VehChamsStyle")

    local sSelfChams = self:CreateSection(chamsRight, "Self Chams")
    self:CreateToggle(sSelfChams, "Enable Self Chams", self.Config.Toggles.SelfChams, function(v)
        self.Config.Toggles.SelfChams = v; self:SaveConfig("Default")
    end, "SelfChams", nil, nil, {
        key = "SelfChamsFillColor",
        title = "Self Chams Color",
        default = Color3.fromRGB(160, 60, 255),
        callback = function(col)
            self.Config.Values.SelfChamsFillColor = col; self:SaveConfig("Default")
        end,
    })
    self:CreateToggle(sSelfChams, "Always On Top", self.Config.Toggles.SelfChamsAlwaysOnTop, function(v)
        self.Config.Toggles.SelfChamsAlwaysOnTop = v; self:SaveConfig("Default")
    end, "SelfChamsAlwaysOnTop")
    self:CreateDropdown(sSelfChams, "Self Style", chamsStyles, self.Config.Values.SelfChamsStyle or "ForceField", function(v)
        self.Config.Values.SelfChamsStyle = v; self:SaveConfig("Default")
    end, "SelfChamsStyle")

    local sWeaponChams = self:CreateSection(chamsRight, "Weapon Chams")
    self:CreateToggle(sWeaponChams, "Enable Weapon Chams", self.Config.Toggles.WeaponChams, function(v)
        self.Config.Toggles.WeaponChams = v; self:SaveConfig("Default")
    end, "WeaponChams", nil, nil, {
        key = "WeaponChamsFillColor",
        title = "Weapon Chams Color",
        default = Color3.fromRGB(0, 235, 255),
        callback = function(col)
            self.Config.Values.WeaponChamsFillColor = col; self:SaveConfig("Default")
        end,
    })
    self:CreateToggle(sWeaponChams, "Always On Top", self.Config.Toggles.WeaponChamsAlwaysOnTop, function(v)
        self.Config.Toggles.WeaponChamsAlwaysOnTop = v; self:SaveConfig("Default")
    end, "WeaponChamsAlwaysOnTop")
    self:CreateDropdown(sWeaponChams, "Weapon Style", chamsStyles, self.Config.Values.WeaponChamsStyle or "ForceField", function(v)
        self.Config.Values.WeaponChamsStyle = v; self:SaveConfig("Default")
    end, "WeaponChamsStyle")

    local sCarChams = self:CreateSection(chamsLeft, "My Car Chams")
    self:CreateToggle(sCarChams, "Enable My Car Chams", self.Config.Toggles.MyCarChams, function(v)
        self.Config.Toggles.MyCarChams = v; self:SaveConfig("Default")
    end, "MyCarChams", nil, nil, {
        key = "MyCarChamsFillColor",
        title = "My Car Chams Color",
        default = Color3.fromRGB(80, 235, 255),
        callback = function(col)
            self.Config.Values.MyCarChamsFillColor = col; self:SaveConfig("Default")
        end,
    })
    self:CreateToggle(sCarChams, "Always On Top", self.Config.Toggles.MyCarChamsAlwaysOnTop, function(v)
        self.Config.Toggles.MyCarChamsAlwaysOnTop = v; self:SaveConfig("Default")
    end, "MyCarChamsAlwaysOnTop")
    self:CreateDropdown(sCarChams, "Car Style", chamsStyles, self.Config.Values.MyCarChamsStyle or "ForceField", function(v)
        self.Config.Values.MyCarChamsStyle = v; self:SaveConfig("Default")
    end, "MyCarChamsStyle")

    -- 4) Arrows
    local arrLeft, arrRight = self:CreateDualColumnPage(subPages["Arrows"])
    local sArrows = self:CreateSection(arrLeft, "Arrows")
    self:CreateToggle(sArrows, "Arrows", self.Config.Toggles.Arrows_Enabled, function(v)
        self.Config.Toggles.Arrows_Enabled = v; self:SaveConfig("Default")
    end, "Arrows_Enabled", nil, nil, {
        key = "Arrows_Color",
        title = "Arrow Color",
        default = Color3.fromRGB(255, 85, 110),
        callback = function(col)
            self.Config.Values.Arrows_Color = col; self:SaveConfig("Default")
        end,
    })
    self:CreateToggle(sArrows, "Only Off-Screen", self.Config.Toggles.Arrows_OnlyOffscreen, function(v)
        self.Config.Toggles.Arrows_OnlyOffscreen = v; self:SaveConfig("Default")
    end, "Arrows_OnlyOffscreen")
    self:CreateToggle(sArrows, "Show Police", self.Config.Toggles.Arrows_ShowPolice, function(v)
        self.Config.Toggles.Arrows_ShowPolice = v; self:SaveConfig("Default")
    end, "Arrows_ShowPolice")
    self:CreateToggle(sArrows, "Show Criminals", self.Config.Toggles.Arrows_ShowCriminals, function(v)
        self.Config.Toggles.Arrows_ShowCriminals = v; self:SaveConfig("Default")
    end, "Arrows_ShowCriminals")
    self:CreateToggle(sArrows, "Show Civilians", self.Config.Toggles.Arrows_ShowCivilians, function(v)
        self.Config.Toggles.Arrows_ShowCivilians = v; self:SaveConfig("Default")
    end, "Arrows_ShowCivilians")
    self:CreateToggle(sArrows, "Show Vehicles", self.Config.Toggles.Arrows_ShowVehicles, function(v)
        self.Config.Toggles.Arrows_ShowVehicles = v; self:SaveConfig("Default")
    end, "Arrows_ShowVehicles")

    local sArrowsStyle = self:CreateSection(arrRight, "Arrow Style & Range")
    self:CreateToggle(sArrowsStyle, "Show Nickname", self.Config.Toggles.Arrows_ShowName, function(v)
        self.Config.Toggles.Arrows_ShowName = v; self:SaveConfig("Default")
    end, "Arrows_ShowName")
    self:CreateToggle(sArrowsStyle, "Show Distance", self.Config.Toggles.Arrows_ShowDist, function(v)
        self.Config.Toggles.Arrows_ShowDist = v; self:SaveConfig("Default")
    end, "Arrows_ShowDist")
    self:CreateToggle(sArrowsStyle, "Color by Role", self.Config.Toggles.Arrows_ColorByRole, function(v)
        self.Config.Toggles.Arrows_ColorByRole = v; self:SaveConfig("Default")
    end, "Arrows_ColorByRole")
    self:CreateSlider(sArrowsStyle, "Max Distance", 25, 1000, self.Config.Values.Arrows_MaxDist or 250, "m", function(v)
        self.Config.Values.Arrows_MaxDist = v; self:SaveConfig("Default")
    end, "Arrows_MaxDist")
    self:CreateSlider(sArrowsStyle, "Crosshair Radius", 60, 450, self.Config.Values.Arrows_Radius or 180, "px", function(v)
        self.Config.Values.Arrows_Radius = v; self:SaveConfig("Default")
    end, "Arrows_Radius")
    self:CreateSlider(sArrowsStyle, "Arrow Size", 8, 28, self.Config.Values.Arrows_Size or 14, "", function(v)
        self.Config.Values.Arrows_Size = v; self:SaveConfig("Default")
    end, "Arrows_Size")

    selectVisualSubTab("ESP")
end

function Hub:BuildPlayerTab(container)
    local left, right = self:CreateDualColumnPage(container)

    local sMove = self:CreateSection(left, "Movement")
    self:CreateToggle(sMove, "Speed", self.Config.Toggles.PlayerSpeed, function(v)
        self.Config.Toggles.PlayerSpeed = v; self:SaveConfig("Default")
    end, "PlayerSpeed")
    self:CreateSlider(sMove, "WalkSpeed", 13, 42, self.Config.Values.PlayerSpeedValue, "", function(v)
        self.Config.Values.PlayerSpeedValue = v; self:SaveConfig("Default")
    end, "PlayerSpeedValue")
    self:CreateToggle(sMove, "Fly (Space / Q)", self.Config.Toggles.PlayerFly, function(v)
        self.Config.Toggles.PlayerFly = v; self:SaveConfig("Default")
    end, "PlayerFly")
    self:CreateSlider(sMove, "Fly Speed", 16, 150, self.Config.Values.PlayerFlySpeed or 50, "", function(v)
        self.Config.Values.PlayerFlySpeed = v; self:SaveConfig("Default")
    end, "PlayerFlySpeed")
    self:CreateToggle(sMove, "Jesus", self.Config.Toggles.PlayerWalkOnWater, function(v)
        self.Config.Toggles.PlayerWalkOnWater = v; self:SaveConfig("Default")
    end, "PlayerWalkOnWater")

    local sPhys = self:CreateSection(right, "Protection & Collision")
    self:CreateToggle(sPhys, "Noclip", self.Config.Toggles.PlayerNoclip, function(v)
        self.Config.Toggles.PlayerNoclip = v
        if self.ApplyAllRuntimeMods then self:ApplyAllRuntimeMods() end
        self:SaveConfig("Default")
    end, "PlayerNoclip")
    self:CreateToggle(sPhys, "No Fall / Exit Damage", self.Config.Toggles.NoFallDamage, function(v)
        self.Config.Toggles.NoFallDamage = v; self:SaveConfig("Default")
    end, "NoFallDamage")
    self:CreateToggle(sPhys, "Fake Lie (FE)", self.Config.Toggles.FakeLie, function(v)
        self.Config.Toggles.FakeLie = v; self:SaveConfig("Default")
    end, "FakeLie")
    self:CreateToggle(sPhys, "Spinbot (FE)", self.Config.Toggles.Spinbot, function(v)
        self.Config.Toggles.Spinbot = v; self:SaveConfig("Default")
    end, "Spinbot")
    self:CreateSlider(sPhys, "Spin Speed", 5, 60, self.Config.Values.SpinSpeed or 25, "", function(v)
        self.Config.Values.SpinSpeed = v; self:SaveConfig("Default")
    end, "SpinSpeed")
end

function Hub:BuildCarTab(container)
    local left, right = self:CreateDualColumnPage(container)

    local sPerf = self:CreateSection(left, "Performance")
    self:CreateToggle(sPerf, "Car Speed", self.Config.Toggles.CarSpeedMod, function(v)
        self.Config.Toggles.CarSpeedMod = v
        if self.ApplyAllRuntimeMods then self:ApplyAllRuntimeMods() end
        self:SaveConfig("Default")
    end, "CarSpeedMod")
    self:CreateSlider(sPerf, "Max Speed", 24, 38, math.min(self.Config.Values.CarVmax or 36, 38), "", function(v)
        self.Config.Values.CarVmax = v
        if self.ApplyAllRuntimeMods then self:ApplyAllRuntimeMods() end
        self:SaveConfig("Default")
    end, "CarVmax")
    self:CreateToggle(sPerf, "Max Handling", self.Config.Toggles.CarMaxHandling, function(v)
        self.Config.Toggles.CarMaxHandling = v
        if self.ApplyAllRuntimeMods then self:ApplyAllRuntimeMods() end
        self:SaveConfig("Default")
    end, "CarMaxHandling")
    self:CreateSlider(sPerf, "Handling", 1, 24, math.floor((self.Config.Values.CarHandling or 1.2) * 10), "", function(v)
        self.Config.Values.CarHandling = v / 10
        if self.ApplyAllRuntimeMods then self:ApplyAllRuntimeMods() end
        self:SaveConfig("Default")
    end, "CarHandling")
    self:CreateToggle(sPerf, "Anti-Shake", self.Config.Toggles.CarAntiShake, function(v)
        self.Config.Toggles.CarAntiShake = v
        if self.ApplyAllRuntimeMods then self:ApplyAllRuntimeMods() end
        self:SaveConfig("Default")
    end, "CarAntiShake")

    local sCtrl = self:CreateSection(right, "Control")
    self:CreateToggle(sCtrl, "Fast Exit", self.Config.Toggles.CarFastExit, function(v)
        self.Config.Toggles.CarFastExit = v; self:SaveConfig("Default")
    end, "CarFastExit")
    self:CreateKeybind(sCtrl, "Fast Exit Key", self.Config.CarFastExitKey, function(key)
        self.Config.CarFastExitKey = key; self:SaveConfig("Default")
    end, "CarFastExitKey")
    self:CreateToggle(sCtrl, "Anti-Void", self.Config.Toggles.CarAntiVoid, function(v)
        self.Config.Toggles.CarAntiVoid = v; self:SaveConfig("Default")
    end, "CarAntiVoid")
    self:CreateToggle(sCtrl, "Drive on Water", self.Config.Toggles.CarDriveOnWater, function(v)
        self.Config.Toggles.CarDriveOnWater = v; self:SaveConfig("Default")
    end, "CarDriveOnWater")
    self:CreateToggle(sCtrl, "Fast Stop", self.Config.Toggles.CarFastStop, function(v)
        self.Config.Toggles.CarFastStop = v; self:SaveConfig("Default")
    end, "CarFastStop")
    self:CreateKeybind(sCtrl, "Fast Stop Key", self.Config.CarFastStopKey, function(key)
        self.Config.CarFastStopKey = key; self:SaveConfig("Default")
    end, "CarFastStopKey")
    self:CreateToggle(sCtrl, "Car Noclip", self.Config.Toggles.CarNoclip, function(v)
        self.Config.Toggles.CarNoclip = v
        if self.ApplyAllRuntimeMods then self:ApplyAllRuntimeMods() end
        self:SaveConfig("Default")
    end, "CarNoclip")
    self:CreateToggle(sCtrl, "Car Fly (Shift / Q)", self.Config.Toggles.CarFly, function(v)
        self.Config.Toggles.CarFly = v; self:SaveConfig("Default")
    end, "CarFly")
    self:CreateSlider(sCtrl, "Fly Speed", 30, 115, math.min(self.Config.Values.CarFlySpeed or 80, 115), "", function(v)
        self.Config.Values.CarFlySpeed = v; self:SaveConfig("Default")
    end, "CarFlySpeed")
end

function Hub:BuildMiscTab(container)
    local left, right = self:CreateDualColumnPage(container)

    local sUtil = self:CreateSection(left, "Utility")
    self:CreateToggle(sUtil, "Anti-AFK", self.Config.Toggles.AntiAFK, function(v)
        self.Config.Toggles.AntiAFK = v; self:SaveConfig("Default")
    end, "AntiAFK")
    self:CreateToggle(sUtil, "FPS Boost", self.Config.Toggles.FPSBoost, function(v)
        self.Config.Toggles.FPSBoost = v
        if self.ApplyFPSBoost then self:ApplyFPSBoost(v) end
        self:SaveConfig("Default")
    end, "FPSBoost")
    self:CreateToggle(sUtil, "Instant Interact", self.Config.Toggles.InstantInteract, function(v)
        self.Config.Toggles.InstantInteract = v
        if self.ApplyAllRuntimeMods then self:ApplyAllRuntimeMods() end
        self:SaveConfig("Default")
    end, "InstantInteract")

    local sWeapon = self:CreateSection(right, "Weapon")
    self:CreateToggle(sWeapon, "No Recoil", self.Config.Toggles.NoRecoil, function(v)
        self.Config.Toggles.NoRecoil = v; self:SaveConfig("Default")
    end, "NoRecoil")
    self:CreateToggle(sWeapon, "No Spread", self.Config.Toggles.NoSpread, function(v)
        self.Config.Toggles.NoSpread = v
        if self.ApplyAllRuntimeMods then self:ApplyAllRuntimeMods() end
        self:SaveConfig("Default")
    end, "NoSpread")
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
    nameBox.PlaceholderText = "Config name..."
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

    local saveBtn, saveImg, saveStroke, saveTip, saveTipLbl = createIconButton(1, "rbxassetid://7734052335", "Save Config")
    local loadBtn, loadImg, loadStroke, loadTip, loadTipLbl = createIconButton(2, "rbxassetid://7733770755", "Load Config")
    local autoBtn, autoImg, autoStroke, autoTip, autoTipLbl = createIconButton(3, "rbxassetid://7734068321", "Set Autoload")
    local delBtn, delImg, delStroke, delTip, delTipLbl   = createIconButton(4, "rbxassetid://7743873871", "Delete Config")

    local function updateAutoloadBtnVisual()
        local curName = nameBox.Text
        local autoName, isAuto = self:GetAutoload()
        if isAuto and autoName and autoName ~= "" and autoName == curName then
            autoTipLbl.Text = "Remove Autoload"
            autoImg.ImageColor3 = Color3.fromRGB(255, 255, 255)
            autoBtn.BackgroundColor3 = Color3.fromRGB(34, 34, 46)
            autoStroke.Color = Color3.fromRGB(80, 80, 100)
        else
            autoTipLbl.Text = "Set Autoload"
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
            emptyLbl.Font = Enum.Font.Gotham
            emptyLbl.Text = "No configs found"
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
                badgeText.TextSize = 9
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
    copyCfgBtn.Text = "Copy Config Text"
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
    importBox.PlaceholderText = "Paste friend's config..."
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
    local impStroke = self:Stroke(importBtn, Color3.fromRGB(52, 56, 78), 1)

    copyCfgBtn.MouseButton1Click:Connect(function()
        self:PlayUISound()
        local name = nameBox.Text:gsub("^%s+", ""):gsub("%s+$", "")
        if name == "" then name = self.State.CurrentConfigName or "SharedConfig" end
        local code, usedName = self:ExportConfig(name)
        if code then
            local setClip = setclipboard or toclipboard or (syn and syn.write_clipboard)
            if typeof(setClip) == "function" then
                pcall(setClip, code)
                copyCfgBtn.Text = "Copied (" .. tostring(usedName) .. ")!"
            else
                importBox.Text = code
                copyCfgBtn.Text = "Put in box below"
            end
            task.delay(1.8, function()
                if copyCfgBtn and copyCfgBtn.Parent then copyCfgBtn.Text = "Copy Config Text" end
            end)
        end
    end)

    importBtn.MouseButton1Click:Connect(function()
        self:PlayUISound()
        local ok, res = self:ImportConfig(importBox.Text)
        if ok then
            importBox.Text = ""
            nameBox.Text = res
            self.State.CurrentConfigName = res
            if self.State.CurrentConfigLabel then self.State.CurrentConfigLabel.Text = res end
            refreshConfigList()
            updateAutoloadBtnVisual()
            importBtn.Text = "Added!"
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

    local menuSec = self:CreateSection(rightCol, "Menu & Keybinds")
    self:CreateToggle(menuSec, "Auto Config", self.Config.Toggles.AutoConfig, function(v)
        self.Config.Toggles.AutoConfig = v
        if v then self:SaveConfig("Default") end
    end, "AutoConfig", false)
    self:CreateToggle(menuSec, "Keybinds HUD", self.Config.Toggles.KeybindsHUD, function(v)
        self:ToggleKeybindsHUD(v)
        self:SaveConfig("Default")
    end, "KeybindsHUD", false)
    self:CreateKeybind(menuSec, "Toggle Menu Key", self.Config.MenuKey, function(key)
        self.Config.MenuKey = key
        if self.State.TopBarKeybindBtn and key and key.Name then
            self.State.TopBarKeybindBtn.Text = "[ " .. key.Name .. " ]"
        end
        self:SaveConfig("Default")
    end, "MenuKey")
end

-- ================= LOOTY SANDS ENGINE =================
function Hub:StartLootyEngine()
    local Players = self.Services.Players
    local RunService = self.Services.RunService
    local UserInputService = self.Services.UserInputService
    local ProximityPromptService = self.Services.ProximityPromptService
    local ReplicatedStorage = self.Services.ReplicatedStorage
    local VirtualUser = self.Services.VirtualUser
    local LocalPlayer = Players.LocalPlayer
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
    local Camera = workspace.CurrentCamera

    local T = self.Config.Toggles
    local V = self.Config.Values

    local EspObjects = {}
    local SavedCarStats = {}
    local SavedNoclipParts = {}
    local LastCarModel = nil
    local LastOwnedCar = nil
    local LastSafeCarCF = nil
    local IntentionalExitTime = 0

    local function track(conn)
        table.insert(self.State.Connections, conn)
        return conn
    end

    local RolesModule, CarHit, GunFeel, WeaponsConfig, AimAssist, SfxModule, CarData, CarPhysics, CarAction, FallEvent = nil, nil, nil, nil, nil, nil, nil, nil, nil, nil
    local SavedWeaponStats = {}
    pcall(function()
        local charFolder = ReplicatedStorage:WaitForChild("RobRushCharacter", 5)
        if charFolder then
            RolesModule = require(charFolder:WaitForChild("Roles", 5))
            CarHit = require(charFolder:WaitForChild("CarHit", 5))
            FallEvent = charFolder:FindFirstChild("FallEvent")
        end
    end)
    pcall(function()
        local wFolder = ReplicatedStorage:WaitForChild("RobRushWeapons", 5)
        if wFolder then
            GunFeel = require(wFolder:WaitForChild("GunFeel", 5))
            WeaponsConfig = require(wFolder:WaitForChild("Config", 5))
            AimAssist = require(wFolder:WaitForChild("AimAssist", 5))
            SfxModule = require(wFolder:WaitForChild("Sfx", 5))
        end
    end)
    if WeaponsConfig then
        for wId, wTbl in pairs(WeaponsConfig) do
            if type(wTbl) == "table" and wTbl.kind == "gun" then
                SavedWeaponStats[wId] = {
                    rpm = wTbl.rpm,
                    mode = wTbl.mode,
                    reloadTime = wTbl.reloadTime,
                    cd = (type(wTbl.rr) == "table") and wTbl.rr.cd or nil,
                }
            end
        end
    end
    pcall(function()
        local carsFolder = ReplicatedStorage:WaitForChild("RobRushCars", 5)
        if carsFolder then
            CarData = require(carsFolder:WaitForChild("CarData", 5))
            CarPhysics = require(carsFolder:WaitForChild("CarPhysics", 5))
            CarAction = carsFolder:FindFirstChild("CarAction")
        end
    end)

    local origDerive, origStep = nil, nil
    if CarPhysics and type(CarPhysics.derive) == "function" then
        origDerive = CarPhysics.derive
        CarPhysics.derive = function(statsTbl, model)
            local res = origDerive(statsTbl, model)
            if type(res) == "table" then
                if T.CarSpeedMod then
                    res.a0 = math.max(res.a0 or 40, 140)
                end
                if T.CarAntiShake then
                    res.zeta = 0.96
                    res.freq = math.min(res.freq or 2.5, 2.2)
                end
            end
            return res
        end
    end
    if CarPhysics and type(CarPhysics.step) == "function" then
        origStep = CarPhysics.step
        CarPhysics.step = function(sim, dt, input)
            if type(sim) == "table" and sim.params then
                sim.params.IgnoreWater = true
            end
            if T.CarAntiShake and type(sim) == "table" and sim.p and sim.list then
                sim.p.zeta = 0.96
                for _, w in pairs(sim.list) do
                    if type(w) == "table" and w.k and w.mC then
                        w.c = 2 * 0.96 * math.sqrt(math.max(w.k, 1) * math.max(w.mC, 1))
                    end
                end
            end
            origStep(sim, dt, input)
            if type(sim) == "table" and sim.chassis and sim.p then
                if T.CarSpeedMod and type(input) == "table" and (input.throttle or 0) < -0.05 and (sim.grounded or 0) > 0 and not input.handbrake then
                    local ch = sim.chassis
                    local look = ch.CFrame.LookVector
                    local vel = ch.AssemblyLinearVelocity
                    local curRev = -vel:Dot(look)
                    local targetRev = (sim.p.vTop or 120) * math.abs(input.throttle)
                    if curRev < targetRev then
                        local stepAcc = math.min(targetRev - curRev, (sim.p.a0 or 140) * 1.4 * math.clamp(dt, 0.001, 0.05))
                        ch.AssemblyLinearVelocity = vel - look * stepAcc
                    end
                end
                if T.CarAntiShake and (sim.grounded or 0) > 0 then
                    local av = sim.chassis.AssemblyAngularVelocity
                    sim.chassis.AssemblyAngularVelocity = Vector3.new(av.X * 0.78, av.Y, av.Z * 0.78)
                end
            end
        end
    end

    if typeof(hookmetamethod) == "function" and typeof(getnamecallmethod) == "function" then
        pcall(function()
            local oldNamecall
            oldNamecall = hookmetamethod(game, "__namecall", function(selfObj, ...)
                local method = getnamecallmethod()
                if method == "FireServer" then
                    if T.NoFallDamage and FallEvent and selfObj == FallEvent then
                        return nil
                    end
                    if (T.NoFallDamage or T.CarFastExit) and CarAction and selfObj == CarAction then
                        local args = { ... }
                        if args[1] == "exit" and args[3] == true then
                            return oldNamecall(selfObj, "exit", args[2])
                        end
                    end
                end
                return oldNamecall(selfObj, ...)
            end)
        end)
    end

    if CarData then
        for carName, data in pairs(CarData) do
            if type(data) == "table" and type(data.Stats) == "table" then
                SavedCarStats[carName] = {
                    Vmax = data.Stats.Vmax,
                    Speed = data.Stats.Speed,
                    Accel = data.Stats.Accel,
                    Handling = data.Stats.Handling,
                    Slip = data.Stats.Slip,
                }
            end
        end
    end

    local function getCurrentCar()
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local seat = hum and hum.SeatPart
        if not seat then return nil, nil end
        local cur = seat.Parent
        for _ = 1, 5 do
            if not cur or cur == workspace then break end
            if cur:IsA("Model") and cur:FindFirstChild("Chassis") then
                return cur, cur.Chassis
            end
            cur = cur.Parent
        end
        return nil, nil
    end

    local function applyCarStats()
        if not CarData then return end
        for carName, orig in pairs(SavedCarStats) do
            local st = CarData[carName] and CarData[carName].Stats
            if st then
                if T.CarSpeedMod then
                    st.Vmax = math.clamp(math.max(orig.Vmax or 21, V.CarVmax or 36), 24, 38)
                    st.Speed = math.max(orig.Speed or 0.5, 0.95)
                    if T.CarMaxHandling then
                        st.Accel = 1.35
                        st.Handling = V.CarHandling
                        st.Slip = math.min(orig.Slip or 18, 14)
                    else
                        st.Accel = orig.Accel
                        st.Handling = orig.Handling
                        st.Slip = orig.Slip
                    end
                else
                    st.Vmax = orig.Vmax
                    st.Speed = orig.Speed
                    st.Accel = orig.Accel
                    st.Handling = orig.Handling
                    st.Slip = orig.Slip
                end
            end
        end
        local myCar = getCurrentCar()
        if myCar then
            pcall(function()
                myCar:SetAttribute("RRUp_sync", ((myCar:GetAttribute("RRUp_sync") or 0) + 1) % 2)
            end)
        end
    end

    local function setCharacterCollide(canCollide)
        local char = LocalPlayer.Character
        if not char then return end
        for _, inst in ipairs(char:GetDescendants()) do
            if inst:IsA("BasePart") then inst.CanCollide = canCollide end
        end
    end

    local function setCarNoclip(enabled)
        local myCar, chassis = getCurrentCar()
        if not enabled or not (myCar and chassis) then
            if next(SavedNoclipParts) ~= nil then
                for part, origCollide in pairs(SavedNoclipParts) do
                    if part and part.Parent then pcall(function() part.CanCollide = origCollide end) end
                end
                table.clear(SavedNoclipParts)
            end
            if not T.PlayerNoclip then setCharacterCollide(true) end
            return
        end
        local minY = chassis.Position.Y - 0.8
        for _, name in ipairs({ "LootyMap", "RRDoorPortals", "RRAccess", "RRBound", "Cars", "LS_Props", "LS_Perimeter", "LS_Homes" }) do
            local container = workspace:FindFirstChild(name)
            if container then
                for _, inst in ipairs(container:GetDescendants()) do
                    if inst:IsA("BasePart") and inst.CanCollide then
                        if not (myCar and inst:IsDescendantOf(myCar)) then
                            local topY = inst.Position.Y + inst.Size.Y * 0.5
                            local isFlatFloor = (inst.Size.Y <= 2.5 and inst.Size.X >= 12 and inst.Size.Z >= 12)
                            if not isFlatFloor and topY > minY then
                                if SavedNoclipParts[inst] == nil then SavedNoclipParts[inst] = inst.CanCollide end
                                inst.CanCollide = false
                            end
                        end
                    end
                end
            end
        end
    end

    local SavedPromptDurations = setmetatable({}, { __mode = "k" })
    local function applyInstantInteract(enabled)
        if enabled then
            for _, inst in ipairs(workspace:GetDescendants()) do
                if inst:IsA("ProximityPrompt") then
                    if SavedPromptDurations[inst] == nil then
                        SavedPromptDurations[inst] = inst.HoldDuration
                    end
                    inst.HoldDuration = 0
                end
            end
        else
            for inst, origDur in pairs(SavedPromptDurations) do
                if inst and inst.Parent then
                    pcall(function() inst.HoldDuration = origDur end)
                end
            end
            table.clear(SavedPromptDurations)
        end
    end

    local origComputeShot, origRecoilStep, origAutoFire = nil, nil, nil
    local origSpreadEase = GunFeel and GunFeel.SPREAD_EASE or 0.9

    function self:ApplyAllRuntimeMods()
        applyCarStats()
        setCarNoclip(T.CarNoclip)
        if not T.PlayerNoclip and not T.CarNoclip then setCharacterCollide(true) end
        if GunFeel then GunFeel.SPREAD_EASE = T.NoSpread and 0 or origSpreadEase end
        applyInstantInteract(T.InstantInteract)
        if self.ApplyFPSBoost then self:ApplyFPSBoost(T.FPSBoost) end
        if T.CustomSky then
            if self.ApplySkybox then self:ApplySkybox(V.SkyboxPreset or "Purple") end
        else
            if self.RestoreSkybox then self:RestoreSkybox() end
        end
    end

    local function getRole(plr)
        if RolesModule and RolesModule.of then
            local ok, res = pcall(RolesModule.of, plr)
            if ok and res then return res end
        end
        return plr:GetAttribute("RRRole") or "Civilian"
    end

    local function isInParty(plr)
        local myParty = LocalPlayer:GetAttribute("RRParty")
        return myParty ~= nil and myParty == plr:GetAttribute("RRParty")
    end

    local function isEnemy(plr, teamCheck, partyCheck, ignoreCivilians)
        if plr == LocalPlayer then return false end
        if partyCheck and isInParty(plr) then return false end
        if ignoreCivilians and getRole(plr) == "Civilian" then return false end
        if teamCheck and getRole(LocalPlayer) == "Police" then
            return getRole(plr) == "Criminal"
        end
        return true
    end

    local function isAlive(char, checkKnocked, checkArrested)
        if not char or not char.Parent then return false end
        local hum = char:FindFirstChildOfClass("Humanoid")
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if not hum or not hrp then return false end
        local st = char:GetAttribute("RRState")
        if hum.Health <= 0 or st == "Dead" then return false end
        if checkKnocked and (st == "Knocked" or st == "KO") then return false end
        if checkArrested and (st == "Arrested" or st == "Cuffed") then return false end
        return true
    end

    local origRayParams = RaycastParams.new()
    origRayParams.FilterType = Enum.RaycastFilterType.Exclude
    local losRayParams = RaycastParams.new()
    losRayParams.FilterType = Enum.RaycastFilterType.Exclude
    local trigRayParams = RaycastParams.new()
    trigRayParams.FilterType = Enum.RaycastFilterType.Exclude
    local rayFilterBuf = {}

    local function fillRayFilter(myChar)
        table.clear(rayFilterBuf)
        rayFilterBuf[1] = Camera
        local n = 1
        if myChar then n = n + 1; rayFilterBuf[n] = myChar end
        local wVis = Camera and Camera:FindFirstChild("RRWeaponVisuals")
        if wVis then n = n + 1; rayFilterBuf[n] = wVis end
        return rayFilterBuf
    end

    local function isBreakableGlass(inst)
        if not inst or not inst:IsA("BasePart") then return false end
        if inst.Material == Enum.Material.Glass then return true end
        if inst.Transparency >= 0.2 and inst.Transparency < 0.99 then return true end
        local n = string.lower(inst.Name)
        if n:find("glass") or n:find("window") then return true end
        return false
    end

    local function isOriginClear(fromPos, toPos)
        local delta = toPos - fromPos
        if delta.Magnitude < 0.05 then return true end
        origRayParams.FilterDescendantsInstances = fillRayFilter(LocalPlayer.Character)
        for _ = 1, 4 do
            local res = workspace:Raycast(fromPos, delta, origRayParams)
            if not res then return true end
            if res.Instance.Name == "HumanoidRootPart" or not res.Instance.CanCollide or isBreakableGlass(res.Instance) then
                origRayParams:AddToFilter(res.Instance)
            else
                return false
            end
        end
        return false
    end

    local function hasLineOfSight(origin, targetPosOrPart, targetChar)
        local targetPos = (typeof(targetPosOrPart) == "Vector3") and targetPosOrPart or targetPosOrPart.Position
        local myChar = LocalPlayer.Character
        losRayParams.FilterDescendantsInstances = fillRayFilter(myChar)
        local delta = targetPos - origin
        local dist = delta.Magnitude
        if dist < 0.01 then return true end
        local dir = delta.Unit
        for _ = 1, 8 do
            local res = workspace:Raycast(origin, dir * (dist + 1.5), losRayParams)
            if not res then return true end
            local hitInst = res.Instance
            if hitInst:IsDescendantOf(targetChar) then return true end
            if hitInst.Name == "HumanoidRootPart" then
                losRayParams:AddToFilter(hitInst)
            else
                local carModel, carShapes = nil, nil
                if CarHit and CarHit.carOf then
                    local okCar, cm, cs = pcall(CarHit.carOf, hitInst)
                    if okCar then carModel, carShapes = cm, cs end
                end
                if carModel and carShapes and carModel:FindFirstChild("Chassis") then
                    local chassisCF = carModel.Chassis.CFrame
                    local localOrig = chassisCF:PointToObjectSpace(origin)
                    local localDir = chassisCF:VectorToObjectSpace(dir)
                    local okCast, hitKind, _, hitRes = pcall(CarHit.cast, carModel, carShapes, chassisCF, localOrig, localDir, dist + 2, myChar)
                    if okCast and hitKind == "person" and hitRes and hitRes.Instance and hitRes.Instance:IsDescendantOf(targetChar) then
                        return true
                    elseif okCast and hitKind == "through" then
                        losRayParams:AddToFilter(carModel)
                    else
                        return false
                    end
                elseif isBreakableGlass(hitInst) then
                    losRayParams:AddToFilter(hitInst)
                else
                    return false
                end
            end
        end
        return false
    end

    local function getCurrentWeaponRange()
        if GunFeel and type(GunFeel.data) == "function" then
            local ok, d = pcall(GunFeel.data)
            if ok and type(d) == "table" and d.dmg and d.dmg.range then
                return d.dmg.range * (GunFeel.M or 3.57142857)
            end
        end
        return 536
    end

    local function getCandidateParts(char, preferMode)
        local order = (preferMode == "Body")
            and { "Hitbox_Chest", "UpperTorso", "Torso", "Hitbox_Belly", "RRHitHead", "Head", "LeftUpperArm", "RightUpperArm", "LeftLowerArm", "RightLowerArm", "LowerTorso", "Hitbox_Legs", "LeftUpperLeg", "RightUpperLeg", "LeftLowerLeg", "RightLowerLeg" }
            or { "RRHitHead", "Head", "Hitbox_Chest", "UpperTorso", "Torso", "Hitbox_Belly", "LeftUpperArm", "RightUpperArm", "LeftLowerArm", "RightLowerArm", "LowerTorso", "Hitbox_Legs", "LeftUpperLeg", "RightUpperLeg", "LeftLowerLeg", "RightLowerLeg" }
        local list = {}
        for _, name in ipairs(order) do
            local p = char:FindFirstChild(name)
            if p and p:IsA("BasePart") then table.insert(list, p) end
        end
        return list
    end

    local function getTargetSamplePoints(targetPart, targetChar, inCar, preferMode, sideVec)
        local pts = {}
        local hitHead = targetChar and (targetChar:FindFirstChild("RRHitHead") or targetChar:FindFirstChild("Head"))
        local chest = targetChar and (targetChar:FindFirstChild("Hitbox_Chest") or targetChar:FindFirstChild("UpperTorso") or targetChar:FindFirstChild("Torso"))
        local belly = targetChar and (targetChar:FindFirstChild("Hitbox_Belly") or targetChar:FindFirstChild("LowerTorso"))
        local lArm = targetChar and (targetChar:FindFirstChild("LeftUpperArm") or targetChar:FindFirstChild("Left Arm"))
        local rArm = targetChar and (targetChar:FindFirstChild("RightUpperArm") or targetChar:FindFirstChild("Right Arm"))
        local lLowArm = targetChar and targetChar:FindFirstChild("LeftLowerArm")
        local rLowArm = targetChar and targetChar:FindFirstChild("RightLowerArm")
        local legs = targetChar and targetChar:FindFirstChild("Hitbox_Legs")
        local lLeg = targetChar and (targetChar:FindFirstChild("LeftUpperLeg") or targetChar:FindFirstChild("LeftLowerLeg"))
        local rLeg = targetChar and (targetChar:FindFirstChild("RightUpperLeg") or targetChar:FindFirstChild("RightLowerLeg"))
        local s = sideVec or Vector3.xAxis

        if inCar then
            local hp = hitHead and hitHead.Position or targetPart.Position
            pts = {
                hp,
                hp + Vector3.new(0, 0.25, 0),
                hp + Vector3.new(0, -0.22, 0),
                hp + Vector3.new(0.24, 0.1, 0),
                hp + Vector3.new(-0.24, 0.1, 0),
                hp + Vector3.new(0, 0.1, 0.24),
                hp + Vector3.new(0, 0.1, -0.24),
            }
            if chest then table.insert(pts, chest.Position) end
            return pts
        end

        if preferMode == "Body" then
            if chest then table.insert(pts, chest.Position) end
            if belly then table.insert(pts, belly.Position) end
            if hitHead then
                local hp = hitHead.Position
                table.insert(pts, hp)
                table.insert(pts, hp + Vector3.new(0, 0.25, 0))
                table.insert(pts, hp + s * 0.24)
                table.insert(pts, hp - s * 0.24)
            end
        else
            if hitHead then
                local hp = hitHead.Position
                table.insert(pts, hp)
                table.insert(pts, hp + Vector3.new(0, 0.25, 0))
                table.insert(pts, hp + s * 0.24)
                table.insert(pts, hp - s * 0.24)
            else
                table.insert(pts, targetPart.Position)
            end
            if chest then table.insert(pts, chest.Position) end
            if belly then table.insert(pts, belly.Position) end
        end
        if lArm then table.insert(pts, lArm.Position) end
        if rArm then table.insert(pts, rArm.Position) end
        if lLowArm then table.insert(pts, lLowArm.Position) end
        if rLowArm then table.insert(pts, rLowArm.Position) end
        if legs then table.insert(pts, legs.Position) end
        if lLeg then table.insert(pts, lLeg.Position) end
        if rLeg then table.insert(pts, rLeg.Position) end
        if #pts == 0 then table.insert(pts, targetPart.Position) end
        return pts
    end

    local function getCornerOrigin(baseOrigin, targetPart, targetChar, forceCarSearch, preferMode)
        local tHum = targetChar and targetChar:FindFirstChildOfClass("Humanoid")
        local inCar = forceCarSearch or (tHum and tHum.SeatPart ~= nil)

        local flat = targetPart.Position - baseOrigin
        flat = Vector3.new(flat.X, 0, flat.Z)
        local fwd = (flat.Magnitude > 0.01) and flat.Unit or Vector3.zAxis
        local side = fwd:Cross(Vector3.yAxis)
        side = (side.Magnitude > 0.01) and side.Unit or Vector3.xAxis

        local targetPoints = getTargetSamplePoints(targetPart, targetChar, inCar, preferMode, side)

        for _, tp in ipairs(targetPoints) do
            if hasLineOfSight(baseOrigin, tp, targetChar) then
                return baseOrigin, true, tp
            end
        end
        if not T.CornerWallbang and not inCar then
            return baseOrigin, false, targetPart.Position
        end

        local offsets = {
            Vector3.new(0, 1.4, 0),
            side * 1.6,
            -side * 1.6,
            Vector3.new(0, 2.5, 0),
            side * 2.8,
            -side * 2.8,
            fwd * 1.8 + side * 2.4,
            fwd * 1.8 - side * 2.4,
            side * 2.2 + Vector3.new(0, 1.8, 0),
            -side * 2.2 + Vector3.new(0, 1.8, 0),
            fwd * 1.5 + side * 2.4 + Vector3.new(0, 1.6, 0),
            fwd * 1.5 - side * 2.4 + Vector3.new(0, 1.6, 0),
            Vector3.new(0, 3.4, 0),
            side * 3.5,
            -side * 3.5,
            side * 3.0 + Vector3.new(0, 2.2, 0),
            -side * 3.0 + Vector3.new(0, 2.2, 0),
            fwd * 2.0,
            -fwd * 2.0,
        }

        local clearCandidates = {}
        local primaryPoint = targetPoints[1]
        for _, off in ipairs(offsets) do
            local candidate = baseOrigin + off
            if isOriginClear(baseOrigin, candidate) then
                if hasLineOfSight(candidate, primaryPoint, targetChar) then
                    return candidate, true, primaryPoint
                end
                if #clearCandidates < 6 then
                    table.insert(clearCandidates, candidate)
                end
            end
        end
        for ptIdx = 2, #targetPoints do
            local tp = targetPoints[ptIdx]
            for _, candidate in ipairs(clearCandidates) do
                if hasLineOfSight(candidate, tp, targetChar) then
                    return candidate, true, tp
                end
            end
        end
        return baseOrigin, false, targetPart.Position
    end

    local targetCache = {}
    local function getBestTarget(fovRadius, preferMode, wallcheck, maxRange, is360, ignoreKnocked, ignoreArrested, teamCheck, partyCheck, bypassCache, ignoreCivilians)
        Camera = workspace.CurrentCamera
        if not Camera then return nil end
        if ignoreKnocked == nil then ignoreKnocked = T.IgnoreKnocked end
        if ignoreArrested == nil then ignoreArrested = T.IgnoreArrested end
        if teamCheck == nil then teamCheck = T.SilentTeamCheck end
        if partyCheck == nil then partyCheck = T.SilentPartyCheck end
        if ignoreCivilians == nil then ignoreCivilians = T.SilentIgnoreCivilians end

        local now = os.clock()
        local cacheKey = string.format("%s_%s_%s_%s_%s_%s_%s_%s_%s_%d",
            tostring(fovRadius), tostring(preferMode), tostring(wallcheck), tostring(is360),
            tostring(ignoreKnocked), tostring(ignoreArrested), tostring(teamCheck), tostring(partyCheck),
            tostring(ignoreCivilians), math.floor(maxRange or 0))
        local cached = targetCache[cacheKey]
        if not bypassCache and cached and cached.part and (now - cached.t) < 0.02 then
            if cached.part.Parent and isAlive(cached.char, ignoreKnocked, ignoreArrested) then
                return cached.part, cached.origin, cached.pos, cached.okLos
            end
        end

        local mousePos = UserInputService:GetMouseLocation()
        local camPos = Camera.CFrame.Position
        local myChar = LocalPlayer.Character
        local myHead = myChar and myChar:FindFirstChild("Head")
        local originBase = (myHead and myHead.Position) or camPos
        local limit = is360 and (maxRange or 536) or fovRadius
        local checkVisibility = wallcheck or T.CornerWallbang

        -- 1) Cheap pass: collect & sort all valid candidates in FOV/range (0 raycasts)
        local candidates = {}
        for _, plr in ipairs(Players:GetPlayers()) do
            if isEnemy(plr, teamCheck, partyCheck, ignoreCivilians) then
                local char = plr.Character
                if isAlive(char, ignoreKnocked, ignoreArrested) then
                    local tHum = char:FindFirstChildOfClass("Humanoid")
                    local inCar = tHum and tHum.SeatPart ~= nil
                    local modeToUse = inCar and "Head" or preferMode
                    local primaryPart = (modeToUse == "Body")
                        and (char:FindFirstChild("Hitbox_Chest") or char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or char:FindFirstChild("Head"))
                        or (char:FindFirstChild("RRHitHead") or char:FindFirstChild("Head") or char:FindFirstChild("UpperTorso"))
                    if primaryPart then
                        local dist3D = (primaryPart.Position - camPos).Magnitude
                        if not maxRange or dist3D <= maxRange then
                            local metric = nil
                            if is360 then
                                metric = dist3D
                            else
                                local screenPos, onScreen = Camera:WorldToViewportPoint(primaryPart.Position)
                                if onScreen and screenPos.Z > 0 then
                                    metric = (Vector2.new(screenPos.X, screenPos.Y) - mousePos).Magnitude
                                end
                            end
                            if metric and metric < limit then
                                table.insert(candidates, {
                                    part = primaryPart,
                                    char = char,
                                    inCar = inCar,
                                    mode = modeToUse,
                                    metric = metric,
                                })
                            end
                        end
                    end
                end
            end
        end

        if #candidates == 0 then
            targetCache[cacheKey] = nil
            return nil
        end

        if #candidates > 1 then
            table.sort(candidates, function(a, b) return a.metric < b.metric end)
        end

        -- 2a) Fast pass: 1 raycast per candidate to immediately catch any directly visible enemy
        if checkVisibility then
            for _, cand in ipairs(candidates) do
                if hasLineOfSight(originBase, cand.part, cand.char) then
                    targetCache[cacheKey] = { t = now, part = cand.part, char = cand.char, origin = originBase, pos = cand.part.Position, okLos = true }
                    return cand.part, originBase, cand.part.Position, true
                end
            end
        end

        -- 2b) Deep pass: corner wallbang / car window / multi-point for up to 4 closest candidates
        local fallback = nil
        local losChecks = 0
        for _, cand in ipairs(candidates) do
            if checkVisibility or cand.inCar then
                if losChecks < 4 then
                    losChecks = losChecks + 1
                    local fOrigin, okLos, fPos = getCornerOrigin(originBase, cand.part, cand.char, cand.inCar, cand.mode)
                    if okLos then
                        targetCache[cacheKey] = { t = now, part = cand.part, char = cand.char, origin = fOrigin, pos = fPos, okLos = true }
                        return cand.part, fOrigin, fPos, true
                    elseif not wallcheck and not cand.inCar and not fallback then
                        fallback = cand
                    end
                elseif not wallcheck and not cand.inCar and not fallback then
                    fallback = cand
                    break
                else
                    break
                end
            else
                targetCache[cacheKey] = { t = now, part = cand.part, char = cand.char, origin = originBase, pos = cand.part.Position, okLos = false }
                return cand.part, originBase, cand.part.Position, false
            end
        end

        if fallback then
            targetCache[cacheKey] = { t = now, part = fallback.part, char = fallback.char, origin = originBase, pos = fallback.part.Position, okLos = false }
            return fallback.part, originBase, fallback.part.Position, false
        end

        targetCache[cacheKey] = nil
        return nil
    end

    local HitSoundIds = {
        Neverlose         = "rbxassetid://6534948092",
        Skeet             = "rbxassetid://4817809188",
        Bell              = "rbxassetid://6534947240",
        Bubble            = "rbxassetid://6534947588",
        Rust              = "rbxassetid://1255040462",
        Revolver          = "rbxassetid://296102734",
        UwU               = "rbxassetid://8679659744",
        ["COD Hitmarker"] = "rbxassetid://160432334",
    }
    local SoundService = game:GetService("SoundService")
    local HitSoundCache = {}
    task.spawn(function()
        local cp = self.Services.ContentProvider
        local list = {}
        for name, id in pairs(HitSoundIds) do
            local s = Instance.new("Sound")
            s.Name = "DH_HitSnd_" .. name
            s.SoundId = id
            s.Volume = 1.5
            s.Parent = SoundService
            HitSoundCache[name] = s
            table.insert(list, s)
        end
        if cp then pcall(function() cp:PreloadAsync(list) end) end
    end)

    local lastHitSoundAt = 0
    local function playHitSound(isCrit, forcePreview)
        if not forcePreview and not T.HitSound then return end
        local now = os.clock()
        if not forcePreview and (now - lastHitSoundAt) < 0.04 then return end
        lastHitSoundAt = now
        local key = V.HitSoundType or "Neverlose"
        local snd = HitSoundCache[key]
        local vol = math.clamp((V.HitSoundVolume or 5) * 0.35, 0.25, 3.5)
        pcall(function()
            if snd and snd.Parent then
                snd.Volume = vol
                snd.PlaybackSpeed = isCrit and 1.12 or 1.0
                SoundService:PlayLocalSound(snd)
            else
                local tmp = Instance.new("Sound")
                tmp.SoundId = HitSoundIds[key] or HitSoundIds.Neverlose
                tmp.Volume = vol
                tmp.PlaybackSpeed = isCrit and 1.12 or 1.0
                tmp.Parent = SoundService
                SoundService:PlayLocalSound(tmp)
                task.delay(1.8, function() pcall(function() tmp:Destroy() end) end)
            end
        end)
    end
    self.PreviewHitSound = function() playHitSound(false, true) end

    local lastKillSoundAt = 0
    local function playKillSound(forcePreview)
        if not forcePreview and not T.KillSound then return end
        local now = os.clock()
        if not forcePreview and (now - lastKillSoundAt) < 0.08 then return end
        lastKillSoundAt = now
        local key = V.KillSoundType or "Bell"
        local snd = HitSoundCache[key]
        local vol = math.clamp((V.KillSoundVolume or 6) * 0.35, 0.25, 3.5)
        pcall(function()
            if snd and snd.Parent then
                snd.Volume = vol
                snd.PlaybackSpeed = 1.0
                SoundService:PlayLocalSound(snd)
            else
                local tmp = Instance.new("Sound")
                tmp.SoundId = HitSoundIds[key] or HitSoundIds.Bell
                tmp.Volume = vol
                tmp.Parent = SoundService
                SoundService:PlayLocalSound(tmp)
                task.delay(1.8, function() pcall(function() tmp:Destroy() end) end)
            end
        end)
    end
    self.PreviewKillSound = function() playKillSound(true) end

    local activeTracers = {}
    local function makeChainTransparency(alpha)
        local lo = math.clamp(0.08 + alpha * 0.92, 0, 1)
        local hi = math.clamp(0.88 + alpha * 0.12, 0, 1)
        return NumberSequence.new({
            NumberSequenceKeypoint.new(0.00, lo),
            NumberSequenceKeypoint.new(0.10, hi),
            NumberSequenceKeypoint.new(0.20, lo),
            NumberSequenceKeypoint.new(0.30, hi),
            NumberSequenceKeypoint.new(0.40, lo),
            NumberSequenceKeypoint.new(0.50, hi),
            NumberSequenceKeypoint.new(0.60, lo),
            NumberSequenceKeypoint.new(0.70, hi),
            NumberSequenceKeypoint.new(0.80, lo),
            NumberSequenceKeypoint.new(0.90, hi),
            NumberSequenceKeypoint.new(1.00, lo),
        })
    end
    local function spawnBulletTracer(startPos, endPos)
        if not T.BulletTracers or not startPos or not endPos then return end
        local char = LocalPlayer.Character
        local rHand = char and (char:FindFirstChild("RightHand") or char:FindFirstChild("Right Arm"))
        local visualStart = startPos
        if rHand and (rHand.Position - startPos).Magnitude < 10 then
            visualStart = rHand.Position
        end
        if (endPos - visualStart).Magnitude < 0.5 then return end
        local col = V.BulletTracerColor or Color3.fromRGB(130, 175, 255)
        local colBright = Color3.new(math.min(col.R + 0.35, 1), math.min(col.G + 0.35, 1), math.min(col.B + 0.35, 1))
        local terrain = workspace.Terrain
        if not terrain then return end
        pcall(function()
            local a0 = Instance.new("Attachment")
            a0.WorldPosition = visualStart
            a0.Parent = terrain

            local a1 = Instance.new("Attachment")
            a1.WorldPosition = endPos
            a1.Parent = terrain

            local beamCore = Instance.new("Beam")
            beamCore.Attachment0 = a0
            beamCore.Attachment1 = a1
            beamCore.Texture = ""
            beamCore.Width0 = 0.08
            beamCore.Width1 = 0.08
            beamCore.FaceCamera = true
            beamCore.LightEmission = 1
            beamCore.LightInfluence = 0
            beamCore.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, colBright),
                ColorSequenceKeypoint.new(1, col),
            })
            beamCore.Transparency = NumberSequence.new(0.05)
            beamCore.Parent = terrain

            local beamChain = Instance.new("Beam")
            beamChain.Attachment0 = a0
            beamChain.Attachment1 = a1
            beamChain.Texture = ""
            beamChain.Width0 = 0.28
            beamChain.Width1 = 0.28
            beamChain.FaceCamera = true
            beamChain.LightEmission = 1
            beamChain.LightInfluence = 0
            beamChain.Color = ColorSequence.new(col)
            beamChain.Transparency = makeChainTransparency(0)
            beamChain.Parent = terrain

            table.insert(activeTracers, {
                a0 = a0,
                a1 = a1,
                beam = beamCore,
                chain = beamChain,
                t0 = os.clock(),
                dur = math.clamp(tonumber(V.BulletTracerLife) or 1, 1, 10),
            })
        end)
    end

    local recentHitChars = setmetatable({}, { __mode = "k" })
    local killEffectPlayed = setmetatable({}, { __mode = "k" })
    local TweenService = self.Services.TweenService
    local function spawnKillEffect(pos)
        if not T.KillEffect or not pos then return end
        local terrain = workspace.Terrain
        if not terrain then return end
        local col = V.KillEffectColor or Color3.fromRGB(160, 120, 255)
        local kind = V.KillEffectType or "Lightning"
        pcall(function()
            local created = {}
            local function makeFxPart(size, cf, shape)
                local p = Instance.new("Part")
                p.Anchored = true
                p.CanCollide = false
                p.CanQuery = false
                p.CanTouch = false
                p.CastShadow = false
                p.Material = Enum.Material.Neon
                p.Color = col
                p.Size = size
                p.CFrame = cf
                if shape then p.Shape = shape end
                p.Parent = terrain
                table.insert(created, p)
                return p
            end

            if kind == "Lightning" then
                local cur = pos + Vector3.new(0, 28, 0)
                local segs = 5
                for i = 1, segs do
                    local nextP = (i == segs) and pos or (pos + Vector3.new((math.random() - 0.5) * 4.5, 28 * (1 - i / segs), (math.random() - 0.5) * 4.5))
                    local dist = (nextP - cur).Magnitude
                    local bolt = makeFxPart(Vector3.new(0.28, 0.28, dist), CFrame.lookAt((cur + nextP) * 0.5, nextP))
                    bolt.Transparency = 0.05
                    TweenService:Create(bolt, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Transparency = 1,
                        Size = Vector3.new(0.02, 0.02, dist),
                    }):Play()
                    cur = nextP
                end
                local ring = makeFxPart(Vector3.new(0.2, 1, 1), CFrame.new(pos - Vector3.new(0, 1.5, 0)) * CFrame.Angles(0, 0, math.rad(90)), Enum.PartType.Cylinder)
                ring.Transparency = 0.2
                TweenService:Create(ring, TweenInfo.new(0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                    Size = Vector3.new(0.05, 11, 11),
                    Transparency = 1,
                }):Play()
                task.delay(0.5, function()
                    for _, p in ipairs(created) do pcall(function() p:Destroy() end) end
                end)
            elseif kind == "Explosion" then
                local sphere = makeFxPart(Vector3.new(1.5, 1.5, 1.5), CFrame.new(pos), Enum.PartType.Ball)
                sphere.Transparency = 0.15
                TweenService:Create(sphere, TweenInfo.new(0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                    Size = Vector3.new(12, 12, 12),
                    Transparency = 1,
                }):Play()
                local ring = makeFxPart(Vector3.new(0.25, 2, 2), CFrame.new(pos) * CFrame.Angles(0, 0, math.rad(90)), Enum.PartType.Cylinder)
                ring.Transparency = 0.2
                TweenService:Create(ring, TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                    Size = Vector3.new(0.05, 15, 15),
                    Transparency = 1,
                }):Play()
                task.delay(0.55, function()
                    for _, p in ipairs(created) do pcall(function() p:Destroy() end) end
                end)
            elseif kind == "Soul" then
                local orb = makeFxPart(Vector3.new(1.6, 1.6, 1.6), CFrame.new(pos), Enum.PartType.Ball)
                orb.Transparency = 0.1
                TweenService:Create(orb, TweenInfo.new(0.75, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    CFrame = CFrame.new(pos + Vector3.new(0, 10, 0)),
                    Size = Vector3.new(0.3, 0.3, 0.3),
                    Transparency = 1,
                }):Play()
                local ring = makeFxPart(Vector3.new(0.18, 2.8, 2.8), CFrame.new(pos) * CFrame.Angles(0, 0, math.rad(90)), Enum.PartType.Cylinder)
                ring.Transparency = 0.25
                TweenService:Create(ring, TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    CFrame = CFrame.new(pos + Vector3.new(0, 8, 0)) * CFrame.Angles(0, 0, math.rad(90)),
                    Size = Vector3.new(0.05, 6, 6),
                    Transparency = 1,
                }):Play()
                task.delay(0.8, function()
                    for _, p in ipairs(created) do pcall(function() p:Destroy() end) end
                end)
            else
                for i = 1, 8 do
                    local ang = (i / 8) * math.pi * 2
                    local dir = Vector3.new(math.cos(ang), 0.75, math.sin(ang)).Unit
                    local beam = makeFxPart(Vector3.new(0.22, 0.22, 2), CFrame.lookAt(pos + dir * 1.2, pos + dir * 4))
                    beam.Transparency = 0.1
                    TweenService:Create(beam, TweenInfo.new(0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                        CFrame = CFrame.lookAt(pos + dir * 6, pos + dir * 9),
                        Size = Vector3.new(0.04, 0.04, 4.5),
                        Transparency = 1,
                    }):Play()
                end
                task.delay(0.5, function()
                    for _, p in ipairs(created) do pcall(function() p:Destroy() end) end
                end)
            end
        end)
    end

    local origPopup, origCastPellet, origSfxUi = nil, nil, nil
    if SfxModule and typeof(SfxModule.ui) == "function" then
        origSfxUi = SfxModule.ui
        SfxModule.ui = function(name, ...)
            if T.HitSound and (name == "hit_head" or name == "hit_body") then
                playHitSound(name == "hit_head")
                return
            end
            return origSfxUi(name, ...)
        end
    end
    if GunFeel then
        if typeof(GunFeel.computeShot) == "function" then
            origComputeShot = GunFeel.computeShot
            GunFeel.computeShot = function(cfg, footPos, crouchAlpha, camCFrame, aimed, filterList)
                if T.SilentAim then
                    local weaponRange = (cfg and cfg.rr and cfg.rr.dmg and cfg.rr.dmg.range and (cfg.rr.dmg.range * (GunFeel.M or 3.57))) or 536
                    local targetPart, foundOrigin, foundPos, okHit = getBestTarget(V.SilentFOV, V.SilentPart, T.SilentWallcheck, weaponRange, T.SilentAim360, nil, nil, nil, nil, true)
                    if targetPart then
                        local char = LocalPlayer.Character
                        local head = char and char:FindFirstChild("Head")
                        local baseOrigin = (head and head.Position) or camCFrame.Position
                        local localOrigin = (okHit and foundOrigin) or baseOrigin
                        local targetPos = (okHit and foundPos) or targetPart.Position
                        local aimedCF = CFrame.lookAt(localOrigin, targetPos)
                        local res = origComputeShot(cfg, footPos, crouchAlpha, aimedCF, aimed, filterList)
                        if res and res.pellets then
                            res.origin = localOrigin
                            res.start = 0
                            res.blocked = false
                            local dir = targetPos - localOrigin
                            if dir.Magnitude > 0.001 then
                                local unitDir = dir.Unit
                                res.dir = unitDir
                                for i = 1, #res.pellets do res.pellets[i] = unitDir end
                            end
                        end
                        return res
                    end
                end
                return origComputeShot(cfg, footPos, crouchAlpha, camCFrame, aimed, filterList)
            end
        end
        if typeof(GunFeel.recoilStep) == "function" then
            origRecoilStep = GunFeel.recoilStep
            GunFeel.recoilStep = function(...)
                if T.NoRecoil then return Vector2.zero end
                return origRecoilStep(...)
            end
        end
        if typeof(GunFeel.popup) == "function" then
            origPopup = GunFeel.popup
            GunFeel.popup = function(pos, dmg, crit, shield, font)
                if T.HitSound then playHitSound(crit == true) end
                if (T.KillEffect or T.KillSound) and typeof(pos) == "Vector3" then
                    local bestChar, bestD = nil, 14
                    for _, plr in ipairs(Players:GetPlayers()) do
                        if plr ~= LocalPlayer and plr.Character then
                            local hrp = plr.Character:FindFirstChild("HumanoidRootPart") or plr.Character:FindFirstChild("Head")
                            if hrp then
                                local d = (hrp.Position - pos).Magnitude
                                if d < bestD then bestD = d; bestChar = plr.Character end
                            end
                        end
                    end
                    if bestChar then recentHitChars[bestChar] = os.clock() end
                end
                return origPopup(pos, dmg, crit, shield, font)
            end
        end
        if typeof(GunFeel.castPellet) == "function" then
            origCastPellet = GunFeel.castPellet
            GunFeel.castPellet = function(shot, dir)
                local res, startPos = origCastPellet(shot, dir)
                if T.BulletTracers and startPos and dir then
                    local endPos = (res and res.Position) or (startPos + dir * ((shot and shot.range) or 300))
                    spawnBulletTracer(startPos, endPos)
                end
                return res, startPos
            end
        end
    end

    local combatFireFn, lastFireScanAt = nil, 0
    local function getCombatFireFn()
        if combatFireFn then return combatFireFn end
        local now = os.clock()
        if now - lastFireScanAt < 1.5 then return nil end
        lastFireScanAt = now
        if typeof(getgc) ~= "function" then return nil end
        local ps = LocalPlayer:FindFirstChildOfClass("PlayerScripts")
        local cc = ps and ps:FindFirstChild("CombatClient")
        if not cc then return nil end
        local gcFn = getconstants or (debug and debug.getconstants)
        if typeof(gcFn) ~= "function" then return nil end
        for _, v in ipairs(getgc(false)) do
            if typeof(v) == "function" and not (iscclosure and iscclosure(v)) then
                local okEnv, env = pcall(getfenv, v)
                if okEnv and env and env.script == cc then
                    local okC, consts = pcall(gcFn, v)
                    if okC and type(consts) == "table" then
                        local hasCompute, hasCast, hasShoot = false, false, false
                        for _, c in pairs(consts) do
                            if c == "computeShot" then hasCompute = true
                            elseif c == "castPellet" then hasCast = true
                            elseif c == "shoot" then hasShoot = true end
                        end
                        if hasCompute and hasCast and hasShoot then
                            combatFireFn = v
                            return v
                        end
                    end
                end
            end
        end
        return nil
    end

    if AimAssist and typeof(AimAssist.autoFire) == "function" then
        origAutoFire = AimAssist.autoFire
        AimAssist.autoFire = function(dt, cam, char, weaponId, weaponCfg)
            if T.SilentAim and T.AutoShot then
                if not weaponId or weaponId == "" or type(weaponCfg) ~= "table" or weaponCfg.kind ~= "gun" then
                    return origAutoFire(dt, cam, char, weaponId, weaponCfg)
                end
                local weaponRange = (weaponCfg and weaponCfg.rr and weaponCfg.rr.dmg and weaponCfg.rr.dmg.range and (weaponCfg.rr.dmg.range * (GunFeel and GunFeel.M or 3.57))) or 536
                local tgt = getBestTarget(V.SilentFOV, V.SilentPart, T.SilentWallcheck, weaponRange, T.SilentAim360)
                if tgt then
                    if weaponCfg and weaponCfg.mode == "auto" then
                        return true, false
                    end
                    return false, true
                end
            end
            return origAutoFire(dt, cam, char, weaponId, weaponCfg)
        end
    end

    local aimFovCircle, silentFovCircle, targetLine = nil, nil, nil
    if typeof(Drawing) == "table" and Drawing.new then
        aimFovCircle = Drawing.new("Circle")
        aimFovCircle.Visible = false
        aimFovCircle.Thickness = 1.5
        aimFovCircle.NumSides = 64
        aimFovCircle.Color = Color3.fromRGB(100, 210, 255)
        aimFovCircle.Transparency = 0.75
        aimFovCircle.Filled = false

        silentFovCircle = Drawing.new("Circle")
        silentFovCircle.Visible = false
        silentFovCircle.Thickness = 1.5
        silentFovCircle.NumSides = 64
        silentFovCircle.Color = Color3.fromRGB(255, 65, 85)
        silentFovCircle.Transparency = 0.75
        silentFovCircle.Filled = false

        targetLine = Drawing.new("Line")
        targetLine.Visible = false
        targetLine.Thickness = 1.6
        targetLine.Color = V.TargetLineColor or Color3.fromRGB(255, 85, 110)
        targetLine.Transparency = 0.9
    end

    local Lighting = self.Services.Lighting
    local origClockTime = Lighting and Lighting.ClockTime or 14
    local origCamFOV = (Camera and Camera.FieldOfView) or 70
    local wasCustomTime = false
    local wasCustomFOV = false

    self.Sky = self.Sky or {
        Skyboxes = {
            ["Jungle"] = {
                SkyboxBk = "http://www.roblox.com/asset/?id=214399891",
                SkyboxDn = "http://www.roblox.com/asset/?id=214399887",
                SkyboxFt = "http://www.roblox.com/asset/?id=214399894",
                SkyboxLf = "http://www.roblox.com/asset/?id=214405668",
                SkyboxRt = "http://www.roblox.com/asset/?id=214399899",
                SkyboxUp = "http://www.roblox.com/asset/?id=214399889"
            },
            ["Blossom"] = {
                SkyboxBk = "http://www.roblox.com/asset/?id=271042516",
                SkyboxDn = "http://www.roblox.com/asset/?id=271077243",
                SkyboxFt = "http://www.roblox.com/asset/?id=271042556",
                SkyboxLf = "http://www.roblox.com/asset/?id=271042310",
                SkyboxRt = "http://www.roblox.com/asset/?id=271042467",
                SkyboxUp = "http://www.roblox.com/asset/?id=271077958"
            },
            ["Red night"] = {
                SkyboxBk = "http://www.roblox.com/Asset/?ID=401664839",
                SkyboxDn = "http://www.roblox.com/Asset/?ID=401664862",
                SkyboxFt = "http://www.roblox.com/Asset/?ID=401664960",
                SkyboxLf = "http://www.roblox.com/Asset/?ID=401664881",
                SkyboxRt = "http://www.roblox.com/Asset/?ID=401664901",
                SkyboxUp = "http://www.roblox.com/Asset/?ID=401664936"
            },
            ["Purple"] = {
                SkyboxBk = "http://www.roblox.com/asset/?id=13694952867",
                SkyboxDn = "http://www.roblox.com/asset/?id=13694968325",
                SkyboxFt = "http://www.roblox.com/asset/?id=13694980654",
                SkyboxLf = "http://www.roblox.com/asset/?id=13694998113",
                SkyboxRt = "http://www.roblox.com/asset/?id=13695002700",
                SkyboxUp = "http://www.roblox.com/asset/?id=13695007103"
            },
            ["Foggy"] = {
                SkyboxBk = "rbxassetid://1370717244",
                SkyboxDn = "rbxassetid://1370717336",
                SkyboxFt = "rbxassetid://1370717438",
                SkyboxLf = "rbxassetid://1370717567",
                SkyboxRt = "rbxassetid://1370717698",
                SkyboxUp = "rbxassetid://1370717782"
            },
            ["Storm"] = {
                SkyboxBk = "rbxassetid://15502511288",
                SkyboxDn = "rbxassetid://15502508460",
                SkyboxFt = "rbxassetid://15502510289",
                SkyboxLf = "rbxassetid://15502507918",
                SkyboxRt = "rbxassetid://15502509398",
                SkyboxUp = "rbxassetid://15502511911"
            },
            ["Twilight"] = {
                SkyboxBk = "rbxassetid://264908339",
                SkyboxDn = "rbxassetid://264907909",
                SkyboxFt = "rbxassetid://264909420",
                SkyboxLf = "rbxassetid://264909758",
                SkyboxRt = "rbxassetid://264908886",
                SkyboxUp = "rbxassetid://264907379"
            },
            ["Sunset Gradient"] = {
                SkyboxBk = "rbxassetid://323494035",
                SkyboxDn = "rbxassetid://323494368",
                SkyboxFt = "rbxassetid://323494130",
                SkyboxLf = "rbxassetid://323494252",
                SkyboxRt = "rbxassetid://323494067",
                SkyboxUp = "rbxassetid://323493360"
            },
        },
        Assets = {
            ["Galaxy"] = 15983996673,
            ["Anime"] = 13107361022,
        },
        CreatedSky = nil,
        OriginalSky = nil,
        OriginalSkyParent = nil,
    }
    function self:ApplySkybox(name)
        local S = self.Sky
        local lighting = self.Services.Lighting
        if not lighting then return end
        if not S.OriginalSky then
            local existing = lighting:FindFirstChildOfClass("Sky")
            if existing and existing ~= S.CreatedSky then
                S.OriginalSky = existing
                S.OriginalSkyParent = existing.Parent
                pcall(function() existing.Parent = nil end)
            end
        end
        if S.CreatedSky then
            pcall(function() S.CreatedSky:Destroy() end)
            S.CreatedSky = nil
        end
        if S.Skyboxes[name] then
            local sky = Instance.new("Sky")
            sky.Name = "DynamicSky"
            for k, v in pairs(S.Skyboxes[name]) do
                pcall(function() sky[k] = v end)
            end
            pcall(function()
                sky.CelestialBodiesShown = false
                sky.SunAngularSize = 0
                sky.MoonAngularSize = 0
            end)
            sky.Parent = lighting
            S.CreatedSky = sky
        elseif S.Assets[name] then
            local assetId = S.Assets[name]
            task.spawn(function()
                local ok, objs = pcall(function() return game:GetObjects("rbxassetid://" .. assetId) end)
                if not ok or type(objs) ~= "table" then return end
                local found = nil
                for _, o in ipairs(objs) do
                    if o:IsA("Sky") then found = o; break end
                    local s = o:FindFirstChildWhichIsA("Sky", true)
                    if s then found = s; break end
                end
                if not found or not self.Config.Toggles.CustomSky then return end
                if S.CreatedSky then pcall(function() S.CreatedSky:Destroy() end) end
                found.Name = "DynamicSky"
                pcall(function()
                    found.CelestialBodiesShown = false
                    found.SunAngularSize = 0
                    found.MoonAngularSize = 0
                end)
                found.Parent = lighting
                S.CreatedSky = found
            end)
        end
    end
    function self:RestoreSkybox()
        local S = self.Sky
        if S.CreatedSky then
            pcall(function() S.CreatedSky:Destroy() end)
            S.CreatedSky = nil
        end
        if S.OriginalSky then
            pcall(function() S.OriginalSky.Parent = S.OriginalSkyParent or self.Services.Lighting end)
            S.OriginalSky = nil
            S.OriginalSkyParent = nil
        end
    end

    local fpsSaved = { active = false, shadows = nil, fogEnd = nil, effects = {}, particles = {} }
    function self:ApplyFPSBoost(enabled)
        if enabled and not fpsSaved.active then
            fpsSaved.active = true
            if Lighting then
                fpsSaved.shadows = Lighting.GlobalShadows
                fpsSaved.fogEnd = Lighting.FogEnd
                pcall(function() Lighting.GlobalShadows = false end)
                for _, eff in ipairs(Lighting:GetChildren()) do
                    if eff:IsA("PostEffect") or eff:IsA("BloomEffect") or eff:IsA("BlurEffect") or eff:IsA("SunRaysEffect") or eff:IsA("DepthOfFieldEffect") then
                        fpsSaved.effects[eff] = eff.Enabled
                        pcall(function() eff.Enabled = false end)
                    end
                end
            end
            for _, d in ipairs(workspace:GetDescendants()) do
                if d:IsA("ParticleEmitter") or d:IsA("Trail") or d:IsA("Smoke") or d:IsA("Fire") or d:IsA("Sparkles") then
                    fpsSaved.particles[d] = d.Enabled
                    pcall(function() d.Enabled = false end)
                end
            end
            pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
        elseif not enabled and fpsSaved.active then
            fpsSaved.active = false
            if Lighting then
                if fpsSaved.shadows ~= nil then pcall(function() Lighting.GlobalShadows = fpsSaved.shadows end) end
                if fpsSaved.fogEnd ~= nil then pcall(function() Lighting.FogEnd = fpsSaved.fogEnd end) end
            end
            for eff, wasOn in pairs(fpsSaved.effects) do
                if eff and eff.Parent then pcall(function() eff.Enabled = wasOn end) end
            end
            table.clear(fpsSaved.effects)
            for p, wasOn in pairs(fpsSaved.particles) do
                if p and p.Parent then pcall(function() p.Enabled = wasOn end) end
            end
            table.clear(fpsSaved.particles)
        end
    end

    local EspGui = Instance.new("ScreenGui")
    EspGui.Name = "DynamicHub_ESP"
    EspGui.ResetOnSpawn = false
    EspGui.IgnoreGuiInset = true
    EspGui.DisplayOrder = 999998
    EspGui.AutoLocalize = false
    EspGui.Parent = PlayerGui

    local function removeESP(key)
        local entry = EspObjects[key]
        if entry then
            if entry.hl then pcall(function() entry.hl:Destroy() end) end
            if entry.bb then pcall(function() entry.bb:Destroy() end) end
            EspObjects[key] = nil
        end
    end

    local function ensureESP(key, adornee, color, labelText, useHighlight, fillTransp)
        if not adornee or not adornee.Parent then removeESP(key) return end
        local entry = EspObjects[key]
        if not entry then
            local hl = nil
            if useHighlight then
                pcall(function()
                    hl = Instance.new("Highlight")
                    hl.Name = "DH_HL"
                    hl.FillColor = color
                    hl.OutlineColor = color
                    hl.FillTransparency = fillTransp or 0.6
                    hl.OutlineTransparency = 0.05
                    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                    hl.Adornee = adornee
                    hl.Parent = EspGui
                end)
            end

            local bb, txt = nil, nil
            if labelText and labelText ~= "" then
                pcall(function()
                    bb = Instance.new("BillboardGui")
                    bb.Name = "DH_BB"
                    bb.AlwaysOnTop = true
                    bb.Size = UDim2.fromOffset(210, 40)
                    bb.StudsOffset = Vector3.new(0, 3.2, 0)
                    bb.Adornee = adornee
                    bb.Parent = EspGui

                    txt = Instance.new("TextLabel")
                    txt.BackgroundTransparency = 1
                    txt.Size = UDim2.fromScale(1, 1)
                    txt.Font = Enum.Font.GothamBold
                    txt.TextSize = 13
                    txt.TextColor3 = color
                    txt.TextStrokeTransparency = 0.3
                    txt.AutoLocalize = false
                    txt.Text = labelText
                    txt.Parent = bb
                end)
            end

            entry = { hl = hl, bb = bb, txt = txt, adornee = adornee }
            EspObjects[key] = entry
        else
            local adorneeChanged = (entry.adornee ~= adornee)
            entry.adornee = adornee
            if useHighlight then
                pcall(function()
                    if not entry.hl then
                        local hl = Instance.new("Highlight")
                        hl.Name = "DH_HL"
                        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                        hl.OutlineTransparency = 0.05
                        hl.Adornee = adornee
                        hl.Parent = EspGui
                        entry.hl = hl
                    elseif adorneeChanged then
                        entry.hl.Adornee = adornee
                    end
                    entry.hl.FillColor = color
                    entry.hl.OutlineColor = color
                    entry.hl.FillTransparency = fillTransp or 0.6
                end)
            elseif entry.hl then
                pcall(function() entry.hl:Destroy() end)
                entry.hl = nil
            end

            if labelText and labelText ~= "" then
                pcall(function()
                    if not entry.bb then
                        local bb = Instance.new("BillboardGui")
                        bb.Name = "DH_BB"
                        bb.AlwaysOnTop = true
                        bb.Size = UDim2.fromOffset(210, 40)
                        bb.StudsOffset = Vector3.new(0, 3.2, 0)
                        bb.Adornee = adornee
                        bb.Parent = EspGui
                        local txt = Instance.new("TextLabel")
                        txt.BackgroundTransparency = 1
                        txt.Size = UDim2.fromScale(1, 1)
                        txt.Font = Enum.Font.GothamBold
                        txt.TextSize = 13
                        txt.TextStrokeTransparency = 0.3
                        txt.AutoLocalize = false
                        txt.Parent = bb
                        entry.bb = bb
                        entry.txt = txt
                    elseif adorneeChanged then
                        entry.bb.Adornee = adornee
                    end
                    entry.txt.TextColor3 = color
                    entry.txt.Text = labelText
                end)
            elseif entry.bb then
                pcall(function() entry.bb:Destroy() end)
                entry.bb = nil
                entry.txt = nil
            end
        end
    end

    local function getDistanceMeters(pos)
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not hrp then return 0 end
        return math.floor((pos - hrp.Position).Magnitude * 0.28 + 0.5)
    end

    local adorneePartCache = setmetatable({}, { __mode = "k" })
    local function getAdorneePos(obj)
        if obj:IsA("BasePart") then return obj.Position end
        if obj:IsA("Model") then
            local cached = adorneePartCache[obj]
            if cached and cached.Parent then return cached.Position end
            local pp = obj:FindFirstChild("Chassis") or obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart", true)
            if pp then adorneePartCache[obj] = pp; return pp.Position end
        end
        return nil
    end

    track(LocalPlayer.Idled:Connect(function()
        if T.AntiAFK then
            pcall(function()
                VirtualUser:CaptureController()
                VirtualUser:ClickButton2(Vector2.new())
            end)
        end
    end))

    local function inputMatchesBind(input, bound)
        if not bound or typeof(bound) ~= "EnumItem" or bound == Enum.KeyCode.Unknown then return false end
        if bound.EnumType == Enum.KeyCode then
            return input.KeyCode == bound
        elseif bound.EnumType == Enum.UserInputType then
            return input.UserInputType == bound
        end
        return false
    end

    local function setFeatureByKeybind(featKey, nextState)
        local fn = self.Controls and self.Controls.Toggles and (self.Controls.Toggles[featKey] or self.Controls.Toggles[featKey:gsub("[^%w]", "")])
        if fn then
            pcall(fn, nextState, true)
        else
            self.Config.Toggles[featKey] = nextState
            if self.ApplyAllRuntimeMods then self:ApplyAllRuntimeMods() end
        end
        if self.HudSwitchUpdaters and self.HudSwitchUpdaters[featKey] then
            pcall(self.HudSwitchUpdaters[featKey], nextState)
        end
    end

    track(ProximityPromptService.PromptTriggered:Connect(function(prompt, plr)
        if plr == LocalPlayer and prompt and prompt.Name == "RRGetOut" then
            IntentionalExitTime = os.clock()
            LastCarModel = nil
        end
    end))

    local function isStopKeyDown()
        local stopBind = self.Config.CarFastStopKey or Enum.KeyCode.LeftControl
        if typeof(stopBind) == "EnumItem" and stopBind ~= Enum.KeyCode.Unknown then
            if stopBind.EnumType == Enum.KeyCode then
                return UserInputService:IsKeyDown(stopBind)
            elseif stopBind.EnumType == Enum.UserInputType then
                return UserInputService:IsMouseButtonPressed(stopBind)
            end
        end
        return false
    end

    track(UserInputService.InputBegan:Connect(function(input, gp)
        if self.State.IsListeningPopup or self.Config.IsListeningKeybind or self.Config.IsListeningMenuKey then return end
        if self.State.IgnoreKeybindUntil and tick() < self.State.IgnoreKeybindUntil then return end
        if UserInputService:GetFocusedTextBox() then return end

        local isFastExitPress = T.CarFastExit and inputMatchesBind(input, self.Config.CarFastExitKey)
        if isFastExitPress or input.KeyCode == Enum.KeyCode.F then
            IntentionalExitTime = os.clock()
            local curCar = getCurrentCar()
            LastCarModel = nil
            if isFastExitPress and curCar and CarAction then
                pcall(function() CarAction:FireServer("exit", curCar) end)
                if T.NoFallDamage then
                    task.delay(0.05, function()
                        local c = LocalPlayer.Character
                        local r = c and c:FindFirstChild("HumanoidRootPart")
                        if r then
                            r.AssemblyLinearVelocity = Vector3.zero
                            r.AssemblyAngularVelocity = Vector3.zero
                        end
                    end)
                end
            end
            return
        end

        if gp then return end

        if input.KeyCode == self.Config.MenuKey then
            self:ToggleMenu()
            if self.State.ModalUnlock then
                self.State.ModalUnlock.Visible = self.State.IsOpen
            end
            return
        end

        for featKey, bound in pairs(self.Config.FeatureKeybinds or {}) do
            if inputMatchesBind(input, bound) then
                local mode = (self.Config.FeatureKeybindModes and self.Config.FeatureKeybindModes[featKey]) or "Toggle"
                if mode == "Hold" then
                    setFeatureByKeybind(featKey, true)
                else
                    local cur = self.Config.Toggles[featKey] or false
                    setFeatureByKeybind(featKey, not cur)
                end
            end
        end
    end))

    track(UserInputService.InputEnded:Connect(function(input)
        if self.State.IsListeningPopup or self.Config.IsListeningKeybind then return end
        for featKey, bound in pairs(self.Config.FeatureKeybinds or {}) do
            local mode = (self.Config.FeatureKeybindModes and self.Config.FeatureKeybindModes[featKey]) or "Toggle"
            if mode == "Hold" and inputMatchesBind(input, bound) then
                setFeatureByKeybind(featKey, false)
            end
        end
    end))

    local noclipRayParams = RaycastParams.new()
    noclipRayParams.FilterType = Enum.RaycastFilterType.Exclude
    noclipRayParams.RespectCanCollide = true

    local waterRayParams = RaycastParams.new()
    waterRayParams.FilterType = Enum.RaycastFilterType.Exclude
    waterRayParams.IgnoreWater = false
    local waterPlatform = nil
    local carWaterPlatform = nil

    track(RunService.Stepped:Connect(function()
        if T.CarDriveOnWater then
            local myCar, ch = getCurrentCar()
            if myCar and ch then
                waterRayParams.FilterDescendantsInstances = carWaterPlatform and { myCar, carWaterPlatform } or { myCar }
                local pos = ch.Position
                local look = ch.CFrame.LookVector
                local right = ch.CFrame.RightVector
                local vel = ch.AssemblyLinearVelocity
                local flatVel = Vector3.new(vel.X, 0, vel.Z)
                local probePoints = {
                    pos,
                    pos + look * 12,
                    pos - look * 8,
                    pos + right * 6,
                    pos - right * 6,
                }
                if flatVel.Magnitude > 5 then
                    table.insert(probePoints, pos + flatVel * 0.25)
                end
                local foundWaterY = nil
                for _, pt in ipairs(probePoints) do
                    local wHit = workspace:Raycast(pt + Vector3.new(0, 25, 0), Vector3.new(0, -80, 0), waterRayParams)
                    if wHit and wHit.Material == Enum.Material.Water then
                        if not foundWaterY or wHit.Position.Y > foundWaterY then
                            foundWaterY = wHit.Position.Y
                        end
                    end
                end
                if foundWaterY then
                    if not carWaterPlatform or not carWaterPlatform.Parent then
                        carWaterPlatform = Instance.new("Part")
                        carWaterPlatform.Name = "DH_CarWaterWalk"
                        carWaterPlatform.Anchored = true
                        carWaterPlatform.CanCollide = true
                        carWaterPlatform.Transparency = 1
                        carWaterPlatform.Size = Vector3.new(80, 2, 80)
                        carWaterPlatform.Parent = workspace
                    end
                    local surfY = foundWaterY + 3.2
                    carWaterPlatform.CanCollide = true
                    carWaterPlatform.CFrame = CFrame.new(pos.X, surfY - 1.0, pos.Z)
                    if pos.Y < surfY + 2.4 then
                        ch.CFrame = CFrame.new(pos.X, surfY + 2.6, pos.Z) * ch.CFrame.Rotation
                        if vel.Y < 0 then
                            ch.AssemblyLinearVelocity = Vector3.new(vel.X, 0, vel.Z)
                        end
                    end
                elseif carWaterPlatform then
                    carWaterPlatform.CanCollide = false
                end
            elseif carWaterPlatform then
                carWaterPlatform.CanCollide = false
            end
        elseif carWaterPlatform then
            pcall(function() carWaterPlatform:Destroy() end)
            carWaterPlatform = nil
        end
        if T.PlayerWalkOnWater and not T.PlayerFly then
            local char = LocalPlayer.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hrp and hum and not hum.SeatPart then
                waterRayParams.FilterDescendantsInstances = waterPlatform and { char, waterPlatform } or { char }
                local wHit = workspace:Raycast(hrp.Position + Vector3.new(0, 12, 0), Vector3.new(0, -30, 0), waterRayParams)
                if wHit and wHit.Material == Enum.Material.Water then
                    if not waterPlatform or not waterPlatform.Parent then
                        waterPlatform = Instance.new("Part")
                        waterPlatform.Name = "DH_WaterWalk"
                        waterPlatform.Anchored = true
                        waterPlatform.CanCollide = true
                        waterPlatform.Transparency = 1
                        waterPlatform.Size = Vector3.new(14, 1, 14)
                        waterPlatform.Parent = workspace
                    end
                    waterPlatform.CanCollide = true
                    waterPlatform.CFrame = CFrame.new(hrp.Position.X, wHit.Position.Y - 0.5, hrp.Position.Z)
                    if hum:GetState() == Enum.HumanoidStateType.Swimming or hrp.Position.Y < wHit.Position.Y + 1.5 then
                        local targetY = wHit.Position.Y + hum.HipHeight + (hrp.Size.Y * 0.5)
                        hrp.CFrame = CFrame.new(hrp.Position.X, targetY, hrp.Position.Z) * hrp.CFrame.Rotation
                        local vel = hrp.AssemblyLinearVelocity
                        if vel.Y < 0 then hrp.AssemblyLinearVelocity = Vector3.new(vel.X, 0, vel.Z) end
                        pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end)
                    end
                elseif waterPlatform then
                    waterPlatform.CanCollide = false
                end
            elseif waterPlatform then
                waterPlatform.CanCollide = false
            end
        elseif waterPlatform then
            pcall(function() waterPlatform:Destroy() end)
            waterPlatform = nil
        end

        if T.PlayerNoclip then
            setCharacterCollide(false)
            local char = LocalPlayer.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hrp and hum and not hum.SeatPart and not T.PlayerFly and not UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                noclipRayParams.FilterDescendantsInstances = { char }
                local hit = workspace:Raycast(hrp.Position, Vector3.new(0, -4.5, 0), noclipRayParams)
                if hit and hrp.AssemblyLinearVelocity.Y < 0 then
                    local vel = hrp.AssemblyLinearVelocity
                    hrp.AssemblyLinearVelocity = Vector3.new(vel.X, 0, vel.Z)
                end
            end
        elseif T.CarNoclip then
            local myCar = getCurrentCar()
            if myCar then
                setCharacterCollide(false)
            elseif not T.PlayerNoclip then
                setCharacterCollide(true)
            end
        end
        if T.CarFastStop and isStopKeyDown() then
            local _, ch = getCurrentCar()
            if ch then
                ch.AssemblyLinearVelocity = Vector3.zero
                ch.AssemblyAngularVelocity = Vector3.zero
                local vf = ch:FindFirstChild("Force")
                if vf and vf:IsA("VectorForce") then vf.Force = Vector3.zero end
            end
        end
    end))

    local RoleInfo = {
        Police   = { tag = "Police",   color = Color3.fromRGB(50, 160, 255) },
        Criminal = { tag = "Criminal", color = Color3.fromRGB(255, 65, 85) },
        Civilian = { tag = "Civilian", color = Color3.fromRGB(70, 235, 115) },
    }

    local wasCarNoclipActive = false
    local espTimer, noclipTimer, chamsTimer, lastAutoShot = 0, 0, 0.15, 0
    local arrowPool = {}
    local arrowAssetId = nil
    local arrowAssetTried = false
    local function getArrowEntry(idx)
        local e = arrowPool[idx]
        if not e then
            e = {}
            if EspGui then
                local img = Instance.new("ImageLabel")
                img.Name = "DynArrow_" .. idx
                img.AnchorPoint = Vector2.new(0.5, 0.5)
                img.BackgroundTransparency = 1
                img.ScaleType = Enum.ScaleType.Fit
                img.Visible = false
                img.ZIndex = 10
                img.Parent = EspGui

                local txt = Instance.new("TextLabel")
                txt.Name = "DynArrowTxt_" .. idx
                txt.AnchorPoint = Vector2.new(0.5, 0.5)
                txt.Size = UDim2.fromOffset(180, 16)
                txt.BackgroundTransparency = 1
                txt.Font = Enum.Font.GothamBold
                txt.TextSize = 11
                txt.TextStrokeTransparency = 0.25
                txt.TextStrokeColor3 = Color3.fromRGB(10, 10, 14)
                txt.Visible = false
                txt.ZIndex = 11
                txt.Parent = EspGui

                e.img = img
                e.txt = txt
            end
            if typeof(Drawing) == "table" and Drawing.new then
                local outline = Drawing.new("Triangle")
                outline.Filled = true
                outline.Color = Color3.fromRGB(10, 10, 14)
                outline.Transparency = 0.85
                outline.Visible = false

                local fill = Drawing.new("Triangle")
                fill.Filled = true
                fill.Transparency = 0.92
                fill.Visible = false

                local lbl = Drawing.new("Text")
                lbl.Size = 12
                lbl.Font = 2
                lbl.Center = true
                lbl.Outline = true
                lbl.OutlineColor = Color3.fromRGB(10, 10, 14)
                lbl.Visible = false

                e.outline = outline
                e.fill = fill
                e.lbl = lbl
            end
            arrowPool[idx] = e
        end
        return e
    end
    local function hideArrowEntry(e)
        if e.img then e.img.Visible = false end
        if e.txt then e.txt.Visible = false end
        if e.outline then e.outline.Visible = false end
        if e.fill then e.fill.Visible = false end
        if e.lbl then e.lbl.Visible = false end
    end
    local skeletonPool = {}
    local skeletonBoneCache = setmetatable({}, { __mode = "k" })
    local R15_BONES = {
        { "Head", "UpperTorso" },
        { "UpperTorso", "LowerTorso" },
        { "UpperTorso", "LeftUpperArm" }, { "LeftUpperArm", "LeftLowerArm" }, { "LeftLowerArm", "LeftHand" },
        { "UpperTorso", "RightUpperArm" }, { "RightUpperArm", "RightLowerArm" }, { "RightLowerArm", "RightHand" },
        { "LowerTorso", "LeftUpperLeg" }, { "LeftUpperLeg", "LeftLowerLeg" }, { "LeftLowerLeg", "LeftFoot" },
        { "LowerTorso", "RightUpperLeg" }, { "RightUpperLeg", "RightLowerLeg" }, { "RightLowerLeg", "RightFoot" },
    }
    local R6_BONES = {
        { "Head", "Torso" },
        { "Torso", "Left Arm" }, { "Torso", "Right Arm" },
        { "Torso", "Left Leg" }, { "Torso", "Right Leg" },
    }
    local function getSkeletonPairs(char)
        local cached = skeletonBoneCache[char]
        if cached and cached.head and cached.head.Parent == char then
            return cached.pairs
        end
        local head = char:FindFirstChild("Head")
        local template = char:FindFirstChild("UpperTorso") and R15_BONES or R6_BONES
        local pairsList = {}
        for _, names in ipairs(template) do
            local p1 = char:FindFirstChild(names[1])
            local p2 = char:FindFirstChild(names[2])
            if p1 and p2 then
                table.insert(pairsList, { p1, p2 })
            end
        end
        if #pairsList > 0 then
            skeletonBoneCache[char] = { head = head, pairs = pairsList }
        end
        return pairsList
    end
    local function getSkelLine(idx)
        local ln = skeletonPool[idx]
        if not ln and typeof(Drawing) == "table" and Drawing.new then
            ln = Drawing.new("Line")
            ln.Thickness = 1.4
            ln.Transparency = 0.9
            ln.Visible = false
            skeletonPool[idx] = ln
        end
        return ln
    end
    local wasPlayerFlying = false
    local wasSpinning = false
    local spinAngle = 0
    local fakeLieTrack, fakeLieHum = nil, nil
    local fakeLieAnim = Instance.new("Animation")
    fakeLieAnim.AnimationId = "rbxassetid://100520699570880"
    local cachedFences = {}
    local fenceScanAt = 0

    local selfChamsState = { Highlights = {}, Originals = {}, HiddenClothes = {}, LastStyle = nil }
    local weaponChamsState = { Highlights = {}, Originals = {}, HiddenClothes = {}, LastStyle = nil }
    local myCarChamsState = { Highlights = {}, Originals = {}, HiddenClothes = {}, LastStyle = nil }
    local vehChamsState = { Highlights = {}, Originals = {}, HiddenClothes = {}, LastStyle = nil }

    local chamsLoSParams = RaycastParams.new()
    chamsLoSParams.FilterType = Enum.RaycastFilterType.Exclude
    chamsLoSParams.RespectCanCollide = true

    local function getChamsColors(style, customColor)
        if style == "Rainbow" then
            local rainbow = Color3.fromHSV((os.clock() * 0.75) % 1, 0.85, 1)
            return rainbow, rainbow
        end
        local col = customColor or Color3.fromRGB(160, 60, 255)
        return col, col
    end

    local function clearChamsState(state)
        for inst, hl in pairs(state.Highlights) do
            if hl then pcall(function() hl:Destroy() end) end
        end
        table.clear(state.Highlights)
        for inst, origParent in pairs(state.HiddenClothes or {}) do
            if inst and origParent and origParent.Parent then
                pcall(function() inst.Parent = origParent end)
            end
        end
        if state.HiddenClothes then table.clear(state.HiddenClothes) end
        for part, data in pairs(state.Originals) do
            if part and part.Parent then
                pcall(function()
                    if data.Material then part.Material = data.Material end
                    if data.Color then part.Color = data.Color end
                    if data.Transparency ~= nil then part.Transparency = data.Transparency end
                    if data.Reflectance ~= nil then part.Reflectance = data.Reflectance end
                    if data.TextureID ~= nil and part:IsA("MeshPart") then
                        part.TextureID = data.TextureID
                    end
                    if data.SurfaceAppearance and data.SurfaceAppearance.Parent == nil then
                        data.SurfaceAppearance.Parent = part
                    end
                    if data.SpecialMesh and data.SpecialMesh.Parent == part and data.SpecialMeshTextureId ~= nil then
                        data.SpecialMesh.TextureId = data.SpecialMeshTextureId
                    end
                end)
            end
        end
        table.clear(state.Originals)
        state.LastStyle = nil
    end

    local function applyChams(state, adorneeList, partList, style, customColor, alwaysOnTop, hlName, stripTextures, hideClothesChar)
        if state.LastStyle ~= style then
            clearChamsState(state)
            state.LastStyle = style
        end
        local fillCol = getChamsColors(style, customColor)

        if hideClothesChar and hideClothesChar.Parent then
            for _, cl in ipairs(hideClothesChar:GetChildren()) do
                if cl:IsA("Shirt") or cl:IsA("Pants") or cl:IsA("ShirtGraphic") then
                    state.HiddenClothes[cl] = hideClothesChar
                    cl.Parent = nil
                end
            end
        end

        local activeAdornees = {}
        local needHl = (style ~= "ForceField") or alwaysOnTop
        if needHl then
            for _, adr in ipairs(adorneeList) do
                if adr and adr.Parent then
                    activeAdornees[adr] = true
                    local hl = state.Highlights[adr]
                    if not hl or not hl.Parent then
                        pcall(function()
                            hl = Instance.new("Highlight")
                            hl.Name = hlName
                            hl.Adornee = adr
                            hl.Parent = EspGui
                            state.Highlights[adr] = hl
                        end)
                    end
                    if hl then
                        hl.DepthMode = alwaysOnTop and Enum.HighlightDepthMode.AlwaysOnTop or Enum.HighlightDepthMode.Occluded
                        if style == "ForceField" then
                            hl.OutlineTransparency = 0
                            hl.OutlineColor = fillCol
                            hl.FillTransparency = 0.65
                            hl.FillColor = fillCol
                        elseif style == "Chromatic" then
                            hl.OutlineTransparency = 1
                            hl.FillTransparency = alwaysOnTop and 0.45 or 0.75
                            hl.FillColor = fillCol
                        else
                            hl.OutlineTransparency = 1
                            hl.FillTransparency = 0
                            hl.FillColor = fillCol
                        end
                    end
                end
            end
        end
        for adr, hl in pairs(state.Highlights) do
            if not activeAdornees[adr] then
                pcall(function() hl:Destroy() end)
                state.Highlights[adr] = nil
            end
        end

        local occludedMap = {}
        local anyOccluded = false
        if style == "ForceField" and alwaysOnTop and Camera then
            local camPos = Camera.CFrame.Position
            for _, adr in ipairs(adorneeList) do
                if adr and adr.Parent then
                    local hostPart = adr:IsA("BasePart") and adr or adr:FindFirstChild("Chassis") or adr:FindFirstChild("HumanoidRootPart") or adr.PrimaryPart or adr:FindFirstChildWhichIsA("BasePart", true)
                    if hostPart then
                        chamsLoSParams.FilterDescendantsInstances = { LocalPlayer.Character, adr, Camera }
                        local hit = workspace:Raycast(camPos, hostPart.Position - camPos, chamsLoSParams)
                        if hit then
                            occludedMap[adr] = true
                            anyOccluded = true
                        end
                    end
                end
            end
        end

        local activeParts = {}
        for _, p in ipairs(partList) do
            if p and p.Parent then
                activeParts[p] = true
                if not state.Originals[p] then
                    local rec = {
                        Material = p.Material,
                        Color = p.Color,
                        Transparency = p.Transparency,
                        Reflectance = p.Reflectance,
                    }
                    if stripTextures then
                        if p:IsA("MeshPart") then
                            rec.TextureID = p.TextureID
                            local sa = p:FindFirstChildOfClass("SurfaceAppearance")
                            if sa then
                                rec.SurfaceAppearance = sa
                                sa.Parent = nil
                            end
                            pcall(function() p.TextureID = "" end)
                        end
                        local sm = p:FindFirstChildOfClass("SpecialMesh")
                        if sm then
                            rec.SpecialMesh = sm
                            rec.SpecialMeshTextureId = sm.TextureId
                            pcall(function() sm.TextureId = "" end)
                        end
                    end
                    state.Originals[p] = rec
                end
                if style == "ForceField" then
                    local isBehindWall = false
                    if anyOccluded then
                        for adr in pairs(occludedMap) do
                            if p == adr or p:IsDescendantOf(adr) then
                                isBehindWall = true
                                break
                            end
                        end
                    end
                    p.Material = isBehindWall and Enum.Material.SmoothPlastic or Enum.Material.ForceField
                    p.Color = fillCol
                    p.Reflectance = 0
                elseif style == "Chromatic" then
                    p.Material = Enum.Material.Glass
                    p.Color = fillCol
                    p.Reflectance = 0.85
                else
                    p.Material = Enum.Material.SmoothPlastic
                    p.Color = fillCol
                    p.Reflectance = 0
                end
            end
        end
        for p, data in pairs(state.Originals) do
            if not activeParts[p] or not p.Parent then
                if p and p.Parent then
                    pcall(function()
                        if data.Material then p.Material = data.Material end
                        if data.Color then p.Color = data.Color end
                        if data.Transparency ~= nil then p.Transparency = data.Transparency end
                        if data.Reflectance ~= nil then p.Reflectance = data.Reflectance end
                        if data.TextureID ~= nil and p:IsA("MeshPart") then p.TextureID = data.TextureID end
                        if data.SurfaceAppearance and data.SurfaceAppearance.Parent == nil then data.SurfaceAppearance.Parent = p end
                        if data.SpecialMesh and data.SpecialMesh.Parent == p and data.SpecialMeshTextureId ~= nil then data.SpecialMesh.TextureId = data.SpecialMeshTextureId end
                    end)
                end
                state.Originals[p] = nil
            end
        end
    end

    local function isBindHeld(bind)
        if not bind or typeof(bind) ~= "EnumItem" or bind == Enum.KeyCode.Unknown then return false end
        if bind.EnumType == Enum.KeyCode then
            return UserInputService:IsKeyDown(bind)
        elseif bind.EnumType == Enum.UserInputType then
            return UserInputService:IsMouseButtonPressed(bind)
        end
        return false
    end

    local function scanFences()
        table.clear(cachedFences)
        local map = workspace:FindFirstChild("LootyMap")
        local markers = map and map:FindFirstChild("RRMarkers")
        if not markers then return end
        for _, d in ipairs(markers:GetDescendants()) do
            if d:IsA("ProximityPrompt") then
                local objText = tostring(d.ObjectText or "")
                local low = objText:lower()
                if low:find("fence") or low:find("money exchanger") or low:find("exchanger") then
                    local host = d.Parent
                    if host and host:IsA("Attachment") then host = host.Parent end
                    if host and host.Parent then
                        table.insert(cachedFences, { inst = host, label = objText ~= "" and objText or "Fence" })
                    end
                end
            end
        end
    end

    track(LocalPlayer.CharacterAdded:Connect(function()
        fakeLieTrack = nil
        fakeLieHum = nil
        wasPlayerFlying = false
    end))

    track(workspace.DescendantAdded:Connect(function(inst)
        if T.InstantInteract and inst:IsA("ProximityPrompt") then
            if SavedPromptDurations[inst] == nil then
                SavedPromptDurations[inst] = inst.HoldDuration
            end
            inst.HoldDuration = 0
        end
    end))

    pcall(function()
        local pps = game:GetService("ProximityPromptService")
        track(pps.PromptButtonHoldBegan:Connect(function(prompt)
            if T.InstantInteract and prompt and prompt.Parent then
                if SavedPromptDurations[prompt] == nil then
                    SavedPromptDurations[prompt] = prompt.HoldDuration
                end
                prompt.HoldDuration = 0
            end
        end))
    end)

    pcall(function()
        RunService:UnbindFromRenderStep("DynamicHubMouseUnlock")
    end)
    RunService:BindToRenderStep("DynamicHubMouseUnlock", Enum.RenderPriority.Last.Value, function()
        local mOpen = self.State.IsOpen and self.State.MainFrame and self.State.MainFrame.Visible
        if self.State.ModalUnlock then
            self.State.ModalUnlock.Visible = mOpen and true or false
        end
        if mOpen then
            UserInputService.MouseBehavior = Enum.MouseBehavior.Default
            UserInputService.MouseIconEnabled = true
        end
    end)

    track(RunService.RenderStepped:Connect(function(dt)
        Camera = workspace.CurrentCamera
        local menuOpen = self.State.IsOpen and self.State.MainFrame and self.State.MainFrame.Visible

        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local myCar, chassis = getCurrentCar()

        if myCar and chassis then
            LastOwnedCar = myCar
            if T.CarAntiVoid then
                if chassis.Position.Y > 1 then
                    LastSafeCarCF = chassis.CFrame
                elseif chassis.Position.Y < -6 and LastSafeCarCF then
                    chassis.CFrame = LastSafeCarCF + Vector3.new(0, 4, 0)
                    chassis.AssemblyLinearVelocity = Vector3.zero
                    chassis.AssemblyAngularVelocity = Vector3.zero
                end
            end
            if T.CarFastStop and isStopKeyDown() then
                chassis.AssemblyLinearVelocity = Vector3.zero
                chassis.AssemblyAngularVelocity = Vector3.zero
                local vf = chassis:FindFirstChild("Force")
                if vf and vf:IsA("VectorForce") then vf.Force = Vector3.zero end
            elseif T.CarFly and Camera then
                local move = Vector3.zero
                local cf = Camera.CFrame
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then move = move + cf.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then move = move - cf.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then move = move + cf.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then move = move - cf.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then move = move + Vector3.yAxis end
                if UserInputService:IsKeyDown(Enum.KeyCode.Q) then move = move - Vector3.yAxis end
                local flySpd = math.clamp(V.CarFlySpeed or 80, 30, 115)
                local vel = (move.Magnitude > 0.01) and (move.Unit * flySpd) or Vector3.new(0, 0.5, 0)
                chassis.AssemblyLinearVelocity = vel
                chassis.AssemblyAngularVelocity = Vector3.zero
                local flatLook = Vector3.new(cf.LookVector.X, 0, cf.LookVector.Z)
                if flatLook.Magnitude > 0.01 then
                    chassis.CFrame = chassis.CFrame:Lerp(CFrame.lookAt(chassis.Position, chassis.Position + flatLook.Unit), math.min(1, dt * 8))
                end
            end
        else
            if T.PlayerFly and hum and hrp and Camera then
                wasPlayerFlying = true
                hum.PlatformStand = true
                local move = Vector3.zero
                local cf = Camera.CFrame
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then move = move + cf.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then move = move - cf.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then move = move + cf.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then move = move - cf.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move = move + Vector3.yAxis end
                if UserInputService:IsKeyDown(Enum.KeyCode.Q) or UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then move = move - Vector3.yAxis end
                local spd = math.clamp(V.PlayerFlySpeed or 50, 16, 150)
                hrp.AssemblyLinearVelocity = (move.Magnitude > 0.01) and (move.Unit * spd) or Vector3.new(0, 0.5, 0)
                hrp.AssemblyAngularVelocity = Vector3.zero
                local flatLook = Vector3.new(cf.LookVector.X, 0, cf.LookVector.Z)
                if flatLook.Magnitude > 0.01 then
                    hrp.CFrame = hrp.CFrame:Lerp(CFrame.lookAt(hrp.Position, hrp.Position + flatLook.Unit), math.min(1, dt * 10))
                end
            else
                if wasPlayerFlying then
                    wasPlayerFlying = false
                    if hum then hum.PlatformStand = false end
                    if hrp then hrp.AssemblyLinearVelocity = Vector3.zero end
                end
                if T.PlayerSpeed and hum and hrp then
                    hum.WalkSpeed = V.PlayerSpeedValue
                    if hum.MoveDirection.Magnitude > 0.05 then
                        local flat = hum.MoveDirection.Unit * V.PlayerSpeedValue
                        hrp.AssemblyLinearVelocity = Vector3.new(flat.X, hrp.AssemblyLinearVelocity.Y, flat.Z)
                    end
                end
            end
        end

        if T.CarNoclip and myCar and chassis then
            if not wasCarNoclipActive then
                wasCarNoclipActive = true
                noclipTimer = 0
                setCarNoclip(true)
            else
                noclipTimer = noclipTimer + dt
                if noclipTimer >= 1.0 then noclipTimer = 0; setCarNoclip(true) end
            end
        elseif wasCarNoclipActive or next(SavedNoclipParts) ~= nil then
            wasCarNoclipActive = false
            noclipTimer = 0
            setCarNoclip(false)
        end

        local mouseLoc = UserInputService:GetMouseLocation()
        if aimFovCircle then
            aimFovCircle.Visible = T.Aimbot
            if T.Aimbot then
                aimFovCircle.Position = mouseLoc
                aimFovCircle.Radius = V.AimbotFOV
            end
        end
        if silentFovCircle then
            local showSilent = T.SilentAim and not T.SilentAim360
            silentFovCircle.Visible = showSilent
            if showSilent then
                silentFovCircle.Position = mouseLoc
                silentFovCircle.Radius = V.SilentFOV
            end
        end

        if T.SilentAim and T.AutoShot and not (myCar and chassis) and char and not char:GetAttribute("RRReloading") and not char:GetAttribute("RRState") and not char:GetAttribute("RRCargo") then
            local canShoot = true
            if RolesModule and RolesModule.canUseWeapons then
                local okCan, resCan = pcall(RolesModule.canUseWeapons, LocalPlayer)
                if okCan then canShoot = resCan == true end
            end
            if canShoot then
                local wId = char:GetAttribute("Weapon")
                local wCfg = wId and WeaponsConfig and WeaponsConfig[wId]
                if not wCfg or wCfg.kind ~= "gun" then
                    canShoot = false
                end
            end
            if canShoot and os.clock() - lastAutoShot >= 0.02 then
                local tgt = getBestTarget(V.SilentFOV, V.SilentPart, T.SilentWallcheck, getCurrentWeaponRange(), T.SilentAim360)
                if tgt then
                    local fireFn = getCombatFireFn()
                    if fireFn then
                        lastAutoShot = os.clock()
                        local getId = getthreadidentity or get_thread_identity or (syn and syn.get_thread_identity)
                        local setId = setthreadidentity or set_thread_identity or (syn and syn.set_thread_identity)
                        local oldId = (typeof(getId) == "function") and getId() or nil
                        if typeof(setId) == "function" then pcall(setId, 2) end
                        pcall(fireFn, false)
                        if typeof(setId) == "function" and oldId ~= nil then pcall(setId, oldId) end
                    end
                end
            end
        end

        if T.TriggerBot == true and not menuOpen and not (myCar and chassis) and char and Camera and not char:GetAttribute("RRReloading") then
            local canTrig = true
            if RolesModule and RolesModule.canUseWeapons then
                local okCan, resCan = pcall(RolesModule.canUseWeapons, LocalPlayer)
                if okCan then canTrig = resCan == true end
            end
            if canTrig and os.clock() - lastAutoShot >= 0.05 then
                local ray = Camera:ViewportPointToRay(mouseLoc.X, mouseLoc.Y)
                trigRayParams.FilterDescendantsInstances = { char }
                local hit = workspace:Raycast(ray.Origin, ray.Direction * getCurrentWeaponRange(), trigRayParams)
                if hit and hit.Instance then
                    local hitModel = hit.Instance:FindFirstAncestorOfClass("Model")
                    local hitPlr = hitModel and Players:GetPlayerFromCharacter(hitModel)
                    if hitPlr and isEnemy(hitPlr, T.AimbotTeamCheck, T.AimbotPartyCheck, T.AimbotIgnoreCivilians) and isAlive(hitModel, T.AimbotIgnoreKnocked, T.AimbotIgnoreArrested) then
                        lastAutoShot = os.clock()
                        if typeof(mouse1click) == "function" then
                            pcall(mouse1click)
                        elseif self.Services.VirtualInputManager then
                            pcall(function()
                                self.Services.VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 1)
                                self.Services.VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 1)
                            end)
                        end
                    end
                end
            end
        end

        if #activeTracers > 0 then
            local nowT = os.clock()
            for i = #activeTracers, 1, -1 do
                local tr = activeTracers[i]
                local elapsed = nowT - tr.t0
                if elapsed >= tr.dur or not tr.beam or not tr.beam.Parent then
                    pcall(function() if tr.beam then tr.beam:Destroy() end end)
                    pcall(function() if tr.chain then tr.chain:Destroy() end end)
                    pcall(function() if tr.a0 then tr.a0:Destroy() end end)
                    pcall(function() if tr.a1 then tr.a1:Destroy() end end)
                    table.remove(activeTracers, i)
                else
                    local alpha = math.clamp(elapsed / tr.dur, 0, 1)
                    tr.beam.Transparency = NumberSequence.new(0.05 + alpha * 0.95)
                    if tr.chain and tr.chain.Parent then
                        tr.chain.Transparency = makeChainTransparency(alpha)
                    end
                end
            end
        end

        if T.KillEffect or T.KillSound then
            local nowK = os.clock()
            for c, tHit in pairs(recentHitChars) do
                if not c.Parent or (nowK - tHit) > 6 then
                    recentHitChars[c] = nil
                else
                    local cHum = c:FindFirstChildOfClass("Humanoid")
                    if cHum and cHum.Health <= 0 and not killEffectPlayed[c] then
                        killEffectPlayed[c] = true
                        recentHitChars[c] = nil
                        if T.KillEffect then
                            local cRoot = c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("Head")
                            if cRoot then spawnKillEffect(cRoot.Position) end
                        end
                        if T.KillSound then
                            playKillSound(false)
                        end
                    end
                end
            end
        end

        if T.CustomTime and Lighting then
            if not wasCustomTime then
                origClockTime = Lighting.ClockTime
                wasCustomTime = true
            end
            Lighting.ClockTime = V.TimeOfDay or 14
        elseif wasCustomTime and Lighting then
            wasCustomTime = false
            Lighting.ClockTime = origClockTime
        end

        if T.CustomFOV and Camera then
            if not wasCustomFOV then
                origCamFOV = Camera.FieldOfView
                wasCustomFOV = true
            end
            Camera.FieldOfView = math.clamp(V.CameraFOV or 80, 60, 120)
        elseif wasCustomFOV and Camera then
            wasCustomFOV = false
            Camera.FieldOfView = origCamFOV
        end

        if targetLine then
            if T.TargetLine and Camera and (T.SilentAim or T.Aimbot) then
                local tgtPart = nil
                local wRange = getCurrentWeaponRange()
                if T.SilentAim then
                    tgtPart = getBestTarget(V.SilentFOV, V.SilentPart, T.SilentWallcheck, wRange, T.SilentAim360)
                end
                if not tgtPart and T.Aimbot then
                    tgtPart = getBestTarget(V.AimbotFOV, "Head", T.AimbotWallcheck, wRange, false, T.AimbotIgnoreKnocked, T.AimbotIgnoreArrested, T.AimbotTeamCheck, T.AimbotPartyCheck, false, T.AimbotIgnoreCivilians)
                end
                if tgtPart then
                    local sp, onScreen = Camera:WorldToViewportPoint(tgtPart.Position)
                    if onScreen and sp.Z > 0 then
                        local vp = Camera.ViewportSize
                        targetLine.From = Vector2.new(vp.X * 0.5, vp.Y * 0.5)
                        targetLine.To = Vector2.new(sp.X, sp.Y)
                        targetLine.Color = V.TargetLineColor or Color3.fromRGB(255, 85, 110)
                        targetLine.Visible = true
                    else
                        targetLine.Visible = false
                    end
                else
                    targetLine.Visible = false
                end
            else
                targetLine.Visible = false
            end
        end

        if T.ESP_Skeleton and Camera and typeof(Drawing) == "table" and Drawing.new then
            local skelUsed = 0
            local maxEspDist = math.clamp(V.ESP_MaxDist or 300, 25, 1000)
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and isAlive(plr.Character) then
                    local c = plr.Character
                    local h = c:FindFirstChild("HumanoidRootPart")
                    if h and getDistanceMeters(h.Position) <= maxEspDist then
                        local role = getRole(plr)
                        local col = (RoleInfo[role] and RoleInfo[role].color) or Color3.fromRGB(220, 220, 220)
                        for _, pair in ipairs(getSkeletonPairs(c)) do
                            local p1, p2 = pair[1], pair[2]
                            if p1.Parent and p2.Parent then
                                local s1, on1 = Camera:WorldToViewportPoint(p1.Position)
                                local s2, on2 = Camera:WorldToViewportPoint(p2.Position)
                                if on1 and on2 and s1.Z > 0 and s2.Z > 0 then
                                    skelUsed = skelUsed + 1
                                    local ln = getSkelLine(skelUsed)
                                    if ln then
                                        ln.From = Vector2.new(s1.X, s1.Y)
                                        ln.To = Vector2.new(s2.X, s2.Y)
                                        ln.Color = col
                                        ln.Visible = true
                                    end
                                end
                            end
                        end
                    end
                end
            end
            for i = skelUsed + 1, #skeletonPool do
                skeletonPool[i].Visible = false
            end
        elseif #skeletonPool > 0 then
            for _, ln in ipairs(skeletonPool) do
                ln.Visible = false
            end
        end

        if not menuOpen and T.Aimbot and typeof(mousemoverel) == "function" then
            local active = (not T.AimbotHoldRMB) or isBindHeld(self.Config.AimbotKey or Enum.UserInputType.MouseButton2)
            if active then
                local targetPart = getBestTarget(V.AimbotFOV, "Head", T.AimbotWallcheck, getCurrentWeaponRange(), false, T.AimbotIgnoreKnocked, T.AimbotIgnoreArrested, T.AimbotTeamCheck, T.AimbotPartyCheck, false, T.AimbotIgnoreCivilians)
                if targetPart and Camera then
                    local screenPos, onScreen = Camera:WorldToViewportPoint(targetPart.Position)
                    if onScreen and screenPos.Z > 0 then
                        local smooth = math.max(1, V.AimbotSmooth)
                        mousemoverel((screenPos.X - mouseLoc.X) / smooth, (screenPos.Y - mouseLoc.Y) / smooth)
                    end
                end
            end
        end

        if T.Spinbot and hum and hrp and hum.Health > 0 and not (myCar and chassis) and not T.PlayerFly then
            wasSpinning = true
            hum.AutoRotate = false
            spinAngle = (spinAngle + dt * (V.SpinSpeed or 25)) % (math.pi * 2)
            hrp.CFrame = CFrame.new(hrp.Position) * CFrame.Angles(0, spinAngle, 0)
        elseif wasSpinning then
            wasSpinning = false
            if hum then hum.AutoRotate = true end
        end

        if T.FakeLie and hum and hum.Health > 0 and not (myCar and chassis) then
            local animator = hum:FindFirstChildOfClass("Animator") or hum
            if not fakeLieTrack or fakeLieHum ~= hum then
                if fakeLieTrack then pcall(function() fakeLieTrack:Stop(0) end) end
                fakeLieHum = hum
                local okLoad, tr = pcall(function() return animator:LoadAnimation(fakeLieAnim) end)
                if okLoad and tr then
                    tr.Looped = true
                    tr.Priority = Enum.AnimationPriority.Action4
                    fakeLieTrack = tr
                end
            end
            if fakeLieTrack and not fakeLieTrack.IsPlaying then
                pcall(function() fakeLieTrack:Play(0.15) end)
                if not fakeLieTrack.IsPlaying then
                    fakeLieTrack = nil
                    fakeLieHum = nil
                end
            end
        elseif fakeLieTrack then
            pcall(function() fakeLieTrack:Stop(0.15) end)
            fakeLieTrack = nil
            fakeLieHum = nil
        end

        local chamsInterval = ((T.SelfChams and V.SelfChamsStyle == "Rainbow")
            or (T.WeaponChams and V.WeaponChamsStyle == "Rainbow")
            or (T.MyCarChams and V.MyCarChamsStyle == "Rainbow")
            or (T.Chams_Vehicles and V.VehChamsStyle == "Rainbow")) and 0.05 or 0.15
        chamsTimer = (chamsTimer or 0) + dt
        local runChamsNow = (chamsTimer >= chamsInterval)
        if runChamsNow then chamsTimer = 0 end

        if T.SelfChams and char then
            if runChamsNow then
                local selfParts = {}
                for _, p in ipairs(char:GetDescendants()) do
                    if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" and p.Name ~= "RootPart" and not p.Name:find("Hitbox") and not p:FindFirstAncestorOfClass("Tool") then
                        table.insert(selfParts, p)
                    end
                end
                applyChams(selfChamsState, { char }, selfParts, V.SelfChamsStyle or "ForceField", V.SelfChamsFillColor, T.SelfChamsAlwaysOnTop, "LocalSelfChamsHighlight", false, nil)
            end
        elseif next(selfChamsState.Highlights) or next(selfChamsState.Originals) then
            clearChamsState(selfChamsState)
        end

        if T.WeaponChams and char then
            if runChamsNow then
                local wAdornees, wParts = {}, {}
                local tool = char:FindFirstChildOfClass("Tool")
                if tool then
                    table.insert(wAdornees, tool)
                    for _, p in ipairs(tool:GetDescendants()) do
                        if p:IsA("BasePart") then table.insert(wParts, p) end
                    end
                end
                local camVis = Camera and Camera:FindFirstChild("RRWeaponVisuals")
                local rHand = char:FindFirstChild("RightHand") or char:FindFirstChild("Right Arm") or hrp
                if camVis and rHand then
                    for _, child in ipairs(camVis:GetChildren()) do
                        local match = (child.Name == LocalPlayer.Name or child.Name == char.Name)
                        if not match then
                            local bp = child:IsA("BasePart") and child or child:FindFirstChildWhichIsA("BasePart", true)
                            if bp and (bp.Position - rHand.Position).Magnitude < 7 then
                                match = true
                            end
                        end
                        if match then
                            table.insert(wAdornees, child)
                            if child:IsA("BasePart") then
                                table.insert(wParts, child)
                            else
                                for _, p in ipairs(child:GetDescendants()) do
                                    if p:IsA("BasePart") then table.insert(wParts, p) end
                                end
                            end
                        end
                    end
                end
                if #wAdornees > 0 then
                    applyChams(weaponChamsState, wAdornees, wParts, V.WeaponChamsStyle or "ForceField", V.WeaponChamsFillColor, T.WeaponChamsAlwaysOnTop, "LocalWeaponChamsHighlight", true)
                elseif next(weaponChamsState.Highlights) or next(weaponChamsState.Originals) then
                    clearChamsState(weaponChamsState)
                end
            end
        elseif next(weaponChamsState.Highlights) or next(weaponChamsState.Originals) then
            clearChamsState(weaponChamsState)
        end

        if T.MyCarChams then
            if runChamsNow then
                local myUid = LocalPlayer.UserId
                local ownedCars = {}
                local ownedSet = {}
                local function addOwned(v)
                    if v and v.Parent and not ownedSet[v] then
                        ownedSet[v] = true
                        table.insert(ownedCars, v)
                    end
                end
                if myCar and myCar.Parent then
                    addOwned(myCar)
                end
                for _, folderName in ipairs({ "Cars", "RRHelicopters" }) do
                    local f = workspace:FindFirstChild(folderName)
                    if f then
                        for _, v in ipairs(f:GetChildren()) do
                            if tonumber(v:GetAttribute("RROwnerId")) == myUid or tonumber(v:GetAttribute("RROwner")) == myUid then
                                addOwned(v)
                                LastOwnedCar = v
                            end
                        end
                    end
                end
                if #ownedCars == 0 and LastOwnedCar and LastOwnedCar.Parent then
                    addOwned(LastOwnedCar)
                end
                if #ownedCars > 0 then
                    local carParts = {}
                    for _, carModel in ipairs(ownedCars) do
                        for _, p in ipairs(carModel:GetDescendants()) do
                            if p:IsA("BasePart") and p.Transparency < 0.95 and not p.Name:find("Hull") and p.Name ~= "Chassis" and p.Name ~= "Ballast" then
                                table.insert(carParts, p)
                            end
                        end
                    end
                    applyChams(myCarChamsState, ownedCars, carParts, V.MyCarChamsStyle or "ForceField", V.MyCarChamsFillColor, T.MyCarChamsAlwaysOnTop, "LocalMyCarChamsHighlight", true)
                elseif next(myCarChamsState.Highlights) or next(myCarChamsState.Originals) then
                    clearChamsState(myCarChamsState)
                end
            end
        elseif next(myCarChamsState.Highlights) or next(myCarChamsState.Originals) then
            clearChamsState(myCarChamsState)
        end

        if T.Chams_Vehicles then
            if runChamsNow then
                local myUid = LocalPlayer.UserId
                local otherCars = {}
                local otherParts = {}
                for _, folderName in ipairs({ "Cars", "RRHelicopters" }) do
                    local f = workspace:FindFirstChild(folderName)
                    if f then
                        for _, v in ipairs(f:GetChildren()) do
                            local isMine = (myCar and v == myCar)
                                or (LastOwnedCar and v == LastOwnedCar)
                                or (tonumber(v:GetAttribute("RROwnerId")) == myUid)
                                or (tonumber(v:GetAttribute("RROwner")) == myUid)
                            if not isMine then
                                local pos = getAdorneePos(v)
                                if pos then
                                    table.insert(otherCars, { v = v, dist = getDistanceMeters(pos) })
                                end
                            end
                        end
                    end
                end
                table.sort(otherCars, function(a, b) return a.dist < b.dist end)
                local otherAdornees = {}
                for idx = 1, math.min(#otherCars, 10) do
                    local carModel = otherCars[idx].v
                    table.insert(otherAdornees, carModel)
                    for _, p in ipairs(carModel:GetDescendants()) do
                        if p:IsA("BasePart") and p.Transparency < 0.95 and not p.Name:find("Hull") and p.Name ~= "Chassis" and p.Name ~= "Ballast" then
                            table.insert(otherParts, p)
                        end
                    end
                end
                if #otherAdornees > 0 then
                    applyChams(vehChamsState, otherAdornees, otherParts, V.VehChamsStyle or "ForceField", V.VehChamsFillColor, T.VehChamsAlwaysOnTop, "OtherVehChamsHighlight", true)
                elseif next(vehChamsState.Highlights) or next(vehChamsState.Originals) then
                    clearChamsState(vehChamsState)
                end
            end
        elseif next(vehChamsState.Highlights) or next(vehChamsState.Originals) then
            clearChamsState(vehChamsState)
        end

        if T.Arrows_Enabled and Camera then
            if not arrowAssetId and not arrowAssetTried then
                arrowAssetTried = true
                task.spawn(function()
                    arrowAssetId = Hub:GetArrowAsset()
                end)
            end

            local vp = Camera.ViewportSize
            local center = Vector2.new(vp.X * 0.5, vp.Y * 0.5)
            local radius = math.clamp(V.Arrows_Radius or 180, 60, 450)
            local sz = math.clamp(V.Arrows_Size or 14, 8, 28)
            local maxDist = math.clamp(V.Arrows_MaxDist or 250, 25, 1000)
            local customCol = V.Arrows_Color or Color3.fromRGB(255, 85, 110)
            local used = 0

            local function drawArrowTarget(worldPos, nameText, roleColor)
                local distM = getDistanceMeters(worldPos)
                if distM > maxDist then return end
                local sp, onScreen = Camera:WorldToViewportPoint(worldPos)
                if T.Arrows_OnlyOffscreen and onScreen and sp.Z > 0 and sp.X >= 0 and sp.X <= vp.X and sp.Y >= 0 and sp.Y <= vp.Y then
                    return
                end
                local dx = sp.X - center.X
                local dy = sp.Y - center.Y
                if sp.Z < 0 then
                    dx = -dx
                    dy = -dy
                end
                local mag = math.sqrt(dx * dx + dy * dy)
                local dir = (mag > 0.001) and Vector2.new(dx / mag, dy / mag) or Vector2.new(0, -1)

                used = used + 1
                local entry = getArrowEntry(used)
                if not entry then return end

                local col = T.Arrows_ColorByRole and roleColor or customCol
                local txt = ""
                if T.Arrows_ShowName and T.Arrows_ShowDist then
                    txt = string.format("%s [%dm]", nameText, distM)
                elseif T.Arrows_ShowName then
                    txt = nameText
                elseif T.Arrows_ShowDist then
                    txt = string.format("%dm", distM)
                end

                if arrowAssetId and entry.img then
                    if entry.outline then entry.outline.Visible = false end
                    if entry.fill then entry.fill.Visible = false end
                    if entry.lbl then entry.lbl.Visible = false end

                    local imgSz = math.floor(sz * 1.9 + 0.5)
                    local imgPos = center + dir * (radius - imgSz * 0.45)
                    local rotDeg = math.deg(math.atan2(dir.X, -dir.Y))

                    if entry.img.Image ~= arrowAssetId then
                        entry.img.Image = arrowAssetId
                    end
                    entry.img.Size = UDim2.fromOffset(imgSz, imgSz)
                    entry.img.Position = UDim2.fromOffset(imgPos.X, imgPos.Y)
                    entry.img.Rotation = rotDeg
                    entry.img.ImageColor3 = col
                    entry.img.Visible = true

                    if entry.txt then
                        if txt ~= "" then
                            local lblPos = imgPos - dir * (imgSz * 0.55 + 10)
                            if entry.lastTxt ~= txt then
                                entry.lastTxt = txt
                                entry.txt.Text = txt
                            end
                            entry.txt.TextColor3 = col
                            entry.txt.Position = UDim2.fromOffset(lblPos.X, lblPos.Y)
                            entry.txt.Visible = true
                        else
                            entry.txt.Visible = false
                        end
                    end
                elseif entry.outline and entry.fill then
                    if entry.img then entry.img.Visible = false end
                    if entry.txt then entry.txt.Visible = false end

                    local perp = Vector2.new(-dir.Y, dir.X)
                    local tip = center + dir * radius
                    local baseCenter = tip - dir * (sz * 1.35)
                    local halfW = sz * 0.68
                    local oTip = tip + dir * 2
                    local oBase = baseCenter - dir * 1.5
                    local oHalfW = halfW + 2.2

                    entry.outline.PointA = oTip
                    entry.outline.PointB = oBase + perp * oHalfW
                    entry.outline.PointC = oBase - perp * oHalfW
                    entry.outline.Visible = true

                    entry.fill.PointA = tip
                    entry.fill.PointB = baseCenter + perp * halfW
                    entry.fill.PointC = baseCenter - perp * halfW
                    entry.fill.Color = col
                    entry.fill.Visible = true

                    if entry.lbl then
                        if txt ~= "" then
                            local lblPos = baseCenter - dir * 14
                            if entry.lastLblTxt ~= txt then
                                entry.lastLblTxt = txt
                                entry.lbl.Text = txt
                            end
                            entry.lbl.Color = col
                            entry.lbl.Position = lblPos
                            entry.lbl.Visible = true
                        else
                            entry.lbl.Visible = false
                        end
                    end
                end
            end

            if T.Arrows_ShowPolice or T.Arrows_ShowCriminals or T.Arrows_ShowCivilians then
                for _, plr in ipairs(Players:GetPlayers()) do
                    if plr ~= LocalPlayer and isAlive(plr.Character) then
                        local role = getRole(plr)
                        local show = (role == "Police" and T.Arrows_ShowPolice)
                            or (role == "Criminal" and T.Arrows_ShowCriminals)
                            or (role == "Civilian" and T.Arrows_ShowCivilians)
                        if show then
                            local h = plr.Character:FindFirstChild("HumanoidRootPart")
                            if h then
                                local rCol = (RoleInfo[role] and RoleInfo[role].color) or customCol
                                drawArrowTarget(h.Position, plr.Name, rCol)
                            end
                        end
                    end
                end
            end

            if T.Arrows_ShowVehicles then
                local myUid = LocalPlayer.UserId
                for _, folderName in ipairs({ "Cars", "RRHelicopters" }) do
                    local f = workspace:FindFirstChild(folderName)
                    if f then
                        for _, v in ipairs(f:GetChildren()) do
                            local pos = getAdorneePos(v)
                            if pos then
                                local isMine = (myCar and v == myCar)
                                    or (LastOwnedCar and v == LastOwnedCar)
                                    or (tonumber(v:GetAttribute("RROwnerId")) == myUid)
                                    or (tonumber(v:GetAttribute("RROwner")) == myUid)
                                local vCol = isMine and Color3.fromRGB(80, 235, 255) or Color3.fromRGB(185, 150, 255)
                                drawArrowTarget(pos, isMine and ("MY " .. v.Name) or v.Name, vCol)
                            end
                        end
                    end
                end
            end

            for i = used + 1, #arrowPool do
                hideArrowEntry(arrowPool[i])
            end
        elseif #arrowPool > 0 then
            for _, e in ipairs(arrowPool) do
                hideArrowEntry(e)
            end
        end

        espTimer = espTimer + dt
        if espTimer >= 0.1 then
            espTimer = 0
            local seen = {}
            local maxEspDist = math.clamp(V.ESP_MaxDist or 300, 25, 1000)
            if T.ESP_Fence then
                if #cachedFences == 0 or os.clock() - fenceScanAt > 5 then
                    fenceScanAt = os.clock()
                    scanFences()
                end
                for _, fData in ipairs(cachedFences) do
                    local inst = fData.inst
                    if inst and inst.Parent then
                        local pos = getAdorneePos(inst)
                        if pos then
                            local dm = getDistanceMeters(pos)
                            if dm <= maxEspDist then
                                local key = "FENCE_" .. tostring(inst)
                                seen[key] = true
                                ensureESP(key, inst, Color3.fromRGB(65, 255, 130), string.format("[SELL] %s [%dm]", fData.label, dm), true, 0.55)
                            end
                        end
                    end
                end
            end
            if T.ESP_Players or T.Chams_Players then
                for _, plr in ipairs(Players:GetPlayers()) do
                    if plr ~= LocalPlayer and isAlive(plr.Character) then
                        local c = plr.Character
                        local h = c:FindFirstChild("HumanoidRootPart")
                        local hm = c:FindFirstChildOfClass("Humanoid")
                        local dist = h and getDistanceMeters(h.Position) or 0
                        if dist <= maxEspDist or T.Chams_Players then
                            local hp = hm and math.floor(hm.Health) or 0
                            local role = getRole(plr)
                            local info = RoleInfo[role] or { tag = tostring(role), color = Color3.fromRGB(220, 220, 220) }
                            local partyTag = isInParty(plr) and " [Party]" or ""
                            local key = "PLR_" .. plr.UserId
                            seen[key] = true
                            local lbl = (T.ESP_Players and dist <= maxEspDist) and string.format("%s%s\n%dm | %dHP", plr.Name, partyTag, dist, hp) or nil
                            ensureESP(key, c, info.color, lbl, T.Chams_Players, 0.55)
                        end
                    end
                end
            end
            if T.ESP_Loot then
                local cargoFolder = workspace:FindFirstChild("RRCargo")
                if cargoFolder then
                    for _, item in ipairs(cargoFolder:GetChildren()) do
                        local pos = getAdorneePos(item)
                        if pos then
                            local dm = getDistanceMeters(pos)
                            if dm <= maxEspDist then
                                local key = "CARGO_" .. tostring(item)
                                seen[key] = true
                                ensureESP(key, item, Color3.fromRGB(255, 215, 60), string.format("%s [%dm]", item.Name, dm), false)
                            end
                        end
                    end
                end
                local chest = workspace:FindFirstChild("RRRewardChest")
                if chest then
                    local pos = getAdorneePos(chest)
                    if pos then
                        local dm = getDistanceMeters(pos)
                        if dm <= maxEspDist then
                            seen["CHEST_MAIN"] = true
                            ensureESP("CHEST_MAIN", chest, Color3.fromRGB(255, 185, 50), string.format("RewardChest [%dm]", dm), false)
                        end
                    end
                end
            end
            if T.ESP_DeathBags then
                local dbFolder = workspace:FindFirstChild("RRDeathBags")
                if dbFolder then
                    for _, bag in ipairs(dbFolder:GetChildren()) do
                        local pos = getAdorneePos(bag)
                        if pos then
                            local dm = getDistanceMeters(pos)
                            if dm <= maxEspDist then
                                local key = "DBAG_" .. tostring(bag)
                                seen[key] = true
                                local bRole = bag:GetAttribute("RRBagRole") or "Loot"
                                local bCol = (bRole == "Criminal" and Color3.fromRGB(255, 95, 75)) or (bRole == "Police" and Color3.fromRGB(80, 175, 255)) or Color3.fromRGB(255, 215, 75)
                                ensureESP(key, bag, bCol, string.format("[DEATH BAG] %s [%dm]", tostring(bRole), dm), true, 0.45)
                            end
                        end
                    end
                end
            end
            if T.ESP_Vehicles then
                local myUid = LocalPlayer.UserId
                for _, folderName in ipairs({ "Cars", "RRHelicopters" }) do
                    local f = workspace:FindFirstChild(folderName)
                    if f then
                        for _, v in ipairs(f:GetChildren()) do
                            local pos = getAdorneePos(v)
                            if pos then
                                local isMine = (myCar and v == myCar)
                                    or (LastOwnedCar and v == LastOwnedCar)
                                    or (tonumber(v:GetAttribute("RROwnerId")) == myUid)
                                    or (tonumber(v:GetAttribute("RROwner")) == myUid)
                                local dm = getDistanceMeters(pos)
                                if isMine or dm <= maxEspDist then
                                    local key = "VEH_" .. tostring(v)
                                    seen[key] = true
                                    local vCol = isMine and Color3.fromRGB(80, 235, 255) or Color3.fromRGB(185, 150, 255)
                                    local prefix = isMine and "[MY CAR] " or ""
                                    local lbl = string.format("%s%s [%dm]", prefix, v.Name, dm)
                                    local useHl = isMine and not T.MyCarChams
                                    ensureESP(key, v, vCol, lbl, useHl, 0.6)
                                end
                            end
                        end
                    end
                end
            end
            for k in pairs(EspObjects) do
                if not seen[k] then removeESP(k) end
            end
        end
    end))

    self:ApplyAllRuntimeMods()

    _G.LootyHubCleanup = function()
        for _, c in ipairs(self.State.Connections) do pcall(function() c:Disconnect() end) end
        if fakeLieTrack then pcall(function() fakeLieTrack:Stop(0) end); fakeLieTrack = nil end
        if waterPlatform then pcall(function() waterPlatform:Destroy() end); waterPlatform = nil end
        if carWaterPlatform then pcall(function() carWaterPlatform:Destroy() end); carWaterPlatform = nil end
        T.CarSpeedMod = false; T.CarAntiShake = false; T.CarDriveOnWater = false; T.PlayerNoclip = false; T.PlayerFly = false; T.PlayerWalkOnWater = false; T.Spinbot = false; T.FakeLie = false; T.NoFallDamage = false; T.CarFastExit = false
        T.AutoShot = false; T.TriggerBot = false; T.SilentAim360 = false; T.CornerWallbang = false; T.InstantInteract = false
        pcall(function() RunService:UnbindFromRenderStep("DynamicHubMouseUnlock") end)
        applyInstantInteract(false)
        applyCarStats(); setCarNoclip(false); setCharacterCollide(true)
        if CarPhysics then
            if origDerive then CarPhysics.derive = origDerive end
            if origStep then CarPhysics.step = origStep end
        end
        if AimAssist and origAutoFire then AimAssist.autoFire = origAutoFire end
        local c = LocalPlayer.Character
        local hm = c and c:FindFirstChildOfClass("Humanoid")
        if hm then
            hm.PlatformStand = false
            hm.AutoRotate = true
            pcall(function() hm:SetStateEnabled(Enum.HumanoidStateType.Jumping, true) end)
        end
        if aimFovCircle then pcall(function() aimFovCircle:Remove() end) end
        if silentFovCircle then pcall(function() silentFovCircle:Remove() end) end
        if targetLine then pcall(function() targetLine:Remove() end) end
        for _, ln in ipairs(skeletonPool) do
            pcall(function() ln:Remove() end)
        end
        table.clear(skeletonPool)
        for _, tr in ipairs(activeTracers) do
            pcall(function() if tr.beam then tr.beam:Destroy() end end)
            pcall(function() if tr.chain then tr.chain:Destroy() end end)
            pcall(function() if tr.a0 then tr.a0:Destroy() end end)
            pcall(function() if tr.a1 then tr.a1:Destroy() end end)
        end
        table.clear(activeTracers)
        for _, s in pairs(HitSoundCache) do
            pcall(function() s:Destroy() end)
        end
        table.clear(HitSoundCache)
        if SfxModule and origSfxUi then SfxModule.ui = origSfxUi end
        if wasCustomTime and Lighting then pcall(function() Lighting.ClockTime = origClockTime end) end
        if wasCustomFOV and Camera then pcall(function() Camera.FieldOfView = origCamFOV end) end
        self:RestoreSkybox()
        self:ApplyFPSBoost(false)
        for _, e in ipairs(arrowPool) do
            if e.img then pcall(function() e.img:Destroy() end) end
            if e.txt then pcall(function() e.txt:Destroy() end) end
            if e.outline then pcall(function() e.outline:Remove() end) end
            if e.fill then pcall(function() e.fill:Remove() end) end
            if e.lbl then pcall(function() e.lbl:Remove() end) end
        end
        table.clear(arrowPool)
        if GunFeel then
            if origComputeShot then GunFeel.computeShot = origComputeShot end
            if origRecoilStep then GunFeel.recoilStep = origRecoilStep end
            if origPopup then GunFeel.popup = origPopup end
            if origCastPellet then GunFeel.castPellet = origCastPellet end
            GunFeel.SPREAD_EASE = origSpreadEase
        end
        for k in pairs(EspObjects) do removeESP(k) end
        clearChamsState(selfChamsState)
        clearChamsState(weaponChamsState)
        clearChamsState(myCarChamsState)
        clearChamsState(vehChamsState)
        pcall(function() self:CloseColorPopup() end)
        pcall(function() self:CloseDropdownPopup() end)
        pcall(function() EspGui:Destroy() end)
        pcall(function() if self.State.Gui then self.State.Gui:Destroy() end end)
    end
end

Hub:Init()
