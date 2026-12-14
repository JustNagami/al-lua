local var_0_0 = class("CommanderIndexPanel", import("..base.BasePanel"))
local var_0_1 = {
	sort = {
		{
			i18n("word_default"),
			"id"
		},
		{
			i18n("word_level"),
			"Level"
		},
		{
			i18n("word_rarity"),
			"Rarity"
		}
	},
	nation = {
		Nation.US,
		Nation.EN,
		Nation.JP,
		Nation.DE,
		Nation.CN,
		Nation.SN,
		Nation.FF,
		Nation.MNF
	},
	rarity = {
		{
			i18n("word_ssr"),
			5
		},
		{
			i18n("word_sr"),
			4
		},
		{
			i18n("word_r"),
			3
		}
	}
}

function var_0_0.init(arg_1_0)
	arg_1_0.inited = false

	arg_1_0:resetData()

	arg_1_0.sortPanel = arg_1_0:findTF("frame/frame/frame/sort_panel")
	arg_1_0.tpl = arg_1_0:findTF("tpl", arg_1_0.sortPanel)
	arg_1_0.nationPanel = arg_1_0:findTF("frame/frame/frame/nation_panel")
	arg_1_0.nationAllBtn = arg_1_0:findTF("all_btn", arg_1_0.nationPanel)
	arg_1_0.rarityPanel = arg_1_0:findTF("frame/frame/frame/rarity_panel")
	arg_1_0.rarityAllBtn = arg_1_0:findTF("content/all", arg_1_0.rarityPanel)
	arg_1_0.cancelBtn = arg_1_0:findTF("frame/frame/cancel_btn")
	arg_1_0.confirmBtn = arg_1_0:findTF("frame/frame/confirm_btn")
	arg_1_0.closeBtn = arg_1_0:findTF("frame/close_btn")
end

function var_0_0.setOverlay(arg_2_0)
	setParent(arg_2_0._tf, pg.UIMgr.GetInstance().OverlayMain, true)

	local var_2_0 = arg_2_0._tf.localPosition

	arg_2_0._tf.localPosition = Vector3(var_2_0.x, var_2_0.y, 0)
end

function var_0_0.setMainLay(arg_3_0)
	setParent(arg_3_0._tf, arg_3_0.parent._tf, true)
end

function var_0_0.initToggle(arg_4_0)
	arg_4_0:initSort()
	arg_4_0:initNation()
	arg_4_0:initRarity()
end

function var_0_0.initSort(arg_5_0)
	arg_5_0.sortToggles = {}

	for iter_5_0, iter_5_1 in ipairs(var_0_1.sort) do
		local var_5_0 = cloneTplTo(arg_5_0.tpl, arg_5_0.sortPanel:Find("content"))

		onToggle(arg_5_0, var_5_0, function(arg_6_0)
			if arg_6_0 then
				arg_5_0.data.sortData = iter_5_1[2]
			end
		end, SFX_PANEL)
		setText(var_5_0:Find("Text"), iter_5_1[1])

		arg_5_0.sortToggles[iter_5_1[2]] = var_5_0
	end
end

function var_0_0.initNation(arg_7_0)
	arg_7_0.nationToggles = {}

	onToggle(arg_7_0, arg_7_0.nationAllBtn, function(arg_8_0)
		if arg_8_0 then
			for iter_8_0, iter_8_1 in pairs(arg_7_0.nationToggles) do
				triggerToggle(iter_8_1, false)
			end

			arg_7_0.data.nationData = {}
		end

		setToggleEnabled(arg_7_0.nationAllBtn, not arg_8_0)
	end, SFX_PANEL)

	for iter_7_0, iter_7_1 in pairs(var_0_1.nation) do
		local var_7_0 = cloneTplTo(arg_7_0.nationAllBtn, arg_7_0.nationPanel:Find("content"))

		onToggle(arg_7_0, var_7_0, function(arg_9_0)
			if arg_9_0 then
				if #arg_7_0.data.nationData == 0 then
					triggerToggle(arg_7_0.nationAllBtn, false)
				end

				table.insert(arg_7_0.data.nationData, iter_7_1)

				if #arg_7_0.data.nationData == #var_0_1.nation then
					triggerToggle(arg_7_0.nationAllBtn, true)
				end
			elseif #arg_7_0.data.nationData > 0 then
				local var_9_0 = table.indexof(arg_7_0.data.nationData, iter_7_1)

				if var_9_0 then
					table.remove(arg_7_0.data.nationData, var_9_0)

					if #arg_7_0.data.nationData == 0 then
						triggerToggle(arg_7_0.nationAllBtn, true)
					end
				end
			end
		end, SFX_PANEL)
		setText(var_7_0:Find("Text"), Nation.Nation2Name(iter_7_1))

		arg_7_0.nationToggles[iter_7_1] = var_7_0
	end
end

function var_0_0.initRarity(arg_10_0)
	arg_10_0.rarityToggles = {}

	onToggle(arg_10_0, arg_10_0.rarityAllBtn, function(arg_11_0)
		if arg_11_0 then
			for iter_11_0, iter_11_1 in pairs(arg_10_0.rarityToggles) do
				triggerToggle(iter_11_1, false)
			end

			arg_10_0.data.rarityData = {}
		end

		setToggleEnabled(arg_10_0.rarityAllBtn, not arg_11_0)
	end, SFX_PANEL)

	for iter_10_0, iter_10_1 in pairs(var_0_1.rarity) do
		local var_10_0 = cloneTplTo(arg_10_0.rarityAllBtn, arg_10_0.rarityPanel:Find("content"))

		onToggle(arg_10_0, var_10_0, function(arg_12_0)
			if arg_12_0 then
				if #arg_10_0.data.rarityData == 0 then
					triggerToggle(arg_10_0.rarityAllBtn, false)
				end

				table.insert(arg_10_0.data.rarityData, iter_10_1[2])

				if #arg_10_0.data.rarityData == #var_0_1.rarity then
					triggerToggle(arg_10_0.rarityAllBtn, true)
				end
			elseif #arg_10_0.data.rarityData > 0 then
				local var_12_0 = table.indexof(arg_10_0.data.rarityData, iter_10_1[2])

				if var_12_0 then
					table.remove(arg_10_0.data.rarityData, var_12_0)

					if #arg_10_0.data.rarityData == 0 then
						triggerToggle(arg_10_0.rarityAllBtn, true)
					end
				end
			end
		end, SFX_PANEL)
		setText(var_10_0:Find("Text"), iter_10_1[1])

		arg_10_0.rarityToggles[iter_10_1[2]] = var_10_0
	end
end

function var_0_0.show(arg_13_0, arg_13_1)
	setActive(arg_13_0._tf, true)

	if not arg_13_0.inited then
		arg_13_0:initToggle()

		arg_13_0.inited = true
	end

	arg_13_0:updateSelected(arg_13_1)
end

function var_0_0.updateSelected(arg_14_0, arg_14_1)
	local var_14_0 = arg_14_1.sortData or "id"

	triggerToggle(arg_14_0.sortToggles[var_14_0], true)

	local var_14_1 = arg_14_1.nationData or {}

	if #var_14_1 > 0 then
		for iter_14_0, iter_14_1 in pairs(var_14_1) do
			triggerToggle(arg_14_0.nationToggles[iter_14_1], true)
		end
	else
		triggerToggle(arg_14_0.nationAllBtn, true)
	end

	local var_14_2 = arg_14_1.rarityData or {}

	if #var_14_2 > 0 then
		for iter_14_2, iter_14_3 in pairs(var_14_2) do
			triggerToggle(arg_14_0.rarityToggles[iter_14_3], true)
		end
	else
		triggerToggle(arg_14_0.rarityAllBtn, true)
	end
end

function var_0_0.resetData(arg_15_0)
	arg_15_0.data = {
		sortData = "id",
		nationData = {},
		rarityData = {}
	}
end

function var_0_0.hide(arg_16_0)
	setActive(arg_16_0._tf, false)
	arg_16_0:resetData()
end

function var_0_0.clear(arg_17_0)
	return
end

return var_0_0
