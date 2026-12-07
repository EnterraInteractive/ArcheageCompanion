# ArcheRage addon API catalog

Generated from the local ArcheRage references by tools/build_api_catalog.py.
This is the inventory of those references. The running client determines which APIs and events an addon can use.
The dumps distinguish declared allowed functions from functions with restricted or unspecified access.
Event declarations identify names. They do not establish payloads, delivery, or permission.

Catalog entries: 1165 declared allowed signatures, 2522 unverified signatures, 879 event declarations, 85 API imports, and 56 object imports.

Source SHA-256 hashes (normalized line endings)

- api_functions.lua 1d597a8d33783bc789c7bda0943dac8267d1caafbd2a7bdd6a09a9bdbbbae849
- ui_functions.lua c36c5d75f9257c73ef1ff69f4af24edc6f4e9baced7b22934a0d0bac6ab8324b
- apitypes.lua c20304806df0c045a03977e7f5cddf4aef8ae8ed218726eec19041e34774b57d

## API and widget signatures

### Game APIs

#### ADDON

Declared allowed

```text
ImportAPI(apiType)
ImportObject(objectType)
GetContent(uiCategory)
ShowContent(uiCategory, arg)
ToggleContent(uiCategory)
ChatLog(logMessage)
```

Restricted or unspecified

```text
RegisterContentWidget(uiCategory)
RegisterContentTriggerFunc(uiCategory)
GetAddonInfos()
SetAddonEnable(name, enable)
SaveAddonInfos()
FireAddon(name)
ReloadAddon(name)
GetFeatureset()
ConnectToServer(serverIP, userId, password)
ReturnToLoginStage()
SendOtpNumber(numStr)
SendPcCertNumber(numStr)
SendSecureCardNumber(ValueStr)
RequestJoin()
RequestFindId()
RequestFindPassword()
GetCurrentWorldId()
GetRaces()
GetRaceCongestions()
GetAimPos()
GetAimLevel()
UnBoardingTransfer()
GetDynamicActionCount()
GetDynamicActionSkill(idx)
ExecuteDynamicAction(idx)
IsDynamicActionSkillToggled(idx)
GetBodyItemCategoryCount()
GetBodyItemCountByCategory(category, race, gender)
GetBodyItemName(category, index, race, gender)
GetTargetCombatRelationship()
GetTargetFactionRelationship()
IsStablerNpc()
RepairPetItems()
GetTotalRepairsForPetItems()
IsRepairmanNpc()
RepairSlaveItems()
GetTotalRepairsForSlaveItems()
RollDice(maxFaces)
IsWebEnable()
GetWebWidgetName()
SendNewsCastByChat(text)
SendPlayDiaryByChat(text)
GetDoodadInfoById(id)
StopChatBubble(qType)
FastForwardQuestChat(bubbleId)
FastBackwardQuestChat(bubbleId)
IsFirstQuestChat(bubbleId)
HasNextQuestChat(bubbleId)
GetQuestChatBubbleNextSpeech(bubbleId, checkTalker)
AdjustQuestChatBubbleAutoFireEnd(bubbleId)
FastBackwardQuestChatByForceSkip()
GetCharacterUiData(key)
SetCharacterUiData(key, table)
ClearCharacterUiData(key)
GetQuestNotifierListUiData()
SetQuestNotifierListUiData(table)
GetQuestContextStateValuesUiData()
SetQuestContextStateValuesUiData(table)
GetAutoToggleSlaveEquipmentUiData()
SetAutoToggleSlaveEquipmentUiData(autoToggle)
GetPortalSortUiData(tabName)
SetPortalSortUiData(tabName, table)
GetRoadmapOptionUiData()
SetRoadmapOptionUiData(table)
GetWorldmapDefaultExpansionLevel()
SetWorldmapDefaultExpansionLevel(level)
ConvertUnitId(npcType)
WidgetClosedByEsc(windowId)
GetCombatResourceUiData()
SetCombatResourceUiData(isOpen)
GetCandidateList(idx)
GetCandidateOnceRetrieveCount()
SetCandidateOnceRetrieveCount(count)
GetCandidateCount()
GetCandidateSelectedIdx()
GetCandidateSelectedIdxOnCurrentPage()
GetCandidatePageStartIdx()
IsEnteredWorld()
IsInClientDrivenZone()
IsEnableSkipClientDriven()
RequestEndClientDrivenIndun()
GetAggroTable(type)
GetCommonFarmInfo(commonFarmType)
GetFarmGorupInfo(farmGroupType)
GetFarmGroupDoodadList(farmGroupType)
RequestRuntimeCommonFarmDoodadInfo()
GetRuntimeCommonFarmDoodadsInfo(farmGroupType)
GetRuntimeCommonFarmDoodadCount(farmGroupType)
GetFarmGroups()
CancelEscape()
GetSystemDungeonStateInfo()
GetSystemDungeonName()
SystemDungeonStateClear()
EnterSystemDungeon(instId)
GetInstanceIndex()
IsExistFileInAFS(name)
NotifyQuestDirectingModeUpdate(prev, next, confirm)
GetImageTextCoords(fontSet, size, key)
SetClipboardText(text)
GetHpBarSplitColors()
GetTipOfDays()
```

#### Console

Declared allowed

```text
GetAttribute(attr)
ExecuteString(str)
```

Restricted or unspecified

```text
GetAttribute(attr)
ExecuteString(str)
```

#### UI

Declared allowed

```text
CreateWidget()
GetScreenWidth()
GetScreenHeight()
GetVirtualMemoryStats()
GetCurrentDP()
GetCurrentPolyCount()
IsDX11Supported()
IsRenderThreadSupported()
GetFrameTime()
GetFrameRate()
GetViewCameraPos()
GetViewCameraDir()
GetViewCameraAngles()
GetUIScale()
SetUIScale(scale, immediatlyeApply)
SetViewCameraFov(fov)
SetViewCameraPos(pos)
SetViewCameraDir(dir)
SetViewCameraAngles(angles)
GetViewCameraFov()
IsPointVisible(point)
GetEntityByName(sEntityName)
SetUseInsertComma(use)
SetEventHandler(eventName, handler)
ReleaseEventHandler(eventName, handler)
GetUIStamp(key)
GetCurrentTimeStamp()
GetAccountUITimeStamp(key)
GetCharacterTodayPlayedTimeStamp()
GetTextureKeyData(filename)
GetTextureData(filename, infoKey)
GetFontColor(key)
GetUIBound(key)
SetUIBound(key, table)
ClearUIBound(key)
GetPermission(category)
InitFontSize()
GetId()
GetServerTimeTable()
```

Restricted or unspecified

```text
GetCursorPosition()
GetCursorWidget()
Log()
DevLog()
Warning()
Error()
SetUIStamp(key, stamp)
SetAccountUITimeStamp(key)
SetCharacterTodayPlayedTimeStamp()
CheckTextureToolFileOpen()
GetSmoothPing()
```

#### X2Ability

Restricted or unspecified

```text
IsSkillTrainer()
GetNumSkills()
GetNumSkillsByAbility(ability)
GetSpellBookSkillByAbility(ability, skillIndex)
GetAbilityStr(ability)
GetSkillPoint()
GetAbilitySkillReqPoint()
GetSkillPointInSavedSkillSet(index)
GetBuffInfo(ability, index)
AskResetSkills(abilityIdx)
ResetSkills(index)
GetResetSkillsCost(index)
SwapAbility(oldAbility, newAbility)
CanBuyAbilityChange()
GetAbilityChangeCost()
GetAbilitySetChangeCost()
NumActiveAbility()
GetActiveAbility()
GetActiveAbilityForSkillAlert()
GetAbilityInfo(abilIndex)
GetAllCombatAbility()
IsActiveAbility(index)
GetAbilityLevel(abilityStr)
GetRecommendAbility(activeAbil, category)
CancelPlayerBuff(buffId)
FindAbilityIndexForStr(abilityStr)
IsAbilityChanger()
GetBuffTooltip(buffType, itemLevel)
GetRaceSkillCount(raceStr, genderStr)
GetRaceSkillType(raceStr, genderStr, index)
GetAllMyActabilityInfos()
GetActabilityViewInfo()
GetMyActabilityInfo(actAbilityGroupType)
GetMinActabilityPoint(actAbilityGroupType)
GetMaxActabilityPoint(actAbilityGroupType)
GetPassiveBuffInfo(passiveBuffType)
IsLanguageActability(actAbilityGroupType)
CanUpgradeExpert(actAbilityGroupType)
CanDowngradeExpert(actAbilityGroupType)
UpgradeExpert(actAbilityGroupType)
DowngradeExpert(actAbilityGroupType)
GetDownGradeItemInfo()
GetGradeInfo(grade)
GetMaxGrade()
GetActabilityCountByGrade(grade, viewGroupType)
GetRemainCountToNextGrade(grade, viewGroupType, includeCurCount)
GetActabilityViewGroupName(viewGroupType)
GetExpertMaxCount()
GetExpertCount()
GetIntensifiedExpertCount()
CanExpandExpert()
GetExpandExpertInfo()
ExpandExpert()
GetCurrencyForAbilityChange()
GetCurrencyForAbilitySetChange()
GetCurrencyForSkillsReset()
GetExpandAbilitySetSlotInfo()
RequestExpandAbilitySetSlot()
GetIndexCurrentJobInSavedJobList()
SelectAbilitySetIndex(slotIndex, curJobIndex)
SaveAbilitySet(slotIndex)
DeleteAbilitySet(slotIndex)
ActiveAbilitySet(slotIndex)
GetMaxAbilitySetCount()
GetSavedAbilitySets()
GetSavedSkillSet(slotIndex)
GetSavedPassiveBuffSet(slotIndex)
ResetAbilityView()
GetAbilitySetFreeActivationCountInfo()
SetAbilityToView(index, ability)
GetAbilitySlotCount(index)
GetAbilitySlotName(index)
LearnAbility(ability)
GetAbilitySlotActiveType(index)
GetAbilityActiveSkills(ability)
GetSynergySkills(skillType, isPrecede)
GetUnitStatusSkills(statusType)
GetUnitStatusList(ability1, ability2, ability3)
GetMutationSkillInfo()
SetSelectSpecialAbility(ability)
IsLearnedSpecialAbility(ability)
LearnSpecialAbility(ability)
GetSpecialAbilityLearnItemInfo()
IsSpecialAbility(abilityStr)
GetAbilityFromView(index)
CanHeirLevelUp()
AskHeirLevelUp()
HeirLevelUpItemInfo()
IsAcitveAbilityForHeir(ability)
IsMaxCharHeirLevel()
NeedHeirLevelUpItem()
GetCombatAbilityMax()
GetMyLangauge()
```

#### X2Achievement

Declared allowed

```text
GetAchievementName(type)
GetCategories(kind)
GetSubcategoryInfo(subCategory)
GetCategoryCount(kind, cType, scType, filter)
GetAchievementTracingList(kind)
GetAchievementMainList(kind, sId, filter)
GetAchievementSubList(mainType filter)
GetAchievementInfo(aId)
AddTracingAchievement(aId, inLevel)
RemoveTracingAchievement(aId, inLevel)
IsTracingAchievement(aId, inLevel)
GetTodayAssignmentInfo(todayType, index)
GetTodayAssignmentInfoForChange(todayType, index)
GetTodayAssignmentCount(todayType)
GetTodayAssignmentGoal()
GetTodayAssignmentStatus()
IsTodayAssignmentQuest(todayType, questType)
GetTodayAssignmentResetCount(todayType)
```

Restricted or unspecified

```text
HandleClickTodayAssignment(todayType, index)
ResetTodayAssignment(todayType, index)
```

#### X2Action

Restricted or unspecified

```text
IsActionEmtpty(slot)
GetActionType(slot)
GetActionInfoForActionBar(slot)
GetActionInfo(slot)
GetActionTooltipText(slot)
GetActionCooldown(slot)
GetActionCooldownEx(slot)
IsEmptySlot(slot)
GetActionLastIndex()
SetActionSpell(slot, spellId)
ClearAction(slot)
IsAutoRepeatAction(slot)
IsCurrentAction(slot)
GetComboActionInfo(slot)
PlaceAction(slot)
BaseActionBarEmptySlotCount(slotCnt)
SetActionBarPage(page)
GetActionBarPage()
```

#### X2ArchePass

Restricted or unspecified

```text
GetMyArchePassInfo()
GetMyArchePassRewards()
GetMyArchePassReward(tier, premium)
GetCategories()
GetStatus(archePassType)
GetArchePassInfo(archePassType)
GetArchePassRewards(archePassType)
RemovePass()
StartPass(archePassType)
BuyPass(archePassType)
UpgradePremium()
IsCompleted(archePassType)
GetMissionCompleteCount()
GetMissionChangeCount()
ResetTodayAssignment(todayType, index)
IsPremiumItemTag(itemType)
IsFull()
NormalComplete()
```

#### X2Auction

Restricted or unspecified

```text
IsAuctionNpc()
ClearSearchCondition()
AskAuctionArticle()
SearchAuctionArticle(page, minLevel, maxLevel, grade, category, exactMatch, keywords, minDirectPriceStr, maxDirectPriceStr)
SearchRefresh()
SearchAuctionArticleByPage(page)
SearchMyAuctionArticles(page)
SearchDeclareSiege(page)
BidAuctionArticle(stringId, moneyStr)
DirectPurchaseAuctionArticle(stringId)
PartitionAuctionArticle(stringId, itemStack, bidStackStr)
CancelAuctionArticle(stringId)
SearchedListSort(sortKind)
SetListSort(sortKind)
SetCurTab(tab)
GetSearchedSortInfo()
GetSearchedItemPage()
GetSearchedItemCount()
GetSearchedItemTotalCount()
GetSearchedItemMyTotalCount()
GetSearchedItemInfo(idx)
GetSearchedItemArticleId(idx)
GetSearchedItemPrice(idx)
AttachItemFromPick()
AttachItemFromBag(slotId)
DetachItem(soundPlay)
GetAttachedItemInfo()
GetAttachedItemExist()
SetDuration(duration)
SetPrice(bid, direct)
SetPricePartition(direct, maxStack)
GetPartitionPriceByCount(direct, itemStackCount, bidCount)
CalcDeposit(start, direct, duration)
GetLowestPrice(itemType, itemGrade)
HasPostAuthority()
RequirePostAuthority()
HasHudAuctionAuthority()
IsShowDirectPriceRangeEdit()
SetShowDirectPriceRangeEdit(show)
SearchMyBidList(page)
SetOpen(open)
IsMyPutupArticle(idx)
GetLinkText(idx)
GetCurrencyForFee()
GetCurrencyForBid()
ToggleAuction()
GetAsrGoldLabels()
GetAsrVolLabels()
AskMarketPrice(itemType, itemGrade, askMarketPriceUi)
GetMarkerPricePeriod()
GetPostType()
SetPostType(postType)
SetPartitionBuyMinMaxCount(minStack, maxStack)
GetDepositRatioValue(duration)
GetMaxDepositValue()
GetChargeInfo(itemType)
EnoughByMoneyBuyAuctionItem(price)
PermissionCheckByCraft(craftType)
```

#### X2Bag

Declared allowed

```text
GetBagItemInfo(bagId, slot)
EquipBagItem(slot, isAuxEquip)
```

Restricted or unspecified

```text
PickupBagItemPartial(bagId, slot, amount)
HasPickedItem()
GetMountableBagItemInfo(mountIndex, bagId, slot)
GetMountableSlotItemInfo(slot)
GetRenewItemPreviewTooltipText(bagId, sourceSlot, targetSlot)
GetMountableBagItemTooltipText(mountIndex, bagId, slot)
GetMountableSlotItemTooltipText(slot)
GetBagNumSlots(bagId)
GetMountBagNumSlots(mountIndex, bagId)
UseItemByType(itemType)
GetBagItemSoundType(bagId, slotIndex)
FindBagItem(bagId, impl1)
FindBagItemByEquipSlot(bagId, equipSlot)
CountBagItemByItemType(itemType)
FindFirstBagSlotItemByItemType(itemType)
FindFirstBagItemInfoByItemType(itemType)
CountEmptyBagSlots()
Capacity()
CountItems()
GetBagCooldown(bagSlot)
ItemIdentifier(slot)
ItemDurability(slot)
ItemGemStats(slot)
IsSoulBoundedItem(slot)
ItemStack(slot)
IsLocked(slot)
ItemRepair(slot)
ItemRepairCost(slot)
ItemRequireLevel(slot)
Slots()
SlotByIdx(virtualSlot)
Modified()
ManualSort()
Sync()
CreateTab(iconIdx, tabDescText, groups)
EditTab(tabIdx, iconIdx, tabDescText, groups)
RemoveTab(tabIdx)
SwitchTab(tabIdx)
CurrentTabIdx()
TabCount()
HandleClick(virtualSlot)
HandleDragStart(virtualSlot)
HandleDragRecv(virtualSlot)
HandleUse(virtualSlot)
Confirm()
IsConfirmedSlot(virtualSlot)
IsInvalidSlot(virtualSlot)
TabInfo(tabIdx)
TabInfos()
Expand()
IsExpandable()
CanExpand()
ExpansionCost()
LockSlot(slotIdx)
UnlockSlot(slotIdx)
MoveToEmptyBankSlot(slotIdx)
MoveToEmptyCofferSlot(slotIdx)
MoveToEmptyGuildBankSlot(slotIdx)
GetLinkText(slotIdx)
ExpansionMaxSlotCount()
ExpandedSlotCount()
IsSlotSearched(slotIdx)
SetSearchKeyword(keyword)
GetSearchKeyword()
GetCurrency()
GetAutoUseAAPoint()
SetAutoUseAAPoint(use)
GetCountInBag(itemType)
HasRepairAuthorityInBag()
HandleSelectiveItems()
SetSelectiveItem(idx, checked)
SetSelectiveTryCount(count)
IsBagSlotDimCheck(slotIdx)
```

#### X2Bank

Restricted or unspecified

```text
GetBagItemInfo(slot)
CountEmptyBagSlots()
Capacity()
CountItems()
ItemIdentifier(slot)
ItemDurability(slot)
ItemGemStats(slot)
IsSoulBoundedItem(slot)
ItemStack(slot)
IsLocked(slot)
ItemRepair(slot)
ItemRepairCost(slot)
ItemRequireLevel(slot)
Slots()
SlotByIdx(virtualSlot)
Modified()
ManualSort()
Sync()
CreateTab(iconIdx, tabDescText, groups)
EditTab(tabIdx, iconIdx, tabDescText, groups)
RemoveTab(tabIdx)
SwitchTab(tabIdx)
CurrentTabIdx()
TabCount()
HandleClick(virtualSlot)
HandleDragStart(virtualSlot)
HandleDragRecv(virtualSlot)
HandleUse(virtualSlot)
Confirm()
IsConfirmedSlot(virtualSlot)
IsInvalidSlot(virtualSlot)
IsBankerNpc()
PickupBankItemPartial(slot, amount)
TabInfo(tabIdx)
TabInfos()
Expand()
IsExpandable()
CanExpand()
ExpansionCost()
LockSlot(slotIdx)
UnlockSlot(slotIdx)
MoveToEmptyBagSlot(slotIdx)
Deposit(moneyStr, aaPointStr)
Withdraw(moneyStr, aaPointStr)
GetLinkText(slotIdx)
ExpansionMaxSlotCount()
ExpandedSlotCount()
IsSlotSearched(slotIdx)
SetSearchKeyword(keyword)
GetSearchKeyword()
GetCurrency()
```

#### X2BattleField

Restricted or unspecified

```text
GetMyPickBuffInfos()
PickBuff(buffType)
IsPossiblePickBuff()
GetMyKillstreakSkillsInfos()
IsInInstantGame()
RequestInstanceGame(instanceType)
RequestResetVisitCountInstantGame(battleFieldType)
CancelInstanceGame()
GetGameMode()
GetProgressEntireInfo()
GetProgressTimeInfo()
GetProgressScoreInfo()
GetProgressRankInfo()
GetProgressVictoryConditionInfo()
GetEndReasonInfo()
GetMiniScoreBoardSectionInfos()
GetScoreColumnInfo(miniScoreboard)
GetVersusFactionInfo()
EndKillStreakSound()
AskLeaveInstantGame()
ToggleBattleField()
GetBestRatingReward()
ClearBestRatingReward()
ClearInstantGameCancelInfo()
GetTargetNpcInfo()
OffBanner()
IsInGlobalField()
RequestTryReentryCheck()
RequestTryReentry()
RequestCancelReentry()
RequestLeaveUserList()
GetInstanceName(instanceType)
GetInstanceUiKindList()
GetInstanceListByKind(kind)
GetInstanceRewardMailInfo(instanceType, mailType)
GetDetailInstanceInfo(instanceType)
GetVictoryInfo(instanceType)
IsApplyInstance()
GetApplyInstanceInfo()
GetBannerInfo(instanceType)
GetInstanceRoundResultMessageInfo()
GetFactionInfo()
GetMemberInfo(corpsNo)
GetRewardInfo()
```

#### X2BlessUthstin

Restricted or unspecified

```text
GetBlessUthstinInitItemInfo()
UseBlessUthstinInitStats(pageNumber)
GetBlessUthstinIncreaseMax()
UseBlessUthstinExtendMaxStats()
SetBlessUthstinItemSlotFromPick()
GetBlessUthstinItemInfo()
ClearItemSlot()
GetApplyStatsItemInfo(pageNumber)
UseApplyStatsItem(pageNumber)
ApplyStats,)apply, itemType, incStatsKind, decStatsKind, incStatsPoint, decStatsPoint, pageNumber)
EnterBlessUthstin()
LeaveBlessUthstin()
ExpandBlessUthstinPage()
SelectBlessUthstinPage(pageNumber)
CopyBlessUthstinPage(srcPageNumber, dstPageNumber)
GetCopyCost()
GetSelectCost()
GetActivatedPageNumber()
GetPageCount()
GetExpandItemInfo()
GetMaxPageCount()
GetTotalAppliedStats(pageNumber)
SetPreviewPageNumber(pageNumber)
GetCashItemNeedCount(pageNumber)
GetStatInfo()
```

#### X2Book

Restricted or unspecified

```text
GetBookInfo(bookType)
GetPageInfo(pageType)
```

#### X2BuffSkill

Restricted or unspecified

```text
StartBuffSkill(index)
CanUseBuffSkill(index)
GetNumBuffSkills()
GetBuffSkill(index)
GetBuffSkillCooldown(index)
```

#### X2Butler

Declared allowed

```text
SWAP_EQUIPMENT_MODE()
ADD_GARDEN_MODE()
RECHARGE_COST_MODE()
REGISTER_HARVEST_MODE()
CHANGE_LOOK_MODE()
REGISTER_TRACTOR_MODE()
```

Restricted or unspecified

```text
GetButlerDesc()
GetMyButlerInfo()
GetBindInfo()
GetEquipment(equipSlot)
GetAttribute(attribute)
GetActability(actability)
GetActabilityAdvantage(point)
GetChargeLpInfo()
GetProductionCostFreeChargeCount()
GetMyGardenInfo()
GetMyTractorInfo()
GetMyJobCount()
ChangeName(name)
Unbind()
ChargeLp(amount)
PickupButlerEquipment(slotIdx)
UnequipButlerEquipment(slotIdx)
EnterInteractionMode(mode)
LeaveInteractionMode()
GetActabilityPoint(stat)
ApplyActabiltiyStats(diff)
ResetActabiltiyStat()
GetReservedSlotItem()
SetReservedSlot()
ClearReservedSlot()
GetReservedHarvest()
SetReservedHarvest()
ClearReservedHarvest()
AddGarden()
RemoveGarden(gardenId)
RechargeProductionCost()
GetLookItem()
ChangeLook()
RegisterTractor()
RemoveTractor()
GetMyHarvestInfo()
RegisterHarvest(amount)
UnregisterHarvest(harvestId)
ExpandHarvestSlot()
IsEnableSpecialtyTrade()
GetButlerZoneGroupInfo()
GetSellableZoneGroups()
GetSpecialties(toZoneGroupType)
GetSpecialtyDetailInfo(specialtyTradeType)
RegisterSpecialtyTrade(specialtyTradeType, toZoneGroupType)
UnregisterSpecialtyTrade(specialtyTradeId)
ExpandSpecialtyTradeSlot()
GetMySpecialtyTradeInfo()
GetChargeInfo()
IsButlerHarvestItem(slotIndex)
```

#### X2Camera

Restricted or unspecified

```text
ShakeCamera(shakeInfo)
SetUnitCameraAngles(angles)
IsScreenShotCameraMode()
```

#### X2Chat

Declared allowed

```text
DispatchChatMessage(filter, message)
```

Restricted or unspecified

```text
CreateUserChatChannel(channel, password)
JoinUserChatChannel(channel, password)
LeaveUserChatChannel(channel)
GetChatChannelName(channel)
OpenChat()
GetChatCommands()
ExpressEmotion(text)
DispatchCombatChatMessage(targetFilter, combatFilter, message)
UpdateChatTabInfo(tabId, chatTabInfoTable)
UpdateChatTabFilter(tabId, filtersTable, filterColorsTable)
AddNewChatTabByUser(windowId, name)
DeleteChatTabByUser(tabId)
RenameChatTabByUser(tabId, name)
ClearChatContentByUser(tabId)
GetChatTabInfoTable(tabId)
GetDefaultChatTabInfoTable(tabId)
AllChatWindowIds()
AddItemLinkToActiveChatInput(linkText)
AddQuestLinkToActiveChatInput(linkText)
AddRaidRecruitLinkToActiveChatInput(linkText)
AddSquadRecruitLinkToActiveChatInput(linkText)
AddUrlLinkToActiveChatInput()
IsActivatedChatInput()
ActivateWhisperChatInput(isWhispered)
InitChatWindow()
IsLockedChatWindowByChatTabId(tabId)
LockChatWindowByTabId(tabId, lock)
GetChatOption()
UpdateChatOption(chatOption)
ReportSpammer(targetName, message, chatType)
GetChatChannelInfo(chatType)
UseMegaphone()
GetMegaphoneChannelInfos()
SetMegaphoneWarningMsgState()
GetUrlTextAddr()
SetUrlTextAddr(text, addr)
IsEnableChatChannel(chatType)
```

#### X2Coffer

Restricted or unspecified

```text
GetBagItemInfo(slot)
CountEmptyBagSlots()
Capacity()
CountItems()
ItemIdentifier(slot)
ItemDurability(slot)
ItemGemStats(slot)
IsSoulBoundedItem(slot)
ItemStack(slot)
IsLocked(slot)
ItemRequireLevel(slot)
Slots()
SlotByIdx(virtualSlot)
Modified()
ManualSort()
Sync()
TabAddible()
CreateTab(iconIdx, tabDescText, groups)
EditTab(tabIdx, iconIdx, tabDescText, groups)
RemoveTab(tabIdx)
SwitchTab(tabIdx)
CurrentTabIdx()
TabCount()
CofferWindowClosed()
HandleClick(virtualSlot)
HandleDragStart(virtualSlot)
HandleDragRecv(virtualSlot)
HandleUse(virtualSlot)
Confirm()
IsConfirmedSlot(virtualSlot)
IsInvalidSlot(virtualSlot)
PickupCofferItemPartial(slot, amount)
TabInfo(tabIdx)
TabInfos()
MoveToEmptyBagSlot(slot)
GetLinkText(slotIdx)
IsSlotSearched(slotIdx)
SetSearchKeyword(keyword)
GetSearchKeyword()
IsMyHouseCoffer()
IsPrivateCoffer()
IsManikin()
GetHouseCofferPermission()
GetHouseCofferName()
SetHouseCofferPermission(newPermission)
GetHouseCofferSlotSize()
RetryPendedOpen()
```

#### X2CombatResource

Restricted or unspecified

```text
GetCombatResourceInfo()
GetCombatResourceInfoByGroupType(groupType)
CheckCombatResourceMaxPointByGroupType(groupType)
```

#### X2Craft

Restricted or unspecified

```text
GetCraftingMaterialLimitCount()
GetActabilityGroupInfoByGroupType(groupType)
GetCraftName(craftType)
GetCraftBaseInfo(craftType)
GetCraftMaterialInfo(craftType, doodadId)
GetCraftProductInfo(craftType)
GetExecutableCraftCount(craftType)
ExecuteBatchCraftByType(craftType, doodadId, count)
StopBatchCrafting()
EndCraftingInteraction()
IsWorkingCraft()
GetCraftTypeByItemType(itemType)
GetLeftBatchCount()
IsMyCraftTable()
GetActabilityGroup()
GetACategories()
GetBCategories(category)
GetEquipmentBCateoryInfo()
GetList(categoryA, categoryB)
GetListBySearching(categoryA, actGroup, productSearch, craftable, keyword, isFavorite)
GetListByItemType(itemType)
GetListByFavorite(craftable)
IsEquipmnetACategory(categoryA)
IsVisibleACategory(categoryA)
GetInteratcionTargetId()
GetInteratcionTargetDoodadType()
GetCraftStepInfo(craftType)
ResetCraftOrder()
EnterCraftOrderMode()
LeaveCraftOrderMode()
IsCraftOrderMode()
InteractionWithBoard()
ReleaseInteractionWithBoard()
MakeCraftOrderSheet(craftType, count)
RestoreCraftOrderSheet()
StopCraftOrderSkill()
SearchCraftOrder(actabilityType, sortKind, sortOrder, page, possible)
PostCraftOrder(fee)
CancelCraftOrder(entryId)
ProcessCraftOrder(entryId)
ProcessCraftOrderInstant(entryId)
GetMyCraftOrderEntry()
GetMyCraftOrderSheet()
GetMyCraftOrderInstantEntry(entryId)
GetMinCraftOrderFee(craftType)
RequestCraftOrderFee(craftType)
GetCraftOrderableCount(craftType)
GetCraftOrderCharge()
ClearCraftOrderItemSlot()
SetCraftOrderItemSlotFromPick()
SetRestoreCraftOrderSlot(slotIndex)
ModifyFavoriteCraft(craftType)
UpdateFavoriteCraftsToServer()
```

#### X2Cursor

Restricted or unspecified

```text
GetCursorInfo()
ClearCursor()
GetCursorPickedItemIconInfo()
GetCursorPickedBagItemIndex()
GetCursorPickedBagItemAmount()
```

#### X2Debug

Restricted or unspecified

```text
ReloadScreen()
GetDevMode()
GetSavedLocation(index)
GetPlayerUnit()
GetPlayerId()
IsMaster()
```

#### X2Decal

Restricted or unspecified

```text
SetQuestGuidDecalByIndex(index, type, show)
CanMakeGuidedDecal(questType)
CanMakeDirectionGuide(questType, decal)
GetMaxDecalCount()
SetTargetDecalMaterial(layer, state, material)
SetTargetDecalStartAnimation(layer, state, t1, t2, key1, key2, key3)
SetTargetDecalLoopAnimation(layer, state, t1, t2, t3, key1, key2, key3)
DisableTargetDecal(layer, state, disable)
SetMinimunSizeTargetDecal(size)
DisableTargetDecalLayer(layer, disable)
```

#### X2DialogManager

Restricted or unspecified

```text
SetHandler(taskType, handler)
OnOK(widgetId)
OnCancel(widgetId)
OnTimeOut(widgetId)
SetInfoTable(widgetId, infoTable)
SetCode(widgetId, code)
RequestDialog(handler, ownerWindowId, infoTable)
RequestDefaultDialog(handler, ownerWindowId)
RequestNoticeDialog(handler, ownerWindowId)
Delete(taskType)
DeleteByOwnerWindow(widgetId, dlgName)
RequestTHTransfer()
```

#### X2Dominion

Restricted or unspecified

```text
GetMySiegeZoneGroupTypes()
GetCurSiegePeriodName(zoneGroupType)
GetNextSiegePeriodName(zoneGroupType)
GetCurPeriodStartDate(zoneGroupType)
GetCurPeriodEndDate(zoneGroupType)
GetCurPeriodRemainDate(zoneGroupType)
GetNextPeriodStartDate(zoneGroupType)
GetNextPeriodEndDate(zoneGroupType)
GetNextPeriodRemainDate(zoneGroupType)
GetSiegePeriodStartDate(zoneGroupType)
GetSiegePeriodEndDate(zoneGroupType)
GetReinforceRemainDate(zoneGroupType)
IsReinforceArrived(zoneGroupType)
GetSiegeCurDeffenseExpeditionName(zoneGroupType)
GetSiegeCurOffenseExpeditionName(zoneGroupType)
GetCurDefenseSiegeParticipantCount(zoneGroupType)
GetCurOffenseSiegeParticipantCount(zoneGroupType)
GetSiegeMember(zoneGroupType, index)
GetDominionOriginOwnerFactionName(zoneGroupType)
IsNextSiegePeriodToday(zoneGroupType)
IsSiegeExpedition(zoneGroupType)
IsInSiegeTeam()
GetGuardTowerId(zoneGroupType)
GetGuardTowerHp(zoneGroupType)
GetZoneGroupName(zoneGroupType)
GetRecommendLevelToZoneGroup(zoneGroupType)
GetOwnerFaction(zoneGroupType)
GetOwnerFactionName(zoneGroupType)
GetPeaceTaxMoney(zoneGroupType)
GetPeaceTaxAAPoint(zoneGroupType)
GetTaxRate(zoneGroupType)
ChangeDominionTaxRate(zoneGroupType, taxRate)
IsSiegeWinnerMyFaction(zoneGroupType)
GetSiegeInfoDominion()
GetSiegeTimeInfo()
GetSiegePeriodName()
GetSiegeZoneGroup()
GetSiegeProgressInfo()
GetCurPeriodRemainDateByCurrentZone()
GetSiegeRewardItem()
CanUpdateSiegeSchedule()
IsSiegeSecondHalf(zoneGroupType)
GetSiegeWinScore()
IsOutlawOffensebyMyFaction()
IsNotOutlawOffensebyMyFaction()
```

#### X2Dyeing

Restricted or unspecified

```text
GetInfo()
DyeSample(r, g, b)
Execute()
Leave()
```

#### X2EquipSlotReinforce

Restricted or unspecified

```text
GetMaterialInfo(equipSlotIndex, level)
GetReinforceInfo(equipSlotIndex)
GetAttributeType(equipSlotIndex)
StartReinforceAddExp(equipSlotIndex, materialType)
StartReinforceLevelup(equipSlotIndex)
ChangeLevelEffect(equipSlotIndex, levelEffectIndex)
IsFullExp(equipSlotIndex)
GetSetEffects(attributeType)
GetSetEffectTopLevel(attributeType)
GetAttributeTotalLevel(attributeType)
GetNextSetApplyLevel(attributeType)
GetLevelEffectChangeUIInfo(equipSlotIndex)
GetLevelEffectStep(equipSlotIndex)
GetLevelEffectInfoByEquipSlot(equipSlotIndex)
EnableLevelUp(equipSlotIndex)
HasNextSetEffect(attributeType)
IsInGameShopItemTag(itemType)
SuitableLevelForEquipSlotReinforce()
GetAppliedAllLevelEffect()
GetAppliedAllSetEffect()
GetAppliedAllBundleEffect()
GetTotalReinforceLevel()
GetBundleEffectTopLevel()
GetBundleEffectInfos()
IsWorkingAddExp()
StopCasting()
```

#### X2Equipment

Declared allowed

```text
GetEquippedItemType(equipSlot)
GetEquippedItemTooltipInfo(equipSlot, targetEquippedItem)
```

Restricted or unspecified

```text
SwapPrelimEquipments()
IsMateEquippableSlot(unit, equipSlot)
MateUnequipItem(unit, equipSlot)
PickupMateEquippedItem(unit, equipSlot)
GetEquippedItemInfo(unit, equipSlot)
GetEquippedItemTooltipText(unit, equipSlot)
GetPreliminaryItemTooltipText(equipSlot)
UseEquippedItemByType(itemType)
IsEquippedItemByType(itemType)
FindEquippedItemByType(itemType)
ItemIdentifier(equipSlot)
ItemDurability(equipSlot)
ItemGemStats(equipSlot)
IsSoulBoundedItem(equipSlot)
ItemStack(equipSlot)
IsLocked(equipSlot)
ItemRepairCost(equipSlot)
ItemRequireLevel(equipSlot)
DameagedItemCount()
DameagedItems(n)
GetBackPackGoodsInfo(unit)
GetLinkText(equipSlot)
GetPrelimLinkText(equipSlot)
SecurityLock()
SecurityUnlock()
HasAnyPrelimEquipments()
GetPrelimSlotLockInfo()
SetPrelimSlotLock(slotIdx, lock)
StartPrelimBagInteraction()
EndPrelimBagInteraction()
GetEquipSlotByEquipSlotType(equipSlotType)
```

#### X2EventCenter

Restricted or unspecified

```text
GetAttendanceRewardInfos()
CheckAttendable()
AddAttendance()
GetAttendedDayCount()
RequestGameEventInfo()
GetGameEventInfoCount()
GetGameEventInfo(value)
GetGameEventInfoTitleList(eventFilter)
```

#### X2Faction

Restricted or unspecified

```text
GetFactionList()
GetFactionInfo(id)
GetInterFactionState(id1, id2)
GetTopLevelFaction(id)
GetMyTopLevelFaction()
GetMyTopLevelFactionFromExpedition()
GetSponsorFaction()
CreateExpedition(expeditionName, sponsorId)
DismissExpedition()
LeaveExpedition()
InviteToExpedition(charName)
KickFromExpedition(charName)
ChangeExpeditionRolePolicy(rolePolicy)
ChangeExpeditionMemberRole(charName, roleId)
ChangeExpeditionOwner(charName)
RenameExpedition(newName, byItem)
IsExpedInfoLoaded()
GetMyExpeditionId()
GetMyExpeditionLevel()
IsMyRoleExpeditionOwner()
GetMyExpeditionOwnerName()
GetFactionName(id, isIncludeSysFaction)
IsMyExpeditionMember(charName)
GetAllExpeditionRolePolicies()
GetExpeditionRolePolicy(roleId)
GetExpeditionMyRolePolicy()
GetExpeditionMyRole()
GetExpeditionLevelInfo(expeditionLevel)
GetExpeditionMaxLevel()
GetExpeditionMemberCount()
RequestExpeditionMembers(allMember, startIndex)
GetExpeditionMembersPerPage()
CanInviteExpedition()
GetMyExpeditionContributionPoint()
GetMyExpeditionInfo()
SetExpeditionLevelUp()
CheckExpeditionExpNextDay()
GetExpeditionPublicAssignmentChangeCost()
EnoughExpeditionPublicAssignmentChangeCost()
SetExpeditionNotice(notice)
SetMyExpeditionInterest(interest)
GetExpeditionBuffs(expeditionId)
GetExpeditionBuffAndGrade(buffType, grade)
GetExpeditionBuffAllGradeDesc(buffType)
RequestExpeditionBuffUp(buffType, grade)
RequestExpeditionHouseInfo()
GetExpeditionHouseId()
GetExpeditionHouseInfo()
GetEnemyExpedition()
CanDeclareExpeditionWar()
RequestDeclarationMoney()
DeclareExpeditionWar(id, moneyStr)
GetRemainTimeExpeditionWar()
RequestExpeditionWarKillScore()
GetExpeditionWarKillScore()
RequestExpeditionHistory(type)
GetExpeditionHistory(type)
GetExpeditionWarState()
GetMyExpeditionProtectionTime()
RequestCancelProtection()
GetExpeditionRecord()
RequestExpeditionMyRecruitmentsGet()
RequestExpeditionRecruitmentsGet(info)
RequestExpeditionRecruitmentAdd(interestTable, days, introduce)
RequestExpeditionRecruitmentDel()
RequestExpeditionApplicantsGet()
RequestExpeditionApplicantAdd(expeditionId, memo)
RequestExpeditionApplicantDel(expeditionId)
RequestExpeditionApplicantAccept(charId)
RequestExpeditionApplicantReject(charId)
GetExpeditionRecruitmentPeriod()
GetExpeditionRecruitmentPeriodCost()
RequestIssuanceOfMobilizationOrder(doodadId)
RequestMobilizationOrder(result, heroId, zoneGroupType)
RequestMobilizationOrderNotRecv(use)
IsProtectedZone()
GetSiegeAuctionBidCurrency()
GetExpeditionSummonLimit()
GetExpeditionSummonItem()
RequestExpeditionSummon(count, character)
RequestExpeditionSummonNotRecv(use)
RequestExpeditionSummonReply(result, name)
GetRenameExpeditionItem()
GetRenameExpeditionPeriod()
GetFactionKickInactiveDay()
GetHeroDropoutComebackRequestInfo()
GetExpeditionPortals(expeditionid)
SaveExpeditionPortal(memo)
RenameExpeditionPortal(portalId, name)
DeleteExpeditionPortal(portalId)
TeleportExpeditionPortal(portalId)
GetDisplayPortalTime()
GetExpeditionPortalLimit()
GetExpeditionInstanceHistoryMemberInfos(strHistoryId)
SetExpeditionMemo(memoContent)
IsGuildFunctionsUnlocked()
GetGuildFunctionStatus(guildFunction)
GetGuildFunctionPrice(guildFunction, selectedLevel)
RequestGuildFunctionACP(guildFunction, selectedLevel)
GetGuildFunctionCertificatePrice(selectedLevel)
RequestGuildFunctionCertificateBuy(selectedLevel, amount)
GetGuildFunctionBuffInfo(guildFunction)
GetGuildFunctionShopDiscount()
CanManageContribution()
GetGuildFunctionBuffType()
SelectGuildFunctionBuffType(buffType)
```

#### X2Family

Restricted or unspecified

```text
ShowMembers()
Invite(name, title)
Leave()
ChangeTitle(charIdStr, title)
GetMemberCount()
GetMembers(allMember)
IsOwner()
ChangeOwner(charIdStr)
IsMyFamily(name)
IsFamily()
GetInfo()
UpdateTodayAssignment()
GetEffect()
GetMemberList(allMember)
GetRoleList()
GetChangeNameItem()
SetName(name)
SetNotice(notice)
ChangeMemberRole(charIdStr, role)
OpenJoin(name)
OpenLeave()
OpenKick(charIdStr)
OpenIncreaseMember()
ChangeName(familyName)
GetRenameFamilyPeriod()
GetFamilyGuideInfo()
```

#### X2Friend

Restricted or unspecified

```text
IsFriendListLoaded()
IsMyFriend(charName)
GetFriendCount()
GetFriendList(allMember)
RequestFriendList(allMember, startIndex)
GetFriendsPerPage()
DeleteFriend(charName)
GetBlockList()
BlockUser(charName)
UnblockUser(charName)
IsBlockedUser(charName)
GetWaitFriendList()
IsExistWaitFriendToReceive()
IsRequestFriend(charName)
FriendRequest(charName)
AcceptFriend(targetId)
CancelFriend(targetId)
RejectFriend(targetId)
AcceptReceiveList(listTable)
RejectReceiveList(listTable)
CancelRequestList(listTable)
```

#### X2Gm

Restricted or unspecified

```text
SetHealth(unit, health)
SetMana(unit, mana)
SetAttribute(unit, attr, val)
ClearAttribute(unit, attr)
ResetSkillCooldown(unit)
ChangeFaction(unit, faction)
SpawnNpc(unit, npcType)
SpawnSlave(unit, slaveType)
SpawnMate(unit, npcType)
SpawnDoodad(unit, doodadType)
SpawnGimmick(unit, gimmickType, speedX)
DumpChar(name)
DumpCharBag(name)
DumpCharBank(name)
DumpCharEquipment(name)
DumpCharParty(name)
DumpCharQuests(name)
DumpCharCompletedQuests(name)
DumpInstantGame(info)
InfoInstantApplier(battleFieldType)
InfoInstantField(zoneId, instanceId)
SetInstantExclusive(instanceId, battleFieldType)
SetBattleRecordRating(unit, battleFieldType, eloRating)
SetInstantGmEventMode(modeOn)
ApplyInstantGameGmEvent(name, battleFieldType, corps)
DumpGameRule(instanceId)
GoTo(unit, target)
WorldGoTo(x, y, z)
ChangeMode(unit, gmMode, val)
AddLaborPower(unit, laborPower)
AddExp(unit, exp)
SetExpFactor(unit, factor)
AddMoney(unit, money)
Return(unit, returnPointType)
MoveCharRezPoint(name)
GiveNewItem(unit, itemType, count)
SetEmptyBag(unit)
PlaySequence(unit, sequenceName, flag)
SetHousePermission(unit, houseType, permission)
UseSkill(unit, skillType)
SetBuff(unit, buffType)
ClearBuff(unit, buffType)
ClearBuffs(unit)
SetInvisible(unit, invisible)
Summon(unit, name)
Notice(notice)
NoticeEx(notice)
Kick(name)
RecoverHouses()
ResetHouses()
DemolishHouse(unit)
CheckZone()
SetCongestion(race, dgree)
DumpIndun()
DebugLooting(characterId)
Resurrect(unit)
SetCrimeValue(unit, crimeValue)
RemoveAllItems(unit)
EndInstantGameJoined()
EndInstantGame(instantId)
DeleteDominion(unit, zoneGroup)
EnablePirates(val)
TowerDefList()
TowerDefReload()
TowerDefStart(towerDefId, zoneGroupType)
TowerDefStop(towerDefId, zoneGroupType)
ScheduleSiege(zoneGroup, declareMin, warmupMin, siegeMin, peaceMin, payMin)
AddActionPoint(actionPoint, value)
SetDoodadGrowth(doodadId, time)
ExecuteConsoleCommand(command)
LoadBookmarks()
ConsoleCommandList()
Attach(unit, attachPoint)
Detach(unit)
Freeze(name)
UnFreeze(name)
RemoveSlave(unit)
ResendHouseTaxMail(unit)
DelayTaxDueDate(unit)
ReturnNpc(unit)
RecoverDoodad(doodadId)
CheckBotPlayer(name)
UpdateLeadership(offset)
UpdateHeroScore(offset)
SetTradeStatus(status)
GmOneAndOneChat(name)
RemoveMate(unit)
ShowTradeStatus()
DailyResetReputation()
```

#### X2GuildBank

Restricted or unspecified

```text
GetBagItemInfo(slot)
CountEmptyBagSlots()
Capacity()
CountItems()
ItemIdentifier(slot)
ItemDurability(slot)
ItemGemStats(slot)
IsSoulBoundedItem(slot)
ItemStack(slot)
IsLocked(slot)
ItemRequireLevel(slot)
Slots()
SlotByIdx(virtualSlot)
Modified()
ManualSort()
Sync()
CreateTab(iconIdx, tabDescText, groups)
EditTab(tabIdx, iconIdx, tabDescText, groups)
RemoveTab(tabIdx)
SwitchTab(tabIdx)
CurrentTabIdx()
TabCount()
GuildBankWindowClosed()
HandleClick(virtualSlot)
HandleDragStart(virtualSlot)
HandleDragRecv(virtualSlot)
HandleUse(virtualSlot)
Confirm()
IsConfirmedSlot(virtualSlot)
IsInvalidSlot(virtualSlot)
PickupGuildBankItemPartial(slot, amount)
TabInfo(tabIdx)
TabInfos()
MoveToEmptyBagSlot(slotIdx)
GetLinkText(slotIdx)
IsSlotSearched(slotIdx)
SetSearchKeyword(keyword)
GetSearchKeyword()
Deposit(moneyStr)
Withdraw(moneyStr)
GetLinkText(slotIdx)
GetCurrency()
GetGuildBankMoneyString()
GetCellNumber()
ShowCell(cellNumber)
```

#### X2HeirSkill

Restricted or unspecified

```text
SetOriginSkill(ability)
SetHeirSkill(ability, slotIndex)
GetSelectedOriginSkillInfo(ability, slotIndex)
GetHeirSkillPos(ability, slotIndex)
GetResetSkillInfo(ability, selected)
CheckHeirSkillStep(ability, slotIndex)
IsHeirSkill(skillType)
FindHeirSkill(ability, slotIndex, pos)
ResetHeirSkill(resetKind, ability, slotIndex)
ResetHeirSkillForSlot(skillType)
GetCurrencyForHeirSkillsReset()
GetOriginSkillCount()
GetHeirSkillCount()
GetHeirSkillInfoTable(ability, slotIndex)
```

#### X2Hero

Restricted or unspecified

```text
GetClientFactionID()
GetClientFactionName()
GetRankFactions()
GetScheduleInfo()
RequestRankData(factionID)
GetMyScore()
GetHeroCandidateCount()
GetRankingData(factionID)
GetRemainTimeToAnnounceHero()
GetElectionPeriod()
IsElectionPeriod()
GetCandidateList()
GetActivedHeroPeriod(eventID)
GetAbstainPeriod()
IsCandidate()
IsVoter()
IsAlreadyVoted()
RequestElection(rankings)
RequestAbstain()
RequestFactionScores(factionId)
GetHeroFactions()
GetHeroList(factionID)
VoteReputation(point)
CanAddReputation()
GetReputationCondition()
GetVoterCondition()
GetHeroBonus()
GetMyHeroBonusInfo()
GetFactionScores(factionId)
GetFactionHeroCount()
GiveDominionPoint(zoneGroup)
DominionPointCount()
IsHero()
IsTopLevelHero()
```

#### X2Hotkey

Restricted or unspecified

```text
InitOptionHotKey()
SaveHotKey()
BindingToOption()
OptionToBinding()
RemoveOptionBinding(action, index, arg)
GetBinding(action, index)
GetOptionBinding(action, index, option, arg)
GetBindingSpell(spellName, index)
GetBindingButton(buttonName, index)
GetOptionBindingButton(buttonName, index)
SetBinding(action, key)
SetOptionBinding(action, key)
SetBindingSpell(spellName, key)
SetBindingButton(buttonName, key)
SetOptionBindingButton(buttonName, key)
SetOptionBindingButtonWithIndex(buttonName, key)
SetBindingItem(itemName, key)
SetTemporaryBindingButton(buttonName, key)
GetTemporaryBindingButton(buttonName, index)
SetBindingWithIndex(action, key, index)
SetOptionBindingWithIndex(action, key, index, arg)
SetBindingSpellWithIndex(spellName, key, index)
SetBindingButtonWithIndex(buttonName, key, index)
SetBindingItemWithIndex(itemName, key, index)
EnableHotkey(enable)
IsValidActionName(action)
IsOverridableAction(action)
ExcuteActionHandler(action)
```

#### X2House

Restricted or unspecified

```text
IsMyHouse()
IsHouseUnderConstruction()
GetHouseId()
GetHouseOwnerName()
GetHouseName()
GetHouseType()
SetHouseName(newName)
GetHousePermission()
SetHousePermission(newPermission)
CalcHouseBuildTotalPayStr(moneyStr)
GetHouseRemainProgress()
GetHouseBaseProgress()
GetHouseZoneName()
Demolish(package, sealCount)
GetDemolishSealCount()
CanPackageDemolish()
IsSiegePeriod()
IsWarmUpPeriod()
IsCastle()
IsDominionCastle()
IsExpeditionHouse()
GetTaxations(additionalTaxRate)
GetHouseConstructionStepInfo()
GetTaxItem()
CountTaxItemInBag()
CountTaxItemForTax(taxStr, taxType)
GetShipyardOwnerName()
GetShipyardProtectionPeriod()
GetShipyardRemainProgress()
GetShipyardBaseProgress()
GetShipyardConstructionStepInfo()
GetHousingModelName(hType)
GetHousingModelConstructionInfo(hType)
NextStepFromBuildCheck()
PrevStepFromBuildCheck()
GetGuardTowerStepInfo()
GetHouseDecoCount()
GetHouseAllowRecover()
SetHouseAllowRecover(isAllow)
GetActabilityDecoCount()
GetDecoActabilityPoint(index)
GetDecoActabilityByType(index)
GetDecoActabilityLimitGroup()
GetHousingRebuildingPackInfo()
GetHousingRebuildingBaseInfo(type)
RequestHousingRebuildingTaxInfo()
GetCurrentHousingTaxInfo()
GetHousingRebuildingTaxInfo(type)
GetHousingRebuildingMaterialInfo(type)
GetCurrentHousingItemType()
CanRebuild(type)
StartRebuild(type)
RequestLookAheadMode()
LookAheadRebuildHouse(type)
CancelRebuild()
GetHouseSaleInfo()
SetHouseForSale(moneyStr, sellToName, isPublic)
CancelHouseForSale()
BuyHouse()
GetHouseSaleItemInfo(gold, silver, cooper)
GetHouseSaleTaxInfo()
PrepayHouseTax()
GetCurrencyForTax()
GetCurrencyForHouseSale()
GetPrepayRequireItemInfo()
IsConvertTaxItemToAAPoint()
GetRequireItemInfoForRotate()
PreviewRotateHouse()
IsHouseRotatable()
RotateHouse()
EnterUccApply()
EnterUccRemove()
LeaveUccItem()
ClearUccItemSlot()
SetUccItemSlotFromPick()
GetHousingUccItemInfo()
GetHousingUccInfo()
Preview(pos)
UseApplyUccItem(pos)
CanUseHousingUcc()
```

#### X2Indun

Restricted or unspecified

```text
IsEntranceIndunMatch()
IsNonRoundUiInstance()
AskLeaveInstantGame()
GetRoundIndunActivation()
GetTotalRound()
GetRoundInfo()
GetRoundLeftTime()
GetTimeLimitRound()
GetNpcInfoBroadcastingCountOfLeftTime()
GetNpcInfoBroadcastingCountOfStack()
SetInstanceGameDifficult(difficult)
```

#### X2IngameShop

Restricted or unspecified

```text
CheckReady()
GetMainTabs()
GetSubTabs()
GetFirstMainTab()
GetFirstSubTab(mainTab)
GetGoodsPerPage()
SelectMainTab(mainTab, subTab)
SelectSubTab(subTab)
SelectPage(page)
GetGoods(page, index)
SelectGoods(page, index)
CheckSelectedGoodsDetail(index)
GetSelectedGoods(present)
PutSelectedGoodsInCart()
GetCartInfos(present)
DeleteGoodsInCart(index)
RequestBuy(buyMode, receiverName)
GetBuyResult()
IsInGameShopEnable()
EnterBeautyShop()
GenderTransfer()
CheckWaitingServer()
GetSecondPriceType()
Search(keyward, matchWord)
LeaveSearch()
IsSearchMode()
GetSortFilter()
Sort(sortType)
LeaveSort()
```

#### X2Input

Restricted or unspecified

```text
GetMousePos()
IsShiftKeyDown()
IsControlKeyDown()
IsAltKeyDown()
SetInputLanguage(language)
GetInputLanguage()
```

#### X2Interaction

Restricted or unspecified

```text
CancelNPCInteraction()
GetInteractionSkillIconPath(item)
```

#### X2Item

Declared allowed

```text
IIK_TYPE()
IIK_NAME()
IIK_GRADE()
IIK_GRADE_STR()
IIK_IMPL()
IIK_SELL()
IIK_STACK()
IIK_CATEGORY()
IIK_CONSUME_ITEM()
IIK_SOCKET_MODIFIER()
NORMAL_ITEM_GRADE()
POOR_ITEM_GRADE()
MAX_SET_ITEMS()
InfoFromLink(linkText) --second param can be empty, auction, coffer or guildBank
```

Restricted or unspecified

```text
GetItemInfoByType(type)
GetGearScore(type)
GetItemGradeIconPath(itemGrade)
GetItemIconSet(type, grade)
Cooldown(type)
Name(type)
CountInBag(type)
CountInEquipment(type)
Count(type)
Info(type)
CombinedSkill(type)
CombinedBuff(type)
StatDelta(type)
Stats(type)
IsSoulBoundable(type)
IsConsumable(type)
IsEquippable(type)
IsEquipped(type)
IsUsable(type)
IsInRange(type)
IsStackable(type)
IsSellable(type)
IsGradeable(type)
IsPetArmor(type)
IsBundle(type)
CanEquip(type)
Description(type)
RepairAll()
RepairAllCost()
EnterRepairMode()
LeaveRepairMode()
IsInRepairMode()
EnterSecurityLockMode()
LeaveSecurityLockMode()
IsInSecurityLockMode()
EnterSecurityUnlockMode()
LeaveSecurityUnlockMode()
IsInSecurityUnlockMode()
EnterSlaveEquipChangeMode()
LeaveSlaveEquipChangeMode()
IsInSlaveEquipChangeMode()
GroupTypes()
GroupName(itemGroupType)
GroupDescription(itemGroupType)
AllGradeTypes()
NoPoorGradeTypes()
GradeColor(grade)
GradeName(grade)
IsLimitGrade(type, grade)
GetLevelRequirement(type)
GetExpeditionLevelRequirement(type)
GetSecurityUnlockDelayTime()
GetItemSideEffect(type)
GetItemLinkedTextByItemType(type)
CheckSecondPassword()
IsShowEquipItemLockUI()
GetItemInfoToItemGuide(type)
GetAllItems()
```

#### X2ItemEnchant

Restricted or unspecified

```text
EnterItemEnchantMode()
SwitchItemEnchantGradeMode()
SwitchItemEnchantSocketInsertMode()
SwitchItemEnchantSocketRemoveMode()
SwitchItemEnchantSocketExtractMode()
SwitchItemEnchantSocketUpgradeMode()
SwitchItemEnchantGemMode()
SwitchItemEnchantEvolvingMode()
SwitchItemEnchantEvolvingReRollMode()
SwitchItemRefurbishmentMode()
SwitchItemSmeltingMode()
SwitchItemAwakenMode()
SwitchItemEnchantElementMode()
LeaveItemEnchantMode()
GetEnchantConsumeLp()
GetElementComsumeTax()
SetTargetItemSlotFromPick()
GetTargetItemInfo()
ClearTargetItemSlot()
SetEnchantItemSlotFromPick()
GetEnchantItemInfo()
ClearEnchantItemSlot()
IsEvolvingReRollSelect()
SetSupportItemSlotFromPick()
GetSupportItemInfo()
ClearSupportItemSlot()
SetMaterialItemSlotFromPick(index)
GetMaterialItemInfo(index)
ClearMaterialItemSlot(index)
Execute()
GetRatioInfos()
GetEvolvingDiffAttrs()
GetEvolvingEnableGradeupCount()
GetEvolvingCanGradeupCount()
GetEvolvingAddibleRndAttrCount()
GetLeftBatchCount()
IsWorkingEnchant()
StopEnchanting()
GetSocketingExtraCost()
GetItemSocketMax()
SetSocketUpgradeSelect(index, checked, selectBitFlag)
GetEvolvingRndAttrsInfo(index)
GetEvolvingExpInfo()
GetItemElementExpInfo()
SetAutoMaterials(reset)
IsSmeltingSmeltable(targetItemCount)
UpdateSmeltingEnchantMode(targetItemCount)
GetSmeltingTargetRequirementsInfo(itemType, targetItemCount)
GetSmeltingResultsInfo(itemType, targetItemCount)
GetSmeltingEnchantRequirementsInfo(targetItemType, enchantItemType, targetItemCount)
SetSmeltingTargetItemCount(targetItemCount)
GetAwakenResultInfo()
GetItemElementList()
GetWeaponElementName(equipSlot)
GetWeaponElementValue(equipSlot)
GetItemElementResist(unit, element)
GetElementNameByType(type)
```

#### X2ItemGacha

Restricted or unspecified

```text
EnterLootGachaMode()
LeaveLootGachaMode()
IsEntered()
SetSourceItemSlotFromPick()
GetSourceItemInfo()
ClearSourceItemSlot()
SetConsumeItemSlotFromPick()
GetConsumeItemInfo()
ClearConsumeItemSlot()
Execute()
GetLeftBatchCount()
IsWorkingLoot()
StopLooting()
GetMaxLootCount()
```

#### X2ItemGuide

Restricted or unspecified

```text
GetImpls()
GetCategories()
GetCategoryInfos(aCategory, bCategory, lootIndex, grade)
GetSpecifiedItems(aCategory, bCategory, equipItemGuideType, grade)
GetIndunPortalInfo(indunZoneKey)
IsSmeltingResultItem(itemType)
```

#### X2Locale

Declared allowed

```text
HasLocalizeUiText()
LocalizeUiText()
LocalizeFormatUiText()
TextFormating(text)
GetLocale()
GetLocaleIndex()
GetKeyboardLayout()
LocalizeNonUiText()
```

#### X2LoginCharacter

Restricted or unspecified

```text
NewCharacter(characterInfo)
ApplyEditCharacter(characterInfo)
SetUsingGradeRatingStage(use)
SetUsingHealthNoticeStage(use)
EndCurrentLoginStage()
CreateCharacter()
EditCharacter(index)
CharacterSelect()
GetLastPlayedWorldInfo()
GetLastPlayedCharacterIndex()
CheckPremiumUserServer()
SelectCharacter(index, skipClientDriven)
ShowSelectedCharacter(index)
ShowPreviewRaceGender(raceName, genderName)
GetNumLoginCharacters()
GetLoginCharacterName(index)
GetLoginCharacterRace(index)
GetLoginCharacterGender(index)
GetLoginCharacterAbilities(index)
GetLoginCharacterLevel(index)
GetLoginCharacterHeirLevel(index)
GetLoginCharacterZone(index)
GetLoginCharacterFaction(index)
GetLoginCharacterFactionName(index)
GetLoginCharacterLaborPower(index)
GetLoginCharacterLocalLaborPower(index)
GetLoginCharacterPremiumGrade(index)
GetLoginCharacterMaxLaborPower(index)
GetLoginCharacterMoney(index)
GetLoginCharacterVisualRaceExpiredTimeStr(index)
IsDeleteRequestedCharacter(index)
GetCharacterDeleteWaitingTime(index)
IsTransferRequestedCharacter(index)
DeleteCharacterCheckName(index, name)
DeleteCharacter(index)
CancelCharacterDelete(index)
IsInEnableStartingLocation(index)
CanShowClientDrivenSkipDialog(index)
RequestCharacterListRefresh(force)
ChangeCharacterFace(faceName)
GetCustomizingUnit()
ShowSkillAction(ability)
UsePremiumEntrance()
IsInPremiumQueue()
GetWorldNormalQueueLength()
GetWorldPremiumQueueLength()
GetWorldQueuePosition()
GetWorldQueueExpectedTime()
ConnectToWorld()
CancelWorldQueue()
EndCharacterCreate(gotoNext)
EndCharacterCustomize(gotoNext)
EndCharacterAbility(gotoNext)
GotoCharacterSelect()
ReviewMovie()
GetCurrentStage()
SetTimeOfDay(time)
GetSkillTooltip(skillId)
IsRecustomizing()
GetEditUnitGender()
GetEditUnitRace()
GetEditUnitAbility()
GetEditUnitName()
GetLoginCharacterBmPoint(index)
ShowStaffWindow()
HideStaffWindow()
StartRaceIntroMovie()
IsForceNameChangedCharacter(index)
RenameCharacter(index, name)
SetRepresentCharacter(index)
DeleteRepresentCharacter(index)
GetRepresentCharacterIndex()
GetLoginStageTOD()
SetLoginStageTOD(hour, minute)
GetEquipedItem(equipSlot)
SetEquipedItem(equipSlot, itemType)
GetEquipItemList(equipSlot)
SetClothPack(clothPack)
CheckULCAbilityValidation(abilIndex, showErrMsg)
GetLastAbility()
DoTransform()
IsFrozen()
SetFreeze(isStop)
SetCustomizingLight(on)
SkipSkillAction(skip)
IsSkipSkillAction()
GetRaceList()
GetAbilityList()
```

#### X2Loot

Restricted or unspecified

```text
GetNumLootItems()
GetLootingBagItemInfo(slot)
GetLootingBagItemTooltipText(slot)
LootItem(slot)
CloseLoot()
GetLootItemSoundType(slot)
DoDiceAction(key, roll)
RequestNextDiceItem()
SetMaxConcurrentNotifyDiceItem(count)
```

#### X2Mail

Restricted or unspecified

```text
CanSendMail()
SendMail(mailTable)
PlaceMailItem(index)
PlaceMailItemFromBag(index, bagId, slotIndex)
GetMailItem(index)
GetNormalMailCost(moneyAttached)
GetNormalMailAttachmentCost()
GetExpressMailCost(moneyAttached)
GetExpressMailAttachmentCost()
GetMailEmptyItemIndex()
ClearMailItem(index)
GetReceivedMailCount()
GetReceivedMailTitleInfo(index)
GetPostedMailCount()
GetPostedMailTitleInfo(index)
ReadReceivedMail(index)
ReadReceivedMailById(idStr)
ReadPostedMail(index)
ReadPostedMailById(idStr)
IsExistCurrentMailBody()
GetCurrentMailBody()
GetCurrentMailType()
DeleteCurrentMail()
ClearCurrentMail()
GetCurrentMailItem(index)
TakeAttachmentSequentially(idStr)
TakeCurrentMailItem(index)
TakeAllCurrentMailItem()
GetCurrentMailMoneyStr()
TakeCurrentMailMoney()
GetCurrentMailChargeMoneyStr()
GetCurrentMailAAPointStr()
GetCurrentMailHonorPointStr()
PayCurrentMailChargeMoney()
GetCountUnreadMail()
GetAttachedItemCountById(isSent, idStr)
GetCurrentMailAttachedItemCount()
DeleteMailById(isSent, idStr)
ReturnMailById(idStr)
IsReturnedMail(idStr)
IsReturnedCurrentMail()
IsSystemMail(idStr)
IsBillingMail(idStr)
IsBalanceReceiptMail(idStr)
IsTaxInKindReceiptMail(idStr)
IsTaxRateChangedMail(idStr)
IsHeroDropoutComebackRequestMail(idStr)
IsUserMail(idStr)
ReportSpam(idStr)
GetQuestMailSender(id)
RequestMailList(mailType, startIdx, sentCnt)
CompleteMailList()
GetCurrencyForAttachment()
GetCurrencyForFee()
ToggleMailBox()
SetWriting(isWriting)
SetReading(isReading)
IsReportedSpamMail(postIdx)
OpenGoodMailWarringSite()
ComebackRequestAccept()
GetAttachmentMoneyLimit(isGroupMail)
GetCacheBodyInfo(isSent, index)
```

#### X2Map

Declared allowed

```text
GetZoneStateInfoByZoneId(zoneId)
```

Restricted or unspecified

```text
UpdateNotifyQuestInfo(decalIndex, qType, show)
RemoveNotifyQuestInfo(qType)
RemoveAllNotifyQuestInfo()
SetNotifyCoords(path, keyTable)
SetNotifyAreaCoords(path, keyTable)
SetNotifyAreaColors(count, colors)
SetShipCoords(path, keyTable)
SetMapFilter(npcIcon, checked)
SetShowFilter(filter, checked)
GetDefault()
GetCheckList(filter)
GetMapIconCoord(symbolType)
GetTelescopeUnitHealth(id)
GetMySlaveHealth()
GetMapIconText(index)
GetZoneListByWorldId(worldId)
IsCheckedMapFilter(symbolType)
GetZoneGroupOfCity(zoneId)
SetSafeAreaTextureSettings(count, settings)
GetZoneFactionCompetitionInfo()
GetZoneFactionCompetitionRemainTime(zoneGroup)
GetTowerDefAlarmInfo(zoneId)
GetZoneDoodadText(zoneGroup)
```

#### X2Mate

Restricted or unspecified

```text
DismissPet(mateType)
PassiveMode(mateType)
StandMode(mateType)
ProtectiveMode(mateType)
AggressiveMode(mateType)
OrderAttackTarget(mateType)
IsMyPet(stringId)
IsPlayerPetExists(mateType)
IsAttackablePet(mateType)
IsMountablePet(mateType)
IsHavePassengerSeat(mateType)
PetState(mateType)
GetPetExpToNextLevel(mateType)
MountMate(mateType)
UnMountMate()
CanMount(mateType)
CanUnmount()
CanDismiss(mateType)
KickPassenger()
HavePassenger(mateType)
IsTargetMyMate()
IsPlayerMounting()
SetMateName(mateType, name)
GetNumMountSkills(mateType)
GetMountSkill(mateType, index)
GetAutoStartMountSkill(mateType, index)
GetSpeedInfo(mateType)
GetCommandIconInfo()
```

#### X2MiniScoreboard

Restricted or unspecified

```text
GetInfo()
```

#### X2NameTag

Restricted or unspecified

```text
SetNameTag()
```

#### X2Nation

Restricted or unspecified

```text
GetNationBaseInfo(factionId)
SetDominionColors(colorInfo)
SetDominionCustomColor(zoneGroupType, colorTable)
SetNationRelationColors(colorInfo)
AdjustDomionRelation(drawable, path, factionId)
GetDominionList(factionId)
GetDominionListAll()
GetNationalDominionInfo(zoneGroupType)
GetNationList()
GetRelationList(factionId)
GetRelationHistoryList(checkExpire)
CanGetRelationCount()
GetRelationCount(charId)
CanDiplomacy()
RequestDiplomacy(charId, factionId)
ResponseDiplomacy(ok)
DiplomacyDialogTimeout()
GetPowerGrade(factionId)
GetNationImmigrateInfo(factionId)
```

#### X2OneAndOneChat

Restricted or unspecified

```text
OnChatClosed(channelId)
OnChatEntered(channelId, message)
GetChatDataList()
```

#### X2Option

Declared allowed

```text
Save()
Reset()
CreateOptionItemFloat(name, value)
CreateOptionItemString(name, value)
GetOptionItemValue(optionType)
GetOptionItemValueByName(name)
SetItemFloatValue(optionType, value)
SetItemFloatValueWithoutModify(optionType, value)
SetItemFloatValueByName(name, value)
SetItemStringValue(optionType, value)
SetItemStringValueByName(name, value)
SetItemDefaultFloatValue(optionType, value)
SetItemDefaultFloatValueByName(name, value)
SetItemDefaultStringValue(optionType, value)
SetItemDefaultStringValueByName(name, value)
GetResolutionCount()
GetResolution(index)
GetCursorSize()
GetBasicCursorShape()
EnumAAFormats()
IsRestartOption(optionType)
GetMinxMaxOfMouseSensitivity()
IsPixelSyncSupported()
HasOceanSimulateOption()
OptimizationEnable(enable)
GetSubOptionItemList(modeOptionId, selected)
GetConsoleVariable(name)
SetConsoleVariable(name, value)
```

Restricted or unspecified

```text
GetModifiedRestartOption()
RemoveModifiedOption()
GetNextSysSpecFullValue()
```

#### X2Player

Declared allowed

```text
ChangeAppellation(nameType, effectType)
GetUnitAppellationRouteList()
GetAppellationCount()
GetAppellations(routeFilter, pageIndex)
GetAppellationsCount(routeFilter)
GetShowingAppellation()
GetEffectAppellation()
GetAppellationMyLevelInfo()
GetAppellationBuffInfoByLevels()
GetAppellationRouteInfo(type)
GetAppellationStampInfo()
SetAppellationStamp(stampId)
GetAppellationMyStamp()
GetAppellationChangeItemInfo()
GetStampChangeItemInfo()
```

Restricted or unspecified

```text
IsPlayerAimming()
IsInIndunWithGraveyard()
IsInSeamlessZone()
GetResurrectionInfo()
Resurrect(kind)
GetBreathTime()
IsRuning()
IsBoundSlave()
PlayerInCombat()
GetExpInfo()
GetRecoverableExp()
IsTickRecoverLocalLaborPower()
IsUsingAccountLaborPower()
IsUsingLocalLaborPower()
GetGlobalLaborPower()
GetLocalLaborPower()
GetTotalLaborPower()
GetMaxLaborPower()
GetMaxLocalLaborPower()
GetPremiumServiceOnlineLaborPower()
GetPremiumServiceOfflineLaborPower()
GetOnlineLaborPowerChargeAmount()
GetOfflineLaborPowerChargeAmount()
GetRechargedLaborPowerInfo()
GetCrimeInfo()
GetGamePoints()
GetFeatureSet()
BackCarryingOrders()
GetBackCarryingOrderKeys()
ShowBackHoldable(show)
ShowCosplay(show)
IsInvisibleCosplay()
ShowBackPackWithCosplay(show)
GetJuryPoint()
GetJuryWaitingNumber()
OpendTutorialWindow(id)
GetPayMethod()
GetPayLocation()
HasSlaveUnit()
GetUseULC()
GetULCList()
GetULCInfo(ulcType)
GetULCGuideInfo(ulcType)
RequestULCBuy()
IsEnableChat()
PlayCinema(name)
GetBmPoint()
GetAaCoin()
GetScheduleItemList(activeTake)
GetScheduleItemInfo(scheduleType)
TakeScheduleItem(scheduleType)
CheckEventScheduleState()
ExchangeCashToAAPoint(cashString)
RequestBuyAAPoint(cashString)
RequestRefreshCash()
GetExchangeRatio()
GetMyCash()
RequestCashCharge()
UseSteam()
RequestHelp(browserWidgetId)
RequestHome()
RequestTicket()
GetSensitiveOperationTime()
SetSensitiveOperationTime(time)
SensitiveOperationVerify(urlString)
CancelSensitiveOperationVerify(seqNum)
AskToggleForceAttack()
ToggleForceAttack()
RefreshBotCheckInfo()
AnswerBotCheck(answer)
SetOpenMyEquipInfo(open)
GetUIScreenState()
GetPremiumItemReceiveCharacterName()
GetPcbangLaborPowerTic()
GetDefaultLaborPowerTic()
GetZonePermissionCondition()
OpenZonePermissionWaitWindow()
OpenZonePermissionOutWindow()
IsEnabledHeirLevel()
IsAppliableHeirLevel()
GetHeirExpInfo()
GetInstantTime(type)
HasAccountBuffUsingSpecialityConfig()
PlayCinemaByQuestType(type)
GetMinHeirLevel()
GetMaxHeirLevel()
GetProtectPvpLevel()
GetForceAttackLimitLevel()
GetReturnAccountItemType()
TakeReturnAccountItem()
IsReturnAccount()
GetReturnAccountStatus()
GetZoneScoreContents()
GetZoneScore(kindId)
UpdateZoneScoreContentState()
IsForeigner()
SetGameSchedule(enter)
SetSpecialty(enter)
IsAccountRestrictState()
GetAccountRestrictInfo()
SetCharacterPrivacyStatus(status)
GetCharacterPrivacyStatus()
```

#### X2PremiumService

Restricted or unspecified

```text
GetPremiumMaxGrade()
GetPremiumBuyMax()
GetPremiumServiceBuyData(row)
GetPremiumServiceBenefitMenuCount()
GetPremiumServiceBenefitMenuName(row)
GetPremiumServiceBenefitMenuData(row)
GetPremiumPoint()
GetPremiumSeviceEndTime()
IsPremiumService()
BuyPremiumService(index)
GetPremiumPointToGet()
GetPremiumGradePoint()
RequestPremiumServiceList()
IsPremiumSeviceListRequested()
RequestRefreshCash()
Initialize()
UsePcbangBuff()
GetPcbangBenefitList()
GetPcbangBenefitUiStyle()
GetPcbangBenefit()
OpenPremiumWarringSite(index)
IsPremiumNativeSite(index)
GetPremiumServiceBuyItemInfo()
GetPremiumServiceBuyCount(index)
```

#### X2Quest

Restricted or unspecified

```text
GetQuestContextMainTitle(type)
GetQuestContextGrade(type)
GetQuestContextSummary(type)
GetQuestContextReadySummary(type)
GetQuestContextRewardSummary(type)
GetQuestContextBody(type)
GetQuestContextAcceptText(type)
GetQuestContextReportText(type)
TryStartQuestContext(who, qtype, stype, doodadId, npcStringId)
TryProgressTalkQuestComponent(qtype, ctype, atype, npcStringId, doodadStrId)
GetQuestContextRewardItemAllCount(type)
GetQuestContextRewardSelectiveItemAllCount(type)
GetQuestContextRewardAppellation(type)
GetQuestContextRewardCopper(type)
GetQuestContextRewardAAPoint(type)
GetQuestContextRewardExp(type)
GetQuestContextRewardItemIconType(type, idx)
GetQuestContextRewardItemName(type, idx)
GetQuestContextRewardItemCount(type, idx)
GetQuestContextRewardSelectiveItemIconType(type, idx)
GetQuestContextRewardSelectiveItemName(type, idx)
GetQuestContextRewardSelectiveItemCount(type, idx)
GetQuestContextItemTooltip(type, idx)
GetQuestContextSelectiveItemTooltip(type, idx)
GetQuestContextObjectiveCount(type)
GetQuestObjectiveText(type, idx)
GetLastQuest()
SetTrackingActiveQuest(idx)
GetTrackingActiveQuest()
IsMainQuest(type)
IsSagaQuest(type)
IsLivelihoodQuest(type)
IsHiddenQuest(type)
IsDailyQuest(type)
IsWeeklyQuest(type)
IsRepeatableQuest(type)
GetQuestDetail(type)
IsSelectiveQuest(type)
IsTodayQuest(type)
IsGroupQuest(type)
GetQuestCategoryNameByQuestType(type)
GetQuestCategoryName(type)
GetQuestCategoryTypeByQuestType(type)
IsLetItDoneQuest(idx)
IsOverDoneQuest(idx)
IsLetItDoneQuestByType(type)
IsOverDoneQuestByType(type)
IsOverProgressQuestByType(type)
IsChapterDone(type)
GetQuestContextQuestChapterIdxByType(type)
GetQuestContextQuestIsHideChapterIdxByType(type)
GetQuestReportNpcTypeByQuestType(type)
GetQuestReportNpcNameByQuestType(type)
GetQuestRelatedNpcs(type)
GetItemSkillTargetStrByType(type)
GetUseTypeQuestItems(type, checkState)
GetUseTypeQuestItemsByObjIndex(qType, objIdx)
IsUseItemInActiveQuest(type)
IsQuestStartItem(type)
GetQuestContextLeftTime(type)
IsScoreQuest(idx)
GetScoreQuestObjective(idx)
GetScoreQuestCurrentScore(idx)
GetScoreQuestDoneScore(idx)
GetActiveQuestListCount()
GetActiveQuestLevel(idx)
GetActiveQuestLevelByType(type)
GetActiveQuestListName(idx)
GetActiveQuestListStatus(idx)
GetActiveQuestListStatusByType(type)
GetActiveQuestComparedLevel(idx)
GetActiveQuestComparedLevelByType(type)
GetActiveQuestListObjectiveCount(idx)
GetActiveQuestListObjectiveText(idx, objIdx)
GetActiveQuestTitle(type)
GetActiveQuestObjectiveText(type, objIdx)
GetActiveQuestType(idx)
GetActiveQuestContextConditionMessage()
GetQuestName(questType)
GetQuestJournalTitle(idx)
GetQuestJournalSubTitle(idx)
GetQuestJournalSubTitleByType(type)
GetQuestCategoryTextByType(type)
GetQuestJournalProgTitle(idx)
GetQuestJournalProgTitleByType(type)
GetQuestJournalObjectiveCount(idx)
GetQuestJournalObjectiveCountByType(type)
GetQuestJournalObjectiveText(idx, objIdx)
GetQuestJournalObjectiveTextByType(type, objIdx)
GetQuestJournalBodyCount(idx)
GetQuestJournalBodyText(idx, bodyIdx)
TryCompleteQuestContext(who, qtype, doodadId, npcStringId, selected)
TrySelectQuestContextToNpc(who, npcStringId)
TrySelectQuestContextToDoodad(who, doodadStringId)
GetNpcQuestContextCountStart()
GetNpcQuestContextCountProgress()
GetNpcQuestContextCountComplete()
GetNpcQuestContextCountTalk()
GetNpcQuestContextQuestTypeStart(idx)
GetNpcQuestContextQuestTypeProgress(idx)
GetNpcQuestContextQuestTypeComplete()
GetNpcQuestContextQuestTypeTalk(idx)
CallQuestUi(type, questType, npcStringId)
CallQuestTalk(qtype, ctype, npcStringId, doodadId)
CallQuestSelectByNpc(npcStringId, interactionValue)
IsQuestMultiSelectState(npcStringId, doodadStringId)
IsExistCompleteQuestList(npcStringId, doodadStringId)
QuestContextDrop(idx)
QuestContextRestart(questType)
RewardExpeditionExp(questType)
RewardFamilyExp(questType)
RewardLaborPower(questType)
RewardLocalLaborPower(questType)
RewardHonorPoint(questType)
RewardLivingPoint(questType)
RewardContributionPoint(questType)
RewardCrimePoint(questType)
RewardActability(questType)
RewardLeadershipPoint(questType)
RewardResidentPoint(questType)
NumAcceptBubble(questType)
AcceptBubbleText(questType)
ProgressBubbleText(questType)
ReadyBubbleText(questType)
GetObjectiveComponentCount(questType)
GetFirstObjectiveCount(questType)
GetObjective(questType, objIdx)
IsNextQuestAcceptableForDirecting(questType)
EnterQuestDirectingMode()
LeaveQuestDirectingMode()
IsQuestDirectingMode()
AcceptDirectingQuest()
DeclineDirectingQuest()
ProgressTalkDirectingQuest()
CompleteDirectingQuest(selected)
GetQuestLinkText(questType)
IsProgressQuestInJournal(questType)
IsReadyQuestInJournal(questType)
GetLinkedQuestSummary(questType)
GetLinkedQuestObjectives(questType)
NowIsAggroComponent(questType)
SetUseQuestCamera(enable)
UseQuestCamera()
GetQuestDirInfo(questType)
GetTodayQuestInfo(questType)
GetQuestNotifierLimit()
IsReadyForCompleteQuest(questType)
GetMaxLimitCountInfo()
IsCompletedStaringQuest()
GetMainQuestListCount()
GetMainQuestType(idx)
GetMainQuestVecIndex(type)
GetZoneQuestVecIndex(type)
IsCompleted(type)
GetQuestContextQuestIdxByType(type)
IsExistCinema(type)
GetQuestAcceptName(type)
GetQuestAcceptZoneName(type)
RewardArchePassPoint(type)
ToggleChronicleNotifier(sagaGroupType)
UpdateChronicleNotifier(sagaGroupType)
IsExistChronicleNotifier(sagaGroupType)
GetChronicleNotifierQuest(sagaGroupType)
GetProgressSagaQuestGroupList()
IsChronicleNotifierDecalFull()
GetChronicleNotifierDecalIndex(qType)
GetChronicleNotifierCheckStatus(qType)
SetChronicleNotifierCheckStatus(qType, checkStatus)
GetChronicleMainKeyList()
GetChronicleSubTableList(sagaGroupType)
GetChronicleInfoByMainKey(sagaGroupType)
GetChronicleInfoBySubTableKey(sagaGroupType, qType)
GetChronicleInfoSagaGroupType(qType)
IsExistChronicleInfo(sagaGroupType)
BuyChronicleInfo(sagaGroupType)
GetRequireInfoByPurchase(sagaGroupType)
IsPublicQuest(type)
```

#### X2Rank

Restricted or unspecified

```text
GetRankTabCodes()
BuildRankTabInfo(tabCode)
GetRankKind(rankType)
IsRankerQueriable(rankType)
IsRankRatingOnly(rankType)
HasRankReward(rankType, divisionId)
GetPersonalData(rankType, divisionId, preSeason)
GetSnapshot(rankType, divisionId)
GetRewardSnapshot(rankType, divisionId)
GetRankRewards(rankType, divisionId)
GetMetaInfo(rankType, divisionId, preSeason)
RequestSnapshot(rankType, divisionId)
RequestRewardSnapshot(rankType, divisionId)
RequestPersonalData(rankType)
RequestRankerAppearance(worldId, charId)
GetRankDivisions(rankType, divisionId)
GetRankRewardDivisions(rankType)
GetRankSeasonOffDate(rankType)
GetRankSeasonInformation(rankType, preSeason)
```

#### X2RenewItem

Restricted or unspecified

```text
IsBaseEquipment(itemSlot)
IsRenewableEquipment(itemSlot)
IsRenewableItem(sourceItemSlot, targetItemSlot)
Renew(sourceItemSlot, targetItemSlot, skillType)
```

#### X2Resident

Declared allowed

```text
GetResidentBoardContent(boardType)
RequestHousingTradeList(zoneGroupType, filterindex, searchWord) -- answer return via UIEvent "RESIDENT_HOUSING_TRADE_LIST"
FilterHousingTradeList(filterindex, searchWord) -- answer return via UIEvent "RESIDENT_HOUSING_TRADE_LIST"
```

Restricted or unspecified

```text
GetResidentDesc(zoneGroupType)
RefreshResidentMembers(zoneGroupType, bool, int)
GetResidentMembers(zoneGroupType, bool, int)
GetResidentZoneList(zoneGroupType)
FireNuonsArrow(zoneGroupType)
GetHousingTradeRefreshTime()
GetContributionRankReward(zoneGroupType)
```

#### X2Roster

Restricted or unspecified

```text
DeleteRoster(rosterList)
GetRosterList()
GetRosterMemberList(rosterId)
GetRosterSaveMemberMinSize()
GetGroupMailSendingPolicyInfo()
GetNeedLeadershipPointInfo()
IsRosterEmpty()
IsRosterFull()
IsRosterSaveCooltime()
IsValidLeadershipPoint()
SaveRoster(saveTitle)
SetSendingRoster(rosterId)
```

#### X2Security

Restricted or unspecified

```text
StartSecondPasswordCreation()
StartSecondPasswordChange()
StartSecondPasswordClear()
StartSecondPasswordWebClear()
CreateSecondPassword(password, confirmPassword)
ChangeSecondPassword(originPassword, newPassword, confirmNewPassword)
ClearSecondPassword(password)
CheckSecondPassword(password)
IsSecondPasswordCreated()
IsSecondPasswordPassed()
IsSecondPasswordLocked()
GetSecondPasswordUnlockTime()
GetSecondPasswordUnlockRemainTime()
GetSecondPasswordFailedCount()
GetSecondPasswordClearReserveTime()
CancelVaildation()
RecommendUsingSecondPassword()
```

#### X2SiegeWeapon

Declared allowed

```text
GetVehicleInfo()
GetSlaveCustomizingType()
```

Restricted or unspecified

```text
SetSiegeWeaponName(name)
IsTargetMySiegeWeapon()
GetSiegeWeaponSpeed()
GetSiegeWeaponTurnSpeed()
GetMountedSiegeWeaponInfo()
GetShipInfo()
GetSlaveEquipSlotInfo(equipSlot)
GetSlaveEquipSlotUIInfo()
PickEquipSlotOfSlave(equipSlot)
UninstallEquipSlotOfSlave(equipSlot)
CanSlaveEquipPickedItem(equipSlot)
CanExchangeSlaveEquipment()
CanRepairEquipSlot(equipSlot)
IsSlaveShip()
```

#### X2Skill

Declared allowed

```text
GetSkillTooltip(skillId, itemType)
```

Restricted or unspecified

```text
Info(skillId)
```

#### X2SkillAlert

Restricted or unspecified

```text
EnableSkillAlert(enable)
GetAbilitySkillList(abilityIndex)
SaveSkillBlackList(blackList, whiteList)
AddSkillToBlackList(skillIndex)
RemoveSkillFromBlackList(skillIndex)
GetBuffRemainTime(buffId)
GetTooltip(skillIndex)
```

#### X2Sound

Declared allowed

```text
PlayUISound(soundPackItemName)
IsPlaying(soundId)
StopSound(soundId)
PlayMusic(soundPackItemName)
StopMusic()
```

Restricted or unspecified

```text
SetSiegePeriod(enable)
```

#### X2Squad

Restricted or unspecified

```text
GetMySquadInfo()
GetMyRoleInfo()
GetSquadList(instanceType, page)
CreateSquad(selectedField, openType, explanation, partyInvitation)
DelegateSquadLeader(unitId)
DelegateSquadLeaderByCId(cId)
DisbandSquad()
DisbandSquadInRecruitList()
JoinSquad(squadId, fieldType)
JoinSquadByKey(squadId, fieldType, joinKey)
LeaveSquad()
ReadySquad()
InviteSquad(invitee)
ExpelSquad(unitId)
ExpelSquadByCId(cId)
HasMySquad()
IsLeader()
IsReady()
IsAllReady()
IsSameSquad(unitId)
SetMyRole(role)
ApplySquadMatching()
EnterSquadMatching()
ChangeOpenType(openType)
GetLinkText()
IsInstanceQueuedOrJoined()
IsAvailableDirectMatching(instanceType)
EnableLeaveSquad(enable)
CanLeaveSquad()
IsExpeditionContents(instanceType)
GetSquadMemberListStr(squadId)
```

#### X2Store

Declared allowed

```text
GetSpecialtyRatio()
GetZoneSpecialtyRatio()
GetSpecialtyRatioBetween(fromZoneGroup, toZoneGroup)
GetProductionZoneGroups()
GetSellableZoneGroups(fromZoneGroup)
```

Restricted or unspecified

```text
SetStoreOpenType(shopToOpen)
GetStoreOpenType()
GetStoreCurrency()
GetStoreNpcItemList()
BuyStoreItemWithStack(goodIndex, stackSize, currencies)
SellStoreItem(items, count, isEquipSlot)
SoldItemList()
AddBuyBackItemList(index)
BuyBackItem()
SplitBagItem(oldSlot, newSlot, count)
StoreAddSellItemToBagSlot(slot)
PlaceItemToStoreBuyCart()
ClearCursorOnStoreClose()
GetSellItemsMaxCount()
GetBackpackSellType()
SellBackPackGoods()
BuyBackPackGoods(itemType)
ListBackPackGoods(categoryType, name)
GetSpecialtyBuyConfirmContent(itemType)
GetSpecialtyBuyRatioRangeTooltip()
GetBackPackGoodCategories()
GetBackPackGoodRecipes(itemType)
GetBackPackSellLabor(backpackType)
GetBackPackBuySkillSpent(backpackType)
GetSpecialtyDebug()
GetSpecialtyInterest(backpackType)
GetSellerShareRatio()
GetPCBangRatio()
GetAccountBuffInfoUsingAuctionConfig()
GetAccountBuffInfoUsingSpecialityConfig()
CheckRandomShopStoreOpen(shopToOpen)
IsRandomShopStore()
IsActiveDirectRandomShop()
CanRandomShopStoreRefresh()
GetRandomShopStoreName()
GetRandomShopStoreRefreshCount()
GetRandomShopStoreRefreshInfo()
RandomShopStoreRefresh()
IsBlockItemSell(itemType)
MakeItemSearchList()
GetSoldHistoryItemList()
ClearBuyBackCartList()
```

#### X2SurveyForm

Restricted or unspecified

```text
GetSurveyFormList()
GetSurveyFormData(surveyFormType)
GetSurveyFormQuestionData(surveyFormType)
SendReply(replyData)
CanSurvey(status)
```

#### X2Team

Declared allowed

```text
GetRole(teamIndex, memberIndex)
SetRole(role)
```

Restricted or unspecified

```text
GetMemberIndexByName(charName, inMyTeam)
GetMemberIndex(unit)
GetMyTeamJointOrder()
InviteToTeam(charName, isParty)
InviteArea()
LeaveTeam(teamRoleType)
DismissTeam()
KickTeamMember(memberIndex, teamRoleType)
KickTeamMemberByName(charName, teamRoleType)
MakeTeamOwner(unit)
ConvertToRaidTeam()
CountTeamMembersInParty(teamIndex, party)
CountTeamMembers(teamIndex)
IsPartyTeam()
IsRaidTeam()
IsJointTeam()
IsJointLeader()
IsTeamOwner(teamIndex, memberIndex)
IsHeadMarker(memberIndex)
IsMyTeamOwner(memberIndex)
IsTeamOfficer(memberIndex)
GetTeamPlayerTeam()
GetTeamPlayerParty()
GetTeamPlayerPartyHeadIndex()
GetTeamPlayerSlot()
GetTeamPlayerIndex()
MoveTeamMember(frommemberIndex, tomemberIndex)
MoveTeamMemberToParty(frommemberIndex, toParty)
GetTeamMemberName(teamIndex, memberIndex)
GetTeamDistributorName()
GetOwnerIndex(teamIndex)
JointInfoReq(mode, name)
JointBreakRes(accept)
HasMyTeamRecruit()
ChangeLootingRule(teamLootMethod, distributorName, minGrade, bindOnPickup)
GetLootingRule()
GetMaxMembers()
GetMaxParties()
GetMaxPartyMembers()
SetPartyVisible(teamIndex, party, visible)
GetPartyVisible(teamIndex, party)
SetRefuseAreaInvitation(refuse)
GetRefuseAreaInvitation()
GetCanUseAreaInvitation()
GetCanJointBreakAck()
SetSimpleView(simple)
GetSimpleView()
SetPartyFrameVisible(visible)
GetPartyFrameVisible()
SetRaidFrameVisible(visible)
GetRaidFrameVisible()
IsPossibleLeaveTeam()
SetTeamDiceBidRule(bidRule)
GetTeamDiceBidRule()
GetRaidRecruitTypeList()
GetRaidRecruitSubTypeList(recruitTypeList, recruitSubType, bExceptSiege)
GetRaidRecruitSubType(recruitType, recruitSubType)
GetRaidRecruitLimitLevelList()
GetRaidRecruitHeadcountList()
GetRaidRecruitExpense(hour, minute)
RaidRecruitAdd(type, subType, headcount, limitLevel, autoJoin, msg, hour, minute)
RaidRecruitDel()
RaidRecruitList()
RaidRecruitSeachList(recruitTypeList, recruitSubType)
RaidRecruitOption(autoJoin)
RaidRecruitDetail(ownerId, createTime)
RaidApplicantAdd(ownerId, role, createTime)
RaidApplicantDel(ownerId)
RaidApplicantAccept(charIds)
RaidApplicantAcceptReply(ownerId, join, role)
RaidApplicantReject(charIds)
RaidApplicantList()
GetRaidRecruitHud()
JointOk(leader)
JointCancel(leader, timeout)
GetLinkText()
GetSummonItem()
RequestSummon()
RequestSummonReply(result, name)
RequestSummonNotRecv(use)
IsSiegeRaidTeam()
IsSiegeRaidTeamRecruit()
IsSiegeRaidRecruitType(type, subType)
IsExistSiegeRaidTeam()
GetTeamRoleType()
RequestSiegeRaidMasterRegisterState(zoneGroupType, bRegister)
RequestSiegeRaidRegisterList()
RequestSiegeRaidRegisterInfo(zoneGroupType)
MakeTeamOfficer(unit)
GetSiegeRaidZoneList()
RequestSiegeRaidTeamInfo(timerType)
SiegeRaidRecruitDetail()
RequestAllSiegeRaidTeamInfo(timerType)
ShowSiegeRaidRegisterUI()
FindMyRegisterSiegeZoneGroupType()
CheckCoolTimerByTimerType(timerType)
ResetCoolTimerByTimerType(timerType)
IsPossibleMoveTeamMember(memberIndex)
IsCreateAlreadySiegeRaidTeam()
RequestSiegeRaidRecruitInfo()
CopyRaidMembersToClipboard()
ToggleSecondRaidWindow()
ShowRaidWindowSettings()
```

#### X2Time

Restricted or unspecified

```text
GetLocalTime()
GetLocalDate()
CompareTime(l, r)
TimeToDate(timeString)
PeriodTimeToDate(fromTimeString, toTimeString)
PeriodToDate(period)
GetUiMsec()
DateToTimeString(year, month, day, hour, minute, second)
```

#### X2Trade

Restricted or unspecified

```text
RequestTrade()
StartTrade(unitIdStr)
CancelTrade(reason)
LockTrade()
OkTrade()
PutupTradeItem(slot, amount)
TakeDownTradeItemByInventoryIdx(inventoryIdx)
PutupTradeMoneyByStr(moneyStr)
IsTradeLocked()
IsOtherTradeLocked()
GetCurrencyForUserTrade()
CanLock()
GetTradeMoneyLimit()
HasEnoughExchangeFee(money, exchangeFee)
```

#### X2Trial

Restricted or unspecified

```text
ConfirmCrimeRecords()
ChooseVerdict(idx)
CancelTrial()
GetCrimeRecords()
GetCrimeData()
ReportCrime(msg)
RequestJuryWaitingNumber()
ReloadUI()
GetTrialType()
GetTrialStatus()
GetCrimeRecordsByPage(page)
SetCrimeRecordsCountPerPage(count)
StartReportBadUserUI(charName)
ReportBadUser(name, msg, selected)
GetBadUserRecordsByPage(page)
RequestBadUserList(startIdx, endIdx)
GetReciveBadUserListCount()
GetClientBadUserList(listIdx)
GetDailyReportBadUser()
GetDailyReportBadUserMaxCount()
ReportBadWordUser(charName)
GetTrialVerdictRemainTime()
```

#### X2Tutorial

Restricted or unspecified

```text
SetDoneTutorial(id)
GetUiAviTable()
```

#### X2Ucc

Restricted or unspecified

```text
GetPatterns()
GetUccUserDirectoryPath()
GetFgUserCount()
GetFgUserPath(idx)
UploadColors(r1, g1, b1, r2, g2, b2, r3, g3, b3)
UploadEmblem(doodadId, bgTypeNumber, fgTypeNumber, fgUserIndex)
GetMakeUccConsumeInfo(doodadId, useUserImage)
GetUccCategoryInfo()
```

#### X2Unit

Declared allowed

```text
UnitName(unit)
UnitNameWithWorld(unit)
UnitHealth(unit)
UnitMaxHealth(unit)
UnitHealthInfo(unit)
UnitMana(unit)
UnitMaxMana(unit)
UnitManaInfo(unit)
UnitLevel(unit)
UnitDistance(unit)
UnitBuffTooltip(unit, buffIndex)
UnitBuff(unit, buffIndex)
UnitBuffCount(unit)
UnitDeBuff(unit, buffIndex)
UnitDeBuffCount(unit)
UnitDeBuffTooltip(unit, buffIndex)
UnitHiddenBuff(unit, buffIndex)
UnitHiddenBuffCount(unit)
UnitHiddenBuffTooltip(unit, buffIndex)
UnitRemovableDebuffTooltip(unit, buffIndex)
UnitRemovableDebuff(unit, buffIndex)
UnitRemovableDebuffCount(unit)
GetUnitScreenPosition(unit)
UnitGearScore(unit)
GetTargetAbilityTemplates(target)
GetTargetUnitId()
GetUnitNameById(stringId)
GetUnitId(unit)
GetCurrentZoneGroup()
UnitCastingInfo(unit)
```

Restricted or unspecified

```text
UnitHealthRecovery(unit)
UnitHealthBarSplit(unit)
UnitManaRecovery(unit)
UnitDPSInfo(unit)
UnitCriticalInfo(unit)
UnitDefensivePower(unit)
UnitMagicResistPower(unit)
UnitBreath(unit)
UnitFatigue(unit)
UnitHeirLevel(unit)
HeirLimitLevelByCharLevel()
UnitRace(unit)
UnitGender(unit)
UnitVisualRace(unit)
UnitClass(unit)
UnitIsDead(unit)
UnitIsOffline(unit)
UnitInGroup(unit, groupType)
UnitIsTeamMember(unit)
UnitIsAggressiveHostile(unit)
UnitPortraitPath(unit)
UnitTeamAuthority(unit)
UnitIsForceAttack(unit)
UnitCombatState(unit)
UnitHeirIncreases(unit)
IsMe(unit)
IsReporter(unit)
IsFirstHitByMeOrMyTeam(unit)
ShowHelmet(show)
ChangeCosplayVisual(cosplayVisual)
ShowableEquipInfo(unit)
UnitAttr(unit, str)
UnitInfo(unit)
UnitModifierInfo(unit)
GetScreenPosition(unit)
GetDoodadScreenPosition(id)
GetUnitWorldPosition(stringId)
GetScreenHeight(unit)
GetUnitScreenNameTagOffset(stringId)
GetTopLevelFactionId(target)
GetTopLevelFactionName(target)
GetTopLevelFactionNameById(factionId)
GetFactionName(target)
GetUnitTypeString(target)
GetTargetTypeString()
GetTargetKindType(target)
GetCombatRelationshipStr(target)
GetNpcInfo(target)
GetNpcTypeIndex(target)
TargetUnit(unit)
ReleaseTarget()
GetUnitType(unit)
GetUnitGradeById(stringId)
GetUnitInfoById(stringId)
GetDoodadInfoById(id)
GetUnitMateType(unit)
GetUnitMateTypeById(stringId)
ImpulseUnit(unit, power)
MoveUnit(unit)
Follow(unit)
ChallengeTargetToDuel(duelType)
SetOverHeadMarker(unit, markerIndex)
RemoveAllOverHeadMarker()
GetOverHeadMarker(unit)
GetOverHeadMarkerUnitId(markerIndex)
GetModeActionsCount()
RefreshModeActionBar()
GetShortcutSkillCount()
SetWatchTarget(id)
ReleaseWatchTarget()
BanVoteTarget(id, type, reason)
GetRace()
GetVisualRace()
GetVisualRaceExpiredTimeStr()
IsVisualRaceExpired()
GetRaceStr(race)
GetGenderStr(gender)
TargetFrameOpened()
IsInResurrectPeaceArea()
GetTargetUnitString()
GetBlessUthstinInfo(unit, pageNumber)
GetCombatResourceUnitInfos()
IsLifeAlertEffect(val1, val2)
StopChangeVisualRaceSkill()
RequestChangeVisualRace(race, skill, item)
RequestResetVisualRace()
```

#### X2UserMusic

Restricted or unspecified

```text
PrepareToSaveMusicSheet(itemIdStr, title, musicSheet)
TryToSaveMusicSheet()
PlayMusicSheet(musicSheet)
StopMusicSheet()
GetCompositionLimitInfos()
```

#### X2Util

Declared allowed

```text
XLGAMES()
TENCENT()
GAMEON()
KAKAONA()
MAILRU()
PLAYWITH()
XLGAMES_TH()
```

Restricted or unspecified

```text
Random()
Random2(num)
NumberToString(money)
HasEnoughCurrency(currency, value)
GetMyMoneyString()
GetMyBankMoneyString()
GetMyAAPointString()
GetMyBankAAPointString()
StrNumericAdd(a, b)
StrNumericSub(a, b)
StrNumericMul(a, b)
StrNumericComp(a, b)
MakeMoneyString(goldStr, silverStr, copperStr)
MakeAAPointString(goldStr, silverStr, copperStr)
GetCurrencyExchangeFee()
CalcCurrencyExchangeFee(currencyStr)
GetGroupMailExchangeFee()
CalcGroupMailExchangeFee(currencyStr)
MultiplyNumberString(number1, number2)
DivideNumberString(number1, number2)
UTF8StringLength(str)
UTF8StringLimit(str, limit, suffix)
MakeMarkedCiphersStr(text, ciphers)
ParsePipeArgsFromText(text)
ErasePipeArgsFromText(text)
InsertComma(numStr)
ConvertWorldToScreen(x, y, z)
ApplyUIMacroString(input)
ConvertFormatString(strText)
GetRevisionStr()
GetFocusedWidgetId()
GetSeamlessOrigin()
GetCurrentFileTimeStr()
MakeFileTimeStr(timeTable)
DiffTimeStr(endTime, beginTime)
DiffTimeTable(format, endTime, beginTime)
RaiseLuaCallStack(msg)
OpenWeb(webName)
GetGameProvider()
IsValidName(name, nameType)
GetNamePolicyInfo(nameType)
GetVersionInfo()
GetDdcmsTimeOffset()
AND(v1, v2)
OR(v1, v2)
XOR(v1, v2)
GetHpPercent(current, max)
GetConstIconPath(key)
```

#### X2Warp

Restricted or unspecified

```text
IsTeleporterNpc()
SavePortal(memo)
RenamePortal(portalId, name)
GetPortalList(searchName, searchCategory)
GetReturnList(searchName, searchCategory)
OpenPortal(portalTypeStr, portalId, portalName)
DeletePortal(portalType, portalId)
GetBoundPortalId()
EndPortalInteraction()
GetIndunPortalList(searchName)
OpenIndunPortal(zoneKey, itemTypeNumber)
GetFavoritePortalList(searchName, searchCategory)
SetFavoritePortal(portalTypeStr, portalId, isFavorite)
GetFavoritePortalCountInfos()
```

#### X2World

Restricted or unspecified

```text
GetAuthId()
GetWorldInfo()
GetCurrentWorldInfo()
GetCurrentWorldName()
IsWorld(divisionId)
IsDivision(divisionId)
EnterWorld(worldIndex, zoneId)
LeaveWorld(target)
CancelLeaveWorld()
LeaveGame()
LevelCount()
LevelName(index)
GetZoneCount()
GetZoneName(index)
GetZoneInfo(index)
GetZoneText()
GetSubZoneText()
GetZoneFaction()
IsPreSelectCharacterPeriod()
IsPreSelectCharacterPeriodForPcbang()
IsPreSelectCharacterPeriodForPremium()
CanPreSelectCharacter()
GetTmpMaxCharSlot()
GetCharactersInfoPerWorld(worldIndex)
GetCharactersCountPerWorld(worldIndex)
GetCharactersCountPerAccount(exceptCurrentWorld)
GetCharactersDefaultLimitPerAccount()
GetCharactersDefaultLimitPerWorld()
GetCharacterExpandableLimit()
RequestWorldListRefresh()
GetExpandedCharacterCount()
GetExpandedCharacterRemainCount()
GetRemainChracterCountPerAccout()
CanExitArchemall()
ExitArchemall()
IsUsingAutoLogin()
ForbidCharCreation()
IsB2PService()
PrivacyPolicyAgree()
GetTermsText(termsType)
GetServerInfoTexts()
CanExitWonderland()
ExitWonderland()
```

### UI widgets

#### Avi

Declared allowed

```text
SetAviName(fileName)
SetAviNum(depth,type)
```

#### Button

Declared allowed

```text
SetFocus()
SetNormalBackground(normalTable)
SetDisabledBackground(disabledTable)
SetHighlightBackground(highlightTable)
SetPushedBackground(pushedTable)
GetNormalBackground()
GetDisabledBackground()
GetHighlightBackground()
GetPushedBackground()
SetTextColor(r, g, b, a)
SetNormalColor(r, g, b, a)
SetPushedTextColor(r, g, b, a)
SetPushedColor(r, g, b, a)
SetHighlightTextColor(r, g, b, a)
SetHighlightColor(r, g, b, a)
SetDisabledTextColor(r, g, b, a)
SetDisabledColor(r, g, b, a)
SetInset(left, top, right, bottom)
GetNormalColor()
GetPushedColor()
GetHighlightColor()
GetDisabledColor()
CreateStateDrawable(state, drawableType, path)
SetButtonState(state)
GetButtonState()
RegisterForClicks()
DeregisterForClicks()
SetAutoResize(resize)
SetAutoClipChar(resize)
```

#### ChatEdit

Declared allowed

```text
SetChatTypeColor(chatType, r, g, b, a)
SetChannel(chatType)
```

#### ChatMessage

Declared allowed

```text
GetUpButton()
GetDownButton()
GetDownToBottomButton()
GetSlider()
MouseWheelDown(value)
MouseWheelUp(value)
BackupString(name)
CleanupBackupString()
```

#### ChatTabWindow

Declared allowed

```text
SetChatWindowId(id)
GetChatEdit()
GetChatMethodSelector()
GetImeToggleButton()
GetUrlButton()
```

#### Checkbutton

Declared allowed

```text
GetChecked()
SetChecked(state)
SetCheckedBackground(checkedTable)
SetDisabledCheckedBackground(disabledCheckedTable)
```

#### Circlediagram

Declared allowed

```text
SetMaxValue(maxValue)
SetDiagramColor(r, g, b, a)
SetLineThickness(thickness)
ClearPoints()
AddPointsByAngle(pointNum)
AddPoint(offX, offY)
SetPointValue(index, value)
GetPointOffset(index)
GetCenterOffset()
```

#### Colorpicker

Declared allowed

```text
SetPaletteImage(imageName)
GetColor(xPos, yPos)
GetPoint(colorR, colorG, colorB)
```

#### Combobox

Declared allowed

```text
SetEditable(editable)
SetDropdownVisibleLimit(limit)
SetAutocomplete(type, filter)
PauseAutocomplete(pause)
Insert(datas)
```

#### Cooldown

Declared allowed

```text
SetCoolDown(remainTime, totalTime)
SetCoolDownMask(textureName, textureKey, colorKey)
SetBagItemSlot(itemSlot)
SetBankItemSlot(itemSlot)
SetCofferItemSlot(itemSlot)
SetGuildBankItemSlot(itemSlot)
SetItem(itemType)
SetSkill(skillType)
SetItemSlot(itemSlot, slotType)
```

#### Damagedisplay

Declared allowed

```text
SetInset(left, top, right, bottom)
GetInset()
SetInitPos(x, y)
SetUnitId(sourceId, targetId)
SetPositionCalculationType(positionCalculationType)
Animation(anim)
SetAnimFrameInfo(frameInfo)
GetActualDrawn()
```

#### Drawable

Declared allowed

```text
SetColor(r, g, b, a)
SetVisible(visible)
SetVisibleForString(visible)
Show(show)
SetRotation(angle)
SetSRGB(srgb)
IsVisible()
SetTexture(filename)
SetTextureInfo(infoKey)
SetTextureColor(colorKey)
SetCoords(x, y, w, h)
SetInset(left, top, right, bottom)
GetTextureSize()
SetTextureColor(colorKey)
SetColor(r, g, b, a)
GetColor()
SetOutlineInvisiblePart(invisible, part)
SetTgaTexture(filename)
SetUccTextureInDoodad(doodadId, isBack)
SetUccTextureByUccId(complexId, isBack)
Animation(anim, loop)
SetAnimFrameInfo(frameInfo)
SetTiling(tiling)
SetSnap( used)
IsGrayTexture()
IsWhiteTexture()
AddTexture(filename)
AddTextureWithInfo(filename, coord)
ClearAllTextures()
SetText(text)
SetLText()
SetSnap(snap)
SetShadow(shadow)
SetAlign(align)
SetOutline(outline)
SetCoords(x, y, width, height)
ChangeImageFile(typeNumber)
ChangeUserImageFile(idx)
ChangeColor1(r, g, b)
ChangeColor2(r, g, b)
ChangeColor3(r, g, b)
SetCoords(x, y, width, height)
SetTexture(filename)
SetInset(left, top, right, bottom)
SetInternalDrawType(drawType)
SetEffectPriority(phase, priority, velocityTime, accelerationTime)
SetEffectScale(phase, initialX, finalX, initialY, finalY)
SetEffectScaleAxis(phase, axis)
SetEffectRotate(phase, initial, final)
SetEffectInitialColor(phase, initialR, initialG, initialB, intialA)
SetEffectFinalColor(phase, finalR, finalG, finalB, finalA)
SetEffectInterval(phase, interval)
SetEffectClip(phase, needClip)
SetRepeatCount(repeatCount)
SetInterval(initialInterval)
SetMoveEffectType(phase, moveType, horizontalRadius, verticalRadius, velocityTime, accelerationTime)
SetMoveEffectCircle(phase, initial, final)
SetMoveEffectEdge(phase, initial, final)
SetMoveEffectInterval(phase, interval)
SetMoveRepeatCount(repeatCount)
SetMoveInterval(InitialInterval)
SetMoveRotate(needRotate)
ClearEffect()
ClearMoveEffect()
SetStartEffect(start)
IsRunning()
GetEffectPhaseCount()
GetEffectPhaseProperties(phase)
SetEffectPhaseProperties(phase, properties)
GetMoveEffectPhaseCount()
GetMoveEffectPhaseProperties(phase)
SetMoveEffectPhaseProperties(phase, properties)
```

#### DynamicList

Declared allowed

```text
InitHeight(viewHeight, mainHeight, subHeight)
InitFunc(mainLayout, mainData, subLayout, subData)
InitBgType(bgDrawType)
InitCreateWidgetPool()
SetGaps(mainGap, subListGap)
EraseData(index)
InsertData(index, mainKey, subDatas)
PushData(mainKey, subDatas)
UpdateData(mainKey, subDatas)
ClearData()
MoveIndex(index, anchorHeight, open)
MoveHeight(height)
SaveItemList()
LoadItemList()
UpdateView()
GetMainList()
GetMainIndex(mainKey)
GetScrollMaxValue()
GetCurrentHeight()
Toggle(index)
ToggleByMainKey(mainKey)
ToggleSubItem(mainKey, depth, depthKey)
SetSelectedItemInfo(key, depth)
GetSelectedItemInfo()
IsSelectedItem(key, depth)
EnableChildTouch(isEnable)
InsertSubItemInfo(mainKey, depth, depthKey, key)
EraseSubItemInfo(mainKey, depth, depthKey, key)
OpenBySubItemInfo(mainKey, depth, key)
CreateOveredImage(layerStr)
```

#### Edit

Declared allowed

```text
GetText()
SetMaxTextLength(length)
ClearTextOnEnter(clear)
SetPassword(password)
SetInset(left, top, right, bottom)
AddHistoryLine(text)
SetHistoryLines(count)
SetDigit(digit)
SetDigitEmpty(empty)
SetDigitMax(max)
SetEnglish(english)
SetText(text)
ClearFocus()
SetFocus()
MaxTextLength()
IsPassword()
IsDigit()
SetCursorOffset(offset)
SetCursorHeight(height)
SetCursorColor(r, g, b, a)
SetCursorColorByColorKey(colorKey)
SetReadOnly(readOnly)
SetReClickable(click)
SetPrefixText(prefixText)
SetPrefixInset(left, top, right, bottom)
UseSelectAllWhenFocused(use)
SetInitVal(val)
SetPossibleFirstZero(possibleFirstZero)
SetGuideText(text)
SetGuideTextInset(insetData)
CheckNamePolicy(nameType)
ClearString()
IsNowComposition()
```

#### Editmultiline

Declared allowed

```text
GetText()
GetLineHeight()
GetTextHeight()
GetTextLength()
ClearTextOnEnter(clear)
SetReadOnly(readOnly)
SetInset(left, top, right, bottom)
SetLineSpace(space)
SetMaxTextLength(length)
MaxTextLength()
GetLineCount()
Clear()
SetCursorColor(r, g, b, a)
SetCursorColorByColorKey(colorKey)
SetCursorOffset(offset)
SetCursorHeight(height)
GetCursorPosX()
GetCursorPosY()
SetGuideText(text)
SetGuideTextInset(insetData)
```

#### Emptywidget

Declared allowed

```text
SetDrawBorder(draw, r, g, b, a)
```

#### Folder

Declared allowed

```text
SetTitleText(text)
GetTitleText()
SetTitleHeight(height)
OpenFolder()
CloseFolder()
FixedCloseFolder()
ToggleState()
GetState()
GetExtendLength()
SetChildWidget(childTable)
SetAnimateStep(height)
SetExtendLength(height)
UseAnimation(useAnimation)
SetInset(left, top, right, bottom)
SetOpenStateButton(openTable)
SetCloseStateButton(closeTable)
SetTitleButtonWidget(titleTable)
```

#### Gametooltip

Declared allowed

```text
AddLine(text, fontPath, fontSize, align, textAlign, indentation)
AddAnotherSideLine(index, text, fontPath, fontSize, textAlign, indentation)
AttachUpperSpaceLine,)index, height)
AttachLowerSpaceLine,)index, height)
SetInset(left, top, right, bottom)
SetAutoWordwrap(wrap)
ClearLines()
GetLastLine()
GetLineCount()
SetLineSpace(space)
GetLineSpace()
SetTooltipData()
GetHeightToLastLine()
UFT_NAME()
UFT_CURHP()
UFT_MAXHP()
UFT_PERHP()
UFT_CURMP()
UFT_MAXMP()
UFT_PERMP()
UFT_CUPLABOR()
UFT_MAXLABOR()
UFT_PVPHONOR()
UFT_PVPKILL()
UFT_GEARSCORE()
UFT_PERIOD_LEADERSHIP()
```

#### Grid

Declared allowed

```text
SetItem(table, row, col, makeIfNotExist, value, withoutExtent)
RemoveItem(row, col)
RemoveAllItems()
SetRowCount(count)
SetColCount(count)
SetRowHeight(height, row)
SetColWidth(width, col)
SetInsetForOutLine(left, top, right, bottom)
SetInsetForCol(left, top, right, bottom)
SetInsetForRow(left, top, right, bottom)
SetSelectedLine(select)
SetCurrentLine(current)
SetLineBackGround(line)
SetRowTexture(texture)
SetColTexture(texture)
SetSelectedTexture(texture)
SetCurrentTexture(texture)
ClearItem()
ScrollUp()
ScrollDown()
ScrollLeft()
ScrollRight()
GetSelectedRowIndex()
GetSelectedColIndex()
GetSelectedValue()
GetTop()
GetLeft()
GetMaxTop()
SetTop(top)
SetLeft(left)
SetDefaultRowHeight(height)
SetDefaultColWidth(width)
SetTopHeaderHeight(height)
SetLeftHeaderWidth(width)
SetHeaderType(type)
SetDrawLineType(type)
SetDrawStartNumber(number)
SetSelectedColor(r, g, b, a)
SetCurrentColor(r, g, b, a)
SetLineColor(r, g, b, a)
SetRowCliping(use)
GetAdjustRowHeight()
GetRowHeight(row)
GetRowCount()
SetItemInset(row, col, left, top, right, bottom)
SetSelectedTexCoord(r, g, b, a)
SetCurrentTexCoord(r, g, b, a)
SetColTexCoord(r, g, b, a)
SetRowTexCoord(r, g, b, a)
SetTexInset(left, top, right, bottom)
LineSelect(index)
ReleaseSelect()
```

#### Label

Declared allowed

```text
SetInset(left, top, right, bottom)
GetInset()
SetNumberOnly(only)
SetAutoResize(resize)
```

#### Line

Declared allowed

```text
SetPoints(points)
SetLineColor(r, b, g, a)
SetLineColorByKey(colorKey)
SetLineThickness(thickness)
ClearPoints()
```

#### List

Declared allowed

```text
EnableSelectionToggle(enable)
Select(index)
SelectWithValue(value)
SelectWithText(text)
ClearAllSelected()
SetInset(left, top, right, bottom)
GetInset()
SetTextLimit(limitTextLength)
ShowTooltip(show)
ShowAutoTooltip(show)
SetItemTrees(treeTable)
AppendItem()
AppendItemByTable(data)
SetTop(value)
SetItem()
UpdateItem(datas)
GetSelectedIndex()
GetSelectedIndexWithDepth()
GetSelectedValue()
ClearItem()
ItemCount()
GetOpenedItemCount()
GetViewItemCount()
GetSelectedText()
ScrollUp()
ScrollDown()
GetTop()
GetMaxTop()
GetHeight()
SetHeight(height)
SetBorder(line)
SetLineColor(r, g, b, a)
SetListItemStateTextureInset(left, top, right, bottom)
SetListItemStateTexture(texFile)
SetSelectedItemCoord(x, y, cx, cy)
SetOveredItemCoord(x, y, cx, cy)
SetDefaultItemCoord(x, y, cx, cy)
SetDefaultItemColor(r, g, b, a)
SetOveredItemColor(r, g, b, a)
SetSelectedItemColor(r, g, b, a)
SetItemDefaultTextureInfo(infoKey)
SetItemOveredTextureInfo(infoKey)
SetItemSelectedTextureInfo(infoKey)
SetDisableItemTextColor(r, g, b, a)
SetSelectedItemTextColor(r, g, b, a)
SetOveredItemTextColor(r, g, b, a)
SetDefaultItemTextColor(r, g, b, a)
SetSubTextOffset(x, y, child)
CreateOpenedImageDrawable(nameTex)
CreateClosedImageDrawable(nameTex)
CreateSeparatorImageDrawable(nameTex)
InitializeSelect(index)
EnableSelectParent(enable)
TurnoffOverParent()
UseChildStyle(use)
IsItemOpened(index)
GetViewItemsInfo()
SetTreeTypeIndent(use, indentLeft, indentRight)
SetFold(fold)
```

#### Listctrl

Declared allowed

```text
InsertColumn(width, itemType)
SetColumnWidth(idx, width)
SetHeaderColumnHeight(height)
InsertRows(count, withEventWindow)
DeleteRows()
CreateOveredImage()
CreateSelectedImage()
SetOveredImageOffset(x1, y1, x2, y2)
SetSelectedImageOffset(x1, y1, x2, y2)
InsertData(key, colIdx, subItemData)
DeleteData(key)
DeleteDataByIndex(index)
DeleteAllDatas()
Select(itemIdx)
ClearSelection()
GetSelectedIdx()
SetUseDoubleClick(use)
```

#### Map

Declared allowed

```text
SetPlayerDrawable(player)
GetTooltipController()
SetPingWidget(widget, drawable, pingType)
SetTooltipColor(objColor, nickColor)
UpdateZoneInfo()
UpdateNpcInfo()
UpdateMonitorNpcInfo()
UpdateCurZoneGroupNpcInfo()
ClearNpcInfo()
UpdateDoodadInfo(bRoadMap)
ClearDoodadInfo()
UpdateGivenQuestStaticInfo()
ClearGivenQuestStaticInfo()
UpdateHousingInfo()
ClearHousingInfo()
UpdateShipTelescopeInfo()
RemoveShipTelescopeInfo(index)
ClearShipTelescopeInfo()
UpdateTelescopeArea()
UpdateTransferTelescopeInfo()
RemoveTransferTelescopeInfo(index)
ClearTransferTelescopeInfo()
UpdateTransferTelescopeArea()
UpdateBossTelescopeInfo()
RemoveBossTelescopeInfo(index)
ClearBossTelescopeInfo()
UpdateBossTelescopeArea()
UpdateCarryingBackpackSlaveInfo()
RemoveCarryingBackpackSlaveInfo(index)
ClearCarryingBackpackSlaveInfo()
UpdateFishSchoolInfo()
RemoveFishSchoolInfo(index)
ClearFishSchoolInfo()
UpdateFishSchoolArea()
UpdateCorpseInfo()
ClearCorpseInfo()
UpdateMySlaveInfo()
ClearMySlaveInfo()
UpdatePingInfo()
AddGivenQuestInfo(type, id)
RemoveGivenQuestInfo(type, id)
UpdateCompletedQuestInfo()
ClearCompletedQuestInfo()
AddNotifyQuestInfo(qType)
RemoveNotifyQuestInfo(qType)
ClearNotifyQuestInfo()
StartNotifyQuestEffect(index, qType, isStart)
UpdateDominionInfo()
UpdateAllDrawableAnchor()
ReloadAllInfo()
ClearAllInfo()
GetPlayerSextants()
SetSkillEffectWidget(widget, drawable, index)
ShowSkillMapEffect(x, y, z, radius, index)
UpdateFactionRezDistrictInfo()
MapWidgetShown()
```

#### Message

Declared allowed

```text
SetMaxLines(count)
SetLineSpace(space)
SetTimeVisible(seconds)
SetFadeDuration(seconds)
AddMessage(message)
AddMessageEx(message, visibleTime)
AddMessageRefresh(message)
AddMessageExRefresh(message, visibleTime)
RemoveLastMessage()
Clear()
SetInset(left, top, right, bottom)
ScrollUp()
ScrollDown()
ScrollToTop()
ScrollToBottom()
ScrollUp()
ScrollDown()
PageUp()
PageDown()
GetCurrentLine()
GetCurrentScroll()
SetScrollPos(value)
ResetVisibleTime()
GetLinkInfoOnCursor()
EnableItemLink(enable)
ChangeDefaultStyle()
ChangeTextStyle()
GetMessageLines()
GetPagePerMaxLines()
GetMaxLines()
GetLineSpace()
GetMessageByTimeStamp(messageTimeStamp)
```

#### Modelview

Declared allowed

```text
Init(unit, createModel)
InitByModelRef(modelRef, race, gender, butlerMode)
InitBeautyShop()
ResetBeautyShop()
ApplyModel()
ClearModel()
SetBackColor(r, g, b)
SetTextureSize(width, height)
SetModelViewExtent(width, height)
SetModelViewCoords(x, y, w, h)
SetModelViewBackground(path)
SetBeautyShopMode(beautyShop)
SetIngameShopMode(ingameShop)
SetDisableColorGrading(disable)
SetFov(angle)
SetCameraPos(x, y, z)
AdjustCameraPosToModel(offsetY, offsetZ)
AdjustCameraPos(offsetX, offsetY, offsetZ)
ZoomInOut(yAmt)
ZoomInOutBeautyShop(amount)
ShowItem(itemType)
EquipItem(itemType)
UnequipItemSlot(itemSlot)
EquipCostume(itemType, itemGrade, r, g, b)
ResetEquips()
UpdateDyeColor(r, g, b)
PlayAnimation(name, loop)
StopAnimation()
SetRotation(angle)
AddRotation(angle)
GetRotation()
GetRace()
GetGender()
InitCustomizerControl()
SetCustomizingHair(index)
SetCustomizingHairColor(infos)
SetCustomizingHorn(index)
SetCustomizingHornColor(index)
SetCustomizingTail(index)
SetCustomizingSkinColor(index)
SetCustomizingBodyNormal(index, weight)
SetCustomizingScar(index, x, y, scale, rotate, weight)
SetCustomizingTattoo(index, weight)
SetCustomizingMakeUp(index, weight)
SetCustomizingEyebrow(index)
SetCustomizingEyebrowColor(r, g, b)
SetCustomizingDeco(index, weight)
SetCustomizingDecoColor(r, g, b)
SetCustomizingFaceDiffuse(index)
SetCustomizingFaceNormal(index, weight)
SetCustomizingPupil(index, range)
SetCustomizingPupilColor(r, g, b, range)
SetCustomizingLipColor(r, g, b)
SetCustomizingHairDefaultColor(infos)
SetCustomizingHairTwoToneColor(infos)
SetCustomizingPreviewCloth(index)
GetCustomHair()
GetCustomHairColor()
GetCustomHorn()
GetCustomHornColor()
GetCustomTail()
GetCustomSkinColor()
GetCustomBodyNormal()
GetCustomScar()
GetCustomTattoo()
GetCustomMakeUp()
GetCustomEyebrow()
GetCustomEyebrowColor()
GetCustomDeco()
GetCustomFaceDiffuse()
GetCustomFaceNormal()
GetCustomPupil(range)
GetCustomPupilColor(range)
GetCustomLipColor()
GetCustomizingDecoColor()
GetScarStatus()
GetTwoToneHairStatus()
ModifyFaceParamValue(index, value)
GetFaceTargetCurValue(index)
SetSmile(smile)
PayBeautyShop()
ToggleCosplayEquipped(equipped)
RemoveEquipSlot(index)
SetEquipSlotFromCharacter(index)
ApplyPresetParam(part, index)
ApplyCustomizerParamToUnit()
GetSelectedPresetIndex(part)
IsFrozen()
SetFreeze(isStop)
HasDiffWithClientUnit()
GetCustomizingOddEyeUsable()
GetCustomPreviewCloth()
```

#### Pageable

Declared allowed

```text
SetPageCount(num)
SetCurrentPageIndex(num)
AddWidgetToPage(widget, pageIndex)
ChangePage(index)
NextPage()
PrevPage()
GetTotalPage()
GetCurrentPageIndex()
```

#### Paintcolorpicker

Declared allowed

```text
SetRGBColor(red, green, blue)
SetHue(hue)
SetSat(sat)
SetLum(lum)
GetRGBColor()
GetHue()
GetSat()
GetLum()
GetSpectrumWidget()
GetLuminanceWidget()
SetSpectrumBg(bg)
SetLuminanceBg(bg)
SetHLSColor(hue, lum, sat)
GetHLSColor()
```

#### Radio

Declared allowed

```text
Clear()
GetSize()
GetChecked()
GetCheckedData()
GetDataValue(index)
GetIndexByValue(dataValue)
EnableIndex(index, enable)
ShowIndex(index, show)
UpdateValue(index, data)
Check(index)
ReleaseCheck()
IsInRange(index)
CreateRadioItem(dataValue)
```

#### Roadmap

Declared allowed

```text
InitMapData()
SetMapSize(radioValue)
SetRoadMapNpc(isShow)
SetPingBtn(clicked, pingType)
ResetCursor(isNull)
ShowLeaderPing(isShow)
OnLeftClick()
GetPlayerViewPos()
SetExpandRatio(ratio)
IsPingMode()
```

#### Slider

Declared allowed

```text
Up(step)
Down(step)
GetMinMaxValues()
GetOrientation()
GetThumbDrawable()
GetValue()
GetValueStep()
SetPageStep(pageStep)
SetMinMaxValues(min, max)
SetOrientation(scrollType)
SetThumbButtonWidget(buttonWidget)
GetThumbButtonWidget()
SetValue(value, triggerEvent)
SetValueStep(value)
SetInset(inset)
SetMinThumbLength(length)
SetFixedThumb(bool)
```

#### Slot

Declared allowed

```text
ChangeIconLayer(nameLayer)
EstablishVirtualSlot(slotType, slotIdx, virtualSlotIdx)
EstablishSlot(slotType, slotIdx)
EstablishItem(itemType, itemGrade)
EstablishSkill(skillType)
EstablishSkillSlot(slotType, slotIdx)
EstablishSkillAlert(statusBuffTag, remain, duration)
GetHotKey()
GetTooltip()
GetExtraInfo()
IsEmpty()
GetBindedType()
ResetState()
GetItemLevelRequirment()
GetSkillType()
GetPassiveBuffType()
ReleaseSlot()
DisableDefaultClick()
```

#### Statusbar

Declared allowed

```text
SetMinMaxValues(min, max)
SetMinMaxValuesForString(min, max)
SetOrientation(orientation)
SetBarTexture(nameTex, nameLayer)
SetBarColor(r, g, b, a)
SetBarColorByKey(colorKey)
SetBarTextureCoords(coordX, coordY, coordW, coordH)
SetBarTextureByKey(key)
SetValue(value)
SetValueForString(value)
AddAnchorChildToBar(anchorChild, childAnchorPoint)
IsChangeAfterImageColor(value)
GetLeftWidth(value)
GetMinMaxValues()
GetOrientation()
GetBarColor()
GetValue()
```

#### Tab

Declared allowed

```text
AddNewTab(tabName, selectedButtonWidget, unselectedButtonWidget, windowWidget)
AddSimpleTab(tabName)
ShowTab(idx)
HideTab(idx)
RemoveTab(idx)
RemoveAllTabs()
SetActivateTabCount(activateTabCount)
GetActivateTabCount()
SelectTab(idx)
SetVertical(vertical)
SetCorner(corner)
SetOffset(offset)
SetGap(gap)
GetSelectedTab()
IsHideTab(index)
GetTabCount()
AlignTabButtons()
AddTab(tabName, widget)
RemoveTab(idx)
RemoveAllTabs()
SelectTab(idx)
SetOffset(offset)
SetGap(gap)
SetSlideTimeInDragging(time)
SetContentOffset(topLeftXOffset, topLeftYOffset, bottomRightXOffset, bottomRightYOffset)
AllowTabSwitch(allow)
UseAddTabButton(use)
SetInjectable(injectable)
GetSelectedTab()
GetAddButton()
GetLeftLineDrawable()
GetRightLineDrawable()
SetLeftLineOffset(offset)
SetRightLineOffset(offset)
GetCaretDrawable()
GetLockNotifyDrawable()
SetMinTabWidth(width)
SetTabWidth(width)
SetCaretOffset(x, y)
UseSlidingButton(use)
SetTabAreaHeight(height)
UseAutoResizingTabButtonMode(offset)
SetTabButtonAlpha(selectedAlpha, unselectedAlpha)
SetMaxNotifyTime(time)
SetNotifyBlinkingFreq(freq)
SetTabAreaInset(left, top, right, bottom)
```

#### TextStyle

Declared allowed

```text
SetSnap(snap)
SetShadow(shadow)
SetAlign(align)
SetOutline(outline)
SetEllipsis(ellipsis)
SetColor(r, g, b, a)
SetColorByKey(key)
SetFont(fontPath, fontSize)
SetFontSize(size)
GetTextWidth(text)
GetLineHeight()
ALIGN_TOP_LEFT()
ALIGN_TOP()
ALIGN_TOP_RIGHT()
ALIGN_LEFT()
ALIGN_CENTER()
ALIGN_RIGHT()
ALIGN_BOTTOM_LEFT()
ALIGN_BOTTOM()
ALIGN_BOTTOM_RIGHT()
```

#### Textbox

Declared allowed

```text
SetInset(left, top, right, bottom)
GetInset()
GetLineCount()
GetLongestLineWidth()
GetTextHeight()
GetTextLength()
GetLineLength(lineNum)
SetAutoWordwrap(wrap)
SetLineSpace(space)
SetText(text)
SetTextAutoWidth(initWidth, text, offset)
SetLineHeight(height)
SetLineColor(r, g, b, a)
SetStrikeThrough(visible)
SetUnderLine(visible)
SetAutoResize(resize)
```

#### Uibounds

Declared allowed

```text
SetWidth(width)
SetHeight(height)
SetExtent(width, height)
GetOffset()
GetExtent()
GetWidth()
GetHeight()
BindWidth(width)
BindHeight(height)
BindExtent(width, height)
ApplyExtent()
GetContentOffset()
GetContentExtent()
AddAnchor()
AddAnchorByType()
RemoveAllAnchors()
GetEffectiveExtent()
GetEffectiveOffset()
CheckOutOfScreen()
CorrectOffsetByScreen()
```

#### Uiobject

Declared allowed

```text
GetObjectType()
GetId()
IsValidUIObject()
GetName()
```

#### Webbrowser

Declared allowed

```text
MouseUp(button)
MouseDown(button)
MouseMove()
WheelUp()
WheelDown()
SetURL(url)
GetURL()
LoadBlankPage()
RequestMessenger()
RequestMessengerOnTarget()
RequestMessengerByPcName(pcName)
RequestPlayDiary()
RequestPlayDiaryOnTarget()
RequestPlayDiaryByPcName(pcName)
RequestPlayDiaryInstant(fileName)
RequestExpeditionHome()
RequestExpeditionBBS()
RequestWiki()
RequestHelp()
RequestTGOS(arg)
RequestSensitiveOperationVerify(url)
SetExtent(width, height)
SetMsgToParent(toParent)
SetFocus()
ClearFocus()
SetUiLayer(layer)
SetLoadingDrawable(drawable)
SetDefaultDrawable(drawable)
SetZoomLevel(level)
SetEscEvent(has)
RequestTest(testUrl)
```

#### Webview

Declared allowed

```text
SetURL(url)
SetExtent(width, height)
SetFocus()
ClearFocus()
SetUiLayer(layer)
SetEscEvent(has)
RequestMessenger()
RequestMessengerOnTarget()
RequestMessengerByPcName(pcName)
RequestPlayDiary()
RequestPlayDiaryOnTarget()
RequestPlayDiaryByPcName(pcName)
RequestPlayDiaryInstant(fileName)
RequestExpeditionHome()
RequestExpeditionBBS()
RequestWiki()
RequestHelp()
RequestTGOS(arg)
RequestSensitiveOperationVerify(url)
LoadBlankPage()
```

#### Widget

Declared allowed

```text
RemoveDrawable(drawableTable)
RemoveAllDrawables(nameLayer)
EnableDrawables(nameLayer)
DisableDrawables(nameLayer)
EnableDrawablesWithChildren(nameLayer)
DisableDrawablesWithChildren(nameLayer)
UseDynamicDrawableState(nameLayer, use)
UseDynamicContentState(use)
SetLayerColor(r, g, b, a, nameLayer)
GetRotation()
SetRotation(rs)
```

#### Widgetbase

Declared allowed

```text
GetParent()
SetCategory(category)
Enable(enable)
IsEnabled()
EnableFocus(enable)
EnableKeyboard(enable)
EnableHidingIsRemove(enable)
Clickable(clickable)
EnablePick(enable)
EnableDrag(enable)
SetDragCondition(dragCondition)
IsMouseOver()
IsVisible()
Show()
GetUILayer()
Lower()
Raise()
SetAlpha(alpha)
GetAlpha()
CreateDrawable(path, key, nameLayer)
CreateNinePartDrawable(nameTex, nameLayer)
CreateThreePartDrawable(nameTex, nameLayer)
CreateColorDrawable(r, g, b, a, nameLayer)
CreateColorDrawableByKey(colorKey, nameLayer)
CreateImageDrawable(nameTex, nameLayer)
CreateIconDrawable(fileName, nameLayer)
CreateTextDrawable(path, size, nameLayer)
CreateThreeColorDrawable(width, height, layer)
CreateEffectDrawable(nameTex, nameLayer)
CreateEffectDrawableByKey(nameTex, key, nameLayer)
SetDrawableLayerAlpha(alpha, nameLayer)
SetDrawPriority(drawPriority)
EnableScroll(enable)
ChangeChildAnchorByScrollValue(typeStr, value)
GetValue(typeStr)
SetText(text)
SetLText()
GetText()
AttachWidget(widget)
GetAttachedWidget()
DetachWidget()
IsDescendantWidget(id)
CreateChildWidget(objectTypeStr, name, index, reflectToScriptTable)
CreateChildWidgetByType(objectType, name, index, reflectToScriptTable)
RegisterEvent(eventName)
SetDeletedHandler(handler)
ReleaseDeletedHandler()
SetHandler(actionName, handler)
ReleaseHandler(actionName)
HasHandler(actionName)
SetSounds(name)
StartMoving()
StartSizing(anchorPoint)
MoveTo(x, y)
StopMovingOrSizing()
UseResizing(use)
SetMinResizingExtent(width, height)
SetMaxResizingExtent(width, height)
SetResizingBorderSize(left, top, right, bottom)
ApplyUIScale(apply)
SetScale(scale)
SetAlphaAnimation(initialAlpha, finalAlpha, velocityTime, accelerationTime)
SetScaleAnimation(initialScale, finalScale, velocityTime, accelerationTime, scaleAnchor)
SetMoveAnimation(direction, delta, time, repeat)
SetStartAnimation(alpha, scale)
TriggerMoveAnimation(on/off)
InheritAnimationData(targetWidgetTable)
IsNowAnimation()
SetDelegator(action, delegator, handler)
RequestCharacterCacheData(cacheQueryId)
CancelRequestCharacterCacheData()
SetCharacterCacheDataHandler(handler)
```

#### Window

Declared allowed

```text
SetTitleText(title)
SetTitleInset(left, top, right, bottom)
SetWindowModal(enable)
SetUILayer(layerName)
SetCloseOnEscape(escape)
```

#### Worldmap

Declared allowed

```text
InitMapData(width, height, tgaPath, iconPath)
SetPingBtn(clicked, pingType)
RemovePing(pingType)
RemovePingAll()
OnLeftClick()
ResetCursor(isNull)
ShowPortal(zoneId, x, y, z)
SetPortalDrawable(drawable)
ShowCommonFarm(farmGroupType, farmType, x, y)
SetCommonFarmDrawable(drawable)
SetExpandRatio(ratio)
GetPlayerViewPos()
ShowQuest(qType, decalIndex, hasDecal)
SetTempNotifyCoord(isMain, coord)
SetTempNotifyColor(color)
GetClimateInfo(zoneId)
AddNotifyQuestInfo(qType)
SetTroubleZoneColor(state, r, g, b, a)
SetFestivalZoneColor(r, g, b, a)
UpdateZoneStateDrawable()
GetIconDrawable(level, id)
HideAllIconDrawable()
GetRouteDrawable(level, id)
UpdateRouteMap(routeDrawable)
GetCursorSextants()
UpdateEventMap()
```

## Event declarations

```text
LEAVING_WORLD_STARTED = LEAVING_WORLD_STARTED
LEAVING_WORLD_CANCELED = LEAVING_WORLD_CANCELED
TARGET_CHANGED = TARGET_CHANGED
TARGET_TO_TARGET_CHANGED = TARGET_TO_TARGET_CHANGED
MOUSE_DOWN = MOUSE_DOWN
MOUSE_UP = MOUSE_UP
MOUSE_CLICK = MOUSE_CLICK
OPEN_CHAT = OPEN_CHAT
TOGGLE_MEGAPHONE_CHAT = TOGGLE_MEGAPHONE_CHAT
CHAT_JOINED_CHANNEL = CHAT_JOINED_CHANNEL
CHAT_LEAVED_CHANNEL = CHAT_LEAVED_CHANNEL
CHAT_MESSAGE = CHAT_MESSAGE
NOTICE_MESSAGE = NOTICE_MESSAGE
CHAT_FAILED = CHAT_FAILED
CHAT_MSG_QUEST = CHAT_MSG_QUEST
CHAT_MSG_DOODAD = CHAT_MSG_DOODAD
CHAT_EMOTION = CHAT_EMOTION
CHAT_DICE_VALUE = CHAT_DICE_VALUE
CHAT_MSG_ALARM = CHAT_MSG_ALARM
START_CHAT_BUBBLE = START_CHAT_BUBBLE
MEGAPHONE_MESSAGE = MEGAPHONE_MESSAGE
END_QUEST_CHAT_BUBBLE = END_QUEST_CHAT_BUBBLE
REQUIRE_ITEM_TO_CHAT = REQUIRE_ITEM_TO_CHAT
REQUIRE_DELAY_TO_CHAT = REQUIRE_DELAY_TO_CHAT
SYSMSG = SYSMSG
SKILL_MSG = SKILL_MSG
SKILL_DEBUG_MSG = SKILL_DEBUG_MSG
QUEST_MSG = QUEST_MSG
COMBAT_MSG = COMBAT_MSG
COMBAT_TEXT = COMBAT_TEXT
COMBAT_TEXT_SYNERGY = COMBAT_TEXT_SYNERGY
COMBAT_TEXT_COLLISION = COMBAT_TEXT_COLLISION
GUARDTOWER_HEALTH_CHANGED = GUARDTOWER_HEALTH_CHANGED
STARTED_DUEL = STARTED_DUEL
ENDED_DUEL = ENDED_DUEL
UNIT_EQUIPMENT_CHANGED = UNIT_EQUIPMENT_CHANGED
UNIT_COMBAT_STATE_CHANGED = UNIT_COMBAT_STATE_CHANGED
UNIT_DEAD = UNIT_DEAD
UNIT_DEAD_NOTICE = UNIT_DEAD_NOTICE
UNIT_NAME_CHANGED = UNIT_NAME_CHANGED
UNIT_ENTERED_SIGHT = UNIT_ENTERED_SIGHT
UNIT_LEAVED_SIGHT = UNIT_LEAVED_SIGHT
UNIT_KILL_STREAK = UNIT_KILL_STREAK
BAG_UPDATE = BAG_UPDATE
BANK_UPDATE = BANK_UPDATE
COFFER_UPDATE = COFFER_UPDATE
PRELIMINARY_EQUIP_UPDATE = PRELIMINARY_EQUIP_UPDATE
BAG_EXPANDED = BAG_EXPANDED
BANK_EXPANDED = BANK_EXPANDED
BAG_TAB_SWITCHED = BAG_TAB_SWITCHED
BAG_TAB_CREATED = BAG_TAB_CREATED
BAG_TAB_REMOVED = BAG_TAB_REMOVED
BAG_TAB_SORTED = BAG_TAB_SORTED
BAG_ITEM_CONFIRMED = BAG_ITEM_CONFIRMED
BAG_REAL_INDEX_SHOW = BAG_REAL_INDEX_SHOW
BANK_TAB_SWITCHED = BANK_TAB_SWITCHED
BANK_TAB_CREATED = BANK_TAB_CREATED
BANK_TAB_REMOVED = BANK_TAB_REMOVED
BANK_TAB_SORTED = BANK_TAB_SORTED
BANK_REAL_INDEX_SHOW = BANK_REAL_INDEX_SHOW
COFFER_TAB_SWITCHED = COFFER_TAB_SWITCHED
COFFER_TAB_CREATED = COFFER_TAB_CREATED
COFFER_TAB_REMOVED = COFFER_TAB_REMOVED
COFFER_TAB_SORTED = COFFER_TAB_SORTED
COFFER_REAL_INDEX_SHOW = COFFER_REAL_INDEX_SHOW
INVEN_SLOT_SPLIT = INVEN_SLOT_SPLIT
TOGGLE_CRAFT = TOGGLE_CRAFT
UPDATE_BUBBLE = BUBBLE_UPDATE
SPELLCAST_START = SPELLCAST_START
SPELLCAST_STOP = SPELLCAST_STOP
SPELLCAST_SUCCEEDED = SPELLCAST_SUCCEEDED
STILL_LOADING = STILL_LOADING
ENTERED_LOGIN = ENTERED_LOGIN
OPEN_OTP = OPEN_OTP
OPEN_ARS = OPEN_ARS
OPEN_PCCERT = OPEN_PCCERT
OPEN_SECURE_CARD = OPEN_SECURE_CARD
OPEN_WORLD_QUEUE = OPEN_WORLD_QUEUE
REFRESH_WORLD_QUEUE = REFRESH_WORLD_QUEUE
READY_TO_CONNECT_WORLD = READY_TO_CONNECT_WORLD
ENTERED_LOADING = ENTERED_LOADING
ENTERED_WORLD = ENTERED_WORLD
LEFT_LOGIN = LEFT_LOGIN
LEFT_LOADING = LEFT_LOADING
LEFT_WORLD = LEFT_WORLD
BUFF_UPDATE = BUFF_UPDATE
DEBUFF_UPDATE = DEBUFF_UPDATE
ACTABILITY_MODIFIER_UPDATE = ACTABILITY_MODIFIER_UPDATE
ACTABILITY_REFRESH_ALL = ACTABILITY_REFRESH_ALL
PLAYER_RESURRECTION = PLAYER_RESURRECTION
PLAYER_RESURRECTED = PLAYER_RESURRECTED
ACTIONS_UPDATE = ACTIONS_UPDATE
MODE_ACTIONS_UPDATE = MODE_ACTIONS_UPDATE
SHOW_SLAVE_INFO = SHOW_SLAVE_INFO
SIEGEWEAPON_BOUND = SIEGEWEAPON_BOUND
SIEGEWEAPON_UNBOUND = SIEGEWEAPON_UNBOUND
SLAVE_SPAWN = SLAVE_SPAWN
SLAVE_SHIP_BOARDING = SLAVE_SHIP_BOARDING
SLAVE_SHIP_UNBOARDING = SLAVE_SHIP_UNBOARDING
OPEN_CONFIG = OPEN_CONFIG
NPC_INTERACTION_START = NPC_INTERACTION_START
NPC_INTERACTION_END = NPC_INTERACTION_END
HOUSE_INTERACTION_START = HOUSE_INTERACTION_START
HOUSE_INTERACTION_END = HOUSE_INTERACTION_END
SIEGE_WAR_ENDED = SIEGE_WAR_ENDED
IME_STATUS_CHANGED = IME_STATUS_CHANGED
QUEST_DIRECTING_MODE_HOT_KEY = QUEST_DIRECTING_MODE_HOT_KEY
QUEST_DIRECTING_MODE_END = QUEST_DIRECTING_MODE_END
QUEST_ERROR_INFO = QUEST_ERROR_INFO
CRAFT_DOODAD_INFO = CRAFT_DOODAD_INFO
CRAFT_TRAINED = CRAFT_TRAINED
CRAFT_RECIPE_ADDED = CRAFT_RECIPE_ADDED
CRAFT_FAILED = CRAFT_FAILED
CRAFTING_START = CRAFTING_START
CRAFTING_END = CRAFTING_END
LOOT_BAG_CHANGED = LOOT_BAG_CHANGED
GLIDER_MOVED_INTO_BAG = GLIDER_MOVED_INTO_BAG
ITEM_ACQUISITION_BY_LOOT = ITEM_ACQUISITION_BY_LOOT
MONEY_ACQUISITION_BY_LOOT = MONEY_ACQUISITION_BY_LOOT
LOOT_BAG_CLOSE = LOOT_BAG_CLOSE
LOOT_DICE = LOOT_DICE
LOOTING_RULE_METHOD_CHANGED = LOOTING_RULE_METHOD_CHANGED
LOOTING_RULE_MASTER_CHANGED = LOOTING_RULE_MASTER_CHANGED
LOOTING_RULE_GRADE_CHANGED = LOOTING_RULE_GRADE_CHANGED
LOOTING_RULE_BOP_CHANGED = LOOTING_RULE_BOP_CHANGED
TRY_LOOT_DICE = TRY_LOOT_DICE
ADDED_ITEM = ADDED_ITEM
SHOW_ADDED_ITEM = SHOW_ADDED_ITEM
REMOVED_ITEM = REMOVED_ITEM
EXPIRED_ITEM = EXPIRED_ITEM
RENEW_ITEM_SUCCEEDED = RENEW_ITEM_SUCCEEDED
STORE_FULL = STORE_FULL
STORE_BUY = STORE_BUY
STORE_SELL = STORE_SELL
SELL_SPECIALTY = SELL_SPECIALTY
SPECIALTY_RATIO_BETWEEN_INFO = SPECIALTY_RATIO_BETWEEN_INFO
BUY_SPECIALTY_CONTENT_INFO = BUY_SPECIALTY_CONTENT_INFO
SPECIALTY_CONTENT_RECIPE_INFO = SPECIALTY_CONTENT_RECIPE_INFO
SELL_SPECIALTY_CONTENT_INFO = SELL_SPECIALTY_CONTENT_INFO
STORE_SOLD_LIST = STORE_SOLD_LIST
PLAYER_MONEY = PLAYER_MONEY
PLAYER_BANK_MONEY = PLAYER_BANK_MONEY
PLAYER_VISUAL_RACE = PLAYER_VISUAL_RACE
TOGGLE_CHANGE_VISUAL_RACE = TOGGLE_CHANGE_VISUAL_RACE
UPDATE_CHANGE_VISUAL_RACE_WND = UPDATE_CHANGE_VISUAL_RACE_WND
CHANGE_VISUAL_RACE_ENDED = CHANGE_VISUAL_RACE_ENDED
PLAYER_HONOR_POINT = PLAYER_HONOR_POINT
PLAYER_LIVING_POINT = PLAYER_LIVING_POINT
PLAYER_GEAR_POINT = PLAYER_GEAR_POINT
PLAYER_LEADERSHIP_POINT = PLAYER_LEADERSHIP_POINT
PLAYER_AA_POINT = PLAYER_AA_POINT
PLAYER_BANK_AA_POINT = PLAYER_BANK_AA_POINT
GRADE_ENCHANT_RESULT = GRADE_ENCHANT_RESULT
ITEM_SOCKETING_RESULT = ITEM_SOCKETING_RESULT
ITEM_SOCKET_UPGRADE = ITEM_SOCKET_UPGRADE
ITEM_ENCHANT_MAGICAL_RESULT = ITEM_ENCHANT_MAGICAL_RESULT
ITEM_REFURBISHMENT_RESULT = ITEM_REFURBISHMENT_RESULT
ITEM_SMELTING_RESULT = ITEM_SMELTING_RESULT
GRADE_ENCHANT_BROADCAST = GRADE_ENCHANT_BROADCAST
SCALE_ENCHANT_BROADCAST = SCALE_ENCHANT_BROADCAST
ITEM_CHANGE_MAPPING_RESULT = ITEM_CHANGE_MAPPING_RESULT
MAIL_INBOX_UPDATE = MAIL_INBOX_UPDATE
MAIL_SENTBOX_UPDATE = MAIL_SENTBOX_UPDATE
MAIL_RETURNED = MAIL_RETURNED
MAIL_SENT_SUCCESS = MAIL_SENT_SUCCESS
MAIL_INBOX_ITEM_TAKEN = MAIL_INBOX_ITEM_TAKEN
MAIL_INBOX_MONEY_TAKEN = MAIL_INBOX_MONEY_TAKEN
MAIL_INBOX_TAX_PAID = MAIL_INBOX_TAX_PAID
MAIL_WRITE_ITEM_UPDATE = MAIL_WRITE_ITEM_UPDATE
MAIL_INBOX_ATTACHMENT_TAKEN_ALL = MAIL_INBOX_ATTACHMENT_TAKEN_ALL
GOODS_MAIL_INBOX_UPDATE = GOODS_MAIL_INBOX_UPDATE
GOODS_MAIL_SENTBOX_UPDATE = GOODS_MAIL_SENTBOX_UPDATE
GOODS_MAIL_RETURNED = GOODS_MAIL_RETURNED
GOODS_MAIL_SENT_SUCCESS = GOODS_MAIL_SENT_SUCCESS
GOODS_MAIL_INBOX_ITEM_TAKEN = GOODS_MAIL_INBOX_ITEM_TAKEN
GOODS_MAIL_INBOX_MONEY_TAKEN = GOODS_MAIL_INBOX_MONEY_TAKEN
GOODS_MAIL_INBOX_TAX_PAID = GOODS_MAIL_INBOX_TAX_PAID
GOODS_MAIL_WRITE_ITEM_UPDATE = GOODS_MAIL_WRITE_ITEM_UPDATE
MIA_MAIL_INBOX_UPDATE = MIA_MAIL_INBOX_UPDATE
MIA_MAIL_SENTBOX_UPDATE = MIA_MAIL_SENTBOX_UPDATE
MIA_MAIL_RETURNED = MIA_MAIL_RETURNED
MIA_MAIL_SENT_SUCCESS = MIA_MAIL_SENT_SUCCESS
MIA_MAIL_INBOX_ITEM_TAKEN = MIA_MAIL_INBOX_ITEM_TAKEN
MIA_MAIL_INBOX_MONEY_TAKEN = MIA_MAIL_INBOX_MONEY_TAKEN
MIA_MAIL_INBOX_TAX_PAID = MIA_MAIL_INBOX_TAX_PAID
MIA_MAIL_WRITE_ITEM_UPDATE = MIA_MAIL_WRITE_ITEM_UPDATE
ABILITY_CHANGED = ABILITY_CHANGED
SPECIAL_ABILITY_LEARNED = SPECIAL_ABILITY_LEARNED
UNITFRAME_ABILITY_UPDATE = UNITFRAME_ABILITY_UPDATE
ABILITY_SET_CHANGED = ABILITY_SET_CHANGED
ABILITY_SET_USABLE_SLOT_COUNT_CHANGED = ABILITY_SET_USABLE_SLOT_COUNT_CHANGED
EXP_CHANGED = EXP_CHANGED
ABILITY_EXP_CHANGED = ABILITY_EXP_CHANGED
RECOVERABLE_EXP = RECOVERABLE_EXP
RECOVERED_EXP = RECOVERED_EXP
LEVEL_CHANGED = LEVEL_CHANGED
PLAYER_ABILITY_LEVEL_CHANGED = PLAYER_ABILITY_LEVEL_CHANGED
NEW_SKILL_POINT = NEW_SKILL_POINT
PREMIUM_LABORPOWER_CHANGED = PREMIUM_LABORPOWER_CHANGED
LABORPOWER_CHANGED = LABORPOWER_CHANGED
ACTABILITY_EXPERT_CHANGED = ACTABILITY_EXPERT_CHANGED
ACTABILITY_EXPERT_GRADE_CHANGED = ACTABILITY_EXPERT_GRADE_CHANGED
ACTABILITY_EXPERT_EXPANDED = ACTABILITY_EXPERT_EXPANDED
FACTION_CHANGED = FACTION_CHANGED
SKILL_LEARNED = SKILL_LEARNED
MATE_SKILL_LEARNED = MATE_SKILL_LEARNED
SKILL_CHANGED = SKILL_CHANGED
SKILL_UPGRADED = SKILL_UPGRADED
SKILLS_RESET = SKILLS_RESET
TOGGLE_COMMUNITY = TOGGLE_COMMUNITY
TOGGLE_FACTION = TOGGLE_FACTION
INTERACTION_START = INTERACTION_START
INTERACTION_END = INTERACTION_END
CONSOLE_WRITE = CONSOLE_WRITE
MINE_AMOUNT = MINE_AMOUNT
NPC_UNIT_EQUIPMENT_CHANGED = UNIT_NPC_EQUIPMENT_CHANGED
NPC_CRAFT_UPDATE = NPC_CRAFT_UPDATE
NPC_CRAFT_ERROR = NPC_CRAFT_ERROR
STORE_ADD_SELL_ITEM = STORE_ADD_SELL_ITEM
STORE_ADD_BUY_ITEM = STORE_ADD_BUY_ITEM
ENCHANT_SAY_ABILITY = ENCHANT_SAY_ABILITY
ENCHANT_EXAMINE = ENCHANT_EXAMINE
ENCHANT_RESULT = ENCHANT_RESULT
TOGGLE_WALK = TOGGLE_WALK
TOGGLE_FOLLOW = TOGGLE_FOLLOW
ENTERED_SUBZONE = ENTERED_SUBZONE
LEFT_SUBZONE = LEFT_SUBZONE
MOUNT_SLOT_CHANGED = MOUNT_SLOT_CHANGED
MOUNT_BAG_UPDATE = MOUNT_BAG_UPDATE
TOGGLE_PET_MANAGE = TOGGLE_PET_MANAGE
TOGGLE_PORTAL_DIALOG = TOGGLE_PORTAL_DIALOG
SAVE_PORTAL = SAVE_PORTAL
DELETE_PORTAL = DELETE_PORTAL
RENAME_PORTAL = RENAME_PORTAL
SYNC_PORTAL = SYNC_PORTAL
FORCE_ATTACK_CHANGED = FORCE_ATTACK_CHANGED
CHANGE_MY_LANGUAGE = CHANGE_MY_LANGUAGE
START_QUEST_CONTEXT = START_QUEST_CONTEXT
START_QUEST_CONTEXT_NPC = START_QUEST_CONTEXT_NPC
START_QUEST_CONTEXT_DOODAD = START_QUEST_CONTEXT_DOODAD
START_QUEST_CONTEXT_SPHERE = START_QUEST_CONTEXT_SPHERE
START_TALK_QUEST_CONTEXT = START_TALK_QUEST_CONTEXT
PROGRESS_TALK_QUEST_CONTEXT = PROGRESS_TALK_QUEST_CONTEXT
QUEST_CONTEXT_UPDATED = QUEST_CONTEXT_UPDATED
COMPLETE_QUEST_CONTEXT_NPC = COMPLETE_QUEST_CONTEXT_NPC
COMPLETE_QUEST_CONTEXT_DOODAD = COMPLETE_QUEST_CONTEXT_DOODAD
QUEST_CONTEXT_OBJECTIVE_EVENT = QUEST_CONTEXT_OBJECTIVE_EVENT
QUEST_CONTEXT_CONDITION_EVENT = QUEST_CONTEXT_CONDITION_EVENT
QUEST_QUICK_CLOSE_EVENT = QUEST_QUICK_CLOSE_EVENT
QUEST_CHAT_LET_IT_DONE = QUEST_CHAT_LET_IT_DONE
QUEST_CHAT_RESTART = QUEST_CHAT_RESTART
QUEST_LEFT_TIME_UPDATED = QUEST_LEFT_TIME_UPDATED
QUEST_HIDDEN_COMPLETE = QUEST_HIDDEN_COMPLETE
QUEST_HIDDEN_READY = QUEST_HIDDEN_READY
STARTING_QUEST_COMPLETED = STARTING_QUEST_COMPLETED
SCHEDULE_ITEM_SENT = SCHEDULE_ITEM_SENT
DOODAD_PHASE_MSG = DOODAD_PHASE_MSG
HOUSE_FARM_MSG = HOUSE_FARM_MSG
HOUSE_TAX_INFO = HOUSE_TAX_INFO
HOUSE_BUILD_INFO = HOUSE_BUILD_INFO
COMMON_FARM_UPDATED = COMMON_FARM_UPDATED
OPEN_COMMON_FARM_INFO = OPEN_COMMON_FARM_INFO
HOUSE_STEP_INFO_UPDATED = HOUSE_STEP_INFO_UPDATED
HOUSE_SET_SELL_FAIL = HOUSE_SET_SELL_FAIL
HOUSE_BUY_FAIL = HOUSE_BUY_FAIL
HOUSE_CANCEL_SELL_FAIL = HOUSE_CANCEL_SELL_FAIL
HOUSE_SALE_SUCCESS = HOUSE_SALE_SUCCESS
HOUSE_SET_SELL_SUCCESS = HOUSE_SET_SELL_SUCCESS
HOUSE_BUY_SUCCESS = HOUSE_BUY_SUCCESS
HOUSE_CANCEL_SELL_SUCCESS = HOUSE_CANCEL_SELL_SUCCESS
HOUSE_PERMISSION_UPDATED = HOUSE_PERMISSION_UPDATED
HOUSE_DECO_UPDATED = HOUSE_DECO_UPDATED
HOUSE_INFO_UPDATED = HOUSE_INFO_UPDATED
HOUSE_REBUILD_TAX_INFO = HOUSE_REBUILD_TAX_INFO
HOUSE_ROTATE_CONFIRM = HOUSE_ROTATE_CONFIRM
HOUSING_UCC_LEAVE = HOUSING_UCC_LEAVE
HOUSING_UCC_CLOSE = HOUSING_UCC_CLOSE
HOUSING_UCC_ITEM_SLOT_SET = HOUSING_UCC_ITEM_SLOT_SET
HOUSING_UCC_ITEM_SLOT_CLEAR = HOUSING_UCC_ITEM_SLOT_CLEAR
HOUSING_UCC_UPDATED = HOUSING_UCC_UPDATED
SPAWN_PET = SPAWN_PET
DISMISS_PET = DISMISS_PET
MOUNT_PET = MOUNT_PET
UNMOUNT_PET = UNMOUNT_PET
PETMATE_BOUND = PETMATE_BOUND
PETMATE_UNBOUND = PETMATE_UNBOUND
PET_FOLLOWING_MASTER = PET_FOLLOWING_MASTER
PET_STOP_BY_MASTER = PET_STOP_BY_MASTER
PASSENGER_MOUNT_PET = PASSENGER_MOUNT_PET
PASSENGER_UNMOUNT_PET = PASSENGER_UNMOUNT_PET
PET_AUTO_SKILL_CHANGED = PET_AUTO_SKILL_CHANGED
FAILED_TO_SET_PET_AUTO_SKILL = FAILED_TO_SET_PET_AUTO_SKILL
UPDATE_BINDINGS = UPDATE_BINDINGS
UPDATE_OPTION_BINDINGS = UPDATE_OPTION_BINDINGS
FAIL_WEB_PLAY_DIARY_INSTANT = FAIL_WEB_PLAY_DIARY_INSTANT
SET_WEB_MESSENGE_COUNT = SET_WEB_MESSENGE_COUNT
SET_UI_MESSAGE = SET_UI_MESSAGE
TOGGLE_IN_GAME_NOTICE = TOGGLE_IN_GAME_NOTICE
NOTIFY_WEB_TRANSFER_STATE = NOTIFY_WEB_TRANSFER_STATE
OPEN_PROMOTION_EVENT_URL = OPEN_PROMOTION_EVENT_URL
WEB_BROWSER_ESC_EVENT = WEB_BROWSER_ESC_EVENT
NAVI_MARK_POS_TO_MAP = NAVI_MARK_POS_TO_MAP
NAVI_MARK_REMOVE = NAVI_MARK_REMOVE
OPEN_NAVI_DOODAD_NAMING_DIALOG = OPEN_NAVI_DOODAD_NAMING_DIALOG
TRADE_CAN_START = TRADE_CAN_START
TRADE_STARTED = TRADE_STARTED
TRADE_CANCELED = TRADE_CANCELED
TRADE_ITEM_UPDATED = TRADE_ITEM_UPDATED
TRADE_LOCKED = TRADE_LOCKED
TRADE_OTHER_LOCKED = TRADE_OTHER_LOCKED
TRADE_UNLOCKED = TRADE_UNLOCKED
TRADE_OK = TRADE_OK
TRADE_OTHER_OK = TRADE_OTHER_OK
TRADE_MADE = TRADE_MADE
TRADE_UI_TOGGLE = TRADE_UI_TOGGLE
TRADE_ITEM_PUTUP = TRADE_ITEM_PUTUP
TRADE_OTHER_ITEM_PUTUP = TRADE_OTHER_ITEM_PUTUP
TRADE_MONEY_PUTUP = TRADE_MONEY_PUTUP
TRADE_OTHER_MONEY_PUTUP = TRADE_OTHER_MONEY_PUTUP
TRADE_ITEM_TOOKDOWN = TRADE_ITEM_TOOKDOWN
TRADE_OTHER_ITEM_TOOKDOWN = TRADE_OTHER_ITEM_TOOKDOWN
TRIAL_MESSAGE = TRIAL_MESSAGE
CRIME_REPORTED = CRIME_REPORTED
SHOW_CRIME_RECORDS = SHOW_CRIME_RECORDS
SHOW_VERDICTS = SHOW_VERDICTS
RULING_STATUS = RULING_STATUS
RULING_CLOSED = RULING_CLOSED
SHOW_DEFENDANT_WAIT_TRIAL = SHOW_DEPENDANT_WAIT_TRIAL
SHOW_DEFENDANT_WAIT_JURY = SHOW_DEPENDANT_WAIT_JURY
PLAYER_JURY_POINT = PLAYER_JURY_POINT
PLAYER_BM_POINT = PLAYER_BM_POINT
AUDIENCE_JOINED = AUDIENCE_JOINED
AUDIENCE_LEFT = AUDIENCE_LEFT
TRIAL_STATUS = TRIAL_STATUS
TRIAL_CLOSED = TRIAL_CLOSED
JURY_WAITING_NUMBER = JURY_WAITING_NUMBER
TRIAL_CANCELED = TRIAL_CANCELED
TRIAL_TIMER = TRIAL_TIMER
JURY_OK_COUNT = JURY_OK_COUNT
CREATE_CHARACTER_FAILED = CREATE_CHARACTER_FAILED
RENAME_CHARACTER_FAILED = RENAME_CHARACTER_FAILED
FADE_INOUT_DONE = FADE_INOUT_DONE
SCHEDULE_ITEM_UPDATED = SCHEDULE_ITEM_UPDATED
INSTANT_GAME_VISIT_COUNT_RESET = INSTANT_GAME_VISIT_COUNT_RESET
INSTANT_GAME_JOIN_APPLY = INSTANT_GAME_JOIN_APPLY
INSTANT_GAME_JOIN_CANCEL = INSTANT_GAME_JOIN_CANCEL
INSTANT_GAME_READY = INSTANT_GAME_READY
INSTANT_GAME_WAIT = INSTANT_GAME_WAIT
INSTANT_GAME_START = INSTANT_GAME_START
ENTERED_INSTANT_GAME_ZONE = ENTERED_INSTANT_GAME_ZONE
LEAVED_INSTANT_GAME_ZONE = LEAVED_INSTANT_GAME_ZONE
INSTANT_GAME_END = INSTANT_GAME_END
INSTANT_GAME_RETIRE = INSTANT_GAME_RETIRE
INSTANT_GAME_KILL = INSTANT_GAME_KILL
INSTANT_GAME_ROUND_RESULT = INSTANT_GAME_ROUND_RESULT
UPDATE_INSTANT_GAME_KILLSTREAK = UPDATE_INSTANT_GAME_KILLSTREAK
UPDATE_INSTANT_GAME_KILLSTREAK_COUNT = UPDATE_INSTANT_GAME_KILLSTREAK_COUNT
UPDATE_INSTANT_GAME_STATE = UPDATE_INSTANT_GAME_STATE
UPDATE_INSTANT_GAME_TIME = UPDATE_INSTANT_GAME_TIME
UPDATE_INSTANT_GAME_SCORES = UPDATE_INSTANT_GAME_SCORES
INSTANT_GAME_UNEARNED_WIN_REMAIN_TIME = INSTANT_GAME_UNEARNED_WIN_REMAIN_TIME
INSTANT_GAME_PICK_BUFFS = INSTANT_GAME_PICK_BUFFS
INSTANT_GAME_BEST_RATING_REWARD = INSTANT_GAME_BEST_RATING_REWARD
UI_PERMISSION_UPDATE = UI_PERMISSION_UPDATE
INSTANT_GAME_START_POINT_RETURN_MSG = INSTANT_GAME_START_POINT_RETURN_MSG
UPDATE_INSTANT_GAME_INVITATION_COUNT = UPDATE_INSTANT_GAME_INVITATION_COUNT
DOMINION = DOMINION
DOMINION_SIEGE_PERIOD_CHANGED = DOMINION_SIEGE_PERIOD_CHANGED
DOMINION_SIEGE_SYSTEM_NOTICE = DOMINION_SIEGE_SYSTEM_NOTICE
DOMINION_SIEGE_UPDATE_TIMER = DOMINION_SIEGE_UPDATE_TIMER
DOMINION_SIEGE_PARTICIPANT_COUNT_CHANGED = DOMINION_SIEGE_PARTICIPANT_COUNT_CHANGED
DOMINION_GUARD_TOWER_STATE_NOTICE = DOMINION_GUARD_TOWER_STATE_NOTICE
RESIDENT_TOWNHALL = RESIDENT_TOWNHALL
RESIDENT_MEMBER_LIST = RESIDENT_MEMBER_LIST
NUONS_ARROW_SHOW = NUONS_ARROW_SHOW
NUONS_ARROW_UPDATE = NUONS_ARROW_UPDATE
RESIDENT_SERVICE_POINT_CHANGED = RESIDENT_SERVICE_POINT_CHANGED
RESIDENT_ZONE_STATE_CHANGE = RESIDENT_ZONE_STATE_CHANGE
RESIDENT_BOARD_TYPE = RESIDENT_BOARD_TYPE
APPELLATION_GAINED = APPELLATION_GAINED
APPELLATION_CHANGED = APPELLATION_CHANGED
APPELLATION_STAMP_SET = APPELLATION_STAMP_SET
TUTORIAL_EVENT = TUTORIAL_EVENT
TUTORIAL_HIDE_FROM_OPTION = TUTORIAL_HIDE_FROM_OPTION
DOODAD_LOGIC = DOODAD_LOGIC
UPDATE_ZONE_INFO = UPDATE_ZONE_INFO
UPDATE_NPC_INFO = UPDATE_NPC_INFO
CLEAR_NPC_INFO = CLEAR_NPC_INFO
UPDATE_DOODAD_INFO = UPDATE_DOODAD_INFO
CLEAR_DOODAD_INFO = CLEAR_DOODAD_INFO
UPDATE_GIVEN_QUEST_STATIC_INFO = UPDATE_GIVEN_QUEST_STATIC_INFO
CLEAR_GIVEN_QUEST_STATIC_INFO = CLEAR_GIVEN_QUEST_STATIC_INFO
UPDATE_HOUSING_INFO = UPDATE_HOUSING_INFO
CLEAR_HOUSING_INFO = CLEAR_HOUSING_INFO
UPDATE_SHIP_TELESCOPE_INFO = UPDATE_SHIP_TELESCOPE_INFO
UPDATE_TRANSFER_TELESCOPE_INFO = UPDATE_TRANSFER_TELESCOPE_INFO
UPDATE_BOSS_TELESCOPE_INFO = UPDATE_BOSS_TELESCOPE_INFO
UPDATE_CARRYING_BACKPACK_SLAVE_INFO = UPDATE_CARRYING_BACKPACK_SLAVE_INFO
UPDATE_FISH_SCHOOL_INFO = UPDATE_FISH_SCHOOL_INFO
REMOVE_SHIP_TELESCOPE_INFO = REMOVE_SHIP_TELESCOPE_INFO
REMOVE_TRANSFER_TELESCOPE_INFO = REMOVE_TRANSFER_TELESCOPE_INFO
REMOVE_BOSS_TELESCOPE_INFO = REMOVE_BOSS_TELESCOPE_INFO
REMOVE_CARRYING_BACKPACK_SLAVE_INFO = REMOVE_CARRYING_BACKPACK_SLAVE_INFO
REMOVE_FISH_SCHOOL_INFO = REMOVE_FISH_SCHOOL_INFO
CLEAR_SHIP_TELESCOPE_INFO = CLEAR_SHIP_TELESCOPE_INFO
CLEAR_TRANSFER_TELESCOPE_INFO = CLEAR_TRANSFER_TELESCOPE_INFO
CLEAR_BOSS_TELESCOPE_INFO = CLEAR_BOSS_TELESCOPE_INFO
CLEAR_CARRYING_BACKPACK_SLAVE_INFO = CLEAR_CARRYING_BACKPACK_SLAVE_INFO
CLEAR_FISH_SCHOOL_INFO = CLEAR_FISH_SCHOOL_INFO
UPDATE_CORPSE_INFO = UPDATE_CORPSE_INFO
CLEAR_CORPSE_INFO = CLEAR_CORPSE_INFO
UPDATE_PING_INFO = UPDATE_PING_INFO
ADD_GIVEN_QUEST_INFO = ADD_GIVEN_QUEST_INFO
REMOVE_GIVEN_QUEST_INFO = REMOVE_GIVEN_QUEST_INFO
UPDATE_COMPLETED_QUEST_INFO = UPDATE_COMPLETED_QUEST_INFO
CLEAR_COMPLETED_QUEST_INFO = CLEAR_COMPLETED_QUEST_INFO
ADD_NOTIFY_QUEST_INFO = ADD_NOTIFY_QUEST_INFO
REMOVE_NOTIFY_QUEST_INFO = REMOVE_NOTIFY_QUEST_INFO
CLEAR_NOTIFY_QUEST_INFO = CLEAR_NOTIFY_QUEST_INFO
UPDATE_DOMINION_INFO = UPDATE_DOMINION_INFO
UPDATE_TELESCOPE_AREA = UPDATE_TELESCOPE_AREA
UPDATE_TRANSFER_TELESCOPE_AREA = UPDATE_TRANSFER_TELESCOPE_AREA
UPDATE_BOSS_TELESCOPE_AREA = UPDATE_BOSS_TELESCOPE_AREA
UPDATE_FISH_SCHOOL_AREA = UPDATE_FISH_SCHOOL_AREA
UPDATE_ROUTE_MAP = UPDATE_ROUTE_MAP
REMOVE_PING = REMOVE_PING
SHOW_WORLDMAP_TOOLTIP = SHOW_WORLDMAP_TOOLTIP
HIDE_WORLDMAP_TOOLTIP = HIDE_WORLDMAP_TOOLTIP
SET_PING_MODE = SET_PING_MODE
SET_EFFECT_ICON_VISIBLE = SET_EFFECT_ICON_VISIBLE
SET_DEFAULT_EXPAND_RATIO = SET_DEFAULT_EXPAND_RATIO
UPDATE_ZONE_LEVEL_INFO = UPDATE_ZONE_LEVEL_INFO
SHOW_WORLDMAP_LOCATION = SHOW_WORLDMAP_LOCATION
SHOW_ROADMAP_TOOLTIP = SHOW_ROADMAP_TOOLTIP
HIDE_ROADMAP_TOOLTIP = HIDE_ROADMAP_TOOLTIP
UPDATE_ROADMAP_ANCHOR = UPDATE_ROADMAP_ANCHOR
SET_ROADMAP_PICKABLE = SET_ROADMAP_PICKABLE
DYNAMIC_ACTION_BAR_SHOW = DYNAMIC_ACTION_BAR_SHOW
DYNAMIC_ACTION_BAR_HIDE = DYNAMIC_ACTION_BAR_HIDE
TARGET_OVER = TARGET_OVER
FOLDER_STATE_CHANGED = FOLDER_STATE_CHANGED
UCC_IMPRINT_SUCCEEDED = UCC_IMPRINT_SUCCEEDED
CREATE_ORIGIN_UCC_ITEM = CREATE_ORIGIN_UCC_ITEM
OPEN_EMBLEM_UPLOAD_UI = OPEN_EMBLEM_UPLOAD_UI
OPEN_EMBLEM_IMPRINT_UI = OPEN_EMBLEM_IMPRINT_UI
DRAW_DOODAD_SIGN_TAG = DRAW_DOODAD_SIGN_TAG
DRAW_DOODAD_TOOLTIP = DRAW_DOODAD_TOOLTIP
SIM_DOODAD_MSG = SIM_DOODAD_MSG
STICKED_MSG = STICKED_MSG
CHANGED_MSG = CHANGED_MSG
UPDATE_DURABILITY_STATUS = UPDATE_DURABILITY_STATUS
FACTION_RELATION_WILL_CHANGE = FACTION_RELATION_WILL_CHANGE
FACTION_RELATION_CHANGED = FACTION_RELATION_CHANGED
FACTION_RELATION_HISTORY = FACTION_RELATION_HISTORY
FACTION_RELATION_COUNT = FACTION_RELATION_COUNT
FACTION_RENAMED = FACTION_RENAMED
FACTION_RELATION_ACCEPTED = FACTION_RELATION_ACCEPTED
FACTION_RELATION_DENIED = FACTION_RELATION_DENIED
FACTION_RELATION_REQUESTED = FACTION_RELATION_REQUESTED
COMMUNITY_ERROR = COMMUNITY_ERROR
EXPEDITION_WAR_DECLARATION_MONEY = EXPEDITION_WAR_DECLARATION_MONEY
EXPEDITION_WAR_STATE = EXPEDITION_WAR_STATE
EXPEDITION_WAR_KILL_SCORE = EXPEDITION_WAR_KILL_SCORE
EXPEDITION_HISTORY = EXPEDITION_HISTORY
EXPEDITION_WAR_DECLARATION_FAILED = EXPEDITION_WAR_DECLARATION_FAILED
EXPEDITION_WAR_SET_PROTECT_DATE = EXPEDITION_WAR_SET_PROTECT_DATE
EXPEDITION_MANAGEMENT_POLICY_CHANGED = EXPEDITION_MANAGEMENT_POLICY_CHANGED
EXPEDITION_MANAGEMENT_MEMBER_STATUS_CHANGED = EXPEDITION_MANAGEMENT_MEMBER_STATUS_CHANGED
EXPEDITION_MANAGEMENT_UPDATED = EXPEDITION_MANAGEMENT_UPDATED
EXPEDITION_MANAGEMENT_MEMBERS_INFO = EXPEDITION_MANAGEMENT_MEMBERS_INFO
EXPEDITION_MANAGEMENT_ROLE_CHANGED = EXPEDITION_MANAGEMENT_ROLE_CHANGED
EXPEDITION_MANAGEMENT_MEMBER_NAME_CHANGED = EXPEDITION_MANAGEMENT_MEMBER_NAME_CHANGED
EXPEDITION_MANAGEMENT_RECRUITMENTS = EXPEDITION_MANAGEMENT_RECRUITMENTS
EXPEDITION_MANAGEMENT_RECRUITMENT_ADD = EXPEDITION_MANAGEMENT_RECRUITMENT_ADD
EXPEDITION_MANAGEMENT_RECRUITMENT_DEL = EXPEDITION_MANAGEMENT_RECRUITMENT_DEL
EXPEDITION_MANAGEMENT_APPLICANTS = EXPEDITION_MANAGEMENT_APPLICANTS
EXPEDITION_MANAGEMENT_APPLICANT_ADD = EXPEDITION_MANAGEMENT_APPLICANT_ADD
EXPEDITION_MANAGEMENT_APPLICANT_DEL = EXPEDITION_MANAGEMENT_APPLICANT_DEL
EXPEDITION_MANAGEMENT_APPLICANT_ACCEPT = EXPEDITION_MANAGEMENT_APPLICANT_ACCEPT
EXPEDITION_MANAGEMENT_APPLICANT_REJECT = EXPEDITION_MANAGEMENT_APPLICANT_REJECT
EXPEDITION_APPLICANT_ACCEPT = EXPEDITION_APPLICANT_ACCEPT
EXPEDITION_APPLICANT_REJECT = EXPEDITION_APPLICANT_REJECT
EXPEDITION_LEVEL_UP = EXPEDITION_LEVEL_UP
EXPEDITION_EXP = EXPEDITION_EXP
EXPEDITION_BUFF_CHANGE = EXPEDITION_BUFF_CHANGE
EXPEDITION_SUMMON_SUGGEST = EXPEDITION_SUMMON_SUGGEST
EXPEDITION_RANKING = EXPEDITION_RANKING
DIAGONAL_LINE = DIAGONAL_LINE
DIAGONAL_ASR = DIAGONAL_ASR
FAMILY_ERROR = FAMILY_ERROR
FAMILY_MEMBER_ADDED = FAMILY_MEMBER_ADDED
FAMILY_MEMBER_LEFT = FAMILY_MEMBER_LEFT
FAMILY_MEMBER_KICKED = FAMILY_MEMBER_KICKED
FAMILY_MEMBER = FAMILY_MEMBER
FAMILY_OWNER_CHANGED = FAMILY_OWNER_CHANGED
FAMILY_REMOVED = FAMILY_REMOVED
FAMILY_MEMBER_ONLINE = FAMILY_MEMBER_ONLINE
FAMILY_REFRESH = FAMILY_REFRESH
FAMILY_INFO_REFRESH = FAMILY_INFO_REFRESH
FAMILY_LEVEL_UP = FAMILY_LEVEL_UP
FAMILY_EXP_ADD = FAMILY_EXP_ADD
FAMILY_NAME_CHANGED = FAMILY_NAME_CHANGED
FRIENDLIST_UPDATE = FRIENDLIST_UPDATE
FRIENDLIST = FRIENDLIST
FRIENDLIST_INFO = FRIENDLIST_INFO
ACQUAINTANCE_LOGIN = ACQUAINTANCE_LOGIN
BLOCKED_USER_LIST = BLOCKED_USER_LIST
BLOCKED_USER_UPDATE = BLOCKED_USER_UPDATE
BLOCKED_USERS_INFO = BLOCKED_USERS_INFO
CANDIDATE_LIST_SHOW = CANDIDATE_LIST_SHOW
CANDIDATE_LIST_HIDE = CANDIDATE_LIST_HIDE
CANDIDATE_LIST_CHANGED = CANDIDATE_LIST_CHANGED
CANDIDATE_LIST_SELECTION_CHANGED = CANDIDATE_LIST_SELECTION_CHANGED
MOVIE_LOAD = MOVIE_LOAD
MOVIE_START = MOVIE_START
MOVIE_STOP = MOVIE_STOP
MOVIE_ABORT = MOVIE_ABORT
SHOW_LOGIN_WINDOW = SHOW_LOGIN_WINDOW
SHOW_HEALTH_NOTICE = SHOW_HEALTH_NOTICE
SHOW_GAME_RATING = SHOW_GAME_RATING
SHOW_SERVER_SELECT_WINDOW = SHOW_SERVER_SELECT_WINDOW
SHOW_CHARACTER_SELECT_WINDOW = SHOW_CHARACTER_SELECT_WINDOW
SHOW_CHARACTER_CREATE_WINDOW = SHOW_CHARACTER_CREATE_WINDOW
SHOW_CHARACTER_CUSTOMIZE_WINDOW = SHOW_CHARACTER_CUSTOMIZE_WINDOW
SHOW_CHARACTER_ABILITY_WINDOW = SHOW_CHARACTER_ABILITY_WINDOW
LOGIN_CHARACTER_UPDATED = LOGIN_CHARACTER_UPDATED
ENTERED_WORLD_SELECT = ENTERED_WORLD_SELECT
UI_RELOADED = UI_RELOADED
SET_LOGIN_BROWSER_URL = SET_LOGIN_BROWSER_URL
LOGIN_DENIED = LOGIN_DENIED
ENTER_WORLD_CANCELLED = ENTER_WORLD_CANCELLED
DISCONNECT_FROM_AUTH = DISCONNECT_FROM_AUTH
TOGGLE_RAID_FRAME = TOGGLE_RAID_FRAME
TOGGLE_RAID_FRAME_PARTY = TOGGLE_RAID_FRAME_PARTY
RAID_FRAME_SIMPLE_VIEW = RAID_FRAME_SIMPLE_VIEW
TOGGLE_PARTY_FRAME = TOGGLE_PARTY_FRAME
CONVERT_TO_RAID_TEAM = CONVERT_TO_RAID_TEAM
TEAM_MEMBERS_CHANGED = TEAM_MEMBERS_CHANGED
TEAM_MEMBER_DISCONNECTED = TEAM_MEMBER_DISCONNECTED
TEAM_ROLE_CHANGED = TEAM_ROLE_CHANGED
ENABLE_TEAM_AREA_INVITATION = ENABLE_TEAM_AREA_INVITATION
TEAM_MEMBER_UNIT_ID_CHANGED = TEAM_MEMBER_UNIT_ID_CHANGED
LP_MANAGE_CHARACTER_CHANGED = LP_MANAGE_CHARACTER_CHANGED
SET_OVERHEAD_MARK = SET_OVERHEAD_MARK
TEAM_JOINT_CHAT = TEAM_JOINT_CHAT
TEAM_JOINT_TARGET = TEAM_JOINT_TARGET
TEAM_JOINT_RESPONSE = TEAM_JOINT_RESPONSE
TEAM_JOINT_BREAK = TEAM_JOINT_BREAK
TEAM_JOINTED = TEAM_JOINTED
TEAM_JOINT_BROKEN = TEAM_JOINT_BROKEN
TEAM_SUMMON_SUGGEST = TEAM_SUMMON_SUGGEST
BAN_PLAYER_RESULT = BAN_PLAYER_RESULT
CRAFT_STARTED = CRAFT_STARTED
CRAFT_ENDED = CRAFT_ENDED
UPDATE_CRAFT_ORDER_SKILL = UPDATE_CRAFT_ORDER_SKILL
CLOSE_CRAFT_ORDER = CLOSE_CRAFT_ORDER
OPEN_CRAFT_ORDER_BOARD = OPEN_CRAFT_ORDER_BOARD
CRAFT_ORDER_ENTRY_SEARCHED = CRAFT_ORDER_ENTRY_SEARCHED
PROCESS_CRAFT_ORDER = PROCESS_CRAFT_ORDER
CANCEL_CRAFT_ORDER = CANCEL_CRAFT_ORDER
POST_CRAFT_ORDER = POST_CRAFT_ORDER
INSERT_CRAFT_ORDER = INSERT_CRAFT_ORDER
DELETE_CRAFT_ORDER = DELETE_CRAFT_ORDER
COMPLETE_CRAFT_ORDER = COMPLETE_CRAFT_ORDER
UPDATE_CRAFT_ORDER_ITEM_SLOT = UPDATE_CRAFT_ORDER_ITEM_SLOT
UPDATE_CRAFT_ORDER_ITEM_FEE = UPDATE_CRAFT_ORDER_ITEM_FEE
UPDATE_RESTORE_CRAFT_ORDER_ITEM_SLOT = UPDATE_RESTORE_CRAFT_ORDER_ITEM_SLOT
UPDATE_RESTORE_CRAFT_ORDER_ITEM_MATERIAL = UPDATE_RESTORE_CRAFT_ORDER_ITEM_MATERIAL
ROLLBACK_FAVORITE_CRAFTS = ROLLBACK_FAVORITE_CRAFTS
UPDATE_MAIN_MENU_EXPEDITION = UPDATE_MAIN_MENU_EXPEDITION
CHANGE_CONTRIBUTION_POINT_TO_STORE = CHANGE_CONTRIBUTION_POINT_TO_STORE
CHANGE_CONTRIBUTION_POINT_TO_PLAYER = CHANGE_CONTRIBUTION_POINT_TO_PLAYER
TOWER_DEF_MSG = TOWER_DEF_MSG
TOWER_DEF_INFO_UPDATE = TOWER_DEF_INFO_UPDATE
SHOW_ADD_TAB_WINDOW = SHOW_ADD_TAB_WINDOW
SHOW_CHAT_TAB_CONTEXT = SHOW_CHAT_TAB_CONTEXT
AUCTION_TOGGLE = AUCTION_TOGGLE
AUCTION_ITEM_ATTACHMENT_STATE_CHANGED = AUCTION_ITEM_ATTACHMENT_STATE_CHANGED
AUCTION_ITEM_PUT_UP = AUCTION_ITEM_PUT_UP
AUCTION_ITEM_SEARCH = AUCTION_ITEM_SEARCH
AUCTION_ITEM_SEARCHED = AUCTION_ITEM_SEARCHED
AUCTION_BIDDED = AUCTION_BIDDED
AUCTION_BOUGHT = AUCTION_BOUGHT
AUCTION_BIDDEN = AUCTION_BIDDEN
AUCTION_BOUGHT_BY_SOMEONE = AUCTION_BOUGHT_BY_SOMEONE
AUCTION_CANCELED = AUCTION_CANCELED
AUCTION_CHARACTER_LEVEL_TOO_LOW = AUCTION_CHARACTER_LEVEL_TOO_LOW
AUCTION_LOWEST_PRICE = AUCTION_LOWEST_PRICE
OPEN_PAPER = OPEN_PAPER
DESTROY_PAPER = DESTROY_PAPER
REPORT_CRIME = REPORT_CRIME
BOT_SUSPECT_REPORTED = BOT_SUSPECT_REPORTED
UPDATE_BOT_CHECK_INFO = UPDATE_BOT_CHECK_INFO
ENTER_ENCHANT_ITEM_MODE = ENTER_ENCHANT_ITEM_MODE
UPDATE_ENCHANT_ITEM_MODE = UPDATE_ENCHANT_ITEM_MODE
SWITCH_ENCHANT_ITEM_MODE = SWITCH_ENCHANT_ITEM_MODE
LEAVE_ENCHANT_ITEM_MODE = LEAVE_ENCHANT_ITEM_MODE
ENTER_GACHA_LOOT_MODE = ENTER_GACHA_LOOT_MODE
LEAVE_GACHA_LOOT_MODE = LEAVE_GACHA_LOOT_MODE
ENTER_ITEM_LOOK_CONVERT_MODE = ENTER_ITEM_LOOK_CONVERT_MODE
UPDATE_ITEM_LOOK_CONVERT_MODE = UPDATE_ITEM_LOOK_CONVERT_MODE
LEAVE_ITEM_LOOK_CONVERT_MODE = LEAVE_ITEM_LOOK_CONVERT_MODE
ITEM_LOOK_CONVERTED = ITEM_LOOK_CONVERTED
ITEM_LOOK_CONVERTED_EFFECT = ITEM_LOOK_CONVERTED_EFFECT
SAVE_SCREEN_SHOT = SAVE_SCREEN_SHOT
BUFF_SKILL_CHANGED = BUFF_SKILL_CHANGED
AGGRO_METER_UPDATED = AGGRO_METER_UPDATED
AGGRO_METER_CLEARED = AGGRO_METER_CLEARED
SHOW_SEXTANT_POS = SHOW_SEXTANT_POS
NOTIFY_AUTH_FATIGUE_MESSAGE = NOTIFY_AUTH_FATIGUE_MESSAGE
NOTIFY_AUTH_BILLING_MESSAGE = NOTIFY_AUTH_BILLING_MESSAGE
NOTIFY_AUTH_ADVERTISING_MESSAGE = NOTIFY_AUTH_ADVERTISING_MESSAGE
NOTIFY_AUTH_NOTICE_MESSAGE = NOTIFY_AUTH_NOTICE_MESSAGE
NOTIFY_AUTH_TC_FATIGUE_MESSAGE = NOTIFY_AUTH_TC_FATIGUE_MESSAGE
NOTIFY_AUTH_DISCONNECTION_MESSAGE = NOTIFY_AUTH_DISCONNECTION_MESSAGE
BUILDER_STEP = BUILDER_STEP
BUILDER_END = BUILDER_END
GM_SEARCHED_BAG_INFO = GM_SEARCHED_BAG_INFO
ENTERED_SCREEN_SHOT_CAMERA_MODE = ENTERED_SCREEN_SHOT_CAMERA_MODE
LEFT_SCREEN_SHOT_CAMERA_MODE = LEFT_SCREEN_SHOT_CAMERA_MODE
ACTION_BAR_PAGE_CHANGED = ACTION_BAR_PAGE_CHANGED
ACTION_BAR_AUTO_REGISTERED = ACTION_BAR_AUTO_REGISTERED
HPW_ZONE_STATE_CHANGE = HPW_ZONE_STATE_CHANGE
PLAYER_HONOR_POINT_CHANGED_IN_HPW = PLAYER_HONOR_POINT_CHANGED_IN_HPW
SHOW_ACCUMULATE_HONOR_POINT_DURING_HPW = SHOW_ACCUMULATE_HONOR_POINT_DURING_HPW
HPW_ZONE_STATE_WAR_END = HPW_ZONE_STATE_WAR_END
ENTER_ANOTHER_ZONEGROUP = ENTER_ANOTHER_ZONEGROUP
ITEM_EQUIP_RESULT = ITEM_EQUIP_RESULT
MOVE_SPEED_CHANGE = MOVE_SPEED_CHANGE
ESCAPE_START = ESCAPE_START
ESCAPE_END = ESCAPE_END
WATCH_TARGET_CHANGED = WATCH_TARGET_CHANGED
WAIT_REPLY_FROM_SERVER = WAIT_REPLY_FROM_SERVER
UPDATE_INGAME_SHOP = UPDATE_INGAME_SHOP
UPDATE_INGAME_SHOP_VIEW = UPDATE_INGAME_SHOP_VIEW
INGAME_SHOP_BUY_RESULT = INGAME_SHOP_BUY_RESULT
RESET_INGAME_SHOP_MODELVIEW = RESET_INGAME_SHOP_MODELVIEW
UPDATE_INGAME_BEAUTYSHOP_STATUS = UPDATE_INGAME_BEAUTYSHOP_STATUS
GENDER_TRANSFERED = GENDER_TRANSFERED
BEAUTYSHOP_CLOSE_BY_SYSTEM = BEAUTYSHOP_CLOSE_BY_SYSTEM
CHANGE_ACTABILITY_DECO_NUM = CHANGE_ACTABILITY_DECO_NUM
UPDATE_MY_SLAVE_POS_INFO = UPDATE_MY_SLAVE_POS_INFO
CLEAR_MY_SLAVE_POS_INFO = CLEAR_MY_SLAVE_POS_INFO
OPEN_MUSIC_SHEET = OPEN_MUSIC_SHEET
CLOSE_MUSIC_SHEET = CLOSE_MUSIC_SHEET
UI_ADDON = UI_ADDON
COFFER_INTERACTION_START = COFFER_INTERACTION_START
COFFER_INTERACTION_END = COFFER_INTERACTION_END
NATION_DOMINION = NATION_DOMINION
CHANGED_AUTO_USE_AAPOINT = CHANGED_AUTO_USE_AAPOINT
SECOND_PASSWORD_CREATION_COMPLETED = SECOND_PASSWORD_CREATION_COMPLETED
SECOND_PASSWORD_CHANGE_COMPLETED = SECOND_PASSWORD_CHANGE_COMPLETED
SECOND_PASSWORD_CHECK_COMPLETED = SECOND_PASSWORD_CHECK_COMPLETED
SECOND_PASSWORD_CLEAR_COMPLETED = SECOND_PASSWORD_CLEAR_COMPLETED
SECOND_PASSWORD_CHECK_OVER_FAILED = SECOND_PASSWORD_CHECK_OVER_FAILED
SECOND_PASSWORD_ACCOUNT_LOCKED = SECOND_PASSWORD_ACCOUNT_LOCKED
SHOW_RECOMMEND_USING_SECOND_PASSWORD = SHOW_RECOMMEND_USING_SECOND_PASSWORD
EVENT_SCHEDULE_START = EVENT_SCHEDULE_START
EVENT_SCHEDULE_STOP = EVENT_SCHEDULE_STOP
RANK_SNAPSHOTS = RANK_SNAPSHOTS
RANK_REWARD_SNAPSHOTS = RANK_REWARD_SNAPSHOTS
RANK_PERSONAL_DATA = RANK_PERSONAL_DATA
RANK_RANKER_APPEARANCE = RANK_RANKER_APPEARANCE
RANK_DATA_RECEIVED = RANK_DATA_RECEIVED
RANK_SEASON_RESULT_RECEIVED = RANK_SEASON_RESULT_RECEIVED
RANK_LOCK = RANK_LOCK
RANK_UNLOCK = RANK_UNLOCK
RANK_ALARM_MSG = RANK_ALARM_MSG
ACHIEVEMENT_UPDATE = ACHIEVEMENT_UPDATE
COMPLETE_ACHIEVEMENT = COMPLETE_ACHIEVEMENT
START_TODAY_ASSIGNMENT = START_TODAY_ASSIGNMENT
UPDATE_TODAY_ASSIGNMENT = UPDATE_TODAY_ASSIGNMENT
QUEST_NOTIFIER_START = QUEST_NOTIFIER_START
UPDATE_TODAY_ASSIGNMENT_RESET_COUNT = UPDATE_TODAY_ASSIGNMENT_RESET_COUNT
UPDATE_EXPEDITION_TODAY_ASSIGNMENT_RESET_COUNT = UPDATE_EXPEDITION_TODAY_ASSIGNMENT_RESET_COUNT
UPDATE_SLAVE_EQUIPMENT_SLOT = UPDATE_SLAVE_EQUIPMENT_SLOT
PREMIUM_SERVICE_LIST_UPDATED = PREMIUM_SERVICE_LIST_UPDATED
PREMIUM_POINT_CHANGE = PREMIUM_POINT_CHANGE
PREMIUM_GRADE_CHANGE = PREMIUM_GRADE_CHANGE
PREMIUM_SERVICE_BUY_RESULT = PREMIUM_SERVICE_BUY_RESULT
CHANGE_PAY_INFO = CHANGE_PAY_INFO
VIEW_CASH_BUY_WINDOW = VIEW_CASH_BUY_WINDOW
INVALID_NAME_POLICY = INVALID_NAME_POLICY
BUY_RESULT_AA_POINT = BUY_RESULT_AA_POINT
SYS_INDUN_STAT_UPDATED = SYS_INDUN_STAT_UPDATED
UPDATE_CLIENT_DRIVEN_INFO = UPDATE_CLIENT_DRIVEN_INFO
START_SENSITIVE_OPERATION = START_SENSITIVE_OPERATION
STORE_TRADE_FAILED = STORE_TRADE_FAILED
DISCONNECTED_BY_WORLD = DISCONNECTED_BY_WORLD
SENSITIVE_OPERATION_VERIFY = SENSITIVE_OPERATION_VERIFY
SENSITIVE_OPERATION_VERIFY_SUCCESS = SENSITIVE_OPERATION_VERIFY_SUCCESS
ANTIBOT_PUNISH = ANTIBOT_PUNISH
TENCENT_HEALTH_CARE_URL = TENCENT_HEALTH_CARE_URL
UPDATE_ZONE_PERMISSION = UPDATE_ZONE_PERMISSION
HERO_RANK_DATA_RETRIEVED = HERO_RANK_DATA_RETRIEVED
HERO_RANK_DATA_TIMEOUT = HERO_RANK_DATA_TIMEOUT
HERO_SEASON_UPDATED = HERO_SEASON_UPDATED
HERO_CANDIDATES_ANNOUNCED = HERO_CANDIDATES_ANNOUNCED
HERO_CANDIDATE_NOTI = HERO_CANDIDATE_NOTI
HERO_SEASON_OFF = HERO_SEASON_OFF
HERO_SCORE_UPDATED = HERO_SCORE_UPDATED
HERO_ELECTION_VOTED = HERO_ELECTION_VOTED
HERO_ELECTION_RESULT = HERO_ELECTION_RESULT
HERO_ELECTION_DAY_ALERT = HERO_ELECTION_DAY_ALERT
HERO_ELECTION = HERO_ELECTION
HERO_NOTI = HERO_NOTI
HERO_ALL_SCORE_UPDATED = HERO_ALL_SCORE_UPDATED
START_HERO_ELECTION_PERIOD = START_HERO_ELECTION_PERIOD
UPDATE_HERO_ELECTION_CONDITION = UPDATE_HERO_ELECTION_CONDITION
END_HERO_ELECTION_PERIOD = END_HERO_ELECTION_PERIOD
HERO_ANNOUNCE_REMAIN_TIME = HERO_ANNOUNCE_REMAIN_TIME
REPUTATION_GIVEN = REPUTATION_GIVEN
ACCOUNT_ATTRIBUTE_UPDATED = ACCOUNT_ATTRIBUTE_UPDATED
ULC_ACTIVATE = ULC_ACTIVATE
ULC_SKILL_MSG = ULC_SKILL_MSG
WORLD_MESSAGE = WORLD_MESSAGE
TIME_MESSAGE = TIME_MESSAGE
TOGGLE_ROADMAP = TOGGLE_ROADMAP
SET_REBUILD_HOUSE_CAMERA_MODE = SET_REBUILD_HOUSE_CAMERA_MODE
CANCEL_REBUILD_HOUSE_CAMERA_MODE = CANCEL_REBUILD_HOUSE_CAMERA_MODE
ASK_BUY_LABOR_POWER_POTION = ASK_BUY_LABOR_POWER_POTION
UNFINISHED_BUILD_HOUSE = UNFINISHED_BUILD_HOUSE
REPRESENT_CHARACTER_RESULT = REPRESENT_CHARACTER_RESULT
REPORT_BAD_USER_UPDATE = BAD_USER_LIST_UPDATE
ACCOUNT_ATTENDANCE_LOADED = ACCOUNT_ATTENDANCE_LOADED
ACCOUNT_ATTENDANCE_ADDED = ACCOUNT_ATTENDANCE_ADDED
NEW_DAY_STARTED = NEW_DAY_STARTED
PREMIUM_FIRST_BUY_BONUS = PREMIUM_FIRST_BUY_BONUS
DOODAD_PHASE_UI_MSG = DOODAD_PHASE_UI_MSG
NUONS_ARROW_UI_MSG = NUONS_ARROW_UI_MSG
LOOT_PACK_ITEM_BROADCAST = LOOT_PACK_ITEM_BROADCAST
RELOAD_CASH = RELOAD_CASH
UPDATE_MONITOR_NPC = UPDATE_MONITOR_NPC
UPDATE_NPC_INFO_BROADCASTING = UPDATE_NPC_INFO_BROADCASTING
UPDATE_FACTION_REZ_DISTRICT = UPDATE_FACTION_REZ_DISTRICT
FIND_FACTION_REZ_DISTRICT_DURATION_FAIL = FIND_FACTION_REZ_DISTRICT_DURATION_FAIL
FIND_FACTION_REZ_DISTRICT_COOLTIME_FAIL = FIND_FACTION_REZ_DISTRICT_COOLTIME_FAIL
UPDATE_DEFENCE_INFO = UPDATE_DEFENCE_INFO
INDUN_INITAL_ROUND_INFO = INDUN_INITAL_ROUND_INFO
INDUN_UPDATE_ROUND_INFO = INDUN_UPDATE_ROUND_INFO
INDUN_ROUND_START = INDUN_ROUND_START
INDUN_ROUND_END = INDUN_ROUND_END
REENTRY_NOTIFY_ENABLE = REENTRY_NOTIFY_ENABLE
REENTRY_NOTIFY_DISABLE = REENTRY_NOTIFY_DISABLE
BUILD_CONDITION = BUILD_CONDITION
GAME_EVENT_INFO_REQUESTED = GAME_EVENT_INFO_REQUESTED
GAME_EVENT_INFO_LIST_UPDATED = GAME_EVENT_INFO_LIST_UPDATED
GAME_EVENT_EMPTY = GAME_EVENT_EMPTY
UPDATE_SKILL_ACTIVE_TYPE = UPDATE_SKILL_ACTIVE_TYPE
SKILL_SELECTIVE_ITEM = SKILL_SELECTIVE_ITEM
SKILL_SELECTIVE_ITEM_NOT_AVAILABLE = SKILL_SELECTIVE_ITEM_NOT_AVAILABLE
SKILL_SELECTIVE_ITEM_READY_STATUS = SKILL_SELECTIVE_ITEM_READY_STATUS
GACHA_LOOT_PACK_RESULT = GACHA_LOOT_PACK_RESULT
UPDATE_GACHA_LOOT_MODE = UPDATE_GACHA_LOOT_MODE
GACHA_LOOT_PACK_LOG = GACHA_LOOT_PACK_LOG
SHOW_RENAME_EXPEIDITON = SHOW_RENAME_EXPEIDITON
DICE_BID_RULE_CHANGED = DICE_BID_RULE_CHANGED
OPTION_RESET = OPTION_RESET
UPDATE_SPECIALTY_RATIO = UPDATE_SPECIALTY_RATIO
UPDATE_SHORTCUT_SKILLS = UPDATE_SHORTCUT_SKILLS
BLESS_UTHSTIN_UPDATE_STATS = BLESS_UTHSTIN_UPDATE_STATS
BLESS_UTHSTIN_ITEM_SLOT_SET = BLESS_UTHSTIN_ITEM_SLOT_SET
BLESS_UTHSTIN_ITEM_SLOT_CLEAR = BLESS_UTHSTIN_ITEM_SLOT_CLEAR
BLESS_UTHSTIN_WILL_APPLY_STATS = BLESS_UTHSTIN_WILL_APPLY_STATS
BLESS_UTHSTIN_EXTEND_MAX_STATS = BLESS_UTHSTIN_EXTEND_MAX_STATS
BLESS_UTHSTIN_MESSAGE = BLESS_UTHSTIN_MESSAGE
FAMILY_MGR = FAMILY_MGR
SHOW_HIDDEN_BUFF = SHOW_HIDDEN_BUFF
HEIR_LEVEL_UP = HEIR_LEVEL_UP
HEIR_SKILL_UPDATE = HEIR_SKILL_UPDATE
HEIR_SKILL_LEARN = HEIR_SKILL_LEARN
HEIR_SKILL_RESET = HEIR_SKILL_RESET
RESIDENT_HOUSING_TRADE_LIST = RESIDENT_HOUSING_TRADE_LIST
BADWORD_USER_REPORED_RESPONE_MSG = BADWORD_USER_REPORED_RESPONE_MSG
INSTANCE_ENTERABLE_MSG = INSTANCE_ENTERABLE_MSG
SELECTED_INSTANCE_DIFFICULT = SELECTED_INSTANCE_DIFFICULT
RAID_RECRUIT_LIST = RAID_RECRUIT_LIST
RAID_APPLICANT_LIST = RAID_APPLICANT_LIST
RAID_RECRUIT_HUD = RAID_RECRUIT_HUD
RAID_RECRUIT_DETAIL = RAID_RECRUIT_DETAIL
HEIR_SKILL_ACTIVE_TYPE_MSG = HEIR_SKILL_ACTIVE_TYPE_MSG
EQUIP_SLOT_REINFORCE_UPDATE = EQUIP_SLOT_REINFORCE_UPDATE
EQUIP_SLOT_REINFORCE_MSG_LEVEL_EFFECT = EQUIP_SLOT_REINFORCE_MSG_LEVEL_EFFECT
EQUIP_SLOT_REINFORCE_MSG_CHANGE_LEVEL_EFFECT = EQUIP_SLOT_REINFORCE_MSG_CHAGNE_LEVEL_EFFECT
EQUIP_SLOT_REINFORCE_MSG_LEVEL_UP = EQUIP_SLOT_REINFORCE_MSG_LEVEL_UP
EQUIP_SLOT_REINFORCE_MSG_SET_EFFECT = EQUIP_SLOT_REINFORCE_MSG_SET_EFFECT
ONE_AND_ONE_CHAT_ADD_MESSAGE = ONE_AND_ONE_CHAT_ADD_MESSAGE
ONE_AND_ONE_CHAT_START = ONE_AND_ONE_CHAT_START
ONE_AND_ONE_CHAT_END = ONE_AND_ONE_CHAT_END
SELECT_SQUAD_LIST = SELECT_SQUAD_LIST
REFRESH_SQUAD_LIST = REFRESH_SQUAD_LIST
UPDATE_SQUAD = UPDATE_SQUAD
DYEING_START = DYEING_START
DYEING_END = DYEING_END
UPDATE_DYEING_EXCUTABLE = UPDATE_DYEING_EXCUTABLE
SKILL_ALERT_ADD = SKILL_ALERT_ADD
SKILL_ALERT_REMOVE = SKILL_ALERT_REMOVE
MAP_EVENT_CHANGED = MAP_EVENT_CHANGED
UPDATE_HIDE_OPTIMIZATION_BUTTON = UPDATE_HIDE_OPTIMIZATION_BUTTON
OPTIMIZATION_BUTTON_MESSAGE = OPTIMIZATION_BUTTON_MESSAGE
ASK_FORCE_ATTACK = ASK_FORCE_ATTACK
TARGET_NPC_HEALTH_CHANGED_FOR_VERSUS_FACTION = TARGET_NPC_HEALTH_CHANGED_FOR_VERSUS_FACTION
TARGET_NPC_HEALTH_CHANGED_FOR_DEFENCE_INFO = TARGET_NPC_HEALTH_CHANGED_FOR_DEFENCE_INFO
SHOW_BANNER = SHOW_BANNER
SKILL_MAP_EFFECT = SKILL_MAP_EFFECT
HIDE_SKILL_MAP_EFFECT = HIDE_SKILL_MAP_EFFECT
SIEGE_RAID_REGISTER_LIST = SIEGE_RAID_REGISTER_LIST
SIEGE_RAID_TEAM_INFO = SIEGE_RAID_TEAM_INFO
SIEGE_APPOINT_RESULT = SIEGE_APPOINT_RESULT
ALL_SIEGE_RAID_TEAM_INFOS = ALL_SIEGE_RAID_TEAM_INFOS
DOMINION_GUARD_TOWER_UPDATE_TOOLTIP = DOMINION_GUARD_TOWER_UPDATE_TOOLTIP
NEXT_SIEGE_INFO = NEXT_SIEGE_INFO
UPDATE_RETURN_ACCOUNT_STATUS = UPDATE_RETURN_ACCOUNT_STATUS
FACTION_COMPETITION_INFO = FACTION_COMPETITION_INFO
FACTION_COMPETITION_RESULT = FACTION_COMPETITION_RESULT
FACTION_COMPETITION_UPDATE_POINT = FACTION_COMPETITION_UPDATE_POINT
NAME_TAG_MODE_CHANGED_MSG = NAME_TAG_MODE_CHANGED_MSG
UPDATE_HOUSING_TOOLTIP = UPDATE_HOUSING_TOOLTIP
ARCHE_PASS_LOADED = ARCHE_PASS_LOADED
ARCHE_PASS_UPDATE_POINT = ARCHE_PASS_UPDATE_POINT
ARCHE_PASS_UPDATE_TIER = ARCHE_PASS_UPDATE_TIER
ARCHE_PASS_UPDATE_REWARD_ITEM = ARCHE_PASS_UPDATE_REWARD_ITEM
ARCHE_PASS_DROPPED = ARCHE_PASS_DROPPED
ARCHE_PASS_STARTED = ARCHE_PASS_STARTED
ARCHE_PASS_OWNED = ARCHE_PASS_OWNED
ARCHE_PASS_BUY = ARCHE_PASS_BUY
ARCHE_PASS_UPGRADE_PREMIUM = ARCHE_PASS_UPGRADE_PREMIUM
ARCHE_PASS_EXPIRED = ARCHE_PASS_EXPIRED
ARCHE_PASS_COMPLETED = ARCHE_PASS_COMPLETED
ARCHE_PASS_RESETED = ARCHE_PASS_RESETED
ARCHE_PASS_MISSION_COMPLETED = ARCHE_PASS_MISSION_COMPLETED
ARCHE_PASS_MISSION_CHANGED = ARCHE_PASS_MISSION_CHANGED
UPDATE_SIEGE_SCORE = UPDATE_SIEGE_SCORE
DIVE_START = DIVE_START
DIVE_END = DIVE_END
MULTI_QUEST_CONTEXT_SELECT = MULTI_QUEST_CONTEXT_SELECT
MULTI_QUEST_CONTEXT_SELECT_LIST = MULTI_QUEST_CONTEXT_SELECT_LIST
CHECK_TEXTURE = CHECK_TEXTURE
BUTLER_INFO_UPDATED = BUTLER_INFO_UPDATED
BUTLER_UI_COMMAND = BUTLER_UI_COMMAND
ZONE_SCORE_CONTENT_STATE = ZONE_SCORE_CONTENT_STATE
ZONE_SCORE_UPDATED = ZONE_SCORE_UPDATED
GAME_SCHEDULE = GAME_SCHEDULE
MATE_STATE_UPDATE = MATE_STATE_UPDATE
INIT_CHRONICLE_INFO = INIT_CHRONICLE_INFO
UPDATE_CHRONICLE_INFO = UPDATE_CHRONICLE_INFO
UPDATE_CHRONICLE_NOTIFIER = UPDATE_CHRONICLE_NOTIFIER
SHOW_PRIVACY_POLICY_WINDOW = SHOW_PRIVACY_POLICY_WINDOW
REFRESH_COMBAT_RESOURCE = REFRESH_COMBAT_RESOURCE
TRANSFORM_COMBAT_RESOURCE = TRANSFORM_COMBAT_RESOURCE
REFRESH_COMBAT_RESOURCE_UPDATE_TIME = REFRESH_COMBAT_RESOURCE_UPDATE_TIME
UPDATE_CONTENT_ROSTER_WINDOW = UPDATE_CONTENT_ROSTER_WINDOW
UPDATE_ROSTER_MEMBER_INFO = UPDATE_ROSTER_MEMBER_INFO
MINI_SCOREBOARD_CHANGED = MINI_SCOREBOARD_CHANGED
SURVEY_FORM_UPDATE = SURVEY_FORM_UPDATE
RANDOM_SHOP_INFO = RANDOM_SHOP_INFO
RANDOM_SHOP_UPDATE = RANDOM_SHOP_UPDATE
RANDOM_SHOP_OPEN_HOT_KEY = RANDOM_SHOP_OPEN_HOT_KEY
ACCOUNT_RESTRICT_NOTICE = ACCOUNT_RESTRICT_NOTICE
AUCTION_PERMISSION_BY_CRAFT = AUCTION_PERMISSION_BY_CRAFT
OPEN_EXPEDITION_PORTAL_LIST = OPEN_EXPEDITION_PORTAL_LIST
UPDATE_EXPEDITION_PORTAL = UPDATE_EXPEDITION_PORTAL
REFRESH_STORE_MERCHANT_GOOD_LIMIT_PURCHASE = REFRESH_STORE_MERCHANT_GOOD_LIMIT_PURCHASE
WAIT_FRIENDLIST_UPDATE = WAIT_FRIENDLIST_UPDATE
WAIT_FRIEND_ADD_ALARM = WAIT_FRIEND_ADD_ALARM
GUILD_BANK_UPDATE = GUILD_BANK_UPDATE
GUILD_BANK_MONEY_UPDATE = GUILD_BANK_MONEY_UPDATE
GUILD_BANK_TAB_SWITCHED = GUILD_BANK_TAB_SWITCHED
GUILD_BANK_TAB_CREATED = GUILD_BANK_TAB_CREATED
GUILD_BANK_TAB_REMOVED = GUILD_BANK_TAB_REMOVED
GUILD_BANK_TAB_SORTED = GUILD_BANK_TAB_SORTED
GUILD_BANK_REAL_INDEX_SHOW = GUILD_BANK_REAL_INDEX_SHOW
GUILD_BANK_INTERACTION_START = GUILD_BANK_INTERACTION_START
GUILD_BANK_INTERACTION_END = GUILD_BANK_INTERACTION_END
GUILD_BANK_INVEN_SHOW = GUILD_BANK_INVEN_SHOW
EXPEDITION_MANAGEMENT_GUILD_FUNCTION_CHANGED = EXPEDITION_MANAGEMENT_GUILD_FUNCTION_CHANGED
TOGGLE_RAID_FRAME2 = TOGGLE_RAID_FRAME2
COPY_RAID_MEMBERS_TO_CLIPBOARD = COPY_RAID_MEMBERS_TO_CLIPBOARD
SHOW_RAID_FRAME_SETTINGS = SHOW_RAID_FRAME_SETTINGS
```

## API import IDs

```text
2 CONSOLE (X2Console)
3 ABILITY (X2Ability)
4 ACTION (X2Action)
5 BAG (X2Bag)
6 BATTLE_FIELD (X2BattleField)
7 CAMERA (X2Camera)
8 CHAT (X2Chat)
9 CRAFT (X2Craft)
10 CURSOR (X2Cursor)
11 DEBUG (X2Debug)
12 DECAL (X2Decal)
13 EQUIPMENT (X2Equipment)
14 FACTION (X2Faction)
15 FRIEND (X2Friend)
16 DOMINION (X2Dominion)
17 FAMILY (X2Family)
18 TRIAL (X2Trial)
19 HOTKEY (X2Hotkey)
20 HOUSE (X2House)
21 INPUT (X2Input)
22 INTERACTION (X2Interaction)
23 ITEM (X2Item)
24 LOCALE (X2Locale)
25 LOGIN_CHARCTER (X2LoginCharacter)
26 CUSTOMIZING_UNIT (X2CustomizingUnit)
27 LOOT (X2Loot)
28 MAIL (X2Mail)
29 GOODS_MAIL (X2GoodsMail)
30 NAMETAG (X2NameTag)
31 OPTION (X2Option)
32 PLAYER (X2Player)
33 QUEST (X2Quest)
34 SIEGE_WEAPON (X2SiegeWeapon)
35 SKILL (X2Skill)
36 SOUND (X2Sound)
37 STORE (X2Store)
38 TEAM (X2Team)
39 TIME (X2Time)
40 TRADE (X2Trade)
41 TUTORIAL (X2Tutorial)
42 UNIT (X2Unit)
43 UTIL (X2Util)
44 WARP (X2Warp)
45 WORLD (X2World)
46 UCC (X2Ucc)
47 BANK (X2Bank)
48 COFFER (X2Coffer)
49 GUILD_BANK (X2GuildBank)
50 RENEW_ITEM (X2RenewItem)
51 AUCTION (X2Auction)
52 MATE (X2Mate)
53 BUFFSKILL (X2BuffSkill)
54 MAP (X2Map)
55 DIALOG_MANAGER (X2DialogManager)
56 CASH_STORE (X2InGameShop)
57 USER_MUSIC (X2UserMusic)
58 BOOK (X2Book)
59 NATION (X2Nation)
60 CUSTOMIZER (X2Customizer)
61 SECURITY (X2Security)
62 ITEM_LOOK_CONVERTER (X2ItemLookConverter)
63 RANK (X2Rank)
64 HELPER (X2Helper)
65 PREMIUM_SERVICE (X2PremiumService)
66 ITEM_ENCHANT (X2ItemEnchant)
67 ACHIEVEMENT (X2Achievement)
68 HERO (X2Hero)
69 EVENT_CENTER (X2EventCenter)
70 ITEM_GACHA (X2ItemGacha)
71 ITEM_GUIDE (X2ItemGuide)
72 BLESS_UTHSTIN (X2BlessUthstin)
73 RESIDENT (X2Resident)
74 HEIR_SKILL (X2HeirSkill)
75 EQUIP_SLOT_REINFORCE (X2EquipSlotReinforce)
76 ONE_AND_ONE_CHAT (X2OneAndOneChat)
77 SQUAD (X2Squad)
78 DYEING (X2Dyeing)
79 SKILL_ALERT (X2SkillAlert)
80 INDUN (X2Indun)
81 ARCHE_PASS (X2ArchePass)
82 BUTLER (X2Butler)
83 COMBAT_RESOURCE (X2CombatResource)
84 ROSTER (X2Roster)
85 MINI_SCOREBOARD (X2MiniScoreboard)
86 SURVEY_FORM (X2SurveyForm)
```

## Object import IDs

```text
0 WINDOW
1 LABEL
2 BUTTON
3 EDITBOX
4 EDITBOX_MULTILINE
5 LISTBOX
6 DRAWABLE
7 COLOR_DRAWABLE
8 NINE_PART_DRAWABLE
9 THREE_PART_DRAWABLE
10 IMAGE_DRAWABLE
11 ICON_DRAWABLE
12 TEXT_DRAWABLE
13 TEXT_STYLE
14 THREE_COLOR_DRAWABLE
15 EFFECT_DRAWABLE
16 MESSAGE
17 STATUS_BAR
18 GAME_TOOLTIP
19 UNITFRAME_TOOLTIP
20 COOLDOWN_BUTTON
21 COOLDOWN_INVENTORY_BUTTON
22 COOLDOWN_CONSTANT_BUTTON
23 CHECK_BUTTON
24 SLIDER
25 PAGEABLE
26 WORLD_MAP
27 ROAD_MAP
28 GRID
29 MODEL_VIEW
30 WEBBROWSER
31 CIRCLE_DIAGRAM
32 COLOR_PICKER
33 PAINT_COLOR_PICKER
34 FOLDER
35 DAMAGE_DISPLAY
36 TAB
37 SLIDER_TAB
38 CHAT_TAB
39 TEXTBOX
40 COMBOBOX
41 COMBO_LIST_BUTTON
42 CHAT_MESSAGE
43 CHAT_EDIT
44 MEGAPHONE_CHAT_EDIT
45 LIST_CTRL
46 EMPTY_WIDGET
47 SLOT
48 LINE
49 ROOT
50 TEXTURE_DRAWABLE
51 WEBVIEW
52 AVI
53 X2_EDITBOX
54 DYNAMIC_LIST
55 RADIO
```
