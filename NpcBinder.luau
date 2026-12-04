local DialogueHandler = require(script.Parent.DialogueHandler)

local NpcBinder = {}

function NpcBinder.hook(npc)
	local prompt = npc:FindFirstChildWhichIsA("ProximityPrompt", true)
	local data_module = npc:FindFirstChildWhichIsA("ModuleScript", true)
	if not prompt or not data_module then return end

	local data = require(data_module)

	prompt.Triggered:Connect(function()
		local dialogue = DialogueHandler.new(
			data.Name or npc.Name,
			data.Text,
			data.SoundId or ""
		)

		if data.sound then
			data.sound:Play()
		end

		dialogue:start_typing(npc, data.npc)
	end)
end

return NpcBinder