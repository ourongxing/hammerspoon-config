V = {
  LeftTopFirst = true,
  Gap = 0,
  UnifiedDisplayMaximize = "auto",
  UnifiedDisplayIsolatedScreens = {},
  MaxUndoHistory = 20,
  KeepAliveVolumes = {},
}
U = {}

-- 本机路径和设备名称放在 Git 忽略的 local.lua 中。
local overrides = hs.configdir .. "/local.lua"
if hs.fs.attributes(overrides, "mode") == "file" then
  dofile(overrides)
end

require("hs.ipc")
require("utils")
require("modules.urlEvent")
require("modules.hotkey")
require("modules.disk")
