-- Положить как Script внутрь Part (чекпоинта).
-- Требует скрипт leaderstats.server.lua со значением Stage.
-- Номер этапа задается в атрибуте StageNumber у самого Part (по умолчанию 2).

local Players = game:GetService("Players")
local checkpoint = script.Parent
local stageNumber = checkpoint:GetAttribute("StageNumber") or 2

checkpoint.Touched:Connect(function(hit)
	local character = hit.Parent
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if not humanoid or humanoid.Health <= 0 then
		return
	end

	local player = Players:GetPlayerFromCharacter(character)
	if not player then
		return
	end

	local leaderstats = player:FindFirstChild("leaderstats")
	local stage = leaderstats and leaderstats:FindFirstChild("Stage")
	if stage and stageNumber > stage.Value then
		stage.Value = stageNumber
	end

	-- Сохраняем точку возрождения (если это SpawnLocation)
	if checkpoint:IsA("SpawnLocation") then
		player.RespawnLocation = checkpoint
	end
end)
