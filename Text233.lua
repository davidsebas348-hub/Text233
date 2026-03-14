--------------------------------------------------
-- TOGGLE
--------------------------------------------------
if getgenv().AUTO_WALLCOMBO then
	getgenv().AUTO_WALLCOMBO = false
	return
end

getgenv().AUTO_WALLCOMBO = true
--------------------------------------------------

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local live = workspace:WaitForChild("Live")

local function fireWallCombo()

	if not getgenv().AUTO_WALLCOMBO then return end

	local args = {
		[1] = {
			["Goal"] = "Wall Combo"
		}
	}

	player.Character:WaitForChild("Communicate"):FireServer(unpack(args))
end

local function setup()

	if not getgenv().AUTO_WALLCOMBO then return end

	local model = live:WaitForChild(player.Name)
	local char = player.Character

	while model:GetAttribute("Combo") == nil do
		model:GetAttributeChangedSignal("Combo"):Wait()
	end

	local alreadyFired = false

	--------------------------------------------------
	-- TOOL DETECTION (Consecutive Punches)
	--------------------------------------------------

	char.ChildAdded:Connect(function(child)

		if not getgenv().AUTO_WALLCOMBO then return end
		if not child:IsA("Tool") then return end
		if child.Name ~= "Consecutive Punches" then return end

		task.spawn(function()

			local start = tick()

			while tick() - start < 2 do

				local m1ing = model:FindFirstChild("M1ing")
				local recentHit = model:FindFirstChild("RecentM1Hit")

				if m1ing and recentHit then
					fireWallCombo()
					break
				end

				task.wait(0.03)
			end

		end)

	end)

	--------------------------------------------------
	-- NORMAL WALLCOMBO
	--------------------------------------------------

	while getgenv().AUTO_WALLCOMBO do

		local combo = model:GetAttribute("Combo")
		local recentHit = model:FindFirstChild("RecentM1Hit")

		if combo == 5 and recentHit and not alreadyFired then
			alreadyFired = true
			task.wait(0.05)
			fireWallCombo()
		end

		if combo ~= 5 then
			alreadyFired = false
		end

		task.wait(0.03)
	end
end

player.CharacterAdded:Connect(function()
	task.wait(1)
	setup()
end)

if player.Character then
	setup()
end
