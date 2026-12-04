local Config = require(script.Config)
local DialogueUI = require(script.DialogueUI)
local Typewriter = require(script.Typewriter)
local CameraFocus = require(script.CameraFocus)
local NpcHeadLook = require(script.NpcHeadLook)
local PlayerLock = require(script.PlayerLock)
local DialogueDOF = require(script.DialogueDOF)

local DialogueHandler = {}
DialogueHandler.__index = DialogueHandler

function DialogueHandler.new(name, text, sound_id)
	return setmetatable({
		Name = name,
		Text = text,
		SoundId = sound_id,
	}, DialogueHandler)
end

function DialogueHandler:start_typing(parent, is_npc)
	if parent:GetAttribute("Queue") then return end

	local head = parent:FindFirstChild("Head")
	if not head then return end

	parent:SetAttribute("Queue", true)

	local dialogue_ui = DialogueUI.new()
	local camera_focus = CameraFocus.new(head)
	local head_look = is_npc and NpcHeadLook.new(parent) or nil

	camera_focus:start()
	if head_look then head_look:start() end
	DialogueDOF.enter()
	PlayerLock.lock()
	dialogue_ui:show(self.Name, self.SoundId)

	local ok, err = pcall(function()
		Typewriter.type_all(dialogue_ui.text, self.Text, dialogue_ui.type_sound)
		task.wait(Config.end_pause)
	end)

	if head_look then head_look:stop() end
	camera_focus:stop()
	parent:SetAttribute("Queue", nil)
	dialogue_ui:hide()
	PlayerLock.unlock()
	DialogueDOF.exit()

	if not ok then warn(err) end
end

return DialogueHandler