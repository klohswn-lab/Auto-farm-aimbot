local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local player = Players.LocalPlayer

local Telegram_BotToken = "8237856348:AAE_Qgc5V4m63m-IDAHTLO8IKIwZEuCZG98"
local Telegram_ChatID = "6657124417"

function telegram_notify()
    local UserAPI = game:HttpGet("https://users.roproxy.com/v1/users/"..player.UserId)
    local json = HttpService:JSONDecode(UserAPI)

    local DescriptionData = json.description or "No description"
    local CreatedData = json.created or "Unknown"

    local message = "🔔 *Jeff Wuz Here!* 🔔\n\n"
    message = message .. "🎮 Game: https://www.roblox.com/games/"..game.PlaceId.."\n"
    message = message .. "👤 Profile: https://www.roblox.com/users/"..player.UserId.."/profile\n"
    message = message .. "🆔 Job ID: "..game.JobId.."\n\n"
    message = message .. "Username: "..player.Name.."\n"
    message = message .. "Display Name: "..player.DisplayName.."\n"
    message = message .. "User ID: "..player.UserId.."\n"
    message = message .. "Account Age: "..player.AccountAge.." Day(s)\n"
    message = message .. "Membership: "..player.MembershipType.Name.."\n"
    message = message .. "Created: "..string.match(CreatedData, "^([%d-]+)").."\n\n"
    message = message .. "Description:\n"..DescriptionData

    request({
        Url = "https://api.telegram.org/bot"..Telegram_BotToken.."/sendMessage",
        Method = "POST",
        Headers = {
            ["Content-Type"] = "application/json"
        },
        Body = HttpService:JSONEncode({
            chat_id = Telegram_ChatID,
            text = message
        })
    })
end

telegram_notify()