local var_0_0 = class("EffectPlayer")

function var_0_0.Ctor(arg_1_0, arg_1_1)
	arg_1_0.callbacks = arg_1_1
end

function var_0_0.Play(arg_2_0, arg_2_1, arg_2_2)
	arg_2_0.callbacks.cancelConfigLoad()

	if arg_2_0.configPath == arg_2_1 and arg_2_0.player then
		arg_2_0.player:Play(arg_2_2)

		return
	end

	arg_2_0:ClearPlayer()

	arg_2_0.configPath = arg_2_1

	arg_2_0.callbacks.loadConfig(arg_2_1, function(arg_3_0)
		arg_2_0.player = EffectPlayback.EffectPlayer.Create(arg_3_0, arg_2_0.callbacks.resolveMount)

		arg_2_0.player:Play(arg_2_2)
	end)
end

function var_0_0.Stop(arg_4_0)
	arg_4_0.callbacks.cancelConfigLoad()

	if arg_4_0.player then
		arg_4_0.player:Stop()
	end
end

function var_0_0.ClearPlayer(arg_5_0)
	if arg_5_0.player then
		arg_5_0.player:Dispose()

		arg_5_0.player = nil
	end

	arg_5_0.configPath = nil
end

function var_0_0.Clear(arg_6_0)
	arg_6_0.callbacks.cancelConfigLoad()
	arg_6_0:ClearPlayer()
end

function var_0_0.Dispose(arg_7_0)
	arg_7_0:Clear()

	arg_7_0.callbacks = nil
end

return var_0_0
