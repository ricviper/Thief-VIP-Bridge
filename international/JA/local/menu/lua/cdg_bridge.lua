-- Optional legacy RML callback. Native hooks own VIP priority.
cdg_bridge = {}
function cdg_bridge.select(ele)
    return campaign.select(ele)
end
