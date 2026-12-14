local var_0_0 = class("BillboardLayer", import("..base.BaseUI"))

var_0_0.PAGE_MILITARY = "military_btn"
var_0_0.PAGE_POWER = "fighting_btn"
var_0_0.PAGE_CHALLENGE = "challenge_btn"
var_0_0.PAGE_EXTRA_CHAPTER = "extra_chpater_btn"
var_0_0.PAGE_BOSS_BATTLE = "act_boss_battle_btn"
var_0_0.type2name = {
	"fighting",
	"collect",
	"pt",
	"pledge",
	"challenge",
	"extra_chpater",
	"act_boss_battle",
	military = "military"
}
var_0_0.type2pic = {
	"chara_battle",
	"chara_rank_collect",
	"chara_rank_pt",
	"chara_rank_collect",
	"challenge_rank",
	"title_extra_chapter",
	"title_extra_chapter",
	military = "chara_rank_mil"
}
var_0_0.tpye2titleWord = {
	{
		5,
		7,
		8,
		1
	},
	{
		5,
		7,
		8,
		2
	},
	{
		5,
		7,
		8,
		9
	},
	{
		5,
		7,
		8,
		3
	},
	{
		5,
		7,
		8,
		4
	},
	{
		5,
		7,
		8,
		4
	},
	{
		5,
		7,
		8,
		4
	},
	military = {
		5,
		6,
		8,
		9
	}
}

function var_0_0.getUIName(arg_1_0)
	return "BillboardUI"
end

function var_0_0.getRankMsgList(arg_2_0)
	if not arg_2_0.rankMsgList then
		arg_2_0.rankMsgList, arg_2_0.rankMsgInfo = BillboardMediator:getRankMsg()
	end

	return arg_2_0.rankMsgList
end

function var_0_0.getRankMsgInfo(arg_3_0, arg_3_1)
	if not arg_3_0.rankMsgInfo then
		arg_3_0:getRankMsgList()
	end

	return arg_3_0.rankMsgInfo[arg_3_1]
end

function var_0_0.getRankMsgId(arg_4_0, arg_4_1, arg_4_2)
	local var_4_0 = arg_4_0:getRankMsgList()

	for iter_4_0, iter_4_1 in ipairs(var_4_0) do
		local var_4_1 = arg_4_0.rankMsgInfo[iter_4_1]

		if var_4_1.type == arg_4_1 and (not arg_4_2 or arg_4_2 == var_4_1.act_id) then
			return arg_4_2 or arg_4_1
		end
	end

	return nil
end

function var_0_0.setBillboard(arg_5_0, arg_5_1)
	arg_5_0.billboard = arg_5_1 or {}

	arg_5_0:updateBillboard()
end

function var_0_0.setRank(arg_6_0, arg_6_1, arg_6_2, arg_6_3, arg_6_4, arg_6_5)
	local var_6_0 = arg_6_0:getRankMsgId(arg_6_4, arg_6_5)

	if not arg_6_0.rankList[var_6_0] then
		arg_6_0.rankList[var_6_0] = {}
	end

	arg_6_3 = arg_6_3 or 1
	arg_6_0.rankList[var_6_0][arg_6_3] = arg_6_1 or {}
	arg_6_0.nextTime[var_6_0] = arg_6_2

	if arg_6_3 < 5 and arg_6_0.rankList[var_6_0][arg_6_3] and #arg_6_0.rankList[var_6_0][arg_6_3] >= 20 then
		arg_6_0:emit(BillboardMediator.GET_POWERRANK, arg_6_4, arg_6_3 + 1, arg_6_5)
	else
		arg_6_0:updateRankCount(var_6_0)
		arg_6_0:addRefreshTimer(arg_6_0.nextTime[var_6_0], var_6_0)
	end
end

function var_0_0.setPresonalPoint(arg_7_0, arg_7_1, arg_7_2, arg_7_3)
	local var_7_0 = arg_7_0:getRankMsgId(arg_7_2, arg_7_3)

	arg_7_0.myPoint[var_7_0] = arg_7_0.myPoint[var_7_0] and math.max(arg_7_0.myPoint[var_7_0], arg_7_1) or arg_7_1
end

function var_0_0.setPlayerRank(arg_8_0, arg_8_1, arg_8_2, arg_8_3, arg_8_4)
	local var_8_0 = arg_8_0:getRankMsgId(arg_8_3, arg_8_4)

	arg_8_0.myPoint[var_8_0] = arg_8_0.myPoint[var_8_0] and math.max(arg_8_0.myPoint[var_8_0], arg_8_1) or arg_8_1
	arg_8_0.myRank[var_8_0] = arg_8_0.myRank[var_8_0] and math.max(arg_8_0.myRank[var_8_0], arg_8_2) or arg_8_2

	arg_8_0:updatePlayerRankInfo(var_8_0)
end

function var_0_0.setSeasonInfo(arg_9_0, arg_9_1)
	assert(arg_9_1, "必须存在赛季信息")

	arg_9_0.seasonInfo = arg_9_1
end

function var_0_0.setPlayer(arg_10_0, arg_10_1)
	arg_10_0.player = arg_10_1
end

function var_0_0.setPlayerShip(arg_11_0, arg_11_1)
	arg_11_0.playerShip = arg_11_1
end

function var_0_0.init(arg_12_0)
	arg_12_0.rankList = {}
	arg_12_0.myPoint = {}
	arg_12_0.myRank = {}
	arg_12_0.nextTime = {}
	arg_12_0.initedRank = {}
	arg_12_0.scroll = {}
	arg_12_0.rankItems = {}
	arg_12_0.rtPage = {}
	arg_12_0.rtBtn = {}
	arg_12_0.closeBtn = arg_12_0:findTF("top/btnBack")
	arg_12_0.res = arg_12_0:findTF("frame/res")
	arg_12_0.sortBtns = arg_12_0:findTF("frame/table_panel")
	arg_12_0.tableTpl = arg_12_0:findTF("btn_tpl", arg_12_0.sortBtns)
	arg_12_0.tipText = arg_12_0:findTF("tip", arg_12_0.sortBtns)
	arg_12_0.mainPanel = arg_12_0:findTF("frame/main_panel")
	arg_12_0.pageTpl = arg_12_0:findTF("page_tpl", arg_12_0.mainPanel)
	arg_12_0.militaryPage = arg_12_0:findTF("military_page", arg_12_0.mainPanel)
	arg_12_0.collectCountAll = getProxy(CollectionProxy):getCollectionTotal()

	local var_12_0 = arg_12_0:findTF("title/frame", arg_12_0.militaryPage)

	for iter_12_0 = 1, 4 do
		setText(var_12_0:GetChild(iter_12_0 - 1), i18n("ranking_word_" .. arg_12_0.tpye2titleWord.military[iter_12_0]))
	end

	setActive(arg_12_0.tableTpl, false)
	setActive(arg_12_0.pageTpl, false)
	SetParent(arg_12_0.tipText, arg_12_0.res)

	local var_12_1 = arg_12_0:getRankMsgList()

	for iter_12_1, iter_12_2 in ipairs(var_12_1) do
		local var_12_2 = arg_12_0.rankMsgInfo[iter_12_2]

		arg_12_0.rtPage[iter_12_2] = cloneTplTo(arg_12_0.pageTpl, arg_12_0.mainPanel, arg_12_0.type2name[var_12_2.type] .. "_page")

		setActive(arg_12_0.rtPage[iter_12_2], false)

		local var_12_3 = arg_12_0:findTF("title/frame", arg_12_0.rtPage[iter_12_2])

		for iter_12_3 = 1, 4 do
			setText(var_12_3:GetChild(iter_12_3 - 1), i18n("ranking_word_" .. arg_12_0.tpye2titleWord[var_12_2.type][iter_12_3]))
		end

		if var_12_2.type == 3 then
			setText(var_12_3:GetChild(3), pg.gameset.activity_res_id.description)
		end

		arg_12_0.scroll[iter_12_2] = arg_12_0:findTF("content/rank_list", arg_12_0.rtPage[iter_12_2]):GetComponent("LScrollRect")
		arg_12_0.rankItems[iter_12_2] = {}
		arg_12_0.scroll[iter_12_2].onInitItem = function(arg_13_0)
			arg_12_0.rankItems[iter_12_2][arg_13_0] = arg_12_0:createRankItem(arg_13_0)
		end
		arg_12_0.scroll[iter_12_2].onUpdateItem = function(arg_14_0, arg_14_1)
			local var_14_0 = arg_12_0.rankItems[iter_12_2][arg_14_1]

			if not var_14_0 then
				var_14_0 = arg_12_0:createPowerRankItem(arg_14_1)
				arg_12_0.rankItems[iter_12_2][arg_14_1] = var_14_0
			end

			local var_14_1 = arg_12_0.rankList[iter_12_2][math.floor(arg_14_0 / 20) + 1][arg_14_0 % 20 + 1]
			local var_14_2 = arg_12_0:getRankMsgInfo(iter_12_2)

			var_14_1.medal_small = var_14_2.medal_small
			var_14_1.max = var_14_2.type == 2 and arg_12_0.collectCountAll or nil
			var_14_1.isTypePower = var_14_2.type == 1

			arg_12_0:updatePowerRankTF(var_14_0.tf, var_14_1)
		end
		arg_12_0.rtBtn[iter_12_2] = cloneTplTo(arg_12_0.tableTpl, arg_12_0.sortBtns, arg_12_0.type2name[var_12_2.type] .. "_btn")

		GetImageSpriteFromAtlasAsync("ui/billboardui_atlas", arg_12_0.type2pic[var_12_2.type], arg_12_0:findTF("Image", arg_12_0.rtBtn[iter_12_2]), true)
		GetImageSpriteFromAtlasAsync("ui/billboardui_atlas", arg_12_0.type2pic[var_12_2.type] .. "_sel", arg_12_0:findTF("check_mark/Image", arg_12_0.rtBtn[iter_12_2]), true)
		onToggle(arg_12_0, arg_12_0.rtBtn[iter_12_2], function(arg_15_0)
			setActive(arg_12_0.rtPage[iter_12_2], arg_15_0)
			setActive(arg_12_0.tipText, arg_15_0)
		end, SFX_UI_TAG)
	end

	SetParent(arg_12_0.tipText, arg_12_0.sortBtns)

	arg_12_0.title = arg_12_0:findTF("title", arg_12_0.militaryPage)
	arg_12_0.content = arg_12_0:findTF("content", arg_12_0.militaryPage)
	arg_12_0.rankContainer = arg_12_0:findTF("rank_list/content", arg_12_0.content)
	arg_12_0.rankTpl = arg_12_0:getTpl("rank_list/ranktpl", arg_12_0.content)
	arg_12_0.starty = arg_12_0.rankContainer.anchoredPosition.y

	local var_12_4 = arg_12_0.rankContainer:GetComponent(typeof(VerticalLayoutGroup)).spacing

	arg_12_0.height = arg_12_0.rankTpl:GetComponent(typeof(LayoutElement)).preferredHeight + var_12_4
	arg_12_0.scrollRect = arg_12_0:findTF("military_page/content/rank_list", arg_12_0.mainPanel)
end

function var_0_0.didEnter(arg_16_0)
	onButton(arg_16_0, arg_16_0.closeBtn, function()
		arg_16_0:emit(var_0_0.ON_BACK)
	end, SFX_CANCEL)

	local var_16_0 = pg.SystemOpenMgr:GetInstance():isOpenSystem(arg_16_0.player.level, "BillboardMediator")
	local var_16_1 = arg_16_0:getRankMsgList()

	for iter_16_0, iter_16_1 in ipairs(var_16_1) do
		local var_16_2 = arg_16_0.rankMsgInfo[iter_16_1]

		if var_16_2.type == 1 or var_16_2.type == 2 then
			setActive(arg_16_0.sortBtns:GetChild(iter_16_0), var_16_0)
		end
	end

	onToggle(arg_16_0, arg_16_0.sortBtns:Find("military_btn"), function(arg_18_0)
		setActive(arg_16_0.militaryPage, arg_18_0)
		setActive(arg_16_0.tipText, not arg_18_0)
	end, SFX_UI_TAG)
	arg_16_0:updatePlayerMilitaryRankInfo()

	local var_16_3 = arg_16_0.contextData.index or BillboardLayer.PAGE_MILITARY

	triggerToggle(arg_16_0.sortBtns:Find(var_16_3), true)

	local var_16_4 = var_16_3 == BillboardLayer.PAGE_EXTRA_CHAPTER and arg_16_0.contextData.view == "LevelScene2"

	setActive(arg_16_0.sortBtns, not var_16_4)
	setActive(arg_16_0:findTF("frame/extra_chapter_bg"), var_16_4)
	setActive(arg_16_0.sortBtns:Find("pledge_btn"), false)
end

function var_0_0.filter(arg_19_0, arg_19_1)
	return
end

function var_0_0.updateBillboard(arg_20_0)
	if not arg_20_0.isInitBillboard then
		eachChild(arg_20_0.rankContainer, function(arg_21_0)
			setActive(arg_21_0, false)
		end)
		assert(arg_20_0.billboard, "排行榜数据为空")

		arg_20_0.rankTFs = {}

		for iter_20_0, iter_20_1 in ipairs(arg_20_0.billboard) do
			local var_20_0

			if iter_20_0 > 3 then
				var_20_0 = cloneTplTo(arg_20_0.rankTpl, arg_20_0.rankContainer)
			elseif iter_20_0 > 0 and iter_20_0 <= 3 then
				var_20_0 = arg_20_0.rankContainer:Find("ranktpl_" .. iter_20_0)

				setActive(var_20_0, true)
			end

			arg_20_0.rankTFs[iter_20_1.id] = var_20_0
		end

		arg_20_0.loadRanks = Clone(arg_20_0.billboard)

		local var_20_1 = getBounds(arg_20_0.scrollRect)

		onScroll(arg_20_0, arg_20_0.scrollRect, throttle(function(arg_22_0)
			if not arg_20_0._isLoaded then
				return
			end

			local var_22_0 = {}

			for iter_22_0, iter_22_1 in pairs(arg_20_0.loadRanks) do
				local var_22_1 = iter_22_1.id
				local var_22_2 = arg_20_0.rankTFs[var_22_1]

				assert(var_22_2, "rankTF should exist")

				if getBounds(var_22_2):Intersects(var_20_1) and go(var_22_2).activeSelf then
					arg_20_0:updateRankInfo(iter_22_1)
				else
					table.insert(var_22_0, iter_22_1)
				end
			end

			arg_20_0.loadRanks = var_22_0
		end, 0.01, true))
		scrollTo(arg_20_0.scrollRect, 0, 1)

		arg_20_0.isInitBillboard = true
	end
end

function var_0_0.updateRankTF(arg_23_0, arg_23_1, arg_23_2, arg_23_3)
	setActive(findTF(arg_23_1, "rank"), arg_23_2.rank <= 3)
	setActive(findTF(arg_23_1, "rank_num"), arg_23_2.rank > 3)

	if arg_23_2.rank > 3 then
		setText(findTF(arg_23_1, "rank_num"), arg_23_2.rank)
	else
		arg_23_0:setSpriteTo("resources/" .. arg_23_2.rank, findTF(arg_23_1, "rank"), true)
	end

	setText(findTF(arg_23_1, "name_bg/Text"), arg_23_2.name)
	setText(findTF(arg_23_1, "score_bg/Text"), arg_23_2.score)
	setText(findTF(arg_23_1, "medal/Text"), "")

	local var_23_0 = SeasonInfo.getEmblem(arg_23_2.score, arg_23_2.rank)

	LoadImageSpriteAsync("emblem/" .. var_23_0, findTF(arg_23_1, "medal"))

	if arg_23_2.icon and arg_23_2.icon ~= 0 then
		updateDrop(findTF(arg_23_1, "shiptpl"), {
			type = DROP_TYPE_SHIP,
			id = arg_23_2.icon,
			skinId = arg_23_2.skinId,
			remoulded = arg_23_2.remoulded,
			propose = arg_23_2.proposeTime
		})
	end

	setText(findTF(arg_23_1, "shiptpl/icon_bg/lv/Text"), arg_23_2.level)
end

function var_0_0.updateRankInfo(arg_24_0, arg_24_1)
	local var_24_0 = arg_24_0.rankTFs[arg_24_1.id]

	arg_24_0:updateRankTF(var_24_0, arg_24_1)
	onButton(arg_24_0, var_24_0, function()
		arg_24_0:emit(BillboardMediator.OPEN_RIVAL_INFO, arg_24_1.id)
	end)
end

function var_0_0.updatePlayerMilitaryRankInfo(arg_26_0)
	local var_26_0 = arg_26_0:findTF("military_page/content/player_info", arg_26_0.mainPanel)

	arg_26_0:updateRankTF(var_26_0, {
		rank = arg_26_0.seasonInfo.rank,
		name = arg_26_0.player.name,
		score = arg_26_0.seasonInfo.score,
		icon = arg_26_0.playerShip.configId,
		skinId = arg_26_0.playerShip.skinId,
		level = arg_26_0.player.level,
		remoulded = arg_26_0.playerShip:isRemoulded(),
		proposeTime = arg_26_0.playerShip.proposeTime
	})
	onButton(arg_26_0, var_26_0, function()
		arg_26_0:scroll2PlayerRank(arg_26_0.seasonInfo.rank)
	end, SFX_PANEL)
end

function var_0_0.scroll2PlayerRank(arg_28_0, arg_28_1)
	arg_28_1 = math.min(#arg_28_0.billboard - 2, arg_28_1)

	if arg_28_1 > 0 then
		local var_28_0 = arg_28_0.height * (arg_28_1 - 1)
		local var_28_1 = arg_28_0.starty + var_28_0

		rtf(arg_28_0.rankContainer).anchoredPosition = Vector3(0, var_28_1, 0)
	end
end

function var_0_0.willExit(arg_29_0)
	local var_29_0 = GameObject.Find("/UICamera/Canvas/UIMain/MilitaryExerciseUI(Clone)/bottom/buttons/rank_btn")

	if var_29_0 then
		triggerToggle(var_29_0, false)
	end
end

function var_0_0.addRefreshTimer(arg_30_0, arg_30_1, arg_30_2)
	local function var_30_0()
		if not arg_30_0.refreshTimer then
			arg_30_0.refreshTimer = {}
		end

		if arg_30_0.refreshTimer[arg_30_2] then
			arg_30_0.refreshTimer[arg_30_2]:Stop()

			arg_30_0.refreshTimer[arg_30_2] = nil
		end
	end

	var_30_0()

	local var_30_1 = arg_30_0:getRankMsgInfo(arg_30_2)

	arg_30_0.refreshTimer[arg_30_2] = Timer.New(function()
		if arg_30_1 + 1 - pg.TimeMgr.GetInstance():GetServerTime() <= 0 then
			var_30_0()
			arg_30_0:emit(BillboardMediator.GET_POWERRANK, var_30_1.type, 1, var_30_1.act_id)
		end
	end, 1, -1)

	arg_30_0.refreshTimer[arg_30_2]:Start()
	arg_30_0.refreshTimer[arg_30_2].func()
end

function var_0_0.updatePowerRankTF(arg_33_0, arg_33_1, arg_33_2)
	if arg_33_2.id then
		setActive(findTF(arg_33_1, "bg_1"), arg_33_2.rank == 1)
		setActive(findTF(arg_33_1, "bg_2"), arg_33_2.rank == 2)
		setActive(findTF(arg_33_1, "bg_3"), arg_33_2.rank == 3)
		setActive(findTF(arg_33_1, "bg_nor"), arg_33_2.rank > 3 or arg_33_2.rank == 0)

		findTF(arg_33_1, "medal").transform.localScale = arg_33_2.rank <= 3 and Vector3(0.45, 0.45, 1) or Vector3(0.34, 0.34, 1)
	end

	setActive(findTF(arg_33_1, "rank"), arg_33_2.rank <= 3 and arg_33_2.rank > 0)
	setActive(findTF(arg_33_1, "rank_num"), arg_33_2.rank > 3)
	setActive(findTF(arg_33_1, "rank_none"), arg_33_2.rank == 0)
	setActive(findTF(arg_33_1, "medal_small"), arg_33_2.medal_small)

	if arg_33_2.medal_small then
		LoadImageSpriteAsync(arg_33_2.medal_small, findTF(arg_33_1, "medal_small"))
	end

	if arg_33_2.rank <= 3 and arg_33_2.rank > 0 then
		arg_33_0:setSpriteTo("resources/" .. arg_33_2.rank, findTF(arg_33_1, "rank"), true)
	else
		setText(findTF(arg_33_1, "rank_num"), arg_33_2.rank)
	end

	setText(findTF(arg_33_1, "nameText"), arg_33_2.name)

	if arg_33_2.max and arg_33_2.max > 0 then
		setText(findTF(arg_33_1, "scoreText"), string.format("%0.01f", arg_33_2.power / arg_33_2.max * 100) .. "%")
	else
		local var_33_0 = arg_33_2.isTypePower and math.floor(arg_33_2.power^0.667) or arg_33_2.power

		setText(findTF(arg_33_1, "scoreText"), var_33_0)
	end

	if findTF(arg_33_1, "medal") then
		local var_33_1 = arg_33_2.arenaRank

		assert(var_33_1, "emblem canot be nil" .. arg_33_2.name)

		local var_33_2 = math.max(var_33_1, 1)

		if var_33_2 > 14 then
			var_33_2 = 14
		end

		LoadImageSpriteAsync("emblem/" .. var_33_2, findTF(arg_33_1, "medal"))
	end

	if arg_33_2.icon and arg_33_2.icon ~= 0 then
		updateDrop(findTF(arg_33_1, "shiptpl"), {
			type = DROP_TYPE_SHIP,
			id = arg_33_2.icon,
			skinId = arg_33_2.skinId,
			remoulded = arg_33_2.remoulded,
			propose = arg_33_2.proposeTime
		})
	end

	setText(findTF(arg_33_1, "shiptpl/icon_bg/lv/Text"), arg_33_2.lv)
end

function var_0_0.updatePlayerRankInfo(arg_34_0, arg_34_1)
	local var_34_0 = arg_34_0:findTF("content/player_info", arg_34_0.rtPage[arg_34_1])
	local var_34_1 = arg_34_0:getRankMsgInfo(arg_34_1)

	if not arg_34_0.collectCountAll then
		arg_34_0.collectCountAll = getProxy(CollectionProxy):getCollectionTotal()
	end

	arg_34_0:updatePowerRankTF(var_34_0, {
		rank = arg_34_0.myRank[arg_34_1] or 0,
		power = arg_34_0.myPoint[arg_34_1],
		icon = arg_34_0.playerShip.configId,
		skinId = arg_34_0.playerShip.skinId,
		lv = arg_34_0.player.level,
		arenaRank = arg_34_0.player.maxRank,
		name = arg_34_0.player.name,
		remoulded = arg_34_0.playerShip:isRemoulded(),
		proposeTime = arg_34_0.playerShip.proposeTime,
		medal_small = var_34_1.medal_small,
		max = var_34_1.type == 2 and arg_34_0.collectCountAll or nil,
		isTypePower = var_34_1.type == 1
	})
end

function var_0_0.updateRankCount(arg_35_0, arg_35_1)
	if not arg_35_0.initedRank[arg_35_1] then
		arg_35_0.scroll[arg_35_1]:SetTotalCount(arg_35_0:getRankCount(arg_35_1), -1)

		arg_35_0.initedRank[arg_35_1] = true
	else
		arg_35_0.scroll[arg_35_1]:SetTotalCount(arg_35_0:getRankCount(arg_35_1), -1)
	end
end

function var_0_0.getRankCount(arg_36_0, arg_36_1)
	local var_36_0 = 0

	for iter_36_0 = 1, #arg_36_0.rankList[arg_36_1] do
		var_36_0 = var_36_0 + #arg_36_0.rankList[arg_36_1][iter_36_0]
	end

	return var_36_0
end

function var_0_0.createRankItem(arg_37_0, arg_37_1)
	return {
		go = arg_37_1,
		tf = tf(arg_37_1)
	}
end

return var_0_0
