local var_0_0 = class("DormEffectSystem", import("view.dorm3d.Core.BaseSystem"))

var_0_0.PLAY_EFFECT = "DormEffectSystem.PLAY_EFFECT"
var_0_0.STOP_EFFECT = "DormEffectSystem.STOP_EFFECT"
var_0_0.CLEAR_EFFECT = "DormEffectSystem.CLEAR_EFFECT"

function var_0_0.OnInit(arg_1_0)
	arg_1_0.effects = DormEffectPlayer.New(arg_1_0.scene)
end

function var_0_0.RegisterEvents(arg_2_0)
	arg_2_0:Bind(var_0_0.PLAY_EFFECT, function(arg_3_0, arg_3_1)
		arg_2_0:PlayEffect(arg_3_1)
	end)
	arg_2_0:Bind(var_0_0.STOP_EFFECT, function()
		arg_2_0.effects:Stop()
	end)
	arg_2_0:Bind(var_0_0.CLEAR_EFFECT, function()
		arg_2_0.effects:Clear()
	end)
end

function var_0_0.GetInterests()
	return {
		var_0_0.PLAY_EFFECT,
		var_0_0.STOP_EFFECT,
		var_0_0.CLEAR_EFFECT,
		"RoomIKSystem.PLAY_EFFECT"
	}
end

function var_0_0.OnHandleNotification(arg_7_0, arg_7_1, arg_7_2)
	if arg_7_1 == var_0_0.PLAY_EFFECT or arg_7_1 == "RoomIKSystem.PLAY_EFFECT" then
		arg_7_0:PlayEffect(arg_7_2.data)
	elseif arg_7_1 == var_0_0.STOP_EFFECT then
		arg_7_0.effects:Stop()
	elseif arg_7_1 == var_0_0.CLEAR_EFFECT then
		arg_7_0.effects:Clear()
	end
end

function var_0_0.PlayEffect(arg_8_0, arg_8_1)
	if not arg_8_1 or #arg_8_1 == 0 then
		arg_8_0.effects:Stop()

		return
	end

	arg_8_0.effects:Play(arg_8_1[1], arg_8_1[2])
end

function var_0_0.OnDispose(arg_9_0)
	arg_9_0.effects:Dispose()
end

return var_0_0
