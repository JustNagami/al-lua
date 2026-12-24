local var_0_0 = class("ActivityPageAnimationController")

function var_0_0.Ctor(arg_1_0, arg_1_1)
	arg_1_0.animator = arg_1_1:GetComponent(typeof(Animator))

	if arg_1_0.animator == nil then
		warning("未添加活动动画却使用了管理方法")

		return
	end

	arg_1_0.inName = "in"
	arg_1_0.loopName = "loop"
	arg_1_0.outName = "out"
end

function var_0_0.StopPlayback(arg_2_0)
	local var_2_0 = arg_2_0.playback

	arg_2_0.playback = nil

	if var_2_0 then
		if var_2_0.timer then
			var_2_0.timer:Stop()

			var_2_0.timer = nil
		end

		var_2_0.onComplete = nil
	end
end

function var_0_0.UpdatePlayback(arg_3_0, arg_3_1)
	if arg_3_0.playback ~= arg_3_1 then
		return
	end

	local var_3_0 = arg_3_0.animator:GetCurrentAnimatorStateInfo(0)

	if not var_3_0:IsName(arg_3_1.name) then
		arg_3_0:OnHideFlush()
	elseif var_3_0.normalizedTime >= 1 then
		local var_3_1 = arg_3_1.onComplete

		arg_3_0:StopPlayback()
		var_3_1()
	end
end

function var_0_0.Play(arg_4_0, arg_4_1, arg_4_2)
	arg_4_0:StopPlayback()

	local var_4_0 = {
		name = arg_4_1,
		onComplete = arg_4_2
	}

	arg_4_0.playback = var_4_0

	arg_4_0.animator:Play(arg_4_1, 0, 0)
	arg_4_0.animator:Update(0)

	if arg_4_0.playback ~= var_4_0 then
		return
	end

	if not arg_4_2 then
		arg_4_0:StopPlayback()

		return
	end

	var_4_0.timer = FrameTimer.New(function()
		arg_4_0:UpdatePlayback(var_4_0)
	end, 1, -1)

	var_4_0.timer:Start()
	arg_4_0:UpdatePlayback(var_4_0)
end

function var_0_0.OnShowFlush(arg_6_0)
	if arg_6_0.disposed then
		return
	end

	arg_6_0:Play(arg_6_0.inName, function()
		arg_6_0:Play(arg_6_0.loopName)
	end)
end

function var_0_0.SwitchOut(arg_8_0, arg_8_1)
	if arg_8_0.disposed then
		return
	end

	arg_8_0:Play(arg_8_0.outName, function()
		if arg_8_1 then
			arg_8_1()
		end
	end)
end

function var_0_0.OnHideFlush(arg_10_0)
	if arg_10_0.disposed then
		return
	end

	arg_10_0:StopPlayback()
end

function var_0_0.Dispose(arg_11_0)
	if arg_11_0.disposed then
		return
	end

	arg_11_0:StopPlayback()

	arg_11_0.disposed = true
	arg_11_0.animator = nil
end

return var_0_0
