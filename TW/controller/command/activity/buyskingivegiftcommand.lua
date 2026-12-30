local var_0_0 = class("BuySkinGiveGiftCommand", pm.SimpleCommand)

function var_0_0.execute(arg_1_0, arg_1_1)
	local var_1_0 = arg_1_1:getBody()
	local var_1_1 = var_1_0.activity_id
	local var_1_2 = getProxy(ActivityProxy)
	local var_1_3 = var_1_2:getActivityById(var_1_1)

	if not var_1_3 or var_1_3:isEnd() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

		return
	end

	if var_1_3:getConfig("type") ~= ActivityConst.ACTIVITY_TYPE_BUY_SKIN_GIVE_GIFT or not var_1_3:CanGetAward() then
		return
	end

	pg.ConnectionMgr.GetInstance():Send(11202, {
		cmd = 1,
		arg1 = 0,
		arg3 = 0,
		arg2 = 0,
		activity_id = var_1_1,
		arg_list = {},
		arg_list2 = {},
		kvargs1 = {}
	}, 11203, function(arg_2_0)
		if arg_2_0.result == 0 then
			local var_2_0 = PlayerConst.GetTranAwards(var_1_0, arg_2_0)
			local var_2_1 = var_1_2:getActivityById(var_1_1)

			if var_2_1 then
				var_2_1:SetAwardGot()
				var_1_2:updateActivity(var_2_1)
			end

			arg_1_0:sendNotification(GAME.BUY_SKIN_GIVE_GIFT_DONE, {
				activity_id = var_1_1,
				awards = var_2_0
			})
			arg_1_0:sendNotification(ActivityProxy.ACTIVITY_OPERATION_DONE, var_1_1)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("activity_op_error", arg_2_0.result))
		end
	end)
end

return var_0_0
