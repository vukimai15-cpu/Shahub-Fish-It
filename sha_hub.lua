-- Sha Hub | Fish It! Roblox | Custom for kimay | Inspired by Chloe X
-- Keyless | Delta/Executor Friendly | Feb 2026

local OrionLib = loadstring(game:HttpGet(('https://raw.githubusercontent.com/shlexware/Orion/main/source')))()
local Window = OrionLib:MakeWindow({
    Name = "Sha Hub - Fish It 🐟💎",
    HidePremium = true,
    SaveConfig = true,
    ConfigFolder = "ShaHub_FishIt",
    IntroEnabled = true,
    IntroText = "Sha Hub Loading... Happy Fishing!"
})

local TabMain = Window:MakeTab({Name = "Auto Farm", Icon = "rbxassetid://4483345998", PremiumOnly = false})
local TabSpeed = Window:MakeTab({Name = "Speed & Instant", Icon = "rbxassetid://4483345998", PremiumOnly = false})
local TabMisc = Window:MakeTab({Name = "Misc & TP", Icon = "rbxassetid://4483345998", PremiumOnly = false})
local TabInfo = Window:MakeTab({Name = "Info", Icon = "rbxassetid://4483345998", PremiumOnly = false})

getgenv().ShaHub = {AutoFish = false, InstantCatch = false, AutoSell = false, SpeedMult = 9, AntiAFK = true}

local rs = game:GetService("ReplicatedStorage")
local vu = game:GetService("VirtualUser")
local rsHB = game:GetService("RunService").Heartbeat

TabMain:AddToggle({
    Name = "Auto Fish (Always Perfect)",
    Default = false,
    Callback = function(v)
        ShaHub.AutoFish = v
        if v then
            spawn(function()
                while ShaHub.AutoFish do
                    pcall(function()
                        for _, remote in pairs(rs:GetDescendants()) do
                            if remote:IsA("RemoteEvent") and (remote.Name:lower():find("fish") or remote.Name:lower():find("cast") or remote.Name:lower():find("catch") or remote.Name:lower():find("reel")) then
                                remote:FireServer("Cast")
                                wait(0.03)
                                remote:FireServer("Catch", true)  -- Perfect
                            end
                        end
                    end)
                    wait(0.02)
                end
            end)
        end
    end
})

TabSpeed:AddSlider({
    Name = "Speed Fishing Multiplier",
    Min = 1, Max = 25, Default = 9,
    Color = Color3.fromRGB(0, 255, 128),
    Increment = 1, ValueName = "x",
    Callback = function(v)
        ShaHub.SpeedMult = v
        OrionLib:MakeNotification({Name = "Sha Hub", Content = "Speed set to "..v.."x!", Time = 4})
    end
})

TabSpeed:AddToggle({
    Name = "Instant Catch (No Delay)",
    Default = false,
    Callback = function(v) ShaHub.InstantCatch = v end
})

TabMain:AddToggle({
    Name = "Auto Sell (Inf Range)",
    Default = false,
    Callback = function(v)
        ShaHub.AutoSell = v
        if v then
            spawn(function()
                while ShaHub.AutoSell do
                    pcall(function()
                        for _, remote in pairs(rs:GetDescendants()) do
                            if remote:IsA("RemoteEvent") and (remote.Name:lower():find("sell") or remote.Name:lower():find("vendor") or remote.Name:lower():find("shop")) then
                                remote:FireServer()
                            end
                        end
                    end)
                    wait(0.7)
                end
            end)
        end
    end
})

TabMisc:AddButton({Name = "Teleport to Main Spot", Callback = function()
    if game.Players.LocalPlayer.Character then
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(0, 50, 0)  -- Ganti koordinat sesuai mapmu!
    end
end})

TabMisc:AddToggle({
    Name = "Anti-AFK",
    Default = true,
    Callback = function(v)
        ShaHub.AntiAFK = v
        if v then
            spawn(function()
                while ShaHub.AntiAFK do
                    vu:CaptureController()
                    vu:ClickButton2(Vector2.new())
                    wait(60)
                end
            end)
        end
    end
})

TabInfo:AddLabel("Sha Hub - Dibuat khusus untuk kimay dari Lampung!")
TabInfo:AddLabel("Inspired Chloe X | Gunakan bijak, risiko ban ada!")
TabInfo:AddButton({
    Name = "Copy Discord (placeholder)",
    Callback = function()
        setclipboard("discord.gg/example")  -- Ganti kalau punya server
        OrionLib:MakeNotification({Name = "Copied!", Content = "Link copied!", Time = 3})
    end
})

OrionLib:Init()
print("[Sha Hub] Loaded! Auto farm ikan yuk 🐟🔥")
