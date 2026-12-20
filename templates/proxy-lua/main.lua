basalt.on("player.join", function(event)
    local player = event.player
    player:send("<green>Welcome to the network, <name>", { name = player.name })
end)

basalt.command("@ID@ servers", function(command)
    command:reply("Backends: " .. table.concat(basalt.servers(), ", "))
end)

basalt.on("server.ping", function(event)
    event.motd = "<gold>@NAME@"
end)
