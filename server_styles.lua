local Players = game:GetService("Players")

local ADMINS = {
	[12345678] = true, -- Replace with your Roblox UserId
}

local STYLE_CATEGORIES = {
	{ Rarity = "Rare", Color = Color3.fromRGB(65, 145, 255), Styles = { "Quick", "Clutch", "Chuck" } },
	{ Rarity = "Epic", Color = Color3.fromRGB(170, 75, 255), Styles = { "Phantom", "Fetch", "Playmaker" } },
	{ Rarity = "Legendary", Color = Color3.fromRGB(255, 185, 45), Styles = { "Flash", "Star", "Sniper", "Lock", "Thief" } },
	{ Rarity = "Mythic", Color = Color3.fromRGB(255, 65, 85), Styles = { "Copycat", "Giant", "Jackpot", "Ace", "Izure" } },
	{ Rarity = "Miracle", Color = Color3.fromRGB(80, 245, 210), Styles = { "Silver", "Emperor", "Basketball Unc", "Gold" } },
}

local function equipStyle(player, styleName)
	player:SetAttribute("Style", styleName)
	player:SetAttribute("EquippedStyle", styleName)

	for _, descendant in ipairs(player:GetDescendants()) do
		if descendant:IsA("StringValue") and (descendant.Name == "Style" or descendant.Name == "EquippedStyle") then
			descendant.Value = styleName
		end
	end

	if player.Character then
		player.Character:SetAttribute("Style", styleName)
		player.Character:SetAttribute("EquippedStyle", styleName)
	end
	print("[ServerGUI] Equipped " .. styleName .. " for " .. player.Name)
end

local function buildAdminGui(player)
	if not ADMINS[player.UserId] then return end

	local playerGui = player:WaitForChild("PlayerGui")
	if playerGui:FindFirstChild("StyleTesterGui") then return end

	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "StyleTesterGui"
	screenGui.ResetOnSpawn = false
	screenGui.Parent = playerGui

	local toggleBtn = Instance.new("TextButton")
	toggleBtn.Size = UDim2.new(0, 120, 0, 36)
	toggleBtn.Position = UDim2.new(0, 15, 0, 15)
	toggleBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
	toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	toggleBtn.Font = Enum.Font.GothamBold
	toggleBtn.TextSize = 14
	toggleBtn.Text = "Styles"
	toggleBtn.Parent = screenGui

	local mainFrame = Instance.new("Frame")
	mainFrame.Size = UDim2.new(0, 240, 0, 380)
	mainFrame.Position = UDim2.new(0, 15, 0, 60)
	mainFrame.BackgroundColor3 = Color3.fromRGB(22, 22, 26)
	mainFrame.BorderSizePixel = 0
	mainFrame.Parent = screenGui

	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, 0, 0, 36)
	title.BackgroundColor3 = Color3.fromRGB(35, 35, 42)
	title.TextColor3 = Color3.fromRGB(255, 255, 255)
	title.Font = Enum.Font.GothamBold
	title.TextSize = 14
	title.Text = "Select Style"
	title.Parent = mainFrame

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

			-- Server directly listens to the button click!
			btn.MouseButton1Click:Connect(function()
				equipStyle(player, styleName)
				title.Text = "Active: " .. styleName
				title.TextColor3 = category.Color
			end)
		end
	end

	toggleBtn.MouseButton1Click:Connect(function()
		mainFrame.Visible = not mainFrame.Visible
	end)
end

Players.PlayerAdded:Connect(buildAdminGui)
for _, player in ipairs(Players:GetPlayers()) do
	task.spawn(buildAdminGui, player)
end
