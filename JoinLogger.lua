--author: striving
local httpservice = game:GetService("HttpService")
local players = game:GetService("Players")

local hook = "" 
local function sendcontent(username, displayname, userid)
	local data = {
		["content"] = "player joined\nusername: " .. username .. "\ndisplayname: " .. displayname .. "\nuid: " .. userid
	}

	local jsondata = httpservice:JSONEncode(data)
	
	local success, err = pcall(function()
		httpservice:PostAsync(hook, jsondata, Enum.HttpContentType.ApplicationJson)
	end)
	if not success then
		error("failed to send log! " .. tostring(err))
	end
end

players.PlayerAdded:Connect(function(player)
	sendcontent(player.Name, player.DisplayName, player.UserId)
end)
