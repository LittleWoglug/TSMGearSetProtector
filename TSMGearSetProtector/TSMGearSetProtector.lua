local addonName = ...
local commandName = "TSMGEARSETPROTECTOR"

SLASH_TSMGEARSETPROTECTOR1 = "/tsmgsp"
SlashCmdList[commandName] = function()
	local tsmApi = rawget(_G, "TSM_API")
	if type(tsmApi) == "table" and type(tsmApi.ToItemString) == "function" then
		print("|cff00ff00" .. addonName .. "|r: TSM_API is available. This scaffold protects no items or actions.")
	else
		print("|cffff0000" .. addonName .. "|r: TSM_API is unavailable. This scaffold protects no items or actions.")
	end
end

local eventFrame = CreateFrame("Frame")
eventFrame:RegisterEvent("ADDON_LOADED")
eventFrame:SetScript("OnEvent", function(self, _, loadedAddonName)
	if loadedAddonName ~= addonName then
		return
	end

	self:UnregisterEvent("ADDON_LOADED")
	print("|cff00ff00" .. addonName .. "|r loaded. Run /tsmgsp to check TSM API availability.")
end)