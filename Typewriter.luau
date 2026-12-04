local debris = game:GetService("Debris")

local Config = require(script.Parent.Config)

local Typewriter = {}

local function get_delay(text, i)
	local char = text:sub(i, i)

	if char == "." and (text:sub(i - 1, i - 1) == "." or text:sub(i + 1, i + 1) == ".") then
		return Config.base_delay
	end

	return Config.punctuation_delay[char] or Config.base_delay
end

function Typewriter.type_line(label, text, type_sound)
	for i = 1, #text do
		local random_speed = Random.new()
		local sound = type_sound:Clone()
		sound.PlaybackSpeed = random_speed:NextNumber(0.95, 1.08)
		sound.Parent = type_sound.Parent
		sound:Play()

		label.Text ..= text:sub(i, i)
		task.wait(get_delay(text, i))

		debris:AddItem(sound, Config.sound_lifetime)
	end
end

function Typewriter.type_all(label, text, type_sound)
	if typeof(text) == "string" then
		Typewriter.type_line(label, text, type_sound)
	elseif typeof(text) == "table" then
		for _, line in ipairs(text) do
			label.Text = ""
			Typewriter.type_line(label, tostring(line), type_sound)
			task.wait(Config.line_pause)
		end
	end
end

return Typewriter