-- atlas lite 0.1 — загрузчик.
-- Правая Shift — свернуть/развернуть окно. getgenv().atlasRun = false — остановить.
-- Если репозиторий переименован, поменяй OWNER/REPO ниже.

local OWNER = "Ichigi763"
local REPO  = "atlas-lite"
local BRANCH = "main"

local url = string.format("https://raw.githubusercontent.com/%s/%s/%s/atlas.lua", OWNER, REPO, BRANCH)

local ok, err = pcall(function()
    local src = game:HttpGet(url)
    assert(type(src) == "string" and #src > 1000, "GitHub вернул пустой ответ")
    local chunk, compileErr = loadstring(src)
    assert(chunk, "не компилируется: " .. tostring(compileErr))
    chunk()
end)

if not ok then
    warn("[atlas lite] " .. tostring(err))
end
-- rev 2
