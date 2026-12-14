local var_0_0 = class("InvitePageKR", import(".TemplatePage.LoginTemplatePage"))

function var_0_0.OnInit(arg_1_0)
	arg_1_0.AD = arg_1_0._tf:Find("AD")
	arg_1_0.btnGroup = arg_1_0.AD:Find("btn_list")
	arg_1_0.btnClick = arg_1_0.btnGroup:Find("click")
	arg_1_0.btnGet = arg_1_0.btnGroup:Find("get")
	arg_1_0.btnGot = arg_1_0.btnGroup:Find("got")
	arg_1_0.redpoint = arg_1_0.btnGroup:Find("red")
	arg_1_0.item = arg_1_0.bg:Find("item")
	arg_1_0.showList = arg_1_0.AD:Find("show_list")
	arg_1_0.progress = arg_1_0.showList:Find("progress")
	arg_1_0.tabCount = arg_1_0.progress:GetChildCount()
	arg_1_0.tabsList = UIItemList.New(arg_1_0.progress, arg_1_0.progress:GetChild(0))
end

function var_0_0.OnFirstFlush(arg_2_0)
	arg_2_0.tabsList:make(function(arg_3_0, arg_3_1, arg_3_2)
		if arg_3_0 == UIItemList.EventUpdate then
			local var_3_0 = arg_3_2:Find("mask")

			setActive(var_3_0, arg_3_1 < arg_2_0.nday)
		end
	end)
	onButton(arg_2_0, arg_2_0.btnClick, function()
		if arg_2_0.activity:readyToAchieve() == false then
			return
		end

		arg_2_0:emit(ActivityMediator.EVENT_OPERATION, {
			cmd = 1,
			activity_id = arg_2_0.activity.id
		})
	end, SFX_CONFIRM)
	onButton(arg_2_0, arg_2_0.btnGet, function()
		if arg_2_0.activity:readyToAchieve() == false then
			return
		end

		arg_2_0:emit(ActivityMediator.EVENT_OPERATION, {
			cmd = 1,
			activity_id = arg_2_0.activity.id
		})
	end, SFX_CONFIRM)
end

function var_0_0.OnUpdateFlush(arg_6_0)
	arg_6_0.nday = arg_6_0.activity.data1

	arg_6_0.itemList:align(arg_6_0.tabCount)

	local var_6_0 = arg_6_0.activity:readyToAchieve()

	setActive(arg_6_0.redpoint, var_6_0)

	local var_6_1 = arg_6_0.nday >= arg_6_0.tabCount

	setActive(arg_6_0.btnGet, var_6_1)
	setGray(arg_6_0.btnClick, not var_6_0)
	setActive(arg_6_0.btnClick, not var_6_1)
	setActive(arg_6_0.btnGot, not var_6_0 and arg_6_0.mday > arg_6_0.tabCount)
end

function var_0_0.OnDestroy(arg_7_0)
	return
end

return var_0_0
