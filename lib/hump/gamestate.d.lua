---@meta

---@class Gamestate
local Gamestate = {}

---@param to Gamestate Target gamestate.
---@param ... any Additional arguments to pass to `to:enter(current, ...)`.
---@return boolean # The result of `to:enter(current, ...)`.
---Switch to a gamestate, with any additional arguments passed to the new state.
---
---Switching a gamestate will call the `leave()` callback on the current
---gamestate, replace the current gamestate with `to`, call the `init()`
---function if, and only if, the state was not yet initialized and finally call
---`enter(old_state, ...)` on the new gamestate.
function Gamestate.switch(to, ...) end

---@return Gamestate # The active gamestate
---Returns the currently activated gamestate.
function Gamestate.current() end

---@param to Gamestate Target gamestate.
---@param ... any Additional arguments to pass to `to:enter(current, ...)`.
---@return boolean # The result of `to:enter(current, ...)`.
---Pushes the `to` on top of the state stack, i.e. makes it the active state.
---Semantics are the same as `switch(to, ...)`, except that `leave()` is not
---called on the previously active state.
---
---Useful for pause screens, menus, etc.
function Gamestate.push(to, ...) end

---@return boolean # The result of `new_state:resume()`.
---Calls `leave()` on the current state and then removes it from the stack,
---making the state below the current state and calls `resume(...)` on the
---activated state. Does not call `enter()` on the activated state.
function Gamestate.pop(...) end

---@param callbacks table? Names of the callbacks to register. If omitted, register all love callbacks (optional).
---Overwrite love callbacks to call `Gamestate.update()`, `Gamestate.draw()`,
---etc. automatically. love callbacks (e.g. `love.update()`) are still invoked
---as usual.
---
---This is by done by overwriting the love callbacks.
function Gamestate.registerEvents(callbacks) end

