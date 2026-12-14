local var_0_0 = class("ActivityBossBattleScene", import("..base.BaseUI"))
local var_0_1 = pg.expedition_data_template

function var_0_0.getUIName(arg_1_0)
	return "ActivityBossBattleUI"
end

function var_0_0.setTaskAct(arg_2_0, arg_2_1)
	arg_2_0.taskAct = arg_2_1
end

function var_0_0.setFleet(arg_3_0, arg_3_1)
	arg_3_0.fleet = arg_3_1
end

function var_0_0.setPlayer(arg_4_0, arg_4_1)
	arg_4_0.player = arg_4_1

	arg_4_0._resPanel:setResources(arg_4_1)

	arg_4_0.pt = arg_4_0.player:getResource(113)
end

function var_0_0.setActivity(arg_5_0, arg_5_1)
	arg_5_0.activity = arg_5_1

	local var_5_0 = arg_5_0.activity.data1KeyValueList[1] or {}
	local var_5_1 = arg_5_1:getConfig("config_data")[4]

	arg_5_0.stages = _.map(var_5_1, function(arg_6_0)
		local var_6_0 = var_0_1[arg_6_0[1]]
		local var_6_1 = var_5_0[var_6_0.id] or 0

		return {
			config = var_6_0,
			count = arg_6_0[2],
			useageCount = var_6_1
		}
	end)
	arg_5_0.fStage = table.remove(arg_5_0.stages, 1)
	arg_5_0.inTime = pg.TimeMgr.GetInstance():inTime(arg_5_1:getConfig("config_data")[6])
	arg_5_0.bossId = arg_5_0.activity.data1
	arg_5_0.damage = arg_5_0.activity.data2
	arg_5_0.maxHp = arg_5_0.activity.data4

	if Application.isEditor then
		print("damage:", arg_5_0.damage, " MAXHp:", arg_5_0.maxHp)
	end

	arg_5_0:initStages()
end

function var_0_0.init(arg_7_0)
	arg_7_0.backBtn = arg_7_0:findTF("top/back")
	arg_7_0.mainTF = arg_7_0:findTF("main")
	arg_7_0.forewordTF = arg_7_0:findTF("foreword")
	arg_7_0.fStageList = UIItemList.New(arg_7_0:findTF("foreword/content"), arg_7_0:findTF("foreword/content/stage"))
	arg_7_0.stageList = UIItemList.New(arg_7_0:findTF("main/content"), arg_7_0:findTF("main/content/stage"))
	arg_7_0.forwordBattleBtn = arg_7_0:findTF("foreword/desc/battle_btn")
	arg_7_0.helpBtn = arg_7_0:findTF("top/help")
	arg_7_0.rankBtn = arg_7_0:findTF("top/rank")
	arg_7_0.playerRes = arg_7_0:findTF("top/playerRes")
	arg_7_0._resPanel = PlayerResource.New()

	tf(arg_7_0._resPanel._go):SetParent(tf(arg_7_0.playerRes), false)

	arg_7_0.bossPanel = arg_7_0:findTF("main/act_boss_battle")
	arg_7_0.awardBtn = arg_7_0.bossPanel:Find("award_btn")
	arg_7_0.ptTxt = arg_7_0.bossPanel:Find("Text"):GetComponent(typeof(Text))
	arg_7_0.slider = arg_7_0.bossPanel:Find("slider"):GetComponent(typeof(Slider))
	arg_7_0.sliderTxt = arg_7_0.bossPanel:Find("slider/Text"):GetComponent(typeof(Text))
	arg_7_0.desc1 = arg_7_0.bossPanel:Find("desc1")
	arg_7_0.desc2 = arg_7_0.bossPanel:Find("desc2")
	arg_7_0.label1 = arg_7_0.bossPanel:Find("slider/label1")
	arg_7_0.label2 = arg_7_0.bossPanel:Find("slider/label3")
	arg_7_0.bonusWindow = arg_7_0:findTF("bonusWindow")

	setActive(arg_7_0.bonusWindow, false)
end

function var_0_0.didEnter(arg_8_0)
	onButton(arg_8_0, arg_8_0.awardBtn, function()
		arg_8_0:showAwards()
	end)
	onButton(arg_8_0, arg_8_0.backBtn, function()
		arg_8_0:emit(var_0_0.ON_BACK)
	end, SOUND_BACK)
	onButton(arg_8_0, arg_8_0.forwordBattleBtn, function()
		if not arg_8_0.inTime then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))
		else
			arg_8_0:emit(ActivityBossBattleMediator.ON_STAGE, arg_8_0.fStage.config.id, true)
		end
	end, SFX_PANEL)
	onButton(arg_8_0, arg_8_0.helpBtn, function()
		pg.MsgboxMgr.GetInstance():ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_activity_bossbattle.tip
		})
	end, SFX_PANEL)
	onButton(arg_8_0, arg_8_0.rankBtn, function()
		arg_8_0:emit(ActivityBossBattleMediator.ON_RANK)
	end, SFX_PANEL)
end

function var_0_0.initStages(arg_14_0)
	local var_14_0 = table.contains(arg_14_0.activity.data1_list, arg_14_0.fStage.config.id)

	setActive(arg_14_0.mainTF, var_14_0)
	setActive(arg_14_0.forewordTF, not var_14_0)

	if var_14_0 then
		arg_14_0:updateMain()
	else
		arg_14_0:updateForwrod()
	end
end

function var_0_0.updateMain(arg_15_0)
	local var_15_0 = pg.extraenemy_template[arg_15_0.bossId]
	local var_15_1 = arg_15_0.damage >= arg_15_0.maxHp

	arg_15_0.stageList:make(function(arg_16_0, arg_16_1, arg_16_2)
		if arg_16_0 == UIItemList.EventUpdate then
			local var_16_0 = arg_15_0.stages[arg_16_1 + 1]

			onButton(arg_15_0, arg_16_2, function()
				if not var_15_1 and var_16_0.useageCount == var_16_0.count then
					pg.TipsMgr.GetInstance():ShowTips(i18n("common_count_noenough"))

					return
				end

				if not arg_15_0.inTime then
					pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))
				else
					arg_15_0:emit(ActivityBossBattleMediator.ON_STAGE, var_16_0.config.id)
				end
			end, SFX_PANEL)

			if arg_16_2:Find("bonusTip") then
				setActive(arg_16_2:Find("bonusTip"), var_16_0.useageCount < (arg_16_1 < 2 and 20 or 40))
			end
		end
	end)
	arg_15_0.stageList:align(#arg_15_0.stages)

	arg_15_0.ptTxt.text = arg_15_0.pt

	if var_15_1 then
		arg_15_0.slider.value = 1
		arg_15_0.sliderTxt.text = "100.00"
	else
		local var_15_2 = arg_15_0.damage / arg_15_0.maxHp

		arg_15_0.slider.value = var_15_2
		arg_15_0.sliderTxt.text = string.format("%0.2f", var_15_2 * 100)
	end

	setActive(arg_15_0.desc1, not var_15_1)
	setActive(arg_15_0.desc2, var_15_1)
	setActive(arg_15_0.label1, not var_15_1)
	setActive(arg_15_0.label2, var_15_1)
end

function var_0_0.updateForwrod(arg_18_0)
	local var_18_0 = arg_18_0.fleet:GetCostSum()
end

function var_0_0.showAwards(arg_19_0)
	setActive(arg_19_0.bonusWindow, true)

	if not arg_19_0.awardList then
		arg_19_0.awardList = UIItemList.New(arg_19_0.bonusWindow:Find("window/scrollview/list"), arg_19_0.bonusWindow:Find("window/scrollview/list/item"))

		onButton(arg_19_0, arg_19_0.bonusWindow, function()
			arg_19_0:closeAwards()
		end, SFX_PANEL)
		onButton(arg_19_0, arg_19_0.bonusWindow:Find("window/top/btnBack"), function()
			arg_19_0:closeAwards()
		end, SFX_PANEL)
	end

	local var_19_0 = arg_19_0.taskAct:getConfig("config_data")

	arg_19_0.awardList:make(function(arg_22_0, arg_22_1, arg_22_2)
		if arg_22_0 == UIItemList.EventUpdate then
			local var_22_0 = var_19_0[arg_22_1 + 1]
			local var_22_1 = Task.New({
				id = var_22_0
			})

			setText(arg_22_2:Find("title/Text"), "PHASE" .. arg_22_1 + 1)
			setText(arg_22_2:Find("target/Text"), var_22_1:getConfig("target_num"))

			local var_22_2 = var_22_1:getConfig("award_display")[1]
			local var_22_3 = {
				type = var_22_2[1],
				id = var_22_2[2],
				count = var_22_2[3]
			}

			updateDrop(arg_22_2:Find("award"), var_22_3)

			local var_22_4 = getProxy(TaskProxy):getFinishTaskById(var_22_1.id)

			setActive(arg_22_2:Find("award/mask"), var_22_4)
			setActive(arg_22_2:Find("award/mask_can"), var_22_4 and var_22_4:isFinish() and not var_22_4:isReceive())
			onButton(arg_19_0, arg_22_2, function()
				pg.MsgboxMgr.GetInstance():ShowMsgBox({
					yesText = "text_confirm",
					hideNo = true,
					content = "",
					type = MSGBOX_TYPE_SINGLE_ITEM,
					drop = var_22_3
				})
			end, SFX_PANEL)
		end
	end)
	arg_19_0:updateTaskBtn()
	arg_19_0.awardList:align(#var_19_0)
end

function var_0_0.closeAwards(arg_24_0)
	setActive(arg_24_0.bonusWindow, false)
end

function var_0_0.updateTaskBtn(arg_25_0)
	local var_25_0 = arg_25_0.taskAct:getConfig("config_data")
	local var_25_1 = _.any(var_25_0, function(arg_26_0)
		local var_26_0 = getProxy(TaskProxy):getTaskById(arg_26_0)

		return var_26_0 and var_26_0:isFinish() and not var_26_0:isReceive()
	end)
	local var_25_2 = _.all(var_25_0, function(arg_27_0)
		return getProxy(TaskProxy):getFinishTaskById(arg_27_0) ~= nil
	end)
	local var_25_3 = arg_25_0.bonusWindow:Find("window/get")
	local var_25_4 = arg_25_0.bonusWindow:Find("window/got")
	local var_25_5 = arg_25_0.bonusWindow:Find("window/disable")

	setActive(var_25_3, var_25_1)
	setActive(var_25_4, var_25_2)
	setActive(var_25_5, not var_25_1 and not var_25_2)

	if var_25_1 then
		local var_25_6 = _.detect(var_25_0, function(arg_28_0)
			local var_28_0 = getProxy(TaskProxy):getTaskById(arg_28_0)

			return var_28_0 and var_28_0:isFinish() and not var_28_0:isReceive()
		end)

		onButton(arg_25_0, var_25_3, function()
			arg_25_0:emit(ActivityBossBattleMediator.ON_GET, var_25_6)
		end, SFX_PANEL)
	end
end

function var_0_0.willExit(arg_30_0)
	return
end

return var_0_0
