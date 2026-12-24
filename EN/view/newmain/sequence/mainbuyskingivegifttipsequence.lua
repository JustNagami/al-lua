local var_0_0 = class("MainBuySkinGiveGiftTipSequence", import(".MainOverDueAttireSequence"))

function var_0_0.Execute(arg_1_0, arg_1_1)
	if var_0_0.TipFlag then
		arg_1_1()

		return
	end

	local var_1_0 = getProxy(ActivityProxy)
	local var_1_1 = {}

	for iter_1_0, iter_1_1 in ipairs(var_1_0:getActivitiesByType(ActivityConst.ACTIVITY_TYPE_BUY_SKIN_GIVE_GIFT)) do
		if not iter_1_1:isEnd() and not iter_1_1:IsAwardGot() and not MainBuySkinGiveGiftTipPage.IsStopRemind(iter_1_1.id) then
			table.insert(var_1_1, function(arg_2_0)
				arg_1_0:Display(MainBuySkinGiveGiftTipPage, iter_1_1, arg_2_0)
			end)
		end
	end

	if #var_1_1 > 0 then
		var_0_0.TipFlag = true
	end

	seriesAsync(var_1_1, arg_1_1)
end

return var_0_0
