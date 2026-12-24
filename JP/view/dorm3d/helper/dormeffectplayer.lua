local var_0_0 = class("DormEffectPlayer", EffectPlayer)

function var_0_0.Ctor(arg_1_0, arg_1_1)
	arg_1_0.scene = arg_1_1

	local var_1_0 = Dorm3dLoader.New()

	var_0_0.super.Ctor(arg_1_0, {
		loadConfig = function(arg_2_0, arg_2_1)
			var_1_0:GetAsset(arg_2_0, "", typeof(EffectPlayback.EffectConfigAsset), true, arg_2_1)
		end,
		cancelConfigLoad = function()
			var_1_0:ClearRequests()
		end,
		resolveMount = function(arg_4_0)
			return arg_1_0:ResolveMount(arg_4_0)
		end
	})
end

function var_0_0.ResolveMount(arg_5_0, arg_5_1)
	local var_5_0

	if arg_5_1.type == "dorm.furniture" then
		local var_5_1 = arg_5_0.scene:GetExtraSystem(FurnitureSystem)

		var_5_0 = var_5_1 and var_5_1:GetFurnitureRoot(arg_5_1.furnitureId)
	elseif arg_5_1.type == "dorm.character" then
		local var_5_2 = arg_5_0.scene:GetCurrentLadyEnv()

		var_5_0 = var_5_2 and tf(var_5_2.lady)
	end

	if IsNil(var_5_0) then
		return nil
	end

	return arg_5_1.path == "" and var_5_0 or var_5_0:Find(arg_5_1.path)
end

function var_0_0.Dispose(arg_6_0)
	var_0_0.super.Dispose(arg_6_0)

	arg_6_0.scene = nil
end

return var_0_0
