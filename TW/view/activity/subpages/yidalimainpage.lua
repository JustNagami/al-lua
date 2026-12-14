local var_0_0 = class("YidaliMainPage", import(".TemplatePage.PreviewTemplatePage"))

function var_0_0.OnInit(arg_1_0)
	var_0_0.super.OnInit(arg_1_0)
	arg_1_0:initUI()
end

function var_0_0.OnFirstFlush(arg_2_0)
	var_0_0.super.OnFirstFlush(arg_2_0)

	arg_2_0.fight = arg_2_0.btnList:Find("fight")

	onButton(arg_2_0, arg_2_0.fight, function()
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))
	end, SFX_PANEL)

	arg_2_0.shop = arg_2_0:findTF("shop", arg_2_0.btnList)

	onButton(arg_2_0, arg_2_0.shop, function()
		arg_2_0:emit(ActivityMediator.GO_SHOPS_LAYER, {
			actId = 40898,
			warp = NewShopsScene.TYPE_ACTIVITY
		})
	end, SFX_PANEL)

	arg_2_0.build = arg_2_0.btnList:Find("build")

	onButton(arg_2_0, arg_2_0.build, function()
		local var_5_0
		local var_5_1

		if arg_2_0.activity:getConfig("config_client") ~= "" then
			var_5_0 = arg_2_0.activity:getConfig("config_client").linkActID

			if var_5_0 then
				var_5_1 = getProxy(ActivityProxy):getActivityById(var_5_0)
			end
		end

		if not var_5_0 then
			arg_2_0:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.GETBOAT, {
				projectName = BuildShipScene.PROJECTS.ACTIVITY
			})
		elseif var_5_1 and not var_5_1:isEnd() then
			arg_2_0:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.GETBOAT, {
				projectName = BuildShipScene.PROJECTS.ACTIVITY
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))
		end
	end, SFX_PANEL)
	arg_2_0:initData()
	arg_2_0:submitFinishedTask()
end

function var_0_0.OnUpdateFlush(arg_6_0)
	arg_6_0:updateAwardBtn()
end

function var_0_0.initData(arg_7_0)
	arg_7_0.finalTaskID = arg_7_0.activity:getConfig("config_client")[1]
	arg_7_0.YDLtaskIDList = arg_7_0.activity:getConfig("config_data")
	arg_7_0.taskIDList = Clone(pg.task_data_template[arg_7_0.finalTaskID].target_id)
	arg_7_0.taskProxy = getProxy(TaskProxy)
end

function var_0_0.initUI(arg_8_0)
	arg_8_0.awardTF = arg_8_0.bg:Find("Item")
	arg_8_0.activeTF = arg_8_0.awardTF:Find("Active")
	arg_8_0.finishedTF = arg_8_0.awardTF:Find("Finished")
	arg_8_0.achievedTF = arg_8_0.awardTF:Find("Achieved")

	setActive(arg_8_0.activeTF, false)
	setActive(arg_8_0.finishedTF, false)
	setActive(arg_8_0.achievedTF, false)

	arg_8_0.achievementBtn = arg_8_0.bg:Find("AchieveMentBtn")
	arg_8_0.subViewContainer = arg_8_0._tf:Find("SubViewContainer")
end

function var_0_0.updateAwardBtn(arg_9_0)
	local var_9_0 = arg_9_0:getFinalTaskStatus()

	print("final taskid:" .. arg_9_0.finalTaskID)
	print("task status:" .. var_9_0)

	if var_9_0 == 0 then
		setActive(arg_9_0.activeTF, true)
		setActive(arg_9_0.finishedTF, false)
		setActive(arg_9_0.achievedTF, false)
	elseif var_9_0 == 1 then
		setActive(arg_9_0.activeTF, false)
		setActive(arg_9_0.finishedTF, true)
		setActive(arg_9_0.achievedTF, false)
		onButton(arg_9_0, arg_9_0.awardTF, function()
			local var_10_0 = arg_9_0.taskProxy:getTaskVO(arg_9_0.finalTaskID)

			arg_9_0:emit(ActivityMediator.ON_TASK_SUBMIT, var_10_0)
		end, SFX_PANEL)
	elseif var_9_0 == 2 then
		setActive(arg_9_0.activeTF, false)
		setActive(arg_9_0.finishedTF, false)
		setActive(arg_9_0.achievedTF, true)
		onButton(arg_9_0, arg_9_0.awardTF, function()
			return
		end, SFX_PANEL)
	end
end

function var_0_0.submitFinishedTask(arg_12_0)
	return
end

function var_0_0.getFinalTaskStatus(arg_13_0)
	return arg_13_0.taskProxy:getTaskVO(arg_13_0.finalTaskID):getTaskStatus()
end

return var_0_0
