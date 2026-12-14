local var_0_0 = class("LevelScene2", import("..base.BaseUI"))
local var_0_1 = 0.5

if Application.isEditor then
	chapter_skip_battle = PlayerPrefs.GetInt("chapter_skip_battle") or 0

	function switch_chapter_skip_battle()
		chapter_skip_battle = 1 - chapter_skip_battle

		PlayerPrefs.SetInt("chapter_skip_battle", chapter_skip_battle)
		PlayerPrefs.Save()
		pg.TipsMgr:GetInstance():ShowTips(chapter_skip_battle == 1 and "已开启战斗跳略" or "已关闭战斗跳略")
	end
end

local var_0_2 = {
	vanguard = 1,
	submarine = 3,
	main = 2
}

function var_0_0.getUIName(arg_2_0)
	return "LevelUI2"
end

function var_0_0.preload(arg_3_0, arg_3_1)
	arg_3_0.maps = getProxy(ChapterProxy):getMaps()

	local var_3_0 = arg_3_0.maps
	local var_3_1 = var_3_0[arg_3_0:selectMap(var_3_0)]
	local var_3_2 = var_3_1:getConfig("bg")

	if var_3_2 and #var_3_2 > 0 then
		GetSpriteFromAtlasAsync("levelmap/" .. var_3_1:getConfig("bg"), "", arg_3_1)
	elseif var_3_1:getConfig("animtor") == 1 then
		local var_3_3 = var_3_1:getConfig("ani_name")

		PoolMgr.GetInstance():GetUI(var_3_3, true, function(arg_4_0)
			arg_4_0:SetActive(false)

			arg_3_0.tornadoTF = arg_4_0
			arg_3_0.aniName = var_3_3

			arg_3_1()
		end)
	end
end

function var_0_0.init(arg_5_0)
	arg_5_0.tweens = {}
	arg_5_0.topPanel = arg_5_0:findTF("top")
	arg_5_0.topChapter = arg_5_0:findTF("top_chapter", arg_5_0.topPanel)
	arg_5_0.leftChapter = arg_5_0:findTF("main/left_chapter")
	arg_5_0.leftCanvasGroup = arg_5_0.leftChapter:GetComponent(typeof(CanvasGroup))
	arg_5_0.rightChapter = arg_5_0:findTF("main/right_chapter")
	arg_5_0.rightCanvasGroup = arg_5_0.rightChapter:GetComponent(typeof(CanvasGroup))
	arg_5_0.topStage = arg_5_0:findTF("top_stage", arg_5_0.topPanel)
	arg_5_0.bottomStage = arg_5_0:findTF("bottom_stage", arg_5_0.topPanel)
	arg_5_0.leftStage = arg_5_0:findTF("left_stage", arg_5_0.topPanel)
	arg_5_0.rightStage = arg_5_0:findTF("right_stage", arg_5_0.topPanel)
	arg_5_0.chapterPanel = arg_5_0:findTF("stage_info", arg_5_0.topPanel)
	arg_5_0.rescueSelect = arg_5_0:findTF("rescue_select", arg_5_0.topPanel)
	arg_5_0.funcBtn = arg_5_0:findTF("func_button", arg_5_0.bottomStage)
	arg_5_0.retreatBtn = arg_5_0:findTF("retreat_button", arg_5_0.bottomStage)
	arg_5_0.resetBtn = arg_5_0:findTF("reset_button", arg_5_0.bottomStage)
	arg_5_0.strategyInfo = arg_5_0:findTF("strategy_info", arg_5_0.topPanel)
	arg_5_0.ambushInfo = arg_5_0:findTF("ambush_info", arg_5_0.topPanel)
	arg_5_0.fleetSelect = arg_5_0:findTF("fleet_select", arg_5_0.topPanel)
	arg_5_0.fleetEdit = arg_5_0:findTF("fleet_select", arg_5_0.topPanel)
	arg_5_0.switchBtn = arg_5_0:findTF("switch_button", arg_5_0.bottomStage)
	arg_5_0.repairWindow = arg_5_0:findTF("repair_window", arg_5_0.topPanel)
	arg_5_0.shamShopBtn = arg_5_0:findTF("btn_sham_shop", arg_5_0.rightStage)
	arg_5_0.damageText = arg_5_0:findTF("damage", arg_5_0.topPanel)
	arg_5_0.mapHelpBtn = arg_5_0:findTF("help_button", arg_5_0.topPanel)
	arg_5_0.avoidText = arg_5_0:findTF("text_avoid", arg_5_0.topPanel)
	arg_5_0.moveDownText = arg_5_0:findTF("text_move_down", arg_5_0.topPanel)
	arg_5_0.commanderTinkle = arg_5_0:findTF("neko_tinkle", arg_5_0.topPanel)
	arg_5_0.remasterWindow = arg_5_0:findTF("remaster_window", arg_5_0.topPanel)
	arg_5_0.panelBarrier = arg_5_0:findTF("panel_barrier", arg_5_0.rightStage)
	arg_5_0.spResult = arg_5_0:findTF("sp_result", arg_5_0.topPanel)
	arg_5_0.chapterName = arg_5_0:findTF("title_chapter/name", arg_5_0.topChapter)
	arg_5_0.chapterNoTitle = arg_5_0:findTF("title_chapter/chapter", arg_5_0.topChapter)

	setActive(arg_5_0.topChapter, true)
	setActive(arg_5_0.leftChapter, true)
	setActive(arg_5_0.rightChapter, true)
	setActive(arg_5_0.topStage, true)
	setActive(arg_5_0.leftStage, true)
	setActive(arg_5_0.bottomStage, true)
	setActive(arg_5_0.rightStage, true)
	setActive(arg_5_0.chapterPanel, false)
	setActive(arg_5_0.rescueSelect, false)
	setActive(arg_5_0.strategyInfo, false)
	setActive(arg_5_0.ambushInfo, false)
	setActive(arg_5_0.fleetSelect, false)
	setActive(arg_5_0.fleetEdit, false)
	setActive(arg_5_0.repairWindow, false)
	setActive(arg_5_0.damageText, false)
	setActive(arg_5_0.mapHelpBtn, false)
	setActive(arg_5_0.commanderTinkle, false)
	setActive(arg_5_0.remasterWindow, false)
	setActive(arg_5_0.panelBarrier, false)
	setActive(arg_5_0.spResult, false)
	setAnchoredPosition(arg_5_0.leftChapter, {
		x = 0
	})
	setAnchoredPosition(arg_5_0.rightChapter, {
		x = 0
	})
	setAnchoredPosition(arg_5_0.topChapter, {
		y = 0
	})
	setAnchoredPosition(arg_5_0.topStage, {
		y = arg_5_0.topStage.rect.height
	})
	setAnchoredPosition(arg_5_0.bottomStage, {
		y = -arg_5_0.bottomStage.rect.height
	})
	setAnchoredPosition(arg_5_0.rightStage, {
		x = arg_5_0.rightStage.rect.width + 200
	})
	setAnchoredPosition(arg_5_0.leftStage, {
		x = -arg_5_0.leftStage.rect.width - 200
	})

	arg_5_0.map = arg_5_0:findTF("map")
	arg_5_0.mapWidth = 1920
	arg_5_0.mapHeight = 1440
	arg_5_0.UIFXList = arg_5_0:findTF("map/UI_FX_list")

	local var_5_0 = arg_5_0.UIFXList:GetComponentsInChildren(typeof(Renderer))

	for iter_5_0 = 0, var_5_0.Length - 1 do
		var_5_0[iter_5_0].sortingOrder = -1
	end

	arg_5_0.float = arg_5_0:findTF("float")
	arg_5_0.clouds = arg_5_0:findTF("clouds", arg_5_0.float)
	arg_5_0.chapters = arg_5_0:findTF("levels", arg_5_0.float)
	arg_5_0.chapterTpl = arg_5_0:findTF("level_tpl", arg_5_0.float)
	arg_5_0.escortChapters = arg_5_0:findTF("escort_levels", arg_5_0.float)
	arg_5_0.escortChapterTpl = arg_5_0:findTF("escort_level_tpl", arg_5_0.float)
	arg_5_0.resources = arg_5_0:findTF("resources")
	arg_5_0.shipTpl = arg_5_0:findTF("ship_tpl", arg_5_0.resources)
	arg_5_0.subTpl = arg_5_0:findTF("sub_tpl", arg_5_0.resources)
	arg_5_0.transportTpl = arg_5_0:findTF("transport_tpl", arg_5_0.resources)
	arg_5_0.transportTargetTpl = arg_5_0:findTF("transport_target_tpl", arg_5_0.resources)
	arg_5_0.enemyTpl = arg_5_0:findTF("enemy_tpl", arg_5_0.resources)

	setText(arg_5_0:findTF("fighting/Text", arg_5_0.enemyTpl), i18n("ui_word_levelui2_inevent"))

	arg_5_0.deadTpl = arg_5_0:findTF("dead_tpl", arg_5_0.resources)
	arg_5_0.boxTpl = arg_5_0:findTF("box_tpl", arg_5_0.resources)
	arg_5_0.supplyTpl = arg_5_0:findTF("supply_tpl", arg_5_0.resources)
	arg_5_0.rivalTpl = arg_5_0:findTF("rival_tpl", arg_5_0.resources)
	arg_5_0.championTpl = arg_5_0:findTF("champion_tpl", arg_5_0.resources)
	arg_5_0.oniTpl = arg_5_0:findTF("oni_tpl", arg_5_0.resources)
	arg_5_0.spineTpl = arg_5_0:findTF("spine_tpl", arg_5_0.resources)
	arg_5_0.oniTargetTpl = arg_5_0:findTF("oni_target_tpl", arg_5_0.resources)
	arg_5_0.bombEnemyTpl = arg_5_0:findTF("bomb_enemy_tpl", arg_5_0.resources)
	arg_5_0.arrowTarget = arg_5_0:findTF("arrow_target", arg_5_0.resources)

	setActive(arg_5_0.arrowTarget, false)

	arg_5_0.btnSpecial = arg_5_0:findTF("event_btns/event_container/btn_special", arg_5_0.rightChapter)
	arg_5_0.dailyBtn = arg_5_0:findTF("event_btns/event_container/daily_button", arg_5_0.rightChapter)
	arg_5_0.activityBtn = arg_5_0:findTF("event_btns/activity_btn", arg_5_0.rightChapter)
	arg_5_0.shamBtn = arg_5_0:findTF("event_btns/event_container/sham_button", arg_5_0.rightChapter)
	arg_5_0.ptTotal = arg_5_0:findTF("event_btns/pt_text", arg_5_0.rightChapter)
	arg_5_0.ticketTxt = arg_5_0:findTF("event_btns/tickets/Text", arg_5_0.rightChapter)
	arg_5_0.actExchangeShopBtn = arg_5_0:findTF("event_btns/btn_exchange", arg_5_0.rightChapter)
	arg_5_0.mirrorBtn = arg_5_0:findTF("event_btns/event_container/btn_mirror", arg_5_0.rightChapter)
	arg_5_0.countDown = arg_5_0:findTF("event_btns/count_down", arg_5_0.rightChapter)
	arg_5_0.eventContainer = arg_5_0:findTF("event_btns/event_container", arg_5_0.rightChapter)
	arg_5_0.actExtraRank = arg_5_0:findTF("event_btns/act_extra_rank", arg_5_0.rightChapter)
	arg_5_0.btnPrev = arg_5_0:findTF("btn_prev", arg_5_0.leftChapter)
	arg_5_0.btnPrevCol = arg_5_0:findTF("btn_prev/prev_image", arg_5_0.leftChapter)
	arg_5_0.militaryExerciseBtn = arg_5_0:findTF("event_btns/event_container/btn_pvp", arg_5_0.rightChapter)
	arg_5_0.escortBtn = arg_5_0:findTF("event_btns/event_container/btn_escort", arg_5_0.rightChapter)
	arg_5_0.signalBtn = arg_5_0:findTF("btn_signal", arg_5_0.rightChapter)
	arg_5_0.scenario = arg_5_0:findTF("btn_scenario", arg_5_0.leftChapter)
	arg_5_0.eliteBtn = arg_5_0:findTF("buttons/btn_elite", arg_5_0.leftChapter)
	arg_5_0.normalBtn = arg_5_0:findTF("buttons/btn_normal", arg_5_0.leftChapter)
	arg_5_0.remasterBtn = arg_5_0:findTF("buttons/btn_remaster", arg_5_0.leftChapter)
	arg_5_0.btnNext = arg_5_0:findTF("btn_next", arg_5_0.rightChapter)
	arg_5_0.btnNextCol = arg_5_0:findTF("btn_next/next_image", arg_5_0.rightChapter)
	arg_5_0.escortBar = arg_5_0:findTF("escort_bar", arg_5_0.leftChapter)
	arg_5_0.eliteQuota = arg_5_0:findTF("elite_quota", arg_5_0.leftChapter)
	arg_5_0.remasterTipTF = arg_5_0:findTF("tip", arg_5_0.remasterBtn)
	arg_5_0.actNormalBtn = arg_5_0:findTF("buttons/btn_act_normal/bg", arg_5_0.leftChapter)

	setActive(arg_5_0.actNormalBtn.parent, false)

	arg_5_0.actEliteBtn = arg_5_0:findTF("buttons/btn_act_elite/bg", arg_5_0.leftChapter)

	setActive(arg_5_0.actEliteBtn.parent, false)

	arg_5_0.actExtraBtn = arg_5_0:findTF("buttons/btn_act_extra/bg", arg_5_0.leftChapter)
	arg_5_0.actExtraBtnAnim = arg_5_0:findTF("usm", arg_5_0.actExtraBtn)

	setActive(arg_5_0.chapters, true)
	setActive(arg_5_0.chapterTpl, false)
	setActive(arg_5_0.escortChapters, true)
	setActive(arg_5_0.escortChapterTpl, false)
	setActive(arg_5_0.clouds, true)
	setActive(arg_5_0.resources, false)
	setActive(arg_5_0.btnSpecial, true)
	setActive(arg_5_0.scenario, false)
	setActive(arg_5_0.eliteQuota, false)
	setActive(arg_5_0.signalBtn, false)

	arg_5_0.resChapter = arg_5_0:findTF("resources", arg_5_0.topChapter)
	arg_5_0.resPanel = PlayerResource.New()

	arg_5_0.resPanel:setParent(arg_5_0.resChapter, false)

	arg_5_0.resStage = arg_5_0:findTF("resources", arg_5_0.topStage)
	arg_5_0.resPanel1 = PlayerResource.New()

	arg_5_0.resPanel1:setParent(arg_5_0.resStage, false)

	arg_5_0.levelCamIndices = 1

	local var_5_1 = GameObject.Find("LevelCamera").transform

	arg_5_0.levelCam = var_5_1:GetComponent(typeof(Camera))
	arg_5_0.uiMain = var_5_1:Find("Canvas/UIMain")

	setActive(arg_5_0.uiMain, false)

	GetOrAddComponent(arg_5_0.uiMain, typeof(Image)).color = Color.New(0, 0, 0, 0.5)
	arg_5_0.levelGrid = arg_5_0.uiMain:Find("LevelGrid")

	setActive(arg_5_0.levelGrid, true)
	RemoveComponent(arg_5_0.levelGrid, typeof(Image))

	arg_5_0.dragLayer = arg_5_0.levelGrid:Find("DragLayer") or cloneTplTo(arg_5_0.levelGrid, arg_5_0.levelGrid, "DragLayer")
	arg_5_0.dragLayer.localEulerAngles = Vector3.zero
	arg_5_0.uiCam = GameObject.Find("UICamera"):GetComponent(typeof(Camera))
	arg_5_0.frozenCount = 0
	arg_5_0.canvasGroup = arg_5_0.topPanel:GetComponent("CanvasGroup")
	arg_5_0.canvasGroup.blocksRaycasts = not arg_5_0.canvasGroup.blocksRaycasts
	arg_5_0.canvasGroup.blocksRaycasts = not arg_5_0.canvasGroup.blocksRaycasts

	arg_5_0:updateClouds()

	arg_5_0.helpPage = arg_5_0:findTF("help_page", arg_5_0.topPanel)
	arg_5_0.helpImage = arg_5_0:findTF("icon", arg_5_0.helpPage)
	arg_5_0.helpBtn = arg_5_0:findTF("help_button", arg_5_0.bottomStage)

	setActive(arg_5_0.helpPage, false)

	arg_5_0.contextData.huntingRangeVisibility = 2
	arg_5_0.mapItemTimer = {}
	arg_5_0.commanderFormationPanel = CmdLevelFormationPanel.New(arg_5_0:findTF("top/commander_panel"))

	arg_5_0.commanderFormationPanel:attach(arg_5_0)

	arg_5_0.bombPanel = arg_5_0.rightStage:Find("bomb_panel")
end

function var_0_0.updateBattleActivitys(arg_6_0, arg_6_1)
	arg_6_0.battleActivitys = arg_6_1
end

function var_0_0.updateBattleActivity(arg_7_0, arg_7_1)
	local var_7_0 = Map.New({
		id = arg_7_1
	})

	arg_7_0.battleActivity = arg_7_0.battleActivitys[1]

	local var_7_1 = var_7_0:getConfig("on_activity")

	if var_7_0:getConfig("on_activity") ~= 0 then
		for iter_7_0, iter_7_1 in ipairs(arg_7_0.battleActivitys) do
			if iter_7_1.id == var_7_1 then
				arg_7_0.battleActivity = iter_7_1

				break
			end
		end
	end
end

function var_0_0.updatePtActivity(arg_8_0, arg_8_1)
	arg_8_0.ptActivity = arg_8_1

	arg_8_0:updateActivityRes()
end

function var_0_0.updateActivityRes(arg_9_0)
	local var_9_0 = findTF(arg_9_0.ptTotal, "Text")
	local var_9_1 = findTF(arg_9_0.ptTotal, "icon/Image")

	if var_9_0 and var_9_1 and arg_9_0.ptActivity then
		setText(var_9_0, "x" .. arg_9_0.ptActivity.data1)
		GetImageSpriteFromAtlasAsync(pg.item_data_statistics[id2ItemId(tonumber(arg_9_0.ptActivity:getConfig("config_id")))].icon, "", var_9_1, true)
	end
end

function var_0_0.updateBossBattleAct(arg_10_0, arg_10_1)
	arg_10_0.bossBattleActivity = arg_10_1

	if arg_10_0.activityBossBattlePanel then
		arg_10_0.activityBossBattlePanel:update(arg_10_0.bossBattleActivity)
	end
end

function var_0_0.didEnter(arg_11_0)
	arg_11_0.openedCommanerSystem = not LOCK_COMMANDER and pg.SystemOpenMgr:GetInstance():isOpenSystem(arg_11_0.player.level, "CommandRoomMediator")

	onButton(arg_11_0, arg_11_0:findTF("back_button", arg_11_0.topStage), function()
		local var_12_0 = arg_11_0.contextData.chapterVO

		if var_12_0 and var_12_0:getDataType() == ChapterConst.TypeGuild then
			arg_11_0:emit(var_0_0.ON_BACK)

			return
		end

		arg_11_0:switchToMap()
	end, SFX_CANCEL)
	onButton(arg_11_0, arg_11_0:findTF("back_button", arg_11_0.topChapter), function()
		local var_13_0 = arg_11_0.contextData.map

		if var_13_0 and (var_13_0:isActivity() or var_13_0:isEscort()) then
			arg_11_0:emit(LevelMediator2.ON_SWITCH_NORMAL_MAP)

			return
		else
			arg_11_0:emit(var_0_0.ON_BACK)
		end
	end, SFX_CANCEL)
	onButton(arg_11_0, arg_11_0.btnSpecial, function()
		if arg_11_0:isfrozen() then
			return
		end

		arg_11_0:emit(LevelMediator2.ON_OPEN_EVENT_SCENE)
	end, SFX_PANEL)
	onButton(arg_11_0, arg_11_0.helpBtn, function()
		local var_15_0 = arg_11_0.contextData.chapterVO

		if var_15_0 then
			local var_15_1 = var_15_0:getDataType()

			if var_15_1 == ChapterConst.TypeSham then
				arg_11_0:HandleShowMsgBox({
					type = MSGBOX_TYPE_HELP,
					helps = i18n("sham_battle_help_tip")
				})
			elseif var_15_1 == ChapterConst.TypeGuild then
				arg_11_0:HandleShowMsgBox({
					type = MSGBOX_TYPE_HELP,
					helps = i18n("guild_battle_help_tip")
				})
			elseif var_15_1 == ChapterConst.TypeNone then
				if var_15_0:existCoastalGunNoMatterLiveOrDead() then
					arg_11_0:HandleShowMsgBox({
						type = MSGBOX_TYPE_HELP,
						helps = i18n("levelScene_coastalgun_help_tip")
					})
				elseif var_15_0:existOni() then
					pg.MsgboxMgr.GetInstance():ShowHelpWindow({
						helps = i18n("levelScene_sphunt_help_tip")
					})
				elseif var_15_0:isPlayingWithBombEnemy() then
					pg.MsgboxMgr.GetInstance():ShowHelpWindow({
						helps = i18n("levelScene_bomb_help_tip")
					})
				elseif pg.map_event_list[var_15_0.id] and pg.map_event_list[var_15_0.id].help_pictures and next(pg.map_event_list[var_15_0.id].help_pictures) ~= nil then
					local var_15_2 = {
						disableScroll = true,
						pageMode = true,
						defaultpage = 1,
						ImageMode = true,
						windowSize = {
							x = 836,
							y = 740
						},
						windowPos = {
							y = 15
						},
						helpSize = {
							x = 836,
							y = 660
						}
					}

					for iter_15_0, iter_15_1 in pairs(pg.map_event_list[var_15_0.id].help_pictures) do
						table.insert(var_15_2, {
							icon = {
								path = "",
								atlas = iter_15_1
							}
						})
					end

					arg_11_0:HandleShowMsgBox({
						type = MSGBOX_TYPE_HELP,
						helps = var_15_2
					})
				else
					arg_11_0:HandleShowMsgBox({
						type = MSGBOX_TYPE_HELP,
						helps = pg.gametip.help_level_ui.tip
					})
				end
			end
		end
	end, SFX_PANEL)
	onButton(arg_11_0, arg_11_0.scenario, function()
		local var_16_0

		for iter_16_0, iter_16_1 in pairs(arg_11_0.maps) do
			if iter_16_1:isUnlock() and iter_16_1:getMapType() == Map.SCENARIO then
				var_16_0 = iter_16_1.id
			end
		end

		arg_11_0:setMap(var_16_0)
	end)
	onButton(arg_11_0, arg_11_0.dailyBtn, function()
		if arg_11_0:isfrozen() then
			return
		end

		DailyLevelProxy.dailyLevelId = nil

		arg_11_0:emit(LevelMediator2.ON_DAILY_LEVEL)
	end, SFX_PANEL)
	onButton(arg_11_0, arg_11_0.militaryExerciseBtn, function()
		if arg_11_0:isfrozen() then
			return
		end

		arg_11_0:emit(LevelMediator2.ON_OPEN_MILITARYEXERCISE)
	end, SFX_PANEL)
	onButton(arg_11_0, arg_11_0.shamBtn, function()
		if arg_11_0:isfrozen() then
			return
		end

		local var_19_0, var_19_1 = pg.SystemOpenMgr:GetInstance():isOpenSystem(arg_11_0.player.level, "ShamPreCombatMediator")

		if var_19_0 then
			arg_11_0:emit(LevelMediator2.ON_OPEN_SHAM)
		else
			pg.TipsMgr:GetInstance():ShowTips(var_19_1)
		end
	end, SFX_PANEL)
	onButton(arg_11_0, arg_11_0.retreatBtn, function()
		local var_20_0 = arg_11_0.contextData.chapterVO
		local var_20_1 = "levelScene_whether_to_retreat"

		if var_20_0:existOni() then
			var_20_1 = "levelScene_oni_retreat"
		elseif var_20_0:isPlayingWithBombEnemy() then
			var_20_1 = "levelScene_bomb_retreat"
		elseif var_20_0:getPlayType() == ChapterConst.TypeTransport then
			var_20_1 = "levelScene_escort_retreat"
		end

		arg_11_0:HandleShowMsgBox({
			content = i18n(var_20_1),
			onYes = function()
				arg_11_0:emit(LevelMediator2.ON_OP, {
					type = ChapterConst.OpRetreat
				})
			end
		})
	end, SFX_UI_WEIGHANCHOR_WITHDRAW)
	onButton(arg_11_0, arg_11_0.switchBtn, function()
		local var_22_0 = arg_11_0.contextData.chapterVO
		local var_22_1 = var_22_0:getDataType()

		if var_22_1 == ChapterConst.TypeSham then
			arg_11_0:emit(LevelMediator2.ON_OPEN_SHAM_PRE_COMABT)
		elseif var_22_1 == ChapterConst.TypeNone then
			local var_22_2 = var_22_0:getNextValidIndex()

			if var_22_2 > 0 then
				arg_11_0:emit(LevelMediator2.ON_OP, {
					type = ChapterConst.OpSwitch,
					id = var_22_0.fleets[var_22_2].id
				})
			else
				pg.TipsMgr:GetInstance():ShowTips(i18n("formation_switch_failed"))
			end
		elseif var_22_1 == ChapterConst.TypeGuild then
			arg_11_0:emit(LevelMediator2.ON_OPEN_GUILD_PRE_COMABT)
		end
	end, SFX_PANEL)
	onButton(arg_11_0, arg_11_0.funcBtn, function()
		local var_23_0 = arg_11_0.contextData.chapterVO
		local var_23_1 = var_23_0:getDataType()

		if not var_23_0:inWartime() then
			pg.TipsMgr:GetInstance():ShowTips(i18n("levelScene_time_out"))

			return
		end

		local var_23_2 = var_23_0.fleet
		local var_23_3 = var_23_2.line
		local var_23_4 = var_23_0:getChapterCell(var_23_3.row, var_23_3.column)
		local var_23_5 = false

		if var_23_0:existChampion(var_23_3.row, var_23_3.column) then
			var_23_5 = true

			if chapter_skip_battle == 1 then
				arg_11_0:emit(LevelMediator2.ON_OP, {
					type = ChapterConst.OpSkipBattle,
					id = var_23_2.id
				})
			else
				arg_11_0:emit(LevelMediator2.ON_STAGE)
			end
		elseif var_23_4.attachment == ChapterConst.AttachAmbush and var_23_4.flag == 2 then
			local var_23_6

			var_23_6 = coroutine.wrap(function()
				arg_11_0:doAmbushWarning(var_23_6)
				coroutine.yield()
				arg_11_0:displayAmbushInfo(var_23_6)
				coroutine.yield()
			end)

			var_23_6()

			var_23_5 = true
		elseif Application.isEditor and (var_23_4.attachment == ChapterConst.AttachEnemy or var_23_4.attachment == ChapterConst.AttachElite or var_23_4.attachment == ChapterConst.AttachAmbush or var_23_4.attachment == ChapterConst.AttachRival or var_23_4.attachment == ChapterConst.AttachBoss) and chapter_skip_battle == 1 then
			if var_23_4.flag == 0 then
				var_23_5 = true

				arg_11_0:emit(LevelMediator2.ON_OP, {
					type = ChapterConst.OpSkipBattle,
					id = var_23_2.id
				})
			end
		elseif var_23_4.attachment == ChapterConst.AttachEnemy or var_23_4.attachment == ChapterConst.AttachElite or var_23_4.attachment == ChapterConst.AttachAmbush or var_23_4.attachment == ChapterConst.AttachBoss then
			if var_23_4.flag == 0 then
				var_23_5 = true

				arg_11_0:emit(LevelMediator2.ON_STAGE)
			end
		elseif var_23_4.attachment == ChapterConst.AttachBox then
			if var_23_4.flag == 0 then
				var_23_5 = true

				arg_11_0:emit(LevelMediator2.ON_OP, {
					type = ChapterConst.OpBox,
					id = var_23_2.id
				})
			end
		elseif var_23_4.attachment == ChapterConst.AttachSupply and var_23_4.attachmentId > 0 then
			var_23_5 = true

			local var_23_7, var_23_8 = var_23_0:getFleetAmmo(var_23_0.fleet)

			if var_23_8 < var_23_7 then
				arg_11_0:emit(LevelMediator2.ON_OP, {
					type = ChapterConst.OpSupply,
					id = var_23_2.id
				})
			else
				pg.TipsMgr:GetInstance():ShowTips(i18n("level_ammo_enough"))
			end
		elseif var_23_4.attachment == ChapterConst.AttachStory then
			var_23_5 = true

			local var_23_9 = pg.StoryMgr:GetInstance():GetStoryByName("index")
			local var_23_10 = pg.map_event_template[var_23_4.attachmentId].memory
			local var_23_11 = pg.map_event_template[var_23_4.attachmentId].gametip

			if var_23_10 == 0 then
				return
			end

			local var_23_12 = var_23_9[var_23_10]

			pg.ConnectionMgr.GetInstance():Send(11017, {
				story_id = var_23_10
			}, 11018, function(arg_25_0)
				return
			end)
			pg.StoryMgr:GetInstance():Play(var_23_12, function()
				local var_26_0 = pg.StoryMgr:GetInstance():getSelectedOptions()
				local var_26_1 = var_26_0 and (var_26_0[1] or 1) or 1

				if var_23_4.flag == 0 then
					arg_11_0:emit(LevelMediator2.ON_OP, {
						type = ChapterConst.OpStory,
						id = var_23_2.id,
						arg1 = var_26_1
					})
				end

				if var_23_11 ~= "" then
					local var_26_2

					for iter_26_0, iter_26_1 in pairs(pg.memory_template) do
						if iter_26_1.story == var_23_12 then
							var_26_2 = iter_26_1.title
						end
					end

					pg.TipsMgr:GetInstance():ShowTips(i18n(var_23_11, var_26_2))
				end
			end)
		elseif var_23_4.attachment == ChapterConst.AttachRival then
			if var_23_4.flag == 0 then
				var_23_5 = true

				if var_23_2:isValid() then
					arg_11_0:emit(LevelMediator2.ON_PVP, var_23_4.rival)
				else
					local function var_23_13()
						arg_11_0:emit(LevelMediator2.ON_OPEN_SHAM_PRE_COMABT)
					end

					arg_11_0:HandleShowMsgBox({
						modal = true,
						content = i18n("formation_reform_tip"),
						onYes = var_23_13
					})
				end
			end
		elseif var_23_4.attachment == ChapterConst.AttachAreaBoss and var_23_4.flag == 0 then
			var_23_5 = true

			arg_11_0:emit(LevelMediator2.ON_OPEN_GUILD_PRE_COMABT)
		end

		if not var_23_5 then
			if var_23_0:getRound() == ChapterConst.RoundEnemy then
				arg_11_0:emit(LevelMediator2.ON_OP, {
					type = ChapterConst.OpEnemyRound
				})
			else
				pg.TipsMgr:GetInstance():ShowTips(i18n("level_click_to_move"))
			end
		end
	end, SFX_PANEL)
	onButton(arg_11_0, arg_11_0.resetBtn, function()
		local var_28_0 = arg_11_0.contextData.chapterVO:getDataType()

		if var_28_0 == ChapterConst.TypeSham then
			if arg_11_0.contextData.chapterVO.shamResetCount >= ChapterConst.ShamResetCountLimit then
				pg.TipsMgr.GetInstance():ShowTips(i18n("sham_reset_err_limit"))

				return
			end

			if arg_11_0.contextData.chapterVO.active then
				arg_11_0:HandleShowMsgBox({
					modal = true,
					content = i18n("sham_reset_confirm"),
					onYes = function()
						arg_11_0:emit(LevelMediator2.ON_OP, {
							type = ChapterConst.OpRetreat
						})
					end
				})
			else
				arg_11_0:emit(LevelMediator2.ON_OP, {
					type = ChapterConst.OpRetreat
				})
			end
		elseif var_28_0 == ChapterConst.TypeGuild and arg_11_0.contextData.chapterVO.active then
			arg_11_0:HandleShowMsgBox({
				modal = true,
				content = i18n("sham_reset_confirm"),
				onYes = function()
					arg_11_0:emit(LevelMediator2.ON_OP, {
						type = ChapterConst.OpRetreat
					})
				end
			})
		end
	end, SFX_PANEL)
	onButton(arg_11_0, arg_11_0.normalBtn:Find("bg"), function()
		if arg_11_0:isfrozen() then
			return
		end

		arg_11_0:setMap(arg_11_0.contextData.map:getBindMap())
	end, SFX_PANEL)
	onButton(arg_11_0, arg_11_0.eliteBtn:Find("bg"), function()
		if arg_11_0:isfrozen() then
			return
		end

		if arg_11_0.contextData.map:getBindMap() == 0 then
			pg.TipsMgr:GetInstance():ShowTips(i18n("elite_disable_unusable"))

			local var_32_0 = getProxy(ChapterProxy):getUseableMaxEliteMap()

			if var_32_0 then
				arg_11_0:setMap(var_32_0.configId)
				pg.TipsMgr:GetInstance():ShowTips(i18n("elite_warp_to_latest_map"))
			end
		elseif arg_11_0.contextData.map:isEliteEnabled() then
			arg_11_0:setMap(arg_11_0.contextData.map:getBindMap())
		else
			pg.TipsMgr:GetInstance():ShowTips(i18n("elite_disable_unsatisfied"))
		end
	end, SFX_UI_WEIGHANCHOR_HARD)
	onButton(arg_11_0, arg_11_0.remasterBtn:Find("bg"), function()
		if arg_11_0:isfrozen() then
			return
		end

		arg_11_0:displayRemasterPanel()
		getProxy(ChapterProxy):setRemasterTip(false)
		SetActive(arg_11_0.remasterTipTF, false)
	end, SFX_PANEL)
	onButton(arg_11_0, arg_11_0.shamShopBtn, function()
		if arg_11_0:isfrozen() then
			return
		end

		arg_11_0:emit(LevelMediator2.ON_OPEN_SHAM_SHOP)
	end, SFX_PANEL)
	onButton(arg_11_0, arg_11_0.escortBtn, function()
		if arg_11_0:isfrozen() then
			return
		end

		local var_35_0, var_35_1 = pg.SystemOpenMgr:GetInstance():isOpenSystem(arg_11_0.player.level, "Escort")

		if not var_35_0 then
			pg.TipsMgr:GetInstance():ShowTips(var_35_1)

			return
		end

		if not arg_11_0.contextData.map:isEscort() then
			local var_35_2 = getProxy(ChapterProxy).escortMaps

			if #var_35_2 == 0 or _.any(var_35_2, function(arg_36_0)
				return arg_36_0:shouldFetch()
			end) then
				arg_11_0:emit(LevelMediator2.ON_FETCH_ESCORT)
			else
				arg_11_0:setMap(var_35_2[1].id)
			end
		end
	end, SFX_PANEL)
	onButton(arg_11_0, arg_11_0.signalBtn, function()
		if arg_11_0:isfrozen() then
			return
		end

		arg_11_0:displaySignalPanel()
	end, SFX_PANEL)

	local var_11_0 = pg.SystemOpenMgr:GetInstance():isOpenSystem(arg_11_0.player.level, "EventMediator")

	setActive(arg_11_0:findTF("lock", arg_11_0.btnSpecial), not var_11_0)
	setGray(arg_11_0.btnSpecial, not var_11_0, true)

	local var_11_1 = pg.SystemOpenMgr:GetInstance():isOpenSystem(arg_11_0.player.level, "DailyLevelMediator")

	setActive(arg_11_0:findTF("lock", arg_11_0.dailyBtn), not var_11_1)
	setGray(arg_11_0.dailyBtn, not var_11_1, true)

	local var_11_2 = pg.SystemOpenMgr:GetInstance():isOpenSystem(arg_11_0.player.level, "MilitaryExerciseMediator")

	setActive(arg_11_0:findTF("lock", arg_11_0.militaryExerciseBtn), not var_11_2)
	setGray(arg_11_0.militaryExerciseBtn, not var_11_2, true)

	if OPEN_ESCORT then
		local var_11_3 = pg.SystemOpenMgr:GetInstance():isOpenSystem(arg_11_0.player.level, "Escort")

		setActive(arg_11_0:findTF("lock", arg_11_0.escortBtn), not var_11_3)
		setGray(arg_11_0.escortBtn, not var_11_3, true)
		setActive(arg_11_0.escortBtn, true)
	else
		setActive(arg_11_0.escortBtn, false)
	end

	local var_11_4 = getProxy(ChapterProxy)
	local var_11_5 = var_11_4:getShamChapter()
	local var_11_6 = not ChapterConst.ActivateMirror and var_11_5:isOpen()

	setActive(arg_11_0.shamBtn, var_11_6)

	if var_11_6 then
		setText(arg_11_0:findTF("day", arg_11_0.shamBtn), var_11_5:getRestDays())
	end

	local var_11_7 = pg.SystemOpenMgr:GetInstance():isOpenSystem(arg_11_0.player.level, "ShamPreCombatMediator")

	setActive(arg_11_0:findTF("lock", arg_11_0.shamBtn), not var_11_7)
	setGray(arg_11_0.shamBtn, not var_11_7, true)
	arg_11_0:emit(LevelMediator2.ON_EVENT_LIST_UPDATE)

	if arg_11_0.contextData.editEliteChapter then
		local var_11_8 = arg_11_0.contextData.editEliteChapter

		arg_11_0:displayFleetEdit(var_11_8)

		arg_11_0.contextData.editEliteChapter = nil
	end

	local var_11_9 = getProxy(ContextProxy):getContextByMediator(LevelMediator2)

	for iter_11_0, iter_11_1 in ipairs(var_11_9.children) do
		function iter_11_1.onRemoved()
			arg_11_0:onSubLayerClose()
		end
	end

	if #var_11_9.children > 0 then
		arg_11_0:onSubLayerOpen()
	else
		arg_11_0:onSubLayerClose()
	end

	if not LOCK_SUBMARINE and not arg_11_0.contextData.isSwitchToChapter then
		arg_11_0:tryPlaySubGuide()
	end

	arg_11_0:triggerCommanderPanel()

	if arg_11_0.contextData.selectedChapterVO then
		arg_11_0:displayFleetSelect(arg_11_0.contextData.selectedChapterVO)
	end

	if var_11_4:ifShowRemasterTip() then
		SetActive(arg_11_0.remasterTipTF, true)
	else
		SetActive(arg_11_0.remasterTipTF, false)
	end
end

function var_0_0.tryPlaySubGuide(arg_39_0)
	local var_39_0 = false

	if arg_39_0.subRefreshCount > 0 and arg_39_0.player.level >= 20 then
		local var_39_1 = getProxy(ChapterProxy)
		local var_39_2 = var_39_1:getChapterById(304)

		if not pg.StoryMgr:GetInstance():IsPlayed("NG001") and var_39_2:isClear() then
			if var_39_1:getActiveChapter() then
				arg_39_0:emit(LevelMediator2.ON_OP, {
					type = ChapterConst.OpRetreat
				})
			end

			if arg_39_0.contextData.map:isActivity() then
				arg_39_0:emit(LevelMediator2.ON_SWITCH_NORMAL_MAP)
			end

			var_39_0 = true

			pg.StoryMgr:GetInstance():PlayGuide("NG001")
		end
	end

	if not var_39_0 and not pg.StoryMgr:GetInstance():IsPlayed("NG002") then
		local var_39_3 = getProxy(TaskProxy):getTaskById(10302)
		local var_39_4 = getProxy(FleetProxy):getFleetById(11)

		if var_39_3 and var_39_3:isFinish() and not var_39_3:isReceive() and var_39_4:isEmpty() then
			if getProxy(ChapterProxy):getActiveChapter() then
				arg_39_0:switchToMap()
			end

			local var_39_5 = _.any(getProxy(BayProxy):getShips(), function(arg_40_0)
				return arg_40_0 and arg_40_0.configId == 308031
			end)

			pg.StoryMgr:GetInstance():PlayGuide("NG002", var_39_5 and {
				2
			} or {
				2,
				1
			})

			local var_39_6 = true
		end
	end
end

function var_0_0.onBackPressed(arg_41_0)
	if arg_41_0:isfrozen() or isActive(arg_41_0.ambushInfo) then
		return
	end

	playSoundEffect(SFX_CANCEL)

	local var_41_0 = {
		strategyPanel = "hideStrategyInfo",
		levelInfoPanel = "hideChapterPanel",
		remasterPanel = "hideRemasterPanel",
		signalPanel = "hideSignalPanel",
		levelFleetPanel = "hideFleetSelect",
		repairPanel = "hideRepairWindow"
	}

	for iter_41_0, iter_41_1 in pairs(var_41_0) do
		if arg_41_0[iter_41_0] and arg_41_0[iter_41_0]._go and isActive(arg_41_0[iter_41_0]._go) then
			arg_41_0[iter_41_1](arg_41_0)

			return
		end
	end

	if isActive(arg_41_0.fleetEdit) then
		arg_41_0:hideFleetEdit()

		return
	end

	if isActive(arg_41_0.helpPage) then
		setActive(arg_41_0.helpPage, false)

		return
	end

	local var_41_1 = arg_41_0.contextData.chapterVO

	if var_41_1 and var_41_1:getDataType() ~= ChapterConst.TypeGuild then
		arg_41_0:switchToMap()

		return
	end

	triggerButton(arg_41_0:findTF("back_button", arg_41_0.topChapter))
end

function var_0_0.selectMap(arg_42_0, arg_42_1)
	local var_42_0 = arg_42_0.contextData.mapIdx

	if not var_42_0 then
		if Map.lastMap and arg_42_1[Map.lastMap] then
			var_42_0 = Map.lastMap
		else
			for iter_42_0, iter_42_1 in pairs(arg_42_1) do
				if iter_42_1:isUnlock() and iter_42_1:getMapType() == Map.SCENARIO then
					var_42_0 = iter_42_1.id
				end
			end
		end
	end

	return var_42_0
end

function var_0_0.setMaps(arg_43_0, arg_43_1)
	arg_43_0.maps = arg_43_1

	arg_43_0:initMapBtn(arg_43_0.btnPrev, -1)
	arg_43_0:initMapBtn(arg_43_0.btnNext, 1)
	arg_43_0:setMap(arg_43_0:selectMap(arg_43_1))
end

function var_0_0.setShipGroups(arg_44_0, arg_44_1)
	arg_44_0.shipGroups = arg_44_1
end

function var_0_0.setShips(arg_45_0, arg_45_1)
	arg_45_0.shipVOs = arg_45_1
end

function var_0_0.updateRes(arg_46_0, arg_46_1)
	arg_46_0.resPanel:setResources(arg_46_1)
	arg_46_0.resPanel1:setResources(arg_46_1)

	arg_46_0.player = arg_46_1
end

function var_0_0.setEliteQuota(arg_47_0, arg_47_1, arg_47_2)
	local var_47_0 = arg_47_2 - arg_47_1
	local var_47_1 = arg_47_0:findTF("bg/Text", arg_47_0.eliteQuota):GetComponent(typeof(Text))

	if arg_47_1 == arg_47_2 then
		var_47_1.color = Color.red
	else
		var_47_1.color = Color.New(0.47, 0.89, 0.27)
	end

	var_47_1.text = var_47_0 .. "/" .. arg_47_2
end

function var_0_0.updateSubInfo(arg_48_0, arg_48_1, arg_48_2)
	arg_48_0.subRefreshCount = arg_48_1
	arg_48_0.subProgress = arg_48_2

	setText(arg_48_0.signalBtn:Find("nums"), arg_48_0.subRefreshCount)
end

function var_0_0.updateLastFleet(arg_49_0, arg_49_1)
	arg_49_0.lastFleetIndex = arg_49_1
end

function var_0_0.updateEvent(arg_50_0, arg_50_1)
	local var_50_0 = arg_50_0:findTF("tip", arg_50_0.btnSpecial)

	setActive(var_50_0, arg_50_1:hasFinishState())
end

function var_0_0.updateFleet(arg_51_0, arg_51_1)
	arg_51_0.fleets = arg_51_1
end

function var_0_0.updateChapterVO(arg_52_0, arg_52_1, arg_52_2)
	local var_52_0 = arg_52_1:getDataType()

	if var_52_0 == ChapterConst.TypeNone then
		local var_52_1 = arg_52_1:getConfig("map")
		local var_52_2 = arg_52_0.maps[var_52_1]
		local var_52_3 = arg_52_0.maps[var_52_1 - 1]

		var_52_2:updateChapter(arg_52_1)
		var_52_2:updateChapters(var_52_3)

		if not arg_52_0.contextData.chapterVO then
			if arg_52_0.contextData.mapIdx == var_52_1 then
				arg_52_0:updateMapItems()
			end

			if arg_52_0.signalPanel and isActive(arg_52_0.signalPanel._tf) then
				arg_52_0.signalPanel:flush()
			end
		end
	end

	if arg_52_0.contextData.chapterVO and arg_52_0.contextData.chapterVO:getDataType() == var_52_0 and arg_52_0.contextData.chapterVO.id == arg_52_1.id and arg_52_1.active then
		arg_52_0:setChapter(arg_52_1)

		local var_52_4 = false

		if arg_52_2 < 0 or bit.band(arg_52_2, ChapterConst.DirtyFleet) > 0 then
			arg_52_0:updateStageFleet()
			arg_52_0:updateAmbushRate(arg_52_1.fleet.line, true)
			arg_52_0:updateFleetBuff()

			if arg_52_0.grid then
				arg_52_0.grid:clearFleets()
				arg_52_0.grid:initFleets()

				var_52_4 = true
			end
		end

		if (arg_52_2 < 0 or bit.band(arg_52_2, ChapterConst.DirtyChampion) > 0) and arg_52_0.grid then
			arg_52_0.grid:updateFleets()
			arg_52_0.grid:clearChampions()
			arg_52_0.grid:initChampions()

			var_52_4 = true
		end

		if arg_52_2 < 0 or bit.band(arg_52_2, ChapterConst.DirtyAchieve) > 0 then
			arg_52_0:updateStageAchieve()
		end

		if arg_52_2 < 0 or bit.band(arg_52_2, ChapterConst.DirtyAttachment) > 0 then
			arg_52_0:updateAmbushRate(arg_52_1.fleet.line, true)

			if var_52_0 == ChapterConst.TypeSham then
				arg_52_0:updateShamProgress()
			end

			if arg_52_0.grid then
				if not (arg_52_2 < 0) and not (bit.band(arg_52_2, ChapterConst.DirtyFleet) > 0) then
					arg_52_0.grid:updateFleet(arg_52_1.findex)
				end

				arg_52_0.grid:updateAttachments()

				if arg_52_2 < 0 or bit.band(arg_52_2, ChapterConst.DirtyAutoAction) > 0 then
					arg_52_0.grid:updateQuadCells(ChapterConst.QuadStateNormal)
				else
					var_52_4 = true
				end
			end
		end

		if arg_52_2 < 0 or bit.band(arg_52_2, ChapterConst.DirtyStrategy) > 0 then
			arg_52_0:updateStageStrategy()
			arg_52_0:updateFleetBuff()
			arg_52_0:updateStageBarrier()
		end

		if arg_52_2 < 0 or bit.band(arg_52_2, ChapterConst.DirtyAutoAction) > 0 then
			arg_52_0:tryAutoAction()
		elseif var_52_4 then
			arg_52_0.grid:updateQuadCells(ChapterConst.QuadStateNormal)
		end
	end
end

function var_0_0.updateClouds(arg_53_0)
	arg_53_0.cloudRTFs = {}
	arg_53_0.cloudRects = {}
	arg_53_0.cloudTimer = {}

	for iter_53_0 = 1, 6 do
		local var_53_0 = arg_53_0:findTF("cloud_" .. iter_53_0, arg_53_0.clouds)
		local var_53_1 = rtf(var_53_0)

		table.insert(arg_53_0.cloudRTFs, var_53_1)
		table.insert(arg_53_0.cloudRects, var_53_1.rect.width)
	end

	arg_53_0:initCloudsPos()

	for iter_53_1, iter_53_2 in ipairs(arg_53_0.cloudRTFs) do
		local var_53_2 = arg_53_0.cloudRects[iter_53_1]
		local var_53_3 = arg_53_0.initPositions[iter_53_1] or Vector2(0, 0)
		local var_53_4 = 30 - var_53_3.y / 20
		local var_53_5 = (arg_53_0.mapWidth + var_53_2) / var_53_4
		local var_53_6

		var_53_6 = LeanTween.moveX(iter_53_2, arg_53_0.mapWidth, var_53_5):setRepeat(-1):setOnCompleteOnRepeat(true):setOnComplete(System.Action(function()
			var_53_2 = arg_53_0.cloudRects[iter_53_1]
			iter_53_2.anchoredPosition = Vector2(-var_53_2, var_53_3.y)

			var_53_6:setFrom(-var_53_2):setTime((arg_53_0.mapWidth + var_53_2) / var_53_4)
		end))
		var_53_6.passed = math.random() * var_53_5
		arg_53_0.cloudTimer[iter_53_1] = var_53_6.uniqueId
	end
end

function var_0_0.updateCouldAnimator(arg_55_0)
	if arg_55_0.contextData.map:getConfig("animtor") == 1 then
		local var_55_0 = arg_55_0.contextData.map:getConfig("ani_name")

		if arg_55_0.tornadoTF and arg_55_0.aniName ~= var_55_0 then
			arg_55_0:destroyCloudAnimator()
		end

		local function var_55_1()
			arg_55_0.tornadoTF.transform.localScale = Vector3(arg_55_0.tornadoTF.transform.parent.rect.width / arg_55_0.tornadoTF.transform.rect.width, arg_55_0.tornadoTF.transform.parent.rect.height / arg_55_0.tornadoTF.transform.rect.height, 1)
		end

		if IsNil(arg_55_0.tornadoTF) then
			if arg_55_0.animtorLoading then
				return
			end

			arg_55_0.animtorLoading = var_55_0

			PoolMgr.GetInstance():GetUI(var_55_0, true, function(arg_57_0)
				if not arg_55_0.contextData then
					return
				end

				if arg_55_0.animtorLoading ~= arg_55_0.contextData.map:getConfig("ani_name") then
					arg_55_0.animtorLoading = nil

					return
				end

				arg_55_0.animtorLoading = nil

				local var_57_0 = arg_55_0.contextData.map:getConfig("animtor")

				arg_57_0:SetActive(var_57_0 == 1 and not arg_55_0.isSubLayerOpen)

				arg_55_0.tornadoTF = arg_57_0

				setParent(arg_57_0, arg_55_0:findTF("map"))
				tf(arg_55_0.tornadoTF):SetSiblingIndex(1)

				arg_55_0.aniName = var_55_0

				var_55_1()
			end)
		else
			setParent(arg_55_0.tornadoTF, arg_55_0:findTF("map"))
			tf(arg_55_0.tornadoTF):SetSiblingIndex(1)
			setActive(arg_55_0.tornadoTF, true)
			var_55_1()
		end
	elseif not IsNil(arg_55_0.tornadoTF) then
		setActive(arg_55_0.tornadoTF, false)
	end
end

function var_0_0.updateActivityBtns(arg_58_0)
	local var_58_0 = arg_58_0.contextData.map:isActivity()
	local var_58_1 = arg_58_0.contextData.map:isRemaster()
	local var_58_2 = arg_58_0.contextData.map:getConfig("type")
	local var_58_3 = arg_58_0.battleActivity and not arg_58_0.battleActivity:isEnd()

	setActive(arg_58_0.activityBtn, not var_58_0 and var_58_3)

	if arg_58_0.contextData.map:isEscort() then
		setActive(arg_58_0.activityBtn, false)
	end

	local var_58_4 = getProxy(ChapterProxy)
	local var_58_5 = var_58_4:getChapterById(304)

	if LOCK_SOS then
		setActive(arg_58_0.signalBtn, false)
	else
		setActive(arg_58_0.signalBtn, var_58_5 and var_58_5:isClear() and (var_58_2 == Map.SCENARIO or var_58_2 == Map.ELITE))
	end

	local var_58_6 = false
	local var_58_7 = ActivityLevelConst.hasExtraMap(arg_58_0.maps)
	local var_58_8

	if var_58_7 then
		var_58_6 = _.any(arg_58_0.battleActivitys or {}, function(arg_59_0)
			if arg_59_0.id == var_58_7:getConfig("on_activity") then
				var_58_8 = arg_59_0:getConfig("type")
			end

			return arg_59_0.id == var_58_7:getConfig("on_activity")
		end)
	end

	local var_58_9 = var_58_6 and var_58_2 == Map.ACT_EXTRA
	local var_58_10 = arg_58_0.contextData.map:existHardMap()
	local var_58_11 = ActivityLevelConst.getMapsByActivityType(arg_58_0.maps, var_58_8)
	local var_58_12 = ActivityLevelConst.isClearMaps(var_58_11, Map.ACTIVITY_EASY)
	local var_58_13 = ActivityLevelConst.isClearMaps(var_58_11, Map.ACTIVITY_HARD)

	setActive(arg_58_0.actExtraBtn.parent, var_58_6 and var_58_0 and not var_58_9 and not var_58_1)
	setActive(arg_58_0.actEliteBtn.parent, var_58_10 and (var_58_2 == Map.ACTIVITY_EASY and (var_58_3 or var_58_1) or var_58_0 and var_58_9))
	setActive(arg_58_0.actNormalBtn.parent, var_58_2 == Map.ACTIVITY_HARD and (var_58_3 or var_58_1) or var_58_0 and var_58_9)
	setActive(arg_58_0.actExtraRank, var_58_0 and var_58_9)
	setActive(arg_58_0.ticketTxt.parent, var_58_1)

	if var_58_1 then
		setText(arg_58_0.ticketTxt, var_58_4.remasterTickets .. " / " .. pg.gameset.reactivity_ticket_max.key_value)
	end

	if var_58_0 then
		setActive(arg_58_0.eliteQuota, false)
		arg_58_0:updateActivityRes()
	end

	setActive(tf(arg_58_0.ptTotalTxt.gameObject).parent, not LOCK_PT_VALUE and arg_58_0.ptActivity and not arg_58_0.ptActivity:isEnd() and isActivityMap)

	if ActivityConst.BATTLE_MAP_TYPE == Map.SINGLE_MAP then
		setActive(arg_58_0.ptTotal, false)
		setActive(arg_58_0.actExchangeShopBtn, false)
		setActive(arg_58_0.mirrorBtn, false)
		setActive(arg_58_0.eventContainer, true)
	elseif ActivityConst.BATTLE_MAP_TYPE == Map.MUTIL_MAP then
		setActive(arg_58_0.ptTotal, not ActivityConst.HIDE_PT_PANELS and arg_58_0.ptActivity and not arg_58_0.ptActivity:isEnd() and var_58_0 and not var_58_1)
		setActive(arg_58_0.actExchangeShopBtn, var_58_0 and not ActivityConst.HIDE_PT_PANELS and var_58_3)
		setActive(arg_58_0.mirrorBtn, false)
		setActive(arg_58_0.eventContainer, not var_58_0)
	end

	if LOCK_PT_VALUE then
		setActive(tf(arg_58_0.ptTotalTxt.gameObject).parent, false)
	end

	local var_58_14 = var_58_10 and var_58_13 or not var_58_10 and var_58_12

	if var_58_6 and var_58_0 and not var_58_9 and var_58_14 then
		setActive(arg_58_0.actExtraBtnAnim, true)
	else
		setActive(arg_58_0.actExtraBtnAnim, false)
	end

	arg_58_0:updateCountDown()
	arg_58_0:registerActBtn()

	if var_58_0 and not var_58_9 then
		Map.lastMapForActivity = arg_58_0.contextData.mapIdx
	end
end

function var_0_0.updateBossBattleMsg(arg_60_0, arg_60_1)
	if arg_60_0.activityBossBattlePanel then
		arg_60_0.activityBossBattlePanel:updateMsg(arg_60_1)
	end
end

function var_0_0.updateCountDown(arg_61_0)
	if arg_61_0.newChapterCDTimer then
		arg_61_0.newChapterCDTimer:Stop()

		arg_61_0.newChapterCDTimer = nil
	end

	local var_61_0 = 0

	if arg_61_0.contextData.map:isRemaster() then
		local var_61_1 = getProxy(ChapterProxy)

		if arg_61_0.contextData.map.remasterId == var_61_1:getActiveRemaster() then
			var_61_0 = var_61_1.remasterTime - pg.TimeMgr.GetInstance():GetServerTime()
			var_61_0 = math.max(var_61_0, 0)
		end

		setActive(arg_61_0.countDown, true)
		setText(arg_61_0.countDown:Find("title"), i18n(var_61_0 > 0 and "levelScene_chapter_open_count_down" or "levelScene_chapter_not_open"))
	elseif arg_61_0.contextData.map:isActivity() then
		local var_61_2 = getProxy(ActivityProxy)
		local var_61_3 = pg.TimeMgr.GetInstance()

		_.each(pg.chapter_template.all, function(arg_62_0)
			local var_62_0 = pg.chapter_template[arg_62_0]
			local var_62_1 = pg.expedition_data_by_map[var_62_0.map]

			if var_62_1.type == Map.ACTIVITY_HARD or var_62_1.type == Map.ACTIVITY_HARD then
				local var_62_2 = pg.activity_template[var_62_0.act_id]

				if var_62_2 and var_62_2.time and #var_62_2.time == 3 then
					local var_62_3 = var_61_3:parseTimeFromConfig(var_62_2.time[2]) - var_61_3:GetServerTime()

					if var_62_3 > 0 then
						if var_61_0 == 0 then
							var_61_0 = var_62_3
						else
							var_61_0 = math.min(var_61_0, var_62_3)
						end
					end
				end
			end
		end)
		setActive(arg_61_0.countDown, var_61_0 > 0)
		setText(arg_61_0.countDown:Find("title"), i18n("levelScene_new_chapter_coming"))
	else
		setActive(arg_61_0.countDown, false)
	end

	if var_61_0 > 0 then
		setText(arg_61_0.countDown:Find("time"), pg.TimeMgr.GetInstance():DescCDTime(var_61_0))

		arg_61_0.newChapterCDTimer = Timer.New(function()
			var_61_0 = var_61_0 - 1

			if var_61_0 <= 0 then
				arg_61_0:updateCountDown()

				if not arg_61_0.contextData.chapterVO then
					local var_63_0 = getProxy(ChapterProxy):getMaps()

					arg_61_0:setMaps(var_63_0)
					arg_61_0:setMap(arg_61_0.contextData.mapIdx)
				end
			else
				setText(arg_61_0.countDown:Find("time"), pg.TimeMgr.GetInstance():DescCDTime(var_61_0))
			end
		end, 1, -1)

		arg_61_0.newChapterCDTimer:Start()
	else
		setText(arg_61_0.countDown:Find("time"), "")
	end
end

function var_0_0.updateEscortInfo(arg_64_0)
	local var_64_0 = arg_64_0.contextData.map

	setActive(arg_64_0.escortBar, var_64_0:isEscort())
	setActive(arg_64_0.mapHelpBtn, var_64_0:isEscort())

	if var_64_0:isEscort() then
		local var_64_1 = getProxy(ChapterProxy)
		local var_64_2 = var_64_1:getMaxEscortChallengeTimes()

		setText(arg_64_0.escortBar:Find("times/text"), var_64_2 - var_64_1.escortChallengeTimes .. "/" .. var_64_2)
		onButton(arg_64_0, arg_64_0.mapHelpBtn, function()
			arg_64_0:HandleShowMsgBox({
				type = MSGBOX_TYPE_HELP,
				helps = i18n("levelScene_escort_help_tip")
			})
		end, SFX_PANEL)
	end
end

function var_0_0.registerActBtn(arg_66_0)
	if arg_66_0.isRegisterBtn then
		return
	end

	arg_66_0.isRegisterBtn = true

	onButton(arg_66_0, arg_66_0.actExtraRank, function()
		if arg_66_0:isfrozen() then
			return
		end

		arg_66_0:emit(LevelMediator2.ON_EXTRA_RANK)
	end, SFX_PANEL)
	onButton(arg_66_0, arg_66_0.actExtraBtn, function()
		if arg_66_0:isfrozen() then
			return
		end

		arg_66_0:emit(LevelMediator2.ON_ENTER_EXTRA_CHAPTER)
	end, SFX_PANEL)
	onButton(arg_66_0, arg_66_0.activityBtn, function()
		if arg_66_0:isfrozen() then
			return
		end

		arg_66_0:emit(LevelMediator2.ON_ACTIVITY_MAP)
	end, SFX_UI_CLICK)
	onButton(arg_66_0, arg_66_0.actExchangeShopBtn, function()
		if arg_66_0:isfrozen() then
			return
		end

		arg_66_0:emit(LevelMediator2.GO_ACT_SHOP)
	end, SFX_UI_CLICK)
	onButton(arg_66_0, arg_66_0.mirrorBtn, function()
		if arg_66_0:isfrozen() then
			return
		end

		local var_71_0, var_71_1 = pg.SystemOpenMgr:GetInstance():isOpenSystem(arg_66_0.player.level, "ShamPreCombatMediator")

		if var_71_0 then
			arg_66_0:emit(LevelMediator2.ON_OPEN_SHAM)
		else
			pg.TipsMgr:GetInstance():ShowTips(var_71_1)
		end
	end, SFX_UI_CLICK)

	local function var_66_0()
		local var_72_0

		for iter_72_0, iter_72_1 in pairs(arg_66_0.maps) do
			local var_72_1 = iter_72_1:getActiveChapter()

			if var_72_1 then
				var_72_0 = var_72_1:getConfig("name")

				break
			end
		end

		if var_72_0 then
			arg_66_0:HandleShowMsgBox({
				modal = true,
				hideNo = true,
				content = i18n("activity_level_inwarime_tip", var_72_0)
			})

			return true
		end

		return false
	end

	local function var_66_1(arg_73_0, arg_73_1)
		local var_73_0 = ActivityLevelConst.getMapsByType(arg_66_0.maps, arg_73_0, arg_73_1)[1]

		if var_73_0 then
			local var_73_1 = arg_66_0.maps[var_73_0.id - 1]

			if var_73_1 and not var_73_1:isClearForActivity() then
				return false
			end
		end

		return true
	end

	onButton(arg_66_0, arg_66_0.actEliteBtn, function()
		if arg_66_0:isfrozen() then
			return
		end

		local var_74_0 = arg_66_0.contextData.map

		if var_74_0:isRemaster() then
			local var_74_1 = var_74_0:getBindMap()
			local var_74_2 = arg_66_0.maps[var_74_1 - 1]

			if var_74_2 and not var_74_2:isClearForActivity() then
				pg.TipsMgr:GetInstance():ShowTips(i18n("battle_levelScene_lock"))

				return
			end

			arg_66_0:setMap(var_74_0:getBindMap())

			return
		end

		if var_66_0() then
			return
		end

		if not var_66_1(Map.ACTIVITY_HARD, arg_66_0.battleActivity.id) then
			pg.TipsMgr:GetInstance():ShowTips(i18n("battle_levelScene_lock"))

			return
		end

		arg_66_0:emit(LevelMediator2.ON_SWITCH_ACT_MAP, arg_66_0.battleActivity.id, Map.ACTIVITY_HARD)
	end, SFX_PANEL)
	onButton(arg_66_0, arg_66_0.actNormalBtn, function()
		if arg_66_0:isfrozen() then
			return
		end

		local var_75_0 = arg_66_0.contextData.map

		if var_75_0:isRemaster() then
			arg_66_0:setMap(var_75_0:getBindMap())

			return
		end

		if var_66_0() then
			return
		end

		if not var_66_1(Map.ACTIVITY_EASY, arg_66_0.battleActivity.id) then
			pg.TipsMgr:GetInstance():ShowTips(i18n("battle_levelScene_lock"))

			return
		end

		arg_66_0:emit(LevelMediator2.ON_SWITCH_ACT_MAP, arg_66_0.battleActivity.id, Map.ACTIVITY_EASY)
	end, SFX_PANEL)
end

function var_0_0.destroyCloudAnimator(arg_76_0)
	if not IsNil(arg_76_0.tornadoTF) then
		arg_76_0.tornadoTF.transform.localScale = Vector3.one

		PoolMgr.GetInstance():ReturnUI(arg_76_0.aniName, arg_76_0.tornadoTF)

		arg_76_0.tornadoTF = nil
	end
end

function var_0_0.initCloudsPos(arg_77_0, arg_77_1)
	arg_77_0.initPositions = {}

	local var_77_0 = arg_77_1 or 1
	local var_77_1 = pg.expedition_data_by_map[var_77_0].clouds_pos

	for iter_77_0, iter_77_1 in ipairs(arg_77_0.cloudRTFs) do
		local var_77_2 = var_77_1[iter_77_0]

		if var_77_2 then
			iter_77_1.anchoredPosition = Vector2(var_77_2[1], var_77_2[2])

			table.insert(arg_77_0.initPositions, iter_77_1.anchoredPosition)
		else
			setActive(iter_77_1, false)
		end
	end
end

function var_0_0.initMapBtn(arg_78_0, arg_78_1, arg_78_2)
	onButton(arg_78_0, arg_78_1, function()
		if arg_78_0:isfrozen() then
			return
		end

		local var_79_0 = arg_78_0.contextData.mapIdx + arg_78_2
		local var_79_1 = arg_78_0.maps[var_79_0]

		if var_79_1 then
			local var_79_2 = var_79_1:getMapType()

			if var_79_2 == Map.ELITE and not var_79_1:isEliteEnabled() then
				var_79_1 = arg_78_0.maps[var_79_1:getBindMap()]
				var_79_0 = var_79_1.id

				pg.TipsMgr:GetInstance():ShowTips(i18n("elite_disable_unusable"))
			end

			if var_79_2 == Map.ACTIVITY_EASY or var_79_2 == Map.ACTIVITY_HARD then
				local var_79_3 = arg_78_0.maps[var_79_0 - 1]

				if var_79_3 and not var_79_3:isClearForActivity() then
					pg.TipsMgr:GetInstance():ShowTips(i18n("levelScene_map_lock"))

					return
				elseif not var_79_1:isUnlock() then
					pg.TipsMgr:GetInstance():ShowTips(i18n("battle_levelScene_lock_1"))

					return
				end
			end

			if not var_79_1:isUnlock() then
				local var_79_4 = i18n("levelScene_map_lock")
				local var_79_5 = arg_78_0.maps[var_79_0 - 1]

				if var_79_5 and var_79_5:isClear() then
					var_79_4 = i18n("levelScene_chapter_unlock_tip", var_79_1:getConfig("level_limit"))
				end

				pg.TipsMgr:GetInstance():ShowTips(var_79_4)

				return
			end

			arg_78_0:setMap(var_79_0)
		end
	end, SFX_PANEL)
end

function var_0_0.setMap(arg_80_0, arg_80_1)
	arg_80_0.contextData.mapIdx = arg_80_1
	arg_80_0.contextData.map = arg_80_0.maps[arg_80_1]

	assert(arg_80_0.contextData.map, "map cannot be nil" .. arg_80_1)
	arg_80_0:updateBattleActivity(arg_80_1)
	arg_80_0:updateMap()
	arg_80_0:tryPlayMapStory()
end

function var_0_0.updateMap(arg_81_0)
	local var_81_0 = arg_81_0.contextData.map

	playBGM(var_81_0:getConfig("bgm"))

	local var_81_1 = var_81_0:getConfig("bg")

	if var_81_1 and #var_81_1 > 0 then
		GetSpriteFromAtlasAsync("levelmap/" .. var_81_1, "", function(arg_82_0)
			if not IsNil(arg_81_0.map) and var_81_0 == arg_81_0.contextData.map then
				setImageSprite(arg_81_0.map, arg_82_0, true)

				arg_81_0.float.sizeDelta = arg_81_0.map.sizeDelta
				arg_81_0.float.localPosition = arg_81_0.map.localPosition
			end
		end)

		GetComponent(arg_81_0.map, "Image").enabled = true
	else
		setImageSprite(arg_81_0.map, nil)
		arg_81_0:updateCouldAnimator()
	end

	local var_81_2 = arg_81_0.maps[var_81_0.id - 1]
	local var_81_3 = arg_81_0.maps[var_81_0.id + 1]

	setActive(arg_81_0.btnPrev, var_81_2)
	setActive(arg_81_0.btnNext, var_81_3)

	local var_81_4 = Color.New(0.5, 0.5, 0.5, 1)

	setImageColor(arg_81_0.btnPrevCol, var_81_2 and var_81_2:isUnlock() and Color.white or var_81_4)
	setImageColor(arg_81_0.btnNextCol, var_81_3 and var_81_3:isUnlock() and Color.white or var_81_4)

	local var_81_5 = string.split(var_81_0:getConfig("name"), "||")

	setText(arg_81_0.chapterName, var_81_5[1])

	if var_81_0:isEscort() then
		clearImageSprite(arg_81_0.chapterNoTitle, nil)
	else
		local var_81_6 = var_81_0:getMapTitleNumber()

		setImageSprite(arg_81_0.chapterNoTitle, GetSpriteFromAtlas("chapterno", "chapter" .. var_81_6), true)
	end

	setActive(arg_81_0.topChapter:Find("type_chapter"), not var_81_0:isEscort())
	setActive(arg_81_0.topChapter:Find("type_escort"), var_81_0:isEscort())
	arg_81_0:updateEscortInfo()

	local var_81_7 = arg_81_0.contextData.chapterVO

	if not var_81_7 or not var_81_7.active then
		arg_81_0:updateMapItems()
		arg_81_0:switchDifficulty()
		arg_81_0:updateActivityBtns()
		arg_81_0:updateCouldAnimator()
	end

	if arg_81_0.contextData.openChapterId then
		local var_81_8 = arg_81_0.chapterTFsById[arg_81_0.contextData.openChapterId]

		if var_81_8 then
			local var_81_9 = var_81_8:Find("main")
			local var_81_10 = var_81_8:Find("sub")

			triggerButton(isActive(var_81_9) and var_81_9 or var_81_10)
		end

		arg_81_0.contextData.openChapterId = nil
	end
end

function var_0_0.updateMapItems(arg_83_0)
	for iter_83_0 = 1, arg_83_0.UIFXList.childCount do
		local var_83_0 = arg_83_0.UIFXList:GetChild(iter_83_0 - 1)

		if var_83_0 then
			setActive(var_83_0, false)
		end
	end

	local var_83_1 = arg_83_0.contextData.map
	local var_83_2 = var_83_1:getConfig("cloud_suffix")

	if var_83_2 == "" then
		setActive(arg_83_0.clouds, false)
	else
		setActive(arg_83_0.clouds, true)

		for iter_83_1, iter_83_2 in ipairs(var_83_1:getConfig("clouds_pos")) do
			local var_83_3 = arg_83_0.cloudRTFs[iter_83_1]
			local var_83_4 = var_83_3:GetComponent(typeof(Image))

			var_83_4.enabled = false

			GetSpriteFromAtlasAsync("clouds/cloud_" .. iter_83_1 .. "_" .. var_83_2, "", function(arg_84_0)
				if not arg_83_0.exited and not IsNil(var_83_4) and var_83_1 == arg_83_0.contextData.map then
					var_83_4.enabled = true
					var_83_4.sprite = arg_84_0

					var_83_4:SetNativeSize()

					arg_83_0.cloudRects[iter_83_1] = var_83_3.rect.width
				end
			end)
		end
	end

	setActive(arg_83_0.chapters, false)
	setActive(arg_83_0.escortChapters, false)

	if var_83_1:isEscort() then
		setActive(arg_83_0.escortChapters, true)

		local var_83_5 = getProxy(ChapterProxy)
		local var_83_6 = _.detect(var_83_5.escortMaps, function(arg_85_0)
			return arg_85_0.id == var_83_1.id
		end).chapters
		local var_83_7 = UIItemList.New(arg_83_0.escortChapters, arg_83_0.escortChapterTpl)

		var_83_7:make(function(arg_86_0, arg_86_1, arg_86_2)
			if arg_86_0 == UIItemList.EventUpdate then
				local var_86_0 = var_83_6[arg_86_1 + 1]

				arg_83_0:updateEscortItem(arg_86_2, var_86_0.escortId, var_86_0.chapter)
			end
		end)
		var_83_7:align(#var_83_6)
	else
		setActive(arg_83_0.chapters, true)

		arg_83_0.chapterTFsById = {}

		local var_83_8 = Chapter.bindConfigTable()
		local var_83_9 = {}

		_.each(var_83_8.all, function(arg_87_0)
			local var_87_0 = var_83_1:getChapter(arg_87_0)

			if var_87_0 and var_87_0:getConfig("map") == var_83_1.id and var_87_0:isValid() then
				table.insert(var_83_9, var_87_0)
			end
		end)

		local var_83_10 = UIItemList.New(arg_83_0.chapters, arg_83_0.chapterTpl)

		var_83_10:make(function(arg_88_0, arg_88_1, arg_88_2)
			if arg_88_0 == UIItemList.EventUpdate then
				local var_88_0 = var_83_9[arg_88_1 + 1]

				arg_83_0:updateMapItem(arg_88_2, var_88_0)

				arg_88_2.name = "Chapter_" .. var_88_0.id
				arg_83_0.chapterTFsById[var_88_0.id] = arg_88_2
			elseif arg_88_0 == UIItemList.EventExcess and arg_83_0.mapItemTimer[arg_88_2] then
				arg_83_0.mapItemTimer[arg_88_2]:Stop()

				arg_83_0.mapItemTimer[arg_88_2] = nil
			end
		end)
		var_83_10:align(#var_83_9)
	end
end

function var_0_0.updateEscortItem(arg_89_0, arg_89_1, arg_89_2, arg_89_3)
	local var_89_0 = pg.escort_template[arg_89_2]

	assert(var_89_0, "escort template not exist: " .. arg_89_2)

	local var_89_1 = getProxy(ChapterProxy):getActiveChapter()

	arg_89_1.name = "chapter_" .. arg_89_3.id
	arg_89_1.anchoredPosition = Vector2(arg_89_0.escortChapters.rect.width * tonumber(var_89_0.pos_x), arg_89_0.escortChapters.rect.height * tonumber(var_89_0.pos_y))

	local var_89_2 = arg_89_1:Find("fighting")
	local var_89_3 = var_89_1 and var_89_1.id == arg_89_3.id

	setActive(var_89_2, var_89_3)
	arg_89_0:DeleteTween("fighting" .. arg_89_3.id)

	if var_89_3 then
		setImageAlpha(var_89_2, 1)
		arg_89_0:RecordTween("fighting" .. arg_89_3.id, LeanTween.alpha(var_89_2, 0, 0.5):setEase(LeanTweenType.easeInOutSine):setLoopPingPong().uniqueId)
	end

	GetImageSpriteFromAtlasAsync("levelmap/mapquad/" .. var_89_0.pic, "", arg_89_1, true)

	local var_89_4 = arg_89_1:Find("anim")
	local var_89_5 = table.indexof(pg.gameset.gardroad_count.description[1], arg_89_2)
	local var_89_6 = ({
		Color.green,
		Color.yellow,
		Color.red
	})[var_89_5 or 1]
	local var_89_7 = var_89_4:GetComponentsInChildren(typeof(Image))

	for iter_89_0 = 0, var_89_7.Length - 1 do
		var_89_7[iter_89_0].color = var_89_6
	end

	setImageColor(arg_89_1, var_89_6)
	onButton(arg_89_0, arg_89_1, function()
		if var_89_1 then
			if var_89_1.id == arg_89_3.id then
				arg_89_0:switchToChapter(var_89_1)
			else
				local var_90_0 = i18n("levelScene_chapter_strategying", var_89_1:getConfig("chapter_name"))

				pg.TipsMgr:GetInstance():ShowTips(var_90_0)
			end
		else
			local var_90_1 = arg_89_1.transform.localPosition

			arg_89_0:displayChapterPanel(arg_89_3, Vector3(var_90_1.x, var_90_1.y))
		end
	end, SFX_PANEL)
end

function var_0_0.updateChapterTF(arg_91_0, arg_91_1)
	local var_91_0 = arg_91_0.chapterTFsById[arg_91_1]
	local var_91_1 = arg_91_0.contextData.map:getChapter(arg_91_1)

	if var_91_0 and var_91_1 then
		arg_91_0:updateMapItem(var_91_0, var_91_1)
	end
end

function var_0_0.updateMapItem(arg_92_0, arg_92_1, arg_92_2, arg_92_3)
	local var_92_0 = arg_92_2:getConfigTable()

	setAnchoredPosition(arg_92_1, {
		x = arg_92_0.mapWidth * var_92_0.pos_x,
		y = arg_92_0.mapHeight * var_92_0.pos_y
	})

	if arg_92_0.mapItemTimer[arg_92_1] then
		arg_92_0.mapItemTimer[arg_92_1]:Stop()

		arg_92_0.mapItemTimer[arg_92_1] = nil
	end

	local var_92_1 = findTF(arg_92_1, "main")
	local var_92_2 = findTF(arg_92_1, "sub")

	if arg_92_2:getPlayType() == ChapterConst.TypeMainSub then
		setActive(var_92_1, false)
		setActive(var_92_2, true)

		local var_92_3 = findTF(var_92_2, "mask/count_down")

		local function var_92_4()
			if var_92_3 then
				local var_93_0 = pg.TimeMgr.GetInstance()
				local var_93_1 = math.max(arg_92_2.expireTime - var_93_0:GetServerTime(), 0)

				if var_93_1 > 0 then
					setText(var_92_3, var_93_0:DescCDTime(var_93_1))
				elseif not arg_92_2.active then
					arg_92_2:clearSubChapter()
					getProxy(ChapterProxy):updateChapter(arg_92_2)
				end
			end
		end

		arg_92_0.mapItemTimer[arg_92_1] = Timer.New(var_92_4, 1, -1)

		arg_92_0.mapItemTimer[arg_92_1]:Start()
		var_92_4()

		local var_92_5 = findTF(var_92_2, "fighting")
		local var_92_6 = GetOrAddComponent(var_92_5, "CanvasGroup")

		setText(findTF(var_92_5, "Text"), i18n("tag_level_fighting"))

		local var_92_7 = findTF(var_92_2, "oni")
		local var_92_8 = GetOrAddComponent(var_92_5, "CanvasGroup")

		setText(findTF(var_92_7, "Text"), i18n("tag_level_oni"))
		setActive(var_92_5, false)
		setActive(var_92_7, false)
		arg_92_0:DeleteTween("fighting" .. arg_92_2.id)

		local var_92_9 = var_92_2:GetComponent("Animator")

		var_92_9.enabled = true

		var_92_2:GetComponent("DftAniEvent"):SetEndEvent(function(arg_94_0)
			var_92_9.enabled = false

			if arg_92_2.active then
				if arg_92_2:existOni() then
					var_92_5 = var_92_7
					var_92_6 = var_92_8
				end

				setActive(var_92_5, true)

				var_92_6.alpha = 1

				arg_92_0:RecordTween("fighting" .. arg_92_2.id, LeanTween.alphaCanvas(var_92_6, 0, 0.5):setFrom(1):setEase(LeanTweenType.easeInOutSine):setLoopPingPong().uniqueId)
			end
		end)
	else
		setActive(var_92_1, true)
		setActive(var_92_2, false)

		local var_92_10 = findTF(var_92_1, "circle/clear_flag")
		local var_92_11 = findTF(var_92_1, "circle/fighting")
		local var_92_12 = GetOrAddComponent(var_92_11, "CanvasGroup")

		setText(findTF(var_92_11, "Text"), i18n("tag_level_fighting"))

		local var_92_13 = findTF(var_92_1, "circle/oni")
		local var_92_14 = GetOrAddComponent(var_92_13, "CanvasGroup")

		setText(findTF(var_92_13, "Text"), i18n("tag_level_oni"))

		local var_92_15 = findTF(var_92_1, "circle/progress")
		local var_92_16 = findTF(var_92_1, "circle/progress_text")
		local var_92_17 = findTF(var_92_1, "circle/stars")
		local var_92_18 = string.split(var_92_0.name, "|")

		setText(findTF(var_92_1, "info/bk/title_form/title_index"), var_92_0.chapter_name .. "  ")
		setText(findTF(var_92_1, "info/bk/title_form/title"), var_92_18[1])
		setText(findTF(var_92_1, "info/bk/title_form/title_en"), var_92_18[2] or "")
		setFillAmount(var_92_15, arg_92_2.progress / 100)
		setText(var_92_16, string.format("%d%%", arg_92_2.progress))
		setActive(var_92_17, arg_92_2:existAchieve())

		if arg_92_2:existAchieve() then
			for iter_92_0, iter_92_1 in ipairs(arg_92_2.achieves) do
				local var_92_19 = ChapterConst.IsAchieved(iter_92_1)
				local var_92_20 = var_92_17:Find("star" .. iter_92_0 .. "/light")

				setActive(var_92_20, var_92_19)
			end
		end

		arg_92_0:DeleteTween("fighting" .. arg_92_2.id)
		setActive(var_92_11, false)
		setActive(var_92_13, false)
		setActive(var_92_10, false)
		setActive(var_92_16, true)

		if not arg_92_2:isUnlock() and not arg_92_2:activeAlways() then
			setActive(var_92_1, false)
		else
			setActive(var_92_1, true)

			if arg_92_2.active then
				if arg_92_2:existOni() then
					var_92_11 = var_92_13
					var_92_12 = var_92_14
				end

				setActive(var_92_11, true)

				var_92_12.alpha = 1

				arg_92_0:RecordTween("fighting" .. arg_92_2.id, LeanTween.alphaCanvas(var_92_12, 0, 0.5):setFrom(1):setEase(LeanTweenType.easeInOutSine):setLoopPingPong().uniqueId)
			elseif arg_92_2:isClear() then
				setActive(var_92_10, true)
				setActive(var_92_16, false)
			end
		end

		local var_92_21 = var_92_1:Find("info")
		local var_92_22 = findTF(var_92_1, "circle")
		local var_92_23 = findTF(var_92_1, "info/bk")

		LeanTween.cancel(go(var_92_22))

		var_92_22.localScale = Vector3.zero

		LeanTween.scale(var_92_22, Vector3(1, 1, 1), 0.2):setDelay(0.3)
		setAnchoredPosition(var_92_23, {
			x = -1 * var_92_21.rect.width
		})
		shiftPanel(var_92_23, 0, nil, 0.4, 0.4, true, true, nil, arg_92_3)

		local var_92_24 = arg_92_2:getConfig("boss_expedition_id")
		local var_92_25 = pg.expedition_data_template[var_92_24]

		assert(var_92_25, "expedition_data_template not exist: " .. var_92_24)

		local var_92_26 = findTF(var_92_1, "mark")

		if not arg_92_0.markRawPos then
			arg_92_0.markRawPos = var_92_26.anchoredPosition
		end

		var_92_26.anchoredPosition = arg_92_0.markRawPos

		local var_92_27 = math.max(var_92_25.bonus_time - arg_92_2.todayDefeatCount, 0)
		local var_92_28 = not arg_92_0.contextData.map:isRemaster() and var_92_25.bonus_time > 0 and var_92_27 > 0
		local var_92_29 = arg_92_2:getOniChapterInfo()

		setActive(var_92_26:Find("bonus"), var_92_28)
		setActive(var_92_26, var_92_28)

		if var_92_28 then
			local var_92_30 = var_92_26:GetComponent(typeof(CanvasGroup))
			local var_92_31 = var_92_26.anchoredPosition.y

			var_92_30.alpha = 0

			LeanTween.cancel(go(var_92_26))
			LeanTween.value(go(var_92_26), 0, 1, 0.2):setOnUpdate(System.Action_float(function(arg_95_0)
				var_92_30.alpha = arg_95_0

				local var_95_0 = var_92_26.anchoredPosition

				var_95_0.y = var_92_31 * arg_95_0
				var_92_26.anchoredPosition = var_95_0
			end)):setEase(LeanTweenType.easeOutSine):setDelay(0.7)
		end
	end

	onButton(arg_92_0, isActive(var_92_1) and var_92_1 or var_92_2, function()
		if arg_92_0:isfrozen() then
			return
		end

		if not arg_92_2:isUnlock() then
			local var_96_0 = arg_92_2:getPrevChapterName()

			pg.TipsMgr:GetInstance():ShowTips(i18n("levelScene_tracking_error_pre", var_96_0))

			return
		end

		local var_96_1 = arg_92_2:getConfig("unlocklevel")

		if var_96_1 > arg_92_0.player.level then
			pg.TipsMgr:GetInstance():ShowTips(i18n("levelScene_chapter_level_limit", var_96_1))

			return
		end

		local var_96_2

		for iter_96_0, iter_96_1 in pairs(arg_92_0.maps) do
			var_96_2 = iter_96_1:getActiveChapter()

			if var_96_2 then
				break
			end
		end

		if var_96_2 and var_96_2 ~= arg_92_2 then
			arg_92_0:emit(LevelMediator2.ON_STRATEGYING_CHAPTER)

			return
		end

		if arg_92_2.active then
			arg_92_0:switchToChapter(arg_92_2)
		else
			local var_96_3 = arg_92_1.localPosition

			arg_92_0:displayChapterPanel(arg_92_2, Vector3(var_96_3.x - 10, var_96_3.y + 150))
			arg_92_0:tryPlayChapterInfoGuide(arg_92_2)
		end
	end, SFX_UI_WEIGHANCHOR_SELECT)
end

function var_0_0.tryPlayChapterInfoGuide(arg_97_0, arg_97_1)
	if arg_97_1:existLoop() then
		pg.GuideMgr:GetInstance():play("NG0013", {})
	end
end

function var_0_0.tryPlayMapStory(arg_98_0)
	local var_98_0 = arg_98_0.contextData.map:getConfig("enter_story")

	if var_98_0 and var_98_0 ~= "" and not pg.SystemOpenMgr:GetInstance().active then
		pg.StoryMgr.GetInstance():Play(var_98_0, function(arg_99_0)
			if not arg_99_0 then
				local var_99_0 = arg_98_0.contextData.map:getConfig("guide_id")

				if var_99_0 and var_99_0 ~= "" then
					pg.StoryMgr.GetInstance():PlayGuide(var_99_0)
				else
					pg.SystemOpenMgr:GetInstance():notification(arg_98_0.player.level)
				end
			else
				pg.SystemOpenMgr:GetInstance():notification(arg_98_0.player.level)
			end
		end)
	else
		pg.SystemOpenMgr:GetInstance():notification(arg_98_0.player.level)
	end
end

function var_0_0.displaySignalPanel(arg_100_0)
	arg_100_0.signalPanel = arg_100_0.signalPanel or SignalPanel.New(arg_100_0.rescueSelect)

	arg_100_0.signalPanel:attach(arg_100_0)
	arg_100_0.signalPanel:set(arg_100_0.maps, arg_100_0.subRefreshCount, arg_100_0.subProgress)

	function arg_100_0.signalPanel.onGo(arg_101_0)
		arg_100_0:hideSignalPanel()

		if arg_101_0.active then
			arg_100_0:switchToChapter(arg_101_0)
		elseif arg_100_0.contextData.mapIdx ~= arg_101_0:getConfig("map") then
			arg_100_0:setMap(arg_101_0:getConfig("map"))
		end
	end

	function arg_100_0.signalPanel.onSearch()
		arg_100_0:hideSignalPanel()
		arg_100_0:emit(LevelMediator2.ON_REFRESH_SUB_CHAPTER)
	end

	function arg_100_0.signalPanel.onCancel()
		arg_100_0:hideSignalPanel()
	end

	pg.UIMgr.GetInstance():BlurPanel(arg_100_0.signalPanel._tf)
end

function var_0_0.hideSignalPanel(arg_104_0)
	if arg_104_0.signalPanel then
		arg_104_0.signalPanel:detach()
		pg.UIMgr.GetInstance():UnblurPanel(arg_104_0.signalPanel._tf, arg_104_0._tf)
		setParent(arg_104_0.signalPanel._tf, arg_104_0.topPanel, false)
	end
end

function var_0_0.displaySpResult(arg_105_0, arg_105_1, arg_105_2)
	setActive(arg_105_0.spResult, true)
	arg_105_0:doPlayAnim(arg_105_1 == 1 and "SpUnitWin" or "SpUnitLose", function(arg_106_0)
		onButton(arg_105_0, arg_106_0, function()
			removeOnButton(arg_106_0)
			setActive(arg_106_0, false)
			arg_105_0:hideSpResult()
			arg_105_2()
		end, SFX_PANEL)
	end)
end

function var_0_0.hideSpResult(arg_108_0)
	setActive(arg_108_0.spResult, false)
end

function var_0_0.displayBombResult(arg_109_0, arg_109_1)
	setActive(arg_109_0.spResult, true)
	arg_109_0:doPlayAnim("SpBombRet", function(arg_110_0)
		onButton(arg_109_0, arg_110_0, function()
			removeOnButton(arg_110_0)
			setActive(arg_110_0, false)
			arg_109_0:hideBombResult()
			arg_109_1()
		end, SFX_PANEL)
	end, function(arg_112_0)
		setText(arg_112_0.transform:Find("right/name_bg/en"), arg_109_0.contextData.chapterVO.modelCount)
	end)
end

function var_0_0.hideBombResult(arg_113_0)
	setActive(arg_113_0.spResult, false)
end

function var_0_0.displayChapterPanel(arg_114_0, arg_114_1, arg_114_2)
	arg_114_0.levelInfoPanel = arg_114_0.levelInfoPanel or LevelInfoPanel.New(arg_114_0.chapterPanel)

	arg_114_0.levelInfoPanel:attach(arg_114_0)
	arg_114_0.levelInfoPanel:set(arg_114_1, arg_114_2)

	function arg_114_0.levelInfoPanel.onConfirm(arg_115_0)
		if getProxy(BayProxy):getShipCount() >= arg_114_0.player.ship_bag_max then
			NoPosMsgBox(i18n("switch_to_shop_tip_noDockyard"), openDockyardClear, gotoChargeScene, openDockyardIntensify)

			return
		end

		arg_114_0:hideChapterPanel()

		local var_115_0 = arg_114_1:clone()

		var_115_0.loopFlag = arg_115_0

		if var_115_0:getConfig("type") == Chapter.CustomFleet then
			arg_114_0:displayFleetEdit(var_115_0)
		else
			arg_114_0:displayFleetSelect(var_115_0)
		end
	end

	function arg_114_0.levelInfoPanel.onCancel()
		arg_114_0:hideChapterPanel()
	end

	pg.UIMgr.GetInstance():BlurPanel(arg_114_0.levelInfoPanel._tf)
end

function var_0_0.hideChapterPanel(arg_117_0)
	if arg_117_0.levelInfoPanel then
		arg_117_0.levelInfoPanel:detach()
		pg.UIMgr.GetInstance():UnblurPanel(arg_117_0.levelInfoPanel._tf, arg_117_0._tf)
		setParent(arg_117_0.levelInfoPanel._tf, arg_117_0.topPanel, false)
	end
end

function var_0_0.displayFleetSelect(arg_118_0, arg_118_1)
	local var_118_0

	if arg_118_0.contextData.selectedFleetIDs then
		var_118_0 = arg_118_0.contextData.selectedFleetIDs
	else
		var_118_0 = arg_118_1:selectFleets(arg_118_0.lastFleetIndex, arg_118_0.fleets)
	end

	arg_118_0.levelFleetPanel = arg_118_0.levelFleetPanel or LevelFleetPanel.New(arg_118_0.fleetSelect.gameObject)

	arg_118_0.levelFleetPanel:attach(arg_118_0)
	arg_118_0.levelFleetPanel:set(arg_118_1, arg_118_0.fleets, var_118_0)

	function arg_118_0.levelFleetPanel.onConfirm(arg_119_0)
		local var_119_0 = arg_118_1:getConfig("npc_data")

		if var_119_0 then
			local var_119_1 = getProxy(TaskProxy)
			local var_119_2 = var_119_0[3]
			local var_119_3 = var_119_1:getTaskById(var_119_2)

			if var_119_2 == 0 or var_119_3 and not var_119_3:isFinish() then
				local var_119_4 = pg.ship_data_statistics[var_119_0[1]]
				local var_119_5 = pg.ship_data_by_type[var_119_4.type].team_type

				if #arg_118_0.fleets[arg_119_0[1]]:getTeamByName(var_119_5 == TeamType.Vanguard and Fleet.VANGUARD or Fleet.MAIN) == 3 then
					arg_118_0:HandleShowMsgBox({
						modal = true,
						hideNo = true,
						content = i18n("chapter_tip_with_npc", var_119_4.name)
					})

					return
				end
			end
		end

		local var_119_6 = false
		local var_119_7 = ""

		for iter_119_0, iter_119_1 in ipairs(arg_119_0) do
			var_119_6, var_119_7 = arg_118_0.fleets[iter_119_1]:GetEnergyStatus()

			if var_119_6 then
				break
			end
		end

		local function var_119_8()
			arg_118_0:hideFleetSelect()

			if not arg_118_1:isValid() then
				return
			end

			arg_118_0:trackChapter(arg_118_1, function()
				arg_118_0:emit(LevelMediator2.ON_TRACKING, arg_118_1.id, arg_119_0, arg_118_1.loopFlag)
			end)
		end

		if var_119_6 then
			arg_118_0:HandleShowMsgBox({
				content = var_119_7,
				onYes = var_119_8
			})
		else
			var_119_8()
		end

		arg_118_0.contextData.selectedChapterVO = nil
		arg_118_0.contextData.selectedFleetIDs = nil
	end

	function arg_118_0.levelFleetPanel.onCancel()
		arg_118_0.contextData.selectedChapterVO = nil
		arg_118_0.contextData.selectedFleetIDs = nil

		arg_118_0:hideFleetSelect()
	end

	pg.UIMgr.GetInstance():BlurPanel(arg_118_0.levelFleetPanel._tf)
end

function var_0_0.hideFleetSelect(arg_123_0)
	if arg_123_0.levelFleetPanel then
		arg_123_0.levelFleetPanel:detach()
		pg.UIMgr.GetInstance():UnblurPanel(arg_123_0.levelFleetPanel._tf, arg_123_0._tf)
		setParent(arg_123_0.levelFleetPanel._tf, arg_123_0.topPanel, false)
	end
end

function var_0_0.isCrossStoryLimit(arg_124_0, arg_124_1)
	local var_124_0 = true

	if arg_124_1 ~= "" and #arg_124_1 > 0 then
		var_124_0 = _.all(arg_124_1, function(arg_125_0)
			if arg_125_0[1] == 1 then
				local var_125_0 = getProxy(TaskProxy):getTaskById(arg_125_0[2])

				return var_125_0 and not var_125_0:isFinish()
			end

			return false
		end)
	end

	return var_124_0
end

function var_0_0.switchDifficulty(arg_126_0)
	local var_126_0 = arg_126_0.contextData.map
	local var_126_1 = var_126_0:getConfig("type")
	local var_126_2 = var_126_0:getConfig("uifx")

	if var_126_2 ~= "" then
		local var_126_3 = arg_126_0:findTF(var_126_2, arg_126_0.UIFXList)

		setActive(var_126_3, true)
	end

	setActive(arg_126_0.scenario, false)

	if Map.EVENT == var_126_1 then
		setActive(arg_126_0.normalBtn, false)
		setActive(arg_126_0.eliteBtn, false)
	else
		setActive(arg_126_0.normalBtn, var_126_1 == Map.ELITE)
		setActive(arg_126_0.eliteQuota, var_126_1 == Map.ELITE)
		setActive(arg_126_0.eliteBtn, var_126_1 == Map.SCENARIO)

		local var_126_4 = getProxy(ActivityProxy):getActivityById(ActivityConst.ELITE_AWARD_ACTIVITY_ID)

		setActive(arg_126_0.eliteBtn:Find("bg/pic_activity"), var_126_4 and not var_126_4:isEnd())
	end

	for iter_126_0, iter_126_1 in pairs(arg_126_0.chapterTFsById or {}) do
		local var_126_5 = var_126_0:getChapter(iter_126_0)

		if var_126_5 and (var_126_5:isUnlock() or var_126_5:activeAlways()) then
			setActive(iter_126_1, true)
		else
			setActive(iter_126_1, false)
		end
	end
end

function var_0_0.flushFleetEditButton(arg_127_0, arg_127_1)
	local var_127_0 = findTF(arg_127_0.fleetEdit, "panel/fleet")
	local var_127_1 = findTF(arg_127_0.fleetEdit, "panel/sub")
	local var_127_2 = findTF(arg_127_0.fleetEdit, "panel/shiptpl")
	local var_127_3 = findTF(arg_127_0.fleetEdit, "panel/emptytpl")

	setActive(findTF(arg_127_0.fleetEdit, "mask"), false)
	setActive(findTF(arg_127_0.fleetEdit, "panel/limit"), false)

	local var_127_4 = findTF(arg_127_0.fleetEdit, "panel/limit_tip")
	local var_127_5 = findTF(arg_127_0.fleetEdit, "panel/limit_elite")
	local var_127_6 = arg_127_1:getConfig("property_limitation")
	local var_127_7 = findTF(arg_127_0.fleetEdit, "panel/limit_elite/limit_list")

	setActive(var_127_4, #var_127_6 == 0)
	setActive(var_127_5, #var_127_6 ~= 0)
	removeAllChildren(var_127_7)

	if var_127_6 ~= 0 then
		local var_127_8, var_127_9 = arg_127_1:IsPropertyLimitationSatisfy()
		local var_127_10 = findTF(arg_127_0.fleetEdit, "panel/limit_elite/condition")

		setActive(var_127_10, false)

		for iter_127_0, iter_127_1 in ipairs(var_127_6) do
			local var_127_11 = iter_127_1[1]
			local var_127_12 = iter_127_1[2]
			local var_127_13 = iter_127_1[3]
			local var_127_14 = cloneTplTo(var_127_10, var_127_7)

			setActive(var_127_14, true)

			local var_127_15 = (AttributeType.EliteCondition2Name(var_127_11) .. AttributeType.eliteConditionCompare[var_127_12] .. var_127_13) .. "（" .. var_127_9[var_127_11] .. "）"

			if var_127_8[iter_127_0] == 1 then
				var_127_15 = setColorStr(var_127_15, COLOR_YELLOW)
			else
				var_127_15 = setColorStr(var_127_15, COLOR_RED)
			end

			setText(arg_127_0:findTF("Text", var_127_14), var_127_15)
		end

		setActive(var_127_5:Find("sub"), arg_127_1:getConfig("submarine_num") > 0)
	end

	local var_127_16 = arg_127_1:getEliteFleetList()

	local function var_127_17(arg_128_0, arg_128_1, arg_128_2, arg_128_3)
		local var_128_0 = var_127_16[arg_128_3]
		local var_128_1 = {}
		local var_128_2 = {}

		for iter_128_0, iter_128_1 in ipairs(var_128_0) do
			var_128_1[arg_127_0.shipVOs[iter_128_1]] = true

			if arg_128_1 == arg_127_0.shipVOs[iter_128_1]:getTeamType() then
				table.insert(var_128_2, iter_128_1)
			end
		end

		local var_128_3 = findTF(arg_128_0, arg_128_1)

		removeAllChildren(var_128_3)

		local var_128_4 = 0
		local var_128_5 = false
		local var_128_6 = 0

		arg_128_2 = Clone(arg_128_2)

		table.sort(arg_128_2, function(arg_129_0, arg_129_1)
			local var_129_0 = type(arg_129_0)
			local var_129_1 = type(arg_129_1)

			if var_129_0 == var_129_1 then
				return var_129_1 < var_129_0
			elseif arg_129_1 == 0 or var_129_1 == "string" and arg_129_0 ~= 0 then
				return true
			else
				return false
			end
		end)

		local var_128_7 = {}
		local var_128_8 = {}

		for iter_128_2 = 1, 3 do
			local var_128_9
			local var_128_10
			local var_128_11
			local var_128_12 = var_128_2[iter_128_2] and arg_127_0.shipVOs[var_128_2[iter_128_2]] or nil

			if var_128_12 then
				for iter_128_3, iter_128_4 in ipairs(arg_128_2) do
					if type(iter_128_4) == "number" then
						if iter_128_4 == 0 or var_128_12:getShipType() == iter_128_4 then
							var_128_10 = var_128_12
							var_128_11 = iter_128_4

							table.remove(arg_128_2, iter_128_3)
							table.insert(var_128_7, iter_128_3)

							var_128_5 = var_128_5 or var_128_12:getShipType() == iter_128_4

							break
						end
					elseif type(iter_128_4) == "string" then
						local var_128_13 = Clone(ShipType.BundleList[iter_128_4])

						if table.contains(var_128_13, var_128_12:getShipType()) then
							var_128_10 = var_128_12
							var_128_11 = iter_128_4

							table.remove(arg_128_2, iter_128_3)
							table.insert(var_128_7, iter_128_3)

							var_128_5 = true

							break
						end
					end
				end
			else
				var_128_11 = arg_128_2[1]

				table.remove(arg_128_2, 1)
				table.insert(var_128_7, 1)
			end

			if var_128_11 == 0 then
				var_128_6 = var_128_6 + 1
			end

			local var_128_14 = var_128_10 and cloneTplTo(var_127_2, var_128_3) or cloneTplTo(var_127_3, var_128_3)

			table.insert(var_128_8, var_128_14)
			setActive(var_128_14, true)

			if var_128_10 then
				updateShip(var_128_14, var_128_10)
				setActive(arg_127_0:findTF("event_block", var_128_14), var_128_10.inEvent)

				var_128_1[var_128_10] = true
			else
				var_128_4 = var_128_4 + 1
			end

			local var_128_15 = findTF(var_128_14, "icon_bg")

			setActive(arg_127_0:findTF("ship_type", var_128_14), true)

			if type(var_128_11) == "number" then
				if var_128_11 ~= 0 then
					local var_128_16 = GetSpriteFromAtlas("shiptype", ShipType.Type2CNLabel(var_128_11))

					setImageSprite(arg_127_0:findTF("ship_type", var_128_14), var_128_16, true)
				else
					setActive(arg_127_0:findTF("ship_type", var_128_14), false)
				end
			elseif type(var_128_11) == "string" then
				local var_128_17 = GetSpriteFromAtlas("shiptype", ShipType.BundleType2CNLabel(var_128_11))

				setImageSprite(arg_127_0:findTF("ship_type", var_128_14), var_128_17, true)
			end

			local var_128_18 = _.map(var_128_0, function(arg_130_0)
				return arg_127_0.shipVOs[arg_130_0]
			end)

			table.sort(var_128_18, function(arg_131_0, arg_131_1)
				return var_0_2[arg_131_0:getTeamType()] < var_0_2[arg_131_1:getTeamType()] or var_0_2[arg_131_0:getTeamType()] == var_0_2[arg_131_1:getTeamType()] and table.indexof(var_128_0, arg_131_0.id) < table.indexof(var_128_0, arg_131_1.id)
			end)

			local var_128_19 = GetOrAddComponent(var_128_15, typeof(UILongPressTrigger))

			local function var_128_20()
				arg_127_0:hideFleetEdit()
				arg_127_0:emit(LevelMediator2.ON_ELITE_OEPN_DECK, {
					shipType = var_128_11,
					fleet = var_128_1,
					chapter = arg_127_1,
					shipVO = var_128_10,
					fleetIndex = arg_128_3,
					teamType = arg_128_1
				})
			end

			var_128_19.onReleased:RemoveAllListeners()
			var_128_19.onLongPressed:RemoveAllListeners()
			var_128_19.onReleased:AddListener(function()
				var_128_20()
			end)
			var_128_19.onLongPressed:AddListener(function()
				if not var_128_10 then
					var_128_20()
				else
					arg_127_0:hideFleetEdit()
					arg_127_0:emit(LevelMediator2.ON_FLEET_SHIPINFO, {
						shipId = var_128_10.id,
						shipVOs = var_128_18,
						chapter = arg_127_1
					})
				end
			end)
		end

		if (var_128_5 == true or var_128_6 == 3) and var_128_4 ~= 3 then
			return true
		else
			return false
		end
	end

	local function var_127_18(arg_135_0, arg_135_1, arg_135_2)
		local var_135_0 = arg_135_2:getEliteFleetCommanders()[arg_135_0]

		for iter_135_0 = 1, 2 do
			local var_135_1 = var_135_0[iter_135_0]
			local var_135_2

			if var_135_1 then
				var_135_2 = getProxy(CommanderProxy):getCommanderById(var_135_1)
			end

			local var_135_3 = arg_135_1:Find("pos" .. iter_135_0)
			local var_135_4 = var_135_3:Find("add")
			local var_135_5 = var_135_3:Find("info")

			setActive(var_135_4, not var_135_2)
			setActive(var_135_5, var_135_2)

			if var_135_2 then
				local var_135_6 = Commander.rarity2Frame(var_135_2:getRarity())

				setImageSprite(var_135_5:Find("frame"), GetSpriteFromAtlas("weaponframes", "commander_" .. var_135_6))
				GetImageSpriteFromAtlasAsync("CommanderHrz/" .. var_135_2:getPainting(), "", var_135_5:Find("mask/icon"))
			end

			local var_135_7 = arg_135_2:wrapEliteFleet(arg_135_0)

			onButton(arg_127_0, var_135_4, function()
				arg_127_0:openCommanderPanel(var_135_7, arg_135_2.id, arg_135_0)
			end, SFX_PANEL)
			onButton(arg_127_0, var_135_5, function()
				arg_127_0:openCommanderPanel(var_135_7, arg_135_2.id, arg_135_0)
			end, SFX_PANEL)
		end
	end

	local var_127_19 = arg_127_1:getConfig("limitation")

	for iter_127_2 = 1, 2 do
		local var_127_20 = var_127_0:GetChild(iter_127_2 - 1)
		local var_127_21 = arg_127_0:findTF("btn_clear", var_127_20)
		local var_127_22 = arg_127_0:findTF("btn_recom", var_127_20)
		local var_127_23 = arg_127_0:findTF("btn_select", var_127_20)
		local var_127_24 = arg_127_0:findTF("blank", var_127_20)
		local var_127_25 = arg_127_0:findTF("commander", var_127_20)

		setActive(var_127_23, false)
		setActive(findTF(var_127_20, "selected"), false)

		local var_127_26 = iter_127_2 <= arg_127_1:getConfig("group_num")

		setActive(findTF(var_127_20, TeamType.Main), var_127_26)
		setActive(findTF(var_127_20, TeamType.Vanguard), var_127_26)
		setActive(var_127_21, var_127_26 and not arg_127_0.contextData.EditingCommander)
		setActive(var_127_22, var_127_26 and not arg_127_0.contextData.EditingCommander)
		setActive(var_127_24, not var_127_26)
		setActive(var_127_25, arg_127_0.contextData.EditingCommander and var_127_26)
		setText(arg_127_0:findTF("bg/name", var_127_20), var_127_26 and Fleet.DEFAULT_NAME[iter_127_2] or "")

		if var_127_26 then
			local var_127_27 = var_127_19[iter_127_2]
			local var_127_28 = var_127_27[1]
			local var_127_29 = var_127_27[2]
			local var_127_30 = var_127_17(var_127_20, TeamType.Main, var_127_28, iter_127_2)
			local var_127_31 = var_127_17(var_127_20, TeamType.Vanguard, var_127_29, iter_127_2)

			var_127_18(iter_127_2, var_127_25, arg_127_1)

			if var_127_30 and var_127_31 then
				setActive(arg_127_0:findTF("selected", var_127_20), true)
			end

			onButton(arg_127_0, var_127_21, function()
				if #var_127_16[iter_127_2] ~= 0 then
					arg_127_0:HandleShowMsgBox({
						content = i18n("battle_preCombatLayer_clear_confirm"),
						onYes = function()
							arg_127_0:emit(LevelMediator2.ON_ELITE_CLEAR, {
								index = iter_127_2,
								chapterVO = arg_127_1
							})
						end
					})
				end
			end)
			onButton(arg_127_0, var_127_22, function()
				local var_140_0 = #var_127_16[iter_127_2]

				if var_140_0 ~= 6 then
					if var_140_0 ~= 0 then
						arg_127_0:HandleShowMsgBox({
							content = i18n("battle_preCombatLayer_auto_confirm"),
							onYes = function()
								arg_127_0:emit(LevelMediator2.ON_ELITE_RECOMMEND, {
									index = iter_127_2,
									chapterVO = arg_127_1
								})
							end
						})
					else
						arg_127_0:emit(LevelMediator2.ON_ELITE_RECOMMEND, {
							index = iter_127_2,
							chapterVO = arg_127_1
						})
					end
				end
			end)
		end
	end

	for iter_127_3 = 1, 1 do
		local var_127_32 = iter_127_3 + 2
		local var_127_33 = var_127_1:GetChild(iter_127_3 - 1)
		local var_127_34 = arg_127_0:findTF("btn_clear", var_127_33)
		local var_127_35 = arg_127_0:findTF("btn_recom", var_127_33)
		local var_127_36 = arg_127_0:findTF("btn_select", var_127_33)
		local var_127_37 = arg_127_0:findTF("blank", var_127_33)
		local var_127_38 = arg_127_0:findTF("commander", var_127_33)

		setActive(var_127_36, false)
		setActive(findTF(var_127_33, "selected"), false)
		setActive(findTF(var_127_33, TeamType.Submarine), iter_127_3 <= arg_127_1:getConfig("submarine_num"))
		setActive(var_127_34, iter_127_3 <= arg_127_1:getConfig("submarine_num") and not arg_127_0.contextData.EditingCommander)
		setActive(var_127_35, iter_127_3 <= arg_127_1:getConfig("submarine_num") and not arg_127_0.contextData.EditingCommander)
		setActive(var_127_37, iter_127_3 > arg_127_1:getConfig("submarine_num"))
		setActive(var_127_38, iter_127_3 <= arg_127_1:getConfig("submarine_num") and arg_127_0.contextData.EditingCommander)
		setText(arg_127_0:findTF("bg/name", var_127_33), iter_127_3 <= arg_127_1:getConfig("submarine_num") and Fleet.DEFAULT_NAME[Fleet.SUBMARINE_FLEET_ID + iter_127_3 - 1] or "")
		var_127_18(var_127_32, var_127_38, arg_127_1)

		if iter_127_3 <= arg_127_1:getConfig("submarine_num") then
			if var_127_17(var_127_33, TeamType.Submarine, {
				0,
				0,
				0
			}, var_127_32) then
				setActive(arg_127_0:findTF("selected", var_127_33), true)
			end

			onButton(arg_127_0, var_127_34, function()
				if #var_127_16[var_127_32] ~= 0 then
					arg_127_0:HandleShowMsgBox({
						content = i18n("battle_preCombatLayer_clear_confirm"),
						onYes = function()
							arg_127_0:emit(LevelMediator2.ON_ELITE_CLEAR, {
								index = var_127_32,
								chapterVO = arg_127_1
							})
						end
					})
				end
			end)
			onButton(arg_127_0, var_127_35, function()
				local var_144_0 = #var_127_16[var_127_32]

				if var_144_0 ~= 3 then
					if var_144_0 ~= 0 then
						arg_127_0:HandleShowMsgBox({
							content = i18n("battle_preCombatLayer_auto_confirm"),
							onYes = function()
								arg_127_0:emit(LevelMediator2.ON_ELITE_RECOMMEND, {
									index = var_127_32,
									chapterVO = arg_127_1
								})
							end
						})
					else
						arg_127_0:emit(LevelMediator2.ON_ELITE_RECOMMEND, {
							index = var_127_32,
							chapterVO = arg_127_1
						})
					end
				end
			end)
		end
	end
end

function var_0_0.displayFleetEdit(arg_146_0, arg_146_1)
	setActive(arg_146_0.fleetEdit, true)
	pg.UIMgr.GetInstance():BlurPanel(arg_146_0.fleetEdit)

	local var_146_0 = findTF(arg_146_0.fleetEdit, "panel/btnBack")
	local var_146_1 = findTF(arg_146_0.fleetEdit, "panel/start_button")
	local var_146_2 = findTF(arg_146_0.fleetEdit, "panel/commander_btn")
	local var_146_3 = findTF(arg_146_0.fleetEdit, "panel/formation_btn")
	local var_146_4 = findTF(arg_146_0.fleetEdit, "panel/sp")
	local var_146_5 = findTF(arg_146_0.fleetEdit, "mask_sp")

	setActive(var_146_4, false)
	arg_146_0:flushFleetEditButton(arg_146_1)
	onButton(arg_146_0, var_146_0, function()
		arg_146_0:hideFleetEdit(arg_146_1)
	end, SFX_CANCEL)
	onButton(arg_146_0, arg_146_0.fleetEdit, function()
		arg_146_0:hideFleetEdit(arg_146_1)
	end, SFX_CANCEL)
	onToggle(arg_146_0, var_146_2, function(arg_149_0)
		if arg_149_0 then
			arg_146_0.contextData.EditingCommander = arg_149_0

			arg_146_0:flushFleetEditButton(arg_146_1)
		end
	end, SFX_PANEL)
	onToggle(arg_146_0, var_146_3, function(arg_150_0)
		if arg_150_0 then
			arg_146_0.contextData.EditingCommander = not arg_150_0

			arg_146_0:flushFleetEditButton(arg_146_1)
		end
	end, SFX_PANEL)
	triggerToggle(arg_146_0.contextData.EditingCommander and var_146_2 or var_146_3, true)
	setActive(var_146_2, arg_146_0.openedCommanerSystem)
	onButton(arg_146_0, var_146_1, function()
		local var_151_0, var_151_1 = arg_146_1:IsEliteFleetLegal()

		if var_151_0 then
			local function var_151_2()
				arg_146_0:hideFleetEdit()
				arg_146_0:trackChapter(arg_146_1, function()
					arg_146_0:emit(LevelMediator2.ON_ELITE_TRACKING, arg_146_1.id, arg_146_1.loopFlag)
				end)
				playSoundEffect(SFX_UI_WEIGHANCHOR_BATTLE)
			end

			if var_151_1 then
				arg_146_0:HandleShowMsgBox({
					modal = true,
					content = i18n("elite_fleet_confirm", Fleet.DEFAULT_NAME[var_151_1]),
					onYes = var_151_2
				})
			else
				var_151_2()
			end
		else
			pg.TipsMgr:GetInstance():ShowTips(var_151_1)
		end
	end, SFX_UI_WEIGHANCHOR_GO)
	onButton(arg_146_0, var_146_4, function()
		setActive(var_146_5, true)
		onButton(arg_146_0, var_146_5, function()
			setActive(var_146_5, false)
		end, SFX_CANCEL)
	end, SFX_PANEL)
end

function var_0_0.hideFleetEdit(arg_156_0, arg_156_1, arg_156_2)
	if arg_156_1 then
		arg_156_0:emit(LevelMediator2.ON_UPDATE_CUSTOM_FLEET, arg_156_1.id, arg_156_2)
	end

	setActive(arg_156_0.fleetEdit, false)
	pg.UIMgr.GetInstance():UnblurPanel(arg_156_0.fleetEdit, arg_156_0._tf)
	setParent(arg_156_0.fleetEdit, arg_156_0.topPanel, false)
end

function var_0_0.trackChapter(arg_157_0, arg_157_1, arg_157_2)
	local var_157_0

	var_157_0 = coroutine.wrap(function()
		local var_158_0 = arg_157_0.contextData.map
		local var_158_1 = getProxy(ChapterProxy)

		if var_158_0:isRemaster() and var_158_0.remasterId ~= var_158_1:getActiveRemaster() then
			arg_157_0:HandleShowMsgBox({
				content = i18n("levelScene_activate_remaster"),
				onYes = function()
					onNextTick(var_157_0)
				end
			})
			coroutine.yield()

			if var_158_1.remasterTickets <= 0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("levelScene_remaster_tickets_not_enough"))

				return
			end

			arg_157_0:emit(LevelMediator2.ON_ACTIVATE_REMASTER, var_158_0.remasterId, function()
				onNextTick(var_157_0)
			end)
			coroutine.yield()
		end

		local var_158_2 = arg_157_1:getConfig("enter_story")
		local var_158_3 = arg_157_1:getConfig("enter_story_limit")

		if var_158_2 and var_158_2 ~= "" and arg_157_0:isCrossStoryLimit(var_158_3) then
			pg.StoryMgr.GetInstance():Play(var_158_2, function()
				onNextTick(var_157_0)
			end)
			coroutine.yield()
		end

		if arg_157_2 then
			arg_157_2()
		end
	end)

	var_157_0()
end

function var_0_0.setChapter(arg_162_0, arg_162_1)
	local var_162_0

	if arg_162_1 then
		var_162_0 = arg_162_1.id

		if arg_162_1:getDataType() == ChapterConst.TypeNone then
			local var_162_1 = arg_162_0.contextData.mapIdx

			arg_162_1 = arg_162_0.maps[var_162_1]:getChapter(var_162_0)
		end
	end

	arg_162_0.contextData.chapterId = var_162_0
	arg_162_0.contextData.chapterVO = arg_162_1
end

function var_0_0.updateStageBarrier(arg_163_0)
	local var_163_0 = arg_163_0.contextData.chapterVO

	setActive(arg_163_0.panelBarrier, var_163_0:existOni())

	if var_163_0:existOni() then
		local var_163_1 = arg_163_0.panelBarrier:Find("btn_barrier")

		setText(var_163_1:Find("nums"), var_163_0.modelCount)
		onButton(arg_163_0, var_163_1, function()
			if arg_163_0:isfrozen() then
				return
			end

			if arg_163_0.grid.quadState == ChapterConst.QuadStateStrategy then
				arg_163_0.grid:updateQuadCells(ChapterConst.QuadStateNormal)

				return
			end

			local var_164_0 = arg_163_0.contextData.chapterVO

			arg_163_0:selectSquareBarrieredCell(1, function(arg_165_0, arg_165_1)
				if not var_164_0:existBarrier(arg_165_0, arg_165_1) and var_164_0.modelCount <= 0 then
					return
				end

				arg_163_0:emit(LevelMediator2.ON_OP, {
					type = ChapterConst.OpBarrier,
					id = var_164_0.fleet.id,
					arg1 = arg_165_0,
					arg2 = arg_165_1
				})
			end)
		end, SFX_PANEL)
	end
end

function var_0_0.switchToChapter(arg_166_0, arg_166_1, arg_166_2)
	arg_166_0:frozen(function()
		arg_166_0:tryAutoAction()
	end)

	local var_166_0 = arg_166_1:getDataType()
	local var_166_1 = arg_166_0.contextData.map:getConfig("type")

	if var_166_0 == ChapterConst.TypeSham and var_166_1 ~= Map.SHAM or var_166_0 == ChapterConst.TypeGuild and var_166_1 ~= Map.GUILD_BOSS then
		arg_166_0.contextData.chapterMapIdx = arg_166_0.contextData.mapIdx
	end

	if arg_166_0.contextData.mapIdx ~= arg_166_1:getConfig("map") then
		arg_166_0:setMap(arg_166_1:getConfig("map"))
	end

	arg_166_0:setChapter(arg_166_1)
	arg_166_0:hideFleetSelect()
	setActive(arg_166_0.clouds, false)
	setActive(arg_166_0.chapters, false)
	setActive(arg_166_0.escortChapters, false)
	setActive(arg_166_0.topStage, true)
	setActive(arg_166_0.bottomStage, true)
	setActive(arg_166_0.leftStage, true)
	setActive(arg_166_0.rightStage, true)

	arg_166_0.leftCanvasGroup.blocksRaycasts = false
	arg_166_0.rightCanvasGroup.blocksRaycasts = false

	local var_166_2 = findTF(arg_166_0.topStage, "ambush")
	local var_166_3 = findTF(arg_166_0.topStage, "sham_progress")
	local var_166_4 = findTF(arg_166_0.rightStage, "target")
	local var_166_5 = findTF(arg_166_0.rightStage, "skip_events")
	local var_166_6 = findTF(arg_166_0.rightStage, "btn_sham_shop")

	setActive(var_166_2, arg_166_1:existAmbush())
	setActive(var_166_3, var_166_0 == ChapterConst.TypeSham)
	setActive(var_166_6, var_166_0 == ChapterConst.TypeSham)

	if var_166_0 == ChapterConst.TypeSham then
		local var_166_7 = getProxy(ChapterProxy):getShamShop()

		setActive(var_166_6, var_166_7 ~= nil)
	end

	setActive(arg_166_0.resetBtn, var_166_0 == ChapterConst.TypeSham or var_166_0 == ChapterConst.TypeGuild)
	setImageColor(arg_166_0.resetBtn, var_166_0 == ChapterConst.TypeSham and arg_166_1.shamResetCount >= ChapterConst.ShamResetCountLimit and Color(1, 1, 10, 0.5882352941176471) or Color(1, 1, 1, 1))

	arg_166_0.achieveOriginalY = -240

	setText(var_166_5:Find("Label"), i18n("map_event_skip"))

	if arg_166_1:getConfig("event_skip") == 1 then
		if arg_166_1.progress > 0 or arg_166_1.defeatCount > 0 or arg_166_1.passCount > 0 then
			setActive(var_166_5, true)

			var_166_4.anchoredPosition = Vector2.New(var_166_4.anchoredPosition.x, arg_166_0.achieveOriginalY - 40)

			local var_166_8 = "skip_events_on_" .. arg_166_1.id

			GetComponent(var_166_5, typeof(Toggle)).isOn = PlayerPrefs.GetInt(var_166_8, 1) == 1

			onToggle(arg_166_0, var_166_5, function(arg_168_0)
				PlayerPrefs.SetInt(var_166_8, arg_168_0 and 1 or 0)
			end)
		else
			setActive(var_166_5, false)

			if not PlayerPrefs.HasKey(key) then
				PlayerPrefs.SetInt(key, 0)
			end
		end
	else
		setActive(var_166_5, false)

		var_166_4.anchoredPosition = Vector2.New(var_166_4.anchoredPosition.x, arg_166_0.achieveOriginalY)
	end

	setActive(var_166_4, arg_166_1:existAchieve())
	setActive(arg_166_0.retreatBtn, var_166_0 == ChapterConst.TypeNone)
	arg_166_0:onSubLayerContextChange()
	seriesAsync({
		function(arg_169_0)
			pg.UIMgr.GetInstance():BlurPanel(arg_166_0.topPanel, false)
			onNextTick(arg_169_0)
		end,
		function(arg_170_0)
			arg_166_0:updateStageInfo()
			arg_166_0:updateAmbushRate(arg_166_1.fleet.line, true)
			arg_166_0:updateStageAchieve()
			arg_166_0:updateStageBarrier()
			arg_166_0:updateBombPanel()

			if var_166_0 == ChapterConst.TypeSham then
				arg_166_0:updateShamProgress()
			end

			onNextTick(arg_170_0)
		end,
		function(arg_171_0)
			arg_166_0:updateStageStrategy()
			onNextTick(arg_171_0)
		end,
		function(arg_172_0)
			arg_166_0:updateStageFleet()
			arg_166_0:updateFleetBuff()
			onNextTick(arg_172_0)
		end,
		function(arg_173_0)
			local var_173_0 = arg_166_1:getConfig("scale")
			local var_173_1 = LeanTween.value(go(arg_166_0.map), arg_166_0.map.localScale, Vector3.New(var_173_0[3], var_173_0[3], 1), var_0_1):setOnUpdateVector3(function(arg_174_0)
				arg_166_0.map.localScale = arg_174_0
				arg_166_0.float.localScale = arg_174_0
			end):setOnComplete(System.Action(arg_173_0)):setEase(LeanTweenType.easeOutSine)

			arg_166_0:RecordTween("mapScale", var_173_1.uniqueId)

			local var_173_2 = LeanTween.value(go(arg_166_0.map), arg_166_0.map.pivot, Vector2.New(math.clamp(var_173_0[1] - 0.5, 0, 1), math.clamp(var_173_0[2] - 0.5, 0, 1)), var_0_1)

			var_173_2:setOnUpdateVector2(function(arg_175_0)
				arg_166_0.map.pivot = arg_175_0
				arg_166_0.float.pivot = arg_175_0
			end):setEase(LeanTweenType.easeOutSine)
			arg_166_0:RecordTween("mapPivot", var_173_2.uniqueId)
			shiftPanel(arg_166_0.leftChapter, -arg_166_0.leftChapter.rect.width - 200, 0, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
			shiftPanel(arg_166_0.rightChapter, arg_166_0.rightChapter.rect.width + 200, 0, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
			shiftPanel(arg_166_0.bottomStage, 0, 0, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
			shiftPanel(arg_166_0.topChapter, 0, arg_166_0.topChapter.rect.height, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
			shiftPanel(arg_166_0.topStage, 0, 0, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
			shiftPanel(arg_166_0.rightStage, 0, 0, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
			shiftPanel(arg_166_0.leftStage, 0, 0, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
		end
	}, function()
		setActive(arg_166_0.topChapter, false)
		setActive(arg_166_0.leftChapter, false)
		setActive(arg_166_0.rightChapter, false)

		arg_166_0.leftCanvasGroup.blocksRaycasts = true
		arg_166_0.rightCanvasGroup.blocksRaycasts = true

		arg_166_0:initGrid()

		arg_166_0.contextData.huntingRangeVisibility = arg_166_0.contextData.huntingRangeVisibility - 1

		arg_166_0.grid:toggleHuntingRange()
		arg_166_0:unfrozen()

		if arg_166_2 then
			arg_166_2()
		end
	end)
end

function var_0_0.switchToMap(arg_177_0)
	local var_177_0 = arg_177_0.contextData.chapterVO
	local var_177_1 = ChapterConst.TypeNone

	if var_177_0 then
		var_177_1 = var_177_0:getDataType()
	end

	local var_177_2 = getProxy(ChapterProxy)

	if not LOCK_SOS then
		if var_177_0:getMapType() == Map.ESCORT then
			local var_177_3 = var_177_2.escortMaps

			if #var_177_3 == 0 or _.any(var_177_3, function(arg_178_0)
				return arg_178_0:shouldFetch()
			end) then
				arg_177_0:emit(LevelMediator2.ON_FETCH_ESCORT)

				return
			end
		end

		if var_177_2.subNextReqTime < pg.TimeMgr.GetInstance():GetServerTime() then
			arg_177_0:emit(LevelMediator2.ON_FETCH_SUB_CHAPTER)

			return
		end
	end

	arg_177_0:frozen()
	arg_177_0:destroyGrid()

	local var_177_4 = LeanTween.value(go(arg_177_0.map), arg_177_0.map.localScale, Vector3.New(1, 1, 1), var_0_1):setOnUpdateVector3(function(arg_179_0)
		arg_177_0.map.localScale = arg_179_0
		arg_177_0.float.localScale = arg_179_0
	end):setOnComplete(System.Action(function()
		if not arg_177_0.contextData.chapterVO then
			setActive(arg_177_0.topStage, false)
			setActive(arg_177_0.bottomStage, false)
			setActive(arg_177_0.leftStage, false)
			setActive(arg_177_0.rightStage, false)
		end

		arg_177_0:unfrozen()
	end)):setEase(LeanTweenType.easeOutSine)

	arg_177_0:RecordTween("mapScale", var_177_4.uniqueId)

	local var_177_5 = LeanTween.value(go(arg_177_0.map), arg_177_0.map.pivot, Vector2.zero, var_0_1)

	var_177_5:setOnUpdateVector2(function(arg_181_0)
		arg_177_0.map.pivot = arg_181_0
		arg_177_0.float.pivot = arg_181_0
	end):setEase(LeanTweenType.easeOutSine)
	arg_177_0:RecordTween("mapPivot", var_177_5.uniqueId)
	setActive(arg_177_0.topChapter, true)
	setActive(arg_177_0.leftChapter, true)
	setActive(arg_177_0.rightChapter, true)
	shiftPanel(arg_177_0.leftChapter, 0, 0, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
	shiftPanel(arg_177_0.rightChapter, 0, 0, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
	shiftPanel(arg_177_0.bottomStage, 0, -arg_177_0.bottomStage.rect.height, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
	shiftPanel(arg_177_0.topChapter, 0, 0, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
	shiftPanel(arg_177_0.topStage, 0, arg_177_0.topStage.rect.height, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
	shiftPanel(arg_177_0.leftStage, -arg_177_0.leftStage.rect.width - 200, 0, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
	shiftPanel(arg_177_0.rightStage, arg_177_0.rightStage.rect.width + 200, 0, 0.3, 0, true, nil, LeanTweenType.easeOutSine)

	if arg_177_0.stageTimer then
		arg_177_0.stageTimer:Stop()

		arg_177_0.stageTimer = nil
	end

	pg.UIMgr.GetInstance():UnblurPanel(arg_177_0.topPanel, arg_177_0._tf)
	arg_177_0:hideAmbushInfo()
	setActive(arg_177_0.strategyInfo, false)

	if arg_177_0.ambushWarning and arg_177_0.ambushWarning.activeSelf then
		arg_177_0.ambushWarning:SetActive(false)
		arg_177_0:unfrozen()
	end

	arg_177_0:onSubLayerContextChange()
	arg_177_0:setChapter(nil)
	arg_177_0:updateEscortInfo()

	if var_177_1 == ChapterConst.TypeSham then
		arg_177_0.contextData.mapIdx = arg_177_0.contextData.chapterMapIdx
		arg_177_0.contextData.chapterMapIdx = nil

		arg_177_0:setMap(arg_177_0:selectMap(arg_177_0.maps))
	elseif var_177_1 == ChapterConst.TypeNone then
		arg_177_0:updateMapItems()
		arg_177_0:switchDifficulty()
		arg_177_0:updateActivityBtns()
		arg_177_0:updateCouldAnimator()
	end
end

function var_0_0.updateStageInfo(arg_182_0)
	local var_182_0 = arg_182_0.contextData.chapterVO
	local var_182_1 = var_182_0:getDataType()
	local var_182_2 = findTF(arg_182_0.topStage, "timer")
	local var_182_3 = findTF(arg_182_0.topStage, "unlimit")

	setWidgetText(var_182_2, "--:--:--")

	if arg_182_0.stageTimer then
		arg_182_0.stageTimer:Stop()
	end

	if var_182_0:getRemainTime() > var_182_0:getConfig("time") or var_182_0:getConfig("time") >= 8640000 then
		setActive(var_182_2, false)
		setActive(var_182_3, true)
	else
		setActive(var_182_2, true)
		setActive(var_182_3, false)

		arg_182_0.stageTimer = Timer.New(function()
			local var_183_0 = var_182_0:getRemainTime()

			setWidgetText(var_182_2, pg.TimeMgr:GetInstance():DescCDTime(var_183_0))
		end, 1, -1)

		arg_182_0.stageTimer:Start()
		arg_182_0.stageTimer.func()
	end
end

function var_0_0.updateFleetBuff(arg_184_0)
	local var_184_0 = arg_184_0.contextData.chapterVO
	local var_184_1 = var_184_0.fleet
	local var_184_2 = var_184_0:getFleetStgIds(var_184_1)
	local var_184_3 = _.map(_.values(var_184_1:getCommanders()), function(arg_185_0)
		return arg_185_0:getSkills()[1]
	end)
	local var_184_4 = findTF(arg_184_0.topStage, "fleet_buffs")
	local var_184_5 = findTF(arg_184_0.topStage, "buff_tpl")

	setActive(var_184_5, false)

	local var_184_6 = UIItemList.New(var_184_4, var_184_5)

	var_184_6:make(function(arg_186_0, arg_186_1, arg_186_2)
		setActive(findTF(arg_186_2, "frame"), false)
		setActive(findTF(arg_186_2, "Text"), false)

		if arg_186_0 == UIItemList.EventUpdate then
			if arg_186_1 + 1 <= #var_184_2 then
				local var_186_0 = pg.strategy_data_template[var_184_2[arg_186_1 + 1]]

				GetImageSpriteFromAtlasAsync("strategyicon/" .. var_186_0.icon, "", arg_186_2)
				onButton(arg_184_0, arg_186_2, function()
					arg_184_0:HandleShowMsgBox({
						yesText = "text_confirm",
						hideNo = true,
						content = "",
						type = MSGBOX_TYPE_SINGLE_ITEM,
						drop = {
							type = DROP_TYPE_STRATEGY,
							id = var_186_0.id,
							cfg = var_186_0
						}
					})
				end, SFX_PANEL)
			else
				local var_186_1 = var_184_3[arg_186_1 + 1 - #var_184_2]

				GetImageSpriteFromAtlasAsync("commanderskillicon/" .. var_186_1:getConfig("icon"), "", arg_186_2)
				setText(findTF(arg_186_2, "Text"), "Lv." .. var_186_1:getConfig("lv"))
				setActive(findTF(arg_186_2, "Text"), true)
				setActive(findTF(arg_186_2, "frame"), true)
				onButton(arg_184_0, arg_186_2, function()
					arg_184_0:emit(LevelMediator2.ON_COMMANDER_SKILL, var_186_1)
				end, SFX_PANEL)
			end
		end
	end)
	var_184_6:align(#var_184_2 + #var_184_3)
	arg_184_0:updateChapterBuff()
end

function var_0_0.updateChapterBuff(arg_189_0)
	local var_189_0 = arg_189_0.contextData.chapterVO
	local var_189_1 = findTF(arg_189_0.topStage, "chapter_buff")
	local var_189_2 = var_189_0:hasMitigation()

	SetActive(var_189_1, var_189_2)

	if var_189_2 then
		local var_189_3 = var_189_0:getRiskLevel()
		local var_189_4 = GetSpriteFromAtlas("passstate", var_189_3 .. "_icon")

		setImageSprite(var_189_1, var_189_4, false)
		onButton(arg_189_0, var_189_1, function()
			if not var_189_0:hasMitigation() then
				return
			end

			arg_189_0:HandleShowMsgBox({
				hideNo = true,
				type = MSGBOX_TYPE_DROP_ITEM,
				name = var_189_0:getChapterState(),
				sprite = var_189_4,
				content = i18n("level_risk_level_mitigation_rate", var_189_0:getRemainPassCount(), var_189_0:getMitigationRate())
			})
		end, SFX_PANEL)
	end
end

function var_0_0.updateShamProgress(arg_191_0)
	local var_191_0 = arg_191_0.contextData.chapterVO
	local var_191_1 = findTF(arg_191_0.topStage, "sham_progress/value")

	setText(var_191_1, var_191_0.progress .. " / " .. ChapterConst.ShamEnemyLimit)
end

function var_0_0.updateAmbushRate(arg_192_0, arg_192_1, arg_192_2)
	local var_192_0 = arg_192_0.contextData.chapterVO

	if not var_192_0:existAmbush() then
		return
	end

	local var_192_1 = var_192_0.fleet
	local var_192_2 = var_192_1:getInvestSums()
	local var_192_3 = var_192_0:getAmbushRate(var_192_1, arg_192_1)
	local var_192_4, var_192_5 = ChapterConst.GetAmbushDisplay(var_192_3)
	local var_192_6 = findTF(arg_192_0.topStage, "ambush/value1")
	local var_192_7 = findTF(arg_192_0.topStage, "ambush/value2")

	setText(var_192_6, math.floor(var_192_2))

	if arg_192_2 and var_192_0:existEnemy(ChapterConst.SubjectPlayer, arg_192_1.row, arg_192_1.column) then
		setText(var_192_7, ChapterConst.EnemyAttackDisplay)
		setTextColor(var_192_7, Color.New(0.9607843137254902, 0.3764705882352941, 0.2823529411764706))
	else
		setText(var_192_7, var_192_4)
		setTextColor(var_192_7, var_192_5)
	end
end

function var_0_0.displayAmbushInfo(arg_193_0, arg_193_1)
	local var_193_0 = arg_193_0.contextData.chapterVO
	local var_193_1 = var_193_0.fleet
	local var_193_2 = var_193_0:getChapterCell(var_193_1.line.row, var_193_1.line.column)
	local var_193_3 = pg.expedition_data_template[var_193_2.attachmentId]
	local var_193_4 = findTF(arg_193_0.ambushInfo, "window")
	local var_193_5 = findTF(arg_193_0.ambushInfo, "window/ship/lv/Text")
	local var_193_6 = findTF(arg_193_0.ambushInfo, "window/ship/icon")
	local var_193_7 = findTF(arg_193_0.ambushInfo, "window/evade/rate")
	local var_193_8 = findTF(arg_193_0.ambushInfo, "window/fight_button")
	local var_193_9 = findTF(arg_193_0.ambushInfo, "window/dodge_button")

	GetImageSpriteFromAtlasAsync("enemies/" .. var_193_3.icon, "", var_193_6)
	setText(var_193_5, var_193_3.level)
	setText(var_193_7, math.floor(var_193_0:getAmbushDodge(var_193_1) * 100) .. "%")
	onButton(arg_193_0, var_193_8, function()
		arg_193_0:emit(LevelMediator2.ON_OP, {
			arg1 = 0,
			type = ChapterConst.OpAmbush,
			id = var_193_1.id
		})
		arg_193_0:hideAmbushInfo()
	end, SFX_UI_WEIGHANCHOR_ATTACK)
	onButton(arg_193_0, var_193_9, function()
		arg_193_0:emit(LevelMediator2.ON_OP, {
			arg1 = 1,
			type = ChapterConst.OpAmbush,
			id = var_193_1.id
		})
		arg_193_0:hideAmbushInfo()
	end, SFX_UI_WEIGHANCHOR_AVOID)
	setActive(arg_193_0.ambushInfo, true)

	var_193_4.localScale = Vector3(1, 0, 1)

	LeanTween.scaleY(var_193_4.gameObject, 1, 0.3):setOnComplete(System.Action(arg_193_1))
end

function var_0_0.hideAmbushInfo(arg_196_0)
	if arg_196_0.ambushInfo and isActive(arg_196_0.ambushInfo) then
		setActive(arg_196_0.ambushInfo, false)
	end
end

function var_0_0.updateStageAchieve(arg_197_0)
	local var_197_0 = arg_197_0.contextData.chapterVO

	if not var_197_0:existAchieve() then
		return
	end

	local var_197_1 = var_197_0.achieves
	local var_197_2 = findTF(arg_197_0.rightStage, "target")

	setActive(var_197_2, true)

	local var_197_3 = findTF(var_197_2, "detail")
	local var_197_4 = findTF(var_197_3, "achieve")
	local var_197_5 = findTF(var_197_3, "achieves")
	local var_197_6 = findTF(var_197_3, "click")
	local var_197_7 = findTF(var_197_2, "collapse")
	local var_197_8 = findTF(var_197_7, "star")
	local var_197_9 = findTF(var_197_7, "stars")

	setActive(var_197_4, false)
	setActive(var_197_8, false)
	removeAllChildren(var_197_5)
	removeAllChildren(var_197_9)

	for iter_197_0, iter_197_1 in ipairs(var_197_1) do
		local var_197_10 = cloneTplTo(var_197_4, var_197_5)
		local var_197_11 = ChapterConst.IsAchieved(iter_197_1)

		setActive(findTF(var_197_10, "star"), var_197_11)

		local var_197_12 = findTF(var_197_10, "desc")

		setText(var_197_12, ChapterConst.GetAchieveDesc(iter_197_1.type, var_197_0))
		setTextColor(var_197_12, var_197_11 and Color.yellow or Color.white)

		cloneTplTo(var_197_8, var_197_9):GetComponent(typeof(Image)).enabled = var_197_11
	end

	onButton(arg_197_0, var_197_6, function()
		shiftPanel(var_197_3, var_197_3.rect.width + 200, nil, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
		shiftPanel(var_197_7, 0, nil, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
	end, SFX_PANEL)
	onButton(arg_197_0, var_197_7, function()
		shiftPanel(var_197_3, 30, nil, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
		shiftPanel(var_197_7, var_197_7.rect.width + 200, nil, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
	end, SFX_PANEL)

	if not arg_197_0.isAchieveFirstInit then
		arg_197_0.isAchieveFirstInit = true

		triggerButton(var_197_6)
	end
end

function var_0_0.updateStageStrategy(arg_200_0)
	local var_200_0 = arg_200_0.contextData.chapterVO
	local var_200_1 = var_200_0.fleet
	local var_200_2 = findTF(arg_200_0.rightStage, "event")
	local var_200_3 = findTF(var_200_2, "detail")
	local var_200_4 = findTF(var_200_3, "click")
	local var_200_5 = findTF(var_200_3, "items")
	local var_200_6 = findTF(var_200_5, "item")
	local var_200_7 = findTF(var_200_2, "collapse")

	setActive(var_200_6, false)

	local var_200_8 = var_200_0:getFleetStgs(var_200_1)
	local var_200_9 = {}
	local var_200_10 = {}

	_.each(var_200_8, function(arg_201_0)
		if pg.strategy_data_template[arg_201_0.id].type == ChapterConst.StgTypeForm then
			table.insert(var_200_9, arg_201_0.id)
		else
			table.insert(var_200_10, arg_201_0)
		end
	end)

	if _.any(var_200_0.fleets, function(arg_202_0)
		return arg_202_0:getFleetType() == FleetType.Submarine
	end) then
		table.insert(var_200_10, 2, {
			id = ChapterConst.StrategySubAutoAttack
		})
		table.insert(var_200_10, 2, {
			id = ChapterConst.StrategyHuntingRange
		})
	end

	local var_200_11 = var_200_1:getFormationStg()

	table.insert(var_200_10, 1, {
		id = var_200_11
	})

	local var_200_12 = UIItemList.New(var_200_5, var_200_6)

	var_200_12:make(function(arg_203_0, arg_203_1, arg_203_2)
		if arg_203_0 == UIItemList.EventUpdate then
			local var_203_0 = var_200_10[arg_203_1 + 1]
			local var_203_1
			local var_203_2

			if var_203_0.id == ChapterConst.StrategyHuntingRange then
				var_203_1 = 1
				var_203_2 = arg_200_0.contextData.huntingRangeVisibility % 2 == 1 and "range_invisible" or "range_visible"
			elseif var_203_0.id == ChapterConst.StrategySubAutoAttack then
				var_203_1 = 1
				var_203_2 = var_200_0.subAutoAttack == 0 and "sub_dont_auto_attack" or "sub_auto_attack"
			else
				local var_203_3 = pg.strategy_data_template[var_203_0.id]

				var_203_1 = var_203_3.type
				var_203_2 = var_203_3.icon
			end

			GetImageSpriteFromAtlasAsync("strategyicon/" .. var_203_2, "", arg_203_2:Find("icon"))
			onButton(arg_200_0, arg_203_2, function()
				if arg_200_0.grid.quadState == ChapterConst.QuadStateStrategy and arg_200_0.grid.quadClickProxy then
					arg_200_0.grid.quadClickProxy()

					return
				end

				if var_203_0.id == ChapterConst.StrategyHuntingRange then
					arg_200_0.grid:toggleHuntingRange()
					var_200_12.callback(arg_203_0, arg_203_1, arg_203_2)
				elseif var_203_0.id == ChapterConst.StrategySubAutoAttack then
					pg.TipsMgr.GetInstance():ShowTips(i18n("ai_change_" .. 1 - var_200_0.subAutoAttack + 1))
					arg_200_0:emit(LevelMediator2.ON_OP, {
						type = ChapterConst.OpSubState,
						arg1 = 1 - var_200_0.subAutoAttack
					})
				elseif var_203_0.id == ChapterConst.StrategyExchange then
					local var_204_0 = var_200_0:getNextValidIndex(var_200_0.findex)

					if var_204_0 > 0 and var_203_0.count > 0 then
						arg_200_0:HandleShowMsgBox({
							content = i18n("levelScene_who_to_exchange"),
							onYes = function()
								arg_200_0:emit(LevelMediator2.ON_OP, {
									type = ChapterConst.OpStrategy,
									id = var_200_1.id,
									arg1 = ChapterConst.StrategyExchange,
									arg2 = var_200_0.fleets[var_204_0].id
								})
							end
						})
					end
				elseif var_203_1 == ChapterConst.StgTypeForm then
					local var_204_1 = var_200_1:getNextStgUser(var_203_0.id)
					local var_204_2 = table.indexof(var_200_9, var_203_0.id)

					arg_200_0:emit(LevelMediator2.ON_OP, {
						type = ChapterConst.OpStrategy,
						id = var_204_1,
						arg1 = var_200_9[var_204_2 % #var_200_9 + 1]
					})
				else
					arg_200_0:displayStrategyInfo(var_203_0)
				end
			end, SFX_PANEL)

			if var_203_1 == 1 then
				setText(arg_203_2:Find("nums"), "")
				setActive(arg_203_2:Find("mask"), false)
				setActive(arg_203_2:Find("selected"), var_200_11 == var_203_0.id)
			else
				setText(arg_203_2:Find("nums"), var_203_0.count)
				setActive(arg_203_2:Find("mask"), var_203_0.count == 0)
				setActive(arg_203_2:Find("selected"), false)
			end
		end
	end)
	var_200_12:align(#var_200_10)
	onButton(arg_200_0, var_200_4, function()
		shiftPanel(var_200_3, var_200_3.rect.width + 200, nil, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
		shiftPanel(var_200_7, 0, nil, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
	end, SFX_PANEL)
	onButton(arg_200_0, var_200_7, function()
		shiftPanel(var_200_3, 30, nil, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
		shiftPanel(var_200_7, var_200_7.rect.width + 200, nil, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
	end, SFX_PANEL)
end

function var_0_0.displayStrategyInfo(arg_208_0, arg_208_1)
	arg_208_0.strategyPanel = arg_208_0.strategyPanel or StrategyPanel.New(arg_208_0.strategyInfo)

	arg_208_0.strategyPanel:attach(arg_208_0)
	arg_208_0.strategyPanel:set(arg_208_1)

	function arg_208_0.strategyPanel.onConfirm()
		local var_209_0 = arg_208_0.contextData.chapterVO
		local var_209_1 = var_209_0:getDataType()
		local var_209_2 = var_209_0.fleet
		local var_209_3 = pg.strategy_data_template[arg_208_1.id]

		if not var_209_2:canUseStrategy(arg_208_1) then
			return
		end

		local var_209_4 = var_209_2:getNextStgUser(arg_208_1.id)

		if var_209_3.type == ChapterConst.StgTypeForm then
			arg_208_0:emit(LevelMediator2.ON_OP, {
				type = ChapterConst.OpStrategy,
				id = var_209_4,
				arg1 = arg_208_1.id
			})
		elseif var_209_3.type == ChapterConst.StgTypeConsume then
			arg_208_0:emit(LevelMediator2.ON_OP, {
				type = ChapterConst.OpStrategy,
				id = var_209_4,
				arg1 = arg_208_1.id
			})
		end

		arg_208_0:hideStrategyInfo()
	end

	function arg_208_0.strategyPanel.onCancel()
		arg_208_0:hideStrategyInfo()
	end
end

function var_0_0.selectStrategyTarget(arg_211_0, arg_211_1, arg_211_2)
	local var_211_0 = arg_211_0.contextData.chapterVO
	local var_211_1 = var_211_0.fleet.line
	local var_211_2 = {}

	if arg_211_1.id == ChapterConst.StrategyAirStrike then
		var_211_2 = var_211_0:calcAreaCells(var_211_1.row, var_211_1.column, arg_211_1.arg[2], arg_211_1.arg[3])
	elseif arg_211_1.id == ChapterConst.StrategyCannon then
		var_211_2 = var_211_0:calcAreaCells(var_211_1.row, var_211_1.column, 0, arg_211_1.arg[2])
	end

	local var_211_3 = _.filter(var_211_2, function(arg_212_0)
		return not var_211_0:existFleet(nil, arg_212_0.row, arg_212_0.column)
	end)

	_.each(var_211_3, function(arg_213_0)
		arg_211_0.grid:shiningTarget(arg_213_0.row, arg_213_0.column, true)
	end)
	arg_211_0.grid:updateQuadCells(ChapterConst.QuadStateStrategy, var_211_3, function(arg_214_0)
		_.each(var_211_3, function(arg_215_0)
			arg_211_0.grid:shiningTarget(arg_215_0.row, arg_215_0.column, false)
		end)

		if arg_214_0 and _.any(var_211_3, function(arg_216_0)
			return arg_216_0.row == arg_214_0.row and arg_216_0.column == arg_214_0.column
		end) and var_211_0:existEnemy(ChapterConst.SubjectPlayer, arg_214_0.row, arg_214_0.column) then
			arg_211_2(arg_214_0.row, arg_214_0.column)
		else
			arg_211_0.grid:updateQuadCells(ChapterConst.QuadStateNormal)
		end
	end)
end

function var_0_0.selectSquareBarrieredCell(arg_217_0, arg_217_1, arg_217_2)
	local var_217_0 = arg_217_0.contextData.chapterVO
	local var_217_1 = var_217_0.fleet.line
	local var_217_2 = var_217_0:calcSquareBarrierCells(var_217_1.row, var_217_1.column, arg_217_1)

	arg_217_0.grid:updateQuadCells(ChapterConst.QuadStateStrategy, var_217_2, function(arg_218_0)
		if arg_218_0 and _.any(var_217_2, function(arg_219_0)
			return arg_219_0.row == arg_218_0.row and arg_219_0.column == arg_218_0.column
		end) then
			arg_217_2(arg_218_0.row, arg_218_0.column)
		else
			arg_217_0.grid:updateQuadCells(ChapterConst.QuadStateNormal)
		end
	end)
end

function var_0_0.hideStrategyInfo(arg_220_0)
	if arg_220_0.strategyPanel then
		arg_220_0.strategyPanel:detach()
	end
end

function var_0_0.updateStageFleet(arg_221_0)
	local var_221_0 = arg_221_0.contextData.chapterVO
	local var_221_1 = findTF(arg_221_0.leftStage, "fleet")
	local var_221_2 = findTF(var_221_1, "shiptpl")
	local var_221_3 = arg_221_0:findTF("fleet_info/number", arg_221_0.topStage)

	setActive(var_221_2, false)
	setText(var_221_3, var_221_0.fleet.id)

	local function var_221_4(arg_222_0, arg_222_1)
		local var_222_0 = UIItemList.New(arg_222_0, var_221_2)

		var_222_0:make(function(arg_223_0, arg_223_1, arg_223_2)
			if arg_223_0 == UIItemList.EventUpdate then
				local var_223_0 = arg_222_1[arg_223_1 + 1]

				updateShip(arg_223_2, var_223_0)

				local var_223_1 = var_223_0.hpRant
				local var_223_2 = var_223_0:getShipProperties()
				local var_223_3 = math.floor((var_223_0.hpChange or 0) / 10000 * var_223_2[AttributeType.Durability])
				local var_223_4 = findTF(arg_223_2, "HP_POP")

				setActive(var_223_4, true)
				setActive(findTF(var_223_4, "heal"), false)
				setActive(findTF(var_223_4, "normal"), false)

				local function var_223_5(arg_224_0, arg_224_1)
					setActive(arg_224_0, true)
					setText(findTF(arg_224_0, "text"), arg_224_1)
					setTextAlpha(findTF(arg_224_0, "text"), 0)
					LeanTween.moveY(arg_224_0, 60, 1)
					LeanTween.textAlpha(findTF(arg_224_0, "text"), 1, 0.3)
					LeanTween.textAlpha(findTF(arg_224_0, "text"), 0, 0.5):setDelay(0.7):setOnComplete(System.Action(function()
						arg_224_0.localPosition = Vector3(0, 0, 0)
					end))
				end

				if var_223_3 > 0 then
					var_223_5(findTF(var_223_4, "heal"), var_223_3)
				elseif var_223_3 < 0 then
					LeanTween.delayedCall(0.6, System.Action(function()
						local var_226_0 = arg_223_2.transform.localPosition.x

						LeanTween.moveX(arg_223_2, var_226_0, 0.05):setEase(LeanTweenType.easeInOutSine):setLoopPingPong(4)
						LeanTween.alpha(findTF(arg_223_2, "red"), 0.5, 0.4)
						LeanTween.alpha(findTF(arg_223_2, "red"), 0, 0.4):setDelay(0.4)
						var_223_5(findTF(var_223_4, "normal"), var_223_3)
					end))
				end

				local var_223_6 = findTF(arg_223_2, "blood")
				local var_223_7 = findTF(arg_223_2, "blood/fillarea/green")
				local var_223_8 = findTF(arg_223_2, "blood/fillarea/red")
				local var_223_9 = var_223_1 < ChapterConst.HpGreen

				setActive(var_223_7, not var_223_9)
				setActive(var_223_8, var_223_9)

				var_223_6:GetComponent(typeof(Slider)).fillRect = var_223_9 and var_223_8 or var_223_7

				setSlider(var_223_6, 0, 10000, var_223_1)
				setActive(findTF(arg_223_2, "repairmask"), var_223_9)

				local var_223_10 = findTF(arg_223_2, "repairmask/icon").gameObject

				if not var_223_9 then
					LeanTween.cancel(var_223_10)
					setImageAlpha(var_223_10, 1)
				end

				if var_223_9 and not LeanTween.isTweening(var_223_10) then
					LeanTween.alpha(rtf(var_223_10), 0, 2):setLoopPingPong()
				end

				onButton(arg_221_0, arg_223_2, function()
					if var_223_9 then
						arg_221_0:displayRepairWindow(var_223_0)
					end
				end, SFX_PANEL)
			end
		end)
		var_222_0:align(#arg_222_1)
	end

	var_221_4(var_221_1:Find("main"), var_221_0.fleet:getShipsByTeam(TeamType.Main, true))
	var_221_4(var_221_1:Find("vanguard"), var_221_0.fleet:getShipsByTeam(TeamType.Vanguard, true))
	var_221_0.fleet:clearShipHpChange()
end

function var_0_0.displayRepairWindow(arg_228_0, arg_228_1)
	local var_228_0 = arg_228_0.contextData.chapterVO
	local var_228_1 = var_228_0:getDataType()
	local var_228_2 = getProxy(ChapterProxy)
	local var_228_3
	local var_228_4
	local var_228_5
	local var_228_6

	if var_228_1 == ChapterConst.TypeSham then
		var_228_3 = var_228_0.repairTimes
		var_228_4, var_228_5, var_228_6 = ChapterConst.GetShamRepairParams()
	elseif var_228_1 == ChapterConst.TypeNone then
		var_228_3 = var_228_2.repairTimes
		var_228_4, var_228_5, var_228_6 = ChapterConst.GetRepairParams()
	end

	arg_228_0.repairPanel = arg_228_0.repairPanel or RepairPanel.New(arg_228_0.repairWindow)

	arg_228_0.repairPanel:attach(arg_228_0)
	arg_228_0.repairPanel:set(var_228_3, var_228_4, var_228_5, var_228_6)

	function arg_228_0.repairPanel.onConfirm()
		if var_228_4 - math.min(var_228_3, var_228_4) == 0 and arg_228_0.player:getTotalGem() < var_228_6 then
			pg.TipsMgr:GetInstance():ShowTips(i18n("common_no_rmb"))

			return
		end

		arg_228_0:emit(LevelMediator2.ON_OP, {
			type = ChapterConst.OpRepair,
			id = var_228_0.fleet.id,
			arg1 = arg_228_1.id
		})
		arg_228_0:hideRepairWindow()
	end

	function arg_228_0.repairPanel.onCancel()
		arg_228_0:hideRepairWindow()
	end
end

function var_0_0.hideRepairWindow(arg_231_0)
	if arg_231_0.repairPanel then
		arg_231_0.repairPanel:detach()
	end
end

function var_0_0.displayRemasterPanel(arg_232_0)
	local var_232_0 = getProxy(ChapterProxy)

	arg_232_0.remasterPanel = arg_232_0.remasterPanel or RemasterPanel.New(arg_232_0.remasterWindow)

	arg_232_0.remasterPanel:attach(arg_232_0)

	local var_232_1 = {}
	local var_232_2 = pg.TimeMgr.GetInstance()

	for iter_232_0, iter_232_1 in ipairs(pg.re_map_template.all) do
		local var_232_3 = pg.re_map_template[iter_232_1]

		table.insert(var_232_1, var_232_3)
	end

	arg_232_0.remasterPanel:set(var_232_1, var_232_0.remasterTickets)

	function arg_232_0.remasterPanel.onItem(arg_233_0)
		arg_232_0:setMap(pg.chapter_template[arg_233_0.config_data[1]].map)
		arg_232_0:hideRemasterPanel()
	end

	function arg_232_0.remasterPanel.onCancel()
		arg_232_0:hideRemasterPanel()
	end

	pg.UIMgr.GetInstance():BlurPanel(arg_232_0.remasterPanel._tf)
end

function var_0_0.hideRemasterPanel(arg_235_0)
	if arg_235_0.remasterPanel then
		arg_235_0.remasterPanel:detach()
		pg.UIMgr.GetInstance():UnblurPanel(arg_235_0.remasterPanel._tf, arg_235_0._tf)
		setParent(arg_235_0.remasterPanel._tf, arg_235_0.topPanel, false)
	end
end

function var_0_0.initGrid(arg_236_0)
	local var_236_0 = arg_236_0.contextData.chapterVO
	local var_236_1 = var_236_0:getDataType()

	setActive(arg_236_0.uiMain, true)

	arg_236_0.levelGrid.localEulerAngles = Vector3(var_236_0.theme.angle, 0, 0)
	arg_236_0.grid = LevelGrid.New(arg_236_0.dragLayer)

	arg_236_0.grid:attach(arg_236_0)
	arg_236_0.grid:setItems(arg_236_0.shipTpl, arg_236_0.subTpl, arg_236_0.transportTpl, arg_236_0.transportTargetTpl, arg_236_0.enemyTpl, arg_236_0.deadTpl, arg_236_0.boxTpl, arg_236_0.supplyTpl, arg_236_0.rivalTpl, arg_236_0.championTpl, arg_236_0.spineTpl, arg_236_0.oniTpl, arg_236_0.oniTargetTpl, arg_236_0.bombEnemyTpl, arg_236_0.arrowTarget)

	function arg_236_0.grid.onCellClick(arg_237_0)
		arg_236_0:clickGridCell(arg_237_0)
	end

	if var_236_1 == ChapterConst.TypeNone then
		function arg_236_0.grid.onShipStepChange(arg_238_0)
			arg_236_0:updateAmbushRate(arg_238_0)
		end
	end

	function arg_236_0.grid.onShipArrived()
		arg_236_0:overrideChapter()

		local var_239_0 = arg_236_0.contextData.chapterVO

		arg_236_0:updateAmbushRate(var_239_0.fleet.line, true)
		arg_236_0:updateStageStrategy()
	end

	arg_236_0.grid:initAll()
	arg_236_0:enableLevelCamera()
end

function var_0_0.destroyGrid(arg_240_0)
	if arg_240_0.grid then
		arg_240_0.grid:detach()

		arg_240_0.grid = nil

		arg_240_0:disableLevelCamera()
		setActive(arg_240_0.dragLayer, true)
		setActive(arg_240_0.uiMain, false)
	end
end

function var_0_0.clickGridCell(arg_241_0, arg_241_1)
	if not arg_241_0:isfrozen() then
		local var_241_0 = arg_241_0.contextData.chapterVO
		local var_241_1 = var_241_0:getDataType()
		local var_241_2 = var_241_0.fleet
		local var_241_3 = var_241_0:getChapterCell(var_241_2.line.row, var_241_2.line.column)
		local var_241_4 = _.detect(var_241_0.fleets, function(arg_242_0)
			return arg_242_0:getFleetType() == FleetType.Normal and arg_242_0.line.row == arg_241_1.row and arg_242_0.line.column == arg_241_1.column
		end)

		if var_241_4 and var_241_1 == ChapterConst.TypeNone and var_241_4:isValid() and var_241_4.id ~= var_241_2.id then
			arg_241_0:emit(LevelMediator2.ON_OP, {
				type = ChapterConst.OpSwitch,
				id = var_241_4.id
			})

			return
		end

		if var_241_0:checkAnyInteractive() then
			triggerButton(arg_241_0.funcBtn)
		elseif var_241_0:getRound() == ChapterConst.RoundEnemy then
			arg_241_0:emit(LevelMediator2.ON_OP, {
				type = ChapterConst.OpEnemyRound
			})
		elseif var_241_4 and var_241_1 == ChapterConst.TypeSham then
			arg_241_0:emit(LevelMediator2.ON_OPEN_SHAM_PRE_COMABT)
		elseif arg_241_1.row ~= var_241_2.line.row or arg_241_1.column ~= var_241_2.line.column then
			local var_241_5 = var_241_0:getChapterCell(arg_241_1.row, arg_241_1.column)

			if var_241_5.attachment == ChapterConst.AttachStory and var_241_5.data == ChapterConst.StoryObstacle and var_241_5.flag == 3 then
				pg.TipsMgr:GetInstance():ShowTips(i18n("map_event_stop_tip"))

				return
			elseif not var_241_0:considerAsStayPoint(ChapterConst.SubjectPlayer, arg_241_1.row, arg_241_1.column) then
				return
			elseif var_241_0:existMoveLimit() then
				local var_241_6 = var_241_0:calcWalkableCells(ChapterConst.SubjectPlayer, var_241_2.line.row, var_241_2.line.column, var_241_2:getSpeed())

				if not _.any(var_241_6, function(arg_243_0)
					return arg_243_0.row == arg_241_1.row and arg_243_0.column == arg_241_1.column
				end) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("destination_not_in_range"))

					return
				end
			end

			local var_241_7 = var_241_0:findPath(ChapterConst.SubjectPlayer, var_241_2.line, {
				row = arg_241_1.row,
				column = arg_241_1.column
			})

			if var_241_7 < PathFinding.PrioObstacle then
				arg_241_0:emit(LevelMediator2.ON_OP, {
					type = ChapterConst.OpMove,
					id = var_241_2.id,
					arg1 = arg_241_1.row,
					arg2 = arg_241_1.column
				})
			elseif var_241_7 < PathFinding.PrioForbidden then
				pg.TipsMgr:GetInstance():ShowTips(i18n("destination_can_not_reach"))
			else
				pg.TipsMgr:GetInstance():ShowTips(i18n("destination_can_not_reach"))
			end
		end
	end
end

function var_0_0.tryAutoTrigger(arg_244_0)
	if not arg_244_0:doSafeCheck() then
		local var_244_0 = arg_244_0.contextData.chapterVO

		if var_244_0:checkAnyInteractive() then
			triggerButton(arg_244_0.funcBtn)
		elseif var_244_0:getRound() == ChapterConst.RoundEnemy then
			arg_244_0:emit(LevelMediator2.ON_OP, {
				type = ChapterConst.OpEnemyRound
			})
		elseif var_244_0:existMoveLimit() and var_244_0:getRound() == ChapterConst.RoundPlayer then
			arg_244_0.grid:updateQuadCells(ChapterConst.QuadStateNormal)
		end
	end
end

function var_0_0.tryAutoAction(arg_245_0)
	local var_245_0 = arg_245_0.contextData.chapterVO
	local var_245_1

	var_245_1 = coroutine.wrap(function()
		local var_246_0 = false
		local var_246_1 = false

		for iter_246_0, iter_246_1 in pairs(var_245_0.cells) do
			if iter_246_1.trait == ChapterConst.TraitLurk then
				var_246_0 = true

				break
			end
		end

		for iter_246_2, iter_246_3 in ipairs(var_245_0.champions) do
			if iter_246_3.trait == ChapterConst.TraitLurk then
				var_246_0 = true

				if iter_246_3.attachment == ChapterConst.AttachOni then
					var_246_1 = iter_246_3

					break
				end
			end
		end

		local var_246_2 = var_245_0:isPlayingWithBombEnemy()
		local var_246_3 = var_245_0:findChapterCell(ChapterConst.AttachBoss)

		if var_246_3 and var_246_3.flag == 1 or var_245_0:existOni() then
			local var_246_4 = var_245_0.defeatCount
			local var_246_5 = var_245_0:getDefeatStory(var_246_4)

			if var_246_5 and type(var_246_5) == "number" and not pg.StoryMgr.GetInstance():IsPlayed(var_246_5) then
				pg.m02:sendNotification(GAME.STORY_UPDATE, {
					storyId = var_246_5
				})
				arg_245_0:emit(LevelMediator2.ON_PERFORM_COMBAT, var_246_5)
			end

			if var_246_5 and type(var_246_5) == "string" then
				pg.StoryMgr.GetInstance():Play(var_246_5)
			end
		end

		if var_246_0 then
			arg_245_0:frozen()

			if var_246_1 or var_246_2 then
				local var_246_6

				if var_246_1 then
					var_246_6 = "SpUnit"
				end

				if var_246_2 then
					var_246_6 = "SpBomb"
				end

				if var_246_6 then
					arg_245_0:doPlayAnim(var_246_6, function(arg_247_0)
						setActive(arg_247_0, false)
						var_245_1()
					end)
					coroutine.yield()
				end

				local var_246_7 = var_245_0:getSpAppearStory()

				if var_246_7 and #var_246_7 > 0 then
					pg.StoryMgr.GetInstance():Play(var_246_7, function()
						local var_248_0 = var_245_0:getSpAppearGuide()

						if var_248_0 and #var_248_0 > 0 then
							pg.SystemGuideMgr:GetInstance():PlayByGuideId(var_248_0, {}, onNextTick(var_245_1))
						else
							onNextTick(var_245_1)
						end
					end)
					coroutine.yield()
				end
			else
				arg_245_0:doTracking(var_245_1)
				coroutine.yield()
			end

			if not arg_245_0.contextData.chapterVO then
				return
			end

			arg_245_0:tryPlayChapterStory()

			local var_246_8 = var_245_0:findChapterCell(ChapterConst.AttachBoss)

			if var_246_8 and var_246_8.trait == ChapterConst.TraitLurk then
				arg_245_0.grid:focusOnCell(var_246_8, var_245_1)
				coroutine.yield()
			end

			arg_245_0:updateTrait(ChapterConst.TraitVirgin)
			arg_245_0.grid:updateAttachments()
			arg_245_0.grid:updateChampions()
			arg_245_0:updateTrait(ChapterConst.TraitNone)
			arg_245_0:overrideChapter()
			Timer.New(var_245_1, 0.5, 1):Start()
			coroutine.yield()
			arg_245_0:unfrozen()
		end

		if not arg_245_0:doSafeCheck() then
			arg_245_0.grid:updateQuadCells(ChapterConst.QuadStateNormal)
		end
	end)

	var_245_1()
end

function var_0_0.doSafeCheck(arg_249_0)
	local var_249_0 = arg_249_0.contextData.chapterVO
	local var_249_1 = var_249_0:getDataType()
	local var_249_2 = var_249_0.fleet
	local var_249_3 = var_249_2.line

	_.each(var_249_0.fleets, function(arg_250_0)
		if arg_250_0:getFleetType() == FleetType.Submarine and not arg_250_0:isValid() then
			arg_249_0:emit(LevelMediator2.ON_OP, {
				type = ChapterConst.OpRetreat,
				id = arg_250_0.id
			})
		end
	end)

	if var_249_0:getPlayType() == ChapterConst.TypeTransport then
		local var_249_4 = _.detect(var_249_0.fleets, function(arg_251_0)
			return arg_251_0:getFleetType() == FleetType.Transport
		end)
		local var_249_5 = var_249_0:findChapterCell(ChapterConst.AttachTransport_Target)

		assert(var_249_4, "transport fleet not exist.")
		assert(var_249_5, "transport target not exist.")

		if not var_249_4:isValid() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("levelScene_escort_lose"))
			arg_249_0:emit(LevelMediator2.ON_OP, {
				type = ChapterConst.OpRetreat
			})

			return true
		elseif var_249_4.line.row == var_249_5.row and var_249_4.line.column == var_249_5.column and not var_249_0:existEnemy(ChapterConst.SubjectPlayer, var_249_5.row, var_249_5.column) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("levelScene_escort_win"))
			arg_249_0:emit(LevelMediator2.ON_OP, {
				win = true,
				type = ChapterConst.OpRetreat
			})

			return true
		end
	end

	if var_249_0:existOni() then
		local var_249_6 = var_249_0:checkOniState()

		if var_249_6 == 1 then
			arg_249_0:emit(LevelMediator2.ON_OP, {
				win = true,
				type = ChapterConst.OpRetreat
			})

			return true
		elseif var_249_6 == 2 then
			arg_249_0:emit(LevelMediator2.ON_OP, {
				type = ChapterConst.OpRetreat
			})

			return true
		end
	elseif var_249_0:isPlayingWithBombEnemy() then
		if var_249_0:getBombChapterInfo().action_times * 2 <= var_249_0.roundIndex then
			arg_249_0:emit(LevelMediator2.ON_OP, {
				type = ChapterConst.OpRetreat
			})

			return true
		end
	else
		local var_249_7 = var_249_0:findChapterCell(ChapterConst.AttachBoss)

		if var_249_7 and var_249_7.flag == 1 then
			arg_249_0:emit(LevelMediator2.ON_OP, {
				win = true,
				type = ChapterConst.OpRetreat
			})

			local var_249_8 = pg.TimeMgr.GetInstance()

			if var_249_0:getConfig("type") == Chapter.CustomFleet and not var_249_0:isActivity() and var_249_8:IsSameDay(var_249_0:getStartTime(), var_249_8:GetServerTime()) then
				getProxy(DailyLevelProxy):EliteCountPlus()
			end

			pg.TipsMgr:GetInstance():ShowTips(i18n("levelScene_chapter_win"))

			local var_249_9 = getProxy(PlayerProxy):getData()

			if var_249_0.id == 103 and not var_249_9:GetCommonFlag(BATTLE_AUTO_ENABLED) then
				arg_249_0:HandleShowMsgBox({
					modal = true,
					hideNo = true,
					content = i18n("battle_autobot_unlock")
				})
				arg_249_0:emit(LevelMediator2.NOTICE_AUTOBOT_ENABLED, {})
			end

			return true
		end
	end

	if var_249_1 == ChapterConst.TypeSham and var_249_0.progress >= ChapterConst.ShamEnemyLimit then
		if var_249_0.shamResetCount < ChapterConst.ShamResetCountLimit then
			arg_249_0:HandleShowMsgBox({
				modal = true,
				content = i18n("sham_count_reset"),
				onYes = function()
					arg_249_0:emit(LevelMediator2.ON_OP, {
						type = ChapterConst.OpRetreat
					})
				end,
				onNo = function()
					arg_249_0:switchToMap()
				end
			})
		else
			arg_249_0:HandleShowMsgBox({
				modal = true,
				hideNo = true,
				content = i18n("sham_count_limit"),
				onYes = function()
					arg_249_0:switchToMap()
				end,
				onNo = function()
					arg_249_0:switchToMap()
				end
			})
		end

		return true
	end

	if not var_249_0:inWartime() then
		arg_249_0:emit(LevelMediator2.ON_TIME_UP)

		return true
	end

	if not var_249_2:isValid() then
		if var_249_1 == ChapterConst.TypeSham then
			local var_249_10 = getProxy(ContextProxy):getContextByMediator(LevelMediator2)

			if not (var_249_10 and var_249_10:getContextByMediator(ShamPreCombatMediator)) then
				local function var_249_11()
					arg_249_0:emit(LevelMediator2.ON_OPEN_SHAM_PRE_COMABT)
				end

				arg_249_0:HandleShowMsgBox({
					modal = true,
					content = i18n("formation_reform_tip"),
					onYes = var_249_11
				})
			end

			return true
		elseif var_249_1 == ChapterConst.TypeNone then
			local var_249_12 = var_249_0:getNextValidIndex()

			if var_249_12 > 0 then
				local var_249_13 = var_249_0.fleets[var_249_12]

				local function var_249_14()
					arg_249_0:emit(LevelMediator2.ON_OP, {
						type = ChapterConst.OpSwitch,
						id = var_249_13.id
					})
				end

				arg_249_0:HandleShowMsgBox({
					modal = true,
					hideNo = true,
					content = i18n("formation_switch_tip", var_249_13.name),
					onYes = var_249_14,
					onNo = var_249_14
				})
			else
				local function var_249_15()
					arg_249_0:emit(LevelMediator2.ON_OP, {
						type = ChapterConst.OpRetreat
					})
				end

				arg_249_0:HandleShowMsgBox({
					modal = true,
					hideNo = true,
					content = i18n("formation_invalide"),
					onYes = var_249_15,
					onNo = var_249_15
				})
			end

			return true
		end
	end

	local var_249_16 = var_249_0:getConfig("act_id")

	if not arg_249_0.contextData.map:isRemaster() and var_249_16 ~= 0 then
		local var_249_17 = getProxy(ActivityProxy):getActivityById(var_249_16)

		if not var_249_17 or var_249_17:isEnd() then
			arg_249_0:emit(LevelMediator2.ON_OP, {
				type = ChapterConst.OpRetreat
			})

			return true
		end
	end

	local var_249_18 = var_249_0:getChapterCell(var_249_3.row, var_249_3.column)

	if var_249_18.attachment == ChapterConst.AttachBox and var_249_18.flag ~= 1 then
		triggerButton(arg_249_0.funcBtn)

		return true
	end

	return false
end

function var_0_0.tryPlayChapterStory(arg_259_0)
	local var_259_0 = arg_259_0.contextData.chapterVO

	if var_259_0:getDataType() == ChapterConst.TypeNone then
		local var_259_1 = var_259_0:getConfig("story_refresh")
		local var_259_2 = var_259_0:getWaveCount()

		if var_259_1 and var_259_1[var_259_2] and var_259_1[var_259_2] ~= "" then
			if var_259_2 == 1 and pg.map_event_list[var_259_0.id] and pg.map_event_list[var_259_0.id].help_open == 1 then
				pg.StoryMgr.GetInstance():Play(var_259_1[var_259_2], function()
					if PlayerPrefs.GetInt("help_displayed_on_" .. var_259_0.id, 0) == 0 then
						triggerButton(GameObject.Find("OverlayCamera/Overlay/UIMain/top/bottom_stage/help_button"))
						PlayerPrefs.SetInt("help_displayed_on_" .. var_259_0.id, 1)
					end
				end)
			else
				pg.StoryMgr.GetInstance():Play(var_259_1[var_259_2])
			end
		elseif var_259_2 == 1 and pg.map_event_list[var_259_0.id] and pg.map_event_list[var_259_0.id].help_open == 1 and PlayerPrefs.GetInt("help_displayed_on_" .. var_259_0.id, 0) == 0 then
			triggerButton(GameObject.Find("OverlayCamera/Overlay/UIMain/top/bottom_stage/help_button"))
			PlayerPrefs.SetInt("help_displayed_on_" .. var_259_0.id, 1)
		end

		local var_259_3 = var_259_0:getConfig("story_refresh_boss")

		if var_259_3 and var_259_3 ~= "" and var_259_0:bossRefreshed() then
			pg.StoryMgr.GetInstance():Play(var_259_3)
		end
	end

	if var_259_0:getPlayType() == ChapterConst.TypeMainSub then
		pg.StoryMgr:GetInstance():PlayGuide("NG003")
	elseif var_259_0.id == 1160002 then
		pg.StoryMgr:GetInstance():PlayGuide("NG0011")
	elseif var_259_0.id == 1200001 then
		pg.GuideMgr:GetInstance():play("NG0014")
	end
end

function var_0_0.doTracking(arg_261_0, arg_261_1)
	arg_261_0:frozen()

	local function var_261_0()
		arg_261_0.radar:SetActive(true)

		local var_262_0 = tf(arg_261_0.radar)

		var_262_0:SetParent(arg_261_0.topPanel, false)
		var_262_0:SetSiblingIndex(1)
		var_262_0:GetComponent("DftAniEvent"):SetEndEvent(function(arg_263_0)
			arg_261_0.radar:SetActive(false)
			arg_261_0:unfrozen()
			arg_261_1()
		end)
		playSoundEffect(SFX_UI_WEIGHANCHOR_SEARCH)
	end

	if not arg_261_0.radar then
		PoolMgr.GetInstance():GetUI("RadarEffectUI", true, function(arg_264_0)
			arg_264_0:SetActive(true)

			arg_261_0.radar = arg_264_0

			var_261_0()
		end)
	else
		var_261_0()
	end
end

function var_0_0.destroyTracking(arg_265_0)
	if arg_265_0.radar then
		PoolMgr.GetInstance():ReturnUI("RadarEffectUI", arg_265_0.radar)

		arg_265_0.radar = nil
	end
end

function var_0_0.doAmbushWarning(arg_266_0, arg_266_1)
	arg_266_0:frozen()

	local function var_266_0()
		arg_266_0.ambushWarning:SetActive(true)

		local var_267_0 = tf(arg_266_0.ambushWarning)

		var_267_0:SetParent(arg_266_0.topPanel, false)
		var_267_0:SetSiblingIndex(1)

		local var_267_1 = var_267_0:GetComponent("DftAniEvent")

		var_267_1:SetTriggerEvent(function(arg_268_0)
			arg_266_1()
		end)
		var_267_1:SetEndEvent(function(arg_269_0)
			arg_266_0.ambushWarning:SetActive(false)
			arg_266_0:unfrozen()
		end)
		playSoundEffect(SFX_UI_WARNING)
		Timer.New(function()
			playSoundEffect(SFX_UI_WARNING)
		end, 1, 1):Start()
	end

	if not arg_266_0.ambushWarning then
		PoolMgr.GetInstance():GetUI("ambushwarnui", true, function(arg_271_0)
			arg_271_0:SetActive(true)

			arg_266_0.ambushWarning = arg_271_0

			var_266_0()
		end)
	else
		var_266_0()
	end
end

function var_0_0.destroyAmbushWarn(arg_272_0)
	if arg_272_0.ambushWarning then
		PoolMgr.GetInstance():ReturnUI("ambushwarnui", arg_272_0.ambushWarning)

		arg_272_0.ambushWarning = nil
	end
end

function var_0_0.doPlayAirStrike(arg_273_0, arg_273_1, arg_273_2, arg_273_3)
	local function var_273_0()
		arg_273_0.playing = true

		arg_273_0:frozen()
		arg_273_0.airStrike:SetActive(true)

		local var_274_0 = tf(arg_273_0.airStrike)

		var_274_0:SetParent(pg.UIMgr:GetInstance().OverlayMain.transform, false)
		var_274_0:SetAsLastSibling()
		setActive(var_274_0:Find("words/be_striked"), arg_273_1 == ChapterConst.SubjectChampion)
		setActive(var_274_0:Find("words/strike_enemy"), arg_273_1 == ChapterConst.SubjectPlayer)

		local function var_274_1()
			arg_273_0.playing = false

			SetActive(arg_273_0.airStrike, false)

			if arg_273_3 then
				arg_273_3()
			end

			arg_273_0:unfrozen()
		end

		var_274_0:GetComponent("DftAniEvent"):SetEndEvent(var_274_1)

		if arg_273_2 then
			onButton(arg_273_0, var_274_0, var_274_1, SFX_PANEL)
		else
			removeOnButton(var_274_0)
		end

		playSoundEffect(SFX_UI_WARNING)
	end

	if not arg_273_0.airStrike then
		PoolMgr.GetInstance():GetUI("AirStrike", true, function(arg_276_0)
			arg_276_0:SetActive(true)

			arg_273_0.airStrike = arg_276_0

			var_273_0()
		end)
	else
		var_273_0()
	end
end

function var_0_0.destroyAirStrike(arg_277_0)
	if arg_277_0.airStrike then
		arg_277_0.airStrike:GetComponent("DftAniEvent"):SetEndEvent(nil)
		PoolMgr.GetInstance():ReturnUI("AirStrike", arg_277_0.airStrike)

		arg_277_0.airStrike = nil
	end
end

function var_0_0.doPlayAnim(arg_278_0, arg_278_1, arg_278_2, arg_278_3)
	arg_278_0:frozen()

	arg_278_0.uiAnims = arg_278_0.uiAnims or {}

	local var_278_0 = arg_278_0.uiAnims[arg_278_1]

	local function var_278_1()
		arg_278_0.playing = true

		var_278_0:SetActive(true)

		if arg_278_3 then
			arg_278_3(var_278_0)
		end

		local var_279_0 = tf(var_278_0)

		var_279_0:SetParent(arg_278_0.topPanel, false)
		var_279_0:SetAsLastSibling()
		var_279_0:GetComponent("DftAniEvent"):SetEndEvent(function(arg_280_0)
			arg_278_0.playing = false

			arg_278_2(var_278_0)
			arg_278_0:unfrozen()
		end)
		playSoundEffect(SFX_UI_WARNING)
	end

	if not var_278_0 then
		PoolMgr.GetInstance():GetUI(arg_278_1, true, function(arg_281_0)
			arg_281_0:SetActive(true)

			arg_278_0.uiAnims[arg_278_1] = arg_281_0
			var_278_0 = arg_278_0.uiAnims[arg_278_1]

			var_278_1()
		end)
	else
		var_278_1()
	end
end

function var_0_0.destroyUIAnims(arg_282_0)
	if arg_282_0.uiAnims then
		for iter_282_0, iter_282_1 in pairs(arg_282_0.uiAnims) do
			iter_282_1:GetComponent("DftAniEvent"):SetEndEvent(nil)
			PoolMgr.GetInstance():ReturnUI(iter_282_0, iter_282_1)
		end

		arg_282_0.uiAnims = nil
	end
end

function var_0_0.doPlayTorpedo(arg_283_0, arg_283_1)
	local function var_283_0()
		arg_283_0.playing = true

		arg_283_0:frozen()
		arg_283_0.torpetoAni:SetActive(true)

		local var_284_0 = tf(arg_283_0.torpetoAni)

		var_284_0:SetParent(arg_283_0.topPanel, false)
		var_284_0:SetAsLastSibling()
		var_284_0:GetComponent("DftAniEvent"):SetEndEvent(function(arg_285_0)
			arg_283_0.playing = false

			SetActive(arg_283_0.torpetoAni, false)

			if arg_283_1 then
				arg_283_1()
			end

			arg_283_0:unfrozen()
		end)
		playSoundEffect(SFX_UI_WARNING)
	end

	if not arg_283_0.torpetoAni then
		PoolMgr.GetInstance():GetUI("Torpeto", true, function(arg_286_0)
			arg_286_0:SetActive(true)

			arg_283_0.torpetoAni = arg_286_0

			var_283_0()
		end)
	else
		var_283_0()
	end
end

function var_0_0.destroyTorpedo(arg_287_0)
	if arg_287_0.torpetoAni then
		arg_287_0.torpetoAni:GetComponent("DftAniEvent"):SetEndEvent(nil)
		PoolMgr.GetInstance():ReturnUI("Torpeto", arg_287_0.torpetoAni)

		arg_287_0.torpetoAni = nil
	end
end

function var_0_0.doPlayStrikeAnim(arg_288_0, arg_288_1, arg_288_2, arg_288_3)
	arg_288_0.strikeAnims = arg_288_0.strikeAnims or {}

	local var_288_0
	local var_288_1
	local var_288_2

	local function var_288_3()
		if coroutine.status(var_288_2) == "suspended" then
			local var_289_0, var_289_1 = coroutine.resume(var_288_2)

			assert(var_289_0, var_289_1)
		end
	end

	var_288_2 = coroutine.create(function()
		arg_288_0.playing = true

		arg_288_0:frozen()

		local var_290_0 = arg_288_0.strikeAnims[arg_288_2]

		setActive(var_290_0, true)

		local var_290_1 = tf(var_290_0)
		local var_290_2 = findTF(var_290_1, "torpedo")
		local var_290_3 = findTF(var_290_1, "mask/painting")
		local var_290_4 = findTF(var_290_1, "ship")

		setParent(var_288_0, var_290_3:Find("fitter"), false)
		setParent(var_288_1, var_290_4, false)
		setActive(var_290_4, false)
		setActive(var_290_2, false)
		var_290_1:SetParent(pg.UIMgr:GetInstance().OverlayMain.transform, false)
		var_290_1:SetAsLastSibling()

		local var_290_5 = var_290_1:GetComponent("DftAniEvent")
		local var_290_6 = var_288_1:GetComponent("SpineAnimUI")
		local var_290_7 = var_290_6:GetComponent("SkeletonGraphic")

		var_290_5:SetStartEvent(function(arg_291_0)
			var_290_6:SetAction("attack", 0)

			var_290_7.freeze = true
		end)
		var_290_5:SetTriggerEvent(function(arg_292_0)
			var_290_7.freeze = false

			var_290_6:SetActionCallBack(function(arg_293_0)
				if arg_293_0 == "action" then
					-- block empty
				elseif arg_293_0 == "finish" then
					var_290_7.freeze = true
				end
			end)
		end)
		var_290_5:SetEndEvent(function(arg_294_0)
			var_290_7.freeze = false

			var_288_3()
		end)
		onButton(arg_288_0, var_290_1, var_288_3, SFX_CANCEL)
		coroutine.yield()

		var_290_7.freeze = false

		retPaintingPrefab(var_290_3, arg_288_1:getPainting())
		PoolMgr.GetInstance():ReturnSpineChar(arg_288_1:getPrefab(), var_288_1)
		setActive(var_290_0, false)

		arg_288_0.playing = false

		arg_288_0:unfrozen()

		if arg_288_3 then
			arg_288_3()
		end
	end)

	local function var_288_4()
		if arg_288_0.strikeAnims[arg_288_2] and var_288_0 and var_288_1 then
			var_288_3()
		end
	end

	PoolMgr.GetInstance():GetPainting(arg_288_1:getPainting(), true, function(arg_296_0)
		var_288_0 = arg_296_0

		var_288_4()
	end)
	PoolMgr.GetInstance():GetSpineChar(arg_288_1:getPrefab(), true, function(arg_297_0)
		var_288_1 = arg_297_0
		var_288_1.transform.localScale = Vector3.one

		var_288_4()
	end)

	if not arg_288_0.strikeAnims[arg_288_2] then
		PoolMgr.GetInstance():GetUI(arg_288_2, true, function(arg_298_0)
			arg_288_0.strikeAnims[arg_288_2] = arg_298_0

			var_288_4()
		end)
	end
end

function var_0_0.destroyStrikeAnim(arg_299_0)
	if arg_299_0.strikeAnims then
		for iter_299_0, iter_299_1 in pairs(arg_299_0.strikeAnims) do
			iter_299_1:GetComponent("DftAniEvent"):SetEndEvent(nil)
			PoolMgr.GetInstance():ReturnUI(iter_299_0, iter_299_1)
		end

		arg_299_0.strikeAnims = nil
	end
end

function var_0_0.doSignalSearch(arg_300_0, arg_300_1)
	arg_300_0:frozen()

	local function var_300_0()
		arg_300_0.playing = true

		arg_300_0.signalAni:SetActive(true)

		local var_301_0 = tf(arg_300_0.signalAni)

		var_301_0:SetParent(arg_300_0.topPanel, false)
		var_301_0:SetAsLastSibling()
		var_301_0:GetComponent("DftAniEvent"):SetEndEvent(function(arg_302_0)
			arg_300_0.playing = false

			SetActive(arg_300_0.signalAni, false)

			if arg_300_1 then
				arg_300_1()
			end

			arg_300_0:unfrozen()
		end)
		playSoundEffect(SFX_UI_WARNING)
	end

	if not arg_300_0.signalAni then
		PoolMgr.GetInstance():GetUI("SignalUI", true, function(arg_303_0)
			arg_303_0:SetActive(true)

			arg_300_0.signalAni = arg_303_0

			var_300_0()
		end)
	else
		var_300_0()
	end
end

function var_0_0.destroySignalSearch(arg_304_0)
	if arg_304_0.signalAni then
		arg_304_0.signalAni:GetComponent("DftAniEvent"):SetEndEvent(nil)
		PoolMgr.GetInstance():ReturnUI("SignalUI", arg_304_0.signalAni)

		arg_304_0.signalAni = nil
	end
end

function var_0_0.doPlayCommander(arg_305_0, arg_305_1, arg_305_2)
	arg_305_0:frozen()
	setActive(arg_305_0.commanderTinkle, true)

	local var_305_0 = arg_305_1:getSkills()

	setText(arg_305_0.commanderTinkle:Find("name"), #var_305_0 > 0 and var_305_0[1]:getConfig("name") or "")
	setImageSprite(arg_305_0.commanderTinkle:Find("icon"), GetSpriteFromAtlas("commanderhrz/" .. arg_305_1:getConfig("painting"), ""))

	local var_305_1 = arg_305_0.commanderTinkle:GetComponent(typeof(CanvasGroup))

	var_305_1.alpha = 0

	local var_305_2 = Vector2(248, 237)

	LeanTween.value(go(arg_305_0.commanderTinkle), 0, 1, 0.5):setOnUpdate(System.Action_float(function(arg_306_0)
		local var_306_0 = arg_305_0.commanderTinkle.localPosition

		var_306_0.x = var_305_2.x + -100 * (1 - arg_306_0)
		arg_305_0.commanderTinkle.localPosition = var_306_0
		var_305_1.alpha = arg_306_0
	end)):setEase(LeanTweenType.easeOutSine)
	LeanTween.value(go(arg_305_0.commanderTinkle), 0, 1, 0.3):setDelay(0.7):setOnUpdate(System.Action_float(function(arg_307_0)
		local var_307_0 = arg_305_0.commanderTinkle.localPosition

		var_307_0.x = var_305_2.x + 100 * arg_307_0
		arg_305_0.commanderTinkle.localPosition = var_307_0
		var_305_1.alpha = 1 - arg_307_0
	end)):setOnComplete(System.Action(function()
		if arg_305_2 then
			arg_305_2()
		end

		arg_305_0:unfrozen()
	end))
end

function var_0_0.strikeEnemy(arg_309_0, arg_309_1, arg_309_2, arg_309_3)
	arg_309_0:frozen()

	local var_309_0 = arg_309_0.grid:shakeCell(arg_309_1)
	local var_309_1 = arg_309_0.levelCam:WorldToScreenPoint(var_309_0.position)

	arg_309_0.damageText.position = arg_309_0.uiCam:ScreenToWorldPoint(var_309_1)

	local var_309_2 = arg_309_0.damageText.localPosition

	var_309_2.y = var_309_2.y + 40
	var_309_2.z = 0

	arg_309_0:easeDamage(var_309_2, arg_309_2, function()
		arg_309_0:unfrozen()
		arg_309_3()
	end)
end

function var_0_0.easeDamage(arg_311_0, arg_311_1, arg_311_2, arg_311_3)
	arg_311_0:frozen()
	setText(arg_311_0.damageText, arg_311_2)
	setActive(arg_311_0.damageText, true)

	arg_311_0.damageText.localPosition = arg_311_1

	LeanTween.value(go(arg_311_0.damageText), 0, 1, 1):setOnUpdate(System.Action_float(function(arg_312_0)
		local var_312_0 = arg_311_0.damageText.localPosition

		var_312_0.y = arg_311_1.y + 60 * arg_312_0
		arg_311_0.damageText.localPosition = var_312_0

		setTextAlpha(arg_311_0.damageText, 1 - arg_312_0)
	end)):setOnComplete(System.Action(function()
		setActive(arg_311_0.damageText, false)
		arg_311_0:unfrozen()

		if arg_311_3 then
			arg_311_3()
		end
	end))
end

function var_0_0.easeAvoid(arg_314_0, arg_314_1, arg_314_2)
	arg_314_0:frozen()

	local var_314_0 = arg_314_0.levelCam:WorldToScreenPoint(arg_314_1)

	arg_314_0.avoidText.position = arg_314_0.uiCam:ScreenToWorldPoint(var_314_0)

	local var_314_1 = arg_314_0.avoidText.localPosition

	var_314_1.z = 0
	arg_314_0.avoidText.localPosition = var_314_1

	setActive(arg_314_0.avoidText, true)

	local var_314_2 = arg_314_0.avoidText:Find("avoid")

	LeanTween.value(go(arg_314_0.avoidText), 0, 1, 1):setOnUpdate(System.Action_float(function(arg_315_0)
		local var_315_0 = arg_314_0.avoidText.localPosition

		var_315_0.y = var_314_1.y + 100 * arg_315_0
		arg_314_0.avoidText.localPosition = var_315_0

		setImageAlpha(arg_314_0.avoidText, 1 - arg_315_0)
		setImageAlpha(var_314_2, 1 - arg_315_0)
	end)):setOnComplete(System.Action(function()
		setActive(arg_314_0.avoidText, false)
		arg_314_0:unfrozen()

		if arg_314_2 then
			arg_314_2()
		end
	end))
end

function var_0_0.easeMoveDown(arg_317_0, arg_317_1, arg_317_2)
	arg_317_0:frozen()

	local var_317_0 = arg_317_0.levelCam:WorldToScreenPoint(arg_317_1)

	arg_317_0.moveDownText.position = arg_317_0.uiCam:ScreenToWorldPoint(var_317_0)

	local var_317_1 = arg_317_0.moveDownText.localPosition

	var_317_1.y = var_317_1.y + 100
	var_317_1.z = 0
	arg_317_0.moveDownText.localPosition = var_317_1

	setActive(arg_317_0.moveDownText, true)
	LeanTween.value(go(arg_317_0.moveDownText), 0, 1, 1):setOnUpdate(System.Action_float(function(arg_318_0)
		local var_318_0 = arg_317_0.moveDownText.localPosition

		var_318_0.y = var_317_1.y - 100 * arg_318_0
		arg_317_0.moveDownText.localPosition = var_318_0

		setImageAlpha(arg_317_0.moveDownText, 1 - arg_318_0)
	end)):setOnComplete(System.Action(function()
		setActive(arg_317_0.moveDownText, false)
		arg_317_0:unfrozen()

		if arg_317_2 then
			arg_317_2()
		end
	end))
end

function var_0_0.updateTrait(arg_320_0, arg_320_1)
	local var_320_0 = arg_320_0.contextData.chapterVO

	for iter_320_0, iter_320_1 in pairs(var_320_0.cells) do
		if iter_320_1.trait ~= ChapterConst.TraitNone then
			iter_320_1.trait = arg_320_1
		end
	end

	for iter_320_2, iter_320_3 in ipairs(var_320_0.champions) do
		if iter_320_3.trait ~= ChapterConst.TraitNone then
			iter_320_3.trait = arg_320_1
		end
	end
end

function var_0_0.overrideChapter(arg_321_0)
	arg_321_0:emit(LevelMediator2.ON_OVERRIDE_CHAPTER)
end

function var_0_0.onSubLayerOpen(arg_322_0)
	setActive(arg_322_0.topPanel, false)
	arg_322_0:disableLevelCamera()

	arg_322_0.visibilityForPreCombat = {
		leftChapter = isActive(arg_322_0.leftChapter),
		rightChapter = isActive(arg_322_0.rightChapter),
		clouds = isActive(arg_322_0.clouds),
		chapters = isActive(arg_322_0.chapters)
	}

	for iter_322_0, iter_322_1 in pairs(arg_322_0.visibilityForPreCombat) do
		setActive(arg_322_0[iter_322_0], false)
	end

	local var_322_0 = arg_322_0.contextData.map:getConfig("bg")

	if arg_322_0.tornadoTF and var_322_0 and #var_322_0 > 0 then
		setActive(arg_322_0.tornadoTF, false)
	end

	arg_322_0.isSubLayerOpen = true
end

function var_0_0.onSubLayerClose(arg_323_0)
	if not arg_323_0.exited then
		arg_323_0:enableLevelCamera()

		if #getProxy(ContextProxy):getContextByMediator(LevelMediator2).children == 0 then
			setActive(arg_323_0.topPanel, true)

			if arg_323_0.visibilityForPreCombat then
				for iter_323_0, iter_323_1 in pairs(arg_323_0.visibilityForPreCombat) do
					setActive(arg_323_0[iter_323_0], iter_323_1)
				end

				arg_323_0.visibilityForPreCombat = nil
			end
		end
	end

	if arg_323_0.tornadoTF and arg_323_0.contextData.map:getConfig("animtor") == 1 then
		setActive(arg_323_0.tornadoTF, true)
	end

	arg_323_0.isSubLayerOpen = nil
end

function var_0_0.onSubLayerContextChange(arg_324_0)
	arg_324_0.visibilityForPreCombat = nil
end

function var_0_0.popStageStrategy(arg_325_0)
	local var_325_0 = arg_325_0:findTF("event/collapse", arg_325_0.rightStage)

	if var_325_0.anchoredPosition.x <= 1 then
		triggerButton(var_325_0)
	end
end

function var_0_0.resetLevelGrid(arg_326_0)
	arg_326_0.dragLayer.localPosition = Vector3.zero
end

function var_0_0.frozen(arg_327_0, arg_327_1)
	if arg_327_1 then
		arg_327_0.fcall = arg_327_1
	end

	arg_327_0.frozenCount = arg_327_0.frozenCount + 1
	arg_327_0.canvasGroup.blocksRaycasts = arg_327_0.frozenCount == 0
end

function var_0_0.unfrozen(arg_328_0)
	if arg_328_0.exited then
		return
	end

	arg_328_0.frozenCount = arg_328_0.frozenCount - 1
	arg_328_0.canvasGroup.blocksRaycasts = arg_328_0.frozenCount == 0

	if arg_328_0.frozenCount == 0 and arg_328_0.fcall then
		local var_328_0 = arg_328_0.fcall

		arg_328_0.fcall = nil

		var_328_0()
	end
end

function var_0_0.isfrozen(arg_329_0)
	return arg_329_0.frozenCount > 0
end

function var_0_0.enableLevelCamera(arg_330_0)
	arg_330_0.levelCamIndices = math.max(arg_330_0.levelCamIndices - 1, 0)

	if arg_330_0.levelCamIndices == 0 then
		arg_330_0.levelCam.enabled = true
	end
end

function var_0_0.disableLevelCamera(arg_331_0)
	arg_331_0.levelCamIndices = arg_331_0.levelCamIndices + 1

	if arg_331_0.levelCamIndices > 0 then
		arg_331_0.levelCam.enabled = false
	end
end

function var_0_0.RecordTween(arg_332_0, arg_332_1, arg_332_2)
	arg_332_0.tweens[arg_332_1] = arg_332_2
end

function var_0_0.DeleteTween(arg_333_0, arg_333_1)
	local var_333_0 = arg_333_0.tweens[arg_333_1]

	if var_333_0 then
		LeanTween.cancel(var_333_0)

		arg_333_0.tweens[arg_333_1] = nil
	end
end

function var_0_0.triggerCommanderPanel(arg_334_0)
	if arg_334_0.contextData.commanderSelected then
		local var_334_0 = arg_334_0.contextData.commanderSelected.fleetId
		local var_334_1 = arg_334_0.contextData.commanderSelected.chapterId
		local var_334_2 = arg_334_0.contextData.map:getChapter(var_334_1)

		arg_334_0:displayFleetSelect(var_334_2)

		local var_334_3 = arg_334_0.fleets[var_334_0]

		arg_334_0:openCommanderPanel(var_334_3, var_334_1)

		arg_334_0.contextData.commanderSelected = nil
	elseif arg_334_0.contextData.eliteCommanderSelected then
		local var_334_4 = arg_334_0.contextData.eliteCommanderSelected.index
		local var_334_5 = arg_334_0.contextData.eliteCommanderSelected.chapterId
		local var_334_6 = arg_334_0.contextData.map:getChapter(var_334_5):wrapEliteFleet(var_334_4)

		arg_334_0:openCommanderPanel(var_334_6, var_334_5, var_334_4)

		arg_334_0.contextData.eliteCommanderSelected = nil
	end
end

function var_0_0.openCommanderPanel(arg_335_0, arg_335_1, arg_335_2, arg_335_3)
	local var_335_0

	if not arg_335_3 then
		function var_335_0(arg_336_0)
			arg_335_0.contextData.commanderSelected = {
				chapterId = arg_335_2,
				fleetId = arg_335_1.id
			}

			arg_335_0:emit(LevelMediator2.ON_SELECT_COMMANDER, arg_336_0, arg_335_1.id)
		end
	else
		function var_335_0(arg_337_0)
			arg_335_0.contextData.eliteCommanderSelected = {
				index = arg_335_3,
				pos = arg_337_0,
				chapterId = arg_335_2
			}

			arg_335_0:emit(LevelMediator2.ON_SELECT_ELITE_COMMANDER, arg_335_3, arg_337_0, arg_335_2)
		end
	end

	arg_335_0.commanderFormationPanel:update(arg_335_1, var_335_0)
	arg_335_0.commanderFormationPanel:open()
end

function var_0_0.closeCommanderPanel(arg_338_0)
	arg_338_0.commanderFormationPanel:close()
end

function var_0_0.updateBombPanel(arg_339_0, arg_339_1)
	local var_339_0 = arg_339_0.contextData.chapterVO

	setActive(arg_339_0.bombPanel, var_339_0:isPlayingWithBombEnemy())

	if var_339_0:isPlayingWithBombEnemy() then
		setText(arg_339_0.bombPanel:Find("tx_step"), var_339_0:getBombChapterInfo().action_times - math.floor(var_339_0.roundIndex / 2))

		local var_339_1 = arg_339_0.bombPanel:Find("tx_score")
		local var_339_2 = tonumber(getText(var_339_1))
		local var_339_3 = var_339_0.modelCount

		LeanTween.cancel(go(var_339_1))

		if arg_339_1 and var_339_2 ~= var_339_3 then
			LeanTween.scale(go(var_339_1), Vector3(1.5, 1.5, 1), 0.2)

			local var_339_4 = (var_339_3 - var_339_2) * 0.1

			LeanTween.value(go(var_339_1), var_339_2, var_339_3, var_339_4):setOnUpdate(System.Action_float(function(arg_340_0)
				setText(var_339_1, math.floor(arg_340_0))
			end)):setOnComplete(System.Action(function()
				setText(var_339_1, var_339_3)
			end)):setEase(LeanTweenType.easeInOutSine):setDelay(0.2)
			LeanTween.scale(go(var_339_1), Vector3.one, 0.3):setDelay(1 + var_339_4)
		else
			var_339_1.localScale = Vector3.one

			setText(var_339_1, var_339_3)
		end
	end
end

function var_0_0.HandleShowMsgBox(arg_342_0, arg_342_1)
	arg_342_1.blurLevelCamera = true

	pg.MsgboxMgr.GetInstance():ShowMsgBox(arg_342_1)
end

function var_0_0.willExit(arg_343_0)
	if arg_343_0.contextData.chapterVO then
		pg.UIMgr.GetInstance():UnblurPanel(arg_343_0.topPanel, arg_343_0._tf)
	end

	if arg_343_0.commanderFormationPanel then
		arg_343_0.commanderFormationPanel:detach()
	end

	if arg_343_0.levelFleetPanel then
		arg_343_0.contextData.selectedFleetIDs = {}

		for iter_343_0, iter_343_1 in pairs(arg_343_0.levelFleetPanel.selectIds) do
			for iter_343_2, iter_343_3 in pairs(iter_343_1) do
				arg_343_0.contextData.selectedFleetIDs[#arg_343_0.contextData.selectedFleetIDs + 1] = iter_343_3
			end
		end
	end

	arg_343_0:hideChapterPanel()
	arg_343_0:hideFleetSelect()
	arg_343_0:hideFleetEdit()
	arg_343_0:hideRepairWindow()
	arg_343_0:hideStrategyInfo()
	arg_343_0:hideSignalPanel()
	arg_343_0:hideRemasterPanel()
	arg_343_0:hideSpResult()
	arg_343_0:hideBombResult()
	arg_343_0:destroyGrid()
	arg_343_0:destroyAmbushWarn()
	arg_343_0:destroyAirStrike()
	arg_343_0:destroyTorpedo()
	arg_343_0:destroyStrikeAnim()
	arg_343_0:destroyTracking()
	arg_343_0:destroyCloudAnimator()
	arg_343_0:destroyUIAnims()

	for iter_343_4, iter_343_5 in pairs(arg_343_0.mapItemTimer) do
		if iter_343_5 then
			iter_343_5:Stop()
		end
	end

	arg_343_0.mapItemTimer = nil

	for iter_343_6, iter_343_7 in pairs(arg_343_0.tweens) do
		LeanTween.cancel(iter_343_7)
	end

	arg_343_0.tweens = nil

	if arg_343_0.stageTimer then
		arg_343_0.stageTimer:Stop()

		arg_343_0.stageTimer = nil
	end

	if arg_343_0.cloudTimer then
		_.each(arg_343_0.cloudTimer, function(arg_344_0)
			LeanTween.cancel(arg_344_0)
		end)

		arg_343_0.cloudTimer = nil
	end

	if arg_343_0.newChapterCDTimer then
		arg_343_0.newChapterCDTimer:Stop()

		arg_343_0.newChapterCDTimer = nil
	end

	if arg_343_0.resPanel then
		arg_343_0.resPanel:exit()

		arg_343_0.resPanel = nil
	end

	if arg_343_0.resPanel1 then
		arg_343_0.resPanel1:exit()

		arg_343_0.resPanel1 = nil
	end

	if arg_343_0.activityBossBattlePanel then
		arg_343_0.activityBossBattlePanel:clear()
	end

	LeanTween.cancel(go(arg_343_0.damageText))

	arg_343_0.map.localScale = Vector3.one
	arg_343_0.map.pivot = Vector2.zero
	arg_343_0.float.localScale = Vector3.one
	arg_343_0.float.pivot = Vector2.zero

	clearImageSprite(arg_343_0.map)
	_.each(arg_343_0.cloudRTFs, function(arg_345_0)
		clearImageSprite(arg_345_0)
	end)

	local var_343_0 = getProxy(ChapterProxy)
	local var_343_1 = arg_343_0.contextData.map

	if not var_343_1:isActivity() and not var_343_1:isSham() and not var_343_1:isGuildBoss() and not var_343_1:isEscort() then
		var_343_0:recordLastMap(ChapterProxy.LAST_MAP, var_343_1.id)
	end

	if Map.lastMapForActivity then
		var_343_0:recordLastMap(ChapterProxy.LAST_MAP_FOR_ACTIVITY, Map.lastMapForActivity)
	end
end

return var_0_0
