local M = {}

function M.searchCopiedText()
  local text = hs.pasteboard.getContents()
  if not text or not text:find("%S") then return end

  text = text:match("^%s*(.-)%s*$")
  if text:match("^%a[%w+.-]*://%S+$") then
    hs.urlevent.openURL(text)
  else
    hs.urlevent.openURL("https://www.google.com/search?q=" .. hs.http.encodeForQuery(text))
  end
end

return M
