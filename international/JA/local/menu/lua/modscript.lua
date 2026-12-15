-- VIP HOME H6: H5 campaign priority plus native Apply synchronization.
-- No native mod toggles, no persistence journal, no changes to mod_path.
do
    local TAG = '[CDG VIP HOME H6] '
    local BASE = './res+kpf:/ubermod'
    local function log(s) print(TAG .. tostring(s)) end
    local function key(p) return (p:gsub("^%*", "")):lower() end
    local function target(name)
        local fm = tostring(name)
        local id = fm:match('^workshop:(%d+)$')
        if id then return 'kpf:/mods/ja_' .. id end
        local stem = fm:gsub('^fms/', '')
        stem = stem:match('^([%w_.%-]+)%.[kK][pP][fF]$') or stem:match('^([%w_.%-]+)%.[zZ][iI][pP]$')
        if stem then return 'kpf:/mods/ja_' .. stem:gsub('%.','_'):lower() end
    end
    local function model(init)
        local top = kex.get_document_from_top(0)
        if not top or not top.document then error('no document') end
        local doc = top.document
        local parent = doc:QuerySelector('body') or doc
        local host
        local rows, seq = {}, {}
        local ok, err = pcall(function()
            if init then shock2.mods_enable('') end
            host = parent:AppendChild(doc:CreateElement('div'))
            host:SetAttribute('style', 'position:absolute;left:-10000px;width:1px;height:1px;')
            host.inner_rml = '<div data-model="shock2_mods"><span data-for="installed_mods" data-attr-modname="it.name" data-class-cdg_enabled="it.enabled"></span></div>'
            rmlui.contexts.main:Update()
            for _, row in ipairs(host:GetElementsByTagName('span') or {}) do
                local p = row.attributes.modname
                if type(p) == 'string' and p ~= '' then
                    local id = key(p)
                    if rows[id] then error('duplicate model row: '..id) end
                    rows[id] = {raw=p, enabled=row:IsClassSet('cdg_enabled')}
                    seq[#seq+1] = id
                end
            end
        end)
        if host then pcall(function() parent:RemoveChild(host) end) end
        if not ok then error(err) end
        return rows, seq
    end
    local function campaign_name()
        local top = kex.get_document_from_top(0)
        if not top or not top.document then error('no campaign document') end
        local doc = top.document
        local parent = doc:QuerySelector('body') or doc
        local host
        local ok, result = pcall(function()
            host = parent:AppendChild(doc:CreateElement('div'))
            host:SetAttribute('style', 'position:absolute;left:-10000px;width:1px;height:1px;')
            host.inner_rml = '<div data-model="campaigns"><span data-attr-fmname="selected_campaign.name"></span></div>'
            rmlui.contexts.main:Update()
            local rows = host:GetElementsByTagName('span') or {}
            local name = rows[1] and rows[1].attributes.fmname
            if type(name) == 'string' and name ~= '' then return name end
            return nil
        end)
        if host then pcall(function() parent:RemoveChild(host) end) end
        if not ok then error(result) end
        return result
    end
    -- Only the Russian bridge is managed here. Recognize the known Brazilian
    -- and Portuguese naming conventions to avoid promoting them as ordinary mods.
    local function translation(id)
        local stem = id:match('^kpf:/mods/(.+)$')
        if not stem then return false end
        return stem:match('^ja_.+$') or stem:match('^ptbr%-cdg_.+$')
            or stem:match('^ptbr_.+$') or stem:match('^cdg_ptbr_.+$')
            or stem:match('^pt_.+$')
    end
    local function safe_path(raw)
        local path = raw:gsub('^%*','')
        if path:match('^kpf:/mods/[A-Za-z0-9_.%-]+$') or path:match('^workshop:%d+$') then
            return path
        end
        return nil
    end
    -- Read the native options model without changing the user's settings.
    local function flag(v)
        local x=tostring(v):lower()
        if x=='1' or x=='true' or x=='1.0' then return true end
        if x=='0' or x=='false' or x=='0.0' then return false end
        return nil
    end
    local function official_options()
        local top=kex.get_document_from_top(0)
        if not top or not top.document then return nil,nil end
        local doc=top.document
        local parent=doc:QuerySelector("body") or doc
        local host
        local hd,sfx
        local ok,err=pcall(function()
            host=parent:AppendChild(doc:CreateElement('div'))
            host:SetAttribute('style','position:absolute;left:-10000px;width:1px;height:1px;')
            host.inner_rml='<div data-model="thief_options"><span data-attr-hdflag="thiefee" data-attr-sfxflag="t1rsfx" data-class-hdon="thiefee == 1" data-class-hdoff="thiefee == 0" data-class-sfxon="t1rsfx == 1" data-class-sfxoff="t1rsfx == 0"></span></div>'
            rmlui.contexts.main:Update()
            local row=(host:GetElementsByTagName('span') or {})[1]
            if row then
                local h,a=row.attributes.hdflag,row.attributes.sfxflag
                log('OPTIONS RAW hd='..tostring(h)..' sound='..tostring(a))
                hd,sfx=flag(h),flag(a)
                if hd==nil then
                    if row:IsClassSet('hdon') then hd=true elseif row:IsClassSet('hdoff') then hd=false end
                end
                if sfx==nil then
                    if row:IsClassSet('sfxon') then sfx=true elseif row:IsClassSet('sfxoff') then sfx=false end
                end
            end
        end)
        if host then pcall(function() parent:RemoveChild(host) end) end
        if not ok then log('OPTIONS PROBE ERROR '..tostring(err)) end
        for _,n in ipairs({'thiefee','t1rsfx','t1fixed'}) do
            local success,v=pcall(function() return kex.cvar_get(n) end)
            log('CVAR '..n..' ok='..tostring(success)..' value='..tostring(v))
        end
        log('OPTIONS RESULT hd='..tostring(hd)..' sound='..tostring(sfx))
        return hd,sfx
    end
    local function sync(name, phase, staged)
        local rows, seq = model(not staged)
        local hd,sfx=official_options()
        local chain = BASE
        local wanted = target(name)
        local root_guard = false
        local conventional = {}
        local foreign = {}
        for i, id in ipairs(seq) do
            local row = rows[id]
            log('ROW '..i..' raw='..row.raw..' enabled='..tostring(row.enabled))
            if row.enabled then
                if translation(id) then
                    foreign[#foreign+1] = id
                    root_guard = true
                    log('TRANSLATION '..id)
                else
                    local path = safe_path(row.raw)
                    if path then conventional[#conventional+1] = path
                    else log('UNSUPPORTED '..row.raw); end
                end
            end
        end
        -- Diagnostic only: the Dark config variable may not be exposed as a KEX cvar.
        local ok, native = pcall(function() return kex.cvar_get('mod_path') end)
        log('NATIVE MOD_PATH ok='..tostring(ok)..' value='..tostring(native))
        if tostring(name):lower() == 'the dark project' and root_guard then
            -- Existing VIP roots remain first. Preserve model order for ordinary
            -- mods; put the original resource root ahead of foreign translations.
            if hd==nil or sfx==nil then
                log('GUARD SKIPPED: official preference unknown; native baseline preserved')
                kex.execute('set uber_mod_path '..BASE)
                return
            end
            for _, path in ipairs(conventional) do chain = chain..'+'..path end
            -- t1fixed is active in the backed-up cam_mod.ini for THIS test only.
            -- No production assumption about its state.
            if hd then chain=chain..'+kpf:/mods/thiefee' end
            if sfx then chain=chain..'+kpf:/mods/t1rsfx' end
            chain=chain..'+kpf:/mods/t1fixed+kpf:'
            log('HOME OFFICIAL hd='..tostring(hd)..' sound='..tostring(sfx)..' fixes=active-test-snapshot')
            if #chain > 255 or #conventional + 6 > 63 then
                log('LIMIT: refusing oversized priority chain; using native baseline')
                chain = BASE
            end
            log('HOME NORMAL='..table.concat(conventional,'+')..' FOREIGN='..table.concat(foreign,'+'))
        elseif tostring(name):lower() ~= 'the dark project' then
            -- Keep the selected translation first and existing VIP roots intact.
            -- Promote enabled conventional mods in native list order.
            -- Never promote the original resource root or official packs here:
            -- the active FM must retain precedence over those resources.
            local row = wanted and rows[wanted]
            if row and row.enabled then
                local path = safe_path(row.raw)
                if path then chain = path..'+'..BASE end
            end
            local fallback=chain
            if root_guard then
                for _,path in ipairs(conventional) do chain=chain..'+'..path end
                if #chain > 255 or #conventional + 3 > 63 then
                    log('FM LIMIT: retaining H4 priority')
                    chain=fallback
                end
                log('FM NORMAL='..table.concat(conventional,'+')..' FOREIGN='..table.concat(foreign,'+'))
            end
        end
        if #chain > 255 then error('uber_mod_path too long') end
        kex.execute('set uber_mod_path ' .. chain)
        log(phase .. ' FM=' .. tostring(name) .. ' TARGET=' .. chain)
    end
    if thief and not thief._cdg_home_h6 then
        local selected, busy, active
        local select_native, load_native = thief.select_campaign, thief.load_campaign
        local function safe_sync(name, phase, staged)
            if busy then return end
            busy = true
            local ok, err = pcall(sync, name, phase, staged)
            busy = false
            if not ok then
                pcall(function() kex.execute('set uber_mod_path ' .. BASE) end)
                log('ERROR ' .. tostring(err))
            end
        end
        thief.select_campaign = function(name)
            local result = select_native(name)
            selected = name
            safe_sync(name, 'SELECT')
            return result
        end
        thief.load_campaign = function(...)
            local ok, name = pcall(campaign_name)
            if not ok then log('CAMPAIGN PROBE ERROR ' .. tostring(name)); name = nil end
            name = name or selected
            if name then active=name; safe_sync(name, 'PRELOAD') else log('PRELOAD no campaign name; leaving priority unchanged') end
            return load_native(...)
        end
        thief._cdg_home_h6_sync=function(name,phase)
            if phase=='STARTUP' then active=name end
            return safe_sync(name,phase)
        end
        -- The native mods.lua calls shock2.mods_apply when the player presses Apply.
        -- Before native reload, use the staged model without invoking mods_enable.
        -- Recheck after native apply, which may reconstruct resource paths.
        local native_apply=shock2.mods_apply
        local applying=false
        local function apply_sync(phase)
            local name=active
            if not name then
                local ok,n=pcall(campaign_name)
                if ok then name=n end
            end
            if name then safe_sync(name,phase,true)
            else log(phase..' unresolved active campaign') end
        end
        shock2.mods_apply=function(...)
            if applying then return native_apply(...) end
            applying=true
            apply_sync('APPLY_BEFORE')
            local ok,result=pcall(native_apply,...)
            applying=false
            if not ok then
                log('NATIVE APPLY ERROR '..tostring(result))
                error(result)
            end
            apply_sync('APPLY_AFTER')
            return result
        end
        log('APPLY HOOK installed')
        thief._cdg_home_h6 = true
        log('installed; H5 priority plus native Apply hook; no mod_path edits')
    end
    -- The native main menu loads main.lua before modscript.lua.
    -- One initial sync, with the same campaign probe used in PRELOAD.
    if thief and main and type(main.on_show)=='function' and not main._cdg_home_h6_hook then
        local original_show=main.on_show
        main.on_show=function(doc)
            local result=original_show(doc)
            if not thief._cdg_home_h6_startup and not thief._cdg_home_h6_starting and doc and doc:QuerySelector('main_campaign') then
                thief._cdg_home_h6_starting=true
                local ok,name=pcall(function()
                    local n=campaign_name()
                    if not n then thief.build_campaign_list(); n=campaign_name() end
                    return n
                end)
                if ok and name then
                    thief._cdg_home_h6_startup=true
                    thief._cdg_home_h6_sync(name,'STARTUP')
                else
                    log('STARTUP PROBE unresolved '..tostring(name))
                end
                thief._cdg_home_h6_starting=false
            end
            return result
        end
        main._cdg_home_h6_hook=true
    end
end
