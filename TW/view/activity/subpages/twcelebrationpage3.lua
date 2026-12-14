local var_0_0 = class("TWCelebrationPage3", import("...base.BaseActivityPage"))

function var_0_0.OnInit(arg_1_0)
	arg_1_0.bg = arg_1_0._tf:Find("AD")
	arg_1_0.getBtn = arg_1_0._tf:Find("AD/get")
	arg_1_0.gotBtn = arg_1_0._tf:Find("AD/got")
	arg_1_0.share = arg_1_0._tf:Find("AD/share")
	arg_1_0.mask = arg_1_0._tf:Find("AD/mask")
	arg_1_0.finished = arg_1_0._tf:Find("AD/finished")
	arg_1_0.unfinished = arg_1_0._tf:Find("AD/unfinished")
end

function var_0_0.OnFirstFlush(arg_2_0)
	return
end

function var_0_0.OnUpdateFlush(arg_3_0)
	local var_3_0 = arg_3_0.activity:getConfig("config_data")[1]
	local var_3_1 = getProxy(TaskProxy)
	local var_3_2 = var_3_1:getTaskById(var_3_0) or var_3_1:getFinishTaskById(var_3_0) or Task.New({
		id = var_3_0
	})
	local var_3_3 = var_3_2:isFinish()
	local var_3_4 = var_3_2:isReceive()

	setActive(arg_3_0.getBtn, var_3_2 and var_3_3 and not var_3_4)
	setActive(arg_3_0.gotBtn, false)
	setActive(arg_3_0.mask, var_3_2 and var_3_4)
	setActive(arg_3_0.shareBtn, var_3_2 and (not var_3_3 or var_3_4))
	setActive(arg_3_0.finished, var_3_2 and var_3_3)
	setActive(arg_3_0.unfinished, var_3_2 and not var_3_3)
	onButton(arg_3_0, arg_3_0.shareBtn, function()
		arg_3_0:share(var_3_3)
	end, SFX_PANEL)
	onButton(arg_3_0, arg_3_0.getBtn, function()
		if var_3_2 and var_3_3 and not var_3_4 then
			arg_3_0:emit(ActivityMediator.ON_TASK_SUBMIT, var_3_2)
		end
	end, SFX_PANEL)
end

function var_0_0.share(arg_6_0, arg_6_1)
	local var_6_0 = LoadAny("ui/TWCelebrationShare", "", typeof(GameObject))
	local var_6_1 = GameObject.Find("UICamera"):GetComponent(typeof(Camera)).transform:GetChild(0)

	SetParent(var_6_0, var_6_1, false)

	arg_6_0.shareGo = var_6_0

	local var_6_2 = arg_6_0:findTF("name", var_6_0)
	local var_6_3 = arg_6_0:findTF("info/defeated", var_6_0)
	local var_6_4 = arg_6_0:findTF("info/got", var_6_0)
	local var_6_5 = arg_6_0:findTF("desc", var_6_0)
	local var_6_6 = arg_6_0:findTF("ssr", var_6_0)
	local var_6_7 = arg_6_0:findTF("paint", var_6_0)
	local var_6_8 = getProxy(PlayerProxy):getData()

	setText(var_6_4, var_6_8.shipCount)
	setText(var_6_3, var_6_8.attackCount)

	local var_6_9 = getProxy(BayProxy):getShipById(var_6_8.character)

	setText(var_6_2, var_6_9:getName())
	setText(var_6_5, "ָ\x93]\xB9\xD9" .. var_6_8.name .. "\xBA\xCD\n\xC3ؕ\xF8Ş" .. var_6_9:getName() .. "\xD4ڴ\xF3\xBA\xA3\xD6Њ^\x91\xF0")
	setActive(var_6_6, var_6_9:getRarity() == 5)
	setPaintingPrefabAsync(var_6_7, var_6_9:getPainting(), "kanban", function()
		pg.ShareMgr.GetInstance():Share(pg.ShareMgr.TypeTWCelebrationShare)

		local var_7_0 = arg_6_0.activity:getConfig("config_data")[1]

		if not arg_6_1 then
			arg_6_0:emit(ActivityMediator.SHARE_TASK_DONE, var_7_0)
		end
	end)
end

function var_0_0.OnDestroy(arg_8_0)
	if arg_8_0.shareGo then
		PoolMgr.GetInstance():ReturnUI("TWCelebrationShare", arg_8_0.shareGo)
	end
end

return var_0_0
