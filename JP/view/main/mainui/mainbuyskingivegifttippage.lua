local var_0_0 = class("MainBuySkinGiveGiftTipPage", import("view.base.BaseSubView"))
local var_0_1 = import("view.main.MainUI.CardCarouselRect")
local var_0_2 = 8
local var_0_3 = {
	[299061] = 110
}
local var_0_4 = {
	[299061] = 1.1
}

function var_0_0.getUIName(arg_1_0)
	return "MainBuySkinGiveGiftTipPage"
end

function var_0_0.GetStopRemindKey(arg_2_0)
	local var_2_0 = getProxy(PlayerProxy):getRawData().id

	return "#BuySkinGiveGiftStopRemind#_" .. var_2_0 .. "_" .. arg_2_0
end

function var_0_0.IsStopRemind(arg_3_0)
	return PlayerPrefs.GetInt(var_0_0.GetStopRemindKey(arg_3_0), 0) == 1
end

function var_0_0.OnLoaded(arg_4_0)
	local var_4_0 = arg_4_0._tf:Find("window")

	arg_4_0.cancelBtn = var_4_0:Find("btn_confirm")
	arg_4_0.progressText = var_4_0:Find("tag/Text")
	arg_4_0.stopRemindToggle = var_4_0:Find("stopRemind")
	arg_4_0.skinContainer = var_4_0:Find("list")
	arg_4_0.skinTpl = arg_4_0.skinContainer:Find("tpl")
	arg_4_0.skinTpl.sizeDelta = arg_4_0.skinTpl:Find("main").sizeDelta

	setActive(arg_4_0.skinTpl, false)

	local var_4_1 = arg_4_0._tf:Find("material")

	arg_4_0.perspectiveMaterial = var_4_1:GetComponent(typeof(UnityEngine.UI.Graphic)).material

	setActive(var_4_1, false)
	setText(arg_4_0.stopRemindToggle:Find("Text"), i18n("common_stop_remind"))
	setText(var_4_0:Find("list/tpl/main/got/Text"), i18n("shop_new_purchased"))
	setActive(arg_4_0._tf, false)
end

function var_0_0.OnInit(arg_5_0)
	onToggle(arg_5_0, arg_5_0.stopRemindToggle, function(arg_6_0)
		PlayerPrefs.SetInt(var_0_0.GetStopRemindKey(arg_5_0.activity.id), arg_6_0 and 1 or 0)
		PlayerPrefs.Save()
	end, SFX_PANEL)
	onButton(arg_5_0, arg_5_0.cancelBtn, function()
		arg_5_0:Hide()
	end, SFX_CANCEL)
end

function var_0_0.Show(arg_8_0, arg_8_1)
	arg_8_0.activity = arg_8_1

	setText(arg_8_0.progressText, i18n("main_buy_skin_give_gift_tip", arg_8_1:GetOwnedSkinCount(), arg_8_1:GetTargetCount()))
	arg_8_0:UpdatePaintings()
end

function var_0_0.UpdatePaintings(arg_9_0)
	arg_9_0:ClearCarousel()

	arg_9_0.paintingsLoading = true

	pg.UIMgr.GetInstance():LoadingOn(false)
	setActive(arg_9_0._tf, false)

	local var_9_0 = var_0_1.CreateConfig({
		interval = var_0_2,
		perspectiveMaterial = arg_9_0.perspectiveMaterial
	})

	arg_9_0.cardCarousel = var_0_1.New(arg_9_0.skinContainer, arg_9_0.skinTpl, var_9_0)

	local var_9_1 = arg_9_0.activity:GetSkinIds()
	local var_9_2 = arg_9_0.paintings
	local var_9_3 = {}

	for iter_9_0, iter_9_1 in ipairs(var_9_1) do
		table.insert(var_9_3, function(arg_10_0)
			if arg_9_0.paintings ~= var_9_2 then
				return
			end

			local var_10_0 = arg_9_0.cardCarousel:AddItem()

			arg_9_0:UpdatePainting(iter_9_1, var_10_0, arg_10_0)
		end)
	end

	seriesAsync(var_9_3, function()
		if arg_9_0.paintings == var_9_2 and arg_9_0.cardCarousel then
			var_0_0.super.Show(arg_9_0)
			pg.UIMgr.GetInstance():BlurPanel(arg_9_0._tf)

			arg_9_0.isBlurred = true

			arg_9_0.cardCarousel:Start()
			arg_9_0:StopPaintingLoading()
		end
	end)
end

function var_0_0.UpdatePainting(arg_12_0, arg_12_1, arg_12_2, arg_12_3)
	local var_12_0 = table.indexof(arg_12_0.activity:GetSkinIds(), arg_12_1)

	setImageSprite(arg_12_2:Find("main/name"), LoadSprite("ui/MainBuySkinGiveGiftTipUI_atlas", var_12_0), true)

	local var_12_1 = pg.ship_skin_template[arg_12_1].painting
	local var_12_2 = arg_12_0.paintings
	local var_12_3 = arg_12_2:Find("main/mask/paint")
	local var_12_4 = var_0_3[arg_12_1]

	if var_12_4 then
		setAnchoredPosition(var_12_3, {
			x = var_12_3.anchoredPosition.x + var_12_4
		})
	end

	local var_12_5 = var_0_4[arg_12_1]

	if var_12_5 then
		local var_12_6 = var_12_3.localScale

		var_12_3.localScale = Vector3.New(var_12_6.x * var_12_5, var_12_6.y * var_12_5, var_12_6.z)
	end

	table.insert(var_12_2, {
		paint = var_12_3,
		paintingName = var_12_1
	})

	local var_12_7 = pg.ship_skin_template[arg_12_1].shop_id
	local var_12_8 = pg.shop_template[var_12_7] ~= nil

	setActive(arg_12_2:Find("main/price"), var_12_8)

	if var_12_8 then
		local var_12_9 = Goods.Create({
			shop_id = var_12_7
		}, Goods.TYPE_SKIN)

		setText(arg_12_2:Find("main/price/Text"), var_12_9:GetPrice())
	end

	local var_12_10 = getProxy(ShipSkinProxy):hasNonLimitSkin(arg_12_1)

	setActive(arg_12_2:Find("main/got"), var_12_10)
	onButton(arg_12_0, arg_12_2, function()
		arg_12_0:Hide()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SKINSHOP)
	end, SFX_PANEL)

	local var_12_11 = GetOrAddComponent(var_12_3:Find("fitter"), "PaintingScaler")

	setPaintingPrefabAsync(var_12_3, var_12_1, var_12_11.FrameName, function()
		if arg_12_0.paintings ~= var_12_2 or IsNil(arg_12_2) then
			retPaintingPrefab(var_12_3, var_12_1)

			return
		end

		if arg_12_3 then
			arg_12_3()
		end
	end)
end

function var_0_0.ClearPaintings(arg_15_0)
	local var_15_0 = arg_15_0.paintings or {}

	arg_15_0.paintings = {}

	for iter_15_0, iter_15_1 in ipairs(var_15_0) do
		retPaintingPrefab(iter_15_1.paint, iter_15_1.paintingName)
	end
end

function var_0_0.StopPaintingLoading(arg_16_0)
	if not arg_16_0.paintingsLoading then
		return
	end

	arg_16_0.paintingsLoading = false

	pg.UIMgr.GetInstance():LoadingOff()
end

function var_0_0.ClearCarousel(arg_17_0)
	if arg_17_0.cardCarousel then
		arg_17_0.cardCarousel:Stop()
		arg_17_0.cardCarousel:ClearPerspective()
	end

	arg_17_0:ClearPaintings()

	if arg_17_0.cardCarousel then
		arg_17_0.cardCarousel:Dispose()

		arg_17_0.cardCarousel = nil
	end

	arg_17_0:StopPaintingLoading()
end

function var_0_0.Hide(arg_18_0)
	var_0_0.super.Hide(arg_18_0)
	arg_18_0:ClearCarousel()
end

function var_0_0.OnDestroy(arg_19_0)
	arg_19_0:ClearCarousel()

	if arg_19_0.isBlurred then
		pg.UIMgr.GetInstance():UnOverlayPanel(arg_19_0._tf, pg.UIMgr.GetInstance()._normalUIMain)

		arg_19_0.isBlurred = false
	end
end

return var_0_0
