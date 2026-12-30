local W = require("modules.window")

-- 一些基本的窗口管理，比如全屏，左右分屏，上下分屏，居中，然后四分之一屏，循环
local h = {
  -- window
  { { "alt" },          "f",      function() W.screenFull() end },
  { { "alt" },          "l",      function() W.baseTransform("right") end },
  { { "alt" },          "h",      function() W.baseTransform("left") end },
  { { "alt" },          "j",      function() W.baseTransform("bottom") end },
  { { "alt" },          "k",      function() W.baseTransform("top") end },
  { { "alt", "shift" }, "k",      function() W.baseTransform("vertical-above") end },
  { { "alt", "shift" }, "j",      function() W.baseTransform("vertical-below") end },
  { { "alt" },          "c",      function() W.baseTransform("center") end },
  { { "alt", "shift" }, "c",      function() W.baseTransform("reasonable") end },
  { { "alt" },          "m",      function() W.autoLayout() end },
  { { "alt", "shift" }, "m",      function() W.autoLayout(true) end },
  { { "alt", "shift" }, "right",  function() W.switchSpace() end },
  { { "alt", "shift" }, "left",   function() W.switchSpace(true) end },
  { { 'alt' },          '`',      function() W.focusToNextScreen() end },
  { { 'alt', "shift" }, '`',      function() W.moveToNextScreen() end },
  { { 'cmd' },          '`',      function() W.focusToNextWindow() end },
  { { 'alt', },         'b',      function() W.focusToPrimaryScreen() end },
  { { 'alt', "shift" }, 'b',      function() W.moveToPrimaryScreen() end },
  { { "alt", "shift" }, "q",      function() W.quitAppSafely() end },
  { { "alt", "shift" }, "w",      function() W.closeWindownSafely() end },
  { { "alt", "shift" }, "f",      function() W.baseTransform("full") end },
  { { "alt" },          "z",      function() W.undo() end },
  { { "alt", "shift" }, "z",      function() W.redo() end },
  { { "alt", "shift" }, "r",      function() W.restartApp() end },

  --
  { { "alt" },          "return", function() require("modules.search").searchCopiedText() end },
}

for _, v in ipairs(h) do
  hs.hotkey.bind(v[1], v[2], v[3])
end
