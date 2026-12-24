local var_0_0 = class("MainBuySkinGiveGiftMainPage", import("view.activity.CorePage.CoreActivityPage"))

function var_0_0.getResource(arg_1_0)
	local var_1_0 = var_0_0.super.getResource(arg_1_0)

	table.insert(var_1_0, "ui/buyskingivegiftactivityui_atlas")

	return var_1_0
end

function var_0_0.OnInit(arg_2_0)
	arg_2_0.bg = arg_2_0._tf:Find("AD")
	arg_2_0.progressText = arg_2_0.bg:Find("tip/Text")
	arg_2_0.getBtn = arg_2_0.bg:Find("tip")
	arg_2_0.getTip = arg_2_0.bg:Find("tip/red")
	arg_2_0.got = arg_2_0.bg:Find("tip/got")
	arg_2_0.goBtn = arg_2_0.bg:Find("go")

	local var_2_0 = arg_2_0.bg:Find("content")
	local var_2_1 = var_2_0:Find("tpl")

	arg_2_0.skinList = UIItemList.New(var_2_0, var_2_1)
end

function var_0_0.OnFirstFlush(arg_3_0)
	onButton(arg_3_0, arg_3_0.getBtn, function()
		arg_3_0:GetAward()
	end, SFX_CONFIRM)
	onButton(arg_3_0, arg_3_0.goBtn, function()
		arg_3_0:emit(ActivityMediator.GO_CHANGE_SHOP)
	end, SFX_PANEL)
	arg_3_0.skinList:make(function(arg_6_0, arg_6_1, arg_6_2)
		if arg_6_0 == UIItemList.EventUpdate then
			local var_6_0 = arg_3_0.activity:GetSkinIds()[arg_6_1 + 1]

			setActive(arg_6_2:Find("got"), getProxy(ShipSkinProxy):hasNonLimitSkin(var_6_0))
		end
	end)
end

function var_0_0.OnUpdateFlush(arg_7_0)
	local var_7_0 = arg_7_0.activity
	local var_7_1 = var_7_0:GetOwnedSkinCount()
	local var_7_2 = var_7_0:GetTargetCount()
	local var_7_3 = var_7_0:CanGetAward()
	local var_7_4 = var_7_0:IsAwardGot()

	setText(arg_7_0.progressText, i18n("main_buy_skin_give_gift_tip", var_7_1, var_7_2))
	setActive(arg_7_0.getTip, var_7_3)
	setActive(arg_7_0.got, var_7_4)
	setActive(arg_7_0.goBtn, not var_7_4 and not var_7_3)
	arg_7_0.skinList:align(#var_7_0:GetSkinIds())
end

function var_0_0.GetAward(arg_8_0)
	local var_8_0 = getProxy(ActivityProxy):getActivityById(arg_8_0.activity.id)

	if var_8_0 and var_8_0:CanGetAward() then
		pg.m02:sendNotification(GAME.BUY_SKIN_GIVE_GIFT, {
			activity_id = var_8_0.id
		})
	end
end

return var_0_0
