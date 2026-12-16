local var_0_0 = class("LatestSkinShopLayer", import("...base.BaseUI"))

var_0_0.MODE_OVERVIEW = 1
var_0_0.MODE_EXPERIENCE = 2
var_0_0.MODE_EXPERIENCE_FOR_ITEM = 3

local var_0_1 = 1
local var_0_2 = 2
local var_0_3 = 3
local var_0_4 = 1
local var_0_5 = 2
local var_0_6 = 3
local var_0_7 = 4
local var_0_8 = 5
local var_0_9 = 6
local var_0_10 = 7
local var_0_11 = 8
local var_0_12 = 9
local var_0_13 = -1
local var_0_14 = -2
local var_0_15 = -3
local var_0_16 = -4
local var_0_17 = 9999
local var_0_18 = 9997
local var_0_19 = 9998

var_0_0.EVT_SHOW_OR_HIDE_PURCHASE_VIEW = "NewSkinShopMainView:EVT_SHOW_OR_HIDE_PURCHASE_VIEW"
var_0_0.EVT_ON_PURCHASE = "NewSkinShopMainView:EVT_ON_PURCHASE"

function var_0_0.Ctor(arg_1_0)
	var_0_0.super.Ctor(arg_1_0)
end

function var_0_0.OnOpenSkinCouponMultiMsgBox(arg_2_0, arg_2_1)
	arg_2_0.skinCouponMultiMsgBox = arg_2_0.skinCouponMultiMsgBox or SkinCouponMultiMsgBox.New(pg.UIMgr.GetInstance().OverlayMain, arg_2_0)
	arg_2_1 = arg_2_1 or {}
	arg_2_1.commodityID = arg_2_0.selectedId

	arg_2_0.skinCouponMultiMsgBox:ExecuteAction("Show", arg_2_1)
end

local function var_0_20(arg_3_0)
	if not var_0_0.obtainBtnSpriteNames then
		var_0_0.obtainBtnSpriteNames = {
			[var_0_4] = "yigoumai_button",
			[var_0_5] = "goumai_button",
			[var_0_6] = "qianwanghuoqu_button",
			[var_0_7] = "item_buy",
			[var_0_8] = "furniture_shop",
			[var_0_9] = "tiyan_btn",
			[var_0_10] = "item_buy",
			[var_0_11] = "buy_with_gift",
			[var_0_12] = "goumai_button"
		}
	end

	return var_0_0.obtainBtnSpriteNames[arg_3_0]
end

function var_0_0.getUIName(arg_4_0)
	return "LatestSkinShopUI"
end

function var_0_0.getGroupName(arg_5_0)
	return "NewShopMainScene"
end

local function var_0_21(arg_6_0, arg_6_1)
	local var_6_0 = {}

	if arg_6_0 == ShopConst.NEW_SKIN_SHOP_ID then
		var_6_0 = getProxy(ShipSkinProxy):GetInTimeSkins()
	elseif arg_6_0 == ShopConst.PERMANANT_SKIN_SHOP_ID then
		var_6_0 = getProxy(ShipSkinProxy):GetPermanentSkins()
	else
		local var_6_1 = pg.shop_skin_subsheet[arg_6_0]

		for iter_6_0, iter_6_1 in ipairs(getProxy(ShipSkinProxy):GetAllSkins()) do
			if var_6_1 and table.keyof(var_6_1.param, iter_6_1.id) then
				table.insert(var_6_0, iter_6_1)
			end
		end
	end

	if LOCK_SKIN_US then
		local var_6_2 = pg.gameset.levellimit_skintype.key_value
		local var_6_3 = pg.gameset.levellimit_skintype.description

		if var_6_2 >= getProxy(PlayerProxy):getData().level then
			var_6_0 = _.filter(var_6_0, function(arg_7_0)
				local var_7_0 = pg.ship_skin_template[arg_7_0:getSkinId()].shop_type_id

				return table.contains(var_6_3, var_7_0)
			end)
		end
	end

	if arg_6_1 == var_0_0.MODE_OVERVIEW then
		for iter_6_2 = #var_6_0, 1, -1 do
			if var_6_0[iter_6_2]:getConfig("genre") == ShopArgs.SkinShopTimeLimit then
				table.remove(var_6_0, iter_6_2)
			end
		end
	end

	return var_6_0
end

local function var_0_22(arg_8_0)
	local var_8_0 = {}

	for iter_8_0, iter_8_1 in ipairs(arg_8_0) do
		local var_8_1 = pg.ship_skin_template[iter_8_1:getSkinId()]

		if var_8_1 then
			table.insertto(var_8_0, ResPathSupport.GetPaintingShipYardIconListByPaintingName(var_8_1.prefab))
			table.insertto(var_8_0, ResPathSupport.GetPaintingShipYardIconListByPaintingName(var_8_1.painting))
		end

		if iter_8_1.type == Goods.TYPE_SKIN then
			local var_8_2 = iter_8_1:getConfig("resource_type")
			local var_8_3 = Item.getConfigData(id2ItemId(var_8_2))

			if var_8_3 and var_8_3.icon then
				table.insert(var_8_0, var_8_3.icon)
			end
		end
	end

	return var_8_0
end

local function var_0_23(arg_9_0)
	local var_9_0 = {
		arg_9_0
	}

	if not ShipSkin.IsChangeSkin(arg_9_0) then
		return var_9_0
	end

	local var_9_1 = {
		[arg_9_0] = true
	}
	local var_9_2 = arg_9_0

	for iter_9_0 = 1, 10 do
		local var_9_3 = ShipSkin.GetChangeSkinData(var_9_2)
		local var_9_4 = var_9_3 and var_9_3.next

		if not var_9_4 or var_9_1[var_9_4] or not pg.ship_skin_template[var_9_4] then
			break
		end

		var_9_1[var_9_4] = true

		table.insert(var_9_0, var_9_4)

		var_9_2 = var_9_4
	end

	return var_9_0
end

local function var_0_24(arg_10_0)
	local var_10_0 = {}

	for iter_10_0, iter_10_1 in ipairs(var_0_23(arg_10_0)) do
		local var_10_1 = pg.ship_skin_template[iter_10_1]

		if var_10_1 then
			if var_10_1.skin_type ~= ShipSkin.SKIN_TYPE_TB then
				table.insertto(var_10_0, ResPathSupport.GetSpineCharListByPrefabName(var_10_1.prefab))
				table.insertto(var_10_0, ResPathSupport.GetSpineQIconListByPrefabName(var_10_1.painting))
			end

			table.insertto(var_10_0, ResPathSupport.GetPaintingListByPaintingName(var_10_1.painting))

			if var_10_1.painting and #var_10_1.painting > 0 then
				for iter_10_2, iter_10_3 in ipairs({
					"_shop",
					"_n_shop"
				}) do
					table.insert(var_10_0, string.lower(string.format(ResPathSupport.ConstPath.Painting.Base, var_10_1.painting, iter_10_3)))
				end
			end

			table.insertto(var_10_0, ResPathSupport.GetShipSkinPaintingFaceList(iter_10_1))
			table.insertto(var_10_0, ResPathSupport.GetShipSkinBgList(iter_10_1))

			if var_10_1.ship_group and var_10_1.skin_type ~= ShipSkin.SKIN_TYPE_TB then
				local var_10_2 = ShipGroup.getDefaultShipConfig(var_10_1.ship_group)

				if var_10_2 and pg.ship_data_statistics[var_10_2.id] then
					table.insertto(var_10_0, ResPathSupport.GetShipRarityBgList(var_10_2.id))
				end
			end

			if PaintingGroupConst.IsPaintingNeedCheck() and var_10_1.painting and #var_10_1.painting > 0 then
				PaintingGroupConst.AddPaintingNameWithFilteMap(var_10_0, var_10_1.painting)
			end
		end
	end

	return ResPathSupport.UniqueLuaArr(var_10_0)
end

function var_0_0.getResource(arg_11_0)
	local var_11_0 = {
		"ui/LatestSkinShopUI",
		"ui/SkinShopUI_atlas",
		"skinicon"
	}
	local var_11_1 = arg_11_0.contextData

	local function var_11_2(arg_12_0)
		local var_12_0 = Goods.Create({
			shop_id = arg_12_0
		}, Goods.TYPE_CHARGE)
		local var_12_1 = getProxy(ShopsProxy):getChargedList() or {}
		local var_12_2 = ChargeConst.getBuyCount(var_12_1, var_12_0.id)

		var_12_0:updateBuyCount(var_12_2)

		return var_12_0
	end

	local function var_11_3()
		if var_11_1.skinCommodities then
			return var_11_1.skinCommodities
		end

		if var_11_1.commodityId or var_11_1.giftPackCommodity then
			local var_13_0 = (var_11_1.giftPackCommodity or var_11_2(var_11_1.commodityId)):GetSkinProbability()

			return getProxy(ShipSkinProxy):GetProbabilitySkins(var_13_0)
		end

		return var_0_21(var_11_1.type or ShopConst.PERMANANT_SKIN_SHOP_ID, var_11_1.mode or var_0_0.MODE_OVERVIEW)
	end

	local var_11_4 = var_0_22(var_11_3())

	return ResPathSupport.UniqueLuaArr(ResPathSupport.MergeLuaArr(var_0_0.super.getResource(arg_11_0), var_11_0, var_11_4))
end

function var_0_0.init(arg_14_0)
	arg_14_0.bgs = arg_14_0._tf:Find("bgs")
	arg_14_0.adapt = arg_14_0._tf:Find("adapt")
	arg_14_0.top = arg_14_0.adapt:Find("top")
	arg_14_0.bottom = arg_14_0.adapt:Find("bottom")
	arg_14_0.right = arg_14_0.adapt:Find("right")
	arg_14_0.subPage = arg_14_0.adapt:Find("subPage")
	arg_14_0.resources = arg_14_0.adapt:Find("top/resources")
	arg_14_0.limitTime = arg_14_0.adapt:Find("top/title/limit_time/Text")
	arg_14_0.skinName = arg_14_0.adapt:Find("top/title/skin_name_mask/skin_name")
	arg_14_0.shipName = arg_14_0.adapt:Find("top/title/name_mask/name")
	arg_14_0.changeSkin = arg_14_0.adapt:Find("top/change_skin")
	arg_14_0.changeSkinToggle = ChangeSkinToggle.New(findTF(arg_14_0.changeSkin, "toggle_ui"))
	arg_14_0.showOwnBtn = arg_14_0.adapt:Find("bottom/showOwnBtn")
	arg_14_0.filterBtn = arg_14_0.adapt:Find("bottom/filterBtn")
	arg_14_0.search = arg_14_0.adapt:Find("bottom/search")
	arg_14_0.scrollrect = arg_14_0.adapt:Find("bottom/scroll/content"):GetComponent("LScrollRect")
	arg_14_0.sdTg = arg_14_0.adapt:Find("right/sdTg")
	arg_14_0.hideUITg = arg_14_0.adapt:Find("right/hideUITg")
	arg_14_0.charContainer = arg_14_0.adapt:Find("right/char_container")
	arg_14_0.backChara = arg_14_0.charContainer:Find("bg/back/chara")
	arg_14_0.charTf = arg_14_0.charContainer:Find("char")
	arg_14_0.furnitureContainer = arg_14_0.charContainer:Find("fur")
	arg_14_0.switchPreviewBtn = arg_14_0.charContainer:Find("switch")
	arg_14_0.dynamicToggle = arg_14_0.adapt:Find("right/functionsAndTags/dynamic")
	arg_14_0.dynamicIcon = arg_14_0.adapt:Find("right/functionsAndTags/dynamic/icon")
	arg_14_0.showBgToggle = arg_14_0.adapt:Find("right/functionsAndTags/showBg")
	arg_14_0.dynamicResToggle = arg_14_0.adapt:Find("right/functionsAndTags/dynamic/l2d_res_state")
	arg_14_0.npcFlag = arg_14_0.adapt:Find("top/title/npc")
	arg_14_0.tagList = UIItemList.New(arg_14_0.adapt:Find("right/functionsAndTags/tags"), arg_14_0.adapt:Find("right/functionsAndTags/tags/tag"))
	arg_14_0.giftPackBtn = arg_14_0.adapt:Find("right/giftPackBtn")
	arg_14_0.price = arg_14_0.adapt:Find("right/price")
	arg_14_0.btnsList = {
		arg_14_0.price:Find("normal/btns"),
		arg_14_0.price:Find("charge/btns")
	}
	arg_14_0.filterUI = arg_14_0.adapt:Find("subPage/filterUI")
	arg_14_0.filterContent = arg_14_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content")
	arg_14_0.painting = arg_14_0._tf:Find("painting")
	arg_14_0.paintingTF = arg_14_0._tf:Find("painting/paint")
	arg_14_0.defaultPaintingPosition = arg_14_0.paintingTF.anchoredPosition
	arg_14_0.defaultPaintingScale = arg_14_0.paintingTF.localScale
	arg_14_0.live2dContainer = arg_14_0._tf:Find("painting/paint/live2d")
	arg_14_0.spTF = arg_14_0._tf:Find("painting/paint/spinePainting")
	arg_14_0.spBg = arg_14_0._tf:Find("painting/paintBg/spinePainting")

	setActive(arg_14_0.charContainer, false)
	setActive(arg_14_0.filterUI, false)

	arg_14_0.mainTitle = arg_14_0.adapt:Find("top/mainTitle")
	arg_14_0.backBtn = arg_14_0.adapt:Find("top/closeBtn")
	arg_14_0.homeBtn = arg_14_0.adapt:Find("top/homeBtn")
	arg_14_0.giftPack = arg_14_0.adapt:Find("giftPack")

	setActive(arg_14_0.mainTitle, false)
	setActive(arg_14_0.backBtn, false)
	setActive(arg_14_0.homeBtn, false)
	setActive(arg_14_0.giftPack, false)

	arg_14_0.downloads = {}
	arg_14_0.isToggleDynamic = false
	arg_14_0.isToggleShowBg = true
	arg_14_0.isPreviewFurniture = false
	arg_14_0.interactionPreview = BackYardInteractionPreview.New(arg_14_0.furnitureContainer, Vector3(0, 0, 0))
	arg_14_0.voucherMsgBox = SkinVoucherMsgBox.New(pg.UIMgr.GetInstance().OverlayMain)
	arg_14_0.voucherMulOpMsgBox = SkinVoucherMulOpMsgBox.New(pg.UIMgr.GetInstance().OverlayMain)
	arg_14_0.purchaseView = NewSkinShopPurchaseView.New(arg_14_0._tf, arg_14_0.event)

	arg_14_0:RegisterEvent()
	setText(arg_14_0._tf:Find("bgs/empty/Text"), i18n("shop_new_unfound"))
	setText(arg_14_0.adapt:Find("top/mainTitle/Text"), i18n("shop_new_shop"))
	setText(arg_14_0.filterBtn:Find("Text"), i18n("shop_new_sort"))
	setText(arg_14_0.search:Find("holder"), i18n("shop_new_search"))

	for iter_14_0, iter_14_1 in ipairs(arg_14_0.btnsList) do
		setText(iter_14_1:Find("yigoumai_button/Text"), i18n("shop_new_purchased"))
		setText(iter_14_1:Find("goumai_button/Text"), i18n("shop_new_purchase"))
		setText(iter_14_1:Find("qianwanghuoqu_button/Text"), i18n("shop_new_claim"))
		setText(iter_14_1:Find("furniture_shop/Text"), i18n("shop_new_furniture"))
		setText(iter_14_1:Find("item_buy/Text"), i18n("shop_new_discount"))
		setText(iter_14_1:Find("tiyan_btn/Text"), i18n("shop_new_try"))
		setText(iter_14_1:Find("buy_with_gift/Text"), i18n("shop_new_purchase"))
	end

	setText(arg_14_0.btnsList[2]:Find("buy_charge/Text"), i18n("shop_new_purchase"))
	setText(arg_14_0.price:Find("btn/tag/Text"), i18n("shop_new_gift"))
	setText(arg_14_0.giftPack:Find("panel/desc"), i18n("shop_new_gem_transform"))
	setText(arg_14_0.giftPack:Find("price/btns/yigoumai_button/Text"), i18n("shop_new_purchased"))
	setText(arg_14_0.filterUI:Find("panelMask/panel/title"), i18n("shop_new_sort"))
	setText(arg_14_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/own/subTitleFrame/subTitle"), i18n("shop_new_review"))
	setText(arg_14_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/own/options/0/Text"), i18n("shop_new_all"))
	setText(arg_14_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/own/options/1/Text"), i18n("shop_new_owned"))
	setText(arg_14_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/own/options/2/Text"), i18n("shop_new_havent_own"))
	setScrollText(arg_14_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/own/options/3/mask/Text"), i18n("shop_new_unused"))
	setText(arg_14_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/type/subTitleFrame/subTitle"), i18n("shop_new_type"))
	setText(arg_14_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/type/options/0/Text"), i18n("shop_new_all"))
	setText(arg_14_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/type/options/2/Text"), i18n("shop_new_static"))
	setText(arg_14_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/type/options/3/Text"), i18n("shop_new_dynamic"))
	setText(arg_14_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/type/options/4/Text"), i18n("shop_new_static_bg"))
	setText(arg_14_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/type/options/5/Text"), i18n("shop_new_dynamic_bg"))
	setText(arg_14_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/type/options/6/Text"), i18n("shop_new_bgm"))
	setText(arg_14_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/shipHave/subTitleFrame/subTitle"), i18n("shop_new_index"))
	setText(arg_14_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/shipHave/options/0/Text"), i18n("shop_new_all"))
	setText(arg_14_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/shipHave/options/1/Text"), i18n("shop_new_ship_owned"))
	setText(arg_14_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/shipHave/options/2/Text"), i18n("shop_new_ship_havent_owned"))
	setText(arg_14_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/camp/subTitleFrame/subTitle"), i18n("shop_new_nation"))
	setText(arg_14_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/rarity/subTitleFrame/subTitle"), i18n("shop_new_rarity"))
	setText(arg_14_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/shipType/subTitleFrame/subTitle"), i18n("shop_new_category"))
	setText(arg_14_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/themeType/subTitleFrame/subTitle"), i18n("shop_new_skin_theme"))
	setText(arg_14_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/subTitleFrame/subTitle"), i18n("skin_shop_tag"))
	setText(arg_14_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/options/0/Text"), i18n("skin_shop_tag_0"))
	setText(arg_14_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/options/1/Text"), i18n("skin_shop_tag_1"))
	setText(arg_14_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/options/2/Text"), i18n("skin_shop_tag_2"))
	setText(arg_14_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/options/3/Text"), i18n("skin_shop_tag_3"))
	setText(arg_14_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/options/4/Text"), i18n("skin_shop_tag_4"))
	setText(arg_14_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/options/5/Text"), i18n("skin_shop_tag_5"))
	setText(arg_14_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/options/6/Text"), i18n("skin_shop_tag_6"))
	setText(arg_14_0.filterUI:Find("panelMask/panel/bottom/ok/Text"), i18n("shop_new_confirm"))

	arg_14_0.uiLowerPriceTf = arg_14_0.price:Find("normal/consume/lowerGo")

	setText(arg_14_0.uiLowerPriceTf:Find("Text"), i18n("shop_new_lower_price"))

	arg_14_0._paintingManager = PaintingFadeManager.New()

	arg_14_0._paintingManager:SetRawPaintingContainer(arg_14_0.paintingTF)

	arg_14_0.uiOwnOptions = arg_14_0.filterContent:Find("own/options")
	arg_14_0.uiTypeOptions = arg_14_0.filterContent:Find("type/options")
	arg_14_0.uiShipHaveOptions = arg_14_0.filterContent:Find("shipHave/options")
	arg_14_0.uiCampOptions = arg_14_0.filterContent:Find("camp/options")
	arg_14_0.uiRrarityOptions = arg_14_0.filterContent:Find("rarity/options")
	arg_14_0.uiShipTypeOptions = arg_14_0.filterContent:Find("shipType/options")
	arg_14_0.uiThemeTypeOptions = arg_14_0.filterContent:Find("themeType/options")
	arg_14_0.uiTagTypeOptions = arg_14_0.filterContent:Find("tag/options")

	arg_14_0:Overlay()
end

function var_0_0.Overlay(arg_15_0)
	arg_15_0:OverlayPanel(arg_15_0.adapt, {
		pbList = {
			arg_15_0.top:Find("title"),
			arg_15_0.top:Find("title/limit_time"),
			arg_15_0.top:Find("title/charaNameBg"),
			arg_15_0.showOwnBtn,
			arg_15_0.filterBtn,
			arg_15_0.search,
			arg_15_0.charContainer:Find("bg"),
			arg_15_0.price:Find("normal/consume"),
			arg_15_0.filterUI:Find("panelMask/panel")
		}
	})
end

function var_0_0.UnOverlay(arg_16_0)
	arg_16_0:UnOverlayPanel(arg_16_0.adapt, arg_16_0._tf)
end

function var_0_0.didEnter(arg_17_0)
	arg_17_0:InitData()
	arg_17_0:SetFilterPanel()
	arg_17_0:SetResource()

	if arg_17_0.mode == var_0_0.MODE_EXPERIENCE or arg_17_0.mode == var_0_0.MODE_EXPERIENCE_FOR_ITEM then
		pg.m02:sendNotification(NewShopMainScene.SHOW_OR_HIDE_UI_2, false)
		setActive(arg_17_0.showOwnBtn, false)
		setActive(arg_17_0.filterBtn, false)
		setActive(arg_17_0.search, false)

		arg_17_0.top:Find("title").anchoredPosition = Vector2(184.2, -208.3)
		arg_17_0.top:Find("change_skin").anchoredPosition = Vector2(70.7, -337.8)
		arg_17_0.right:Find("giftPackBtn").anchoredPosition = Vector2(-483, -446.4)
		arg_17_0.right:Find("price").anchoredPosition = Vector2(-238.3, -140.7)
		arg_17_0.bottom:Find("scroll").offsetMin = Vector2(17.7, 0)
		arg_17_0.bottom:Find("scroll").offsetMax = Vector2(-718.7, 227.9)
	end

	arg_17_0:SetGiftPackLayer()
	onDelayTick(function()
		local var_18_0 = {}

		table.insert(var_18_0, function(arg_19_0)
			arg_17_0:CheckDownloadSkinList(arg_19_0)
		end)
		seriesAsync(var_18_0, function()
			arg_17_0:SetSkinScroll()
			arg_17_0:Refresh(true)
		end)
	end, 0.001)
	onButton(arg_17_0, arg_17_0.backBtn, function()
		arg_17_0:closeView()
	end, SFX_CANCEL)
	onButton(arg_17_0, arg_17_0.homeBtn, function()
		arg_17_0:emit(var_0_0.ON_HOME)
	end, SFX_CANCEL)
	onButton(arg_17_0, arg_17_0.filterBtn, function()
		arg_17_0:OpenFilterPanel()
	end, SFX_PANEL)

	if arg_17_0.mode == var_0_0.MODE_EXPERIENCE or arg_17_0.mode == var_0_0.MODE_EXPERIENCE_FOR_ITEM then
		getProxy(SettingsProxy):SetNextTipTimeLimitSkinShop()
	end

	local var_17_0 = getProxy(PlayerProxy):getRawData().id

	onToggle(arg_17_0, arg_17_0.sdTg, function(arg_24_0)
		setActive(arg_17_0.charContainer, arg_24_0)
		PlayerPrefs.SetInt("LatestSkinShopLayerSdTg" .. var_17_0, arg_24_0 and 1 or 0)
		PlayerPrefs.Save()
	end, SFX_PANEL)

	local var_17_1 = PlayerPrefs.GetInt("LatestSkinShopLayerSdTg" .. var_17_0, 0)

	triggerToggle(arg_17_0.sdTg, var_17_1 == 1)
	onToggle(arg_17_0, arg_17_0.hideUITg, function(arg_25_0)
		setActive(arg_17_0.top, not arg_25_0)
		setActive(arg_17_0.bottom, not arg_25_0)
		pg.m02:sendNotification(NewShopMainScene.SHOW_OR_HIDE_UI, not arg_25_0)
	end, SFX_PANEL)
	onInputChanged(arg_17_0, arg_17_0.search, function()
		arg_17_0:Refresh(true)

		local var_26_0 = getInputText(arg_17_0.search)

		setActive(arg_17_0.search:Find("holder"), var_26_0 == "")
	end)
	onButton(arg_17_0, arg_17_0.showOwnBtn, function()
		arg_17_0:emit(LatestSkinShopMediator.OPEN_OWN_SKIN_LAYER)
	end, SFX_PANEL)
	getProxy(CommanderManualProxy):TaskProgressAdd(2021, 1)
end

function var_0_0.SetResource(arg_28_0)
	local var_28_0 = getProxy(PlayerProxy):getRawData()

	setText(arg_28_0.resources:Find("gem/Text"), var_28_0:getTotalGem())
	onButton(arg_28_0, arg_28_0.resources:Find("gem"), function()
		pg.playerResUI:ClickGem()
	end, SFX_PANEL)
end

function var_0_0.InitData(arg_30_0)
	arg_30_0.type = arg_30_0.contextData.type or ShopConst.PERMANANT_SKIN_SHOP_ID
	arg_30_0.mode = arg_30_0.contextData.mode or var_0_0.MODE_OVERVIEW

	arg_30_0:GetAllCommodities()
	arg_30_0:GetGiftPackCommodities()

	arg_30_0.returnSkins = getProxy(ShipSkinProxy):GetEncoreSkins()

	arg_30_0:GetSkinClassify()

	local var_30_0 = (arg_30_0.mode == var_0_0.MODE_EXPERIENCE or arg_30_0.mode == var_0_0.MODE_EXPERIENCE_FOR_ITEM) and 1 or 0

	arg_30_0.filterValues = {
		shipHaveType = 0,
		ownType = 0,
		typeType = {
			0
		},
		campType = {
			0
		},
		rarityType = {
			0
		},
		shipType = {
			0
		},
		themeType = {
			var_30_0
		},
		tagType = {
			0
		}
	}
	arg_30_0.filterValuesTemp = Clone(arg_30_0.filterValues)
end

function var_0_0.GetAllCommodities(arg_31_0)
	arg_31_0.commodities = var_0_21(arg_31_0.type, arg_31_0.mode)
end

function var_0_0.GetGiftPackCommodities(arg_32_0)
	arg_32_0.giftPackCommodities = {}
	arg_32_0.giftSkinCommodities = {}
	arg_32_0.giftSkinProbabilitys = {}

	for iter_32_0, iter_32_1 in ipairs(pg.pay_data_display.all) do
		local var_32_0 = pg.pay_data_display[iter_32_1]

		if var_32_0.skin_inquire_relation ~= 0 and pg.TimeMgr.GetInstance():inTime(var_32_0.time) then
			local var_32_1 = getProxy(ShopsProxy):GetGiftCommodity(iter_32_1, Goods.TYPE_CHARGE)

			arg_32_0.giftPackCommodities[iter_32_1] = var_32_1

			local var_32_2 = var_32_1:GetSkinProbability()

			arg_32_0.giftSkinCommodities[iter_32_1] = getProxy(ShipSkinProxy):GetProbabilitySkins(var_32_2)
			arg_32_0.giftSkinProbabilitys[iter_32_1] = getProxy(ShipSkinProxy):GetSkinProbabilitys(var_32_2)
		end
	end
end

function var_0_0.SetSkinScroll(arg_33_0)
	if not arg_33_0.scrollrect then
		return
	end

	arg_33_0.scrollrect.isNewLoadingMethod = true

	function arg_33_0.scrollrect.onInitItem(arg_34_0)
		arg_33_0:OnInitItem(arg_34_0)
	end

	function arg_33_0.scrollrect.onUpdateItem(arg_35_0, arg_35_1)
		arg_33_0:OnUpdateItem(arg_35_0, arg_35_1)
	end

	arg_33_0.scrollrect.enabled = true
end

function var_0_0.Refresh(arg_36_0, arg_36_1)
	if not arg_36_0.commodities or #arg_36_0.commodities == 0 then
		return
	end

	arg_36_0:ClearCards()

	arg_36_0.cards = {}
	arg_36_0.displays = {}

	local var_36_0 = getInputText(arg_36_0.search)

	for iter_36_0, iter_36_1 in ipairs(arg_36_0.commodities) do
		if arg_36_0:filterOk(iter_36_1) and arg_36_0:IsSearchType(var_36_0, iter_36_1) then
			table.insert(arg_36_0.displays, iter_36_1)
		end
	end

	local var_36_1 = {}

	for iter_36_2, iter_36_3 in ipairs(arg_36_0.displays) do
		local var_36_2 = iter_36_3.type == Goods.TYPE_ACTIVITY or iter_36_3.type == Goods.TYPE_ACTIVITY_EXTRA
		local var_36_3 = 0

		if not var_36_2 then
			var_36_3 = iter_36_3:GetPrice()
		end

		var_36_1[iter_36_3.id] = var_36_3
	end

	table.sort(arg_36_0.displays, function(arg_37_0, arg_37_1)
		return arg_36_0:Sort(arg_37_0, arg_37_1, var_36_1)
	end)

	local var_36_4 = #arg_36_0.displays == 0

	setActive(arg_36_0.bgs:Find("default"), var_36_4)
	setActive(arg_36_0.bgs:Find("diffBg"), not var_36_4)
	setActive(arg_36_0.bgs:Find("empty"), var_36_4)
	setActive(arg_36_0._tf:Find("leftMask"), not var_36_4)
	setActive(arg_36_0._tf:Find("bottomMask"), not var_36_4)
	setActive(arg_36_0.painting, not var_36_4)
	setActive(arg_36_0.top:Find("title"), not var_36_4)
	setActive(arg_36_0.changeSkin, not var_36_4)
	setActive(arg_36_0.right, not var_36_4)
	setActive(arg_36_0.right, not var_36_4)
	setActive(arg_36_0.bottom:Find("scroll"), not var_36_4)

	if not var_36_4 then
		if arg_36_1 then
			arg_36_0.triggerFirstCard = true

			arg_36_0.scrollrect:SetTotalCount(#arg_36_0.displays, 0)
		else
			arg_36_0.scrollrect:SetTotalCount(#arg_36_0.displays)
		end
	end
end

function var_0_0.IsSearchType(arg_38_0, arg_38_1, arg_38_2)
	if not arg_38_1 or arg_38_1 == "" then
		return true
	end

	local var_38_0 = arg_38_2:getSkinId()

	return ShipSkin.New({
		id = var_38_0
	}):IsMatchKey(arg_38_1)
end

local function var_0_25(arg_39_0, arg_39_1, arg_39_2)
	local var_39_0 = arg_39_2[arg_39_0.id]
	local var_39_1 = arg_39_2[arg_39_1.id]

	if var_39_0 == var_39_1 then
		return arg_39_0.id < arg_39_1.id
	else
		return var_39_1 < var_39_0
	end
end

function var_0_0.Sort(arg_40_0, arg_40_1, arg_40_2, arg_40_3)
	local var_40_0 = arg_40_1.buyCount == 0 and 1 or 0
	local var_40_1 = arg_40_2.buyCount == 0 and 1 or 0

	if var_40_0 == var_40_1 then
		local var_40_2 = arg_40_1:getConfig("order")
		local var_40_3 = arg_40_2:getConfig("order")

		if var_40_2 == var_40_3 then
			return var_0_25(arg_40_1, arg_40_2, arg_40_3)
		else
			return var_40_2 < var_40_3
		end
	else
		return var_40_1 < var_40_0
	end
end

function var_0_0.filterOk(arg_41_0, arg_41_1)
	local var_41_0 = arg_41_0.filterValues.ownType
	local var_41_1 = arg_41_0.filterValues.typeType
	local var_41_2 = arg_41_0.filterValues.shipHaveType
	local var_41_3 = arg_41_0.filterValues.campType
	local var_41_4 = arg_41_0.filterValues.rarityType
	local var_41_5 = arg_41_0.filterValues.shipType
	local var_41_6 = arg_41_0.filterValues.themeType
	local var_41_7 = arg_41_0.filterValues.tagType
	local var_41_8 = arg_41_1:getSkinId()
	local var_41_9 = ShipSkin.New({
		id = var_41_8
	})
	local var_41_10 = var_41_9:GetDefaultShipConfig()
	local var_41_11 = arg_41_0:ToVShip(var_41_10)

	if var_41_0 ~= 0 then
		local var_41_12 = false
		local var_41_13 = getProxy(ShipSkinProxy):hasSkin(var_41_8)
		local var_41_14 = var_41_9:NoUse()

		if var_41_0 == 1 and var_41_13 then
			var_41_12 = true
		end

		if var_41_0 == 2 and not var_41_13 then
			var_41_12 = true
		end

		if var_41_0 == 3 and var_41_13 and var_41_14 then
			var_41_12 = true
		end

		if not var_41_12 then
			return false
		end
	end

	if var_41_1[1] ~= 0 then
		local var_41_15 = false

		for iter_41_0, iter_41_1 in ipairs(var_41_1) do
			if iter_41_1 == 1 and (var_41_9:IsLive2d() or var_41_9:IsLive2dPlus()) then
				var_41_15 = true
			end

			if iter_41_1 == 2 and not var_41_9:IsLive2d() and not var_41_9:IsLive2dPlus() and not var_41_9:IsSpine() and not var_41_9:IsSpinePlus() then
				var_41_15 = true
			end

			if iter_41_1 == 3 and (var_41_9:IsSpine() or var_41_9:IsSpinePlus()) then
				var_41_15 = true
			end

			if iter_41_1 == 4 and var_41_9:IsBG() then
				var_41_15 = true
			end

			if iter_41_1 == 5 and var_41_9:IsDbg() then
				var_41_15 = true
			end

			if iter_41_1 == 6 and var_41_9:isBgm() then
				var_41_15 = true
			end

			if var_41_15 then
				break
			end
		end

		if not var_41_15 then
			return false
		end
	end

	if var_41_2 ~= 0 then
		local var_41_16 = false
		local var_41_17 = var_41_9:CantUse()

		if var_41_2 == 1 and not var_41_17 then
			var_41_16 = true
		end

		if var_41_2 == 2 and var_41_17 then
			var_41_16 = true
		end

		if not var_41_16 then
			return false
		end
	end

	if var_41_3[1] ~= 0 then
		if not var_41_10 then
			return false
		end

		local var_41_18 = false

		for iter_41_2, iter_41_3 in ipairs(var_41_3) do
			local var_41_19 = ShipIndexCfg.camp

			for iter_41_4, iter_41_5 in ipairs(var_41_19[iter_41_3 + 1].types) do
				if iter_41_5 == Nation.LINK then
					if var_41_11:getNation() >= Nation.LINK then
						var_41_18 = true
					end
				elseif iter_41_5 == var_41_11:getNation() then
					var_41_18 = true
				end
			end

			if var_41_18 then
				break
			end
		end

		if not var_41_18 then
			return false
		end
	end

	if var_41_4[1] ~= 0 then
		if not var_41_10 then
			return false
		end

		local var_41_20 = false

		for iter_41_6, iter_41_7 in ipairs(var_41_4) do
			local var_41_21 = ShipIndexCfg.rarity

			if table.contains(var_41_21[iter_41_7 + 1].types, var_41_11:getRarity()) then
				var_41_20 = true
			end

			if var_41_20 then
				break
			end
		end

		if not var_41_20 then
			return false
		end
	end

	if var_41_5[1] ~= 0 then
		if not var_41_10 then
			return false
		end

		local var_41_22 = false

		for iter_41_8, iter_41_9 in ipairs(var_41_5) do
			local var_41_23 = ShipIndexCfg.type
			local var_41_24 = var_41_23[iter_41_9 + 1].types

			if iter_41_9 + 1 < 4 then
				local var_41_25 = var_41_23[iter_41_9].shipTypes

				if table.contains(var_41_24, var_41_11:getShipType()) then
					var_41_22 = true
				end

				if table.contains(var_41_24, var_41_11:getTeamType()) then
					var_41_22 = true
				end
			elseif table.contains(var_41_24, var_41_11:getShipType()) then
				var_41_22 = true
			end

			if var_41_22 then
				break
			end
		end

		if not var_41_22 then
			return false
		end
	end

	if var_41_6[1] ~= 0 then
		local var_41_26 = false

		for iter_41_10, iter_41_11 in ipairs(var_41_6) do
			local var_41_27 = arg_41_0.classifyIds[iter_41_11 + 1]

			if arg_41_1:getConfig("genre") == ShopArgs.SkinShopTimeLimit then
				if arg_41_0.mode == var_0_0.MODE_EXPERIENCE_FOR_ITEM then
					var_41_26 = var_41_27 == var_0_16 and arg_41_0:ExitSkinExperienceItem(arg_41_1.id)
				else
					var_41_26 = var_41_27 == var_0_14
				end
			elseif var_41_27 == var_0_13 then
				var_41_26 = true
			elseif var_41_27 == var_0_15 and table.contains(arg_41_0.returnSkins, arg_41_1.id) then
				var_41_26 = true
			else
				local var_41_28 = arg_41_0:GetShopTypeIdBySkinId(var_41_8)

				var_41_26 = (var_41_28 == 0 and var_0_17 or var_41_28) == var_41_27
			end

			if var_41_26 then
				break
			end
		end

		if not var_41_26 then
			return false
		end
	end

	if var_41_7[1] ~= 0 then
		local var_41_29 = false
		local var_41_30 = table.contains(arg_41_0.returnSkins, arg_41_1.id)
		local var_41_31 = NewShopSkinCard.GetTagId(arg_41_1, var_41_30)

		if table.keyof(var_41_7, var_41_31) then
			return true
		else
			return false
		end
	end

	return true
end

function var_0_0.ToVShip(arg_42_0, arg_42_1)
	if not arg_42_0.vship then
		arg_42_0.vship = {}

		function arg_42_0.vship.getNation()
			return arg_42_0.vship.config.nationality
		end

		function arg_42_0.vship.getShipType()
			return arg_42_0.vship.config.type
		end

		function arg_42_0.vship.getTeamType()
			return ShipType.GetTeamFromShipType(arg_42_0.vship.config.type)
		end

		function arg_42_0.vship.getRarity()
			return arg_42_0.vship.config.rarity
		end
	end

	arg_42_0.vship.config = arg_42_1

	return arg_42_0.vship
end

function var_0_0.ExitSkinExperienceItem(arg_47_0, arg_47_1)
	if not arg_47_0.cacheSkinExperienceItems then
		arg_47_0.cacheSkinExperienceItems = getProxy(BagProxy):GetSkinExperienceItems()
	end

	return _.any(arg_47_0.cacheSkinExperienceItems, function(arg_48_0)
		return arg_48_0:CanUseForShop(arg_47_1)
	end)
end

function var_0_0.RegisterEvent(arg_49_0)
	arg_49_0:bind(var_0_0.EVT_SHOW_OR_HIDE_PURCHASE_VIEW, function(arg_50_0, arg_50_1)
		arg_49_0:AdjustPainting(arg_50_1)
		setActive(arg_49_0.top, not arg_50_1)
		setActive(arg_49_0.bottom, not arg_50_1)
		setActive(arg_49_0.right, not arg_50_1)

		if arg_49_0.live2dChar then
			arg_49_0.live2dChar:setPurchaseOffset(arg_50_1)
		end

		if arg_49_0.spineChar then
			if arg_50_1 then
				local var_50_0 = pg.ship_skin_template[arg_49_0.skinId].purchase_offset

				if var_50_0 and #var_50_0 >= 3 then
					arg_49_0.spineChar:SetLocalPosition(Vector3(var_50_0[1], var_50_0[2], var_50_0[3]))
				end

				if var_50_0 and #var_50_0 >= 4 then
					arg_49_0.spineChar:SetLocalScale(Vector3(var_50_0[4], var_50_0[4], var_50_0[4]))
				end
			else
				arg_49_0.spineChar:SetLocalScale(Vector3(0.9, 0.9, 1))
				arg_49_0.spineChar:SetLocalPosition(Vector3(0, 0, 0))
			end
		end

		pg.m02:sendNotification(NewShopMainScene.SHOW_OR_HIDE_UI, not arg_50_1)
	end)
	arg_49_0:bind(var_0_0.EVT_ON_PURCHASE, function(arg_51_0, arg_51_1)
		local var_51_0 = arg_49_0:GetObtainBtnState(arg_51_1)

		arg_49_0:OnClickBtn(var_51_0, arg_51_1)
	end)
	onButton(arg_49_0, arg_49_0.changeSkin, function()
		if ShipSkin.IsChangeSkin(arg_49_0.skinId) then
			arg_49_0.changeSkinId = ShipSkin.GetChangeSkinNextId(arg_49_0.skinId)

			arg_49_0:UpdateMainView(arg_49_0.showingCommodity)
		end
	end, SFX_PANEL)
end

function var_0_0.OnInitItem(arg_53_0, arg_53_1)
	local var_53_0 = NewShopSkinCard.New(arg_53_1)

	onButton(arg_53_0, var_53_0._go, function()
		if not var_53_0.commodity then
			return
		end

		for iter_54_0, iter_54_1 in pairs(arg_53_0.cards) do
			iter_54_1:UpdateSelected(false)
		end

		arg_53_0.selectedId = var_53_0.commodity.id

		var_53_0:UpdateSelected(true)
		arg_53_0:UpdateMainView(var_53_0.commodity)
		arg_53_0:GCHandle()
	end, SFX_PANEL)

	arg_53_0.cards[arg_53_1] = var_53_0
end

function var_0_0.OnUpdateItem(arg_55_0, arg_55_1, arg_55_2)
	local var_55_0 = arg_55_0.cards[arg_55_2]

	if not var_55_0 then
		arg_55_0:OnInitItem(arg_55_2)

		var_55_0 = arg_55_0.cards[arg_55_2]
	end

	local var_55_1 = arg_55_0.displays[arg_55_1 + 1]

	if not var_55_1 then
		return
	end

	local var_55_2 = arg_55_0.selectedId == var_55_1.id
	local var_55_3 = table.contains(arg_55_0.returnSkins, var_55_1.id)

	var_55_0:Update(var_55_1, var_55_2, var_55_3)

	if arg_55_0.pendingSelectId and arg_55_0.pendingSelectId == var_55_1.id then
		arg_55_0.pendingSelectId = nil

		triggerButton(var_55_0._go)
	end

	if arg_55_0.triggerFirstCard and arg_55_1 == 0 then
		arg_55_0.triggerFirstCard = false

		triggerButton(var_55_0._go)
	end
end

function var_0_0.UpdateMainView(arg_56_0, arg_56_1)
	arg_56_0.mainViewToken = (arg_56_0.mainViewToken or 0) + 1

	local var_56_0 = arg_56_0.mainViewToken
	local var_56_1 = var_0_24(arg_56_1:getSkinId())

	SplitPackConst.DownloadByLuaArr(var_56_1, function()
		if arg_56_0.exited or var_56_0 ~= arg_56_0.mainViewToken then
			return
		end

		arg_56_0:RefreshMainView(arg_56_1)
	end)
end

function var_0_0.RefreshMainView(arg_58_0, arg_58_1)
	arg_58_0.skinId = arg_58_1:getSkinId()

	local var_58_0 = ShipSkin.IsChangeSkin(arg_58_0.skinId)

	setActive(arg_58_0.changeSkin, var_58_0)

	if var_58_0 then
		arg_58_0:FlushChangeSkin(arg_58_1)
	end

	arg_58_0.shipSkin = ShipSkin.New({
		id = arg_58_0.skinId
	})

	arg_58_0:FlushName()
	arg_58_0:FlushPreviewBtn(arg_58_1)
	arg_58_0:FlushTimeLimit(arg_58_1)
	arg_58_0:SwitchPreview(arg_58_1, arg_58_0.isPreviewFurniture)
	arg_58_0:FlushPaintingToggle(arg_58_1)
	arg_58_0:FlushTag()
	arg_58_0:FlushBG(arg_58_1)
	arg_58_0:FlushPainting(arg_58_1)
	arg_58_0:FlushPrice(arg_58_1)
	arg_58_0:FlushObtainBtn(arg_58_1)
	arg_58_0:FlushGifgPackBtn(arg_58_1)
	setActive(arg_58_0.npcFlag, arg_58_0.shipSkin:AvailableForNpc())

	arg_58_0.showingCommodity = arg_58_1
end

function var_0_0.FlushChangeSkin(arg_59_0, arg_59_1)
	local var_59_0 = ShipSkin.GetChangeSkinGroupId(arg_59_0.skinId)
	local var_59_1 = ShipSkin.GetChangeSkinCustomDataId(arg_59_0.skinId, "hide_shop")
	local var_59_2 = pg.gameset.changeskin_switch_block
	local var_59_3 = false
	local var_59_4 = false
	local var_59_5 = arg_59_0.changeSkinToggle:IsAsmrSkin() and true or false

	if var_59_2 and var_59_2.description then
		local var_59_6 = var_59_2.description

		if table.contains(var_59_6, var_59_0) and HXSet.isHx() then
			var_59_4 = true
		end
	end

	if var_59_1 and var_59_1 == 1 then
		var_59_3 = true
	end

	if not arg_59_0.changeSkinId then
		arg_59_0.changeSkinId = arg_59_0.skinId
	elseif ShipSkin.GetChangeSkinGroupId(arg_59_0.changeSkinId) == var_59_0 then
		arg_59_0.skinId = arg_59_0.changeSkinId
	else
		arg_59_0.changeSkinId = arg_59_0.skinId
	end

	arg_59_0.changeSkinToggle:setSkinData(arg_59_0.skinId)

	if var_59_3 or var_59_4 or var_59_5 then
		setActive(arg_59_0.changeSkin, false)
	else
		setActive(arg_59_0.changeSkin, true)
	end
end

function var_0_0.GCHandle(arg_60_0)
	var_0_0.GCCNT = (var_0_0.GCCNT or 0) + 1

	if var_0_0.GCCNT == 3 then
		gcAll()

		var_0_0.GCCNT = 0
	end
end

function var_0_0.FlushName(arg_61_0)
	local var_61_0 = pg.ship_skin_template[arg_61_0.skinId]

	setScrollText(arg_61_0.skinName, SwitchSpecialChar(var_61_0.name, true))

	if var_61_0.skin_type == ShipSkin.SKIN_TYPE_TB then
		setScrollText(arg_61_0.shipName, NewEducateHelper.GetShipNameBySecId(NewEducateHelper.GetSecIdBySkinId(arg_61_0.skinId)))
	else
		local var_61_1 = ShipGroup.getDefaultShipConfig(var_61_0.ship_group)

		setScrollText(arg_61_0.shipName, var_61_1.name)
	end
end

function var_0_0.FlushPreviewBtn(arg_62_0, arg_62_1)
	local var_62_0 = Goods.ExistFurniture(arg_62_1.id)

	removeOnButton(arg_62_0.switchPreviewBtn)

	if not var_62_0 and arg_62_0.isPreviewFurniture then
		arg_62_0.isPreviewFurniture = false
	end

	setActive(arg_62_0.switchPreviewBtn, var_62_0)

	if var_62_0 then
		onButton(arg_62_0, arg_62_0.switchPreviewBtn, function()
			arg_62_0.isPreviewFurniture = not arg_62_0.isPreviewFurniture

			arg_62_0:SwitchPreview(arg_62_1, arg_62_0.isPreviewFurniture)
			arg_62_0:FlushPrice(arg_62_1)
			arg_62_0:FlushObtainBtn(arg_62_1)
		end, SFX_PANEL)
	end
end

function var_0_0.SwitchPreview(arg_64_0, arg_64_1, arg_64_2)
	local var_64_0 = arg_64_0.skinId

	if pg.ship_skin_template[var_64_0].skin_type == ShipSkin.SKIN_TYPE_TB then
		setActive(arg_64_0.charContainer, false)

		return
	end

	local var_64_1 = getProxy(PlayerProxy):getRawData().id

	setActive(arg_64_0.charContainer, PlayerPrefs.GetInt("LatestSkinShopLayerSdTg" .. var_64_1, 0) == 1)
	setActive(arg_64_0.charTf, not arg_64_2)
	setActive(arg_64_0.furnitureContainer, arg_64_2)

	if not arg_64_2 then
		local var_64_2 = pg.ship_skin_template[var_64_0]

		arg_64_0:FlushChar(var_64_2.prefab, var_64_2.id)
		GetImageSpriteFromAtlasAsync("qicon/" .. var_64_2.painting, "", arg_64_0.backChara)
	else
		local var_64_3 = Goods.Id2FurnitureId(arg_64_1.id)
		local var_64_4 = Goods.GetFurnitureConfig(arg_64_1.id)

		arg_64_0.interactionPreview:Flush(var_64_0, var_64_3, var_64_4.scale[2] or 1, var_64_4.position[2])
	end
end

function var_0_0.FlushChar(arg_65_0, arg_65_1, arg_65_2)
	if arg_65_0.prefabName and arg_65_0.prefabName == arg_65_1 then
		return
	end

	arg_65_0:ReturnChar()

	arg_65_0.prefabName = arg_65_1

	local var_65_0 = SpineAnimChar.New()

	var_65_0:SetPaint(arg_65_1)
	var_65_0:Load(true, function(arg_66_0)
		if arg_65_0.prefabName ~= arg_65_1 then
			arg_66_0:Dispose()

			return
		end

		arg_65_0.spineChar = arg_66_0

		local var_66_0 = pg.skinshop_spine_scale[arg_65_2]

		if var_66_0 then
			arg_65_0.spineChar:SetLocalScale(Vector3(var_66_0.skinshop_scale, var_66_0.skinshop_scale, 1))
		else
			arg_65_0.spineChar:SetLocalScale(Vector3(0.9, 0.9, 1))
		end

		arg_65_0.spineChar:SetLocalPosition(Vector3(0, 0, 0))
		arg_65_0.spineChar:SetLayer(Layer.UI)
		arg_65_0.spineChar:SetParent(arg_65_0.charTf)
		arg_65_0.spineChar:SetAction("normal", 0)
	end)
end

function var_0_0.ReturnChar(arg_67_0)
	if arg_67_0.spineChar then
		arg_67_0.spineChar:Dispose()

		arg_67_0.spineChar = nil
		arg_67_0.prefabName = nil
	end
end

function var_0_0.ClearCards(arg_68_0)
	if not arg_68_0.cards then
		return
	end

	for iter_68_0, iter_68_1 in pairs(arg_68_0.cards) do
		iter_68_1:Dispose()
	end

	arg_68_0.cards = nil
end

function var_0_0.FlushTimeLimit(arg_69_0, arg_69_1)
	local var_69_0 = arg_69_0.skinId
	local var_69_1 = false
	local var_69_2

	if arg_69_1:IsActivityExtra() and arg_69_1:ShowMaintenanceTime() then
		local var_69_3, var_69_4 = arg_69_1:GetMaintenanceMonthAndDay()

		function var_69_2()
			return i18n("limit_skin_time_before_maintenance", var_69_3, var_69_4)
		end

		var_69_1 = true
	elseif arg_69_1:getConfig("genre") == ShopArgs.SkinShopTimeLimit then
		local var_69_5 = getProxy(ShipSkinProxy):getSkinById(var_69_0)

		var_69_1 = var_69_5 and var_69_5:isExpireType() and not var_69_5:isExpired()

		if var_69_1 then
			function var_69_2()
				return skinTimeStamp(var_69_5:getRemainTime())
			end
		end
	else
		local var_69_6, var_69_7 = pg.TimeMgr.GetInstance():inTime(arg_69_1:getConfig("time"))

		var_69_1 = var_69_7

		if var_69_1 then
			local var_69_8 = pg.TimeMgr.GetInstance():Table2ServerTime(var_69_7)

			function var_69_2()
				return skinCommdityTimeStamp(var_69_8)
			end
		end
	end

	setActive(arg_69_0.top:Find("title/limit_time"), var_69_1)
	arg_69_0:ClearTimer()

	if var_69_1 then
		arg_69_0:AddTimer(var_69_2)
	end
end

function var_0_0.AddTimer(arg_73_0, arg_73_1)
	arg_73_0.timer = Timer.New(function()
		setText(arg_73_0.limitTime, arg_73_1())
	end, 1, -1)

	arg_73_0.timer.func()
	arg_73_0.timer:Start()
end

function var_0_0.ClearTimer(arg_75_0)
	if arg_75_0.timer then
		arg_75_0.timer:Stop()

		arg_75_0.timer = nil
	end
end

function var_0_0.FlushPaintingToggle(arg_76_0, arg_76_1)
	removeOnToggle(arg_76_0.dynamicToggle)
	removeOnToggle(arg_76_0.showBgToggle)

	local var_76_0 = checkABExist("painting/" .. arg_76_0.shipSkin:getConfig("painting") .. "_n")

	if arg_76_0.isToggleShowBg and not var_76_0 then
		triggerToggle(arg_76_0.showBgToggle, false)

		arg_76_0.isToggleShowBg = false
	elseif var_76_0 then
		triggerToggle(arg_76_0.showBgToggle, true)

		arg_76_0.isToggleShowBg = true
	end

	local var_76_1 = arg_76_0.shipSkin:IsSpine() or arg_76_0.shipSkin:IsLive2d() or arg_76_0.shipSkin:IsSpinePlus() or arg_76_0.shipSkin:IsLive2dPlus()
	local var_76_2 = arg_76_0.shipSkin:IsHxDynamicPreview()

	if var_76_1 and not var_76_2 and PlayerPrefs.GetInt("skinShop#l2dPreViewToggle" .. getProxy(PlayerProxy):getRawData().id, 0) == 1 then
		arg_76_0.isToggleDynamic = true
	end

	if var_76_1 then
		local var_76_3 = 0

		if arg_76_0.shipSkin:IsSpine() then
			var_76_3 = 6
		elseif arg_76_0.shipSkin:IsLive2d() then
			var_76_3 = 1
		elseif arg_76_0.shipSkin:IsSpinePlus() then
			var_76_3 = 7
		elseif arg_76_0.shipSkin:IsLive2dPlus() then
			var_76_3 = 9
		end

		LoadImageSpriteAtlasAsync("SkinIcon", "type_" .. ShipSkin.Tag2Name(var_76_3) .. "_off", arg_76_0.dynamicToggle)
		LoadImageSpriteAtlasAsync("SkinIcon", "type_" .. ShipSkin.Tag2Name(var_76_3), arg_76_0.dynamicToggle:Find("select"))
	end

	if var_76_2 and arg_76_0.isToggleDynamic then
		triggerToggle(arg_76_0.dynamicToggle, false)

		arg_76_0.isToggleDynamic = false
	end

	if arg_76_0.isToggleDynamic and not var_76_1 then
		triggerToggle(arg_76_0.dynamicToggle, false)

		arg_76_0.isToggleDynamic = false
	elseif arg_76_0.isToggleDynamic and not arg_76_0.dynamicToggle:GetComponent(typeof(Toggle)).isOn then
		if (arg_76_0.shipSkin:IsLive2d() or arg_76_0.shipSkin:IsLive2dPlus()) and Live2dConst.GetLive2DArm32MatchAble() then
			arg_76_0.isToggleDynamic = false

			local var_76_4 = getProxy(PlayerProxy):getRawData().id

			PlayerPrefs.SetInt("skinShop#l2dPreViewToggle" .. var_76_4, 0)
			PlayerPrefs.Save()
			triggerToggle(arg_76_0.dynamicToggle, false)
		else
			triggerToggle(arg_76_0.dynamicToggle, true)

			arg_76_0.isToggleDynamic = true
		end
	end

	if var_76_0 then
		onToggle(arg_76_0, arg_76_0.showBgToggle, function(arg_77_0)
			arg_76_0.isToggleShowBg = arg_77_0

			arg_76_0:FlushPainting(arg_76_1)
			arg_76_0:FlushBG(arg_76_1)
		end, SFX_PANEL)
	end

	if arg_76_0.shipSkin:IsSpine() or arg_76_0.shipSkin:IsLive2d() or arg_76_0.shipSkin:IsSpinePlus() or arg_76_0.shipSkin:IsLive2dPlus() then
		onToggle(arg_76_0, arg_76_0.dynamicToggle, function(arg_78_0)
			local var_78_0 = arg_76_0.shipSkin:IsHxDynamicPreview()

			if arg_78_0 and var_78_0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("shop_tag_control_tip"))
				triggerToggle(arg_76_0.dynamicToggle, false)
				setActive(arg_76_0.dynamicResToggle, false)

				return
			end

			if arg_78_0 and Live2dConst.GetLive2DArm32MatchAble() and (arg_76_0.shipSkin:IsLive2d() or arg_76_0.shipSkin:IsLive2dPlus()) then
				Live2dConst.ShowLive2DArm32Tips()
				triggerToggle(arg_76_0.dynamicToggle, false)

				return
			end

			arg_76_0.isToggleDynamic = arg_78_0

			setActive(arg_76_0.showBgToggle, not arg_78_0 and var_76_0)
			arg_76_0:FlushPainting(arg_76_1)
			arg_76_0:FlushDynamicPaintingResState(arg_76_1)
			arg_76_0:RecordFlag(arg_78_0)
		end, SFX_PANEL)
	end

	setActive(arg_76_0.dynamicIcon, true)

	if arg_76_0.isToggleDynamic then
		arg_76_0:FlushDynamicPaintingResState(arg_76_1)
	elseif var_76_2 then
		setActive(arg_76_0.dynamicResToggle, false)
		setActive(arg_76_0.dynamicIcon, false)
	end

	setActive(arg_76_0.dynamicToggle, var_76_1)
	setActive(arg_76_0.showBgToggle, not arg_76_0.isToggleDynamic and var_76_0)
end

function var_0_0.FlushTag(arg_79_0)
	local var_79_0 = arg_79_0.skinId
	local var_79_1 = pg.ship_skin_template[var_79_0]
	local var_79_2 = Clone(var_79_1.tag)
	local var_79_3 = false

	for iter_79_0 = #var_79_2, 1, -1 do
		local var_79_4 = var_79_2[iter_79_0]

		if var_79_4 == 1 or var_79_4 == 6 or var_79_4 == 7 or var_79_4 == 9 then
			local var_79_5 = true

			table.remove(var_79_2, iter_79_0)
		end
	end

	local var_79_6 = checkABExist("painting/" .. arg_79_0.shipSkin:getConfig("painting") .. "_n")

	arg_79_0.tagList:make(function(arg_80_0, arg_80_1, arg_80_2)
		if arg_80_0 == UIItemList.EventUpdate then
			local var_80_0 = var_79_2[arg_80_1 + 1]

			LoadSpriteAtlasAsync("SkinIcon", "type_" .. ShipSkin.Tag2Name(var_79_2[arg_80_1 + 1]), function(arg_81_0)
				if arg_79_0.exited then
					return
				end

				arg_80_2:GetComponent(typeof(Image)).sprite = arg_81_0
			end)
		end
	end)
	setActive(arg_79_0.adapt:Find("right/functionsAndTags/tags"), #var_79_2 > 0)
	arg_79_0.tagList:align(#var_79_2)
end

function var_0_0.FlushPainting(arg_82_0, arg_82_1)
	local var_82_0 = arg_82_0:GetPaintingState(arg_82_1)
	local var_82_1 = pg.ship_skin_template[arg_82_0.skinId].painting
	local var_82_2 = ShipSkin.GetChangeSkinData(arg_82_0.skinId) and true or false

	if var_82_0 == var_0_2 and not arg_82_0:ExistL2dRes(var_82_1) or var_82_0 == var_0_3 and not arg_82_0:ExistSpineRes(var_82_1) then
		var_82_0 = var_0_1
	end

	if arg_82_0.paintingState and arg_82_0.paintingState.state == var_82_0 and arg_82_0.paintingState.id == arg_82_1.id and arg_82_0.paintingState.showBg == arg_82_0.isToggleShowBg and arg_82_0.paintingState.purchaseFlag == arg_82_1.buyCount and not var_82_2 then
		return
	end

	local var_82_3 = arg_82_0.paintingState

	arg_82_0.paintingState = {
		state = var_82_0,
		id = arg_82_1.id,
		showBg = arg_82_0.isToggleShowBg,
		purchaseFlag = arg_82_1.buyCount,
		commodity = arg_82_1
	}

	if not arg_82_0._isClearingPainting then
		arg_82_0._isClearingPainting = true

		arg_82_0:ClearPainting(true, var_82_3, function()
			if arg_82_0._isDispose then
				return
			end

			arg_82_0._isClearingPainting = false

			arg_82_0:loadPainting(arg_82_0.paintingState.commodity)
			arg_82_0:AdjustPainting(false)
		end)
	end
end

function var_0_0.loadPainting(arg_84_0, arg_84_1)
	local var_84_0 = arg_84_0.paintingState.state

	if var_84_0 == var_0_1 then
		arg_84_0:LoadMeshPainting(arg_84_1, arg_84_0.isToggleShowBg)
	elseif var_84_0 == var_0_2 then
		arg_84_0:LoadL2dPainting(arg_84_1)
	elseif var_84_0 == var_0_3 then
		arg_84_0:LoadSpinePainting(arg_84_1)
	end
end

function var_0_0.ClearPainting(arg_85_0, arg_85_1, arg_85_2, arg_85_3)
	if not arg_85_2 then
		if arg_85_3 then
			arg_85_3()

			arg_85_3 = nil
		end

		return
	end

	if arg_85_2.state == var_0_1 then
		arg_85_0:ClearMeshPainting(arg_85_1, arg_85_3)
	elseif arg_85_2.state == var_0_2 then
		arg_85_0:ClearL2dPainting(arg_85_1, arg_85_3)
	elseif arg_85_2.state == var_0_3 then
		arg_85_0:ClearSpinePainting(arg_85_1, arg_85_3)
	end
end

function var_0_0.LoadMeshPainting(arg_86_0, arg_86_1, arg_86_2)
	local var_86_0 = findTF(arg_86_0.paintingTF, "fitter")
	local var_86_1 = GetOrAddComponent(var_86_0, "PaintingScaler")

	var_86_1.FrameName = "chuanwu"
	var_86_1.Tween = 1

	arg_86_0._paintingManager:SetMeshPaintingFillter("chuanwu")

	local var_86_2 = pg.ship_skin_template[arg_86_0.skinId].painting
	local var_86_3 = var_86_2

	if not arg_86_2 and checkABExist("painting/" .. var_86_2 .. "_n") then
		var_86_2 = var_86_2 .. "_n"
	end

	if not checkABExist("painting/" .. var_86_2) then
		return
	end

	if PLATFORM_CODE == PLATFORM_CH and checkABExist("painting/" .. var_86_2 .. "_shop") then
		var_86_2 = var_86_2 .. "_shop"
	end

	pg.UIMgr.GetInstance():LoadingOn()
	PoolMgr.GetInstance():GetPainting(var_86_2, true, function(arg_87_0)
		pg.UIMgr.GetInstance():LoadingOff()
		setParent(arg_87_0, var_86_0, false)
		ShipExpressionHelper.SetExpression(var_86_0:GetChild(0), var_86_3)

		arg_86_0.paintingName = var_86_2
		arg_86_0._meshPaintingGO = arg_87_0

		if arg_86_0.paintingState and arg_86_0.paintingState.id ~= arg_86_1.id then
			arg_86_0:ClearMeshPainting(false)
		end

		local var_87_0 = arg_87_0.transform:Find("shop_hx")

		arg_86_0:CheckShowShopHx(var_87_0)

		local var_87_1 = pg.SdkMgr.GetInstance():GetChannelUIDIncludeHarmony()
		local var_87_2 = arg_87_0.transform:Find("shop_hx_ch" .. var_87_1)

		arg_86_0:CheckShowShopHx(var_87_2)
		arg_86_0._paintingManager:SetOpacityPainting(tf(arg_87_0), var_86_0, PaintingFadeManager.PAINTING_TYPE.MESH)
		arg_86_0._paintingManager:RevertPaintingContainer()
		arg_86_0._paintingManager:SetPaintingAlpha(1)
	end)
end

function var_0_0.ClearMeshPainting(arg_88_0, arg_88_1, arg_88_2)
	if arg_88_0.paintingName and arg_88_0._meshPaintingGO then
		local var_88_0 = arg_88_0._meshPaintingGO
		local var_88_1 = arg_88_0.paintingName

		local function var_88_2()
			local var_89_0 = var_88_0.gameObject
			local var_89_1 = var_89_0.transform:Find("shop_hx")

			arg_88_0:RevertShopHx(var_89_1)
			PoolMgr.GetInstance():ReturnPainting(var_88_1, var_89_0)

			if arg_88_2 then
				arg_88_2()

				arg_88_2 = nil
			end
		end

		if arg_88_1 then
			arg_88_0._paintingManager:SetPaintingFadeOut(function()
				var_88_2()
			end)
		else
			arg_88_0._paintingManager:SetPaintingAlpha(0)
			var_88_2()
		end
	elseif arg_88_2 then
		arg_88_2()

		arg_88_2 = nil
	end

	arg_88_0.paintingName = nil
	arg_88_0._meshPaintingGO = nil
end

function var_0_0.LoadL2dPainting(arg_91_0, arg_91_1)
	local var_91_0 = arg_91_0.skinId
	local var_91_1 = pg.ship_skin_template[var_91_0].skin_type
	local var_91_2

	if var_91_1 == ShipSkin.SKIN_TYPE_TB then
		var_91_2 = VirtualEducateCharShip.New(NewEducateHelper.GetSecIdBySkinId(var_91_0))
	else
		local var_91_3 = pg.ship_skin_template[var_91_0].ship_group
		local var_91_4 = ShipGroup.getDefaultShipConfig(var_91_3)

		var_91_2 = Ship.New({
			noChangeSkin = true,
			configId = var_91_4.id,
			skin_id = var_91_0
		})
	end

	local var_91_5 = Live2DPainting.GenerateData({
		ship = var_91_2,
		position = Vector3(0, 0, -1),
		parent = arg_91_0.live2dContainer,
		offset = var_91_2:GetSkinConfig().shop_offset
	})

	var_91_5.shopPreView = true

	pg.UIMgr.GetInstance():LoadingOn()

	arg_91_0.live2dChar = Live2DPainting.New(var_91_5, function(arg_92_0)
		arg_92_0:IgonreReactPos(true)
		arg_91_0:CheckShowShopHxForL2d(arg_92_0, arg_91_1)

		if arg_91_0.paintingState and arg_91_0.paintingState.id ~= arg_91_1.id then
			arg_91_0:ClearL2dPainting(false)
		end

		arg_92_0:setSortingLayer(LayerWeightConst.L2D_DEFAULT_LAYER)
		pg.UIMgr.GetInstance():LoadingOff()
		arg_91_0._paintingManager:SetOpacityPainting(arg_92_0:GetLive2dTransform(), arg_91_0.live2dContainer, PaintingFadeManager.PAINTING_TYPE.LIVE2D)
		arg_91_0._paintingManager:SetPaintingFadeIn()
	end)
end

function var_0_0.ClearL2dPainting(arg_93_0, arg_93_1, arg_93_2)
	if arg_93_0.live2dChar then
		local var_93_0 = arg_93_0.live2dChar

		local function var_93_1()
			if var_93_0 then
				var_93_0:Dispose()

				var_93_0 = nil
			end

			if arg_93_2 then
				arg_93_2()

				arg_93_2 = nil
			end
		end

		if arg_93_1 then
			arg_93_0._paintingManager:SetPaintingFadeOut(var_93_1)
		else
			var_93_1()
		end

		arg_93_0.live2dChar = nil
	elseif arg_93_2 then
		arg_93_2()

		arg_93_2 = nil
	end
end

function var_0_0.LoadSpinePainting(arg_95_0, arg_95_1)
	local var_95_0 = arg_95_0.skinId
	local var_95_1 = pg.ship_skin_template[var_95_0].skin_type
	local var_95_2

	if var_95_1 == ShipSkin.SKIN_TYPE_TB then
		var_95_2 = VirtualEducateCharShip.New(NewEducateHelper.GetSecIdBySkinId(var_95_0))
	else
		local var_95_3 = pg.ship_skin_template[var_95_0].ship_group
		local var_95_4 = ShipGroup.getDefaultShipConfig(var_95_3)

		var_95_2 = Ship.New({
			noChangeSkin = true,
			configId = var_95_4.id,
			skin_id = var_95_0
		})
	end

	local var_95_5 = SpinePainting.GenerateData({
		ship = var_95_2,
		position = Vector3(0, 0, 0),
		parent = arg_95_0.spTF,
		effectParent = arg_95_0.spBg,
		offset = var_95_2:GetSkinConfig().shop_offset
	})

	pg.UIMgr.GetInstance():LoadingOn()

	arg_95_0.spinePainting = SpinePainting.New(var_95_5, function(arg_96_0)
		arg_96_0:SetShopHx(true)

		if arg_95_0.paintingState and arg_95_0.paintingState.id ~= arg_95_1.id then
			arg_95_0:ClearSpinePainting(false)
		end

		local var_96_0 = arg_96_0._tf:Find("shop_hx")

		arg_95_0:CheckShowShopHx(var_96_0)

		local var_96_1 = pg.SdkMgr.GetInstance():GetChannelUIDIncludeHarmony()
		local var_96_2 = arg_96_0._tf:Find("shop_hx_ch" .. var_96_1)

		arg_95_0:CheckShowShopHx(var_96_2)
		pg.UIMgr.GetInstance():LoadingOff()
		arg_95_0._paintingManager:SetOpacityPainting(arg_96_0:GetSpineTransform(), arg_95_0.spTF, PaintingFadeManager.PAINTING_TYPE.SPINE)
		arg_95_0._paintingManager:SetPaintingFadeIn(function()
			arg_96_0:UpdateGraphic()
		end)
	end)
end

function var_0_0.ClearSpinePainting(arg_98_0, arg_98_1, arg_98_2)
	if arg_98_0.spinePainting and arg_98_0.spinePainting._tf then
		local var_98_0 = arg_98_0.spinePainting

		arg_98_0.spinePainting = nil

		local function var_98_1()
			if var_98_0 then
				local var_99_0 = var_98_0._tf:Find("shop_hx")

				arg_98_0:RevertShopHx(var_99_0)
				var_98_0:Dispose()

				var_98_0 = nil

				if arg_98_2 then
					arg_98_2()

					arg_98_2 = nil
				end
			end
		end

		if arg_98_1 then
			arg_98_0._paintingManager:SetPaintingFadeOut(var_98_1)
		else
			var_98_1()
		end
	elseif arg_98_2 then
		arg_98_2()

		arg_98_2 = nil
	end
end

function var_0_0.CheckShowShopHx(arg_100_0, arg_100_1)
	if IsNil(arg_100_1) then
		return
	end

	setActive(arg_100_1, false)

	if PLATFORM_CODE ~= PLATFORM_CH then
		return
	end

	if not HXSet.isHx() then
		return
	end

	setActive(arg_100_1, true)
end

function var_0_0.RevertShopHx(arg_101_0, arg_101_1)
	if not IsNil(arg_101_1) then
		setActive(arg_101_1, false)
	end
end

function var_0_0.CheckShowShopHxForL2d(arg_102_0, arg_102_1, arg_102_2)
	if PLATFORM_CODE ~= PLATFORM_CH then
		return
	end

	if not HXSet.isHx() then
		return
	end

	local var_102_0 = 1

	arg_102_1:changeParamaterValue("shop_hx", var_102_0)
end

function var_0_0.RevertShopHxForL2d(arg_103_0, arg_103_1)
	arg_103_1:changeParamaterValue("shop_hx", 0)
end

function var_0_0.AdjustPainting(arg_104_0, arg_104_1)
	local var_104_0 = arg_104_0.paintingTF
	local var_104_1 = pg.ship_skin_newmainui_shift[arg_104_0.skinId]

	if var_104_1 then
		local var_104_2 = var_104_1.skin_shop_shift

		if arg_104_1 then
			var_104_0.anchoredPosition = Vector2(var_104_2[1] - 440, var_104_2[2] + arg_104_0.defaultPaintingPosition.y)
		else
			var_104_0.anchoredPosition = Vector2(var_104_2[1] + arg_104_0.defaultPaintingPosition.x, var_104_2[2] + arg_104_0.defaultPaintingPosition.y)
		end

		local var_104_3 = var_104_2[4]

		var_104_0.localScale = Vector3(var_104_3, var_104_3, 1)
	else
		var_104_0.anchoredPosition = Vector2(arg_104_0.defaultPaintingPosition.x, arg_104_0.defaultPaintingPosition.y)
		var_104_0.localScale = arg_104_0.defaultPaintingScale
	end
end

function var_0_0.FlushBG(arg_105_0, arg_105_1, arg_105_2)
	local var_105_0 = arg_105_0.skinId
	local var_105_1 = pg.ship_skin_template[var_105_0]
	local var_105_2

	if var_105_1.skin_type == ShipSkin.SKIN_TYPE_TB then
		var_105_2 = VirtualEducateCharShip.New(NewEducateHelper.GetSecIdBySkinId(var_105_0))
	else
		local var_105_3 = ShipGroup.getDefaultShipConfig(var_105_1.ship_group)

		var_105_2 = Ship.New({
			id = 999,
			configId = var_105_3.id,
			skin_id = var_105_0
		})
	end

	local var_105_4 = var_105_2:getShipBgPrint(true)
	local var_105_5 = pg.ship_skin_template[var_105_0].painting

	if (arg_105_0.isToggleShowBg or not checkABExist("painting/" .. var_105_5 .. "_n")) and var_105_1.bg_sp ~= "" then
		var_105_4 = var_105_1.bg_sp
	end

	local var_105_6 = var_105_2:rarity2bgPrintForGet()
	local var_105_7 = var_105_4 ~= var_105_2:rarity2bgPrintForGet()

	if var_105_7 then
		pg.DynamicBgMgr.GetInstance():LoadBg(arg_105_0, var_105_4, arg_105_0.bgs:Find("diffBg"), arg_105_0.bgs:Find("diffBg/bg"), function(arg_106_0)
			if arg_105_2 then
				arg_105_2()
			end
		end, function(arg_107_0)
			if arg_105_2 then
				arg_105_2()
			end
		end)
	else
		pg.DynamicBgMgr.GetInstance():ClearBg(arg_105_0:getUIName())

		if arg_105_2 then
			arg_105_2()
		end
	end

	setActive(arg_105_0.bgs:Find("diffBg"), var_105_7)
	setActive(arg_105_0.bgs:Find("default"), not var_105_7)
end

function var_0_0.FlushDynamicPaintingResState(arg_108_0, arg_108_1)
	if not arg_108_0.isToggleDynamic then
		return
	end

	local var_108_0 = arg_108_0:GetPaintingState(arg_108_1)
	local var_108_1 = false
	local var_108_2 = ""
	local var_108_3 = pg.ship_skin_template[arg_108_0.skinId].painting

	if var_0_2 == var_108_0 then
		var_108_1, var_108_2 = arg_108_0:ExistL2dRes(var_108_3)
	elseif var_0_3 == var_108_0 then
		var_108_1, var_108_2 = arg_108_0:ExistSpineRes(var_108_3)
	end

	setActive(arg_108_0.dynamicResToggle, not var_108_1)
	removeOnButton(arg_108_0.dynamicResToggle)

	if not var_108_1 and var_108_2 ~= "" then
		onButton(arg_108_0, arg_108_0.dynamicResToggle, function()
			arg_108_0:DownloadDynamicPainting(var_108_2, arg_108_1)
		end, SFX_PANEL)
	end
end

function var_0_0.DownloadDynamicPainting(arg_110_0, arg_110_1, arg_110_2)
	local var_110_0 = arg_110_0.skinId

	if arg_110_0.downloads[var_110_0] then
		return
	end

	local var_110_1 = SkinShopDownloadRequest.New()

	arg_110_0.downloads[var_110_0] = var_110_1

	var_110_1:Start(arg_110_1, function(arg_111_0)
		if arg_111_0 and arg_110_0.paintingState and arg_110_0.paintingState.id == arg_110_2.id then
			arg_110_0:FlushPainting(arg_110_2)
			arg_110_0:FlushDynamicPaintingResState(arg_110_2)
		end

		var_110_1:Dispose()

		arg_110_0.downloads[var_110_0] = nil
	end)
end

function var_0_0.GetPaintingState(arg_112_0, arg_112_1)
	if arg_112_0.isToggleDynamic and (arg_112_0.shipSkin:IsLive2d() or arg_112_0.shipSkin:IsLive2dPlus()) then
		return var_0_2
	elseif arg_112_0.isToggleDynamic and (arg_112_0.shipSkin:IsSpine() or arg_112_0.shipSkin:IsSpinePlus()) then
		if arg_112_0.shipSkin:getConfig("spine_use_live2d") == 1 then
			return var_0_2
		end

		return var_0_3
	else
		return var_0_1
	end
end

function var_0_0.ExistL2dRes(arg_113_0, arg_113_1)
	local var_113_0 = "live2d/" .. string.lower(arg_113_1)
	local var_113_1 = HXSet.autoHxShiftPath(var_113_0, nil, true)

	return checkABExist(var_113_1), var_113_1
end

function var_0_0.ExistSpineRes(arg_114_0, arg_114_1)
	local var_114_0 = "SpinePainting/" .. string.lower(arg_114_1)
	local var_114_1 = HXSet.autoHxShiftPath(var_114_0, nil, true)

	return checkABExist(var_114_1), var_114_1
end

function var_0_0.RecordFlag(arg_115_0, arg_115_1)
	local var_115_0 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetInt("skinShop#l2dPreViewToggle" .. var_115_0, arg_115_1 and 1 or 0)
	PlayerPrefs.Save()
	arg_115_0:emit(LatestSkinShopMediator.ON_RECORD_ANIM_PREVIEW_BTN, arg_115_1)
end

function var_0_0.FlushPrice(arg_116_0, arg_116_1)
	local var_116_0 = arg_116_1:getConfig("genre") == ShopArgs.SkinShopTimeLimit
	local var_116_1 = arg_116_1.type == Goods.TYPE_ACTIVITY or arg_116_1.type == Goods.TYPE_ACTIVITY_EXTRA

	if var_116_0 then
		if arg_116_0.mode == NewSkinShopScene.MODE_EXPERIENCE_FOR_ITEM then
			arg_116_0:UpdateExperiencePrice4Item(arg_116_1)
		else
			arg_116_0:UpdateExperiencePrice(arg_116_1)
		end
	elseif arg_116_0.isPreviewFurniture then
		arg_116_0:UpdateFurniturePrice(arg_116_1)
	elseif var_116_1 then
		-- block empty
	else
		arg_116_0:UpdateCommodityPrice(arg_116_1)
	end

	local var_116_2 = arg_116_1.type == Goods.TYPE_SKIN

	setActive(arg_116_0.price:Find("timeLimit"), var_116_0 and not var_116_1)
	setActive(arg_116_0.price:Find("normal/consume"), var_116_2 and not var_116_0 and not var_116_1)
end

function var_0_0.UpdateExperiencePrice4Item(arg_117_0, arg_117_1)
	local var_117_0 = arg_117_1:getConfig("resource_num")
	local var_117_1 = getProxy(BagProxy):GetSkinExperienceItems()
	local var_117_2 = _.detect(var_117_1, function(arg_118_0)
		return arg_118_0:CanUseForShop(arg_117_1.id)
	end)
	local var_117_3 = var_117_2 and var_117_2.count or 0
	local var_117_4 = (var_117_3 < var_117_0 and "<color=" .. COLOR_RED .. ">" or "") .. var_117_3 .. (var_117_3 < var_117_0 and "</color>" or "")

	setText(arg_117_0.price:Find("timeLimit/consume/Text"), var_117_4 .. "/" .. var_117_0)
end

function var_0_0.UpdateExperiencePrice(arg_119_0, arg_119_1)
	local var_119_0 = arg_119_1:getConfig("resource_num")
	local var_119_1 = getProxy(PlayerProxy):getRawData():getSkinTicket()
	local var_119_2 = (var_119_1 < var_119_0 and "<color=" .. COLOR_RED .. ">" or "") .. var_119_1 .. (var_119_1 < var_119_0 and "</color>" or "")

	setText(arg_119_0.price:Find("timeLimit/consume/Text"), var_119_2 .. "/" .. var_119_0)
end

function var_0_0.UpdateCommodityPrice(arg_120_0, arg_120_1)
	local var_120_0 = arg_120_1:GetPrice()
	local var_120_1 = arg_120_1:getConfig("resource_num")
	local var_120_2 = arg_120_0:GetObtainBtnState(arg_120_1)

	setActive(arg_120_0.uiLowerPriceTf, var_120_2 == var_0_7)
	setText(arg_120_0.price:Find("normal/consume/Text"), var_120_0)
	setText(arg_120_0.price:Find("normal/consume/originalprice/Text"), var_120_1)
	setActive(arg_120_0.price:Find("normal/consume/originalprice"), var_120_0 ~= var_120_1)
end

function var_0_0.UpdateFurniturePrice(arg_121_0, arg_121_1)
	local var_121_0 = Goods.Id2FurnitureId(arg_121_1.id)
	local var_121_1 = Furniture.New({
		id = var_121_0
	})
	local var_121_2 = var_121_1:getConfig("gem_price")

	setText(arg_121_0.price:Find("normal/consume/originalprice/Text"), var_121_2)

	local var_121_3 = var_121_1:getPrice(PlayerConst.ResDiamond)

	setText(arg_121_0.price:Find("normal/consume/Text"), var_121_3)
	setActive(arg_121_0.price:Find("normal/consume/originalprice"), var_121_2 ~= var_121_3)
end

local function var_0_26(arg_122_0, arg_122_1)
	if arg_122_0 == var_0_6 or arg_122_0 == var_0_9 or arg_122_0 == var_0_8 then
		return false
	end

	local var_122_0 = arg_122_1:getSkinId()

	return getProxy(ShopsProxy):CanPurchasedByCharge(var_122_0)
end

function var_0_0.UpdateChargeView(arg_123_0, arg_123_1, arg_123_2, arg_123_3)
	local var_123_0 = arg_123_1 == var_0_4
	local var_123_1 = arg_123_0.btnsList[2]

	setActive(var_123_1:Find("buy_charge"), not var_123_0)

	local var_123_2 = pg.pay_data_display[arg_123_3]

	assert(var_123_2, "pay_data_display>>>>>>>>>>>>>" .. arg_123_3)

	local var_123_3 = GetMoneySymbol() .. GetChargePrice(var_123_2.money)

	setText(arg_123_0.btnsList[2]:Find("buy_charge/value"), var_123_3)

	local var_123_4 = var_123_1.parent:Find("consume")
	local var_123_5 = var_123_1.parent:Find("rmb")

	setText(var_123_5:Find("Text"), var_123_3)
	setActive(var_123_5:Find("originalprice"), var_123_2.cash_show > var_123_2.money)
	setText(var_123_5:Find("originalprice/Text"), GetChargePrice(var_123_2.cash_show))

	local var_123_6 = arg_123_2:GetPrice()
	local var_123_7 = arg_123_2:getConfig("resource_num")

	setActive(var_123_4:Find("originalprice"), var_123_6 ~= var_123_7)
	setText(var_123_4:Find("Text"), var_123_6)
	setText(var_123_4:Find("originalprice/Text"), var_123_7)
end

function var_0_0.FlushObtainBtn(arg_124_0, arg_124_1)
	local var_124_0 = arg_124_0:GetObtainBtnState(arg_124_1)
	local var_124_1 = var_0_20(var_124_0)
	local var_124_2, var_124_3 = var_0_26(var_124_0, arg_124_1)

	setActive(arg_124_0.btnsList[1].parent, not var_124_2)
	setActive(arg_124_0.btnsList[2].parent, var_124_2)

	local var_124_4 = var_124_2 and arg_124_0.btnsList[2] or arg_124_0.btnsList[1]

	for iter_124_0 = 0, var_124_4.childCount - 1 do
		local var_124_5 = var_124_4:GetChild(iter_124_0)

		setActive(var_124_5, var_124_5.name == var_124_1)
	end

	if var_124_2 then
		arg_124_0:UpdateChargeView(var_124_0, arg_124_1, var_124_3)
	end

	setActive(arg_124_0.price:Find("btn_charge"), var_124_2 and var_124_0 ~= var_0_4)
	setActive(arg_124_0.price:Find("btn/item"), var_124_0 == var_0_11)
	setActive(arg_124_0.price:Find("btn/tag"), var_124_0 == var_0_11)

	if var_124_0 == var_0_11 then
		arg_124_0:FlushGift(arg_124_1)
	end

	onButton(arg_124_0, arg_124_0.price:Find("btn_charge"), function()
		if not var_124_2 then
			return
		end

		arg_124_0:OpenChargePanel(var_124_3)
	end, SFX_PANEL)
	onButton(arg_124_0, arg_124_0.price:Find("btn"), function()
		local var_126_0 = {}
		local var_126_1 = SkinCouponActivity.StaticEncoreActTip(arg_124_1.id)

		if tobool(var_126_1) then
			table.insert(var_126_0, function(arg_127_0)
				pg.MsgboxMgr.GetInstance():ShowMsgBox({
					content = i18n("SkinDiscount_Hint"),
					onYes = function()
						if var_126_1 and not var_126_1:isEnd() then
							arg_124_0:emit(LatestSkinShopMediator.OPEN_ACTIVITY, var_126_1.id)
						end
					end,
					onNo = arg_127_0
				})
			end)
		end

		if arg_124_1:getConfig("genre") == ShopArgs.SkinShop and not arg_124_1:IsItemDiscountType() and #SkinCouponActivity.GetOvercountEncoreActs(arg_124_1.id) > 0 then
			table.insert(var_126_0, function(arg_129_0)
				pg.MsgboxMgr.GetInstance():ShowMsgBox({
					content = i18n("SkinDiscount_Last_Coupon"),
					onYes = arg_129_0
				})
			end)
		end

		seriesAsync(var_126_0, function()
			if var_124_0 == var_0_12 and (arg_124_1:isDisCount() and arg_124_1:IsItemDiscountType() or arg_124_1:CanUseVoucherType() or arg_124_1:ExistExclusiveDiscountItem()) then
				pg.MsgboxMgr.GetInstance():ShowMsgBox({
					content = i18n("shop_new_cannot_use_coupon"),
					onYes = function()
						arg_124_0.purchaseView:ExecuteAction("Show", arg_124_1)
					end
				})
			elseif var_124_0 == var_0_5 or var_124_0 == var_0_7 or var_124_0 == var_0_11 or var_124_0 == var_0_12 then
				arg_124_0.purchaseView:ExecuteAction("Show", arg_124_1)
			else
				arg_124_0:OnClickBtn(var_124_0, arg_124_1)
			end
		end)
	end, SFX_PANEL)
end

function var_0_0.OpenChargePanel(arg_132_0, arg_132_1)
	local var_132_0 = Goods.Create({
		shop_id = arg_132_1
	}, Goods.TYPE_CHARGE)

	if ChargeConst.isNeedSetBirth() then
		arg_132_0:emit(LatestSkinShopMediator.OPEN_CHARGE_BIRTHDAY)
	else
		pg.m02:sendNotification(GAME.CHARGE_OPERATION, {
			shopId = var_132_0.id
		})
	end
end

function var_0_0.GetObtainBtnState(arg_133_0, arg_133_1)
	if arg_133_1:getConfig("genre") == ShopArgs.SkinShopTimeLimit then
		return var_0_9
	elseif arg_133_0.isPreviewFurniture then
		if getProxy(DormProxy):getRawData():HasFurniture(Goods.Id2FurnitureId(arg_133_1.id)) then
			return var_0_4
		else
			return var_0_8
		end
	elseif arg_133_1.type == Goods.TYPE_ACTIVITY or arg_133_1.type == Goods.TYPE_ACTIVITY_EXTRA then
		return var_0_6
	elseif arg_133_1.buyCount > 0 then
		return var_0_4
	elseif arg_133_1:isShopDiscount() then
		return var_0_12
	elseif arg_133_1:isDisCount() and arg_133_1:IsItemDiscountType() then
		return var_0_7
	elseif arg_133_1:CanUseVoucherType() or arg_133_1:ExistExclusiveDiscountItem() or arg_133_1:ExistMeshImageSkinExchangeItem() then
		return var_0_10
	elseif #arg_133_1:GetGiftList() > 0 then
		return var_0_11
	else
		return var_0_5
	end
end

function var_0_0.FlushGift(arg_134_0, arg_134_1)
	local var_134_0 = arg_134_1:GetGiftList()[1]

	updateDrop(arg_134_0.price:Find("btn/item/mask/item"), {
		type = var_134_0.type,
		id = var_134_0.id,
		count = var_134_0.count
	})
end

function var_0_0.OnClickBtn(arg_135_0, arg_135_1, arg_135_2)
	if arg_135_1 == var_0_5 or arg_135_1 == var_0_7 or arg_135_1 == var_0_11 or arg_135_1 == var_0_12 then
		arg_135_0:OnPurchase(arg_135_2)
	elseif arg_135_1 == var_0_10 then
		arg_135_0:OnItemPurchase(arg_135_2)
	elseif arg_135_1 == var_0_6 then
		arg_135_0:OnActivity(arg_135_2)
	elseif arg_135_1 == var_0_8 then
		arg_135_0:OnBackyard(arg_135_2)
	elseif arg_135_1 == var_0_9 then
		if arg_135_0.mode == NewSkinShopScene.MODE_EXPERIENCE_FOR_ITEM then
			arg_135_0:OnExperience4Item(arg_135_2)
		else
			arg_135_0:OnExperience(arg_135_2)
		end
	end
end

function var_0_0.FlushGifgPackBtn(arg_136_0, arg_136_1)
	local var_136_0 = false
	local var_136_1
	local var_136_2
	local var_136_3

	for iter_136_0, iter_136_1 in pairs(arg_136_0.giftSkinCommodities) do
		for iter_136_2, iter_136_3 in ipairs(iter_136_1) do
			if iter_136_3.id == arg_136_1.id then
				var_136_0 = true

				break
			end
		end

		if var_136_0 then
			var_136_1 = arg_136_0.giftPackCommodities[iter_136_0]
			var_136_2 = arg_136_0.giftSkinCommodities[iter_136_0]
			var_136_3 = arg_136_0.giftSkinProbabilitys[iter_136_0]

			break
		end
	end

	if var_136_0 then
		setText(arg_136_0.giftPackBtn:Find("title"), i18n("skinshop_on_sale_tip_2"))
		onButton(arg_136_0, arg_136_0.giftPackBtn, function()
			if not var_136_1:isChargeType() then
				return
			end

			local var_137_0 = var_136_1:GetSkinProbability()
			local var_137_1 = getProxy(ShipSkinProxy):GetProbabilitySkins(var_137_0)

			if #var_137_0 <= 0 or #var_137_0 ~= #var_137_1 then
				arg_136_0:emit(LatestSkinShopMediator.OPEN_SCENE, {
					SCENE.CHARGE,
					{
						wrap = ChargeScene.TYPE_PICK
					}
				})
			else
				arg_136_0:emit(LatestSkinShopMediator.OPEN_GIFT_PACK_LAYER, var_136_1, var_136_2, var_136_3)
			end
		end, SFX_PANEL)
	else
		var_136_0 = getProxy(ActivityProxy):GetFakeGiftPackActivity(arg_136_1)

		if var_136_0 then
			setText(arg_136_0.giftPackBtn:Find("title"), i18n("skinshop_on_sale_tip"))
			onButton(arg_136_0, arg_136_0.giftPackBtn, function()
				arg_136_0:emit(LatestSkinShopMediator.OPEN_GIFT_ACT_LAYER, var_136_0.id)
			end, SFX_PANEL)
		end
	end

	setActive(arg_136_0.giftPackBtn, var_136_0)
end

function var_0_0.SetGiftPackLayer(arg_139_0)
	return
end

function var_0_0.OnPurchase(arg_140_0, arg_140_1)
	if arg_140_1.type ~= Goods.TYPE_SKIN then
		return
	end

	if arg_140_1:isShopDiscount() then
		arg_140_0:emit(LatestSkinShopMediator.ON_SHOPPING, arg_140_1.id, 1)
	elseif arg_140_1:isDisCount() and arg_140_1:IsItemDiscountType() then
		arg_140_0:emit(LatestSkinShopMediator.ON_SHOPPING_BY_ACT, arg_140_1.id, 1)
	else
		arg_140_0:emit(LatestSkinShopMediator.ON_SHOPPING, arg_140_1.id, 1)
	end
end

function var_0_0.OnItemPurchase(arg_141_0, arg_141_1)
	if arg_141_1.type ~= Goods.TYPE_SKIN then
		return
	end

	local var_141_0 = arg_141_1:GetVoucherIdList()
	local var_141_1 = getProxy(BagProxy):GetExclusiveDiscountItem4Shop(arg_141_1.id)
	local var_141_2 = arg_141_1:GetMeshImageSkinExchangeItems()

	if #var_141_0 <= 0 and #var_141_1 <= 0 and #var_141_2 <= 0 then
		return
	end

	local var_141_3 = {}

	for iter_141_0, iter_141_1 in ipairs(var_141_0) do
		table.insert(var_141_3, iter_141_1)
	end

	for iter_141_2, iter_141_3 in ipairs(var_141_1) do
		table.insert(var_141_3, iter_141_3.id)
	end

	local var_141_4 = {}

	for iter_141_4, iter_141_5 in ipairs(var_141_2) do
		table.insert(var_141_4, iter_141_5.id)
	end

	local var_141_5 = arg_141_0.skinId
	local var_141_6 = pg.ship_skin_template[var_141_5]
	local var_141_7 = SwitchSpecialChar(var_141_6.name, true)

	arg_141_0:ShowVoucherMsgBox(var_141_3, var_141_4, var_141_5, var_141_7, arg_141_1)
end

function var_0_0.ShowVoucherMsgBox(arg_142_0, arg_142_1, arg_142_2, arg_142_3, arg_142_4, arg_142_5)
	if #arg_142_1 <= 0 and #arg_142_2 <= 0 then
		return
	end

	local var_142_0 = {
		itemList = arg_142_1,
		meshImageItemList = arg_142_2,
		skinId = arg_142_3,
		skinName = arg_142_4,
		price = arg_142_5:GetPrice(),
		onYes = function(arg_143_0)
			if arg_143_0 then
				if Item.New({
					id = arg_143_0
				}):IsMeshImageSkinExchangeType() then
					arg_142_0:emit(LatestSkinShopMediator.ON_ITEM_PURCHASE_4_MESHIMAGE, arg_143_0, arg_142_3, arg_142_5.id)
				else
					arg_142_0:emit(LatestSkinShopMediator.ON_ITEM_PURCHASE, arg_143_0, arg_142_5.id)
				end
			else
				arg_142_0:emit(LatestSkinShopMediator.ON_SHOPPING, arg_142_5.id, 1)
			end
		end
	}

	if #arg_142_1 > 0 and #arg_142_2 > 0 then
		arg_142_0.voucherMulOpMsgBox:ExecuteAction("Show", var_142_0)
	else
		arg_142_0.voucherMsgBox:ExecuteAction("Show", var_142_0)
	end
end

function var_0_0.OnActivity(arg_144_0, arg_144_1)
	local var_144_0 = arg_144_1:getConfig("time")
	local var_144_1 = arg_144_1:getConfig("activity")
	local var_144_2 = getProxy(ActivityProxy):getActivityById(var_144_1)

	if var_144_1 == 0 and pg.TimeMgr.GetInstance():inTime(var_144_0) or var_144_2 and not var_144_2:isEnd() then
		if arg_144_1.type == Goods.TYPE_ACTIVITY then
			arg_144_0:emit(LatestSkinShopMediator.GO_SHOPS_LAYER, arg_144_1:getConfig("activity"))
		elseif arg_144_1.type == Goods.TYPE_ACTIVITY_EXTRA then
			local var_144_3 = arg_144_1:getConfig("scene")

			if var_144_3 and #var_144_3 > 0 then
				arg_144_0:emit(LatestSkinShopMediator.OPEN_SCENE, var_144_3)
			else
				arg_144_0:emit(LatestSkinShopMediator.OPEN_ACTIVITY, var_144_1)
			end
		end
	else
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_not_start"))
	end
end

function var_0_0.OnBackyard(arg_145_0, arg_145_1)
	if not pg.SystemOpenMgr.GetInstance():isOpenSystem(getProxy(PlayerProxy):getRawData().level, "BackYardMediator") then
		local var_145_0 = pg.open_systems_limited[1]

		pg.TipsMgr.GetInstance():ShowTips(i18n("no_open_system_tip", var_145_0.name, var_145_0.level))

		return
	end

	arg_145_0:emit(LatestSkinShopMediator.ON_BACKYARD_SHOP)
end

function var_0_0.OnExperience(arg_146_0, arg_146_1)
	local var_146_0 = arg_146_0.skinId
	local var_146_1 = getProxy(ShipSkinProxy):getSkinById(var_146_0)

	if var_146_1 and not var_146_1:isExpireType() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("already_have_the_skin"))

		return
	end

	local var_146_2 = arg_146_1:getConfig("resource_num")
	local var_146_3 = arg_146_1:getConfig("time_second") * var_146_2
	local var_146_4, var_146_5, var_146_6, var_146_7 = pg.TimeMgr.GetInstance():parseTimeFrom(var_146_3)
	local var_146_8 = pg.ship_skin_template[arg_146_0.skinId].name

	pg.MsgboxMgr.GetInstance():ShowMsgBox({
		content = i18n("exchange_limit_skin_tip", var_146_2, var_146_8, var_146_4, var_146_5),
		onYes = function()
			if getProxy(PlayerProxy):getRawData():getSkinTicket() < var_146_2 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_item_1"))

				return
			end

			arg_146_0:emit(LatestSkinShopMediator.ON_SHOPPING, arg_146_1.id, 1)
		end
	})
end

function var_0_0.OnExperience4Item(arg_148_0, arg_148_1)
	local var_148_0 = arg_148_0.skinId
	local var_148_1 = getProxy(ShipSkinProxy):getSkinById(var_148_0)

	if var_148_1 and not var_148_1:isExpireType() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("already_have_the_skin"))

		return
	end

	local var_148_2 = arg_148_1:getConfig("resource_num")
	local var_148_3 = arg_148_1:getConfig("time_second") * var_148_2
	local var_148_4, var_148_5, var_148_6, var_148_7 = pg.TimeMgr.GetInstance():parseTimeFrom(var_148_3)
	local var_148_8 = pg.ship_skin_template[arg_148_0.skinId].name
	local var_148_9 = getProxy(BagProxy):GetSkinExperienceItems()
	local var_148_10 = _.detect(var_148_9, function(arg_149_0)
		return arg_149_0:CanUseForShop(arg_148_1.id)
	end)

	pg.MsgboxMgr.GetInstance():ShowMsgBox({
		content = i18n("exchange_limit_skin_tip", var_148_2, var_148_8, var_148_4, var_148_5),
		onYes = function()
			if not var_148_10 or var_148_10.count < var_148_2 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_item_1"))

				return
			end

			arg_148_0:emit(LatestSkinShopMediator.ON_ITEM_EXPERIENCE, var_148_10.id, arg_148_1.id, 1)
		end
	})
end

function var_0_0.OnOpenSkinCouponMultiMsgBox(arg_151_0, arg_151_1)
	arg_151_0.skinCouponMultiMsgBox = arg_151_0.skinCouponMultiMsgBox or SkinCouponMultiMsgBox.New(pg.UIMgr.GetInstance().OverlayMain, arg_151_0)
	arg_151_1 = arg_151_1 or {}
	arg_151_1.commodityID = arg_151_0.selectedId

	arg_151_0.skinCouponMultiMsgBox:ExecuteAction("Show", arg_151_1)
end

function var_0_0.SetFilterPanel(arg_152_0)
	local var_152_0 = arg_152_0.filterContent:Find("own/options")
	local var_152_1 = arg_152_0.filterContent:Find("type/options")
	local var_152_2 = arg_152_0.filterContent:Find("shipHave/options")
	local var_152_3 = arg_152_0.filterContent:Find("camp/options")
	local var_152_4 = arg_152_0.filterContent:Find("rarity/options")
	local var_152_5 = arg_152_0.filterContent:Find("shipType/options")
	local var_152_6 = arg_152_0.filterContent:Find("themeType/options")
	local var_152_7 = arg_152_0.filterContent:Find("tag/options")

	arg_152_0:SetOptionList(var_152_3, ShipIndexConst.CampNames, true)
	arg_152_0:SetOptionList(var_152_4, ShipIndexConst.RarityNames, true)
	arg_152_0:SetOptionList(var_152_5, ShipIndexConst.TypeNames, true)
	arg_152_0:SetOptionList(var_152_6, arg_152_0.classifyNames)
	arg_152_0:SetSingleOptions(var_152_0, "ownType")
	arg_152_0:SetMultiOptions(var_152_1, "typeType")
	arg_152_0:SetSingleOptions(var_152_2, "shipHaveType")
	arg_152_0:SetMultiOptions(var_152_3, "campType")
	arg_152_0:SetMultiOptions(var_152_4, "rarityType")
	arg_152_0:SetMultiOptions(var_152_5, "shipType")
	arg_152_0:SetMultiOptions(var_152_6, "themeType")
	arg_152_0:SetMultiOptions(var_152_7, "tagType")
	arg_152_0:HideEmptyOptions()
	onButton(arg_152_0, arg_152_0.filterUI:Find("bg"), function()
		for iter_153_0, iter_153_1 in pairs(arg_152_0.filterValues) do
			arg_152_0.filterValuesTemp[iter_153_0] = Clone(arg_152_0.filterValues[iter_153_0])
		end

		setActive(arg_152_0.filterUI, false)
	end, SFX_PANEL)
	onButton(arg_152_0, arg_152_0.filterUI:Find("panelMask/panel/closeBtn"), function()
		for iter_154_0, iter_154_1 in pairs(arg_152_0.filterValues) do
			arg_152_0.filterValuesTemp[iter_154_0] = Clone(arg_152_0.filterValues[iter_154_0])
		end

		setActive(arg_152_0.filterUI, false)
	end, SFX_PANEL)
	onButton(arg_152_0, arg_152_0.filterUI:Find("panelMask/panel/bottom/ok"), function()
		for iter_155_0, iter_155_1 in pairs(arg_152_0.filterValues) do
			arg_152_0.filterValues[iter_155_0] = Clone(arg_152_0.filterValuesTemp[iter_155_0])
		end

		setActive(arg_152_0.filterUI, false)
		arg_152_0:Refresh(true)
	end, SFX_PANEL)
end

function var_0_0.OpenFilterPanel(arg_156_0)
	setActive(arg_156_0.filterUI, true)

	local var_156_0 = arg_156_0.filterContent:Find("own/options")
	local var_156_1 = arg_156_0.filterContent:Find("type/options")
	local var_156_2 = arg_156_0.filterContent:Find("shipHave/options")
	local var_156_3 = arg_156_0.filterContent:Find("camp/options")
	local var_156_4 = arg_156_0.filterContent:Find("rarity/options")
	local var_156_5 = arg_156_0.filterContent:Find("shipType/options")
	local var_156_6 = arg_156_0.filterContent:Find("themeType/options")
	local var_156_7 = arg_156_0.filterContent:Find("tag/options")

	arg_156_0:SetSingleOptions(var_156_0, "ownType", true)
	arg_156_0:SetMultiOptions(var_156_1, "typeType", true)
	arg_156_0:SetSingleOptions(var_156_2, "shipHaveType", true)
	arg_156_0:SetMultiOptions(var_156_3, "campType", true)
	arg_156_0:SetMultiOptions(var_156_4, "rarityType", true)
	arg_156_0:SetMultiOptions(var_156_5, "shipType", true)
	arg_156_0:SetMultiOptions(var_156_6, "themeType", true)
	arg_156_0:SetMultiOptions(var_156_7, "tagType", true)
end

function var_0_0.SetOptionList(arg_157_0, arg_157_1, arg_157_2, arg_157_3)
	local var_157_0 = UIItemList.New(arg_157_1, arg_157_1:GetChild(0))

	var_157_0:make(function(arg_158_0, arg_158_1, arg_158_2)
		if arg_158_0 == UIItemList.EventUpdate then
			local var_158_0 = arg_157_2[arg_158_1 + 1]

			if arg_157_3 then
				var_158_0 = i18n(var_158_0)
			end

			arg_158_2.name = arg_158_1

			setScrollText(arg_158_2:Find("mask/Text"), var_158_0)
		end
	end)
	var_157_0:align(#arg_157_2)
end

function var_0_0.SetSingleOptions(arg_159_0, arg_159_1, arg_159_2, arg_159_3)
	for iter_159_0 = 0, arg_159_1.childCount - 1 do
		local var_159_0 = arg_159_1:GetChild(iter_159_0)

		arg_159_0:SetOptionSelect(arg_159_1:GetChild(iter_159_0), iter_159_0 == arg_159_0.filterValuesTemp[arg_159_2])

		if not arg_159_3 then
			onButton(arg_159_0, var_159_0, function()
				arg_159_0.filterValuesTemp[arg_159_2] = iter_159_0

				for iter_160_0 = 0, arg_159_1.childCount - 1 do
					arg_159_0:SetOptionSelect(arg_159_1:GetChild(iter_160_0), iter_160_0 == iter_159_0)
				end
			end, SFX_PANEL)
		end
	end
end

function var_0_0.SetMultiOptions(arg_161_0, arg_161_1, arg_161_2, arg_161_3)
	for iter_161_0 = 0, arg_161_1.childCount - 1 do
		local var_161_0 = arg_161_1:GetChild(iter_161_0)

		arg_161_0:SetOptionSelect(arg_161_1:GetChild(iter_161_0), table.contains(arg_161_0.filterValuesTemp[arg_161_2], iter_161_0))

		if not arg_161_3 then
			onButton(arg_161_0, var_161_0, function()
				if iter_161_0 == 0 then
					arg_161_0.filterValuesTemp[arg_161_2] = {
						0
					}

					for iter_162_0 = 0, arg_161_1.childCount - 1 do
						arg_161_0:SetOptionSelect(arg_161_1:GetChild(iter_162_0), iter_162_0 == 0)
					end
				else
					table.removebyvalue(arg_161_0.filterValuesTemp[arg_161_2], 0)

					if table.contains(arg_161_0.filterValuesTemp[arg_161_2], iter_161_0) then
						table.removebyvalue(arg_161_0.filterValuesTemp[arg_161_2], iter_161_0)
					else
						table.insert(arg_161_0.filterValuesTemp[arg_161_2], iter_161_0)
					end

					local var_162_0 = true

					for iter_162_1 = 1, arg_161_1.childCount - 1 do
						if not table.contains(arg_161_0.filterValuesTemp[arg_161_2], iter_162_1) and arg_161_1:GetChild(iter_162_1).gameObject.activeSelf then
							var_162_0 = false

							break
						end
					end

					if #arg_161_0.filterValuesTemp[arg_161_2] == 0 then
						var_162_0 = true
					end

					if var_162_0 and arg_161_2 ~= "tagType" then
						arg_161_0.filterValuesTemp[arg_161_2] = {
							0
						}
					end

					for iter_162_2 = 0, arg_161_1.childCount - 1 do
						arg_161_0:SetOptionSelect(arg_161_1:GetChild(iter_162_2), table.contains(arg_161_0.filterValuesTemp[arg_161_2], iter_162_2))
					end
				end
			end, SFX_PANEL)
		end
	end
end

function var_0_0.SetOptionSelect(arg_163_0, arg_163_1, arg_163_2)
	setActive(arg_163_1:Find("selectedFrame"), arg_163_2)

	local var_163_0

	if IsNil(arg_163_1:Find("Text")) then
		var_163_0 = arg_163_1:Find("mask/Text"):GetComponent(typeof(Text))
	else
		var_163_0 = arg_163_1:Find("Text"):GetComponent(typeof(Text))
	end

	if arg_163_2 then
		var_163_0.color = Color.New(1, 1, 1, 1)
	else
		var_163_0.color = Color.New(0, 0, 0, 0.5)
	end
end

function var_0_0.HideEmptyOptions(arg_164_0, arg_164_1, arg_164_2)
	local var_164_0 = {
		typeType = {
			0
		},
		shipHaveType = {
			0
		},
		campType = {
			0
		},
		rarityType = {
			0
		},
		shipType = {
			0
		},
		tagType = {
			0
		}
	}

	for iter_164_0, iter_164_1 in ipairs(arg_164_0.commodities) do
		local var_164_1 = iter_164_1:getSkinId()
		local var_164_2 = ShipSkin.New({
			id = var_164_1
		})
		local var_164_3 = arg_164_0:GetSkinType(var_164_2)

		for iter_164_2, iter_164_3 in ipairs(var_164_3) do
			if not table.keyof(var_164_0.typeType, iter_164_3) then
				table.insert(var_164_0.typeType, iter_164_3)
			end
		end

		local var_164_4 = arg_164_0:GetShipHave(var_164_2)

		if not table.keyof(var_164_0.shipHaveType, var_164_4) then
			table.insert(var_164_0.shipHaveType, var_164_4)
		end

		local var_164_5 = arg_164_0:GetCampType(var_164_2)

		if not table.keyof(var_164_0.campType, var_164_5) then
			table.insert(var_164_0.campType, var_164_5)
		end

		local var_164_6 = arg_164_0:GetRarityType(var_164_2)

		if not table.keyof(var_164_0.rarityType, var_164_6) then
			table.insert(var_164_0.rarityType, var_164_6)
		end

		local var_164_7 = arg_164_0:GetShipType(var_164_2)

		if not table.keyof(var_164_0.shipType, var_164_7) then
			table.insert(var_164_0.shipType, var_164_7)
		end

		local var_164_8 = arg_164_0:GetTagType(iter_164_1)

		if not table.keyof(var_164_0.tagType, var_164_8) then
			table.insert(var_164_0.tagType, var_164_8)
		end
	end

	for iter_164_4, iter_164_5 in pairs(var_164_0) do
		table.sort(iter_164_5, function(arg_165_0, arg_165_1)
			return arg_165_0 < arg_165_1
		end)
	end

	for iter_164_6 = 1, arg_164_0.uiTypeOptions.childCount - 1 do
		setActive(arg_164_0.uiTypeOptions:GetChild(iter_164_6), table.contains(var_164_0.typeType, iter_164_6))
	end

	for iter_164_7 = 1, arg_164_0.uiShipHaveOptions.childCount - 1 do
		setActive(arg_164_0.uiShipHaveOptions:GetChild(iter_164_7), table.contains(var_164_0.shipHaveType, iter_164_7))
	end

	for iter_164_8 = 1, arg_164_0.uiCampOptions.childCount - 1 do
		setActive(arg_164_0.uiCampOptions:GetChild(iter_164_8), table.contains(var_164_0.campType, iter_164_8))
	end

	for iter_164_9 = 1, arg_164_0.uiRrarityOptions.childCount - 1 do
		setActive(arg_164_0.uiRrarityOptions:GetChild(iter_164_9), table.contains(var_164_0.rarityType, iter_164_9))
	end

	for iter_164_10 = 1, arg_164_0.uiShipTypeOptions.childCount - 1 do
		setActive(arg_164_0.uiShipTypeOptions:GetChild(iter_164_10), table.contains(var_164_0.shipType, iter_164_10))
	end

	for iter_164_11 = 1, arg_164_0.uiTagTypeOptions.childCount - 1 do
		setActive(arg_164_0.uiTagTypeOptions:GetChild(iter_164_11), table.contains(var_164_0.tagType, iter_164_11))
	end
end

function var_0_0.GetSkinType(arg_166_0, arg_166_1)
	local var_166_0 = {}

	if arg_166_1:IsLive2d() or arg_166_1:IsLive2dPlus() then
		table.insert(var_166_0, 1)
	end

	if not arg_166_1:IsLive2d() and not arg_166_1:IsLive2dPlus() and not arg_166_1:IsSpine() and not arg_166_1:IsSpinePlus() then
		table.insert(var_166_0, 2)
	end

	if arg_166_1:IsSpine() or arg_166_1:IsSpinePlus() then
		table.insert(var_166_0, 3)
	end

	if arg_166_1:IsBG() then
		table.insert(var_166_0, 4)
	end

	if arg_166_1:IsDbg() then
		table.insert(var_166_0, 5)
	end

	if arg_166_1:isBgm() then
		table.insert(var_166_0, 6)
	end

	return var_166_0
end

function var_0_0.GetShipHave(arg_167_0, arg_167_1)
	if arg_167_1:CantUse() then
		return 2
	else
		return 1
	end
end

function var_0_0.GetCampType(arg_168_0, arg_168_1)
	local var_168_0 = arg_168_1:GetDefaultShipConfig()

	if not var_168_0 then
		return 0
	end

	local var_168_1 = arg_168_0:ToVShip(var_168_0):getNation()
	local var_168_2 = ShipIndexCfg.camp

	for iter_168_0, iter_168_1 in ipairs(var_168_2) do
		for iter_168_2, iter_168_3 in ipairs(iter_168_1.types) do
			if iter_168_3 == Nation.LINK then
				if var_168_1 >= Nation.LINK then
					return iter_168_0 - 1
				end
			elseif var_168_1 == iter_168_3 then
				return iter_168_0 - 1
			end
		end
	end

	return 0
end

function var_0_0.GetRarityType(arg_169_0, arg_169_1)
	local var_169_0 = arg_169_1:GetDefaultShipConfig()

	if not var_169_0 then
		return 0
	end

	local var_169_1 = arg_169_0:ToVShip(var_169_0):getRarity()
	local var_169_2 = ShipIndexCfg.rarity

	for iter_169_0, iter_169_1 in ipairs(var_169_2) do
		if table.contains(iter_169_1.types, var_169_1) then
			return iter_169_0 - 1
		end
	end

	return 0
end

function var_0_0.GetShipType(arg_170_0, arg_170_1)
	local var_170_0 = arg_170_1:GetDefaultShipConfig()

	if not var_170_0 then
		return 0
	end

	local var_170_1 = arg_170_0:ToVShip(var_170_0):getShipType()
	local var_170_2 = ShipIndexCfg.type

	for iter_170_0, iter_170_1 in ipairs(var_170_2) do
		for iter_170_2, iter_170_3 in pairs(iter_170_1) do
			if table.keyof(iter_170_3, var_170_1) then
				return iter_170_0 - 1
			end
		end
	end

	return 0
end

function var_0_0.GetTagType(arg_171_0, arg_171_1)
	local var_171_0 = table.contains(arg_171_0.returnSkins, arg_171_1.id)
	local var_171_1 = NewShopSkinCard.GetTagId(arg_171_1, var_171_0)

	if var_171_1 > 0 then
		return var_171_1
	else
		return 0
	end
end

function var_0_0.GetSkinClassify(arg_172_0)
	arg_172_0.classifyIds = {}
	arg_172_0.classifyNames = {}

	local var_172_0 = {}
	local var_172_1 = {}

	for iter_172_0, iter_172_1 in ipairs(arg_172_0.commodities) do
		local var_172_2 = arg_172_0:GetShopTypeIdBySkinId(iter_172_1:getSkinId())
		local var_172_3 = var_172_2 == 0 and var_0_17 or var_172_2

		var_172_1[var_172_3] = (var_172_1[var_172_3] or 0) + 1
	end

	local var_172_4 = {}

	for iter_172_2, iter_172_3 in ipairs(arg_172_0.returnSkins) do
		var_172_4[iter_172_3] = true
	end

	if underscore.any(arg_172_0.commodities, function(arg_173_0)
		return var_172_4[arg_173_0.id]
	end) then
		table.insert(var_172_0, var_0_15)
	end

	for iter_172_4, iter_172_5 in ipairs(pg.skin_page_template.all) do
		if iter_172_5 ~= var_0_18 and iter_172_5 ~= var_0_19 and (var_172_1[iter_172_5] or 0) > 0 then
			table.insert(var_172_0, iter_172_5)
		end
	end

	if arg_172_0.mode == var_0_0.MODE_EXPERIENCE then
		table.insert(var_172_0, 1, var_0_14)
	end

	if arg_172_0.mode == var_0_0.MODE_EXPERIENCE_FOR_ITEM then
		table.insert(var_172_0, 1, var_0_16)
	end

	table.insert(var_172_0, 1, var_0_13)

	arg_172_0.classifyIds = var_172_0

	for iter_172_6, iter_172_7 in ipairs(arg_172_0.classifyIds) do
		if iter_172_7 == var_0_13 then
			table.insert(arg_172_0.classifyNames, i18n("shop_filter_all"))
		elseif iter_172_7 == var_0_14 or iter_172_7 == var_0_16 then
			table.insert(arg_172_0.classifyNames, i18n("shop_filter_trial"))
		elseif iter_172_7 == var_0_15 then
			table.insert(arg_172_0.classifyNames, i18n("shop_filter_retro"))
		else
			table.insert(arg_172_0.classifyNames, pg.skin_page_template[iter_172_7].name)
		end
	end
end

function var_0_0.GetShopTypeIdBySkinId(arg_174_0, arg_174_1)
	local var_174_0 = pg.ship_skin_template.get_id_list_by_shop_type_id

	if not arg_174_0.shopTypeIdList then
		arg_174_0.shopTypeIdList = {}
	end

	if arg_174_0.shopTypeIdList[arg_174_1] then
		return arg_174_0.shopTypeIdList[arg_174_1]
	end

	for iter_174_0, iter_174_1 in pairs(var_174_0) do
		for iter_174_2, iter_174_3 in ipairs(iter_174_1) do
			arg_174_0.shopTypeIdList[iter_174_3] = iter_174_0

			if iter_174_3 == arg_174_1 then
				return iter_174_0
			end
		end
	end
end

function var_0_0.OnShopping(arg_175_0, arg_175_1)
	if not arg_175_0.showingCommodity then
		return
	end

	if arg_175_0.purchaseView and arg_175_0.purchaseView:GetLoaded() then
		arg_175_0.purchaseView:Hide()
	end

	if arg_175_0.showingCommodity.id == arg_175_1 then
		arg_175_0.pendingSelectId = arg_175_0:GetNextCommodityIndex(arg_175_1)

		arg_175_0:GetAllCommodities()
		arg_175_0:Refresh(false)
	end
end

function var_0_0.OnFurnitureUpdate(arg_176_0, arg_176_1)
	if not arg_176_0.showingCommodity then
		return
	end

	local var_176_0 = arg_176_0.showingCommodity.id

	if Goods.ExistFurniture(var_176_0) and Goods.Id2FurnitureId(var_176_0) == arg_176_1 then
		arg_176_0:GetAllCommodities()
		arg_176_0:Refresh(true)
	end
end

function var_0_0.CheckDownloadSkinList(arg_177_0, arg_177_1)
	local var_177_0 = {}

	if not arg_177_0.commodities then
		arg_177_0.commodities = {}
	end

	for iter_177_0, iter_177_1 in ipairs(arg_177_0.commodities) do
		PaintingGroupConst.AddPaintingNameBySkinID(var_177_0, iter_177_1:getSkinId())
	end

	local var_177_1 = {
		showMask = true,
		isShowBox = true,
		paintingNameList = var_177_0,
		finishFunc = arg_177_1
	}

	PaintingGroupConst.PaintingDownload(var_177_1)
end

function var_0_0.willExit(arg_178_0)
	arg_178_0._isDispose = true

	arg_178_0:ClearCards()

	arg_178_0.spriteCache = nil

	ClearLScrollrect(arg_178_0.scrollrect)
	ClearLScrollrect(arg_178_0.scrollrect)
	pg.DynamicBgMgr.GetInstance():ClearBg(arg_178_0:getUIName())

	if arg_178_0.voucherMsgBox then
		arg_178_0.voucherMsgBox:Destroy()

		arg_178_0.voucherMsgBox = nil
	end

	if arg_178_0.skinCouponMultiMsgBox then
		arg_178_0.skinCouponMultiMsgBox:Destroy()

		arg_178_0.skinCouponMultiMsgBox = nil
	end

	if arg_178_0.voucherMulOpMsgBox then
		arg_178_0.voucherMulOpMsgBox:Destroy()

		arg_178_0.voucherMulOpMsgBox = nil
	end

	if arg_178_0.skinCouponMultiMsgBox then
		arg_178_0.skinCouponMultiMsgBox:Destroy()

		arg_178_0.skinCouponMultiMsgBox = nil
	end

	if arg_178_0.purchaseView then
		arg_178_0.purchaseView:Destroy()

		arg_178_0.purchaseView = nil
	end

	for iter_178_0, iter_178_1 in pairs(arg_178_0.downloads) do
		iter_178_1:Dispose()
	end

	arg_178_0.downloads = {}

	arg_178_0:ClearPainting(false, arg_178_0.paintingState)

	if arg_178_0.interactionPreview then
		arg_178_0.interactionPreview:Dispose()

		arg_178_0.interactionPreview = nil
	end

	arg_178_0:disposeEvent()
	arg_178_0:ClearTimer()
	arg_178_0:ReturnChar()
	arg_178_0._paintingManager:Dispose()
	arg_178_0:UnOverlay()
end

function var_0_0.GetNextCommodityIndex(arg_179_0, arg_179_1)
	for iter_179_0, iter_179_1 in ipairs(arg_179_0.displays) do
		if iter_179_1.id == arg_179_1 then
			if iter_179_0 == #arg_179_0.displays then
				return arg_179_1
			end

			return arg_179_0.displays[iter_179_0 + 1].id
		end
	end
end

function var_0_0.onBackPressed(arg_180_0)
	pg.m02:sendNotification(NewShopMainScene.CLOSE_VIEW)
end

return var_0_0
