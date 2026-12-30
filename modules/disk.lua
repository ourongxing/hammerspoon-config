local volumes = V.KeepAliveVolumes
if #volumes == 0 then return end

local timers = {}
local tasks = {}

-- 卷可能已卸载但目录仍在。每次在后台确认挂载点，再更新标记文件。
local keepAlive = [[
  cd "$1" || exit 0
  /sbin/mount | /usr/bin/grep -Fq " on $1 (" || exit 0
  [ ! -L .keepalive ] || exit 0
  exec /usr/bin/touch .keepalive
]]

local function touch(path)
  if tasks[path] then return end
  local task = hs.task.new("/bin/sh", function(code, _, err)
    tasks[path] = nil
    if code ~= 0 then
      print("Disk keepalive failed: " .. err)
    end
  end, { "-c", keepAlive, "keepalive", path })
  tasks[path] = task and task:start()
end

local function start(path)
  if timers[path] then return end
  touch(path)
  timers[path] = hs.timer.doEvery(30, function() touch(path) end)
end

local watcher = hs.fs.volume.new(function(event, info)
  local path = info and info.path
  if event == hs.fs.volume.didMount and U.indexOf(volumes, path) then
    start(path)
  elseif event == hs.fs.volume.didUnmount and timers[path] then
    timers[path]:stop()
    timers[path] = nil
  end
end):start()

local mounted = hs.fs.volume.allVolumes()
for _, path in ipairs(volumes) do
  if mounted[path] then start(path) end
end

return { volWatcher = watcher, activeKeepAlive = timers }
