return {
	base_delay = 0.05,
	line_pause = 0.7,
	end_pause = 1.5,
	sound_lifetime = 0.4,

	punctuation_delay = {
		[","] = 0.15,
		["."] = 0.4,
		["!"] = 0.4,
		["?"] = 0.4,
		[";"] = 0.25,
		[":"] = 0.25,
	},

	player_walk_speed_after = 16,

	camera = {
		smoothness = 0.12,
		fov_smooth = 0.1,
		reset_fov_smooth = 0.15,
		target_fov = 60,
		sway_speed = 0.35,
		base_yaw = math.rad(0.9),
		base_pitch = math.rad(0.5),
		base_roll = math.rad(0.25),
	},

	head = {
		smooth = 0.18,
		max_yaw = math.rad(60),
		max_pitch = math.rad(25),
		reset_epsilon = 0.01,
	},

	dof = {
		tween_time = 0.5,
		far_intensity = 1,
		focus_distance = 9
	}
}