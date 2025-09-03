
-- 3n300 Rayfield GUI Skeleton (safe placeholders)

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "3n300",
   LoadingTitle = "3n300 GUI",
   LoadingSubtitle = "Rayfield Skeleton",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "3n300Config",
      FileName = "3n300UI"
   },
   Discord = {
      Enabled = false,
      Invite = "none",
      RememberJoins = true
   },
   KeySystem = false,
})

-- Core Tab
local Core = Window:CreateTab("Core", 4483362458)

Core:CreateSlider({
   Name = "WalkSpeed",
   Range = {16, 100},
   Increment = 1,
   CurrentValue = 16,
   Flag = "WalkSpeedSlider",
   Callback = function(Value)
      game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
   end,
})

Core:CreateSlider({
   Name = "JumpPower",
   Range = {50, 200},
   Increment = 5,
   CurrentValue = 50,
   Flag = "JumpPowerSlider",
   Callback = function(Value)
      game.Players.LocalPlayer.Character.Humanoid.JumpPower = Value
   end,
})

Core:CreateButton({
   Name = "Reset Character",
   Callback = function()
      game.Players.LocalPlayer.Character:BreakJoints()
   end,
})

Core:CreateButton({
   Name = "Rejoin Game",
   Callback = function()
      game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, game.JobId, game.Players.LocalPlayer)
   end,
})

-- Trolls Tab
local Trolls = Window:CreateTab("Trolls", 4483362458)

for i = 1, 15 do
   Trolls:CreateButton({
      Name = "Player Troll " .. i,
      Callback = function()
         Rayfield:Notify({
            Title = "Troll Activated",
            Content = "Player Troll " .. i .. " triggered",
            Duration = 3,
         })
      end,
   })
end

for i = 1, 5 do
   Trolls:CreateButton({
      Name = "OP Troll " .. i,
      Callback = function()
         Rayfield:Notify({
            Title = "OP Troll Activated",
            Content = "OP Troll " .. i .. " triggered",
            Duration = 3,
         })
      end,
   })
end

-- Game Tabs (placeholders)
local games = {
   "Tower of Hell",
   "Sword Fight IV",
   "Pizza Place",
   "Natural Disaster",
   "Brookhaven",
   "MM2",
   "Blox Fruits",
   "Arsenal",
   "Adopt Me",
   "Doors"
}

for _, g in ipairs(games) do
   local Tab = Window:CreateTab(g, 4483362458)
   Tab:CreateButton({
      Name = g .. " Action 1",
      Callback = function()
         Rayfield:Notify({
            Title = g,
            Content = "Action 1 pressed",
            Duration = 3,
         })
      end,
   })
   Tab:CreateButton({
      Name = g .. " Action 2",
      Callback = function()
         Rayfield:Notify({
            Title = g,
            Content = "Action 2 pressed",
            Duration = 3,
         })
      end,
   })
end
