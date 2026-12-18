local BASE = "https://raw.githubusercontent.com/dragon2012y-create/sturdy-octo-palm-tree/refs/heads/main/"
local HttpService = game:GetService("HttpService")

local ok, cfg = pcall(function()
    return HttpService:JSONDecode(game:HttpGet(BASE .. "config.json?t=" .. os.time()))
end)
if not ok then warn("เชื่อมต่อเซิร์ฟเวอร์ไม่ได้") return end
if not cfg.enabled then
    warn(cfg.message ~= "" and cfg.message or "สคริปต์ถูกปิดใช้งาน")
    return
end

loadstring(game:HttpGet(BASE .. "dragon49.lua?t=" .. os.time()))()
