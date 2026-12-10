local sourceLineFormat = "|cff22CCFF%s|r"

local original_SetTooltipMoney = SetTooltipMoney
function SetTooltipMoney(frame, money)
    if frame.insideHook then
        frame.tooltipMoney = tonumber(money) or 0
    else
        original_SetTooltipMoney(frame, money)
    end
end

local function setLinePattern(format, textPattern)
    local pattern = string.gsub(format, "(%p)", "%%%1")
    pattern = string.gsub(pattern, "%%%%s", textPattern or ".+")
    pattern = string.gsub(pattern, "%%%%d", function() return "(%d+)" end)
    return "^%s*"..pattern.."%s*$"
end

local setNamePattern = setLinePattern(ITEM_SET_NAME or "%s (%d/%d)", "(.+)")
local setBonusPattern = setLinePattern(ITEM_SET_BONUS or "Set: %s")
local inactiveSetBonusPattern = setLinePattern(ITEM_SET_BONUS_GRAY or "(%d) Set: %s")

local function stripTooltipColors(text)
    return (string.gsub(string.gsub(text, "|c%x%x%x%x%x%x%x%x", ""), "|r", ""))
end

local function isSetBonusLine(text)
    return string.find(text, setBonusPattern) or string.find(text, inactiveSetBonusPattern)
end

local function getLocalizedSetName(itemID, reference)
    if C_Item and type(C_Item.GetItemSetInfo) == "function" then
        local set = C_Item.GetItemSetInfo(reference.id)
        if set and set.items then
            for _, memberID in ipairs(set.items) do
                if memberID == itemID then return set.name end
            end
        end
    end
end

local function hasNativeTier3Bonuses(tooltip, itemID, reference, referenceTitle)
    local tooltipName = tooltip:GetName()
    local matchingSet
    for i = 1, tooltip:NumLines() do
        local line = _G[tooltipName.."TextLeft"..i]
        local text = stripTooltipColors(line and line:IsShown() and line:GetText() or "")
        local _, _, setName = string.find(text, setNamePattern)
        if setName then
            matchingSet = not reference or setName == reference.name or setName == getLocalizedSetName(itemID, reference)
        elseif text == referenceTitle then
            matchingSet = false
        elseif matchingSet and isSetBonusLine(text) then
            return true
        end
    end
    return false
end

local function hideTier3SetSection(tooltip, referenceTitle)
    local tooltipName = tooltip:GetName()
    local lines = {}
    local piecesRemaining = 0
    local removedSetLine

    for i = 1, tooltip:NumLines() do
        local left = _G[tooltipName.."TextLeft"..i]
        local right = _G[tooltipName.."TextRight"..i]
        local text = left and left:IsShown() and left:GetText() or ""
        local rightText = right and right:IsShown() and right:GetText() or ""
        local plainText = stripTooltipColors(text)
        local _, _, _, _, setSize = string.find(plainText, setNamePattern)
        local isSetBonus = plainText == referenceTitle or isSetBonusLine(plainText)
        local hasText = string.find(plainText, "%S")

        if setSize or isSetBonus or piecesRemaining > 0 then
            removedSetLine = true
            if setSize then
                piecesRemaining = tonumber(setSize)
            elseif isSetBonus then
                piecesRemaining = 0
            elseif hasText then
                piecesRemaining = piecesRemaining - 1
            end
            local lastLine = lines[table.getn(lines)]
            if lastLine and lastLine.blank then table.remove(lines) end
        else
            local r, g, b = 1, 1, 1
            if left then r, g, b = left:GetTextColor() end
            if rightText ~= "" then
                local rr, rg, rb = right:GetTextColor()
                table.insert(lines, { text, r, g, b, rightText, rr, rg, rb })
            else
                table.insert(lines, { text, r, g, b, blank = not hasText })
            end
        end
    end

    if not removedSetLine or table.getn(lines) == 0 then return end
    local itemID, spellID, money = tooltip.itemID, tooltip.spellID, tooltip.tooltipMoney
    tooltip:ClearLines()
    tooltip.itemID, tooltip.spellID, tooltip.tooltipMoney = itemID, spellID, money
    for _, line in ipairs(lines) do
        if line[5] then
            tooltip:AddDoubleLine(line[1], line[5], line[2], line[3], line[4], line[6], line[7], line[8])
        else
            tooltip:AddLine(line[1] ~= "" and line[1] or " ", line[2], line[3], line[4], 1)
        end
    end
end

local function addDisenchantLines(tooltip, itemID)
    if AtlasLootCharDB.ShowDisenchant == false then return end
    local outcomes = AtlasLoot.DisenchantLootTables[AtlasLoot.DisenchantLootByItem[itemID]]
    if not outcomes then return end
    local lineCount = tooltip:NumLines()
    if lineCount == 0 then return end

    local heading = AtlasLoot.L["Disenchants into"]
    local tooltipName = tooltip:GetName()
    if tooltipName then
        for i = 1, lineCount do
            local line = _G[tooltipName.."TextLeft"..i]
            if line and line:IsShown() and line:GetText() == heading then return end
        end
    end

    tooltip:AddLine(" ")
    tooltip:AddLine(heading, 1, 0.82, 0)
    for _, outcome in ipairs(outcomes) do
        local materialID, minimum, maximum, chance = unpack(outcome)
        local material = AtlasLoot.DisenchantMaterials[materialID]
        local name, _, quality = GetItemInfo(materialID)
        local _, _, _, color = GetItemQualityColor(quality or material[2])
        local materialName = color.."["..(name or material[1]).."]|r"
        local quantity = tostring(minimum)
        if minimum ~= maximum then
            quantity = minimum.."-"..maximum
        end
        tooltip:AddDoubleLine(quantity.."x "..materialName, string.format("%g%%", chance), 1, 1, 1, 1, 1, 1)
    end
end

local function addColoredSource(tooltip, source)
    local line = string.format(sourceLineFormat, source)
    tooltip:AddLine(line)
    tooltip.atlasLootLine = line
end

-- OctoWoW Phase 2. Lower Karazhan Halls and Karazhan Crypt are already open.
local deferredRecipeZones = {
    [AtlasLoot.L["Emerald Sanctum"]] = true,
    [AtlasLoot.L["Ruins of Ahn'Qiraj"]] = true,
    [AtlasLoot.L["Temple of Ahn'Qiraj"]] = true,
    ["Ahn'Qiraj Temple"] = true,
    [AtlasLoot.L["Timbermaw Hold"]] = true,
    [AtlasLoot.L["Naxxramas"]] = true,
    [AtlasLoot.L["Upper Karazhan Halls"]] = true,
    ["Tower of Karazhan"] = true,
}

local function getSourceText(itemID, spellID)
    local source = AtlasLoot.TooltipStringsItem[itemID] or AtlasLoot.TooltipStringsSpell[spellID]
    if source and source ~= "" then
        local _, _, zone = string.find(source, "^(.-) %- ")
        if not (AtlasLoot.BoERecipeItems[itemID] and deferredRecipeZones[zone]) then return source end
    end
    local references = AtlasLoot.TooltipReferenceItem[itemID]
    if references then return references[1] end
    if AtlasLoot.BoERecipeItems[itemID] then return AtlasLoot.L["No source was found"] end
end

local function sourceName(source)
    return (string.gsub(source, " %([%d%.]+%%%)$", ""))
end

local function addSourceText(tooltip, itemID, spellID)
    local source = getSourceText(itemID, spellID)
    if not source then return end
    addColoredSource(tooltip, source)

    local references = AtlasLoot.TooltipReferenceItem[itemID]
    if not references then return end
    local seen = { [sourceName(source)] = true }
    local count = 1
    for _, reference in ipairs(references) do
        local name = sourceName(reference)
        if not seen[name] then
            addColoredSource(tooltip, reference)
            seen[name] = true
            count = count + 1
            if count == 3 then break end
        end
    end
end

function AtlasLoot.AddSourceLine(tooltip)
    local itemID = tonumber(tooltip.itemID) or 0
    -- Keep matching client set bonuses and use the labeled reference when they are missing.
    if (tooltip == AtlasLootTooltip or tooltip == AtlasLootTooltip2) and AtlasLoot.Tier3Items[itemID]
        and tooltip:NumLines() > 0 then
        local reference = AtlasLoot.Tier3SetReferences[itemID]
        local title = reference and "Turtle WoW reference - "..reference.name or "Turtle WoW reference unavailable"
        if not hasNativeTier3Bonuses(tooltip, itemID, reference, title) then
            hideTier3SetSection(tooltip, title)
            tooltip:AddLine(" ")
            tooltip:AddLine(title, 1, 0.82, 0, 1)
            if reference then
                for _, bonus in ipairs(reference) do
                    local text = string.format("(%d) Set: %s", bonus[1], bonus[2])
                    tooltip:AddLine(text, 0.8, 0.8, 0.8, 1)
                end
            end
        end
    end
    if AtlasLootCharDB.ShowSource then
        local spellID = tonumber(tooltip.spellID) or 0
        if itemID > 0 or spellID > 0 then
            addSourceText(tooltip, itemID, spellID)
        end
    end
    addDisenchantLines(tooltip, itemID)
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
            self.itemID = itemID or AtlasLoot.GetIDFromItemLink(itemLink)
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

-- Resolve catalog labels after the standard item sources have been indexed.
for _, page in pairs(AtlasLoot_Data.AtlasLootBoERecipes) do
    for _, row in ipairs(page) do
        row[5] = row[5]..getSourceText(row[2])
    end
end
