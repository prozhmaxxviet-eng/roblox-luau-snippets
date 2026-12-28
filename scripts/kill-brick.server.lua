-- Положить как Script внутрь опасного Part (лава, шипы, лазер).

local brick = script.Parent
local cooldown = {}

brick.Touched:Connect(function(hit)
	local character = hit.Parent
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if not humanoid or humanoid.Health <= 0 then
		return
	end

	if cooldown[character] then
		return
	end
	cooldown[character] = true

	humanoid.Health = 0

	task.delay(1, function()
		cooldown[character] = nil
	end)
end)
