local var_0_0 = class("MainBuySkinGiveGiftMainPage", import("view.activity.CorePage.CoreActivityPage"))

function var_0_0.OnInit(arg_1_0)
	arg_1_0.bg = arg_1_0._tf:Find("AD")
	arg_1_0.progressText = arg_1_0.bg:Find("tip/Text")
	arg_1_0.getBtn = arg_1_0.bg:Find("tip")
	arg_1_0.getTip = arg_1_0.bg:Find("tip/red")
	arg_1_0.got = arg_1_0.bg:Find("tip/got")
	arg_1_0.goBtn = arg_1_0.bg:Find("go")

	local var_1_0 = arg_1_0.bg:Find("content")
	local var_1_1 = var_1_0:Find("tpl")

	arg_1_0.skinList = UIItemList.New(var_1_0, var_1_1)
end

function var_0_0.OnFirstFlush(arg_2_0)
	onButton(arg_2_0, arg_2_0.getBtn, function()
		arg_2_0:GetAward()
	end, SFX_CONFIRM)
	onButton(arg_2_0, arg_2_0.goBtn, function()
		arg_2_0:emit(ActivityMediator.GO_CHANGE_SHOP)
	end, SFX_PANEL)
	arg_2_0.skinList:make(function(arg_5_0, arg_5_1, arg_5_2)
		if arg_5_0 == UIItemList.EventUpdate then
			local var_5_0 = arg_2_0.activity:GetSkinIds()[arg_5_1 + 1]

			setActive(arg_5_2:Find("got"), getProxy(ShipSkinProxy):hasNonLimitSkin(var_5_0))
		end
	end)
end

function var_0_0.OnUpdateFlush(arg_6_0)
	local var_6_0 = arg_6_0.activity
	local var_6_1 = var_6_0:GetOwnedSkinCount()
	local var_6_2 = var_6_0:GetTargetCount()
	local var_6_3 = var_6_0:CanGetAward()
	local var_6_4 = var_6_0:IsAwardGot()

	setText(arg_6_0.progressText, i18n("main_buy_skin_give_gift_tip", var_6_1, var_6_2))
	setActive(arg_6_0.getTip, var_6_3)
	setActive(arg_6_0.got, var_6_4)
	setActive(arg_6_0.goBtn, not var_6_4 and not var_6_3)
	arg_6_0.skinList:align(#var_6_0:GetSkinIds())
end

function var_0_0.GetAward(arg_7_0)
	local var_7_0 = getProxy(ActivityProxy):getActivityById(arg_7_0.activity.id)

	if var_7_0 and var_7_0:CanGetAward() then
		pg.m02:sendNotification(GAME.BUY_SKIN_GIVE_GIFT, {
			activity_id = var_7_0.id
		})
	end
end

return var_0_0
