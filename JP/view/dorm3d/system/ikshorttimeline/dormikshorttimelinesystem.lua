local var_0_0 = class("DormIkShortTimelineSystem", import("view.dorm3d.Core.BaseSystem"))

var_0_0.PLAY = "DormIkShortTimelineSystem.PLAY"
var_0_0.STOP = "DormIkShortTimelineSystem.STOP"

function var_0_0.RegisterEvents(arg_1_0)
	arg_1_0:Bind(var_0_0.PLAY, function(arg_2_0, arg_2_1, arg_2_2)
		arg_1_0:Play(arg_2_1, arg_2_2)
	end)
	arg_1_0:Bind(var_0_0.STOP, function()
		arg_1_0:Stop()
	end)
end

function var_0_0.Play(arg_4_0, arg_4_1, arg_4_2)
	if arg_4_0.playback then
		warning("[IKS] 短演出正在播放，跳过：" .. arg_4_1)

		return arg_4_2()
	end

	if not checkABExist(arg_4_1) then
		warning("[IKS] 找不到演出 AB：" .. arg_4_1)

		return arg_4_2()
	end

	local var_4_0 = {}

	arg_4_0.playback = var_4_0

	local function var_4_1()
		if arg_4_0.playback ~= var_4_0 then
			return
		end

		arg_4_0:Stop()
		arg_4_2()
	end

	var_4_0.request = arg_4_0:GetLoader():LoadPrefabWithResult(arg_4_1, function(arg_6_0, arg_6_1)
		var_4_0.request = arg_6_1

		arg_4_0:MoveObjectToBaseScene(arg_6_0)
		arg_6_0.transform:SetPositionAndRotation(Vector3.zero, Quaternion.identity)

		arg_6_0.transform.localScale = Vector3.one

		local var_6_0 = arg_6_0:GetComponent(typeof(UnityEngine.Playables.PlayableDirector))
		local var_6_1 = arg_4_0:GetCurrentLadyEnv()
		local var_6_2 = TimelineHelper.BindIkShortTimeline(var_6_0, var_6_1 and var_6_1.ladyAnimator, arg_4_0:GetCamBrain())

		if var_6_2 ~= "" then
			warning("[IKS] " .. arg_4_1 .. "：" .. var_6_2)

			return var_4_1()
		end

		arg_4_0:Emit(RoomTouchSystem.SUSPEND_TOUCH_PANEL, function()
			var_4_0.hidTouchPanel = true
		end)

		var_4_0.director = var_6_0
		var_4_0.onStopped = System.Action_UnityEngine_Playables_PlayableDirector(function()
			onNextTick(var_4_1)
		end)
		var_6_0.stopped = var_6_0.stopped + var_4_0.onStopped
		var_6_0.extrapolationMode = UnityEngine.Playables.DirectorWrapMode.None
		var_6_0.time = 0

		var_6_0:Play()
	end, function()
		warning("[IKS] 加载演出 Prefab 失败：" .. arg_4_1)
		var_4_1()
	end)
end

function var_0_0.Stop(arg_10_0, arg_10_1)
	local var_10_0 = arg_10_0.playback

	if not var_10_0 then
		return
	end

	arg_10_0.playback = nil

	local var_10_1 = var_10_0.director

	if var_10_1 then
		var_10_1.stopped = var_10_1.stopped - var_10_0.onStopped

		var_10_1:Stop()
	end

	arg_10_0:GetLoader():CancelRequest(var_10_0.request)

	if var_10_0.hidTouchPanel and not arg_10_1 then
		arg_10_0:Emit(RoomTouchSystem.RESUME_TOUCH_PANEL)
	end
end

function var_0_0.OnDispose(arg_11_0)
	arg_11_0:Stop(true)
end

return var_0_0
