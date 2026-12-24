local var_0_0 = class("RoomTouchSystem", import("view.dorm3d.Core.BaseSystem"))
local var_0_1 = import("view.dorm3d.System.RoomTouch.RoomTouchTriggerRunner")

var_0_0.ENTER_TOUCH_MODE = "RoomTouchSystem.ENTER_TOUCH_MODE"
var_0_0.EXIT_TOUCH_MODE = "RoomTouchSystem.EXIT_TOUCH_MODE"
var_0_0.EXIT_HEARTBEAT_MODE = "RoomTouchSystem.EXIT_HEARTBEAT_MODE"
var_0_0.ON_TOUCH_CHARACTER_DOWN = "RoomTouchSystem.ON_TOUCH_CHARACTER_DOWN"
var_0_0.ON_TOUCH_CHARACTER_UP = "RoomTouchSystem.ON_TOUCH_CHARACTER_UP"
var_0_0.ON_TOUCH_SCENE_ITEM_DOWN = "RoomTouchSystem.ON_TOUCH_SCENE_ITEM_DOWN"
var_0_0.ON_TOUCH_SCENE_ITEM_UP = "RoomTouchSystem.ON_TOUCH_SCENE_ITEM_UP"
var_0_0.CANCEL_TOUCH_PRESS = "RoomTouchSystem.CANCEL_TOUCH_PRESS"
var_0_0.SET_ACTIVE_IK_TOUCH_DATA = "RoomTouchSystem.SET_ACTIVE_IK_TOUCH_DATA"
var_0_0.UPDATE_TOUCH_PANEL = "RoomTouchSystem.UPDATE_TOUCH_PANEL"
var_0_0.UPDATE_TOUCH_COUNT = "RoomTouchSystem.UPDATE_TOUCH_COUNT"
var_0_0.UPDATE_TOUCH_LEVEL = "RoomTouchSystem.UPDATE_TOUCH_LEVEL"
var_0_0.UPDATE_TOUCH_DISPLAY = "RoomTouchSystem.UPDATE_TOUCH_DISPLAY"
var_0_0.SUSPEND_TOUCH_PANEL = "RoomTouchSystem.SUSPEND_TOUCH_PANEL"
var_0_0.RESUME_TOUCH_PANEL = "RoomTouchSystem.RESUME_TOUCH_PANEL"
var_0_0.SET_TOUCH_EXIT_CALL = "RoomTouchSystem.SET_TOUCH_EXIT_CALL"
var_0_0.TRIGGER_CLICK = var_0_1.TRIGGER_CLICK
var_0_0.TRIGGER_LONG_PRESS = var_0_1.TRIGGER_LONG_PRESS
var_0_0.MODE_STATE = {
	EXITING = "exiting",
	ENTERING = "entering",
	IDLE = "idle",
	ACTIVE = "active"
}

function var_0_0.OnInit(arg_1_0)
	arg_1_0.modeState = var_0_0.MODE_STATE.IDLE
	arg_1_0.transitionSerial = 0
	arg_1_0.touchTriggerRunner = var_0_1.New(arg_1_0)
	arg_1_0.activeIkTouchData = nil
	arg_1_0.touchForceMove = nil
end

function var_0_0.RegisterEvents(arg_2_0)
	arg_2_0:Bind(var_0_0.ENTER_TOUCH_MODE, function(arg_3_0, arg_3_1)
		arg_2_0:EnterTouchMode(arg_3_1)
	end)
	arg_2_0:Bind(var_0_0.EXIT_TOUCH_MODE, function()
		arg_2_0:ExitTouchMode()
	end)
	arg_2_0:Bind(var_0_0.EXIT_HEARTBEAT_MODE, function()
		arg_2_0:ExitHeartbeatMode()
	end)
	arg_2_0:Bind(var_0_0.ON_TOUCH_CHARACTER_DOWN, function(arg_6_0, arg_6_1, arg_6_2)
		arg_2_0.touchTriggerRunner:OnTouchPressDown("body", arg_6_1, arg_6_2)
	end)
	arg_2_0:Bind(var_0_0.ON_TOUCH_CHARACTER_UP, function(arg_7_0, arg_7_1)
		arg_2_0.touchTriggerRunner:OnTouchPressUp("body", arg_7_1)
	end)
	arg_2_0:Bind(var_0_0.ON_TOUCH_SCENE_ITEM_DOWN, function(arg_8_0, arg_8_1, arg_8_2)
		arg_2_0.touchTriggerRunner:OnTouchPressDown("scene_item", arg_8_1, arg_8_2)
	end)
	arg_2_0:Bind(var_0_0.ON_TOUCH_SCENE_ITEM_UP, function(arg_9_0, arg_9_1)
		arg_2_0.touchTriggerRunner:OnTouchPressUp("scene_item", arg_9_1)
	end)
	arg_2_0:Bind(var_0_0.CANCEL_TOUCH_PRESS, function()
		arg_2_0.touchTriggerRunner:CancelAllTouchPress()
	end)
	arg_2_0:Bind(var_0_0.SET_ACTIVE_IK_TOUCH_DATA, function(arg_11_0, arg_11_1, arg_11_2)
		arg_2_0:SetActiveIKTouchData(arg_11_1, arg_11_2)
	end)
	arg_2_0:Bind(RoomIKSystem.ON_IK_STATUS_CHANGED, function(arg_12_0, arg_12_1, arg_12_2)
		if not arg_2_0:IsTouchModeActive() then
			return
		end

		arg_2_0:DoTouch(arg_12_1, arg_12_2)
	end)
	arg_2_0:Bind(RoomIKSystem.ON_IK_LAYER_ACTION, function(arg_13_0, arg_13_1, arg_13_2, arg_13_3, arg_13_4)
		arg_2_0:TouchModeAction(arg_13_1, arg_13_2, unpack(arg_13_3))(arg_13_4)
	end)
	arg_2_0:Bind(var_0_0.SUSPEND_TOUCH_PANEL, function(arg_14_0, arg_14_1)
		if arg_2_0.inTouchGame then
			arg_2_0:Emit(var_0_0.UPDATE_TOUCH_PANEL, false)
			existCall(arg_14_1)
		end
	end)
	arg_2_0:Bind(var_0_0.RESUME_TOUCH_PANEL, function()
		arg_2_0:Emit(var_0_0.UPDATE_TOUCH_PANEL, arg_2_0.inTouchGame)
	end)
	arg_2_0:Bind(var_0_0.SET_TOUCH_EXIT_CALL, function(arg_16_0, arg_16_1)
		arg_2_0.touchExitCall = arg_16_1
	end)
end

function var_0_0.OnDispose(arg_17_0)
	arg_17_0.transitionSerial = arg_17_0.transitionSerial + 1

	arg_17_0.touchTriggerRunner:CancelAllTouchPress()

	arg_17_0.modeState = var_0_0.MODE_STATE.IDLE
	arg_17_0.activeIkTouchData = nil
	arg_17_0.touchForceMove = nil

	if arg_17_0.downTimer then
		arg_17_0.downTimer:Stop()

		arg_17_0.downTimer = nil
	end

	if arg_17_0.sliderLT and LeanTween.isTweening(arg_17_0.sliderLT) then
		LeanTween.cancel(arg_17_0.sliderLT)

		arg_17_0.sliderLT = nil
	end
end

function var_0_0.SetActiveIKTouchData(arg_18_0, arg_18_1, arg_18_2)
	if arg_18_1 then
		arg_18_0.touchTriggerRunner:ValidateTouchConfigs(arg_18_1, arg_18_2)
	end

	arg_18_0.activeIkTouchData = arg_18_1
	arg_18_0.touchForceMove = arg_18_1 and {} or nil
end

function var_0_0.GetActiveIKTouchData(arg_19_0)
	return arg_19_0.activeIkTouchData
end

function var_0_0.IsTouchModeActive(arg_20_0)
	return arg_20_0.modeState == var_0_0.MODE_STATE.ACTIVE
end

function var_0_0.BeginTouchTransition(arg_21_0, arg_21_1)
	arg_21_0.transitionSerial = arg_21_0.transitionSerial + 1
	arg_21_0.modeState = arg_21_1

	return arg_21_0.transitionSerial
end

function var_0_0.IsTouchTransitionActive(arg_22_0, arg_22_1, arg_22_2)
	return arg_22_0.transitionSerial == arg_22_1 and arg_22_0.modeState == arg_22_2
end

function var_0_0.OnUpdate(arg_23_0)
	arg_23_0.touchTriggerRunner:Update()
end

function var_0_0.EnterTouchMode(arg_24_0, arg_24_1)
	local var_24_0 = arg_24_0:GetCurrentLadyEnv()

	if arg_24_0.modeState ~= var_0_0.MODE_STATE.IDLE then
		return
	end

	local var_24_1 = arg_24_0:GetApartment():GetConfigID()

	arg_24_1 = arg_24_1 or arg_24_0:GetRoom():getApartmentZoneConfig(arg_24_0:GetLadyBaseZone(var_24_1), "touch_id", var_24_1)
	arg_24_0.touchConfig = pg.dorm3d_touch_data[arg_24_1]

	assert(arg_24_0.touchConfig, "Missing dorm3d_touch_data config: " .. tostring(arg_24_1))

	local var_24_2 = arg_24_0:BeginTouchTransition(var_0_0.MODE_STATE.ENTERING)

	arg_24_0.inTouchGame = arg_24_0.touchConfig.heartbeat_enable > 0

	arg_24_0:Emit(var_0_0.UPDATE_TOUCH_PANEL, arg_24_0.inTouchGame)

	if arg_24_0.inTouchGame then
		arg_24_0.touchCount = 0
		arg_24_0.touchLevel = 1
		arg_24_0.lastCount = 0
		arg_24_0.topCount = 0

		arg_24_0:Emit(var_0_0.UPDATE_TOUCH_DISPLAY, arg_24_0.touchLevel, arg_24_0.touchCount)

		arg_24_0.downTimer = Timer.New(function()
			if not arg_24_0:IsTouchModeActive() then
				return
			end

			local var_25_0 = pg.dorm3d_set.reduce_interaction.key_value_int

			if arg_24_0.touchLevel > 1 then
				var_25_0 = pg.dorm3d_set.reduce_heartbeat.key_value_int
			end

			arg_24_0:UpdateTouchCount(var_25_0)
		end, 1, -1)

		arg_24_0.downTimer:Start()
	end

	local var_24_3 = {}

	table.insert(var_24_3, function(arg_26_0)
		if not arg_24_0:IsTouchTransitionActive(var_24_2, var_0_0.MODE_STATE.ENTERING) then
			return
		end

		arg_24_0:Emit(Dorm3dRoomTemplateScene.EXTRA_SET_BLACKBOARD_VALUE, var_24_0, "inTouching", true)
		arg_24_0:Emit(Dorm3dRoomTemplateScene.SHOW_BLOCK)
		arg_24_0:Emit(Dorm3dRoomScene.EXTRA_SET_UI, arg_26_0, "blank")
	end)
	table.insert(var_24_3, function(arg_27_0)
		if not arg_24_0:IsTouchTransitionActive(var_24_2, var_0_0.MODE_STATE.ENTERING) then
			return
		end

		local var_27_0 = arg_24_0.touchConfig.ik_status[1]

		arg_24_0:Emit(RoomIKSystem.ENTER_IK, var_27_0, arg_27_0)
	end)
	table.insert(var_24_3, function(arg_28_0)
		if not arg_24_0:IsTouchTransitionActive(var_24_2, var_0_0.MODE_STATE.ENTERING) then
			return
		end

		existCall(arg_28_0)
	end)
	seriesAsync(var_24_3, function()
		if not arg_24_0:IsTouchTransitionActive(var_24_2, var_0_0.MODE_STATE.ENTERING) then
			return
		end

		arg_24_0.modeState = var_0_0.MODE_STATE.ACTIVE

		Shader.SetGlobalFloat("_ScreenClipOff", 0)
		arg_24_0:Emit(Dorm3dRoomTemplateScene.HIDE_BLOCK)
	end)
end

function var_0_0.ExitTouchMode(arg_30_0)
	local var_30_0 = arg_30_0:GetCurrentLadyEnv()

	if arg_30_0.modeState ~= var_0_0.MODE_STATE.ACTIVE then
		return
	end

	local var_30_1 = arg_30_0:BeginTouchTransition(var_0_0.MODE_STATE.EXITING)
	local var_30_2 = {}

	arg_30_0.touchTriggerRunner:CancelAllTouchPress()
	table.insert(var_30_2, function(arg_31_0)
		if not arg_30_0:IsTouchTransitionActive(var_30_1, var_0_0.MODE_STATE.EXITING) then
			return
		end

		arg_30_0:Emit(AimIKSystem.ON_EXIT_TOUCH_MODE, arg_31_0)
	end)

	if arg_30_0.inTouchGame then
		table.insert(var_30_2, function(arg_32_0)
			if not arg_30_0:IsTouchTransitionActive(var_30_1, var_0_0.MODE_STATE.EXITING) then
				return
			end

			arg_30_0:Emit(Dorm3dRoomTemplateScene.SHOW_BLOCK)
			arg_30_0:Emit(var_0_0.UPDATE_TOUCH_PANEL, false, true, arg_32_0)
		end)
		table.insert(var_30_2, function(arg_33_0)
			if not arg_30_0:IsTouchTransitionActive(var_30_1, var_0_0.MODE_STATE.EXITING) then
				return
			end

			local var_33_0 = 0

			for iter_33_0, iter_33_1 in ipairs(arg_30_0.touchConfig.heartbeat_favor) do
				if iter_33_1[1] > arg_30_0.topCount then
					break
				else
					var_33_0 = iter_33_1[2]
				end
			end

			if var_33_0 > 0 then
				arg_30_0:Emit(Dorm3dRoomMediator.TRIGGER_FAVOR, arg_30_0:GetApartment().configId, var_33_0)
			end

			arg_30_0.touchCount = nil
			arg_30_0.touchLevel = nil
			arg_30_0.topCount = nil

			if arg_30_0.downTimer then
				arg_30_0.downTimer:Stop()

				arg_30_0.downTimer = nil
			end

			arg_30_0.inTouchGame = false

			Shader.SetGlobalFloat("_ScreenClipOff", 1)
			arg_33_0()
		end)
	else
		table.insert(var_30_2, function(arg_34_0)
			if not arg_30_0:IsTouchTransitionActive(var_30_1, var_0_0.MODE_STATE.EXITING) then
				return
			end

			arg_30_0:Emit(Dorm3dRoomTemplateScene.SHOW_BLOCK)

			local var_34_0 = arg_30_0.touchConfig.default_favor

			if var_34_0 > 0 then
				arg_30_0:Emit(Dorm3dRoomMediator.TRIGGER_FAVOR, arg_30_0:GetApartment().configId, var_34_0)
			end

			Shader.SetGlobalFloat("_ScreenClipOff", 1)
			arg_34_0()
		end)
	end

	table.insert(var_30_2, function(arg_35_0)
		if not arg_30_0:IsTouchTransitionActive(var_30_1, var_0_0.MODE_STATE.EXITING) then
			return
		end

		local var_35_0 = {
			character_position = arg_30_0:GetLadyBaseZone(arg_30_0:GetApartment():GetConfigID()),
			character_action = arg_30_0.touchConfig.finish_action
		}

		arg_30_0:Emit(Dorm3dStockingMgr.ON_EXIT_TOUCH_MODE)
		arg_30_0:Emit(RoomIKSystem.EXIT_IK_WITH_RETURN, var_35_0, arg_35_0)
	end)
	table.insert(var_30_2, function(arg_36_0)
		if not arg_30_0:IsTouchTransitionActive(var_30_1, var_0_0.MODE_STATE.EXITING) then
			return
		end

		arg_30_0:Emit(RoomIKSystem.SET_IK_SPECIAL_CALL, nil)
		arg_30_0:Emit(Dorm3dRoomScene.EXTRA_SET_UI, arg_36_0, "back")
	end)
	seriesAsync(var_30_2, function()
		if not arg_30_0:IsTouchTransitionActive(var_30_1, var_0_0.MODE_STATE.EXITING) then
			return
		end

		arg_30_0:Emit(Dorm3dRoomTemplateScene.EXTRA_SET_BLACKBOARD_VALUE, var_30_0, "inTouching", false)
		arg_30_0:Emit(Dorm3dRoomTemplateScene.HIDE_BLOCK)

		arg_30_0.touchConfig = nil

		local var_37_0 = arg_30_0.touchExitCall

		arg_30_0.touchExitCall = nil
		arg_30_0.modeState = var_0_0.MODE_STATE.IDLE

		existCall(var_37_0)
	end)
end

function var_0_0.TouchModeAction(arg_38_0, arg_38_1, arg_38_2, arg_38_3, ...)
	return switch(arg_38_3, {
		function(arg_39_0, arg_39_1)
			return function(arg_40_0)
				seriesAsync({
					function(arg_41_0)
						if not arg_39_1 or arg_39_1 == "" then
							return arg_41_0()
						end

						arg_38_0:Emit(Dorm3dRoomTemplateScene.EXTRA_PLAY_SINGLE_ACTION, arg_38_1, arg_39_1, arg_41_0)
					end,
					function(arg_42_0)
						arg_38_0:Emit(RoomIKSystem.REPLACE_IK_STATUS, arg_39_0, arg_42_0)
					end,
					arg_40_0
				})
			end
		end,
		function()
			return function()
				local var_44_0 = {}

				arg_38_0:Emit(RoomIKSystem.CONSUME_IK_SPECIAL_CALL, var_44_0)

				if var_44_0.consumed then
					return
				end

				arg_38_0:ExitTouchMode()
			end
		end,
		function(arg_45_0, arg_45_1)
			return function(arg_46_0)
				arg_38_0:Emit(Dorm3dRoomTemplateScene.EXTRA_PLAY_SINGLE_ACTION, arg_38_1, arg_45_1, arg_46_0)
			end
		end,
		function(arg_47_0, arg_47_1, arg_47_2)
			return function(arg_48_0)
				seriesAsync({
					function(arg_49_0)
						arg_38_0:Emit(Dorm3dRoomScene.EXTRA_DO_TALK, arg_47_1, arg_49_0)
					end,
					function(arg_50_0)
						if not arg_47_2 or arg_47_2 == 0 then
							return arg_50_0()
						end

						arg_38_0:Emit(RoomIKSystem.REPLACE_IK_STATUS, arg_47_2, arg_50_0)
					end,
					arg_48_0
				})
			end
		end,
		function(arg_51_0, arg_51_1, arg_51_2, arg_51_3)
			return function(arg_52_0)
				arg_38_0:Emit(Dorm3dRoomTemplateScene.EXTRA_PLAY_SCENE_ITEM_ANIM, arg_51_2, arg_51_3)
				arg_38_0:Emit(Dorm3dRoomTemplateScene.EXTRA_PLAY_SINGLE_ACTION, arg_38_1, arg_51_1, arg_52_0)
			end
		end,
		function(arg_53_0)
			return function(arg_54_0)
				local var_54_0 = pg.dorm3d_ik_touch[arg_38_2]

				if #var_54_0.scene_item == 0 then
					return
				end

				local var_54_1 = arg_38_0:GetSceneItem(var_54_0.scene_item)

				if not var_54_1 then
					warning(string.format("dorm3d_ik_touch:%d without scene_item:%s", arg_38_2, var_54_0.scene_item))

					return
				end

				local var_54_2 = var_54_1:Find(arg_53_0)

				if not IsNil(var_54_2) then
					setActive(var_54_2, false)
					setActive(var_54_2, true)
				end

				arg_54_0()
			end
		end,
		function(arg_55_0)
			local var_55_0 = pg.dorm3d_ik_touch_move[arg_55_0]

			assert(var_55_0, "Missing dorm3d_ik_touch_move config: " .. tostring(arg_55_0))

			local var_55_1 = var_55_0.target_ik
			local var_55_2 = var_55_0.move_time
			local var_55_3 = var_55_0.ik_point
			local var_55_4 = var_55_0.touch_step
			local var_55_5 = arg_38_0.touchForceMove

			assert(var_55_5, "Missing touch force move runtime")

			var_55_5[var_55_1] = var_55_5[var_55_1] or {}
			var_55_5[var_55_1].count = var_55_5[var_55_1].count or 0

			return function(arg_56_0)
				seriesAsync({
					function(arg_57_0)
						if var_55_5[var_55_1].count >= #var_55_4 then
							return arg_57_0()
						end

						local var_57_0 = var_55_5[var_55_1].count

						var_55_5[var_55_1].count = var_57_0 + 1

						arg_38_0:Emit(RoomIKSystem.PLAY_TOUCH_IK_MOVE, var_55_1, var_55_3, var_55_4[var_57_0 + 1], var_55_2, function()
							var_55_5[var_55_1].count = 0

							arg_57_0()
						end)
					end,
					arg_56_0
				})
			end
		end,
		function(arg_59_0)
			return function(arg_60_0)
				arg_38_0:Emit(Dorm3dStockingMgr.SET_STOCKING_STATUS, arg_59_0)
			end
		end,
		function(arg_61_0, arg_61_1)
			return function()
				local var_62_0 = arg_38_0:GetApartment():GetConfigID()

				arg_38_0:Emit(RoomIKSystem.SET_IK_SWITCH_SKIN_ID, arg_38_0:GetApartment():GetCurSkinId())
				arg_38_1:SwitchCharacterSkin(var_62_0, arg_61_0)
				arg_38_0:Emit(RoomIKSystem.REPLACE_IK_STATUS, arg_61_1)
			end
		end,
		function(arg_63_0)
			return function()
				arg_38_0:Emit(AimIKSystem.ENTER_TOUCH_AIMIK_STATUS, arg_63_0)
			end
		end
	}, function()
		return function()
			return
		end
	end, ...)
end

function var_0_0.TriggerTouchInfo(arg_67_0, arg_67_1)
	local var_67_0 = arg_67_0:GetCurrentLadyEnv()
	local var_67_1, var_67_2, var_67_3 = unpack(arg_67_1)
	local var_67_4 = arg_67_0.touchTriggerRunner:AssertTouchConfig(var_67_1)
	local var_67_5 = var_67_4.action_emote

	if #var_67_5 > 0 then
		arg_67_0:Emit(Dorm3dRoomTemplateScene.EXTRA_PLAY_FACE_ANIM, var_67_0, var_67_5)
	end

	local var_67_6 = var_67_4.vibrate

	if type(var_67_6) == "table" and VibrateMgr.Instance:IsSupport() then
		local var_67_7 = {}
		local var_67_8 = {}
		local var_67_9 = {}

		underscore.each(var_67_6, function(arg_68_0)
			local var_68_0 = arg_68_0[1]

			if PLATFORM == PLATFORM_IPHONEPLAYER then
				var_68_0 = var_68_0 / 1000
			end

			table.insert(var_67_7, var_68_0)
			table.insert(var_67_8, arg_68_0[2])
			table.insert(var_67_9, 1)
		end)

		if PLATFORM == PLATFORM_ANDROID then
			VibrateMgr.Instance:VibrateWaveform(var_67_7, var_67_8)
		elseif PLATFORM == PLATFORM_IPHONEPLAYER then
			VibrateMgr.Instance:VibrateWaveform(var_67_7, var_67_8, var_67_9)
		end
	end

	arg_67_0:Emit(RoomIKSystem.SET_IK_BLOCK, true)
	arg_67_0:TouchModeAction(var_67_0, var_67_1, unpack(var_67_3))(function()
		arg_67_0:Emit(RoomIKSystem.RESET_IK_TIP_TIMER)
		arg_67_0:Emit(RoomIKSystem.SET_IK_BLOCK, nil)
	end)
end

function var_0_0.UpdateTouchCount(arg_70_0, arg_70_1)
	if not arg_70_0:IsTouchModeActive() then
		return
	end

	if arg_70_0.touchLevel > 1 then
		arg_70_1 = math.min(0, arg_70_1)
	end

	local var_70_0 = arg_70_0.touchLevel > 1 and 100 or 0
	local var_70_1 = arg_70_0.touchLevel > 1 and 200 or 100

	arg_70_0.touchCount = math.clamp(arg_70_0.touchCount + arg_70_1, var_70_0, var_70_1)

	local var_70_2

	if arg_70_0.touchLevel == 1 and arg_70_0.touchCount >= 100 then
		var_70_2 = 2
	elseif arg_70_0.touchLevel > 1 and arg_70_0.touchCount <= 100 then
		var_70_2 = 1
	end

	if var_70_2 and var_70_2 ~= arg_70_0.touchLevel then
		local var_70_3 = {}

		arg_70_0:Emit(RoomIKSystem.GET_IK_BLOCK, var_70_3)

		if var_70_3.blockIK then
			arg_70_0:Emit(var_0_0.UPDATE_TOUCH_COUNT, arg_70_0.touchCount)

			arg_70_0.topCount = math.max(arg_70_0.topCount, arg_70_0.touchCount)

			return
		end

		arg_70_0.touchLevel = var_70_2

		local var_70_4 = arg_70_0.touchConfig.ik_status[var_70_2]

		if var_70_4 then
			if var_70_2 > 1 then
				arg_70_0.touchCount = 200
			elseif var_70_2 == 1 then
				arg_70_0.touchCount = 0
			end

			local var_70_5 = arg_70_0:GetCurrentLadyEnv()

			seriesAsync({
				function(arg_71_0)
					arg_70_0:Emit(Dorm3dRoomTemplateScene.EXTRA_SHOW_BLACK_SCREEN, true, arg_71_0)
				end,
				function(arg_72_0)
					arg_70_0:Emit(RoomIKSystem.REPLACE_IK_STATUS, var_70_4, arg_72_0)

					if var_70_2 > 1 and arg_70_0.touchConfig.heartbeat_enter_anim ~= "" then
						arg_70_0:Emit(Dorm3dRoomTemplateScene.EXTRA_SWITCH_ANIM, var_70_5, arg_70_0.touchConfig.heartbeat_enter_anim)
					end
				end,
				function(arg_73_0)
					arg_70_0:Emit(Dorm3dRoomTemplateScene.EXTRA_SHOW_BLACK_SCREEN, false, arg_73_0)
				end
			})
		end

		arg_70_0:Emit(var_0_0.UPDATE_TOUCH_DISPLAY, arg_70_0.touchLevel, arg_70_0.touchCount)
	else
		arg_70_0:Emit(var_0_0.UPDATE_TOUCH_COUNT, arg_70_0.touchCount)
	end

	arg_70_0.topCount = math.max(arg_70_0.topCount, arg_70_0.touchCount)
end

function var_0_0.ExitHeartbeatMode(arg_74_0)
	if not arg_74_0.touchLevel or arg_74_0.touchLevel == 1 then
		return
	end

	arg_74_0.touchCount = 0

	arg_74_0:UpdateTouchCount(0)
end

function var_0_0.DoTouch(arg_75_0, arg_75_1, arg_75_2)
	if arg_75_0.inTouchGame then
		switch(arg_75_2, {
			function()
				arg_75_0:UpdateTouchCount(pg.dorm3d_set.rapport_heartbeat.key_value_int)
			end,
			function()
				arg_75_0:UpdateTouchCount(pg.dorm3d_set.rapport_heartbeat.key_value_int)
			end,
			function()
				arg_75_0:UpdateTouchCount(pg.dorm3d_set.rapport_heartbeat.key_value_int)
			end,
			function()
				arg_75_0:UpdateTouchCount(pg.dorm3d_set.rapport_heartbeat_trriger.key_value_int)
			end
		})
	end
end

return var_0_0
