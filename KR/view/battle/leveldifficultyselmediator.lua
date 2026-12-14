local var_0_0 = class("LevelDifficultySelMediator", import("..base.ContextMediator"))

var_0_0.GO_LEVEL_SENCE = "LevelDifficultySelMediator:GO_LEVEL_SENCE"

function var_0_0.register(arg_1_0)
	assert(arg_1_0.contextData.activityId, "activityId can not be nil")

	local var_1_0 = getProxy(ChapterProxy)

	arg_1_0.viewComponent:setMaps(var_1_0:getMaps())

	local var_1_1 = getProxy(PlayerProxy):getData()

	arg_1_0.viewComponent:setPlayerVO(var_1_1)

	arg_1_0.activityProxy = getProxy(ActivityProxy)

	arg_1_0:bind(var_0_0.GO_LEVEL_SENCE, function(arg_2_0, arg_2_1)
		local var_2_0 = arg_1_0.activityProxy:getActivityById(arg_1_0.contextData.activityId)

		if not var_2_0 or var_2_0:isEnd() then
			pg.TipsMgr:GetInstance():ShowTips(i18n("common_activity_end"))

			return
		end

		arg_1_0:sendNotification(GAME.ACTIVITY_OPERATION, {
			cmd = 1,
			arg2 = 0,
			activity_id = var_2_0.id,
			arg1 = arg_2_1
		})
	end)
end

function var_0_0.removeContext(arg_3_0)
	local var_3_0 = getProxy(ContextProxy)
	local var_3_1 = var_3_0:getContextByMediator(ActivityMediator) or var_3_0:getContextByMediator(MainUIMediator)

	if var_3_1 then
		local var_3_2 = var_3_0:getContextByMediator(LevelDifficultySelMediator)

		var_3_1:removeChild(var_3_2)
	end
end

function var_0_0.listNotificationInterests(arg_4_0)
	return {
		ActivityProxy.ACTIVITY_OPERATION_DONE
	}
end

function var_0_0.handleNotification(arg_5_0, arg_5_1)
	local var_5_0 = arg_5_1:getName()
	local var_5_1 = arg_5_1:getBody()

	if var_5_0 == ActivityProxy.ACTIVITY_OPERATION_DONE then
		local var_5_2 = getProxy(ChapterProxy)
		local var_5_3 = arg_5_0.activityProxy:getActivityById(var_5_1)
		local var_5_4 = var_5_2:getUnlockActMapBytype(var_5_3.data1, var_5_3.id)

		assert(var_5_4, "map should exist")

		if getProxy(ContextProxy):getContextByMediator(LevelMediator2) then
			arg_5_0.viewComponent:emit(BaseUI.ON_CLOSE)
		else
			arg_5_0:sendNotification(GAME.GO_SCENE, SCENE.LEVEL, {
				mapIdx = var_5_4.id
			})
			arg_5_0:removeContext()
		end
	end
end

return var_0_0
