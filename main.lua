-- Flick - Sniper Void GUI (Rayfield - 2025)
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local Window = Rayfield:CreateWindow({Name = "Sniper Void ⚡ Flick", LoadingTitle = "Sniper Void", ConfigurationSaving = {Enabled = true, FolderName = "SniperFlick"}})
local CombatTab = Window:CreateTab("Combat")
local VisualTab = Window:CreateTab("Visuals")
local MiscTab = Window:CreateTab("Misc")

CombatTab:CreateToggle({Name = "Silent Aimbot", CurrentValue = false, Flag = "SilentAim", Callback = function(v) getgenv().SilentAim = v end})
CombatTab:CreateToggle({Name = "Triggerbot", CurrentValue = false, Flag = "Triggerbot", Callback = function(v) getgenv().Triggerbot = v end})
CombatTab:CreateSlider({Name = "Hit Chance", Range = {0, 100}, Increment = 1, CurrentValue = 95, Flag = "HitChance", Callback = function(v) getgenv().HitChance = v end})

VisualTab:CreateToggle({Name = "Player ESP", CurrentValue = false, Flag = "ESP", Callback = function(v) getgenv().ESP = v end})
VisualTab:CreateToggle({Name = "Hitbox Expander", CurrentValue = false, Flag = "Hitbox", Callback = function(v) getgenv().Hitbox = v end})

MiscTab:CreateButton({Name = "Rejoin", Callback = function() game:GetService("TeleportService"):Teleport(game.PlaceId) end})
Rayfield:Notify({Title = "Sniper Void Loaded", Content = "Flick every shot!", Duration = 5})