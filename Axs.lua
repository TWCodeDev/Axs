--// Load Fluent UI
local Fluent =
    loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/main/source.lua"))()

local Window = Fluent:CreateWindow({
    Title = "AXS v1.1.0 BETA by Rlyy",
    SubTitle = "Main Hub",
    TabWidth = 160,
    Size = UDim2.fromOffset(500, 350),
    Acrylic = true,
    Theme = "Dark"
})

--// Tabs
local MainTab = Window:AddTab({ Title = "Main", Icon = "home" })
local AuraTab = Window:AddTab({ Title = "Combat / Aura", Icon = "swords" })

--// Variables
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RemoteEvents = ReplicatedStorage:WaitForChild("RemoteEvents")
local ToolDamage = RemoteEvents:WaitForChild("ToolDamageObject")

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local HRP = Character:WaitForChild("HumanoidRootPart")

local KillAuraEnabled = false
local KillAuraDistance = 200

--// Bring Function
local function bringItem(itemName)
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("Model") and obj.Name == itemName and obj.PrimaryPart then
            obj:SetPrimaryPartCFrame(HRP.CFrame + Vector3.new(3, 0, 0))
        end
    end
end

local function bringAll(items)
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("Model") and table.find(items, obj.Name) and obj.PrimaryPart then
            obj:SetPrimaryPartCFrame(HRP.CFrame + Vector3.new(math.random(-5, 5), 0, math.random(-5, 5)))
        end
    end
end

--// Kill Aura
local function doKillAura()
    task.spawn(function()
        while KillAuraEnabled do
            local w = LocalPlayer:WaitForChild("Inventory"):FindFirstChild("Old Axe")
            if not w then
                task.wait(0.2)
                continue
            end
            for _, mob in pairs(workspace.Characters:GetChildren()) do
                if mob:IsA("Model") and mob.PrimaryPart then
                    local distance = (mob.PrimaryPart.Position - HRP.Position).Magnitude
                    if distance <= KillAuraDistance then
                        ToolDamage:InvokeServer(mob, w, "UID_PLACEHOLDER", HRP.CFrame)
                    end
                end
            end
            task.wait(0.2)
        end
    end)
end

--// UI Buttons
MainTab:AddButton({
    Title = "Bring Log",
    Description = "Bring a Log to you",
    Callback = function()
        bringItem("Log")
    end
})

MainTab:AddButton({
    Title = "Bring Coal",
    Description = "Bring a Coal to you",
    Callback = function()
        bringItem("Coal")
    end
})

MainTab:AddButton({
    Title = "Bring Carrot",
    Description = "Bring a Carrot to you",
    Callback = function()
        bringItem("Carrot")
    end
})

MainTab:AddButton({
    Title = "Bring Rifle",
    Description = "Bring a Rifle to you",
    Callback = function()
        bringItem("Rifle")
    end
})

MainTab:AddButton({
    Title = "Bring Rifle Ammo",
    Description = "Bring Rifle Ammo to you",
    Callback = function()
        bringItem("Rifle Ammo")
    end
})

MainTab:AddButton({
    Title = "Bring Fuel Canister",
    Description = "Bring a Fuel Canister to you",
    Callback = function()
        bringItem("Fuel Canister")
    end
})

MainTab:AddButton({
    Title = "Bring All",
    Description = "Bring all items near you",
    Callback = function()
        bringAll({ "Log", "Coal", "Carrot", "Rifle", "Rifle Ammo", "Fuel Canister" })
    end
})

AuraTab:AddToggle("Kill Aura", {
    Title = "Kill Aura",
    Description = "Automatically attacks nearby mobs",
    Default = false,
    Callback = function(state)
        KillAuraEnabled = state
        if state then
            doKillAura()
        end
    end
})

AuraTab:AddSlider("Aura Distance", {
    Title = "Kill Aura Range",
    Description = "Distance for hitting mobs",
    Default = 200,
    Min = 25,
    Max = 1000,
    Rounding = 0,
    Callback = function(value)
        KillAuraDistance = value
    end
})

--// Init
Window:SelectTab(1)
