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
---@param spec table title, body, buttons and fields
---@param on_answer fun(answer: {player: basalt.Player, button: integer, values: table<string, any>}) button counts from 1
function Player:form(spec, on_answer) end
function Player:close_form() end
---@param dialog string an SNBT dialog or the id of a registry dialog
---@param on_answer fun(answer: {player: basalt.Player, id: string, payload: string})
function Player:dialog(dialog, on_answer) end
function Player:clear_dialog() end
---@param spec {kind?: string, size?: integer, title?: string, items?: table, editable?: boolean}
---@return integer container_id
function Player:window(spec) end
---@return table?
function Player:window_info() end
function Player:update_window(spec) end
function Player:close_window() end
---@param spec {title: string, offers: table[]}
function Player:merchant(spec) end
---@param spec? table sets the player's hud when given, reads it otherwise
function Player:hud(spec) end
---@return integer ticks
function Player:item_cooldown(id) end
function Player:set_item_cooldown(id, ticks) end
---@return boolean
function Player:knows_recipe(id) end
---@param ids string|string[]
---@param learn? boolean true by default, false forgets
function Player:learn_recipes(ids, learn) end
---@return boolean sent
function Player:send_channel(name, body) end
---@return boolean accepted
function Player:send_packet(name, body, intercept) end
---@return boolean accepted
function Player:receive_packet(name, body, intercept) end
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
---@return string? nbt the template bytes, nil when the box is not loaded
function World:capture_structure(x, y, z, size_x, size_y, size_z, mode) end
function World:entities(query) end
---@return basalt.Entity?
function World:spawn(kind, x, y, z, options) end

---@class basalt.Structures
---@field list fun(): string[]
---@field get fun(id: string): string?
---@field put fun(id: string, nbt: string, mode?: integer)
---@field remove fun(id: string, mode?: integer)
---@field place fun(structure: string, spec: {world: string, x: integer, y: integer, z: integer, rotation?: integer, mirror?: integer, integrity?: number, seed?: integer, entities?: boolean}): boolean
---@field scan fun(structure: string, spec?: table): table

---@class basalt.Services
---@field provide fun(name: string, handler: fun(args: any, caller: string): any): basalt.ServiceHandle
---@field has fun(name: string): boolean
---@field list fun(): string[]
---@field call fun(name: string, args: any, on_answer: fun(ok: boolean, value: any), timeout?: integer)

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

---@class basalt.Menu
local Menu = {}
---@param options? {name?: string, lore?: string|string[]}
---@param on_click? fun(click: {player: basalt.Player, slot: integer})
function Menu:set(slot, item, options, on_click) end
function Menu:open(player) end

---@class basalt.ContainerMenu
local ContainerMenu = {}
---@param item? table|string nil clears the slot
---@param on_click? fun(click: {player: basalt.Player, slot: integer, button: integer, mode: string, replace: fun(item: table|string?)})
function ContainerMenu:set(slot, item, on_click) end
function ContainerMenu:clear() end
function ContainerMenu:open(player) end
function ContainerMenu:close(player) end

---@class basalt.Bossbar
local Bossbar = {}
---@param spec {title?: string, color?: string, style?: string, progress?: number, darken_sky?: boolean, boss_music?: boolean, fog?: boolean, visible?: boolean}
function Bossbar:update(spec) end
function Bossbar:add(player) end
function Bossbar:remove_player(player) end
---@return string[]
function Bossbar:players() end
---@return table
function Bossbar:info() end
function Bossbar:remove() end

---@class basalt.Hologram
local Hologram = {}
---@param spec {text?: string, x?: number, y?: number, z?: number, audience?: string[]}
function Hologram:set(spec) end
---@return table
function Hologram:info() end
function Hologram:remove() end

---@class basalt.Npc
local Npc = {}
function Npc:set(spec) end
---@return table
function Npc:info() end
---@return table?
function Npc:item(slot) end
---@return number
function Npc:attribute(name) end
function Npc:animate(action) end
function Npc:remove() end

---@class basalt.Scoreboard
local Scoreboard = {}
---@param spec? table
function Scoreboard:objective(name, spec) end
function Scoreboard:remove_objective(name) end
---@param slot string
function Scoreboard:display(slot, objective) end
---@return integer?
function Scoreboard:score(entry, objective) end
function Scoreboard:set_score(entry, objective, value) end
function Scoreboard:reset_score(entry, objective) end
---@param spec? table
function Scoreboard:team(name, spec) end
function Scoreboard:remove_team(name) end
function Scoreboard:join(team, entry) end
function Scoreboard:leave(team, entry) end
function Scoreboard:show(player) end
function Scoreboard:release() end

---@class basalt.Packet
---@field player basalt.Player?
---@field body string
local Packet = {}
---@return table
function Packet:info() end
function Packet:cancel() end
function Packet:set_body(bytes) end

---@class basalt.PacketListener
---@field handle integer
---@field remove fun()

---@class basalt.ServiceHandle
---@field remove fun()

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
---@field structures basalt.Structures
---@field service basalt.Services
---@field recipes {add: fun(id: string, definition: table|string), remove: fun(id: string), has: fun(id: string): boolean, list: fun(): string[], get: fun(id: string): table?, clear: fun(), reset: fun()}
---@field loot {tables: fun(): string[], roll: fun(table_id: string, spec?: table): table}
---@field packets {listen: fun(pattern: string, options?: {priority?: string, observe?: boolean}|fun(packet: basalt.Packet), fn?: fun(packet: basalt.Packet)): basalt.PacketListener, lookup: fun(name: string): table?}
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
---@param title string
---@param rows? integer 1 to 6, 3 by default
---@return basalt.Menu
function basalt.menu(title, rows) end
---@param spec {title?: string, rows?: integer, kind?: string}
---@return basalt.ContainerMenu
function basalt.container_menu(spec) end
---@param spec {title?: string, color?: string, style?: string, progress?: number, key?: string}
---@return basalt.Bossbar
function basalt.bossbar(spec) end
---@return basalt.Bossbar?
function basalt.bossbar_attach(id) end
---@return basalt.Hologram?
function basalt.hologram(world, text, x, y, z) end
---@param spec {world?: string, name?: string, x?: number, y?: number, z?: number, uuid?: string, skin?: table}
---@param on_click? fun(click: {player: basalt.Player?, uuid: string})
---@return basalt.Npc?
function basalt.npc(spec, on_click) end
---@return basalt.Scoreboard
function basalt.scoreboard() end
---@return basalt.Scoreboard
function basalt.main_scoreboard() end
---@param profession string
---@param level integer
function basalt.trades(profession, level, spec) end
---@param name string plugin channel, listed in the manifest
---@param fn fun(message: basalt.Packet)
function basalt.channel(name, fn) end
---@type {keys: fun(): string[], get: fun(key: string): string?, set: fun(key: string, value: any): boolean}
basalt.settings = {}
---@type {rate: fun(rate?: number): number?, frozen: fun(frozen?: boolean): boolean?, step: fun(count?: integer): boolean, sprint: fun(count: integer): boolean, stop_sprint: fun(): boolean, pace: fun(): {tps_1m: number, tps_5m: number, tps_15m: number, mean_tick_ms: number}, times: fun(): integer[]}
basalt.tick = {}
---@type {is_banned: fun(who: string): boolean, is_whitelisted: fun(who: string): boolean, is_operator: fun(who: string): boolean, known: fun(who: string): table?, statistic: fun(uuid: string, key: string, value?: integer): integer|boolean, last_death: fun(uuid: string): table?}
basalt.access = {}
---@type {list: fun(): string[], create: fun(id: string): boolean, restart: fun(id: string): boolean, remove: fun(id: string): boolean, elapsed: fun(id: string): number?}
basalt.stopwatch = {}
---@param audience? ("players"|"console")[] players by default
---@return integer reached
function basalt.say(text, args, audience) end
---@return string
function basalt.fill(text, player) end
---@param on_answer fun(profile: {uuid: string, name: string, texture: string, signature: string}?)
function basalt.lookup_profile(name, on_answer) end
