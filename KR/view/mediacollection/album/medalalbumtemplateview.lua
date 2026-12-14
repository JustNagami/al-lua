local var_0_0 = class("StarLightMedalAlbumView", import("view.base.BaseUI"))

var_0_0.ICON_SCALE = 1.35
var_0_0.MEDAL_COUNT = 8

local function var_0_1(arg_1_0)
	local var_1_0 = pg.activity_template[arg_1_0.id].config_data

	return _.any(var_1_0, function(arg_2_0)
		return Task.New({
			id = arg_2_0
		}):HasActMedalAward()
	end)
end

local function var_0_2()
	local var_3_0 = getProxy(ActivityProxy):getActivitiesByType(ActivityConst.ACTIVITY_TYPE_TASKS)

	for iter_3_0, iter_3_1 in ipairs(var_3_0) do
		if var_0_1(iter_3_1) then
			return iter_3_1
		end
	end

	return nil
end

function var_0_0.GetHelpTips(arg_4_0)
	local var_4_0 = var_0_2()

	if not var_4_0 then
		return ""
	end

	local var_4_1 = var_4_0:GetActivityTimeStr()
	local var_4_2 = string.split(var_4_1, "-")

	return pg.gametip.help_starLightAlbum.tip
end

function var_0_0.getResource(arg_5_0)
	local var_5_0 = {}
	local var_5_1 = arg_5_0.GROUP_ID
	local var_5_2 = var_5_1 and pg.activity_medal_group[var_5_1]

	if var_5_2 and var_5_2.item_show then
		local var_5_3 = {}

		local function var_5_4(arg_6_0)
			if noEmptyStr(arg_6_0) and not table.contains(var_5_3, arg_6_0) then
				table.insert(var_5_3, arg_6_0)
			end
		end

		for iter_5_0, iter_5_1 in ipairs(var_5_2.item_show) do
			if iter_5_1 and #iter_5_1 > 0 then
				local var_5_5 = Drop.New({
					type = iter_5_1[1],
					id = iter_5_1[2],
					count = iter_5_1[3] or 1
				})
				local var_5_6 = var_5_5:getIcon()

				if var_5_5.type == DROP_TYPE_FURNITURE then
					var_5_6 = "furnitureicon/" .. var_5_6
				end

				var_5_4(var_5_6)
			end
		end

		for iter_5_2, iter_5_3 in ipairs(var_5_3) do
			table.insert(var_5_0, iter_5_3)
		end
	end

	table.insertto(var_5_0, var_0_0.super.getResource(arg_5_0))

	return var_5_0
end

function var_0_0.SetMedalGroupData(arg_7_0, arg_7_1)
	arg_7_0.medalGroupList = arg_7_1
	arg_7_0.currentMedalGroup = arg_7_0.medalGroupList[arg_7_0.GROUP_ID] or ActivityMedalGroup.New(arg_7_0.GROUP_ID)

	if arg_7_0.currentMedalGroup:GetMedalGroupState() == ActivityMedalGroup.STATE_ACTIVE then
		arg_7_0.medalTaskView:SetMedalGroup(arg_7_0.currentMedalGroup)
	end

	arg_7_0.medalDetailView:SetMedalGroup(arg_7_0.currentMedalGroup)

	local var_7_0 = arg_7_0.currentMedalGroup:GetMedalIds()

	for iter_7_0 = 1, arg_7_0.MEDAL_COUNT do
		local var_7_1 = var_7_0[iter_7_0]

		LoadImageSpriteAsync("activitymedal/" .. var_7_1 .. "_l", arg_7_0.slots[iter_7_0].slot, true)
		LoadImageSpriteAsync("activitymedal/" .. var_7_1, arg_7_0.slots[iter_7_0].active, true)
	end
end

function var_0_0.ShowPageBtn(arg_8_0, arg_8_1)
	setActive(arg_8_0.prevBtn, false)
	setActive(arg_8_0.nextBtn, false)
end

function var_0_0.UpdateMedalList(arg_9_0)
	return
end

function var_0_0.init(arg_10_0)
	arg_10_0:FindUI()

	arg_10_0.loader = AutoLoader.New()
end

function var_0_0.FindUI(arg_11_0)
	local var_11_0 = arg_11_0._tf:Find("Top")

	arg_11_0.bg = arg_11_0._tf:Find("mask")
	arg_11_0.backBtn = var_11_0:Find("BackBtn")
	arg_11_0.helpBtn = var_11_0:Find("InfoBtn")
	arg_11_0.taskBtn = arg_11_0._tf:Find("Desk/taskBtn")
	arg_11_0.prevBtn = arg_11_0._tf:Find("Desk/prevBtn")
	arg_11_0.nextBtn = arg_11_0._tf:Find("Desk/nextBtn")
	arg_11_0.slots = {}

	for iter_11_0 = 1, arg_11_0.MEDAL_COUNT do
		arg_11_0.slots[iter_11_0] = {
			slot = arg_11_0._tf:Find("Desk/Slot" .. iter_11_0),
			active = arg_11_0._tf:Find("Desk/Slot" .. iter_11_0 .. "/active"),
			tips = arg_11_0._tf:Find("Desk/Slot" .. iter_11_0 .. "/reddot"),
			click = arg_11_0._tf:Find("Desk/Slot" .. iter_11_0 .. "/Click")
		}
	end

	arg_11_0.medalLock = arg_11_0._tf:Find("Desk/medal")
	arg_11_0.trophyLock = arg_11_0._tf:Find("Desk/trophy")
	arg_11_0.medalDetailView = MedalDetailPanel.New(arg_11_0._tf:Find("DetailView"), arg_11_0)

	arg_11_0.medalDetailView:SetIconScale(arg_11_0.ICON_SCALE)

	arg_11_0.medalTaskView = MedalTaskPanel.New(arg_11_0._tf:Find("TaskView"), arg_11_0)
end

function var_0_0.didEnter(arg_12_0)
	var_0_0.super.didEnter(arg_12_0)
	arg_12_0:AddListener()
	arg_12_0:UpdateView()
	pg.UIMgr.GetInstance():BlurPanel(arg_12_0._tf)
end

function var_0_0.AddListener(arg_13_0)
	onButton(arg_13_0, arg_13_0.backBtn, function()
		arg_13_0:closeView()
	end, SFX_CANCEL)

	for iter_13_0 = 1, arg_13_0.MEDAL_COUNT do
		onButton(arg_13_0, arg_13_0.slots[iter_13_0].click, function()
			arg_13_0:showMedalView(iter_13_0)
		end)
	end

	onButton(arg_13_0, arg_13_0.taskBtn, function()
		arg_13_0:showTaskView()
	end)
	onButton(arg_13_0, arg_13_0.bg, function()
		arg_13_0:closeView()
	end, SFX_PANEL)
	onButton(arg_13_0, arg_13_0.helpBtn, function()
		local var_18_0 = arg_13_0:GetHelpTips()

		if not var_18_0 or var_18_0 == "" then
			return
		end

		pg.MsgboxMgr.GetInstance():ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = var_18_0
		})
	end)
	onButton(arg_13_0, arg_13_0.medalLock, function()
		local var_19_0 = arg_13_0.currentMedalGroup:getConfig("item_show")[2]
		local var_19_1 = {
			type = var_19_0[1],
			id = var_19_0[2],
			count = var_19_0[3]
		}

		arg_13_0:emit(BaseUI.ON_DROP, var_19_1)
	end, SFX_PANEL)

	if arg_13_0.trophyLock then
		onButton(arg_13_0, arg_13_0.trophyLock, function()
			local var_20_0 = arg_13_0.currentMedalGroup:getConfig("item_show")[1]
			local var_20_1 = {
				type = var_20_0[1],
				id = var_20_0[2],
				count = var_20_0[3]
			}

			arg_13_0:emit(BaseUI.ON_DROP, var_20_1)
		end, SFX_PANEL)
	end
end

function var_0_0.showMedalView(arg_21_0, arg_21_1)
	arg_21_0.medalDetailView:SetCurrentIndex(arg_21_1)
	arg_21_0.medalDetailView:UpdateMedal()
	arg_21_0.medalDetailView:SetActive(true)
end

function var_0_0.showTaskView(arg_22_0)
	arg_22_0.medalTaskView:ShowMedalTask()
	arg_22_0.medalTaskView:SetActive(true)
end

function var_0_0.UpdateView(arg_23_0)
	local var_23_0 = arg_23_0.currentMedalGroup:GetMedalIds()
	local var_23_1 = arg_23_0.currentMedalGroup:GetMedalList()

	for iter_23_0 = 1, arg_23_0.MEDAL_COUNT do
		local var_23_2 = var_23_0[iter_23_0]
		local var_23_3 = arg_23_0.slots[iter_23_0]

		if var_23_1[var_23_2].timeStamp then
			setActive(var_23_3.active, true)
		else
			setActive(var_23_3.active, false)
		end
	end

	if arg_23_0.trophyLock then
		arg_23_0.trophyLock:GetComponent(typeof(Image)).enabled = not arg_23_0:OwnTrophy()
	end

	arg_23_0.medalLock:GetComponent(typeof(Image)).enabled = not arg_23_0:OwnMedal()

	setActive(arg_23_0.taskBtn, arg_23_0.currentMedalGroup:GetMedalGroupState() == ActivityMedalGroup.STATE_ACTIVE)
end

function var_0_0.OwnTrophy(arg_24_0)
	local var_24_0 = arg_24_0.currentMedalGroup:getConfig("task_show")
	local var_24_1 = -1

	if var_24_0 and type(var_24_0) == "table" then
		var_24_1 = var_24_0[1]
	end

	if var_24_1 <= 0 then
		return false
	end

	local var_24_2 = pg.task_data_template[var_24_1].award_display[1]

	return Task.OwnSpAward(var_24_2)
end

function var_0_0.OwnMedal(arg_25_0)
	local var_25_0 = arg_25_0.currentMedalGroup:getConfig("task_show")
	local var_25_1 = -1

	if var_25_0 and type(var_25_0) == "table" then
		var_25_1 = var_25_0[2]
	end

	if var_25_1 <= 0 then
		return false
	end

	local var_25_2 = pg.task_data_template[var_25_1].award_display
	local var_25_3 = var_25_2[#var_25_2]

	return Task.OwnSpAward(var_25_3)
end

function var_0_0.FlushTaskPanel(arg_26_0)
	arg_26_0.medalTaskView:SetMedalGroup(arg_26_0.currentMedalGroup)
	arg_26_0.medalTaskView:ShowMedalTask()
end

function var_0_0.willExit(arg_27_0)
	arg_27_0.medalDetailView:SetActive(false)
	arg_27_0.medalTaskView:SetActive(false)
	arg_27_0.medalDetailView:Dispose()
	arg_27_0.medalTaskView:Dispose()
	pg.UIMgr.GetInstance():UnOverlayPanel(arg_27_0._tf)
	arg_27_0.loader:Clear()
end

return var_0_0
