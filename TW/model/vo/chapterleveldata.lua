local var_0_0 = import(".Chapter")

function var_0_0.update(arg_1_0, arg_1_1)
	assert(arg_1_1.id == arg_1_0.id, "章节ID不一致, 无法更新数据")

	arg_1_0.active = true
	arg_1_0.dueTime = arg_1_1.time
	arg_1_0.activeTime = arg_1_1.start_time
	arg_1_0.loopFlag = arg_1_1.loop_flag
	arg_1_0.modelCount = arg_1_1.model_act_count
	arg_1_0.roundIndex = arg_1_1.round
	arg_1_0.subAutoAttack = arg_1_1.is_submarine_auto_attack
	arg_1_0.barriers = 0
	arg_1_0.pathFinder = OrientedPathFinding.New({}, ChapterConst.MaxRow, ChapterConst.MaxColumn)
	arg_1_0.wallAssets = {}

	if arg_1_0:getConfig("wall_prefab") and #arg_1_0:getConfig("wall_prefab") > 0 then
		for iter_1_0, iter_1_1 in ipairs(arg_1_0:getConfig("wall_prefab")) do
			arg_1_0.wallAssets[iter_1_1[1] .. "_" .. iter_1_1[2]] = iter_1_1
		end
	end

	arg_1_0.winConditions = {}

	local var_1_0 = arg_1_0:getConfig("win_condition")

	assert(var_1_0, "Assure Chapter's WIN Conditions is not empty")

	for iter_1_2, iter_1_3 in pairs(var_1_0) do
		table.insert(arg_1_0.winConditions, {
			type = iter_1_3[1],
			param = iter_1_3[2]
		})
	end

	arg_1_0.loseConditions = {}

	local var_1_1 = arg_1_0:getConfig("lose_condition")

	assert(var_1_1, "Assure Chapter's LOSE Conditions is not empty")

	for iter_1_4, iter_1_5 in pairs(var_1_1) do
		table.insert(arg_1_0.loseConditions, {
			type = iter_1_5[1],
			param = iter_1_5[2]
		})
	end

	arg_1_0.theme = ChapterTheme.New(arg_1_0:getConfig("theme"))

	local var_1_2 = arg_1_1.cell_list
	local var_1_3 = arg_1_1.cell_flag_list
	local var_1_4 = arg_1_0:getConfig("float_items")
	local var_1_5 = arg_1_0:getConfig("grids")

	arg_1_0.cells = {}
	arg_1_0.cellAttachments = {}

	local function var_1_6(arg_2_0)
		local var_2_0 = ChapterCell.Line2Name(arg_2_0.pos.row, arg_2_0.pos.column)

		if arg_2_0.item_type == ChapterConst.AttachStory and arg_2_0.item_data == ChapterConst.StoryTrigger then
			if arg_1_0.cellAttachments[var_2_0] then
				warning("Multi Cell Attachemnts in one cell " .. arg_2_0.pos.row .. " " .. arg_2_0.pos.column)
			end

			arg_1_0.cellAttachments[var_2_0] = ChapterCell.New(arg_2_0)
			arg_2_0 = {
				item_id = 0,
				item_data = 0,
				item_flag = 0,
				pos = {
					row = arg_2_0.pos.row,
					column = arg_2_0.pos.column
				},
				item_type = ChapterConst.AttachNone
			}
		end

		if not arg_1_0.cells[var_2_0] or arg_1_0.cells[var_2_0].attachment == ChapterConst.AttachNone then
			local var_2_1 = ChapterCell.New(arg_2_0)

			if var_2_1.attachment == ChapterConst.AttachOni_Target or var_2_1.attachment == ChapterConst.AttachOni then
				var_2_1.attachment = ChapterConst.AttachNone
			end

			local var_2_2 = _.detect(var_1_4, function(arg_3_0)
				return arg_3_0[1] == var_2_1.row and arg_3_0[2] == var_2_1.column
			end)

			if var_2_2 then
				var_2_1.item = var_2_2[3]
				var_2_1.itemOffset = Vector2(var_2_2[4], var_2_2[5])
			end

			arg_1_0.cells[var_2_0] = var_2_1

			return var_2_1
		end
	end

	_.each(var_1_2, function(arg_4_0)
		var_1_6(arg_4_0)
	end)
	_.each(var_1_5, function(arg_5_0)
		local var_5_0 = ChapterCell.Line2Name(arg_5_0[1], arg_5_0[2])

		;(arg_1_0.cells[var_5_0] or var_1_6({
			pos = {
				row = arg_5_0[1],
				column = arg_5_0[2]
			},
			item_type = ChapterConst.AttachNone
		})):SetWalkable(arg_5_0[3])
	end)

	arg_1_0.cellsCount = #underscore.values(arg_1_0.cells)

	if arg_1_0:IsFogStage() then
		arg_1_0.fleetVisibleStore = {}
		arg_1_0.cellsVisibleCount = 0

		for iter_1_6, iter_1_7 in pairs(arg_1_0.cells) do
			iter_1_7:InitVisible()
		end
	end

	arg_1_0.indexMin, arg_1_0.indexMax = Vector2(ChapterConst.MaxRow, ChapterConst.MaxColumn), Vector2(-ChapterConst.MaxRow, -ChapterConst.MaxColumn)

	_.each(var_1_5, function(arg_6_0)
		arg_1_0.indexMin.x = math.min(arg_1_0.indexMin.x, arg_6_0[1])
		arg_1_0.indexMin.y = math.min(arg_1_0.indexMin.y, arg_6_0[2])
		arg_1_0.indexMax.x = math.max(arg_1_0.indexMax.x, arg_6_0[1])
		arg_1_0.indexMax.y = math.max(arg_1_0.indexMax.y, arg_6_0[2])
	end)
	_.each(var_1_3 or {}, function(arg_7_0)
		local var_7_0 = ChapterCell.Line2Name(arg_7_0.pos.row, arg_7_0.pos.column)
		local var_7_1 = arg_1_0.cells[var_7_0]

		assert(var_7_1, "Attach cellFlaglist On NIL Cell " .. var_7_0)

		if var_7_1 then
			var_7_1:updateFlagList(arg_7_0)
		end
	end)

	arg_1_0.buff_list = {}

	if arg_1_1.buff_list then
		for iter_1_8, iter_1_9 in ipairs(arg_1_1.buff_list) do
			arg_1_0.buff_list[iter_1_8] = iter_1_9
		end
	end

	arg_1_0.operationBuffList = {}

	for iter_1_10, iter_1_11 in ipairs(arg_1_1.operation_buff) do
		arg_1_0.operationBuffList[#arg_1_0.operationBuffList + 1] = iter_1_11
	end

	local var_1_7 = arg_1_0:getNpcShipByType()

	arg_1_0.fleets = {}

	for iter_1_12, iter_1_13 in pairs({
		[FleetType.Normal] = arg_1_1.main_group_list,
		[FleetType.Submarine] = arg_1_1.submarine_group_list,
		[FleetType.Support] = arg_1_1.support_group_list
	}) do
		for iter_1_14, iter_1_15 in ipairs(iter_1_13) do
			local var_1_8 = ChapterFleet.New(setmetatable({
				fleetType = iter_1_12
			}, {
				__index = iter_1_15
			}), var_1_7)

			var_1_8:setup(arg_1_0)
			table.insert(arg_1_0.fleets, var_1_8)
		end
	end

	table.sort(arg_1_0.fleets, CompareFuncs({
		function(arg_8_0)
			return arg_8_0.id
		end
	}))

	if arg_1_1.escort_list then
		for iter_1_16, iter_1_17 in ipairs(arg_1_1.escort_list) do
			arg_1_0.fleets[#arg_1_0.fleets + 1] = ChapterTransportFleet.New(iter_1_17, #arg_1_0.fleets + 1)
		end
	end

	arg_1_0.findex = 0
	arg_1_0.findex = arg_1_0:getNextValidIndex()

	if arg_1_0.findex == 0 then
		arg_1_0.findex = 1
	end

	arg_1_0.champions = {}

	if arg_1_1.ai_list then
		for iter_1_18, iter_1_19 in ipairs(arg_1_1.ai_list) do
			if iter_1_19.item_flag ~= 1 then
				local var_1_9 = ChapterChampionPackage.New(iter_1_19)

				arg_1_0:mergeChampion(var_1_9, true)
			end
		end
	end

	arg_1_0.airDominanceStatus = nil
	arg_1_0.extraFlagList = {}

	for iter_1_20, iter_1_21 in ipairs(arg_1_1.extra_flag_list) do
		table.insert(arg_1_0.extraFlagList, iter_1_21)
	end

	arg_1_0.defeatEnemies = arg_1_1.kill_count or 0
	arg_1_0.BaseHP = arg_1_1.chapter_hp or 0
	arg_1_0.orignalShipCount = arg_1_1.init_ship_count or 0
	arg_1_0.combo = arg_1_1.continuous_kill_count or 0
	arg_1_0.scoreHistory = {}

	for iter_1_22 = ys.Battle.BattleConst.BattleScore.D, ys.Battle.BattleConst.BattleScore.S do
		arg_1_0.scoreHistory[iter_1_22] = 0
	end

	if arg_1_1.battle_statistics then
		for iter_1_23, iter_1_24 in ipairs(arg_1_1.battle_statistics) do
			arg_1_0.scoreHistory[iter_1_24.id] = iter_1_24.count
		end
	end

	local var_1_10 = {}

	if arg_1_1.chapter_strategy_list then
		for iter_1_25, iter_1_26 in ipairs(arg_1_1.chapter_strategy_list) do
			var_1_10[iter_1_26.id] = iter_1_26.count
		end
	end

	arg_1_0.strategies = var_1_10
	arg_1_0.duties = {}

	if #arg_1_1.fleet_duties > 0 then
		_.each(arg_1_1.fleet_duties, function(arg_9_0)
			arg_1_0.duties[arg_9_0.key] = arg_9_0.value
		end)
	end

	arg_1_0.moveStep = arg_1_1.move_step_count or 0
	arg_1_0.activateAmbush = not arg_1_0:isLoop() and arg_1_0:GetWillActiveAmbush()
end

function var_0_0.retreat(arg_10_0, arg_10_1, arg_10_2, arg_10_3)
	if arg_10_1 then
		arg_10_0.todayDefeatCount = arg_10_0.todayDefeatCount + 1

		arg_10_0:updateTodayDefeatCount()

		if arg_10_2 == 1 and arg_10_3 and arg_10_3 > 0 then
			getProxy(ChapterAutoProxy):UpdateRecord(ChapterAutoProxy.TYPE.SLG, arg_10_0.id, arg_10_3)
		end
	end
end

function var_0_0.CleanLevelData(arg_11_0)
	arg_11_0.active = false
	arg_11_0.loopFlag = 0
	arg_11_0.activeTime = nil
	arg_11_0.dueTime = nil
	arg_11_0.cells = nil
	arg_11_0.fleets = nil
	arg_11_0.findex = nil
	arg_11_0.champions = nil
	arg_11_0.cellAttachments = nil
	arg_11_0.round = nil
	arg_11_0.airDominanceStatus = nil
	arg_11_0.winConditions, arg_11_0.loseConditions = nil
	arg_11_0.theme = nil
	arg_11_0.buff_list = nil
	arg_11_0.operationBuffList = nil
	arg_11_0.modelCount = nil
	arg_11_0.roundIndex = nil
	arg_11_0.subAutoAttack = nil
	arg_11_0.barriers = nil
	arg_11_0.pathFinder = nil
	arg_11_0.wallAssets = nil
	arg_11_0.strategies = nil
	arg_11_0.duties = nil
	arg_11_0.indexMin, arg_11_0.indexMax = nil
	arg_11_0.extraFlagList = nil
	arg_11_0.defeatEnemies = nil
	arg_11_0.BaseHP = nil
	arg_11_0.orignalShipCount = nil
	arg_11_0.combo = nil
	arg_11_0.scoreHistory = nil
end

function var_0_0.__index(arg_12_0, arg_12_1)
	if arg_12_1 == "fleet" then
		local var_12_0 = rawget(arg_12_0, "fleets")

		if not var_12_0 then
			return nil
		end

		return var_12_0[rawget(arg_12_0, "findex")]
	end

	return rawget(arg_12_0, arg_12_1) or var_0_0[arg_12_1]
end

function var_0_0.GetActiveFleet(arg_13_0)
	if not arg_13_0.fleets then
		return nil
	end

	return arg_13_0.fleets[arg_13_0.findex]
end

function var_0_0.getFleetById(arg_14_0, arg_14_1)
	return _.detect(arg_14_0.fleets, function(arg_15_0)
		return arg_15_0.id == arg_14_1
	end)
end

function var_0_0.getChapterSupportFleet(arg_16_0)
	return table.Find(arg_16_0.fleets, function(arg_17_0, arg_17_1)
		return arg_17_1:getFleetType() == FleetType.Support
	end)
end

function var_0_0.getFleetByShipVO(arg_18_0, arg_18_1)
	local var_18_0 = arg_18_1.id
	local var_18_1

	for iter_18_0, iter_18_1 in ipairs(arg_18_0.fleets) do
		if iter_18_1:getShip(var_18_0) then
			var_18_1 = iter_18_1

			break
		end
	end

	return var_18_1
end

function var_0_0.getRound(arg_19_0)
	return arg_19_0.roundIndex % 2
end

function var_0_0.getRoundNum(arg_20_0)
	return math.floor(arg_20_0.roundIndex / 2)
end

function var_0_0.IncreaseRound(arg_21_0)
	arg_21_0.roundIndex = arg_21_0.roundIndex + 1
end

function var_0_0.existMoveLimit(arg_22_0)
	return arg_22_0:getConfig("is_limit_move") == 1 or arg_22_0:existOni() or arg_22_0:isPlayingWithBombEnemy()
end

function var_0_0.getChapterCell(arg_23_0, arg_23_1, arg_23_2)
	local var_23_0 = ChapterCell.Line2Name(arg_23_1, arg_23_2)

	return Clone(arg_23_0.cells[var_23_0])
end

function var_0_0.GetRawChapterCell(arg_24_0, arg_24_1, arg_24_2)
	local var_24_0 = ChapterCell.Line2Name(arg_24_1, arg_24_2)

	return arg_24_0.cells[var_24_0]
end

function var_0_0.FilterCell(arg_25_0, arg_25_1)
	return table.Checkout(arg_25_0.cells, arg_25_1)
end

function var_0_0.findChapterCell(arg_26_0, arg_26_1, arg_26_2)
	for iter_26_0, iter_26_1 in pairs(arg_26_0.cells) do
		if iter_26_1.attachment == arg_26_1 and (not arg_26_2 or iter_26_1.attachmentId == arg_26_2) then
			return iter_26_1
		end
	end

	return nil
end

function var_0_0.findChapterCells(arg_27_0, arg_27_1, arg_27_2)
	local var_27_0 = {}

	for iter_27_0, iter_27_1 in pairs(arg_27_0.cells) do
		if iter_27_1.attachment == arg_27_1 and (not arg_27_2 or iter_27_1.attachmentId == arg_27_2) then
			table.insert(var_27_0, iter_27_1)
		end
	end

	return var_27_0
end

function var_0_0.GetBossCell(arg_28_0)
	return table.Find(arg_28_0.cells, function(arg_29_0, arg_29_1)
		return ChapterConst.IsBossCell(arg_29_1)
	end)
end

function var_0_0.mergeChapterCell(arg_30_0, arg_30_1, arg_30_2)
	local var_30_0 = ChapterCell.Line2Name(arg_30_1.row, arg_30_1.column)
	local var_30_1 = arg_30_0.cells[var_30_0]
	local var_30_2 = var_30_1 == nil or var_30_1.attachment ~= arg_30_1.attachment or var_30_1.attachmentId ~= arg_30_1.attachmentId

	if var_30_1 then
		var_30_1.attachment = arg_30_1.attachment
		var_30_1.attachmentId = arg_30_1.attachmentId
		var_30_1.flag = arg_30_1.flag
		var_30_1.data = arg_30_1.data
		arg_30_1 = var_30_1
	end

	if not arg_30_2 and var_30_2 and ChapterConst.NeedMarkAsLurk(arg_30_1) then
		arg_30_1.trait = ChapterConst.TraitLurk
	end

	if ChapterConst.IsBossCell(arg_30_1) then
		local var_30_3 = arg_30_0:getChampionIndex(arg_30_1.row, arg_30_1.column)

		if var_30_3 then
			table.remove(arg_30_0.champions, var_30_3)
		end
	end

	arg_30_0:updateChapterCell(arg_30_1)
end

function var_0_0.updateChapterCell(arg_31_0, arg_31_1)
	local var_31_0 = ChapterCell.Line2Name(arg_31_1.row, arg_31_1.column)

	arg_31_0.cells[var_31_0] = Clone(arg_31_1)
end

function var_0_0.clearChapterCell(arg_32_0, arg_32_1, arg_32_2)
	local var_32_0 = ChapterCell.Line2Name(arg_32_1, arg_32_2)
	local var_32_1 = arg_32_0.cells[var_32_0]

	var_32_1.attachment = ChapterConst.AttachNone
	var_32_1.attachmentId = 0
	var_32_1.flag = ChapterConst.CellFlagActive
	var_32_1.data = 0
	var_32_1.trait = ChapterConst.TraitNone
end

function var_0_0.GetChapterCellAttachemnts(arg_33_0)
	return arg_33_0.cellAttachments
end

function var_0_0.GetRawChapterAttachemnt(arg_34_0, arg_34_1, arg_34_2)
	local var_34_0 = ChapterCell.Line2Name(arg_34_1, arg_34_2)

	return arg_34_0.cellAttachments[var_34_0]
end

function var_0_0.getShips(arg_35_0)
	local var_35_0 = {}

	_.each(arg_35_0.fleets, function(arg_36_0)
		local var_36_0 = arg_36_0:getShips(true)

		_.each(var_36_0, function(arg_37_0)
			table.insert(var_35_0, Clone(arg_37_0))
		end)
	end)

	return var_35_0
end

function var_0_0.getNextValidIndex(arg_38_0)
	for iter_38_0 = arg_38_0.findex + 1, #arg_38_0.fleets do
		if arg_38_0.fleets[iter_38_0]:getFleetType() == FleetType.Normal and arg_38_0.fleets[iter_38_0]:isValid() then
			return iter_38_0
		end
	end

	for iter_38_1 = 1, arg_38_0.findex - 1 do
		if arg_38_0.fleets[iter_38_1]:getFleetType() == FleetType.Normal and arg_38_0.fleets[iter_38_1]:isValid() then
			return iter_38_1
		end
	end

	return 0
end

function var_0_0.getAmbushRate(arg_39_0, arg_39_1, arg_39_2)
	local var_39_0 = arg_39_1:getInvestSums()
	local var_39_1 = arg_39_0:getConfig("investigation_ratio")
	local var_39_2 = var_39_1 / (var_39_1 + var_39_0) / 4
	local var_39_3 = _.detect(arg_39_0:getConfig("ambush_ratio_extra"), function(arg_40_0)
		return arg_40_0[1] == arg_39_2.row and arg_40_0[2] == arg_39_2.column
	end)
	local var_39_4 = _.detect(arg_39_0:getConfig("ambush_ratio_extra"), function(arg_41_0)
		return #arg_41_0 == 1
	end)
	local var_39_5

	var_39_5 = var_39_3 and var_39_3[3] / 10000 or 0

	local var_39_6 = var_39_5 + (var_39_4 and var_39_4[1] / 10000 or 0)
	local var_39_7 = 0.05 + var_39_2 * math.max(arg_39_1.step - 1, 0) + var_39_6

	if var_39_6 == 0 then
		var_39_7 = var_39_7 - arg_39_1:getEquipAmbushRateReduce()
	end

	return (math.clamp(var_39_7, 0, 1))
end

function var_0_0.getAmbushDodge(arg_42_0, arg_42_1)
	local var_42_0 = arg_42_1.line
	local var_42_1 = arg_42_1:getDodgeSums()
	local var_42_2 = var_42_1 / (var_42_1 + arg_42_0:getConfig("avoid_ratio"))
	local var_42_3 = _.detect(arg_42_0:getConfig("ambush_ratio_extra"), function(arg_43_0)
		return arg_43_0[1] == var_42_0.row and arg_43_0[2] == var_42_0.column
	end)
	local var_42_4

	var_42_4 = var_42_3 and var_42_3[3] / 10000 or 0

	if var_42_4 == 0 then
		var_42_2 = var_42_2 + arg_42_1:getEquipDodgeRateUp()
	end

	return (math.clamp(var_42_2, 0, 1))
end

function var_0_0.inWartime(arg_44_0)
	return arg_44_0.dueTime and pg.TimeMgr.GetInstance():GetServerTime() < arg_44_0.dueTime
end

function var_0_0.inActTime(arg_45_0)
	local var_45_0 = arg_45_0:GetBindActID()

	if var_45_0 == 0 then
		return true
	end

	local var_45_1 = var_45_0 and getProxy(ActivityProxy):getActivityById(var_45_0)

	return var_45_1 and not var_45_1:isEnd()
end

function var_0_0.getRemainTime(arg_46_0)
	return arg_46_0.dueTime and math.max(arg_46_0.dueTime - pg.TimeMgr.GetInstance():GetServerTime() - 1, 0) or 0
end

function var_0_0.getStartTime(arg_47_0)
	return math.max(arg_47_0.dueTime - arg_47_0:getConfig("time"), 0)
end

function var_0_0.GetWillActiveAmbush(arg_48_0)
	if not arg_48_0:existAmbush() then
		return false
	end

	local var_48_0 = arg_48_0:getConfig("avoid_require")

	return not _.any(arg_48_0.fleets, function(arg_49_0)
		return arg_49_0:getFleetType() == FleetType.Normal and arg_49_0:getInvestSums(true) >= var_48_0
	end)
end

function var_0_0.findPath(arg_50_0, arg_50_1, arg_50_2, arg_50_3)
	local var_50_0 = {}

	for iter_50_0 = 0, ChapterConst.MaxRow - 1 do
		var_50_0[iter_50_0] = var_50_0[iter_50_0] or {}

		for iter_50_1 = 0, ChapterConst.MaxColumn - 1 do
			var_50_0[iter_50_0][iter_50_1] = var_50_0[iter_50_0][iter_50_1] or {}

			local var_50_1 = PathFinding.PrioForbidden
			local var_50_2 = ChapterConst.ForbiddenAll
			local var_50_3 = ChapterCell.Line2Name(iter_50_0, iter_50_1)
			local var_50_4 = arg_50_0.cells[var_50_3]

			if var_50_4 and var_50_4:IsWalkable() then
				var_50_1 = PathFinding.PrioNormal

				if arg_50_0:considerAsObstacle(arg_50_1, var_50_4.row, var_50_4.column) then
					var_50_1 = PathFinding.PrioObstacle
				end

				if arg_50_1 == ChapterConst.SubjectPlayer then
					var_50_2 = var_50_4.forbiddenDirections
				else
					var_50_2 = ChapterConst.ForbiddenNone
				end
			end

			var_50_0[iter_50_0][iter_50_1].forbiddens = var_50_2
			var_50_0[iter_50_0][iter_50_1].priority = var_50_1
		end
	end

	if arg_50_1 == ChapterConst.SubjectPlayer then
		local var_50_5 = arg_50_0:getCoastalGunArea()

		for iter_50_2, iter_50_3 in ipairs(var_50_5) do
			var_50_0[iter_50_3.row][iter_50_3.column].priority = math.max(var_50_0[iter_50_3.row][iter_50_3.column].priority, PathFinding.PrioObstacle)
		end
	end

	local var_50_6 = var_50_0[arg_50_3.row] and var_50_0[arg_50_3.row][arg_50_3.column]

	if var_50_6 then
		var_50_6.priority = arg_50_0:considerAsStayPoint(arg_50_1, arg_50_3.row, arg_50_3.column) and PathFinding.PrioNormal or PathFinding.PrioObstacle
	end

	arg_50_0.pathFinder.cells = var_50_0

	return arg_50_0.pathFinder:Find(arg_50_2, arg_50_3)
end

function var_0_0.FindBossPath(arg_51_0, arg_51_1, arg_51_2)
	local var_51_0 = ChapterConst.SubjectPlayer
	local var_51_1 = {}

	for iter_51_0 = 0, ChapterConst.MaxRow - 1 do
		var_51_1[iter_51_0] = var_51_1[iter_51_0] or {}

		for iter_51_1 = 0, ChapterConst.MaxColumn - 1 do
			var_51_1[iter_51_0][iter_51_1] = var_51_1[iter_51_0][iter_51_1] or {}

			local var_51_2 = PathFinding.PrioForbidden
			local var_51_3 = ChapterConst.ForbiddenAll
			local var_51_4
			local var_51_5 = ChapterCell.Line2Name(iter_51_0, iter_51_1)
			local var_51_6 = arg_51_0.cells[var_51_5]

			if var_51_6 and var_51_6:IsWalkable() then
				var_51_2 = PathFinding.PrioNormal

				if arg_51_0:considerAsObstacle(var_51_0, var_51_6.row, var_51_6.column) then
					var_51_2 = PathFinding.PrioObstacle
				end

				local var_51_7 = arg_51_0:GetEnemy(var_51_6.row, var_51_6.column)

				if var_51_7 then
					var_51_2 = PathFinding.PrioNormal
					var_51_4 = not ChapterConst.IsBossCell(var_51_7)
				end

				var_51_3 = var_51_6.forbiddenDirections
			end

			var_51_1[iter_51_0][iter_51_1].forbiddens = var_51_3
			var_51_1[iter_51_0][iter_51_1].priority = var_51_2
			var_51_1[iter_51_0][iter_51_1].isEnemy = var_51_4
		end
	end

	local var_51_8 = arg_51_0:getCoastalGunArea()

	for iter_51_2, iter_51_3 in ipairs(var_51_8) do
		var_51_1[iter_51_3.row][iter_51_3.column].priority = math.max(var_51_1[iter_51_3.row][iter_51_3.column].priority, PathFinding.PrioObstacle)
	end

	local var_51_9 = var_51_1[arg_51_2.row] and var_51_1[arg_51_2.row][arg_51_2.column]

	if var_51_9 then
		var_51_9.priority = arg_51_0:considerAsStayPoint(var_51_0, arg_51_2.row, arg_51_2.column) and PathFinding.PrioNormal or PathFinding.PrioObstacle
	end

	return OrientedWeightPathFinding.StaticFind(var_51_1, ChapterConst.MaxRow, ChapterConst.MaxColumn, arg_51_1, arg_51_2)
end

function var_0_0.getWaveCount(arg_52_0)
	local var_52_0 = 0

	for iter_52_0, iter_52_1 in pairs(arg_52_0.cells) do
		if iter_52_1.attachment == ChapterConst.AttachEnemy and underscore.detect(arg_52_0:getConfig("grids"), function(arg_53_0)
			if arg_53_0[1] == iter_52_1.row and arg_53_0[2] == iter_52_1.column and (arg_53_0[4] == ChapterConst.AttachElite or arg_53_0[4] == ChapterConst.AttachEnemy) then
				return true
			end

			return false
		end) then
			var_52_0 = var_52_0 + 1
		end
	end

	local var_52_1 = 0
	local var_52_2 = pg.chapter_group_refresh[arg_52_0.id]

	if var_52_2 then
		local var_52_3 = 1

		repeat
			local var_52_4 = false

			for iter_52_2, iter_52_3 in ipairs(var_52_2.enemy_refresh) do
				var_52_1 = var_52_1 + (iter_52_3[var_52_3] or 0)
				var_52_4 = var_52_4 or tobool(iter_52_3[var_52_3])
			end

			if var_52_0 <= var_52_1 then
				return var_52_3
			end

			var_52_3 = var_52_3 + 1
		until not var_52_4
	else
		local var_52_5 = arg_52_0:getConfig("enemy_refresh")
		local var_52_6 = arg_52_0:getConfig("elite_refresh")

		for iter_52_4, iter_52_5 in pairs(var_52_5) do
			var_52_1 = var_52_1 + iter_52_5

			if iter_52_4 <= #var_52_6 then
				var_52_1 = var_52_1 + var_52_6[iter_52_4]
			end

			if var_52_0 <= var_52_1 then
				return iter_52_4
			end
		end
	end

	return 1
end

function var_0_0.IsFinalBossRefreshed(arg_54_0)
	return tobool(arg_54_0:findChapterCell(ChapterConst.AttachBoss))
end

function var_0_0.getFleetAmmo(arg_55_0, arg_55_1)
	local var_55_0 = arg_55_1:getShipAmmo()
	local var_55_1 = arg_55_1:getFleetType()

	if var_55_1 == FleetType.Normal then
		var_55_0 = var_55_0 + arg_55_0:getConfig("ammo_total")
	elseif var_55_1 == FleetType.Submarine then
		var_55_0 = var_55_0 + arg_55_0:getConfig("ammo_submarine")
	else
		assert(false, "invalide operation.")
	end

	local var_55_2 = arg_55_1.restAmmo

	return var_55_0, var_55_2
end

function var_0_0.GetInteractableStrategies(arg_56_0)
	local var_56_0 = arg_56_0.fleet:getStrategies()
	local var_56_1 = _.filter(var_56_0, function(arg_57_0)
		local var_57_0 = pg.strategy_data_template[arg_57_0.id]

		return var_57_0 and var_57_0.type ~= ChapterConst.StgTypeBindFleetPassive
	end)
	local var_56_2 = arg_56_0.fleet:getFormationStg()

	table.insert(var_56_1, 1, {
		id = var_56_2
	})

	local var_56_3 = arg_56_0.fleet:getOwnedSpecialForms()

	if #var_56_3 > 0 then
		local var_56_4 = arg_56_0.fleet:getStoredSpecialFormStg()
		local var_56_5

		if var_56_4 ~= 0 and arg_56_0.fleet:ownsSpecialFormTrigger(var_56_4) then
			var_56_5 = var_56_4
		else
			var_56_5 = arg_56_0.fleet:getUsableSpecialForms()[1] or var_56_3[1]
		end

		table.insert(var_56_1, {
			isSpecialFormSlot = true,
			id = var_56_5
		})
	end

	if arg_56_0:GetSubmarineFleet() then
		table.insert(var_56_1, 3, {
			id = ChapterConst.StrategyHuntingRange
		})
		table.insert(var_56_1, 4, {
			id = ChapterConst.StrategySubAutoAttack
		})
		table.insert(var_56_1, 5, {
			id = ChapterConst.StrategySubTeleport
		})
	end

	local var_56_6 = arg_56_0:getChapterSupportFleet()

	if var_56_6 then
		table.insertto(var_56_1, _.filter(var_56_6:getStrategies(), function(arg_58_0)
			local var_58_0 = pg.strategy_data_template[arg_58_0.id]

			return var_58_0 and var_58_0.type == ChapterConst.StgTypeBindSupportConsume
		end))
	end

	if #arg_56_0.strategies > 0 then
		for iter_56_0, iter_56_1 in pairs(arg_56_0.strategies) do
			table.insert(var_56_1, {
				id = iter_56_0,
				count = iter_56_1
			})
		end
	end

	return var_56_1
end

function var_0_0.getFleetStates(arg_59_0, arg_59_1)
	local var_59_0 = {}
	local var_59_1, var_59_2 = arg_59_0:getFleetAmmo(arg_59_1)

	if var_59_2 >= ChapterConst.AmmoRich then
		table.insert(var_59_0, ChapterConst.StrategyAmmoRich)
	elseif var_59_2 <= ChapterConst.AmmoPoor then
		table.insert(var_59_0, ChapterConst.StrategyAmmoPoor)
	end

	local var_59_3 = underscore.filter(arg_59_1:getStrategies(), function(arg_60_0)
		local var_60_0 = pg.strategy_data_template[arg_60_0.id]

		return var_60_0 and var_60_0.type == ChapterConst.StgTypeBindFleetPassive and arg_60_0.count > 0
	end)

	table.insertto(var_59_0, underscore.map(var_59_3, function(arg_61_0)
		return arg_61_0.id
	end))

	local var_59_4 = arg_59_1:getActiveFormationStg()

	for iter_59_0, iter_59_1 in ipairs(arg_59_1.stgIds) do
		local var_59_5 = pg.strategy_data_template[iter_59_1]

		if var_59_5 and var_59_5.type == ChapterConst.StgTypeForm then
			table.insert(var_59_0, var_59_4)
		else
			table.insert(var_59_0, iter_59_1)
		end
	end

	local var_59_6 = arg_59_0:getConfig("chapter_strategy")

	for iter_59_2, iter_59_3 in ipairs(var_59_6) do
		table.insert(var_59_0, iter_59_3)
	end

	if arg_59_0:IsFogStage() then
		table.insert(var_59_0, arg_59_0:GetFogStageStrategy())
	end

	if OPEN_AIR_DOMINANCE and arg_59_0:getConfig("air_dominance") > 0 then
		table.insert(var_59_0, arg_59_0:getAirDominanceStg())
	end

	for iter_59_4, iter_59_5 in ipairs(arg_59_0:getExtraFlags()) do
		table.insert(var_59_0, ChapterConst.Status2Stg[iter_59_5])
	end

	local var_59_7 = arg_59_0:getOperationBuffDescStg()

	if var_59_7 then
		table.insert(var_59_0, var_59_7)
	end

	underscore.each(arg_59_0.buff_list, function(arg_62_0)
		if ChapterConst.Buff2Stg[arg_62_0] then
			table.insert(var_59_0, ChapterConst.Buff2Stg[arg_62_0])
		end
	end)

	local var_59_8 = getProxy(ActivityProxy):getActivityById(ActivityConst.YUMIA_EXPEDITION_BUFF_ACT_ID)

	if var_59_8 and not var_59_8:isEnd() then
		local var_59_9, var_59_10 = unpack(getGameset("yumia_buff_mapping")[2])
		local var_59_11 = {}

		for iter_59_6 = 1, #var_59_9 do
			var_59_11[var_59_9[iter_59_6]] = var_59_10[iter_59_6]
		end

		local var_59_12 = underscore.filter(var_59_8:GetBuffList(), function(arg_63_0)
			return arg_63_0:isActivate() and arg_63_0:checkChaper(arg_59_0.id)
		end)

		table.sort(var_59_12, CompareFuncs({
			function(arg_64_0)
				return arg_64_0.id
			end
		}))
		underscore.each(var_59_12, function(arg_65_0)
			if var_59_11[arg_65_0.id] then
				table.insert(var_59_0, var_59_11[arg_65_0.id])
			end
		end)
	end

	return var_59_0
end

function var_0_0.GetShowingStrategies(arg_66_0)
	local var_66_0 = arg_66_0.fleet
	local var_66_1 = arg_66_0:getFleetStates(var_66_0)

	return (_.filter(var_66_1, function(arg_67_0)
		local var_67_0 = pg.strategy_data_template[arg_67_0]

		return var_67_0 and var_67_0.icon ~= ""
	end))
end

function var_0_0.getAirDominanceStg(arg_68_0)
	local var_68_0, var_68_1 = arg_68_0:getAirDominanceValue()

	return ChapterConst.AirDominance[var_68_1].StgId
end

function var_0_0.getAirDominanceValue(arg_69_0)
	local var_69_0 = 0
	local var_69_1 = 0

	for iter_69_0, iter_69_1 in pairs(arg_69_0.fleets) do
		if iter_69_1:isValid() and (iter_69_1:getFleetType() == FleetType.Normal or iter_69_1:getFleetType() == FleetType.Submarine) then
			var_69_0 = var_69_0 + iter_69_1:getFleetAirDominanceValue()
			var_69_1 = var_69_1 + iter_69_1:getAntiAircraftSums()
		end
	end

	return var_69_0, calcAirDominanceStatus(var_69_0, arg_69_0:getConfig("air_dominance"), var_69_1), arg_69_0.airDominanceStatus
end

function var_0_0.setAirDominanceStatus(arg_70_0, arg_70_1)
	arg_70_0.airDominanceStatus = arg_70_1
end

function var_0_0.updateExtraFlags(arg_71_0, arg_71_1, arg_71_2)
	local var_71_0 = false

	for iter_71_0, iter_71_1 in ipairs(arg_71_2) do
		for iter_71_2, iter_71_3 in ipairs(arg_71_0.extraFlagList) do
			if iter_71_3 == iter_71_1 then
				table.remove(arg_71_0.extraFlagList, iter_71_2)

				var_71_0 = true

				break
			end
		end
	end

	for iter_71_4, iter_71_5 in ipairs(arg_71_1) do
		if not table.contains(arg_71_0.extraFlagList, iter_71_5) then
			table.insert(arg_71_0.extraFlagList, 1, iter_71_5)

			var_71_0 = true
		end
	end

	return var_71_0
end

function var_0_0.getExtraFlags(arg_72_0)
	return arg_72_0.extraFlagList
end

function var_0_0.UpdateBuffList(arg_73_0, arg_73_1)
	if not arg_73_1 then
		return
	end

	for iter_73_0, iter_73_1 in ipairs(arg_73_1) do
		if not _.include(arg_73_0.buff_list, iter_73_1) then
			table.insert(arg_73_0.buff_list, iter_73_1)
		end
	end
end

function var_0_0.getFleetBattleBuffs(arg_74_0, arg_74_1)
	local var_74_0 = table.shallowCopy(arg_74_0.buff_list)

	_.each(arg_74_0:getFleetStates(arg_74_1), function(arg_75_0)
		local var_75_0 = pg.strategy_data_template[arg_75_0]
		local var_75_1 = var_75_0.buff_id

		if var_75_1 == 0 then
			return
		end

		if var_75_0.buff_type == ChapterConst.StrategyBuffTypeOnlyBoss then
			local var_75_2 = arg_74_0:GetEnemy(arg_74_1.line.row, arg_74_1.line.column)

			if var_75_2 and not ChapterConst.IsBossCell(var_75_2) then
				return
			end
		end

		table.insert(var_74_0, var_75_1)
	end)
	table.insertto(var_74_0, arg_74_0:GetCellEventByKey("attach_buff", arg_74_1.line.row, arg_74_1.line.column) or {})
	_.each(arg_74_0:GetWeather(), function(arg_76_0)
		local var_76_0 = pg.weather_data_template[arg_76_0].effect_args

		if type(var_76_0) == "table" and var_76_0.buff and var_76_0.buff > 0 then
			table.insert(var_74_0, var_76_0.buff)
		end
	end)

	local var_74_1 = arg_74_0:buildBattleBuffList(arg_74_1)

	return var_74_0, var_74_1
end

function var_0_0.GetStageFlags(arg_77_0)
	local var_77_0 = arg_77_0.fleet.line.row
	local var_77_1 = arg_77_0.fleet.line.column

	return arg_77_0:GetCellEventByKey("stage_flags", var_77_0, var_77_1) or {}
end

function var_0_0.GetCellEventByKey(arg_78_0, arg_78_1, arg_78_2, arg_78_3)
	arg_78_2 = arg_78_2 or arg_78_0.fleet.line.row
	arg_78_3 = arg_78_3 or arg_78_0.fleet.line.column

	local var_78_0 = ChapterCell.Line2Name(arg_78_2, arg_78_3)
	local var_78_1 = arg_78_0.cells[var_78_0]

	if not var_78_1 then
		return
	end

	return var_0_0.GetEventTemplateByKey(arg_78_1, var_78_1.attachmentId)
end

function var_0_0.GetEventTemplateByKey(arg_79_0, arg_79_1)
	local var_79_0 = pg.map_event_template[arg_79_1]

	if not var_79_0 then
		return
	end

	local var_79_1

	for iter_79_0, iter_79_1 in ipairs(var_79_0.effect) do
		if iter_79_1[1] == arg_79_0 then
			for iter_79_2 = 2, #iter_79_1 do
				var_79_1 = var_79_1 or {}

				table.insert(var_79_1, iter_79_1[iter_79_2])
			end
		end
	end

	return var_79_1
end

function var_0_0.buildBattleBuffList(arg_80_0, arg_80_1)
	local var_80_0 = {}
	local var_80_1, var_80_2 = arg_80_0:triggerSkill(arg_80_1, FleetSkill.TypeBattleBuff)

	if var_80_1 and #var_80_1 > 0 then
		local var_80_3 = {}

		for iter_80_0, iter_80_1 in ipairs(var_80_1) do
			local var_80_4 = var_80_2[iter_80_0]
			local var_80_5 = arg_80_1:findCommanderBySkillId(var_80_4.id)

			var_80_3[var_80_5] = var_80_3[var_80_5] or {}

			table.insert(var_80_3[var_80_5], iter_80_1)
		end

		for iter_80_2, iter_80_3 in pairs(var_80_3) do
			table.insert(var_80_0, {
				iter_80_2,
				iter_80_3
			})
		end
	end

	local var_80_6 = arg_80_1:getCommanders()

	for iter_80_4, iter_80_5 in pairs(var_80_6) do
		local var_80_7 = iter_80_5:getTalents()

		for iter_80_6, iter_80_7 in ipairs(var_80_7) do
			local var_80_8 = iter_80_7:getBuffsAddition()

			if #var_80_8 > 0 then
				local var_80_9

				for iter_80_8, iter_80_9 in ipairs(var_80_0) do
					if iter_80_9[1] == iter_80_5 then
						var_80_9 = iter_80_9[2]

						break
					end
				end

				if not var_80_9 then
					var_80_9 = {}

					table.insert(var_80_0, {
						iter_80_5,
						var_80_9
					})
				end

				for iter_80_10, iter_80_11 in ipairs(var_80_8) do
					table.insert(var_80_9, iter_80_11)
				end
			end
		end
	end

	return var_80_0
end

function var_0_0.updateShipHp(arg_81_0, arg_81_1, arg_81_2)
	arg_81_0.fleet:updateShipHp(arg_81_1, arg_81_2)
end

function var_0_0.updateFleetShipHp(arg_82_0, arg_82_1, arg_82_2)
	for iter_82_0, iter_82_1 in ipairs(arg_82_0.fleets) do
		iter_82_1:updateShipHp(arg_82_1, arg_82_2)

		if iter_82_1.id ~= arg_82_0.fleet.id then
			iter_82_1:clearShipHpChange()
		end
	end
end

function var_0_0.DealDMG2Fleets(arg_83_0, arg_83_1)
	for iter_83_0, iter_83_1 in ipairs(arg_83_0.fleets) do
		iter_83_1:DealDMG2Ships(arg_83_1)
	end
end

function var_0_0.getDragExtend(arg_84_0)
	local var_84_0 = arg_84_0.theme
	local var_84_1 = 99999999
	local var_84_2 = 99999999
	local var_84_3 = 0
	local var_84_4 = 0

	for iter_84_0, iter_84_1 in pairs(arg_84_0.cells) do
		if var_84_1 > iter_84_1.row then
			var_84_1 = iter_84_1.row
		end

		if var_84_3 < iter_84_1.row then
			var_84_3 = iter_84_1.row
		end

		if var_84_2 > iter_84_1.column then
			var_84_2 = iter_84_1.column
		end

		if var_84_4 < iter_84_1.column then
			var_84_4 = iter_84_1.column
		end
	end

	local var_84_5 = (var_84_4 + var_84_2) * 0.5
	local var_84_6 = (var_84_3 + var_84_1) * 0.5
	local var_84_7 = var_84_0.cellSize + var_84_0.cellSpace
	local var_84_8 = math.max((var_84_4 - var_84_5 + 1) * var_84_7.x, 0)
	local var_84_9 = math.max((var_84_5 - var_84_2 + 1) * var_84_7.x, 0)
	local var_84_10 = math.max((var_84_6 - var_84_1 + 1) * var_84_7.y, 0)
	local var_84_11 = math.max((var_84_3 - var_84_6 + 1) * var_84_7.y, 0)

	return var_84_9, var_84_8, var_84_10, var_84_11
end

function var_0_0.getPoisonArea(arg_85_0, arg_85_1)
	local var_85_0 = {}
	local var_85_1 = arg_85_0.theme.cellSize + arg_85_0.theme.cellSpace

	for iter_85_0, iter_85_1 in pairs(arg_85_0.cells) do
		if iter_85_1:checkHadFlag(ChapterConst.FlagPoison) then
			local var_85_2 = math.floor((iter_85_1.column - arg_85_0.indexMin.y) * var_85_1.x * arg_85_1)
			local var_85_3 = math.ceil((iter_85_1.column - arg_85_0.indexMin.y + 1) * var_85_1.x * arg_85_1)
			local var_85_4 = math.floor((iter_85_1.row - arg_85_0.indexMin.x) * var_85_1.y * arg_85_1)
			local var_85_5 = math.ceil((iter_85_1.row - arg_85_0.indexMin.x + 1) * var_85_1.y * arg_85_1)
			local var_85_6 = var_85_3 - var_85_2
			local var_85_7 = var_85_5 - var_85_4

			var_85_0[iter_85_0] = {
				x = var_85_2,
				y = var_85_4,
				w = var_85_6,
				h = var_85_7
			}
		end
	end

	return var_85_0
end

function var_0_0.selectFleets(arg_86_0, arg_86_1)
	local var_86_0 = Clone(arg_86_1) or {}
	local var_86_1 = getProxy(FleetProxy):GetRegularFleets()

	for iter_86_0 = #var_86_0, 1, -1 do
		local var_86_2 = var_86_1[var_86_0[iter_86_0]]

		if not var_86_2 or not var_86_2:isUnlock() or var_86_2:isLegalToFight() ~= true then
			table.remove(var_86_0, iter_86_0)
		end
	end

	local var_86_3 = {
		[FleetType.Normal] = _.filter(var_86_0, function(arg_87_0)
			return var_86_1[arg_87_0]:getFleetType() == FleetType.Normal
		end),
		[FleetType.Submarine] = _.filter(var_86_0, function(arg_88_0)
			return var_86_1[arg_88_0]:getFleetType() == FleetType.Submarine
		end)
	}
	local var_86_4 = arg_86_0:getConfig("group_num")
	local var_86_5 = arg_86_0:getConfig("submarine_num")

	for iter_86_1 = #var_86_3[FleetType.Normal], var_86_4 + 1, -1 do
		table.remove(var_86_3[FleetType.Normal], iter_86_1)
	end

	for iter_86_2 = #var_86_3[FleetType.Submarine], var_86_5 + 1, -1 do
		table.remove(var_86_3[FleetType.Submarine], iter_86_2)
	end

	for iter_86_3, iter_86_4 in pairs(var_86_3) do
		if #iter_86_4 == 0 then
			local var_86_6 = 0

			if iter_86_3 == FleetType.Normal then
				var_86_6 = var_86_4
			elseif iter_86_3 == FleetType.Submarine then
				var_86_6 = var_86_5
			end

			for iter_86_5, iter_86_6 in pairs(var_86_1) do
				if var_86_6 <= #iter_86_4 then
					break
				end

				if iter_86_6 and iter_86_6:getFleetType() == iter_86_3 and iter_86_6:isUnlock() and iter_86_6:isLegalToFight() == true then
					table.insert(iter_86_4, iter_86_5)
				end
			end
		end
	end

	local var_86_7 = {}

	for iter_86_7, iter_86_8 in ipairs(var_86_3) do
		for iter_86_9, iter_86_10 in ipairs(iter_86_8) do
			table.insert(var_86_7, iter_86_10)
		end
	end

	return var_86_7
end

function var_0_0.GetDefaultFleetIndex(arg_89_0)
	local var_89_0 = getProxy(ChapterProxy):GetLastFleetIndex()

	return arg_89_0:selectFleets(var_89_0)
end

function var_0_0.getMaxColumnByRow(arg_90_0, arg_90_1)
	local var_90_0 = -1

	for iter_90_0, iter_90_1 in pairs(arg_90_0.cells) do
		if iter_90_1.row == arg_90_1 then
			var_90_0 = math.max(var_90_0, iter_90_1.column)
		end
	end

	return var_90_0
end

function var_0_0.getFleet(arg_91_0, arg_91_1, arg_91_2, arg_91_3)
	return _.detect(arg_91_0.fleets, function(arg_92_0)
		return arg_92_0.line.row == arg_91_2 and arg_92_0.line.column == arg_91_3 and (not arg_91_1 or arg_92_0:getFleetType() == arg_91_1) and arg_92_0:isValid()
	end) or _.detect(arg_91_0.fleets, function(arg_93_0)
		return arg_93_0.line.row == arg_91_2 and arg_93_0.line.column == arg_91_3 and (not arg_91_1 or arg_93_0:getFleetType() == arg_91_1)
	end)
end

function var_0_0.getFleetIndex(arg_94_0, arg_94_1, arg_94_2, arg_94_3)
	local var_94_0 = arg_94_0:getFleet(arg_94_1, arg_94_2, arg_94_3)

	if var_94_0 then
		return table.indexof(arg_94_0.fleets, var_94_0)
	end
end

function var_0_0.getOni(arg_95_0)
	return _.detect(arg_95_0.champions, function(arg_96_0)
		return arg_96_0.attachment == ChapterConst.AttachOni
	end)
end

function var_0_0.getChampion(arg_97_0, arg_97_1, arg_97_2)
	return (_.detect(arg_97_0.champions, function(arg_98_0)
		return arg_98_0.row == arg_97_1 and arg_98_0.column == arg_97_2
	end))
end

function var_0_0.getChampionIndex(arg_99_0, arg_99_1, arg_99_2)
	local var_99_0 = arg_99_0:getChampion(arg_99_1, arg_99_2)

	if not var_99_0 then
		return
	end

	return table.indexof(arg_99_0.champions, var_99_0)
end

function var_0_0.getChampionVisibility(arg_100_0, arg_100_1, arg_100_2, arg_100_3)
	assert(arg_100_1, "chapter champion not exist.")

	return arg_100_1.flag == ChapterConst.CellFlagActive
end

function var_0_0.mergeChampion(arg_101_0, arg_101_1, arg_101_2)
	local var_101_0 = arg_101_0:getChampionIndex(arg_101_1.row, arg_101_1.column)

	if var_101_0 then
		arg_101_0.champions[var_101_0] = arg_101_1

		return true
	else
		if not arg_101_2 then
			arg_101_1.trait = ChapterConst.TraitLurk
		end

		table.insert(arg_101_0.champions, arg_101_1)

		return false
	end
end

function var_0_0.RemoveChampion(arg_102_0, arg_102_1)
	local var_102_0 = table.indexof(arg_102_0.champions, arg_102_1)

	if var_102_0 then
		table.remove(arg_102_0.champions, var_102_0)
	end
end

function var_0_0.considerAsObstacle(arg_103_0, arg_103_1, arg_103_2, arg_103_3)
	local var_103_0 = arg_103_0:getChapterCell(arg_103_2, arg_103_3)

	if not var_103_0 or not var_103_0:IsWalkable() then
		return true
	end

	if arg_103_0:existBarrier(arg_103_2, arg_103_3) then
		return true
	end

	if arg_103_1 == ChapterConst.SubjectPlayer then
		if var_103_0.flag == ChapterConst.CellFlagActive then
			if ChapterConst.IsEnemyAttach(var_103_0.attachment) then
				return true
			end

			if var_103_0.attachment == ChapterConst.AttachBox then
				local var_103_1 = pg.box_data_template[var_103_0.attachmentId]

				assert(var_103_1, "box_data_template not exist: " .. var_103_0.attachmentId)

				if var_103_1.type == ChapterConst.BoxTorpedo then
					return true
				end
			end

			if var_103_0.attachment == ChapterConst.AttachStory then
				return true
			end
		end

		if arg_103_0:existVisibleChampion(arg_103_2, arg_103_3) then
			return true
		end
	elseif arg_103_1 == ChapterConst.SubjectChampion and arg_103_0:existFleet(FleetType.Normal, arg_103_2, arg_103_3) then
		return true
	end

	return false
end

function var_0_0.considerAsStayPoint(arg_104_0, arg_104_1, arg_104_2, arg_104_3)
	local var_104_0 = arg_104_0:getChapterCell(arg_104_2, arg_104_3)

	if not var_104_0 or not var_104_0:IsWalkable() then
		return false
	end

	if arg_104_0:existBarrier(arg_104_2, arg_104_3) then
		return false
	end

	if arg_104_1 == ChapterConst.SubjectPlayer then
		if var_104_0.flag == ChapterConst.CellFlagActive and var_104_0.attachment == ChapterConst.AttachStory then
			return true
		end

		if var_104_0.attachment == ChapterConst.AttachLandbase and pg.land_based_template[var_104_0.attachmentId] and pg.land_based_template[var_104_0.attachmentId].type == ChapterConst.LBHarbor then
			return false
		end

		if arg_104_0:existFleet(FleetType.Normal, arg_104_2, arg_104_3) then
			return false
		end

		if arg_104_0:existOni(arg_104_2, arg_104_3) then
			return false
		end

		if arg_104_0:existBombEnemy(arg_104_2, arg_104_3) then
			return false
		end
	elseif arg_104_1 == ChapterConst.SubjectChampion then
		if var_104_0.flag ~= ChapterConst.CellFlagDisabled and var_104_0.attachment ~= ChapterConst.AttachNone then
			return false
		end

		local var_104_1 = arg_104_0:getChampion(arg_104_2, arg_104_3)

		if var_104_1 and var_104_1.flag ~= ChapterConst.CellFlagDisabled then
			return false
		end
	end

	return true
end

function var_0_0.existAny(arg_105_0, arg_105_1, arg_105_2)
	local var_105_0 = arg_105_0:getChapterCell(arg_105_1, arg_105_2)

	if var_105_0.attachment ~= ChapterConst.AttachNone and var_105_0.flag == ChapterConst.CellFlagActive then
		return true
	end

	if arg_105_0:existFleet(nil, arg_105_1, arg_105_2) then
		return true
	end

	local var_105_1 = arg_105_0:getChampion(arg_105_1, arg_105_2)

	if var_105_1 and var_105_1.flag ~= ChapterConst.CellFlagDisabled then
		return true
	end
end

function var_0_0.existBarrier(arg_106_0, arg_106_1, arg_106_2)
	local var_106_0 = arg_106_0:getChapterCell(arg_106_1, arg_106_2)

	if var_106_0.attachment == ChapterConst.AttachBox and var_106_0.flag == ChapterConst.CellFlagActive and pg.box_data_template[var_106_0.attachmentId].type == ChapterConst.BoxBarrier then
		return true
	end

	if var_106_0.attachment == ChapterConst.AttachStory and var_106_0.flag == ChapterConst.CellFlagTriggerActive and pg.map_event_template[var_106_0.attachmentId].type == ChapterConst.StoryObstacle then
		return true
	end

	local var_106_1 = arg_106_0:getChampion(arg_106_1, arg_106_2)

	if var_106_1 and var_106_1.flag ~= ChapterConst.CellFlagDisabled then
		local var_106_2 = pg.expedition_data_template[var_106_1.attachmentId]

		if var_106_2 and var_106_2.type == ChapterConst.ExpeditionTypeUnTouchable then
			return true
		end
	end

	return false
end

function var_0_0.GetEnemy(arg_107_0, arg_107_1, arg_107_2)
	local var_107_0 = arg_107_0:getChapterCell(arg_107_1, arg_107_2)

	if var_107_0 and var_107_0.flag == ChapterConst.CellFlagActive and ChapterConst.IsEnemyAttach(var_107_0.attachment) then
		return var_107_0
	end

	local var_107_1 = arg_107_0:getChampion(arg_107_1, arg_107_2)

	if var_107_1 and var_107_1.flag ~= ChapterConst.CellFlagDisabled then
		return var_107_1
	end
end

function var_0_0.existEnemy(arg_108_0, arg_108_1, arg_108_2, arg_108_3)
	if arg_108_1 == ChapterConst.SubjectPlayer then
		local var_108_0 = arg_108_0:GetEnemy(arg_108_2, arg_108_3)

		if var_108_0 then
			local var_108_1

			if isa(var_108_0, ChapterCell) then
				var_108_1 = var_108_0.attachment
			else
				var_108_1 = ChapterConst.AttachChampion
			end

			return true, var_108_1
		end
	elseif arg_108_1 == ChapterConst.SubjectChampion and (arg_108_0:existFleet(FleetType.Normal, arg_108_2, arg_108_3) or arg_108_0:existFleet(FleetType.Transport, arg_108_2, arg_108_3)) then
		return true
	end
end

function var_0_0.existFleet(arg_109_0, arg_109_1, arg_109_2, arg_109_3)
	if _.any(arg_109_0.fleets, function(arg_110_0)
		return arg_110_0.line.row == arg_109_2 and arg_110_0.line.column == arg_109_3 and (not arg_109_1 or arg_110_0:getFleetType() == arg_109_1) and arg_110_0:isValid()
	end) then
		return true
	end
end

function var_0_0.existVisibleChampion(arg_111_0, arg_111_1, arg_111_2)
	local var_111_0 = arg_111_0:getChampion(arg_111_1, arg_111_2)

	return var_111_0 and arg_111_0:getChampionVisibility(var_111_0)
end

function var_0_0.existAlly(arg_112_0, arg_112_1)
	return _.any(arg_112_0.fleets, function(arg_113_0)
		return arg_113_0.id ~= arg_112_1.id and arg_113_0.line.row == arg_112_1.line.row and arg_113_0.line.column == arg_112_1.line.column and arg_113_0:isValid()
	end)
end

function var_0_0.existOni(arg_114_0, arg_114_1, arg_114_2)
	return _.any(arg_114_0.champions, function(arg_115_0)
		return arg_115_0.attachment == ChapterConst.AttachOni and arg_115_0.flag == ChapterConst.CellFlagActive and (not arg_114_1 or arg_114_1 == arg_115_0.row) and (not arg_114_2 or arg_114_2 == arg_115_0.column)
	end)
end

function var_0_0.existBombEnemy(arg_116_0, arg_116_1, arg_116_2)
	if arg_116_1 and arg_116_2 then
		local var_116_0 = arg_116_0:getChapterCell(arg_116_1, arg_116_2)

		return var_116_0.attachment == ChapterConst.AttachBomb_Enemy and var_116_0.flag == ChapterConst.CellFlagActive
	end

	for iter_116_0, iter_116_1 in pairs(arg_116_0.cells) do
		if iter_116_1.attachment == ChapterConst.AttachBomb_Enemy and iter_116_1.flag == ChapterConst.CellFlagActive and (not arg_116_1 or arg_116_1 == iter_116_1.row) and (not arg_116_2 or arg_116_2 == iter_116_1.column) then
			return true
		end
	end

	return false
end

function var_0_0.isPlayingWithBombEnemy(arg_117_0)
	for iter_117_0, iter_117_1 in pairs(arg_117_0.cells) do
		if iter_117_1.attachment == ChapterConst.AttachBomb_Enemy then
			return true
		end
	end

	return false
end

function var_0_0.existCoastalGunNoMatterLiveOrDead(arg_118_0)
	for iter_118_0, iter_118_1 in pairs(arg_118_0.cells) do
		if iter_118_1.attachment == ChapterConst.AttachLandbase then
			local var_118_0 = pg.land_based_template[iter_118_1.attachmentId]

			assert(var_118_0, "land_based_template not exist: " .. iter_118_1.attachmentId)

			if var_118_0.type == ChapterConst.LBCoastalGun then
				return true
			end
		end
	end

	return false
end

local var_0_1 = {
	{
		1,
		0
	},
	{
		-1,
		0
	},
	{
		0,
		1
	},
	{
		0,
		-1
	}
}

function var_0_0.calcWalkableCells(arg_119_0, arg_119_1, arg_119_2, arg_119_3, arg_119_4)
	local var_119_0 = {}

	for iter_119_0 = 0, ChapterConst.MaxRow - 1 do
		if not var_119_0[iter_119_0] then
			var_119_0[iter_119_0] = {}
		end

		for iter_119_1 = 0, ChapterConst.MaxColumn - 1 do
			local var_119_1 = ChapterCell.Line2Name(iter_119_0, iter_119_1)
			local var_119_2 = arg_119_0.cells[var_119_1]

			var_119_0[iter_119_0][iter_119_1] = var_119_2 and var_119_2:IsWalkable()
		end
	end

	local var_119_3 = {}

	if arg_119_1 == ChapterConst.SubjectPlayer then
		local var_119_4 = arg_119_0:getCoastalGunArea()

		for iter_119_2, iter_119_3 in ipairs(var_119_4) do
			var_119_3[iter_119_3.row .. "_" .. iter_119_3.column] = true
		end
	end

	local var_119_5 = {}
	local var_119_6 = arg_119_0:GetRawChapterCell(arg_119_2, arg_119_3)

	if not var_119_6 then
		return var_119_5
	end

	local var_119_7 = {
		{
			step = 0,
			row = arg_119_2,
			column = arg_119_3,
			forbiddens = var_119_6.forbiddenDirections
		}
	}
	local var_119_8 = {}

	while #var_119_7 > 0 do
		local var_119_9 = table.remove(var_119_7, 1)

		table.insert(var_119_8, var_119_9)
		_.each(var_0_1, function(arg_120_0)
			local var_120_0 = {
				row = var_119_9.row + arg_120_0[1],
				column = var_119_9.column + arg_120_0[2],
				step = var_119_9.step + 1
			}
			local var_120_1 = arg_119_0:GetRawChapterCell(var_120_0.row, var_120_0.column)

			if not var_120_1 then
				return
			end

			var_120_0.forbiddens = var_120_1.forbiddenDirections

			if var_120_0.step <= arg_119_4 and not OrientedPathFinding.IsDirectionForbidden(var_119_9, arg_120_0[1], arg_120_0[2]) and not (_.any(var_119_7, function(arg_121_0)
				return arg_121_0.row == var_120_0.row and arg_121_0.column == var_120_0.column
			end) or _.any(var_119_8, function(arg_122_0)
				return arg_122_0.row == var_120_0.row and arg_122_0.column == var_120_0.column
			end)) and var_119_0[var_120_0.row][var_120_0.column] then
				table.insert(var_119_5, var_120_0)

				if not arg_119_0:existEnemy(arg_119_1, var_120_0.row, var_120_0.column) and not arg_119_0:existBarrier(var_120_0.row, var_120_0.column) and not var_119_3[var_120_0.row .. "_" .. var_120_0.column] then
					table.insert(var_119_7, var_120_0)
				end
			end
		end)
	end

	var_119_5 = _.filter(var_119_5, function(arg_123_0)
		return arg_123_0.row == arg_119_2 and arg_123_0.column == arg_119_3 or arg_119_0:considerAsStayPoint(arg_119_1, arg_123_0.row, arg_123_0.column)
	end)

	return var_119_5
end

function var_0_0.calcAreaCells(arg_124_0, arg_124_1, arg_124_2, arg_124_3, arg_124_4)
	local var_124_0 = {}

	for iter_124_0 = 0, ChapterConst.MaxRow - 1 do
		if not var_124_0[iter_124_0] then
			var_124_0[iter_124_0] = {}
		end

		for iter_124_1 = 0, ChapterConst.MaxColumn - 1 do
			local var_124_1 = ChapterCell.Line2Name(iter_124_0, iter_124_1)
			local var_124_2 = arg_124_0.cells[var_124_1]

			var_124_0[iter_124_0][iter_124_1] = var_124_2 and var_124_2:IsWalkable()
		end
	end

	local var_124_3 = {}
	local var_124_4 = {
		{
			step = 0,
			row = arg_124_1,
			column = arg_124_2
		}
	}
	local var_124_5 = {}

	while #var_124_4 > 0 do
		local var_124_6 = table.remove(var_124_4, 1)

		table.insert(var_124_5, var_124_6)
		_.each(var_0_1, function(arg_125_0)
			local var_125_0 = {
				row = var_124_6.row + arg_125_0[1],
				column = var_124_6.column + arg_125_0[2],
				step = var_124_6.step + 1
			}

			if var_125_0.row >= 0 and var_125_0.row < ChapterConst.MaxRow and var_125_0.column >= 0 and var_125_0.column < ChapterConst.MaxColumn and var_125_0.step <= arg_124_4 and not (_.any(var_124_4, function(arg_126_0)
				return arg_126_0.row == var_125_0.row and arg_126_0.column == var_125_0.column
			end) or _.any(var_124_5, function(arg_127_0)
				return arg_127_0.row == var_125_0.row and arg_127_0.column == var_125_0.column
			end)) then
				table.insert(var_124_4, var_125_0)

				if var_124_0[var_125_0.row][var_125_0.column] and var_125_0.step >= arg_124_3 then
					table.insert(var_124_3, var_125_0)
				end
			end
		end)
	end

	return var_124_3
end

function var_0_0.calcSquareBarrierCells(arg_128_0, arg_128_1, arg_128_2, arg_128_3)
	local var_128_0 = {}

	for iter_128_0 = -arg_128_3, arg_128_3 do
		for iter_128_1 = -arg_128_3, arg_128_3 do
			local var_128_1 = arg_128_1 + iter_128_0
			local var_128_2 = arg_128_2 + iter_128_1
			local var_128_3 = arg_128_0:getChapterCell(var_128_1, var_128_2)

			if var_128_3 and var_128_3:IsWalkable() and (arg_128_0:existBarrier(var_128_1, var_128_2) or not arg_128_0:existAny(var_128_1, var_128_2)) then
				table.insert(var_128_0, {
					row = var_128_1,
					column = var_128_2
				})
			end
		end
	end

	return var_128_0
end

function var_0_0.checkAnyInteractive(arg_129_0)
	local var_129_0 = arg_129_0.fleet.line
	local var_129_1 = arg_129_0:getChapterCell(var_129_0.row, var_129_0.column)
	local var_129_2 = false

	if arg_129_0.fleet:getFleetType() == FleetType.Normal then
		if arg_129_0:existEnemy(ChapterConst.SubjectPlayer, var_129_1.row, var_129_1.column) then
			if arg_129_0:getRound() == ChapterConst.RoundPlayer then
				var_129_2 = true
			end
		elseif var_129_1.attachment == ChapterConst.AttachAmbush or var_129_1.attachment == ChapterConst.AttachBox then
			if var_129_1.flag ~= ChapterConst.CellFlagDisabled then
				var_129_2 = true
			end
		elseif var_129_1.attachment == ChapterConst.AttachStory then
			var_129_2 = var_129_1.flag == ChapterConst.CellFlagActive
		elseif var_129_1.attachment == ChapterConst.AttachSupply and var_129_1.attachmentId > 0 then
			local var_129_3, var_129_4 = arg_129_0:getFleetAmmo(arg_129_0.fleet)

			if var_129_4 < var_129_3 then
				var_129_2 = true
			end
		elseif var_129_1.attachment == ChapterConst.AttachBox and var_129_1.flag ~= ChapterConst.CellFlagDisabled then
			var_129_2 = true
		end
	end

	return var_129_2
end

function var_0_0.getQuadCellPic(arg_130_0, arg_130_1)
	local var_130_0

	if arg_130_1.trait == ChapterConst.TraitLurk then
		-- block empty
	elseif arg_130_1.flag == ChapterConst.CellFlagActive and ChapterConst.IsEnemyAttach(arg_130_1.attachment) and arg_130_1.flag == ChapterConst.CellFlagActive then
		var_130_0 = "cell_enemy"
	elseif arg_130_1.attachment == ChapterConst.AttachBox and arg_130_1.flag == ChapterConst.CellFlagActive then
		local var_130_1 = pg.box_data_template[arg_130_1.attachmentId]

		assert(var_130_1, "box_data_template not exist: " .. arg_130_1.attachmentId)

		if var_130_1.type == ChapterConst.BoxDrop or var_130_1.type == ChapterConst.BoxStrategy or var_130_1.type == ChapterConst.BoxSupply or var_130_1.type == ChapterConst.BoxEnemy then
			var_130_0 = "cell_box"
		elseif var_130_1.type == ChapterConst.BoxTorpedo then
			var_130_0 = "cell_enemy"
		elseif var_130_1.type == ChapterConst.BoxBarrier then
			var_130_0 = "cell_green"
		end
	elseif arg_130_1.attachment == ChapterConst.AttachStory then
		if arg_130_1.flag == ChapterConst.CellFlagTriggerActive then
			local var_130_2 = pg.map_event_template[arg_130_1.attachmentId].grid_color

			var_130_0 = var_130_2 and #var_130_2 > 0 and var_130_2 or nil
		end
	elseif arg_130_1.attachment == ChapterConst.AttachSupply and arg_130_1.attachmentId > 0 then
		var_130_0 = "cell_box"
	elseif arg_130_1.attachment == ChapterConst.AttachTransport_Target then
		var_130_0 = "cell_box"
	elseif arg_130_1.attachment == ChapterConst.AttachLandbase then
		local var_130_3 = pg.land_based_template[arg_130_1.attachmentId]

		if var_130_3 and (var_130_3.type == ChapterConst.LBHarbor or var_130_3.type == ChapterConst.LBDock) then
			var_130_0 = "cell_box"
		end
	end

	return var_130_0
end

function var_0_0.getMapShip(arg_131_0, arg_131_1)
	local var_131_0

	if arg_131_1:isValid() then
		var_131_0 = _.detect(arg_131_1:getShips(false), function(arg_132_0)
			return arg_132_0.isNpc and arg_132_0.hpRant > 0
		end)

		if not var_131_0 then
			local var_131_1 = arg_131_1:getFleetType()

			if var_131_1 == FleetType.Normal then
				var_131_0 = arg_131_1:getShipsByTeam(TeamType.Main, false)[1]
			elseif var_131_1 == FleetType.Submarine then
				var_131_0 = arg_131_1:getShipsByTeam(TeamType.Submarine, false)[1]
			end
		end
	end

	return var_131_0
end

function var_0_0.getStrikeAnimShip(arg_133_0, arg_133_1, arg_133_2)
	return underscore.detect(arg_133_1:getShips(false), function(arg_134_0)
		return arg_134_0:GetMapStrikeAnim() == arg_133_2
	end)
end

function var_0_0.GetSubmarineFleet(arg_135_0)
	return table.Find(arg_135_0.fleets, function(arg_136_0, arg_136_1)
		return arg_136_1:getFleetType() == FleetType.Submarine and arg_136_1:isValid()
	end)
end

function var_0_0.getStageCell(arg_137_0, arg_137_1, arg_137_2)
	local var_137_0 = arg_137_0:getChampion(arg_137_1, arg_137_2)

	if var_137_0 and var_137_0.flag ~= ChapterConst.CellFlagDisabled then
		return var_137_0
	end

	local var_137_1 = arg_137_0:getChapterCell(arg_137_1, arg_137_2)

	if var_137_1 and var_137_1.flag ~= ChapterConst.CellFlagDisabled then
		return var_137_1
	end
end

function var_0_0.getStageId(arg_138_0, arg_138_1, arg_138_2)
	local var_138_0 = arg_138_0:getChampion(arg_138_1, arg_138_2)

	if var_138_0 and var_138_0.flag ~= ChapterConst.CellFlagDisabled then
		return var_138_0.id
	end

	local var_138_1 = arg_138_0:getChapterCell(arg_138_1, arg_138_2)

	if var_138_1 and var_138_1.flag ~= ChapterConst.CellFlagDisabled then
		return var_138_1.attachmentId
	end
end

function var_0_0.getStageExtraAwards(arg_139_0)
	return
end

function var_0_0.GetExtraCostRate(arg_140_0)
	local var_140_0 = 1
	local var_140_1 = {}

	for iter_140_0, iter_140_1 in ipairs(arg_140_0.operationBuffList) do
		local var_140_2 = pg.benefit_buff_template[iter_140_1]

		var_140_1[#var_140_1 + 1] = var_140_2

		if var_140_2.benefit_type == var_0_0.OPERATION_BUFF_TYPE_COST then
			var_140_0 = var_140_0 + var_140_2.benefit_effect * 0.01
		end
	end

	return math.max(1, var_140_0), var_140_1
end

function var_0_0.getFleetCost(arg_141_0, arg_141_1, arg_141_2)
	if arg_141_0:getPlayType() == ChapterConst.TypeExtra then
		return {
			gold = 0,
			oil = 0
		}, {
			gold = 0,
			oil = 0
		}
	end

	local var_141_0, var_141_1 = arg_141_1:getCost()
	local var_141_2 = arg_141_0:GetLimitOilCost(arg_141_1:getFleetType() == FleetType.Submarine, arg_141_2)

	var_141_1.oil = math.clamp(var_141_2 - var_141_0.oil, 0, var_141_1.oil)

	local var_141_3 = arg_141_0:GetExtraCostRate()

	for iter_141_0, iter_141_1 in ipairs({
		var_141_0,
		var_141_1
	}) do
		for iter_141_2, iter_141_3 in pairs(iter_141_1) do
			iter_141_1[iter_141_2] = iter_141_1[iter_141_2] * var_141_3
		end
	end

	return var_141_0, var_141_1
end

function var_0_0.isOverFleetCost(arg_142_0, arg_142_1, arg_142_2)
	local var_142_0 = arg_142_0:GetLimitOilCost(arg_142_1:getFleetType() == FleetType.Submarine, arg_142_2)
	local var_142_1 = 0

	for iter_142_0, iter_142_1 in ipairs({
		arg_142_1:getCost()
	}) do
		var_142_1 = var_142_1 + iter_142_1.oil
	end

	local var_142_2 = arg_142_0:GetExtraCostRate()

	return var_142_0 < var_142_1, var_142_0 * var_142_2, var_142_1 * var_142_2
end

function var_0_0.writeBack(arg_143_0, arg_143_1, arg_143_2)
	local var_143_0 = arg_143_0.fleet

	local function var_143_1(arg_144_0)
		local var_144_0 = arg_143_2.statistics[arg_144_0.id]

		if not var_144_0 then
			return
		end

		arg_144_0.hpRant = var_144_0.bp
	end

	for iter_143_0, iter_143_1 in pairs(var_143_0.ships) do
		var_143_1(iter_143_1)
	end

	local var_143_2 = var_143_0:getStoredSpecialFormStg()

	if var_143_2 ~= 0 and not var_143_0:getSpecialFormFrozen() and var_143_0:ownsSpecialFormTrigger(var_143_2) and not var_143_0:canActivateSpecialForm(var_143_2) then
		var_143_0:setSpecialFormFrozen(true)

		local var_143_3 = pg.strategy_data_template[var_143_0:getFormationStg()]

		var_143_0.pendingSpecialFormOffTipName = var_143_3 and var_143_3.name or ""

		local var_143_4 = getProxy(ChapterProxy)
		local var_143_5 = var_143_4 and var_143_4:getActiveChapter()

		if var_143_5 then
			var_143_4:updateChapter(var_143_5, ChapterConst.DirtyStrategy)
		end
	end

	if not arg_143_2.skipAmmo then
		var_143_0.restAmmo = math.max(var_143_0.restAmmo - 1, 0)
	end

	local var_143_6 = _.filter(var_143_0:getStrategies(), function(arg_145_0)
		local var_145_0 = pg.strategy_data_template[arg_145_0.id]

		return var_145_0 and var_145_0.type == ChapterConst.StgTypeBindFleetPassive and arg_145_0.count > 0
	end)

	_.each(var_143_6, function(arg_146_0)
		var_143_0:consumeOneStrategy(arg_146_0.id)
	end)

	if arg_143_2.statistics.submarineAid then
		local var_143_7 = arg_143_0:GetSubmarineFleet()

		if var_143_7 and not var_143_7:inHuntingRange(var_143_0.line.row, var_143_0.line.column) then
			var_143_7:consumeOneStrategy(ChapterConst.StrategyCallSubOutofRange)
		end

		if var_143_7 then
			for iter_143_2, iter_143_3 in pairs(var_143_7.ships) do
				var_143_1(iter_143_3)
			end

			var_143_7.restAmmo = math.max(var_143_7.restAmmo - 1, 0)
		end
	end

	arg_143_0:UpdateComboHistory(arg_143_2.statistics._battleScore)

	if arg_143_1 then
		local var_143_8
		local var_143_9
		local var_143_10 = arg_143_0:getChampion(var_143_0.line.row, var_143_0.line.column)

		if var_143_10 then
			var_143_10:Iter()

			var_143_8 = var_143_10.attachment
			var_143_9 = var_143_10.attachmentId

			if var_143_10.flag == ChapterConst.CellFlagDisabled then
				arg_143_0:RemoveChampion(var_143_10)
			end
		else
			local var_143_11 = arg_143_0:getChapterCell(var_143_0.line.row, var_143_0.line.column)

			var_143_8 = var_143_11.attachment
			var_143_9 = var_143_11.attachmentId

			if var_143_8 == ChapterConst.AttachEnemy or var_143_8 == ChapterConst.AttachBoss then
				var_143_11.flag = ChapterConst.CellFlagDisabled

				arg_143_0:updateChapterCell(var_143_11)
			else
				arg_143_0:clearChapterCell(var_143_11.row, var_143_11.column)
			end
		end

		assert(var_143_8, "attachment can not be nil.")

		if var_143_8 == ChapterConst.AttachEnemy or var_143_8 == ChapterConst.AttachElite or var_143_8 == ChapterConst.AttachChampion then
			if not var_143_10 or var_143_10.flag == ChapterConst.CellFlagDisabled then
				local var_143_12 = _.detect(arg_143_0.achieves, function(arg_147_0)
					return arg_147_0.type == ChapterConst.AchieveType2
				end)

				if var_143_12 then
					var_143_12.count = var_143_12.count + 1
				end
			end
		elseif var_143_8 == ChapterConst.AttachBoss then
			local var_143_13 = _.detect(arg_143_0.achieves, function(arg_148_0)
				return arg_148_0.type == ChapterConst.AchieveType1
			end)

			if var_143_13 then
				var_143_13.count = var_143_13.count + 1
			end
		end

		if arg_143_0:CheckChapterWin() then
			pg.TrackerMgr.GetInstance():Tracking(TRACKING_KILL_BOSS)
		end

		local var_143_14 = false

		if var_143_10 then
			var_143_14 = var_143_10.flag == ChapterConst.CellFlagDisabled
		else
			var_143_14 = (arg_143_2.system ~= SYSTEM_SCENARIO_SUB_STRIKE or false) and var_143_8 ~= ChapterConst.AttachBox
		end

		if var_143_14 then
			var_143_0.defeatEnemies = var_143_0.defeatEnemies + 1

			if var_143_8 ~= ChapterConst.AttachAmbush and arg_143_0:IsFogStage() then
				var_143_0.visibleLevel = var_143_0.visibleLevel + 1

				var_143_0:UpdateVisible()
			end

			arg_143_0.defeatEnemies = arg_143_0.defeatEnemies + 1

			local var_143_15 = pg.expedition_data_template[var_143_9]

			if not arg_143_0:isLoop() and var_143_15 and var_143_15.type == ChapterConst.ExpeditionTypeMulBoss then
				local var_143_16 = pg.chapter_model_multistageboss[arg_143_0.id].guild_buff
				local var_143_17 = var_143_0:GetStatusStrategy()

				_.each(var_143_16, function(arg_149_0)
					if not table.contains(var_143_17, arg_149_0) then
						table.insert(var_143_17, arg_149_0)
					end
				end)

				local var_143_18 = arg_143_0:getNextValidIndex()

				if var_143_18 > 0 then
					var_143_17 = arg_143_0.fleets[var_143_18]:GetStatusStrategy()

					_.each(var_143_16, function(arg_150_0)
						table.removebyvalue(var_143_17, arg_150_0)
					end)
				end
			end

			getProxy(ChapterProxy):RecordLastDefeatedEnemy(arg_143_0.id, {
				score = arg_143_2.statistics._battleScore,
				line = {
					row = var_143_0.line.row,
					column = var_143_0.line.column
				},
				attachment = var_143_8,
				attachmentId = var_143_9
			})
		end
	end
end

function var_0_0.CleanCurrentEnemy(arg_151_0)
	local var_151_0 = arg_151_0.fleet.line
	local var_151_1
	local var_151_2 = arg_151_0:getChampion(var_151_0.row, var_151_0.column)

	if var_151_2 then
		var_151_2:Iter()

		if var_151_2.flag == ChapterConst.CellFlagDisabled then
			arg_151_0:RemoveChampion(var_151_2)
		end

		return
	end

	if arg_151_0:getChapterCell(var_151_0.row, var_151_0.column).attachment == ChapterConst.AttachEnemy then
		arg_151_0:clearChapterCell(var_151_0.row, var_151_0.column)

		return
	end
end

function var_0_0.UpdateProgressAfterSkipBattle(arg_152_0)
	arg_152_0:writeBack(true, {
		skipAmmo = true,
		statistics = {
			_battleScore = ys.Battle.BattleConst.BattleScore.S
		}
	})
end

function var_0_0.UpdateProgressOnRetreat(arg_153_0)
	_.each(arg_153_0.achieves, function(arg_154_0)
		if arg_154_0.type == ChapterConst.AchieveType3 then
			if _.all(_.values(arg_153_0.cells), function(arg_155_0)
				if arg_155_0.attachment == ChapterConst.AttachEnemy or arg_155_0.attachment == ChapterConst.AttachElite or arg_155_0.attachment == ChapterConst.AttachBox and pg.box_data_template[arg_155_0.attachmentId].type == ChapterConst.BoxEnemy then
					return arg_155_0.flag == ChapterConst.CellFlagDisabled
				end

				return true
			end) and _.all(arg_153_0.champions, function(arg_156_0)
				return arg_156_0.flag == ChapterConst.CellFlagDisabled
			end) then
				arg_154_0.count = arg_154_0.count + 1
			end
		elseif arg_154_0.type == ChapterConst.AchieveType4 then
			if arg_153_0.orignalShipCount <= arg_154_0.config then
				arg_154_0.count = arg_154_0.count + 1
			end
		elseif arg_154_0.type == ChapterConst.AchieveType5 then
			if not _.any(arg_153_0:getShips(), function(arg_157_0)
				return arg_157_0:getShipType() == arg_154_0.config
			end) then
				arg_154_0.count = arg_154_0.count + 1
			end
		elseif arg_154_0.type == ChapterConst.AchieveType6 then
			local var_154_0 = (arg_153_0.scoreHistory[0] or 0) + (arg_153_0.scoreHistory[1] or 0)

			arg_154_0.count = math.max(var_154_0 <= 0 and arg_153_0.combo or 0, arg_154_0.count or 0)
		end
	end)

	if arg_153_0.progress == 100 then
		arg_153_0.passCount = arg_153_0.passCount + 1
	end

	local var_153_0 = arg_153_0.progress
	local var_153_1 = math.min(arg_153_0.progress + arg_153_0:getConfig("progress_boss"), 100)

	arg_153_0.progress = var_153_1

	if var_153_0 < 100 and var_153_1 >= 100 then
		getProxy(ChapterProxy):RecordJustClearChapters(arg_153_0.id, true)
	end

	arg_153_0.defeatCount = arg_153_0.defeatCount + 1

	local var_153_2 = getProxy(ChapterProxy):getMapById(arg_153_0:getConfig("map")):getMapType()

	if var_153_2 == Map.ELITE then
		pg.TrackerMgr.GetInstance():Tracking(TRACKING_HARD_CHAPTER, arg_153_0.id)
	elseif var_153_2 == Map.SCENARIO then
		if arg_153_0.progress == 100 and arg_153_0.passCount == 0 then
			pg.TrackerMgr.GetInstance():Tracking(TRACKING_HIGHEST_CHAPTER, arg_153_0.id)
		end

		if arg_153_0.defeatCount == 1 then
			if arg_153_0.id == 304 then
				pg.TrackerMgr.GetInstance():Tracking(TRACKING_FIRST_PASS_3_4)
			elseif arg_153_0.id == 404 then
				pg.TrackerMgr.GetInstance():Tracking(TRACKING_FIRST_PASS_4_4)
			elseif arg_153_0.id == 504 then
				pg.TrackerMgr.GetInstance():Tracking(TRACKING_FIRST_PASS_5_4)
			elseif arg_153_0.id == 604 then
				pg.TrackerMgr.GetInstance():Tracking(TRACKING_FIRST_PASS_6_4)
			elseif arg_153_0.id == 1204 then
				pg.TrackerMgr.GetInstance():Tracking(TRACKING_FIRST_PASS_12_4)
			elseif arg_153_0.id == 1301 then
				pg.TrackerMgr.GetInstance():Tracking(TRACKING_FIRST_PASS_13_1)
			elseif arg_153_0.id == 1302 then
				pg.TrackerMgr.GetInstance():Tracking(TRACKING_FIRST_PASS_13_2)
			elseif arg_153_0.id == 1303 then
				pg.TrackerMgr.GetInstance():Tracking(TRACKING_FIRST_PASS_13_3)
			elseif arg_153_0.id == 1304 then
				pg.TrackerMgr.GetInstance():Tracking(TRACKING_FIRST_PASS_13_4)
			end
		end
	end
end

function var_0_0.UpdateComboHistory(arg_158_0, arg_158_1)
	getProxy(ChapterProxy):RecordComboHistory(arg_158_0.id, {
		scoreHistory = Clone(arg_158_0.scoreHistory),
		combo = Clone(arg_158_0.combo)
	})

	arg_158_0.scoreHistory = arg_158_0.scoreHistory or {}
	arg_158_0.scoreHistory[arg_158_1] = (arg_158_0.scoreHistory[arg_158_1] or 0) + 1

	if arg_158_1 <= ys.Battle.BattleConst.BattleScore.C then
		arg_158_0.combo = 0
	else
		arg_158_0.combo = (arg_158_0.combo or 0) + 1
	end
end

function var_0_0.GetWinConditions(arg_159_0)
	return arg_159_0.winConditions
end

function var_0_0.GetLoseConditions(arg_160_0)
	return arg_160_0.loseConditions
end

function var_0_0.CheckChapterWin(arg_161_0)
	local var_161_0 = arg_161_0:GetWinConditions()
	local var_161_1 = false
	local var_161_2 = ChapterConst.ReasonVictory

	for iter_161_0, iter_161_1 in pairs(var_161_0) do
		if iter_161_1.type == 1 then
			local var_161_3 = arg_161_0:findChapterCells(ChapterConst.AttachBoss)
			local var_161_4 = 0

			_.each(var_161_3, function(arg_162_0)
				if arg_162_0 and arg_162_0.flag == ChapterConst.CellFlagDisabled then
					var_161_4 = var_161_4 + 1
				end
			end)

			var_161_1 = var_161_1 or var_161_4 >= iter_161_1.param
		elseif iter_161_1.type == 2 then
			var_161_1 = var_161_1 or arg_161_0:GetDefeatCount() >= iter_161_1.param
		elseif iter_161_1.type == 3 then
			local var_161_5 = arg_161_0:CheckTransportState()

			var_161_1 = var_161_1 or var_161_5 == 1
		elseif iter_161_1.type == 4 then
			var_161_1 = var_161_1 or arg_161_0:getRoundNum() > iter_161_1.param
		elseif iter_161_1.type == 5 then
			local var_161_6 = iter_161_1.param
			local var_161_7 = _.any(arg_161_0.champions, function(arg_163_0)
				local var_163_0 = arg_163_0.attachmentId == var_161_6

				for iter_163_0, iter_163_1 in pairs(arg_163_0.idList) do
					var_163_0 = var_163_0 or iter_163_1 == var_161_6
				end

				return var_163_0 and arg_163_0.flag ~= ChapterConst.CellFlagDisabled
			end) or _.any(arg_161_0.cells, function(arg_164_0)
				return arg_164_0.attachmentId == var_161_6 and arg_164_0.flag ~= ChapterConst.CellFlagDisabled
			end)

			var_161_1 = var_161_1 or not var_161_7
		elseif iter_161_1.type == 6 then
			local var_161_8 = iter_161_1.param
			local var_161_9 = _.any(arg_161_0.fleets, function(arg_165_0)
				return arg_165_0:getFleetType() == FleetType.Normal and arg_165_0:isValid() and arg_165_0.line.row == var_161_8[1] and arg_165_0.line.column == var_161_8[2]
			end)

			var_161_1 = var_161_1 or var_161_9
		end

		if var_161_1 then
			break
		end
	end

	return var_161_1, var_161_2
end

function var_0_0.CheckChapterLose(arg_166_0)
	local var_166_0 = arg_166_0:GetLoseConditions()
	local var_166_1 = false
	local var_166_2 = ChapterConst.ReasonDefeat

	for iter_166_0, iter_166_1 in pairs(var_166_0) do
		if iter_166_1.type == 1 then
			local var_166_3 = _.any(arg_166_0.fleets, function(arg_167_0)
				return arg_167_0:getFleetType() == FleetType.Normal and arg_167_0:isValid()
			end)

			var_166_1 = var_166_1 or not var_166_3
		elseif iter_166_1.type == 2 then
			var_166_1 = var_166_1 or arg_166_0.BaseHP <= 0
			var_166_2 = var_166_1 and ChapterConst.ReasonDefeatDefense or var_166_2
		end

		if var_166_1 then
			break
		end
	end

	if arg_166_0:getPlayType() == ChapterConst.TypeTransport then
		local var_166_4 = arg_166_0:CheckTransportState()

		var_166_1 = var_166_1 or var_166_4 == -1
	end

	return var_166_1, var_166_2
end

function var_0_0.CheckChapterWillWin(arg_168_0)
	if arg_168_0:existOni() or arg_168_0:isPlayingWithBombEnemy() then
		return true
	end

	if arg_168_0:CheckChapterWin() then
		return true
	end
end

function var_0_0.triggerSkill(arg_169_0, arg_169_1, arg_169_2)
	local var_169_0 = _.filter(arg_169_1:findSkills(arg_169_2), function(arg_170_0)
		local var_170_0 = arg_170_0:GetTriggers()

		return _.any(var_170_0, function(arg_171_0)
			return arg_171_0[1] == FleetSkill.TriggerInSubTeam and arg_171_0[2] == 1
		end) == (arg_169_1:getFleetType() == FleetType.Submarine) and _.all(arg_170_0:GetTriggers(), function(arg_172_0)
			return arg_169_0:triggerCheck(arg_169_1, arg_170_0, arg_172_0)
		end)
	end)

	return _.reduce(var_169_0, nil, function(arg_173_0, arg_173_1)
		local var_173_0 = arg_173_1:GetType()
		local var_173_1 = arg_173_1:GetArgs()

		if var_173_0 == FleetSkill.TypeMoveSpeed or var_173_0 == FleetSkill.TypeHuntingLv or var_173_0 == FleetSkill.TypeTorpedoPowerUp then
			return (arg_173_0 or 0) + var_173_1[1]
		elseif var_173_0 == FleetSkill.TypeAmbushDodge or var_173_0 == FleetSkill.TypeAirStrikeDodge then
			return math.max(arg_173_0 or 0, var_173_1[1])
		elseif var_173_0 == FleetSkill.TypeAttack or var_173_0 == FleetSkill.TypeStrategy then
			arg_173_0 = arg_173_0 or {}

			table.insert(arg_173_0, var_173_1)

			return arg_173_0
		elseif var_173_0 == FleetSkill.TypeBattleBuff then
			arg_173_0 = arg_173_0 or {}

			table.insert(arg_173_0, var_173_1[1])

			return arg_173_0
		end
	end), var_169_0
end

function var_0_0.triggerCheck(arg_174_0, arg_174_1, arg_174_2, arg_174_3)
	local var_174_0 = arg_174_3[1]

	if var_174_0 == FleetSkill.TriggerDDHead then
		local var_174_1 = arg_174_1:getShipsByTeam(TeamType.Vanguard, false)

		return #var_174_1 > 0 and ShipType.IsTypeQuZhu(var_174_1[1]:getShipType())
	elseif var_174_0 == FleetSkill.TriggerVanCount then
		local var_174_2 = arg_174_1:getShipsByTeam(TeamType.Vanguard, false)

		return #var_174_2 >= arg_174_3[2] and #var_174_2 <= arg_174_3[3]
	elseif var_174_0 == FleetSkill.TriggerShipCount then
		local var_174_3 = _.filter(arg_174_1:getShips(false), function(arg_175_0)
			return table.contains(arg_174_3[2], arg_175_0:getShipType())
		end)

		return #var_174_3 >= arg_174_3[3] and #var_174_3 <= arg_174_3[4]
	elseif var_174_0 == FleetSkill.TriggerAroundEnemy then
		local var_174_4 = {
			row = arg_174_1.line.row,
			column = arg_174_1.line.column
		}

		return _.any(_.values(arg_174_0.cells), function(arg_176_0)
			local var_176_0 = arg_174_0:GetEnemy(arg_176_0.row, arg_176_0.column)

			if not var_176_0 then
				return
			end

			local var_176_1 = pg.expedition_data_template[var_176_0.attachmentId]

			if not var_176_1 then
				return
			end

			local var_176_2 = var_176_1.type

			return ManhattonDist(var_174_4, {
				row = arg_176_0.row,
				column = arg_176_0.column
			}) <= arg_174_3[2] and (type(arg_174_3[3]) == "number" and arg_174_3[3] == var_176_2 or type(arg_174_3[3]) == "table" and table.contains(arg_174_3[3], var_176_2))
		end)
	elseif var_174_0 == FleetSkill.TriggerNekoPos then
		local var_174_5 = arg_174_1:findCommanderBySkillId(arg_174_2.id)

		for iter_174_0, iter_174_1 in pairs(arg_174_1:getCommanders()) do
			if var_174_5.id == iter_174_1.id and iter_174_0 == arg_174_3[2] then
				return true
			end
		end
	elseif var_174_0 == FleetSkill.TriggerAroundLand then
		local var_174_6 = {
			row = arg_174_1.line.row,
			column = arg_174_1.line.column
		}

		return _.any(_.values(arg_174_0.cells), function(arg_177_0)
			return not arg_177_0:IsWalkable() and ManhattonDist(var_174_6, {
				row = arg_177_0.row,
				column = arg_177_0.column
			}) <= arg_174_3[2]
		end)
	elseif var_174_0 == FleetSkill.TriggerAroundCombatAlly then
		local var_174_7 = {
			row = arg_174_1.line.row,
			column = arg_174_1.line.column
		}

		return _.any(arg_174_0.fleets, function(arg_178_0)
			return arg_174_1.id ~= arg_178_0.id and arg_178_0:getFleetType() == FleetType.Normal and arg_174_0:existEnemy(ChapterConst.SubjectPlayer, arg_178_0.line.row, arg_178_0.line.column) and ManhattonDist(var_174_7, {
				row = arg_178_0.line.row,
				column = arg_178_0.line.column
			}) <= arg_174_3[2]
		end)
	elseif var_174_0 == FleetSkill.TriggerInSubTeam then
		return true
	else
		assert(false, "invalid trigger type: " .. var_174_0)
	end
end

local var_0_2 = {
	{
		1,
		0
	},
	{
		-1,
		0
	},
	{
		0,
		1
	},
	{
		0,
		-1
	}
}

function var_0_0.checkOniState(arg_179_0)
	local var_179_0 = arg_179_0:getOni()

	assert(var_179_0, "oni not exist.")

	if _.all(var_0_2, function(arg_180_0)
		local var_180_0 = {
			var_179_0.row + arg_180_0[1],
			var_179_0.column + arg_180_0[2]
		}

		if arg_179_0:existFleet(FleetType.Normal, var_180_0[1], var_180_0[2]) then
			return true
		end

		local var_180_1 = arg_179_0:getChapterCell(var_180_0[1], var_180_0[2])

		if not var_180_1 or not var_180_1:IsWalkable() then
			return true
		end

		if arg_179_0:existBarrier(var_180_1.row, var_180_1.column) then
			return true
		end
	end) then
		return 1
	end

	local var_179_1 = arg_179_0:getOniChapterInfo().escape_grids

	if _.any(var_179_1, function(arg_181_0)
		return arg_181_0[1] == var_179_0.row and arg_181_0[2] == var_179_0.column
	end) then
		return 2
	end
end

function var_0_0.onOniEnter(arg_182_0)
	for iter_182_0, iter_182_1 in pairs(arg_182_0.cells) do
		iter_182_1.attachment = ChapterConst.AttachNone
		iter_182_1.attachmentId = nil
		iter_182_1.flag = nil
		iter_182_1.data = nil
	end

	arg_182_0.champions = {}
	arg_182_0.modelCount = arg_182_0:getOniChapterInfo().special_item
	arg_182_0.roundIndex = 0
end

function var_0_0.onBombEnemyEnter(arg_183_0)
	for iter_183_0, iter_183_1 in pairs(arg_183_0.cells) do
		iter_183_1.attachment = ChapterConst.AttachNone
		iter_183_1.attachmentId = nil
		iter_183_1.flag = nil
		iter_183_1.data = nil
	end

	arg_183_0.champions = {}
	arg_183_0.modelCount = 0
	arg_183_0.roundIndex = 0
end

function var_0_0.clearSubmarineFleet(arg_184_0)
	for iter_184_0 = #arg_184_0.fleets, 1, -1 do
		if arg_184_0.fleets[iter_184_0]:getFleetType() == FleetType.Submarine then
			table.remove(arg_184_0.fleets, iter_184_0)
		end
	end
end

function var_0_0.getSpAppearStory(arg_185_0)
	if arg_185_0:existOni() then
		for iter_185_0, iter_185_1 in ipairs(arg_185_0.champions) do
			if iter_185_1.trait == ChapterConst.TraitLurk and iter_185_1.attachment == ChapterConst.AttachOni then
				local var_185_0 = iter_185_1:getConfig("appear_story")

				if var_185_0 and #var_185_0 > 0 then
					return var_185_0
				end
			end
		end
	elseif arg_185_0:isPlayingWithBombEnemy() then
		for iter_185_2, iter_185_3 in pairs(arg_185_0.cells) do
			if iter_185_3.attachment == ChapterConst.AttachBomb_Enemy and iter_185_3.trait == ChapterConst.TraitLurk then
				local var_185_1 = pg.specialunit_template[iter_185_3.attachmentId]

				if var_185_1.appear_story and #var_185_1.appear_story > 0 then
					return var_185_1.appear_story
				end
			end
		end
	end
end

function var_0_0.getSpAppearGuide(arg_186_0)
	if arg_186_0:existOni() then
		for iter_186_0, iter_186_1 in ipairs(arg_186_0.champions) do
			if iter_186_1.trait == ChapterConst.TraitLurk and iter_186_1.attachment == ChapterConst.AttachOni then
				local var_186_0 = iter_186_1:getConfig("appear_guide")

				if var_186_0 and #var_186_0 > 0 then
					return var_186_0
				end
			end
		end
	elseif arg_186_0:isPlayingWithBombEnemy() then
		for iter_186_2, iter_186_3 in pairs(arg_186_0.cells) do
			if iter_186_3.attachment == ChapterConst.AttachBomb_Enemy and iter_186_3.trait == ChapterConst.TraitLurk then
				local var_186_1 = pg.specialunit_template[iter_186_3.attachmentId]

				if var_186_1.appear_guide and #var_186_1.appear_guide > 0 then
					return var_186_1.appear_guide
				end
			end
		end
	end
end

function var_0_0.CheckTransportState(arg_187_0)
	local var_187_0 = _.detect(arg_187_0.fleets, function(arg_188_0)
		return arg_188_0:getFleetType() == FleetType.Transport
	end)

	if not var_187_0 then
		return -1
	end

	local var_187_1 = arg_187_0:findChapterCell(ChapterConst.AttachTransport_Target)

	assert(var_187_0, "transport fleet not exist.")
	assert(var_187_1, "transport target not exist.")

	if not var_187_0:isValid() then
		return -1
	elseif var_187_0.line.row == var_187_1.row and var_187_0.line.column == var_187_1.column and not arg_187_0:existEnemy(ChapterConst.SubjectPlayer, var_187_1.row, var_187_1.column) then
		return 1
	else
		return 0
	end
end

function var_0_0.getCoastalGunArea(arg_189_0)
	local var_189_0 = {}

	for iter_189_0, iter_189_1 in pairs(arg_189_0.cells) do
		if iter_189_1.attachment == ChapterConst.AttachLandbase and iter_189_1.flag ~= ChapterConst.CellFlagDisabled then
			local var_189_1 = pg.land_based_template[iter_189_1.attachmentId]

			if var_189_1.type == ChapterConst.LBCoastalGun then
				local var_189_2 = var_189_1.function_args
				local var_189_3 = {
					math.abs(var_189_2[1]),
					math.abs(var_189_2[2])
				}
				local var_189_4 = {
					Mathf.Sign(var_189_2[1]),
					Mathf.Sign(var_189_2[2])
				}
				local var_189_5 = math.max(var_189_3[1], var_189_3[2])

				for iter_189_2 = 1, var_189_5 do
					table.insert(var_189_0, {
						row = iter_189_1.row + math.min(var_189_3[1], iter_189_2) * var_189_4[1],
						column = iter_189_1.column + math.min(var_189_3[2], iter_189_2) * var_189_4[2]
					})
				end
			end
		end
	end

	return var_189_0
end

function var_0_0.GetAntiAirGunArea(arg_190_0)
	local var_190_0 = {}
	local var_190_1 = {}

	for iter_190_0, iter_190_1 in pairs(arg_190_0.cells) do
		if iter_190_1.attachment == ChapterConst.AttachLandbase and iter_190_1.flag ~= ChapterConst.CellFlagDisabled then
			local var_190_2 = pg.land_based_template[iter_190_1.attachmentId]

			if var_190_2.type == ChapterConst.LBAntiAir then
				local var_190_3 = var_190_2.function_args
				local var_190_4 = math.abs(var_190_3[1])

				local function var_190_5(arg_191_0, arg_191_1)
					return ChapterConst.MaxColumn * arg_191_0 + arg_191_1
				end

				local var_190_6 = {}
				local var_190_7 = {}

				if var_190_4 > 0 then
					var_190_6[var_190_5(iter_190_1.row, iter_190_1.column)] = iter_190_1
				end

				while next(var_190_6) do
					local var_190_8 = next(var_190_6)
					local var_190_9 = var_190_6[var_190_8]

					var_190_6[var_190_8] = nil

					if var_190_4 >= math.abs(var_190_9.row - iter_190_1.row) and var_190_4 >= math.abs(var_190_9.column - iter_190_1.column) then
						var_190_7[var_190_8] = var_190_9

						for iter_190_2 = 1, #var_0_2 do
							local var_190_10 = var_190_9.row + var_0_2[iter_190_2][1]
							local var_190_11 = var_190_9.column + var_0_2[iter_190_2][2]
							local var_190_12 = var_190_5(var_190_10, var_190_11)

							if not var_190_7[var_190_12] then
								var_190_6[var_190_12] = {
									row = var_190_10,
									column = var_190_11
								}
							end
						end
					end
				end

				for iter_190_3, iter_190_4 in pairs(var_190_7) do
					var_190_1[iter_190_3] = iter_190_4
				end
			end
		end
	end

	for iter_190_5, iter_190_6 in pairs(var_190_1) do
		table.insert(var_190_0, iter_190_6)
	end

	return var_190_0
end

function var_0_0.GetDefeatCount(arg_192_0)
	return arg_192_0.defeatEnemies
end

function var_0_0.ExistDivingChampion(arg_193_0)
	return _.any(arg_193_0.champions, function(arg_194_0)
		return arg_194_0.flag == ChapterConst.CellFlagDiving
	end)
end

function var_0_0.IsSkipPrecombat(arg_195_0)
	return arg_195_0:isLoop() and getProxy(ChapterProxy):GetSkipPrecombat()
end

function var_0_0.CanActivateAutoFight(arg_196_0)
	local var_196_0 = pg.chapter_template_loop[arg_196_0.id]

	return var_196_0 and var_196_0.fightauto == 1 and arg_196_0:isLoop() and AutoBotCommand.autoBotSatisfied() and not arg_196_0:existOni() and not arg_196_0:existBombEnemy()
end

function var_0_0.IsAutoFight(arg_197_0)
	return arg_197_0:CanActivateAutoFight() and getProxy(ChapterProxy):GetChapterAutoFlag(arg_197_0.id) == 1
end

function var_0_0.getOperationBuffDescStg(arg_198_0)
	for iter_198_0, iter_198_1 in ipairs(arg_198_0.operationBuffList) do
		if pg.benefit_buff_template[iter_198_1].benefit_type == Chapter.OPERATION_BUFF_TYPE_DESC then
			return iter_198_1
		end
	end
end

function var_0_0.GetOperationDesc(arg_199_0)
	local var_199_0 = ""

	for iter_199_0, iter_199_1 in ipairs(arg_199_0.operationBuffList) do
		local var_199_1 = pg.benefit_buff_template[iter_199_1]

		if var_199_1.benefit_type == var_0_0.OPERATION_BUFF_TYPE_DESC then
			var_199_0 = var_199_1.desc

			break
		end
	end

	return var_199_0
end

function var_0_0.GetOperationBuffList(arg_200_0)
	return arg_200_0.operationBuffList
end

function var_0_0.GetAllEnemies(arg_201_0, arg_201_1)
	local var_201_0 = {}

	for iter_201_0, iter_201_1 in pairs(arg_201_0.cells) do
		if ChapterConst.IsEnemyAttach(iter_201_1.attachment) and (arg_201_1 or iter_201_1.flag ~= ChapterConst.CellFlagDisabled) then
			table.insert(var_201_0, iter_201_1)
		end
	end

	for iter_201_2, iter_201_3 in pairs(arg_201_0.champions) do
		if arg_201_1 or iter_201_3.flag ~= ChapterConst.CellFlagDisabled then
			table.insert(var_201_0, iter_201_3)
		end
	end

	return var_201_0
end

function var_0_0.GetFleetOfDuty(arg_202_0, arg_202_1)
	local var_202_0

	for iter_202_0, iter_202_1 in ipairs(arg_202_0.fleets) do
		if iter_202_1:isValid() and iter_202_1:getFleetType() == FleetType.Normal then
			local var_202_1 = arg_202_0.duties[iter_202_1.id] or 0

			if var_202_1 == ChapterFleet.DUTY_KILLALL or var_202_1 == ChapterFleet.DUTY_KILLBOSS and tobool(arg_202_1) or var_202_1 == ChapterFleet.DUTY_CLEANPATH and not tobool(arg_202_1) then
				return iter_202_1
			end

			var_202_0 = iter_202_1
		end
	end

	return var_202_0
end

function var_0_0.GetBuffOfLinkAct(arg_203_0)
	if arg_203_0:getPlayType() == ChapterConst.TypeDOALink then
		local var_203_0 = pg.gameset.doa_fever_buff.description

		return _.detect(arg_203_0.buff_list, function(arg_204_0)
			return table.contains(var_203_0, arg_204_0)
		end)
	end
end

function var_0_0.GetAttachmentStories(arg_205_0)
	local var_205_0 = arg_205_0.cellAttachments
	local var_205_1 = 0
	local var_205_2

	for iter_205_0, iter_205_1 in pairs(var_205_0) do
		local var_205_3 = var_0_0.GetEventTemplateByKey("mult_story", iter_205_1.attachmentId)

		if var_205_3 then
			assert(not var_205_2 or table.equal(var_205_2, var_205_3[1]), "Not the same Config of Mult_story ID: " .. iter_205_1.attachmentId)

			var_205_2 = var_205_2 or var_205_3[1]

			local var_205_4 = arg_205_0.cells[iter_205_0]

			if var_205_4 and var_205_4.flag == ChapterConst.CellFlagDisabled then
				var_205_1 = var_205_1 + 1
			end
		end
	end

	return var_205_2, var_205_1
end

function var_0_0.GetWeather(arg_206_0, arg_206_1, arg_206_2)
	arg_206_1 = arg_206_1 or arg_206_0.fleet.line.row
	arg_206_2 = arg_206_2 or arg_206_0.fleet.line.column

	local var_206_0 = ChapterCell.Line2Name(arg_206_1, arg_206_2)
	local var_206_1 = arg_206_0.cells[var_206_0]

	return var_206_1 and var_206_1:GetWeatherFlagList() or {}
end

function var_0_0.getDisplayEnemyCount(arg_207_0)
	local var_207_0 = 0

	local function var_207_1(arg_208_0)
		if arg_208_0.flag ~= ChapterConst.CellFlagDisabled then
			var_207_0 = var_207_0 + 1
		end
	end

	local var_207_2 = {
		[ChapterConst.AttachEnemy] = var_207_1,
		[ChapterConst.AttachElite] = var_207_1,
		[ChapterConst.AttachBox] = function(arg_209_0)
			if pg.box_data_template[arg_209_0.attachmentId].type == ChapterConst.BoxEnemy then
				var_207_1(arg_209_0)
			end
		end
	}

	for iter_207_0, iter_207_1 in pairs(arg_207_0.cells) do
		switch(iter_207_1.attachment, var_207_2, nil, iter_207_1)
	end

	for iter_207_2, iter_207_3 in ipairs(arg_207_0.champions) do
		var_207_1(iter_207_3)
	end

	return var_207_0
end

function var_0_0.getNearestEnemyCell(arg_210_0)
	local function var_210_0(arg_211_0, arg_211_1)
		return (arg_211_0.row - arg_211_1.row) * (arg_211_0.row - arg_211_1.row) + (arg_211_0.column - arg_211_1.column) * (arg_211_0.column - arg_211_1.column)
	end

	local var_210_1

	local function var_210_2(arg_212_0)
		if arg_212_0.flag ~= ChapterConst.CellFlagDisabled and (not var_210_1 or var_210_0(arg_210_0.fleet.line, arg_212_0) < var_210_0(arg_210_0.fleet.line, var_210_1)) then
			var_210_1 = arg_212_0
		end
	end

	local var_210_3 = {
		[ChapterConst.AttachEnemy] = var_210_2,
		[ChapterConst.AttachElite] = var_210_2,
		[ChapterConst.AttachBox] = function(arg_213_0)
			if pg.box_data_template[arg_213_0.attachmentId].type == ChapterConst.BoxEnemy then
				var_210_2(arg_213_0)
			end
		end
	}

	for iter_210_0, iter_210_1 in pairs(arg_210_0.cells) do
		switch(iter_210_1.attachment, var_210_3, nil, iter_210_1)
	end

	for iter_210_2, iter_210_3 in ipairs(arg_210_0.champions) do
		var_210_2(iter_210_3)
	end

	return var_210_1
end

function var_0_0.GetRegularFleetIds(arg_214_0)
	return (_.map(_.filter(arg_214_0.fleets, function(arg_215_0)
		local var_215_0 = arg_215_0:getFleetType()

		return var_215_0 == FleetType.Normal or var_215_0 == FleetType.Submarine
	end), function(arg_216_0)
		return arg_216_0.fleetId
	end))
end

function var_0_0.NeedSupportSubmarineStage(arg_217_0)
	return arg_217_0:IsSupportSubmarineStage() and not table.contains(arg_217_0:getExtraFlags(), ChapterConst.StatusSupportSubmarineFinish)
end

function var_0_0.UpdateCellsVisible(arg_218_0, arg_218_1, arg_218_2)
	if not arg_218_0:IsFogStage() then
		return
	end

	local var_218_0 = {}

	if arg_218_0.fleetVisibleStore[arg_218_1.id] then
		for iter_218_0, iter_218_1 in ipairs(arg_218_0.fleetVisibleStore[arg_218_1.id]) do
			var_218_0[iter_218_1] = defaultValue(var_218_0[iter_218_1], 0) - 1
		end
	end

	if arg_218_1.isRetreat then
		arg_218_0.fleetVisibleStore[arg_218_1.id] = {}
	else
		arg_218_0.fleetVisibleStore[arg_218_1.id] = underscore(arg_218_1:GetVisibleRange(arg_218_2)):chain():map(function(arg_219_0)
			return ChapterCell.Line2Name(arg_219_0.row, arg_219_0.column)
		end):filter(function(arg_220_0)
			return tobool(arg_218_0.cells[arg_220_0])
		end):value()
	end

	for iter_218_2, iter_218_3 in ipairs(arg_218_0.fleetVisibleStore[arg_218_1.id]) do
		var_218_0[iter_218_3] = defaultValue(var_218_0[iter_218_3], 0) + 1
	end

	local var_218_1 = {}

	for iter_218_4, iter_218_5 in pairs(var_218_0) do
		local var_218_2 = arg_218_0.cells[iter_218_4]:IsVisible()

		if iter_218_5 < 0 then
			arg_218_0.cells[iter_218_4]:UpdateVisible(arg_218_1.id, false)
		elseif iter_218_5 > 0 then
			arg_218_0.cells[iter_218_4]:UpdateVisible(arg_218_1.id, true)
		end

		if var_218_2 ~= arg_218_0.cells[iter_218_4]:IsVisible() then
			arg_218_0.cellsVisibleCount = arg_218_0.cellsVisibleCount + (var_218_2 and -1 or 1)

			table.insert(var_218_1, iter_218_4)
		end
	end

	return var_218_1
end

function var_0_0.GetFogStageStrategy(arg_221_0)
	local var_221_0 = arg_221_0.cellsVisibleCount * 100 / arg_221_0.cellsCount
	local var_221_1

	for iter_221_0, iter_221_1 in ipairs(arg_221_0:getConfigMiscArg("fog_visible_buff")) do
		local var_221_2, var_221_3 = unpack(iter_221_1)

		var_221_1 = var_221_3

		if var_221_0 <= var_221_2 then
			break
		end
	end

	return var_221_1
end

function var_0_0.retreatFleet(arg_222_0, arg_222_1)
	local var_222_0

	for iter_222_0, iter_222_1 in ipairs(arg_222_0.fleets) do
		if iter_222_1.id == arg_222_1 then
			var_222_0 = table.remove(arg_222_0.fleets, iter_222_0)

			break
		end
	end

	if var_222_0 and var_222_0:getFleetType() == FleetType.Normal then
		arg_222_0.findex = 1
	end

	var_222_0.isRetreat = true

	var_222_0:UpdateVisible()
end

return var_0_0
