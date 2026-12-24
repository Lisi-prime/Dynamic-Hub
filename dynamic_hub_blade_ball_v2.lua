
local cloneref = cloneref or function(x) return x end
if not game:IsLoaded() then
    game.Loaded:Wait()
end

print("[Dynamic Hub] Blade Ball loading")

if _G.DynamicBBCleanup then
    pcall(_G.DynamicBBCleanup)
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
        Players = cloneref(game:GetService("Players")),
        TweenService = cloneref(game:GetService("TweenService")),
        RunService = cloneref(game:GetService("RunService")),
        UserInputService = cloneref(game:GetService("UserInputService")),
        HttpService = cloneref(game:GetService("HttpService")),
        ReplicatedStorage = cloneref(game:GetService("ReplicatedStorage")),
        Workspace = cloneref(game:GetService("Workspace")),
        Lighting = cloneref(game:GetService("Lighting")),
        GuiService = cloneref(game:GetService("GuiService")),
        ContentProvider = cloneref(game:GetService("ContentProvider")),
        Stats = cloneref(game:GetService("Stats")),
        TeleportService = cloneref(game:GetService("TeleportService")),
        ScriptContext = cloneref(game:GetService("ScriptContext")),
        CollectionService = cloneref(game:GetService("CollectionService")),
        CoreGui = (function() local cg; pcall(function() cg = cloneref(game:GetService("CoreGui")) end); return cg end)(),
    },
    Icons = Icons,
    Config = {
        ActiveTab = "Combat",
        MenuKey = Enum.KeyCode.RightControl,
        IsListeningMenuKey = false,
        ManualSpamKey = Enum.KeyCode.E,
        CycleCurveKey = Enum.KeyCode.Unknown,
        ColorModes = {},
        FeatureKeybinds = {},
        FeatureKeybindModes = {},
        IsListeningKeybind = nil,
        Toggles = {
            AutoParry = true,
            LobbyParry = false,
            AutoSpam = true,
            LobbySpam = false,
            NoCurveWithSpam = false,
            ManualSpam = false,
            AnimationFix = true,
            ParryVisualizer = false,
            BallHighlight = false,
            BallInfo = true,
            AbilityESP = false,
            AbilityESPIcon = true,
            AbilityESPText = true,
            AbilityESPCooldown = true,
            AbilityESPIgnoreDead = true,
            NoExplosion = false,
            NoParryFX = false,
            FPSBoost = false,
            StatusHUD = true,
            InfinityDetect = true,
            InfCounter = true,
            SofDetect = true,
            SofCounter = true,
            SingularityCounter = true,
            PhantomCounter = true,
            AeroCounter = true,
            TsunamiDetect = true,
            DribbleDetect = true,
            DribbleCounter = true,
            TitanDetect = true,
            AutoTune = false,
            AutoAbility = false,
            CooldownProt = false,
            AntiAFK = true,

            AutoRejoin = true,

            AutoConfig = true,
            KeybindsHUD = false,
            Watermark = false,

            StaffDetector = false,
            AutoClaimDaily = false,
            AutoClaimPlaytime = false,
            AutoClaimPass = false,
            AutoClaimQuest = false,
            AutoClaimFriendRewards = false,
            AutoSpin = false,
            AutoOpenSwordCrate = false,
            AutoOpenPremSwordCrate = false,
            AutoOpenExpCrate = false,
            AutoOpenPremExpCrate = false,
            SelfChams = false,
            SelfChamsAlwaysOnTop = true,
            CustomSky = false,
            Shaders = false,
        },
        Values = {
            ParryAccuracy = 50,
            ManualSpamMode = "Toggle",
            LobbySpamSpeed = 500,
            AutoAbilityMinSpeed = 0,
            AbilityESPScale = 100,
            ParryMethod = "Remote v1",
            CurveMode = "Camera",
            SofCounterMode = "Fast",
            StaffAction = "Notification",
            IntroStyle = "Classic",
            IntroSpeed = 100,
            SelfChamsStyle = "ForceField",
            SelfChamsFillColor = Color3.fromRGB(160, 60, 255),
            SkyboxPreset = "Purple",
            ShaderPreset = "morning",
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
    SelfChamsState = {
        Highlight = nil,
        Originals = {},
        LastStyle = nil,
    },
    Sky = {
        Skyboxes = {
            ["Jungle"] = {
                SkyboxBk = "http://www.roblox.com/asset/?id=214399891",
                SkyboxDn = "http://www.roblox.com/asset/?id=214399887",
                SkyboxFt = "http://www.roblox.com/asset/?id=214399894",
                SkyboxLf = "http://www.roblox.com/asset/?id=214405668",
                SkyboxRt = "http://www.roblox.com/asset/?id=214399899",
                SkyboxUp = "http://www.roblox.com/asset/?id=214399889",
            },
            ["Blossom"] = {
                SkyboxBk = "http://www.roblox.com/asset/?id=271042516",
                SkyboxDn = "http://www.roblox.com/asset/?id=271077243",
                SkyboxFt = "http://www.roblox.com/asset/?id=271042556",
                SkyboxLf = "http://www.roblox.com/asset/?id=271042310",
                SkyboxRt = "http://www.roblox.com/asset/?id=271042467",
                SkyboxUp = "http://www.roblox.com/asset/?id=271077958",
            },
            ["Red night"] = {
                SkyboxBk = "http://www.roblox.com/Asset/?ID=401664839",
                SkyboxDn = "http://www.roblox.com/Asset/?ID=401664862",
                SkyboxFt = "http://www.roblox.com/Asset/?ID=401664960",
                SkyboxLf = "http://www.roblox.com/Asset/?ID=401664881",
                SkyboxRt = "http://www.roblox.com/Asset/?ID=401664901",
                SkyboxUp = "http://www.roblox.com/Asset/?ID=401664936",
            },
            ["Purple"] = {
                SkyboxBk = "http://www.roblox.com/asset/?id=13694952867",
                SkyboxDn = "http://www.roblox.com/asset/?id=13694968325",
                SkyboxFt = "http://www.roblox.com/asset/?id=13694980654",
                SkyboxLf = "http://www.roblox.com/asset/?id=13694998113",
                SkyboxRt = "http://www.roblox.com/asset/?id=13695002700",
                SkyboxUp = "http://www.roblox.com/asset/?id=13695007103",
            },
            ["Foggy"] = {
                SkyboxBk = "rbxassetid://1370717244",
                SkyboxDn = "rbxassetid://1370717336",
                SkyboxFt = "rbxassetid://1370717438",
                SkyboxLf = "rbxassetid://1370717567",
                SkyboxRt = "rbxassetid://1370717698",
                SkyboxUp = "rbxassetid://1370717782",
            },
            ["Storm"] = {
                SkyboxBk = "rbxassetid://15502511288",
                SkyboxDn = "rbxassetid://15502508460",
                SkyboxFt = "rbxassetid://15502510289",
                SkyboxLf = "rbxassetid://15502507918",
                SkyboxRt = "rbxassetid://15502509398",
                SkyboxUp = "rbxassetid://15502511911",
            },
            ["Twilight"] = {
                SkyboxBk = "rbxassetid://264908339",
                SkyboxDn = "rbxassetid://264907909",
                SkyboxFt = "rbxassetid://264909420",
                SkyboxLf = "rbxassetid://264909758",
                SkyboxRt = "rbxassetid://264908886",
                SkyboxUp = "rbxassetid://264907379",
            },
            ["Sunset Gradient"] = {
                SkyboxBk = "rbxassetid://323494035",
                SkyboxDn = "rbxassetid://323494368",
                SkyboxFt = "rbxassetid://323494130",
                SkyboxLf = "rbxassetid://323494252",
                SkyboxRt = "rbxassetid://323494067",
                SkyboxUp = "rbxassetid://323493360",
            },
        },
        Assets = {
            ["Galaxy"] = 15983996673,
            ["Anime"] = 13107361022,
        },
        Presets = { "Purple", "Red night", "Blossom", "Jungle", "Foggy", "Storm", "Twilight", "Sunset Gradient", "Galaxy", "Anime" },
        CreatedSky = nil,
        OriginalSky = nil,
        OriginalSkyParent = nil,
    },
    Shaders = {
        Enabled = false,
        CurrentType = "morning",
        Connection = nil,
        OriginalEffects = {},
        CreatedEffects = {},
        BloomEffect = nil,
        BlurEffect = nil,
        ColorCorEffect = nil,
        DepthEffect = nil,
        AtmosphereEffect = nil,
        CloudEffect = nil,
        OriginalLightingSaved = false,
        OriginalLighting = {},
        PresetList = { "morning", "midday", "evening", "night", "RTX Vibrant", "Crimson Horror", "Anime Ghibli", "VHS 80s", "Noir", "Film", "Underwater", "Dreamy", "Arctic" },
        Presets = {
            morning = {
                Ambient = Color3.fromRGB(10, 10, 10),
                Brightness = 1.5,
                ClockTime = 7.5,
                ColorShift_Bottom = Color3.fromRGB(0, 0, 0),
                ColorShift_Top = Color3.fromRGB(200, 200, 200),
                EnvironmentDiffuseScale = 0.1,
                EnvironmentSpecularScale = 0.1,
                OutdoorAmbient = Color3.fromRGB(10, 10, 10),
                GeographicLatitude = 44,
                ExposureCompensation = 0.3,
                GlobalShadows = true,
                ColorCorrection = { Brightness = -0.02, Contrast = 0.8, Saturation = -0.5, TintColor = Color3.fromRGB(100, 150, 200) },
                Bloom = { Intensity = 0.2, Size = 5, Threshold = 0.8 },
                Blur = { Size = 2 },
                DepthOfField = { FarIntensity = 0.5, FocusDistance = 15, InFocusRadius = 5, NearIntensity = 0.5 },
                Atmosphere = { Density = 0.2, Offset = 0.5, Color = Color3.fromRGB(70, 120, 170), Decay = Color3.fromRGB(10, 50, 100), Glare = 0.3, Haze = 1 },
                Clouds = { Cover = 0.6, Density = 0.36, Color = Color3.fromRGB(255, 255, 255) },
            },
            midday = {
                Ambient = Color3.fromRGB(2, 2, 2),
                Brightness = 3.25,
                ClockTime = 8,
                ColorShift_Bottom = Color3.fromRGB(0, 0, 0),
                ColorShift_Top = Color3.fromRGB(255, 247, 237),
                EnvironmentDiffuseScale = 0.203,
                EnvironmentSpecularScale = 0.255,
                OutdoorAmbient = Color3.fromRGB(51, 54, 67),
                GeographicLatitude = -15.12,
                ExposureCompensation = 0.85,
                GlobalShadows = true,
                ColorCorrection = { Brightness = 0.1, Contrast = 0.5, Saturation = -0.3, TintColor = Color3.fromRGB(242, 243, 243) },
                Bloom = { Intensity = 0.3, Size = 10, Threshold = 0.8 },
                Blur = { Size = 5 },
                DepthOfField = { FarIntensity = 0.277, FocusDistance = 21.54, InFocusRadius = 16.77, NearIntensity = 0.277 },
                Atmosphere = { Density = 0.364, Offset = 0.556, Color = Color3.fromRGB(175, 221, 255), Decay = Color3.fromRGB(13, 105, 172), Glare = 0.36, Haze = 0.72 },
                Clouds = { Cover = 0.75, Density = 0.26, Color = Color3.fromRGB(255, 255, 255) },
            },
            evening = {
                Ambient = Color3.fromRGB(2, 2, 2),
                Brightness = 2.25,
                ClockTime = 16,
                ColorShift_Bottom = Color3.fromRGB(0, 0, 0),
                ColorShift_Top = Color3.fromRGB(255, 247, 237),
                EnvironmentDiffuseScale = 0.203,
                EnvironmentSpecularScale = 0.215,
                OutdoorAmbient = Color3.fromRGB(0, 0, 0),
                GeographicLatitude = 45,
                ExposureCompensation = 0.65,
                GlobalShadows = true,
                ColorCorrection = { Brightness = 0.1, Contrast = 0.5, Saturation = -0.3, TintColor = Color3.fromRGB(255, 205, 185) },
                Bloom = { Intensity = 0.3234, Size = 10, Threshold = 0.813 },
                Blur = { Size = 5 },
                DepthOfField = { FarIntensity = 0.217, FocusDistance = 21.54, InFocusRadius = 16.77, NearIntensity = 0.277 },
                Atmosphere = { Density = 0.364, Offset = 5.556, Color = Color3.fromRGB(199, 175, 166), Decay = Color3.fromRGB(44, 39, 33), Glare = 0.36, Haze = 1.72 },
                Clouds = { Cover = 0.55, Density = 0.43, Color = Color3.fromRGB(199, 175, 166) },
            },
            night = {
                Ambient = Color3.fromRGB(33, 33, 33),
                Brightness = 3.25,
                ClockTime = 20,
                ColorShift_Bottom = Color3.fromRGB(0, 0, 0),
                ColorShift_Top = Color3.fromRGB(255, 247, 237),
                EnvironmentDiffuseScale = 0.203,
                EnvironmentSpecularScale = 0.255,
                OutdoorAmbient = Color3.fromRGB(51, 54, 67),
                GeographicLatitude = -15,
                ExposureCompensation = 0.85,
                GlobalShadows = true,
                ColorCorrection = { Brightness = -0.06, Contrast = -0.02, Saturation = -0.2, TintColor = Color3.fromRGB(242, 243, 243) },
                Bloom = { Intensity = 0.34, Size = 10, Threshold = 0.813 },
                Blur = { Size = 5 },
                DepthOfField = { FarIntensity = 0.217, FocusDistance = 11.54, InFocusRadius = 16.77, NearIntensity = 0.277 },
                Atmosphere = { Density = 0.264, Offset = 0.156, Color = Color3.fromRGB(175, 221, 255), Decay = Color3.fromRGB(13, 105, 172), Glare = 0.36, Haze = 1.72 },
                Clouds = { Cover = 0.65, Density = 0.33, Color = Color3.fromRGB(255, 255, 255) },
            },
            ["RTX Vibrant"] = {
                Ambient = Color3.fromRGB(30, 30, 35),
                Brightness = 3.2,
                ClockTime = 14,
                ColorShift_Bottom = Color3.fromRGB(10, 10, 10),
                ColorShift_Top = Color3.fromRGB(255, 250, 240),
                EnvironmentDiffuseScale = 0.3,
                EnvironmentSpecularScale = 0.4,
                OutdoorAmbient = Color3.fromRGB(45, 45, 55),
                GeographicLatitude = 45,
                ExposureCompensation = 0.35,
                GlobalShadows = true,
                ColorCorrection = { Brightness = 0.02, Contrast = 0.28, Saturation = 0.45, TintColor = Color3.fromRGB(255, 255, 255) },
                Bloom = { Intensity = 0.2, Size = 6, Threshold = 0.88 },
                Blur = { Size = 0 },
                DepthOfField = { FarIntensity = 0, FocusDistance = 30, InFocusRadius = 25, NearIntensity = 0 },
                Atmosphere = { Density = 0.18, Offset = 0.25, Color = Color3.fromRGB(190, 225, 255), Decay = Color3.fromRGB(80, 130, 190), Glare = 0.3, Haze = 0.6 },
                Clouds = { Cover = 0.45, Density = 0.25, Color = Color3.fromRGB(255, 255, 255) },
            },
            ["Crimson Horror"] = {
                Ambient = Color3.fromRGB(12, 2, 2),
                Brightness = 1.6,
                ClockTime = 0,
                ColorShift_Bottom = Color3.fromRGB(20, 0, 0),
                ColorShift_Top = Color3.fromRGB(180, 30, 30),
                EnvironmentDiffuseScale = 0.1,
                EnvironmentSpecularScale = 0.15,
                OutdoorAmbient = Color3.fromRGB(15, 2, 2),
                GeographicLatitude = 60,
                ExposureCompensation = -0.1,
                GlobalShadows = true,
                ColorCorrection = { Brightness = -0.08, Contrast = 0.45, Saturation = 0.1, TintColor = Color3.fromRGB(255, 150, 150) },
                Bloom = { Intensity = 0.55, Size = 16, Threshold = 0.65 },
                Blur = { Size = 2 },
                DepthOfField = { FarIntensity = 0.45, FocusDistance = 14, InFocusRadius = 8, NearIntensity = 0.25 },
                Atmosphere = { Density = 0.55, Offset = 0.2, Color = Color3.fromRGB(150, 20, 20), Decay = Color3.fromRGB(60, 5, 5), Glare = 0.6, Haze = 2.4 },
                Clouds = { Cover = 0.85, Density = 0.6, Color = Color3.fromRGB(120, 30, 30) },
            },
            ["Anime Ghibli"] = {
                Ambient = Color3.fromRGB(35, 30, 25),
                Brightness = 2.9,
                ClockTime = 10,
                ColorShift_Bottom = Color3.fromRGB(15, 10, 5),
                ColorShift_Top = Color3.fromRGB(255, 240, 215),
                EnvironmentDiffuseScale = 0.35,
                EnvironmentSpecularScale = 0.3,
                OutdoorAmbient = Color3.fromRGB(60, 55, 45),
                GeographicLatitude = 20,
                ExposureCompensation = 0.4,
                GlobalShadows = true,
                ColorCorrection = { Brightness = 0.06, Contrast = 0.18, Saturation = 0.3, TintColor = Color3.fromRGB(255, 245, 230) },
                Bloom = { Intensity = 0.4, Size = 15, Threshold = 0.78 },
                Blur = { Size = 1 },
                DepthOfField = { FarIntensity = 0.25, FocusDistance = 22, InFocusRadius = 16, NearIntensity = 0.15 },
                Atmosphere = { Density = 0.24, Offset = 0.45, Color = Color3.fromRGB(255, 225, 185), Decay = Color3.fromRGB(130, 85, 40), Glare = 0.45, Haze = 0.9 },
                Clouds = { Cover = 0.5, Density = 0.35, Color = Color3.fromRGB(255, 250, 240) },
            },
            ["VHS 80s"] = {
                Ambient = Color3.fromRGB(22, 18, 26),
                Brightness = 2.2,
                ClockTime = 18.5,
                ColorShift_Bottom = Color3.fromRGB(10, 5, 20),
                ColorShift_Top = Color3.fromRGB(240, 180, 220),
                EnvironmentDiffuseScale = 0.2,
                EnvironmentSpecularScale = 0.25,
                OutdoorAmbient = Color3.fromRGB(35, 25, 40),
                GeographicLatitude = 30,
                ExposureCompensation = 0.3,
                GlobalShadows = true,
                ColorCorrection = { Brightness = 0.04, Contrast = 0.32, Saturation = -0.15, TintColor = Color3.fromRGB(225, 205, 245) },
                Bloom = { Intensity = 0.5, Size = 18, Threshold = 0.75 },
                Blur = { Size = 2 },
                DepthOfField = { FarIntensity = 0.35, FocusDistance = 16, InFocusRadius = 10, NearIntensity = 0.2 },
                Atmosphere = { Density = 0.36, Offset = 0.35, Color = Color3.fromRGB(170, 130, 190), Decay = Color3.fromRGB(70, 30, 90), Glare = 0.4, Haze = 1.5 },
                Clouds = { Cover = 0.65, Density = 0.45, Color = Color3.fromRGB(210, 180, 230) },
            },
            Noir = {
                Ambient = Color3.fromRGB(15, 15, 15),
                Brightness = 2.0,
                ClockTime = 21,
                ColorShift_Bottom = Color3.fromRGB(0, 0, 0),
                ColorShift_Top = Color3.fromRGB(160, 160, 160),
                EnvironmentDiffuseScale = 0.1,
                EnvironmentSpecularScale = 0.2,
                OutdoorAmbient = Color3.fromRGB(10, 10, 10),
                GeographicLatitude = 40,
                ExposureCompensation = 0.2,
                GlobalShadows = true,
                ColorCorrection = { Brightness = -0.05, Contrast = 0.6, Saturation = -1.0, TintColor = Color3.fromRGB(220, 220, 230) },
                Bloom = { Intensity = 0.25, Size = 8, Threshold = 0.85 },
                Blur = { Size = 0 },
                DepthOfField = { FarIntensity = 0.35, FocusDistance = 18, InFocusRadius = 12, NearIntensity = 0.2 },
                Atmosphere = { Density = 0.35, Offset = 0.2, Color = Color3.fromRGB(40, 40, 40), Decay = Color3.fromRGB(20, 20, 20), Glare = 0.2, Haze = 1.5 },
                Clouds = { Cover = 0.8, Density = 0.5, Color = Color3.fromRGB(100, 100, 100) },
            },
            Film = {
                Ambient = Color3.fromRGB(25, 20, 15),
                Brightness = 2.4,
                ClockTime = 15.5,
                ColorShift_Bottom = Color3.fromRGB(10, 5, 0),
                ColorShift_Top = Color3.fromRGB(255, 230, 200),
                EnvironmentDiffuseScale = 0.25,
                EnvironmentSpecularScale = 0.3,
                OutdoorAmbient = Color3.fromRGB(40, 35, 30),
                GeographicLatitude = 30,
                ExposureCompensation = 0.4,
                GlobalShadows = true,
                ColorCorrection = { Brightness = 0.04, Contrast = 0.25, Saturation = 0.15, TintColor = Color3.fromRGB(255, 242, 224) },
                Bloom = { Intensity = 0.35, Size = 12, Threshold = 0.78 },
                Blur = { Size = 1 },
                DepthOfField = { FarIntensity = 0.25, FocusDistance = 20, InFocusRadius = 15, NearIntensity = 0.25 },
                Atmosphere = { Density = 0.28, Offset = 0.4, Color = Color3.fromRGB(240, 200, 160), Decay = Color3.fromRGB(120, 70, 40), Glare = 0.45, Haze = 0.9 },
                Clouds = { Cover = 0.5, Density = 0.3, Color = Color3.fromRGB(255, 235, 215) },
            },
            Underwater = {
                Ambient = Color3.fromRGB(10, 40, 60),
                Brightness = 1.8,
                ClockTime = 14,
                ColorShift_Bottom = Color3.fromRGB(0, 20, 35),
                ColorShift_Top = Color3.fromRGB(60, 190, 210),
                EnvironmentDiffuseScale = 0.3,
                EnvironmentSpecularScale = 0.4,
                OutdoorAmbient = Color3.fromRGB(15, 50, 70),
                GeographicLatitude = 0,
                ExposureCompensation = -0.1,
                GlobalShadows = true,
                ColorCorrection = { Brightness = -0.06, Contrast = 0.3, Saturation = 0.25, TintColor = Color3.fromRGB(70, 200, 230) },
                Bloom = { Intensity = 0.5, Size = 16, Threshold = 0.75 },
                Blur = { Size = 3 },
                DepthOfField = { FarIntensity = 0.65, FocusDistance = 12, InFocusRadius = 6, NearIntensity = 0.3 },
                Atmosphere = { Density = 0.65, Offset = 0.1, Color = Color3.fromRGB(15, 110, 160), Decay = Color3.fromRGB(5, 45, 80), Glare = 0.6, Haze = 3.0 },
                Clouds = { Cover = 0.9, Density = 0.8, Color = Color3.fromRGB(40, 120, 160) },
            },
            Dreamy = {
                Ambient = Color3.fromRGB(40, 25, 45),
                Brightness = 2.8,
                ClockTime = 17,
                ColorShift_Bottom = Color3.fromRGB(20, 10, 25),
                ColorShift_Top = Color3.fromRGB(255, 210, 240),
                EnvironmentDiffuseScale = 0.35,
                EnvironmentSpecularScale = 0.35,
                OutdoorAmbient = Color3.fromRGB(60, 40, 65),
                GeographicLatitude = 25,
                ExposureCompensation = 0.5,
                GlobalShadows = true,
                ColorCorrection = { Brightness = 0.08, Contrast = -0.05, Saturation = 0.2, TintColor = Color3.fromRGB(255, 225, 245) },
                Bloom = { Intensity = 0.75, Size = 28, Threshold = 0.7 },
                Blur = { Size = 2 },
                DepthOfField = { FarIntensity = 0.4, FocusDistance = 15, InFocusRadius = 10, NearIntensity = 0.2 },
                Atmosphere = { Density = 0.3, Offset = 0.6, Color = Color3.fromRGB(245, 185, 230), Decay = Color3.fromRGB(140, 60, 110), Glare = 0.55, Haze = 1.6 },
                Clouds = { Cover = 0.7, Density = 0.4, Color = Color3.fromRGB(255, 220, 240) },
            },
            Arctic = {
                Ambient = Color3.fromRGB(20, 30, 45),
                Brightness = 3.0,
                ClockTime = 12,
                ColorShift_Bottom = Color3.fromRGB(5, 15, 25),
                ColorShift_Top = Color3.fromRGB(210, 235, 255),
                EnvironmentDiffuseScale = 0.25,
                EnvironmentSpecularScale = 0.45,
                OutdoorAmbient = Color3.fromRGB(50, 70, 95),
                GeographicLatitude = 75,
                ExposureCompensation = 0.6,
                GlobalShadows = true,
                ColorCorrection = { Brightness = 0.06, Contrast = 0.35, Saturation = -0.15, TintColor = Color3.fromRGB(195, 230, 255) },
                Bloom = { Intensity = 0.45, Size = 12, Threshold = 0.82 },
                Blur = { Size = 0 },
                DepthOfField = { FarIntensity = 0.2, FocusDistance = 25, InFocusRadius = 20, NearIntensity = 0.1 },
                Atmosphere = { Density = 0.32, Offset = 0.3, Color = Color3.fromRGB(180, 220, 255), Decay = Color3.fromRGB(90, 140, 190), Glare = 0.5, Haze = 1.8 },
                Clouds = { Cover = 0.4, Density = 0.25, Color = Color3.fromRGB(240, 250, 255) },
            },
        },
    },
}

function Hub:Notify() end
function Hub:PlayUISound() end
function Hub:UpdateKeybindsHUD() end
function Hub:UpdateWatermarkValues() end
function Hub:OpenKeybindPopup() end
function Hub:ToggleKeybindsHUD() end

local CONFIG_ROOT = "Dynamic_Hub_BladeBall"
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
        ManualSpamKey = self.Config.ManualSpamKey and (typeof(self.Config.ManualSpamKey) == "EnumItem" and self.Config.ManualSpamKey.Name or tostring(self.Config.ManualSpamKey)) or "E",
        CycleCurveKey = self.Config.CycleCurveKey and (typeof(self.Config.CycleCurveKey) == "EnumItem" and self.Config.CycleCurveKey.Name or tostring(self.Config.CycleCurveKey)) or "Unknown",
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

    local noRestore = {
        ManualSpam = true,
    }
    if type(data.Toggles) == "table" then
        for k, v in pairs(data.Toggles) do
            if self.Config.Toggles[k] ~= nil and not noRestore[k] then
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
    if self.Config.Values.CurveMode == "Target" then
        self.Config.Values.CurveMode = "Camera"
    end
    for _, keyField in ipairs({ "ManualSpamKey", "CycleCurveKey" }) do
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
            ManualSpamKey = self.Config.ManualSpamKey and (typeof(self.Config.ManualSpamKey) == "EnumItem" and self.Config.ManualSpamKey.Name or tostring(self.Config.ManualSpamKey)) or "E",
            CycleCurveKey = self.Config.CycleCurveKey and (typeof(self.Config.CycleCurveKey) == "EnumItem" and self.Config.CycleCurveKey.Name or tostring(self.Config.CycleCurveKey)) or "Unknown",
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

function Hub:LoadLocalImage(fileName, genvKey)
    local genv = (getgenv and getgenv()) or _G
    if genvKey and genv[genvKey] and genv[genvKey] ~= "" then return genv[genvKey] end
    local customFn = getcustomasset or getsynasset or (syn and syn.get_custom_asset)
    local isf = isfile or (syn and syn.isfile)
    if type(customFn) ~= "function" or type(isf) ~= "function" then return nil end
    local okF, exists = pcall(isf, fileName)
    if not (okF and exists) then return nil end
    local ok, asset = pcall(customFn, fileName)
    if ok and type(asset) == "string" and asset ~= "" then
        if genvKey then genv[genvKey] = asset end
        return asset
    end
    return nil
end

function Hub:CacheImageInBackground(rawUrl, fileName)
    task.spawn(function()
        local wf = writefile or (syn and syn.writefile)
        if type(wf) ~= "function" then return end
        local ok, body = pcall(function() return game:HttpGet(rawUrl) end)
        if ok and type(body) == "string" and #body > 200 then
            pcall(wf, fileName, body)
        end
    end)
end

function Hub:GetLogoAsset()
    local asset = self:LoadLocalImage("dynamic_hub_logo.png", "DynamicHub_LogoAsset")
    if asset then
        self.State.LogoAssetId = asset
        return asset
    end
    self:CacheImageInBackground("https://raw.githubusercontent.com/Lisi-prime/Dynamic-Hub/main/Dynamic_logo.png", "dynamic_hub_logo.png")
    return ""
end

function Hub:Init()
    local parentTarget = self:GetSafeParent()
    local old = parentTarget:FindFirstChild("Dynamic_Hub_BladeBall")
    if old then old:Destroy() end
    local screen = Instance.new("ScreenGui")
    screen.Name = "Dynamic_Hub_BladeBall"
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
    main.Active = true
    main.ZIndex = 10
    main.Visible = false
    main.Parent = screen
    self.State.MainFrame = main
    self:Corner(main, 14)
    self.State.MainStroke = self:Stroke(main, self.Theme.Border, 1)

    local inputSink = Instance.new("TextButton")
    inputSink.Name = "InputSink"
    inputSink.Size = UDim2.fromScale(1, 1)
    inputSink.BackgroundTransparency = 1
    inputSink.Text = ""
    inputSink.AutoButtonColor = false
    inputSink.Selectable = false
    inputSink.ZIndex = 1
    inputSink.Parent = main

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
        local tabOrder = { "Combat", "Settings" }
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
                            Combat   = "auto parry lobby parry accuracy remote keypress method curve mode auto spam manual spam bind cooldown singularity phantom slashes aerodynamic tornado tsunami dribble titan",
                            Visuals  = "no explosion parry fx fps boost visualizer highlight ability esp self chams forcefield flat chromatic rainbow custom sky skybox shaders lighting rtx",
                            Misc     = "staff admin detector server hop daily playtime battlepass pass claim all quest friend friends invite rewards grab spin wheel sword explosion premium crate open",
                            Settings = "configs autoload keybinds watermark sounds menu",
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
        { Name = "Visuals",  Icon = Icons.Visuals,  LayoutOrder = 2 },
        { Name = "Misc",     Icon = Icons.Misc,     LayoutOrder = 3 },
        { Name = "Settings", Icon = Icons.Settings, LayoutOrder = 4 },
    }

    for _, def in ipairs(tabDefinitions) do
        self:CreateTabButton(buttonsHolder, contentArea, def)
    end

    self:BuildCombatTab(self.State.Tabs["Combat"])
    self:BuildVisualsTab(self.State.Tabs["Visuals"])
    self:BuildMiscTab(self.State.Tabs["Misc"])
    self:BuildSettingsTab(self.State.Tabs["Settings"])

    self:SwitchTab("Combat")
    self:SetupWindowDragging()
    self:SetupKeybindsHUD()
    self:StartBladeEngine()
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
    lblSubtitle.Text = "BLADE BALL  •  LOADED"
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
    ["AutoParry"] = true,
    ["LobbyParry"] = true,
    ["AutoSpam"] = true,
    ["LobbySpam"] = true,
    ["NoCurveWithSpam"] = true,
    ["AnimationFix"] = true,
    ["AbilityESP"] = true,
    ["NoExplosion"] = true,
    ["NoParryFX"] = true,
    ["FPSBoost"] = true,
    ["StatusHUD"] = true,
    ["InfinityDetect"] = true,
    ["InfCounter"] = true,
    ["SofDetect"] = true,
    ["SofCounter"] = true,
    ["SingularityCounter"] = true,
    ["PhantomCounter"] = true,
    ["AeroCounter"] = true,
    ["TsunamiDetect"] = true,
    ["DribbleDetect"] = true,
    ["DribbleCounter"] = true,
    ["TitanDetect"] = true,
    ["AutoTune"] = true,
    ["AutoAbility"] = true,
    ["CooldownProt"] = true,
    ["AntiAFK"] = true,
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

function Hub:CloseDropdownPopup()
    if Hub._ActiveDropdownClose then
        local fn = Hub._ActiveDropdownClose
        Hub._ActiveDropdownClose = nil
        pcall(fn)
    end
end

function Hub:CreateDropdown(section, title, options, default, callback, configKey, optionTooltips)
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
    local popupBackdrop, popupFrame, tipFrame = nil, nil, nil

    local function closePopup()
        if not isOpen then return end
        isOpen = false
        self:Tween(arrowLbl, { Rotation = 0 }, 0.16, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
        self:Tween(btnStroke, { Color = Color3.fromRGB(40, 44, 60) }, 0.14)
        self:Tween(rowStroke, { Color = Color3.fromRGB(32, 32, 42) }, 0.14)
        self:Tween(lbl, { TextColor3 = self.Theme.TextDim }, 0.14)
        if tipFrame then
            pcall(function() tipFrame:Destroy() end)
            tipFrame = nil
        end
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
        local maxPopH = math.max(178, math.min(340, vpSize.Y - 40))
        local targetH = math.clamp(itemCount * 24 + 10, 34, maxPopH)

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

        local tipLbl = nil
        if type(optionTooltips) == "table" then
            tipFrame = Instance.new("Frame")
            tipFrame.Name = "DropdownOptionTooltip"
            tipFrame.Size = UDim2.fromOffset(220, 0)
            tipFrame.AutomaticSize = Enum.AutomaticSize.Y
            tipFrame.BackgroundColor3 = Color3.fromRGB(14, 15, 21)
            tipFrame.BorderSizePixel = 0
            tipFrame.ZIndex = 120
            tipFrame.Visible = false
            tipFrame.Parent = screen
            self:Corner(tipFrame, 6)
            self:Stroke(tipFrame, Color3.fromRGB(58, 64, 88), 1)
            local tPad = Instance.new("UIPadding")
            tPad.PaddingLeft = UDim.new(0, 8)
            tPad.PaddingRight = UDim.new(0, 8)
            tPad.PaddingTop = UDim.new(0, 6)
            tPad.PaddingBottom = UDim.new(0, 6)
            tPad.Parent = tipFrame
            tipLbl = Instance.new("TextLabel")
            tipLbl.Size = UDim2.new(1, 0, 0, 0)
            tipLbl.AutomaticSize = Enum.AutomaticSize.Y
            tipLbl.BackgroundTransparency = 1
            tipLbl.Font = Enum.Font.GothamMedium
            tipLbl.Text = ""
            tipLbl.TextColor3 = Color3.fromRGB(230, 234, 248)
            tipLbl.TextSize = 10
            tipLbl.TextWrapped = true
            tipLbl.TextXAlignment = Enum.TextXAlignment.Left
            tipLbl.ZIndex = 121
            tipLbl.Parent = tipFrame
        end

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
                if tipFrame and tipLbl and optionTooltips and optionTooltips[optName] then
                    tipLbl.Text = tostring(optionTooltips[optName])
                    local pPos = popupFrame and popupFrame.AbsolutePosition or Vector2.new(posX, posY)
                    local pSize = popupFrame and popupFrame.AbsoluteSize or Vector2.new(popW, targetH)
                    local iPos = itemBtn.AbsolutePosition
                    local tx = pPos.X + pSize.X + 8
                    if tx + 224 > vpSize.X - 8 then
                        tx = math.max(8, pPos.X - 228)
                    end
                    local ty = math.clamp(iPos.Y - 2, 8, math.max(8, vpSize.Y - 70))
                    tipFrame.Position = UDim2.fromOffset(tx, ty)
                    tipFrame.Visible = true
                end
            end)
            itemBtn.MouseLeave:Connect(function()
                if optName ~= curr then
                    self:Tween(itemBtn, { BackgroundColor3 = Color3.fromRGB(22, 23, 30), TextColor3 = Color3.fromRGB(185, 190, 208) }, 0.1)
                end
                if tipFrame then
                    tipFrame.Visible = false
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
            local endFn = self.State.ActiveSliderEnd
            self.State.ActiveSliderEnd = nil
            if endFn then pcall(endFn) end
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
    local fillTween = nil
    local knobTween = nil
    local function tweenFill(ratio, dur)
        if fillTween then pcall(function() fillTween:Cancel() end) end
        fillTween = self.Services.TweenService:Create(
            fill,
            TweenInfo.new(dur or 0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            { Size = UDim2.new(ratio, 0, 1, 0) }
        )
        fillTween:Play()
    end
    local function setKnobActive(active)
        if knobTween then pcall(function() knobTween:Cancel() end) end
        local sz = active and UDim2.new(0, 12, 0, 12) or UDim2.new(0, 10, 0, 10)
        knobTween = self.Services.TweenService:Create(
            knob,
            TweenInfo.new(0.10, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            { Size = sz }
        )
        knobTween:Play()
    end
    local function setVisual(newVal, fireCallback)
        local clamped = math.clamp(math.floor(newVal + 0.5), minVal, maxVal)
        local ratio = math.clamp((clamped - minVal) / (maxVal - minVal), 0, 1)
        tweenFill(ratio, 0.16)
        valLbl.Text = tostring(clamped) .. (suffix or "")
        if fireCallback and callback then
            callback(clamped)
        end
    end
    self:EnsureSliderInputConns()
    local lastVal = defaultVal
    local function update(input)
        local w = bar.AbsoluteSize.X
        if w <= 0 then return end
        local x = input.Position.X - bar.AbsolutePosition.X
        local ratio = math.clamp(x / w, 0, 1)
        local val = math.clamp(math.floor(minVal + (maxVal - minVal) * ratio + 0.5), minVal, maxVal)
        tweenFill(ratio, 0.055)
        valLbl.Text = tostring(val) .. (suffix or "")
        if val ~= lastVal then
            lastVal = val
            if callback then callback(val) end
        end
    end
    local hitArea = Instance.new("TextButton")
    hitArea.Name = "SliderHit"
    hitArea.Size = UDim2.new(1, -12, 0, 16)
    hitArea.Position = UDim2.new(0, 6, 0, 14)
    hitArea.BackgroundTransparency = 1
    hitArea.Text = ""
    hitArea.AutoButtonColor = false
    hitArea.Parent = row
    hitArea.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            self.State.ActiveSliderUpdate = update
            self.State.ActiveSliderEnd = function() setKnobActive(false) end
            setKnobActive(true)
            update(input)
        end
    end)
    hitArea.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            setKnobActive(false)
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
        self.Config.IsListeningMenuKey = true
        bBtn.Text = "..."
    end)
    local function stopListening()
        isListening = false
        task.delay(0.15, function() self.Config.IsListeningMenuKey = false end)
    end
    local listenConn = self.Services.UserInputService.InputBegan:Connect(function(input)
        if isListening then
            if input.UserInputType == Enum.UserInputType.Keyboard then
                local chosen = input.KeyCode
                if chosen == Enum.KeyCode.Escape or chosen == Enum.KeyCode.Backspace then
                    chosen = Enum.KeyCode.Unknown
                    bBtn.Text = "None"
                else
                    bBtn.Text = chosen.Name
                end
                stopListening()
                if callback then callback(chosen) end
            elseif input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.MouseButton2
                or input.UserInputType == Enum.UserInputType.MouseButton3 then
                bBtn.Text = input.UserInputType.Name
                stopListening()
                if callback then callback(input.UserInputType) end
            end
        end
    end)
    table.insert(self.State.Connections, listenConn)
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

    local uiSec = self:CreateSection(rightCol, "Interface")
    self:CreateToggle(uiSec, "Watermark", self.Config.Toggles.Watermark, function(v)
        self.Config.Toggles.Watermark = v
        if self.State.Watermark then
            self.State.Watermark.Visible = v
            if v then self:UpdateWatermarkValues() end
        end
        self:QueueSave()
    end, "Watermark", false)
    self:CreateToggle(uiSec, "Anti-AFK", self.Config.Toggles.AntiAFK, function(v)
        self.Config.Toggles.AntiAFK = v
        self:ApplyAntiAFK(v)
        self:QueueSave()
    end, "AntiAFK", false)
end

-- ================= BLADE BALL TABS =================
function Hub:CreateLabel(section, text, color)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, 0, 0, 0)
    lbl.AutomaticSize = Enum.AutomaticSize.Y
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.GothamMedium
    lbl.Text = text
    lbl.TextColor3 = color or self.Theme.TextDim
    lbl.TextSize = 10
    lbl.TextWrapped = true
    lbl.RichText = true
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = section
    return lbl
end

function Hub:QueueSave()
    self.State.SaveQueuedAt = os.clock()
    if self.State.SaveQueued then return end
    self.State.SaveQueued = true
    task.spawn(function()
        while os.clock() - (self.State.SaveQueuedAt or 0) < 0.6 do
            task.wait(0.2)
        end
        self.State.SaveQueued = false
        pcall(function() self:SaveConfig("Default") end)
    end)
end

function Hub:Notify(title, text, duration)
    local gui = self.State.Gui
    if not gui then return end
    local holder = self.State.NotifyHolder
    if not holder or not holder.Parent then
        holder = Instance.new("Frame")
        holder.Name = "Notifications"
        holder.AnchorPoint = Vector2.new(1, 1)
        holder.Position = UDim2.new(1, -16, 1, -16)
        holder.Size = UDim2.new(0, 240, 1, -32)
        holder.BackgroundTransparency = 1
        holder.ZIndex = 200
        holder.Parent = gui
        local layout = Instance.new("UIListLayout")
        layout.VerticalAlignment = Enum.VerticalAlignment.Bottom
        layout.SortOrder = Enum.SortOrder.LayoutOrder
        layout.Padding = UDim.new(0, 6)
        layout.Parent = holder
        self.State.NotifyHolder = holder
        self.State.NotifyOrder = 0
    end
    self.State.NotifyOrder = (self.State.NotifyOrder or 0) + 1
    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, 0, 0, 0)
    card.AutomaticSize = Enum.AutomaticSize.Y
    card.BackgroundColor3 = self.Theme.CardBg
    card.BackgroundTransparency = 0.05
    card.LayoutOrder = self.State.NotifyOrder
    card.ZIndex = 201
    card.Parent = holder
    self:Corner(card, 8)
    self:Stroke(card, self.Theme.Border, 1)
    local pad = Instance.new("UIPadding")
    pad.PaddingTop = UDim.new(0, 7)
    pad.PaddingBottom = UDim.new(0, 7)
    pad.PaddingLeft = UDim.new(0, 10)
    pad.PaddingRight = UDim.new(0, 10)
    pad.Parent = card
    local list = Instance.new("UIListLayout")
    list.SortOrder = Enum.SortOrder.LayoutOrder
    list.Padding = UDim.new(0, 2)
    list.Parent = card
    local t = Instance.new("TextLabel")
    t.Size = UDim2.new(1, 0, 0, 14)
    t.BackgroundTransparency = 1
    t.Font = Enum.Font.GothamBold
    t.Text = tostring(title or "Dynamic")
    t.TextColor3 = self.Theme.TextPrimary
    t.TextSize = 11
    t.TextXAlignment = Enum.TextXAlignment.Left
    t.ZIndex = 202
    t.LayoutOrder = 1
    t.Parent = card
    local b = Instance.new("TextLabel")
    b.Size = UDim2.new(1, 0, 0, 0)
    b.AutomaticSize = Enum.AutomaticSize.Y
    b.BackgroundTransparency = 1
    b.Font = Enum.Font.GothamMedium
    b.Text = tostring(text or "")
    b.TextColor3 = self.Theme.TextDim
    b.TextSize = 10
    b.TextWrapped = true
    b.TextXAlignment = Enum.TextXAlignment.Left
    b.ZIndex = 202
    b.LayoutOrder = 2
    b.Parent = card
    task.delay(duration or 3, function()
        if card and card.Parent then card:Destroy() end
    end)
end

function Hub:UpdateWatermarkValues()
    local fpsLbl = self.State.WatermarkFPSLabel
    local pingLbl = self.State.WatermarkPingLabel
    if fpsLbl then
        local fps = self.State.RealFps or (self.State.FpsSmooth and math.floor(self.State.FpsSmooth + 0.5)) or 60
        fpsLbl.Text = string.format("%d fps", fps)
    end
    if pingLbl then
        pingLbl.Text = string.format("%d ms", math.floor((self.State.PingSmooth or 0) * 1000 + 0.5))
    end
end

function Hub:CleanupVisuals()
    local S = self.State
    if S.ImmediateConn then
        pcall(function() S.ImmediateConn:Disconnect() end)
        S.ImmediateConn = nil
    end
    S.VizDraw = nil
    S.BallDraw = nil
    S.BallInfoDraw = nil
    if S.TopLeftHUD then
        pcall(function() S.TopLeftHUD:Destroy() end)
        S.TopLeftHUD = nil
    end
    if S.ToastHolder then
        pcall(function() S.ToastHolder:Destroy() end)
        S.ToastHolder = nil
    end
    self:CleanupAbilityESP()
    self:ClearSelfChams()
    self:RestoreSkybox()
    self:DisableShader()
end

function Hub:EnsureTopLeftHUD()
    local S = self.State
    if S.TopLeftHUD and S.TopLeftHUD.Parent then return S.TopLeftHUD end
    local screen = S.Gui
    if not screen then return nil end

    local hud = Instance.new("Frame")
    hud.Name = "DynamicStatusHUD"
    hud.Position = UDim2.fromOffset(14, 58)
    hud.Size = UDim2.fromOffset(0, 30)
    hud.AutomaticSize = Enum.AutomaticSize.X
    hud.BackgroundColor3 = Color3.fromRGB(13, 14, 20)
    hud.BackgroundTransparency = 0.12
    hud.BorderSizePixel = 0
    hud.Active = false
    hud.ZIndex = 40
    hud.Visible = self.Config.Toggles.StatusHUD ~= false
    hud.Parent = screen
    self:Corner(hud, 8)
    self:Stroke(hud, Color3.fromRGB(48, 52, 74), 1)

    local accentBar = Instance.new("Frame")
    accentBar.Name = "AccentBar"
    accentBar.Size = UDim2.new(0, 3, 1, -10)
    accentBar.Position = UDim2.fromOffset(6, 5)
    accentBar.BackgroundColor3 = self.Theme.Accent
    accentBar.BorderSizePixel = 0
    accentBar.Active = false
    accentBar.ZIndex = 41
    accentBar.Parent = hud
    self:Corner(accentBar, 2)

    local pad = Instance.new("UIPadding")
    pad.PaddingLeft = UDim.new(0, 15)
    pad.PaddingRight = UDim.new(0, 12)
    pad.Parent = hud

    local row = Instance.new("UIListLayout")
    row.FillDirection = Enum.FillDirection.Horizontal
    row.VerticalAlignment = Enum.VerticalAlignment.Center
    row.Padding = UDim.new(0, 10)
    row.SortOrder = Enum.SortOrder.LayoutOrder
    row.Parent = hud

    local function makeChip(name, order, txt, col, font)
        local lbl = Instance.new("TextLabel")
        lbl.Name = name
        lbl.LayoutOrder = order
        lbl.Size = UDim2.new(0, 0, 1, 0)
        lbl.AutomaticSize = Enum.AutomaticSize.X
        lbl.BackgroundTransparency = 1
        lbl.Font = font or Enum.Font.GothamBold
        lbl.Text = txt
        lbl.TextColor3 = col or self.Theme.TextPrimary
        lbl.TextSize = 11
        lbl.Active = false
        lbl.ZIndex = 41
        lbl.Parent = hud
        return lbl
    end

    S.HudAccentBar = accentBar
    S.HudStatusLbl = makeChip("Status", 1, "IDLE", Color3.fromRGB(150, 158, 180), Enum.Font.GothamBold)
    makeChip("Sep1", 2, "•", Color3.fromRGB(65, 70, 95), Enum.Font.GothamBold)
    S.HudCurveLbl = makeChip("Curve", 3, "CURVE: Camera", self.Theme.TextPrimary, Enum.Font.GothamMedium)

    local toastHolder = Instance.new("Frame")
    toastHolder.Name = "DynamicToastHolder"
    toastHolder.Position = UDim2.fromOffset(14, 96)
    toastHolder.Size = UDim2.fromOffset(260, 200)
    toastHolder.BackgroundTransparency = 1
    toastHolder.Active = false
    toastHolder.ZIndex = 45
    toastHolder.Parent = screen
    local toastLayout = Instance.new("UIListLayout")
    toastLayout.FillDirection = Enum.FillDirection.Vertical
    toastLayout.Padding = UDim.new(0, 6)
    toastLayout.SortOrder = Enum.SortOrder.LayoutOrder
    toastLayout.Parent = toastHolder

    S.TopLeftHUD = hud
    S.ToastHolder = toastHolder
    return hud
end

function Hub:ShowNotification(title, subtitle, accentColor, duration)
    local S = self.State
    if not self:EnsureTopLeftHUD() or not S.ToastHolder then return end
    local card = Instance.new("Frame")
    card.Size = UDim2.fromOffset(230, 44)
    card.BackgroundColor3 = Color3.fromRGB(15, 16, 24)
    card.BackgroundTransparency = 1
    card.BorderSizePixel = 0
    card.ClipsDescendants = true
    card.Active = false
    card.ZIndex = 46
    card.Parent = S.ToastHolder
    self:Corner(card, 8)
    local stroke = self:Stroke(card, accentColor or self.Theme.Accent, 1)
    stroke.Transparency = 1

    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(0, 3, 1, -12)
    bar.Position = UDim2.fromOffset(7, 6)
    bar.BackgroundColor3 = accentColor or self.Theme.Accent
    bar.BackgroundTransparency = 1
    bar.BorderSizePixel = 0
    bar.Active = false
    bar.ZIndex = 47
    bar.Parent = card
    self:Corner(bar, 2)

    local tLbl = Instance.new("TextLabel")
    tLbl.Position = UDim2.fromOffset(18, 6)
    tLbl.Size = UDim2.new(1, -24, 0, 15)
    tLbl.BackgroundTransparency = 1
    tLbl.Font = Enum.Font.GothamBold
    tLbl.Text = tostring(title or "DYNAMIC")
    tLbl.TextColor3 = self.Theme.TextPrimary
    tLbl.TextTransparency = 1
    tLbl.TextSize = 11
    tLbl.TextXAlignment = Enum.TextXAlignment.Left
    tLbl.Active = false
    tLbl.ZIndex = 47
    tLbl.Parent = card

    local sLbl = Instance.new("TextLabel")
    sLbl.Position = UDim2.fromOffset(18, 22)
    sLbl.Size = UDim2.new(1, -24, 0, 14)
    sLbl.BackgroundTransparency = 1
    sLbl.Font = Enum.Font.GothamMedium
    sLbl.Text = tostring(subtitle or "")
    sLbl.TextColor3 = self.Theme.TextDim
    sLbl.TextTransparency = 1
    sLbl.TextSize = 10
    sLbl.TextXAlignment = Enum.TextXAlignment.Left
    sLbl.Active = false
    sLbl.ZIndex = 47
    sLbl.Parent = card

    self:Tween(card, { BackgroundTransparency = 0.08 }, 0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    self:Tween(stroke, { Transparency = 0.25 }, 0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    self:Tween(bar, { BackgroundTransparency = 0 }, 0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    self:Tween(tLbl, { TextTransparency = 0 }, 0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    self:Tween(sLbl, { TextTransparency = 0 }, 0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

    task.delay(duration or 2.0, function()
        if not card.Parent then return end
        local tw = self:Tween(card, { BackgroundTransparency = 1, Size = UDim2.fromOffset(230, 0) }, 0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        self:Tween(stroke, { Transparency = 1 }, 0.18)
        self:Tween(bar, { BackgroundTransparency = 1 }, 0.18)
        self:Tween(tLbl, { TextTransparency = 1 }, 0.18)
        self:Tween(sLbl, { TextTransparency = 1 }, 0.18)
        tw.Completed:Connect(function()
            pcall(function() card:Destroy() end)
        end)
    end)
end

function Hub:UpdateTopLeftHUD()
    local S, T = self.State, self.Config.Toggles
    if not T.StatusHUD then
        if S.TopLeftHUD then S.TopLeftHUD.Visible = false end
        return
    end
    if not self:EnsureTopLeftHUD() then return end
    S.TopLeftHUD.Visible = true
    local status = tostring(S.StatusText or "IDLE")
    local curve = tostring(self.Config.Values.CurveMode or "Camera")
    local accent = self.Theme.Accent
    if status == "AUTO SPAM" or status == "MANUAL SPAM" then
        accent = Color3.fromRGB(245, 85, 110)
    elseif status == "TARGET" or status == "TARGET (LOBBY)" then
        accent = Color3.fromRGB(95, 225, 145)
    elseif status == "INFINITY" or status == "INFINITY HOLD" or status == "SLASHES OF FURY" or status == "SOF COUNTER" then
        accent = Color3.fromRGB(90, 195, 255)
    elseif status == "ABILITY" or status == "TITAN" then
        accent = Color3.fromRGB(250, 195, 85)
    else
        accent = Color3.fromRGB(130, 140, 170)
    end
    if S.HudAccentBar then S.HudAccentBar.BackgroundColor3 = accent end
    if S.HudStatusLbl then
        S.HudStatusLbl.Text = status
        S.HudStatusLbl.TextColor3 = accent
    end
    if S.HudCurveLbl then
        S.HudCurveLbl.Text = "CURVE: " .. curve
    end
end

function Hub:ApplyFPSBoost(enabled)
    local S = self.State
    local lighting = self.Services.Lighting
    local ws = self.Services.Workspace
    -- Strong table (not __mode="k") so Luau executor GC never drops saved Instance proxies before restore!
    S.SavedFPSProps = S.SavedFPSProps or {}
    if enabled then
        if not S.SavedLighting then
            local clouds = ws.Terrain and ws.Terrain:FindFirstChildOfClass("Clouds")
            S.SavedLighting = {
                GlobalShadows = lighting.GlobalShadows,
                FogEnd = lighting.FogEnd,
                EnvironmentDiffuseScale = lighting.EnvironmentDiffuseScale,
                EnvironmentSpecularScale = lighting.EnvironmentSpecularScale,
                Ambient = lighting.Ambient,
                OutdoorAmbient = lighting.OutdoorAmbient,
                Clouds = clouds,
                CloudsEnabled = clouds and clouds.Enabled or nil,
                Effects = {},
            }
            for _, eff in ipairs(lighting:GetChildren()) do
                if eff:IsA("PostEffect") then
                    S.SavedLighting.Effects[eff] = eff.Enabled
                end
            end
        end
        S.SavedFPSRemoved = S.SavedFPSRemoved or {}
        local function removeClutter(obj)
            if not obj or not obj.Parent then return end
            if S.SavedFPSRemoved[obj] == nil then
                S.SavedFPSRemoved[obj] = obj.Parent
            end
            pcall(function() obj.Parent = nil end)
        end
        pcall(function()
            lighting.GlobalShadows = false
            lighting.FogEnd = 9e9
            lighting.EnvironmentDiffuseScale = 0
            lighting.EnvironmentSpecularScale = 0
            lighting.Ambient = Color3.fromRGB(115, 115, 120)
            lighting.OutdoorAmbient = Color3.fromRGB(130, 130, 136)
            for _, eff in ipairs(lighting:GetChildren()) do
                if eff:IsA("PostEffect") then
                    eff.Enabled = false
                elseif (eff:IsA("Sky") and eff.Name ~= "DynamicFPSSky" and eff.Name ~= "DynamicSky") or eff:IsA("Atmosphere") then
                    removeClutter(eff)
                end
            end
            if not lighting:FindFirstChild("DynamicFPSSky") then
                local flatSky = Instance.new("Sky")
                flatSky.Name = "DynamicFPSSky"
                flatSky.SkyboxBk = ""
                flatSky.SkyboxDn = ""
                flatSky.SkyboxFt = ""
                flatSky.SkyboxLf = ""
                flatSky.SkyboxRt = ""
                flatSky.SkyboxUp = ""
                flatSky.CelestialBodiesShown = false
                flatSky.StarCount = 0
                flatSky.Parent = lighting
                S.DynamicFPSSky = flatSky
            end
            local clouds = ws.Terrain and ws.Terrain:FindFirstChildOfClass("Clouds")
            if clouds then clouds.Enabled = false end
        end)
        local function optimizeInst(obj)
            if obj:IsA("BasePart") then
                if not S.SavedFPSProps[obj] then
                    local okMv, mv = pcall(function() return obj.MaterialVariant end)
                    S.SavedFPSProps[obj] = {
                        CastShadow = obj.CastShadow,
                        Material = obj.Material,
                        MaterialVariant = okMv and mv or nil,
                    }
                end
                obj.CastShadow = false
                if obj.Material ~= Enum.Material.SmoothPlastic then
                    pcall(function() obj.Material = Enum.Material.SmoothPlastic end)
                end
            elseif obj:IsA("SurfaceAppearance") then
                removeClutter(obj)
            elseif obj:IsA("Decal") or obj:IsA("Texture") then
                if not S.SavedFPSProps[obj] then
                    S.SavedFPSProps[obj] = { Transparency = obj.Transparency }
                end
                obj.Transparency = 1
            elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam")
                or obj:IsA("Fire") or obj:IsA("Smoke") or obj:IsA("Sparkles") then
                if not S.SavedFPSProps[obj] then
                    S.SavedFPSProps[obj] = { Enabled = obj.Enabled }
                end
                obj.Enabled = false
            elseif obj:IsA("Light") or obj:IsA("SurfaceGui") or obj:IsA("BillboardGui") or obj:IsA("ProximityPrompt") then
                if not S.SavedFPSProps[obj] then
                    S.SavedFPSProps[obj] = { Enabled = obj.Enabled }
                end
                obj.Enabled = false
            end
        end
        local skip = {
            Alive = true,
            Dead = true,
            Balls = true,
            TrainingBalls = true,
            Runtime = true,
            Debris = true,
            Drones = true,
            FX = true,
            Effects = true,
            Particles = true,
        }
        local function isAbilityOrVFXModel(inst)
            if not inst then return true end
            if skip[inst.Name] or inst == ws.CurrentCamera then return true end
            if inst:HasTag("AbilityVFX") or inst:HasTag("ParryFX") or inst:HasTag("ExplosionVFX") then return true end
            return false
        end
        local removeWsNames = {
            Leaderboards = true,
            ZombieCrownClash = true,
            SummerEventBB = true,
            PixelKillEvent = true,
            FriendCrate = true,
            FakeSky = true,
            Portal = true,
        }
        local removeSpawnNames = {
            Leaderboards = true,
            Boards = true,
            MessageBoard = true,
            WinterDecor = true,
            Christmas = true,
            Limited = true,
            ItemDuelsNPC = true,
            GenericGacha = true,
            Gacha = true,
            GachaPadParts = true,
            GenericGachaPadPart = true,
            Crates = true,
            AFK = true,
            NewPlayerCounter = true,
            Spinnyy = true,
            WheelStand = true,
            MenuRings = true,
            PromptPad = true,
            ServerSelection = true,
            UpdateTimer = true,
            ExplosionCratesSign = true,
            SwordCratesSign = true,
            Portal = true,
        }
        local function shouldRemoveSpawnChild(sc)
            if removeSpawnNames[sc.Name] == true then return true end
            local nl = sc.Name:lower()
            if nl:find("training", 1, true) or nl == "base" or nl == "invisible_boundaries" then return false end
            return nl:find("portal", 1, true) ~= nil
                or nl:find("wheel", 1, true) ~= nil
                or nl:find("spin", 1, true) ~= nil
                or nl:find("gacha", 1, true) ~= nil
                or nl:find("promptpad", 1, true) ~= nil
        end
        local function isStaticMapContainer(ch)
            local n = ch.Name
            return n == "Map" or n == "Spawn" or n == "LobbySpawnPlate" or n == "MapBounds"
        end
        local function processContainer(ch)
            if ch.Name == "Spawn" then
                for _, sc in ipairs(ch:GetChildren()) do
                    if shouldRemoveSpawnChild(sc) then
                        if sc.Name == "Crates" then
                            pcall(function()
                                for _, d in ipairs(sc:GetDescendants()) do
                                    if d:IsA("BasePart") then
                                        if not S.SavedFPSProps[d] then
                                            S.SavedFPSProps[d] = { Transparency = d.Transparency, CastShadow = d.CastShadow }
                                        end
                                        d.Transparency = 1
                                        d.CastShadow = false
                                    else
                                        optimizeInst(d)
                                    end
                                end
                            end)
                        end
                        removeClutter(sc)
                    end
                end
            end
            pcall(function()
                optimizeInst(ch)
                for _, d in ipairs(ch:GetDescendants()) do
                    optimizeInst(d)
                end
            end)
        end
        for _, child in ipairs(ws:GetChildren()) do
            if removeWsNames[child.Name] then
                removeClutter(child)
            elseif not isAbilityOrVFXModel(child) and isStaticMapContainer(child) then
                processContainer(child)
            end
        end
        local function pruneDeadSaved()
            for obj in pairs(S.SavedFPSProps) do
                if not obj or not obj.Parent then S.SavedFPSProps[obj] = nil end
            end
        end
        if not S.FPSBoostHooked then
            S.FPSBoostHooked = true
            local conn = ws.ChildAdded:Connect(function(ch)
                if not self.Config.Toggles.FPSBoost then return end
                if removeWsNames[ch.Name] then
                    task.defer(function()
                        if self.Config.Toggles.FPSBoost and ch.Parent then
                            removeClutter(ch)
                        end
                    end)
                    return
                end
                if isAbilityOrVFXModel(ch) or not isStaticMapContainer(ch) then return end
                task.delay(0.2, function()
                    if not self.Config.Toggles.FPSBoost or not ch.Parent then return end
                    pruneDeadSaved()
                    processContainer(ch)
                end)
            end)
            table.insert(S.Connections, conn)
            local mapFolder = ws:FindFirstChild("Map")
            if mapFolder then
                local mConn = mapFolder.ChildAdded:Connect(function(mch)
                    if not self.Config.Toggles.FPSBoost then return end
                    task.delay(0.2, function()
                        if not self.Config.Toggles.FPSBoost or not mch.Parent then return end
                        pruneDeadSaved()
                        pcall(function()
                            optimizeInst(mch)
                            for _, d in ipairs(mch:GetDescendants()) do optimizeInst(d) end
                        end)
                    end)
                end)
                table.insert(S.Connections, mConn)
            end
        end
    else
        if S.DynamicFPSSky then
            pcall(function() S.DynamicFPSSky:Destroy() end)
            S.DynamicFPSSky = nil
        else
            local oldSky = lighting:FindFirstChild("DynamicFPSSky")
            if oldSky then pcall(function() oldSky:Destroy() end) end
        end
        if S.SavedLighting then
            pcall(function()
                lighting.GlobalShadows = S.SavedLighting.GlobalShadows
                lighting.FogEnd = S.SavedLighting.FogEnd
                if S.SavedLighting.EnvironmentDiffuseScale ~= nil then
                    lighting.EnvironmentDiffuseScale = S.SavedLighting.EnvironmentDiffuseScale
                end
                if S.SavedLighting.EnvironmentSpecularScale ~= nil then
                    lighting.EnvironmentSpecularScale = S.SavedLighting.EnvironmentSpecularScale
                end
                if S.SavedLighting.Ambient ~= nil then lighting.Ambient = S.SavedLighting.Ambient end
                if S.SavedLighting.OutdoorAmbient ~= nil then lighting.OutdoorAmbient = S.SavedLighting.OutdoorAmbient end
                if S.SavedLighting.Clouds and S.SavedLighting.Clouds.Parent and S.SavedLighting.CloudsEnabled ~= nil then
                    S.SavedLighting.Clouds.Enabled = S.SavedLighting.CloudsEnabled
                end
                for eff, wasOn in pairs(S.SavedLighting.Effects) do
                    if eff and eff.Parent then eff.Enabled = wasOn end
                end
            end)
        end
        if S.SavedFPSRemoved then
            for obj, origParent in pairs(S.SavedFPSRemoved) do
                if obj and origParent and (origParent == ws or origParent == lighting or origParent:IsDescendantOf(game)) then
                    pcall(function() obj.Parent = origParent end)
                end
            end
            table.clear(S.SavedFPSRemoved)
        end
        if S.SavedFPSProps then
            for obj, props in pairs(S.SavedFPSProps) do
                if obj and obj.Parent then
                    pcall(function()
                        -- Restore Material before MaterialVariant so Roblox preserves custom MaterialVariant textures
                        if props.Material ~= nil then obj.Material = props.Material end
                        if props.MaterialVariant ~= nil and props.MaterialVariant ~= "" then
                            pcall(function() obj.MaterialVariant = props.MaterialVariant end)
                        end
                        for prop, val in pairs(props) do
                            if prop ~= "Material" and prop ~= "MaterialVariant" then
                                obj[prop] = val
                            end
                        end
                    end)
                end
            end
            table.clear(S.SavedFPSProps)
        end
    end
end

function Hub:UpdateAutoTune(pingSec, speed)
    if not self.Config.Toggles.AutoTune then return end
    local S = self.State
    local pingMs = (pingSec or 0.08) * 1000
    local prev = S.TunePrevPing or pingMs
    S.TunePrevPing = pingMs
    local jitter = math.abs(pingMs - prev)
    S.TuneJitter = (S.TuneJitter or jitter) * 0.8 + jitter * 0.2
    local fps = math.clamp(S.RealFps or S.FpsSmooth or 60, 15, 240)
    local method = self.Config.Values.ParryMethod
    local baseAcc = (method == "Remote v2" and 52) or (method == "Keypress" and 62) or 56
    local targetAcc = baseAcc
        + math.clamp((pingMs - 45) * 0.16, 0, 22)
        + math.clamp((S.TuneJitter or 0) * 0.25, 0, 8)
        + math.clamp((55 - fps) * 0.25, 0, 10)
        + math.clamp(((speed or 0) - 150) / 28, 0, 12)
    S.TuneAccSmooth = S.TuneAccSmooth and (S.TuneAccSmooth * 0.72 + targetAcc * 0.28) or targetAcc
    local acc = math.clamp(math.floor(S.TuneAccSmooth + 0.5), 40, 92)
    if acc ~= self.Config.Values.ParryAccuracy then
        self.Config.Values.ParryAccuracy = acc
        if self.Controls and self.Controls.Sliders and self.Controls.Sliders.ParryAccuracy then
            pcall(self.Controls.Sliders.ParryAccuracy, acc, false)
        end
    end
end

function Hub:EnsureAbilityMeta()
    local S = self.State
    if S.AbilityIconsCache then
        return S.AbilityIconsCache, S.AbilityDataCache, S.AbilityMetaFolders, S.AbilitySharedMod
    end
    local icons, data = {}, {}
    local shared = self.Services.ReplicatedStorage:FindFirstChild("Shared")
    local iconsMod = shared and shared:FindFirstChild("AbilityIcons")
    local abMod = shared and shared:FindFirstChild("Abilities")
    local misc = self.Services.ReplicatedStorage:FindFirstChild("Misc")
    local dataAb = misc and misc:FindFirstChild("DataAbilities")
    if iconsMod then
        local ok, tbl = pcall(require, iconsMod)
        if ok and type(tbl) == "table" then icons = tbl end
    end
    local sharedAb = nil
    if abMod then
        local ok, tbl = pcall(require, abMod)
        if ok and type(tbl) == "table" then
            sharedAb = tbl
            if type(tbl.All) == "table" then data = tbl.All end
        end
    end
    S.AbilityIconsCache = icons
    S.AbilityDataCache = data
    S.AbilityMetaFolders = dataAb
    S.AbilitySharedMod = sharedAb
    S.AbilityCooldownCache = S.AbilityCooldownCache or setmetatable({}, { __mode = "k" })
    return icons, data, dataAb, sharedAb
end

function Hub:ResolveAbilityVisuals(plr, abName)
    local icons, data, dataAb, sharedAb = self:EnsureAbilityMeta()
    local level = 0
    local upg = plr and plr:FindFirstChild("Upgrades")
    local uVal = upg and upg:FindFirstChild(abName)
    if uVal then
        level = tonumber(uVal.Value) or 0
    end

    local iconId = nil
    local abColor = nil
    local folderEntry = dataAb and dataAb:FindFirstChild(abName)
    if folderEntry then
        if level > 0 then
            iconId = folderEntry:GetAttribute("Icon" .. tostring(level))
        end
        if type(iconId) ~= "string" or iconId == "" then
            iconId = folderEntry:GetAttribute("Icon")
        end
        local c = folderEntry:GetAttribute("Color")
        if typeof(c) == "Color3" then
            abColor = c
        end
    end
    if type(iconId) ~= "string" or iconId == "" then
        iconId = icons[abName]
    end
    if type(iconId) ~= "string" or iconId == "" then
        iconId = "rbxassetid://14520169908"
    end

    local baseCd = 0
    if plr and self.State.AbilityCooldownCache then
        local pCache = self.State.AbilityCooldownCache[plr]
        if pCache and pCache[abName] ~= nil then
            baseCd = pCache[abName]
        else
            if sharedAb and type(sharedAb.getAbilityCooldown) == "function" then
                local okCd, cdVal = pcall(sharedAb.getAbilityCooldown, plr, abName)
                if okCd and type(cdVal) == "number" and cdVal > 0 then
                    baseCd = cdVal
                end
            end
            if baseCd <= 0 and type(data[abName]) == "table" then
                baseCd = tonumber(data[abName].cooldown) or 0
            end
            self.State.AbilityCooldownCache[plr] = pCache or {}
            self.State.AbilityCooldownCache[plr][abName] = baseCd
        end
    elseif type(data[abName]) == "table" then
        baseCd = tonumber(data[abName].cooldown) or 0
    end

    return iconId, abColor or Color3.fromRGB(235, 240, 255), baseCd, level
end

function Hub:CleanupAbilityESP()
    local S = self.State
    if S.AbilityDrawList then
        table.clear(S.AbilityDrawList)
    end
    if S.AbilityEspCards then
        for plr, card in pairs(S.AbilityEspCards) do
            if card and card.root then
                pcall(function() card.root:Destroy() end)
            end
            S.AbilityEspCards[plr] = nil
        end
    end
    if S.AbilityEspGui then
        pcall(function() S.AbilityEspGui:Destroy() end)
        S.AbilityEspGui = nil
    end
end

function Hub:EnsureAbilityESPGui()
    local S = self.State
    if S.AbilityEspGui and S.AbilityEspGui.Parent then
        return S.AbilityEspGui
    end
    local parent = (self.GetGuiParent and self:GetGuiParent()) or (gethui and gethui()) or self.Services.CoreGui
    if not parent then return nil end
    local sg = Instance.new("ScreenGui")
    sg.Name = "DynamicAbilityESP"
    sg.ResetOnSpawn = false
    sg.IgnoreGuiInset = true
    sg.DisplayOrder = 35
    sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    sg.Parent = parent
    S.AbilityEspGui = sg
    S.AbilityEspCards = S.AbilityEspCards or {}
    return sg
end

function Hub:GetOrCreateAbilityESPCard(plr, sg)
    local S = self.State
    S.AbilityEspCards = S.AbilityEspCards or {}
    local card = S.AbilityEspCards[plr]
    if card and card.root and card.root.Parent == sg then
        return card
    end

    local root = Instance.new("Frame")
    root.Name = "Ab_" .. tostring(plr.UserId)
    root.AnchorPoint = Vector2.new(0.5, 1)
    root.BackgroundTransparency = 1
    root.AutomaticSize = Enum.AutomaticSize.XY
    root.Size = UDim2.fromOffset(0, 0)
    root.Visible = false
    root.Parent = sg

    local pill = Instance.new("Frame")
    pill.Name = "Pill"
    pill.AutomaticSize = Enum.AutomaticSize.XY
    pill.Size = UDim2.fromOffset(0, 0)
    pill.BackgroundColor3 = Color3.fromRGB(11, 13, 19)
    pill.BackgroundTransparency = 0.16
    pill.BorderSizePixel = 0
    pill.Parent = root

    local pillCorner = Instance.new("UICorner")
    pillCorner.CornerRadius = UDim.new(0, 8)
    pillCorner.Parent = pill

    local pillStroke = Instance.new("UIStroke")
    pillStroke.Thickness = 1.2
    pillStroke.Color = Color3.fromRGB(58, 66, 92)
    pillStroke.Transparency = 0.2
    pillStroke.Parent = pill

    local pillPad = Instance.new("UIPadding")
    pillPad.PaddingLeft = UDim.new(0, 5)
    pillPad.PaddingRight = UDim.new(0, 8)
    pillPad.PaddingTop = UDim.new(0, 4)
    pillPad.PaddingBottom = UDim.new(0, 4)
    pillPad.Parent = pill

    local hLayout = Instance.new("UIListLayout")
    hLayout.FillDirection = Enum.FillDirection.Horizontal
    hLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
    hLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    hLayout.SortOrder = Enum.SortOrder.LayoutOrder
    hLayout.Padding = UDim.new(0, 6)
    hLayout.Parent = pill

    local iconBox = Instance.new("Frame")
    iconBox.Name = "IconBox"
    iconBox.LayoutOrder = 1
    iconBox.Size = UDim2.fromOffset(26, 26)
    iconBox.BackgroundColor3 = Color3.fromRGB(20, 23, 34)
    iconBox.BackgroundTransparency = 0.15
    iconBox.BorderSizePixel = 0
    iconBox.Parent = pill

    local iconCorner = Instance.new("UICorner")
    iconCorner.CornerRadius = UDim.new(0, 6)
    iconCorner.Parent = iconBox

    local iconStroke = Instance.new("UIStroke")
    iconStroke.Thickness = 1.2
    iconStroke.Color = Color3.fromRGB(115, 195, 255)
    iconStroke.Transparency = 0.15
    iconStroke.Parent = iconBox

    local iconImg = Instance.new("ImageLabel")
    iconImg.Name = "Icon"
    iconImg.AnchorPoint = Vector2.new(0.5, 0.5)
    iconImg.Position = UDim2.fromScale(0.5, 0.5)
    iconImg.Size = UDim2.new(1, -4, 1, -4)
    iconImg.BackgroundTransparency = 1
    iconImg.ScaleType = Enum.ScaleType.Fit
    iconImg.Image = ""
    iconImg.Parent = iconBox

    local infoCol = Instance.new("Frame")
    infoCol.Name = "InfoCol"
    infoCol.LayoutOrder = 2
    infoCol.AutomaticSize = Enum.AutomaticSize.XY
    infoCol.Size = UDim2.fromOffset(0, 0)
    infoCol.BackgroundTransparency = 1
    infoCol.Parent = pill

    local vLayout = Instance.new("UIListLayout")
    vLayout.FillDirection = Enum.FillDirection.Vertical
    vLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
    vLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    vLayout.SortOrder = Enum.SortOrder.LayoutOrder
    vLayout.Padding = UDim.new(0, 1)
    vLayout.Parent = infoCol

    local nameLbl = Instance.new("TextLabel")
    nameLbl.Name = "AbName"
    nameLbl.LayoutOrder = 1
    nameLbl.AutomaticSize = Enum.AutomaticSize.XY
    nameLbl.Size = UDim2.fromOffset(0, 0)
    nameLbl.BackgroundTransparency = 1
    nameLbl.Font = Enum.Font.GothamSemibold
    nameLbl.TextSize = 12
    nameLbl.TextXAlignment = Enum.TextXAlignment.Left
    nameLbl.TextColor3 = Color3.fromRGB(244, 246, 255)
    nameLbl.TextStrokeTransparency = 0.45
    nameLbl.TextStrokeColor3 = Color3.new(0, 0, 0)
    nameLbl.Text = ""
    nameLbl.Parent = infoCol

    local cdLbl = Instance.new("TextLabel")
    cdLbl.Name = "CdText"
    cdLbl.LayoutOrder = 2
    cdLbl.AutomaticSize = Enum.AutomaticSize.XY
    cdLbl.Size = UDim2.fromOffset(0, 0)
    cdLbl.BackgroundTransparency = 1
    cdLbl.Font = Enum.Font.GothamBold
    cdLbl.TextSize = 11
    cdLbl.TextXAlignment = Enum.TextXAlignment.Left
    cdLbl.TextColor3 = Color3.fromRGB(110, 240, 155)
    cdLbl.TextStrokeTransparency = 0.35
    cdLbl.TextStrokeColor3 = Color3.new(0, 0, 0)
    cdLbl.Text = ""
    cdLbl.Parent = infoCol

    local barBg = Instance.new("Frame")
    barBg.Name = "BarBg"
    barBg.LayoutOrder = 3
    barBg.Size = UDim2.fromOffset(62, 3)
    barBg.BackgroundColor3 = Color3.fromRGB(28, 32, 46)
    barBg.BorderSizePixel = 0
    barBg.Visible = false
    barBg.Parent = infoCol

    local barBgCorner = Instance.new("UICorner")
    barBgCorner.CornerRadius = UDim.new(1, 0)
    barBgCorner.Parent = barBg

    local barFill = Instance.new("Frame")
    barFill.Name = "Fill"
    barFill.Size = UDim2.fromScale(0, 1)
    barFill.BackgroundColor3 = Color3.fromRGB(255, 208, 102)
    barFill.BorderSizePixel = 0
    barFill.Parent = barBg

    local barFillCorner = Instance.new("UICorner")
    barFillCorner.CornerRadius = UDim.new(1, 0)
    barFillCorner.Parent = barFill

    card = {
        root = root,
        pill = pill,
        pillPad = pillPad,
        pillStroke = pillStroke,
        pillCorner = pillCorner,
        hLayout = hLayout,
        iconBox = iconBox,
        iconStroke = iconStroke,
        iconImg = iconImg,
        infoCol = infoCol,
        nameLbl = nameLbl,
        cdLbl = cdLbl,
        barBg = barBg,
        barFill = barFill,
        cdExpSeen = 0,
        cdTotal = 0,
        wasActive = false,
        castAt = 0,
    }
    S.AbilityEspCards[plr] = card
    return card
end

function Hub:EnsureImmediatePainter()
    local S = self.State
    if S.ImmediateConn then return true end
    if not (DrawingImmediate and DrawingImmediate.GetPaint) then return false end

    local fontId = (Drawing and Drawing.Fonts and Drawing.Fonts.UI) or 0
    local bgCol = Color3.fromRGB(16, 16, 22)
    local textCol = Color3.fromRGB(240, 244, 255)
    local outCol = Color3.new(0, 0, 0)

    S.ImmediateConn = DrawingImmediate.GetPaint(5):Connect(function()
        local cam = self.Services.Workspace.CurrentCamera
        if not cam then return end

        local viz = S.VizDraw
        if viz then
            local c = viz.center
            local r = viz.radius
            local col = viz.color
            local dashes = 28
            local step = (math.pi * 2) / dashes
            local arc = step * 0.62
            for i = 0, dashes - 1 do
                local a1 = i * step
                local a2 = a1 + arc
                local p1 = c + Vector3.new(math.cos(a1) * r, 0, math.sin(a1) * r)
                local p2 = c + Vector3.new(math.cos(a2) * r, 0, math.sin(a2) * r)
                local sp1, vis1 = cam:WorldToViewportPoint(p1)
                local sp2, vis2 = cam:WorldToViewportPoint(p2)
                if vis1 and vis2 and sp1.Z > 0 and sp2.Z > 0 then
                    DrawingImmediate.Line(Vector2.new(sp1.X, sp1.Y), Vector2.new(sp2.X, sp2.Y), col, 0.85, 2.2)
                end
            end
        end

        local bdraw = S.BallDraw
        if bdraw and bdraw.ball and bdraw.ball.Parent then
            local sp = cam:WorldToViewportPoint(bdraw.ball.Position)
            if sp.Z > 0 then
                local vpY = cam.ViewportSize.Y
                local fovScale = vpY / (2 * sp.Z * math.tan(math.rad(cam.FieldOfView * 0.5)))
                local rad = math.clamp(bdraw.radiusStuds * fovScale, 10, 48)
                local center2d = Vector2.new(sp.X, sp.Y)
                DrawingImmediate.FilledCircle(center2d, rad, bdraw.color, 32, 0.28)
                DrawingImmediate.Circle(center2d, rad, bdraw.color, 0.95, 32, 2)
            end
        end

        local binfo = S.BallInfoDraw
        if binfo and binfo.ball and binfo.ball.Parent then
            local sp = cam:WorldToViewportPoint(binfo.ball.Position)
            if sp.Z > 0 then
                local yOff = 18
                if bdraw and bdraw.ball == binfo.ball then
                    local vpY = cam.ViewportSize.Y
                    local fovScale = vpY / (2 * sp.Z * math.tan(math.rad(cam.FieldOfView * 0.5)))
                    local rad = math.clamp(bdraw.radiusStuds * fovScale, 10, 48)
                    yOff = rad + 6
                end
                DrawingImmediate.OutlinedText(
                    Vector2.new(sp.X, sp.Y + yOff),
                    fontId, 13, binfo.color, 1, outCol, 0.92, binfo.text, true
                )
            end
        end

    end)
    return true
end

function Hub:GetAbilityCharges(plr, char, abName, level, card, serverNow, hasServerCd)
    if not (char and type(abName) == "string") then return nil, nil end

    if card.chargeChar ~= char or card.chargeAb ~= abName then
        card.chargeChar = char
        card.chargeAb = abName
        card.usesRemaining = nil
        card.lastChargeCastAt = 0
    end

    if abName == "Tsunami" then
        local maxC = 2 + ((level or 0) >= 1 and 1 or 0)
        local chAttr = char:GetAttribute("TsunamiCharges")
        if type(chAttr) == "number" then
            return math.clamp(math.floor(chAttr + 0.5), 0, maxC), maxC
        end
        local usedAttr = char:GetAttribute("TsunamiUses")
        if type(usedAttr) == "number" and usedAttr > 0 then
            return math.clamp(maxC - math.floor(usedAttr + 0.5), 0, maxC), maxC
        end
        return hasServerCd and 0 or maxC, maxC
    elseif abName == "Quantum Arena" then
        local qAttr = char:GetAttribute("QuantumArenaCharge")
        if type(qAttr) == "number" then
            return math.max(0, math.floor(qAttr + 0.5)), nil
        end
    elseif abName == "Guardian Angel" then
        local gaAttr = char:GetAttribute("GuardianAngelParriesLeft")
        if type(gaAttr) == "number" then
            return math.max(0, math.floor(gaAttr + 0.5)), nil
        end
    elseif abName == "Necromancer" then
        local ncAttr = char:GetAttribute("NecromancersLeft")
        if type(ncAttr) == "number" then
            return math.max(0, math.floor(ncAttr + 0.5)), nil
        end
    elseif abName == "Titan Blade" then
        local tbAttr = char:GetAttribute("TitanBladeParriesLeft")
        if type(tbAttr) == "number" then
            return math.max(0, math.floor(tbAttr + 0.5)), nil
        end
    end

    local _, _, _, abMod = self:EnsureAbilityMeta()
    local entry = abMod and abMod.All and abMod.All[abName]
    local maxUses = (type(entry) == "table" and type(entry.uses) == "number" and entry.uses > 1) and entry.uses or nil
    if maxUses then
        if card.usesRemaining == nil then
            card.usesRemaining = maxUses
        end
        if hasServerCd then
            card.usesRemaining = 0
        else
            local castInfo = self.State.AbilityCasts and (self.State.AbilityCasts[char] or self.State.AbilityCasts[plr])
            local castAt = castInfo and castInfo.at or 0
            if castAt > (card.lastChargeCastAt or 0) + 0.05 then
                card.lastChargeCastAt = castAt
                card.usesRemaining = math.max(0, (card.usesRemaining or maxUses) - 1)
            elseif card.usesRemaining <= 0 then
                card.usesRemaining = maxUses
            end
        end
        return card.usesRemaining, maxUses
    end

    return nil, nil
end

function Hub:UpdateAbilityESP()
    local gId = getthreadidentity or (syn and syn.get_thread_identity)
    local sId = setthreadidentity or (syn and syn.set_thread_identity)
    local prevId = nil
    if gId then
        local okId, curId = pcall(gId)
        if okId then prevId = curId end
    end
    if sId and prevId ~= 8 then
        pcall(sId, 8)
    end

    local S, T, V = self.State, self.Config.Toggles, self.Config.Values
    if not T.AbilityESP then
        self:CleanupAbilityESP()
        if sId and type(prevId) == "number" and prevId ~= 8 then pcall(sId, prevId) end
        return
    end
    local sg = self:EnsureAbilityESPGui()
    if not sg then
        if sId and type(prevId) == "number" and prevId ~= 8 then pcall(sId, prevId) end
        return
    end

    local cam = self.Services.Workspace.CurrentCamera
    if not cam then
        if sId and type(prevId) == "number" and prevId ~= 8 then pcall(sId, prevId) end
        return
    end
    local Players = self.Services.Players
    local lp = Players.LocalPlayer
    local aliveFolder = self.Services.Workspace:FindFirstChild("Alive")
    local scale = math.clamp((tonumber(V.AbilityESPScale) or 100) / 100, 0.5, 2.0)
    local showIcon = T.AbilityESPIcon ~= false
    local showText = T.AbilityESPText ~= false
    local showCd = T.AbilityESPCooldown ~= false
    local iconOnly = showIcon and (not showText) and (not showCd)
    if not showIcon and not showText and not showCd then
        for _, card in pairs(S.AbilityEspCards) do
            if card and card.root then card.root.Visible = false end
        end
        if sId and type(prevId) == "number" and prevId ~= 8 then pcall(sId, prevId) end
        return
    end

    local ignoreDead = T.AbilityESPIgnoreDead ~= false
    local serverNow = self.Services.Workspace:GetServerTimeNow()
    local iconPx = math.floor((iconOnly and 32 or 26) * scale + 0.5)
    local namePx = math.max(9, math.floor(12 * scale + 0.5))
    local cdPx = math.max(9, math.floor(11 * scale + 0.5))
    local padX = math.floor(5 * scale + 0.5)
    local padR = math.floor(7 * scale + 0.5)
    local padY = math.floor(4 * scale + 0.5)
    local seen = {}

    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= lp then
            local char = plr.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local adornee = char and (char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart"))
            local isAlive = char ~= nil and adornee ~= nil and hum ~= nil and hum.Health > 0
                and not char:GetAttribute("Dead")
                and (not aliveFolder or char:IsDescendantOf(aliveFolder))

            local shown = false
            if char and adornee and (not ignoreDead or isAlive) then
                local abName = char:GetAttribute("Ability")
                    or plr:GetAttribute("CurrentlyEquippedAbility")
                    or plr:GetAttribute("EquippedAbility")
                if (type(abName) ~= "string" or abName == "") and char:FindFirstChild("Abilities") then
                    for _, ch in ipairs(char.Abilities:GetChildren()) do
                        if ch:IsA("LocalScript") and ch.Enabled then abName = ch.Name; break end
                    end
                end
                if type(abName) == "string" and abName ~= "" then
                    local sp, onScreen = cam:WorldToViewportPoint(adornee.Position + Vector3.new(0, 3.15, 0))
                    if onScreen and sp.Z > 0 and sp.Z <= 600 then
                        seen[plr] = true
                        shown = true
                        local card = self:GetOrCreateAbilityESPCard(plr, sg)
                        local iconId, abCol, baseCd, level = self:ResolveAbilityVisuals(plr, abName)
                        if sId then pcall(sId, 8) end

                        local active = char:GetAttribute("AbilityActive") == true
                        local expAttr = tonumber(char:GetAttribute("CooldownExpiration")) or 0
                        local remCd = math.max(0, expAttr - serverNow)
                        local cdTotal = math.max(baseCd, 0)
                        local curCharges, maxCharges = self:GetAbilityCharges(plr, char, abName, level, card, serverNow, remCd > 0.02)

                        if expAttr > (card.cdExpSeen or 0) + 0.01 then
                            card.cdExpSeen = expAttr
                            card.cdTotal = math.max(remCd, cdTotal, 0.1)
                        elseif expAttr < (card.cdExpSeen or 0) - 0.01 then
                            card.cdExpSeen = expAttr
                        end

                        if active and not card.wasActive then
                            card.castAt = serverNow
                        elseif (not active) and card.wasActive and (not card.castAt or card.castAt == 0) then
                            card.castAt = serverNow
                        end
                        card.wasActive = active

                        if remCd <= 0.02 and (curCharges == nil or curCharges <= 0) then
                            local castInfo = S.AbilityCasts and (S.AbilityCasts[char] or S.AbilityCasts[plr])
                            local castTime = (castInfo and castInfo.at) or card.castAt
                            if castTime and castTime > 0 and cdTotal > 0 then
                                local estRem = math.max(0, cdTotal - (serverNow - castTime))
                                if estRem > remCd then
                                    remCd = estRem
                                    card.cdTotal = math.max(card.cdTotal or 0, cdTotal)
                                elseif estRem <= 0.02 and not active then
                                    card.castAt = 0
                                end
                            end
                        end

                        local pulsePart = char:FindFirstChild("pulse_part") or char:FindFirstChild("maxpulse_part")
                        local pulseAtt = pulsePart and pulsePart:FindFirstChild("Attachment")
                        local pulseZap = pulseAtt and pulseAtt:FindFirstChild("aurazap")
                        local pulseTimerRem = (S.PulseUntil and S.PulseCaster and S.PulseCaster.Parent and S.PulseCaster ~= char)
                            and math.max(0, S.PulseUntil - serverNow) or 0
                        local absRem = (S.AbsConfUntil and S.AbsConfCaster and S.AbsConfCaster.Parent and S.AbsConfCaster ~= char)
                            and math.max(0, S.AbsConfUntil - serverNow) or 0
                        local blockedByAbs = char:GetAttribute("AbilityBlockedByAbsolute_Confidence") == true
                        local blockedByRaging = char:GetAttribute("AbilityBlockedByRagingDeflectStun") == true
                        local blockedByPulse = (char:GetAttribute("PULSED") == true)
                            or (char:GetAttribute("AbilityBlockedByPulse") == true)
                            or (pulseZap ~= nil and pulseZap.Enabled == true)
                        local blockedOther = false
                        local staticBlockFlags = {
                            AbilityBlockedByBall2 = true,
                            AbilityBlockedByRanked = true,
                            AbilityBlockedByNoAbilityRanked = true,
                            AbilityBlockedByRegionalTournament = true,
                            AbilityBlockedByLTM = true,
                            AbilityBlockedByTournamentEvent = true,
                            AbilityBlockedByNoAbilityDuel = true,
                        }
                        for attrName, attrVal in pairs(char:GetAttributes()) do
                            if attrVal == true and not staticBlockFlags[attrName] and attrName:sub(1, 16) == "AbilityBlockedBy" then
                                blockedOther = true
                                break
                            end
                        end

                        if blockedByRaging and not card.wasRagingStun then
                            card.ragingUntil = serverNow + 1.5
                        elseif not blockedByRaging then
                            card.ragingUntil = nil
                        end
                        card.wasRagingStun = blockedByRaging
                        local ragingRem = card.ragingUntil and math.max(0, card.ragingUntil - serverNow) or 0

                        local freezeRem, freezeTot = 0, 0
                        if blockedByPulse or pulseTimerRem > 0.05 then
                            freezeRem = pulseTimerRem
                            freezeTot = S.PulseDur or 10
                        elseif blockedByAbs or absRem > 0.05 then
                            freezeRem = absRem
                            freezeTot = S.AbsConfDur or 7
                        elseif blockedByRaging or ragingRem > 0.05 then
                            freezeRem = ragingRem
                            freezeTot = 1.5
                        end
                        local isFrozen = blockedByPulse or blockedByAbs or blockedByRaging or blockedOther
                            or (pulseTimerRem > 0.05) or (absRem > 0.05)

                        local chargeTag = nil
                        if curCharges ~= nil then
                            chargeTag = maxCharges and string.format("%d/%d", curCharges, maxCharges) or ("x" .. tostring(curCharges))
                        end

                        local cdText, statusCol
                        if isFrozen then
                            cdText = freezeRem > 0.02 and string.format("FREEZING · %.2fs", freezeRem) or "FREEZING"
                            statusCol = Color3.fromRGB(115, 205, 255)
                        elseif active then
                            cdText = "ACTIVE"
                            statusCol = Color3.fromRGB(190, 145, 255)
                        elseif remCd > 0.02 then
                            cdText = string.format("%.2fs", remCd)
                            statusCol = Color3.fromRGB(255, 208, 102)
                        else
                            cdText = "READY"
                            statusCol = Color3.fromRGB(110, 240, 155)
                        end
                        if chargeTag then
                            cdText = cdText .. " · " .. chargeTag
                        end

                        pcall(function()
                            card.root.Position = UDim2.fromOffset(math.floor(sp.X + 0.5), math.floor(sp.Y + 0.5))
                            card.root.Visible = true

                            card.iconBox.Visible = showIcon
                            card.iconBox.Size = UDim2.fromOffset(iconPx, iconPx)
                            card.iconImg.Image = iconId
                            card.iconStroke.Color = statusCol
                            card.iconImg.ImageTransparency = (isFrozen or (remCd > 0.02 and not active)) and 0.30 or 0

                            if iconOnly then
                                card.pill.BackgroundTransparency = 1
                                card.pillStroke.Transparency = 1
                                card.pillPad.PaddingLeft = UDim.new(0, 0)
                                card.pillPad.PaddingRight = UDim.new(0, 0)
                                card.pillPad.PaddingTop = UDim.new(0, 0)
                                card.pillPad.PaddingBottom = UDim.new(0, 0)
                                card.iconBox.BackgroundTransparency = 0.22
                            else
                                card.pill.BackgroundTransparency = 0.14
                                card.pillStroke.Transparency = 0.25
                                card.pillStroke.Color = (isFrozen or active) and statusCol or abCol
                                card.pillPad.PaddingLeft = UDim.new(0, padX)
                                card.pillPad.PaddingRight = UDim.new(0, padR)
                                card.pillPad.PaddingTop = UDim.new(0, padY)
                                card.pillPad.PaddingBottom = UDim.new(0, padY)
                                card.iconBox.BackgroundTransparency = 0.18
                            end

                            card.infoCol.Visible = showText or showCd
                            card.nameLbl.Visible = showText
                            if showText then
                                card.nameLbl.TextSize = namePx
                                card.nameLbl.TextColor3 = Color3.fromRGB(244, 246, 255)
                                card.nameLbl.Text = level > 0 and (abName .. " · V" .. tostring(level + 1)) or abName
                            end

                            card.cdLbl.Visible = showCd
                            if showCd then
                                card.cdLbl.TextSize = cdPx
                                card.cdLbl.TextColor3 = statusCol
                                card.cdLbl.Text = cdText
                            end

                            local barRem = isFrozen and freezeRem or remCd
                            local barTot = isFrozen and (freezeTot > 0 and freezeTot or 10) or (card.cdTotal or cdTotal)
                            local showBar = showCd and (isFrozen or not active) and barRem > 0.02 and barTot > 0.1
                            card.barBg.Visible = showBar
                            if showBar then
                                local total = math.max(barTot, barRem, 0.1)
                                local frac = isFrozen and math.clamp(barRem / total, 0, 1) or math.clamp(1 - barRem / total, 0, 1)
                                card.barBg.Size = UDim2.fromOffset(math.floor(62 * scale + 0.5), math.max(2, math.floor(3 * scale + 0.5)))
                                card.barFill.Size = UDim2.fromScale(frac, 1)
                                card.barFill.BackgroundColor3 = statusCol
                            end
                        end)
                    end
                end
            end
            if not shown and S.AbilityEspCards[plr] and S.AbilityEspCards[plr].root then
                S.AbilityEspCards[plr].root.Visible = false
            end
        end
    end

    for plr, card in pairs(S.AbilityEspCards) do
        if not plr.Parent or not seen[plr] then
            if not plr.Parent then
                if card and card.root then pcall(function() card.root:Destroy() end) end
                S.AbilityEspCards[plr] = nil
            elseif card and card.root then
                card.root.Visible = false
            end
        end
    end
    if sId and type(prevId) == "number" and prevId ~= 8 then
        pcall(sId, prevId)
    end
end

function Hub:UpdateVisuals(root, ball, targetIsMe, speed, ping)
    local S, T = self.State, self.Config.Toggles
    if T.ParryVisualizer or T.BallHighlight or T.BallInfo then
        self:EnsureImmediatePainter()
    end

    if T.ParryVisualizer and root then
        local window, parryDist = self.Engine.ParryParams(
            speed or 0, ping or 0.08, S.FrameSmooth or (1 / 60),
            self.Config.Values.ParryAccuracy, self:UsingKeypress())
        local titanActive
        window, parryDist, titanActive = self:ApplyTitanTiming(root.Parent, speed or 0, window, parryDist)
        local radius = math.clamp(math.max(parryDist, (speed or 0) * window), 10, 140)
        local color = (ball and targetIsMe) and Color3.fromRGB(235, 90, 110)
            or (titanActive and Color3.fromRGB(250, 195, 85) or Color3.fromRGB(95, 125, 240))
        S.VizDraw = {
            center = root.Position - Vector3.new(0, 2.8, 0),
            radius = radius,
            color = color,
        }
    else
        S.VizDraw = nil
    end

    if T.BallHighlight and ball then
        local color = targetIsMe and Color3.fromRGB(235, 90, 110) or Color3.fromRGB(95, 175, 255)
        S.BallDraw = {
            ball = ball,
            radiusStuds = math.max(ball.Size.X, ball.Size.Y, ball.Size.Z) * 0.55,
            color = color,
        }
    else
        S.BallDraw = nil
    end

    if T.BallInfo and ball then
        local st = self:GetBallState(ball)
        local vel = st.vel or ball.AssemblyLinearVelocity
        local spd = vel.Magnitude
        if spd < 0.5 and speed and speed > 0.5 then spd = speed end
        local text
        if root then
            local tti = self.Engine.TimeToImpact(ball.Position, vel, root.Position, root.AssemblyLinearVelocity)
            local statusTag = (S.StatusText == "AUTO SPAM" or S.StatusText == "MANUAL SPAM") and " | SPAM"
                or (S.StatusText == "TITAN" and " | TITAN")
                or (targetIsMe and " | TARGET" or "")
            text = string.format("%d spd | %.2fs%s", math.floor(spd + 0.5), tti, statusTag)
        else
            text = string.format("%d spd", math.floor(spd + 0.5))
        end
        local infoCol = targetIsMe and Color3.fromRGB(255, 95, 110)
            or (spd >= 160 and Color3.fromRGB(255, 205, 90) or Color3.fromRGB(145, 220, 255))
        S.BallInfoDraw = {
            ball = ball,
            text = text,
            color = infoCol,
        }
    else
        S.BallInfoDraw = nil
    end

    self:UpdateAbilityESP()
    if T.SelfChams and self.Config.Values.SelfChamsStyle == "Rainbow" then
        pcall(self.UpdateSelfChams, self)
    end
end

-- ================= SELF CHAMS, CUSTOM SKY & SHADERS =================
function Hub:GetSelfChamsColor()
    local style = self.Config.Values.SelfChamsStyle or "ForceField"
    if style == "Rainbow" then
        local t = (os.clock() * 0.75) % 1
        local rainbow = Color3.fromHSV(t, 0.85, 1)
        return rainbow, rainbow
    elseif style == "Chromatic" then
        return Color3.fromRGB(180, 20, 240), Color3.fromRGB(0, 255, 255)
    else
        local col = self.Config.Values.SelfChamsFillColor or Color3.fromRGB(160, 60, 255)
        return col, col
    end
end

function Hub:ClearSelfChams()
    if self.SelfChamsState.Highlight then
        pcall(function() self.SelfChamsState.Highlight:Destroy() end)
        self.SelfChamsState.Highlight = nil
    end
    local lp = self.Services.Players.LocalPlayer
    local char = lp and lp.Character
    if char then
        for _, tool in ipairs(char:GetChildren()) do
            if tool:IsA("Tool") then
                local shield = tool:FindFirstChild("ToolChamsShield")
                if shield then pcall(function() shield:Destroy() end) end
            end
        end
    end
    for part, data in pairs(self.SelfChamsState.Originals or {}) do
        if part and part.Parent then
            pcall(function()
                if data.Material then part.Material = data.Material end
                if data.Color then part.Color = data.Color end
                if data.Transparency then part.Transparency = data.Transparency end
            end)
        end
    end
    self.SelfChamsState.Originals = {}
    self.SelfChamsState.LastStyle = nil
end

function Hub:UpdateSelfChams()
    if not self.Config.Toggles.SelfChams then
        self:ClearSelfChams()
        return
    end

    local lp = self.Services.Players.LocalPlayer
    local char = lp and lp.Character
    if not char then return end

    local style = self.Config.Values.SelfChamsStyle or "ForceField"
    local fillCol, outlineCol = self:GetSelfChamsColor()
    local alwaysOnTop = (self.Config.Toggles.SelfChamsAlwaysOnTop == true)

    local hl = self.SelfChamsState.Highlight
    if not hl or hl.Parent ~= char then
        if hl then pcall(function() hl:Destroy() end) end
        hl = Instance.new("Highlight")
        hl.Name = "LocalSelfChamsHighlight"
        hl.Adornee = char
        hl.Parent = char
        self.SelfChamsState.Highlight = hl
    end

    hl.DepthMode = alwaysOnTop and Enum.HighlightDepthMode.AlwaysOnTop or Enum.HighlightDepthMode.Occluded

    if style == "ForceField" then
        hl.OutlineTransparency = 1
        hl.FillTransparency = alwaysOnTop and 0.65 or 1
        hl.FillColor = fillCol
    elseif style == "Flat" or style == "Rainbow" then
        hl.OutlineTransparency = 1
        hl.FillTransparency = 0
        hl.FillColor = fillCol
    elseif style == "Chromatic" then
        hl.OutlineTransparency = 0
        hl.OutlineColor = outlineCol
        hl.FillTransparency = 0
        hl.FillColor = fillCol
    end

    for _, tool in ipairs(char:GetChildren()) do
        if tool:IsA("Tool") then
            local shield = tool:FindFirstChild("ToolChamsShield")
            if not shield then
                shield = Instance.new("Highlight")
                shield.Name = "ToolChamsShield"
                shield.Adornee = tool
                shield.FillTransparency = 1
                shield.OutlineTransparency = 1
                shield.Enabled = true
                shield.Parent = tool
            else
                shield.FillTransparency = 1
                shield.OutlineTransparency = 1
                shield.Enabled = true
            end
        end
    end

    if self.SelfChamsState.LastStyle ~= style then
        for part, data in pairs(self.SelfChamsState.Originals or {}) do
            if part and part.Parent then
                pcall(function()
                    if data.Material then part.Material = data.Material end
                    if data.Color then part.Color = data.Color end
                    if data.Transparency then part.Transparency = data.Transparency end
                end)
            end
        end
        self.SelfChamsState.Originals = {}
        self.SelfChamsState.LastStyle = style
    end

    for _, p in ipairs(char:GetDescendants()) do
        if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" and (not p:FindFirstAncestorOfClass("Tool")) then
            if not self.SelfChamsState.Originals[p] then
                self.SelfChamsState.Originals[p] = {
                    Material = p.Material,
                    Color = p.Color,
                    Transparency = p.Transparency,
                }
            end
            if style == "ForceField" then
                p.Material = Enum.Material.ForceField
                p.Color = fillCol
            else
                p.Material = Enum.Material.SmoothPlastic
                p.Color = fillCol
            end
        end
    end
end

function Hub:SuppressSkyClouds(enable)
    local S = self.Sky
    local ws = self.Services.Workspace
    local terrain = ws and ws.Terrain
    S.CloudConns = S.CloudConns or {}
    for _, c in ipairs(S.CloudConns) do pcall(function() c:Disconnect() end) end
    table.clear(S.CloudConns)

    if enable then
        S.SavedClouds = S.SavedClouds or {}
        local function hideCloud(cld)
            if not (cld and cld:IsA("Clouds")) then return end
            if not S.SavedClouds[cld] then
                S.SavedClouds[cld] = { Enabled = cld.Enabled, Cover = cld.Cover, Density = cld.Density }
            end
            pcall(function()
                cld.Enabled = false
                cld.Cover = 0
                cld.Density = 0
            end)
            table.insert(S.CloudConns, cld:GetPropertyChangedSignal("Enabled"):Connect(function()
                if self.Config.Toggles.CustomSky and cld.Enabled then
                    pcall(function() cld.Enabled = false; cld.Cover = 0; cld.Density = 0 end)
                end
            end))
            table.insert(S.CloudConns, cld:GetPropertyChangedSignal("Cover"):Connect(function()
                if self.Config.Toggles.CustomSky and cld.Cover > 0 then
                    pcall(function() cld.Enabled = false; cld.Cover = 0; cld.Density = 0 end)
                end
            end))
        end
        if terrain then
            for _, ch in ipairs(terrain:GetChildren()) do
                if ch:IsA("Clouds") then hideCloud(ch) end
            end
            table.insert(S.CloudConns, terrain.ChildAdded:Connect(function(ch)
                if self.Config.Toggles.CustomSky and ch:IsA("Clouds") then
                    hideCloud(ch)
                end
            end))
        end
        local fakeSky = ws:FindFirstChild("FakeSky")
        if fakeSky and not S.SavedFakeSky then
            S.SavedFakeSky = fakeSky
            S.SavedFakeSkyParent = fakeSky.Parent
            pcall(function() fakeSky.Parent = nil end)
        end
    else
        if S.SavedClouds then
            for cld, orig in pairs(S.SavedClouds) do
                if cld and cld.Parent then
                    pcall(function()
                        cld.Enabled = orig.Enabled
                        cld.Cover = orig.Cover
                        cld.Density = orig.Density
                    end)
                end
            end
            S.SavedClouds = nil
        end
        if S.SavedFakeSky then
            pcall(function() S.SavedFakeSky.Parent = S.SavedFakeSkyParent or ws end)
            S.SavedFakeSky = nil
            S.SavedFakeSkyParent = nil
        end
    end
end

function Hub:ApplySkybox(name)
    local S = self.Sky
    local lighting = self.Services.Lighting
    self:SuppressSkyClouds(true)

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
        local data = S.Skyboxes[name]
        local sky = Instance.new("Sky")
        sky.Name = "DynamicSky"
        for k, v in pairs(data) do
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
                if o:IsA("Sky") then
                    found = o
                    break
                end
                local s = o:FindFirstChildWhichIsA("Sky", true)
                if s then
                    found = s
                    break
                end
            end
            if not found or not self.Config.Toggles.CustomSky then return end
            if S.CreatedSky then
                pcall(function() S.CreatedSky:Destroy() end)
            end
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

function Hub:RestoreSkybox()
    local S = self.Sky
    self:SuppressSkyClouds(false)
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

function Hub:EnsureShaderEffects()
    local lighting = self.Services.Lighting
    local S = self.Shaders
    if not S.BloomEffect or not S.BloomEffect.Parent then
        S.BloomEffect = lighting:FindFirstChildOfClass("BloomEffect")
        if not S.BloomEffect then
            S.BloomEffect = Instance.new("BloomEffect")
            S.BloomEffect.Enabled = false
            S.BloomEffect.Parent = lighting
            S.CreatedEffects.bloom = true
        end
    end
    if not S.BlurEffect or not S.BlurEffect.Parent then
        S.BlurEffect = lighting:FindFirstChildOfClass("BlurEffect")
        if not S.BlurEffect then
            S.BlurEffect = Instance.new("BlurEffect")
            S.BlurEffect.Enabled = false
            S.BlurEffect.Size = 0
            S.BlurEffect.Parent = lighting
            S.CreatedEffects.blur = true
        end
    end
    if not S.ColorCorEffect or not S.ColorCorEffect.Parent then
        S.ColorCorEffect = lighting:FindFirstChildOfClass("ColorCorrectionEffect")
        if not S.ColorCorEffect then
            S.ColorCorEffect = Instance.new("ColorCorrectionEffect")
            S.ColorCorEffect.Enabled = false
            S.ColorCorEffect.Parent = lighting
            S.CreatedEffects.colorcor = true
        end
    end
    if not S.DepthEffect or not S.DepthEffect.Parent then
        S.DepthEffect = lighting:FindFirstChildOfClass("DepthOfFieldEffect")
        if not S.DepthEffect then
            S.DepthEffect = Instance.new("DepthOfFieldEffect")
            S.DepthEffect.Enabled = false
            S.DepthEffect.Parent = lighting
            S.CreatedEffects.depth = true
        end
    end
    if not S.AtmosphereEffect or not S.AtmosphereEffect.Parent then
        S.AtmosphereEffect = lighting:FindFirstChildOfClass("Atmosphere")
        if not S.AtmosphereEffect then
            S.AtmosphereEffect = Instance.new("Atmosphere")
            S.AtmosphereEffect.Parent = lighting
            S.CreatedEffects.atmosphere = true
        end
    end
    local terrain = self.Services.Workspace.Terrain
    if terrain and (not S.CloudEffect or not S.CloudEffect.Parent) then
        S.CloudEffect = terrain:FindFirstChildOfClass("Clouds")
        if not S.CloudEffect then
            S.CloudEffect = Instance.new("Clouds")
            S.CloudEffect.Cover = 0
            S.CloudEffect.Density = 0
            S.CloudEffect.Parent = terrain
            S.CreatedEffects.cloud = true
        end
    end
end

function Hub:SaveOriginalShaderEffects()
    local lighting = self.Services.Lighting
    local S = self.Shaders
    if S.OriginalLightingSaved then return end
    S.OriginalLightingSaved = true
    S.OriginalLighting = {
        Ambient = lighting.Ambient,
        OutdoorAmbient = lighting.OutdoorAmbient,
        Brightness = lighting.Brightness,
        ClockTime = lighting.ClockTime,
        ColorShift_Bottom = lighting.ColorShift_Bottom,
        ColorShift_Top = lighting.ColorShift_Top,
        EnvironmentDiffuseScale = lighting.EnvironmentDiffuseScale,
        EnvironmentSpecularScale = lighting.EnvironmentSpecularScale,
        GeographicLatitude = lighting.GeographicLatitude,
        ExposureCompensation = lighting.ExposureCompensation,
        GlobalShadows = lighting.GlobalShadows,
        FogStart = lighting.FogStart,
        FogEnd = lighting.FogEnd,
        FogColor = lighting.FogColor,
    }
    local cc = lighting:FindFirstChildOfClass("ColorCorrectionEffect")
    if cc then
        S.OriginalEffects.colorcor = { Brightness = cc.Brightness, Contrast = cc.Contrast, Saturation = cc.Saturation, TintColor = cc.TintColor, Enabled = cc.Enabled }
    end
    local bl = lighting:FindFirstChildOfClass("BloomEffect")
    if bl then
        S.OriginalEffects.bloom = { Intensity = bl.Intensity, Size = bl.Size, Threshold = bl.Threshold, Enabled = bl.Enabled }
    end
    local blur = lighting:FindFirstChildOfClass("BlurEffect")
    if blur then
        S.OriginalEffects.blur = { Size = blur.Size, Enabled = blur.Enabled }
    end
    local dof = lighting:FindFirstChildOfClass("DepthOfFieldEffect")
    if dof then
        S.OriginalEffects.depth = { FarIntensity = dof.FarIntensity, FocusDistance = dof.FocusDistance, InFocusRadius = dof.InFocusRadius, NearIntensity = dof.NearIntensity, Enabled = dof.Enabled }
    end
    local atm = lighting:FindFirstChildOfClass("Atmosphere")
    if atm then
        S.OriginalEffects.atmosphere = { Density = atm.Density, Offset = atm.Offset, Color = atm.Color, Decay = atm.Decay, Glare = atm.Glare, Haze = atm.Haze }
    end
    local terr = self.Services.Workspace.Terrain
    local cld = terr and terr:FindFirstChildOfClass("Clouds")
    if cld then
        S.OriginalEffects.cloud = { Cover = cld.Cover, Density = cld.Density, Color = cld.Color }
    end
end

function Hub:ApplyShader(shaderType)
    local S = self.Shaders
    local d = S.Presets[shaderType] or S.Presets[string.lower(tostring(shaderType))]
    if not d then return end
    S.Enabled = true
    S.CurrentType = shaderType
    self:SaveOriginalShaderEffects()
    self:EnsureShaderEffects()
    local lighting = self.Services.Lighting

    if lighting.Ambient ~= d.Ambient then lighting.Ambient = d.Ambient end
    if lighting.Brightness ~= d.Brightness then lighting.Brightness = d.Brightness end
    if lighting.ClockTime ~= d.ClockTime then lighting.ClockTime = d.ClockTime end
    if lighting.ColorShift_Bottom ~= d.ColorShift_Bottom then lighting.ColorShift_Bottom = d.ColorShift_Bottom end
    if lighting.ColorShift_Top ~= d.ColorShift_Top then lighting.ColorShift_Top = d.ColorShift_Top end
    if lighting.EnvironmentDiffuseScale ~= d.EnvironmentDiffuseScale then lighting.EnvironmentDiffuseScale = d.EnvironmentDiffuseScale end
    if lighting.EnvironmentSpecularScale ~= d.EnvironmentSpecularScale then lighting.EnvironmentSpecularScale = d.EnvironmentSpecularScale end
    if lighting.OutdoorAmbient ~= d.OutdoorAmbient then lighting.OutdoorAmbient = d.OutdoorAmbient end
    if lighting.GeographicLatitude ~= d.GeographicLatitude then lighting.GeographicLatitude = d.GeographicLatitude end
    if lighting.ExposureCompensation ~= d.ExposureCompensation then lighting.ExposureCompensation = d.ExposureCompensation end
    if lighting.GlobalShadows ~= d.GlobalShadows then lighting.GlobalShadows = d.GlobalShadows end
    if lighting.FogEnd ~= math.huge then lighting.FogEnd = math.huge end
    if lighting.FogStart ~= math.huge then lighting.FogStart = math.huge end
    if lighting.FogColor ~= Color3.fromRGB(255, 255, 255) then lighting.FogColor = Color3.fromRGB(255, 255, 255) end

    if S.ColorCorEffect and d.ColorCorrection then
        S.ColorCorEffect.Brightness = d.ColorCorrection.Brightness
        S.ColorCorEffect.Contrast = d.ColorCorrection.Contrast
        S.ColorCorEffect.Saturation = d.ColorCorrection.Saturation
        S.ColorCorEffect.TintColor = d.ColorCorrection.TintColor
        S.ColorCorEffect.Enabled = true
    end
    if S.BloomEffect and d.Bloom then
        S.BloomEffect.Intensity = d.Bloom.Intensity
        S.BloomEffect.Size = d.Bloom.Size
        S.BloomEffect.Threshold = d.Bloom.Threshold
        S.BloomEffect.Enabled = true
    end
    if S.BlurEffect and d.Blur then
        S.BlurEffect.Size = d.Blur.Size
        S.BlurEffect.Enabled = (d.Blur.Size > 0)
    end
    if S.DepthEffect and d.DepthOfField then
        S.DepthEffect.FarIntensity = d.DepthOfField.FarIntensity
        S.DepthEffect.FocusDistance = d.DepthOfField.FocusDistance
        S.DepthEffect.InFocusRadius = d.DepthOfField.InFocusRadius
        S.DepthEffect.NearIntensity = d.DepthOfField.NearIntensity
        S.DepthEffect.Enabled = true
    end
    if S.AtmosphereEffect and d.Atmosphere then
        S.AtmosphereEffect.Density = d.Atmosphere.Density
        S.AtmosphereEffect.Offset = d.Atmosphere.Offset
        S.AtmosphereEffect.Color = d.Atmosphere.Color
        S.AtmosphereEffect.Decay = d.Atmosphere.Decay
        S.AtmosphereEffect.Glare = d.Atmosphere.Glare
        S.AtmosphereEffect.Haze = d.Atmosphere.Haze
    end
    if S.CloudEffect and d.Clouds then
        if self.Config.Toggles.CustomSky then
            S.CloudEffect.Enabled = false
            S.CloudEffect.Cover = 0
            S.CloudEffect.Density = 0
        else
            S.CloudEffect.Enabled = true
            S.CloudEffect.Cover = d.Clouds.Cover
            S.CloudEffect.Density = d.Clouds.Density
            S.CloudEffect.Color = d.Clouds.Color
        end
    end
end

function Hub:DisableShader()
    local S = self.Shaders
    S.Enabled = false
    if S.Connection then
        pcall(function() S.Connection:Disconnect() end)
        S.Connection = nil
    end
    local lighting = self.Services.Lighting
    if S.ColorCorEffect then
        if S.OriginalEffects.colorcor then
            for prop, val in pairs(S.OriginalEffects.colorcor) do
                pcall(function() S.ColorCorEffect[prop] = val end)
            end
        elseif S.CreatedEffects.colorcor then
            pcall(function() S.ColorCorEffect:Destroy() end)
            S.ColorCorEffect = nil
            S.CreatedEffects.colorcor = nil
        end
    end
    if S.BloomEffect then
        if S.OriginalEffects.bloom then
            for prop, val in pairs(S.OriginalEffects.bloom) do
                pcall(function() S.BloomEffect[prop] = val end)
            end
        elseif S.CreatedEffects.bloom then
            pcall(function() S.BloomEffect:Destroy() end)
            S.BloomEffect = nil
            S.CreatedEffects.bloom = nil
        end
    end
    if S.BlurEffect then
        if S.OriginalEffects.blur then
            for prop, val in pairs(S.OriginalEffects.blur) do
                pcall(function() S.BlurEffect[prop] = val end)
            end
        elseif S.CreatedEffects.blur then
            pcall(function() S.BlurEffect:Destroy() end)
            S.BlurEffect = nil
            S.CreatedEffects.blur = nil
        end
    end
    if S.DepthEffect then
        if S.OriginalEffects.depth then
            for prop, val in pairs(S.OriginalEffects.depth) do
                pcall(function() S.DepthEffect[prop] = val end)
            end
        elseif S.CreatedEffects.depth then
            pcall(function() S.DepthEffect:Destroy() end)
            S.DepthEffect = nil
            S.CreatedEffects.depth = nil
        end
    end
    if S.AtmosphereEffect then
        if S.OriginalEffects.atmosphere then
            for prop, val in pairs(S.OriginalEffects.atmosphere) do
                pcall(function() S.AtmosphereEffect[prop] = val end)
            end
        elseif S.CreatedEffects.atmosphere then
            pcall(function() S.AtmosphereEffect:Destroy() end)
            S.AtmosphereEffect = nil
            S.CreatedEffects.atmosphere = nil
        end
    end
    if S.CloudEffect then
        if S.OriginalEffects.cloud then
            for prop, val in pairs(S.OriginalEffects.cloud) do
                pcall(function() S.CloudEffect[prop] = val end)
            end
        elseif S.CreatedEffects.cloud then
            pcall(function() S.CloudEffect:Destroy() end)
            S.CloudEffect = nil
            S.CreatedEffects.cloud = nil
        end
    end

    if S.OriginalLightingSaved and S.OriginalLighting then
        local ol = S.OriginalLighting
        lighting.Ambient = ol.Ambient or Color3.fromRGB(128, 128, 128)
        lighting.OutdoorAmbient = ol.OutdoorAmbient or Color3.fromRGB(128, 128, 128)
        lighting.Brightness = ol.Brightness or 1
        lighting.ClockTime = ol.ClockTime or 14
        lighting.ColorShift_Bottom = ol.ColorShift_Bottom or Color3.new(0, 0, 0)
        lighting.ColorShift_Top = ol.ColorShift_Top or Color3.new(0, 0, 0)
        lighting.EnvironmentDiffuseScale = ol.EnvironmentDiffuseScale or 0
        lighting.EnvironmentSpecularScale = ol.EnvironmentSpecularScale or 0
        lighting.GeographicLatitude = ol.GeographicLatitude or 0
        lighting.ExposureCompensation = ol.ExposureCompensation or 0
        lighting.GlobalShadows = ol.GlobalShadows ~= nil and ol.GlobalShadows or true
        lighting.FogStart = ol.FogStart or 0
        lighting.FogEnd = ol.FogEnd or 1000
        lighting.FogColor = ol.FogColor or Color3.fromRGB(128, 128, 128)
    end
end

function Hub:StartShaderLoop()
    local S = self.Shaders
    if S.Connection then return end
    local accum = 0
    S.Connection = self.Services.RunService.Heartbeat:Connect(function(dt)
        if not self.Config.Toggles.Shaders then return end
        local preset = self.Config.Values.ShaderPreset or "morning"
        local d = S.Presets[preset] or S.Presets[string.lower(tostring(preset))]
        if not d then return end
        accum = accum + dt
        if accum >= 1 then
            accum = 0
            self:ApplyShader(preset)
            return
        end
        local lighting = self.Services.Lighting
        if lighting.Ambient ~= d.Ambient
            or lighting.Brightness ~= d.Brightness
            or lighting.ClockTime ~= d.ClockTime
            or lighting.OutdoorAmbient ~= d.OutdoorAmbient
            or lighting.ExposureCompensation ~= d.ExposureCompensation
            or lighting.GlobalShadows ~= d.GlobalShadows
            or lighting.ColorShift_Top ~= d.ColorShift_Top
            or lighting.FogEnd ~= math.huge then
            self:ApplyShader(preset)
        end
    end)
    table.insert(self.State.Connections, S.Connection)
end

function Hub:BuildVisualsTab(container)
    local left, right = self:CreateDualColumnPage(container)

    local sEffects = self:CreateSection(left, "Effects")
    self:CreateToggle(sEffects, "No Explosion", self.Config.Toggles.NoExplosion, function(v)
        self.Config.Toggles.NoExplosion = v
        if v then self:SetupEffectSuppressors(); self:SweepExistingEffects() else self:RestoreEffects("NoExplosion") end
        self:QueueSave()
    end, "NoExplosion")
    self:CreateToggle(sEffects, "No Sword Hit FX", self.Config.Toggles.NoParryFX, function(v)
        self.Config.Toggles.NoParryFX = v
        if v then self:SetupEffectSuppressors(); self:SweepExistingEffects() else self:RestoreEffects("NoParryFX") end
        self:QueueSave()
    end, "NoParryFX")
    self:CreateToggle(sEffects, "FPS Boost", self.Config.Toggles.FPSBoost, function(v)
        self.Config.Toggles.FPSBoost = v
        self:ApplyFPSBoost(v)
        self:ShowNotification("FPS BOOST", v and "Low Graphics Enabled" or "Lighting Restored", v and Color3.fromRGB(95, 225, 145) or Color3.fromRGB(160, 165, 185), 1.8)
        self:QueueSave()
    end, "FPSBoost")
    self:CreateToggle(sEffects, "Ball Info (Speed / TTI)", self.Config.Toggles.BallInfo, function(v)
        self.Config.Toggles.BallInfo = v
        if not v then self.State.BallInfoDraw = nil end
        self:QueueSave()
    end, "BallInfo")
    self:CreateToggle(sEffects, "Status & Curve HUD", self.Config.Toggles.StatusHUD, function(v)
        self.Config.Toggles.StatusHUD = v
        self:UpdateTopLeftHUD()
        self:QueueSave()
    end, "StatusHUD", false)

    local sSelfChams = self:CreateSection(left, "Self Chams")
    self:CreateToggle(sSelfChams, "Enable Self Chams", self.Config.Toggles.SelfChams, function(v)
        self.Config.Toggles.SelfChams = v
        self:UpdateSelfChams()
        self:QueueSave()
    end, "SelfChams", false, nil, {
        key = "SelfChamsFillColor",
        title = "Self Chams Color",
        default = Color3.fromRGB(160, 60, 255),
        callback = function(col)
            self.Config.Values.SelfChamsFillColor = col
            self:UpdateSelfChams()
            self:QueueSave()
        end,
    })
    self:CreateDropdown(sSelfChams, "Chams Style", { "ForceField", "Flat", "Chromatic", "Rainbow" }, self.Config.Values.SelfChamsStyle or "ForceField", function(v)
        self.Config.Values.SelfChamsStyle = v
        self:UpdateSelfChams()
        self:QueueSave()
    end, "SelfChamsStyle")
    self:CreateToggle(sSelfChams, "Always On Top", self.Config.Toggles.SelfChamsAlwaysOnTop, function(v)
        self.Config.Toggles.SelfChamsAlwaysOnTop = v
        self:UpdateSelfChams()
        self:QueueSave()
    end, "SelfChamsAlwaysOnTop", false)

    local sSky = self:CreateSection(left, "Custom Sky")
    self:CreateToggle(sSky, "Enable Custom Sky", self.Config.Toggles.CustomSky, function(v)
        self.Config.Toggles.CustomSky = v
        if v then
            self:ApplySkybox(self.Config.Values.SkyboxPreset or "Purple")
        else
            self:RestoreSkybox()
        end
        self:QueueSave()
    end, "CustomSky", false)
    self:CreateDropdown(sSky, "Skybox Preset", self.Sky.Presets, self.Config.Values.SkyboxPreset or "Purple", function(v)
        self.Config.Values.SkyboxPreset = v
        if self.Config.Toggles.CustomSky then
            self:ApplySkybox(v)
        end
        self:QueueSave()
    end, "SkyboxPreset")

    local sAbEsp = self:CreateSection(right, "Ability ESP")
    self:CreateToggle(sAbEsp, "Ability ESP", self.Config.Toggles.AbilityESP, function(v)
        self.Config.Toggles.AbilityESP = v
        if not v then self:CleanupAbilityESP() end
        self:QueueSave()
    end, "AbilityESP")
    self:CreateToggle(sAbEsp, "Ability Icon", self.Config.Toggles.AbilityESPIcon, function(v)
        self.Config.Toggles.AbilityESPIcon = v; self:QueueSave()
    end, "AbilityESPIcon", false)
    self:CreateToggle(sAbEsp, "Ability Text", self.Config.Toggles.AbilityESPText, function(v)
        self.Config.Toggles.AbilityESPText = v; self:QueueSave()
    end, "AbilityESPText", false)
    self:CreateToggle(sAbEsp, "Ability Cooldown", self.Config.Toggles.AbilityESPCooldown, function(v)
        self.Config.Toggles.AbilityESPCooldown = v; self:QueueSave()
    end, "AbilityESPCooldown", false)
    self:CreateToggle(sAbEsp, "Ignore Dead", self.Config.Toggles.AbilityESPIgnoreDead, function(v)
        self.Config.Toggles.AbilityESPIgnoreDead = v; self:QueueSave()
    end, "AbilityESPIgnoreDead", false)
    self:CreateSlider(sAbEsp, "Ability ESP Scale", 50, 200, self.Config.Values.AbilityESPScale, "%", function(v)
        self.Config.Values.AbilityESPScale = v; self:QueueSave()
    end, "AbilityESPScale")

    local sShaders = self:CreateSection(right, "Shaders")
    self:CreateToggle(sShaders, "Enable Shaders", self.Config.Toggles.Shaders, function(v)
        self.Config.Toggles.Shaders = v
        if v then
            self:ApplyShader(self.Config.Values.ShaderPreset or "morning")
            self:StartShaderLoop()
        else
            self:DisableShader()
        end
        self:QueueSave()
    end, "Shaders", false)
    self:CreateDropdown(sShaders, "Shader Preset", self.Shaders.PresetList, self.Config.Values.ShaderPreset or "morning", function(v)
        self.Config.Values.ShaderPreset = v
        if self.Config.Toggles.Shaders then
            self:ApplyShader(v)
        end
        self:QueueSave()
    end, "ShaderPreset")
end


function Hub:BuildCombatTab(container)
    local left, right = self:CreateDualColumnPage(container)

    local sParry = self:CreateSection(left, "Auto Parry")
    self:CreateToggle(sParry, "Auto Parry", self.Config.Toggles.AutoParry, function(v)
        self.Config.Toggles.AutoParry = v; self:QueueSave()
    end, "AutoParry")
    self:CreateToggle(sParry, "Animation Fix", self.Config.Toggles.AnimationFix, function(v)
        self.Config.Toggles.AnimationFix = v
        if not v and self.State.AnimTracks then
            for _, item in ipairs(self.State.AnimTracks) do
                pcall(function() item.track:Stop(0.05); item.track:Destroy() end)
            end
            self.State.AnimTracks = nil
            self.State.AnimTracksSword = nil
            self.State.AnimTracksAnimator = nil
        end
        self:QueueSave()
    end, "AnimationFix")
    self:CreateDropdown(sParry, "Parry Method", { "Remote v1", "Remote v2", "Keypress" }, (self.Config.Values.ParryMethod == "Remote" and "Remote v1" or self.Config.Values.ParryMethod), function(v)
        self.Config.Values.ParryMethod = v
        if v == "Remote v2" and self.Parry and self.Parry.ResolveV2 and not self.Parry:ResolveV2(true) then
            self.Parry:WarnV2Unsupported("resolve failed")
        end
        self:QueueSave()
    end, "ParryMethod")
    self:CreateDropdown(sParry, "Curve", { "Camera", "Straight", "Backwards", "Up", "Down", "Left", "Right", "Random" }, (self.Config.Values.CurveMode == "Target" and "Camera" or self.Config.Values.CurveMode), function(v)
        self.Config.Values.CurveMode = v
        self:UpdateTopLeftHUD()
        self:ShowNotification("CURVE MODE", "Active: " .. tostring(v), self.Theme.Accent, 1.8)
        self:QueueSave()
    end, "CurveMode")
    self:CreateKeybind(sParry, "Cycle Curve Key", self.Config.CycleCurveKey, function(key)
        self.Config.CycleCurveKey = key
        self.State.IgnoreKeybindUntil = tick() + 0.25
        self:QueueSave()
    end, "CycleCurveKey")
    self:CreateToggle(sParry, "Auto Config", self.Config.Toggles.AutoTune, function(v)
        self.Config.Toggles.AutoTune = v
        self:ShowNotification("AUTO CONFIG", v and "Auto-tuning Parry Accuracy" or "Manual Accuracy", v and Color3.fromRGB(95, 225, 145) or Color3.fromRGB(150, 155, 175), 1.8)
        self:QueueSave()
    end, "AutoTune")
    self:CreateSlider(sParry, "Parry Accuracy", 1, 100, self.Config.Values.ParryAccuracy, "", function(v)
        self.Config.Values.ParryAccuracy = v; self:QueueSave()
    end, "ParryAccuracy")

    local sAbility = self:CreateSection(left, "Ability")
    self:CreateToggle(sAbility, "Auto Ability", self.Config.Toggles.AutoAbility, function(v)
        self.Config.Toggles.AutoAbility = v; self:QueueSave()
    end, "AutoAbility")
    self:CreateToggle(sAbility, "Cooldown Protection", self.Config.Toggles.CooldownProt, function(v)
        self.Config.Toggles.CooldownProt = v; self:QueueSave()
    end, "CooldownProt")
    self:CreateSlider(sAbility, "Auto Ability Min Speed", 0, 400, self.Config.Values.AutoAbilityMinSpeed, " spd", function(v)
        self.Config.Values.AutoAbilityMinSpeed = v; self:QueueSave()
    end, "AutoAbilityMinSpeed")

    local sLobby = self:CreateSection(left, "Lobby")
    self:CreateToggle(sLobby, "Lobby Parry", self.Config.Toggles.LobbyParry, function(v)
        self.Config.Toggles.LobbyParry = v; self:QueueSave()
    end, "LobbyParry")
    self:CreateToggle(sLobby, "Lobby Auto Spam", self.Config.Toggles.LobbySpam, function(v)
        self.Config.Toggles.LobbySpam = v; self:QueueSave()
    end, "LobbySpam")
    self:CreateSlider(sLobby, "Lobby Spam Min Speed", 50, 1000, self.Config.Values.LobbySpamSpeed, " spd", function(v)
        self.Config.Values.LobbySpamSpeed = v; self:QueueSave()
    end, "LobbySpamSpeed")

    local sSpam = self:CreateSection(right, "Spam")
    self:CreateToggle(sSpam, "Auto Spam", self.Config.Toggles.AutoSpam, function(v)
        self.Config.Toggles.AutoSpam = v; self:QueueSave()
    end, "AutoSpam")
    self:CreateToggle(sSpam, "No Curve With Spam", self.Config.Toggles.NoCurveWithSpam, function(v)
        self.Config.Toggles.NoCurveWithSpam = v; self:QueueSave()
    end, "NoCurveWithSpam")
    self:CreateToggle(sSpam, "Manual Spam", self.Config.Toggles.ManualSpam, function(v)
        self.Config.Toggles.ManualSpam = v
    end, "ManualSpam", false)
    self:CreateKeybind(sSpam, "Manual Spam Key", self.Config.ManualSpamKey, function(key)
        self.Config.ManualSpamKey = key
        self.State.IgnoreKeybindUntil = tick() + 0.25
        self:QueueSave()
    end, "ManualSpamKey")
    self:CreateDropdown(sSpam, "Manual Spam Mode", { "Toggle", "Hold" }, self.Config.Values.ManualSpamMode or "Toggle", function(v)
        self.Config.Values.ManualSpamMode = (v == "Hold") and "Hold" or "Toggle"
        if self.Config.Values.ManualSpamMode == "Hold" and self.Config.Toggles.ManualSpam then
            self:SetManualSpam(false)
        end
        self:QueueSave()
    end, "ManualSpamMode")

    local sDetect = self:CreateSection(right, "Detection")
    self:CreateToggle(sDetect, "Infinity Detection", self.Config.Toggles.InfinityDetect, function(v)
        self.Config.Toggles.InfinityDetect = v; self:QueueSave()
    end, "InfinityDetect", false)
    self:CreateToggle(sDetect, "Infinity Counter", self.Config.Toggles.InfCounter, function(v)
        self.Config.Toggles.InfCounter = v
        if not v then self.State.PostInfUntil = 0 end
        self:QueueSave()
    end, "InfCounter", false)
    self:CreateToggle(sDetect, "Slashes of Fury Detection", self.Config.Toggles.SofDetect, function(v)
        self.Config.Toggles.SofDetect = v
        if not v and not self.Config.Toggles.SofCounter then self.State.SofRunning = false end
        self:QueueSave()
    end, "SofDetect", false)
    local initSofMode = self.Config.Values.SofCounterMode
    if initSofMode ~= "Accurate" then
        initSofMode = "Fast"
        self.Config.Values.SofCounterMode = "Fast"
    end
    self:CreateDropdown(sDetect, "SoF Detection Mode", { "Fast", "Accurate" }, initSofMode, function(v)
        self.Config.Values.SofCounterMode = (v == "Accurate") and "Accurate" or "Fast"
        self:QueueSave()
    end, "SofCounterMode", {
        Fast = "Fast: instant hits every Heartbeat up to 34, then stops briefly and lands one clean final parry so cooldown stays normal.",
        Accurate = "Accurate: 0.25s startup wait + paced hits (~0.15s interval). Much slower, cleaner parries with minimal whiff risk.",
    })
    self:CreateToggle(sDetect, "Slashes of Fury Counter", self.Config.Toggles.SofCounter, function(v)
        self.Config.Toggles.SofCounter = v
        if not v then
            self.State.EnemySofUntil = 0
            if not self.Config.Toggles.SofDetect then self.State.SofRunning = false end
        end
        self:QueueSave()
    end, "SofCounter", false)
    self:CreateToggle(sDetect, "Singularity Counter", self.Config.Toggles.SingularityCounter, function(v)
        self.Config.Toggles.SingularityCounter = v
        if not v then self.State.SingularityUntil = 0 end
        self:QueueSave()
    end, "SingularityCounter", false)
    self:CreateToggle(sDetect, "Phantom Counter", self.Config.Toggles.PhantomCounter, function(v)
        self.Config.Toggles.PhantomCounter = v
        if not v then self.State.PhantomUntil = 0 end
        self:QueueSave()
    end, "PhantomCounter", false)
    self:CreateToggle(sDetect, "Aerodynamic Tornado Counter", self.Config.Toggles.AeroCounter, function(v)
        self.Config.Toggles.AeroCounter = v
        if not v then
            self.State.AeroUntil = 0
            self.State.AeroTornadoInst = nil
        end
        self:QueueSave()
    end, "AeroCounter", false)
    self:CreateToggle(sDetect, "Tsunami Detection", self.Config.Toggles.TsunamiDetect, function(v)
        self.Config.Toggles.TsunamiDetect = v
        if not v then self.State.MyTsunamiUntil = 0 end
        self:QueueSave()
    end, "TsunamiDetect", false)
    self:CreateToggle(sDetect, "Dribble Detection", self.Config.Toggles.DribbleDetect, function(v)
        self.Config.Toggles.DribbleDetect = v
        if not v then
            self.State.MyDribbleUntil = 0
            self.State.MyDribbleBlockUntil = 0
        end
        self:QueueSave()
    end, "DribbleDetect", false)
    self:CreateToggle(sDetect, "Dribble Counter", self.Config.Toggles.DribbleCounter, function(v)
        self.Config.Toggles.DribbleCounter = v
        if not v then self.State.DribbleUntil = 0 end
        self:QueueSave()
    end, "DribbleCounter", false)
    self:CreateToggle(sDetect, "Titan Blade Detection", self.Config.Toggles.TitanDetect, function(v)
        self.Config.Toggles.TitanDetect = v; self:QueueSave()
    end, "TitanDetect", false)
end

-- ================= MISC AUTOMATION & STAFF DETECTOR =================
function Hub:GetReplion(name)
    local S = self.State
    if not S.ReplionMod then
        local pkgs = self.Services.ReplicatedStorage:FindFirstChild("Packages")
        local rep = pkgs and pkgs:FindFirstChild("Replion")
        if rep then
            local ok, mod = pcall(require, rep)
            if ok then S.ReplionMod = mod end
        end
    end
    return S.ReplionMod and S.ReplionMod.Client and S.ReplionMod.Client:GetReplion(name) or nil
end

function Hub:GetReplionData()
    return self:GetReplion("Data")
end

function Hub:GetUtilsNetwork()
    local S = self.State
    if not S.UtilsNetwork then
        local com = self.Services.ReplicatedStorage:FindFirstChild("Common")
        local utilsMod = com and com:FindFirstChild("Utils")
        if utilsMod then
            local ok, mod = pcall(require, utilsMod)
            if ok and type(mod) == "table" and mod.Network then
                S.UtilsNetwork = mod.Network
            end
        end
    end
    return S.UtilsNetwork
end

function Hub:ServerHop()
    if self.State.IsHopping then return end
    self.State.IsHopping = true
    task.spawn(function()
        local url = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100", game.PlaceId)
        local body = nil
        local req = rawget(_G, "request") or rawget(_G, "http_request") or (getgenv and (getgenv().request or getgenv().http_request))
        if type(req) == "function" then
            local ok, res = pcall(req, { Url = url, Method = "GET" })
            if ok and type(res) == "table" and res.Success then body = res.Body end
        end
        if not body then
            local ok, res = pcall(function() return game:HttpGet(url) end)
            if ok and type(res) == "string" then body = res end
        end
        local data = nil
        if body then
            pcall(function() data = self.Services.HttpService:JSONDecode(body) end)
        end
        if type(data) == "table" and type(data.data) == "table" then
            local lp = self.Services.Players.LocalPlayer
            for _, srv in ipairs(data.data) do
                if type(srv) == "table" and srv.playing and srv.maxPlayers and srv.playing < srv.maxPlayers and srv.id ~= game.JobId then
                    local ok = pcall(function()
                        self.Services.TeleportService:TeleportToPlaceInstance(game.PlaceId, srv.id, lp)
                    end)
                    if ok then return end
                end
            end
        end
        self.State.IsHopping = false
        self:ShowNotification("SERVER HOP", "No available server found", Color3.fromRGB(235, 90, 110), 3)
    end)
end

function Hub:CheckStaffPlayer(plr)
    if not self.Config.Toggles.StaffDetector then return end
    local lp = self.Services.Players.LocalPlayer
    if not plr or plr == lp then return end
    local S = self.State
    S.StaffChecked = S.StaffChecked or setmetatable({}, { __mode = "k" })
    if S.StaffChecked[plr] then return end
    S.StaffChecked[plr] = true

    local ok, role = pcall(function() return plr:GetRoleInGroup(12836673) end)
    if not ok or type(role) ~= "string" then return end
    local low = role:lower()
    if low == "" or low == "guest" or low == "member" then return end

    local action = self.Config.Values.StaffAction or "Notification"
    local msg = string.format("%s (%s)", plr.DisplayName, role)
    self:ShowNotification("STAFF DETECTED", msg, Color3.fromRGB(255, 75, 90), 10)

    if action == "Server Hop" then
        self:ServerHop()
    elseif action == "Leave" then
        pcall(function()
            if lp then lp:Kick("Staff detected: " .. msg) end
        end)
    end
end

function Hub:ApplyStaffDetector(enabled)
    local S = self.State
    if S.StaffConn then
        pcall(function() S.StaffConn:Disconnect() end)
        S.StaffConn = nil
    end
    if S.StaffChecked then table.clear(S.StaffChecked) end
    if not enabled then return end

    local Players = self.Services.Players
    S.StaffConn = Players.PlayerAdded:Connect(function(plr)
        task.spawn(function() self:CheckStaffPlayer(plr) end)
    end)
    task.spawn(function()
        for _, plr in ipairs(Players:GetPlayers()) do
            if not self.Config.Toggles.StaffDetector then break end
            self:CheckStaffPlayer(plr)
            task.wait()
        end
    end)
end

function Hub:FireGuiButton(btn)
    if not (btn and btn:IsA("GuiButton") and getconnections) then return false end
    local okConns, conns = pcall(getconnections, btn.Activated)
    if not okConns or type(conns) ~= "table" then return false end
    local gId = getthreadidentity or (syn and syn.get_thread_identity)
    local sId = setthreadidentity or (syn and syn.set_thread_identity)
    local fired = false
    for _, c in ipairs(conns) do
        local fn = c.Function
        if type(fn) == "function" and not (isexecutorclosure and isexecutorclosure(fn)) then
            local fnEnv = getfenv and getfenv(fn)
            local origEnv0 = getfenv and getfenv(0)
            local prevId = nil
            if gId then
                local okId, id = pcall(gId)
                if okId then prevId = id end
            end
            if sId then pcall(sId, 2) end
            if setfenv and fnEnv then pcall(setfenv, 0, fnEnv) end
            local co = coroutine.create(fn)
            if setfenv and origEnv0 then pcall(setfenv, 0, origEnv0) end
            if sId and type(prevId) == "number" then pcall(sId, prevId) end
            local okRes = coroutine.resume(co)
            if okRes then fired = true end
        end
    end
    return fired
end

function Hub:TryClaimDaily()
    if not self.Config.Toggles.AutoClaimDaily then return end
    local S = self.State
    local now = os.clock()
    if (now - (S.LastDailyClaimAt or 0)) < 10 then return end

    local data = self:GetReplionData()
    if not data then return end
    local loginType = data:Get("CurrentDailyLoginType")
    local serverNow = self.Services.Workspace:GetServerTimeNow()

    local lp = self.Services.Players.LocalPlayer
    local pg = lp and lp:FindFirstChild("PlayerGui")
    if not pg then return end

    if loginType == "D30" then
        local nextClaim = tonumber(data:Get("DailyLoginData.D30.NextClaim")) or math.huge
        if serverNow < (nextClaim + 1) then return end
        local d30 = pg:FindFirstChild("DailyLogin_D30_Rewards")
        local page = d30 and d30:FindFirstChild("Page")
        local rewards = page and page:FindFirstChild("Rewards")
        if rewards then
            for _, obj in ipairs(rewards:GetDescendants()) do
                if obj:IsA("GuiButton") and obj.Active then
                    local avail = obj:FindFirstChild("Available")
                    local claimed = obj:FindFirstChild("Claimed")
                    if avail and avail.Visible and claimed and (not claimed.Visible) then
                        S.LastDailyClaimAt = now
                        self:FireGuiButton(obj)
                        return
                    end
                end
            end
        end
    elseif loginType == "Longterm" then
        local nextClaim = tonumber(data:Get("DailyLoginData.Longterm.NextClaim")) or math.huge
        if serverNow <= (nextClaim + 1) then return end
        local lt = pg:FindFirstChild("DailyLogin_Longterm_Rewards")
        local ltFrame = lt and lt:FindFirstChild("Frame")
        local ltClaim = ltFrame and ltFrame:FindFirstChild("Claim")
        if ltClaim and ltClaim:IsA("GuiButton") and ltClaim.Visible then
            S.LastDailyClaimAt = now
            self:FireGuiButton(ltClaim)
            return
        end
    elseif loginType == "DailyLogin" then
        if data:Get("DailyLoginData.DailyLogin.CashedOut") ~= false then return end
        local dl = pg:FindFirstChild("DailyLogin_DailyLogin_Rewards")
        local dlPage = dl and dl:FindFirstChild("Page")
        local cashOut = dlPage and dlPage:FindFirstChild("CashOut")
        if cashOut and cashOut:IsA("GuiButton") and cashOut.Visible then
            S.LastDailyClaimAt = now
            self:FireGuiButton(cashOut)
        end
    end
end

function Hub:TryClaimPlaytime()
    if not self.Config.Toggles.AutoClaimPlaytime then return end
    local S = self.State
    local now = os.clock()
    if (now - (S.LastPlaytimeClaimAt or 0)) < 4 then return end

    local lp = self.Services.Players.LocalPlayer
    local pg = lp and lp:FindFirstChild("PlayerGui")
    local pt = pg and pg:FindFirstChild("PlaytimeRewards")
    local list = pt and pt:FindFirstChild("RewardsList", true)
    if not list then return end

    local data = self:GetReplionData()
    local claimed = data and data:Get("PlaytimeRewardsData.ClaimedRewards")

    for _, card in ipairs(list:GetChildren()) do
        if not self.Config.Toggles.AutoClaimPlaytime then break end
        if tonumber(card.Name) then
            local cb = card:FindFirstChild("ClaimButton")
            local lbl = card:FindFirstChild("Label")
            local already = type(claimed) == "table" and (claimed[card.Name] ~= nil or claimed[tonumber(card.Name)] ~= nil)
            if (not already) and cb and cb:IsA("GuiButton") and cb.Visible and lbl and lbl.Text == "Claim" then
                S.LastPlaytimeClaimAt = now
                self:FireGuiButton(cb)
                task.wait(0.45)
            end
        end
    end
end

function Hub:TryClaimPass()
    if not self.Config.Toggles.AutoClaimPass then return end
    local S = self.State
    local now = os.clock()
    if (now - (S.LastPassClaimAt or 0)) < 10 then return end

    local lp = self.Services.Players.LocalPlayer
    local pg = lp and lp:FindFirstChild("PlayerGui")
    local bp = pg and pg:FindFirstChild("Battlepass")
    local main = bp and bp:FindFirstChild("Main")
    local bg = main and main:FindFirstChild("Background")
    local left = bg and bg:FindFirstChild("Left")
    local claimAllBtn = left and left:FindFirstChild("ClaimAll")
    if claimAllBtn and claimAllBtn:IsA("GuiButton") and claimAllBtn.Visible and claimAllBtn.Active then
        S.LastPassClaimAt = now
        self:FireGuiButton(claimAllBtn)
    end
end

function Hub:TryClaimQuests()
    if not self.Config.Toggles.AutoClaimQuest then return end
    local S = self.State
    local now = os.clock()
    if (now - (S.LastQuestClaimAt or 0)) < 4 then return end

    local lp = self.Services.Players.LocalPlayer
    local pg = lp and lp:FindFirstChild("PlayerGui")
    local ndq = pg and pg:FindFirstChild("NewDailyQuests")
    local holder = ndq and ndq:FindFirstChild("Holder")
    local questsFrame = holder and holder:FindFirstChild("Quests")
    if not questsFrame then return end

    local data = self:GetReplionData()
    local awarded = (data and data:Get("QuestsAwarded")) or {}
    local chestClaimed = data and data:Get("DailyQuestChestClaimed") == true
    local currentQuests = (data and data:Get("CurrentQuests")) or {}

    local function isQuestClaimed(qName)
        if type(awarded) ~= "table" then return false end
        if awarded[qName] ~= nil then return awarded[qName] ~= false end
        return table.find(awarded, qName) ~= nil
    end

    for _, card in ipairs(questsFrame:GetChildren()) do
        if not self.Config.Toggles.AutoClaimQuest then break end
        if card:IsA("GuiObject") then
            local overlay = card:FindFirstChild("CompletedOverlay")
            if not (overlay and overlay.Visible) then
                local btn = card:FindFirstChild("Intermediate")
                local btnText = btn and btn:FindFirstChild("ButtonText")
                if btn and btn:IsA("GuiButton") and btn.Visible and btn.Active and btnText and btnText.Text == "Claim" then
                    if card.Name == "Daily" then
                        if not chestClaimed then
                            local allDone = (#currentQuests > 0)
                            for _, qId in ipairs(currentQuests) do
                                if not isQuestClaimed(qId) then
                                    allDone = false
                                    break
                                end
                            end
                            if allDone then
                                S.LastQuestClaimAt = now
                                self:FireGuiButton(btn)
                                task.wait(0.45)
                            end
                        end
                    elseif not isQuestClaimed(card.Name) then
                        local pv = card:FindFirstChild("ProgressValue", true)
                        local txt = pv and pv:IsA("TextLabel") and tostring(pv.Text or "") or ""
                        local cur, goal = txt:match("(%d+)%s*/%s*(%d+)")
                        if cur and goal and tonumber(cur) >= tonumber(goal) then
                            S.LastQuestClaimAt = now
                            self:FireGuiButton(btn)
                            task.wait(0.45)
                        end
                    end
                end
            end
        end
    end
end

function Hub:TryClaimFriendRewards()
    if not self.Config.Toggles.AutoClaimFriendRewards then return end
    local S = self.State
    local now = os.clock()
    if (now - (S.LastFriendRewardClaimAt or 0)) < 4 then return end

    local lp = self.Services.Players.LocalPlayer
    local pg = lp and lp:FindFirstChild("PlayerGui")
    local fl = pg and pg:FindFirstChild("FriendsList")
    local frame = fl and fl:FindFirstChild("Frame")
    local progress = frame and frame:FindFirstChild("RewardProgress")
    local slots = progress and progress:FindFirstChild("RewardSlots")
    if not slots then return end

    local locked = progress:FindFirstChild("Locked")
    if locked and locked.Visible then return end

    local invData = self:GetReplion("InviteFriends")
    if invData then
        local nextCd = tonumber(invData:Get("NextRewardCooldown")) or 0
        if nextCd > self.Services.Workspace:GetServerTimeNow() then return end
    end
    local collected = invData and invData:Get("RewardsCollected")

    for i = 1, 3 do
        if not self.Config.Toggles.AutoClaimFriendRewards then break end
        local already = type(collected) == "table" and (table.find(collected, i) ~= nil or collected[i] == true or collected[tostring(i)] == true)
        if not already then
            local btn = slots:FindFirstChild("Reward" .. i)
            if btn and btn:IsA("GuiButton") and btn.Visible and btn.Active then
                local clickLbl = btn:FindFirstChild("ClickToCollect")
                local colImg = btn:FindFirstChild("Collected")
                if clickLbl and clickLbl.Visible and (not (colImg and colImg.Visible)) then
                    S.LastFriendRewardClaimAt = now
                    self:FireGuiButton(btn)
                    task.wait(0.45)
                end
            end
        end
    end
end

function Hub:TryAutoSpin()
    if not self.Config.Toggles.AutoSpin then return end
    local S = self.State
    local now = os.clock()
    if (now - (S.LastSpinAt or 0)) < 2.5 then return end

    local lp = self.Services.Players.LocalPlayer
    local pg = lp and lp:FindFirstChild("PlayerGui")
    local wh = pg and pg:FindFirstChild("Wheel")
    local def = wh and wh:FindFirstChild("Default")
    if def and not def:GetAttribute("Spinning") then
        local wm = def:FindFirstChild("WheelMenu")
        local bWrap = wm and wm:FindFirstChild("Button")
        local spinBtn = bWrap and bWrap:FindFirstChild("SpinButton")
        local lbl = spinBtn and spinBtn:FindFirstChild("TextLabel")
        local rolls = lbl and tonumber(tostring(lbl.Text):match("%((%d+)%)")) or 0
        if spinBtn and spinBtn.Visible and rolls > 0 then
            S.LastSpinAt = now
            self:FireGuiButton(spinBtn)
            return
        end
    end
end

function Hub:FindCrateInstance(crateName)
    for _, inst in ipairs(self.Services.CollectionService:GetTagged("CrateBinder")) do
        if inst.Name == crateName then return inst, nil, nil end
    end
    local sp = self.Services.Workspace:FindFirstChild("Spawn")
    local cr = sp and sp:FindFirstChild("Crates")
    if cr then
        local found = cr:FindFirstChild(crateName)
        if found then return found, nil, nil end
    end
    local removed = self.State.SavedFPSRemoved
    if type(removed) == "table" then
        for obj, origParent in pairs(removed) do
            if obj and obj.Name == "Crates" then
                local found = obj:FindFirstChild(crateName)
                if found then return found, obj, origParent end
            end
        end
    end
    return nil, nil, nil
end

function Hub:TryOpenCrates()
    local T = self.Config.Toggles
    if not (T.AutoOpenSwordCrate or T.AutoOpenPremSwordCrate or T.AutoOpenExpCrate or T.AutoOpenPremExpCrate) then
        return
    end
    local S = self.State
    local now = os.clock()
    if now < (S.NextCrateAt or 0) then return end

    local data = self:GetReplionData()
    local net = self:GetUtilsNetwork()
    if not (data and net) then return end

    local credits = tonumber(data:Get("Credits")) or 0
    local keys = data:Get("CrateKeys")
    local gps = data:Get("GamePasses")
    local fastUnbox = (type(gps) == "table" and (gps.FastUnbox == true or table.find(gps, "FastUnbox") ~= nil))
    local waitTime = fastUnbox and 2.1 or 6.5

    local queue = {
        { enabled = T.AutoOpenSwordCrate,     name = "NormalSwordCrate",      key = "Sword",            premium = false },
        { enabled = T.AutoOpenPremSwordCrate, name = "PremiumSwordCrate",     key = "PremiumSword",     premium = true  },
        { enabled = T.AutoOpenExpCrate,       name = "NormalExplosionCrate",  key = "Explosion",        premium = false },
        { enabled = T.AutoOpenPremExpCrate,   name = "PremiumExplosionCrate", key = "PremiumExplosion", premium = true  },
    }

    for _, item in ipairs(queue) do
        if item.enabled then
            local crateInst, removedContainer, origParent = self:FindCrateInstance(item.name)
            if crateInst then
                local kCount = (type(keys) == "table" and tonumber(keys[item.key])) or 0
                local price = tonumber(crateInst:GetAttribute("Price")) or 80
                local canOpen = (item.premium and kCount > 0) or ((not item.premium) and (kCount > 0 or credits >= price))
                if canOpen then
                    S.NextCrateAt = now + waitTime
                    local didTempParent = false
                    if removedContainer and (not crateInst:IsDescendantOf(game)) and origParent and origParent.Parent then
                        local okP = pcall(function() removedContainer.Parent = origParent end)
                        didTempParent = okP
                    end
                    local gId = getthreadidentity or (syn and syn.get_thread_identity)
                    local sId = setthreadidentity or (syn and syn.set_thread_identity)
                    local prevId = nil
                    if gId then local okId, id = pcall(gId); if okId then prevId = id end end
                    if sId then pcall(sId, 2) end
                    pcall(function() net:Invoke("PromptPurchaseCrate", crateInst) end)
                    if sId and type(prevId) == "number" then pcall(sId, prevId) end
                    if didTempParent and self.Config.Toggles.FPSBoost and removedContainer and removedContainer.Parent == origParent then
                        pcall(function() removedContainer.Parent = nil end)
                    end
                    return
                end
            end
        end
    end
end

function Hub:StartMiscLoop()
    local S = self.State
    if S.MiscLoopToken then return end
    local tok = os.clock()
    S.MiscLoopToken = tok
    task.spawn(function()
        task.wait(2.5)
        while S.MiscLoopToken == tok do
            local T = self.Config.Toggles
            if T.AutoClaimDaily then pcall(function() self:TryClaimDaily() end) end
            if T.AutoClaimPlaytime then pcall(function() self:TryClaimPlaytime() end) end
            if T.AutoClaimPass then pcall(function() self:TryClaimPass() end) end
            if T.AutoClaimQuest then pcall(function() self:TryClaimQuests() end) end
            if T.AutoClaimFriendRewards then pcall(function() self:TryClaimFriendRewards() end) end
            if T.AutoSpin then pcall(function() self:TryAutoSpin() end) end
            if T.AutoOpenSwordCrate or T.AutoOpenPremSwordCrate or T.AutoOpenExpCrate or T.AutoOpenPremExpCrate then
                pcall(function() self:TryOpenCrates() end)
            end
            task.wait(1.2)
        end
    end)
end

function Hub:BuildMiscTab(container)
    local left, right = self:CreateDualColumnPage(container)

    local sStaff = self:CreateSection(left, "Staff & Server")
    self:CreateToggle(sStaff, "Staff / Admin Detector", self.Config.Toggles.StaffDetector, function(v)
        self.Config.Toggles.StaffDetector = v
        self:ApplyStaffDetector(v)
        self:QueueSave()
    end, "StaffDetector", false)
    self:CreateDropdown(sStaff, "On Staff Join", { "Notification", "Server Hop", "Leave" }, self.Config.Values.StaffAction or "Notification", function(v)
        self.Config.Values.StaffAction = v
        self:QueueSave()
    end, "StaffAction", {
        Notification = "Notification: shows an alert when a Blade Ball group staff/mod joins.",
        ["Server Hop"] = "Server Hop: alerts and teleports to another public server.",
        Leave = "Leave: immediately disconnects you if a staff member is detected.",
    })
    self:CreateButton(sStaff, "Server Hop", function()
        self:ShowNotification("SERVER HOP", "Searching for another server...", self.Theme.Accent, 2.5)
        self:ServerHop()
    end)

    local sRewards = self:CreateSection(left, "Auto Rewards & Spin")
    self:CreateToggle(sRewards, "Auto Claim Daily Reward", self.Config.Toggles.AutoClaimDaily, function(v)
        self.Config.Toggles.AutoClaimDaily = v; self:QueueSave()
    end, "AutoClaimDaily", false)
    self:CreateToggle(sRewards, "Auto Claim Playtime", self.Config.Toggles.AutoClaimPlaytime, function(v)
        self.Config.Toggles.AutoClaimPlaytime = v; self:QueueSave()
    end, "AutoClaimPlaytime", false)
    self:CreateToggle(sRewards, "Auto Claim Pass (Claim All)", self.Config.Toggles.AutoClaimPass, function(v)
        self.Config.Toggles.AutoClaimPass = v; self:QueueSave()
    end, "AutoClaimPass", false)
    self:CreateToggle(sRewards, "Auto Claim Quest", self.Config.Toggles.AutoClaimQuest, function(v)
        self.Config.Toggles.AutoClaimQuest = v; self:QueueSave()
    end, "AutoClaimQuest", false)
    self:CreateToggle(sRewards, "Auto Grab Friend Rewards", self.Config.Toggles.AutoClaimFriendRewards, function(v)
        self.Config.Toggles.AutoClaimFriendRewards = v; self:QueueSave()
    end, "AutoClaimFriendRewards", false)
    self:CreateToggle(sRewards, "Auto Spin Wheel", self.Config.Toggles.AutoSpin, function(v)
        self.Config.Toggles.AutoSpin = v; self:QueueSave()
    end, "AutoSpin", false)

    local sCrates = self:CreateSection(right, "Auto Open Crates")
    self:CreateToggle(sCrates, "Auto Open Sword Crate", self.Config.Toggles.AutoOpenSwordCrate, function(v)
        self.Config.Toggles.AutoOpenSwordCrate = v; self:QueueSave()
    end, "AutoOpenSwordCrate", false)
    self:CreateToggle(sCrates, "Auto Open Premium Sword Crate", self.Config.Toggles.AutoOpenPremSwordCrate, function(v)
        self.Config.Toggles.AutoOpenPremSwordCrate = v; self:QueueSave()
    end, "AutoOpenPremSwordCrate", false)
    self:CreateToggle(sCrates, "Auto Open Explosion Crate", self.Config.Toggles.AutoOpenExpCrate, function(v)
        self.Config.Toggles.AutoOpenExpCrate = v; self:QueueSave()
    end, "AutoOpenExpCrate", false)
    self:CreateToggle(sCrates, "Auto Open Premium Explosion Crate", self.Config.Toggles.AutoOpenPremExpCrate, function(v)
        self.Config.Toggles.AutoOpenPremExpCrate = v; self:QueueSave()
    end, "AutoOpenPremExpCrate", false)
end

-- ================= MEASURED GAME DATA =================
-- Measured on PlaceId 13772394625 (session 2026-12-21, Potassium PID 2720):
--   Parry remote: ReplicatedStorage.Packages._Index["sleitnick_net@0.1.0"].net["RE/3f35b65b...028b6"], 9 args:
--     1 per-call 64-hex signature (changes every call), 2 call counter, 3 time*100, 4 plaintext state string,
--     5 number 0.5, 6 Camera CFrame, 7 {playerName = screen Vector3}, 8 {mouseX, mouseY}, 9 boolean.
--   Arg 1 is a signature computed inside SwordsController.PRY (Luraph). It cannot be rebuilt from outside,
--   so the hub never fires that remote itself: it runs the game's own Block handler, which signs and sends.
--   Handler chain: PlayerGui.Hotbar.Block.Activated -> handler (0 args) -> upvalue fn (4 args) -> core (4 args,
--   upvalues include Camera and a function from SwordsController.PRY).
--   Hooking FireServer got the client BAC-kicked twice in ~20-30 s, so this file installs no hooks at all.
local GAME_DATA = {
    PlaceId = 13772394625,
    PryModuleTag = "PRY",                -- substring of debug.info(fn, "s") for SwordsController.PRY closures
    ControllerTag = "SwordsController",
    BlockKeyVK = 0x46,                   -- F, game's block bind (carried from previous build, not re-measured)
}

-- ================= BLADE BALL ENGINE =================
local Engine = {}

function Engine.isFinite(n)
    return type(n) == "number" and n == n and n > -1e9 and n < 1e9
end

function Engine.isFiniteVec(v)
    return typeof(v) == "Vector3" and Engine.isFinite(v.X) and Engine.isFinite(v.Y) and Engine.isFinite(v.Z)
end

local function srcOf(fn)
    local ok, s = pcall(debug.info, fn, "s")
    return ok and tostring(s) or ""
end

local function argCount(fn)
    local ok, n = pcall(debug.info, fn, "a")
    return ok and tonumber(n) or -1
end

-- Pure timing math. speed in studs/s, ping and frameTime in seconds, accuracy 1..100.
-- Returns parry window (seconds), emergency distance, clash range, minimum spam speed, curve threshold.
function Engine.ParryParams(speed, ping, frameTime, accuracy, keypress)
    local acc = math.clamp(tonumber(accuracy) or 50, 1, 100)
    local accScale = 0.65 + (acc - 1) / 99 * 0.80
    local window = (0.145
        + ping * 1.02
        + frameTime * 1.6
        + math.clamp((speed - 80) / 2400, 0, 0.095)) * accScale
    if keypress then
        window = window + frameTime * 1.5 + 0.018
    end
    local emergency = (11.0
        + speed * (ping * 0.58 + frameTime * 1.8)
        + math.clamp(speed * 0.032, 0, 38)) * (0.82 + 0.36 * acc / 100)
    if keypress then
        emergency = emergency + speed * (frameTime * 1.5 + 0.015)
    end
    local clashRange = math.clamp(24 + speed * 0.045 + ping * 35, 22, 52)
    local minSpamSpeed = math.clamp(75 - ping * 80, 45, 95)
    local curveThresh = speed > 180 and 0.15 or 0.25
    return window, emergency, clashRange, minSpamSpeed, curveThresh
end

-- Pure: time until the ball reaches the player along the approach direction,
-- accounting for radial acceleration (dv/dt), fleeing speed, input reversal intent, and angular curve turn rate.
function Engine.TimeToImpact(ballPos, ballVel, rootPos, rootVel, ballAccel, turnRate, moveVec)
    local toPlayer = rootPos - ballPos
    local distance = toPlayer.Magnitude
    if distance < 0.001 then return 0, 0, 1, 0, 0 end
    local dir = toPlayer / distance
    local speed = ballVel.Magnitude
    local align = speed > 0.5 and (ballVel / speed):Dot(dir) or 1
    local rv = rootVel or Vector3.zero
    local awaySpeed = rv:Dot(dir)
    local moveTowards = (moveVec and Engine.isFiniteVec(moveVec)) and math.max(0, -moveVec:Dot(dir)) or 0
    local closing
    if moveTowards > 4 then
        closing = math.max((ballVel - rv):Dot(dir), ballVel:Dot(dir) + moveTowards * 0.90)
    elseif awaySpeed > 2 and align >= 0.22 then
        closing = ballVel:Dot(dir) - awaySpeed * 0.55
    else
        closing = (ballVel - rv):Dot(dir)
    end

    if ballAccel and Engine.isFiniteVec(ballAccel) then
        local radialAccel = math.clamp(ballAccel:Dot(dir), -200, 250)
        local estT = closing > 1 and math.clamp(distance / closing, 0, 0.22) or 0.08
        closing = closing + 0.5 * radialAccel * estT
    end

    local minClosing
    if moveTowards > 4 then
        minClosing = (align < 0.55) and (speed * math.clamp(align * 0.85, 0.24, 0.50)) or (speed * 0.80 + moveTowards * 0.60)
    elseif awaySpeed > 2 and align >= 0.22 then
        minClosing = speed * math.clamp(align * 0.85, 0.25, 0.62)
    else
        minClosing = (align < 0.65) and (speed * math.clamp(align * 0.90, 0.22, 0.58)) or (speed * 0.72)
    end
    if turnRate and turnRate > 1.8 and align < 0.88 then
        minClosing = minClosing * 0.75
    end
    closing = math.max(closing, minClosing, 1)
    local arcFactor = 1 + math.clamp(1 - math.max(align, 0), 0, 1) * 0.65
    return (distance * arcFactor) / closing, distance, align, awaySpeed, moveTowards
end

Hub.Engine = Engine

-- ---------- Native parry path ----------
Hub.Parry = {
    Handler = nil,     -- Hotbar.Block.Activated handler (0 args); calling it == pressing Block
    Core = nil,        -- core closure (Camera + PRY upvalues), kept for diagnostics/debounce reset
    Button = nil,
    LastResolve = 0,
    LastMode = "Unresolved",
}

local function isController(fn)
    return srcOf(fn):find(GAME_DATA.ControllerTag, 1, true) ~= nil
end

local function isCore(fn)
    local ok, ups = pcall(debug.getupvalues, fn)
    if not ok or type(ups) ~= "table" then return false end
    local hasCam, hasPry = false, false
    for _, u in pairs(ups) do
        if typeof(u) == "Instance" and u:IsA("Camera") then
            hasCam = true
        elseif type(u) == "function" and srcOf(u):find(GAME_DATA.PryModuleTag, 1, true) then
            hasPry = true
        end
    end
    return hasCam and hasPry
end

-- Breadth-first through SwordsController closures (depth <= 4) looking for the core. Returns the core or nil.
local function findCoreFrom(root)
    local visited, queue, head = { [root] = true }, { { fn = root, depth = 0 } }, 1
    while head <= #queue do
        local node = queue[head]
        head = head + 1
        if isCore(node.fn) then return node.fn end
        if node.depth < 4 then
            local ok, ups = pcall(debug.getupvalues, node.fn)
            if ok and type(ups) == "table" then
                for _, u in pairs(ups) do
                    if type(u) == "function" and not visited[u] and isController(u) then
                        visited[u] = true
                        table.insert(queue, { fn = u, depth = node.depth + 1 })
                    end
                end
            end
        end
    end
    return nil
end

function Hub.Parry:IsValid()
    return self.Handler ~= nil and self.Button ~= nil and self.Button.Parent ~= nil
end

function Hub.Parry:Resolve(force)
    if not force and self:IsValid() then return true end
    local now = os.clock()
    if not force and (now - self.LastResolve) < 1 then return self:IsValid() end
    self.LastResolve = now
    self.Handler, self.Core, self.Button = nil, nil, nil

    if not (getconnections and debug and debug.getupvalues and debug.info) then
        self.LastMode = "Executor lacks getconnections/debug"
        return false
    end
    local lp = Hub.Services.Players.LocalPlayer
    local pg = lp and lp:FindFirstChild("PlayerGui")
    local hotbar = pg and pg:FindFirstChild("Hotbar")
    local btn = hotbar and hotbar:FindFirstChild("Block")
    if not (btn and btn:IsA("GuiButton")) then
        self.LastMode = "Waiting for Hotbar.Block"
        return false
    end
    local ok, conns = pcall(getconnections, btn.Activated)
    if not ok or type(conns) ~= "table" then
        self.LastMode = "getconnections failed"
        return false
    end
    for _, c in ipairs(conns) do
        local fn = c.Function
        if type(fn) == "function" and isController(fn) and argCount(fn) == 0 then
            local core = findCoreFrom(fn)
            if core then
                self.Handler, self.Core, self.Button = fn, core, btn
                self.LastMode = "Native (Block handler)"
                return true
            end
        end
    end
    self.LastMode = "Unresolved (Block handler shape changed?)"
    return false
end

function Hub:GetCrosshairScreenPos(cam)
    local vp = cam.ViewportSize
    local uis = self.Services.UserInputService
    local gs = self.Services.GuiService
    local inset = Vector2.new(0, 0)
    if gs then
        local okIn, topLeft = pcall(gs.GetGuiInset, gs)
        if okIn and typeof(topLeft) == "Vector2" then inset = topLeft end
    end
    local locked = false
    if uis then
        local okMb, mb = pcall(function() return uis.MouseBehavior end)
        if okMb and (mb == Enum.MouseBehavior.LockCenter or mb == Enum.MouseBehavior.LockCurrentPosition) then
            locked = true
        end
    end
    if locked then
        local vpPos = Vector2.new(vp.X * 0.5, vp.Y * 0.5)
        return vpPos, Vector2.new(vpPos.X - inset.X, vpPos.Y - inset.Y)
    end
    local okMouse, mloc = pcall(uis.GetMouseLocation, uis)
    if okMouse and typeof(mloc) == "Vector2" then
        return mloc, Vector2.new(mloc.X - inset.X, mloc.Y - inset.Y)
    end
    local vpPos = Vector2.new(vp.X * 0.5, vp.Y * 0.5)
    return vpPos, Vector2.new(vpPos.X - inset.X, vpPos.Y - inset.Y)
end

function Hub:GetMouseAimCFrame(cam)
    local origCF = cam.CFrame
    local vpPos, scrPos = self:GetCrosshairScreenPos(cam)
    local uis = self.Services.UserInputService
    local locked = false
    if uis then
        local okMb, mb = pcall(function() return uis.MouseBehavior end)
        if okMb and mb == Enum.MouseBehavior.LockCenter then locked = true end
    end
    if locked then
        return origCF, vpPos, scrPos
    end
    local ray = cam:ViewportPointToRay(vpPos.X, vpPos.Y, 0)
    if ray and ray.Direction.Magnitude > 0.001 then
        return CFrame.lookAt(ray.Origin, ray.Origin + ray.Direction), vpPos, scrPos
    end
    return origCF, vpPos, scrPos
end

function Hub:GetCrosshairTarget(cam)
    if not cam then return nil end
    local vpPos = self:GetCrosshairScreenPos(cam)
    local ws = self.Services.Workspace
    local lp = self.Services.Players.LocalPlayer
    local alive = ws:FindFirstChild("Alive")
    local myChar = lp and lp.Character
    local inMatch = myChar and alive and myChar:IsDescendantOf(alive)

    local bestPart, bestDist = nil, math.huge
    local function consider(part)
        if not (part and part:IsA("BasePart")) then return end
        local sp, onScreen = cam:WorldToViewportPoint(part.Position)
        if sp.Z <= 0 then return end
        local d = (Vector2.new(sp.X, sp.Y) - vpPos).Magnitude
        if not onScreen then d = d + 10000 end
        if d < bestDist then
            bestDist = d
            bestPart = part
        end
    end

    if inMatch and alive then
        for _, model in ipairs(alive:GetChildren()) do
            if model ~= myChar then
                consider(model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart)
            end
        end
    else
        local dead = ws:FindFirstChild("Dead")
        if dead then
            for _, model in ipairs(dead:GetChildren()) do
                if model ~= myChar then
                    local plr = self.Services.Players:GetPlayerFromCharacter(model)
                    if plr and plr:GetAttribute("LobbyTraining") then
                        consider(model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart)
                    end
                end
            end
        end
        for _, inst in ipairs(self.Services.CollectionService:GetTagged("LobbyTrainingTarget")) do
            consider(inst)
        end
    end
    return bestPart
end

function Hub:CycleCurveMode()
    local order = { "Camera", "Straight", "Backwards", "Up", "Down", "Left", "Right", "Random" }
    local cur = self.Config.Values.CurveMode or "Camera"
    local idx = 0
    for i, name in ipairs(order) do
        if name == cur then idx = i; break end
    end
    local nextMode = order[(idx % #order) + 1]
    self.Config.Values.CurveMode = nextMode
    if self.Controls and self.Controls.Dropdowns and self.Controls.Dropdowns.CurveMode then
        pcall(self.Controls.Dropdowns.CurveMode, nextMode, true)
    end
    self:UpdateTopLeftHUD()
    self:ShowNotification("CURVE SWITCHED", "Active: " .. tostring(nextMode), self.Theme.Accent, 1.8)
    self:QueueSave()
    return nextMode
end

function Hub:GetCurveDirection(camCF, ballPos, originPos)
    if self.State.SuppressCurve then return nil end
    local mode = self.Config.Values.CurveMode or "Camera"
    if mode == "Target" then return nil end
    local cam = self.Services.Workspace.CurrentCamera
    local mouseCF = cam and self:GetMouseAimCFrame(cam) or camCF
    local look = mouseCF.LookVector.Unit
    local flat = Vector3.new(look.X, 0, look.Z)
    local fwd = flat.Magnitude > 0.01 and flat.Unit or look
    local right = fwd:Cross(Vector3.new(0, 1, 0))
    right = right.Magnitude > 0.01 and right.Unit or camCF.RightVector

    if mode == "Camera" then
        return look
    elseif mode == "Straight" then
        local tgt = cam and self:GetCrosshairTarget(cam) or nil
        local fromPos = ballPos or originPos or camCF.Position
        if tgt and fromPos then
            local delta = tgt.Position - fromPos
            if delta.Magnitude > 0.1 then
                return delta.Unit
            end
        end
        return look
    elseif mode == "Backwards" then
        return (-fwd * 0.96 + Vector3.new(0, 0.28, 0)).Unit
    elseif mode == "Up" then
        return (fwd * 0.20 + Vector3.new(0, 0.98, 0)).Unit
    elseif mode == "Down" then
        return (fwd * 0.28 + Vector3.new(0, -0.96, 0)).Unit
    elseif mode == "Left" then
        return (fwd * 0.25 - right * 0.95 + Vector3.new(0, 0.08, 0)).Unit
    elseif mode == "Right" then
        return (fwd * 0.25 + right * 0.95 + Vector3.new(0, 0.08, 0)).Unit
    elseif mode == "Random" then
        local pool = {
            (fwd * 0.25 - right * 0.95 + Vector3.new(0, 0.08, 0)).Unit,
            (fwd * 0.25 + right * 0.95 + Vector3.new(0, 0.08, 0)).Unit,
            (fwd * 0.20 + Vector3.new(0, 0.98, 0)).Unit,
            (fwd * 0.28 + Vector3.new(0, -0.96, 0)).Unit,
            (-fwd * 0.96 + Vector3.new(0, 0.28, 0)).Unit,
            (fwd * 0.22 - right * 0.68 + Vector3.new(0, 0.70, 0)).Unit,
            (fwd * 0.22 + right * 0.68 + Vector3.new(0, 0.70, 0)).Unit,
        }
        local pick = math.random(1, #pool)
        if pick == self.State.LastRandomCurve then
            pick = (pick % #pool) + 1
        end
        self.State.LastRandomCurve = pick
        return pool[pick]
    end
    return nil
end

function Hub.Parry:BuildScreenTargets(cam)
    local now = os.clock()
    if self._targetsCache and self._targetsCam == cam and (now - (self._targetsAt or 0)) < 0.014 then
        return self._targetsCache
    end
    local targets = {}
    local ws = Hub.Services.Workspace
    local alive = ws:FindFirstChild("Alive")
    local lp = Hub.Services.Players.LocalPlayer
    local inMatch = lp and lp.Character and alive and lp.Character:IsDescendantOf(alive)
    if not inMatch then
        local dead = ws:FindFirstChild("Dead")
        if dead then
            for _, model in ipairs(dead:GetChildren()) do
                local hrp = model:FindFirstChild("HumanoidRootPart")
                local plr = Hub.Services.Players:GetPlayerFromCharacter(model)
                if hrp and plr and plr:GetAttribute("LobbyTraining") then
                    targets[model.Name] = cam:WorldToScreenPoint(hrp.Position)
                end
            end
        end
        for _, inst in ipairs(Hub.Services.CollectionService:GetTagged("LobbyTrainingTarget")) do
            if inst:IsA("BasePart") then
                targets[inst.Name] = cam:WorldToScreenPoint(inst.Position)
            end
        end
    elseif alive then
        for _, model in ipairs(alive:GetChildren()) do
            local hrp = model:FindFirstChild("HumanoidRootPart")
            if hrp then targets[model.Name] = cam:WorldToScreenPoint(hrp.Position) end
        end
    end
    self._targetsCache = targets
    self._targetsCam = cam
    self._targetsAt = now
    return targets
end

local getIdentity = getthreadidentity or (syn and syn.get_thread_identity)
local setIdentity = setthreadidentity or (syn and syn.set_thread_identity)

-- Runs the game's Block handler on a fresh coroutine at game identity; the game builds, signs and sends the parry.
function Hub.Parry:Fire(ballPos)
    if not self:Resolve(false) then return false end
    local cam = Hub.Services.Workspace.CurrentCamera
    local origCF, dir = nil, nil
    if cam then
        origCF = cam.CFrame
        dir = Hub:GetCurveDirection(origCF, ballPos, origCF.Position)
        if dir then
            cam.CFrame = CFrame.lookAt(origCF.Position, origCF.Position + dir)
        end
    end

    local fnEnv = getfenv and getfenv(self.Handler)
    local origEnv0 = getfenv and getfenv(0)
    local prevId = nil
    if getIdentity then
        local okId, id = pcall(getIdentity)
        if okId then prevId = id end
    end
    if setIdentity then pcall(setIdentity, 2) end
    if setfenv and fnEnv then pcall(setfenv, 0, fnEnv) end
    local co = coroutine.create(self.Handler)
    if setfenv and origEnv0 then pcall(setfenv, 0, origEnv0) end
    if setIdentity and type(prevId) == "number" then pcall(setIdentity, prevId) end
    local ok, err = coroutine.resume(co)

    if cam and origCF and dir then cam.CFrame = origCF end

    if not ok then
        self.Handler = nil
        self.LastMode = "Handler error: " .. tostring(err)
        return false
    end
    return true
end

-- ---------- Remote v2 (direct PRY Luraph inner sender) ----------
Hub.Parry.V2 = {
    sender = nil,
    pryMod = nil,
    rem = nil,
    lastErr = nil,
    lastTry = 0,
    lastFallbackNotify = 0,
    replion = nil,
    svinfo = false,
    winCache = nil,
    winAt = 0,
    b2t = nil,
    b2 = false,
    useBall2Mod = false,
}

local function v2FindRemoteInTable(tbl)
    if type(tbl) ~= "table" then return nil end
    for _, v in pairs(tbl) do
        if typeof(v) == "Instance" and v:IsA("RemoteEvent") and v.Name:sub(1, 3) == "RE/" then
            return v
        elseif type(v) == "table" then
            local b4 = rawget(v, 4)
            if typeof(b4) == "Instance" and b4:IsA("RemoteEvent") and b4.Name:sub(1, 3) == "RE/" then
                return b4
            end
            for _, bv in pairs(v) do
                if typeof(bv) == "Instance" and bv:IsA("RemoteEvent") and bv.Name:sub(1, 3) == "RE/" then
                    return bv
                end
            end
        end
    end
    return nil
end

local V2_ANTICHEAT_STRS = {
    getfenv = true,
    hookfunction = true,
    writefile = true,
    getupvalues = true,
}

local function v2HasAnyStr(ups, needles)
    for _, uv in pairs(ups) do
        if type(uv) == "table" then
            for _, v in pairs(uv) do
                if type(v) == "string" and needles[v] then return true end
                if type(v) == "table" then
                    for _, vv in pairs(v) do
                        if type(vv) == "string" and needles[vv] then return true end
                    end
                end
            end
        end
    end
    return false
end

-- Luraph lazily decrypts string constants ("FireServer") only on first execution,
-- whereas the RE/... RemoteEvent upvalue box is populated immediately at module load (counter == 0).
-- Matching by the RE/ RemoteEvent instance works from frame 0 before any manual parry.
local function v2FindLuraphSender(pryFn)
    local okUps, ups = pcall(debug.getupvalues, pryFn)
    if not (okUps and type(ups) == "table") then return nil, nil end
    for _, uv in pairs(ups) do
        if type(uv) == "table" then
            for _, cand in pairs(uv) do
                if type(cand) == "function" and (not islclosure or islclosure(cand)) then
                    local okCU, cups = pcall(debug.getupvalues, cand)
                    if okCU and type(cups) == "table" and not v2HasAnyStr(cups, V2_ANTICHEAT_STRS) then
                        for _, cuv in pairs(cups) do
                            if type(cuv) == "table" then
                                local r = v2FindRemoteInTable(cuv)
                                if r then
                                    return cand, r
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    return nil, nil
end

function Hub.Parry:ResolveV2(force)
    local v2 = self.V2
    if v2.sender and v2.pryMod and v2.pryMod.Parent and v2.rem and v2.rem.Parent then
        return true
    end
    local now = os.clock()
    if not force and (now - v2.lastTry) < 1.5 then return false end
    v2.lastTry = now
    v2.sender = nil
    v2.pryMod = nil
    v2.rem = nil

    if not (debug and debug.getupvalues) then return false end

    local ctrl = Hub.Services.ReplicatedStorage:FindFirstChild("Controllers")
    if ctrl then
        local sc = ctrl:FindFirstChild("SwordsController \12")
        if not sc then
            for _, ch in ipairs(ctrl:GetChildren()) do
                if ch:IsA("ModuleScript") and ch.Name:sub(1, 16) == "SwordsController" then sc = ch; break end
            end
        end
        local pryMod = sc and sc:FindFirstChild("PRY")
        if pryMod then
            local okReq, pryFn = pcall(require, pryMod)
            if okReq and type(pryFn) == "function" then
                local senderFn, remInst = v2FindLuraphSender(pryFn)
                if senderFn and remInst and remInst.Parent then
                    v2.sender = senderFn
                    v2.pryMod = pryMod
                    v2.rem = remInst
                    self.LastMode = "Remote v2 (PRY direct)"
                    -- Pre-warm cached helpers so even the very first parry has zero require() latency
                    pcall(function() self:V2UseBall2() end)
                    pcall(function() self:V2ParryWin() end)
                    return true
                end
            end
        end
    end

    return false
end

function Hub.Parry:V2UseBall2()
    local v2, now = self.V2, os.clock()
    if v2.b2t and (now - v2.b2t) < 5 then return v2.b2 == true end
    v2.b2t = now
    if v2.useBall2Mod == false then
        local shared = Hub.Services.ReplicatedStorage:FindFirstChild("Shared")
        local mod = shared and shared:FindFirstChild("UseBall2")
        if mod then
            local ok, fn = pcall(require, mod)
            v2.useBall2Mod = (ok and type(fn) == "function") and fn or nil
        else
            v2.useBall2Mod = nil
        end
    end
    if type(v2.useBall2Mod) == "function" then
        local ok, res = pcall(v2.useBall2Mod)
        if ok then
            v2.b2 = res == true
            return v2.b2
        end
    end
    v2.b2 = (Hub.Services.Workspace:GetAttribute("CurrentlySelectedMode") == "HalloweenEvent") or (game.PlaceId == 15240096157)
    return v2.b2
end

function Hub.Parry:V2ParryWin()
    local v2, now = self.V2, os.clock()
    if v2.winCache ~= nil and (now - (v2.winAt or 0)) < 2.5 then
        return v2.winCache
    end
    if not v2.replion then
        local pkgs = Hub.Services.ReplicatedStorage:FindFirstChild("Packages")
        local repMod = pkgs and pkgs:FindFirstChild("Replion")
        if repMod then
            local ok, mod = pcall(require, repMod)
            if ok then v2.replion = mod end
        end
    end
    local data = v2.replion and v2.replion.Client and v2.replion.Client:GetReplion("Data")
    if not data then return 0.5 end
    local tp = data:Get("timesParried")
    if type(tp) ~= "number" then return 0.5 end
    local base = (tp == 0 and 1.5) or (tp == 1 and 1.25) or (tp == 2 and 1) or (tp == 3 and 0.75) or (tp == 4 and 0.625) or 0.5
    local kills = data:Get("TotalStats.Kills")
    local result = base
    if type(kills) == "number" and kills < 20 then
        if v2.svinfo == false then
            local svMod = Hub.Services.ReplicatedStorage:FindFirstChild("ServerInfo")
            local okSv, sv = svMod and pcall(require, svMod) or false, nil
            v2.svinfo = okSv and sv or nil
        end
        local sv = v2.svinfo
        local specialServer = type(sv) == "table" and (
            (sv.isDungeonsMatchServer and sv.isDungeonsMatchServer())
            or (sv.isRankedMatchServer and sv.isRankedMatchServer())
            or (sv.isMedalServer and sv.isMedalServer())
            or (sv.isClanWarServer and sv.isClanWarServer())
            or (sv.isTournamentMatchServer and sv.isTournamentMatchServer())
        )
        if not specialServer then
            result = (kills / 20) * base
        end
    end
    v2.winCache = result
    v2.winAt = now
    return result
end

function Hub.Parry:ResetCoreDebounce()
    if not (self.Core and debug and debug.getupvalues and debug.setupvalue) then return false end
    local ok, ups = pcall(debug.getupvalues, self.Core)
    if not ok or type(ups) ~= "table" then return false end
    local reset = false
    for i = 2, 3 do
        if ups[i] == true then
            pcall(debug.setupvalue, self.Core, i, false)
            reset = true
        end
    end
    return reset
end

function Hub.Parry:WarnV2Unsupported(reason)
    local v2 = self.V2
    local now = os.clock()
    if (now - (v2.lastFallbackNotify or 0)) > 5 then
        v2.lastFallbackNotify = now
        warn("[Dynamic Hub] Remote v2 is not supported on the current version of Blade Ball" .. (reason and (" (" .. tostring(reason) .. ")") or ""))
    end
    if reason then
        self.LastMode = "Remote v2 unsupported (" .. tostring(reason) .. ")"
    end
end

function Hub.Parry:FireV2(ballPos)
    local v2 = self.V2
    if not (v2.sender and v2.pryMod and v2.pryMod.Parent and v2.rem and v2.rem.Parent) then
        if not self:ResolveV2(false) then
            self:WarnV2Unsupported("resolve failed")
            return false
        end
    end

    local ws = Hub.Services.Workspace
    local cam = ws.CurrentCamera
    if not cam then return false end
    local camCF = cam.CFrame
    local _, _, scrPos = Hub:GetMouseAimCFrame(cam)

    local aimCF = camCF
    if not Hub.State.SuppressCurve then
        local curveMode = Hub.Config.Values.CurveMode
        local aimOrigin = camCF.Position
        if curveMode == "Straight" then
            local myRoot = Hub:GetLocalRoot()
            if myRoot then aimOrigin = myRoot.Position end
        end
        local dir = Hub:GetCurveDirection(camCF, ballPos, aimOrigin)
        if dir then
            aimCF = CFrame.lookAt(aimOrigin, aimOrigin + dir)
        end
    end

    local prevId = nil
    if getIdentity then
        local okId, id = pcall(getIdentity)
        if okId then prevId = id end
    end

    local ts = math.floor(ws:GetServerTimeNow() * 100)
    local ok, err
    if self:V2UseBall2() then
        if setIdentity then pcall(setIdentity, 2) end
        ok, err = pcall(v2.sender, "OK", ts, camCF, aimCF, false)
        if setIdentity and type(prevId) == "number" then pcall(setIdentity, prevId) end
    else
        local targets = self:BuildScreenTargets(cam)
        local mousePos = { scrPos.X, scrPos.Y }
        local win = self:V2ParryWin()
        if setIdentity then pcall(setIdentity, 2) end
        ok, err = pcall(v2.sender, "OK", ts, win, aimCF, targets, mousePos, false)
        if setIdentity and type(prevId) == "number" then pcall(setIdentity, prevId) end
    end
    if not ok then
        v2.sender = nil
        v2.pryMod = nil
        v2.rem = nil
        v2.lastErr = tostring(err)
        self:WarnV2Unsupported("sender error: " .. tostring(err))
        return false
    end
    return true
end

-- ---------- Keypress path ----------
function Hub:KeypressParry()
    if not (keypress and keyrelease) then return false end
    local S = self.State
    if S.KeyHeld then return false end
    if self.Services.UserInputService:GetFocusedTextBox() then return false end
    if isrbxactive then
        local ok, active = pcall(isrbxactive)
        if ok and active == false then return false end
    end
    if not pcall(keypress, GAME_DATA.BlockKeyVK) then return false end
    S.KeyHeld = true
    task.delay(math.max(0.015, (S.FrameSmooth or 1 / 60) * 1.1), function()
        pcall(keyrelease, GAME_DATA.BlockKeyVK)
        S.KeyHeld = false
    end)
    return true
end

function Hub:UsingKeypress()
    return self.Config.Values.ParryMethod == "Keypress"
end

function Hub:GetParryAnimations(char, swordName)
    local S = self.State
    S.AnimCache = S.AnimCache or {}
    local cached = S.AnimCache[swordName]
    if cached ~= nil then
        return cached ~= false and cached or nil
    end

    local shared = self.Services.ReplicatedStorage:FindFirstChild("Shared")
    local swordApiMod = shared and shared:FindFirstChild("SwordAPI")
    local repInst = shared and shared:FindFirstChild("ReplicatedInstances")
    local swordsFolder = repInst and repInst:FindFirstChild("Swords")
    local getSwordRf = swordsFolder and swordsFolder:FindFirstChild("GetSword")
    if not (swordApiMod and getSwordRf) then return nil end

    local okInfo, info = pcall(function() return getSwordRf:Invoke(swordName) end)
    if not okInfo or type(info) ~= "table" or not info.AnimationType then
        S.AnimCache[swordName] = false
        return nil
    end

    local okApi, swordApi = pcall(require, swordApiMod)
    if okApi and type(swordApi) == "table" and type(swordApi.GetAnimations) == "function" then
        local okAnims, anims = pcall(function()
            return swordApi:GetAnimations(char, { "Parry", "GrabParry" }, info.AnimationType, info.SwordType)
        end)
        if okAnims and type(anims) == "table" and #anims > 0 then
            S.AnimCache[swordName] = anims
            return anims
        end
    end

    local coll = swordApiMod:FindFirstChild("Collection")
    local folder = coll and (coll:FindFirstChild(info.AnimationType) or coll:FindFirstChild("Default"))
    local anim = folder and (folder:FindFirstChild("Parry") or folder:FindFirstChild("Grab") or folder:FindFirstChild("GrabParry"))
    if anim then
        local list = { anim }
        S.AnimCache[swordName] = list
        return list
    end
    S.AnimCache[swordName] = false
    return nil
end

function Hub:PlayParryAnimation()
    if not self.Config.Toggles.AnimationFix then return end
    local S = self.State
    local now = os.clock()
    if (now - (S.LastGrabAnimTime or 0)) < 0.35 then return end

    local char = self.Services.Players.LocalPlayer.Character
    if not char then return end
    local swordName = char:GetAttribute("CurrentlyEquippedSword")
    if type(swordName) ~= "string" or swordName == "" then return end

    local hum = char:FindFirstChildOfClass("Humanoid")
    local animator = hum and hum:FindFirstChildOfClass("Animator")
    if not animator then return end

    local anims = self:GetParryAnimations(char, swordName)
    if not anims or #anims == 0 then return end
    S.LastGrabAnimTime = now

    if S.AnimTracksSword ~= swordName or S.AnimTracksAnimator ~= animator or not S.AnimTracks then
        if S.AnimTracks then
            for _, item in ipairs(S.AnimTracks) do
                pcall(function() item.track:Stop(0); item.track:Destroy() end)
            end
        end
        S.AnimTracks = {}
        for _, anim in ipairs(anims) do
            local okLoad, track = pcall(function() return animator:LoadAnimation(anim) end)
            if okLoad and track then
                for k, v in pairs(anim:GetAttributes()) do
                    pcall(function() track:SetAttribute(k, v) end)
                end
                table.insert(S.AnimTracks, { track = track, anim = anim })
            end
        end
        S.AnimTracksSword = swordName
        S.AnimTracksAnimator = animator
    end

    for _, item in ipairs(S.AnimTracks) do
        local anim, track = item.anim, item.track
        local playSpeed = anim:GetAttribute("PlaySpeed") or 1
        local fadeTime = anim:GetAttribute("PlayFadeTime") or 0.1
        local weight = anim:GetAttribute("PlayWeight") or 1
        if track.IsPlaying then pcall(function() track:Stop(0.05) end) end
        pcall(function() track:Play(fadeTime, weight, playSpeed) end)
        local len = track.Length or 0
        local parryDur = len ~= 0 and (len - track.TimePosition) * playSpeed or 1
        pcall(function()
            char:SetAttribute("ParryTime", math.max(char:GetAttribute("ParryTime") or 0, parryDur))
        end)
    end
end

function Hub:DoParry(ballPos, isSpam)
    local method = self.Config.Values.ParryMethod
    self.State.SuppressCurve = (isSpam == true and self.Config.Toggles.NoCurveWithSpam == true)
    local sent
    if method == "Keypress" then
        sent = self:KeypressParry()
    elseif method == "Remote v2" then
        sent = self.Parry:FireV2(ballPos)
    else
        sent = self.Parry:Fire(ballPos)
    end
    self.State.SuppressCurve = false
    if sent then
        self.State.ParriesSent = (self.State.ParriesSent or 0) + 1
        self:PlayParryAnimation()
    end
    return sent
end

-- ---------- World reads ----------
function Hub:GetPingSeconds()
    local rttSec = nil
    local okNet, netPing = pcall(function()
        local lp = self.Services.Players.LocalPlayer
        return lp and lp:GetNetworkPing()
    end)
    if okNet and Engine.isFinite(netPing) and netPing > 0 then
        rttSec = netPing * 2
    else
        local ok, val = pcall(function()
            local item = self.Services.Stats.Network.ServerStatsItem:FindFirstChild("Data Ping")
            return item and item:GetValue()
        end)
        if ok and Engine.isFinite(val) and val > 0 then
            rttSec = val / 1000
        end
    end
    if rttSec then
        local sec = math.clamp(rttSec, 0.01, 0.8)
        self.State.PingSmooth = (self.State.PingSmooth or sec) * 0.7 + sec * 0.3
    end
    return self.State.PingSmooth or 0.08
end

-- Returns root, inMatch. nil root when dead, ragdolled, stunned or frozen.
function Hub:GetLocalRoot()
    local char = self.Services.Players.LocalPlayer.Character
    if not char then return nil end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return nil end
    for _, attr in ipairs({ "Ragdoll", "Stunned", "Frozen", "Dead" }) do
        if char:GetAttribute(attr) then return nil end
    end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root or not Engine.isFiniteVec(root.Position) then return nil end
    local alive = self.Services.Workspace:FindFirstChild("Alive")
    return root, (alive ~= nil and char:IsDescendantOf(alive))
end

function Hub:GetNearestEnemy(origin)
    local alive = self.Services.Workspace:FindFirstChild("Alive")
    if not alive then return nil, math.huge end
    local myName = self.Services.Players.LocalPlayer.Name
    if not origin then
        local myRoot = self:GetLocalRoot()
        origin = myRoot and myRoot.Position
        if not origin then return nil, math.huge end
    end
    local best, bestDist = nil, math.huge
    for _, model in ipairs(alive:GetChildren()) do
        if model.Name ~= myName then
            local hrp = model:FindFirstChild("HumanoidRootPart")
            local hum = model:FindFirstChildOfClass("Humanoid")
            if hrp and (not hum or hum.Health > 0) and Engine.isFiniteVec(hrp.Position) then
                local d = (hrp.Position - origin).Magnitude
                if d < bestDist then best, bestDist = hrp, d end
            end
        end
    end
    return best, bestDist
end

-- Ball attributes (realBall, target) and the "zoomies" LinearVelocity come from the previous build; not re-measured this session.
local function ballSpeedHint(ball)
    if ball:IsA("BasePart") and ball.AssemblyLinearVelocity.Magnitude > 0.5 then
        return ball.AssemblyLinearVelocity.Magnitude
    end
    local body = ball:IsA("Model") and ball:FindFirstChild("Body")
    if body and body:IsA("BasePart") and body.AssemblyLinearVelocity.Magnitude > 0.5 then
        return body.AssemblyLinearVelocity.Magnitude
    end
    local lv = ball:FindFirstChild("zoomies")
    if lv and lv:IsA("LinearVelocity") and lv.VectorVelocity.Magnitude > 0.5 then
        return lv.VectorVelocity.Magnitude
    end
    return 1
end

local function isValidBall(ball)
    if not ball then return false end
    if ball:IsA("BasePart") then
        return ball:GetAttribute("realBall") == true or ball:FindFirstChild("zoomies") ~= nil or ball:FindFirstChild("CollisionWhitelist") ~= nil
    elseif ball:IsA("Model") then
        return ball:GetAttribute("realBall") == true or ball:FindFirstChild("CollisionWhitelist") ~= nil or ball:FindFirstChild("zoomies") ~= nil
    end
    return false
end

local function getBallPos(ball)
    if not ball then return nil end
    if ball:IsA("BasePart") then return ball.Position end
    local body = ball:FindFirstChild("Body")
    if body and body:IsA("BasePart") then return body.Position end
    local ok, pv = pcall(function() return ball:GetPivot().Position end)
    return ok and pv or nil
end

local function getBallTarget(ball, lp)
    if not ball then return "" end
    local cw = ball:FindFirstChild("CollisionWhitelist")
    if cw and cw:IsA("ObjectValue") and cw.Value then
        if lp and (cw.Value == lp or cw.Value == lp.Character) then
            return lp.Name
        end
        return cw.Value.Name
    end
    local attr = ball:GetAttribute("target")
    if type(attr) == "string" and attr ~= "" then
        if lp and (attr == lp.Name or attr == lp.DisplayName or attr == tostring(lp.UserId)) then
            return lp.Name
        end
        return attr
    end
    return ""
end

local function isBallTargetedAtMe(ball, lp)
    if not (ball and lp) then return false end
    local cw = ball:FindFirstChild("CollisionWhitelist")
    if cw and cw:IsA("ObjectValue") and cw.Value then
        if cw.Value == lp or cw.Value == lp.Character or cw.Value.Name == lp.Name then
            return true
        end
    end
    local attr = ball:GetAttribute("target")
    if type(attr) == "string" and attr ~= "" then
        return attr == lp.Name or attr == lp.DisplayName or attr == tostring(lp.UserId)
    end
    return false
end

local function pickBall(folder, rootPos, lp, ballState)
    if not folder then return nil end
    local mine, mineParried, mineScore = nil, true, math.huge
    local other, otherDist = nil, math.huge
    for _, ball in ipairs(folder:GetChildren()) do
        if isValidBall(ball) then
            local pos = getBallPos(ball)
            if pos and Engine.isFiniteVec(pos) then
                local dist = (pos - rootPos).Magnitude
                if isBallTargetedAtMe(ball, lp) then
                    local st = ballState and ballState[ball]
                    local isParried = (st and st.parried) == true
                    local score = dist / ballSpeedHint(ball)
                    if (not isParried and mineParried) or (isParried == mineParried and score < mineScore) then
                        mine, mineParried, mineScore = ball, isParried, score
                    end
                elseif dist < otherDist then
                    other, otherDist = ball, dist
                end
            end
        end
    end
    return mine or other
end

-- Returns ball, isLobbyBall.
function Hub:GetActiveBall(inMatch, rootPos, myName)
    local ws = self.Services.Workspace
    local lp = self.Services.Players.LocalPlayer
    local bs = self.State.BallState
    if inMatch then
        local b = pickBall(ws:FindFirstChild("Balls"), rootPos, lp, bs)
        if b then return b, false end
    end
    if self.Config.Toggles.LobbyParry then
        local b = pickBall(ws:FindFirstChild("TrainingBalls"), rootPos, lp, bs)
        if b then return b, true end
    end
    return nil, false
end

function Hub:GetBallVelocity(ball, dt)
    -- Priority 1: zoomies LinearVelocity (updates immediately on target switch / curve before physics AssemblyLinearVelocity)
    local lv = ball:FindFirstChild("zoomies")
    if lv and lv:IsA("LinearVelocity") then
        local v = lv.VectorVelocity
        if Engine.isFiniteVec(v) and v.Magnitude > 0.5 then return v end
    end
    -- Priority 2: AssemblyLinearVelocity
    if ball:IsA("BasePart") then
        local av = ball.AssemblyLinearVelocity
        if Engine.isFiniteVec(av) and av.Magnitude > 0.5 then return av end
    else
        local body = ball:FindFirstChild("Body")
        if body and body:IsA("BasePart") and Engine.isFiniteVec(body.AssemblyLinearVelocity) and body.AssemblyLinearVelocity.Magnitude > 0.5 then
            return body.AssemblyLinearVelocity
        end
    end
    -- Priority 3: Velocity attribute or finite-difference fallback
    local attrVel = ball:GetAttribute("Velocity")
    if typeof(attrVel) == "Vector3" and Engine.isFiniteVec(attrVel) and attrVel.Magnitude > 0.5 then
        return attrVel
    end
    local prev = self.State.BallPrevPos[ball]
    local pos = getBallPos(ball)
    if prev and pos and dt and dt > 0.004 then
        local dv = (pos - prev) / dt
        if Engine.isFiniteVec(dv) and dv.Magnitude < 1200 then return dv end
    end
    return Vector3.zero
end

function Hub:GetBallPosition(ball, ballVel)
    return getBallPos(ball) or Vector3.zero
end

function Hub:IsCurvedAway(ball, ballPos, ballVel, rootPos, curveThresh, emergencyDist, ping, frameTime, awaySpeed)
    local speed = ballVel.Magnitude
    if speed < 12 then return false end
    local toPlayer = rootPos - ballPos
    local dist = toPlayer.Magnitude
    if dist < 0.001 then return false end

    local dirNow = ballVel / speed
    local toDir = toPlayer / dist
    local dot = dirNow:Dot(toDir)
    local heightDiff = ballPos.Y - rootPos.Y
    local proj = toPlayer:Dot(dirNow)
    local perp = proj > 0 and (toPlayer - dirNow * proj).Magnitude or dist

    -- Point-blank safety: only bypass curve checks unconditionally when truly right on top of the player
    if dist <= 12.5 and dot > -0.15 then
        return false
    end
    -- High overhead arc: wait while ball is still rising/flat overhead or diving wide
    if heightDiff > 7 and dist > 13 then
        if ballVel.Y > -4 and dot < 0.72 then
            return true
        end
        if heightDiff > 9 and dot < 0.62 and perp > 8.5 then
            return true
        end
    end
    -- Sideways curve: ball is still arcing to the side (miss distance too wide and not aligned yet)
    if dist > 13 and dot < 0.58 and perp > 10 then
        return true
    end

    if dist <= math.max(emergencyDist or 16, 14) and dot >= 0.50 and perp <= 10 then
        return false
    end
    if awaySpeed and awaySpeed > 3 and dist <= math.max((emergencyDist or 16) * 1.15, 18) and dot >= 0.42 and perp <= 11 then
        return false
    end

    local dirTicks = self.State.CurveDirTick
    if not dirTicks then
        dirTicks = setmetatable({}, { __mode = "k" })
        self.State.CurveDirTick = dirTicks
    end
    local now = os.clock()
    local prevDir = self.State.BallPrevVelDir[ball]
    if not prevDir or (now - (dirTicks[ball] or 0)) >= 0.012 then
        dirTicks[ball] = now
        self.State.BallPrevVelDir[ball] = dirNow
    end

    if dot < -0.10 then return true end
    if speed >= 180 and dot >= 0.45 then
        local maxProj = speed * (speed >= 300 and 0.36 or 0.25)
        local maxPerp = speed >= 300 and 12 or 10
        if proj > 0 and proj <= maxProj and perp <= maxPerp then
            return false
        end
    end
    -- Steep upward launch: wait until the ball arcs back toward the player instead of parrying on takeoff
    if dirNow.Y > 0.38 and dist > 13 and dot < 0.62 then
        return true
    end
    -- Fast overhead descent: allow parry once actually diving straight down at the player
    local descendingOverhead = speed >= 140 and heightDiff > 6 and ballVel.Y <= -6
    if descendingOverhead and dot >= 0.55 and perp <= 9.5 then
        return false
    end
    if prevDir and math.clamp(prevDir:Dot(dirNow), -1, 1) < 0.95 and dot < (curveThresh + 0.18) then
        return true
    end
    return dot < curveThresh
end

-- ---------- Connection helpers ----------
function Hub:Rejoin(reason)
    if self.State.IsRejoining then return end
    self.State.IsRejoining = true
    local lp = self.Services.Players.LocalPlayer
    task.spawn(function()
        if reason ~= "manual" then
            task.wait(3)
        end
        for attempt = 1, 3 do
            local ok, err
            if type(game.JobId) == "string" and game.JobId ~= "" then
                ok, err = pcall(function()
                    self.Services.TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, lp)
                end)
            end
            if not ok then
                ok, err = pcall(function()
                    self.Services.TeleportService:Teleport(game.PlaceId, lp)
                end)
            end
            if ok then return end
            warn("[Dynamic BB] Rejoin attempt " .. attempt .. " failed: " .. tostring(err))
            task.wait(3)
        end
        self.State.IsRejoining = false
    end)
end

function Hub:ApplyAntiAFK(enabled)
    -- Do not disable LocalPlayer.Idled connections (TradePlazaController/C connections may be monitored).
    -- Safe AFK handling is done inside the Idled listener using FindService("VirtualUser") or mousemoverel.
end

function Hub:OnKick(source, msg)
    msg = tostring(msg or "")
    if msg ~= "" then
        warn("[Dynamic BB] Disconnect (" .. source .. "): " .. msg)
        pcall(function()
            local wf = writefile or (syn and syn.writefile)
            if wf then
                self:EnsureDirectories()
                wf(CONFIG_ROOT .. "/last_kick.txt", os.date("!%Y-%m-%d %H:%M:%SZ") .. " | " .. source .. " | " .. msg)
            end
        end)
    end
    if not self.Config.Toggles.AutoRejoin then return end
    if msg:lower():find("teleport", 1, true) then return end
    self:Rejoin(source)
end

function Hub:SetManualSpam(state)
    local fn = self.Controls.Toggles and self.Controls.Toggles.ManualSpam
    if fn then pcall(fn, state, true) else self.Config.Toggles.ManualSpam = state end
end

-- ================= MAIN LOOP =================
function Hub:GetBallState(ball)
    local bs = self.State.BallState
    if not bs then
        bs = setmetatable({}, { __mode = "k" })
        self.State.BallState = bs
    end
    local st = bs[ball]
    if not st then
        st = { parried = false, lastParry = 0, token = 0, conns = {} }
        bs[ball] = st
    end
    if not st.hooked and ball then
        st.hooked = true
        local lp = self.Services.Players.LocalPlayer
        local function reset()
            local curTgt = getBallTarget(ball, lp)
            if curTgt ~= "" and not isBallTargetedAtMe(ball, lp) then
                st.parried = false
                st.dribbleAway = false
                st.dribbleRebound = false
                st.dribbleMinDist = nil
                st.token = st.token + 1
            end
        end
        local function bindCW(cw)
            if cw and cw:IsA("ObjectValue") then
                table.insert(st.conns, cw.Changed:Connect(reset))
            end
        end
        table.insert(st.conns, ball:GetAttributeChangedSignal("target"):Connect(reset))
        bindCW(ball:FindFirstChild("CollisionWhitelist"))
        table.insert(st.conns, ball.ChildAdded:Connect(function(ch)
            if ch.Name == "CollisionWhitelist" then
                bindCW(ch)
                reset()
            end
        end))
        table.insert(st.conns, ball.Destroying:Once(function()
            for _, c in ipairs(st.conns) do pcall(function() c:Disconnect() end) end
            table.clear(st.conns)
            bs[ball] = nil
        end))
    end
    return st
end

local suppressedObjects = setmetatable({}, { __mode = "k" })
local savedVisualProps = setmetatable({}, { __mode = "k" })

local function saveVisualProp(obj, toggleKey, props)
    if not (obj and toggleKey) or savedVisualProps[obj] then return end
    savedVisualProps[obj] = { key = toggleKey, props = props }
end

local function suppressHighlight(h, T)
    if not (h and h:IsA("Highlight")) then return end
    if h.Name ~= "Flash" then return end
    saveVisualProp(h, "NoParryFX", {
        Enabled = h.Enabled,
        FillTransparency = h.FillTransparency,
        OutlineTransparency = h.OutlineTransparency,
    })
    h.Enabled = false
    h.FillTransparency = 1
    h.OutlineTransparency = 1
    if not suppressedObjects[h] then
        suppressedObjects[h] = true
        h:GetPropertyChangedSignal("Enabled"):Connect(function()
            if T.NoParryFX and h.Enabled then
                h.Enabled = false
                h.FillTransparency = 1
                h.OutlineTransparency = 1
            end
        end)
        h:GetPropertyChangedSignal("FillTransparency"):Connect(function()
            if T.NoParryFX and h.FillTransparency < 1 then
                h.Enabled = false
                h.FillTransparency = 1
                h.OutlineTransparency = 1
            end
        end)
    end
end

local function suppressVisualInstance(root, muteSound, T, toggleKey)
    if not root then return end
    local function apply(obj)
        if obj:IsA("ParticleEmitter") then
            saveVisualProp(obj, toggleKey, {
                Enabled = obj.Enabled,
                Rate = obj.Rate,
                Lifetime = obj.Lifetime,
                Size = obj.Size,
                Transparency = obj.Transparency,
            })
            obj.Enabled = false
            obj.Rate = 0
            obj.Lifetime = NumberRange.new(0)
            obj.Size = NumberSequence.new(0)
            obj.Transparency = NumberSequence.new(1)
            pcall(function() obj:Clear() end)
            if T and toggleKey and not suppressedObjects[obj] then
                suppressedObjects[obj] = true
                obj:GetPropertyChangedSignal("Enabled"):Connect(function()
                    if T[toggleKey] and obj.Enabled then
                        obj.Enabled = false
                        obj.Rate = 0
                        obj.Lifetime = NumberRange.new(0)
                        obj.Size = NumberSequence.new(0)
                        obj.Transparency = NumberSequence.new(1)
                        pcall(function() obj:Clear() end)
                    end
                end)
            end
        elseif obj:IsA("Trail") then
            saveVisualProp(obj, toggleKey, { Enabled = obj.Enabled, Lifetime = obj.Lifetime })
            obj.Enabled = false
            obj.Lifetime = 0
        elseif obj:IsA("Beam") then
            saveVisualProp(obj, toggleKey, { Enabled = obj.Enabled, Width0 = obj.Width0, Width1 = obj.Width1, Transparency = obj.Transparency })
            obj.Enabled = false
            obj.Width0 = 0
            obj.Width1 = 0
            obj.Transparency = NumberSequence.new(1)
        elseif obj:IsA("Light") then
            saveVisualProp(obj, toggleKey, { Enabled = obj.Enabled, Brightness = obj.Brightness, Range = obj.Range })
            obj.Enabled = false
            obj.Brightness = 0
            obj.Range = 0
        elseif obj:IsA("Highlight") then
            if T then suppressHighlight(obj, T) end
        elseif obj:IsA("BasePart") then
            saveVisualProp(obj, toggleKey, { Transparency = obj.Transparency, CastShadow = obj.CastShadow })
            obj.Transparency = 1
            obj.CastShadow = false
        elseif muteSound and obj:IsA("Sound") then
            saveVisualProp(obj, toggleKey, { Volume = obj.Volume })
            obj.Volume = 0
            pcall(function() obj:Stop() end)
        end
    end
    apply(root)
    for _, d in ipairs(root:GetDescendants()) do
        apply(d)
    end
end

function Hub:RestoreEffects(toggleKey)
    for obj, entry in pairs(savedVisualProps) do
        if entry.key == toggleKey then
            if obj and obj.Parent then
                pcall(function()
                    for prop, val in pairs(entry.props) do
                        obj[prop] = val
                    end
                end)
            end
            savedVisualProps[obj] = nil
        end
    end
end

local function isAbilityEffectObject(d)
    if not d then return false end
    local ws = Hub and Hub.Services and Hub.Services.Workspace
    local cur = d
    while cur and cur ~= ws do
        if cur:HasTag("AbilityVFX") then return true end
        local n = cur.Name:lower()
        if n:find("ability", 1, true)
            or n:find("slashes", 1, true)
            or n:find("singularity", 1, true)
            or n:find("timehole", 1, true)
            or n:find("time hole", 1, true)
            or n:find("phantom", 1, true)
            or n:find("infinity", 1, true)
            or n:find("waypoint", 1, true)
            or n:find("windcloak", 1, true)
            or n:find("bladetrap", 1, true)
            or n:find("shield", 1, true)
            or n:find("sheild", 1, true)
            or n:find("forcefield", 1, true)
            or n:find("guardian", 1, true)
            or n:find("deflect", 1, true)
            or n:find("raging", 1, true)
            or n:find("calming", 1, true)
            or n:find("parry counter", 1, true)
            or n:find("flash counter", 1, true)
            or n:find("aegis", 1, true)
            or n:find("barrier", 1, true)
            or n:find("titan", 1, true)
            or n:find("despawn", 1, true)
            or n:find("pulse", 1, true) then
            return true
        end
        cur = cur.Parent
    end
    return false
end

local function isParryVFXObject(d)
    if not d or isAbilityEffectObject(d) then return false end
    local ws = Hub and Hub.Services and Hub.Services.Workspace
    local cur = d
    while cur and cur ~= ws do
        if cur.Name == "ParryFX" or cur.Name == "ParticleShine" or cur:GetAttribute("FXName") ~= nil then
            return true
        end
        cur = cur.Parent
    end
    return false
end

function Hub:SweepExistingEffects()
    local T = self.Config.Toggles
    local cs = self.Services.CollectionService
    local ws = self.Services.Workspace
    if T.NoExplosion then
        for _, inst in ipairs(cs:GetTagged("ExplosionVFX")) do
            suppressVisualInstance(inst, true, T, "NoExplosion")
        end
    end
    if T.NoParryFX then
        for _, inst in ipairs(cs:GetTagged("ParryFX")) do
            if isParryVFXObject(inst) then
                suppressVisualInstance(inst, false, T, "NoParryFX")
            end
        end
        for _, folderName in ipairs({ "Alive", "Dead", "Runtime", "Balls", "TrainingBalls", "FX", "Effects", "Particles" }) do
            local f = ws:FindFirstChild(folderName)
            if f then
                for _, d in ipairs(f:GetDescendants()) do
                    if isParryVFXObject(d) then
                        suppressVisualInstance(d, false, T, "NoParryFX")
                    elseif d:IsA("Highlight") then
                        suppressHighlight(d, T)
                    end
                end
            end
        end
        local cam = ws.CurrentCamera
        if cam then
            for _, d in ipairs(cam:GetDescendants()) do
                if d:IsA("Highlight") then
                    suppressHighlight(d, T)
                end
            end
        end
        for _, child in ipairs(ws:GetChildren()) do
            if isParryVFXObject(child) then
                suppressVisualInstance(child, false, T, "NoParryFX")
            end
        end
    end
end

function Hub:SetupEffectSuppressors()
    local S, T = self.State, self.Config.Toggles
    local cs = self.Services.CollectionService
    local ws = self.Services.Workspace
    S.EffectSuppressFolders = S.EffectSuppressFolders or setmetatable({}, { __mode = "k" })
    local function track(conn)
        table.insert(S.Connections, conn)
        return conn
    end

    if not S.EffectSuppressGlobals then
        S.EffectSuppressGlobals = true
        track(cs:GetInstanceAddedSignal("ExplosionVFX"):Connect(function(inst)
            if T.NoExplosion then
                suppressVisualInstance(inst, true, T, "NoExplosion")
                task.defer(function()
                    if T.NoExplosion and inst.Parent then suppressVisualInstance(inst, true, T, "NoExplosion") end
                end)
            end
        end))
        track(cs:GetInstanceAddedSignal("ParryFX"):Connect(function(inst)
            if T.NoParryFX and isParryVFXObject(inst) then
                suppressVisualInstance(inst, false, T, "NoParryFX")
                task.defer(function()
                    if T.NoParryFX and inst.Parent and isParryVFXObject(inst) then
                        suppressVisualInstance(inst, false, T, "NoParryFX")
                    end
                end)
            end
        end))
        track(ws.ChildAdded:Connect(function(child)
            if not T.NoParryFX then return end
            if isParryVFXObject(child) then
                suppressVisualInstance(child, false, T, "NoParryFX")
                task.defer(function()
                    if T.NoParryFX and child.Parent and isParryVFXObject(child) then
                        suppressVisualInstance(child, false, T, "NoParryFX")
                    end
                end)
            end
        end))
    end

    local rt = ws:FindFirstChild("Runtime")
    if rt and not S.EffectSuppressFolders[rt] then
        S.EffectSuppressFolders[rt] = true
        track(rt.DescendantAdded:Connect(function(d)
            if T.NoExplosion and d:HasTag("ExplosionVFX") then
                suppressVisualInstance(d, true, T, "NoExplosion")
            end
            if T.NoParryFX then
                if isParryVFXObject(d) then
                    suppressVisualInstance(d, false, T, "NoParryFX")
                    task.defer(function()
                        if T.NoParryFX and d.Parent and isParryVFXObject(d) then
                            suppressVisualInstance(d, false, T, "NoParryFX")
                        end
                    end)
                elseif d:IsA("Highlight") then
                    suppressHighlight(d, T)
                end
            end
        end))
    end

    for _, folderName in ipairs({ "Alive", "Dead", "Balls", "TrainingBalls", "FX", "Effects", "Particles" }) do
        local f = ws:FindFirstChild(folderName)
        if f and not S.EffectSuppressFolders[f] then
            S.EffectSuppressFolders[f] = true
            track(f.DescendantAdded:Connect(function(d)
                if not T.NoParryFX then return end
                if isParryVFXObject(d) then
                    suppressVisualInstance(d, false, T, "NoParryFX")
                    task.defer(function()
                        if T.NoParryFX and d.Parent and isParryVFXObject(d) then
                            suppressVisualInstance(d, false, T, "NoParryFX")
                        end
                    end)
                elseif d:IsA("Highlight") then
                    suppressHighlight(d, T)
                end
            end))
        end
    end

    local cam = ws.CurrentCamera
    if cam and not S.EffectSuppressFolders[cam] then
        S.EffectSuppressFolders[cam] = true
        track(cam.DescendantAdded:Connect(function(d)
            if T.NoParryFX and d:IsA("Highlight") then
                suppressHighlight(d, T)
            end
        end))
    end
end

local function isAbilityDurationActive(char)
    if char and char:GetAttribute("AbilityActive") == true then
        return true
    end
    local lp = Hub.Services.Players.LocalPlayer
    local pg = lp and lp:FindFirstChild("PlayerGui")
    local hb = pg and pg:FindFirstChild("Hotbar")
    local abSlot = hb and hb:FindFirstChild("Ability")
    local dur = abSlot and abSlot:FindFirstChild("Duration")
    return dur ~= nil and dur.Visible == true
end

function Hub:IsInfinityBlocking(char)
    local S, T = self.State, self.Config.Toggles
    if not T.InfinityDetect then return false end
    if not (char and S.InfinityBall) then return false end
    if not isAbilityDurationActive(char) then return false end
    local ab = char:FindFirstChild("Abilities")
    local inf = ab and ab:FindFirstChild("Infinity")
    return inf ~= nil and inf.Enabled == true
end

function Hub:IsSlashesOfFuryBlocking(char)
    local S, T = self.State, self.Config.Toggles
    if not T.SofDetect then return false end
    if S.SofRunning then return true end
    return false
end

function Hub:IsMyTsunamiActive(char, now)
    local S, T = self.State, self.Config.Toggles
    if not T.TsunamiDetect then return false end
    if char and char:GetAttribute("TsunamiActive") == true then
        S.MyTsunamiUntil = math.max(S.MyTsunamiUntil or 0, (now or os.clock()) + 2.6)
        return true
    end
    return (now or os.clock()) < (S.MyTsunamiUntil or 0)
end

function Hub:IsMyDribbleActive(char, now, ball)
    local S, T = self.State, self.Config.Toggles
    if not T.DribbleDetect then return false end
    now = now or os.clock()
    if now < (S.MyDribbleBlockUntil or 0) or now < (S.MyDribbleUntil or 0) then return true end
    local ab = char and char:FindFirstChild("Abilities")
    local dr = ab and ab:FindFirstChild("Dribble")
    if not (dr and dr.Enabled == true) then return false end
    return isAbilityDurationActive(char)
end

function Hub:FinishSof(token)
    local S = self.State
    if token ~= nil and S.SofToken ~= token then return end
    if not S.SofRunning then return end
    S.SofRunning = false
    S.SofCounterRef = nil
    S.SofComboNum = 0
    S.SofExpiresAt = 0
    S.EnemySofUntil = 0
    S.LastSofEndedAt = os.clock()
    S.LastParryTime = 0
    S.LastSpamTime = 0
    S.ParriedCurrentTarget = false
    if self.Parry and self.Parry.ResetCoreDebounce then
        pcall(function() self.Parry:ResetCoreDebounce() end)
    end
    if S.BallState then
        for _, st in pairs(S.BallState) do
            st.parried = false
            st.lastParry = 0
            st.retargeted = true
            st.token = (st.token or 0) + 1
        end
    end
end

function Hub:StartSofLoop(isMine, counter, initialNum)
    local S, T = self.State, self.Config.Toggles
    if isMine and not T.SofDetect then return end
    if (not isMine) and not T.SofCounter then return end
    if counter then S.SofCounterRef = counter end
    if type(initialNum) == "number" and initialNum >= 0 then
        S.SofComboNum = math.max(S.SofComboNum or 0, initialNum)
    end
    S.SofExpiresAt = math.max(S.SofExpiresAt or 0, os.clock() + 1.8)
    if S.SofRunning then return end

    S.SofRunning = true
    local token = (S.SofToken or 0) + 1
    S.SofToken = token
    S.SofIsMine = isMine

    local ancConn = nil
    if counter then
        ancConn = counter.AncestryChanged:Connect(function(_, parent)
            if not parent and (S.SofCounterRef == counter) then
                S.SofCounterRef = nil
                if os.clock() >= (S.SofExpiresAt or 0) then
                    self:FinishSof(token)
                end
                if ancConn then pcall(function() ancConn:Disconnect() end); ancConn = nil end
            end
        end)
    end

    task.spawn(function()
        local sofMode = (self.Config.Values and self.Config.Values.SofCounterMode) or "Fast"
        local isAccurate = (sofMode == "Accurate")
        local isFast = (not isAccurate)
        if not isMine and isAccurate then
            task.wait(0.20)
        end
        local startAt = os.clock()
        local hits = 0
        local lastNum = -1
        local lastHitAt = 0
        local stoppedAt34 = false
        local lp = self.Services.Players.LocalPlayer
        local ws = self.Services.Workspace

        while S.SofRunning and S.SofToken == token and hits < 400 and (os.clock() - startAt) < 12 do
            local nowTick = os.clock()
            local cRef = S.SofCounterRef
            if (not cRef) or (not cRef.Parent) then
                local ballsFolder = ws:FindFirstChild("Balls")
                if ballsFolder then
                    for _, ch in ipairs(ballsFolder:GetChildren()) do
                        local cc = ch:FindFirstChild("ComboCounter")
                        if cc then
                            cRef = cc
                            S.SofCounterRef = cc
                            break
                        end
                    end
                end
            end
            local hasCounter = cRef ~= nil and cRef.Parent ~= nil
            local char = lp and lp.Character
            local aliveFolder = ws:FindFirstChild("Alive")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local inMatch = char ~= nil and aliveFolder ~= nil and char:IsDescendantOf(aliveFolder) and hum ~= nil and hum.Health > 0
            if not inMatch then break end

            local pg = lp:FindFirstChild("PlayerGui")
            local furyTimer = pg and pg:FindFirstChild("FuryTimer")
            local timerOn = furyTimer ~= nil and furyTimer.Enabled == true
            local furyCatch = char:GetAttribute("FuryCatch") == true
            if hasCounter or furyCatch or timerOn then
                S.SofExpiresAt = math.max(S.SofExpiresAt or 0, nowTick + 0.8)
            end
            if (not hasCounter) and (not furyCatch) and (not timerOn) and nowTick > (S.SofExpiresAt or 0) then
                break
            end

            local num = S.SofComboNum
            if hasCounter then
                local lbl = cRef:FindFirstChild("TextLabel") or cRef:FindFirstChildWhichIsA("TextLabel", true)
                local txt = lbl and tostring(lbl.Text or "")
                local parsed = txt and tonumber(txt:match("%d+"))
                if parsed and (not num or parsed > num) then
                    num = parsed
                    S.SofComboNum = parsed
                end
            end

            local stopAt = isMine and 34 or 35
            if num and num >= stopAt then
                if isMine then stoppedAt34 = true end
                break
            end

            if isMine then
                local ab = char:FindFirstChild("Abilities")
                local sof = ab and ab:FindFirstChild("Slashes of Fury")
                if sof and not sof.Enabled then break end
            end

            local hrp = char:FindFirstChild("HumanoidRootPart")
            local activeBall = hrp and self:GetActiveBall(true, hrp.Position, lp.Name) or nil
            local pos = (activeBall and getBallPos(activeBall))
                or (hasCounter and cRef.Parent and getBallPos(cRef.Parent))
                or nil

            local shouldHit
            if not isAccurate then
                shouldHit = true
            elseif not isMine then
                shouldHit = (nowTick - lastHitAt) >= 0.14
            elseif num ~= nil and num > 0 then
                shouldHit = (num ~= lastNum and (nowTick - lastHitAt) >= 0.045) or (nowTick - lastHitAt) >= 0.14
            else
                shouldHit = (nowTick - lastHitAt) >= 0.14
            end

            if shouldHit then
                if num ~= nil then lastNum = num end
                lastHitAt = nowTick
                local burstCount = (isFast and (num or 0) < 33) and 2 or 1
                for _ = 1, burstCount do
                    if self.Parry and self.Parry.ResetCoreDebounce then
                        pcall(function() self.Parry:ResetCoreDebounce() end)
                    end
                    self:DoParry(pos, true)
                    hits = hits + 1
                end
            end

            if isAccurate and not isMine then
                task.wait(0.14)
            else
                self.Services.RunService.Heartbeat:Wait()
            end
        end

        if stoppedAt34 and S.SofRunning and S.SofToken == token then
            task.wait(isAccurate and 0.08 or 0.10)
            if S.SofRunning and S.SofToken == token then
                local char = lp and lp.Character
                local aliveFolder = ws:FindFirstChild("Alive")
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                local cStill = S.SofCounterRef and S.SofCounterRef.Parent ~= nil
                local curNum = S.SofComboNum or 0
                if cStill then
                    local lbl = S.SofCounterRef:FindFirstChild("TextLabel") or S.SofCounterRef:FindFirstChildWhichIsA("TextLabel", true)
                    local parsed = lbl and tonumber(tostring(lbl.Text or ""):match("%d+"))
                    if parsed and parsed > curNum then curNum = parsed end
                end
                if cStill and curNum == 34 and char and aliveFolder and char:IsDescendantOf(aliveFolder) and hum and hum.Health > 0 then
                    local hrp = char:FindFirstChild("HumanoidRootPart")
                    local activeBall = hrp and self:GetActiveBall(true, hrp.Position, lp.Name) or nil
                    local pos = (activeBall and getBallPos(activeBall))
                        or (S.SofCounterRef and S.SofCounterRef.Parent and getBallPos(S.SofCounterRef.Parent))
                        or nil
                    if self.Parry and self.Parry.ResetCoreDebounce then
                        pcall(function() self.Parry:ResetCoreDebounce() end)
                    end
                    self:DoParry(pos, true)
                end
                -- Wait for ComboCounter / FuryCatch to clear so FinishSof resets ball state right as the final ball launches
                local waitEnd = os.clock() + 0.28
                while S.SofRunning and S.SofToken == token and os.clock() < waitEnd do
                    local cNow = S.SofCounterRef and S.SofCounterRef.Parent ~= nil
                    local chNow = lp and lp.Character
                    local fcNow = chNow and chNow:GetAttribute("FuryCatch") == true
                    if (not cNow) and (not fcNow) then break end
                    self.Services.RunService.Heartbeat:Wait()
                end
            end
        end

        self:FinishSof(token)
        if ancConn then pcall(function() ancConn:Disconnect() end) end
    end)
end

function Hub:OnComboCounter(counter)
    if not counter or counter.Name ~= "ComboCounter" then return end
    local lp = self.Services.Players.LocalPlayer
    local char0 = lp and lp.Character
    local sof0 = char0 and char0:FindFirstChild("Abilities") and char0.Abilities:FindFirstChild("Slashes of Fury")
    local isMine = (sof0 ~= nil and sof0.Enabled == true) or (char0 ~= nil and char0:GetAttribute("FuryCatch") == true)
    local lbl = counter:FindFirstChild("TextLabel") or counter:FindFirstChildWhichIsA("TextLabel", true)
    local parsed = lbl and tonumber(tostring(lbl.Text or ""):match("%d+")) or 0
    self:StartSofLoop(isMine, counter, parsed)
end

function Hub:ResetBallState()
    local S = self.State
    S.ParriedCurrentTarget = false
    S.ClashHits = 0
    S.TargetFlipCount = 0
    S.RecentParries = 0
    S.InfinityBall = false
    S.SofRunning = false
    table.clear(S.BallPrevPos)
    table.clear(S.BallPrevVelDir)
    table.clear(S.BallLastParry)
    if S.BallState then
        for _, st in pairs(S.BallState) do
            if st.conns then
                for _, c in ipairs(st.conns) do pcall(function() c:Disconnect() end) end
                table.clear(st.conns)
            end
        end
        table.clear(S.BallState)
    end
end

function Hub:RecordSpamExchange()
    local S = self.State
    local now = os.clock()
    if (now - (S.LastExchangeRecord or 0)) < 0.03 then return end
    S.LastExchangeRecord = now
    if (S.RecentParries or 0) >= 7 then return end
    S.RecentParries = (S.RecentParries or 0) + 1
    task.delay(0.75, function()
        if (S.RecentParries or 0) > 0 then
            S.RecentParries = S.RecentParries - 1
        end
    end)
end

function Hub:GetSpamReach(rootPos, ballPos, ballVel, pingSec, enemyDist, extraReach)
    local speed = ballVel.Magnitude
    if speed < 1 then return 0 end
    -- Close-range clash reach: scales with ping and mildly with speed, capped at 32 studs (+ optional Titan bonus)
    local reach = math.clamp(20 + (pingSec or 0.06) * 50 + speed * 0.032, 20, 32) + (extraReach or 0)
    local ballDist = (rootPos - ballPos).Magnitude
    if enemyDist > reach or ballDist > (reach + 5) or ballDist < 0.001 then return 0 end
    return reach
end

function Hub:StepAutoSpam(now, root, ball, isLobbyBall, ballPos, ballVel, ping)
    local S, T = self.State, self.Config.Toggles
    local spamAllowed = (isLobbyBall and T.LobbySpam) or (not isLobbyBall and T.AutoSpam)
    if not spamAllowed then return false end
    if ball:GetAttribute("IsInTimeHoleAOE") == true then return false end
    local char = root.Parent
    if self:IsInfinityBlocking(char) or self:IsSlashesOfFuryBlocking(char) then return false end
    if char then
        if root:FindFirstChild("SingularityCape") or root:FindFirstChild("MaxShield") then return false end
    end

    if (now - S.LastClashTick) > 0.85 then S.ClashHits = 0 end
    if (now - S.LastFlipTick) > 0.85 then S.TargetFlipCount = 0 end

    local speed = ballVel.Magnitude
    if speed < 15 then return false end

    local lp = self.Services.Players.LocalPlayer
    local targeted = isBallTargetedAtMe(ball, lp)
    local targetName = getBallTarget(ball, lp)
    local myName = lp and lp.Name or ""
    local ballDist = (root.Position - ballPos).Magnitude

    if isLobbyBall then
        local minLobbySpeed = tonumber(self.Config.Values.LobbySpamSpeed) or 500
        if speed < minLobbySpeed then return false end
        local maxDist = math.clamp(22 + speed / 10, 22, 65)
        if ballDist > maxDist then return false end
        if not targeted and ballDist > 0.001 then
            local dot = ((root.Position - ballPos) / ballDist):Dot(ballVel / speed)
            if dot < -0.25 then return false end
        end
        S.LastSpamTime = now
        if self:DoParry(ballPos, true) then
            self:RecordSpamExchange()
        end
        return true
    end

    local enemy, enemyDist = self:GetNearestEnemy(root.Position)
    if not enemy then return false end

    if self:IsMyDribbleActive(char, now, ball) then
        return false
    end
    local dribbleSpam = T.DribbleCounter and (now < (S.DribbleUntil or 0) or ball:GetAttribute("DribbleActive") == true)
    if dribbleSpam and not targeted then
        return false
    end
    local titanSpam, titanSpamRad = self:GetTitanParryRadius(char)
    local titanExtra = titanSpam and math.clamp(titanSpamRad - 8.5, 16, 34) or 0
    local maxReach = math.clamp(20 + (ping or 0.06) * 50 + speed * 0.032, 20, 32) + titanExtra
    local reach = math.min(self:GetSpamReach(root.Position, ballPos, ballVel, ping, enemyDist, titanExtra), maxReach)
    if reach <= 0 then return false end

    if enemyDist > reach or ballDist > (reach + 5) then return false end

    -- Physical flight time gate: prevents wasting cooldown on slow balls at 20-32 studs while catching real fast clashes
    local effectiveDist = math.max(0, enemyDist - titanExtra)
    local exchangeTime = effectiveDist / math.max(speed, 1)
    local maxExchangeTime = math.clamp((ping or 0.06) * 1.7 + 0.19, 0.20, 0.38)
    if effectiveDist > 16 and exchangeTime > maxExchangeTime then
        return false
    end

    local enemyModel = enemy.Parent
    local enemyName = enemyModel and enemyModel.Name or enemy.Name
    local enemyPlr = enemyModel and self.Services.Players:GetPlayerFromCharacter(enemyModel)
    local isEnemyTarget = (targetName == enemyName)
        or (enemyPlr ~= nil and (targetName == enemyPlr.Name or targetName == enemyPlr.DisplayName or targetName == tostring(enemyPlr.UserId)))
    if targetName ~= "" and (not targeted) and (not isEnemyTarget) then
        return false
    end

    local recentFlip = (now - (S.LastFlipTick or 0)) <= 0.45
    local prevWasEnemy = (S.PrevTargetName1 == enemyName)
        or (enemyPlr ~= nil and (S.PrevTargetName1 == enemyPlr.Name or S.PrevTargetName1 == enemyPlr.DisplayName or S.PrevTargetName1 == tostring(enemyPlr.UserId)))
    local prevWasMe = (S.PrevTargetName1 == myName)
        or (lp ~= nil and (S.PrevTargetName1 == lp.DisplayName or S.PrevTargetName1 == tostring(lp.UserId)))
    local bounceBack = (S.RecentParries or 0) >= 1 and targeted and recentFlip
        and (now - (S.LastParryTime or 0)) <= 0.50 and prevWasEnemy
    local rapidCloseExchange = (S.TargetFlipCount or 0) >= 2
        and (now - (S.LastFlipTick or 0)) <= 0.42
        and (prevWasEnemy or prevWasMe)
        and (targeted or isEnemyTarget)
    local clashHold = (now - (S.LastSpamTime or 0)) <= 0.28
        and (targeted or isEnemyTarget)
        and recentFlip
    local inMyExchange = ((S.RecentParries or 0) >= 2 and (targeted or isEnemyTarget))
        or bounceBack
        or rapidCloseExchange
        or clashHold
    if not inMyExchange then
        return false
    end

    if self.Parry and self.Parry.ResetCoreDebounce then
        pcall(function() self.Parry:ResetCoreDebounce() end)
    end
    S.LastSpamTime = now
    self:DoParry(ballPos, true)
    return true
end

function Hub:IsParryOnCooldown(ping)
    local lp = self.Services.Players.LocalPlayer
    local pg = lp and lp:FindFirstChild("PlayerGui")
    local hb = pg and pg:FindFirstChild("Hotbar")
    local blk = hb and hb:FindFirstChild("Block")
    local grad = blk and blk:FindFirstChild("UIGradient")
    if grad and grad:IsA("UIGradient") then
        return grad.Offset.Y < 0.45
    end
    local S = self.State
    return (S.RecentParries or 0) > 0 and (os.clock() - (S.LastParryTime or 0)) < (0.5 + math.min(ping or 0.08, 0.5))
end

function Hub:CanCastAbility(char)
    if not char then return false end
    local ws = self.Services.Workspace
    local alive = ws:FindFirstChild("Alive")
    if not (alive and char:IsDescendantOf(alive)) then return false end
    local root = char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
    if not root or root:FindFirstChild("SingularityCape") or root:FindFirstChild("MaxShield") then return false end
    if self:IsInfinityBlocking(char) or self:IsSlashesOfFuryBlocking(char) then return false end
    if isAbilityDurationActive(char) then return false end
    local cdExp = char:GetAttribute("CooldownExpiration")
    if type(cdExp) == "number" and cdExp > ws:GetServerTimeNow() then return false end
    local lp = self.Services.Players.LocalPlayer
    local pg = lp and lp:FindFirstChild("PlayerGui")
    local hb = pg and pg:FindFirstChild("Hotbar")
    local abSlot = hb and hb:FindFirstChild("Ability")
    local grad = abSlot and abSlot:FindFirstChild("UIGradient")
    if grad and grad:IsA("UIGradient") and grad.Offset.Y < 0.98 then
        return false
    end
    return true
end

function Hub:TryAutoAbility(now, root, ball, isLobbyBall, ballPos, ballVel, ping, window, emergency, tti, distance)
    local S, T, V = self.State, self.Config.Toggles, self.Config.Values
    if isLobbyBall or not (T.AutoAbility or T.CooldownProt) then return false end
    if (now - (S.LastParryTime or 0)) <= 0.25 or (now - (S.LastAbilityTick or 0)) <= 0.6 then return false end
    local char = root.Parent
    if not self:CanCastAbility(char) then return false end
    local parryDown = self:IsParryOnCooldown(ping)
    local speed = ballVel.Magnitude
    local shouldCast = (T.CooldownProt and parryDown) or (T.AutoAbility and speed >= (V.AutoAbilityMinSpeed or 0))
    if not shouldCast then return false end
    if tti > window * 1.15 and distance > emergency * 1.15 then return false end
    local remotes = self.Services.ReplicatedStorage:FindFirstChild("Remotes")
    local btnPress = remotes and remotes:FindFirstChild("AbilityButtonPress")
    if btnPress and btnPress:IsA("BindableEvent") then
        btnPress:Fire()
        S.LastAbilityTick = now
        local st = self:GetBallState(ball)
        st.lastParry = now
        st.parried = true
        st.token = (st.token or 0) + 1
        local tok = st.token
        task.delay(0.45, function()
            if st.token == tok then st.parried = false end
        end)
        return true
    end
    return false
end

function Hub:GetTitanParryRadius(char)
    if not (self.Config.Toggles.TitanDetect and char) then
        return false, 0
    end
    -- Real character scale: char:GetScale() == 2 in Titan (ScaleModifiersServerValue=1 + ScaleModifiersServerOffset=1)
    local scale = nil
    if char.GetScale then
        local ok, sc = pcall(function() return char:GetScale() end)
        if ok and type(sc) == "number" and sc > 0 then scale = sc end
    end
    if not scale then
        local baseSc = tonumber(char:GetAttribute("ScaleModifiersServerValue")) or tonumber(char:GetAttribute("ScaleModifiersClientValue")) or 1
        local offSc = tonumber(char:GetAttribute("ScaleModifiersServerOffset")) or tonumber(char:GetAttribute("ScaleModifiersClientOffset")) or 0
        scale = baseSc + offSc
    end
    -- Direct Titan Blade Parry sphere (created at 37.5 studs before scale +1 -> 75 studs diameter = 37.5 radius)
    local parryPart = char:FindFirstChild("Parry")
    if parryPart and parryPart:IsA("BasePart") and parryPart.Size.X > 15 then
        local r = parryPart.Size.X * 0.5
        -- If server hasn't scaled the welded sphere or scaled it to 75, guarantee at least 37.5 studs max radius
        return true, math.max(r, 18.75 * math.max(scale, 2))
    end
    local lp = self.Services.Players.LocalPlayer
    local ab = char:FindFirstChild("Abilities")
    local hasTitanAb = ab and ab:FindFirstChild("Titan Blade") ~= nil
    local colliders = char:FindFirstChild("Colliders")
    local colParry = colliders and colliders:FindFirstChild("Parry")
    local colScaled = colParry and colParry:IsA("BasePart") and colParry.Size.X >= 24
    local isTitanAttr = char:GetAttribute("OriginalSword") ~= nil
        or char:GetAttribute("CurrentlyEquippedSword") == "Titan Blade"
        or (tonumber(char:GetAttribute("TitanBladeParriesLeft")) or 0) > 0
        or (char:GetAttribute("Ability") == "Titan Blade" and char:GetAttribute("AbilityActive") == true)
        or char:GetAttribute("InTitanBlade") == true
        or char:GetAttribute("TitanBlade") == true
        or (hasTitanAb and (scale >= 1.35 or colScaled))
        or (lp ~= nil and char == lp.Character and (lp:GetAttribute("InTitanBlade") == true or lp:GetAttribute("TitanBlade") == true))
    if isTitanAttr then
        -- Measured from ReplicatedStorage.Shared.Abilities["Titan Blade"]: Part Size=37.5 + ScaleModifier(+1 => scale=2 => 75 diameter => 37.5 radius)
        return true, math.max(37.5, 18.75 * math.max(scale, 2))
    end
    return false, 0
end

function Hub:ApplyTitanTiming(char, speed, window, emergency)
    local active, titanRad = self:GetTitanParryRadius(char)
    if not active then
        return window, emergency, false, 0
    end
    -- Normal Colliders.Parry is 17 studs diameter (8.5 radius); Titan sphere is 37.5+ radius (+29 studs reach)
    local extraDist = math.max(titanRad - 8.5, 29)
    local nextEmergency = math.max((emergency or 11) + extraDist, titanRad + 4)
    local nextWindow = (window or 0.15) + math.clamp(extraDist / math.max(speed or 60, 40), 0.10, 1.15)
    return nextWindow, nextEmergency, true, titanRad
end

-- One frame of auto parry for a ball targeting us. Returns the status text.
function Hub:StepParry(now, root, ball, isLobbyBall, ballPos, ballVel, ping, window, emergency, clashRange, minSpamSpeed, curveThresh, ballAccel, turnRate)
    local S, T = self.State, self.Config.Toggles
    local parryAllowed = (isLobbyBall and T.LobbyParry) or (not isLobbyBall and T.AutoParry)
    if not parryAllowed then return "WAITING" end

    local char = root.Parent
    if self:IsInfinityBlocking(char) then return "INFINITY" end
    if self:IsSlashesOfFuryBlocking(char) then return "SLASHES OF FURY" end
    if char and (root:FindFirstChild("SingularityCape") or root:FindFirstChild("MaxShield")) then
        return "SHIELD"
    end

    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local moveVec = nil
    if hum and hum.MoveDirection.Magnitude > 0.05 then
        local moveSpd = math.max(hum.WalkSpeed or 36, root.AssemblyLinearVelocity.Magnitude, 36)
        moveVec = hum.MoveDirection.Unit * moveSpd
    end

    local tti, distance, align, awaySpeed, moveTowards = Engine.TimeToImpact(
        ballPos, ballVel, root.Position, root.AssemblyLinearVelocity, ballAccel, turnRate, moveVec
    )
    local speed = ballVel.Magnitude
    if awaySpeed and awaySpeed > 4 and (align or 1) > 0.22 then
        S.FleeUntil = now + 0.60
    end
    local reversalRush = (now < (S.FleeUntil or 0)) and ((moveTowards or 0) > 6 or (awaySpeed or 0) < -2)
    if reversalRush then
        local rushSpeed = math.max(moveTowards or 0, -(awaySpeed or 0), 22)
        window = window * 1.20
        emergency = emergency + math.clamp(rushSpeed * ((ping or 0.08) + 0.06), 3, 7)
    elseif awaySpeed and awaySpeed > 2.5 and (align or 1) >= 0.22 then
        window = window * 1.14
        emergency = emergency + math.clamp(awaySpeed * ((ping or 0.08) * 1.25 + 0.12), 4, 9)
    end
    local heightDiff = ballPos.Y - root.Position.Y
    if heightDiff > 8 and distance > 14 then
        local highScale = (speed > 180 and (align or 1) >= 0.78) and 0.92 or 0.76
        window = window * highScale
        emergency = math.max(9, emergency * highScale)
    elseif speed > 10 and speed <= 140 and (ballVel.Y / speed) > 0.35 and distance > 11 then
        window = window * 0.65
        emergency = math.max(9, emergency * 0.62)
    end
    if turnRate and turnRate > 2.2 and distance > 14 and (align or 1) < 0.88 then
        window = window * 0.85
    end
    if T.InfCounter and not self:IsInfinityBlocking(char) and ball:FindFirstChild("WEMAZOOKIEGO", true) and speed < 25 and distance > 14 then
        return "INFINITY HOLD"
    end
    local postSof = (now - (S.LastSofEndedAt or 0)) < 2.0
    local postInf = T.InfCounter and now < (S.PostInfUntil or 0)
    local phantomActive = T.PhantomCounter and now < (S.PhantomUntil or 0)
    local singularityActive = T.SingularityCounter and now < (S.SingularityUntil or 0)
    local aeroBallVfx = T.AeroCounter and (ball:GetAttribute("AeroDynamicSlash") == true or ball:GetAttribute("AerodynamicSlash") == true or ball:FindFirstChild("Wind1", true) ~= nil)
    local aeroTornadoAlive = T.AeroCounter and S.AeroTornadoInst ~= nil and S.AeroTornadoInst.Parent ~= nil
    local aeroActive = T.AeroCounter and (now < (S.AeroUntil or 0) or aeroTornadoAlive or aeroBallVfx)
    local myDribble = self:IsMyDribbleActive(char, now, ball)
    local myTsunami = self:IsMyTsunamiActive(char, now)
    local radVel = 0
    if distance > 0.001 then
        radVel = ballVel:Dot((root.Position - ballPos) / distance)
    end
    if aeroActive and heightDiff > 10 and (ballVel.Y > -5 or distance > 28) and radVel < 65 then
        return "AERO TORNADO"
    end
    if T.DribbleDetect and now < (S.MyDribbleBlockUntil or 0) then
        local castElapsed = now - (S.MyDribbleCastAt or 0)
        if castElapsed >= 0.14 and radVel < -8 and (align or 1) < -0.10 then
            S.MyDribbleBlockUntil = 0
        else
            return "DRIBBLE (HOLD)"
        end
    end
    local enemyDribble = T.DribbleCounter and (not myDribble) and (now < (S.DribbleUntil or 0) or ball:GetAttribute("DribbleActive") == true)
    local ballTeleported = (phantomActive or singularityActive) and (now - (S.BallTeleportAt or 0)) < 0.35
    local singBurst = singularityActive and (speed > 135 or ballTeleported or (now - (S.LastFlipTick or 0)) < 0.25)
    local aeroBurst = aeroActive and (ballVel.Y <= -5 or radVel >= 65 or speed >= 170)
    local fastCounter = postSof or postInf or phantomActive or singBurst or aeroBurst or enemyDribble or reversalRush
    if postSof then
        window = window * 1.32
        emergency = math.max(emergency * 1.30, 22)
    elseif postInf then
        window = window * 1.25
        emergency = emergency * 1.25
    elseif phantomActive or singBurst then
        window = window * 1.42
        emergency = emergency * 1.42
        if ballTeleported then
            emergency = math.max(emergency, 32)
        end
    elseif aeroActive then
        window = window * 1.45
        emergency = math.max(emergency * 1.42, (ballVel.Y < -25 or speed >= 180) and 34 or 26)
    elseif enemyDribble then
        window = window * 1.15
        emergency = math.max(emergency * 1.12, 16)
    end

    local titanActive, titanRad = false, 0
    window, emergency, titanActive, titanRad = self:ApplyTitanTiming(char, speed, window, emergency)

    if ball:GetAttribute("IsInTimeHoleAOE") == true then return "TIME HOLE" end
    local st = self:GetBallState(ball)
    if (myDribble or enemyDribble) and st.parried then
        if st.dribbleMinDist == nil or distance < st.dribbleMinDist then
            st.dribbleMinDist = distance
        end
        if (radVel < -10 and (align or 1) < -0.10) or (distance > (st.dribbleMinDist + 7) and (align or 1) < 0.20) then
            st.dribbleAway = true
        end
        local dtParry = now - (st.lastParry or 0)
        local minReboundCd = speed > 250 and 0.09 or 0.14
        if st.dribbleAway and dtParry >= minReboundCd and radVel > 8 and (align or 0) >= 0.30 then
            st.parried = false
            st.dribbleAway = false
            st.dribbleRebound = true
            st.dribbleMinDist = distance
            st.token = st.token + 1
        end
    end
    if myTsunami and st.parried then
        if radVel < -8 or (align or 1) < -0.10 then
            st.myTsunamiAway = true
        end
        local dtParry = now - (st.lastParry or 0)
        if st.myTsunamiAway and dtParry >= 0.06 and radVel > 8 and (align or 0) >= 0.35 then
            st.parried = false
            st.myTsunamiAway = false
            st.retargeted = true
            st.token = st.token + 1
        end
    end
    local isDribbleRebound = (myDribble or enemyDribble) and st.dribbleRebound == true
    if isDribbleRebound then
        local wMul = speed > 200 and 1.35 or 1.20
        local eMul = speed > 200 and 1.25 or 1.12
        window = window * wMul
        emergency = emergency * eMul
    end
    local closeRange = (distance <= emergency) or (tti <= window * 0.65)
    local freshRetarget = st.retargeted == true
    local justRetargeted = (now - (st.retargetedAt or 0)) <= 0.18
    local directTTI = distance / math.max(speed, 45)
    local suddenCloseRedirect = justRetargeted
        and (distance <= math.max(emergency * 1.35, 26) or directTTI <= window * 1.10)
    local ultraFast = speed >= 300 and ((align or 0) >= 0.58 or distance <= 13)
    local minGlobalCd = (freshRetarget or closeRange or suddenCloseRedirect or ultraFast) and 0.02 or (speed > 350 and 0.025 or (speed > 180 and 0.035 or (speed > 110 and 0.05 or 0.07)))
    local minBallCd = (freshRetarget or closeRange or suddenCloseRedirect or ultraFast) and 0.03 or (speed > 350 and 0.06 or (speed > 180 and 0.09 or (speed > 110 and 0.13 or 0.17)))
    local dtLastParry = now - (st.lastParry or 0)
    local dtGlobalParry = now - (S.LastParryTime or 0)
    local antiDoubleGap = (freshRetarget or closeRange or suddenCloseRedirect or ultraFast)
        and (dtLastParry >= 0.025 and dtGlobalParry >= 0.02)
        or (dtLastParry >= 0.055 and dtGlobalParry >= 0.04)
    local canAttempt = not st.parried
        and (postSof or suddenCloseRedirect or (antiDoubleGap and (fastCounter or ultraFast or isDribbleRebound or (dtGlobalParry >= minGlobalCd and dtLastParry >= minBallCd))))
    if (myDribble or enemyDribble) and (not isDribbleRebound) and (dtLastParry < 0.12 or dtGlobalParry < 0.08) then
        canAttempt = false
    end
    if myDribble and ((align or 0) < 0.25 or radVel <= 4) then
        canAttempt = false
    end
    if myTsunami and ((align or 0) < 0.25 or radVel <= 4) then
        canAttempt = false
    end
    local myTsunamiReturn = myTsunami and radVel > 20 and (align or 0) >= 0.45
    local curvedAway = (not fastCounter) and (not suddenCloseRedirect) and (not ultraFast) and (not myDribble) and (not myTsunamiReturn) and not (titanActive and distance <= (titanRad + 2))
        and self:IsCurvedAway(ball, ballPos, ballVel, root.Position, curveThresh, emergency, ping, S.FrameSmooth, awaySpeed)
    if not st.parried and not curvedAway and self:TryAutoAbility(now, root, ball, isLobbyBall, ballPos, ballVel, ping, window, emergency, tti, distance) then
        return "ABILITY"
    end
    local emergencyHit = (distance <= 13) or (distance <= emergency and ((align or 0) >= 0.52 or suddenCloseRedirect or titanActive))
    local inImpactWindow = (tti <= window) or emergencyHit or (suddenCloseRedirect and directTTI <= window * 1.05)
    if canAttempt
        and not curvedAway
        and inImpactWindow then
        if (postSof or freshRetarget or closeRange or suddenCloseRedirect or ultraFast or (dtLastParry >= 0.06 and (fastCounter or myTsunamiReturn or (myDribble and st.dribbleRebound) or titanActive or speed > 140 or (awaySpeed and awaySpeed > 3)))) and self.Parry and self.Parry.ResetCoreDebounce then
            pcall(function() self.Parry:ResetCoreDebounce() end)
        end
        local parryFired = self:DoParry(ballPos)
        if parryFired then
        local fireTime = os.clock()
        S.LastParryTime = fireTime
        S.BallLastParry[ball] = fireTime
        S.ParriedCurrentTarget = true
        st.lastParry = fireTime
        st.parried = true
        st.retargeted = false
        st.dribbleAway = false
        st.dribbleRebound = false
        st.myTsunamiAway = false
        st.dribbleMinDist = distance
        st.token = st.token + 1
        local token = st.token
        local resetDelay = myTsunami and 0.30 or (myDribble and 0.75 or (enemyDribble and 0.55 or math.max(window + (ping or 0.08) + 0.35, 0.75)))
        task.delay(resetDelay, function()
            if st.token == token then
                st.parried = false
            end
        end)
        end
    end
    if myDribble then
        return "DRIBBLE"
    end
    if myTsunami then
        return "TSUNAMI"
    end
    if titanActive then
        return "TITAN"
    end
    return isLobbyBall and "TARGET (LOBBY)" or "TARGET"
end

function Hub:StartBladeEngine()
    local Players = self.Services.Players
    local RunService = self.Services.RunService
    local UIS = self.Services.UserInputService
    local LocalPlayer = Players.LocalPlayer
    local S, T = self.State, self.Config.Toggles

    S.BallPrevPos = setmetatable({}, { __mode = "k" })
    S.BallPrevVel = setmetatable({}, { __mode = "k" })
    S.BallPrevVelDir = setmetatable({}, { __mode = "k" })
    S.BallLastParry = setmetatable({}, { __mode = "k" })
    S.BallState = setmetatable({}, { __mode = "k" })
    S.TargetWatchBalls = setmetatable({}, { __mode = "k" })
    S.LastParryTime, S.LastSpamTime = 0, 0
    S.ParriedCurrentTarget = false
    S.LastTargetName = ""
    S.ClashHits, S.LastClashTick = 0, 0
    S.TargetFlipCount, S.LastFlipTick = 0, 0
    S.RecentParries = 0
    S.FrameSmooth, S.FpsSmooth = 1 / 60, 60
    S.LastFrameTick = os.clock()
    S.StatusText = "IDLE"
    S.BallSpeed = 0
    S.ParriesSent, S.ParriesConfirmed = 0, 0
    T.ManualSpam = false -- never restored from config

    local function track(conn)
        table.insert(S.Connections, conn)
        return conn
    end

    local function trackBall(st, conn)
        st.conns = st.conns or {}
        table.insert(st.conns, conn)
        return conn
    end

    pcall(function() self:EnsureAbilityMeta() end)
    self.Parry:Resolve(true)
    if self.Config.Values.ParryMethod == "Remote v2" then
        self.Parry:ResolveV2(true)
    end

    -- Incoming confirmation only (OnClientEvent); nothing outgoing is hooked.
    local remotes = self.Services.ReplicatedStorage:FindFirstChild("Remotes")
    local parrySuccess = remotes and remotes:FindFirstChild("ParrySuccess")
    local parrySuccessAll = remotes and remotes:FindFirstChild("ParrySuccessAll")
    local infBallRem = remotes and remotes:FindFirstChild("InfinityBall")
    local abRep = remotes and remotes:FindFirstChild("AbilityReplication")
    local activateAbRem = remotes and remotes:FindFirstChild("ActivateAbility")
    local dribbleRem = remotes and remotes:FindFirstChild("PlrDribbled")
    local phantomRem = remotes and remotes:FindFirstChild("Phantom")
    local singRem = remotes and remotes:FindFirstChild("PlrEventSingularity")
    S.AbilityCasts = S.AbilityCasts or setmetatable({}, { __mode = "k" })
    local function armMyDribbleBlock()
        local now = os.clock()
        S.MyDribbleUntil = math.max(S.MyDribbleUntil or 0, now + 3.2)
        S.MyDribbleAwaySince = nil
        if (now - (S.MyDribbleLastSuccess or 0)) > 0.35 and (now - (S.MyDribbleCastAt or 0)) > 0.25 then
            S.MyDribbleCastAt = now
            S.MyDribbleBlockUntil = now + 1.0
        end
    end
    local function triggerMyDribbleHold()
        if not T.DribbleDetect then return end
        local now = os.clock()
        if (now - (S.MyDribbleLastSuccess or 0)) < 0.45 then return end
        local root, inMatch = self:GetLocalRoot()
        local char = root and root.Parent
        local dr = char and char:FindFirstChild("Abilities") and char.Abilities:FindFirstChild("Dribble")
        if not (inMatch and dr and dr.Enabled == true) then return end
        local pg = LocalPlayer:FindFirstChild("PlayerGui")
        local hb = pg and pg:FindFirstChild("Hotbar")
        local ab = hb and hb:FindFirstChild("Ability")
        local red = ab and ab:FindFirstChild("Red")
        if red and red.Visible then return end
        local ready = ab and ab:FindFirstChild("ready")
        local counts = ready and ready:FindFirstChild("counts")
        local cur = counts and tonumber(counts.Text)
        if cur ~= nil and cur <= 0 then return end
        S.MyDribbleCastAt = now
        S.MyDribbleBlockUntil = now + 1.0
        S.MyDribbleUntil = math.max(S.MyDribbleUntil or 0, now + 3.2)
        S.MyDribbleAwaySince = nil
    end
    local abBtnPress = remotes and remotes:FindFirstChild("AbilityButtonPress")
    if abBtnPress and abBtnPress:IsA("BindableEvent") then
        track(abBtnPress.Event:Connect(triggerMyDribbleHold))
    end
    local settingsCtrl = nil
    pcall(function()
        local ctrl = self.Services.ReplicatedStorage:FindFirstChild("Controllers")
        local sc = ctrl and ctrl:FindFirstChild("SettingsController")
        if sc then settingsCtrl = require(sc) end
    end)
    track(UIS.InputBegan:Connect(function(input, gp)
        if gp or not T.DribbleDetect or UIS:GetFocusedTextBox() then return end
        if settingsCtrl and type(settingsCtrl.UseBind) == "function" then
            local ok, used = pcall(function() return settingsCtrl:UseBind(input, "Ability") end)
            if ok and used then triggerMyDribbleHold() end
        end
    end))
    local function bindDribbleCounts()
        local pg = LocalPlayer:FindFirstChild("PlayerGui")
        local hb = pg and pg:FindFirstChild("Hotbar")
        local ab = hb and hb:FindFirstChild("Ability")
        local ready = ab and ab:FindFirstChild("ready")
        local counts = ready and ready:FindFirstChild("counts")
        if not (counts and counts:IsA("TextLabel")) then return end
        if S.DribbleCountsRef == counts then return end
        S.DribbleCountsRef = counts
        S.DribbleCountsPrev = tonumber(counts.Text)
        track(counts:GetPropertyChangedSignal("Text"):Connect(function()
            local cur = tonumber(counts.Text)
            local prev = S.DribbleCountsPrev
            S.DribbleCountsPrev = cur
            if not T.DribbleDetect then return end
            if cur and prev and cur < prev then
                local root, inMatch = self:GetLocalRoot()
                local char = root and root.Parent
                local dr = char and char:FindFirstChild("Abilities") and char.Abilities:FindFirstChild("Dribble")
                if inMatch and dr and dr.Enabled == true then
                    local now = os.clock()
                    if (now - (S.MyDribbleLastSuccess or 0)) > 0.35 then
                        S.MyDribbleCastAt = now
                        S.MyDribbleBlockUntil = now + 1.0
                    end
                    S.MyDribbleUntil = math.max(S.MyDribbleUntil or 0, now + 3.2)
                    S.MyDribbleAwaySince = nil
                end
            end
        end))
    end
    bindDribbleCounts()
    local function primeCounterBall(duration, stateField)
        if stateField == "MyDribbleUntil" then
            armMyDribbleBlock()
            return
        end
        S[stateField] = math.max(S[stateField] or 0, os.clock() + duration)
        if stateField == "DribbleUntil" then
            return
        end
        local root, inMatch = self:GetLocalRoot()
        local activeBall = root and inMatch and self:GetActiveBall(inMatch, root.Position, LocalPlayer.Name) or nil
        if activeBall and isBallTargetedAtMe(activeBall, LocalPlayer) then
            local st = self:GetBallState(activeBall)
            if (os.clock() - (st.lastParry or 0)) >= 0.18 then
                st.parried = false
                st.lastParry = 0
                st.token = (st.token or 0) + 1
                if self.Parry and self.Parry.ResetCoreDebounce then
                    pcall(function() self.Parry:ResetCoreDebounce() end)
                end
            end
        end
    end
    if activateAbRem and activateAbRem:IsA("RemoteEvent") then
        track(activateAbRem.OnClientEvent:Connect(function(casterChar)
            if typeof(casterChar) ~= "Instance" then return end
            local abAttr = casterChar:GetAttribute("Ability")
            local plr = self.Services.Players:GetPlayerFromCharacter(casterChar)
            if (type(abAttr) ~= "string" or abAttr == "") and plr then
                abAttr = plr:GetAttribute("CurrentlyEquippedAbility") or plr:GetAttribute("EquippedAbility")
            end
            S.AbilityCasts[casterChar] = {
                at = self.Services.Workspace:GetServerTimeNow(),
                name = abAttr,
            }
            if abAttr == "Pulse" then
                local upg = plr and plr:FindFirstChild("Upgrades")
                local uVal = upg and upg:FindFirstChild("Pulse")
                local lvl = uVal and tonumber(uVal.Value) or 0
                local pDur = 10 + 3 * lvl
                S.PulseCaster = casterChar
                S.PulseDur = pDur
                S.PulseUntil = self.Services.Workspace:GetServerTimeNow() + pDur
            elseif abAttr == "Absolute Confidence" then
                local upg = plr and plr:FindFirstChild("Upgrades")
                local uVal = upg and upg:FindFirstChild("Absolute Confidence")
                local lvl = uVal and tonumber(uVal.Value) or 0
                local acDur = lvl >= 2 and 12 or 7
                S.AbsConfCaster = casterChar
                S.AbsConfDur = acDur
                S.AbsConfUntil = self.Services.Workspace:GetServerTimeNow() + acDur
            end
            if casterChar == LocalPlayer.Character and abAttr == "Dribble" and T.DribbleDetect then
                primeCounterBall(3.2, "MyDribbleUntil")
            elseif casterChar ~= LocalPlayer.Character and type(abAttr) == "string" then
                if T.DribbleCounter and abAttr == "Dribble" then
                    primeCounterBall(3.2, "DribbleUntil")
                elseif T.PhantomCounter and abAttr == "Phantom" then
                    primeCounterBall(1.6, "PhantomUntil")
                elseif T.SingularityCounter and abAttr == "Singularity" then
                    primeCounterBall(4.5, "SingularityUntil")
                elseif T.AeroCounter and abAttr == "Aerodynamic Slash" then
                    primeCounterBall(4.5, "AeroUntil")
                end
            end
        end))
    end
    if dribbleRem and dribbleRem:IsA("RemoteEvent") then
        track(dribbleRem.OnClientEvent:Connect(function(casterChar)
            if typeof(casterChar) == "Instance" and casterChar ~= LocalPlayer.Character then
                S.AbilityCasts[casterChar] = {
                    at = self.Services.Workspace:GetServerTimeNow(),
                    name = "Dribble",
                }
            end
            if T.DribbleDetect and casterChar == LocalPlayer.Character then
                primeCounterBall(3.2, "MyDribbleUntil")
            elseif T.DribbleCounter and casterChar ~= LocalPlayer.Character then
                primeCounterBall(3.2, "DribbleUntil")
            end
        end))
    end
    if phantomRem and phantomRem:IsA("RemoteEvent") then
        track(phantomRem.OnClientEvent:Connect(function()
            if T.PhantomCounter then primeCounterBall(1.6, "PhantomUntil") end
        end))
    end
    if singRem and singRem:IsA("RemoteEvent") then
        track(singRem.OnClientEvent:Connect(function()
            if T.SingularityCounter then primeCounterBall(4.5, "SingularityUntil") end
        end))
    end
    local runtimeFolder = self.Services.Workspace:FindFirstChild("Runtime")
    if runtimeFolder then
        track(runtimeFolder.ChildAdded:Connect(function(child)
            local cname = child.Name
            if T.AeroCounter and cname == "Tornado" then
                S.AeroTornadoInst = child
                primeCounterBall(4.5, "AeroUntil")
                return
            end
            if not T.PhantomCounter then return end
            if cname ~= "transmissionpart" and cname ~= "maxTransmission" then return end
            task.defer(function()
                local root = self:GetLocalRoot()
                if not (root and child.Parent) then return end
                local cpos = child:IsA("BasePart") and child.Position or (child:IsA("Model") and child:GetPivot().Position) or nil
                if cpos and (cpos - root.Position).Magnitude <= 38 then
                    primeCounterBall(1.6, "PhantomUntil")
                end
            end)
        end))
    end
    local aeroNetFolder = self.Services.ReplicatedStorage:FindFirstChild("Packages")
    aeroNetFolder = aeroNetFolder and aeroNetFolder:FindFirstChild("_Index")
    aeroNetFolder = aeroNetFolder and aeroNetFolder:FindFirstChild("sleitnick_net@0.1.0")
    aeroNetFolder = aeroNetFolder and aeroNetFolder:FindFirstChild("net")
    local aeroRem = aeroNetFolder and aeroNetFolder:FindFirstChild("RE/AerodynamicSlashEvent")
    if aeroRem and aeroRem:IsA("RemoteEvent") then
        track(aeroRem.OnClientEvent:Connect(function()
            if T.AeroCounter then primeCounterBall(4.5, "AeroUntil") end
        end))
    end
    if infBallRem and infBallRem:IsA("RemoteEvent") then
        track(infBallRem.OnClientEvent:Connect(function(...)
            local n = select("#", ...)
            local active = n >= 2 and select(2, ...) or select(1, ...)
            S.InfinityBall = (active == true)
        end))
    end
    local function onEnemyInfinityRelease(b)
        if not T.InfCounter then return end
        local root = self:GetLocalRoot()
        local char = root and root.Parent
        if self:IsInfinityBlocking(char) then return end
        S.PostInfUntil = os.clock() + 0.65
        S.LastParryTime = 0
        local st = self:GetBallState(b)
        st.parried = false
        st.lastParry = 0
        st.token = (st.token or 0) + 1
        if self.Parry and self.Parry.ResetCoreDebounce then
            pcall(function() self.Parry:ResetCoreDebounce() end)
        end
    end
    local function hookBallInstance(b)
        if not b then return end
        local st = self:GetBallState(b)
        if st.hooked then return end
        st.hooked = true
        if b.FindFirstChild then
            local cc = b:FindFirstChild("ComboCounter")
            if cc then self:OnComboCounter(cc) end
            trackBall(st, b.ChildAdded:Connect(function(ch)
                if ch.Name == "ComboCounter" then self:OnComboCounter(ch) end
            end))
            trackBall(st, b.DescendantAdded:Connect(function(d)
                if d.Name == "ZOOKIEZA" then onEnemyInfinityRelease(b) end
            end))
            trackBall(st, b.DescendantRemoving:Connect(function(d)
                if d.Name == "WEMAZOOKIEGO" then onEnemyInfinityRelease(b) end
            end))
            trackBall(st, b.AncestryChanged:Connect(function(_, parent)
                if not parent and st.conns then
                    for _, c in ipairs(st.conns) do pcall(function() c:Disconnect() end) end
                    table.clear(st.conns)
                end
            end))
        end
    end
    for _, folderName in ipairs({ "Balls", "TrainingBalls" }) do
        local f = self.Services.Workspace:FindFirstChild(folderName)
        if f then
            for _, b in ipairs(f:GetChildren()) do hookBallInstance(b) end
            track(f.ChildAdded:Connect(hookBallInstance))
        end
    end
    if T.NoExplosion or T.NoParryFX then
        self:SetupEffectSuppressors()
        self:SweepExistingEffects()
    end
    if T.FPSBoost then
        self:ApplyFPSBoost(true)
    end
    self:UpdateTopLeftHUD()

    -- Native Slashes of Fury watchers (100% safe Roblox instance/attribute/GUI signals; no sleitnick_net decoy remotes!)
    local ballsWatch = self.Services.Workspace:FindFirstChild("Balls")
    if ballsWatch then
        track(ballsWatch.DescendantAdded:Connect(function(d)
            if d.Name == "ComboCounter" then
                self:OnComboCounter(d)
            end
        end))
    end
    local function bindFuryTimer(ft)
        if not (ft and ft:IsA("ScreenGui")) then return end
        if S.FuryTimerBound == ft then return end
        S.FuryTimerBound = ft
        track(ft:GetPropertyChangedSignal("Enabled"):Connect(function()
            if ft.Enabled and T.SofDetect then
                self:StartSofLoop(true, nil, 0)
            elseif (not ft.Enabled) and S.SofRunning and S.SofIsMine then
                local ch = LocalPlayer.Character
                if not (ch and ch:GetAttribute("FuryCatch") == true) then
                    self:FinishSof()
                end
            end
        end))
    end
    local pgInit = LocalPlayer:FindFirstChild("PlayerGui")
    if pgInit then
        bindFuryTimer(pgInit:FindFirstChild("FuryTimer"))
        track(pgInit.ChildAdded:Connect(function(ch)
            if ch.Name == "FuryTimer" then bindFuryTimer(ch) end
        end))
    end
    local function bindCharFuryCatch(ch)
        if not ch then return end
        if S.FuryCatchChar == ch then return end
        S.FuryCatchChar = ch
        track(ch:GetAttributeChangedSignal("FuryCatch"):Connect(function()
            if ch:GetAttribute("FuryCatch") == true and T.SofDetect then
                self:StartSofLoop(true, nil, 0)
            elseif S.SofRunning and S.SofIsMine then
                local pg = LocalPlayer:FindFirstChild("PlayerGui")
                local ft = pg and pg:FindFirstChild("FuryTimer")
                if not (ft and ft.Enabled) and not (S.SofCounterRef and S.SofCounterRef.Parent) then
                    self:FinishSof()
                end
            end
        end))
        if ch:GetAttribute("FuryCatch") == true and T.SofDetect then
            self:StartSofLoop(true, nil, 0)
        end
    end
    if LocalPlayer.Character then
        bindCharFuryCatch(LocalPlayer.Character)
    end
    if abRep and abRep:IsA("RemoteEvent") then
        track(abRep.OnClientEvent:Connect(function(payload)
            if type(payload) ~= "table" or typeof(payload.caster) ~= "Instance" then return end
            if payload.status == "INITIALIZED" or payload.castTime then
                S.AbilityCasts[payload.caster] = {
                    at = tonumber(payload.castTime) or self.Services.Workspace:GetServerTimeNow(),
                    name = payload.callback,
                }
                local cbName = tostring(payload.callback or "")
                if cbName == "Pulse" or cbName:find("Pulse", 1, true) then
                    local plr = self.Services.Players:GetPlayerFromCharacter(payload.caster)
                    local upg = plr and plr:FindFirstChild("Upgrades")
                    local uVal = upg and upg:FindFirstChild("Pulse")
                    local lvl = uVal and tonumber(uVal.Value) or 0
                    local pDur = 10 + 3 * lvl
                    S.PulseCaster = payload.caster
                    S.PulseDur = pDur
                    S.PulseUntil = (tonumber(payload.castTime) or self.Services.Workspace:GetServerTimeNow()) + pDur
                elseif cbName:find("Absolute Confidence", 1, true) then
                    local plr = self.Services.Players:GetPlayerFromCharacter(payload.caster)
                    local upg = plr and plr:FindFirstChild("Upgrades")
                    local uVal = upg and upg:FindFirstChild("Absolute Confidence")
                    local lvl = uVal and tonumber(uVal.Value) or 0
                    local acDur = lvl >= 2 and 12 or 7
                    S.AbsConfCaster = payload.caster
                    S.AbsConfDur = acDur
                    S.AbsConfUntil = (tonumber(payload.castTime) or self.Services.Workspace:GetServerTimeNow()) + acDur
                end
                if cbName:find("Slashes of Fury", 1, true) then
                    if payload.caster == LocalPlayer.Character then
                        S.MySofCastAt = os.clock()
                    elseif T.SofCounter then
                        local root, inMatch = self:GetLocalRoot()
                        local casterRoot = payload.caster:FindFirstChild("HumanoidRootPart") or payload.caster.PrimaryPart
                        local activeBall = root and inMatch and self:GetActiveBall(inMatch, root.Position, LocalPlayer.Name) or nil
                        local nearEnemy = root and casterRoot and (root.Position - casterRoot.Position).Magnitude <= 55
                        local targetingMe = activeBall and isBallTargetedAtMe(activeBall, LocalPlayer)
                        if root and inMatch and (nearEnemy or targetingMe) then
                            local sofMode = (self.Config.Values and self.Config.Values.SofCounterMode) or "Fast"
                            local bpos = activeBall and getBallPos(activeBall) or nil
                            if sofMode ~= "Accurate" then
                                S.EnemySofUntil = os.clock() + 1.2
                                self:DoParry(bpos)
                            elseif targetingMe then
                                S.EnemySofUntil = os.clock() + 0.6
                                self:DoParry(bpos)
                            end
                        end
                    end
                elseif T.PhantomCounter and payload.caster ~= LocalPlayer.Character and cbName:find("Phantom", 1, true) then
                    local root = self:GetLocalRoot()
                    local casterRoot = payload.caster:FindFirstChild("HumanoidRootPart") or payload.caster.PrimaryPart
                    if not (root and casterRoot) or (root.Position - casterRoot.Position).Magnitude <= 65 then
                        primeCounterBall(1.6, "PhantomUntil")
                    end
                elseif T.SingularityCounter and payload.caster ~= LocalPlayer.Character and cbName:find("Singularity", 1, true) then
                    primeCounterBall(4.5, "SingularityUntil")
                elseif T.AeroCounter and payload.caster ~= LocalPlayer.Character and cbName:find("Aerodynamic", 1, true) then
                    primeCounterBall(4.5, "AeroUntil")
                elseif T.DribbleDetect and payload.caster == LocalPlayer.Character and cbName:find("Dribble", 1, true) then
                    primeCounterBall(3.2, "MyDribbleUntil")
                elseif T.DribbleCounter and payload.caster ~= LocalPlayer.Character and cbName:find("Dribble", 1, true) then
                    primeCounterBall(3.2, "DribbleUntil")
                end
            end
        end))
    end
    if parrySuccess and parrySuccess:IsA("RemoteEvent") then
        track(parrySuccess.OnClientEvent:Connect(function()
            local now = os.clock()
            S.ParriesConfirmed = S.ParriesConfirmed + 1
            S.ClashHits = S.ClashHits + 1
            S.LastClashTick = now
            if T.DribbleDetect and (now < (S.MyDribbleBlockUntil or 0) or now < (S.MyDribbleUntil or 0)) then
                S.MyDribbleLastSuccess = now
                S.MyDribbleBlockUntil = 0
                S.LastParryTime = now
                local root, inMatch = self:GetLocalRoot()
                local activeBall = root and inMatch and self:GetActiveBall(inMatch, root.Position, LocalPlayer.Name) or nil
                if activeBall then
                    local st = self:GetBallState(activeBall)
                    local bpos = getBallPos(activeBall)
                    st.lastParry = now
                    st.parried = true
                    st.dribbleAway = false
                    st.dribbleRebound = false
                    st.dribbleMinDist = (bpos and root) and (root.Position - bpos).Magnitude or nil
                    st.token = (st.token or 0) + 1
                    local tok = st.token
                    task.delay(0.85, function()
                        if st.token == tok then st.parried = false end
                    end)
                end
            end
            self:RecordSpamExchange()
            -- Reactive clash hit: immediately follow up on confirmed parry while actively spamming
            if (T.ManualSpam or (now - (S.LastSpamTime or 0)) <= 0.25) and (now - (S.LastReactiveSpam or 0)) >= 0.015 then
                local root, inMatch = self:GetLocalRoot()
                if root and inMatch then
                    local char = root.Parent
                    local activeBall = self:GetActiveBall(inMatch, root.Position, LocalPlayer.Name)
                    if activeBall and activeBall:GetAttribute("IsInTimeHoleAOE") ~= true
                        and not self:IsInfinityBlocking(char) and not self:IsSlashesOfFuryBlocking(char) then
                        S.LastReactiveSpam = now
                        S.LastSpamTime = now
                        if self.Parry and self.Parry.ResetCoreDebounce then
                            pcall(function() self.Parry:ResetCoreDebounce() end)
                        end
                        self:DoParry(getBallPos(activeBall), true)
                    end
                end
            end
        end))
    end
    if parrySuccessAll and parrySuccessAll:IsA("RemoteEvent") then
        track(parrySuccessAll.OnClientEvent:Connect(function()
            local now = os.clock()
            local root, inMatch = self:GetLocalRoot()
            if not (root and inMatch) then return end
            local activeBall = self:GetActiveBall(inMatch, root.Position, LocalPlayer.Name)
            local pos = activeBall and getBallPos(activeBall)
            local closeEnough = pos and (root.Position - pos).Magnitude <= 28
            if not closeEnough then return end
            S.ClashHits = ((now - S.LastClashTick) < 0.4) and (S.ClashHits + 1) or 1
            S.LastClashTick = now
        end))
    end

    track(LocalPlayer.CharacterAdded:Connect(function(newChar)
        self:ResetBallState()
        bindCharFuryCatch(newChar)
        if self.Config.Toggles.SelfChams then
            task.delay(0.35, function() pcall(function() self:UpdateSelfChams() end) end)
        end
        task.delay(1, function()
            self.Parry:Resolve(true)
            if self.Config.Values.ParryMethod == "Remote v2" then
                self.Parry:ResolveV2(true)
            end
        end)
    end))

    if self.Config.Toggles.SelfChams then
        pcall(function() self:UpdateSelfChams() end)
    end
    if self.Config.Toggles.CustomSky then
        pcall(function() self:ApplySkybox(self.Config.Values.SkyboxPreset or "Purple") end)
    end
    if self.Config.Toggles.Shaders then
        pcall(function()
            self:ApplyShader(self.Config.Values.ShaderPreset or "morning")
            self:StartShaderLoop()
        end)
    end

    if self.Config.Toggles.AntiAFK then
        self:ApplyAntiAFK(true)
    end
    if self.Config.Toggles.StaffDetector then
        self:ApplyStaffDetector(true)
    end
    self:StartMiscLoop()

    track(LocalPlayer.Idled:Connect(function()
        if not T.AntiAFK then return end
        local vu = game:FindService("VirtualUser")
        if vu then
            pcall(function()
                vu:CaptureController()
                vu:ClickButton2(Vector2.new())
            end)
        elseif isrbxactive and mousemoverel then
            local ok, active = pcall(isrbxactive)
            if ok and active then
                pcall(mousemoverel, 1, 0)
                task.delay(0.05, function() pcall(mousemoverel, -1, 0) end)
            end
        end
    end))

    track(self.Services.GuiService.ErrorMessageChanged:Connect(function(msg)
        if type(msg) == "string" and msg ~= "" then self:OnKick("GuiService", msg) end
    end))
    pcall(function()
        local promptGui = self.Services.CoreGui and self.Services.CoreGui:FindFirstChild("RobloxPromptGui")
        local overlay = promptGui and promptGui:FindFirstChild("promptOverlay")
        if not overlay then return end
        track(overlay.ChildAdded:Connect(function(child)
            if child.Name ~= "ErrorPrompt" then return end
            task.wait(0.2)
            local txt = ""
            pcall(function()
                for _, d in ipairs(child:GetDescendants()) do
                    if d:IsA("TextLabel") and #d.Text > #txt then txt = d.Text end
                end
            end)
            self:OnKick("ErrorPrompt", txt ~= "" and txt or "ErrorPrompt shown")
        end))
    end)

    local function matchesBind(input, bound)
        if typeof(bound) ~= "EnumItem" or bound == Enum.KeyCode.Unknown then return false end
        if bound.EnumType == Enum.KeyCode then return input.KeyCode == bound end
        if bound.EnumType == Enum.UserInputType then return input.UserInputType == bound end
        return false
    end
    local function setFeature(featKey, state)
        local fn = self.Controls.Toggles[featKey] or self.Controls.Toggles[featKey:gsub("[^%w]", "")]
        if fn then pcall(fn, state, true) else T[featKey] = state end
    end
    local function listening()
        return S.IsListeningPopup or self.Config.IsListeningKeybind or self.Config.IsListeningMenuKey
    end

    track(UIS.InputBegan:Connect(function(input, gp)
        if listening() then return end
        if S.IgnoreKeybindUntil and tick() < S.IgnoreKeybindUntil then return end
        if UIS:GetFocusedTextBox() then return end
        if matchesBind(input, self.Config.MenuKey) then
            self:ToggleMenu()
            if S.ModalUnlock then S.ModalUnlock.Visible = S.IsOpen end
            return
        end
        -- Checked even when gameProcessed: the game may bind the same key via ContextActionService.
        if matchesBind(input, self.Config.ManualSpamKey) then
            if (self.Config.Values.ManualSpamMode or "Toggle") == "Hold" then
                self:SetManualSpam(true)
            else
                self:SetManualSpam(not T.ManualSpam)
            end
            return
        end
        if matchesBind(input, self.Config.CycleCurveKey) then
            self:CycleCurveMode()
            return
        end
        if gp then return end
        for featKey, bound in pairs(self.Config.FeatureKeybinds or {}) do
            if matchesBind(input, bound) then
                local mode = (self.Config.FeatureKeybindModes or {})[featKey] or "Toggle"
                setFeature(featKey, mode == "Hold" or not (T[featKey] or false))
            end
        end
    end))

    track(UIS.InputEnded:Connect(function(input)
        if S.IsListeningPopup or self.Config.IsListeningKeybind then return end
        if (self.Config.Values.ManualSpamMode or "Toggle") == "Hold" and matchesBind(input, self.Config.ManualSpamKey) then
            self:SetManualSpam(false)
        end
        for featKey, bound in pairs(self.Config.FeatureKeybinds or {}) do
            if ((self.Config.FeatureKeybindModes or {})[featKey] or "Toggle") == "Hold" and matchesBind(input, bound) then
                setFeature(featKey, false)
            end
        end
    end))

    track(UIS.WindowFocusReleased:Connect(function()
        if (self.Config.Values.ManualSpamMode or "Toggle") == "Hold" and T.ManualSpam then
            self:SetManualSpam(false)
        end
        if S.KeyHeld and keyrelease then
            pcall(keyrelease, GAME_DATA.BlockKeyVK)
            S.KeyHeld = false
        end
    end))

    local myCleanup
    local lastUi, lastOwnerCheck, lastPrune, lastStepTick = 0, 0, 0, 0
    local fpsFrames, fpsAcc = 0, 0
    S.RealFps = 60

    track(RunService.RenderStepped:Connect(function(rdt)
        if rdt > 0 and rdt < 0.5 then
            local c = math.clamp(rdt, 0.001, 0.1)
            S.FrameSmooth = S.FrameSmooth * 0.9 + c * 0.1
            fpsFrames = fpsFrames + 1
            fpsAcc = fpsAcc + rdt
            if fpsAcc >= 0.35 then
                S.RealFps = math.floor(fpsFrames / fpsAcc + 0.5)
                S.FpsSmooth = S.RealFps
                fpsFrames, fpsAcc = 0, 0
            end
        end
        if T.ParryVisualizer or T.BallHighlight or T.BallInfo or T.AbilityESP then
            local root, inMatch = self:GetLocalRoot()
            local ball = root and self:GetActiveBall(inMatch, root.Position, LocalPlayer.Name) or nil
            local targetIsMe = ball ~= nil and isBallTargetedAtMe(ball, LocalPlayer)
            self:UpdateVisuals(root, ball, targetIsMe, S.BallSpeed, S.PingSmooth)
        end
    end))

    local function stepEngine()
        local now = os.clock()
        if (now - lastStepTick) < 0.00025 then return end
        local dt = now - lastStepTick
        lastStepTick = now
        -- Single-instance guard: if a later copy replaced the global cleanup, unload it and reclaim.
        if myCleanup and (now - lastOwnerCheck) > 1 then
            lastOwnerCheck = now
            local cur = _G.DynamicBBCleanup
            if cur ~= myCleanup then
                if type(cur) == "function" then pcall(cur) end
                _G.DynamicBBCleanup = myCleanup
            end
        end

        local ping = self:GetPingSeconds()
        local myName = LocalPlayer.Name
        local root, inMatch = self:GetLocalRoot()

        if (now - lastPrune) > 2 then
            lastPrune = now
            for b in pairs(S.BallPrevPos) do
                if not b.Parent then
                    S.BallPrevPos[b], S.BallPrevVel[b], S.BallPrevVelDir[b], S.BallLastParry[b] = nil, nil, nil, nil
                end
            end
        end

        local ball, isLobbyBall = nil, false
        if root then ball, isLobbyBall = self:GetActiveBall(inMatch, root.Position, myName) end

        if T.ManualSpam then
            S.StatusText = "MANUAL SPAM"
            if root and (inMatch or ((T.LobbyParry or T.LobbySpam) and isLobbyBall)) then
                local char = root.Parent
                local blocked = (ball and ball:GetAttribute("IsInTimeHoleAOE") == true)
                    or self:IsInfinityBlocking(char)
                    or self:IsSlashesOfFuryBlocking(char)
                    or root:FindFirstChild("SingularityCape") ~= nil
                    or root:FindFirstChild("MaxShield") ~= nil
                if not blocked and (now - (S.LastSpamTime or 0)) >= 0.012 then
                    if self.Parry and self.Parry.ResetCoreDebounce then
                        pcall(function() self.Parry:ResetCoreDebounce() end)
                    end
                    S.LastSpamTime = now
                    self:DoParry(ball and getBallPos(ball) or nil, true)
                end
            end
        end

        local targetIsMe, emergencyDist, clashDist = false, nil, nil
        if not ball then
            S.ParriedCurrentTarget = false
            S.BallSpeed = 0
            if not T.ManualSpam then S.StatusText = root and "NO BALL" or "NO CHARACTER" end
        else
            local st = self:GetBallState(ball)
            local targetName = getBallTarget(ball, LocalPlayer)
            targetIsMe = isBallTargetedAtMe(ball, LocalPlayer)
            if targetName ~= "" and targetName ~= S.LastTargetName then
                if (now - (S.LastFlipTick or 0)) < 0.65 then
                    S.PrevTargetName2 = S.PrevTargetName1
                    S.PrevTargetName1 = S.LastTargetName
                    S.TargetFlipCount = (S.TargetFlipCount or 0) + 1
                else
                    S.PrevTargetName2 = nil
                    S.PrevTargetName1 = S.LastTargetName
                    S.TargetFlipCount = 1
                end
                S.LastFlipTick = now
                S.LastTargetName = targetName
                S.BallPrevVel[ball] = nil
                if S.BallPrevVelTime then S.BallPrevVelTime[ball] = nil end
                if S.BallAccelCache then S.BallAccelCache[ball] = nil end
                if S.BallTurnCache then S.BallTurnCache[ball] = nil end
                if not targetIsMe then
                    S.ParriedCurrentTarget = false
                    st.parried = false
                    st.retargeted = true
                    st.dribbleAway = false
                    st.dribbleRebound = false
                    st.dribbleMinDist = nil
                    st.token = st.token + 1
                end
            end
            local ballVel = self:GetBallVelocity(ball, dt)
            local ballPos = self:GetBallPosition(ball, ballVel)
            if (S.MyDribbleUntil or 0) > now then
                if targetName ~= "" and not targetIsMe then
                    S.MyDribbleAwaySince = S.MyDribbleAwaySince or now
                    local dAway = root and (ballPos - root.Position).Magnitude or 0
                    if (now - S.MyDribbleAwaySince) >= 0.12 or (ball:GetAttribute("DribbleActive") ~= true and dAway > 20) then
                        S.MyDribbleUntil = 0
                        S.MyDribbleAwaySince = nil
                    end
                else
                    S.MyDribbleAwaySince = nil
                end
            end
            local speed = ballVel.Magnitude
            local prevPos = S.BallPrevPos[ball]
            if prevPos and dt > 0 and dt < 0.25 then
                local jump = (ballPos - prevPos).Magnitude
                if jump > math.max(16, speed * dt * 2.5 + 8) and jump < 350 then
                    S.BallTeleportAt = now
                end
            end
            S.BallPrevPos[ball] = ballPos
            S.BallSpeed = speed

            S.BallPrevVelTime = S.BallPrevVelTime or setmetatable({}, { __mode = "k" })
            S.BallAccelCache = S.BallAccelCache or setmetatable({}, { __mode = "k" })
            S.BallTurnCache = S.BallTurnCache or setmetatable({}, { __mode = "k" })
            local prevVel = S.BallPrevVel[ball]
            local prevVelT = S.BallPrevVelTime[ball]
            if not prevVel or not prevVelT then
                S.BallPrevVel[ball] = ballVel
                S.BallPrevVelTime[ball] = now
            else
                local vdt = now - prevVelT
                if vdt >= 0.014 and vdt < 0.25 then
                    local prevSpd = prevVel.Magnitude
                    if (now - (S.LastFlipTick or 0)) >= 0.05 and speed > 5 and prevSpd > 5 and prevVel:Dot(ballVel) > 0 then
                        local rawAccel = (ballVel - prevVel) / vdt
                        if Engine.isFiniteVec(rawAccel) and rawAccel.Magnitude < 600 then
                            S.BallAccelCache[ball] = rawAccel
                        else
                            S.BallAccelCache[ball] = Vector3.zero
                        end
                        local dot = math.clamp((ballVel / speed):Dot(prevVel / prevSpd), -1, 1)
                        S.BallTurnCache[ball] = math.acos(dot) / vdt
                    else
                        S.BallAccelCache[ball] = Vector3.zero
                        S.BallTurnCache[ball] = 0
                    end
                    S.BallPrevVel[ball] = ballVel
                    S.BallPrevVelTime[ball] = now
                elseif vdt >= 0.25 then
                    S.BallPrevVel[ball] = ballVel
                    S.BallPrevVelTime[ball] = now
                    S.BallAccelCache[ball] = Vector3.zero
                    S.BallTurnCache[ball] = 0
                end
            end
            local ballAccel = S.BallAccelCache[ball] or Vector3.zero
            local turnRate = S.BallTurnCache[ball] or 0

            if root and not T.ManualSpam then
                if T.SofDetect and not isLobbyBall and not S.SofRunning then
                    local myCh = root.Parent
                    local pg = LocalPlayer:FindFirstChild("PlayerGui")
                    local ft = pg and pg:FindFirstChild("FuryTimer")
                    if (myCh and myCh:GetAttribute("FuryCatch") == true) or (ft and ft.Enabled == true) then
                        self:StartSofLoop(true, nil, 0)
                    end
                end
                if T.SofCounter and not isLobbyBall and now < (S.EnemySofUntil or 0) and not S.SofRunning then
                    local isAccSof = (self.Config.Values.SofCounterMode == "Accurate")
                    if (not isAccSof) or (now - (S.LastSofPreHit or 0)) >= 0.15 then
                        S.LastSofPreHit = now
                        self:DoParry(ballPos)
                    end
                    S.StatusText = "SOF COUNTER"
                elseif self:StepAutoSpam(now, root, ball, isLobbyBall, ballPos, ballVel, ping) then
                    S.StatusText = "AUTO SPAM"
                elseif targetIsMe then
                    local window, emergency, clashRange, minSpamSpeed, curveThresh = Engine.ParryParams(
                        speed, ping, S.FrameSmooth, self.Config.Values.ParryAccuracy, self:UsingKeypress())
                    emergencyDist, clashDist = emergency, clashRange
                    S.StatusText = self:StepParry(now, root, ball, isLobbyBall, ballPos, ballVel, ping,
                        window, emergency, clashRange, minSpamSpeed, curveThresh, ballAccel, turnRate)
                else
                    S.StatusText = "WAITING"
                end
            end
        end

        if (now - lastUi) >= 0.25 then
            lastUi = now
            if (T.AutoParry or T.LobbyParry) and not self.Parry:IsValid() then self.Parry:Resolve(false) end
            if T.DribbleDetect then pcall(bindDribbleCounts) end
            pcall(function()
                if S.Watermark and S.Watermark.Visible then self:UpdateWatermarkValues() end
                self:UpdateTopLeftHUD()
                self:UpdateAutoTune(ping, S.BallSpeed)
            end)
        end
    end

    local inStep = false
    local function safeStepEngine()
        if inStep then return end
        inStep = true
        pcall(stepEngine)
        inStep = false
    end

    local function watchBallTarget(b)
        if not b or S.TargetWatchBalls[b] then return end
        S.TargetWatchBalls[b] = true
        local st = self:GetBallState(b)
        local function onTargetSignal()
            local nowSig = os.clock()
            local curTgt = getBallTarget(b, LocalPlayer)
            local targetChanged = (curTgt ~= "" and curTgt ~= S.LastTargetName)
            if targetChanged then
                if (nowSig - (S.LastFlipTick or 0)) < 0.65 then
                    S.PrevTargetName2 = S.PrevTargetName1
                    S.PrevTargetName1 = S.LastTargetName
                    S.TargetFlipCount = (S.TargetFlipCount or 0) + 1
                else
                    S.PrevTargetName2 = nil
                    S.PrevTargetName1 = S.LastTargetName
                    S.TargetFlipCount = 1
                end
                S.LastFlipTick = nowSig
                S.LastTargetName = curTgt
                S.BallPrevVel[b] = nil
                if S.BallPrevVelTime then S.BallPrevVelTime[b] = nil end
                if S.BallAccelCache then S.BallAccelCache[b] = nil end
                if S.BallTurnCache then S.BallTurnCache[b] = nil end
            end
            if (curTgt ~= "" and not isBallTargetedAtMe(b, LocalPlayer)) or (curTgt == "" and self:IsMyTsunamiActive(LocalPlayer.Character, nowSig)) then
                S.ParriedCurrentTarget = false
                st.parried = false
                st.retargeted = true
                st.dribbleAway = false
                st.dribbleRebound = false
                st.myTsunamiAway = (curTgt == "")
                st.dribbleMinDist = nil
                st.token = st.token + 1
            elseif curTgt ~= "" and (T.AutoParry or T.LobbyParry) then
                if targetChanged and isBallTargetedAtMe(b, LocalPlayer) then
                    st.retargetedAt = nowSig
                    st.retargeted = true
                    st.parried = false
                    st.token = st.token + 1
                end
                safeStepEngine()
            end
        end
        trackBall(st, b:GetAttributeChangedSignal("target"):Connect(onTargetSignal))
        local function bindCWInstant(cw)
            if cw and cw:IsA("ObjectValue") then
                trackBall(st, cw.Changed:Connect(onTargetSignal))
            end
        end
        bindCWInstant(b:FindFirstChild("CollisionWhitelist"))
        trackBall(st, b.ChildAdded:Connect(function(ch)
            if ch.Name == "CollisionWhitelist" then
                bindCWInstant(ch)
                onTargetSignal()
            end
        end))
        trackBall(st, b:GetAttributeChangedSignal("DribbleActive"):Connect(function()
            if b:GetAttribute("DribbleActive") == true then
                local now = os.clock()
                local myChar = LocalPlayer.Character
                local myAb = myChar and myChar:FindFirstChild("Abilities")
                local myDr = myAb and myAb:FindFirstChild("Dribble")
                local isMine = (now < (S.MyDribbleUntil or 0))
                    or (myDr ~= nil and myDr.Enabled == true and isAbilityDurationActive(myChar))
                if isMine and T.DribbleDetect then
                    armMyDribbleBlock()
                elseif T.DribbleCounter then
                    S.DribbleUntil = math.max(S.DribbleUntil or 0, now + 3.2)
                end
            end
        end))
    end

    local ws = self.Services.Workspace
    for _, folderName in ipairs({ "Balls", "TrainingBalls" }) do
        local f = ws:FindFirstChild(folderName)
        if f then
            for _, ch in ipairs(f:GetChildren()) do watchBallTarget(ch) end
            track(f.ChildAdded:Connect(watchBallTarget))
        end
    end

    -- Two physics-aligned ticks per frame (PreSimulation + Heartbeat) plus instant watchBallTarget signals
    local boundStep = false
    for _, sigName in ipairs({ "PreSimulation", "Heartbeat" }) do
        local sig = RunService[sigName]
        if typeof(sig) == "RBXScriptSignal" then
            track(sig:Connect(safeStepEngine))
            boundStep = true
        end
    end
    if not boundStep then
        track(RunService.Heartbeat:Connect(safeStepEngine))
    end

    myCleanup = function()
        S.MiscLoopToken = nil
        self:ApplyStaffDetector(false)
        self:ApplyAntiAFK(false)
        self:ResetBallState()
        self:CleanupVisuals()
        for _, c in ipairs(S.Connections) do pcall(function() c:Disconnect() end) end
        table.clear(S.Connections)
        if S.KeyHeld and keyrelease then pcall(keyrelease, GAME_DATA.BlockKeyVK); S.KeyHeld = false end
        pcall(function() self:CloseColorPopup() end)
        pcall(function() self:CloseDropdownPopup() end)
        pcall(function() if S.Gui then S.Gui:Destroy() end end)
    end
    _G.DynamicBBCleanup = myCleanup
end

Hub:Init()
print("[Dynamic Hub] Blade Ball loaded | Parry: " .. tostring(Hub.Parry.LastMode))
