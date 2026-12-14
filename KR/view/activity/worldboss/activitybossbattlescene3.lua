local var_0_0 = class("ActivityBossBattleScene3", import("view.base.BaseUI"))

function var_0_0.getUIName(arg_1_0)
	return "ActivityBossUI"
end

function var_0_0.preload(arg_2_0, arg_2_1)
	LoadAndInstantiateAsync("ui", "cysx", function(arg_3_0)
		arg_2_0.effect = arg_3_0

		setActive(arg_3_0, false)
		arg_2_1()
	end)
end

function var_0_0.init(arg_4_0)
	arg_4_0.taskProxy = getProxy(TaskProxy)
	arg_4_0.mainTF = arg_4_0:findTF("adapt")
	arg_4_0.bg = arg_4_0:findTF("bg")
	arg_4_0.bottom = arg_4_0:findTF("bottom", arg_4_0.mainTF)
	arg_4_0.hpBar = arg_4_0:findTF("progress", arg_4_0.bottom)
	arg_4_0.barList = {}

	for iter_4_0 = 1, 4 do
		arg_4_0.barList[iter_4_0] = arg_4_0:findTF(iter_4_0, arg_4_0.hpBar)
	end

	arg_4_0.progressDigit = arg_4_0:findTF("digit", arg_4_0.bottom)
	arg_4_0.digitbig = arg_4_0.progressDigit:Find("big")
	arg_4_0.digitsmall = arg_4_0.progressDigit:Find("small")
	arg_4_0.left = arg_4_0:findTF("left", arg_4_0.mainTF)
	arg_4_0.rankTF = arg_4_0:findTF("rank", arg_4_0.left)

	setText(arg_4_0.rankTF:Find("title/Text"), i18n("word_billboard"))

	arg_4_0.rankList = arg_4_0:Clone2Full(arg_4_0.rankTF:Find("layout"), 3)

	for iter_4_1, iter_4_2 in ipairs(arg_4_0.rankList) do
		iter_4_2.gameObject:SetActive(false)
	end

	arg_4_0.contributionTF = arg_4_0:findTF("contribution", arg_4_0.left)
	arg_4_0.contributionList = arg_4_0:Clone2Full(arg_4_0.contributionTF:Find("layout"), 3)

	for iter_4_3, iter_4_4 in ipairs(arg_4_0.contributionList) do
		iter_4_4.gameObject:SetActive(false)
	end

	arg_4_0.msgs = {}
	arg_4_0.right = arg_4_0:findTF("right", arg_4_0.mainTF)
	arg_4_0.stageList = {}

	for iter_4_5 = 1, 4 do
		arg_4_0.stageList[iter_4_5] = arg_4_0:findTF(iter_4_5, arg_4_0.right)
	end

	arg_4_0.awardFlash = arg_4_0:findTF("ptaward/flash", arg_4_0.right)
	arg_4_0.awardBtn = arg_4_0:findTF("ptaward/button", arg_4_0.right)
	arg_4_0.ptScoreTxt = arg_4_0:findTF("ptaward/Text", arg_4_0.right)
	arg_4_0.top = arg_4_0:findTF("top", arg_4_0.mainTF)
	arg_4_0.ticketNum = arg_4_0:findTF("ticket/Text", arg_4_0.top)
	arg_4_0.helpBtn = arg_4_0:findTF("help", arg_4_0.top)

	onButton(arg_4_0, arg_4_0.top:Find("back_btn"), function()
		arg_4_0:emit(var_0_0.ON_BACK)
	end, SOUND_BACK)

	arg_4_0.backBtn = arg_4_0:findTF("back_button", arg_4_0.top)

	onButton(arg_4_0, arg_4_0.top:Find("option"), function()
		arg_4_0:quickExitFunc()
	end, SFX_PANEL)

	arg_4_0.bonusWindow = ActivityBossPtAwardSubPanel.New(arg_4_0)

	arg_4_0.bonusWindow:Load()
	arg_4_0.bonusWindow.buffer:Hide()

	arg_4_0.fleetEditPanel = ActivityBossBattleFleetSelectSubPanel.New(arg_4_0)

	arg_4_0.fleetEditPanel:Load()
	arg_4_0.fleetEditPanel.buffer:Hide()

	arg_4_0.commanderFormationPanel = ActivityBossBattleCMDForamtionSubPanel.New(arg_4_0)

	arg_4_0.commanderFormationPanel:Load()
	arg_4_0.commanderFormationPanel.buffer:Hide()

	arg_4_0.enterAnim = arg_4_0.mainTF:GetComponent("Animation")

	setActive(arg_4_0.top, false)
	setActive(arg_4_0.left, false)
end

function var_0_0.EnterAnim(arg_7_0)
	setActive(arg_7_0.top, true)
	setActive(arg_7_0.left, true)
	arg_7_0.enterAnim:Play("Enter_Animation")
end

function var_0_0.didEnter(arg_8_0)
	onButton(arg_8_0, arg_8_0.awardBtn, function()
		arg_8_0:ShowAwards()
	end, SFX_PANEL)
	onButton(arg_8_0, arg_8_0.helpBtn, function()
		pg.MsgboxMgr.GetInstance():ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.world_boss_help.tip
		})
	end, SFX_PANEL)

	for iter_8_0, iter_8_1 in ipairs(arg_8_0.contextData.DisplayItems or {}) do
		local var_8_0 = arg_8_0:findTF("milestone/item", arg_8_0.barList[iter_8_0])
		local var_8_1 = {
			type = arg_8_0.contextData.DisplayItems[5 - iter_8_0][1],
			id = arg_8_0.contextData.DisplayItems[5 - iter_8_0][2],
			count = arg_8_0.contextData.DisplayItems[5 - iter_8_0][3]
		}

		updateDrop(var_8_0, var_8_1)
		setActive(var_8_0:Find("icon_bg/count"), false)
		onButton(arg_8_0, var_8_0, function()
			arg_8_0:emit(var_0_0.ON_DROP, var_8_1)
		end, SFX_PANEL)
	end

	for iter_8_2 = 1, #arg_8_0.stageList - 1 do
		onButton(arg_8_0, arg_8_0.stageList[iter_8_2], function()
			arg_8_0.contextData.manulOpen = true

			arg_8_0:ShowNormalFleet(iter_8_2)
		end, SFX_PANEL)
	end

	onButton(arg_8_0, arg_8_0.stageList[#arg_8_0.stageList], function()
		arg_8_0:ShowEXFleet()
	end, SFX_PANEL)

	if arg_8_0.contextData.editFleet then
		local var_8_2 = arg_8_0.contextData.editFleet

		if var_8_2 <= #arg_8_0.contextData.normalStageIDs then
			arg_8_0:ShowNormalFleet(var_8_2)
		else
			arg_8_0:ShowEXFleet()
		end
	end

	arg_8_0:EnterAnim()
end

function var_0_0.UpdateView(arg_14_0)
	arg_14_0:UpdatePage()
	arg_14_0:CheckStory()
end

function var_0_0.CheckStory(arg_15_0)
	local var_15_0 = pg.NewStoryMgr.GetInstance()
	local var_15_1 = arg_15_0.contextData.activity:getConfig("config_client").story

	table.eachAsync(var_15_1, function(arg_16_0, arg_16_1, arg_16_2)
		if arg_15_0.contextData.bossHP < arg_16_1[1] + ((arg_16_0 == 1 or arg_16_1[1] == 0) and 1 or 0) then
			var_15_0:Play(arg_16_1[2], arg_16_2)
		else
			arg_16_2()
		end
	end)
end

function var_0_0.UpdatePage(arg_17_0)
	local var_17_0 = arg_17_0.contextData.bossHP

	setText(arg_17_0.digitbig, math.floor(var_17_0 / 100))
	setText(arg_17_0.digitsmall, string.format("%02d", var_17_0 % 100))

	local var_17_1 = pg.TimeMgr.GetInstance()

	for iter_17_0 = 1, 4 do
		local var_17_2 = arg_17_0.barList[iter_17_0]

		setSlider(arg_17_0:findTF("Slider", var_17_2), 0, 2500, math.min(math.max(var_17_0 - (iter_17_0 - 1) * 2500, 0), 2500))

		local var_17_3 = arg_17_0.contextData.mileStones[5 - iter_17_0]

		setActive(arg_17_0:findTF("milestone/item", var_17_2), not var_17_3)
		setActive(arg_17_0:findTF("milestone/time", var_17_2), var_17_3)

		if var_17_3 then
			local var_17_4 = var_17_1:CTimeDescC(arg_17_0.contextData.mileStones[5 - iter_17_0], "%m/%d/%H:%M")

			setText(arg_17_0:findTF("milestone/time/Text", var_17_2), var_17_4)
		end
	end

	for iter_17_1 = 1, #arg_17_0.stageList - 1 do
		local var_17_5 = arg_17_0.contextData.normalStageIDs[iter_17_1]
		local var_17_6 = arg_17_0.stageList[iter_17_1]

		for iter_17_2, iter_17_3 in ipairs(arg_17_0.contextData.ticketInitPools) do
			for iter_17_4, iter_17_5 in ipairs(iter_17_3[1]) do
				if iter_17_5 == var_17_5 then
					local var_17_7 = iter_17_3[2]
					local var_17_8 = arg_17_0.contextData.stageTickets[var_17_5] or 0

					setActive(var_17_6:Find("Text"), var_17_8 > 0)
					setText(var_17_6:Find("Text"), string.format("%d/%d", var_17_8, var_17_7))
				end
			end
		end
	end

	setText(arg_17_0.ptScoreTxt, arg_17_0.contextData.ptData.count)
	setActive(arg_17_0.awardFlash, arg_17_0.contextData.ptData:CanGetAward())

	if arg_17_0.bonusWindow:GetLoaded() and arg_17_0.bonusWindow:IsShowing() then
		arg_17_0.bonusWindow.buffer:UpdateView(arg_17_0.contextData.ptData)
	end

	local var_17_9 = arg_17_0:GetEXTicket()

	setText(arg_17_0.ticketNum, var_17_9)
end

function var_0_0.GetEXTicket(arg_18_0)
	return getProxy(PlayerProxy):getRawData():getResource(arg_18_0.contextData.TicketID)
end

function var_0_0.ShowNormalFleet(arg_19_0, arg_19_1)
	if not arg_19_0.contextData.actFleets[arg_19_1] then
		arg_19_0.contextData.actFleets[arg_19_1] = arg_19_0:CreateNewFleet(arg_19_1)
	end

	if not arg_19_0.contextData.actFleets[arg_19_1 + 10] then
		arg_19_0.contextData.actFleets[arg_19_1 + 10] = arg_19_0:CreateNewFleet(arg_19_1 + 10)
	end

	local var_19_0 = arg_19_0.contextData.actFleets[arg_19_1]

	if arg_19_0.contextData.manulOpen and #var_19_0.ships <= 0 then
		for iter_19_0 = #arg_19_0.contextData.normalStageIDs, 1, -1 do
			local var_19_1 = arg_19_0.contextData.actFleets[iter_19_0]

			if iter_19_0 ~= arg_19_1 and var_19_1 and var_19_1:isLegalToFight() then
				var_19_0:updateShips(var_19_1.ships)

				break
			end
		end
	end

	arg_19_0.contextData.manulOpen = nil

	arg_19_0.fleetEditPanel.buffer:SetSettings(1, 1, true, false)
	arg_19_0.fleetEditPanel.buffer:SetFleets({
		arg_19_0.contextData.actFleets[arg_19_1],
		arg_19_0.contextData.actFleets[arg_19_1 + 10]
	})

	arg_19_0.contextData.editFleet = arg_19_1

	arg_19_0.fleetEditPanel.buffer:UpdateView()
	arg_19_0.fleetEditPanel.buffer:Show()
end

function var_0_0.ShowEXFleet(arg_20_0)
	local var_20_0 = #arg_20_0.contextData.normalStageIDs + 1

	if not arg_20_0.contextData.actFleets[var_20_0] then
		arg_20_0.contextData.actFleets[var_20_0] = arg_20_0:CreateNewFleet(var_20_0)
	end

	if not arg_20_0.contextData.actFleets[var_20_0 + 10] then
		arg_20_0.contextData.actFleets[var_20_0 + 10] = arg_20_0:CreateNewFleet(var_20_0 + 10)
	end

	arg_20_0.fleetEditPanel.buffer:SetSettings(1, 1, true, true)
	arg_20_0.fleetEditPanel.buffer:SetFleets({
		arg_20_0.contextData.actFleets[var_20_0],
		arg_20_0.contextData.actFleets[var_20_0 + 10]
	})

	arg_20_0.contextData.editFleet = var_20_0

	arg_20_0.fleetEditPanel.buffer:UpdateView()
	arg_20_0.fleetEditPanel.buffer:Show()
end

function var_0_0.commitEdit(arg_21_0)
	arg_21_0:emit(ActivityBossBattleMediator3.ON_COMMIT_FLEET)
end

function var_0_0.commitCombat(arg_22_0)
	if arg_22_0.contextData.editFleet > #arg_22_0.contextData.normalStageIDs then
		arg_22_0:emit(ActivityBossBattleMediator3.ON_EX_PRECOMBAT, arg_22_0.contextData.editFleet, false)
	else
		arg_22_0:emit(ActivityBossBattleMediator3.ON_PRECOMBAT, arg_22_0.contextData.editFleet)
	end
end

function var_0_0.commitTrybat(arg_23_0)
	arg_23_0:emit(ActivityBossBattleMediator3.ON_EX_PRECOMBAT, arg_23_0.contextData.editFleet, true)
end

function var_0_0.updateEditPanel(arg_24_0)
	arg_24_0.fleetEditPanel:UpdateView()
end

function var_0_0.hideFleetEdit(arg_25_0)
	arg_25_0.fleetEditPanel.buffer:Hide()
	arg_25_0.commanderFormationPanel.buffer:Close()

	arg_25_0.contextData.editFleet = nil
end

function var_0_0.openShipInfo(arg_26_0, arg_26_1, arg_26_2)
	local var_26_0 = arg_26_0.contextData.actFleets[arg_26_2]
	local var_26_1 = {}
	local var_26_2 = getProxy(BayProxy)

	for iter_26_0, iter_26_1 in ipairs(var_26_0 and var_26_0.ships or {}) do
		table.insert(var_26_1, var_26_2:getShipById(iter_26_1))
	end

	arg_26_0:emit(ActivityBossBattleMediator3.ON_FLEET_SHIPINFO, {
		shipId = arg_26_1,
		shipVOs = var_26_1
	})
end

function var_0_0.openCommanderPanel(arg_27_0, arg_27_1)
	arg_27_0.commanderFormationPanel.buffer:Open()
	arg_27_0.commanderFormationPanel.buffer:Update(arg_27_1)
end

function var_0_0.SelectCMD(arg_28_0, arg_28_1, arg_28_2)
	arg_28_0:emit(ActivityBossBattleMediator3.ON_SELECT_COMMANDER, arg_28_1, arg_28_2)
end

function var_0_0.ShowAwards(arg_29_0)
	arg_29_0.bonusWindow.buffer:UpdateView(arg_29_0.contextData.ptData)
	arg_29_0.bonusWindow.buffer:Show()
end

function var_0_0.initMsg(arg_30_0, arg_30_1)
	for iter_30_0, iter_30_1 in ipairs(arg_30_1) do
		arg_30_0:addMsg(iter_30_1)
	end
end

function var_0_0.addMsg(arg_31_0, arg_31_1)
	table.insert(arg_31_0.msgs, arg_31_1)

	if #arg_31_0.msgs > 3 then
		table.remove(arg_31_0.msgs, 1)
	end

	for iter_31_0 = 1, #arg_31_0.msgs do
		local var_31_0 = arg_31_0.contributionList[iter_31_0]
		local var_31_1 = arg_31_0.msgs[iter_31_0]

		setActive(var_31_0, true)
		setText(var_31_0, i18n("world_boss_tip", var_31_1.name, var_31_1.score))
	end

	for iter_31_1 = #arg_31_0.msgs + 1, 3 do
		setActive(arg_31_0.contributionList[iter_31_1], false)
	end
end

function var_0_0.CreateNewFleet(arg_32_0, arg_32_1)
	return Fleet.New({
		id = arg_32_1,
		ship_list = {},
		commanders = {}
	})
end

function var_0_0.UpdateRank(arg_33_0, arg_33_1)
	arg_33_1 = arg_33_1 or {}

	for iter_33_0 = 1, #arg_33_0.rankList do
		local var_33_0 = arg_33_0.rankList[iter_33_0]

		setActive(var_33_0, iter_33_0 <= #arg_33_1)

		if iter_33_0 <= #arg_33_1 then
			local var_33_1 = var_33_0:Find("num/Text")
			local var_33_2 = var_33_0:Find("name/Text")

			setText(var_33_1, "NO." .. tostring(arg_33_1[iter_33_0].rank))
			setText(var_33_2, tostring(arg_33_1[iter_33_0].name))
		end
	end
end

function var_0_0.Clone2Full(arg_34_0, arg_34_1, arg_34_2)
	local var_34_0 = {}
	local var_34_1 = arg_34_1:GetChild(0)
	local var_34_2 = arg_34_1.childCount

	for iter_34_0 = 0, var_34_2 - 1 do
		table.insert(var_34_0, arg_34_1:GetChild(iter_34_0))
	end

	for iter_34_1 = var_34_2, arg_34_2 - 1 do
		local var_34_3 = cloneTplTo(var_34_1, arg_34_1)

		table.insert(var_34_0, tf(var_34_3))
	end

	return var_34_0
end

function var_0_0.willExit(arg_35_0)
	arg_35_0.fleetEditPanel:Destroy()
	arg_35_0.commanderFormationPanel:Destroy()
	arg_35_0.bonusWindow:Destroy()
end

return var_0_0
