local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer

local STYLE_CATEGORIES = {
	{
		Rarity = "Rare",
		Color = Color3.fromRGB(65, 145, 255),
		Styles = { "Quick", "Clutch", "Chuck" },
	},
	{
		Rarity = "Epic",
		Color = Color3.fromRGB(170, 75, 255),
		Styles = { "Phantom", "Fetch", "Playmaker" },
	},
	{
		Rarity = "Legendary",
		Color = Color3.fromRGB(255, 185, 45),
		Styles = { "Flash", "Star", "Sniper", "Lock", "Thief" },
	},
	{
		Rarity = "Mythic",
		Color = Color3.fromRGB(255, 65, 85),
		Styles = { "Copycat", "Giant", "Jackpot", "Ace", "Izure" },
	},
	{
		Rarity = "Miracle",
		Color = Color3.fromRGB(80, 245, 210),
		Styles = { "Silver", "Emperor", "Basketball Unc", "Gold" },
	},
}

-- Remove old GUI if re-executed
local existing = player:WaitForChild("PlayerGui"):FindFirstChild("StyleTesterGui")
if existing then
	existing:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "StyleTesterGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0, 120, 0, 36)
toggleBtn.Position = UDim2.new(0, 15, 0, 15)
toggleBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.TextSize = 14
toggleBtn.Text = "Styles"
toggleBtn.Parent = screenGui

local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(0, 6)
toggleCorner.Parent = toggleBtn

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 240, 0, 380)
mainFrame.Position = UDim2.new(0, 15, 0, 60)
mainFrame.BackgroundColor3 = Color3.fromRGB(22, 22, 26)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0, 8)
frameCorner.Parent = mainFrame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 36)
title.BackgroundColor3 = Color3.fromRGB(35, 35, 42)
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.Text = "Select Style"
title.Parent = mainFrame

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 8)
titleCorner.Parent = title

local scrollFrame = Instance.new("ScrollingFrame")
scrollFrame.Size = UDim2.new(1, -12, 1, -48)
scrollFrame.Position = UDim2.new(0, 6, 0, 42)
scrollFrame.BackgroundTransparency = 1
scrollFrame.ScrollBarThickness = 5
scrollFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
scrollFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
scrollFrame.Parent = mainFrame

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 5)
listLayout.SortOrder = Enum.SortOrder.LayoutOrder
listLayout.Parent = scrollFrame

local order = 0
for _, category in ipairs(STYLE_CATEGORIES) do
	order += 1

	local header = Instance.new("TextLabel")
	header.Size = UDim2.new(1, -6, 0, 24)
	header.BackgroundTransparency = 1
	header.TextColor3 = category.Color
	header.Font = Enum.Font.GothamBold
	header.TextSize = 13
	header.TextXAlignment = Enum.TextXAlignment.Left
	header.Text = "  " .. string.upper(category.Rarity)
	header.LayoutOrder = order
	header.Parent = scrollFrame

	for _, styleName in ipairs(category.Styles) do
		order += 1

		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(1, -6, 0, 34)
		btn.BackgroundColor3 = Color3.fromRGB(38, 38, 46)
		btn.TextColor3 = Color3.fromRGB(245, 245, 245)
		btn.Font = Enum.Font.GothamSemibold
		btn.TextSize = 14
		btn.Text = styleName
		btn.LayoutOrder = order
		btn.Parent = scrollFrame

		local btnCorner = Instance.new("UICorner")
		btnCorner.CornerRadius = UDim.new(0, 6)
		btnCorner.Parent = btn

		local accent = Instance.new("Frame")
		accent.Size = UDim2.new(0, 4, 1, 0)
		accent.BackgroundColor3 = category.Color
		accent.BorderSizePixel = 0
		accent.Parent = btn

		btn.MouseButton1Click:Connect(function()
			title.Text = "Selected: " .. styleName
			title.TextColor3 = category.Color

			-- Looks for an existing RemoteEvent in ReplicatedStorage if your game has one
			local remote = ReplicatedStorage:FindFirstChild("EquipStyleTest")
			if remote and remote:IsA("RemoteEvent") then
				remote:FireServer(styleName)
			end
		end)
	end
end

toggleBtn.MouseButton1Click:Connect(function()
	mainFrame.Visible = not mainFrame.Visible
end)
