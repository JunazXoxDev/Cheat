-- NPC + BOSS KILL AURA
-- Roblox Studio | ServerScriptService
-- For NPCs in your own Roblox experience only.

local Players = game:GetService("Players")

local RANGE = 25
local DAMAGE = 20
local COOLDOWN = 0.5

local function isValidEnemy(model: Instance, playerCharacter: Model): boolean
	if not model:IsA("Model") or model == playerCharacter then
		return false
	end

	-- Never target player characters.
	if Players:GetPlayerFromCharacter(model) then
		return false
	end

	local humanoid = model:FindFirstChildOfClass("Humanoid")
	local root = model:FindFirstChild("HumanoidRootPart")

	return humanoid ~= nil
		and root ~= nil
		and humanoid.Health > 0
end

while true do
	for _, player in Players:GetPlayers() do
		local character = player.Character
		local playerRoot = character
			and character:FindFirstChild("HumanoidRootPart")

		if character and playerRoot then
			for _, enemy in workspace:GetChildren() do
				if isValidEnemy(enemy, character) then
					local enemyRoot = enemy:FindFirstChild("HumanoidRootPart")
					local humanoid = enemy:FindFirstChildOfClass("Humanoid")

					if enemyRoot and humanoid then
						local distance = (playerRoot.Position - enemyRoot.Position).Magnitude

						if distance <= RANGE then
							humanoid:TakeDamage(DAMAGE)
						end
					end
				end
			end
		end
	end

	task.wait(COOLDOWN)
end
