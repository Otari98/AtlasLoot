local sourceLineFormat = "|cff22CCFF%s|r"

local insideHook = {}
local tooltipMoney = {}

local original_SetTooltipMoney = SetTooltipMoney
function SetTooltipMoney(frame, money)
    if insideHook[frame] then
        tooltipMoney[frame] = tonumber(money) or 0
    else
        original_SetTooltipMoney(frame, money)
    end
end

function AtlasLoot.AddSourceLine(tooltip)
    if AtlasLootCharDB.ShowSource then
        local itemID = tonumber(tooltip.itemID) or 0
        local spellID = tonumber(tooltip.spellID) or 0
        if itemID > 0 or spellID > 0 then
            local source = AtlasLoot.TooltipStringsItem[itemID] or AtlasLoot.TooltipStringsSpell[spellID]
            if source and source ~= "" then
                local str = string.format(sourceLineFormat, source)
                tooltip:AddLine(str)
                tooltip.atlasLootLine = str
                tooltip:Show()
            end
        end
    end
    local money = tonumber(tooltipMoney[tooltip]) or 0
    if money > 0 then
        original_SetTooltipMoney(tooltip, money)
        tooltip:Show()
    end
end

local TooltipMethods = {
    SetBagItem = function(self, container, slot)
        self.itemID = AtlasLoot.GetIDFromItemLink(GetContainerItemLink(container, slot))
    end,
    SetInventoryItem = function(self, unit, slot, nameOnly)
        self.itemID = AtlasLoot.GetIDFromItemLink(GetInventoryItemLink(unit, slot))
    end,
    SetLootRollItem = function(self, rollID)
        self.itemID = AtlasLoot.GetIDFromItemLink(GetLootRollItemLink(rollID))
    end,
    SetLootItem = function(self, slot)
        self.itemID = AtlasLoot.GetIDFromItemLink(GetLootSlotLink(slot))
    end,
    SetMerchantItem = function(self, merchantIndex)
        self.itemID = AtlasLoot.GetIDFromItemLink(GetMerchantItemLink(merchantIndex))
    end,
    SetQuestLogItem = function(self, itemType, index)
        self.itemID = AtlasLoot.GetIDFromItemLink(GetQuestLogItemLink(itemType, index))
    end,
    SetQuestItem = function(self, itemType, index)
        self.itemID = AtlasLoot.GetIDFromItemLink(GetQuestItemLink(itemType, index))
    end,
    SetHyperlink = function(self, arg1)
        self.itemID = AtlasLoot.GetIDFromItemLink(arg1)
        self.spellID = AtlasLoot.GetSpellIDFromLink(arg1)
    end,
    SetInboxItem = function(self, mailID, attachmentIndex)
        if GetInboxItemLink then
            self.itemID = AtlasLoot.GetIDFromItemLink(GetInboxItemLink(mailID, attachmentIndex))
        else
            self.itemID = AtlasLoot.GetItemIDByName(GetInboxItem(mailID, attachmentIndex))
        end
    end,
    SetCraftItem = function(self, skill, slot)
        self.itemID = AtlasLoot.GetIDFromItemLink(GetCraftReagentItemLink(skill, slot))
    end,
    SetCraftSpell = function(self, slot)
        self.itemID = AtlasLoot.GetIDFromItemLink(GetCraftItemLink(slot))
    end,
    SetTradeSkillItem = function(self, skillIndex, reagentIndex)
        if reagentIndex then
            self.itemID = AtlasLoot.GetIDFromItemLink(GetTradeSkillReagentItemLink(skillIndex, reagentIndex))
        else
            self.itemID = AtlasLoot.GetIDFromItemLink(GetTradeSkillItemLink(skillIndex))
        end
    end,
    SetAuctionItem = function(self, atype, index)
        self.itemID = AtlasLoot.GetIDFromItemLink(GetAuctionItemLink(atype, index))
    end,
    SetAuctionSellItem = function(self)
        local name, texture, count, quality, canUse, price, maxStack, itemLink = GetAuctionSellItemInfo()
        if itemLink then
            self.itemID = AtlasLoot.GetIDFromItemLink(itemLink)
        else
            self.itemID = AtlasLoot.GetItemIDByName(name)
        end
    end,
    SetTradePlayerItem = function(self, index)
        self.itemID = AtlasLoot.GetIDFromItemLink(GetTradePlayerItemLink(index))
    end,
    SetTradeTargetItem = function(self, index)
        self.itemID = AtlasLoot.GetIDFromItemLink(GetTradeTargetItemLink(index))
    end,
}

function AtlasLoot.HookTooltip(tooltip)
    if not (tooltip and type(tooltip.GetFrameType) == "function" and tooltip:GetFrameType() == "GameTooltip") then
        return
    end

    for method, hook in pairs(TooltipMethods) do
        local original = tooltip[method]
        local method, hook = method, hook
        tooltip[method] = function(self, a1, a2, a3)
            insideHook[self] = true
            local r1, r2, r3 = original(self, a1, a2, a3)
            insideHook[self] = nil
            hook(self, a1, a2, a3)
            AtlasLoot.AddSourceLine(self)
            return r1, r2, r3
        end
    end

    local original_OnHide = tooltip:GetScript("OnHide")
    tooltip:SetScript("OnHide", function()
        if original_OnHide then original_OnHide(tooltip) end
        tooltip.itemID = nil
        tooltip.spellID = nil
        tooltip.atlasLootLine = nil
        tooltipMoney[tooltip] = 0
    end)
end

AtlasLoot.HookAddonOrVariable("Tmog", function()
    AtlasLoot.HookTooltip(TmogTooltip)
end)

AtlasLoot.HookTooltip(GameTooltip)
AtlasLoot.HookTooltip(ItemRefTooltip)
AtlasLoot.HookTooltip(AtlasLootTooltip)
AtlasLoot.HookTooltip(AtlasLootTooltip2)

for _, key in ipairs({"AtlasLootItems","AtlasLootWBItems","AtlasLootWorldEvents"}) do
    for dataID, data in pairs(AtlasLoot_Data[key]) do
        for _, record in ipairs(data) do
            local itemID = tonumber(record[2])
            local droprate = record[6]
            local source = AtlasLoot.TooltipStringsItem[itemID]
            if itemID and itemID > 0 and dataID ~= "VanillaKeys" and not source then
                local dungeon = AtlasLoot.GetLootTableParentName(dataID)
                local boss = AtlasLoot.GetWishListSubheadingBoss(dataID)
                if dungeon and boss and droprate and droprate ~= "" then
                    local str = string.format("%s - %s (%s)", dungeon, boss, droprate)
                    AtlasLoot.TooltipStringsItem[itemID] = str
                    local container = record[8]
                    if type(container) == "table" then
                        for _, row in ipairs(container) do
                            for _, id in ipairs(row) do
                                if not AtlasLoot.TooltipStringsItem[id] then AtlasLoot.TooltipStringsItem[id] = str end
                            end
                        end
                    end
                end
            end
        end
    end
end

for dataID, data in pairs(AtlasLoot_Data["AtlasLootCrafting"]) do
    for _, record in ipairs(data) do
        local spellID = record[2]
        if type(spellID) == "string" then
            spellID = tonumber(string.sub(spellID, 2))
            if spellID then
                local prof = AtlasLoot.GetLootTableParentName(dataID)
                if prof then
                    local _, _, skill = string.find(record[5] or "", "=so1=(%d+)")
                    if skill then
                        AtlasLoot.TooltipStringsSpell[spellID] = string.format("%s (%s)", prof, skill)
                    else
                        AtlasLoot.TooltipStringsSpell[spellID] = prof
                    end
                end
            end
        end
    end
end

