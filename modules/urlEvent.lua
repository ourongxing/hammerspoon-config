local W = require("modules.window")

hs.urlevent.bind("restart", function(_, params)
  W.restartApp(params.app)
end)

hs.urlevent.bind("switch", function(_, params)
  W.switchApp(params.app)
end)

-- Caps + R 触发。等构建结束再重载 Lua，避免中断正在运行的任务。
local reloadTask
hs.urlevent.bind("reload", function()
  if reloadTask then return end
  if not V.KarabinerDir or V.KarabinerDir == "" then
    hs.reload()
    return
  end

  local task = hs.task.new("/bin/sh", function(code, _, err)
    reloadTask = nil
    if code ~= 0 then
      print("Karabiner build failed: " .. err)
    end
    hs.reload()
  end, { "-c", [[
    cd "$1" || exit 1
    export PATH="$HOME/.bun/bin:/opt/homebrew/bin:/usr/local/bin:$PATH"
    exec bun run build
  ]], "karabiner-build", V.KarabinerDir })

  reloadTask = task and task:start()
  if not reloadTask then
    print("Could not start the Karabiner build")
    hs.reload()
  end
end)
