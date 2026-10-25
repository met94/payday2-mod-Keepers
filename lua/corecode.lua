local key = ModPath .. '	pre_' .. RequiredScript
if _G[key] then return else _G[key] = true end

-- Keepers' real tables are populated by lua/menumanager.lua; this stub only
-- guarantees the global exists before other mods' load-time guards read it.
_G.Keepers = _G.Keepers or {}
