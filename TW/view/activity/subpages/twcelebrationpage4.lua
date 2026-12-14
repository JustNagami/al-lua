local var_0_0 = class("TWCelebrationPage3", import("...base.BaseActivityPage"))

function var_0_0.OnInit(arg_1_0)
	arg_1_0.bg = arg_1_0:findTF("AD")
	arg_1_0.getBtn = arg_1_0:findTF("AD/get_btn")
	arg_1_0.gotBtn = arg_1_0:findTF("AD/got_btn")
	arg_1_0.battleBtn = arg_1_0:findTF("AD/battle_btn")
	arg_1_0.mask = arg_1_0:findTF("AD/mask")
	arg_1_0.finished = arg_1_0:findTF("AD/finished")
	arg_1_0.unfinished = arg_1_0:findTF("AD/unfinished")
	arg_1_0.progress = arg_1_0:findTF("AD/progress")
end

function var_0_0.OnFirstFlush(arg_2_0)
	LoadImageSpriteAsync(arg_2_0:GetBgImg(), arg_2_0.bg)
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
	setActive(arg_3_0.gotBtn, var_3_2 and var_3_4)
	setActive(arg_3_0.mask, var_3_2 and var_3_4)
	setActive(arg_3_0.battleBtn, var_3_2 and not var_3_3)
	setActive(arg_3_0.finished, var_3_2 and var_3_3)
	setActive(arg_3_0.unfinished, var_3_2 and not var_3_3)
	onButton(arg_3_0, arg_3_0.battleBtn, function()
		arg_3_0:emit(ActivityMediator.SPECIAL_BATTLE_OPERA)
	end, SFX_PANEL)
	onButton(arg_3_0, arg_3_0.getBtn, function()
		if var_3_2 and var_3_3 and not var_3_4 then
			arg_3_0:emit(ActivityMediator.ON_TASK_SUBMIT, var_3_2)
		end
	end, SFX_PANEL)

	local var_3_5 = pg.task_data_template[var_3_0].target_id
	local var_3_6 = var_3_5[1]
	local var_3_7 = var_3_5[2]
	local var_3_8 = 0
	local var_3_9 = getProxy(FleetProxy):getData()

	for iter_3_0, iter_3_1 in pairs(var_3_9) do
		if iter_3_1:getShipCount() == var_3_7 then
			var_3_8 = math.max(var_3_8, iter_3_1:avgLevel())
		end
	end

	arg_3_0.progress:GetComponent(typeof(Slider)).value = var_3_8 / var_3_6

	if not var_3_3 and var_3_6 <= var_3_8 then
		arg_3_0:emit(ActivityMediator.SHARE_TASK_DONE, var_3_0)
	end
end

return var_0_0
