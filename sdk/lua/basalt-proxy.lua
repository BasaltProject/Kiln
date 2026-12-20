---@meta
-- The idiomatic API of a proxy plugin, over `basalt.raw`.

---@class basalt.Player
---@field handle integer
---@field name string
---@field uuid string
---@field server string?
---@field address string?
---@field ping integer?
local Player = {}
---@param message string
---@param args table<string, any>?
function Player:send(message, args) end
function Player:action_bar(message, args) end
function Player:title(title, subtitle, fade_in, stay, fade_out) end
function Player:kick(reason, args) end
---@param server string
function Player:connect(server) end
function Player:transfer(host, port) end
---@return boolean
function Player:has_permission(node) end
function Player:setting(field) end
function Player:get_data(key, default) end
function Player:set_data(key, value) end
function Player:bossbar(id, spec) end
function Player:hide_bossbar(id) end
function Player:sidebar(spec) end
function Player:tab_list(spec) end
---@param text string said as the player, or run as a command when it starts with `/`
function Player:chat(text) end
---@param channel string
---@param data string
---@param toward_client? boolean false sends to the backend, true to the client
function Player:send_message(channel, data, toward_client) end

---@class basalt.Event
---@field player basalt.Player?
---@field cancelled boolean
local Event = {}
function Event:cancel(reason) end
function Event:fields() end

---@class basalt.Command
---@field sender string
---@field console boolean
---@field player basalt.Player?
---@field args table<string, any>
local Command = {}
function Command:reply(message, args) end
function Command:arg(name) end

---@class basalt.Task
local Task = {}
function Task:cancel() end

---@class basalt
---@field raw basalt.raw
---@field store table<string, any>
---@field log { debug: fun(message: any), info: fun(message: any), warn: fun(message: any), error: fun(message: any) }
basalt = {}
---@param name string
---@param options { priority: string?, watch: boolean? }|fun(event: basalt.Event)
---@param fn fun(event: basalt.Event)?
function basalt.on(name, options, fn) end
---@param spec string
---@param options { permission: string? }|fun(command: basalt.Command)
---@param fn fun(command: basalt.Command)?
function basalt.command(spec, options, fn) end
---@return basalt.Task
function basalt.after(ticks, fn) end
---@return basalt.Task
function basalt.every(ticks, fn) end
---@return basalt.Player?
function basalt.player(name) end
---@return basalt.Player[]
function basalt.players(server) end
function basalt.broadcast(message, args) end
---@return string[]
function basalt.servers() end
---@return string?
function basalt.server_address(name) end
---@return integer
function basalt.count(server) end
---@return string
function basalt.translate(key, args) end
---@return boolean
function basalt.permission(who, node, context) end
---@overload fun(key: string, default: any): any
basalt.config = {}
---@param like? string a backend whose settings are copied
function basalt.register_server(name, host, port, like) end
function basalt.unregister_server(name) end
---@param on_answer fun(answer: {motd: string, online: integer, max_players: integer, protocol: integer, latency: integer, version: string}?)
function basalt.ping_server(name, on_answer) end
---@return boolean ran true when the line named a command
function basalt.run_console(line) end
---@type {verify: fun(name: string), unverify: fun(name: string), is_verified: fun(name: string): boolean, ban: fun(address: string), unban: fun(address: string)}
basalt.antibot = {}
---@type {register: fun(name: string), unregister: fun(name: string), on_message: fun(filter: string|fun(message: table), fn?: fun(message: table))}
basalt.channels = {}
