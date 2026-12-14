local var_0_0 = class("Arenarank", import(".PlayerAttire"))

function var_0_0.Ctor(arg_1_0, arg_1_1)
	var_0_0.super.Ctor(arg_1_0, arg_1_1)

	arg_1_0.id = arg_1_1.id
	arg_1_0.level = arg_1_1.level
	arg_1_0.name = arg_1_1.name
	arg_1_0.score = arg_1_1.score or 0
	arg_1_0.score = arg_1_0.score + SeasonInfo.INIT_POINT
	arg_1_0.rank = arg_1_1.rank or 0
end

function var_0_0.getPainting(arg_2_0)
	local var_2_0 = pg.ship_skin_template[arg_2_0.skinId]
	local var_2_1

	if var_2_0 then
		if not HXSet.isHx() then
			var_2_1 = var_2_0.painting
		else
			var_2_1 = var_2_0.painting_hx ~= "" and var_2_0.painting_hx or var_2_0.painting
		end
	end

	return var_2_1 or "unknown"
end

function var_0_0.setRank(arg_3_0, arg_3_1)
	arg_3_0.rank = arg_3_1
end

return var_0_0
