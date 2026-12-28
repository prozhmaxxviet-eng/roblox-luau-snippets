-- Положить как Script внутрь Part монеты (Anchored = true, CanCollide = false).
-- Требует скрипт leaderstats.server.lua со значением Coins.

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local coin = script.Parent
local REWARD = 1
local RESPAWN_SECONDS = 5
local isAvailable = true

-- Плавное вращение монеты
RunService.Heartbeat:Connect(function(dt)
	if isAvailable then
		coin.CFrame = coin.CFrame * CFrame.Angles(0, math.rad(90) * dt, 0)
	end
end)

coin.Touched:Connect(function(hit)
	if not isAvailable then
		return
	end

	local character = hit.Parent
	local player = character and Players:GetPlayerFromCharacter(character)
	if not player then
		return
	end

	local leaderstats = player:FindFirstChild("leaderstats")
	local coins = leaderstats and leaderstats:FindFirstChild("Coins")
	if not coins then
		return
	end

	isAvailable = false
	coins.Value += REWARD
	coin.Transparency = 1
	coin.CanTouch = false

	task.wait(RESPAWN_SECONDS)

	coin.Transparency = 0
	coin.CanTouch = true
	isAvailable = true
end)
