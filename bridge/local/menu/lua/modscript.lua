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
-- CDG VIP013E: independent startup priority bridge.
local function promote(doc, name)

    local wanted = cdg_target(name)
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
            print("[CDG VIP 014B START] ROW " .. tostring(path) .. " enabled=" .. tostring(enabled))
            if wanted and type(path)=="string" and path:lower()==wanted:lower() and enabled then target=path .. "+" .. base end
        end
    end)
    if host and parent then pcall(function() parent:RemoveChild(host) end) end
    if not ok then print("[CDG VIP 014B START] probe failed " .. tostring(err)); return end
    kex.execute("set uber_mod_path " .. target)
    print("[CDG VIP 014B START] FM=" .. tostring(name) .. " TARGET=" .. target)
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
        if not ok then print("[CDG VIP 014B START] ERROR " .. tostring(err)) end
        return result
    end
    thief._cdg_vip013e = true
    print("[CDG VIP 014B START] startup selector installed")
end
