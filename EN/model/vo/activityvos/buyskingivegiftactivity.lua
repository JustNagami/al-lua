local var_0_0 = class("BuySkinGiveGiftActivity", import("model.vo.Activity"))

function var_0_0.GetTargetCount(arg_1_0)
	return arg_1_0:getConfig("config_data")[1]
end

function var_0_0.GetOwnedSkinCount(arg_2_0)
	local var_2_0 = getProxy(ShipSkinProxy)
	local var_2_1 = 0

	for iter_2_0, iter_2_1 in ipairs(arg_2_0:GetSkinIds()) do
		if var_2_0:hasNonLimitSkin(iter_2_1) then
			var_2_1 = var_2_1 + 1
		end
	end

	return var_2_1
end

function var_0_0.GetAward(arg_3_0)
	return Drop.Create(arg_3_0:getConfig("config_data")[2])
end

function var_0_0.GetSkinIds(arg_4_0)
	return arg_4_0:getConfig("config_data")[3]
end

function var_0_0.IsAwardGot(arg_5_0)
	return arg_5_0.data1 == 1
end

function var_0_0.CanGetAward(arg_6_0)
	return not arg_6_0:isEnd() and not arg_6_0:IsAwardGot() and arg_6_0:GetOwnedSkinCount() >= arg_6_0:GetTargetCount()
end

function var_0_0.ShouldShowSkinTag(arg_7_0, arg_7_1)
	return not arg_7_0:isEnd() and not arg_7_0:IsAwardGot() and arg_7_0:GetOwnedSkinCount() < arg_7_0:GetTargetCount() and table.contains(arg_7_0:GetSkinIds(), arg_7_1)
end

function var_0_0.SetAwardGot(arg_8_0)
	arg_8_0.data1 = 1
end

function var_0_0.readyToAchieve(arg_9_0)
	return arg_9_0:CanGetAward()
end

return var_0_0
