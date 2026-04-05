-- [[ إعدادات الـ Ultra Farm ]]
_G.Speed = 1500 -- السرعة الخرافية
_G.AutoThrottle = 1 -- ضغطة البنزين (100%)
_G.NoOverheat = true -- منع السخونة
_G.SignalBypass = true -- تخطي الإشارات

-- [[ الكود التنفيذي - بيبحث عن القطر بتاعك ويعدله فوراً ]]
spawn(function()
    while task.wait(0.5) do
        local player = game.Players.LocalPlayer
        local train = workspace.Vehicles:FindFirstChild(player.Name .. "'s Train")
        
        if train then
            -- 1. تعديل السرعة القصوى
            train.DriveValues.MaxSpeed.Value = _G.Speed
            
            -- 2. تفعيل البنزين أوتوماتيك (Auto Drive)
            train.DriveValues.Throttle.Value = _G.AutoThrottle
            
            -- 3. منع سخونة الموتور (No Overheat)
            if _G.NoOverheat then
                train.DriveValues.Overheat.Value = 0
            end
            
            -- 4. فتح الأبواب أوتوماتيك لما القطر يفرمل (Auto-Farm)
            if train.DriveValues.Speed.Value < 1 then
                fireclickdetector(train.Buttons.DoorOpen)
                task.wait(5)
                fireclickdetector(train.Buttons.DoorClose)
            end
        end
        
        -- 5. تخطي إشارات السيرفر (تخليها دايماً خضراء)
        if _G.SignalBypass then
            for _, v in pairs(workspace.Signals:GetDescendants()) do
                if v.Name == "State" then v.Value = "Green" end
            end
        end
    end
end)

-- [[ حماية الاسم من السيستم ]]
if game.Players.LocalPlayer.Character:FindFirstChild("Head") then
    game.Players.LocalPlayer.Character.Head:ClearAllChildren()
end

print("SCR ELITE ACTIVE - AUTO FARM RUNNING!")
