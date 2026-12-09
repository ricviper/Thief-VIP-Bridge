-- VIP014B: exact local filename association, legacy Workshop ID preserved.
local function cdg_target(fm)
    fm = tostring(fm)
    local id = fm:match("^workshop:(%d+)$")
    if id then return "kpf:/mods/CDG_PTBR_" .. id end
    local localname = fm:gsub("^fms/", "")
    local stem = localname:match("^([%w_.%-]+)%.[kK][pP][fF]$") or localname:match("^([%w_.%-]+)%.[zZ][iI][pP]$")
    if stem then return "kpf:/mods/CDG_PTBR_" .. stem:gsub("%.", "_") end
    return nil
end
local function vip013(ele)
    local fm = tostring(ele.attributes["fmname"])

    local path = cdg_target(fm)
    local base = "./res+kpf:/ubermod"
    local active = false
    local ok, err = pcall(function()
        local doc = kex.get_document_from_top(0).document
        for _, row in ipairs(doc:GetElementsByTagName("div")) do
            if row:IsClassSet("cdg_probe_row") then
                local name = tostring(row.attributes["modname"])
                local enabled = row:IsClassSet("cdg_enabled")
                print("[CDG VIP 014B MENU] ROW " .. name .. " enabled=" .. tostring(enabled))
                if path and name:lower() == path:lower() and enabled then active = true; path = name end
            end
        end
    end)
    print("[CDG VIP 014B MENU] FM=" .. fm .. " expected=" .. tostring(path) .. " active=" .. tostring(active) .. " probe=" .. tostring(ok))
    if not ok then print("[CDG VIP 014B MENU] ERROR " .. tostring(err)); return end
    local target = base
    if active then target = path .. "+" .. base end
    local success, result = pcall(function() return kex.execute("set uber_mod_path " .. target) end)
    print("[CDG VIP 014B MENU] TARGET=" .. target .. " ok=" .. tostring(success) .. " result=" .. tostring(result))
end

cdg_bridge = {}
function cdg_bridge.select(ele)
    if ele:IsClassSet("selected") then
        local ok, err = pcall(vip013, ele)
        if not ok then print("[CDG VIP 014B MENU] ERROR " .. tostring(err)) end
    end
    return campaign.select(ele)
end
print("[CDG VIP 014B MENU] bridge loaded")
