local players = game:GetService("Players")
local run_service = game:GetService("RunService")

local Config = require(script.Parent.Config)

local NpcHeadLook = {}
NpcHeadLook.__index = NpcHeadLook

local function smooth_alpha(delta)
	return 1 - math.exp(-Config.head.smooth * 60 * delta)
end

local function is_close(a, b)
	local epsilon = Config.head.reset_epsilon
	local ax, ay, az = a:ToOrientation()
	local bx, by, bz = b:ToOrientation()

	return (a.Position - b.Position).Magnitude < epsilon and math.abs(ax - bx) < epsilon and math.abs(ay - by) < epsilon and math.abs(az - bz) < epsilon
end

function NpcHeadLook.new(npc)
	local head = npc:FindFirstChild("Head")
	if not head then return nil end

	return setmetatable({
		npc = npc,
		head = head,
		neck = npc:FindFirstChild("Neck", true),
		default_cframe = head.CFrame,
		look_connection = nil,
	}, NpcHeadLook)
end

function NpcHeadLook:set_neck(enabled)
	if self.neck then
		self.neck.Enabled = enabled
	end
end

function NpcHeadLook:stop_looking()
	if self.look_connection then
		self.look_connection:Disconnect()
		self.look_connection = nil
	end
end

function NpcHeadLook:start()
	local local_player = players.LocalPlayer
	local character = local_player.Character
	local player_head = character:FindFirstChild("Head")
	if not player_head then return end

	local head = self.head
	local head_config = Config.head

	self.default_cframe = head.CFrame
	self:set_neck(false)

	self.look_connection = run_service.RenderStepped:Connect(function(delta)
		if not self.npc.Parent or not player_head.Parent then
			self:stop_looking()
			return
		end

		local direction = (player_head.Position - head.Position).Unit
		local look = CFrame.lookAt(Vector3.zero, direction)

		local _, yaw, pitch = look:ToOrientation()
		yaw = math.clamp(yaw, -head_config.max_yaw, head_config.max_yaw)
		pitch = math.clamp(pitch, -head_config.max_pitch, head_config.max_pitch)

		local goal = CFrame.new(head.Position) * CFrame.Angles(pitch, yaw, 0)
		head.CFrame = head.CFrame:Lerp(goal, smooth_alpha(delta))
	end)
end

function NpcHeadLook:stop()
	self:stop_looking()

	local head = self.head
	local default = self.default_cframe

	local reset_connection
	reset_connection = run_service.RenderStepped:Connect(function(delta)
		if not head.Parent then
			reset_connection:Disconnect()
			return
		end

		head.CFrame = head.CFrame:Lerp(default, smooth_alpha(delta))

		if is_close(head.CFrame, default) then
			head.CFrame = default
			reset_connection:Disconnect()
			self:set_neck(true)
		end
	end)
end

return NpcHeadLook