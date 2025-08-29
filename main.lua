local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Nxn Hack",
   Icon = 0,
   LoadingTitle = "Nxn",
   LoadingSubtitle = "by Nxn",
   ShowText = "Nxn",
   Theme = "Default",
   ToggleUIKeybind = "K",
   DisableRayfieldPrompts = false,
   DisableBuildWarnings = false,
   ConfigurationSaving = {
      Enabled = false,
      FolderName = nil,
      FileName = "Big Hub"
   },
   Discord = {
      Enabled = false,
      Invite = "noinvitelink",
      RememberJoins = true
   },
   KeySystem = false,
   KeySettings = {
      Title = "Untitled",
      Subtitle = "Key System",
      Note = "No method of obtaining the key is provided",
      FileName = "Key",
      SaveKey = true,
      GrabKeyFromSite = false,
      Key = {"Hello"}
   }
})

Rayfield:Notify({
   Title = "مرحبًا بك",
   Content = "استمتع بالسكربت بدون مشاكل\nاضغط K لفتح/إغلاق الواجهة",
   Duration = 5,
   Image = nil,
})

local MainTab = Window:CreateTab("الرئيسية", nil)
local MainSection = MainTab:CreateSection("الإعدادات")

-- تغيير سرعة المشي
MainTab:CreateSlider({
   Name = "سرعة المشي",
   Range = {16, 150},
   Increment = 1,
   Suffix = "متر/ثانية",
   CurrentValue = 16,
   Callback = function(value)
      local humanoid = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
      if humanoid then
         humanoid.WalkSpeed = value
      end
   end,
})

-- تغيير سرعة الطيران
local flying = false
local flySpeed = 50

MainTab:CreateSlider({
   Name = "سرعة الطيران",
   Range = {10, 200},
   Increment = 5,
   Suffix = "متر/ثانية",
   CurrentValue = 50,
   Callback = function(value)
      flySpeed = value
   end,
})

-- تفعيل/تعطيل الطيران
MainTab:CreateToggle({
   Name = "تفعيل الطيران",
   CurrentValue = false,
   Callback = function(value)
      flying = value
      local player = game.Players.LocalPlayer
      local char = player.Character
      if not char then return end
      local humanoidRoot = char:FindFirstChild("HumanoidRootPart")
      if not humanoidRoot then return end

      if flying then
         local bg = Instance.new("BodyGyro", humanoidRoot)
         local bv = Instance.new("BodyVelocity", humanoidRoot)
         bg.P = 9e4
         bg.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
         bg.CFrame = humanoidRoot.CFrame
         bv.Velocity = Vector3.new(0, 0, 0)
         bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)

         local connection
         connection = game:GetService("RunService").RenderStepped:Connect(function()
            if not flying then
               bg:Destroy()
               bv:Destroy()
               connection:Disconnect()
               return
            end
            bv.Velocity = humanoidRoot.CFrame.LookVector * flySpeed
            bg.CFrame = workspace.CurrentCamera.CFrame
         end)
      end
   end,
})

-- زر الانتقال للاعب
local targetName = ""

MainTab:CreateInput({
   Name = "اسم اللاعب للانتقال إليه",
   PlaceholderText = "اكتب اسم اللاعب هنا",
   RemoveTextAfterFocusLost = false,
   Callback = function(value)
      targetName = value
   end,
})

MainTab:CreateButton({
   Name = "الانتقال للاعب",
   Callback = function()
      local targetPlayer = game.Players:FindFirstChild(targetName)
      if targetPlayer and targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart") then
         local myChar = game.Players.LocalPlayer.Character
         if myChar and myChar:FindFirstChild("HumanoidRootPart") then
            myChar.HumanoidRootPart.CFrame = targetPlayer.Character.HumanoidRootPart.CFrame + Vector3.new(0,5,0)
         end
      else
         Rayfield:Notify({
            Title = "خطأ",
            Content = "اللاعب غير موجود أو لا يمكن الوصول إليه!",
            Duration = 3
         })
      end
   end,
})

-- تغيير لون شخصية اللاعب
MainTab:CreateColorPicker({
   Name = "تغيير لون الشخصية",
   Default = Color3.fromRGB(255,255,255),
   Callback = function(color)
      local char = game.Players.LocalPlayer.Character
      if char then
         for _, part in pairs(char:GetChildren()) do
            if part:IsA("BasePart") then
               part.Color = color
            end
         end
      end
   end,
})

-- تغيير السماء
local skyboxIds = {
   Default = "",
   BlueSky = "rbxassetid://3486987165",
   Sunset = "rbxassetid://3163669487",
   Night = "rbxassetid://248633991",
}

local currentSky

MainTab:CreateDropdown({
   Name = "تغيير السماء",
   Options = {"Default", "BlueSky", "Sunset", "Night"},
   Callback = function(option)
      if currentSky then
         currentSky:Destroy()
         currentSky = nil
      end
      if option ~= "Default" then
         currentSky = Instance.new("Sky")
         currentSky.Name = "CustomSky"
         currentSky.SkyboxBk = skyboxIds[option]
         currentSky.SkyboxDn = skyboxIds[option]
         currentSky.SkyboxFt = skyboxIds[option]
         currentSky.SkyboxLf = skyboxIds[option]
         currentSky.SkyboxRt = skyboxIds[option]
         currentSky.SkyboxUp = skyboxIds[option]
         currentSky.Parent = game.Lighting
      end
   end,
})

-- إظهار/إخفاء الشخصية
local hidden = false

MainTab:CreateToggle({
   Name = "إخفاء الشخصية",
   CurrentValue = false,
   Callback = function(value)
      hidden = value
      local char = game.Players.LocalPlayer.Character
      if char then
         for _, part in pairs(char:GetChildren()) do
            if part:IsA("BasePart") then
               part.Transparency = hidden and 1 or 0
            elseif part:IsA("Decal") then
               part.Transparency = hidden and 1 or 0
            end
         end
      end
   end,
})
