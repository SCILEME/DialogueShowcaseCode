local run_service = game:GetService("RunService")

local Config = require(script.Parent.Config)

local CameraFocus = {}
CameraFocus.__index = CameraFocus

local function smooth_alpha(smoothness, delta)
	return 1 - math.exp(-smoothness * 60 * delta)
end

function CameraFocus.new(target)
	return setmetatable({
		target = target,
		connection = nil,
		default_fov = 70,
	}, CameraFocus)
end

function CameraFocus:start()
	local camera_config = Config.camera
	local camera = workspace.CurrentCamera

	self.default_fov = camera.FieldOfView
	camera.CameraType = Enum.CameraType.Scriptable

	local t = math.random() * 1000
	local yaw_seed = math.random() * 100
	local pitch_seed = math.random() * 100
	local roll_seed = math.random() * 100

	self.connection = run_service.PreRender:Connect(function(delta)
		if not self.target.Parent then
			self:stop()
			return
		end

		t += delta * camera_config.sway_speed

		local pitch = (math.sin(t * 1.1) * 0.6 + math.noise(pitch_seed, t) * 0.4) * camera_config.base_pitch
		local yaw = (math.cos(t * 0.9) * 0.5 + math.noise(yaw_seed, t) * 0.5) * camera_config.base_yaw
		local roll = math.noise(roll_seed, t * 0.6) * camera_config.base_roll * 0.6

		local current = camera.CFrame
		local base = CFrame.lookAt(current.Position, self.target.Position)
		local goal = base * CFrame.Angles(pitch, yaw, roll)

		camera.CFrame = current:Lerp(goal, smooth_alpha(camera_config.smoothness, delta))
		camera.FieldOfView += (camera_config.target_fov - camera.FieldOfView) * smooth_alpha(camera_config.fov_smooth, delta)
	end)
end

function CameraFocus:stop()
	if not self.connection then return end
	self.connection:Disconnect()
	self.connection = nil

	local camera = workspace.CurrentCamera
	local default_fov = self.default_fov
	camera.CameraType = Enum.CameraType.Custom

	task.spawn(function()
		while math.abs(camera.FieldOfView - default_fov) > 0.1 do
			local delta = run_service.RenderStepped:Wait()
			camera.FieldOfView += (default_fov - camera.FieldOfView) * smooth_alpha(Config.camera.reset_fov_smooth, delta)
		end
		camera.FieldOfView = default_fov
	end)
end

return CameraFocus