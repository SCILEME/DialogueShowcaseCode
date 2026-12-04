local NpcBinder = require(script:WaitForChild("NpcBinder"))

local dialogue_objects_folder = workspace:WaitForChild("DialogueObjects")

for _, npc in ipairs(dialogue_objects_folder:GetChildren()) do
	NpcBinder.hook(npc)
end

dialogue_objects_folder.ChildAdded:Connect(NpcBinder.hook)