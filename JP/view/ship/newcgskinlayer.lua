local var_0_0 = class("NewCgSkinLayer", import("..base.BaseUI"))

function var_0_0.getUIName(arg_1_0)
	return "NewCgSkinUI"
end

function var_0_0.getResource(arg_2_0)
	local var_2_0 = arg_2_0.contextData.cg_list or {}
	local var_2_1 = CgSkin.GetCgPrint(var_2_0)

	return table.insertto(var_2_1, var_0_0.super.getResource(arg_2_0))
end

function var_0_0.preload(arg_3_0, arg_3_1)
	if arg_3_1 then
		arg_3_1()
	end
end

function var_0_0.init(arg_4_0)
	arg_4_0.cgList = arg_4_0.contextData.cg_list
	arg_4_0.isInView = false
end

function var_0_0.didEnter(arg_5_0)
	arg_5_0._shake = arg_5_0._tf:Find("shake_panel")
	arg_5_0._shade = arg_5_0._tf:Find("shade")
	arg_5_0._bg = arg_5_0._shake:Find("bg")
	arg_5_0._staticBg = arg_5_0._bg:Find("static_bg")
	arg_5_0._paintingTF = arg_5_0._shake:Find("paint")
	arg_5_0._left = arg_5_0._shake:Find("left_panel")
	arg_5_0._right = arg_5_0._shake:Find("right_panel")
	arg_5_0._viewBtn = arg_5_0._left:Find("view_btn")
	arg_5_0._shareBtn = arg_5_0._left:Find("share_btn")
	arg_5_0.clickTF = arg_5_0._shake:Find("click")

	onButton(arg_5_0, arg_5_0._viewBtn, function()
		arg_5_0:paintView()
	end, SFX_PANEL)
	onButton(arg_5_0, arg_5_0.clickTF, function()
		if arg_5_0.isInView then
			arg_5_0:paintView()

			return
		end

		if arg_5_0.isLoading then
			return
		end

		if arg_5_0.cgIndex <= #arg_5_0.cgList then
			arg_5_0:SetCgSkin(arg_5_0.cgList[arg_5_0.cgIndex])

			return
		end

		arg_5_0:closeView()
	end, SFX_CANCEL)
	pg.UIMgr.GetInstance():OverlayPanel(arg_5_0._tf)

	arg_5_0.cgIndex = 1

	arg_5_0:SetCgSkin(arg_5_0.cgList[arg_5_0.cgIndex])
end

function var_0_0.SetCgSkin(arg_8_0, arg_8_1)
	if arg_8_0.isLoading then
		return
	end

	arg_8_0:clearPainting()

	arg_8_0.cg = GetOrAddComponent(arg_8_0._tf, typeof(CanvasGroup))
	arg_8_0.cg.alpha = 0

	local var_8_0 = pg.ship_skin_illustration[arg_8_1]
	local var_8_1 = var_8_0.prefab
	local var_8_2 = var_8_0.name
	local var_8_3 = var_8_0.name_illustration

	arg_8_0:shadeEffect()
	arg_8_0:loadingPainting(var_8_1)
	setText(findTF(arg_8_0._right, "name_card/ship_name"), var_8_2)
	setText(findTF(arg_8_0._right, "name_card/cg_name"), var_8_3)

	arg_8_0.cgIndex = arg_8_0.cgIndex + 1
end

function var_0_0.clearPainting(arg_9_0)
	if arg_9_0.paintingName then
		retPaintingPrefab(arg_9_0._paintingTF, arg_9_0.paintingName)

		arg_9_0.paintingGo = nil
		arg_9_0.paintingName = nil
	end
end

function var_0_0.shadeEffect(arg_10_0)
	if arg_10_0._shadeEffectGo and not IsNil(arg_10_0._shadeEffectGo) then
		Destroy(arg_10_0._shadeEffectGo)
	end

	local var_10_0 = arg_10_0:loadUISync("getrole")

	arg_10_0._shadeEffectGo = var_10_0
	var_10_0.layer = LayerMask.NameToLayer("UI")
	var_10_0.transform.localPosition = Vector3(0, 0, -10)

	setParent(var_10_0, arg_10_0._tf, false)
	setActive(var_10_0, false)
	onNextTick(function()
		setActive(var_10_0, true)
		setActive(arg_10_0._shade, false)
	end)

	arg_10_0.cg.alpha = 1
	arg_10_0._shade:GetComponent(typeof(Image)).color = Color.New(0, 0, 0, 0)

	onButton(arg_10_0, arg_10_0._shareBtn, function()
		pg.ShareMgr.GetInstance():Share(pg.ShareMgr.TypeNewSkin)
	end, SFX_PANEL)
end

function var_0_0.setPaintingLoading(arg_13_0, arg_13_1)
	arg_13_1 = tobool(arg_13_1)

	if tobool(arg_13_0._paintingLoadingOn) == arg_13_1 then
		return
	end

	arg_13_0._paintingLoadingOn = arg_13_1

	if arg_13_1 then
		pg.UIMgr.GetInstance():LoadingOn()
	else
		pg.UIMgr.GetInstance():LoadingOff()
	end
end

function var_0_0.loadingPainting(arg_14_0, arg_14_1)
	arg_14_0.isLoading = true

	arg_14_0:setPaintingLoading(true)
	setPaintingPrefabAsync(arg_14_0._paintingTF, arg_14_1, "mainNormal", function(arg_15_0)
		arg_14_0:setPaintingLoading(false)

		arg_14_0.isLoading = false

		if arg_14_0._isExit then
			if not IsNil(arg_14_0._paintingTF) then
				retPaintingPrefab(arg_14_0._paintingTF, arg_14_1)
			end

			return
		end

		setActive(arg_15_0, false)
		setActive(arg_15_0, true)

		arg_14_0.paintingName = arg_14_1
		arg_14_0.paintingGo = arg_15_0
	end)
end

function var_0_0.paintView(arg_16_0)
	arg_16_0.isInView = not arg_16_0.isInView

	setActive(arg_16_0._right, not arg_16_0.isInView)
	setActive(arg_16_0._left, not arg_16_0.isInView)
end

function var_0_0.onBackPressed(arg_17_0)
	if arg_17_0.isLoading then
		return
	end

	triggerButton(arg_17_0.clickTF)
end

function var_0_0.recyclePainting(arg_18_0)
	return
end

function var_0_0.willExit(arg_19_0)
	arg_19_0._isExit = true

	arg_19_0:setPaintingLoading(false)

	arg_19_0.isLoading = false

	arg_19_0:clearPainting()
	pg.UIMgr.GetInstance():UnOverlayPanel(arg_19_0._tf)
end

return var_0_0
