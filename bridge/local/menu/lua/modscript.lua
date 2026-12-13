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
-- CDG VIP013E: independent startup priority bridge.
local function promote(doc, name)

    local wanted = cdg_target(name)
    local best = 0
    local base = "./res+kpf:/ubermod"
    local target = base
    local parent, host
    local ok, err = pcall(function()
        shock2.mods_enable("")
        parent = doc:QuerySelector("body") or doc
        host = parent:AppendChild(doc:CreateElement("div"))
        host:SetAttribute("style", "position:absolute;left:-10000px;width:1px;height:1px;")
        host.inner_rml = '<div data-model="shock2_mods"><span data-for="installed_mods" data-attr-modname="it.name" data-class-cdg_enabled="it.enabled"></span></div>'
        rmlui.contexts.main:Update()
        for _, row in ipairs(host:GetElementsByTagName("span") or {}) do
            local path = row.attributes.modname
            local enabled = row:IsClassSet("cdg_enabled")
            print("[CDG VIP 014E START] ROW " .. tostring(path) .. " enabled=" .. tostring(enabled))
            local rank = cdg_rank(path, wanted)
            if enabled and rank > best then best = rank; target = path .. "+" .. base end
        end
    end)
    if host and parent then pcall(function() parent:RemoveChild(host) end) end
    if not ok then print("[CDG VIP 014E START] probe failed " .. tostring(err)); return end
    kex.execute("set uber_mod_path " .. target)
    print("[CDG VIP 014E START] FM=" .. tostring(name) .. " TARGET=" .. target)
end
-- The startup selector runs before the engine mounts the requested campaign.
if thief and not thief._cdg_vip013e then
    local original = thief.select_campaign
    thief.select_campaign = function(name)
        local result = original(name)
        local ok, err = pcall(function()
            local top = kex.get_document_from_top(0)
            if top and top.document then promote(top.document, name) end
        end)
        if not ok then print("[CDG VIP 014E START] ERROR " .. tostring(err)) end
        return result
    end
    thief._cdg_vip013e = true
    print("[CDG VIP 014E START] startup selector installed")
end
