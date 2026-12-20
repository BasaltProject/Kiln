local price = basalt.config("shop.sparkles-price", 100)

basalt.on("player.join", function(event)
    local player = event.player
    if not player then
        return
    end
    local balance = tonumber(player:get_data("coins", "0")) + basalt.config("welcome-bonus", 50)
    player:set_data("coins", balance)
    player:send("@welcome", { name = player.name, amount = balance })
end)

basalt.command("@ID@ hello [times: int 1..5]", function(ctx)
    for _ = 1, ctx:arg("times") or 1 do
        ctx:reply("@hello", { name = ctx.sender })
    end
end)

basalt.every(basalt.config("announce-period", 1200), function()
    for _, player in ipairs(basalt.players()) do
        player:send("@announce")
    end
end)

basalt.log.info("@NAME@ started, sparkles cost " .. price)
