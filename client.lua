-- CS Prompt
-- Other resources call:
--   exports['cs-prompt']:Show('id', { key = 'E', text = 'Vorbeste cu dealerul' })
--   exports['cs-prompt']:Hide('id')
-- Several prompts can be active at once; the last one shown is displayed.

local active = {}   -- id -> { key, text }
local order = {}    -- ids, oldest first
local shown         -- id currently on screen

local function radarBox()
    local safezone = GetSafeZoneSize()
    local aspect = GetAspectRatio(false)
    local resX, resY = GetActiveScreenResolution()
    local margin = 0.05 * (math.abs(safezone - 1.0) * 10)
    local width = (resX / (4 * aspect)) / resX
    local height = (resY / 5.674) / resY
    return { left = margin, bottom = margin, width = width, height = height }
end

local function render()
    local top = order[#order]
    if top == shown and (not top or active[top].dirty == false) then return end

    if not top then
        shown = nil
        SendNUIMessage({ type = 'hide' })
        return
    end

    shown = top
    active[top].dirty = false
    SendNUIMessage({ type = 'show', data = { key = active[top].key, text = active[top].text, color = active[top].color, radar = radarBox() } })
end

local function remove(id)
    for i = #order, 1, -1 do
        if order[i] == id then table.remove(order, i) end
    end
end

local function show(id, data)
    if type(id) ~= 'string' or type(data) ~= 'table' then return end
    local key, text = tostring(data.key or 'E'), tostring(data.text or '')

    local current = active[id]
    local color = type(data.color) == 'string' and data.color:match('^#%x%x%x%x%x%x$') or nil
    if current and current.key == key and current.text == text and current.color == color then return end

    remove(id)
    active[id] = { key = key, text = text, color = color, dirty = true, owner = GetInvokingResource() }
    order[#order + 1] = id
    render()
end

local function hide(id)
    if not active[id] then return end
    active[id] = nil
    remove(id)
    render()
end

exports('Show', show)
exports('Hide', hide)

-- prompts of a resource that stops are removed with it
AddEventHandler('onClientResourceStop', function(resource)
    for id, prompt in pairs(active) do
        if prompt.owner == resource then hide(id) end
    end
end)

-- keep the position right when the resolution or safezone changes
CreateThread(function()
    local last
    while true do
        Wait(1000)
        if shown then
            local box = radarBox()
            local key = ('%.4f|%.4f|%.4f'):format(box.left, box.bottom, box.width)
            if key ~= last then
                last = key
                SendNUIMessage({ type = 'radar', data = box })
            end
        end
    end
end)
