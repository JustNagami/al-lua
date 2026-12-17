local var_0_0 = class("PlayerVitaeDockyardScene", import("view.ship.DockyardScene"))

function var_0_0.SortShips(arg_1_0, arg_1_1)
	local var_1_0 = getProxy(PlayerProxy):getRawData().characters
	local var_1_1 = {}
	local var_1_2 = #var_1_0 + 1

	for iter_1_0, iter_1_1 in ipairs(var_1_0) do
		var_1_1[iter_1_1] = var_1_2 - iter_1_0
	end

	table.insert(arg_1_1, 1, function(arg_2_0)
		return arg_2_0:isActivityNpc() and 0 or 1
	end)
	table.insert(arg_1_1, function(arg_3_0)
		return -(var_1_1[arg_3_0.id] or 0)
	end)
	table.sort(arg_1_0.shipVOs, CompareFuncs(arg_1_1))
end

function var_0_0.init(arg_4_0)
	var_0_0.super.init(arg_4_0)

	arg_4_0.selectedMarks = {}

	for iter_4_0, iter_4_1 in ipairs(arg_4_0.contextData.selectedMarks or {}) do
		local var_4_0, var_4_1 = ShipPhantom.UnpackMark(iter_4_1)

		if var_4_1 == 0 then
			table.insert(arg_4_0.selectedIds, var_4_0)
		else
			table.insert(arg_4_0.selectedMarks, iter_4_1)
		end
	end

	arg_4_0.contextData.selectedMarks = nil

	setActive(arg_4_0.togglePhantom, true)
end

function var_0_0.OnClickPhantom(arg_5_0, arg_5_1)
	if arg_5_1.phantomId == 0 then
		arg_5_0:selectShip(arg_5_1)
	else
		arg_5_0:selectPhantom(arg_5_1)
	end
end

function var_0_0.selectPhantom(arg_6_0, arg_6_1)
	local var_6_0 = arg_6_1:GetShipPhantomMark()
	local var_6_1 = false
	local var_6_2

	for iter_6_0, iter_6_1 in ipairs(arg_6_0.selectedMarks) do
		if iter_6_1 == var_6_0 then
			var_6_1 = true
			var_6_2 = iter_6_0

			break
		end
	end

	if var_6_1 or arg_6_0.selectedMax == 1 and arg_6_0:GetSelectCount() > 0 then
		local var_6_3 = defaultValue(var_6_2, 1)
		local var_6_4 = getProxy(BayProxy):GetShipPhantom(arg_6_0.selectedMarks[var_6_3])
		local var_6_5, var_6_6 = arg_6_0.onCancelShip(var_6_4, function()
			if not arg_6_0.exited then
				return
			end

			arg_6_0:selectPhantom(arg_6_1)
		end, arg_6_0.selectedMarks)

		if not var_6_5 then
			if var_6_6 then
				pg.TipsMgr.GetInstance():ShowTips(var_6_6)
			end

			return
		end

		table.remove(arg_6_0.selectedMarks, var_6_3)
	end

	if not var_6_1 then
		local var_6_7, var_6_8 = arg_6_0.checkShip(arg_6_1, function()
			if arg_6_0.exited then
				return
			end

			arg_6_0:selectPhantom(arg_6_1)
		end, arg_6_0.selectedMarks)

		if not var_6_7 then
			if var_6_8 then
				pg.TipsMgr.GetInstance():ShowTips(var_6_8)
			end

			return
		end

		if arg_6_0.selectedMax == 0 or arg_6_0:GetSelectCount() < arg_6_0.selectedMax then
			table.insert(arg_6_0.selectedMarks, var_6_0)
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("ship_dockyardScene_error_choiseRoleLess", arg_6_0.selectedMax))

			return
		end
	end

	arg_6_0:updateSelected()

	if arg_6_0.contextData.mode == var_0_0.MODE_DESTROY then
		arg_6_0:updateDestroyRes()
	elseif arg_6_0.contextData.mode == var_0_0.MODE_MOD then
		arg_6_0:updateModAttr()
	end

	arg_6_0:UpdateGuildViewEquipmentsBtn()
end

function var_0_0.GetSelectCount(arg_9_0)
	return #arg_9_0.selectedIds + #arg_9_0.selectedMarks
end

function var_0_0.GetConfirmSelect(arg_10_0)
	local var_10_0 = {}

	for iter_10_0, iter_10_1 in ipairs(arg_10_0.selectedIds) do
		table.insert(var_10_0, ShipPhantom.PackMark(iter_10_1, 0))
	end

	table.insertto(var_10_0, arg_10_0.selectedMarks)

	return var_10_0
end

return var_0_0
