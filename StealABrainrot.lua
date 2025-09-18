Pastebin
Search...

Login Sign up
Guest User
Untitled
a guest
Sep 13th, 2025
860
0
Never
Not a member of Pastebin yet? Sign Up, it unlocks many cool features!
9.04 KB | None
-- Script Blox (Roubei um Brainrot) - Delta Mobile
-- Painel + bolinha flutuante SB

-- Anti-duplicado
for _, v in pairs(game.CoreGui:GetChildren()) do
if v.Name:match("ScriptBlox") then
v:Destroy()
end
end

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

-- GLOBALS
getgenv().Float = false
getgenv().InfinityJump = false
getgenv().JumpBoost = false
getgenv().SpeedBoost = false
getgenv().AutoSteal = false
getgenv().Teleporting = false

-- UTILIDADES
local function findNearestByNames(names)
for _, obj in ipairs(workspace:GetDescendants()) do
if obj:IsA("BasePart") then
local lname = string.lower(obj.Name)
for _, n in ipairs(names) do
if string.find(lname, n) then return obj end
end
end
end
return nil
end

-- FLOAT
local floatPart = nil
local function setFloat(state)
if state then
if not floatPart then
floatPart = Instance.new("Part")
floatPart.Size = Vector3.new(6,1,6)
floatPart.Anchored = true
floatPart.CanCollide = true
floatPart.Transparency = 1
floatPart.Parent = workspace
end
RunService.RenderStepped:Connect(function()
if getgenv().Float and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
floatPart.CFrame = LocalPlayer.Character.HumanoidRootPart.CFrame - Vector3.new(0,3,0)
end
end)
else
if floatPart then floatPart:Destroy() floatPart=nil end
end
end

-- INFINITY JUMP
UserInputService.JumpRequest:Connect(function()
if getgenv().InfinityJump and LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
end
end)

-- JUMP BOOST
local DEFAULT_JUMP = 50
local function applyJumpBoost(state)
local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
if hum then
hum.UseJumpPower = true
hum.JumpPower = state and 150 or DEFAULT_JUMP
end
end

-- SPEED BOOST
local DEFAULT_SPEED = 16
local function applySpeedBoost(state)
local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
if hum then
hum.WalkSpeed = state and 60 or DEFAULT_SPEED
end
end

-- AUTO STEAL (genérico)
local function startAutoSteal()
task.spawn(function()
while getgenv().AutoSteal do
local char = LocalPlayer.Character
if char and char:FindFirstChild("HumanoidRootPart") then
for _, obj in ipairs(workspace:GetDescendants()) do
if obj:IsA("ClickDetector") and string.find(string.lower(obj.Parent.Name), "cash") then
pcall(function()
fireclickdetector(obj)
end)
end
end
end
task.wait(1)
end
end)
end

-- TELEPORT BASE
local function teleportTo(part)
local char = LocalPlayer.Character
if not char or not char:FindFirstChild("HumanoidRootPart") or not part then return end
local hrp = char.HumanoidRootPart
local steps = 15
local pos1 = hrp.Position
local pos2 = part.Position + Vector3.new(0,5,0)
getgenv().Teleporting = true
for i=1,steps do
if not getgenv().Teleporting then break end
local alpha = i/steps
local newPos = pos1:Lerp(pos2, alpha)
hrp.CFrame = CFrame.new(newPos)
task.wait(0.1)
end
getgenv().Teleporting = false
end

local function findBase()
local candidates = {"base","hq","hideout","gang","home"}
return findNearestByNames(candidates)
end

-- GUI
local MainGui = Instance.new("ScreenGui")
MainGui.Name = "ScriptBlox"
MainGui.Parent = game.CoreGui
MainGui.ResetOnSpawn = false

local function MakeButton(parent,text)
local b = Instance.new("TextButton")
b.Parent = parent
b.Size = UDim2.new(0.92,0,0,34)
b.BackgroundColor3 = Color3.fromRGB(40,40,40)
b.TextColor3 = Color3.fromRGB(255,255,255)
b.Font = Enum.Font.GothamBold
b.TextSize = 14
b.Text = text
Instance.new("UICorner",b).CornerRadius = UDim.new(0,8)
return b
end

local function MakePanel(name,title,size,pos,toggleText)
local frame = Instance.new("Frame")
frame.Name = name
frame.Parent = MainGui
frame.Size = size
frame.Position = pos
frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
frame.Active = true
frame.Draggable = true
Instance.new("UICorner",frame).CornerRadius=UDim.new(0,10)

local header = Instance.new("Frame")  
header.Parent = frame  
header.Size = UDim2.new(1,0,0,34)  
header.BackgroundColor3 = Color3.fromRGB(255,85,0)  
Instance.new("UICorner",header).CornerRadius=UDim.new(0,10)  

local titleLbl = Instance.new("TextLabel",header)  
titleLbl.Size = UDim2.new(1,-40,1,0)  
titleLbl.Position = UDim2.new(0,8,0,0)  
titleLbl.BackgroundTransparency = 1  
titleLbl.Text = title  
titleLbl.Font = Enum.Font.GothamBold  
titleLbl.TextSize = 15  
titleLbl.TextScaled = true  
titleLbl.TextColor3 = Color3.fromRGB(255,255,255)  
titleLbl.TextXAlignment = Enum.TextXAlignment.Left  

local close = Instance.new("TextButton",header)  
close.Size = UDim2.new(0,30,0,30)  
close.Position = UDim2.new(1,-34,0,2)  
close.Text = "X"  
close.Font = Enum.Font.GothamBold  
close.TextSize = 16  
close.BackgroundTransparency = 1  
close.TextColor3 = Color3.fromRGB(255,255,255)  

local container = Instance.new("Frame")  
container.Parent = frame  
container.BackgroundTransparency = 1  
container.Position = UDim2.new(0,8,0,42)  
container.Size = UDim2.new(1,-16,1,-50)  

local layout = Instance.new("UIListLayout",container)  
layout.Padding = UDim.new(0,6)  
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center  
layout.SortOrder = Enum.SortOrder.LayoutOrder  

return frame, container, close

end

-- Painel principal
local main, mainContainer, mainClose = MakePanel("MainPanel","Script Blox (Roubei um brainrot)",UDim2.new(0,320,0,350),UDim2.new(0.2,0,0.2,0),"Main")

-- Botões
local FloatBtn = MakeButton(mainContainer,"Float: OFF")
local InfJumpBtn = MakeButton(mainContainer,"Infinity Jump: OFF")
local JumpBoostBtn = MakeButton(mainContainer,"Jump Booster: OFF")
local SpeedBoostBtn = MakeButton(mainContainer,"Speed Booster: OFF")
local AutoStealBtn = MakeButton(mainContainer,"Start Auto Steal: OFF")
local TpBaseBtn = MakeButton(mainContainer,"Teleport Base")

-- Funções dos botões
FloatBtn.MouseButton1Click:Connect(function()
getgenv().Float = not getgenv().Float
FloatBtn.Text = getgenv().Float and "Float: ON" or "Float: OFF"
setFloat(getgenv().Float)
end)

InfJumpBtn.MouseButton1Click:Connect(function()
getgenv().InfinityJump = not getgenv().InfinityJump
InfJumpBtn.Text = getgenv().InfinityJump and "Infinity Jump: ON" or "Infinity Jump: OFF"
end)

JumpBoostBtn.MouseButton1Click:Connect(function()
getgenv().JumpBoost = not getgenv().JumpBoost
JumpBoostBtn.Text = getgenv().JumpBoost and "Jump Booster: ON" or "Jump Booster: OFF"
applyJumpBoost(getgenv().JumpBoost)
end)

SpeedBoostBtn.MouseButton1Click:Connect(function()
getgenv().SpeedBoost = not getgenv().SpeedBoost
SpeedBoostBtn.Text = getgenv().SpeedBoost and "Speed Booster: ON" or "Speed Booster: OFF"
applySpeedBoost(getgenv().SpeedBoost)
end)

AutoStealBtn.MouseButton1Click:Connect(function()
getgenv().AutoSteal = not getgenv().AutoSteal
AutoStealBtn.Text = getgenv().AutoSteal and "Start Auto Steal: ON" or "Start Auto Steal: OFF"
if getgenv().AutoSteal then startAutoSteal() end
end)

TpBaseBtn.MouseButton1Click:Connect(function()
local base = findBase()
if base then
teleportTo(base)
else
TpBaseBtn.Text = "Base não encontrada"
task.delay(2,function() TpBaseBtn.Text="Teleport Base" end)
end
end)

-- Bolinha SB
local sbButton = Instance.new("TextButton")
sbButton.Parent = MainGui
sbButton.Size = UDim2.new(0,50,0,50)
sbButton.Position = UDim2.new(0.5,0,0.5,0)
sbButton.BackgroundColor3 = Color3.fromRGB(255,85,0)
sbButton.TextColor3 = Color3.fromRGB(255,255,255)
sbButton.Text = "SB"
sbButton.Font = Enum.Font.GothamBold
sbButton.TextScaled = true
sbButton.Visible = false
sbButton.Active = true
sbButton.Draggable = true
Instance.new("UICorner",sbButton).CornerRadius=UDim.new(1,0)

mainClose.MouseButton1Click:Connect(function()
main.Visible = false
sbButton.Visible = true
end)

sbButton.MouseButton1Click:Connect(function()
main.Visible = true
sbButton.Visible = false
end)

print("[ScriptBlox] Painel carregado com bolinha SB - Delta Mobile compatível")
