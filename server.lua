local ReplicatedStorage = game:GetService("ReplicatedStorage")
local EquipStyleTest = ReplicatedStorage:WaitForChild("EquipStyleTest")

EquipStyleTest.OnServerEvent:Connect(function(player, styleName)
	if typeof(styleName) ~= "string" then return end

	-- 1. Set common Player Attributes
	player:SetAttribute("Style", styleName)
	player:SetAttribute("EquippedStyle", styleName)

	-- 2. Search inside the Player for any StringValue named "Style" or "EquippedStyle"
	for _, descendant in ipairs(player:GetDescendants()) do
		if descendant:IsA("StringValue") and (descendant.Name == "Style" or descendant.Name == "EquippedStyle") then
			descendant.Value = styleName
		end
	end

	-- 3. Also update Character attribute if your ability script checks the Character model
	if player.Character then
		player.Character:SetAttribute("Style", styleName)
		player.Character:SetAttribute("EquippedStyle", styleName)
	end

	print("[StyleTester] Equipped " .. styleName .. " for " .. player.Name)
end)
