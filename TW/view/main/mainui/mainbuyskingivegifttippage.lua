local var_0_0 = class("MainBuySkinGiveGiftTipPage", import("view.base.BaseSubView"))
local var_0_1 = import("view.main.MainUI.CardCarouselRect")
local var_0_2 = 8
local var_0_3 = "ui/mainbuyskingivegifttipui_atlas"
local var_0_4 = {
	[299061] = 110
}
local var_0_5 = {
	[299061] = 1.1
}

function var_0_0.getUIName(arg_1_0)
	return "MainBuySkinGiveGiftTipPage"
end

function var_0_0.getResource(arg_2_0)
	local var_2_0 = var_0_0.super.getResource(arg_2_0)

	table.insert(var_2_0, var_0_3)

	return var_2_0
end

function var_0_0.GetStopRemindKey(arg_3_0)
	local var_3_0 = getProxy(PlayerProxy):getRawData().id

	return "#BuySkinGiveGiftStopRemind#_" .. var_3_0 .. "_" .. arg_3_0
end

function var_0_0.IsStopRemind(arg_4_0)
	return PlayerPrefs.GetInt(var_0_0.GetStopRemindKey(arg_4_0), 0) == 1
end

function var_0_0.OnLoaded(arg_5_0)
	local var_5_0 = arg_5_0._tf:Find("window")

	arg_5_0.cancelBtn = var_5_0:Find("btn_confirm")
	arg_5_0.progressText = var_5_0:Find("tag/Text")
	arg_5_0.stopRemindToggle = var_5_0:Find("stopRemind")
	arg_5_0.skinContainer = var_5_0:Find("list")
	arg_5_0.skinTpl = arg_5_0.skinContainer:Find("tpl")
	arg_5_0.skinTpl.sizeDelta = arg_5_0.skinTpl:Find("main").sizeDelta

	setActive(arg_5_0.skinTpl, false)

	local var_5_1 = arg_5_0._tf:Find("material")

	arg_5_0.perspectiveMaterial = var_5_1:GetComponent(typeof(UnityEngine.UI.Graphic)).material

	setActive(var_5_1, false)
	setText(arg_5_0.stopRemindToggle:Find("Text"), i18n("common_stop_remind"))
	setText(var_5_0:Find("list/tpl/main/got/Text"), i18n("shop_new_purchased"))
	setActive(arg_5_0._tf, false)
end

function var_0_0.OnInit(arg_6_0)
	onToggle(arg_6_0, arg_6_0.stopRemindToggle, function(arg_7_0)
		PlayerPrefs.SetInt(var_0_0.GetStopRemindKey(arg_6_0.activity.id), arg_7_0 and 1 or 0)
		PlayerPrefs.Save()
	end, SFX_PANEL)
	onButton(arg_6_0, arg_6_0.cancelBtn, function()
		arg_6_0:Hide()
	end, SFX_CANCEL)
end

function var_0_0.Show(arg_9_0, arg_9_1)
	arg_9_0.activity = arg_9_1

	setText(arg_9_0.progressText, i18n("main_buy_skin_give_gift_tip", arg_9_1:GetOwnedSkinCount(), arg_9_1:GetTargetCount()))
	arg_9_0:UpdatePaintings()
end

function var_0_0.UpdatePaintings(arg_10_0)
	arg_10_0:ClearCarousel()

	arg_10_0.paintingsLoading = true

	pg.UIMgr.GetInstance():LoadingOn(false)
	setActive(arg_10_0._tf, false)

	local var_10_0 = var_0_1.CreateConfig({
		interval = var_0_2,
		perspectiveMaterial = arg_10_0.perspectiveMaterial
	})

	arg_10_0.cardCarousel = var_0_1.New(arg_10_0.skinContainer, arg_10_0.skinTpl, var_10_0)

	local var_10_1 = arg_10_0.activity:GetSkinIds()
	local var_10_2 = arg_10_0.paintings
	local var_10_3 = {}
	local var_10_4 = HXSet.isHx()
	local var_10_5 = {
		function(arg_11_0)
			SplitPackConst.DownloadByLuaArr(var_10_3, arg_11_0)
		end
	}

	for iter_10_0, iter_10_1 in ipairs(var_10_1) do
		local var_10_6 = pg.ship_skin_template[iter_10_1].painting
		local var_10_7 = "painting/" .. string.lower(var_10_6)

		table.insert(var_10_3, var_10_7)

		if var_10_4 then
			table.insert(var_10_3, var_10_7 .. "_hx")
		end

		table.insert(var_10_5, function(arg_12_0)
			if arg_10_0.paintings ~= var_10_2 then
				return
			end

			local var_12_0 = arg_10_0.cardCarousel:AddItem()

			arg_10_0:UpdatePainting(iter_10_1, var_10_6, var_12_0, arg_12_0)
		end)
	end

	seriesAsync(var_10_5, function()
		if arg_10_0.paintings == var_10_2 and arg_10_0.cardCarousel then
			var_0_0.super.Show(arg_10_0)
			pg.UIMgr.GetInstance():BlurPanel(arg_10_0._tf)

			arg_10_0.isBlurred = true

			arg_10_0.cardCarousel:Start()
			arg_10_0:StopPaintingLoading()
		end
	end)
end

function var_0_0.UpdatePainting(arg_14_0, arg_14_1, arg_14_2, arg_14_3, arg_14_4)
	local var_14_0 = table.indexof(arg_14_0.activity:GetSkinIds(), arg_14_1)

	setImageSprite(arg_14_3:Find("main/name"), LoadSprite(var_0_3, var_14_0), true)

	local var_14_1 = arg_14_0.paintings
	local var_14_2 = arg_14_3:Find("main/mask/paint")
	local var_14_3 = var_0_4[arg_14_1]

	if var_14_3 then
		setAnchoredPosition(var_14_2, {
			x = var_14_2.anchoredPosition.x + var_14_3
		})
	end

	local var_14_4 = var_0_5[arg_14_1]

	if var_14_4 then
		local var_14_5 = var_14_2.localScale

		var_14_2.localScale = Vector3.New(var_14_5.x * var_14_4, var_14_5.y * var_14_4, var_14_5.z)
	end

	local var_14_6 = arg_14_0._loader:GetPainting(arg_14_2, true, function(arg_15_0, arg_15_1)
		if arg_14_0.paintings ~= var_14_1 or IsNil(arg_14_3) then
			arg_14_0._loader:CancelRequest(arg_15_1)

			return
		end

		setParent(arg_15_0, arg_14_3:Find("main/mask/paint/fitter"), false)

		if arg_14_4 then
			arg_14_4()
		end
	end)

	table.insert(var_14_1, var_14_6)

	local var_14_7 = pg.ship_skin_template[arg_14_1].shop_id
	local var_14_8 = pg.shop_template[var_14_7] ~= nil

	setActive(arg_14_3:Find("main/price"), var_14_8)

	if var_14_8 then
		local var_14_9 = Goods.Create({
			shop_id = var_14_7
		}, Goods.TYPE_SKIN)

		setText(arg_14_3:Find("main/price/Text"), var_14_9:GetPrice())
	end

	local var_14_10 = getProxy(ShipSkinProxy):hasNonLimitSkin(arg_14_1)

	setActive(arg_14_3:Find("main/got"), var_14_10)
	onButton(arg_14_0, arg_14_3, function()
		arg_14_0:Hide()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SKINSHOP)
	end, SFX_PANEL)
end

function var_0_0.ClearPaintings(arg_17_0)
	local var_17_0 = arg_17_0.paintings or {}

	arg_17_0.paintings = {}

	for iter_17_0, iter_17_1 in ipairs(var_17_0) do
		arg_17_0._loader:CancelRequest(iter_17_1)
	end
end

function var_0_0.StopPaintingLoading(arg_18_0)
	if not arg_18_0.paintingsLoading then
		return
	end

	arg_18_0.paintingsLoading = false

	pg.UIMgr.GetInstance():LoadingOff()
end

function var_0_0.ClearCarousel(arg_19_0)
	if arg_19_0.cardCarousel then
		arg_19_0.cardCarousel:Stop()
		arg_19_0.cardCarousel:ClearPerspective()
	end

	arg_19_0:ClearPaintings()

	if arg_19_0.cardCarousel then
		arg_19_0.cardCarousel:Dispose()

		arg_19_0.cardCarousel = nil
	end

	arg_19_0:StopPaintingLoading()
end

function var_0_0.Hide(arg_20_0)
	var_0_0.super.Hide(arg_20_0)
	arg_20_0:ClearCarousel()
end

function var_0_0.OnDestroy(arg_21_0)
	arg_21_0:ClearCarousel()

	if arg_21_0.isBlurred then
		pg.UIMgr.GetInstance():UnOverlayPanel(arg_21_0._tf, pg.UIMgr.GetInstance()._normalUIMain)

		arg_21_0.isBlurred = false
	end
end

return var_0_0
