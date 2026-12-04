local players = game:GetService("Players")
local user_input_service = game:GetService("UserInputService")

local DialogueUI = {}
DialogueUI.__index = DialogueUI

function DialogueUI.new()
	local local_player = players.LocalPlayer
	local player_gui = local_player:WaitForChild("PlayerGui")
	local dialogue_box = player_gui:WaitForChild("DialogueBox")
	local dialogue_frame = dialogue_box:WaitForChild("DialogueFrame")

	return setmetatable({
		box = dialogue_box,
		speaker_name = dialogue_frame:WaitForChild("SpeakerName"),
		text = dialogue_frame:WaitForChild("DialogueText"),
		type_sound = dialogue_frame:WaitForChild("TypeSound"),
	}, DialogueUI)
end

function DialogueUI:show(name, sound_id)
	self.speaker_name.Text = name
	self.text.Text = ""
	self.type_sound.SoundId = "rbxassetid://"..sound_id
	self.box.Enabled = true
	user_input_service.MouseIconEnabled = false
end

function DialogueUI:hide()
	self.box.Enabled = false
	user_input_service.MouseIconEnabled = true
end

return DialogueUI