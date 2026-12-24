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
	arg_14_0.buySkinGiveGiftTag = arg_14_0.adapt:Find("bottom/buy_skin_give_gift_tag")

	setActive(arg_14_0.buySkinGiveGiftTag, false)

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
	arg_58_0:FlushBuySkinGiveGiftTag()
	arg_58_0:FlushBG(arg_58_1)
	arg_58_0:FlushPainting(arg_58_1)
	arg_58_0:FlushPrice(arg_58_1)
	arg_58_0:FlushObtainBtn(arg_58_1)
	arg_58_0:FlushGifgPackBtn(arg_58_1)
	setActive(arg_58_0.npcFlag, arg_58_0.shipSkin:AvailableForNpc())

	arg_58_0.showingCommodity = arg_58_1
end

function var_0_0.FlushBuySkinGiveGiftTag(arg_59_0)
	if arg_59_0.mode ~= var_0_0.MODE_OVERVIEW then
		setActive(arg_59_0.buySkinGiveGiftTag, false)

		return
	end

	local var_59_0 = false

	for iter_59_0, iter_59_1 in ipairs(getProxy(ActivityProxy):getActivitiesByType(ActivityConst.ACTIVITY_TYPE_BUY_SKIN_GIVE_GIFT)) do
		if arg_59_0.skinId and iter_59_1:ShouldShowSkinTag(arg_59_0.skinId) then
			var_59_0 = true

			setText(arg_59_0.buySkinGiveGiftTag:Find("Text"), i18n("main_buy_skin_give_gift_tip", iter_59_1:GetOwnedSkinCount(), iter_59_1:GetTargetCount()))

			break
		end
	end

	setActive(arg_59_0.buySkinGiveGiftTag, var_59_0)
end

function var_0_0.FlushChangeSkin(arg_60_0, arg_60_1)
	local var_60_0 = ShipSkin.GetChangeSkinGroupId(arg_60_0.skinId)
	local var_60_1 = ShipSkin.GetChangeSkinCustomDataId(arg_60_0.skinId, "hide_shop")
	local var_60_2 = pg.gameset.changeskin_switch_block
	local var_60_3 = false
	local var_60_4 = false
	local var_60_5 = arg_60_0.changeSkinToggle:IsAsmrSkin() and true or false

	if var_60_2 and var_60_2.description then
		local var_60_6 = var_60_2.description

		if table.contains(var_60_6, var_60_0) and HXSet.isHx() then
			var_60_4 = true
		end
	end

	if var_60_1 and var_60_1 == 1 then
		var_60_3 = true
	end

	if not arg_60_0.changeSkinId then
		arg_60_0.changeSkinId = arg_60_0.skinId
	elseif ShipSkin.GetChangeSkinGroupId(arg_60_0.changeSkinId) == var_60_0 then
		arg_60_0.skinId = arg_60_0.changeSkinId
	else
		arg_60_0.changeSkinId = arg_60_0.skinId
	end

	arg_60_0.changeSkinToggle:setSkinData(arg_60_0.skinId)

	if var_60_3 or var_60_4 or var_60_5 then
		setActive(arg_60_0.changeSkin, false)
	else
		setActive(arg_60_0.changeSkin, true)
	end
end

function var_0_0.GCHandle(arg_61_0)
	var_0_0.GCCNT = (var_0_0.GCCNT or 0) + 1

	if var_0_0.GCCNT == 3 then
		gcAll()

		var_0_0.GCCNT = 0
	end
end

function var_0_0.FlushName(arg_62_0)
	local var_62_0 = pg.ship_skin_template[arg_62_0.skinId]

	setScrollText(arg_62_0.skinName, SwitchSpecialChar(var_62_0.name, true))

	if var_62_0.skin_type == ShipSkin.SKIN_TYPE_TB then
		setScrollText(arg_62_0.shipName, NewEducateHelper.GetShipNameBySecId(NewEducateHelper.GetSecIdBySkinId(arg_62_0.skinId)))
	else
		local var_62_1 = ShipGroup.getDefaultShipConfig(var_62_0.ship_group)

		setScrollText(arg_62_0.shipName, var_62_1.name)
	end
end

function var_0_0.FlushPreviewBtn(arg_63_0, arg_63_1)
	local var_63_0 = Goods.ExistFurniture(arg_63_1.id)

	removeOnButton(arg_63_0.switchPreviewBtn)

	if not var_63_0 and arg_63_0.isPreviewFurniture then
		arg_63_0.isPreviewFurniture = false
	end

	setActive(arg_63_0.switchPreviewBtn, var_63_0)

	if var_63_0 then
		onButton(arg_63_0, arg_63_0.switchPreviewBtn, function()
			arg_63_0.isPreviewFurniture = not arg_63_0.isPreviewFurniture

			arg_63_0:SwitchPreview(arg_63_1, arg_63_0.isPreviewFurniture)
			arg_63_0:FlushPrice(arg_63_1)
			arg_63_0:FlushObtainBtn(arg_63_1)
		end, SFX_PANEL)
	end
end

function var_0_0.SwitchPreview(arg_65_0, arg_65_1, arg_65_2)
	local var_65_0 = arg_65_0.skinId

	if pg.ship_skin_template[var_65_0].skin_type == ShipSkin.SKIN_TYPE_TB then
		setActive(arg_65_0.charContainer, false)

		return
	end

	local var_65_1 = getProxy(PlayerProxy):getRawData().id

	setActive(arg_65_0.charContainer, PlayerPrefs.GetInt("LatestSkinShopLayerSdTg" .. var_65_1, 0) == 1)
	setActive(arg_65_0.charTf, not arg_65_2)
	setActive(arg_65_0.furnitureContainer, arg_65_2)

	if not arg_65_2 then
		local var_65_2 = pg.ship_skin_template[var_65_0]

		arg_65_0:FlushChar(var_65_2.prefab, var_65_2.id)
		GetImageSpriteFromAtlasAsync("qicon/" .. var_65_2.painting, "", arg_65_0.backChara)
	else
		local var_65_3 = Goods.Id2FurnitureId(arg_65_1.id)
		local var_65_4 = Goods.GetFurnitureConfig(arg_65_1.id)

		arg_65_0.interactionPreview:Flush(var_65_0, var_65_3, var_65_4.scale[2] or 1, var_65_4.position[2])
	end
end

function var_0_0.FlushChar(arg_66_0, arg_66_1, arg_66_2)
	if arg_66_0.prefabName and arg_66_0.prefabName == arg_66_1 then
		return
	end

	arg_66_0:ReturnChar()

	arg_66_0.prefabName = arg_66_1

	local var_66_0 = SpineAnimChar.New()

	var_66_0:SetPaint(arg_66_1)
	var_66_0:Load(true, function(arg_67_0)
		if arg_66_0.prefabName ~= arg_66_1 then
			arg_67_0:Dispose()

			return
		end

		arg_66_0.spineChar = arg_67_0

		local var_67_0 = pg.skinshop_spine_scale[arg_66_2]

		if var_67_0 then
			arg_66_0.spineChar:SetLocalScale(Vector3(var_67_0.skinshop_scale, var_67_0.skinshop_scale, 1))
		else
			arg_66_0.spineChar:SetLocalScale(Vector3(0.9, 0.9, 1))
		end

		arg_66_0.spineChar:SetLocalPosition(Vector3(0, 0, 0))
		arg_66_0.spineChar:SetLayer(Layer.UI)
		arg_66_0.spineChar:SetParent(arg_66_0.charTf)
		arg_66_0.spineChar:SetAction("normal", 0)
	end)
end

function var_0_0.ReturnChar(arg_68_0)
	if arg_68_0.spineChar then
		arg_68_0.spineChar:Dispose()

		arg_68_0.spineChar = nil
		arg_68_0.prefabName = nil
	end
end

function var_0_0.ClearCards(arg_69_0)
	if not arg_69_0.cards then
		return
	end

	for iter_69_0, iter_69_1 in pairs(arg_69_0.cards) do
		iter_69_1:Dispose()
	end

	arg_69_0.cards = nil
end

function var_0_0.FlushTimeLimit(arg_70_0, arg_70_1)
	local var_70_0 = arg_70_0.skinId
	local var_70_1 = false
	local var_70_2

	if arg_70_1:IsActivityExtra() and arg_70_1:ShowMaintenanceTime() then
		local var_70_3, var_70_4 = arg_70_1:GetMaintenanceMonthAndDay()

		function var_70_2()
			return i18n("limit_skin_time_before_maintenance", var_70_3, var_70_4)
		end

		var_70_1 = true
	elseif arg_70_1:getConfig("genre") == ShopArgs.SkinShopTimeLimit then
		local var_70_5 = getProxy(ShipSkinProxy):getSkinById(var_70_0)

		var_70_1 = var_70_5 and var_70_5:isExpireType() and not var_70_5:isExpired()

		if var_70_1 then
			function var_70_2()
				return skinTimeStamp(var_70_5:getRemainTime())
			end
		end
	else
		local var_70_6, var_70_7 = pg.TimeMgr.GetInstance():inTime(arg_70_1:getConfig("time"))

		var_70_1 = var_70_7

		if var_70_1 then
			local var_70_8 = pg.TimeMgr.GetInstance():Table2ServerTime(var_70_7)

			function var_70_2()
				return skinCommdityTimeStamp(var_70_8)
			end
		end
	end

	setActive(arg_70_0.top:Find("title/limit_time"), var_70_1)
	arg_70_0:ClearTimer()

	if var_70_1 then
		arg_70_0:AddTimer(var_70_2)
	end
end

function var_0_0.AddTimer(arg_74_0, arg_74_1)
	arg_74_0.timer = Timer.New(function()
		setText(arg_74_0.limitTime, arg_74_1())
	end, 1, -1)

	arg_74_0.timer.func()
	arg_74_0.timer:Start()
end

function var_0_0.ClearTimer(arg_76_0)
	if arg_76_0.timer then
		arg_76_0.timer:Stop()

		arg_76_0.timer = nil
	end
end

function var_0_0.FlushPaintingToggle(arg_77_0, arg_77_1)
	removeOnToggle(arg_77_0.dynamicToggle)
	removeOnToggle(arg_77_0.showBgToggle)

	local var_77_0 = checkABExist("painting/" .. arg_77_0.shipSkin:getConfig("painting") .. "_n")

	if arg_77_0.isToggleShowBg and not var_77_0 then
		triggerToggle(arg_77_0.showBgToggle, false)

		arg_77_0.isToggleShowBg = false
	elseif var_77_0 then
		triggerToggle(arg_77_0.showBgToggle, true)

		arg_77_0.isToggleShowBg = true
	end

	local var_77_1 = arg_77_0.shipSkin:IsSpine() or arg_77_0.shipSkin:IsLive2d() or arg_77_0.shipSkin:IsSpinePlus() or arg_77_0.shipSkin:IsLive2dPlus()
	local var_77_2 = arg_77_0.shipSkin:IsHxDynamicPreview()

	if var_77_1 and not var_77_2 and PlayerPrefs.GetInt("skinShop#l2dPreViewToggle" .. getProxy(PlayerProxy):getRawData().id, 0) == 1 then
		arg_77_0.isToggleDynamic = true
	end

	if var_77_1 then
		local var_77_3 = 0

		if arg_77_0.shipSkin:IsSpine() then
			var_77_3 = 6
		elseif arg_77_0.shipSkin:IsLive2d() then
			var_77_3 = 1
		elseif arg_77_0.shipSkin:IsSpinePlus() then
			var_77_3 = 7
		elseif arg_77_0.shipSkin:IsLive2dPlus() then
			var_77_3 = 9
		end

		LoadImageSpriteAtlasAsync("SkinIcon", "type_" .. ShipSkin.Tag2Name(var_77_3) .. "_off", arg_77_0.dynamicToggle)
		LoadImageSpriteAtlasAsync("SkinIcon", "type_" .. ShipSkin.Tag2Name(var_77_3), arg_77_0.dynamicToggle:Find("select"))
	end

	if var_77_2 and arg_77_0.isToggleDynamic then
		triggerToggle(arg_77_0.dynamicToggle, false)

		arg_77_0.isToggleDynamic = false
	end

	if arg_77_0.isToggleDynamic and not var_77_1 then
		triggerToggle(arg_77_0.dynamicToggle, false)

		arg_77_0.isToggleDynamic = false
	elseif arg_77_0.isToggleDynamic and not arg_77_0.dynamicToggle:GetComponent(typeof(Toggle)).isOn then
		if (arg_77_0.shipSkin:IsLive2d() or arg_77_0.shipSkin:IsLive2dPlus()) and Live2dConst.GetLive2DArm32MatchAble() then
			arg_77_0.isToggleDynamic = false

			local var_77_4 = getProxy(PlayerProxy):getRawData().id

			PlayerPrefs.SetInt("skinShop#l2dPreViewToggle" .. var_77_4, 0)
			PlayerPrefs.Save()
			triggerToggle(arg_77_0.dynamicToggle, false)
		else
			triggerToggle(arg_77_0.dynamicToggle, true)

			arg_77_0.isToggleDynamic = true
		end
	end

	if var_77_0 then
		onToggle(arg_77_0, arg_77_0.showBgToggle, function(arg_78_0)
			arg_77_0.isToggleShowBg = arg_78_0

			arg_77_0:FlushPainting(arg_77_1)
			arg_77_0:FlushBG(arg_77_1)
		end, SFX_PANEL)
	end

	if arg_77_0.shipSkin:IsSpine() or arg_77_0.shipSkin:IsLive2d() or arg_77_0.shipSkin:IsSpinePlus() or arg_77_0.shipSkin:IsLive2dPlus() then
		onToggle(arg_77_0, arg_77_0.dynamicToggle, function(arg_79_0)
			local var_79_0 = arg_77_0.shipSkin:IsHxDynamicPreview()

			if arg_79_0 and var_79_0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("shop_tag_control_tip"))
				triggerToggle(arg_77_0.dynamicToggle, false)
				setActive(arg_77_0.dynamicResToggle, false)

				return
			end

			if arg_79_0 and Live2dConst.GetLive2DArm32MatchAble() and (arg_77_0.shipSkin:IsLive2d() or arg_77_0.shipSkin:IsLive2dPlus()) then
				Live2dConst.ShowLive2DArm32Tips()
				triggerToggle(arg_77_0.dynamicToggle, false)

				return
			end

			arg_77_0.isToggleDynamic = arg_79_0

			setActive(arg_77_0.showBgToggle, not arg_79_0 and var_77_0)
			arg_77_0:FlushPainting(arg_77_1)
			arg_77_0:FlushDynamicPaintingResState(arg_77_1)
			arg_77_0:RecordFlag(arg_79_0)
		end, SFX_PANEL)
	end

	setActive(arg_77_0.dynamicIcon, true)

	if arg_77_0.isToggleDynamic then
		arg_77_0:FlushDynamicPaintingResState(arg_77_1)
	elseif var_77_2 then
		setActive(arg_77_0.dynamicResToggle, false)
		setActive(arg_77_0.dynamicIcon, false)
	end

	setActive(arg_77_0.dynamicToggle, var_77_1)
	setActive(arg_77_0.showBgToggle, not arg_77_0.isToggleDynamic and var_77_0)
end

function var_0_0.FlushTag(arg_80_0)
	local var_80_0 = arg_80_0.skinId
	local var_80_1 = pg.ship_skin_template[var_80_0]
	local var_80_2 = Clone(var_80_1.tag)
	local var_80_3 = false

	for iter_80_0 = #var_80_2, 1, -1 do
		local var_80_4 = var_80_2[iter_80_0]

		if var_80_4 == 1 or var_80_4 == 6 or var_80_4 == 7 or var_80_4 == 9 then
			local var_80_5 = true

			table.remove(var_80_2, iter_80_0)
		end
	end

	local var_80_6 = checkABExist("painting/" .. arg_80_0.shipSkin:getConfig("painting") .. "_n")

	arg_80_0.tagList:make(function(arg_81_0, arg_81_1, arg_81_2)
		if arg_81_0 == UIItemList.EventUpdate then
			local var_81_0 = var_80_2[arg_81_1 + 1]

			LoadSpriteAtlasAsync("SkinIcon", "type_" .. ShipSkin.Tag2Name(var_80_2[arg_81_1 + 1]), function(arg_82_0)
				if arg_80_0.exited then
					return
				end

				arg_81_2:GetComponent(typeof(Image)).sprite = arg_82_0
			end)
		end
	end)
	setActive(arg_80_0.adapt:Find("right/functionsAndTags/tags"), #var_80_2 > 0)
	arg_80_0.tagList:align(#var_80_2)
end

function var_0_0.FlushPainting(arg_83_0, arg_83_1)
	local var_83_0 = arg_83_0:GetPaintingState(arg_83_1)
	local var_83_1 = pg.ship_skin_template[arg_83_0.skinId].painting
	local var_83_2 = ShipSkin.GetChangeSkinData(arg_83_0.skinId) and true or false

	if var_83_0 == var_0_2 and not arg_83_0:ExistL2dRes(var_83_1) or var_83_0 == var_0_3 and not arg_83_0:ExistSpineRes(var_83_1) then
		var_83_0 = var_0_1
	end

	if arg_83_0.paintingState and arg_83_0.paintingState.state == var_83_0 and arg_83_0.paintingState.id == arg_83_1.id and arg_83_0.paintingState.showBg == arg_83_0.isToggleShowBg and arg_83_0.paintingState.purchaseFlag == arg_83_1.buyCount and not var_83_2 then
		return
	end

	local var_83_3 = arg_83_0.paintingState

	arg_83_0.paintingState = {
		state = var_83_0,
		id = arg_83_1.id,
		showBg = arg_83_0.isToggleShowBg,
		purchaseFlag = arg_83_1.buyCount,
		commodity = arg_83_1
	}

	if not arg_83_0._isClearingPainting then
		arg_83_0._isClearingPainting = true

		arg_83_0:ClearPainting(true, var_83_3, function()
			if arg_83_0._isDispose then
				return
			end

			arg_83_0._isClearingPainting = false

			arg_83_0:loadPainting(arg_83_0.paintingState.commodity)
			arg_83_0:AdjustPainting(false)
		end)
	end
end

function var_0_0.loadPainting(arg_85_0, arg_85_1)
	local var_85_0 = arg_85_0.paintingState.state

	if var_85_0 == var_0_1 then
		arg_85_0:LoadMeshPainting(arg_85_1, arg_85_0.isToggleShowBg)
	elseif var_85_0 == var_0_2 then
		arg_85_0:LoadL2dPainting(arg_85_1)
	elseif var_85_0 == var_0_3 then
		arg_85_0:LoadSpinePainting(arg_85_1)
	end
end

function var_0_0.ClearPainting(arg_86_0, arg_86_1, arg_86_2, arg_86_3)
	if not arg_86_2 then
		if arg_86_3 then
			arg_86_3()

			arg_86_3 = nil
		end

		return
	end

	if arg_86_2.state == var_0_1 then
		arg_86_0:ClearMeshPainting(arg_86_1, arg_86_3)
	elseif arg_86_2.state == var_0_2 then
		arg_86_0:ClearL2dPainting(arg_86_1, arg_86_3)
	elseif arg_86_2.state == var_0_3 then
		arg_86_0:ClearSpinePainting(arg_86_1, arg_86_3)
	end
end

function var_0_0.LoadMeshPainting(arg_87_0, arg_87_1, arg_87_2)
	local var_87_0 = findTF(arg_87_0.paintingTF, "fitter")
	local var_87_1 = GetOrAddComponent(var_87_0, "PaintingScaler")

	var_87_1.FrameName = "chuanwu"
	var_87_1.Tween = 1

	arg_87_0._paintingManager:SetMeshPaintingFillter("chuanwu")

	local var_87_2 = pg.ship_skin_template[arg_87_0.skinId].painting
	local var_87_3 = var_87_2

	if not arg_87_2 and checkABExist("painting/" .. var_87_2 .. "_n") then
		var_87_2 = var_87_2 .. "_n"
	end

	if not checkABExist("painting/" .. var_87_2) then
		return
	end

	if PLATFORM_CODE == PLATFORM_CH and checkABExist("painting/" .. var_87_2 .. "_shop") then
		var_87_2 = var_87_2 .. "_shop"
	end

	pg.UIMgr.GetInstance():LoadingOn()
	PoolMgr.GetInstance():GetPainting(var_87_2, true, function(arg_88_0)
		pg.UIMgr.GetInstance():LoadingOff()
		setParent(arg_88_0, var_87_0, false)
		ShipExpressionHelper.SetExpression(var_87_0:GetChild(0), var_87_3)

		arg_87_0.paintingName = var_87_2
		arg_87_0._meshPaintingGO = arg_88_0

		if arg_87_0.paintingState and arg_87_0.paintingState.id ~= arg_87_1.id then
			arg_87_0:ClearMeshPainting(false)
		end

		local var_88_0 = arg_88_0.transform:Find("shop_hx")

		arg_87_0:CheckShowShopHx(var_88_0)

		local var_88_1 = pg.SdkMgr.GetInstance():GetChannelUIDIncludeHarmony()
		local var_88_2 = arg_88_0.transform:Find("shop_hx_ch" .. var_88_1)

		arg_87_0:CheckShowShopHx(var_88_2)
		arg_87_0._paintingManager:SetOpacityPainting(tf(arg_88_0), var_87_0, PaintingFadeManager.PAINTING_TYPE.MESH)
		arg_87_0._paintingManager:RevertPaintingContainer()
		arg_87_0._paintingManager:SetPaintingAlpha(1)
	end)
end

function var_0_0.ClearMeshPainting(arg_89_0, arg_89_1, arg_89_2)
	if arg_89_0.paintingName and arg_89_0._meshPaintingGO then
		local var_89_0 = arg_89_0._meshPaintingGO
		local var_89_1 = arg_89_0.paintingName

		local function var_89_2()
			local var_90_0 = var_89_0.gameObject
			local var_90_1 = var_90_0.transform:Find("shop_hx")

			arg_89_0:RevertShopHx(var_90_1)
			PoolMgr.GetInstance():ReturnPainting(var_89_1, var_90_0)

			if arg_89_2 then
				arg_89_2()

				arg_89_2 = nil
			end
		end

		if arg_89_1 then
			arg_89_0._paintingManager:SetPaintingFadeOut(function()
				var_89_2()
			end)
		else
			arg_89_0._paintingManager:SetPaintingAlpha(0)
			var_89_2()
		end
	elseif arg_89_2 then
		arg_89_2()

		arg_89_2 = nil
	end

	arg_89_0.paintingName = nil
	arg_89_0._meshPaintingGO = nil
end

function var_0_0.LoadL2dPainting(arg_92_0, arg_92_1)
	local var_92_0 = arg_92_0.skinId
	local var_92_1 = pg.ship_skin_template[var_92_0].skin_type
	local var_92_2

	if var_92_1 == ShipSkin.SKIN_TYPE_TB then
		var_92_2 = VirtualEducateCharShip.New(NewEducateHelper.GetSecIdBySkinId(var_92_0))
	else
		local var_92_3 = pg.ship_skin_template[var_92_0].ship_group
		local var_92_4 = ShipGroup.getDefaultShipConfig(var_92_3)

		var_92_2 = Ship.New({
			noChangeSkin = true,
			configId = var_92_4.id,
			skin_id = var_92_0
		})
	end

	local var_92_5 = Live2DPainting.GenerateData({
		ship = var_92_2,
		position = Vector3(0, 0, -1),
		parent = arg_92_0.live2dContainer,
		offset = var_92_2:GetSkinConfig().shop_offset
	})

	var_92_5.shopPreView = true

	pg.UIMgr.GetInstance():LoadingOn()

	arg_92_0.live2dChar = Live2DPainting.New(var_92_5, function(arg_93_0)
		arg_93_0:IgonreReactPos(true)
		arg_92_0:CheckShowShopHxForL2d(arg_93_0, arg_92_1)

		if arg_92_0.paintingState and arg_92_0.paintingState.id ~= arg_92_1.id then
			arg_92_0:ClearL2dPainting(false)
		end

		arg_93_0:setSortingLayer(LayerWeightConst.L2D_DEFAULT_LAYER)
		pg.UIMgr.GetInstance():LoadingOff()
		arg_92_0._paintingManager:SetOpacityPainting(arg_93_0:GetLive2dTransform(), arg_92_0.live2dContainer, PaintingFadeManager.PAINTING_TYPE.LIVE2D)
		arg_92_0._paintingManager:SetPaintingFadeIn()
	end)
end

function var_0_0.ClearL2dPainting(arg_94_0, arg_94_1, arg_94_2)
	if arg_94_0.live2dChar then
		local var_94_0 = arg_94_0.live2dChar

		local function var_94_1()
			if var_94_0 then
				var_94_0:Dispose()

				var_94_0 = nil
			end

			if arg_94_2 then
				arg_94_2()

				arg_94_2 = nil
			end
		end

		if arg_94_1 then
			arg_94_0._paintingManager:SetPaintingFadeOut(var_94_1)
		else
			var_94_1()
		end

		arg_94_0.live2dChar = nil
	elseif arg_94_2 then
		arg_94_2()

		arg_94_2 = nil
	end
end

function var_0_0.LoadSpinePainting(arg_96_0, arg_96_1)
	local var_96_0 = arg_96_0.skinId
	local var_96_1 = pg.ship_skin_template[var_96_0].skin_type
	local var_96_2

	if var_96_1 == ShipSkin.SKIN_TYPE_TB then
		var_96_2 = VirtualEducateCharShip.New(NewEducateHelper.GetSecIdBySkinId(var_96_0))
	else
		local var_96_3 = pg.ship_skin_template[var_96_0].ship_group
		local var_96_4 = ShipGroup.getDefaultShipConfig(var_96_3)

		var_96_2 = Ship.New({
			noChangeSkin = true,
			configId = var_96_4.id,
			skin_id = var_96_0
		})
	end

	local var_96_5 = SpinePainting.GenerateData({
		ship = var_96_2,
		position = Vector3(0, 0, 0),
		parent = arg_96_0.spTF,
		effectParent = arg_96_0.spBg,
		offset = var_96_2:GetSkinConfig().shop_offset
	})

	pg.UIMgr.GetInstance():LoadingOn()

	arg_96_0.spinePainting = SpinePainting.New(var_96_5, function(arg_97_0)
		arg_97_0:SetShopHx(true)

		if arg_96_0.paintingState and arg_96_0.paintingState.id ~= arg_96_1.id then
			arg_96_0:ClearSpinePainting(false)
		end

		local var_97_0 = arg_97_0._tf:Find("shop_hx")

		arg_96_0:CheckShowShopHx(var_97_0)

		local var_97_1 = pg.SdkMgr.GetInstance():GetChannelUIDIncludeHarmony()
		local var_97_2 = arg_97_0._tf:Find("shop_hx_ch" .. var_97_1)

		arg_96_0:CheckShowShopHx(var_97_2)
		pg.UIMgr.GetInstance():LoadingOff()
		arg_96_0._paintingManager:SetOpacityPainting(arg_97_0:GetSpineTransform(), arg_96_0.spTF, PaintingFadeManager.PAINTING_TYPE.SPINE)
		arg_96_0._paintingManager:SetPaintingFadeIn(function()
			arg_97_0:UpdateGraphic()
		end)
	end)
end

function var_0_0.ClearSpinePainting(arg_99_0, arg_99_1, arg_99_2)
	if arg_99_0.spinePainting and arg_99_0.spinePainting._tf then
		local var_99_0 = arg_99_0.spinePainting

		arg_99_0.spinePainting = nil

		local function var_99_1()
			if var_99_0 then
				local var_100_0 = var_99_0._tf:Find("shop_hx")

				arg_99_0:RevertShopHx(var_100_0)
				var_99_0:Dispose()

				var_99_0 = nil

				if arg_99_2 then
					arg_99_2()

					arg_99_2 = nil
				end
			end
		end

		if arg_99_1 then
			arg_99_0._paintingManager:SetPaintingFadeOut(var_99_1)
		else
			var_99_1()
		end
	elseif arg_99_2 then
		arg_99_2()

		arg_99_2 = nil
	end
end

function var_0_0.CheckShowShopHx(arg_101_0, arg_101_1)
	if IsNil(arg_101_1) then
		return
	end

	setActive(arg_101_1, false)

	if PLATFORM_CODE ~= PLATFORM_CH then
		return
	end

	if not HXSet.isHx() then
		return
	end

	setActive(arg_101_1, true)
end

function var_0_0.RevertShopHx(arg_102_0, arg_102_1)
	if not IsNil(arg_102_1) then
		setActive(arg_102_1, false)
	end
end

function var_0_0.CheckShowShopHxForL2d(arg_103_0, arg_103_1, arg_103_2)
	if PLATFORM_CODE ~= PLATFORM_CH then
		return
	end

	if not HXSet.isHx() then
		return
	end

	local var_103_0 = 1

	arg_103_1:changeParamaterValue("shop_hx", var_103_0)
end

function var_0_0.RevertShopHxForL2d(arg_104_0, arg_104_1)
	arg_104_1:changeParamaterValue("shop_hx", 0)
end

function var_0_0.AdjustPainting(arg_105_0, arg_105_1)
	local var_105_0 = arg_105_0.paintingTF
	local var_105_1 = pg.ship_skin_newmainui_shift[arg_105_0.skinId]

	if var_105_1 then
		local var_105_2 = var_105_1.skin_shop_shift

		if arg_105_1 then
			var_105_0.anchoredPosition = Vector2(var_105_2[1] - 440, var_105_2[2] + arg_105_0.defaultPaintingPosition.y)
		else
			var_105_0.anchoredPosition = Vector2(var_105_2[1] + arg_105_0.defaultPaintingPosition.x, var_105_2[2] + arg_105_0.defaultPaintingPosition.y)
		end

		local var_105_3 = var_105_2[4]

		var_105_0.localScale = Vector3(var_105_3, var_105_3, 1)
	else
		var_105_0.anchoredPosition = Vector2(arg_105_0.defaultPaintingPosition.x, arg_105_0.defaultPaintingPosition.y)
		var_105_0.localScale = arg_105_0.defaultPaintingScale
	end
end

function var_0_0.FlushBG(arg_106_0, arg_106_1, arg_106_2)
	local var_106_0 = arg_106_0.skinId
	local var_106_1 = pg.ship_skin_template[var_106_0]
	local var_106_2

	if var_106_1.skin_type == ShipSkin.SKIN_TYPE_TB then
		var_106_2 = VirtualEducateCharShip.New(NewEducateHelper.GetSecIdBySkinId(var_106_0))
	else
		local var_106_3 = ShipGroup.getDefaultShipConfig(var_106_1.ship_group)

		var_106_2 = Ship.New({
			id = 999,
			configId = var_106_3.id,
			skin_id = var_106_0
		})
	end

	local var_106_4 = var_106_2:getShipBgPrint(true)
	local var_106_5 = pg.ship_skin_template[var_106_0].painting

	if (arg_106_0.isToggleShowBg or not checkABExist("painting/" .. var_106_5 .. "_n")) and var_106_1.bg_sp ~= "" then
		var_106_4 = var_106_1.bg_sp
	end

	local var_106_6 = var_106_2:rarity2bgPrintForGet()
	local var_106_7 = var_106_4 ~= var_106_2:rarity2bgPrintForGet()

	if var_106_7 then
		pg.DynamicBgMgr.GetInstance():LoadBg(arg_106_0, var_106_4, arg_106_0.bgs:Find("diffBg"), arg_106_0.bgs:Find("diffBg/bg"), function(arg_107_0)
			if arg_106_2 then
				arg_106_2()
			end
		end, function(arg_108_0)
			if arg_106_2 then
				arg_106_2()
			end
		end)
	else
		pg.DynamicBgMgr.GetInstance():ClearBg(arg_106_0:getUIName())

		if arg_106_2 then
			arg_106_2()
		end
	end

	setActive(arg_106_0.bgs:Find("diffBg"), var_106_7)
	setActive(arg_106_0.bgs:Find("default"), not var_106_7)
end

function var_0_0.FlushDynamicPaintingResState(arg_109_0, arg_109_1)
	if not arg_109_0.isToggleDynamic then
		return
	end

	local var_109_0 = arg_109_0:GetPaintingState(arg_109_1)
	local var_109_1 = false
	local var_109_2 = ""
	local var_109_3 = pg.ship_skin_template[arg_109_0.skinId].painting

	if var_0_2 == var_109_0 then
		var_109_1, var_109_2 = arg_109_0:ExistL2dRes(var_109_3)
	elseif var_0_3 == var_109_0 then
		var_109_1, var_109_2 = arg_109_0:ExistSpineRes(var_109_3)
	end

	setActive(arg_109_0.dynamicResToggle, not var_109_1)
	removeOnButton(arg_109_0.dynamicResToggle)

	if not var_109_1 and var_109_2 ~= "" then
		onButton(arg_109_0, arg_109_0.dynamicResToggle, function()
			arg_109_0:DownloadDynamicPainting(var_109_2, arg_109_1)
		end, SFX_PANEL)
	end
end

function var_0_0.DownloadDynamicPainting(arg_111_0, arg_111_1, arg_111_2)
	local var_111_0 = arg_111_0.skinId

	if arg_111_0.downloads[var_111_0] then
		return
	end

	local var_111_1 = SkinShopDownloadRequest.New()

	arg_111_0.downloads[var_111_0] = var_111_1

	var_111_1:Start(arg_111_1, function(arg_112_0)
		if arg_112_0 and arg_111_0.paintingState and arg_111_0.paintingState.id == arg_111_2.id then
			arg_111_0:FlushPainting(arg_111_2)
			arg_111_0:FlushDynamicPaintingResState(arg_111_2)
		end

		var_111_1:Dispose()

		arg_111_0.downloads[var_111_0] = nil
	end)
end

function var_0_0.GetPaintingState(arg_113_0, arg_113_1)
	if arg_113_0.isToggleDynamic and (arg_113_0.shipSkin:IsLive2d() or arg_113_0.shipSkin:IsLive2dPlus()) then
		return var_0_2
	elseif arg_113_0.isToggleDynamic and (arg_113_0.shipSkin:IsSpine() or arg_113_0.shipSkin:IsSpinePlus()) then
		if arg_113_0.shipSkin:getConfig("spine_use_live2d") == 1 then
			return var_0_2
		end

		return var_0_3
	else
		return var_0_1
	end
end

function var_0_0.ExistL2dRes(arg_114_0, arg_114_1)
	local var_114_0 = "live2d/" .. string.lower(arg_114_1)
	local var_114_1 = HXSet.autoHxShiftPath(var_114_0, nil, true)

	return checkABExist(var_114_1), var_114_1
end

function var_0_0.ExistSpineRes(arg_115_0, arg_115_1)
	local var_115_0 = "SpinePainting/" .. string.lower(arg_115_1)
	local var_115_1 = HXSet.autoHxShiftPath(var_115_0, nil, true)

	return checkABExist(var_115_1), var_115_1
end

function var_0_0.RecordFlag(arg_116_0, arg_116_1)
	local var_116_0 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetInt("skinShop#l2dPreViewToggle" .. var_116_0, arg_116_1 and 1 or 0)
	PlayerPrefs.Save()
	arg_116_0:emit(LatestSkinShopMediator.ON_RECORD_ANIM_PREVIEW_BTN, arg_116_1)
end

function var_0_0.FlushPrice(arg_117_0, arg_117_1)
	local var_117_0 = arg_117_1:getConfig("genre") == ShopArgs.SkinShopTimeLimit
	local var_117_1 = arg_117_1.type == Goods.TYPE_ACTIVITY or arg_117_1.type == Goods.TYPE_ACTIVITY_EXTRA

	if var_117_0 then
		if arg_117_0.mode == NewSkinShopScene.MODE_EXPERIENCE_FOR_ITEM then
			arg_117_0:UpdateExperiencePrice4Item(arg_117_1)
		else
			arg_117_0:UpdateExperiencePrice(arg_117_1)
		end
	elseif arg_117_0.isPreviewFurniture then
		arg_117_0:UpdateFurniturePrice(arg_117_1)
	elseif var_117_1 then
		-- block empty
	else
		arg_117_0:UpdateCommodityPrice(arg_117_1)
	end

	local var_117_2 = arg_117_1.type == Goods.TYPE_SKIN

	setActive(arg_117_0.price:Find("timeLimit"), var_117_0 and not var_117_1)
	setActive(arg_117_0.price:Find("normal/consume"), var_117_2 and not var_117_0 and not var_117_1)
end

function var_0_0.UpdateExperiencePrice4Item(arg_118_0, arg_118_1)
	local var_118_0 = arg_118_1:getConfig("resource_num")
	local var_118_1 = getProxy(BagProxy):GetSkinExperienceItems()
	local var_118_2 = _.detect(var_118_1, function(arg_119_0)
		return arg_119_0:CanUseForShop(arg_118_1.id)
	end)
	local var_118_3 = var_118_2 and var_118_2.count or 0
	local var_118_4 = (var_118_3 < var_118_0 and "<color=" .. COLOR_RED .. ">" or "") .. var_118_3 .. (var_118_3 < var_118_0 and "</color>" or "")

	setText(arg_118_0.price:Find("timeLimit/consume/Text"), var_118_4 .. "/" .. var_118_0)
end

function var_0_0.UpdateExperiencePrice(arg_120_0, arg_120_1)
	local var_120_0 = arg_120_1:getConfig("resource_num")
	local var_120_1 = getProxy(PlayerProxy):getRawData():getSkinTicket()
	local var_120_2 = (var_120_1 < var_120_0 and "<color=" .. COLOR_RED .. ">" or "") .. var_120_1 .. (var_120_1 < var_120_0 and "</color>" or "")

	setText(arg_120_0.price:Find("timeLimit/consume/Text"), var_120_2 .. "/" .. var_120_0)
end

function var_0_0.UpdateCommodityPrice(arg_121_0, arg_121_1)
	local var_121_0 = arg_121_1:GetPrice()
	local var_121_1 = arg_121_1:getConfig("resource_num")
	local var_121_2 = arg_121_0:GetObtainBtnState(arg_121_1)

	setActive(arg_121_0.uiLowerPriceTf, var_121_2 == var_0_7)
	setText(arg_121_0.price:Find("normal/consume/Text"), var_121_0)
	setText(arg_121_0.price:Find("normal/consume/originalprice/Text"), var_121_1)
	setActive(arg_121_0.price:Find("normal/consume/originalprice"), var_121_0 ~= var_121_1)
end

function var_0_0.UpdateFurniturePrice(arg_122_0, arg_122_1)
	local var_122_0 = Goods.Id2FurnitureId(arg_122_1.id)
	local var_122_1 = Furniture.New({
		id = var_122_0
	})
	local var_122_2 = var_122_1:getConfig("gem_price")

	setText(arg_122_0.price:Find("normal/consume/originalprice/Text"), var_122_2)

	local var_122_3 = var_122_1:getPrice(PlayerConst.ResDiamond)

	setText(arg_122_0.price:Find("normal/consume/Text"), var_122_3)
	setActive(arg_122_0.price:Find("normal/consume/originalprice"), var_122_2 ~= var_122_3)
end

local function var_0_26(arg_123_0, arg_123_1)
	if arg_123_0 == var_0_6 or arg_123_0 == var_0_9 or arg_123_0 == var_0_8 then
		return false
	end

	local var_123_0 = arg_123_1:getSkinId()

	return getProxy(ShopsProxy):CanPurchasedByCharge(var_123_0)
end

function var_0_0.UpdateChargeView(arg_124_0, arg_124_1, arg_124_2, arg_124_3)
	local var_124_0 = arg_124_1 == var_0_4
	local var_124_1 = arg_124_0.btnsList[2]

	setActive(var_124_1:Find("buy_charge"), not var_124_0)

	local var_124_2 = pg.pay_data_display[arg_124_3]

	assert(var_124_2, "pay_data_display>>>>>>>>>>>>>" .. arg_124_3)

	local var_124_3 = GetMoneySymbol() .. GetChargePrice(var_124_2.money)

	setText(arg_124_0.btnsList[2]:Find("buy_charge/value"), var_124_3)

	local var_124_4 = var_124_1.parent:Find("consume")
	local var_124_5 = var_124_1.parent:Find("rmb")

	setText(var_124_5:Find("Text"), var_124_3)
	setActive(var_124_5:Find("originalprice"), var_124_2.cash_show > var_124_2.money)
	setText(var_124_5:Find("originalprice/Text"), GetChargePrice(var_124_2.cash_show))

	local var_124_6 = arg_124_2:GetPrice()
	local var_124_7 = arg_124_2:getConfig("resource_num")

	setActive(var_124_4:Find("originalprice"), var_124_6 ~= var_124_7)
	setText(var_124_4:Find("Text"), var_124_6)
	setText(var_124_4:Find("originalprice/Text"), var_124_7)
end

function var_0_0.FlushObtainBtn(arg_125_0, arg_125_1)
	local var_125_0 = arg_125_0:GetObtainBtnState(arg_125_1)
	local var_125_1 = var_0_20(var_125_0)
	local var_125_2, var_125_3 = var_0_26(var_125_0, arg_125_1)

	setActive(arg_125_0.btnsList[1].parent, not var_125_2)
	setActive(arg_125_0.btnsList[2].parent, var_125_2)

	local var_125_4 = var_125_2 and arg_125_0.btnsList[2] or arg_125_0.btnsList[1]

	for iter_125_0 = 0, var_125_4.childCount - 1 do
		local var_125_5 = var_125_4:GetChild(iter_125_0)

		setActive(var_125_5, var_125_5.name == var_125_1)
	end

	if var_125_2 then
		arg_125_0:UpdateChargeView(var_125_0, arg_125_1, var_125_3)
	end

	setActive(arg_125_0.price:Find("btn_charge"), var_125_2 and var_125_0 ~= var_0_4)
	setActive(arg_125_0.price:Find("btn/item"), var_125_0 == var_0_11)
	setActive(arg_125_0.price:Find("btn/tag"), var_125_0 == var_0_11)

	if var_125_0 == var_0_11 then
		arg_125_0:FlushGift(arg_125_1)
	end

	onButton(arg_125_0, arg_125_0.price:Find("btn_charge"), function()
		if not var_125_2 then
			return
		end

		arg_125_0:OpenChargePanel(var_125_3)
	end, SFX_PANEL)
	onButton(arg_125_0, arg_125_0.price:Find("btn"), function()
		local var_127_0 = {}
		local var_127_1 = SkinCouponActivity.StaticEncoreActTip(arg_125_1.id)

		if tobool(var_127_1) then
			table.insert(var_127_0, function(arg_128_0)
				pg.MsgboxMgr.GetInstance():ShowMsgBox({
					content = i18n("SkinDiscount_Hint"),
					onYes = function()
						if var_127_1 and not var_127_1:isEnd() then
							arg_125_0:emit(LatestSkinShopMediator.OPEN_ACTIVITY, var_127_1.id)
						end
					end,
					onNo = arg_128_0
				})
			end)
		end

		if arg_125_1:getConfig("genre") == ShopArgs.SkinShop and not arg_125_1:IsItemDiscountType() and #SkinCouponActivity.GetOvercountEncoreActs(arg_125_1.id) > 0 then
			table.insert(var_127_0, function(arg_130_0)
				pg.MsgboxMgr.GetInstance():ShowMsgBox({
					content = i18n("SkinDiscount_Last_Coupon"),
					onYes = arg_130_0
				})
			end)
		end

		seriesAsync(var_127_0, function()
			if var_125_0 == var_0_12 and (arg_125_1:isDisCount() and arg_125_1:IsItemDiscountType() or arg_125_1:CanUseVoucherType() or arg_125_1:ExistExclusiveDiscountItem()) then
				pg.MsgboxMgr.GetInstance():ShowMsgBox({
					content = i18n("shop_new_cannot_use_coupon"),
					onYes = function()
						arg_125_0.purchaseView:ExecuteAction("Show", arg_125_1)
					end
				})
			elseif var_125_0 == var_0_5 or var_125_0 == var_0_7 or var_125_0 == var_0_11 or var_125_0 == var_0_12 then
				arg_125_0.purchaseView:ExecuteAction("Show", arg_125_1)
			else
				arg_125_0:OnClickBtn(var_125_0, arg_125_1)
			end
		end)
	end, SFX_PANEL)
end

function var_0_0.OpenChargePanel(arg_133_0, arg_133_1)
	local var_133_0 = Goods.Create({
		shop_id = arg_133_1
	}, Goods.TYPE_CHARGE)

	if ChargeConst.isNeedSetBirth() then
		arg_133_0:emit(LatestSkinShopMediator.OPEN_CHARGE_BIRTHDAY)
	else
		pg.m02:sendNotification(GAME.CHARGE_OPERATION, {
			shopId = var_133_0.id
		})
	end
end

function var_0_0.GetObtainBtnState(arg_134_0, arg_134_1)
	if arg_134_1:getConfig("genre") == ShopArgs.SkinShopTimeLimit then
		return var_0_9
	elseif arg_134_0.isPreviewFurniture then
		if getProxy(DormProxy):getRawData():HasFurniture(Goods.Id2FurnitureId(arg_134_1.id)) then
			return var_0_4
		else
			return var_0_8
		end
	elseif arg_134_1.type == Goods.TYPE_ACTIVITY or arg_134_1.type == Goods.TYPE_ACTIVITY_EXTRA then
		return var_0_6
	elseif arg_134_1.buyCount > 0 then
		return var_0_4
	elseif arg_134_1:isShopDiscount() then
		return var_0_12
	elseif arg_134_1:isDisCount() and arg_134_1:IsItemDiscountType() then
		return var_0_7
	elseif arg_134_1:CanUseVoucherType() or arg_134_1:ExistExclusiveDiscountItem() or arg_134_1:ExistMeshImageSkinExchangeItem() then
		return var_0_10
	elseif #arg_134_1:GetGiftList() > 0 then
		return var_0_11
	else
		return var_0_5
	end
end

function var_0_0.FlushGift(arg_135_0, arg_135_1)
	local var_135_0 = arg_135_1:GetGiftList()[1]

	updateDrop(arg_135_0.price:Find("btn/item/mask/item"), {
		type = var_135_0.type,
		id = var_135_0.id,
		count = var_135_0.count
	})
end

function var_0_0.OnClickBtn(arg_136_0, arg_136_1, arg_136_2)
	if arg_136_1 == var_0_5 or arg_136_1 == var_0_7 or arg_136_1 == var_0_11 or arg_136_1 == var_0_12 then
		arg_136_0:OnPurchase(arg_136_2)
	elseif arg_136_1 == var_0_10 then
		arg_136_0:OnItemPurchase(arg_136_2)
	elseif arg_136_1 == var_0_6 then
		arg_136_0:OnActivity(arg_136_2)
	elseif arg_136_1 == var_0_8 then
		arg_136_0:OnBackyard(arg_136_2)
	elseif arg_136_1 == var_0_9 then
		if arg_136_0.mode == NewSkinShopScene.MODE_EXPERIENCE_FOR_ITEM then
			arg_136_0:OnExperience4Item(arg_136_2)
		else
			arg_136_0:OnExperience(arg_136_2)
		end
	end
end

function var_0_0.FlushGifgPackBtn(arg_137_0, arg_137_1)
	local var_137_0 = false
	local var_137_1
	local var_137_2
	local var_137_3

	for iter_137_0, iter_137_1 in pairs(arg_137_0.giftSkinCommodities) do
		for iter_137_2, iter_137_3 in ipairs(iter_137_1) do
			if iter_137_3.id == arg_137_1.id then
				var_137_0 = true

				break
			end
		end

		if var_137_0 then
			var_137_1 = arg_137_0.giftPackCommodities[iter_137_0]
			var_137_2 = arg_137_0.giftSkinCommodities[iter_137_0]
			var_137_3 = arg_137_0.giftSkinProbabilitys[iter_137_0]

			break
		end
	end

	if var_137_0 then
		setText(arg_137_0.giftPackBtn:Find("title"), i18n("skinshop_on_sale_tip_2"))
		onButton(arg_137_0, arg_137_0.giftPackBtn, function()
			if not var_137_1:isChargeType() then
				return
			end

			local var_138_0 = var_137_1:GetSkinProbability()
			local var_138_1 = getProxy(ShipSkinProxy):GetProbabilitySkins(var_138_0)

			if #var_138_0 <= 0 or #var_138_0 ~= #var_138_1 then
				arg_137_0:emit(LatestSkinShopMediator.OPEN_SCENE, {
					SCENE.CHARGE,
					{
						wrap = ChargeScene.TYPE_PICK
					}
				})
			else
				arg_137_0:emit(LatestSkinShopMediator.OPEN_GIFT_PACK_LAYER, var_137_1, var_137_2, var_137_3)
			end
		end, SFX_PANEL)
	else
		var_137_0 = getProxy(ActivityProxy):GetFakeGiftPackActivity(arg_137_1)

		if var_137_0 then
			setText(arg_137_0.giftPackBtn:Find("title"), i18n("skinshop_on_sale_tip"))
			onButton(arg_137_0, arg_137_0.giftPackBtn, function()
				arg_137_0:emit(LatestSkinShopMediator.OPEN_GIFT_ACT_LAYER, var_137_0.id)
			end, SFX_PANEL)
		end
	end

	setActive(arg_137_0.giftPackBtn, var_137_0)
end

function var_0_0.SetGiftPackLayer(arg_140_0)
	return
end

function var_0_0.OnPurchase(arg_141_0, arg_141_1)
	if arg_141_1.type ~= Goods.TYPE_SKIN then
		return
	end

	if arg_141_1:isShopDiscount() then
		arg_141_0:emit(LatestSkinShopMediator.ON_SHOPPING, arg_141_1.id, 1)
	elseif arg_141_1:isDisCount() and arg_141_1:IsItemDiscountType() then
		arg_141_0:emit(LatestSkinShopMediator.ON_SHOPPING_BY_ACT, arg_141_1.id, 1)
	else
		arg_141_0:emit(LatestSkinShopMediator.ON_SHOPPING, arg_141_1.id, 1)
	end
end

function var_0_0.OnItemPurchase(arg_142_0, arg_142_1)
	if arg_142_1.type ~= Goods.TYPE_SKIN then
		return
	end

	local var_142_0 = arg_142_1:GetVoucherIdList()
	local var_142_1 = getProxy(BagProxy):GetExclusiveDiscountItem4Shop(arg_142_1.id)
	local var_142_2 = arg_142_1:GetMeshImageSkinExchangeItems()

	if #var_142_0 <= 0 and #var_142_1 <= 0 and #var_142_2 <= 0 then
		return
	end

	local var_142_3 = {}

	for iter_142_0, iter_142_1 in ipairs(var_142_0) do
		table.insert(var_142_3, iter_142_1)
	end

	for iter_142_2, iter_142_3 in ipairs(var_142_1) do
		table.insert(var_142_3, iter_142_3.id)
	end

	local var_142_4 = {}

	for iter_142_4, iter_142_5 in ipairs(var_142_2) do
		table.insert(var_142_4, iter_142_5.id)
	end

	local var_142_5 = arg_142_0.skinId
	local var_142_6 = pg.ship_skin_template[var_142_5]
	local var_142_7 = SwitchSpecialChar(var_142_6.name, true)

	arg_142_0:ShowVoucherMsgBox(var_142_3, var_142_4, var_142_5, var_142_7, arg_142_1)
end

function var_0_0.ShowVoucherMsgBox(arg_143_0, arg_143_1, arg_143_2, arg_143_3, arg_143_4, arg_143_5)
	if #arg_143_1 <= 0 and #arg_143_2 <= 0 then
		return
	end

	local var_143_0 = {
		itemList = arg_143_1,
		meshImageItemList = arg_143_2,
		skinId = arg_143_3,
		skinName = arg_143_4,
		price = arg_143_5:GetPrice(),
		onYes = function(arg_144_0)
			if arg_144_0 then
				if Item.New({
					id = arg_144_0
				}):IsMeshImageSkinExchangeType() then
					arg_143_0:emit(LatestSkinShopMediator.ON_ITEM_PURCHASE_4_MESHIMAGE, arg_144_0, arg_143_3, arg_143_5.id)
				else
					arg_143_0:emit(LatestSkinShopMediator.ON_ITEM_PURCHASE, arg_144_0, arg_143_5.id)
				end
			else
				arg_143_0:emit(LatestSkinShopMediator.ON_SHOPPING, arg_143_5.id, 1)
			end
		end
	}

	if #arg_143_1 > 0 and #arg_143_2 > 0 then
		arg_143_0.voucherMulOpMsgBox:ExecuteAction("Show", var_143_0)
	else
		arg_143_0.voucherMsgBox:ExecuteAction("Show", var_143_0)
	end
end

function var_0_0.OnActivity(arg_145_0, arg_145_1)
	local var_145_0 = arg_145_1:getConfig("time")
	local var_145_1 = arg_145_1:getConfig("activity")
	local var_145_2 = getProxy(ActivityProxy):getActivityById(var_145_1)

	if var_145_1 == 0 and pg.TimeMgr.GetInstance():inTime(var_145_0) or var_145_2 and not var_145_2:isEnd() then
		if arg_145_1.type == Goods.TYPE_ACTIVITY then
			arg_145_0:emit(LatestSkinShopMediator.GO_SHOPS_LAYER, arg_145_1:getConfig("activity"))
		elseif arg_145_1.type == Goods.TYPE_ACTIVITY_EXTRA then
			local var_145_3 = arg_145_1:getConfig("scene")

			if var_145_3 and #var_145_3 > 0 then
				arg_145_0:emit(LatestSkinShopMediator.OPEN_SCENE, var_145_3)
			else
				arg_145_0:emit(LatestSkinShopMediator.OPEN_ACTIVITY, var_145_1)
			end
		end
	else
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_not_start"))
	end
end

function var_0_0.OnBackyard(arg_146_0, arg_146_1)
	if not pg.SystemOpenMgr.GetInstance():isOpenSystem(getProxy(PlayerProxy):getRawData().level, "BackYardMediator") then
		local var_146_0 = pg.open_systems_limited[1]

		pg.TipsMgr.GetInstance():ShowTips(i18n("no_open_system_tip", var_146_0.name, var_146_0.level))

		return
	end

	arg_146_0:emit(LatestSkinShopMediator.ON_BACKYARD_SHOP)
end

function var_0_0.OnExperience(arg_147_0, arg_147_1)
	local var_147_0 = arg_147_0.skinId
	local var_147_1 = getProxy(ShipSkinProxy):getSkinById(var_147_0)

	if var_147_1 and not var_147_1:isExpireType() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("already_have_the_skin"))

		return
	end

	local var_147_2 = arg_147_1:getConfig("resource_num")
	local var_147_3 = arg_147_1:getConfig("time_second") * var_147_2
	local var_147_4, var_147_5, var_147_6, var_147_7 = pg.TimeMgr.GetInstance():parseTimeFrom(var_147_3)
	local var_147_8 = pg.ship_skin_template[arg_147_0.skinId].name

	pg.MsgboxMgr.GetInstance():ShowMsgBox({
		content = i18n("exchange_limit_skin_tip", var_147_2, var_147_8, var_147_4, var_147_5),
		onYes = function()
			if getProxy(PlayerProxy):getRawData():getSkinTicket() < var_147_2 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_item_1"))

				return
			end

			arg_147_0:emit(LatestSkinShopMediator.ON_SHOPPING, arg_147_1.id, 1)
		end
	})
end

function var_0_0.OnExperience4Item(arg_149_0, arg_149_1)
	local var_149_0 = arg_149_0.skinId
	local var_149_1 = getProxy(ShipSkinProxy):getSkinById(var_149_0)

	if var_149_1 and not var_149_1:isExpireType() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("already_have_the_skin"))

		return
	end

	local var_149_2 = arg_149_1:getConfig("resource_num")
	local var_149_3 = arg_149_1:getConfig("time_second") * var_149_2
	local var_149_4, var_149_5, var_149_6, var_149_7 = pg.TimeMgr.GetInstance():parseTimeFrom(var_149_3)
	local var_149_8 = pg.ship_skin_template[arg_149_0.skinId].name
	local var_149_9 = getProxy(BagProxy):GetSkinExperienceItems()
	local var_149_10 = _.detect(var_149_9, function(arg_150_0)
		return arg_150_0:CanUseForShop(arg_149_1.id)
	end)

	pg.MsgboxMgr.GetInstance():ShowMsgBox({
		content = i18n("exchange_limit_skin_tip", var_149_2, var_149_8, var_149_4, var_149_5),
		onYes = function()
			if not var_149_10 or var_149_10.count < var_149_2 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_item_1"))

				return
			end

			arg_149_0:emit(LatestSkinShopMediator.ON_ITEM_EXPERIENCE, var_149_10.id, arg_149_1.id, 1)
		end
	})
end

function var_0_0.OnOpenSkinCouponMultiMsgBox(arg_152_0, arg_152_1)
	arg_152_0.skinCouponMultiMsgBox = arg_152_0.skinCouponMultiMsgBox or SkinCouponMultiMsgBox.New(pg.UIMgr.GetInstance().OverlayMain, arg_152_0)
	arg_152_1 = arg_152_1 or {}
	arg_152_1.commodityID = arg_152_0.selectedId

	arg_152_0.skinCouponMultiMsgBox:ExecuteAction("Show", arg_152_1)
end

function var_0_0.SetFilterPanel(arg_153_0)
	local var_153_0 = arg_153_0.filterContent:Find("own/options")
	local var_153_1 = arg_153_0.filterContent:Find("type/options")
	local var_153_2 = arg_153_0.filterContent:Find("shipHave/options")
	local var_153_3 = arg_153_0.filterContent:Find("camp/options")
	local var_153_4 = arg_153_0.filterContent:Find("rarity/options")
	local var_153_5 = arg_153_0.filterContent:Find("shipType/options")
	local var_153_6 = arg_153_0.filterContent:Find("themeType/options")
	local var_153_7 = arg_153_0.filterContent:Find("tag/options")

	arg_153_0:SetOptionList(var_153_3, ShipIndexConst.CampNames, true)
	arg_153_0:SetOptionList(var_153_4, ShipIndexConst.RarityNames, true)
	arg_153_0:SetOptionList(var_153_5, ShipIndexConst.TypeNames, true)
	arg_153_0:SetOptionList(var_153_6, arg_153_0.classifyNames)
	arg_153_0:SetSingleOptions(var_153_0, "ownType")
	arg_153_0:SetMultiOptions(var_153_1, "typeType")
	arg_153_0:SetSingleOptions(var_153_2, "shipHaveType")
	arg_153_0:SetMultiOptions(var_153_3, "campType")
	arg_153_0:SetMultiOptions(var_153_4, "rarityType")
	arg_153_0:SetMultiOptions(var_153_5, "shipType")
	arg_153_0:SetMultiOptions(var_153_6, "themeType")
	arg_153_0:SetMultiOptions(var_153_7, "tagType")
	arg_153_0:HideEmptyOptions()
	onButton(arg_153_0, arg_153_0.filterUI:Find("bg"), function()
		for iter_154_0, iter_154_1 in pairs(arg_153_0.filterValues) do
			arg_153_0.filterValuesTemp[iter_154_0] = Clone(arg_153_0.filterValues[iter_154_0])
		end

		setActive(arg_153_0.filterUI, false)
	end, SFX_PANEL)
	onButton(arg_153_0, arg_153_0.filterUI:Find("panelMask/panel/closeBtn"), function()
		for iter_155_0, iter_155_1 in pairs(arg_153_0.filterValues) do
			arg_153_0.filterValuesTemp[iter_155_0] = Clone(arg_153_0.filterValues[iter_155_0])
		end

		setActive(arg_153_0.filterUI, false)
	end, SFX_PANEL)
	onButton(arg_153_0, arg_153_0.filterUI:Find("panelMask/panel/bottom/ok"), function()
		for iter_156_0, iter_156_1 in pairs(arg_153_0.filterValues) do
			arg_153_0.filterValues[iter_156_0] = Clone(arg_153_0.filterValuesTemp[iter_156_0])
		end

		setActive(arg_153_0.filterUI, false)
		arg_153_0:Refresh(true)
	end, SFX_PANEL)
end

function var_0_0.OpenFilterPanel(arg_157_0)
	setActive(arg_157_0.filterUI, true)

	local var_157_0 = arg_157_0.filterContent:Find("own/options")
	local var_157_1 = arg_157_0.filterContent:Find("type/options")
	local var_157_2 = arg_157_0.filterContent:Find("shipHave/options")
	local var_157_3 = arg_157_0.filterContent:Find("camp/options")
	local var_157_4 = arg_157_0.filterContent:Find("rarity/options")
	local var_157_5 = arg_157_0.filterContent:Find("shipType/options")
	local var_157_6 = arg_157_0.filterContent:Find("themeType/options")
	local var_157_7 = arg_157_0.filterContent:Find("tag/options")

	arg_157_0:SetSingleOptions(var_157_0, "ownType", true)
	arg_157_0:SetMultiOptions(var_157_1, "typeType", true)
	arg_157_0:SetSingleOptions(var_157_2, "shipHaveType", true)
	arg_157_0:SetMultiOptions(var_157_3, "campType", true)
	arg_157_0:SetMultiOptions(var_157_4, "rarityType", true)
	arg_157_0:SetMultiOptions(var_157_5, "shipType", true)
	arg_157_0:SetMultiOptions(var_157_6, "themeType", true)
	arg_157_0:SetMultiOptions(var_157_7, "tagType", true)
end

function var_0_0.SetOptionList(arg_158_0, arg_158_1, arg_158_2, arg_158_3)
	local var_158_0 = UIItemList.New(arg_158_1, arg_158_1:GetChild(0))

	var_158_0:make(function(arg_159_0, arg_159_1, arg_159_2)
		if arg_159_0 == UIItemList.EventUpdate then
			local var_159_0 = arg_158_2[arg_159_1 + 1]

			if arg_158_3 then
				var_159_0 = i18n(var_159_0)
			end

			arg_159_2.name = arg_159_1

			setScrollText(arg_159_2:Find("mask/Text"), var_159_0)
		end
	end)
	var_158_0:align(#arg_158_2)
end

function var_0_0.SetSingleOptions(arg_160_0, arg_160_1, arg_160_2, arg_160_3)
	for iter_160_0 = 0, arg_160_1.childCount - 1 do
		local var_160_0 = arg_160_1:GetChild(iter_160_0)

		arg_160_0:SetOptionSelect(arg_160_1:GetChild(iter_160_0), iter_160_0 == arg_160_0.filterValuesTemp[arg_160_2])

		if not arg_160_3 then
			onButton(arg_160_0, var_160_0, function()
				arg_160_0.filterValuesTemp[arg_160_2] = iter_160_0

				for iter_161_0 = 0, arg_160_1.childCount - 1 do
					arg_160_0:SetOptionSelect(arg_160_1:GetChild(iter_161_0), iter_161_0 == iter_160_0)
				end
			end, SFX_PANEL)
		end
	end
end

function var_0_0.SetMultiOptions(arg_162_0, arg_162_1, arg_162_2, arg_162_3)
	for iter_162_0 = 0, arg_162_1.childCount - 1 do
		local var_162_0 = arg_162_1:GetChild(iter_162_0)

		arg_162_0:SetOptionSelect(arg_162_1:GetChild(iter_162_0), table.contains(arg_162_0.filterValuesTemp[arg_162_2], iter_162_0))

		if not arg_162_3 then
			onButton(arg_162_0, var_162_0, function()
				if iter_162_0 == 0 then
					arg_162_0.filterValuesTemp[arg_162_2] = {
						0
					}

					for iter_163_0 = 0, arg_162_1.childCount - 1 do
						arg_162_0:SetOptionSelect(arg_162_1:GetChild(iter_163_0), iter_163_0 == 0)
					end
				else
					table.removebyvalue(arg_162_0.filterValuesTemp[arg_162_2], 0)

					if table.contains(arg_162_0.filterValuesTemp[arg_162_2], iter_162_0) then
						table.removebyvalue(arg_162_0.filterValuesTemp[arg_162_2], iter_162_0)
					else
						table.insert(arg_162_0.filterValuesTemp[arg_162_2], iter_162_0)
					end

					local var_163_0 = true

					for iter_163_1 = 1, arg_162_1.childCount - 1 do
						if not table.contains(arg_162_0.filterValuesTemp[arg_162_2], iter_163_1) and arg_162_1:GetChild(iter_163_1).gameObject.activeSelf then
							var_163_0 = false

							break
						end
					end

					if #arg_162_0.filterValuesTemp[arg_162_2] == 0 then
						var_163_0 = true
					end

					if var_163_0 and arg_162_2 ~= "tagType" then
						arg_162_0.filterValuesTemp[arg_162_2] = {
							0
						}
					end

					for iter_163_2 = 0, arg_162_1.childCount - 1 do
						arg_162_0:SetOptionSelect(arg_162_1:GetChild(iter_163_2), table.contains(arg_162_0.filterValuesTemp[arg_162_2], iter_163_2))
					end
				end
			end, SFX_PANEL)
		end
	end
end

function var_0_0.SetOptionSelect(arg_164_0, arg_164_1, arg_164_2)
	setActive(arg_164_1:Find("selectedFrame"), arg_164_2)

	local var_164_0

	if IsNil(arg_164_1:Find("Text")) then
		var_164_0 = arg_164_1:Find("mask/Text"):GetComponent(typeof(Text))
	else
		var_164_0 = arg_164_1:Find("Text"):GetComponent(typeof(Text))
	end

	if arg_164_2 then
		var_164_0.color = Color.New(1, 1, 1, 1)
	else
		var_164_0.color = Color.New(0, 0, 0, 0.5)
	end
end

function var_0_0.HideEmptyOptions(arg_165_0, arg_165_1, arg_165_2)
	local var_165_0 = {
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

	for iter_165_0, iter_165_1 in ipairs(arg_165_0.commodities) do
		local var_165_1 = iter_165_1:getSkinId()
		local var_165_2 = ShipSkin.New({
			id = var_165_1
		})
		local var_165_3 = arg_165_0:GetSkinType(var_165_2)

		for iter_165_2, iter_165_3 in ipairs(var_165_3) do
			if not table.keyof(var_165_0.typeType, iter_165_3) then
				table.insert(var_165_0.typeType, iter_165_3)
			end
		end

		local var_165_4 = arg_165_0:GetShipHave(var_165_2)

		if not table.keyof(var_165_0.shipHaveType, var_165_4) then
			table.insert(var_165_0.shipHaveType, var_165_4)
		end

		local var_165_5 = arg_165_0:GetCampType(var_165_2)

		if not table.keyof(var_165_0.campType, var_165_5) then
			table.insert(var_165_0.campType, var_165_5)
		end

		local var_165_6 = arg_165_0:GetRarityType(var_165_2)

		if not table.keyof(var_165_0.rarityType, var_165_6) then
			table.insert(var_165_0.rarityType, var_165_6)
		end

		local var_165_7 = arg_165_0:GetShipType(var_165_2)

		if not table.keyof(var_165_0.shipType, var_165_7) then
			table.insert(var_165_0.shipType, var_165_7)
		end

		local var_165_8 = arg_165_0:GetTagType(iter_165_1)

		if not table.keyof(var_165_0.tagType, var_165_8) then
			table.insert(var_165_0.tagType, var_165_8)
		end
	end

	for iter_165_4, iter_165_5 in pairs(var_165_0) do
		table.sort(iter_165_5, function(arg_166_0, arg_166_1)
			return arg_166_0 < arg_166_1
		end)
	end

	for iter_165_6 = 1, arg_165_0.uiTypeOptions.childCount - 1 do
		setActive(arg_165_0.uiTypeOptions:GetChild(iter_165_6), table.contains(var_165_0.typeType, iter_165_6))
	end

	for iter_165_7 = 1, arg_165_0.uiShipHaveOptions.childCount - 1 do
		setActive(arg_165_0.uiShipHaveOptions:GetChild(iter_165_7), table.contains(var_165_0.shipHaveType, iter_165_7))
	end

	for iter_165_8 = 1, arg_165_0.uiCampOptions.childCount - 1 do
		setActive(arg_165_0.uiCampOptions:GetChild(iter_165_8), table.contains(var_165_0.campType, iter_165_8))
	end

	for iter_165_9 = 1, arg_165_0.uiRrarityOptions.childCount - 1 do
		setActive(arg_165_0.uiRrarityOptions:GetChild(iter_165_9), table.contains(var_165_0.rarityType, iter_165_9))
	end

	for iter_165_10 = 1, arg_165_0.uiShipTypeOptions.childCount - 1 do
		setActive(arg_165_0.uiShipTypeOptions:GetChild(iter_165_10), table.contains(var_165_0.shipType, iter_165_10))
	end

	for iter_165_11 = 1, arg_165_0.uiTagTypeOptions.childCount - 1 do
		setActive(arg_165_0.uiTagTypeOptions:GetChild(iter_165_11), table.contains(var_165_0.tagType, iter_165_11))
	end
end

function var_0_0.GetSkinType(arg_167_0, arg_167_1)
	local var_167_0 = {}

	if arg_167_1:IsLive2d() or arg_167_1:IsLive2dPlus() then
		table.insert(var_167_0, 1)
	end

	if not arg_167_1:IsLive2d() and not arg_167_1:IsLive2dPlus() and not arg_167_1:IsSpine() and not arg_167_1:IsSpinePlus() then
		table.insert(var_167_0, 2)
	end

	if arg_167_1:IsSpine() or arg_167_1:IsSpinePlus() then
		table.insert(var_167_0, 3)
	end

	if arg_167_1:IsBG() then
		table.insert(var_167_0, 4)
	end

	if arg_167_1:IsDbg() then
		table.insert(var_167_0, 5)
	end

	if arg_167_1:isBgm() then
		table.insert(var_167_0, 6)
	end

	return var_167_0
end

function var_0_0.GetShipHave(arg_168_0, arg_168_1)
	if arg_168_1:CantUse() then
		return 2
	else
		return 1
	end
end

function var_0_0.GetCampType(arg_169_0, arg_169_1)
	local var_169_0 = arg_169_1:GetDefaultShipConfig()

	if not var_169_0 then
		return 0
	end

	local var_169_1 = arg_169_0:ToVShip(var_169_0):getNation()
	local var_169_2 = ShipIndexCfg.camp

	for iter_169_0, iter_169_1 in ipairs(var_169_2) do
		for iter_169_2, iter_169_3 in ipairs(iter_169_1.types) do
			if iter_169_3 == Nation.LINK then
				if var_169_1 >= Nation.LINK then
					return iter_169_0 - 1
				end
			elseif var_169_1 == iter_169_3 then
				return iter_169_0 - 1
			end
		end
	end

	return 0
end

function var_0_0.GetRarityType(arg_170_0, arg_170_1)
	local var_170_0 = arg_170_1:GetDefaultShipConfig()

	if not var_170_0 then
		return 0
	end

	local var_170_1 = arg_170_0:ToVShip(var_170_0):getRarity()
	local var_170_2 = ShipIndexCfg.rarity

	for iter_170_0, iter_170_1 in ipairs(var_170_2) do
		if table.contains(iter_170_1.types, var_170_1) then
			return iter_170_0 - 1
		end
	end

	return 0
end

function var_0_0.GetShipType(arg_171_0, arg_171_1)
	local var_171_0 = arg_171_1:GetDefaultShipConfig()

	if not var_171_0 then
		return 0
	end

	local var_171_1 = arg_171_0:ToVShip(var_171_0):getShipType()
	local var_171_2 = ShipIndexCfg.type

	for iter_171_0, iter_171_1 in ipairs(var_171_2) do
		for iter_171_2, iter_171_3 in pairs(iter_171_1) do
			if table.keyof(iter_171_3, var_171_1) then
				return iter_171_0 - 1
			end
		end
	end

	return 0
end

function var_0_0.GetTagType(arg_172_0, arg_172_1)
	local var_172_0 = table.contains(arg_172_0.returnSkins, arg_172_1.id)
	local var_172_1 = NewShopSkinCard.GetTagId(arg_172_1, var_172_0)

	if var_172_1 > 0 then
		return var_172_1
	else
		return 0
	end
end

function var_0_0.GetSkinClassify(arg_173_0)
	arg_173_0.classifyIds = {}
	arg_173_0.classifyNames = {}

	local var_173_0 = {}
	local var_173_1 = {}

	for iter_173_0, iter_173_1 in ipairs(arg_173_0.commodities) do
		local var_173_2 = arg_173_0:GetShopTypeIdBySkinId(iter_173_1:getSkinId())
		local var_173_3 = var_173_2 == 0 and var_0_17 or var_173_2

		var_173_1[var_173_3] = (var_173_1[var_173_3] or 0) + 1
	end

	local var_173_4 = {}

	for iter_173_2, iter_173_3 in ipairs(arg_173_0.returnSkins) do
		var_173_4[iter_173_3] = true
	end

	if underscore.any(arg_173_0.commodities, function(arg_174_0)
		return var_173_4[arg_174_0.id]
	end) then
		table.insert(var_173_0, var_0_15)
	end

	for iter_173_4, iter_173_5 in ipairs(pg.skin_page_template.all) do
		if iter_173_5 ~= var_0_18 and iter_173_5 ~= var_0_19 and (var_173_1[iter_173_5] or 0) > 0 then
			table.insert(var_173_0, iter_173_5)
		end
	end

	if arg_173_0.mode == var_0_0.MODE_EXPERIENCE then
		table.insert(var_173_0, 1, var_0_14)
	end

	if arg_173_0.mode == var_0_0.MODE_EXPERIENCE_FOR_ITEM then
		table.insert(var_173_0, 1, var_0_16)
	end

	table.insert(var_173_0, 1, var_0_13)

	arg_173_0.classifyIds = var_173_0

	for iter_173_6, iter_173_7 in ipairs(arg_173_0.classifyIds) do
		if iter_173_7 == var_0_13 then
			table.insert(arg_173_0.classifyNames, i18n("shop_filter_all"))
		elseif iter_173_7 == var_0_14 or iter_173_7 == var_0_16 then
			table.insert(arg_173_0.classifyNames, i18n("shop_filter_trial"))
		elseif iter_173_7 == var_0_15 then
			table.insert(arg_173_0.classifyNames, i18n("shop_filter_retro"))
		else
			table.insert(arg_173_0.classifyNames, pg.skin_page_template[iter_173_7].name)
		end
	end
end

function var_0_0.GetShopTypeIdBySkinId(arg_175_0, arg_175_1)
	local var_175_0 = pg.ship_skin_template.get_id_list_by_shop_type_id

	if not arg_175_0.shopTypeIdList then
		arg_175_0.shopTypeIdList = {}
	end

	if arg_175_0.shopTypeIdList[arg_175_1] then
		return arg_175_0.shopTypeIdList[arg_175_1]
	end

	for iter_175_0, iter_175_1 in pairs(var_175_0) do
		for iter_175_2, iter_175_3 in ipairs(iter_175_1) do
			arg_175_0.shopTypeIdList[iter_175_3] = iter_175_0

			if iter_175_3 == arg_175_1 then
				return iter_175_0
			end
		end
	end
end

function var_0_0.OnShopping(arg_176_0, arg_176_1)
	if not arg_176_0.showingCommodity then
		return
	end

	if arg_176_0.purchaseView and arg_176_0.purchaseView:GetLoaded() then
		arg_176_0.purchaseView:Hide()
	end

	if arg_176_0.showingCommodity.id == arg_176_1 then
		arg_176_0.pendingSelectId = arg_176_0:GetNextCommodityIndex(arg_176_1)

		arg_176_0:GetAllCommodities()
		arg_176_0:Refresh(false)
	end
end

function var_0_0.OnFurnitureUpdate(arg_177_0, arg_177_1)
	if not arg_177_0.showingCommodity then
		return
	end

	local var_177_0 = arg_177_0.showingCommodity.id

	if Goods.ExistFurniture(var_177_0) and Goods.Id2FurnitureId(var_177_0) == arg_177_1 then
		arg_177_0:GetAllCommodities()
		arg_177_0:Refresh(true)
	end
end

function var_0_0.CheckDownloadSkinList(arg_178_0, arg_178_1)
	local var_178_0 = {}

	if not arg_178_0.commodities then
		arg_178_0.commodities = {}
	end

	for iter_178_0, iter_178_1 in ipairs(arg_178_0.commodities) do
		PaintingGroupConst.AddPaintingNameBySkinID(var_178_0, iter_178_1:getSkinId())
	end

	local var_178_1 = {
		showMask = true,
		isShowBox = true,
		paintingNameList = var_178_0,
		finishFunc = arg_178_1
	}

	PaintingGroupConst.PaintingDownload(var_178_1)
end

function var_0_0.willExit(arg_179_0)
	arg_179_0._isDispose = true

	arg_179_0:ClearCards()

	arg_179_0.spriteCache = nil

	ClearLScrollrect(arg_179_0.scrollrect)
	ClearLScrollrect(arg_179_0.scrollrect)
	pg.DynamicBgMgr.GetInstance():ClearBg(arg_179_0:getUIName())

	if arg_179_0.voucherMsgBox then
		arg_179_0.voucherMsgBox:Destroy()

		arg_179_0.voucherMsgBox = nil
	end

	if arg_179_0.skinCouponMultiMsgBox then
		arg_179_0.skinCouponMultiMsgBox:Destroy()

		arg_179_0.skinCouponMultiMsgBox = nil
	end

	if arg_179_0.voucherMulOpMsgBox then
		arg_179_0.voucherMulOpMsgBox:Destroy()

		arg_179_0.voucherMulOpMsgBox = nil
	end

	if arg_179_0.skinCouponMultiMsgBox then
		arg_179_0.skinCouponMultiMsgBox:Destroy()

		arg_179_0.skinCouponMultiMsgBox = nil
	end

	if arg_179_0.purchaseView then
		arg_179_0.purchaseView:Destroy()

		arg_179_0.purchaseView = nil
	end

	for iter_179_0, iter_179_1 in pairs(arg_179_0.downloads) do
		iter_179_1:Dispose()
	end

	arg_179_0.downloads = {}

	arg_179_0:ClearPainting(false, arg_179_0.paintingState)

	if arg_179_0.interactionPreview then
		arg_179_0.interactionPreview:Dispose()

		arg_179_0.interactionPreview = nil
	end

	arg_179_0:disposeEvent()
	arg_179_0:ClearTimer()
	arg_179_0:ReturnChar()
	arg_179_0._paintingManager:Dispose()
	arg_179_0:UnOverlay()
end

function var_0_0.GetNextCommodityIndex(arg_180_0, arg_180_1)
	for iter_180_0, iter_180_1 in ipairs(arg_180_0.displays) do
		if iter_180_1.id == arg_180_1 then
			if iter_180_0 == #arg_180_0.displays then
				return arg_180_1
			end

			return arg_180_0.displays[iter_180_0 + 1].id
		end
	end
end

function var_0_0.onBackPressed(arg_181_0)
	pg.m02:sendNotification(NewShopMainScene.CLOSE_VIEW)
end

return var_0_0
