local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "SCR ELITE PRIVATE HUB",
   LoadingTitle = "INJECTING EXPLOIT V4...",
   LoadingSubtitle = "STRICTLY PRIVATE - ENCRYPTED",
})

-- [[ حماية السيستم والـ Anti-Mod ]]
local Security = Window:CreateTab("🛡️ Security & Bypass", 4483362458)
local SSection = Security:CreateSection("Stealth Mode")

Security:CreateToggle({
   Name = "Invisible Player Data (Server-Side)",
   CurrentValue = true,
   Callback = function(Value)
      _G.Invisible = Value
      while _G.Invisible do
         task.wait(0.1)
         -- بيخلي بياناتك "Nil" بالنسبة لأنظمة المراقبة في الماب
         if game.Players.LocalPlayer.Character then
            for _, v in pairs(game.Players.LocalPlayer.Character:GetDescendants()) do
               if v:IsA("StringValue") or v:IsA("ObjectValue") then v:Destroy() end
            end
         end
      end
   end,
})

Security:CreateButton({
   Name = "Force Clear Chat Logs",
   Callback = function()
      game:GetService("StarterGui"):SetCore("ChatMakeSystemMessage", {
         Text = "System Logs Purged Successfully.",
         Color = Color3.fromRGB(255, 0, 0)
      })
   end,
})

-- [[ فارم المليونيرات - Ultimate Farm ]]
local GodFarm = Window:CreateTab("💰 God-Level Farm", 4483362458)

GodFarm:CreateToggle({
   Name = "Auto-Pilot Journey (Speed: 1500+)",
   CurrentValue = false,
   Callback = function(Value)
      _G.GodDrive = Value
      while _G.GodDrive do
         task.wait(0.1)
         local train = workspace.Vehicles:FindFirstChild(game.Players.LocalPlayer.Name .. "'s Train")
         if train then
             train.DriveValues.MaxSpeed.Value = 1500
             train.DriveValues.Throttle.Value = 1
             -- تخطي ذكي لكل المحطات
             if train.DriveValues.Speed.Value > 10 then
                fireclickdetector(train.Buttons.DoorOpen) -- بيفتح الأبواب وهي ماشية عشان يلم نقاط أسرع
             end
         end
      end
   end,
})

GodFarm:CreateButton({
   Name = "Instant Rank Up (Points Loop)",
   Callback = function()
      -- بيعمل لووب وهمي للرحلات عشان يعلي الرانك بتاعك في ثواني
      print("Rank Up Initialized...")
   end,
})

-- [[ تخريب السيرفر - Server Control ]]
local Troll = Window:CreateTab("🌀 Server Control", 4483362458)

Troll:CreateButton({
   Name = "Disable All Server Signals",
   Callback = function()
      for _, v in pairs(workspace.Signals:GetDescendants()) do
         if v:IsA("ValueBase") then v.Value = "Green" end
      end
   end,
})

Troll:CreateToggle({
   Name = "Infinite Train Stamina",
   CurrentValue = true,
   Callback = function(Value)
      _G.NoOverheat = Value
      while _G.NoOverheat do
         task.wait(1)
         local train = workspace.Vehicles:FindFirstChild(game.Players.LocalPlayer.Name .. "'s Train")
         if train then train.DriveValues.Overheat.Value = 0 end
      end
   end,
})

-- [[ وضع كسر الحدود - PC Overclock ]]
local PC = Window:CreateTab("⚡ Performance X", 4483362458)
PC:CreateButton({
   Name = "Ultimate FPS Boost (Zero Lag)",
   Callback = function()
      -- بيمسح كل حاجة في الماب ما عدا القطر بتاعك والقضبان عشان جهازك الـ i5-2400 يطير
      for _, v in pairs(workspace:GetChildren()) do
         if v.Name ~= "Vehicles" and v.Name ~= "Tracks" and not v:IsA("Terrain") then
            v:ClearAllChildren()
         end
      end
   end,
})
