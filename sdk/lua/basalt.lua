---@meta
-- The Lua API of Basalt plugins: what the `basalt` global offers. Every ABI function is also in `basalt.raw`.

---@class basalt.Player
---@field handle integer
---@field name string
---@field uuid string
---@field health number
---@field gamemode string
---@field level integer
---@field world string
---@field x number
---@field y number
---@field z number
---@field ping integer
local Player = {}
---@param text string a MiniMessage text, or `@key` for a lang entry
---@param args? table<string, any>
function Player:send(text, args) end
function Player:action_bar(text, args) end
function Player:kick(text, args) end
---@param options? {world?: string, yaw?: number, pitch?: number}
function Player:teleport(x, y, z, options) end
function Player:effect(id, ticks, amplifier) end
---Runs a named operation of the player; the server lists them in `player_describe`.
function Player:call(operation, ...) end
---@return boolean
function Player:has_permission(node) end
---@param default? string
---@return string?
function Player:get_data(key, default) end
---@param value any nil removes the key
function Player:set_data(key, value) end
---@return basalt.Entity
function Player:entity() end
---@return basalt.Inventory
function Player:inventory() end
---@return basalt.World
function Player:current_world() end

---@class basalt.Event
---@field name string
---@field player basalt.Player?
---@field cancelled boolean
---@field payload any
local Event = {}
---@param message? string shown to whoever caused the event, for the events that show one
---@param args? table<string, any>
function Event:cancel(message, args) end

---@class basalt.Command
---@field sender string
---@field console boolean
---@field player basalt.Player?
local Command = {}
---@return string|integer|number|boolean|nil
function Command:arg(name) end
function Command:reply(text, args) end

---@class basalt.Task
local Task = {}
function Task:cancel() end

---@class basalt.World
---@field name string
---@field dimension string
---@field seed integer
---@field time integer
---@field day_time integer
local World = {}
---@return string? block state with its properties, nil when the chunk is not loaded
function World:block(x, y, z, flags) end
function World:set_block(x, y, z, block, flags) end
---@param from integer[]
---@param to integer[]
---@return integer changed
function World:fill(from, to, block, flags) end
function World:explode(x, y, z, power, flags, source) end
function World:sound(id, x, y, z, volume, pitch, category) end
function World:particle(spec) end
function World:call(operation, args) end
---@return integer[] entity handles
function World:entities(query) end
---@return basalt.Entity?
function World:spawn(kind, x, y, z, options) end

---@class basalt.Entity
---@field handle integer
---@field id integer
---@field alive boolean
---@field type string
---@field health number
local Entity = {}
---@return number x, number y, number z
function Entity:position() end
---@return number yaw, number pitch
function Entity:rotation() end
function Entity:teleport(x, y, z, options) end
function Entity:remove() end
function Entity:call(operation, ...) end
function Entity:release() end

---@class basalt.Inventory
---@field size integer
local Inventory = {}
---@return table? item, nil for an empty slot
function Inventory:get(slot) end
function Inventory:set(slot, item) end
---@return integer left how many did not fit
function Inventory:add(item) end
function Inventory:count(id) end
function Inventory:clear() end
function Inventory:release() end

---@class basalt.EventOptions
---@field priority? "lowest"|"low"|"normal"|"high"|"highest"
---@field post? boolean
---@field cancelled? boolean also receive the event after another listener cancelled it
---@field filter? table<string, any>

---@class basalt
---@field raw basalt.raw
---@field flags table<string, integer>
---@field log {debug: fun(message: any), info: fun(message: any), warn: fun(message: any), error: fun(message: any)}
---@field config table|fun(key: string, default?: any): any
---@field store table<string, any> plugin-wide values, written at once
basalt = {}
---@param name string an event name such as `player.join`, or `plugin:topic` for a plugin event
---@param options? basalt.EventOptions
---@param fn fun(event: basalt.Event)
function basalt.on(name, options, fn) end
---@return integer listeners that ran
function basalt.emit(name, value) end
---@param spec string the command grammar, such as `shop buy [amount: int 1..64]`
---@param options? {permission?: string}
---@param fn fun(command: basalt.Command)
function basalt.command(spec, options, fn) end
---@param ticks integer
---@param fn fun()
---@return basalt.Task
function basalt.after(ticks, fn) end
---@return basalt.Task
function basalt.every(ticks, fn) end
---@return basalt.Player?
function basalt.player(name) end
---@return basalt.Player[]
function basalt.players() end
---@return integer reached
function basalt.broadcast(text, args) end
---@return table
function basalt.server_info() end
function basalt.server_call(operation, args) end
function basalt.translate(key, args) end
---@return boolean
function basalt.permission(subject, node) end
---Reads `data/<name>.json` of the plugin, or writes it when a value is given.
function basalt.json(name, value) end
---@return {name: string, value: integer}[]
function basalt.top(key, limit) end
---@param name? string the default world when absent
---@return basalt.World?
function basalt.world(name) end
---@return basalt.World[]
function basalt.worlds() end
function basalt.create_world(spec) end
function basalt.unload_world(name, save) end
---@return basalt.Entity?
function basalt.entity(handle) end
---@return basalt.Entity?
function basalt.entity_by_id(world_name, id) end
