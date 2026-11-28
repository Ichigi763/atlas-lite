-- atlas lite — загрузчик.
-- Правая Shift — свернуть/развернуть окно. getgenv().atlasRun = false — остановить.
-- Если репозиторий переименован, поменяй OWNER/REPO ниже.

local OWNER = "Ichigi763"
local REPO  = "atlas-lite"
local BRANCH = "main"
local VERSION = "0.1.1"

-- метка времени в URL: без неё CDN отдаёт старый atlas.lua из кеша
local url = string.format(
    "https://raw.githubusercontent.com/%s/%s/%s/atlas.lua?v=%d",
    OWNER, REPO, BRANCH, os.time())

local ok, err = pcall(function()
    local src = game:HttpGet(url)
    assert(type(src) == "string" and #src > 1000, "GitHub вернул пустой ответ")
    local chunk, compileErr = loadstring(src)
    assert(chunk, "не компилируется: " .. tostring(compileErr))
    chunk()
end)

if not ok then
    warn("[atlas lite " .. VERSION .. "] " .. tostring(err))
end
-- rev 2
