local var_0_0 = class("VeritasAcademyCollectMsgBox", import("view.base.BaseSubView"))

function var_0_0.getUIName(arg_1_0)
	return "VeritasAcademyCollectMsgBox"
end

function var_0_0.OnLoaded(arg_2_0)
	arg_2_0.bg = arg_2_0._tf:Find("bg")
	arg_2_0.btnClose = arg_2_0._tf:Find("window/top/btnBack")

	onButton(arg_2_0, arg_2_0.btnClose, function()
		arg_2_0:Hide()
	end, SOUND_BACK)
	onButton(arg_2_0, arg_2_0.bg, function()
		arg_2_0:Hide()
	end, SOUND_BACK)
end

function var_0_0.OnInit(arg_5_0)
	arg_5_0.window = arg_5_0._tf:Find("window")
	arg_5_0.page = arg_5_0._tf:Find("window/page")
	arg_5_0.title = arg_5_0.page:Find("name_mask/name")
	arg_5_0.owner = arg_5_0.page:Find("owner")

	setText(arg_5_0.owner:Find("title"), i18n("collect_page_got"))

	arg_5_0.ownerLimit = arg_5_0.page:Find("owner_limit")

	setText(arg_5_0.ownerLimit:Find("title"), i18n("collect_page_got"))

	arg_5_0.iconTF = arg_5_0.page:Find("left/IconTpl")
	arg_5_0.ownTF = arg_5_0.page:Find("left/own")
	arg_5_0.detailTF = arg_5_0.page:Find("left/detail")
	arg_5_0.desc = arg_5_0.page:Find("content/desc")
	arg_5_0.list = arg_5_0.window:Find("skipable_list")
	arg_5_0.tpl = arg_5_0.list:Find("tpl")
end

function var_0_0.Show(arg_6_0, arg_6_1)
	var_0_0.super.Show(arg_6_0)
	pg.UIMgr.GetInstance():BlurPanel(arg_6_0._tf, {
		staticBlur = true
	})

	local var_6_0 = Drop.New({
		type = arg_6_1.drop_type,
		id = arg_6_1.drop_id
	})

	updateDrop(arg_6_0.iconTF, var_6_0)
	UpdateOwnDisplay(arg_6_0.ownTF, var_6_0)

	local var_6_1 = var_6_0.cfg

	changeToScrollText(arg_6_0.title, var_6_1.name)
	setText(arg_6_0.desc, var_6_0.desc)

	if arg_6_1.show_type == Msgbox4LinkCollectGuide.SHOW_TYPE_NORMAL then
		setActive(arg_6_0.owner, true)
		setActive(arg_6_0.ownerLimit, false)
		setText(arg_6_0.owner:Find("Text"), arg_6_1.count)
	elseif arg_6_1.show_type == Msgbox4LinkCollectGuide.SHOW_TYPE_LIMIT then
		setActive(arg_6_0.owner, false)
		setActive(arg_6_0.ownerLimit, true)
		setText(arg_6_0.ownerLimit:Find("Text"), arg_6_1.count .. "/" .. (arg_6_1.count_limit or 0))
	end

	local var_6_2 = #arg_6_1.skipable_list

	UIItemList.StaticAlign(arg_6_0.list, arg_6_0.tpl, var_6_2, function(arg_7_0, arg_7_1, arg_7_2)
		if arg_7_0 == UIItemList.EventUpdate then
			local var_7_0 = arg_6_1.skipable_list[arg_7_1 + 1]
			local var_7_1 = var_7_0[1]
			local var_7_2 = var_7_0[2]
			local var_7_3 = var_7_0[3]

			changeToScrollText(arg_7_2:Find("mask/title"), var_7_3)

			local var_7_4 = arg_7_2:Find("skip_btn")

			onButton(arg_6_0, var_7_4, function()
				if var_7_1 == Msgbox4LinkCollectGuide.SKIP_TYPE_SCENE then
					pg.m02:sendNotification(GAME.GO_SCENE, var_7_2[1], var_7_2[2] or {})
				elseif var_7_1 == Msgbox4LinkCollectGuide.SKIP_TYPE_ACTIVITY then
					pg.m02:sendNotification(GAME.GO_SCENE, SCENE.ACTIVITY, {
						id = var_7_2
					})
				end

				arg_6_0:Hide()
			end, SFX_PANEL)
			Canvas.ForceUpdateCanvases()
		end
	end)
end

function var_0_0.Hide(arg_9_0)
	if arg_9_0:isShowing() then
		var_0_0.super.Hide(arg_9_0)
		pg.UIMgr.GetInstance():UnOverlayPanel(arg_9_0._tf, arg_9_0._parentTf)
	end
end

return var_0_0
