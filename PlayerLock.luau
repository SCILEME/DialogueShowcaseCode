local players = game:GetService("Players")
local ProximityPromptService = game:GetService("ProximityPromptService")

local Config = require(script.Parent.Config)

local PlayerLock = {}

local function get_humanoid()
	local local_player = players.LocalPlayer
	local character = local_player.Character
	return character and character:FindFirstChild("Humanoid")
end

function PlayerLock.lock()
	local humanoid = get_humanoid()
	if humanoid then
		humanoid.WalkSpeed = 0
		humanoid.AutoRotate = false
	end
	ProximityPromptService.Enabled = false
end

function PlayerLock.unlock()
	local humanoid = get_humanoid()
	if humanoid then
		humanoid.WalkSpeed = Config.player_walk_speed_after
		humanoid.AutoRotate = true
	end
	ProximityPromptService.Enabled = true
end

return PlayerLock