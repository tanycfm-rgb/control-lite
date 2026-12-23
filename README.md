# Control Lite — fix lag control Nhật Tân (v3.1)

Blox Fruits PvP FPS/VFX optimizer cho Android mobile executor.

## Cách chạy (`loadstring`)

Bản chuẩn (`main.lua`):
```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/tanycfm-rgb/control-lite/main/main.lua?t="..os.time()))()
```

Bản rút gọn (`main.min.lua`):
```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/tanycfm-rgb/control-lite/main/main.min.lua?t="..os.time()))()
```

Bản bọc `pcall` (báo lỗi nếu mất mạng / 404 / lỗi cú pháp):
```lua
(function(u)local function n(m)warn("[ControlLite] "..tostring(m))pcall(function()game:GetService("StarterGui"):SetCore("SendNotification",{Title="fix lag control Nhật Tân - LOI",Text=tostring(m):sub(1,140),Duration=8})end)end if type(loadstring)~="function"then return n("Executor khong ho tro loadstring")end local k,s=pcall(function()return game:HttpGet(u)end)if not k or type(s)~="string"or #s<64 or s:match("^%s*404:")then return n("Loi tai main.lua: "..tostring(s):sub(1,60))end if s:sub(1,3)=="\239\187\191"then s=s:sub(4)end local f,e=loadstring(s,"ControlLite")if not f then return n("Loi cu phap: "..tostring(e))end local r,re=pcall(f)if not r then n("Loi chay: "..tostring(re))end end)("https://raw.githubusercontent.com/tanycfm-rgb/control-lite/main/main.lua?t="..os.time())
```