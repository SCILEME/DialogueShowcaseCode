local lighting = game:GetService("Lighting")
local players = game:GetService("Players")
local tween_service = game:GetService("TweenService")

local Config = require(script.Parent.Config)

local DialogueDOF = {}

local depth_of_field = lighting:WaitForChild("DepthOfField")

local tween = tween_service:Create(depth_of_field, TweenInfo.new(Config.dof.tween_time), {FarIntensity = Config.dof.far_intensity, FocusDistance = Config.dof.focus_distance})

local function get_dynamic_dof()
	local local_player = players.LocalPlayer
	local character = local_player.Character
	local visual = character and character:FindFirstChild("Visual")
	return visual and visual:FindFirstChild("DynamicDOF")
end

function DialogueDOF.enter()
	local dynamic = get_dynamic_dof()
	if dynamic then dynamic.Enabled = false end
	tween:Play()
end

function DialogueDOF.exit()
	local dynamic = get_dynamic_dof()
	if dynamic then dynamic.Enabled = true end
end

return DialogueDOF