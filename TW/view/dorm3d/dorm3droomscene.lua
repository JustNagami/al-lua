local var_0_0 = class("Dorm3dRoomScene", import("view.dorm3d.Dorm3dRoomTemplateScene"))

var_0_0.NOTIFY_UI_STATE = "Dorm3dRoomScene.NOTIFY_UI_STATE"
var_0_0.EXTRA_SET_UI = "Dorm3dRoomScene.EXTRA_SET_UI"
var_0_0.EXTRA_DO_TALK = "Dorm3dRoomScene.EXTRA_DO_TALK"

function var_0_0.getUIName(arg_1_0)
	return "Dorm3dMainUI"
end

function var_0_0.SetApartment(arg_2_0, arg_2_1)
	arg_2_0.apartment = arg_2_1

	arg_2_0:UpdateFavorDisplay()
end

function var_0_0.InitSubViews(arg_3_0)
	arg_3_0.videoPlayer = VoiceChatLoader.New(arg_3_0._tf)
	arg_3_0.stockingView = Dorm3dStockingView.New(arg_3_0._tf, arg_3_0.event, setmetatable({}, {
		__index = arg_3_0.contextData
	}))
	arg_3_0.rtRoleTouchSubView = Dorm3dRTRoleTouchSubView.New(arg_3_0.rtRole:Find("Touch"), arg_3_0.event, setmetatable({
		onClick = function(arg_4_0)
			arg_3_0:emit(RoomTouchSystem.ENTER_TOUCH_MODE, arg_4_0)
		end
	}, {
		__index = arg_3_0.contextData
	}))
	arg_3_0.aimIKView = Dorm3dAimIKView.New(arg_3_0._tf, arg_3_0.event, setmetatable({}, {
		__index = arg_3_0.contextData
	}))
	arg_3_0.ikView = Dorm3dIKView.New(arg_3_0._tf, arg_3_0.event, {
		GetApartment = function()
			return arg_3_0.apartment
		end,
		GetCurrentLadyEnv = function()
			return arg_3_0:GetCurrentLadyEnv()
		end,
		GetSceneItem = function(arg_7_0)
			return arg_3_0:GetSceneItem(arg_7_0)
		end,
		GetScreenPosition = function(arg_8_0, arg_8_1)
			return arg_3_0:GetScreenPosition(arg_8_0, arg_8_1)
		end,
		GetLocalPosition = function(arg_9_0, arg_9_1)
			return arg_3_0:GetLocalPosition(arg_9_0, arg_9_1)
		end
	})
	arg_3_0.touchView = Dorm3dTouchView.New(arg_3_0._tf, arg_3_0.event, {})
end

function var_0_0.init(arg_10_0)
	var_0_0.super.init(arg_10_0)
	Shader.SetGlobalFloat("_ScreenClipOff", 1)

	arg_10_0.pendingStateDic = {}
	arg_10_0.uiContainer = arg_10_0._tf:Find("UI")

	local var_10_0 = arg_10_0.uiContainer:Find("base")

	onButton(arg_10_0, var_10_0:Find("btn_back"), function()
		arg_10_0:emit(BaseUI.ON_BACK)
	end, SFX_DORM_BACK)
	onButton(arg_10_0, var_10_0:Find("btn_back/help"), function()
		pg.MsgboxMgr.GetInstance():ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_dorm3d_info.tip
		})
	end, SFX_PANEL)

	arg_10_0.rtFavorLevel = var_10_0:Find("top/favor_level")

	setActive(arg_10_0.rtFavorLevel, arg_10_0.room:isPersonalRoom())
	onButton(arg_10_0, arg_10_0.rtFavorLevel, function()
		local var_13_0 = {}

		arg_10_0:emit(Dorm3dRoomMediator.OPEN_LEVEL_LAYER, {
			apartment = arg_10_0.apartment,
			timeIndex = arg_10_0.contextData.timeIndex,
			baseCamera = arg_10_0.mainCameraTF,
			roomId = arg_10_0.room:GetConfigID()
		})
	end, SFX_PANEL)
	onButton(arg_10_0, var_10_0:Find("top/setting"), function()
		arg_10_0:emit(Dorm3dRoomMediator.OPEN_SETTING_LAYER)
	end)
	onButton(arg_10_0, var_10_0:Find("left/btn_photograph"), function()
		if #arg_10_0.contextData.groupIds == 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_photo_no_role"))

			return
		end

		local var_15_0, var_15_1 = arg_10_0:CheckSystemOpen("Photo")

		if not var_15_0 then
			pg.TipsMgr.GetInstance():ShowTips(var_15_1)

			return
		end

		if not arg_10_0.apartment then
			local var_15_2 = arg_10_0.contextData.groupIds[1]

			for iter_15_0 in pairs(arg_10_0.ladyDict) do
				if arg_10_0:GetLadyBaseZone(iter_15_0) == arg_10_0:GetCurrentZoneNodeName() then
					var_15_2 = iter_15_0

					break
				end
			end

			arg_10_0:SetApartment(getProxy(ApartmentProxy):getApartment(var_15_2))
		end

		getProxy(Dorm3dChatProxy):TriggerEvent({
			{
				value = 1,
				event_type = arg_10_0.contextData.timeIndex == 1 and 114 or 119,
				ship_id = arg_10_0.apartment:GetConfigID()
			}
		})
		arg_10_0:OutOfLazy(arg_10_0.apartment:GetConfigID(), function()
			arg_10_0:emit(Dorm3dRoomMediator.OPEN_CAMERA_LAYER, arg_10_0, arg_10_0.apartment:GetConfigID())
		end)
	end, SFX_PANEL)
	onButton(arg_10_0, var_10_0:Find("left/btn_collection"), function()
		local var_17_0, var_17_1 = arg_10_0:CheckSystemOpen("Collection")

		if not var_17_0 then
			pg.TipsMgr.GetInstance():ShowTips(var_17_1)

			return
		end

		setActive(var_10_0:Find("left/btn_collection/tip"), false)
		PlayerPrefs.SetInt("apartment_collection_item", 0)
		PlayerPrefs.SetInt("apartment_collection_recall", 0)
		arg_10_0:emit(Dorm3dRoomMediator.OPEN_COLLECTION_LAYER, arg_10_0.room:GetConfigID())
	end, SFX_PANEL)
	onButton(arg_10_0, var_10_0:Find("left/btn_furniture"), function()
		local var_18_0, var_18_1 = arg_10_0:CheckSystemOpen("Furniture")

		if not var_18_0 then
			pg.TipsMgr.GetInstance():ShowTips(var_18_1)

			return
		end

		arg_10_0:RemoveExtraSystem({
			SlideExtraSystem
		})
		arg_10_0:emit(Dorm3dRoomMediator.OPEN_FURNITURE_SELECT, {
			apartment = arg_10_0.apartment
		})

		arg_10_0.isInFurnitureSelect = true
	end, SFX_PANEL)

	if not arg_10_0.room:isPersonalRoom() then
		local var_10_1 = arg_10_0:CheckSystemOpen("Furniture")

		setActive(var_10_0:Find("left/line_furniture"), var_10_1)
		setActive(var_10_0:Find("left/btn_furniture"), var_10_1)
	end

	onButton(arg_10_0, var_10_0:Find("left/btn_accompany"), function()
		local var_19_0, var_19_1 = arg_10_0:CheckSystemOpen("Accompany")

		if not var_19_0 then
			pg.TipsMgr.GetInstance():ShowTips(var_19_1)

			return
		end

		local var_19_2 = arg_10_0.apartment:GetConfigID()
		local var_19_3

		arg_10_0:emit(Dorm3dRoomMediator.OPEN_ACCOMPANY_WINDOW, {
			groupId = var_19_2,
			confirmFunc = function(arg_20_0)
				var_19_3 = arg_20_0
			end
		}, function()
			if var_19_3 then
				arg_10_0:OutOfLazy(var_19_2, function()
					arg_10_0:EnterAccompanyMode(var_19_3)
				end)
			else
				arg_10_0:CheckQueue()
			end
		end)
	end, SFX_PANEL)

	if not arg_10_0.room:isPersonalRoom() then
		setActive(var_10_0:Find("left/line_accompany"), false)
		setActive(var_10_0:Find("left/btn_accompany"), false)
	end

	onButton(arg_10_0, var_10_0:Find("left/btn_skin"), function()
		arg_10_0:ActiveCamera(arg_10_0.cameras[var_0_0.CAMERA.SKIN])
		arg_10_0:emit(Dorm3dRoomMediator.OPEN_SKIN_SELECT_LAYER, arg_10_0.apartment:GetConfigID(), arg_10_0:GetCurrentLadyEnv(), nil, function()
			arg_10_0:ChangePlayerPosition()
			arg_10_0:ActiveCamera(arg_10_0.cameras[var_0_0.CAMERA.POV])
		end, false)
	end)

	if not arg_10_0.room:isPersonalRoom() then
		setActive(var_10_0:Find("left/line_skin"), false)
		setActive(var_10_0:Find("left/btn_skin"), false)
	end

	onButton(arg_10_0, var_10_0:Find("left/btn_invite"), function()
		arg_10_0:emit(Dorm3dRoomMediator.OPEN_INVITE_WINDOW, arg_10_0.room:GetConfigID(), underscore.to_array(arg_10_0.contextData.groupIds))
	end, SFX_PANEL)

	if arg_10_0.room:isPersonalRoom() then
		setActive(var_10_0:Find("left/line_invite"), false)
		setActive(var_10_0:Find("left/btn_invite"), false)
	end

	arg_10_0.btnZone = var_10_0:Find("right/Zone")
	arg_10_0.rtZoneList = var_10_0:Find("right/Zone/List")

	setActive(arg_10_0.rtZoneList, false)
	onButton(arg_10_0, arg_10_0.btnZone, function()
		setActive(arg_10_0.rtZoneList, not isActive(arg_10_0.rtZoneList))
	end, SFX_PANEL)
	UIItemList.StaticAlign(arg_10_0.rtZoneList, arg_10_0.rtZoneList:GetChild(0), #arg_10_0.zoneDatas, function(arg_27_0, arg_27_1, arg_27_2)
		if arg_27_0 ~= UIItemList.EventUpdate then
			return
		end

		arg_27_1 = arg_27_1 + 1

		local var_27_0 = arg_10_0.zoneDatas[arg_27_1]
		local var_27_1 = var_27_0:GetWatchCameraName()

		arg_27_2.name = var_27_1

		setText(arg_27_2:Find("Name"), var_27_0:GetName())
		setActive(arg_27_2:Find("Line"), arg_27_1 < #arg_10_0.zoneDatas)
		onButton(arg_10_0, arg_27_2, function()
			if arg_10_0.uiState ~= "base" then
				return
			end

			setActive(arg_10_0.rtZoneList, false)
			arg_10_0:ShiftZoneSafe(var_27_1)
		end, SFX_PANEL)
	end)

	local var_10_2 = arg_10_0.uiContainer:Find("accompany")

	onButton(arg_10_0, var_10_2:Find("btn_back"), function()
		arg_10_0:ExitAccompanyMode()
	end, SFX_DORM_BACK)

	arg_10_0.unlockList = {}
	arg_10_0.rtFavorUp = arg_10_0._tf:Find("Toast/favor_up")

	arg_10_0.rtFavorUp:GetComponent("DftAniEvent"):SetEndEvent(function(arg_30_0)
		setActive(arg_10_0.rtFavorUp, false)

		if #arg_10_0.unlockList > 0 then
			setText(arg_10_0.rtFavorUp:Find("Text"), table.remove(arg_10_0.unlockList, 1))
			setActive(arg_10_0.rtFavorUp, true)
		end
	end)
	setActive(arg_10_0.rtFavorUp, false)

	arg_10_0.rtFavorUpDaily = arg_10_0._tf:Find("Toast/favor_up_daily")

	setActive(arg_10_0.rtFavorUpDaily, false)

	arg_10_0.rtStaminaPop = arg_10_0._tf:Find("Toast/stamina")

	local var_10_3 = arg_10_0.rtStaminaPop:GetComponent("DftAniEvent")

	var_10_3:SetTriggerEvent(function(arg_31_0)
		local var_31_0, var_31_1 = getProxy(ApartmentProxy):getStamina()

		setText(arg_10_0.rtStaminaPop:Find("Text"), string.format("%d/%d", var_31_0, var_31_1))
	end)
	var_10_3:SetEndEvent(function(arg_32_0)
		setActive(arg_10_0.rtStaminaPop, false)
	end)
	setActive(arg_10_0.rtStaminaPop, false)

	arg_10_0.rtLevelUpWindow = arg_10_0._tf:Find("LevelUpWindow")

	setActive(arg_10_0.rtLevelUpWindow, false)
	onButton(arg_10_0, arg_10_0.rtLevelUpWindow:Find("bg"), function()
		if arg_10_0.isLock then
			return
		end

		arg_10_0.isLock = true

		quickPlayAnimation(arg_10_0.rtLevelUpWindow, "anim_dorm3d_levelup_out")
		LeanTween.delayedCall(0.2, System.Action(function()
			arg_10_0.isLock = false

			setActive(arg_10_0.rtLevelUpWindow, false)
			arg_10_0:UnOverlayPanel(arg_10_0.rtLevelUpWindow, arg_10_0._tf)
			existCall(arg_10_0.levelUpCallback)
		end))
	end, SFX_PANEL)

	local var_10_4 = arg_10_0.uiContainer:Find("watch")

	onButton(arg_10_0, var_10_4:Find("btn_back"), function()
		arg_10_0:ExitWatchMode()
	end, SFX_DORM_BACK)
	onButton(arg_10_0, var_10_4:Find("btn_back/help"), function()
		pg.MsgboxMgr.GetInstance():ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("roll_gametip")
		})
	end, SFX_PANEL)

	arg_10_0.rtStaminaDisplay = var_10_4:Find("stamina")
	arg_10_0.rtRole = arg_10_0.uiContainer:Find("watch/Role")

	onButton(arg_10_0, arg_10_0.rtRole:Find("Talk"), function()
		local var_37_0 = arg_10_0:GetLadyBaseZone(arg_10_0.apartment:GetConfigID())
		local var_37_1 = arg_10_0.apartment:getFurnitureTalking(arg_10_0.room:GetConfigID(), var_37_0)

		if #var_37_1 == 0 then
			pg.TipsMgr.GetInstance():ShowTips("without topic")

			return
		end

		arg_10_0:DoTalk(var_37_1[math.random(#var_37_1)], function()
			local var_38_0 = getDorm3dGameset("drom3d_favir_trigger_talk")[1]

			arg_10_0:emit(Dorm3dRoomMediator.TRIGGER_FAVOR, arg_10_0.apartment.configId, var_38_0)
		end)
	end, SFX_DORM_CLICK)
	setText(arg_10_0.rtRole:Find("Talk/bg/Text"), i18n("dorm3d_talk"))
	onButton(arg_10_0, arg_10_0.rtRole:Find("Gift"), function()
		arg_10_0:emit(arg_10_0.SHOW_BLOCK)
		arg_10_0:ActiveStateCamera("gift", function()
			arg_10_0:emit(arg_10_0.HIDE_BLOCK)
		end)
		arg_10_0:emit(Dorm3dRoomMediator.OPEN_GIFT_LAYER, {
			groupId = arg_10_0.apartment:GetConfigID(),
			baseCamera = arg_10_0.mainCameraTF
		})
	end, SFX_DORM_CLICK)
	setText(arg_10_0.rtRole:Find("Gift/bg/Text"), i18n("dorm3d_gift"))
	onButton(arg_10_0, arg_10_0.rtRole:Find("MiniGame"), function()
		assert(not arg_10_0.nowMiniGameId)

		arg_10_0.nowMiniGameId = arg_10_0.room:getMiniGames()[1]

		local var_41_0 = pg.dorm3d_minigame[arg_10_0.nowMiniGameId]
		local var_41_1 = arg_10_0:GetCurrentLadyEnv()

		getProxy(Dorm3dChatProxy):TriggerEvent({
			{
				value = 1,
				event_type = arg_10_0.contextData.timeIndex == 1 and 112 or 117,
				ship_id = arg_10_0.apartment:GetConfigID()
			},
			{
				value = 1,
				event_type = 158,
				ship_id = arg_10_0.apartment:GetConfigID()
			}
		})

		local var_41_2 = {}

		table.insert(var_41_2, function(arg_42_0)
			arg_10_0:SetAllBlackbloardValue("inLockLayer", true)
			arg_10_0:TempHideUI(true, arg_42_0)
		end)

		if var_41_0.area ~= "" and arg_10_0:GetLadyBaseZone(arg_10_0.apartment:GetConfigID()) ~= var_41_0.area then
			table.insert(var_41_2, function(arg_43_0)
				arg_10_0:ShiftZone(var_41_0.area, arg_43_0)
			end)
		end

		local var_41_3
		local var_41_4

		if var_41_0.action ~= "" then
			var_41_3, var_41_4 = unpack(var_41_0.action)
		end

		table.insert(var_41_2, function(arg_44_0)
			parallelAsync({
				function(arg_45_0)
					if var_41_3 then
						arg_10_0:PlaySingleAction(var_41_1, var_41_3, arg_45_0)
					else
						arg_45_0()
					end
				end,
				function(arg_46_0)
					arg_10_0:ActiveStateCamera("talk", arg_46_0)
				end
			}, arg_44_0)
		end)
		table.insert(var_41_2, function(arg_47_0)
			pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataMiniGame(1))
			arg_10_0:HandleGameNotification(Dorm3dMiniGameMediator.OPERATION, {
				operationCode = "BEFORE_OPEN_GAME",
				miniGameId = arg_10_0.nowMiniGameId
			})
			arg_10_0:EnableMiniGameCutIn()
			arg_10_0:emit(Dorm3dRoomMediator.OPEN_MINIGAME_WINDOW, {
				isDorm3d = true,
				minigameId = arg_10_0.nowMiniGameId
			}, arg_47_0)
		end)
		table.insert(var_41_2, function(arg_48_0)
			arg_10_0:DisableMiniGameCutIn()

			if var_41_4 then
				arg_10_0:PlaySingleAction(var_41_1, var_41_4, arg_48_0)
			else
				arg_48_0()
			end
		end)
		seriesAsync(var_41_2, function()
			arg_10_0:SetAllBlackbloardValue("inLockLayer", false)
			arg_10_0:TempHideUI(false)

			arg_10_0.nowMiniGameId = nil
		end)
	end, SFX_DORM_CLICK)
	setText(arg_10_0.rtRole:Find("MiniGame/bg/Text"), i18n("dorm3d_minigame_button1"))

	if not arg_10_0.room:isPersonalRoom() then
		onButton(arg_10_0, arg_10_0.rtRole:Find("PublicGame"), switch(arg_10_0.room.id, {
			[4] = function()
				return function()
					arg_10_0:emit(Dorm3dRoomMediator.ENTER_VOLLEYBALL, arg_10_0.apartment:GetConfigID())
				end
			end,
			[16] = function()
				return function()
					arg_10_0:emit(Dorm3dRoomMediator.ENTER_DANCE, arg_10_0.apartment:GetConfigID())
				end
			end,
			[26] = function()
				return function()
					arg_10_0:emit(Dorm3dRoomMediator.ENTER_CARWASH, arg_10_0.apartment:GetConfigID())
				end
			end
		}), SFX_DORM_CLICK)
		setText(arg_10_0.rtRole:Find("PublicGame/bg/Text"), switch(arg_10_0.room.id, {
			[4] = function()
				return i18n("dorm3d_volleyball_button")
			end,
			[16] = function()
				return i18n("dorm3d_dance_button")
			end,
			[26] = function()
				return i18n("dorm3d_carwash_button")
			end
		}))
	end

	onButton(arg_10_0, arg_10_0.rtRole:Find("Performance"), function()
		arg_10_0:DoTalk(20500, function()
			pg.TipsMgr.GetInstance():ShowTips("Success!")
		end)
	end, SFX_DORM_CLICK)

	arg_10_0.rtFloatPage = arg_10_0._tf:Find("FloatPage")
	arg_10_0.tplFloat = arg_10_0.rtFloatPage:Find("tpl")

	setActive(arg_10_0.tplFloat, false)

	local var_10_5 = cloneTplTo(arg_10_0.tplFloat, arg_10_0.rtFloatPage, "lady")

	eachChild(var_10_5, function(arg_61_0)
		setActive(arg_61_0, arg_61_0.name == "walk")
	end)

	arg_10_0._joystick = arg_10_0._tf:Find("Stick")

	setActive(arg_10_0._joystick, false)
	arg_10_0._joystick:GetComponent(typeof(SlideController)):SetStickFunc(function(arg_62_0)
		arg_10_0:emit(arg_10_0.ON_STICK_MOVE, arg_62_0)
	end)

	arg_10_0.povLayer = arg_10_0._tf:Find("POVControl")

	setActive(arg_10_0.povLayer, false)
	;(function()
		local var_63_0 = arg_10_0.povLayer:Find("Move"):GetComponent(typeof(SlideController))

		var_63_0:AddBeginDragFunc(function(arg_64_0, arg_64_1)
			arg_10_0:emit(arg_10_0.ON_POV_STICK_MOVE_BEGIN, arg_64_1)
		end)
		var_63_0:SetStickFunc(function(arg_65_0)
			arg_10_0:emit(arg_10_0.ON_POV_STICK_MOVE, arg_65_0)
		end)
		var_63_0:AddDragEndFunc(function(arg_66_0, arg_66_1)
			arg_10_0:emit(arg_10_0.ON_POV_STICK_MOVE_END, arg_66_1)
		end)
		arg_10_0.povLayer:Find("View"):GetComponent(typeof(SlideController)):SetStickFunc(function(arg_67_0)
			arg_10_0:emit(arg_10_0.ON_POV_STICK_VIEW, arg_67_0)
		end)
	end)()

	arg_10_0.rtExtraScreen = arg_10_0._tf:Find("ExtraScreen")
	arg_10_0.rtTimelineScreen = arg_10_0.rtExtraScreen:Find("TimelineScreen")

	onButton(arg_10_0, arg_10_0.rtTimelineScreen:Find("btn_skip"), function()
		existCall(arg_10_0.timelineFinishCall)
	end, SFX_CANCEL)
	arg_10_0:InitSubViews()

	arg_10_0.uiStack = {}
	arg_10_0.uiStore = {}
end

function var_0_0.BindEvent(arg_69_0)
	var_0_0.super.BindEvent(arg_69_0)
	arg_69_0:bind(var_0_0.EXTRA_SET_UI, function(arg_70_0, arg_70_1, ...)
		arg_69_0:SetUI(arg_70_1, ...)
	end)
	arg_69_0:bind(var_0_0.EXTRA_DO_TALK, function(arg_71_0, arg_71_1, arg_71_2)
		arg_69_0:DoTalk(arg_71_1, arg_71_2)
	end)
	arg_69_0:bind(arg_69_0.CLICK_CHARACTER, function(arg_72_0, arg_72_1)
		if arg_69_0.uiState ~= "base" or not arg_69_0.ladyDict[arg_72_1].nowCanWatchState then
			return
		end

		local var_72_0 = {}
		local var_72_1 = arg_69_0.ladyDict[arg_72_1]

		if arg_69_0:GetBlackboardValue(var_72_1, "inPending") then
			table.insert(var_72_0, function(arg_73_0)
				arg_69_0:OutOfPending(arg_72_1, arg_73_0)
			end)
		else
			table.insert(var_72_0, function(arg_74_0)
				arg_69_0:OutOfLazy(arg_72_1, arg_74_0)
			end)
		end

		seriesAsync(var_72_0, function()
			if not arg_69_0.room:isPersonalRoom() then
				arg_69_0:SetApartment(getProxy(ApartmentProxy):getApartment(arg_72_1))
			end

			arg_69_0:EnterWatchMode()
		end)
		pg.CriMgr.GetInstance():PlaySE_V3("ui-dorm_touch_v1")
	end)
	arg_69_0:bind(arg_69_0.DISTANCE_TRIGGER, function(arg_76_0, arg_76_1, arg_76_2)
		if arg_69_0.uiState == "base" then
			arg_69_0:CheckDistanceTalk(arg_76_1, arg_76_2)
		end
	end)
	arg_69_0:bind(arg_69_0.WALK_DISTANCE_TRIGGER, function(arg_77_0, arg_77_1, arg_77_2)
		if arg_69_0.apartment and arg_69_0.apartment:GetConfigID() == arg_77_1 then
			existCall(arg_69_0.walkNearCallback, arg_77_2)
		end
	end)
	arg_69_0:bind(arg_69_0.CHANGE_WATCH, function(arg_78_0, arg_78_1)
		arg_69_0:ChangeCanWatchState(arg_69_0.ladyDict[arg_78_1])
	end)
	arg_69_0:bind(arg_69_0.ON_ENTER_SECTOR, function(arg_79_0, arg_79_1)
		arg_69_0:ChangeCanWatchState(arg_69_0.ladyDict[arg_79_1])
	end)
	arg_69_0:bind(arg_69_0.ON_CHANGE_DISTANCE, function(arg_80_0, arg_80_1, arg_80_2)
		arg_69_0:ChangeCanWatchState(arg_69_0.ladyDict[arg_80_1])
	end)
end

function var_0_0.didEnter(arg_81_0)
	arg_81_0.resumeCallback = arg_81_0.contextData.resumeCallback
	arg_81_0.contextData.resumeCallback = nil

	var_0_0.super.didEnter(arg_81_0)
	arg_81_0:UpdateZoneList()
	arg_81_0:SetUI(function()
		arg_81_0:didEnterCheck()
	end, "base")
end

function var_0_0.FinishEnterResume(arg_83_0)
	if not arg_83_0.resumeCallback then
		return
	end

	local var_83_0 = arg_83_0.resumeCallback

	arg_83_0.resumeCallback = nil

	return var_83_0()
end

function var_0_0.EnableJoystick(arg_84_0, arg_84_1)
	setActive(arg_84_0._joystick, arg_84_1)
end

function var_0_0.EnablePOVLayer(arg_85_0, arg_85_1)
	setActive(arg_85_0.povLayer, arg_85_1)

	if not arg_85_1 then
		arg_85_0:emit(arg_85_0.ON_POV_STICK_MOVE_END)
	end
end

function var_0_0.SetUIStore(arg_86_0, arg_86_1, ...)
	table.insertto(arg_86_0.uiStore, {
		...
	})
	existCall(arg_86_1)
end

function var_0_0.SetUI(arg_87_0, arg_87_1, ...)
	warning("SetUI", ...)

	while rawget(arg_87_0, "class") ~= var_0_0 do
		arg_87_0 = getmetatable(arg_87_0).__index
	end

	table.insertto(arg_87_0.uiStore, {
		...
	})

	for iter_87_0, iter_87_1 in ipairs(arg_87_0.uiStore) do
		if iter_87_1 == "back" then
			assert(#arg_87_0.uiStack > 0)

			arg_87_0.uiState = table.remove(arg_87_0.uiStack)
		elseif iter_87_1 == arg_87_0.uiState and iter_87_1 == "ik" then
			-- block empty
		else
			table.insert(arg_87_0.uiStack, arg_87_0.uiState)

			arg_87_0.uiState = iter_87_1
		end
	end

	pg.m02:sendNotification(var_0_0.NOTIFY_UI_STATE, arg_87_0.uiState)

	arg_87_0.uiStore = {}

	eachChild(arg_87_0.uiContainer, function(arg_88_0)
		setActive(arg_88_0, arg_88_0.name == arg_87_0.uiState)
	end)
	arg_87_0:EnablePOVLayer(arg_87_0.uiState == "base" or arg_87_0.uiState == "walk")
	arg_87_0:SetFloatEnable(arg_87_0.uiState == "walk")
	setActive(arg_87_0.rtFloatPage, arg_87_0.uiState == "walk")

	if arg_87_0.uiState ~= "stocking" then
		arg_87_0.stockingView:Hide()
	end

	warning("SetUI to ", arg_87_0.uiState)
	switch(arg_87_0.uiState, {
		base = function()
			if not arg_87_0.room:isPersonalRoom() then
				arg_87_0:SetApartment(nil)
			end

			arg_87_0:UpdateBtnState()
		end,
		watch = function()
			eachChild(arg_87_0.rtRole, function(arg_91_0)
				setActive(arg_91_0, false)
			end)

			local var_90_0 = underscore.filter({
				"Talk",
				"Touch",
				"Gift",
				"MiniGame",
				"PublicGame",
				"Performance"
			}, function(arg_92_0)
				return arg_87_0:CheckSystemOpen(arg_92_0)
			end)
			local var_90_1 = 0.05

			for iter_90_0, iter_90_1 in ipairs(var_90_0) do
				LeanTween.delayedCall(var_90_1, System.Action(function()
					setActive(arg_87_0.rtRole:Find(iter_90_1), true)

					if iter_90_1 == "Touch" then
						local var_93_0 = arg_87_0.apartment:GetConfigID()

						arg_87_0.rtRoleTouchSubView:Flush(arg_87_0.room, var_93_0, arg_87_0:GetLadyBaseZone(var_93_0))
					end
				end))

				var_90_1 = var_90_1 + 0.066
			end

			local var_90_2 = arg_87_0.apartment:GetConfigID()

			setActive(arg_87_0.rtRole:Find("Gift/bg/Tip"), Dorm3dGift.NeedViewTip(var_90_2) or getProxy(ApartmentProxy):HasShipGroupGiftExpireSoon(var_90_2))
		end,
		ik = function()
			arg_87_0:emit(Dorm3dIKView.RESET_ENTRY_MENU, arg_87_0.room:isPersonalRoom() and not arg_87_0.performanceInfo)
		end,
		walk = function()
			setText(arg_87_0.uiContainer:Find("walk/dialogue/content"), i18n("dorm3d_removable", arg_87_0.apartment:getConfig("name")))
		end,
		stocking = function()
			arg_87_0.stockingView:Show()
		end
	})
	arg_87_0:ActiveStateCamera(arg_87_0.uiState, function()
		if arg_87_1 then
			arg_87_1()
		elseif arg_87_0.uiState == "base" then
			arg_87_0:CheckQueue()
		end
	end)
end

function var_0_0.EnterWatchMode(arg_98_0)
	local var_98_0 = arg_98_0.apartment:GetConfigID()

	seriesAsync({
		function(arg_99_0)
			arg_98_0:emit(arg_98_0.SHOW_BLOCK)
			arg_98_0:SetBlackboardValue(arg_98_0.ladyDict[var_98_0], "inWatchMode", true)
			arg_98_0:SetUI(arg_99_0, "watch")
		end,
		function(arg_100_0)
			arg_98_0:emit(arg_98_0.HIDE_BLOCK)
		end
	})
end

function var_0_0.ExitWatchMode(arg_101_0)
	local var_101_0 = arg_101_0.apartment:GetConfigID()

	seriesAsync({
		function(arg_102_0)
			arg_101_0:emit(arg_101_0.SHOW_BLOCK)
			arg_101_0:SetUI(arg_102_0, "back")
		end,
		function(arg_103_0)
			arg_101_0:SetBlackboardValue(arg_101_0.ladyDict[var_101_0], "inWatchMode", false)
			arg_101_0:emit(arg_101_0.HIDE_BLOCK)
			arg_101_0:CheckQueue()
		end
	})
end

function var_0_0.SetInPending(arg_104_0, arg_104_1, arg_104_2)
	local var_104_0 = arg_104_0:GetBlackboardValue(arg_104_1, "groupId")
	local var_104_1 = pg.dorm3d_welcome[arg_104_2]

	arg_104_0:SetBlackboardValue(arg_104_1, "inPending", true)
	arg_104_0:ChangeCanWatchState(arg_104_1)
	arg_104_0:EnableHeadIK(arg_104_1, false)

	arg_104_0.contextData.ladyZone[var_104_0] = var_104_1.area

	arg_104_0:SetLadyActiveZone(var_104_0, var_104_1.welcome_staypoint)
	arg_104_0:ChangeCharacterPosition(arg_104_1)

	local var_104_2 = arg_104_0.pendingStateDic[var_104_0]

	if not var_104_2 then
		var_104_2 = {
			hideItems = {}
		}
		arg_104_0.pendingStateDic[var_104_0] = var_104_2
	end

	local var_104_3 = var_104_2.hideItems

	if var_104_1.item_shield ~= "" then
		for iter_104_0, iter_104_1 in ipairs(var_104_1.item_shield) do
			local var_104_4 = arg_104_0.modelRoot:Find(iter_104_1)

			if not var_104_4 then
				warning(string.format("welcome:%d without hide item:%s", arg_104_2, iter_104_1))
			else
				if var_104_3[iter_104_1] == nil then
					local var_104_5 = isActive(var_104_4)

					for iter_104_2, iter_104_3 in pairs(arg_104_0.pendingStateDic) do
						if iter_104_2 ~= var_104_0 and iter_104_3.hideItems[iter_104_1] ~= nil then
							var_104_5 = iter_104_3.hideItems[iter_104_1]

							break
						end
					end

					var_104_3[iter_104_1] = var_104_5
				end

				setActive(var_104_4, false)
			end
		end
	end

	onNextTick(function()
		if arg_104_1.tfPendintItem then
			setActive(arg_104_1.tfPendintItem, true)
		end

		arg_104_0:SwitchAnim(arg_104_1, var_104_1.welcome_idle)
	end)

	var_104_2.talkId = var_104_1.welcome_talk
end

function var_0_0.SetOutPending(arg_106_0, arg_106_1)
	local var_106_0 = arg_106_0:GetBlackboardValue(arg_106_1, "groupId")

	arg_106_0:SetBlackboardValue(arg_106_1, "inPending", false)
	arg_106_0:ChangeCanWatchState(arg_106_1)
	arg_106_0:EnableHeadIK(arg_106_1, true)

	if arg_106_1.tfPendintItem then
		setActive(arg_106_1.tfPendintItem, false)
	end

	local var_106_1 = arg_106_0.pendingStateDic[var_106_0]
	local var_106_2 = var_106_1 and var_106_1.hideItems

	if var_106_2 then
		for iter_106_0, iter_106_1 in pairs(var_106_2) do
			local var_106_3 = false

			for iter_106_2, iter_106_3 in pairs(arg_106_0.pendingStateDic) do
				if iter_106_2 ~= var_106_0 and iter_106_3.hideItems[iter_106_0] ~= nil then
					var_106_3 = true

					break
				end
			end

			if not var_106_3 then
				setActive(arg_106_0.modelRoot:Find(iter_106_0), iter_106_1)
			end
		end
	end

	arg_106_0.pendingStateDic[var_106_0] = nil
end

function var_0_0.IsModeInHidePending(arg_107_0, arg_107_1)
	for iter_107_0, iter_107_1 in pairs(arg_107_0.pendingStateDic) do
		if iter_107_1.hideItems[arg_107_1] ~= nil then
			return true
		end
	end

	return false
end

function var_0_0.EnterAccompanyMode(arg_108_0, arg_108_1)
	local var_108_0 = pg.dorm3d_accompany[arg_108_1]
	local var_108_1
	local var_108_2

	if var_108_0.sceneInfo ~= "" then
		var_108_1, var_108_2 = unpack(string.split(var_108_0.sceneInfo, "|"))
	end

	local var_108_3 = {
		type = "timeline",
		name = var_108_0.timeline,
		scene = var_108_1,
		sceneRoot = var_108_2,
		accompanys = {}
	}

	for iter_108_0, iter_108_1 in ipairs(var_108_0.jump_trigger) do
		local var_108_4, var_108_5 = unpack(iter_108_1)

		var_108_3.accompanys[var_108_4] = var_108_5
	end

	local var_108_6, var_108_7 = unpack(var_108_0.favor)

	getProxy(Dorm3dChatProxy):TriggerEvent({
		{
			value = 1,
			event_type = 161,
			ship_id = arg_108_0.apartment:GetConfigID()
		}
	})
	getProxy(ApartmentProxy):RecordAccompanyTime()
	pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataAccompany(1, var_108_0.ship_id, var_108_0.performance_time, 0, var_108_1 or arg_108_0.dormSceneMgr.artSceneInfo))

	local var_108_8 = {}

	table.insert(var_108_8, function(arg_109_0)
		arg_108_0:SetUI(arg_109_0, "blank", "accompany")
	end)
	table.insert(var_108_8, function(arg_110_0)
		arg_108_0.accompanyFavorCount = 0
		arg_108_0.accompanyFavorTimer = Timer.New(function()
			arg_108_0.accompanyFavorCount = arg_108_0.accompanyFavorCount + 1
		end, var_108_6, -1)

		arg_108_0.accompanyFavorTimer:Start()

		arg_108_0.accompanyPerformanceTimer = Timer.New(function()
			arg_108_0.canTriggerAccompanyPerformance = true
		end, var_108_0.performance_time, -1)

		arg_108_0.accompanyPerformanceTimer:Start()
		arg_108_0:PlayTimeline(var_108_3, function(arg_113_0, arg_113_1)
			arg_113_1()
			arg_110_0()
		end)
	end)
	seriesAsync(var_108_8, function()
		assert(arg_108_0.accompanyFavorTimer)
		arg_108_0.accompanyFavorTimer:Stop()

		arg_108_0.accompanyFavorTimer = nil

		assert(arg_108_0.accompanyPerformanceTimer)
		arg_108_0.accompanyPerformanceTimer:Stop()

		arg_108_0.accompanyPerformanceTimer = nil
		arg_108_0.canTriggerAccompanyPerformance = nil

		local var_114_0 = math.min(arg_108_0.accompanyFavorCount, getProxy(ApartmentProxy):getStamina())

		if var_114_0 > 0 then
			local var_114_1 = var_108_7[var_114_0]

			warning(var_114_1)
			arg_108_0:emit(Dorm3dRoomMediator.TRIGGER_FAVOR, arg_108_0.apartment.configId, var_114_1)
		end

		local var_114_2 = 0
		local var_114_3 = getProxy(ApartmentProxy):GetAccompanyTime()

		if var_114_3 then
			var_114_2 = pg.TimeMgr.GetInstance():GetServerTime() - var_114_3
		end

		pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataAccompany(2, var_108_0.ship_id, var_108_0.performance_time, var_114_2, var_108_1 or arg_108_0.dormSceneMgr.artSceneInfo))
		arg_108_0:SetUI(nil, "back", "back")
	end)
end

function var_0_0.ExitAccompanyMode(arg_115_0)
	existCall(arg_115_0.timelineFinishCall)
end

function var_0_0.EnterTouchPerformance(arg_116_0)
	local var_116_0 = arg_116_0.room:getApartmentZoneConfig(arg_116_0:GetLadyBaseZone(arg_116_0.apartment:GetConfigID()), "touch_performance", arg_116_0.apartment:GetConfigID())

	if not var_116_0 or var_116_0 == 0 then
		arg_116_0:emit(RoomTouchSystem.ENTER_TOUCH_MODE)
	else
		arg_116_0:DoTalk(var_116_0)
	end
end

function var_0_0.ChangeWalkScene(arg_117_0, arg_117_1, arg_117_2, arg_117_3)
	local var_117_0 = arg_117_0:GetCurrentLadyEnv()

	seriesAsync({
		function(arg_118_0)
			arg_117_0:ChangeArtScene(arg_117_2, arg_118_0)
		end,
		function(arg_119_0)
			arg_117_0:ChangeSubScene(arg_117_2, arg_119_0)
		end,
		function(arg_120_0)
			arg_117_0:emit(arg_117_0.SHOW_BLOCK)

			if arg_117_1 == "back" then
				arg_117_0:SetUI(arg_120_0, "back")
			elseif arg_117_1 == "change" and arg_117_0.uiState ~= "walk" then
				arg_117_0:SetUI(arg_120_0, "walk")
			else
				arg_120_0()
			end
		end
	}, function()
		arg_117_0:emit(arg_117_0.HIDE_BLOCK)
		arg_117_0:SetBlackboardValue(var_117_0, "inWalk", arg_117_1 == "change")
		existCall(arg_117_3)
	end)
end

function var_0_0.EnterWalkMode(arg_122_0)
	local var_122_0 = arg_122_0.apartment:GetConfigID()
	local var_122_1 = arg_122_0.ladyDict[var_122_0]

	seriesAsync({
		function(arg_123_0)
			arg_122_0:emit(arg_122_0.SHOW_BLOCK)
			arg_122_0:HideCharacter(var_122_0)
			arg_122_0:SetBlackboardValue(var_122_1, "inWalk", true)
			arg_122_0:SetUI(arg_123_0, "walk")
		end,
		function(arg_124_0)
			arg_122_0:emit(arg_122_0.HIDE_BLOCK)
			arg_122_0:ChangeArtScene(arg_122_0.walkInfo.scene .. "|" .. arg_122_0.walkInfo.sceneRoot, arg_124_0)
		end,
		function(arg_125_0)
			arg_122_0:LoadSubScene(arg_122_0.walkInfo, arg_125_0)
		end
	}, function()
		return
	end)
end

function var_0_0.ExitWalkMode(arg_127_0)
	local var_127_0 = arg_127_0.apartment:GetConfigID()
	local var_127_1 = arg_127_0.ladyDict[var_127_0]

	seriesAsync({
		function(arg_128_0)
			arg_127_0:RevertArtScene(arg_127_0.walkLastSceneInfo, arg_128_0)
		end,
		function(arg_129_0)
			arg_127_0:UnloadSubScene(arg_127_0.walkInfo, arg_129_0)
		end,
		function(arg_130_0)
			arg_127_0:emit(arg_127_0.SHOW_BLOCK)
			arg_127_0:SetUI(arg_130_0, "back")
		end
	}, function()
		arg_127_0:emit(arg_127_0.HIDE_BLOCK)
		arg_127_0:RevertCharacter(var_127_0)
		arg_127_0:SetBlackboardValue(var_127_1, "inWalk", false)

		local var_131_0 = arg_127_0.walkExitCall

		arg_127_0.walkExitCall = nil
		arg_127_0.walkLastSceneInfo = nil
		arg_127_0.walkInfo = nil

		existCall(var_131_0)
	end)
end

function var_0_0.EnableMiniGameCutIn(arg_132_0)
	if not arg_132_0.tfCutIn then
		return
	end

	local var_132_0 = arg_132_0.rtExtraScreen:Find("MiniGameCutIn")

	setActive(var_132_0, true)

	local var_132_1 = GetOrAddComponent(var_132_0:Find("bg/mask/cut_in"), "CameraRTUI")

	setActive(var_132_1, true)
	pg.CameraRTMgr.GetInstance():Bind(var_132_1, arg_132_0.tfCutIn:Find("TestCamera"):GetComponent(typeof(Camera)))
	quickPlayAnimator(arg_132_0.modelCutIn.lady, "Idle")
	quickPlayAnimator(arg_132_0.modelCutIn.player, "Idle")
	setActive(arg_132_0.tfCutIn, true)
end

function var_0_0.DisableMiniGameCutIn(arg_133_0)
	if not arg_133_0.tfCutIn then
		return
	end

	local var_133_0 = arg_133_0.rtExtraScreen:Find("MiniGameCutIn")
	local var_133_1 = GetOrAddComponent(var_133_0:Find("bg/mask/cut_in"), "CameraRTUI")

	pg.CameraRTMgr.GetInstance():Clean(var_133_1)
	setActive(var_133_0, false)
	setActive(arg_133_0.tfCutIn, false)
end

function var_0_0.DoTalk(arg_134_0, arg_134_1, arg_134_2)
	while rawget(arg_134_0, "class") ~= var_0_0 do
		arg_134_0 = getmetatable(arg_134_0).__index
	end

	if arg_134_0.apartment and arg_134_0:GetBlackboardValue(arg_134_0:GetCurrentLadyEnv(), "inTalking") then
		errorMsg("Talking block:" .. arg_134_1)

		return
	end

	if not arg_134_0.room:isPersonalRoom() then
		local var_134_0 = pg.dorm3d_dialogue_group[arg_134_1].char_id

		if arg_134_0.apartment then
			assert(arg_134_0.apartment:GetConfigID() == var_134_0)
		else
			arg_134_0:SetApartment(getProxy(ApartmentProxy):getApartment(var_134_0))
		end
	end

	local var_134_1 = arg_134_0:GetCurrentLadyEnv()

	if arg_134_1 == 10010 and not arg_134_0.apartment.talkDic[arg_134_1] then
		arg_134_0.firstTimelineTouch = true
		arg_134_0.firstMoveGuide = true
	end

	getProxy(Dorm3dChatProxy):TriggerEvent({
		{
			value = 1,
			event_type = arg_134_0.contextData.timeIndex == 1 and 110 or 115,
			ship_id = arg_134_0.apartment:GetConfigID()
		},
		{
			value = 1,
			event_type = 155,
			ship_id = arg_134_0.apartment:GetConfigID()
		}
	})

	local var_134_2 = {}

	if arg_134_0:GetBlackboardValue(var_134_1, "inPending") then
		table.insert(var_134_2, function(arg_135_0)
			arg_134_0:OutOfLazy(arg_134_0.apartment:GetConfigID(), arg_135_0)
		end)
	end

	local var_134_3 = pg.dorm3d_dialogue_group[arg_134_1]
	local var_134_4 = var_134_3.performance_type == 1
	local var_134_5

	table.insert(var_134_2, function(arg_136_0)
		arg_134_0:emit(arg_134_0.SHOW_BLOCK)
		arg_134_0:SetBlackboardValue(var_134_1, var_134_4 and "inPerformance" or "inTalking", true)
		arg_134_0:emit(Dorm3dRoomMediator.DO_TALK, arg_134_1, function(arg_137_0)
			var_134_5 = arg_137_0

			arg_136_0()
		end)
	end)
	table.insert(var_134_2, function(arg_138_0)
		pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataDialog(arg_134_0.apartment.configId, arg_134_0.apartment.level, arg_134_1, var_134_3.type, arg_134_0.room:getZoneConfig(arg_134_0:GetLadyBaseZone(arg_134_0.apartment:GetConfigID()), "id"), var_134_3.action_type, table.CastToString(var_134_3.trigger_config), arg_134_0.room:GetConfigID()))

		if pg.NewGuideMgr.GetInstance():IsBusy() then
			pg.NewGuideMgr.GetInstance():Pause()
		end

		arg_134_0:SetUI(arg_138_0, "blank")
	end)

	if var_134_3.trigger_area and var_134_3.trigger_area ~= "" then
		table.insert(var_134_2, function(arg_139_0)
			arg_134_0:ShiftZone(var_134_3.trigger_area, arg_139_0)
		end)
	end

	if var_134_3.performance_type == 0 then
		table.insert(var_134_2, function(arg_140_0)
			arg_134_0:emit(arg_134_0.HIDE_BLOCK)

			local function var_140_0()
				arg_134_0:emit(DormIkShortTimelineSystem.STOP)
				onDelayTick(arg_140_0, 0.001)
			end

			if arg_134_0.contextData.isVideoTalk then
				arg_134_0.videoPlayer:ExecuteAction("Play", var_134_3.story, var_140_0)
			else
				pg.NewStoryMgr.GetInstance():ForceManualPlay(var_134_3.story, var_140_0, true)
			end
		end)
	elseif var_134_3.performance_type == 1 then
		table.insert(var_134_2, function(arg_142_0)
			arg_134_0:emit(arg_134_0.HIDE_BLOCK)
			arg_134_0:PerformanceQueue(var_134_3.story, arg_142_0)
		end)
	else
		assert(false)
	end

	table.insert(var_134_2, function(arg_143_0)
		arg_134_0:emit(arg_134_0.SHOW_BLOCK)
		arg_143_0()
	end)
	table.insert(var_134_2, function(arg_144_0)
		local var_144_0 = pg.NewStoryMgr.GetInstance():StoryName2StoryId(var_134_3.story)

		if var_144_0 then
			local var_144_1 = "1"

			pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataStory(var_144_0, var_144_1))
		end

		if var_134_5 and #var_134_5 > 0 then
			arg_134_0:emit(Dorm3dRoomMediator.OPEN_DROP_LAYER, var_134_5, arg_144_0)
		else
			arg_144_0()
		end
	end)
	table.insert(var_134_2, function(arg_145_0)
		if pg.NewGuideMgr.GetInstance():IsPause() then
			pg.NewGuideMgr.GetInstance():Resume()
		end

		arg_134_0:emit(arg_134_0.HIDE_BLOCK)

		if arg_134_0.contextData.isVideoTalk then
			existCall(arg_145_0)
		else
			arg_134_0:SetBlackboardValue(var_134_1, var_134_4 and "inPerformance" or "inTalking", false)
			arg_134_0:SetUI(arg_145_0, "back")
		end
	end)
	seriesAsync(var_134_2, function()
		if arg_134_2 then
			return arg_134_2()
		else
			arg_134_0:CheckQueue()
		end
	end)
end

function var_0_0.DoTalkTouchOption(arg_147_0, arg_147_1, arg_147_2, arg_147_3)
	local var_147_0 = arg_147_0.rtExtraScreen:Find("TalkTouchOption")
	local var_147_1
	local var_147_2 = var_147_0:Find("content")

	UIItemList.StaticAlign(var_147_2, var_147_2:Find("clickTpl"), #arg_147_1.options, function(arg_148_0, arg_148_1, arg_148_2)
		arg_148_1 = arg_148_1 + 1

		if arg_148_0 == UIItemList.EventUpdate then
			local var_148_0 = arg_147_1.options[arg_148_1]

			setAnchoredPosition(arg_148_2, NewPos(unpack(var_148_0.pos)))
			onButton(arg_147_0, arg_148_2, function()
				var_147_1(var_148_0.flag)
			end, SFX_CONFIRM)
			setActive(arg_148_2, not table.contains(arg_147_2, var_148_0.flag))
		end
	end)
	setActive(var_147_0, true)

	function var_147_1(arg_150_0)
		setActive(var_147_0, false)
		arg_147_3(arg_150_0)
	end
end

function var_0_0.DoTimelineOption(arg_151_0, arg_151_1, arg_151_2)
	local var_151_0 = arg_151_0.rtTimelineScreen:Find("TimelineOption")
	local var_151_1
	local var_151_2 = var_151_0:Find("content")

	UIItemList.StaticAlign(var_151_2, var_151_2:Find("clickTpl"), #arg_151_1, function(arg_152_0, arg_152_1, arg_152_2)
		arg_152_1 = arg_152_1 + 1

		if arg_152_0 == UIItemList.EventUpdate then
			local var_152_0 = arg_151_1[arg_152_1]

			setText(arg_152_2:Find("Text"), HXSet.hxLan(var_152_0.content))
			onButton(arg_151_0, arg_152_2, function()
				var_151_1(arg_152_1)
			end, SFX_CONFIRM)
		end
	end)
	setActive(var_151_0, true)

	function var_151_1(arg_154_0)
		setActive(var_151_0, false)
		arg_151_2(arg_154_0)
	end
end

function var_0_0.DoTimelineTouch(arg_155_0, arg_155_1, arg_155_2)
	local var_155_0 = arg_155_0.rtTimelineScreen:Find("TimelineTouch")
	local var_155_1
	local var_155_2 = var_155_0:Find("content")

	UIItemList.StaticAlign(var_155_2, var_155_2:Find("clickTpl"), #arg_155_1, function(arg_156_0, arg_156_1, arg_156_2)
		arg_156_1 = arg_156_1 + 1

		if arg_156_0 == UIItemList.EventUpdate then
			local var_156_0 = arg_155_1[arg_156_1]

			setAnchoredPosition(arg_156_2, NewPos(unpack(var_156_0.pos)))
			onButton(arg_155_0, arg_156_2, function()
				var_155_1(arg_156_1)
			end, SFX_CONFIRM)

			if arg_155_0.firstTimelineTouch then
				arg_155_0.firstTimelineTouch = nil

				setActive(arg_156_2:Find("finger"), true)
			end
		end
	end)
	setActive(var_155_0, true)

	function var_155_1(arg_158_0)
		setActive(var_155_0, false)
		arg_155_2(arg_158_0)
	end
end

function var_0_0.DoShortWait(arg_159_0, arg_159_1)
	local var_159_0 = arg_159_0.ladyDict[arg_159_1]
	local var_159_1 = getProxy(ApartmentProxy):getApartment(arg_159_1)
	local var_159_2 = arg_159_0.room:getApartmentZoneConfig(arg_159_0:GetLadyBaseZone(arg_159_1), "special_action", arg_159_1)
	local var_159_3 = var_159_2 and var_159_2[math.random(#var_159_2)] or nil

	if not var_159_3 then
		return
	end

	arg_159_0:PlaySingleAction(var_159_0, var_159_3)
end

function var_0_0.OutOfLazy(arg_160_0, arg_160_1, arg_160_2)
	local var_160_0 = arg_160_0.ladyDict[arg_160_1]
	local var_160_1 = {}

	if arg_160_0:GetBlackboardValue(var_160_0, "inPending") then
		table.insert(var_160_1, function(arg_161_0)
			arg_160_0.shiftLady = arg_160_1

			arg_160_0:ShiftZone(arg_160_0:GetLadyBaseZone(arg_160_1), arg_161_0)
		end)
	end

	seriesAsync(var_160_1, arg_160_2)
end

function var_0_0.OutOfPending(arg_162_0, arg_162_1, arg_162_2)
	local var_162_0 = arg_162_0.pendingStateDic[arg_162_1]

	assert(var_162_0 and var_162_0.talkId)

	local var_162_1 = var_162_0.talkId

	seriesAsync({
		function(arg_163_0)
			arg_162_0:SetUI(arg_163_0, "blank")
		end,
		function(arg_164_0)
			arg_162_0.shiftLady = arg_162_1

			local var_164_0 = arg_162_0.ladyDict[arg_162_1]

			arg_162_0:ShiftZone(arg_162_0:GetLadyBaseZone(arg_162_1), arg_164_0)
		end,
		function(arg_165_0)
			arg_162_0:DoTalk(var_162_1, arg_165_0)
		end
	}, function()
		arg_162_0:SetUIStore(arg_162_2, "back")
	end)
end

function var_0_0.ChangeCanWatchState(arg_167_0, arg_167_1)
	local var_167_0

	if arg_167_0:GetBlackboardValue(arg_167_1, "inPending") then
		var_167_0 = tobool(arg_167_0:GetBlackboardValue(arg_167_1, "inDistance"))
	else
		local var_167_1 = arg_167_0:GetBlackboardValue(arg_167_1, "groupId")

		var_167_0 = tobool(arg_167_0.activeLady[var_167_1] and pg.NodeCanvasMgr.GetInstance():GetBlackboradValue("canWatch", arg_167_1.ladyBlackboard))
	end

	if arg_167_1.blockCanWatch then
		var_167_0 = false
	end

	if (not arg_167_1.nowCanWatchState or arg_167_1.nowCanWatchState ~= var_167_0) and arg_167_1.ladyWatchFloat then
		arg_167_1.nowCanWatchState = var_167_0

		arg_167_0:ShowOrHideCanWatchMark(arg_167_1, arg_167_1.nowCanWatchState)
	end
end

function var_0_0.HandleGameNotification(arg_168_0, arg_168_1, arg_168_2)
	local var_168_0 = arg_168_0:GetCurrentLadyEnv()

	switch(arg_168_1, {
		[Dorm3dMiniGameMediator.OPERATION] = function()
			local var_169_0 = arg_168_2.miniGameId

			switch(arg_168_2.miniGameId, {
				[67] = function()
					if arg_168_2.operationCode == "GAME_HIT_AREA" then
						local var_170_0 = {
							{
								"Face_XYX_1",
								"zhongji"
							},
							{
								"Face_XYX_2",
								"qingji"
							},
							{
								"Face_XYX_3",
								"miss"
							}
						}
						local var_170_1, var_170_2 = unpack(var_170_0[arg_168_2.index])

						arg_168_0:PlayFaceAnim(var_168_0, var_170_1)

						if arg_168_0.tfCutIn then
							quickPlayAnimator(arg_168_0.modelCutIn.lady, var_170_2)
							quickPlayAnimator(arg_168_0.modelCutIn.player, var_170_2)
						end
					elseif arg_168_2.operationCode == "GAME_RESULT" then
						if arg_168_2.win then
							arg_168_0:PlayFaceAnim(var_168_0, "Face_XYX_victory")
							arg_168_0:PlaySingleAction(var_168_0, "minigame_win")
						else
							arg_168_0:PlayFaceAnim(var_168_0, "Face_XYX_lose")
							arg_168_0:PlaySingleAction(var_168_0, "minigame_lose")
						end

						setActive(arg_168_0.rtExtraScreen:Find("MiniGameCutIn"), false)
					end
				end,
				[70] = function()
					if arg_168_2.operationCode == "GAME_READY" then
						arg_168_0.cameras[var_0_0.CAMERA.TALK].Follow = nil
						arg_168_0.cameras[var_0_0.CAMERA.TALK].LookAt = nil

						arg_168_0:PlaySingleAction(var_168_0, "shuohua_sikao")
					elseif arg_168_2.operationCode == "ROUND_RESULT" then
						local var_171_0

						if arg_168_2.success then
							var_171_0 = {
								"shuohua_wenhou",
								"shuohua_sikao"
							}
						else
							var_171_0 = {
								"shuohua_yaotou",
								"shuohua_sikao"
							}
						end

						seriesAsync(underscore.map(var_171_0, function(arg_172_0)
							return function(arg_173_0)
								arg_168_0:PlaySingleAction(var_168_0, arg_172_0, arg_173_0)
							end
						end), function()
							return
						end)
					elseif arg_168_2.operationCode == "GAME_RESULT" then
						local var_171_1 = arg_168_0.cameras[var_0_0.CAMERA.TALK].transform

						var_171_1.position = var_171_1.position + var_171_1.right * 0.11

						local var_171_2 = {
							"shuohua_gandong"
						}

						seriesAsync(underscore.map(var_171_2, function(arg_175_0)
							return function(arg_176_0)
								arg_168_0:PlaySingleAction(var_168_0, arg_175_0, arg_176_0)
							end
						end), function()
							return
						end)
					end
				end,
				[75] = function()
					if arg_168_2.operationCode == "BEFORE_OPEN_GAME" then
						arg_168_0.cameras[var_0_0.CAMERA.TALK].Follow = nil
						arg_168_0.cameras[var_0_0.CAMERA.TALK].LookAt = nil
					elseif arg_168_2.operationCode == "GAME_RPS_RESULT" then
						if arg_168_2.index == 1 then
							arg_168_0:PlaySingleAction(var_168_0, "ab_shuohua_lianxuyaotou_01")
							arg_168_0:PlayFaceAnim(var_168_0, "Face_weixiao")
						elseif arg_168_2.index == 2 then
							arg_168_0:PlaySingleAction(var_168_0, "ab_shuohua_lianxudiantou_01")
							arg_168_0:PlayFaceAnim(var_168_0, "Face_kaixin")
						end
					elseif arg_168_2.operationCode == "GAME_RESULT" then
						if not arg_168_2.win then
							arg_168_0:PlaySingleAction(var_168_0, "ab_shuohua_taibangle_01")
						end

						arg_168_0:PlayFaceAnim(var_168_0, "Face_kaixin")
					end
				end
			}, function()
				warning("without miniGameId:" .. arg_168_2.miniGameId)
			end)

			if arg_168_2.operationCode == "BEFORE_OPEN_GAME" then
				local var_169_1 = getProxy(PlayerProxy):getPlayerId()
				local var_169_2 = 0

				if var_169_0 == 67 or var_169_0 == 70 then
					var_169_2 = PlayerPrefs.GetInt("mg_new_score_" .. tostring(var_169_1) .. "_" .. arg_168_2.miniGameId, 0)
				else
					var_169_2 = PlayerPrefs.GetInt("mg_score_" .. tostring(var_169_1) .. "_" .. arg_168_2.miniGameId, 0)
				end

				arg_168_0.highScore = var_169_2
			elseif arg_168_2.operationCode == "GAME_RESULT" then
				local var_169_3 = arg_168_2.score
				local var_169_4 = getProxy(PlayerProxy):getPlayerId()

				if var_169_3 > arg_168_0.highScore then
					if var_169_0 == 67 or var_169_0 == 70 then
						PlayerPrefs.SetInt("mg_new_score_" .. tostring(var_169_4) .. "_" .. arg_168_2.miniGameId, var_169_3)
					end

					getProxy(Dorm3dChatProxy):TriggerEvent({
						{
							event_type = 159,
							value = var_169_3,
							ship_id = arg_168_0.apartment:GetConfigID()
						}
					})
				end

				pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataMiniGame(2, arg_168_2.score))
			elseif arg_168_2.operationCode == "GAME_CLOSE" and arg_168_2.doTrack == false then
				pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataMiniGame(3))
			end
		end
	})
end

function var_0_0.PerformanceQueue(arg_180_0, arg_180_1, arg_180_2)
	local var_180_0, var_180_1 = pcall(function()
		return require("GameCfg.dorm." .. arg_180_1)
	end)

	if not var_180_0 then
		errorMsg("不存在表演ID对应的Lua:" .. arg_180_1)
		existCall(arg_180_2)

		return
	end

	warning(arg_180_1)

	arg_180_0.performanceInfo = {
		name = arg_180_1
	}

	local var_180_2 = {}

	table.insert(var_180_2, function(arg_182_0)
		arg_180_0:SetUI(arg_182_0, "blank")
	end)
	table.insertto(var_180_2, underscore.map(var_180_1, function(arg_183_0)
		return switch(arg_183_0.type, {
			function()
				return function(arg_185_0)
					local var_185_0 = unpack(arg_183_0.params)

					arg_180_0:DoTalk(var_185_0, arg_185_0, true)
				end
			end,
			function()
				return function(arg_187_0)
					arg_180_0:emit(RoomTouchSystem.SET_TOUCH_EXIT_CALL, arg_187_0)
					arg_180_0:emit(RoomTouchSystem.ENTER_TOUCH_MODE)
				end
			end,
			function()
				return function(arg_189_0)
					local var_189_0 = arg_180_0:GetCurrentLadyEnv()

					arg_180_0:PlaySingleAction(var_189_0, arg_183_0.name, arg_189_0)
				end
			end,
			function()
				return function(arg_191_0)
					arg_180_0:emit(arg_180_0.PLAY_EXPRESSION, arg_183_0)
					arg_191_0()
				end
			end,
			function()
				return function(arg_193_0)
					arg_180_0:ShiftZone(arg_183_0.name, arg_193_0)
				end
			end,
			function()
				return function(arg_195_0)
					arg_180_0.contextData.timeIndex = arg_183_0.params[1]

					local var_195_0 = arg_183_0.params[2] or false

					if Dorm3dSceneMgr.IsSameSceneInfo(arg_180_0.dormSceneMgr.artSceneInfo, arg_180_0.dormSceneMgr.sceneInfo) then
						arg_180_0:SwitchDayNight(arg_180_0.contextData.timeIndex)

						if var_195_0 then
							onNextTick(function()
								arg_180_0:RefreshSlots()
							end)
						end
					end

					arg_180_0:emit(CollectionSystem.UPDATE_CONTACT_STATE, arg_180_0.contextData.timeIndex)
					onNextTick(arg_195_0)
				end
			end,
			function()
				return function(arg_198_0)
					if arg_183_0.name then
						arg_180_0:ActiveCameraByName(arg_183_0.name)
						existCall(arg_198_0)
					else
						arg_180_0:ActiveStateCamera(arg_183_0.params[1], arg_198_0)
					end
				end
			end,
			function()
				return function(arg_200_0)
					if arg_183_0.name == "base" then
						arg_180_0:RevertArtScene(arg_180_0.dormSceneMgr.sceneInfo, arg_200_0)
					else
						local var_200_0 = arg_183_0.params.scene
						local var_200_1 = arg_183_0.params.sceneRoot

						arg_180_0:ChangeArtScene(var_200_0 .. "|" .. var_200_1, arg_200_0)
					end
				end
			end,
			function()
				return function(arg_202_0)
					local var_202_0 = arg_183_0.params.name

					if arg_183_0.name == "load" then
						local var_202_1 = tobool(arg_183_0.params.wait_timeline) and function(arg_203_0)
							arg_180_0.waitForTimeline = arg_203_0
						end

						arg_180_0:LoadTimelineScene(var_202_0, true, var_202_1, arg_202_0)
					elseif arg_183_0.name == "unload" then
						arg_180_0:UnloadTimelineScene(var_202_0, true, arg_202_0)
					else
						assert(false)
					end
				end
			end,
			function()
				return function(arg_205_0)
					setActive(arg_180_0.uiContainer:Find("walk/btn_back"), false)

					local var_205_0 = arg_180_0:GetCurrentLadyEnv()

					if arg_183_0.name == "change" then
						local var_205_1 = arg_183_0.params.scene
						local var_205_2 = arg_183_0.params.sceneRoot

						var_205_0.walkBornPoint = arg_183_0.params.point or "Default"

						arg_180_0:ChangeWalkScene(arg_183_0.name, var_205_1 .. "|" .. var_205_2, arg_205_0)
					elseif arg_183_0.name == "back" then
						var_205_0.walkBornPoint = nil

						arg_180_0:ChangeWalkScene(arg_183_0.name, arg_180_0.dormSceneMgr.sceneInfo, arg_205_0)
					elseif arg_183_0.name == "set" then
						local function var_205_3()
							local var_206_0 = arg_205_0

							arg_205_0 = nil

							return existCall(var_206_0)
						end

						for iter_205_0, iter_205_1 in pairs(arg_183_0.params) do
							switch(iter_205_0, {
								back_button_trigger = function(arg_207_0)
									onButton(arg_180_0, arg_180_0.uiContainer:Find("walk/btn_back"), var_205_3, SFX_DORM_BACK)
									setActive(arg_180_0.uiContainer:Find("walk/btn_back"), IsUnityEditor and arg_207_0)
								end,
								near_trigger = function(arg_208_0)
									if arg_208_0 == true then
										arg_208_0 = 1.5
									end

									if arg_208_0 then
										function arg_180_0.walkNearCallback(arg_209_0)
											if arg_209_0 < arg_208_0 then
												arg_180_0.walkNearCallback = nil

												var_205_3()
											end
										end
									else
										arg_180_0.walkNearCallback = nil
									end
								end
							}, nil, iter_205_1)
						end

						if arg_180_0.firstMoveGuide then
							setActive(arg_180_0.povLayer:Find("Guide"), arg_180_0.firstMoveGuide)

							arg_180_0.firstMoveGuide = nil
						end
					else
						assert(false)
					end
				end
			end,
			function()
				return function(arg_211_0)
					if arg_183_0.name == "set" then
						arg_180_0:emit(Dorm3dIKView.SET_BACK_BUTTON_ACTIVE, not arg_183_0.params.hide_back)
						arg_180_0:emit(RoomIKSystem.SET_IK_SPECIAL_CALL, arg_211_0)
						arg_180_0:emit(RoomIKSystem.ENTER_IK, arg_183_0.params.state)
					elseif arg_183_0.name == "back" then
						arg_180_0:emit(RoomIKSystem.EXIT_IK_WITH_RETURN, arg_183_0.params, function()
							existCall(arg_211_0)
						end)
					else
						assert(false)
					end
				end
			end,
			function()
				return function(arg_214_0)
					arg_180_0.blackSceneInfo = setmetatable(arg_183_0.params or {}, {
						__index = {
							color = "#000000",
							time = 0.3,
							delay = arg_183_0.name == "show" and 0 or 0.5
						}
					})

					if arg_183_0.name == "show" then
						arg_180_0:ShowBlackScreen(true, arg_214_0)
					elseif arg_183_0.name == "hide" then
						arg_180_0:ShowBlackScreen(false, arg_214_0)
					else
						assert(false)
					end

					arg_180_0.blackSceneInfo = nil
				end
			end,
			function()
				return function(arg_216_0)
					local var_216_0 = arg_180_0:GetCurrentLadyEnv()

					if arg_183_0.name == "set" then
						arg_180_0:emit(Dorm3dStockingMgr.SET_STOCKING_STATUS, arg_183_0.params)
					elseif arg_183_0.name == "exit" then
						arg_180_0:emit(Dorm3dStockingMgr.EXIT_STOCKING_STATUS)
					end
				end
			end
		})
	end))
	table.insert(var_180_2, function(arg_217_0)
		arg_180_0:SetUI(arg_217_0, "back")

		arg_180_0.performanceInfo = nil
	end)
	seriesAsync(var_180_2, arg_180_2)
end

function var_0_0.UpdateFavorDisplay(arg_218_0)
	local var_218_0, var_218_1 = getProxy(ApartmentProxy):getStamina()

	setText(arg_218_0.rtStaminaDisplay:Find("Text"), string.format("%d/%d", var_218_0, var_218_1))
	setActive(arg_218_0.rtStaminaDisplay, false)

	if arg_218_0.apartment then
		setText(arg_218_0.rtFavorLevel:Find("rank/Text"), arg_218_0.apartment.level)

		local var_218_2, var_218_3 = arg_218_0.apartment:getFavor()
		local var_218_4 = arg_218_0.apartment:isMaxFavor()

		setActive(arg_218_0.rtFavorLevel:Find("Max"), var_218_4)
		setActive(arg_218_0.rtFavorLevel:Find("Text"), not var_218_4)
		setText(arg_218_0.rtFavorLevel:Find("Text"), string.format("<color=#ff6698>%d</color>/%d", var_218_2, var_218_3))
	end

	setActive(arg_218_0.rtFavorLevel:Find("red"), Dorm3dLevelLayer.IsShowRed())
end

function var_0_0.UpdateBtnState(arg_219_0)
	local var_219_0 = not arg_219_0.room:isPersonalRoom() or arg_219_0:CheckSystemOpen("Furniture")
	local var_219_1 = Dorm3dFurniture.IsTimelimitShopTip(arg_219_0.room:GetConfigID())

	setActive(arg_219_0.uiContainer:Find("base/left/btn_furniture/tipTimelimit"), var_219_0 and var_219_1)

	local var_219_2 = Dorm3dFurniture.NeedViewTip(arg_219_0.room:GetConfigID())

	setActive(arg_219_0.uiContainer:Find("base/left/btn_furniture/tip"), var_219_0 and not var_219_1 and var_219_2)
	setActive(arg_219_0.uiContainer:Find("base/btn_back/main"), underscore(getProxy(ApartmentProxy):getRawData()):chain():values():filter(function(arg_220_0)
		return tobool(arg_220_0)
	end):any(function(arg_221_0)
		return #arg_221_0:getSpecialTalking() > 0 or arg_221_0:getIconTip() == "main"
	end):value())
	setActive(arg_219_0.uiContainer:Find("base/left/btn_collection/tip"), PlayerPrefs.GetInt("apartment_collection_item", 0) > 0 or PlayerPrefs.GetInt("apartment_collection_recall", 0) > 0)
end

function var_0_0.AddUnlockDisplay(arg_222_0, arg_222_1)
	table.insert(arg_222_0.unlockList, arg_222_1)

	if not isActive(arg_222_0.rtFavorUp) then
		setText(arg_222_0.rtFavorUp:Find("Text"), table.remove(arg_222_0.unlockList, 1))
		setActive(arg_222_0.rtFavorUp, true)
	end
end

function var_0_0.PopFavorTrigger(arg_223_0, arg_223_1)
	local var_223_0 = arg_223_1.triggerId
	local var_223_1 = arg_223_1.delta
	local var_223_2 = arg_223_1.cost
	local var_223_3 = arg_223_1.apartment
	local var_223_4 = pg.dorm3d_favor_trigger[var_223_0]

	if var_223_4.is_repeat == 0 then
		if var_223_0 == getDorm3dGameset("drom3d_favir_trigger_onwer")[1] then
			arg_223_0:AddUnlockDisplay(i18n("dorm3d_own_favor"))
		elseif var_223_0 == getDorm3dGameset("drom3d_favir_trigger_propose")[1] then
			arg_223_0:AddUnlockDisplay(i18n("dorm3d_pledge_favor"))
		else
			arg_223_0:AddUnlockDisplay(string.format("unknow favor trigger:%d unlock", var_223_0))
		end
	elseif arg_223_1.delta > 0 then
		local var_223_5, var_223_6 = var_223_3:getFavor()
		local var_223_7 = var_223_5 + var_223_1

		setText(arg_223_0.rtFavorUpDaily:Find("bg/Text"), string.format("<size=48>+%d</size>", math.min(9999, var_223_1)))
		setSlider(arg_223_0.rtFavorUpDaily:Find("bg/slider"), 0, var_223_6, var_223_5)
		setAnchoredPosition(arg_223_0.rtFavorUpDaily:Find("bg"), arg_223_1.isGift and NewPos(-354, 223) or NewPos(-208, 105))

		local var_223_8 = {}
		local var_223_9 = arg_223_0.rtFavorUpDaily:Find("bg/effect")

		eachChild(var_223_9, function(arg_224_0)
			setActive(arg_224_0, false)
		end)

		local var_223_10

		if var_223_4.effect and var_223_4.effect ~= "" then
			local var_223_11 = var_223_9:Find(var_223_4.effect .. "(Clone)")

			if not var_223_11 then
				table.insert(var_223_8, function(arg_225_0)
					arg_223_0.dormLoader:GetPrefab("Dorm3D/Effect/Prefab/ExpressionUI/" .. var_223_4.effect, "", true, function(arg_226_0)
						setParent(arg_226_0, var_223_9)
						arg_225_0()
					end)
				end)
			else
				setActive(var_223_11, true)
			end
		end

		local var_223_12 = arg_223_0.rtFavorUpDaily:GetComponent("DftAniEvent")

		var_223_12:SetTriggerEvent(function(arg_227_0)
			local var_227_0 = GetComponent(arg_223_0.rtFavorUpDaily:Find("bg/slider"), typeof(Slider))

			LeanTween.value(var_223_5, var_223_7, 0.5):setOnUpdate(System.Action_float(function(arg_228_0)
				var_227_0.value = arg_228_0
			end)):setEase(LeanTweenType.easeInOutQuad):setDelay(0.165):setOnComplete(System.Action(function()
				LeanTween.delayedCall(0.165, System.Action(function()
					if arg_223_0.exited then
						return
					end

					quickPlayAnimator(arg_223_0.rtFavorUpDaily, "favor_out")
				end))
			end))
			pg.CriMgr.GetInstance():PlaySE_V3("ui-dorm_progaress_bar")
		end)
		var_223_12:SetEndEvent(function(arg_231_0)
			setActive(arg_223_0.rtFavorUpDaily, false)
		end)
		seriesAsync(var_223_8, function()
			local var_232_0 = arg_223_0.ladyDict[var_223_3:GetConfigID()]

			setLocalPosition(arg_223_0.rtFavorUpDaily, arg_223_0:GetLocalPosition(arg_223_0:GetScreenPosition(var_232_0.ladyHeadCenter.position), arg_223_0.rtFavorUpDaily.parent))
			setActive(arg_223_0.rtFavorUpDaily, true)
			SetCompomentEnabled(arg_223_0.rtFavorUpDaily, typeof(Animator), true)
			quickPlayAnimator(arg_223_0.rtFavorUpDaily, "favor_open")

			if var_223_2 > 0 then
				local var_232_1, var_232_2 = getProxy(ApartmentProxy):getStamina()

				setText(arg_223_0.rtStaminaPop:Find("Text/Text (1)"), "-" .. var_223_2)
				setText(arg_223_0.rtStaminaPop:Find("Text"), string.format("%d/%d", var_232_1 + var_223_2, var_232_2))
				setActive(arg_223_0.rtStaminaPop, true)
			end
		end)
	end
end

function var_0_0.PopFavorLevelUp(arg_233_0, arg_233_1, arg_233_2, arg_233_3)
	arg_233_0.isLock = true

	LeanTween.delayedCall(0.33, System.Action(function()
		arg_233_0.isLock = false
	end))

	local var_233_0 = math.floor(arg_233_1.level / 10)
	local var_233_1 = math.fmod(arg_233_1.level, 10)

	GetImageSpriteFromAtlasAsync("ui/favor_atlas", var_233_1, arg_233_0.rtLevelUpWindow:Find("panel/bg/item1/mark/level/digit2"))
	GetImageSpriteFromAtlasAsync("ui/favor_atlas", var_233_0, arg_233_0.rtLevelUpWindow:Find("panel/bg/item1/mark/level/digit1"))
	setActive(arg_233_0.rtLevelUpWindow:Find("panel/bg/item1/mark/level/digit1"), var_233_0 > 0)

	local var_233_2
	local var_233_3

	arg_233_0.clientAward, var_233_3 = Dorm3dIconHelper.SplitStory(arg_233_1:getFavorConfig("levelup_client_item", arg_233_1.level))
	arg_233_0.serverAward = arg_233_2

	local var_233_4 = arg_233_0.rtLevelUpWindow:Find("panel/info/content/itemContent")

	if not arg_233_0.levelItemList then
		arg_233_0.levelItemList = UIItemList.New(var_233_4, var_233_4:Find("tpl"))

		arg_233_0.levelItemList:make(function(arg_235_0, arg_235_1, arg_235_2)
			local var_235_0 = arg_235_1 + 1

			if arg_235_0 == UIItemList.EventUpdate then
				if arg_235_1 < #arg_233_0.serverAward then
					updateDorm3dIcon(arg_235_2, arg_233_0.serverAward[var_235_0])
					onButton(arg_233_0, arg_235_2, function()
						arg_233_0:emit(BaseUI.ON_NEW_DROP, {
							style = "dorm",
							drop = arg_233_0.serverAward[var_235_0]
						})
					end, SFX_PANEL)
				else
					Dorm3dIconHelper.UpdateDorm3dIcon(arg_235_2, arg_233_0.clientAward[var_235_0 - #arg_233_0.serverAward])
					onButton(arg_233_0, arg_235_2, function()
						arg_233_0:emit(Dorm3dRoomMediator.ON_DROP_CLIENT, {
							data = arg_233_0.clientAward[var_235_0 - #arg_233_0.serverAward]
						})
					end, SFX_PANEL)
				end
			end
		end)
	end

	arg_233_0.levelItemList:align(#arg_233_0.serverAward + #arg_233_0.clientAward)
	setActive(arg_233_0.rtLevelUpWindow, true)
	pg.CriMgr.GetInstance():PlaySE_V3("ui-dorm_upgrade")
	arg_233_0:OverlayPanel(arg_233_0.rtLevelUpWindow)

	function arg_233_0.levelUpCallback()
		arg_233_0.levelUpCallback = nil

		if var_233_3 then
			arg_233_0:PopNewStoryTip(var_233_3)
		end

		existCall(arg_233_3)
	end
end

function var_0_0.PopNewStoryTip(arg_239_0, arg_239_1, arg_239_2)
	local var_239_0 = arg_239_0.uiContainer:Find("base/top/story_tip")

	setActive(var_239_0, true)
	LeanTween.delayedCall(1, System.Action(function()
		setActive(var_239_0, false)
	end))
	setText(var_239_0:Find("Text"), i18n("dorm3d_story_unlock_tip", pg.dorm3d_recall[arg_239_1[2]].name))
	existCall(arg_239_2)
end

function var_0_0.UpdateZoneList(arg_241_0)
	local var_241_0

	if arg_241_0.room:isPersonalRoom() then
		var_241_0 = arg_241_0:GetLadyBaseZone(arg_241_0.apartment:GetConfigID())
	else
		var_241_0 = arg_241_0:GetCurrentZoneNodeName()
	end

	for iter_241_0, iter_241_1 in ipairs(arg_241_0.zoneDatas) do
		if iter_241_1:GetWatchCameraName() == var_241_0 then
			setText(arg_241_0.btnZone:Find("Text"), iter_241_1:GetName())
			setTextColor(arg_241_0.rtZoneList:GetChild(iter_241_0 - 1):Find("Name"), Color.NewHex("5CCAFF"))
		else
			setTextColor(arg_241_0.rtZoneList:GetChild(iter_241_0 - 1):Find("Name"), Color.NewHex("FFFFFF99"))
		end
	end
end

function var_0_0.TalkingEventHandle(arg_242_0, arg_242_1)
	local var_242_0 = {}
	local var_242_1 = {}
	local var_242_2 = arg_242_1.data

	if var_242_2.op_list then
		for iter_242_0, iter_242_1 in ipairs(var_242_2.op_list) do
			table.insert(var_242_0, function(arg_243_0)
				local function var_243_0()
					local var_244_0 = arg_243_0

					arg_243_0 = nil

					return existCall(var_244_0)
				end

				switch(iter_242_1.type, {
					timeline_prefab = function()
						arg_242_0:emit(DormIkShortTimelineSystem.PLAY, iter_242_1.name, var_243_0)
					end,
					effect = function()
						arg_242_0:emit(DormEffectSystem.PLAY_EFFECT, iter_242_1.data)
						var_243_0()
					end,
					action = function()
						local var_247_0 = arg_242_0:GetCurrentLadyEnv()

						arg_242_0:PlaySingleAction(var_247_0, iter_242_1.name, var_243_0)
					end,
					item_action = function()
						arg_242_0:PlaySceneItemAnim(iter_242_1.id, iter_242_1.name)
						var_243_0()
					end,
					extra_item_action = function()
						local var_249_0 = arg_242_0.extraItems and arg_242_0.extraItems[iter_242_1.name]

						warning(iter_242_1.name)

						if var_249_0 then
							warning(var_249_0.trans)
							var_249_0.trans:GetComponent(typeof(Animator)):PlayInFixedTime(iter_242_1.param)
						end

						var_243_0()
					end,
					timeline = function()
						arg_242_0:emit(RoomTouchSystem.SUSPEND_TOUCH_PANEL)
						arg_242_0:PlayTimeline(iter_242_1, function(arg_251_0, arg_251_1)
							arg_242_0:emit(RoomTouchSystem.RESUME_TOUCH_PANEL)

							var_242_1.notifiCallback = arg_251_1

							var_243_0()
						end)
					end,
					clickOption = function()
						arg_242_0:DoTalkTouchOption(iter_242_1, arg_242_1.flags, function(arg_253_0)
							var_242_1.optionIndex = arg_253_0

							var_243_0()
						end)
					end,
					wait = function()
						arg_242_0.LTs = arg_242_0.LTs or {}

						table.insert(arg_242_0.LTs, LeanTween.delayedCall(iter_242_1.time, System.Action(var_243_0)).uniqueId)
					end,
					expression = function()
						arg_242_0:emit(arg_242_0.PLAY_EXPRESSION, iter_242_1)
						var_243_0()
					end,
					blackscreen = function()
						arg_242_0.LTs = arg_242_0.LTs or {}

						arg_242_0:ShowBlackScreen(true, function()
							table.insert(arg_242_0.LTs, LeanTween.delayedCall(iter_242_1.time, System.Action(function()
								arg_242_0:ShowBlackScreen(false)
								var_243_0()
							end)).uniqueId)
						end)
					end
				}, function()
					assert(false, "op type error:", iter_242_1.type)
				end)

				if iter_242_1.skip then
					var_243_0()
				end
			end)
		end
	end

	seriesAsync(var_242_0, function()
		if arg_242_1.callbackData then
			arg_242_0:emit(Dorm3dRoomMediator.TALKING_EVENT_FINISH, arg_242_1.callbackData.name, var_242_1)
		end
	end)
end

function var_0_0.CheckQueue(arg_261_0)
	if arg_261_0.inGuide or arg_261_0.uiState ~= "base" then
		return
	end

	if arg_261_0.room:GetConfigID() == 1 and arg_261_0:CheckGuide() then
		-- block empty
	elseif arg_261_0.room:isPersonalRoom() and arg_261_0:CheckLevelUp() then
		-- block empty
	elseif arg_261_0.apartment and arg_261_0:CheckEnterDeal() then
		-- block empty
	elseif arg_261_0.apartment and arg_261_0:CheckGiftExpireSoon() then
		-- block empty
	elseif arg_261_0.apartment and arg_261_0:CheckActiveTalk() then
		-- block empty
	elseif arg_261_0.apartment then
		arg_261_0:CheckFavorTrigger()
	end

	arg_261_0.contextData.hasEnterCheck = true
end

function var_0_0.didEnterCheck(arg_262_0)
	local var_262_0

	if arg_262_0.contextData.specialId then
		var_262_0 = arg_262_0.contextData.specialId
		arg_262_0.contextData.specialId = nil

		arg_262_0:DoTalk(var_262_0, function()
			arg_262_0:closeView()
		end)

		if arg_262_0.contextData.isVideoTalk then
			arg_262_0.contextData.hasEnterCheck = true
		end
	elseif not arg_262_0.contextData.hasEnterCheck and arg_262_0.apartment then
		for iter_262_0, iter_262_1 in ipairs(arg_262_0.apartment:getForceEnterTalking(arg_262_0.room:GetConfigID())) do
			var_262_0 = iter_262_1

			arg_262_0:DoTalk(iter_262_1)

			break
		end
	end

	if var_262_0 and pg.dorm3d_dialogue_group[var_262_0].extend_loading > 0 then
		arg_262_0.contextData.hasEnterCheck = true

		pg.SceneAnimMgr.GetInstance():RegisterDormNextCall(function()
			arg_262_0:FinishEnterResume()
		end)
	else
		if arg_262_0.apartment and arg_262_0.contextData.pendingDic[arg_262_0.apartment:GetConfigID()] then
			arg_262_0.contextData.hasEnterCheck = true
		end

		for iter_262_2, iter_262_3 in pairs(arg_262_0.contextData.pendingDic) do
			arg_262_0:SetInPending(arg_262_0.ladyDict[iter_262_2], iter_262_3)
		end

		arg_262_0.contextData.pendingDic = {}

		arg_262_0:FinishEnterResume()
		arg_262_0:CheckQueue()
	end
end

function var_0_0.CheckGuide(arg_265_0)
	if arg_265_0:GetBlackboardValue(arg_265_0:GetCurrentLadyEnv(), "inPending") then
		return
	end

	if DORM_LOCK_GUIDE then
		return false
	end

	for iter_265_0, iter_265_1 in ipairs({
		{
			name = "DORM3D_GUIDE_03",
			active = function()
				return true
			end
		},
		{
			name = "DORM3D_GUIDE_04",
			active = function()
				return true
			end
		},
		{
			name = "DORM3D_GUIDE_05",
			active = function()
				return arg_265_0:CheckSystemOpen("Furniture")
			end
		},
		{
			name = "DORM3D_GUIDE_07",
			active = function()
				return arg_265_0:CheckSystemOpen("DayNight")
			end
		}
	}) do
		if not pg.NewStoryMgr.GetInstance():IsPlayed(iter_265_1.name) and iter_265_1.active() then
			arg_265_0:SetAllBlackbloardValue("inGuide", true)

			local function var_265_0()
				pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataGuide(2, pg.NewStoryMgr.GetInstance():StoryName2StoryId(iter_265_1.name)))
				arg_265_0:SetAllBlackbloardValue("inGuide", false)
			end

			pg.m02:sendNotification(GAME.STORY_UPDATE, {
				storyId = iter_265_1.name
			})
			pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataGuide(1, pg.NewStoryMgr.GetInstance():StoryName2StoryId(iter_265_1.name)))
			pg.NewGuideMgr.GetInstance():Play(iter_265_1.name, nil, var_265_0, var_265_0)

			return true
		end
	end

	return false
end

function var_0_0.CheckGiftExpireSoon(arg_271_0)
	if not arg_271_0.room:isPersonalRoom() then
		return false
	end

	local var_271_0 = getProxy(ApartmentProxy):GetShipGroupGiftExpireSoonTipIds(arg_271_0.apartment:GetConfigID())

	if #var_271_0 <= 0 then
		return false
	end

	_.each(var_271_0, function(arg_272_0)
		Dorm3dGift.SetExpireSoonTipFlag(arg_272_0)
	end)

	local function var_271_1()
		arg_271_0:CheckQueue()
	end

	pg.NewStyleMsgboxMgr.GetInstance():Show(pg.NewStyleMsgboxMgr.TYPE_MSGBOX, {
		title = i18n("dorm3d_gift_overtime_title"),
		contentText = i18n("dorm3d_gift_overtime"),
		btnList = {
			{
				type = pg.NewStyleMsgboxMgr.BUTTON_TYPE.confirm,
				name = i18n("msgbox_text_confirm"),
				func = var_271_1,
				sound = SFX_CONFIRM
			}
		},
		onClose = var_271_1
	})

	return true
end

function var_0_0.CheckFavorTrigger(arg_274_0)
	for iter_274_0, iter_274_1 in ipairs({
		{
			triggerId = getDorm3dGameset("drom3d_favir_trigger_onwer")[1],
			active = function()
				local var_275_0 = getProxy(CollectionProxy):getShipGroup(arg_274_0.apartment.configId)

				return tobool(var_275_0)
			end
		},
		{
			triggerId = getDorm3dGameset("drom3d_favir_trigger_propose")[1],
			active = function()
				local var_276_0 = getProxy(CollectionProxy):getShipGroup(arg_274_0.apartment.configId)

				return var_276_0 and var_276_0.married > 0
			end
		}
	}) do
		if arg_274_0.apartment.triggerCountDic[iter_274_1.triggerId] == 0 and iter_274_1.active() then
			arg_274_0:emit(Dorm3dRoomMediator.TRIGGER_FAVOR, arg_274_0.apartment.configId, iter_274_1.triggerId)
		end
	end
end

function var_0_0.CheckEnterDeal(arg_277_0)
	if arg_277_0.contextData.hasEnterCheck then
		return false
	end

	local var_277_0 = arg_277_0.apartment:GetConfigID()
	local var_277_1 = "dorm3d_enter_count_" .. var_277_0
	local var_277_2 = pg.TimeMgr.GetInstance():CurrentSTimeDesc("%Y/%m/%d")

	if PlayerPrefs.GetString("dorm3d_enter_count_day") ~= var_277_2 then
		PlayerPrefs.SetString("dorm3d_enter_count_day", var_277_2)
		PlayerPrefs.SetInt(var_277_1, 1)
	else
		PlayerPrefs.SetInt(var_277_1, PlayerPrefs.GetInt(var_277_1, 0) + 1)
	end

	local var_277_3 = arg_277_0.apartment:getEnterTalking(arg_277_0.room:GetConfigID())

	PlayerPrefs.SetString("DORM3D_DAILY_ENTER", pg.TimeMgr.GetInstance():CurrentSTimeDesc("%Y/%m/%d"))

	if #var_277_3 > 0 then
		arg_277_0:DoTalk(var_277_3[math.random(#var_277_3)])

		return true
	end
end

function var_0_0.CheckActiveTalk(arg_278_0)
	local var_278_0 = arg_278_0:GetCurrentLadyEnv()

	if arg_278_0:GetBlackboardValue(var_278_0, "inPending") then
		return false
	end

	local var_278_1 = arg_278_0.apartment:getZoneTalking(arg_278_0.room:GetConfigID(), arg_278_0:GetLadyBaseZone(arg_278_0.apartment:GetConfigID()))

	if #var_278_1 > 0 then
		arg_278_0:DoTalk(var_278_1[1])

		return true
	else
		return false
	end
end

function var_0_0.CheckDistanceTalk(arg_279_0, arg_279_1, arg_279_2)
	local var_279_0 = arg_279_0:GetLadyBaseZone(arg_279_1)
	local var_279_1 = getProxy(ApartmentProxy):getApartment(arg_279_1)

	for iter_279_0, iter_279_1 in ipairs(var_279_1:getDistanceTalking(arg_279_0.room:GetConfigID(), var_279_0)) do
		arg_279_0:DoTalk(iter_279_1)

		return
	end
end

function var_0_0.CheckSystemOpen(arg_280_0, arg_280_1)
	if arg_280_0.room:isPersonalRoom() then
		return switch(arg_280_1, {
			Talk = function()
				local var_281_0 = 1

				return var_281_0 <= arg_280_0.apartment.level, i18n("apartment_level_unenough", var_281_0)
			end,
			Touch = function()
				local var_282_0 = getDorm3dGameset("drom3d_touch_dialogue")[1]

				return var_282_0 <= arg_280_0.apartment.level, i18n("apartment_level_unenough", var_282_0)
			end,
			Gift = function()
				local var_283_0 = getDorm3dGameset("drom3d_gift_dialogue")[1]

				return var_283_0 <= arg_280_0.apartment.level, i18n("apartment_level_unenough", var_283_0)
			end,
			PublicGame = function()
				return false
			end,
			Photo = function()
				local var_285_0 = getDorm3dGameset("drom3d_photograph_unlock")[1]

				return var_285_0 <= arg_280_0.apartment.level, i18n("apartment_level_unenough", var_285_0)
			end,
			Collection = function()
				local var_286_0 = getDorm3dGameset("drom3d_recall_unlock")[1]

				return var_286_0 <= arg_280_0.apartment.level, i18n("apartment_level_unenough", var_286_0)
			end,
			Furniture = function()
				local var_287_0 = getDorm3dGameset("drom3d_furniture_unlock")[1]

				return var_287_0 <= arg_280_0.apartment.level, i18n("apartment_level_unenough", var_287_0)
			end,
			DayNight = function()
				local var_288_0 = getDorm3dGameset("drom3d_time_unlock")[1]

				return var_288_0 <= arg_280_0.apartment.level, i18n("apartment_level_unenough", var_288_0)
			end,
			Accompany = function()
				local var_289_0 = 1

				return var_289_0 <= arg_280_0.apartment.level, i18n("apartment_level_unenough", var_289_0)
			end,
			MiniGame = function()
				local var_290_0 = 1

				if var_290_0 > arg_280_0.apartment.level then
					return false, i18n("apartment_level_unenough", var_290_0)
				elseif #arg_280_0.room:getMiniGames() <= 0 then
					return false, "without minigame config in room:" .. arg_280_0.room.configId
				else
					return true
				end
			end,
			Invite = function()
				return false
			end,
			Performance = function()
				return IsUnityEditor
			end
		}, function()
			return true
		end)
	else
		return switch(arg_280_1, {
			Gift = function()
				return false
			end,
			PublicGame = function()
				return true
			end,
			Furniture = function()
				local var_296_0 = #arg_280_0.room:GetFurnitures() > 0
				local var_296_1 = #_.filter(arg_280_0.room:GetFurnitureIDList() or {}, function(arg_297_0)
					return Dorm3dFurniture.New({
						configId = arg_297_0
					}):InShopTime()
				end) > 0

				return var_296_0 or var_296_1
			end,
			DayNight = function()
				return false
			end,
			Accompany = function()
				return false
			end,
			MiniGame = function()
				return false
			end,
			Performance = function()
				return IsUnityEditor
			end
		}, function()
			return true
		end)
	end
end

function var_0_0.CheckLevelUp(arg_303_0)
	if arg_303_0.apartment:canLevelUp() then
		arg_303_0:emit(Dorm3dRoomMediator.FAVOR_LEVEL_UP, arg_303_0.apartment.configId)

		return true
	end

	return false
end

function var_0_0.TempHideUI(arg_304_0, arg_304_1, arg_304_2)
	local var_304_0 = defaultValue(arg_304_0.hideCount, 0)

	arg_304_0.hideCount = var_304_0 + (arg_304_1 and 1 or -1)

	assert(arg_304_0.hideCount >= 0)

	if arg_304_0.hideCount * var_304_0 > 0 then
		return existCall(arg_304_2)
	elseif arg_304_0.hideCount > 0 then
		arg_304_0:SetUI(arg_304_2, "blank")
	else
		arg_304_0:SetUI(arg_304_2, "back")
	end
end

function var_0_0.onBackPressed(arg_305_0)
	if arg_305_0.exited or arg_305_0.retainCount > 0 then
		-- block empty
	elseif isActive(arg_305_0.rtLevelUpWindow) then
		triggerButton(arg_305_0.rtLevelUpWindow:Find("bg"))
	elseif arg_305_0.uiState ~= "base" then
		-- block empty
	else
		arg_305_0:closeView()
	end
end

function var_0_0.willExit(arg_306_0)
	if arg_306_0.LTs then
		underscore.map(arg_306_0.LTs, function(arg_307_0)
			LeanTween.cancel(arg_307_0)
		end)

		arg_306_0.LTs = nil
	end

	if arg_306_0.accompanyFavorTimer then
		arg_306_0.accompanyFavorTimer:Stop()

		arg_306_0.accompanyFavorTimer = nil
	end

	if arg_306_0.accompanyPerformanceTimer then
		arg_306_0.accompanyPerformanceTimer:Stop()

		arg_306_0.accompanyPerformanceTimer = nil
	end

	arg_306_0.canTriggerAccompanyPerformance = nil

	arg_306_0.videoPlayer:Destroy()

	if arg_306_0.aimIKView then
		arg_306_0.aimIKView:Dispose()

		arg_306_0.aimIKView = nil
	end

	if arg_306_0.ikView then
		arg_306_0.ikView:Dispose()

		arg_306_0.ikView = nil
	end

	if arg_306_0.touchView then
		arg_306_0.touchView:Dispose()

		arg_306_0.touchView = nil
	end

	var_0_0.super.willExit(arg_306_0)
end

return var_0_0
