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
local var_0_12 = -1
local var_0_13 = -2
local var_0_14 = -3
local var_0_15 = -4
local var_0_16 = 9999
local var_0_17 = 9997
local var_0_18 = 9998

var_0_0.EVT_SHOW_OR_HIDE_PURCHASE_VIEW = "NewSkinShopMainView:EVT_SHOW_OR_HIDE_PURCHASE_VIEW"
var_0_0.EVT_ON_PURCHASE = "NewSkinShopMainView:EVT_ON_PURCHASE"

function var_0_0.Ctor(arg_1_0)
	var_0_0.super.Ctor(arg_1_0)
end

local function var_0_19(arg_2_0)
	if not var_0_0.obtainBtnSpriteNames then
		var_0_0.obtainBtnSpriteNames = {
			[var_0_4] = "yigoumai_button",
			[var_0_5] = "goumai_button",
			[var_0_6] = "qianwanghuoqu_button",
			[var_0_7] = "item_buy",
			[var_0_8] = "furniture_shop",
			[var_0_9] = "tiyan_btn",
			[var_0_10] = "item_buy",
			[var_0_11] = "buy_with_gift"
		}
	end

	return var_0_0.obtainBtnSpriteNames[arg_2_0]
end

function var_0_0.getUIName(arg_3_0)
	return "LatestSkinShopUI"
end

function var_0_0.getGroupName(arg_4_0)
	return "NewShopMainScene"
end

function var_0_0.getResource(arg_5_0)
	local var_5_0 = arg_5_0.contextData
	local var_5_1 = {
		"ui/LatestSkinShopUI",
		"ui/SkinShopUI_atlas",
		"skinicon"
	}
	local var_5_2 = pg.ship_skin_template

	local function var_5_3(arg_6_0)
		local var_6_0 = Goods.Create({
			shop_id = arg_6_0
		}, Goods.TYPE_CHARGE)
		local var_6_1 = getProxy(ShopsProxy):getChargedList() or {}
		local var_6_2 = ChargeConst.getBuyCount(var_6_1, var_6_0.id)

		var_6_0:updateBuyCount(var_6_2)

		return var_6_0
	end

	local function var_5_4()
		if var_5_0.skinCommodities then
			return var_5_0.skinCommodities
		end

		if var_5_0.commodityId or var_5_0.giftPackCommodity then
			local var_7_0 = (var_5_0.giftPackCommodity or var_5_3(var_5_0.commodityId)):GetSkinProbability()

			return getProxy(ShipSkinProxy):GetProbabilitySkins(var_7_0)
		end

		local var_7_1 = var_5_0.type or var_0_0.TYPE_PERMANANT_SKIN
		local var_7_2 = var_5_0.mode or var_0_0.MODE_OVERVIEW
		local var_7_3 = {}

		if var_7_1 == var_0_0.TYPE_NEW_SKIN then
			var_7_3 = getProxy(ShipSkinProxy):GetInTimeSkins()
		elseif var_7_1 == var_0_0.TYPE_PERMANANT_SKIN then
			var_7_3 = getProxy(ShipSkinProxy):GetPermanentSkins()
		end

		if LOCK_SKIN_US then
			local var_7_4 = pg.gameset.levellimit_skintype.key_value
			local var_7_5 = pg.gameset.levellimit_skintype.description

			if var_7_4 >= getProxy(PlayerProxy):getData().level then
				var_7_3 = _.filter(var_7_3, function(arg_8_0)
					local var_8_0 = arg_8_0:getSkinId()
					local var_8_1 = var_5_2[var_8_0].shop_type_id

					return table.contains(var_7_5, var_8_1)
				end)
			end
		end

		if var_7_2 == var_0_0.MODE_OVERVIEW then
			for iter_7_0 = #var_7_3, 1, -1 do
				if var_7_3[iter_7_0]:getConfig("genre") == ShopArgs.SkinShopTimeLimit then
					table.remove(var_7_3, iter_7_0)
				end
			end
		end

		return var_7_3
	end

	local var_5_5 = (function(arg_9_0)
		local var_9_0 = {}

		for iter_9_0, iter_9_1 in ipairs(arg_9_0) do
			local var_9_1 = iter_9_1:getSkinId()
			local var_9_2 = var_5_2[var_9_1]

			table.insertto(var_9_0, ResPathSupport.GetPaintingShipYardIconListByPaintingName(var_9_2.prefab))
			table.insertto(var_9_0, ResPathSupport.GetSpineQIconListByPrefabName(var_9_2.painting))
			table.insertto(var_9_0, ResPathSupport.GetSpineCharListByPrefabName(var_9_2.prefab))
			table.insertto(var_9_0, ResPathSupport.GetShopPaintingListByPaintingName(var_9_2.painting))
			PaintingGroupConst.AddPaintingNameBySkinID(var_9_0, var_9_1)
			table.insertto(var_9_0, ResPathSupport.GetShipSkinLive2DList(var_9_1))
			table.insertto(var_9_0, ResPathSupport.GetShipSkinSpinePaintingList(var_9_1))
			table.insertto(var_9_0, ResPathSupport.GetShipSkinBgList(var_9_1))

			if iter_9_1.type == Goods.TYPE_SKIN then
				local var_9_3 = iter_9_1:getConfig("resource_type")
				local var_9_4 = Item.getConfigData(id2ItemId(var_9_3))

				table.insert(var_9_0, var_9_4.icon)
			end
		end

		return var_9_0
	end)(var_5_4())

	return ResPathSupport.UniqueLuaArr(ResPathSupport.MergeLuaArr(var_0_0.super.getResource(arg_5_0, var_5_0), var_5_1, var_5_5))
end

function var_0_0.init(arg_10_0)
	arg_10_0.bgs = arg_10_0._tf:Find("bgs")
	arg_10_0.adapt = arg_10_0._tf:Find("adapt")
	arg_10_0.top = arg_10_0.adapt:Find("top")
	arg_10_0.bottom = arg_10_0.adapt:Find("bottom")
	arg_10_0.right = arg_10_0.adapt:Find("right")
	arg_10_0.subPage = arg_10_0.adapt:Find("subPage")
	arg_10_0.resources = arg_10_0.adapt:Find("top/resources")
	arg_10_0.limitTime = arg_10_0.adapt:Find("top/title/limit_time/Text")
	arg_10_0.skinName = arg_10_0.adapt:Find("top/title/skin_name_mask/skin_name")
	arg_10_0.shipName = arg_10_0.adapt:Find("top/title/name_mask/name")
	arg_10_0.changeSkin = arg_10_0.adapt:Find("top/change_skin")
	arg_10_0.changeSkinToggle = ChangeSkinToggle.New(findTF(arg_10_0.changeSkin, "toggle_ui"))
	arg_10_0.showOwnBtn = arg_10_0.adapt:Find("bottom/showOwnBtn")
	arg_10_0.filterBtn = arg_10_0.adapt:Find("bottom/filterBtn")
	arg_10_0.search = arg_10_0.adapt:Find("bottom/search")
	arg_10_0.scrollrect = arg_10_0.adapt:Find("bottom/scroll/content"):GetComponent("LScrollRect")
	arg_10_0.sdTg = arg_10_0.adapt:Find("right/sdTg")
	arg_10_0.hideUITg = arg_10_0.adapt:Find("right/hideUITg")
	arg_10_0.charContainer = arg_10_0.adapt:Find("right/char_container")
	arg_10_0.backChara = arg_10_0.charContainer:Find("bg/back/chara")
	arg_10_0.charTf = arg_10_0.charContainer:Find("char")
	arg_10_0.furnitureContainer = arg_10_0.charContainer:Find("fur")
	arg_10_0.switchPreviewBtn = arg_10_0.charContainer:Find("switch")
	arg_10_0.dynamicToggle = arg_10_0.adapt:Find("right/functionsAndTags/dynamic")
	arg_10_0.dynamicIcon = arg_10_0.adapt:Find("right/functionsAndTags/dynamic/icon")
	arg_10_0.showBgToggle = arg_10_0.adapt:Find("right/functionsAndTags/showBg")
	arg_10_0.dynamicResToggle = arg_10_0.adapt:Find("right/functionsAndTags/dynamic/l2d_res_state")
	arg_10_0.tagList = UIItemList.New(arg_10_0.adapt:Find("right/functionsAndTags/tags"), arg_10_0.adapt:Find("right/functionsAndTags/tags/tag"))
	arg_10_0.giftPackBtn = arg_10_0.adapt:Find("right/giftPackBtn")
	arg_10_0.price = arg_10_0.adapt:Find("right/price")
	arg_10_0.btnsList = {
		arg_10_0.price:Find("normal/btns"),
		arg_10_0.price:Find("charge/btns")
	}
	arg_10_0.filterUI = arg_10_0.adapt:Find("subPage/filterUI")
	arg_10_0.filterContent = arg_10_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content")
	arg_10_0.painting = arg_10_0._tf:Find("painting")
	arg_10_0.paintingTF = arg_10_0._tf:Find("painting/paint")
	arg_10_0.defaultPaintingPosition = arg_10_0.paintingTF.anchoredPosition
	arg_10_0.defaultPaintingScale = arg_10_0.paintingTF.localScale
	arg_10_0.live2dContainer = arg_10_0._tf:Find("painting/paint/live2d")
	arg_10_0.spTF = arg_10_0._tf:Find("painting/paint/spinePainting")
	arg_10_0.spBg = arg_10_0._tf:Find("painting/paintBg/spinePainting")

	setActive(arg_10_0.charContainer, false)
	setActive(arg_10_0.filterUI, false)

	arg_10_0.mainTitle = arg_10_0.adapt:Find("top/mainTitle")
	arg_10_0.backBtn = arg_10_0.adapt:Find("top/closeBtn")
	arg_10_0.homeBtn = arg_10_0.adapt:Find("top/homeBtn")
	arg_10_0.giftPack = arg_10_0.adapt:Find("giftPack")

	setActive(arg_10_0.mainTitle, false)
	setActive(arg_10_0.backBtn, false)
	setActive(arg_10_0.homeBtn, false)
	setActive(arg_10_0.giftPack, false)

	arg_10_0.downloads = {}
	arg_10_0.isToggleDynamic = false
	arg_10_0.isToggleShowBg = true
	arg_10_0.isPreviewFurniture = false
	arg_10_0.interactionPreview = BackYardInteractionPreview.New(arg_10_0.furnitureContainer, Vector3(0, 0, 0))
	arg_10_0.voucherMsgBox = SkinVoucherMsgBox.New(pg.UIMgr.GetInstance().OverlayMain)
	arg_10_0.voucherMulOpMsgBox = SkinVoucherMulOpMsgBox.New(pg.UIMgr.GetInstance().OverlayMain)
	arg_10_0.purchaseView = NewSkinShopPurchaseView.New(arg_10_0._tf, arg_10_0.event)

	arg_10_0:RegisterEvent()
	setText(arg_10_0._tf:Find("bgs/empty/Text"), i18n("shop_new_unfound"))
	setText(arg_10_0.adapt:Find("top/mainTitle/Text"), i18n("shop_new_shop"))
	setText(arg_10_0.filterBtn:Find("Text"), i18n("shop_new_sort"))
	setText(arg_10_0.search:Find("holder"), i18n("shop_new_search"))

	for iter_10_0, iter_10_1 in ipairs(arg_10_0.btnsList) do
		setText(iter_10_1:Find("yigoumai_button/Text"), i18n("shop_new_purchased"))
		setText(iter_10_1:Find("goumai_button/Text"), i18n("shop_new_purchase"))
		setText(iter_10_1:Find("qianwanghuoqu_button/Text"), i18n("shop_new_claim"))
		setText(iter_10_1:Find("furniture_shop/Text"), i18n("shop_new_furniture"))
		setText(iter_10_1:Find("item_buy/Text"), i18n("shop_new_discount"))
		setText(iter_10_1:Find("tiyan_btn/Text"), i18n("shop_new_try"))
		setText(iter_10_1:Find("buy_with_gift/Text"), i18n("shop_new_purchase"))
	end

	setText(arg_10_0.btnsList[2]:Find("buy_charge/Text"), i18n("shop_new_purchase"))
	setText(arg_10_0.price:Find("btn/tag/Text"), i18n("shop_new_gift"))
	setText(arg_10_0.giftPack:Find("panel/desc"), i18n("shop_new_gem_transform"))
	setText(arg_10_0.giftPack:Find("price/btns/yigoumai_button/Text"), i18n("shop_new_purchased"))
	setText(arg_10_0.filterUI:Find("panelMask/panel/title"), i18n("shop_new_sort"))
	setText(arg_10_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/own/subTitleFrame/subTitle"), i18n("shop_new_review"))
	setText(arg_10_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/own/options/0/Text"), i18n("shop_new_all"))
	setText(arg_10_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/own/options/1/Text"), i18n("shop_new_owned"))
	setText(arg_10_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/own/options/2/Text"), i18n("shop_new_havent_own"))
	setScrollText(arg_10_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/own/options/3/mask/Text"), i18n("shop_new_unused"))
	setText(arg_10_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/type/subTitleFrame/subTitle"), i18n("shop_new_type"))
	setText(arg_10_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/type/options/0/Text"), i18n("shop_new_all"))
	setText(arg_10_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/type/options/2/Text"), i18n("shop_new_static"))
	setText(arg_10_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/type/options/3/Text"), i18n("shop_new_dynamic"))
	setText(arg_10_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/type/options/4/Text"), i18n("shop_new_static_bg"))
	setText(arg_10_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/type/options/5/Text"), i18n("shop_new_dynamic_bg"))
	setText(arg_10_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/type/options/6/Text"), i18n("shop_new_bgm"))
	setText(arg_10_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/shipHave/subTitleFrame/subTitle"), i18n("shop_new_index"))
	setText(arg_10_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/shipHave/options/0/Text"), i18n("shop_new_all"))
	setText(arg_10_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/shipHave/options/1/Text"), i18n("shop_new_ship_owned"))
	setText(arg_10_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/shipHave/options/2/Text"), i18n("shop_new_ship_havent_owned"))
	setText(arg_10_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/camp/subTitleFrame/subTitle"), i18n("shop_new_nation"))
	setText(arg_10_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/rarity/subTitleFrame/subTitle"), i18n("shop_new_rarity"))
	setText(arg_10_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/shipType/subTitleFrame/subTitle"), i18n("shop_new_category"))
	setText(arg_10_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/themeType/subTitleFrame/subTitle"), i18n("shop_new_skin_theme"))
	setText(arg_10_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/subTitleFrame/subTitle"), i18n("skin_shop_tag"))
	setText(arg_10_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/options/0/Text"), i18n("skin_shop_tag_0"))
	setText(arg_10_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/options/1/Text"), i18n("skin_shop_tag_1"))
	setText(arg_10_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/options/2/Text"), i18n("skin_shop_tag_2"))
	setText(arg_10_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/options/3/Text"), i18n("skin_shop_tag_3"))
	setText(arg_10_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/options/4/Text"), i18n("skin_shop_tag_4"))
	setText(arg_10_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/options/5/Text"), i18n("skin_shop_tag_5"))
	setText(arg_10_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/options/6/Text"), i18n("skin_shop_tag_6"))
	setText(arg_10_0.filterUI:Find("panelMask/panel/bottom/ok/Text"), i18n("shop_new_confirm"))

	arg_10_0.uiOwnOptions = arg_10_0.filterContent:Find("own/options")
	arg_10_0.uiTypeOptions = arg_10_0.filterContent:Find("type/options")
	arg_10_0.uiShipHaveOptions = arg_10_0.filterContent:Find("shipHave/options")
	arg_10_0.uiCampOptions = arg_10_0.filterContent:Find("camp/options")
	arg_10_0.uiRrarityOptions = arg_10_0.filterContent:Find("rarity/options")
	arg_10_0.uiShipTypeOptions = arg_10_0.filterContent:Find("shipType/options")
	arg_10_0.uiThemeTypeOptions = arg_10_0.filterContent:Find("themeType/options")
	arg_10_0.uiTagTypeOptions = arg_10_0.filterContent:Find("tag/options")
	arg_10_0._paintingManager = PaintingFadeManager.New()

	arg_10_0._paintingManager:SetRawPaintingContainer(arg_10_0.paintingTF)
	arg_10_0:Overlay()
end

function var_0_0.Overlay(arg_11_0)
	arg_11_0:OverlayPanel(arg_11_0.adapt, {
		pbList = {
			arg_11_0.top:Find("title"),
			arg_11_0.top:Find("title/limit_time"),
			arg_11_0.top:Find("title/charaNameBg"),
			arg_11_0.showOwnBtn,
			arg_11_0.filterBtn,
			arg_11_0.search,
			arg_11_0.charContainer:Find("bg"),
			arg_11_0.price:Find("normal/consume"),
			arg_11_0.filterUI:Find("panelMask/panel")
		}
	})
end

function var_0_0.UnOverlay(arg_12_0)
	arg_12_0:UnOverlayPanel(arg_12_0.adapt, arg_12_0._tf)
end

function var_0_0.didEnter(arg_13_0)
	arg_13_0:InitData()
	arg_13_0:SetFilterPanel()
	arg_13_0:SetResource()

	if arg_13_0.mode == var_0_0.MODE_EXPERIENCE or arg_13_0.mode == var_0_0.MODE_EXPERIENCE_FOR_ITEM then
		pg.m02:sendNotification(NewShopMainScene.SHOW_OR_HIDE_UI_2, false)
		setActive(arg_13_0.showOwnBtn, false)
		setActive(arg_13_0.filterBtn, false)
		setActive(arg_13_0.search, false)

		arg_13_0.top:Find("title").anchoredPosition = Vector2(184.2, -208.3)
		arg_13_0.top:Find("change_skin").anchoredPosition = Vector2(70.7, -337.8)
		arg_13_0.right:Find("giftPackBtn").anchoredPosition = Vector2(-483, -446.4)
		arg_13_0.right:Find("price").anchoredPosition = Vector2(-238.3, -140.7)
		arg_13_0.bottom:Find("scroll").offsetMin = Vector2(17.7, 0)
		arg_13_0.bottom:Find("scroll").offsetMax = Vector2(-718.7, 227.9)
	end

	arg_13_0:SetGiftPackLayer()
	onDelayTick(function()
		if arg_13_0.exited then
			return
		end

		local var_14_0 = {}

		table.insert(var_14_0, function(arg_15_0)
			arg_13_0:CheckDownloadSkinList(arg_15_0)
		end)
		seriesAsync(var_14_0, function()
			arg_13_0:SetSkinScroll()
			arg_13_0:Refresh(true)
		end)
	end, 0.001)
	onButton(arg_13_0, arg_13_0.backBtn, function()
		arg_13_0:closeView()
	end, SFX_CANCEL)
	onButton(arg_13_0, arg_13_0.homeBtn, function()
		arg_13_0:emit(var_0_0.ON_HOME)
	end, SFX_CANCEL)
	onButton(arg_13_0, arg_13_0.filterBtn, function()
		arg_13_0:OpenFilterPanel()
	end, SFX_PANEL)

	if arg_13_0.mode == var_0_0.MODE_EXPERIENCE or arg_13_0.mode == var_0_0.MODE_EXPERIENCE_FOR_ITEM then
		getProxy(SettingsProxy):SetNextTipTimeLimitSkinShop()
	end

	local var_13_0 = getProxy(PlayerProxy):getRawData().id

	onToggle(arg_13_0, arg_13_0.sdTg, function(arg_20_0)
		setActive(arg_13_0.charContainer, arg_20_0)
		PlayerPrefs.SetInt("LatestSkinShopLayerSdTg" .. var_13_0, arg_20_0 and 1 or 0)
		PlayerPrefs.Save()
	end, SFX_PANEL)

	local var_13_1 = PlayerPrefs.GetInt("LatestSkinShopLayerSdTg" .. var_13_0, 0)

	triggerToggle(arg_13_0.sdTg, var_13_1 == 1)
	onToggle(arg_13_0, arg_13_0.hideUITg, function(arg_21_0)
		setActive(arg_13_0.top, not arg_21_0)
		setActive(arg_13_0.bottom, not arg_21_0)
		pg.m02:sendNotification(NewShopMainScene.SHOW_OR_HIDE_UI, not arg_21_0)
	end, SFX_PANEL)
	onInputChanged(arg_13_0, arg_13_0.search, function()
		arg_13_0:Refresh(true)

		local var_22_0 = getInputText(arg_13_0.search)

		setActive(arg_13_0.search:Find("holder"), var_22_0 == "")
	end)
	onButton(arg_13_0, arg_13_0.showOwnBtn, function()
		arg_13_0:emit(LatestSkinShopMediator.OPEN_OWN_SKIN_LAYER)
	end, SFX_PANEL)
	getProxy(CommanderManualProxy):TaskProgressAdd(2021, 1)
end

function var_0_0.SetResource(arg_24_0)
	local var_24_0 = getProxy(PlayerProxy):getRawData()

	setText(arg_24_0.resources:Find("gem/Text"), var_24_0:getTotalGem())
	onButton(arg_24_0, arg_24_0.resources:Find("gem"), function()
		pg.playerResUI:ClickGem()
	end, SFX_PANEL)
end

function var_0_0.InitData(arg_26_0)
	arg_26_0.type = arg_26_0.contextData.type or ShopConst.PERMANANT_SKIN_SHOP_ID
	arg_26_0.mode = arg_26_0.contextData.mode or var_0_0.MODE_OVERVIEW

	arg_26_0:GetAllCommodities()
	arg_26_0:GetGiftPackCommodities()

	arg_26_0.returnSkins = getProxy(ShipSkinProxy):GetEncoreSkins()

	arg_26_0:GetSkinClassify()

	local var_26_0 = (arg_26_0.mode == var_0_0.MODE_EXPERIENCE or arg_26_0.mode == var_0_0.MODE_EXPERIENCE_FOR_ITEM) and 1 or 0

	arg_26_0.filterValues = {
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
			var_26_0
		},
		tagType = {
			0
		}
	}
	arg_26_0.filterValuesTemp = Clone(arg_26_0.filterValues)
end

function var_0_0.GetAllCommodities(arg_27_0)
	if arg_27_0.type == ShopConst.NEW_SKIN_SHOP_ID then
		arg_27_0.commodities = getProxy(ShipSkinProxy):GetInTimeSkins()
	elseif arg_27_0.type == ShopConst.PERMANANT_SKIN_SHOP_ID then
		arg_27_0.commodities = getProxy(ShipSkinProxy):GetPermanentSkins()
	else
		arg_27_0.commodities = {}

		local var_27_0 = getProxy(ShipSkinProxy):GetAllSkins()

		for iter_27_0, iter_27_1 in ipairs(var_27_0) do
			if table.keyof(pg.shop_skin_subsheet[arg_27_0.type].param, iter_27_1.id) then
				table.insert(arg_27_0.commodities, iter_27_1)
			end
		end
	end

	if LOCK_SKIN_US then
		local var_27_1 = pg.gameset.levellimit_skintype.key_value
		local var_27_2 = pg.gameset.levellimit_skintype.description

		if var_27_1 >= getProxy(PlayerProxy):getData().level then
			arg_27_0.commodities = _.filter(arg_27_0.commodities, function(arg_28_0)
				local var_28_0 = pg.ship_skin_template[arg_28_0:getSkinId()].shop_type_id

				return table.contains(var_27_2, var_28_0)
			end)
		end
	end

	if arg_27_0.mode == var_0_0.MODE_OVERVIEW then
		for iter_27_2 = #arg_27_0.commodities, 1, -1 do
			if arg_27_0.commodities[iter_27_2]:getConfig("genre") == ShopArgs.SkinShopTimeLimit then
				table.remove(arg_27_0.commodities, iter_27_2)
			end
		end
	end
end

function var_0_0.GetGiftPackCommodities(arg_29_0)
	arg_29_0.giftPackCommodities = {}
	arg_29_0.giftSkinCommodities = {}
	arg_29_0.giftSkinProbabilitys = {}

	for iter_29_0, iter_29_1 in ipairs(pg.pay_data_display.all) do
		local var_29_0 = pg.pay_data_display[iter_29_1]

		if var_29_0.skin_inquire_relation ~= 0 and pg.TimeMgr.GetInstance():inTime(var_29_0.time) then
			local var_29_1 = getProxy(ShopsProxy):GetGiftCommodity(iter_29_1, Goods.TYPE_CHARGE)

			arg_29_0.giftPackCommodities[iter_29_1] = var_29_1

			local var_29_2 = var_29_1:GetSkinProbability()

			arg_29_0.giftSkinCommodities[iter_29_1] = getProxy(ShipSkinProxy):GetProbabilitySkins(var_29_2)
			arg_29_0.giftSkinProbabilitys[iter_29_1] = getProxy(ShipSkinProxy):GetSkinProbabilitys(var_29_2)
		end
	end
end

function var_0_0.SetSkinScroll(arg_30_0)
	arg_30_0.scrollrect.isNewLoadingMethod = true

	function arg_30_0.scrollrect.onInitItem(arg_31_0)
		arg_30_0:OnInitItem(arg_31_0)
	end

	function arg_30_0.scrollrect.onUpdateItem(arg_32_0, arg_32_1)
		arg_30_0:OnUpdateItem(arg_32_0, arg_32_1)
	end

	arg_30_0.scrollrect.enabled = true
end

function var_0_0.Refresh(arg_33_0, arg_33_1)
	arg_33_0:ClearCards()

	arg_33_0.cards = {}
	arg_33_0.displays = {}

	local var_33_0 = getInputText(arg_33_0.search)

	for iter_33_0, iter_33_1 in ipairs(arg_33_0.commodities) do
		if arg_33_0:filterOk(iter_33_1) and arg_33_0:IsSearchType(var_33_0, iter_33_1) then
			table.insert(arg_33_0.displays, iter_33_1)
		end
	end

	local var_33_1 = {}

	for iter_33_2, iter_33_3 in ipairs(arg_33_0.displays) do
		local var_33_2 = iter_33_3.type == Goods.TYPE_ACTIVITY or iter_33_3.type == Goods.TYPE_ACTIVITY_EXTRA
		local var_33_3 = 0

		if not var_33_2 then
			var_33_3 = iter_33_3:GetPrice()
		end

		var_33_1[iter_33_3.id] = var_33_3
	end

	table.sort(arg_33_0.displays, function(arg_34_0, arg_34_1)
		return arg_33_0:Sort(arg_34_0, arg_34_1, var_33_1)
	end)

	local var_33_4 = #arg_33_0.displays == 0

	setActive(arg_33_0.bgs:Find("default"), var_33_4)
	setActive(arg_33_0.bgs:Find("diffBg"), not var_33_4)
	setActive(arg_33_0.bgs:Find("empty"), var_33_4)
	setActive(arg_33_0._tf:Find("leftMask"), not var_33_4)
	setActive(arg_33_0._tf:Find("bottomMask"), not var_33_4)
	setActive(arg_33_0.painting, not var_33_4)
	setActive(arg_33_0.top:Find("title"), not var_33_4)
	setActive(arg_33_0.changeSkin, not var_33_4)
	setActive(arg_33_0.right, not var_33_4)
	setActive(arg_33_0.right, not var_33_4)
	setActive(arg_33_0.bottom:Find("scroll"), not var_33_4)

	if not var_33_4 then
		if arg_33_1 then
			arg_33_0.triggerFirstCard = true

			arg_33_0.scrollrect:SetTotalCount(#arg_33_0.displays, 0)
		else
			arg_33_0.scrollrect:SetTotalCount(#arg_33_0.displays)
		end
	end
end

function var_0_0.IsSearchType(arg_35_0, arg_35_1, arg_35_2)
	if not arg_35_1 or arg_35_1 == "" then
		return true
	end

	local var_35_0 = arg_35_2:getSkinId()

	return ShipSkin.New({
		id = var_35_0
	}):IsMatchKey(arg_35_1)
end

local function var_0_20(arg_36_0, arg_36_1, arg_36_2)
	local var_36_0 = arg_36_2[arg_36_0.id]
	local var_36_1 = arg_36_2[arg_36_1.id]

	if var_36_0 == var_36_1 then
		return arg_36_0.id < arg_36_1.id
	else
		return var_36_1 < var_36_0
	end
end

function var_0_0.Sort(arg_37_0, arg_37_1, arg_37_2, arg_37_3)
	local var_37_0 = arg_37_1.buyCount == 0 and 1 or 0
	local var_37_1 = arg_37_2.buyCount == 0 and 1 or 0

	if var_37_0 == var_37_1 then
		local var_37_2 = arg_37_1:getConfig("order")
		local var_37_3 = arg_37_2:getConfig("order")

		if var_37_2 == var_37_3 then
			return var_0_20(arg_37_1, arg_37_2, arg_37_3)
		else
			return var_37_2 < var_37_3
		end
	else
		return var_37_1 < var_37_0
	end
end

function var_0_0.filterOk(arg_38_0, arg_38_1)
	local var_38_0 = arg_38_0.filterValues.ownType
	local var_38_1 = arg_38_0.filterValues.typeType
	local var_38_2 = arg_38_0.filterValues.shipHaveType
	local var_38_3 = arg_38_0.filterValues.campType
	local var_38_4 = arg_38_0.filterValues.rarityType
	local var_38_5 = arg_38_0.filterValues.shipType
	local var_38_6 = arg_38_0.filterValues.themeType
	local var_38_7 = arg_38_0.filterValues.tagType
	local var_38_8 = arg_38_1:getSkinId()
	local var_38_9 = ShipSkin.New({
		id = var_38_8
	})
	local var_38_10 = var_38_9:GetDefaultShipConfig()
	local var_38_11 = arg_38_0:ToVShip(var_38_10)

	if var_38_0 ~= 0 then
		local var_38_12 = false
		local var_38_13 = getProxy(ShipSkinProxy):hasSkin(var_38_8)
		local var_38_14 = var_38_9:NoUse()

		if var_38_0 == 1 and var_38_13 then
			var_38_12 = true
		end

		if var_38_0 == 2 and not var_38_13 then
			var_38_12 = true
		end

		if var_38_0 == 3 and var_38_13 and var_38_14 then
			var_38_12 = true
		end

		if not var_38_12 then
			return false
		end
	end

	if var_38_1[1] ~= 0 then
		local var_38_15 = false

		for iter_38_0, iter_38_1 in ipairs(var_38_1) do
			if iter_38_1 == 1 and (var_38_9:IsLive2d() or var_38_9:IsLive2dPlus()) then
				var_38_15 = true
			end

			if iter_38_1 == 2 and not var_38_9:IsLive2d() and not var_38_9:IsLive2dPlus() and not var_38_9:IsSpine() and not var_38_9:IsSpinePlus() then
				var_38_15 = true
			end

			if iter_38_1 == 3 and (var_38_9:IsSpine() or var_38_9:IsSpinePlus()) then
				var_38_15 = true
			end

			if iter_38_1 == 4 and var_38_9:IsBG() then
				var_38_15 = true
			end

			if iter_38_1 == 5 and var_38_9:IsDbg() then
				var_38_15 = true
			end

			if iter_38_1 == 6 and var_38_9:isBgm() then
				var_38_15 = true
			end

			if var_38_15 then
				break
			end
		end

		if not var_38_15 then
			return false
		end
	end

	if var_38_2 ~= 0 then
		local var_38_16 = false
		local var_38_17 = var_38_9:CantUse()

		if var_38_2 == 1 and not var_38_17 then
			var_38_16 = true
		end

		if var_38_2 == 2 and var_38_17 then
			var_38_16 = true
		end

		if not var_38_16 then
			return false
		end
	end

	if var_38_3[1] ~= 0 then
		if not var_38_10 then
			return false
		end

		local var_38_18 = false

		for iter_38_2, iter_38_3 in ipairs(var_38_3) do
			local var_38_19 = ShipIndexCfg.camp

			for iter_38_4, iter_38_5 in ipairs(var_38_19[iter_38_3 + 1].types) do
				if iter_38_5 == Nation.LINK then
					if var_38_11:getNation() >= Nation.LINK then
						var_38_18 = true
					end
				elseif iter_38_5 == var_38_11:getNation() then
					var_38_18 = true
				end
			end

			if var_38_18 then
				break
			end
		end

		if not var_38_18 then
			return false
		end
	end

	if var_38_4[1] ~= 0 then
		if not var_38_10 then
			return false
		end

		local var_38_20 = false

		for iter_38_6, iter_38_7 in ipairs(var_38_4) do
			local var_38_21 = ShipIndexCfg.rarity

			if table.contains(var_38_21[iter_38_7 + 1].types, var_38_11:getRarity()) then
				var_38_20 = true
			end

			if var_38_20 then
				break
			end
		end

		if not var_38_20 then
			return false
		end
	end

	if var_38_5[1] ~= 0 then
		if not var_38_10 then
			return false
		end

		local var_38_22 = false

		for iter_38_8, iter_38_9 in ipairs(var_38_5) do
			local var_38_23 = ShipIndexCfg.type
			local var_38_24 = var_38_23[iter_38_9 + 1].types

			if iter_38_9 + 1 < 4 then
				local var_38_25 = var_38_23[iter_38_9].shipTypes

				if table.contains(var_38_24, var_38_11:getShipType()) then
					var_38_22 = true
				end

				if table.contains(var_38_24, var_38_11:getTeamType()) then
					var_38_22 = true
				end
			elseif table.contains(var_38_24, var_38_11:getShipType()) then
				var_38_22 = true
			end

			if var_38_22 then
				break
			end
		end

		if not var_38_22 then
			return false
		end
	end

	if var_38_6[1] ~= 0 then
		local var_38_26 = false

		for iter_38_10, iter_38_11 in ipairs(var_38_6) do
			local var_38_27 = arg_38_0.classifyIds[iter_38_11 + 1]

			if arg_38_1:getConfig("genre") == ShopArgs.SkinShopTimeLimit then
				if arg_38_0.mode == var_0_0.MODE_EXPERIENCE_FOR_ITEM then
					var_38_26 = var_38_27 == var_0_15 and arg_38_0:ExitSkinExperienceItem(arg_38_1.id)
				else
					var_38_26 = var_38_27 == var_0_13
				end
			elseif var_38_27 == var_0_12 then
				var_38_26 = true
			elseif var_38_27 == var_0_14 and table.contains(arg_38_0.returnSkins, arg_38_1.id) then
				var_38_26 = true
			else
				local var_38_28 = arg_38_0:GetShopTypeIdBySkinId(var_38_8)

				var_38_26 = (var_38_28 == 0 and var_0_16 or var_38_28) == var_38_27
			end

			if var_38_26 then
				break
			end
		end

		if not var_38_26 then
			return false
		end
	end

	if var_38_7[1] ~= 0 then
		local var_38_29 = false
		local var_38_30 = table.contains(arg_38_0.returnSkins, arg_38_1.id)
		local var_38_31 = NewShopSkinCard.GetTagId(arg_38_1, var_38_30)

		if table.keyof(var_38_7, var_38_31) then
			return true
		else
			return false
		end
	end

	return true
end

function var_0_0.ToVShip(arg_39_0, arg_39_1)
	if not arg_39_0.vship then
		arg_39_0.vship = {}

		function arg_39_0.vship.getNation()
			return arg_39_0.vship.config.nationality
		end

		function arg_39_0.vship.getShipType()
			return arg_39_0.vship.config.type
		end

		function arg_39_0.vship.getTeamType()
			return ShipType.GetTeamFromShipType(arg_39_0.vship.config.type)
		end

		function arg_39_0.vship.getRarity()
			return arg_39_0.vship.config.rarity
		end
	end

	arg_39_0.vship.config = arg_39_1

	return arg_39_0.vship
end

function var_0_0.ExitSkinExperienceItem(arg_44_0, arg_44_1)
	if not arg_44_0.cacheSkinExperienceItems then
		arg_44_0.cacheSkinExperienceItems = getProxy(BagProxy):GetSkinExperienceItems()
	end

	return _.any(arg_44_0.cacheSkinExperienceItems, function(arg_45_0)
		return arg_45_0:CanUseForShop(arg_44_1)
	end)
end

function var_0_0.RegisterEvent(arg_46_0)
	arg_46_0:bind(var_0_0.EVT_SHOW_OR_HIDE_PURCHASE_VIEW, function(arg_47_0, arg_47_1)
		arg_46_0:AdjustPainting(arg_47_1)
		setActive(arg_46_0.top, not arg_47_1)
		setActive(arg_46_0.bottom, not arg_47_1)
		setActive(arg_46_0.right, not arg_47_1)

		if arg_46_0.live2dChar then
			arg_46_0.live2dChar:setPurchaseOffset(arg_47_1)
		end

		if arg_46_0.spineChar then
			if arg_47_1 then
				local var_47_0 = pg.ship_skin_template[arg_46_0.skinId].purchase_offset

				if var_47_0 and #var_47_0 >= 3 then
					arg_46_0.spineChar:SetLocalPosition(Vector3(var_47_0[1], var_47_0[2], var_47_0[3]))
				end

				if var_47_0 and #var_47_0 >= 4 then
					arg_46_0.spineChar:SetLocalScale(Vector3(var_47_0[4], var_47_0[4], var_47_0[4]))
				end
			else
				arg_46_0.spineChar:SetLocalScale(Vector3(0.9, 0.9, 1))
				arg_46_0.spineChar:SetLocalPosition(Vector3(0, 0, 0))
			end
		end

		pg.m02:sendNotification(NewShopMainScene.SHOW_OR_HIDE_UI, not arg_47_1)
	end)
	arg_46_0:bind(var_0_0.EVT_ON_PURCHASE, function(arg_48_0, arg_48_1)
		local var_48_0 = arg_46_0:GetObtainBtnState(arg_48_1)

		arg_46_0:OnClickBtn(var_48_0, arg_48_1)
	end)
	onButton(arg_46_0, arg_46_0.changeSkin, function()
		if ShipSkin.IsChangeSkin(arg_46_0.skinId) then
			arg_46_0.changeSkinId = ShipSkin.GetChangeSkinNextId(arg_46_0.skinId)

			arg_46_0:UpdateMainView(arg_46_0.showingCommodity)
		end
	end, SFX_PANEL)
end

function var_0_0.OnInitItem(arg_50_0, arg_50_1)
	local var_50_0 = NewShopSkinCard.New(arg_50_1)

	onButton(arg_50_0, var_50_0._go, function()
		if not var_50_0.commodity then
			return
		end

		for iter_51_0, iter_51_1 in pairs(arg_50_0.cards) do
			iter_51_1:UpdateSelected(false)
		end

		arg_50_0.selectedId = var_50_0.commodity.id

		var_50_0:UpdateSelected(true)
		arg_50_0:UpdateMainView(var_50_0.commodity)
	end, SFX_PANEL)

	arg_50_0.cards[arg_50_1] = var_50_0
end

function var_0_0.OnUpdateItem(arg_52_0, arg_52_1, arg_52_2)
	local var_52_0 = arg_52_0.cards[arg_52_2]

	if not var_52_0 then
		arg_52_0:OnInitItem(arg_52_2)

		var_52_0 = arg_52_0.cards[arg_52_2]
	end

	local var_52_1 = arg_52_0.displays[arg_52_1 + 1]

	if not var_52_1 then
		return
	end

	local var_52_2 = arg_52_0.selectedId == var_52_1.id
	local var_52_3 = table.contains(arg_52_0.returnSkins, var_52_1.id)

	var_52_0:Update(var_52_1, var_52_2, var_52_3)

	if arg_52_0.pendingSelectId and arg_52_0.pendingSelectId == var_52_1.id then
		arg_52_0.pendingSelectId = nil

		triggerButton(var_52_0._go)
	end

	if arg_52_0.triggerFirstCard and arg_52_1 == 0 then
		arg_52_0.triggerFirstCard = false

		triggerButton(var_52_0._go)
	end
end

function var_0_0.UpdateMainView(arg_53_0, arg_53_1)
	arg_53_0.skinId = arg_53_1:getSkinId()

	local var_53_0 = ShipSkin.IsChangeSkin(arg_53_0.skinId)

	setActive(arg_53_0.changeSkin, var_53_0)

	if var_53_0 then
		arg_53_0:FlushChangeSkin(arg_53_1)
	end

	arg_53_0.shipSkin = ShipSkin.New({
		id = arg_53_0.skinId
	})

	arg_53_0:FlushName()
	arg_53_0:FlushPreviewBtn(arg_53_1)
	arg_53_0:FlushTimeLimit(arg_53_1)
	arg_53_0:SwitchPreview(arg_53_1, arg_53_0.isPreviewFurniture)
	arg_53_0:FlushPaintingToggle(arg_53_1)
	arg_53_0:FlushTag()
	arg_53_0:FlushBG(arg_53_1)
	arg_53_0:FlushPainting(arg_53_1)
	arg_53_0:FlushPrice(arg_53_1)
	arg_53_0:FlushObtainBtn(arg_53_1)
	arg_53_0:FlushGifgPackBtn(arg_53_1)

	arg_53_0.showingCommodity = arg_53_1
end

function var_0_0.FlushChangeSkin(arg_54_0, arg_54_1)
	local var_54_0 = ShipSkin.GetChangeSkinGroupId(arg_54_0.skinId)
	local var_54_1 = ShipSkin.GetChangeSkinCustomDataId(arg_54_0.skinId, "hide_shop")
	local var_54_2 = pg.gameset.changeskin_switch_block
	local var_54_3 = false
	local var_54_4 = false
	local var_54_5 = arg_54_0.changeSkinToggle:IsAsmrSkin() and true or false

	if var_54_2 and var_54_2.description then
		local var_54_6 = var_54_2.description

		if table.contains(var_54_6, var_54_0) and HXSet.isHx() then
			var_54_4 = true
		end
	end

	if var_54_1 and var_54_1 == 1 then
		var_54_3 = true
	end

	if not arg_54_0.changeSkinId then
		arg_54_0.changeSkinId = arg_54_0.skinId
	elseif ShipSkin.GetChangeSkinGroupId(arg_54_0.changeSkinId) == var_54_0 then
		arg_54_0.skinId = arg_54_0.changeSkinId
	else
		arg_54_0.changeSkinId = arg_54_0.skinId
	end

	arg_54_0.changeSkinToggle:setSkinData(arg_54_0.skinId)

	if var_54_3 or var_54_4 or var_54_5 then
		setActive(arg_54_0.changeSkin, false)
	else
		setActive(arg_54_0.changeSkin, true)
	end
end

function var_0_0.FlushName(arg_55_0)
	local var_55_0 = pg.ship_skin_template[arg_55_0.skinId]

	setScrollText(arg_55_0.skinName, SwitchSpecialChar(var_55_0.name, true))

	if var_55_0.skin_type == ShipSkin.SKIN_TYPE_TB then
		setScrollText(arg_55_0.shipName, NewEducateHelper.GetShipNameBySecId(NewEducateHelper.GetSecIdBySkinId(arg_55_0.skinId)))
	else
		local var_55_1 = ShipGroup.getDefaultShipConfig(var_55_0.ship_group)

		setScrollText(arg_55_0.shipName, var_55_1.name)
	end
end

function var_0_0.FlushPreviewBtn(arg_56_0, arg_56_1)
	local var_56_0 = Goods.ExistFurniture(arg_56_1.id)

	removeOnButton(arg_56_0.switchPreviewBtn)

	if not var_56_0 and arg_56_0.isPreviewFurniture then
		arg_56_0.isPreviewFurniture = false
	end

	setActive(arg_56_0.switchPreviewBtn, var_56_0)

	if var_56_0 then
		onButton(arg_56_0, arg_56_0.switchPreviewBtn, function()
			arg_56_0.isPreviewFurniture = not arg_56_0.isPreviewFurniture

			arg_56_0:SwitchPreview(arg_56_1, arg_56_0.isPreviewFurniture)
			arg_56_0:FlushPrice(arg_56_1)
			arg_56_0:FlushObtainBtn(arg_56_1)
		end, SFX_PANEL)
	end
end

function var_0_0.SwitchPreview(arg_58_0, arg_58_1, arg_58_2)
	local var_58_0 = arg_58_0.skinId

	if pg.ship_skin_template[var_58_0].skin_type == ShipSkin.SKIN_TYPE_TB then
		setActive(arg_58_0.charContainer, false)

		return
	end

	local var_58_1 = getProxy(PlayerProxy):getRawData().id

	setActive(arg_58_0.charContainer, PlayerPrefs.GetInt("LatestSkinShopLayerSdTg" .. var_58_1, 0) == 1)
	setActive(arg_58_0.charTf, not arg_58_2)
	setActive(arg_58_0.furnitureContainer, arg_58_2)

	if not arg_58_2 then
		local var_58_2 = pg.ship_skin_template[var_58_0]

		arg_58_0:FlushChar(var_58_2.prefab, var_58_2.id)
		GetImageSpriteFromAtlasAsync("qicon/" .. var_58_2.painting, "", arg_58_0.backChara)
	else
		local var_58_3 = Goods.Id2FurnitureId(arg_58_1.id)
		local var_58_4 = Goods.GetFurnitureConfig(arg_58_1.id)

		arg_58_0.interactionPreview:Flush(var_58_0, var_58_3, var_58_4.scale[2] or 1, var_58_4.position[2])
	end
end

function var_0_0.FlushChar(arg_59_0, arg_59_1, arg_59_2)
	if arg_59_0.prefabName and arg_59_0.prefabName == arg_59_1 then
		return
	end

	arg_59_0:ReturnChar()

	arg_59_0.prefabName = arg_59_1

	local var_59_0 = SpineAnimChar.New()

	var_59_0:SetPaint(arg_59_1)
	var_59_0:Load(true, function(arg_60_0)
		if arg_59_0.prefabName ~= arg_59_1 then
			arg_60_0:Dispose()

			return
		end

		arg_59_0.spineChar = arg_60_0

		local var_60_0 = pg.skinshop_spine_scale[arg_59_2]

		if var_60_0 then
			arg_59_0.spineChar:SetLocalScale(Vector3(var_60_0.skinshop_scale, var_60_0.skinshop_scale, 1))
		else
			arg_59_0.spineChar:SetLocalScale(Vector3(0.9, 0.9, 1))
		end

		arg_59_0.spineChar:SetLocalPosition(Vector3(0, 0, 0))
		arg_59_0.spineChar:SetLayer(Layer.UI)
		arg_59_0.spineChar:SetParent(arg_59_0.charTf)
		arg_59_0.spineChar:SetAction("normal", 0)
	end)
end

function var_0_0.ReturnChar(arg_61_0)
	if arg_61_0.spineChar then
		arg_61_0.spineChar:Dispose()

		arg_61_0.spineChar = nil
		arg_61_0.prefabName = nil
	end
end

function var_0_0.ClearCards(arg_62_0)
	if not arg_62_0.cards then
		return
	end

	for iter_62_0, iter_62_1 in pairs(arg_62_0.cards) do
		iter_62_1:Dispose()
	end

	arg_62_0.cards = nil
end

function var_0_0.FlushTimeLimit(arg_63_0, arg_63_1)
	local var_63_0 = arg_63_0.skinId
	local var_63_1 = false
	local var_63_2

	if arg_63_1:IsActivityExtra() and arg_63_1:ShowMaintenanceTime() then
		local var_63_3, var_63_4 = arg_63_1:GetMaintenanceMonthAndDay()

		function var_63_2()
			return i18n("limit_skin_time_before_maintenance", var_63_3, var_63_4)
		end

		var_63_1 = true
	elseif arg_63_1:getConfig("genre") == ShopArgs.SkinShopTimeLimit then
		local var_63_5 = getProxy(ShipSkinProxy):getSkinById(var_63_0)

		var_63_1 = var_63_5 and var_63_5:isExpireType() and not var_63_5:isExpired()

		if var_63_1 then
			function var_63_2()
				return skinTimeStamp(var_63_5:getRemainTime())
			end
		end
	else
		local var_63_6, var_63_7 = pg.TimeMgr.GetInstance():inTime(arg_63_1:getConfig("time"))

		var_63_1 = var_63_7

		if var_63_1 then
			local var_63_8 = pg.TimeMgr.GetInstance():Table2ServerTime(var_63_7)

			function var_63_2()
				return skinCommdityTimeStamp(var_63_8)
			end
		end
	end

	setActive(arg_63_0.top:Find("title/limit_time"), var_63_1)
	arg_63_0:ClearTimer()

	if var_63_1 then
		arg_63_0:AddTimer(var_63_2)
	end
end

function var_0_0.AddTimer(arg_67_0, arg_67_1)
	arg_67_0.timer = Timer.New(function()
		setText(arg_67_0.limitTime, arg_67_1())
	end, 1, -1)

	arg_67_0.timer.func()
	arg_67_0.timer:Start()
end

function var_0_0.ClearTimer(arg_69_0)
	if arg_69_0.timer then
		arg_69_0.timer:Stop()

		arg_69_0.timer = nil
	end
end

function var_0_0.FlushPaintingToggle(arg_70_0, arg_70_1)
	removeOnToggle(arg_70_0.dynamicToggle)
	removeOnToggle(arg_70_0.showBgToggle)

	local var_70_0 = checkABExist("painting/" .. arg_70_0.shipSkin:getConfig("painting") .. "_n")

	if arg_70_0.isToggleShowBg and not var_70_0 then
		triggerToggle(arg_70_0.showBgToggle, false)

		arg_70_0.isToggleShowBg = false
	elseif var_70_0 then
		triggerToggle(arg_70_0.showBgToggle, true)

		arg_70_0.isToggleShowBg = true
	end

	local var_70_1 = arg_70_0.shipSkin:IsSpine() or arg_70_0.shipSkin:IsLive2d() or arg_70_0.shipSkin:IsSpinePlus() or arg_70_0.shipSkin:IsLive2dPlus()
	local var_70_2 = arg_70_0.shipSkin:IsHxDynamicPreview()

	if var_70_1 and not var_70_2 and PlayerPrefs.GetInt("skinShop#l2dPreViewToggle" .. getProxy(PlayerProxy):getRawData().id, 0) == 1 then
		arg_70_0.isToggleDynamic = true
	end

	if var_70_1 then
		local var_70_3 = 0

		if arg_70_0.shipSkin:IsSpine() then
			var_70_3 = 6
		elseif arg_70_0.shipSkin:IsLive2d() then
			var_70_3 = 1
		elseif arg_70_0.shipSkin:IsSpinePlus() then
			var_70_3 = 7
		elseif arg_70_0.shipSkin:IsLive2dPlus() then
			var_70_3 = 9
		end

		LoadImageSpriteAsync("SkinIcon", "type_" .. ShipSkin.Tag2Name(var_70_3) .. "_off", arg_70_0.dynamicToggle)
		LoadImageSpriteAsync("SkinIcon", "type_" .. ShipSkin.Tag2Name(var_70_3), arg_70_0.dynamicToggle:Find("select"))
	end

	if var_70_2 and arg_70_0.isToggleDynamic then
		triggerToggle(arg_70_0.dynamicToggle, false)

		arg_70_0.isToggleDynamic = false
	end

	if arg_70_0.isToggleDynamic and not var_70_1 then
		triggerToggle(arg_70_0.dynamicToggle, false)

		arg_70_0.isToggleDynamic = false
	elseif arg_70_0.isToggleDynamic and not arg_70_0.dynamicToggle:GetComponent(typeof(Toggle)).isOn then
		if (arg_70_0.shipSkin:IsLive2d() or arg_70_0.shipSkin:IsLive2dPlus()) and Live2dConst.GetLive2DArm32MatchAble() then
			arg_70_0.isToggleDynamic = false

			local var_70_4 = getProxy(PlayerProxy):getRawData().id

			PlayerPrefs.SetInt("skinShop#l2dPreViewToggle" .. var_70_4, 0)
			PlayerPrefs.Save()
			triggerToggle(arg_70_0.dynamicToggle, false)
		else
			triggerToggle(arg_70_0.dynamicToggle, true)

			arg_70_0.isToggleDynamic = true
		end
	end

	if var_70_0 then
		onToggle(arg_70_0, arg_70_0.showBgToggle, function(arg_71_0)
			arg_70_0.isToggleShowBg = arg_71_0

			arg_70_0:FlushPainting(arg_70_1)
			arg_70_0:FlushBG(arg_70_1)
		end, SFX_PANEL)
	end

	if arg_70_0.shipSkin:IsSpine() or arg_70_0.shipSkin:IsLive2d() or arg_70_0.shipSkin:IsSpinePlus() or arg_70_0.shipSkin:IsLive2dPlus() then
		onToggle(arg_70_0, arg_70_0.dynamicToggle, function(arg_72_0)
			local var_72_0 = arg_70_0.shipSkin:IsHxDynamicPreview()

			if arg_72_0 and var_72_0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("shop_tag_control_tip"))
				triggerToggle(arg_70_0.dynamicToggle, false)
				setActive(arg_70_0.dynamicResToggle, false)

				return
			end

			if arg_72_0 and Live2dConst.GetLive2DArm32MatchAble() and (arg_70_0.shipSkin:IsLive2d() or arg_70_0.shipSkin:IsLive2dPlus()) then
				Live2dConst.ShowLive2DArm32Tips()
				triggerToggle(arg_70_0.dynamicToggle, false)

				return
			end

			arg_70_0.isToggleDynamic = arg_72_0

			setActive(arg_70_0.showBgToggle, not arg_72_0 and var_70_0)
			arg_70_0:FlushPainting(arg_70_1)
			arg_70_0:FlushDynamicPaintingResState(arg_70_1)
			arg_70_0:RecordFlag(arg_72_0)
		end, SFX_PANEL)
	end

	setActive(arg_70_0.dynamicIcon, true)

	if arg_70_0.isToggleDynamic then
		arg_70_0:FlushDynamicPaintingResState(arg_70_1)
	elseif var_70_2 then
		setActive(arg_70_0.dynamicResToggle, false)
		setActive(arg_70_0.dynamicIcon, false)
	end

	setActive(arg_70_0.dynamicToggle, var_70_1)
	setActive(arg_70_0.showBgToggle, not arg_70_0.isToggleDynamic and var_70_0)
end

function var_0_0.FlushTag(arg_73_0)
	local var_73_0 = arg_73_0.skinId
	local var_73_1 = pg.ship_skin_template[var_73_0]
	local var_73_2 = Clone(var_73_1.tag)
	local var_73_3 = false

	for iter_73_0 = #var_73_2, 1, -1 do
		local var_73_4 = var_73_2[iter_73_0]

		if var_73_4 == 1 or var_73_4 == 6 or var_73_4 == 7 or var_73_4 == 9 then
			local var_73_5 = true

			table.remove(var_73_2, iter_73_0)
		end
	end

	local var_73_6 = checkABExist("painting/" .. arg_73_0.shipSkin:getConfig("painting") .. "_n")

	arg_73_0.tagList:make(function(arg_74_0, arg_74_1, arg_74_2)
		if arg_74_0 == UIItemList.EventUpdate then
			local var_74_0 = var_73_2[arg_74_1 + 1]

			LoadSpriteAsync("SkinIcon", "type_" .. ShipSkin.Tag2Name(var_73_2[arg_74_1 + 1]), function(arg_75_0)
				if arg_73_0.exited then
					return
				end

				arg_74_2:GetComponent(typeof(Image)).sprite = arg_75_0
			end)
		end
	end)
	setActive(arg_73_0.adapt:Find("right/functionsAndTags/tags"), #var_73_2 > 0)
	arg_73_0.tagList:align(#var_73_2)
end

function var_0_0.FlushPainting(arg_76_0, arg_76_1)
	local var_76_0 = arg_76_0:GetPaintingState(arg_76_1)
	local var_76_1 = pg.ship_skin_template[arg_76_0.skinId].painting
	local var_76_2 = ShipSkin.GetChangeSkinData(arg_76_0.skinId) and true or false

	if var_76_0 == var_0_2 and not arg_76_0:ExistL2dRes(var_76_1) or var_76_0 == var_0_3 and not arg_76_0:ExistSpineRes(var_76_1) then
		var_76_0 = var_0_1
	end

	if arg_76_0.paintingState and arg_76_0.paintingState.state == var_76_0 and arg_76_0.paintingState.id == arg_76_1.id and arg_76_0.paintingState.showBg == arg_76_0.isToggleShowBg and arg_76_0.paintingState.purchaseFlag == arg_76_1.buyCount and not var_76_2 then
		return
	end

	arg_76_0:ClearPainting()

	if var_76_0 == var_0_1 then
		arg_76_0:LoadMeshPainting(arg_76_1, arg_76_0.isToggleShowBg)
	elseif var_76_0 == var_0_2 then
		arg_76_0:LoadL2dPainting(arg_76_1)
	elseif var_76_0 == var_0_3 then
		arg_76_0:LoadSpinePainting(arg_76_1)
	end

	arg_76_0.paintingState = {
		state = var_76_0,
		id = arg_76_1.id,
		showBg = arg_76_0.isToggleShowBg,
		purchaseFlag = arg_76_1.buyCount
	}

	arg_76_0:AdjustPainting(false)
end

function var_0_0.ClearPainting(arg_77_0, arg_77_1)
	local var_77_0 = arg_77_0.paintingState

	if not var_77_0 then
		return
	end

	if var_77_0.state == var_0_1 then
		arg_77_0:ClearMeshPainting(arg_77_1)
	elseif var_77_0.state == var_0_2 then
		arg_77_0:ClearL2dPainting(arg_77_1)
	elseif var_77_0.state == var_0_3 then
		arg_77_0:ClearSpinePainting(arg_77_1)
	end

	arg_77_0.paintingState = nil
end

function var_0_0.LoadMeshPainting(arg_78_0, arg_78_1, arg_78_2)
	local var_78_0 = findTF(arg_78_0.paintingTF, "fitter")
	local var_78_1 = GetOrAddComponent(var_78_0, "PaintingScaler")

	var_78_1.FrameName = "chuanwu"
	var_78_1.Tween = 1

	if arg_78_0._paintingManager then
		arg_78_0._paintingManager:SetMeshPaintingFillter("chuanwu")
	end

	local var_78_2 = pg.ship_skin_template[arg_78_0.skinId].painting
	local var_78_3 = var_78_2

	if not arg_78_2 and checkABExist("painting/" .. var_78_2 .. "_n") then
		var_78_2 = var_78_2 .. "_n"
	end

	if not checkABExist("painting/" .. var_78_2) then
		return
	end

	if PLATFORM_CODE == PLATFORM_CH and checkABExist("painting/" .. var_78_2 .. "_shop") then
		var_78_2 = var_78_2 .. "_shop"
	end

	pg.UIMgr.GetInstance():LoadingOn()
	assert(not arg_78_0.requestPaint)

	arg_78_0.requestPaint = arg_78_0._loader:GetPainting(var_78_2, true, function(arg_79_0)
		pg.UIMgr.GetInstance():LoadingOff()
		setParent(arg_79_0, var_78_0, false)
		ShipExpressionHelper.SetExpression(arg_79_0, var_78_3)

		arg_78_0.paintingName = var_78_2

		if arg_78_0.paintingState and arg_78_0.paintingState.id ~= arg_78_1.id then
			arg_78_0:ClearMeshPainting()
		end

		local var_79_0 = arg_79_0.transform:Find("shop_hx")

		arg_78_0:CheckShowShopHx(var_79_0)

		local var_79_1 = pg.SdkMgr.GetInstance():GetChannelUIDIncludeHarmony()
		local var_79_2 = arg_79_0.transform:Find("shop_hx_ch" .. var_79_1)

		arg_78_0:CheckShowShopHx(var_79_2)

		if arg_78_0._paintingManager then
			arg_78_0._paintingManager:SetOpacityPainting(arg_79_0, var_78_0, PaintingFadeManager.PAINTING_TYPE.MESH)
			arg_78_0._paintingManager:RevertPaintingContainer()
			arg_78_0._paintingManager:SetPaintingAlpha(1)
		end
	end)
end

function var_0_0.ClearMeshPainting(arg_80_0, arg_80_1)
	local function var_80_0()
		local var_81_0 = arg_80_0.paintingTF:Find("fitter")

		if arg_80_0.paintingName and var_81_0.childCount > 0 then
			local var_81_1 = var_81_0:GetChild(0).gameObject.transform:Find("shop_hx")

			arg_80_0:RevertShopHx(var_81_1)
		end

		arg_80_0.paintingName = nil

		if arg_80_0.requestPaint then
			arg_80_0._loader:CancelRequest(arg_80_0.requestPaint)

			arg_80_0.requestPaint = nil
		end
	end

	if arg_80_1 then
		arg_80_0._paintingManager:SetPaintingFadeOut(function()
			var_80_0()
		end)
	else
		arg_80_0._paintingManager:SetPaintingAlpha(0)
		var_80_0()
	end
end

function var_0_0.LoadL2dPainting(arg_83_0, arg_83_1)
	local var_83_0 = arg_83_0.skinId
	local var_83_1 = pg.ship_skin_template[var_83_0].skin_type
	local var_83_2

	if var_83_1 == ShipSkin.SKIN_TYPE_TB then
		var_83_2 = VirtualEducateCharShip.New(NewEducateHelper.GetSecIdBySkinId(var_83_0))
	else
		local var_83_3 = pg.ship_skin_template[var_83_0].ship_group
		local var_83_4 = ShipGroup.getDefaultShipConfig(var_83_3)

		var_83_2 = Ship.New({
			noChangeSkin = true,
			configId = var_83_4.id,
			skin_id = var_83_0
		})
	end

	local var_83_5 = Live2DPainting.GenerateData({
		ship = var_83_2,
		position = Vector3(0, 0, -1),
		parent = arg_83_0.live2dContainer,
		offset = var_83_2:GetSkinConfig().shop_offset
	})

	var_83_5.shopPreView = true

	pg.UIMgr.GetInstance():LoadingOn()

	arg_83_0.live2dChar = Live2DPainting.New(var_83_5, function(arg_84_0)
		arg_84_0:IgonreReactPos(true)
		arg_83_0:CheckShowShopHxForL2d(arg_84_0, arg_83_1)

		if arg_83_0.paintingState and arg_83_0.paintingState.id ~= arg_83_1.id then
			arg_83_0:ClearL2dPainting()
		end

		arg_84_0:setSortingLayer(LayerWeightConst.L2D_DEFAULT_LAYER)
		pg.UIMgr.GetInstance():LoadingOff()

		if arg_83_0._paintingManager then
			arg_83_0._paintingManager:SetOpacityPainting(arg_84_0:GetLive2dTransform(), arg_83_0.live2dContainer, PaintingFadeManager.PAINTING_TYPE.LIVE2D)
			arg_83_0._paintingManager:SetPaintingFadeIn()
		end
	end)
end

function var_0_0.ClearL2dPainting(arg_85_0, arg_85_1)
	local function var_85_0()
		if arg_85_0.live2dChar then
			arg_85_0:RevertShopHxForL2d(arg_85_0.live2dChar)
			arg_85_0.live2dChar:Dispose()

			arg_85_0.live2dChar = nil
		end
	end

	if arg_85_1 and arg_85_0._paintingManager then
		arg_85_0._paintingManager:SetPaintingFadeOut(var_85_0)
	else
		var_85_0()
	end
end

function var_0_0.LoadSpinePainting(arg_87_0, arg_87_1)
	local var_87_0 = arg_87_0.skinId
	local var_87_1 = pg.ship_skin_template[var_87_0].skin_type
	local var_87_2

	if var_87_1 == ShipSkin.SKIN_TYPE_TB then
		var_87_2 = VirtualEducateCharShip.New(NewEducateHelper.GetSecIdBySkinId(var_87_0))
	else
		local var_87_3 = pg.ship_skin_template[var_87_0].ship_group
		local var_87_4 = ShipGroup.getDefaultShipConfig(var_87_3)

		var_87_2 = Ship.New({
			noChangeSkin = true,
			configId = var_87_4.id,
			skin_id = var_87_0
		})
	end

	local var_87_5 = SpinePainting.GenerateData({
		ship = var_87_2,
		position = Vector3(0, 0, 0),
		parent = arg_87_0.spTF,
		effectParent = arg_87_0.spBg,
		offset = var_87_2:GetSkinConfig().shop_offset
	})

	pg.UIMgr.GetInstance():LoadingOn()

	arg_87_0.spinePainting = SpinePainting.New(var_87_5, function(arg_88_0)
		arg_88_0:SetShopHx(true)

		if arg_87_0.paintingState and arg_87_0.paintingState.id ~= arg_87_1.id then
			arg_87_0:ClearSpinePainting()
		end

		local var_88_0 = arg_88_0._tf:Find("shop_hx")

		arg_87_0:CheckShowShopHx(var_88_0)

		local var_88_1 = pg.SdkMgr.GetInstance():GetChannelUIDIncludeHarmony()
		local var_88_2 = arg_88_0._tf:Find("shop_hx_ch" .. var_88_1)

		arg_87_0:CheckShowShopHx(var_88_2)
		pg.UIMgr.GetInstance():LoadingOff()

		if arg_87_0._paintingManager then
			arg_87_0._paintingManager:SetOpacityPainting(arg_88_0:GetSpineTransform(), arg_87_0.spTF, PaintingFadeManager.PAINTING_TYPE.SPINE)
			arg_87_0._paintingManager:SetPaintingFadeIn(function()
				arg_88_0:UpdateGraphic()
			end)
		end
	end)
end

function var_0_0.ClearSpinePainting(arg_90_0, arg_90_1)
	local function var_90_0()
		if arg_90_0.spinePainting and arg_90_0.spinePainting._tf then
			local var_91_0 = arg_90_0.spinePainting._tf:Find("shop_hx")

			arg_90_0:RevertShopHx(arg_90_0.shopHx)
			arg_90_0.spinePainting:Dispose()

			arg_90_0.spinePainting = nil
		end
	end

	if arg_90_1 and arg_90_0._paintingManager then
		arg_90_0._paintingManager:SetPaintingFadeOut(var_90_0)
	else
		var_90_0()
	end
end

function var_0_0.CheckShowShopHx(arg_92_0, arg_92_1)
	if IsNil(arg_92_1) then
		return
	end

	setActive(arg_92_1, false)

	if PLATFORM_CODE ~= PLATFORM_CH then
		return
	end

	if not HXSet.isHx() then
		return
	end

	setActive(arg_92_1, true)
end

function var_0_0.RevertShopHx(arg_93_0, arg_93_1)
	if not IsNil(arg_93_1) then
		setActive(arg_93_1, false)
	end
end

function var_0_0.CheckShowShopHxForL2d(arg_94_0, arg_94_1, arg_94_2)
	if PLATFORM_CODE ~= PLATFORM_CH then
		return
	end

	if not HXSet.isHx() then
		return
	end

	local var_94_0 = 1

	arg_94_1:changeParamaterValue("shop_hx", var_94_0)
end

function var_0_0.RevertShopHxForL2d(arg_95_0, arg_95_1)
	arg_95_1:changeParamaterValue("shop_hx", 0)
end

function var_0_0.AdjustPainting(arg_96_0, arg_96_1)
	local var_96_0 = arg_96_0.paintingTF
	local var_96_1 = pg.ship_skin_newmainui_shift[arg_96_0.skinId]

	if var_96_1 then
		local var_96_2 = var_96_1.skin_shop_shift

		if arg_96_1 then
			var_96_0.anchoredPosition = Vector2(var_96_2[1] - 440, var_96_2[2] + arg_96_0.defaultPaintingPosition.y)
		else
			var_96_0.anchoredPosition = Vector2(var_96_2[1] + arg_96_0.defaultPaintingPosition.x, var_96_2[2] + arg_96_0.defaultPaintingPosition.y)
		end

		local var_96_3 = var_96_2[4]

		var_96_0.localScale = Vector3(var_96_3, var_96_3, 1)
	else
		var_96_0.anchoredPosition = Vector2(arg_96_0.defaultPaintingPosition.x, arg_96_0.defaultPaintingPosition.y)
		var_96_0.localScale = arg_96_0.defaultPaintingScale
	end
end

function var_0_0.FlushBG(arg_97_0, arg_97_1, arg_97_2)
	local var_97_0 = arg_97_0.skinId
	local var_97_1 = pg.ship_skin_template[var_97_0]
	local var_97_2

	if var_97_1.skin_type == ShipSkin.SKIN_TYPE_TB then
		var_97_2 = VirtualEducateCharShip.New(NewEducateHelper.GetSecIdBySkinId(var_97_0))
	else
		local var_97_3 = ShipGroup.getDefaultShipConfig(var_97_1.ship_group)

		var_97_2 = Ship.New({
			id = 999,
			configId = var_97_3.id,
			skin_id = var_97_0
		})
	end

	local var_97_4 = var_97_2:getShipBgPrint(true)
	local var_97_5 = pg.ship_skin_template[var_97_0].painting

	if (arg_97_0.isToggleShowBg or not checkABExist("painting/" .. var_97_5 .. "_n")) and var_97_1.bg_sp ~= "" then
		var_97_4 = var_97_1.bg_sp
	end

	local var_97_6 = var_97_4 ~= var_97_2:rarity2bgPrintForGet()

	if var_97_6 then
		pg.DynamicBgMgr.GetInstance():LoadBg(arg_97_0, var_97_4, arg_97_0.bgs:Find("diffBg"), arg_97_0.bgs:Find("diffBg/bg"), function(arg_98_0)
			if arg_97_2 then
				arg_97_2()
			end
		end, function(arg_99_0)
			if arg_97_2 then
				arg_97_2()
			end
		end)
	else
		pg.DynamicBgMgr.GetInstance():ClearBg(arg_97_0:getUIName())

		if arg_97_2 then
			arg_97_2()
		end
	end

	setActive(arg_97_0.bgs:Find("diffBg"), var_97_6)
	setActive(arg_97_0.bgs:Find("default"), not var_97_6)
end

function var_0_0.FlushDynamicPaintingResState(arg_100_0, arg_100_1)
	if not arg_100_0.isToggleDynamic then
		return
	end

	local var_100_0 = arg_100_0:GetPaintingState(arg_100_1)
	local var_100_1 = false
	local var_100_2 = ""
	local var_100_3 = pg.ship_skin_template[arg_100_0.skinId].painting

	if var_0_2 == var_100_0 then
		var_100_1, var_100_2 = arg_100_0:ExistL2dRes(var_100_3)
	elseif var_0_3 == var_100_0 then
		var_100_1, var_100_2 = arg_100_0:ExistSpineRes(var_100_3)
	end

	setActive(arg_100_0.dynamicResToggle, not var_100_1)
	removeOnButton(arg_100_0.dynamicResToggle)

	if not var_100_1 and var_100_2 ~= "" then
		onButton(arg_100_0, arg_100_0.dynamicResToggle, function()
			arg_100_0:DownloadDynamicPainting(var_100_2, arg_100_1)
		end, SFX_PANEL)
	end
end

function var_0_0.DownloadDynamicPainting(arg_102_0, arg_102_1, arg_102_2)
	local var_102_0 = arg_102_0.skinId

	if arg_102_0.downloads[var_102_0] then
		return
	end

	local var_102_1 = SkinShopDownloadRequest.New()

	arg_102_0.downloads[var_102_0] = var_102_1

	var_102_1:Start(arg_102_1, function(arg_103_0)
		if arg_103_0 and arg_102_0.paintingState and arg_102_0.paintingState.id == arg_102_2.id then
			arg_102_0:FlushPainting(arg_102_2)
			arg_102_0:FlushDynamicPaintingResState(arg_102_2)
		end

		var_102_1:Dispose()

		arg_102_0.downloads[var_102_0] = nil
	end)
end

function var_0_0.GetPaintingState(arg_104_0, arg_104_1)
	if arg_104_0.isToggleDynamic and (arg_104_0.shipSkin:IsLive2d() or arg_104_0.shipSkin:IsLive2dPlus()) then
		return var_0_2
	elseif arg_104_0.isToggleDynamic and (arg_104_0.shipSkin:IsSpine() or arg_104_0.shipSkin:IsSpinePlus()) then
		if arg_104_0.shipSkin:getConfig("spine_use_live2d") == 1 then
			return var_0_2
		end

		return var_0_3
	else
		return var_0_1
	end
end

function var_0_0.ExistL2dRes(arg_105_0, arg_105_1)
	local var_105_0 = "live2d/" .. string.lower(arg_105_1)
	local var_105_1 = HXSet.autoHxShiftPath(var_105_0, nil, true)

	return checkABExist(var_105_1), var_105_1
end

function var_0_0.ExistSpineRes(arg_106_0, arg_106_1)
	local var_106_0 = "SpinePainting/" .. string.lower(arg_106_1)
	local var_106_1 = HXSet.autoHxShiftPath(var_106_0, nil, true)

	return checkABExist(var_106_1), var_106_1
end

function var_0_0.RecordFlag(arg_107_0, arg_107_1)
	local var_107_0 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetInt("skinShop#l2dPreViewToggle" .. var_107_0, arg_107_1 and 1 or 0)
	PlayerPrefs.Save()
	arg_107_0:emit(LatestSkinShopMediator.ON_RECORD_ANIM_PREVIEW_BTN, arg_107_1)
end

function var_0_0.FlushPrice(arg_108_0, arg_108_1)
	local var_108_0 = arg_108_1:getConfig("genre") == ShopArgs.SkinShopTimeLimit
	local var_108_1 = arg_108_1.type == Goods.TYPE_ACTIVITY or arg_108_1.type == Goods.TYPE_ACTIVITY_EXTRA

	if var_108_0 then
		if arg_108_0.mode == NewSkinShopScene.MODE_EXPERIENCE_FOR_ITEM then
			arg_108_0:UpdateExperiencePrice4Item(arg_108_1)
		else
			arg_108_0:UpdateExperiencePrice(arg_108_1)
		end
	elseif arg_108_0.isPreviewFurniture then
		arg_108_0:UpdateFurniturePrice(arg_108_1)
	elseif var_108_1 then
		-- block empty
	else
		arg_108_0:UpdateCommodityPrice(arg_108_1)
	end

	local var_108_2 = arg_108_1.type == Goods.TYPE_SKIN

	setActive(arg_108_0.price:Find("timeLimit"), var_108_0 and not var_108_1)
	setActive(arg_108_0.price:Find("normal/consume"), var_108_2 and not var_108_0 and not var_108_1)
end

function var_0_0.UpdateExperiencePrice4Item(arg_109_0, arg_109_1)
	local var_109_0 = arg_109_1:getConfig("resource_num")
	local var_109_1 = getProxy(BagProxy):GetSkinExperienceItems()
	local var_109_2 = _.detect(var_109_1, function(arg_110_0)
		return arg_110_0:CanUseForShop(arg_109_1.id)
	end)
	local var_109_3 = var_109_2 and var_109_2.count or 0
	local var_109_4 = (var_109_3 < var_109_0 and "<color=" .. COLOR_RED .. ">" or "") .. var_109_3 .. (var_109_3 < var_109_0 and "</color>" or "")

	setText(arg_109_0.price:Find("timeLimit/consume/Text"), var_109_4 .. "/" .. var_109_0)
end

function var_0_0.UpdateExperiencePrice(arg_111_0, arg_111_1)
	local var_111_0 = arg_111_1:getConfig("resource_num")
	local var_111_1 = getProxy(PlayerProxy):getRawData():getSkinTicket()
	local var_111_2 = (var_111_1 < var_111_0 and "<color=" .. COLOR_RED .. ">" or "") .. var_111_1 .. (var_111_1 < var_111_0 and "</color>" or "")

	setText(arg_111_0.price:Find("timeLimit/consume/Text"), var_111_2 .. "/" .. var_111_0)
end

function var_0_0.UpdateCommodityPrice(arg_112_0, arg_112_1)
	local var_112_0 = arg_112_1:GetPrice()
	local var_112_1 = arg_112_1:getConfig("resource_num")

	setText(arg_112_0.price:Find("normal/consume/Text"), var_112_0)
	setText(arg_112_0.price:Find("normal/consume/originalprice/Text"), var_112_1)
	setActive(arg_112_0.price:Find("normal/consume/originalprice"), var_112_0 ~= var_112_1)
end

function var_0_0.UpdateFurniturePrice(arg_113_0, arg_113_1)
	local var_113_0 = Goods.Id2FurnitureId(arg_113_1.id)
	local var_113_1 = Furniture.New({
		id = var_113_0
	})
	local var_113_2 = var_113_1:getConfig("gem_price")

	setText(arg_113_0.price:Find("normal/consume/originalprice/Text"), var_113_2)

	local var_113_3 = var_113_1:getPrice(PlayerConst.ResDiamond)

	setText(arg_113_0.price:Find("normal/consume/Text"), var_113_3)
	setActive(arg_113_0.price:Find("normal/consume/originalprice"), var_113_2 ~= var_113_3)
end

local function var_0_21(arg_114_0, arg_114_1)
	if arg_114_0 == var_0_6 or arg_114_0 == var_0_9 or arg_114_0 == var_0_8 then
		return false
	end

	local var_114_0 = arg_114_1:getSkinId()

	return getProxy(ShopsProxy):CanPurchasedByCharge(var_114_0)
end

function var_0_0.UpdateChargeView(arg_115_0, arg_115_1, arg_115_2, arg_115_3)
	local var_115_0 = arg_115_1 == var_0_4
	local var_115_1 = arg_115_0.btnsList[2]

	setActive(var_115_1:Find("buy_charge"), not var_115_0)

	local var_115_2 = pg.pay_data_display[arg_115_3]

	assert(var_115_2, "pay_data_display>>>>>>>>>>>>>" .. arg_115_3)

	local var_115_3 = GetMoneySymbol() .. GetChargePrice(var_115_2.money)

	setText(arg_115_0.btnsList[2]:Find("buy_charge/value"), var_115_3)

	local var_115_4 = var_115_1.parent:Find("consume")
	local var_115_5 = var_115_1.parent:Find("rmb")

	setText(var_115_5:Find("Text"), var_115_3)
	setActive(var_115_5:Find("originalprice"), var_115_2.cash_show > var_115_2.money)
	setText(var_115_5:Find("originalprice/Text"), GetChargePrice(var_115_2.cash_show))

	local var_115_6 = arg_115_2:GetPrice()
	local var_115_7 = arg_115_2:getConfig("resource_num")

	setActive(var_115_4:Find("originalprice"), var_115_6 ~= var_115_7)
	setText(var_115_4:Find("Text"), var_115_6)
	setText(var_115_4:Find("originalprice/Text"), var_115_7)
end

function var_0_0.FlushObtainBtn(arg_116_0, arg_116_1)
	local var_116_0 = arg_116_0:GetObtainBtnState(arg_116_1)
	local var_116_1 = var_0_19(var_116_0)
	local var_116_2, var_116_3 = var_0_21(var_116_0, arg_116_1)

	setActive(arg_116_0.btnsList[1].parent, not var_116_2)
	setActive(arg_116_0.btnsList[2].parent, var_116_2)

	local var_116_4 = var_116_2 and arg_116_0.btnsList[2] or arg_116_0.btnsList[1]

	for iter_116_0 = 0, var_116_4.childCount - 1 do
		local var_116_5 = var_116_4:GetChild(iter_116_0)

		setActive(var_116_5, var_116_5.name == var_116_1)
	end

	if var_116_2 then
		arg_116_0:UpdateChargeView(var_116_0, arg_116_1, var_116_3)
	end

	setActive(arg_116_0.price:Find("btn_charge"), var_116_2 and var_116_0 ~= var_0_4)
	setActive(arg_116_0.price:Find("btn/item"), var_116_0 == var_0_11)
	setActive(arg_116_0.price:Find("btn/tag"), var_116_0 == var_0_11)

	if var_116_0 == var_0_11 then
		arg_116_0:FlushGift(arg_116_1)
	end

	onButton(arg_116_0, arg_116_0.price:Find("btn_charge"), function()
		if not var_116_2 then
			return
		end

		arg_116_0:OpenChargePanel(var_116_3)
	end, SFX_PANEL)
	onButton(arg_116_0, arg_116_0.price:Find("btn"), function()
		local var_118_0 = {}
		local var_118_1 = SkinCouponActivity.StaticEncoreActTip(arg_116_1.id)

		if tobool(var_118_1) then
			table.insert(var_118_0, function(arg_119_0)
				pg.MsgboxMgr.GetInstance():ShowMsgBox({
					content = i18n("SkinDiscount_Hint"),
					onYes = function()
						if var_118_1 and not var_118_1:isEnd() then
							arg_116_0:emit(LatestSkinShopMediator.OPEN_ACTIVITY, var_118_1.id)
						end
					end,
					onNo = arg_119_0
				})
			end)
		end

		if arg_116_1:getConfig("genre") == ShopArgs.SkinShop and not arg_116_1:IsItemDiscountType() and #SkinCouponActivity.GetOvercountEncoreActs(arg_116_1.id) > 0 then
			table.insert(var_118_0, function(arg_121_0)
				pg.MsgboxMgr.GetInstance():ShowMsgBox({
					content = i18n("SkinDiscount_Last_Coupon"),
					onYes = arg_121_0
				})
			end)
		end

		seriesAsync(var_118_0, function()
			if var_116_0 == var_0_5 or var_116_0 == var_0_7 or var_116_0 == var_0_11 then
				arg_116_0.purchaseView:ExecuteAction("Show", arg_116_1)
			else
				arg_116_0:OnClickBtn(var_116_0, arg_116_1)
			end
		end)
	end, SFX_PANEL)
end

function var_0_0.OpenChargePanel(arg_123_0, arg_123_1)
	local var_123_0 = Goods.Create({
		shop_id = arg_123_1
	}, Goods.TYPE_CHARGE)

	if ChargeConst.isNeedSetBirth() then
		arg_123_0:emit(LatestSkinShopMediator.OPEN_CHARGE_BIRTHDAY)
	else
		pg.m02:sendNotification(GAME.CHARGE_OPERATION, {
			shopId = var_123_0.id
		})
	end
end

function var_0_0.GetObtainBtnState(arg_124_0, arg_124_1)
	if arg_124_1:getConfig("genre") == ShopArgs.SkinShopTimeLimit then
		return var_0_9
	elseif arg_124_0.isPreviewFurniture then
		if getProxy(DormProxy):getRawData():HasFurniture(Goods.Id2FurnitureId(arg_124_1.id)) then
			return var_0_4
		else
			return var_0_8
		end
	elseif arg_124_1.type == Goods.TYPE_ACTIVITY or arg_124_1.type == Goods.TYPE_ACTIVITY_EXTRA then
		return var_0_6
	elseif arg_124_1.buyCount > 0 then
		return var_0_4
	elseif arg_124_1:isDisCount() and arg_124_1:IsItemDiscountType() then
		return var_0_7
	elseif arg_124_1:CanUseVoucherType() or arg_124_1:ExistExclusiveDiscountItem() or arg_124_1:ExistMeshImageSkinExchangeItem() then
		return var_0_10
	elseif #arg_124_1:GetGiftList() > 0 then
		return var_0_11
	else
		return var_0_5
	end
end

function var_0_0.FlushGift(arg_125_0, arg_125_1)
	local var_125_0 = arg_125_1:GetGiftList()[1]

	updateDrop(arg_125_0.price:Find("btn/item/mask/item"), {
		type = var_125_0.type,
		id = var_125_0.id,
		count = var_125_0.count
	})
end

function var_0_0.OnClickBtn(arg_126_0, arg_126_1, arg_126_2)
	if arg_126_1 == var_0_5 or arg_126_1 == var_0_7 or arg_126_1 == var_0_11 then
		arg_126_0:OnPurchase(arg_126_2)
	elseif arg_126_1 == var_0_10 then
		arg_126_0:OnItemPurchase(arg_126_2)
	elseif arg_126_1 == var_0_6 then
		arg_126_0:OnActivity(arg_126_2)
	elseif arg_126_1 == var_0_8 then
		arg_126_0:OnBackyard(arg_126_2)
	elseif arg_126_1 == var_0_9 then
		if arg_126_0.mode == NewSkinShopScene.MODE_EXPERIENCE_FOR_ITEM then
			arg_126_0:OnExperience4Item(arg_126_2)
		else
			arg_126_0:OnExperience(arg_126_2)
		end
	end
end

function var_0_0.FlushGifgPackBtn(arg_127_0, arg_127_1)
	local var_127_0 = false
	local var_127_1
	local var_127_2
	local var_127_3

	for iter_127_0, iter_127_1 in pairs(arg_127_0.giftSkinCommodities) do
		for iter_127_2, iter_127_3 in ipairs(iter_127_1) do
			if iter_127_3.id == arg_127_1.id then
				var_127_0 = true

				break
			end
		end

		if var_127_0 then
			var_127_1 = arg_127_0.giftPackCommodities[iter_127_0]
			var_127_2 = arg_127_0.giftSkinCommodities[iter_127_0]
			var_127_3 = arg_127_0.giftSkinProbabilitys[iter_127_0]

			break
		end
	end

	if var_127_0 then
		setText(arg_127_0.giftPackBtn:Find("title"), i18n("skinshop_on_sale_tip_2"))
		onButton(arg_127_0, arg_127_0.giftPackBtn, function()
			if not var_127_1:isChargeType() then
				return
			end

			local var_128_0 = var_127_1:GetSkinProbability()
			local var_128_1 = getProxy(ShipSkinProxy):GetProbabilitySkins(var_128_0)

			if #var_128_0 <= 0 or #var_128_0 ~= #var_128_1 then
				arg_127_0:emit(LatestSkinShopMediator.OPEN_SCENE, {
					SCENE.CHARGE,
					{
						wrap = ChargeScene.TYPE_PICK
					}
				})
			else
				arg_127_0:emit(LatestSkinShopMediator.OPEN_GIFT_PACK_LAYER, var_127_1, var_127_2, var_127_3)
			end
		end, SFX_PANEL)
	else
		var_127_0 = getProxy(ActivityProxy):GetFakeGiftPackActivity(arg_127_1)

		if var_127_0 then
			setText(arg_127_0.giftPackBtn:Find("title"), i18n("skinshop_on_sale_tip"))
			onButton(arg_127_0, arg_127_0.giftPackBtn, function()
				arg_127_0:emit(LatestSkinShopMediator.OPEN_GIFT_ACT_LAYER, var_127_0.id)
			end, SFX_PANEL)
		end
	end

	setActive(arg_127_0.giftPackBtn, var_127_0)
end

function var_0_0.SetGiftPackLayer(arg_130_0)
	return
end

function var_0_0.OnPurchase(arg_131_0, arg_131_1)
	if arg_131_1.type ~= Goods.TYPE_SKIN then
		return
	end

	if arg_131_1:isDisCount() and arg_131_1:IsItemDiscountType() then
		arg_131_0:emit(LatestSkinShopMediator.ON_SHOPPING_BY_ACT, arg_131_1.id, 1)
	else
		arg_131_0:emit(LatestSkinShopMediator.ON_SHOPPING, arg_131_1.id, 1)
	end
end

function var_0_0.OnItemPurchase(arg_132_0, arg_132_1)
	if arg_132_1.type ~= Goods.TYPE_SKIN then
		return
	end

	local var_132_0 = arg_132_1:GetVoucherIdList()
	local var_132_1 = getProxy(BagProxy):GetExclusiveDiscountItem4Shop(arg_132_1.id)
	local var_132_2 = arg_132_1:GetMeshImageSkinExchangeItems()

	if #var_132_0 <= 0 and #var_132_1 <= 0 and #var_132_2 <= 0 then
		return
	end

	local var_132_3 = {}

	for iter_132_0, iter_132_1 in ipairs(var_132_0) do
		table.insert(var_132_3, iter_132_1)
	end

	for iter_132_2, iter_132_3 in ipairs(var_132_1) do
		table.insert(var_132_3, iter_132_3.id)
	end

	local var_132_4 = {}

	for iter_132_4, iter_132_5 in ipairs(var_132_2) do
		table.insert(var_132_4, iter_132_5.id)
	end

	local var_132_5 = arg_132_0.skinId
	local var_132_6 = pg.ship_skin_template[var_132_5]
	local var_132_7 = SwitchSpecialChar(var_132_6.name, true)

	arg_132_0:ShowVoucherMsgBox(var_132_3, var_132_4, var_132_5, var_132_7, arg_132_1)
end

function var_0_0.ShowVoucherMsgBox(arg_133_0, arg_133_1, arg_133_2, arg_133_3, arg_133_4, arg_133_5)
	if #arg_133_1 <= 0 and #arg_133_2 <= 0 then
		return
	end

	local var_133_0 = {
		itemList = arg_133_1,
		meshImageItemList = arg_133_2,
		skinId = arg_133_3,
		skinName = arg_133_4,
		price = arg_133_5:GetPrice(),
		onYes = function(arg_134_0)
			if arg_134_0 then
				if Item.New({
					id = arg_134_0
				}):IsMeshImageSkinExchangeType() then
					arg_133_0:emit(LatestSkinShopMediator.ON_ITEM_PURCHASE_4_MESHIMAGE, arg_134_0, arg_133_3, arg_133_5.id)
				else
					arg_133_0:emit(LatestSkinShopMediator.ON_ITEM_PURCHASE, arg_134_0, arg_133_5.id)
				end
			else
				arg_133_0:emit(LatestSkinShopMediator.ON_SHOPPING, arg_133_5.id, 1)
			end
		end
	}

	if #arg_133_1 > 0 and #arg_133_2 > 0 then
		arg_133_0.voucherMulOpMsgBox:ExecuteAction("Show", var_133_0)
	else
		arg_133_0.voucherMsgBox:ExecuteAction("Show", var_133_0)
	end
end

function var_0_0.OnActivity(arg_135_0, arg_135_1)
	local var_135_0 = arg_135_1:getConfig("time")
	local var_135_1 = arg_135_1:getConfig("activity")
	local var_135_2 = getProxy(ActivityProxy):getActivityById(var_135_1)

	if var_135_1 == 0 and pg.TimeMgr.GetInstance():inTime(var_135_0) or var_135_2 and not var_135_2:isEnd() then
		if arg_135_1.type == Goods.TYPE_ACTIVITY then
			arg_135_0:emit(LatestSkinShopMediator.GO_SHOPS_LAYER, arg_135_1:getConfig("activity"))
		elseif arg_135_1.type == Goods.TYPE_ACTIVITY_EXTRA then
			local var_135_3 = arg_135_1:getConfig("scene")

			if var_135_3 and #var_135_3 > 0 then
				arg_135_0:emit(LatestSkinShopMediator.OPEN_SCENE, var_135_3)
			else
				arg_135_0:emit(LatestSkinShopMediator.OPEN_ACTIVITY, var_135_1)
			end
		end
	else
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_not_start"))
	end
end

function var_0_0.OnBackyard(arg_136_0, arg_136_1)
	if not pg.SystemOpenMgr.GetInstance():isOpenSystem(getProxy(PlayerProxy):getRawData().level, "BackYardMediator") then
		local var_136_0 = pg.open_systems_limited[1]

		pg.TipsMgr.GetInstance():ShowTips(i18n("no_open_system_tip", var_136_0.name, var_136_0.level))

		return
	end

	arg_136_0:emit(LatestSkinShopMediator.ON_BACKYARD_SHOP)
end

function var_0_0.OnExperience(arg_137_0, arg_137_1)
	local var_137_0 = arg_137_0.skinId
	local var_137_1 = getProxy(ShipSkinProxy):getSkinById(var_137_0)

	if var_137_1 and not var_137_1:isExpireType() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("already_have_the_skin"))

		return
	end

	local var_137_2 = arg_137_1:getConfig("resource_num")
	local var_137_3 = arg_137_1:getConfig("time_second") * var_137_2
	local var_137_4, var_137_5, var_137_6, var_137_7 = pg.TimeMgr.GetInstance():parseTimeFrom(var_137_3)
	local var_137_8 = pg.ship_skin_template[arg_137_0.skinId].name

	pg.MsgboxMgr.GetInstance():ShowMsgBox({
		content = i18n("exchange_limit_skin_tip", var_137_2, var_137_8, var_137_4, var_137_5),
		onYes = function()
			if getProxy(PlayerProxy):getRawData():getSkinTicket() < var_137_2 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_item_1"))

				return
			end

			arg_137_0:emit(LatestSkinShopMediator.ON_SHOPPING, arg_137_1.id, 1)
		end
	})
end

function var_0_0.OnExperience4Item(arg_139_0, arg_139_1)
	local var_139_0 = arg_139_0.skinId
	local var_139_1 = getProxy(ShipSkinProxy):getSkinById(var_139_0)

	if var_139_1 and not var_139_1:isExpireType() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("already_have_the_skin"))

		return
	end

	local var_139_2 = arg_139_1:getConfig("resource_num")
	local var_139_3 = arg_139_1:getConfig("time_second") * var_139_2
	local var_139_4, var_139_5, var_139_6, var_139_7 = pg.TimeMgr.GetInstance():parseTimeFrom(var_139_3)
	local var_139_8 = pg.ship_skin_template[arg_139_0.skinId].name
	local var_139_9 = getProxy(BagProxy):GetSkinExperienceItems()
	local var_139_10 = _.detect(var_139_9, function(arg_140_0)
		return arg_140_0:CanUseForShop(arg_139_1.id)
	end)

	pg.MsgboxMgr.GetInstance():ShowMsgBox({
		content = i18n("exchange_limit_skin_tip", var_139_2, var_139_8, var_139_4, var_139_5),
		onYes = function()
			if not var_139_10 or var_139_10.count < var_139_2 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_item_1"))

				return
			end

			arg_139_0:emit(LatestSkinShopMediator.ON_ITEM_EXPERIENCE, var_139_10.id, arg_139_1.id, 1)
		end
	})
end

function var_0_0.SetFilterPanel(arg_142_0)
	local var_142_0 = arg_142_0.filterContent:Find("own/options")
	local var_142_1 = arg_142_0.filterContent:Find("type/options")
	local var_142_2 = arg_142_0.filterContent:Find("shipHave/options")
	local var_142_3 = arg_142_0.filterContent:Find("camp/options")
	local var_142_4 = arg_142_0.filterContent:Find("rarity/options")
	local var_142_5 = arg_142_0.filterContent:Find("shipType/options")
	local var_142_6 = arg_142_0.filterContent:Find("themeType/options")
	local var_142_7 = arg_142_0.filterContent:Find("tag/options")

	arg_142_0:SetOptionList(var_142_3, ShipIndexConst.CampNames, true)
	arg_142_0:SetOptionList(var_142_4, ShipIndexConst.RarityNames, true)
	arg_142_0:SetOptionList(var_142_5, ShipIndexConst.TypeNames, true)
	arg_142_0:SetOptionList(var_142_6, arg_142_0.classifyNames)
	arg_142_0:SetSingleOptions(var_142_0, "ownType")
	arg_142_0:SetMultiOptions(var_142_1, "typeType")
	arg_142_0:SetSingleOptions(var_142_2, "shipHaveType")
	arg_142_0:SetMultiOptions(var_142_3, "campType")
	arg_142_0:SetMultiOptions(var_142_4, "rarityType")
	arg_142_0:SetMultiOptions(var_142_5, "shipType")
	arg_142_0:SetMultiOptions(var_142_6, "themeType")
	arg_142_0:SetMultiOptions(var_142_7, "tagType")
	arg_142_0:HideEmptyOptions()
	onButton(arg_142_0, arg_142_0.filterUI:Find("bg"), function()
		for iter_143_0, iter_143_1 in pairs(arg_142_0.filterValues) do
			arg_142_0.filterValuesTemp[iter_143_0] = Clone(arg_142_0.filterValues[iter_143_0])
		end

		setActive(arg_142_0.filterUI, false)
	end, SFX_PANEL)
	onButton(arg_142_0, arg_142_0.filterUI:Find("panelMask/panel/closeBtn"), function()
		for iter_144_0, iter_144_1 in pairs(arg_142_0.filterValues) do
			arg_142_0.filterValuesTemp[iter_144_0] = Clone(arg_142_0.filterValues[iter_144_0])
		end

		setActive(arg_142_0.filterUI, false)
	end, SFX_PANEL)
	onButton(arg_142_0, arg_142_0.filterUI:Find("panelMask/panel/bottom/ok"), function()
		for iter_145_0, iter_145_1 in pairs(arg_142_0.filterValues) do
			arg_142_0.filterValues[iter_145_0] = Clone(arg_142_0.filterValuesTemp[iter_145_0])
		end

		setActive(arg_142_0.filterUI, false)
		arg_142_0:Refresh(true)
	end, SFX_PANEL)
end

function var_0_0.OpenFilterPanel(arg_146_0)
	setActive(arg_146_0.filterUI, true)

	local var_146_0 = arg_146_0.filterContent:Find("own/options")
	local var_146_1 = arg_146_0.filterContent:Find("type/options")
	local var_146_2 = arg_146_0.filterContent:Find("shipHave/options")
	local var_146_3 = arg_146_0.filterContent:Find("camp/options")
	local var_146_4 = arg_146_0.filterContent:Find("rarity/options")
	local var_146_5 = arg_146_0.filterContent:Find("shipType/options")
	local var_146_6 = arg_146_0.filterContent:Find("themeType/options")
	local var_146_7 = arg_146_0.filterContent:Find("tag/options")

	arg_146_0:SetSingleOptions(var_146_0, "ownType", true)
	arg_146_0:SetMultiOptions(var_146_1, "typeType", true)
	arg_146_0:SetSingleOptions(var_146_2, "shipHaveType", true)
	arg_146_0:SetMultiOptions(var_146_3, "campType", true)
	arg_146_0:SetMultiOptions(var_146_4, "rarityType", true)
	arg_146_0:SetMultiOptions(var_146_5, "shipType", true)
	arg_146_0:SetMultiOptions(var_146_6, "themeType", true)
	arg_146_0:SetMultiOptions(var_146_7, "tagType", true)
end

function var_0_0.SetOptionList(arg_147_0, arg_147_1, arg_147_2, arg_147_3)
	local var_147_0 = UIItemList.New(arg_147_1, arg_147_1:GetChild(0))

	var_147_0:make(function(arg_148_0, arg_148_1, arg_148_2)
		if arg_148_0 == UIItemList.EventUpdate then
			local var_148_0 = arg_147_2[arg_148_1 + 1]

			if arg_147_3 then
				var_148_0 = i18n(var_148_0)
			end

			arg_148_2.name = arg_148_1

			setScrollText(arg_148_2:Find("mask/Text"), var_148_0)
		end
	end)
	var_147_0:align(#arg_147_2)
end

function var_0_0.SetSingleOptions(arg_149_0, arg_149_1, arg_149_2, arg_149_3)
	for iter_149_0 = 0, arg_149_1.childCount - 1 do
		local var_149_0 = arg_149_1:GetChild(iter_149_0)

		arg_149_0:SetOptionSelect(arg_149_1:GetChild(iter_149_0), iter_149_0 == arg_149_0.filterValuesTemp[arg_149_2])

		if not arg_149_3 then
			onButton(arg_149_0, var_149_0, function()
				arg_149_0.filterValuesTemp[arg_149_2] = iter_149_0

				for iter_150_0 = 0, arg_149_1.childCount - 1 do
					arg_149_0:SetOptionSelect(arg_149_1:GetChild(iter_150_0), iter_150_0 == iter_149_0)
				end
			end, SFX_PANEL)
		end
	end
end

function var_0_0.SetMultiOptions(arg_151_0, arg_151_1, arg_151_2, arg_151_3)
	for iter_151_0 = 0, arg_151_1.childCount - 1 do
		local var_151_0 = arg_151_1:GetChild(iter_151_0)

		arg_151_0:SetOptionSelect(arg_151_1:GetChild(iter_151_0), table.contains(arg_151_0.filterValuesTemp[arg_151_2], iter_151_0))

		if not arg_151_3 then
			onButton(arg_151_0, var_151_0, function()
				if iter_151_0 == 0 then
					arg_151_0.filterValuesTemp[arg_151_2] = {
						0
					}

					for iter_152_0 = 0, arg_151_1.childCount - 1 do
						arg_151_0:SetOptionSelect(arg_151_1:GetChild(iter_152_0), iter_152_0 == 0)
					end
				else
					table.removebyvalue(arg_151_0.filterValuesTemp[arg_151_2], 0)

					if table.contains(arg_151_0.filterValuesTemp[arg_151_2], iter_151_0) then
						table.removebyvalue(arg_151_0.filterValuesTemp[arg_151_2], iter_151_0)
					else
						table.insert(arg_151_0.filterValuesTemp[arg_151_2], iter_151_0)
					end

					local var_152_0 = true

					for iter_152_1 = 1, arg_151_1.childCount - 1 do
						if not table.contains(arg_151_0.filterValuesTemp[arg_151_2], iter_152_1) and arg_151_1:GetChild(iter_152_1).gameObject.activeSelf then
							var_152_0 = false

							break
						end
					end

					if #arg_151_0.filterValuesTemp[arg_151_2] == 0 then
						var_152_0 = true
					end

					if var_152_0 and arg_151_2 ~= "tagType" then
						arg_151_0.filterValuesTemp[arg_151_2] = {
							0
						}
					end

					for iter_152_2 = 0, arg_151_1.childCount - 1 do
						arg_151_0:SetOptionSelect(arg_151_1:GetChild(iter_152_2), table.contains(arg_151_0.filterValuesTemp[arg_151_2], iter_152_2))
					end
				end
			end, SFX_PANEL)
		end
	end
end

function var_0_0.SetOptionSelect(arg_153_0, arg_153_1, arg_153_2)
	setActive(arg_153_1:Find("selectedFrame"), arg_153_2)

	local var_153_0

	if IsNil(arg_153_1:Find("Text")) then
		var_153_0 = arg_153_1:Find("mask/Text"):GetComponent(typeof(Text))
	else
		var_153_0 = arg_153_1:Find("Text"):GetComponent(typeof(Text))
	end

	if arg_153_2 then
		var_153_0.color = Color.New(1, 1, 1, 1)
	else
		var_153_0.color = Color.New(0, 0, 0, 0.5)
	end
end

function var_0_0.HideEmptyOptions(arg_154_0, arg_154_1, arg_154_2)
	local var_154_0 = {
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

	for iter_154_0, iter_154_1 in ipairs(arg_154_0.commodities) do
		local var_154_1 = iter_154_1:getSkinId()
		local var_154_2 = ShipSkin.New({
			id = var_154_1
		})
		local var_154_3 = arg_154_0:GetSkinType(var_154_2)

		for iter_154_2, iter_154_3 in ipairs(var_154_3) do
			if not table.keyof(var_154_0.typeType, iter_154_3) then
				table.insert(var_154_0.typeType, iter_154_3)
			end
		end

		local var_154_4 = arg_154_0:GetShipHave(var_154_2)

		if not table.keyof(var_154_0.shipHaveType, var_154_4) then
			table.insert(var_154_0.shipHaveType, var_154_4)
		end

		local var_154_5 = arg_154_0:GetCampType(var_154_2)

		if not table.keyof(var_154_0.campType, var_154_5) then
			table.insert(var_154_0.campType, var_154_5)
		end

		local var_154_6 = arg_154_0:GetRarityType(var_154_2)

		if not table.keyof(var_154_0.rarityType, var_154_6) then
			table.insert(var_154_0.rarityType, var_154_6)
		end

		local var_154_7 = arg_154_0:GetShipType(var_154_2)

		if not table.keyof(var_154_0.shipType, var_154_7) then
			table.insert(var_154_0.shipType, var_154_7)
		end

		local var_154_8 = arg_154_0:GetTagType(iter_154_1)

		if not table.keyof(var_154_0.tagType, var_154_8) then
			table.insert(var_154_0.tagType, var_154_8)
		end
	end

	for iter_154_4, iter_154_5 in pairs(var_154_0) do
		table.sort(iter_154_5, function(arg_155_0, arg_155_1)
			return arg_155_0 < arg_155_1
		end)
	end

	for iter_154_6 = 1, arg_154_0.uiTypeOptions.childCount - 1 do
		setActive(arg_154_0.uiTypeOptions:GetChild(iter_154_6), table.contains(var_154_0.typeType, iter_154_6))
	end

	for iter_154_7 = 1, arg_154_0.uiShipHaveOptions.childCount - 1 do
		setActive(arg_154_0.uiShipHaveOptions:GetChild(iter_154_7), table.contains(var_154_0.shipHaveType, iter_154_7))
	end

	for iter_154_8 = 1, arg_154_0.uiCampOptions.childCount - 1 do
		setActive(arg_154_0.uiCampOptions:GetChild(iter_154_8), table.contains(var_154_0.campType, iter_154_8))
	end

	for iter_154_9 = 1, arg_154_0.uiRrarityOptions.childCount - 1 do
		setActive(arg_154_0.uiRrarityOptions:GetChild(iter_154_9), table.contains(var_154_0.rarityType, iter_154_9))
	end

	for iter_154_10 = 1, arg_154_0.uiShipTypeOptions.childCount - 1 do
		setActive(arg_154_0.uiShipTypeOptions:GetChild(iter_154_10), table.contains(var_154_0.shipType, iter_154_10))
	end

	for iter_154_11 = 1, arg_154_0.uiTagTypeOptions.childCount - 1 do
		setActive(arg_154_0.uiTagTypeOptions:GetChild(iter_154_11), table.contains(var_154_0.tagType, iter_154_11))
	end
end

function var_0_0.GetSkinType(arg_156_0, arg_156_1)
	local var_156_0 = {}

	if arg_156_1:IsLive2d() or arg_156_1:IsLive2dPlus() then
		table.insert(var_156_0, 1)
	end

	if not arg_156_1:IsLive2d() and not arg_156_1:IsLive2dPlus() and not arg_156_1:IsSpine() and not arg_156_1:IsSpinePlus() then
		table.insert(var_156_0, 2)
	end

	if arg_156_1:IsSpine() or arg_156_1:IsSpinePlus() then
		table.insert(var_156_0, 3)
	end

	if arg_156_1:IsBG() then
		table.insert(var_156_0, 4)
	end

	if arg_156_1:IsDbg() then
		table.insert(var_156_0, 5)
	end

	if arg_156_1:isBgm() then
		table.insert(var_156_0, 6)
	end

	return var_156_0
end

function var_0_0.GetShipHave(arg_157_0, arg_157_1)
	if arg_157_1:CantUse() then
		return 2
	else
		return 1
	end
end

function var_0_0.GetCampType(arg_158_0, arg_158_1)
	local var_158_0 = arg_158_1:GetDefaultShipConfig()

	if not var_158_0 then
		return 0
	end

	local var_158_1 = arg_158_0:ToVShip(var_158_0):getNation()
	local var_158_2 = ShipIndexCfg.camp

	for iter_158_0, iter_158_1 in ipairs(var_158_2) do
		for iter_158_2, iter_158_3 in ipairs(iter_158_1.types) do
			if iter_158_3 == Nation.LINK then
				if var_158_1 >= Nation.LINK then
					return iter_158_0 - 1
				end
			elseif var_158_1 == iter_158_3 then
				return iter_158_0 - 1
			end
		end
	end

	return 0
end

function var_0_0.GetRarityType(arg_159_0, arg_159_1)
	local var_159_0 = arg_159_1:GetDefaultShipConfig()

	if not var_159_0 then
		return 0
	end

	local var_159_1 = arg_159_0:ToVShip(var_159_0):getRarity()
	local var_159_2 = ShipIndexCfg.rarity

	for iter_159_0, iter_159_1 in ipairs(var_159_2) do
		if table.contains(iter_159_1.types, var_159_1) then
			return iter_159_0 - 1
		end
	end

	return 0
end

function var_0_0.GetShipType(arg_160_0, arg_160_1)
	local var_160_0 = arg_160_1:GetDefaultShipConfig()

	if not var_160_0 then
		return 0
	end

	local var_160_1 = arg_160_0:ToVShip(var_160_0):getShipType()
	local var_160_2 = ShipIndexCfg.type

	for iter_160_0, iter_160_1 in ipairs(var_160_2) do
		for iter_160_2, iter_160_3 in pairs(iter_160_1) do
			if table.keyof(iter_160_3, var_160_1) then
				return iter_160_0 - 1
			end
		end
	end

	return 0
end

function var_0_0.GetTagType(arg_161_0, arg_161_1)
	local var_161_0 = table.contains(arg_161_0.returnSkins, arg_161_1.id)
	local var_161_1 = NewShopSkinCard.GetTagId(arg_161_1, var_161_0)

	if var_161_1 > 0 then
		return var_161_1
	else
		return 0
	end
end

function var_0_0.GetSkinClassify(arg_162_0)
	arg_162_0.classifyIds = {}
	arg_162_0.classifyNames = {}

	local var_162_0 = {}
	local var_162_1 = {}

	for iter_162_0, iter_162_1 in ipairs(arg_162_0.commodities) do
		local var_162_2 = arg_162_0:GetShopTypeIdBySkinId(iter_162_1:getSkinId())
		local var_162_3 = var_162_2 == 0 and var_0_16 or var_162_2

		var_162_1[var_162_3] = (var_162_1[var_162_3] or 0) + 1
	end

	local var_162_4 = {}

	for iter_162_2, iter_162_3 in ipairs(arg_162_0.returnSkins) do
		var_162_4[iter_162_3] = true
	end

	if underscore.any(arg_162_0.commodities, function(arg_163_0)
		return var_162_4[arg_163_0.id]
	end) then
		table.insert(var_162_0, var_0_14)
	end

	for iter_162_4, iter_162_5 in ipairs(pg.skin_page_template.all) do
		if iter_162_5 ~= var_0_17 and iter_162_5 ~= var_0_18 and (var_162_1[iter_162_5] or 0) > 0 then
			table.insert(var_162_0, iter_162_5)
		end
	end

	if arg_162_0.mode == var_0_0.MODE_EXPERIENCE then
		table.insert(var_162_0, 1, var_0_13)
	end

	if arg_162_0.mode == var_0_0.MODE_EXPERIENCE_FOR_ITEM then
		table.insert(var_162_0, 1, var_0_15)
	end

	table.insert(var_162_0, 1, var_0_12)

	arg_162_0.classifyIds = var_162_0

	for iter_162_6, iter_162_7 in ipairs(arg_162_0.classifyIds) do
		if iter_162_7 == var_0_12 then
			table.insert(arg_162_0.classifyNames, i18n("shop_filter_all"))
		elseif iter_162_7 == var_0_13 or iter_162_7 == var_0_15 then
			table.insert(arg_162_0.classifyNames, i18n("shop_filter_trial"))
		elseif iter_162_7 == var_0_14 then
			table.insert(arg_162_0.classifyNames, i18n("shop_filter_retro"))
		else
			table.insert(arg_162_0.classifyNames, pg.skin_page_template[iter_162_7].name)
		end
	end
end

function var_0_0.GetShopTypeIdBySkinId(arg_164_0, arg_164_1)
	local var_164_0 = pg.ship_skin_template.get_id_list_by_shop_type_id

	if not arg_164_0.shopTypeIdList then
		arg_164_0.shopTypeIdList = {}
	end

	if arg_164_0.shopTypeIdList[arg_164_1] then
		return arg_164_0.shopTypeIdList[arg_164_1]
	end

	for iter_164_0, iter_164_1 in pairs(var_164_0) do
		for iter_164_2, iter_164_3 in ipairs(iter_164_1) do
			arg_164_0.shopTypeIdList[iter_164_3] = iter_164_0

			if iter_164_3 == arg_164_1 then
				return iter_164_0
			end
		end
	end
end

function var_0_0.OnShopping(arg_165_0, arg_165_1)
	if not arg_165_0.showingCommodity then
		return
	end

	if arg_165_0.purchaseView and arg_165_0.purchaseView:GetLoaded() then
		arg_165_0.purchaseView:Hide()
	end

	if arg_165_0.showingCommodity.id == arg_165_1 then
		arg_165_0.pendingSelectId = arg_165_0:GetNextCommodityIndex(arg_165_1)

		arg_165_0:GetAllCommodities()
		arg_165_0:Refresh(false)
	end
end

function var_0_0.OnFurnitureUpdate(arg_166_0, arg_166_1)
	if not arg_166_0.showingCommodity then
		return
	end

	local var_166_0 = arg_166_0.showingCommodity.id

	if Goods.ExistFurniture(var_166_0) and Goods.Id2FurnitureId(var_166_0) == arg_166_1 then
		arg_166_0:GetAllCommodities()
		arg_166_0:Refresh(true)
	end
end

function var_0_0.CheckDownloadSkinList(arg_167_0, arg_167_1)
	local var_167_0 = {}

	for iter_167_0, iter_167_1 in ipairs(arg_167_0.commodities) do
		PaintingGroupConst.AddPaintingNameBySkinID(var_167_0, iter_167_1:getSkinId())
	end

	local var_167_1 = {
		showMask = true,
		isShowBox = true,
		paintingNameList = var_167_0,
		finishFunc = arg_167_1
	}

	PaintingGroupConst.PaintingDownload(var_167_1)
end

function var_0_0.willExit(arg_168_0)
	arg_168_0:ClearCards()

	arg_168_0.spriteCache = nil

	ClearLScrollrect(arg_168_0.scrollrect)
	pg.DynamicBgMgr.GetInstance():ClearBg(arg_168_0:getUIName())

	if arg_168_0.live2dChar then
		arg_168_0.live2dChar:Dispose()

		arg_168_0.live2dChar = nil
	end

	if arg_168_0.voucherMsgBox then
		arg_168_0.voucherMsgBox:Destroy()

		arg_168_0.voucherMsgBox = nil
	end

	if arg_168_0.voucherMulOpMsgBox then
		arg_168_0.voucherMulOpMsgBox:Destroy()

		arg_168_0.voucherMulOpMsgBox = nil
	end

	if arg_168_0.purchaseView then
		arg_168_0.purchaseView:Destroy()

		arg_168_0.purchaseView = nil
	end

	for iter_168_0, iter_168_1 in pairs(arg_168_0.downloads) do
		iter_168_1:Dispose()
	end

	arg_168_0.downloads = {}

	arg_168_0:ClearPainting()

	if arg_168_0._paintingManager then
		arg_168_0._paintingManager:Dispose()
	end

	if arg_168_0.interactionPreview then
		arg_168_0.interactionPreview:Dispose()

		arg_168_0.interactionPreview = nil
	end

	arg_168_0:disposeEvent()
	arg_168_0:ClearTimer()
	arg_168_0:ReturnChar()
	arg_168_0:UnOverlay()
end

function var_0_0.GetNextCommodityIndex(arg_169_0, arg_169_1)
	for iter_169_0, iter_169_1 in ipairs(arg_169_0.displays) do
		if iter_169_1.id == arg_169_1 then
			if iter_169_0 == #arg_169_0.displays then
				return arg_169_1
			end

			return arg_169_0.displays[iter_169_0 + 1].id
		end
	end
end

function var_0_0.onBackPressed(arg_170_0)
	pg.m02:sendNotification(NewShopMainScene.CLOSE_VIEW)
end

return var_0_0
