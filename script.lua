getgenv().VALLHUB = true

local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local player = game.Players.LocalPlayer

-- GUI
local gui = Instance.new("ScreenGui", game.CoreGui)

-- MAIN
local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0,0,0,0)
main.Position = UDim2.new(0.5,-150,0.5,-200)
main.BackgroundColor3 = Color3.fromRGB(20,20,20)
Instance.new("UICorner", main)

TweenService:Create(main, TweenInfo.new(0.3), {
	Size = UDim2.new(0,320,0,420)
}):Play()

-- TITLE
local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1,0,0,40)
title.Text = "VALLHUB 😈"
title.TextColor3 = Color3.new(1,1,1)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.TextScaled = true

-- CLOSE BUTTON
local close = Instance.new("TextButton", main)
close.Size = UDim2.new(0,30,0,30)
close.Position = UDim2.new(1,-35,0,5)
close.Text = "X"
close.BackgroundColor3 = Color3.fromRGB(255,60,60)
Instance.new("UICorner", close)

-- MINIMIZE BUTTON
local mini = Instance.new("TextButton", main)
mini.Size = UDim2.new(0,30,0,30)
mini.Position = UDim2.new(1,-70,0,5)
mini.Text = "-"
mini.BackgroundColor3 = Color3.fromRGB(255,170,0)
Instance.new("UICorner", mini)

-- TAB BUTTON
local tabBtn = Instance.new("TextButton", main)
tabBtn.Size = UDim2.new(0,100,0,40)
tabBtn.Position = UDim2.new(0,0,0,40)
tabBtn.Text = "Main"
tabBtn.BackgroundColor3 = Color3.fromRGB(30,30,30)

-- PAGE
local page = Instance.new("Frame", main)
page.Size = UDim2.new(1,-100,1,-40)
page.Position = UDim2.new(0,100,0,40)
page.BackgroundTransparency = 1

local layout = Instance.new("UIListLayout", page)
layout.Padding = UDim.new(0,6)

-- FUNCTION
local function getChar()
	return player.Character or player.CharacterAdded:Wait()
end

local function getRoot()
	return getChar():WaitForChild("HumanoidRootPart")
end

-- SAVE
local saved = {}
local slot = 0

local saveBtn = Instance.new("TextButton", page)
saveBtn.Size = UDim2.new(1,-10,0,40)
saveBtn.Text = "💾 Save Slot"
saveBtn.BackgroundColor3 = Color3.fromRGB(0,170,255)

saveBtn.MouseButton1Click:Connect(function()
	table.insert(saved, getRoot().CFrame)
	slot = #saved
	saveBtn.Text = "Saved "..slot
	task.wait(1)
	saveBtn.Text = "💾 Save Slot"
end)

-- NEXT
local nextBtn = Instance.new("TextButton", page)
nextBtn.Size = UDim2.new(1,-10,0,40)
nextBtn.Text = "🔄 Next Slot"
nextBtn.BackgroundColor3 = Color3.fromRGB(255,170,0)

nextBtn.MouseButton1Click:Connect(function()
	if #saved > 0 then
		slot = slot % #saved + 1
		nextBtn.Text = "Slot "..slot
	end
end)

-- TP
local tpBtn = Instance.new("TextButton", page)
tpBtn.Size = UDim2.new(1,-10,0,40)
tpBtn.Text = "🚀 Teleport"
tpBtn.BackgroundColor3 = Color3.fromRGB(0,255,100)

tpBtn.MouseButton1Click:Connect(function()
	if saved[slot] then
		getRoot().CFrame = saved[slot]
	end
end)

-- INFINITE JUMP
local inf = false
local jumpBtn = Instance.new("TextButton", page)
jumpBtn.Size = UDim2.new(1,-10,0,40)
jumpBtn.Text = "🦘 Jump : OFF"
jumpBtn.BackgroundColor3 = Color3.fromRGB(50,50,50)

jumpBtn.MouseButton1Click:Connect(function()
	inf = not inf
	jumpBtn.Text = "🦘 Jump : "..(inf and "ON" or "OFF")
end)

UIS.JumpRequest:Connect(function()
	if inf then
		local hum = getChar():FindFirstChildOfClass("Humanoid")
		if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
	end
end)

-- DRAG UI
local dragging, dragInput, dragStart, startPos

main.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		dragStart = input.Position
		startPos = main.Position
	end
end)

main.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
	end
end)

UIS.InputChanged:Connect(function(input)
	if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
		local delta = input.Position - dragStart
		main.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + delta.X,
			startPos.Y.Scale,
			startPos.Y.Offset + delta.Y
		)
	end
end)

-- MINIMIZE
mini.MouseButton1Click:Connect(function()
	TweenService:Create(main, TweenInfo.new(0.3), {
		Size = UDim2.new(0,60,0,60)
	}):Play()
end)

-- CLOSE
close.MouseButton1Click:Connect(function()
	gui:Destroy()
end)
