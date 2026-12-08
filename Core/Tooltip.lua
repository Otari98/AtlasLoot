local sourceLineFormat = "|cff22CCFF%s|r"

local original_SetTooltipMoney = SetTooltipMoney
function SetTooltipMoney(frame, money)
    if frame.insideHook then
        frame.tooltipMoney = tonumber(money) or 0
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
            end
        end
    end
    local money = tonumber(tooltip.tooltipMoney) or 0
    if money > 0 then
        original_SetTooltipMoney(tooltip, money)
    end
    tooltip:Show()
end

function AtlasLoot.HookTooltip(tooltip)
    if not (tooltip and type(tooltip.GetFrameType) == "function" and tooltip:GetFrameType() == "GameTooltip") then
        return
    end

    if type(tooltip.HookScript) == "function" then
        tooltip:HookScript("OnTooltipSetItem", function(self)
            local itemName, itemLink, itemID = self:GetItem()
            self.itemID = itemID
        end)
        tooltip:HookScript("OnTooltipSetSpell", function(self)
            local name, rank, spellID = self:GetSpell()
            self.spellID = spellID
        end)
        tooltip:HookScript("OnTooltipCleared", function(self)
            self.itemID = nil
            self.spellID = nil
            self.atlasLootLine = nil
            self.tooltipMoney = 0
        end)
        for _, method in pairs({
            "SetBagItem","SetInventoryItem","SetLootRollItem","SetLootItem","SetMerchantItem","SetQuestLogItem",
            "SetQuestItem","SetHyperlink","SetInboxItem","SetCraftItem","SetCraftSpell","SetTradeSkillItem",
            "SetAuctionItem","SetAuctionSellItem","SetTradePlayerItem","SetTradeTargetItem","SetAction","SetBuybackItem"
        }) do
            hooksecurefunc(tooltip, method, AtlasLoot.AddSourceLine)
        end
        return
    end

    local original_SetBagItem = tooltip.SetBagItem
    function tooltip.SetBagItem(self, container, slot)
        self.insideHook = true
        local hasCooldown, repairCost = original_SetBagItem(self, container, slot)
        self.insideHook = nil
        self.itemID = AtlasLoot.GetIDFromItemLink(GetContainerItemLink(container, slot))
        AtlasLoot.AddSourceLine(self)
        return hasCooldown, repairCost
    end

    local original_SetInventoryItem = tooltip.SetInventoryItem
    function tooltip.SetInventoryItem(self, unit, slot, nameOnly)
        self.insideHook = true
        local hasItem, hasCooldown, repairCost = original_SetInventoryItem(self, unit, slot, nameOnly)
        self.insideHook = nil
        self.itemID = AtlasLoot.GetIDFromItemLink(GetInventoryItemLink(unit, slot))
        AtlasLoot.AddSourceLine(self)
        return hasItem, hasCooldown, repairCost
    end

    local original_SetLootRollItem = tooltip.SetLootRollItem
    function tooltip.SetLootRollItem(self, rollID)
        self.insideHook = true
        original_SetLootRollItem(self, rollID)
        self.insideHook = nil
        self.itemID = AtlasLoot.GetIDFromItemLink(GetLootRollItemLink(rollID))
        AtlasLoot.AddSourceLine(self)
    end

    local original_SetLootItem = tooltip.SetLootItem
    function tooltip.SetLootItem(self, slot)
        self.insideHook = true
        original_SetLootItem(self, slot)
        self.insideHook = nil
        self.itemID = AtlasLoot.GetIDFromItemLink(GetLootSlotLink(slot))
        AtlasLoot.AddSourceLine(self)
    end

    local original_SetMerchantItem = tooltip.SetMerchantItem
    function tooltip.SetMerchantItem(self, merchantIndex)
        self.insideHook = true
        original_SetMerchantItem(self, merchantIndex)
        self.insideHook = nil
        self.itemID = AtlasLoot.GetIDFromItemLink(GetMerchantItemLink(merchantIndex))
        AtlasLoot.AddSourceLine(self)
    end

    local original_SetQuestLogItem = tooltip.SetQuestLogItem
    function tooltip.SetQuestLogItem(self, itemType, index)
        self.insideHook = true
        original_SetQuestLogItem(self, itemType, index)
        self.insideHook = nil
        self.itemID = AtlasLoot.GetIDFromItemLink(GetQuestLogItemLink(itemType, index))
        AtlasLoot.AddSourceLine(self)
    end

    local original_SetQuestItem = tooltip.SetQuestItem
    function tooltip.SetQuestItem(self, itemType, index)
        self.insideHook = true
        original_SetQuestItem(self, itemType, index)
        self.insideHook = nil
        self.itemID = AtlasLoot.GetIDFromItemLink(GetQuestItemLink(itemType, index))
        AtlasLoot.AddSourceLine(self)
    end

    local original_SetHyperlink = tooltip.SetHyperlink
    function tooltip.SetHyperlink(self, arg1)
        self.insideHook = true
        original_SetHyperlink(self, arg1)
        self.insideHook = nil
        self.itemID = AtlasLoot.GetIDFromItemLink(arg1)
        self.spellID = AtlasLoot.GetSpellIDFromLink(arg1)
        AtlasLoot.AddSourceLine(self)
    end

    local original_SetInboxItem = tooltip.SetInboxItem
    function tooltip.SetInboxItem(self, mailID, attachmentIndex)
        self.insideHook = true
        original_SetInboxItem(self, mailID, attachmentIndex)
        self.insideHook = nil
        if GetInboxItemLink then
            self.itemID = AtlasLoot.GetIDFromItemLink(GetInboxItemLink(mailID, attachmentIndex))
        else
            self.itemID = AtlasLoot.GetItemIDByName(GetInboxItem(mailID, attachmentIndex))
        end
        AtlasLoot.AddSourceLine(self)
    end

    local original_SetCraftItem = tooltip.SetCraftItem
    function tooltip.SetCraftItem(self, skill, slot)
        self.insideHook = true
        original_SetCraftItem(self, skill, slot)
        self.insideHook = nil
        self.itemID = AtlasLoot.GetIDFromItemLink(GetCraftReagentItemLink(skill, slot))
        AtlasLoot.AddSourceLine(self)
    end

    local original_SetCraftSpell = tooltip.SetCraftSpell
    function tooltip.SetCraftSpell(self, slot)
        self.insideHook = true
        original_SetCraftSpell(self, slot)
        self.insideHook = nil
        self.itemID = AtlasLoot.GetIDFromItemLink(GetCraftItemLink(slot))
        AtlasLoot.AddSourceLine(self)
    end

    local original_SetTradeSkillItem = tooltip.SetTradeSkillItem
    function tooltip.SetTradeSkillItem(self, skillIndex, reagentIndex)
        self.insideHook = true
        original_SetTradeSkillItem(self, skillIndex, reagentIndex)
        self.insideHook = nil
        if reagentIndex then
            self.itemID = AtlasLoot.GetIDFromItemLink(GetTradeSkillReagentItemLink(skillIndex, reagentIndex))
        else
            self.itemID = AtlasLoot.GetIDFromItemLink(GetTradeSkillItemLink(skillIndex))
        end
        AtlasLoot.AddSourceLine(self)
    end

    local original_SetAuctionItem = tooltip.SetAuctionItem
    function tooltip.SetAuctionItem(self, atype, index)
        self.insideHook = true
        original_SetAuctionItem(self, atype, index)
        self.insideHook = nil
        self.itemID = AtlasLoot.GetIDFromItemLink(GetAuctionItemLink(atype, index))
        AtlasLoot.AddSourceLine(self)
    end

    local original_SetAuctionSellItem = tooltip.SetAuctionSellItem
    function tooltip.SetAuctionSellItem(self)
        self.insideHook = true
        original_SetAuctionSellItem(self)
        self.insideHook = nil
        local name, texture, count, quality, canUse, price, maxStack, itemLink = GetAuctionSellItemInfo()
        if itemLink then
            self.itemID = AtlasLoot.GetIDFromItemLink(itemLink)
        else
            self.itemID = AtlasLoot.GetItemIDByName(name)
        end
        AtlasLoot.AddSourceLine(self)
    end

    local original_SetTradePlayerItem = tooltip.SetTradePlayerItem
    function tooltip.SetTradePlayerItem(self, index)
        self.insideHook = true
        original_SetTradePlayerItem(self, index)
        self.insideHook = nil
        self.itemID = AtlasLoot.GetIDFromItemLink(GetTradePlayerItemLink(index))
        AtlasLoot.AddSourceLine(self)
    end

    local original_SetTradeTargetItem = tooltip.SetTradeTargetItem
    function tooltip.SetTradeTargetItem(self, index)
        self.insideHook = true
        original_SetTradeTargetItem(self, index)
        self.insideHook = nil
        self.itemID = AtlasLoot.GetIDFromItemLink(GetTradeTargetItemLink(index))
        AtlasLoot.AddSourceLine(self)
    end

    local original_OnHide = tooltip:GetScript("OnHide")
    tooltip:SetScript("OnHide", function()
        if original_OnHide then original_OnHide(tooltip) end
        tooltip.itemID = nil
        tooltip.spellID = nil
        tooltip.atlasLootLine = nil
        tooltip.tooltipMoney = 0
    end)
end

local AtlasLootTip = CreateFrame("Frame", "AtlasLootTip", GameTooltip)
AtlasLootTip:SetScript("OnShow", function()
    if not (aux_frame and aux_frame:IsShown()) then return end
    local focus = GetMouseFocus()
    if not focus then return end
    local parent = focus:GetParent()
    if not (parent and parent.row and parent.row.record) then return end
    GameTooltip.itemID = tonumber(parent.row.record.item_id)
    AtlasLoot.AddSourceLine(GameTooltip)
end)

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

