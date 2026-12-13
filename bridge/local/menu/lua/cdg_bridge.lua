-- VIP014E: PT_ preferred; PTBR_ fallback; PTBR-CDG_ legacy fallback.
local function cdg_target(fm)
    fm = tostring(fm)
    local id = fm:match("^workshop:(%d+)$")
    if id then return id end
    local localname = fm:gsub("^fms/", "")
    local stem = localname:match("^([%w_.%-]+)%.[kK][pP][fF]$") or localname:match("^([%w_.%-]+)%.[zZ][iI][pP]$")
    if stem then return (stem:gsub("%.", "_")) end
    return nil
end
local function cdg_rank(path, suffix)
    if type(path) ~= "string" or not suffix then return 0 end
    path = path:lower()
    if path == ("kpf:/mods/PT_" .. suffix):lower() then return 3 end
    if path == ("kpf:/mods/PTBR_" .. suffix):lower() then return 2 end
    if path == ("kpf:/mods/PTBR-CDG_" .. suffix):lower() then return 1 end
    return 0
end
local function vip013(ele)
    local fm = tostring(ele.attributes["fmname"])

    local suffix = cdg_target(fm)
    local path
    local best = 0
    local base = "./res+kpf:/ubermod"
    local active = false
    local ok, err = pcall(function()
        local doc = kex.get_document_from_top(0).document
        for _, row in ipairs(doc:GetElementsByTagName("div")) do
            if row:IsClassSet("cdg_probe_row") then
                local name = tostring(row.attributes["modname"])
                local enabled = row:IsClassSet("cdg_enabled")
                print("[CDG VIP 014E MENU] ROW " .. name .. " enabled=" .. tostring(enabled))
                local rank = cdg_rank(name, suffix)
                if enabled and rank > best then best = rank; active = true; path = name end
            end
        end
    end)
    print("[CDG VIP 014E MENU] FM=" .. fm .. " suffix=" .. tostring(suffix) .. " matched=" .. tostring(path) .. " active=" .. tostring(active) .. " probe=" .. tostring(ok))
    if not ok then print("[CDG VIP 014E MENU] ERROR " .. tostring(err)); return end
    local target = base
    if active then target = path .. "+" .. base end
    local success, result = pcall(function() return kex.execute("set uber_mod_path " .. target) end)
    print("[CDG VIP 014E MENU] TARGET=" .. target .. " ok=" .. tostring(success) .. " result=" .. tostring(result))
end

cdg_bridge = {}
function cdg_bridge.select(ele)
    if ele:IsClassSet("selected") then
        local ok, err = pcall(vip013, ele)
        if not ok then print("[CDG VIP 014E MENU] ERROR " .. tostring(err)) end
    end
    return campaign.select(ele)
end
print("[CDG VIP 014E MENU] bridge loaded")
