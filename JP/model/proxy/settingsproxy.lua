local var_0_0 = class("SettingsProxy", pm.Proxy)

function var_0_0.onRegister(arg_1_0)
	arg_1_0._isBgmEnble = PlayerPrefs.GetInt("ShipSkinBGM", 1) > 0
	arg_1_0._ShowBg = PlayerPrefs.GetInt("disableBG", 1) > 0
	arg_1_0._ShowLive2d = PlayerPrefs.GetInt("disableLive2d", 1) > 0
	arg_1_0._selectedShipId = PlayerPrefs.GetInt("playerShipId")
	arg_1_0._backyardFoodRemind = PlayerPrefs.GetString("backyardRemind")
	arg_1_0._userAgreement = PlayerPrefs.GetInt("userAgreement", 0)
	arg_1_0._showMaxLevelHelp = PlayerPrefs.GetInt("maxLevelHelp", 0) > 0
	arg_1_0._nextTipAutoBattleTime = PlayerPrefs.GetInt("AutoBattleTip", 0)
	arg_1_0._setFlagShip = PlayerPrefs.GetInt("setFlagShip", 0) > 0
	arg_1_0._setFlagShipForSkinAtlas = PlayerPrefs.GetInt("setFlagShipforskinatlas", 0) > 0
	arg_1_0._setFlagRandom = PlayerPrefs.GetInt("setFlagRandom", 0) > 0
	arg_1_0._screenRatio = PlayerPrefs.GetFloat("SetScreenRatio", ADAPT_TARGET)
	arg_1_0.storyAutoPlayCode = PlayerPrefs.GetInt("story_autoplay_flag", 0)
	NotchAdapt.CheckNotchRatio = arg_1_0._screenRatio
	arg_1_0._nextTipActBossTime = PlayerPrefs.GetInt("ActBossTipLastTime", 0)

	if GetZeroTime() <= arg_1_0._nextTipActBossTime then
		arg_1_0.nextTipActBossExchangeTicket = PlayerPrefs.GetInt("ActBossTip", 0)
	end

	arg_1_0:resetEquipSceneIndex()

	arg_1_0._isShowCollectionHelp = PlayerPrefs.GetInt("collection_Help", 0) > 0
	arg_1_0.showMainSceneWordTip = PlayerPrefs.GetInt("main_scene_word_toggle", 1) > 0
	arg_1_0.lastRequestVersionTime = nil
	arg_1_0.newVersionKickFlag = nil
	arg_1_0.worldBossFlag = {}
	arg_1_0.worldFlag = {}
end

function var_0_0.SetWorldBossFlag(arg_2_0, arg_2_1, arg_2_2)
	if arg_2_0.worldBossFlag[arg_2_1] ~= arg_2_2 then
		arg_2_0.worldBossFlag[arg_2_1] = arg_2_2

		PlayerPrefs.SetInt("worldBossFlag" .. arg_2_1, arg_2_2 and 1 or 0)
		PlayerPrefs.Save()
	end
end

function var_0_0.GetWorldBossFlag(arg_3_0, arg_3_1)
	if not arg_3_0.worldBossFlag[arg_3_1] then
		arg_3_0.worldBossFlag[arg_3_1] = PlayerPrefs.GetInt("worldBossFlag" .. arg_3_1, 1) > 0
	end

	return arg_3_0.worldBossFlag[arg_3_1]
end

function var_0_0.SetWorldFlag(arg_4_0, arg_4_1, arg_4_2)
	if arg_4_0.worldFlag[arg_4_1] ~= arg_4_2 then
		arg_4_0.worldFlag[arg_4_1] = arg_4_2

		PlayerPrefs.SetInt("world_flag_" .. arg_4_1, arg_4_2 and 1 or 0)
		PlayerPrefs.Save()
	end
end

function var_0_0.GetWorldFlag(arg_5_0, arg_5_1)
	if not arg_5_0.worldFlag[arg_5_1] then
		arg_5_0.worldFlag[arg_5_1] = PlayerPrefs.GetInt("world_flag_" .. arg_5_1, 0) > 0
	end

	return arg_5_0.worldFlag[arg_5_1]
end

function var_0_0.GetDockYardLockBtnFlag(arg_6_0)
	if not arg_6_0.dockYardLockFlag then
		local var_6_0 = getProxy(PlayerProxy):getRawData().id

		arg_6_0.dockYardLockFlag = PlayerPrefs.GetInt("DockYardLockFlag" .. var_6_0, 0) > 0
	end

	return arg_6_0.dockYardLockFlag
end

function var_0_0.SetDockYardLockBtnFlag(arg_7_0, arg_7_1)
	if arg_7_0.dockYardLockFlag ~= arg_7_1 then
		local var_7_0 = getProxy(PlayerProxy):getRawData().id

		PlayerPrefs.SetInt("DockYardLockFlag" .. var_7_0, arg_7_1 and 1 or 0)
		PlayerPrefs.Save()

		arg_7_0.dockYardLockFlag = arg_7_1
	end
end

function var_0_0.GetDockYardLevelBtnFlag(arg_8_0)
	if not arg_8_0.dockYardLevelFlag then
		local var_8_0 = getProxy(PlayerProxy):getRawData().id

		arg_8_0.dockYardLevelFlag = PlayerPrefs.GetInt("DockYardLevelFlag" .. var_8_0, 0) > 0
	end

	return arg_8_0.dockYardLevelFlag
end

function var_0_0.SetDockYardLevelBtnFlag(arg_9_0, arg_9_1)
	if arg_9_0.dockYardLevelFlag ~= arg_9_1 then
		local var_9_0 = getProxy(PlayerProxy):getRawData().id

		PlayerPrefs.SetInt("DockYardLevelFlag" .. var_9_0, arg_9_1 and 1 or 0)
		PlayerPrefs.Save()

		arg_9_0.dockYardLevelFlag = arg_9_1
	end
end

function var_0_0.IsShowCollectionHelp(arg_10_0)
	return arg_10_0._isShowCollectionHelp
end

function var_0_0.SetCollectionHelpFlag(arg_11_0, arg_11_1)
	if arg_11_0._isShowCollectionHelp ~= arg_11_1 then
		arg_11_0._isShowCollectionHelp = arg_11_1

		PlayerPrefs.SetInt("collection_Help", arg_11_1 and 1 or 0)
		PlayerPrefs.Save()
	end
end

function var_0_0.IsBGMEnable(arg_12_0)
	return arg_12_0._isBgmEnble
end

function var_0_0.SetBgmFlag(arg_13_0, arg_13_1)
	if arg_13_0._isBgmEnble ~= arg_13_1 then
		arg_13_0._isBgmEnble = arg_13_1

		PlayerPrefs.SetInt("ShipSkinBGM", arg_13_1 and 1 or 0)
		PlayerPrefs.Save()
	end
end

function var_0_0.IsEnableMainMusicPlayer(arg_14_0)
	return true
end

function var_0_0.getSkinPosSetting(arg_15_0, arg_15_1)
	local var_15_0 = arg_15_1:GetRecordPosKey()
	local var_15_1 = arg_15_0:GetCurrMainUIStyleKeyForSkinShop()

	if PlayerPrefs.HasKey(var_15_1 .. tostring(var_15_0) .. "_scale") then
		local var_15_2 = PlayerPrefs.GetFloat(var_15_1 .. tostring(var_15_0) .. "_x", 0)
		local var_15_3 = PlayerPrefs.GetFloat(var_15_1 .. tostring(var_15_0) .. "_y", 0)
		local var_15_4 = PlayerPrefs.GetFloat(var_15_1 .. tostring(var_15_0) .. "_scale", 1)

		return var_15_2, var_15_3, var_15_4
	else
		return nil
	end
end

function var_0_0.setSkinPosSetting(arg_16_0, arg_16_1, arg_16_2, arg_16_3, arg_16_4)
	local var_16_0 = arg_16_1:GetRecordPosKey()
	local var_16_1 = arg_16_0:GetCurrMainUIStyleKeyForSkinShop()

	PlayerPrefs.SetFloat(var_16_1 .. tostring(var_16_0) .. "_x", arg_16_2)
	PlayerPrefs.SetFloat(var_16_1 .. tostring(var_16_0) .. "_y", arg_16_3)
	PlayerPrefs.SetFloat(var_16_1 .. tostring(var_16_0) .. "_scale", arg_16_4)
	PlayerPrefs.Save()
end

function var_0_0.setSkinScaleSetting(arg_17_0, arg_17_1, arg_17_2, arg_17_3, arg_17_4)
	local var_17_0 = arg_17_1:GetRecordPosKey()
	local var_17_1 = tostring(var_17_0) .. arg_17_2 .. "_" .. arg_17_3 .. "_part_scale"

	PlayerPrefs.SetFloat(tostring(var_17_0) .. arg_17_2 .. "_" .. arg_17_3 .. "_part_scale", arg_17_4)
end

function var_0_0.getSkinScaleSetting(arg_18_0, arg_18_1, arg_18_2, arg_18_3)
	local var_18_0
	local var_18_1 = arg_18_1:GetRecordPosKey()
	local var_18_2 = tostring(var_18_1) .. arg_18_2 .. "_" .. arg_18_3 .. "_part_scale"

	if PlayerPrefs.HasKey(var_18_2) then
		var_18_0 = PlayerPrefs.GetFloat(var_18_2, 1)
	else
		return 1
	end

	return var_18_0
end

function var_0_0.GetCurrMainUIStyleKeyForSkinShop(arg_19_0)
	local var_19_0 = arg_19_0:GetMainSceneThemeStyle()

	if var_19_0 == NewMainScene.THEME_CLASSIC then
		return ""
	else
		return var_19_0
	end
end

function var_0_0.resetSkinPosSetting(arg_20_0, arg_20_1)
	local var_20_0 = arg_20_1:GetRecordPosKey()

	PlayerPrefs.DeleteKey(tostring(var_20_0) .. "_x")
	PlayerPrefs.DeleteKey(tostring(var_20_0) .. "_y")
	PlayerPrefs.DeleteKey(tostring(var_20_0) .. "_scale")
	PlayerPrefs.Save()
end

function var_0_0.getCharacterSetting(arg_21_0, arg_21_1, arg_21_2)
	return PlayerPrefs.GetInt(tostring(arg_21_1) .. "_" .. arg_21_2, 1) > 0
end

function var_0_0.setCharacterSetting(arg_22_0, arg_22_1, arg_22_2, arg_22_3)
	PlayerPrefs.SetInt(tostring(arg_22_1) .. "_" .. arg_22_2, arg_22_3 and 1 or 0)
	PlayerPrefs.Save()
end

function var_0_0.getCurrentSecretaryIndex(arg_23_0)
	local var_23_0 = PlayerPrefs.GetInt("currentSecretaryIndex", 1)

	if var_23_0 > PlayerVitaeShipsPage.GetAllUnlockSlotCnt() then
		arg_23_0:setCurrentSecretaryIndex(1)

		return 1
	else
		return PlayerVitaeShipsPage.GetSlotIndexList()[var_23_0]
	end
end

function var_0_0.rotateCurrentSecretaryIndex(arg_24_0)
	local function var_24_0()
		return getProxy(PlayerProxy):getRawData():ExistEducateChar() and getProxy(SettingsProxy):GetFlagShipDisplayMode() ~= FlAG_SHIP_DISPLAY_NO_EDUCATECHAR
	end

	local function var_24_1()
		return getProxy(PlayerProxy):getRawData():ExistCgChar() and getProxy(SettingsProxy):GetFlagCgShipDisplayMode() ~= FlAG_SHIP_DISPLAY_NO_CG
	end

	local var_24_2 = PlayerPrefs.GetInt("currentSecretaryIndex", 1)
	local var_24_3, var_24_4 = PlayerVitaeShipsPage.GetSlotMaxCnt()
	local var_24_5 = var_24_4 + (var_24_0() and 1 or 0) + (var_24_1() and 1 or 0)
	local var_24_6 = var_24_2 + 1

	if var_24_5 < var_24_6 then
		var_24_6 = 1
	end

	arg_24_0:setCurrentSecretaryIndex(var_24_6)
	pg.m02:sendNotification(GAME.ROTATE_PAINTING_INDEX)
end

function var_0_0.setCurrentSecretaryIndex(arg_27_0, arg_27_1)
	PlayerPrefs.SetInt("currentSecretaryIndex", arg_27_1)
	PlayerPrefs.Save()
end

function var_0_0.SetFlagShip(arg_28_0, arg_28_1)
	if arg_28_0._setFlagShip ~= arg_28_1 then
		arg_28_0._setFlagShip = arg_28_1

		PlayerPrefs.SetInt("setFlagShip", arg_28_1 and 1 or 0)
		PlayerPrefs.Save()
	end
end

function var_0_0.GetSetFlagShip(arg_29_0)
	return arg_29_0._setFlagShip
end

function var_0_0.SetFlagShipForSkinAtlas(arg_30_0, arg_30_1)
	if arg_30_0._setFlagShipForSkinAtlas ~= arg_30_1 then
		arg_30_0._setFlagShipForSkinAtlas = arg_30_1

		PlayerPrefs.SetInt("setFlagShipforskinatlas", arg_30_1 and 1 or 0)
		PlayerPrefs.Save()
	end
end

function var_0_0.GetSetFlagShipForSkinAtlas(arg_31_0)
	return arg_31_0._setFlagShipForSkinAtlas
end

function var_0_0.SetFlagRandom(arg_32_0, arg_32_1)
	if arg_32_0._setFlagRandom ~= arg_32_1 then
		arg_32_0._setFlagRandom = arg_32_1

		PlayerPrefs.SetInt("setFlagRandom", arg_32_1 and 1 or 0)
		PlayerPrefs.Save()
	end
end

function var_0_0.GetFlagRandom(arg_33_0)
	return arg_33_0._setFlagRandom
end

function var_0_0.CheckNeedUserAgreement(arg_34_0)
	if PLATFORM_CODE == PLATFORM_KR then
		return false
	elseif PLATFORM_CODE == PLATFORM_CH then
		return false
	elseif PLATFORM_CODE == PLATFORM_JP then
		return false
	else
		return arg_34_0:GetUserAgreementFlag() > arg_34_0._userAgreement
	end
end

function var_0_0.GetUserAgreementFlag(arg_35_0)
	local var_35_0 = USER_AGREEMENT_FLAG_DEFAULT

	if PLATFORM_CODE == PLATFORM_CHT then
		var_35_0 = USER_AGREEMENT_FLAG_TW
	end

	return var_35_0
end

function var_0_0.SetUserAgreement(arg_36_0)
	if arg_36_0:CheckNeedUserAgreement() then
		local var_36_0 = arg_36_0:GetUserAgreementFlag()

		PlayerPrefs.SetInt("userAgreement", var_36_0)
		PlayerPrefs.Save()

		arg_36_0._userAgreement = var_36_0
	end
end

function var_0_0.IsLive2dEnable(arg_37_0)
	return arg_37_0._ShowLive2d
end

function var_0_0.IsBGEnable(arg_38_0)
	return arg_38_0._ShowBg
end

function var_0_0.SetSelectedShipId(arg_39_0, arg_39_1)
	if arg_39_0._selectedShipId ~= arg_39_1 then
		arg_39_0._selectedShipId = arg_39_1

		PlayerPrefs.SetInt("playerShipId", arg_39_1)
		PlayerPrefs.Save()
	end
end

function var_0_0.GetSelectedShipId(arg_40_0)
	return arg_40_0._selectedShipId
end

function var_0_0.setEquipSceneIndex(arg_41_0, arg_41_1)
	arg_41_0._equipSceneIndex = arg_41_1
end

function var_0_0.getEquipSceneIndex(arg_42_0)
	return arg_42_0._equipSceneIndex
end

function var_0_0.resetEquipSceneIndex(arg_43_0)
	arg_43_0._equipSceneIndex = StoreHouseConst.WARP_TO_MATERIAL
end

function var_0_0.setActivityLayerIndex(arg_44_0, arg_44_1)
	arg_44_0._activityLayerIndex = arg_44_1
end

function var_0_0.getActivityLayerIndex(arg_45_0)
	return arg_45_0._activityLayerIndex
end

function var_0_0.resetActivityLayerIndex(arg_46_0)
	arg_46_0._activityLayerIndex = 1
end

function var_0_0.setBackyardRemind(arg_47_0)
	local var_47_0 = GetZeroTime()

	if arg_47_0._backyardFoodRemind ~= tostring(var_47_0) then
		PlayerPrefs.SetString("backyardRemind", var_47_0)
		PlayerPrefs.Save()

		arg_47_0._backyardFoodRemind = var_47_0
	end
end

function var_0_0.getBackyardRemind(arg_48_0)
	if not arg_48_0._backyardFoodRemind or arg_48_0._backyardFoodRemind == "" then
		return 0
	else
		return tonumber(arg_48_0._backyardFoodRemind)
	end
end

function var_0_0.getMaxLevelHelp(arg_49_0)
	return arg_49_0._showMaxLevelHelp
end

function var_0_0.setMaxLevelHelp(arg_50_0, arg_50_1)
	if arg_50_0._showMaxLevelHelp ~= arg_50_1 then
		arg_50_0._showMaxLevelHelp = arg_50_1

		PlayerPrefs.SetInt("maxLevelHelp", arg_50_1 and 1 or 0)
		PlayerPrefs.Save()
	end
end

function var_0_0.setStopBuildSpeedupRemind(arg_51_0)
	arg_51_0.isStopBuildSpeedupReamind = true
end

function var_0_0.getStopBuildSpeedupRemind(arg_52_0)
	return arg_52_0.isStopBuildSpeedupReamind
end

function var_0_0.checkReadHelp(arg_53_0, arg_53_1)
	if not getProxy(PlayerProxy):getData() then
		return true
	end

	if arg_53_1 == "help_backyard" then
		return true
	elseif pg.SeriesGuideMgr.GetInstance():isEnd() then
		local var_53_0 = PlayerPrefs.GetInt(arg_53_1, 0)

		return PlayerPrefs.GetInt(arg_53_1, 0) > 0
	end

	return true
end

function var_0_0.recordReadHelp(arg_54_0, arg_54_1)
	PlayerPrefs.SetInt(arg_54_1, 1)
	PlayerPrefs.Save()
end

function var_0_0.clearAllReadHelp(arg_55_0)
	PlayerPrefs.DeleteKey("tactics_lesson_system_introduce")
	PlayerPrefs.DeleteKey("help_shipinfo_equip")
	PlayerPrefs.DeleteKey("help_shipinfo_detail")
	PlayerPrefs.DeleteKey("help_shipinfo_intensify")
	PlayerPrefs.DeleteKey("help_shipinfo_upgrate")
	PlayerPrefs.DeleteKey("help_backyard")
	PlayerPrefs.DeleteKey("has_entered_class")
	PlayerPrefs.DeleteKey("help_commander_info")
	PlayerPrefs.DeleteKey("help_commander_play")
	PlayerPrefs.DeleteKey("help_commander_ability")
	PlayerPrefs.DeleteKey("loveactivity_help_tips")
end

function var_0_0.setAutoBattleTip(arg_56_0)
	local var_56_0 = GetZeroTime()

	arg_56_0._nextTipAutoBattleTime = var_56_0

	PlayerPrefs.SetInt("AutoBattleTip", var_56_0)
	PlayerPrefs.Save()
end

function var_0_0.IsShowStickInCombat(arg_57_0)
	return PlayerPrefs.GetInt("combat_ui_always_show_stick", 0) > 0
end

function var_0_0.SetShowStickInCombat(arg_58_0, arg_58_1)
	PlayerPrefs.SetInt("combat_ui_always_show_stick", arg_58_1 and 1 or 0)
	PlayerPrefs.Save()
end

function var_0_0.isTipAutoBattle(arg_59_0)
	return pg.TimeMgr.GetInstance():GetServerTime() > arg_59_0._nextTipAutoBattleTime
end

function var_0_0.setActBossExchangeTicketTip(arg_60_0, arg_60_1)
	if arg_60_0.nextTipActBossExchangeTicket == arg_60_1 then
		return
	end

	arg_60_0.nextTipActBossExchangeTicket = arg_60_1

	local var_60_0 = GetZeroTime()

	if var_60_0 > arg_60_0._nextTipActBossTime then
		arg_60_0._nextTipActBossTime = var_60_0

		PlayerPrefs.SetInt("ActBossTipLastTime", var_60_0)
	end

	PlayerPrefs.SetInt("ActBossTip", arg_60_1)
	PlayerPrefs.Save()
end

function var_0_0.isTipActBossExchangeTicket(arg_61_0)
	if pg.TimeMgr.GetInstance():GetServerTime() > arg_61_0._nextTipActBossTime then
		return nil
	end

	return arg_61_0.nextTipActBossExchangeTicket
end

function var_0_0.SetScreenRatio(arg_62_0, arg_62_1)
	if arg_62_0._screenRatio ~= arg_62_1 then
		arg_62_0._screenRatio = arg_62_1

		PlayerPrefs.SetFloat("SetScreenRatio", arg_62_1)
		PlayerPrefs.Save()
	end
end

function var_0_0.GetScreenRatio(arg_63_0)
	return arg_63_0._screenRatio
end

function var_0_0.CheckLargeScreen(arg_64_0)
	return Screen.width / Screen.height > 2
end

function var_0_0.IsShowBeatMonseterNianCurtain(arg_65_0)
	local var_65_0 = getProxy(PlayerProxy):getRawData()

	return pg.TimeMgr.GetInstance():GetServerTime() > tonumber(PlayerPrefs.GetString("HitMonsterNianLayer2020" .. var_65_0.id, "0"))
end

function var_0_0.SetBeatMonseterNianFlag(arg_66_0)
	local var_66_0 = getProxy(PlayerProxy):getRawData()

	PlayerPrefs.SetString("HitMonsterNianLayer2020" .. var_66_0.id, GetZeroTime())
	PlayerPrefs.Save()
end

function var_0_0.ShouldShowEventActHelp(arg_67_0)
	if not arg_67_0.actEventFlag then
		local var_67_0 = getProxy(PlayerProxy):getRawData().id

		arg_67_0.actEventFlag = PlayerPrefs.GetInt("event_act_help1" .. var_67_0, 0) > 0
	end

	return not arg_67_0.actEventFlag
end

function var_0_0.MarkEventActHelpFlag(arg_68_0)
	if not arg_68_0.actEventFlag then
		arg_68_0.actEventFlag = true

		local var_68_0 = getProxy(PlayerProxy):getRawData().id

		PlayerPrefs.SetInt("event_act_help1" .. var_68_0, 1)
		PlayerPrefs.Save()
	end
end

function var_0_0.SetStorySpeed(arg_69_0, arg_69_1)
	arg_69_0.storySpeed = arg_69_1

	local var_69_0

	if getProxy(PlayerProxy) then
		var_69_0 = getProxy(PlayerProxy):getRawData().id
	else
		var_69_0 = 1
	end

	PlayerPrefs.SetInt("story_speed_flag" .. var_69_0, arg_69_1)
	PlayerPrefs.Save()
end

function var_0_0.GetStorySpeed(arg_70_0)
	if not arg_70_0.storySpeed then
		local var_70_0

		if getProxy(PlayerProxy) then
			var_70_0 = getProxy(PlayerProxy):getRawData().id
		else
			var_70_0 = 1
		end

		arg_70_0.storySpeed = PlayerPrefs.GetInt("story_speed_flag" .. var_70_0, 0)
	end

	return arg_70_0.storySpeed
end

function var_0_0.GetStoryAutoPlayFlag(arg_71_0)
	return arg_71_0.storyAutoPlayCode > 0
end

function var_0_0.SetStoryAutoPlayFlag(arg_72_0, arg_72_1)
	if arg_72_0.storyAutoPlayCode ~= arg_72_1 then
		PlayerPrefs.SetInt("story_autoplay_flag", arg_72_1)
		PlayerPrefs.Save()

		arg_72_0.storyAutoPlayCode = arg_72_1
	end
end

function var_0_0.GetPaintingDownloadPrefs(arg_73_0)
	return PlayerPrefs.GetInt("Painting_Download_Prefs", 0)
end

function var_0_0.SetPaintingDownloadPrefs(arg_74_0, arg_74_1)
	PlayerPrefs.SetInt("Painting_Download_Prefs", arg_74_1)
end

function var_0_0.ShouldShipMainSceneWord(arg_75_0)
	return arg_75_0.showMainSceneWordTip
end

function var_0_0.SaveMainSceneWordFlag(arg_76_0, arg_76_1)
	if arg_76_0.showMainSceneWordTip ~= arg_76_1 then
		arg_76_0.showMainSceneWordTip = arg_76_1

		PlayerPrefs.SetInt("main_scene_word_toggle", arg_76_1 and 1 or 0)
		PlayerPrefs.Save()
	end
end

function var_0_0.RecordFrameRate(arg_77_0)
	if not arg_77_0.originalFrameRate then
		arg_77_0.originalFrameRate = Application.targetFrameRate
	end
end

function var_0_0.RestoreFrameRate(arg_78_0)
	if arg_78_0.originalFrameRate then
		Application.targetFrameRate = arg_78_0.originalFrameRate
		arg_78_0.originalFrameRate = nil
	end
end

function var_0_0.ResetTimeLimitSkinShopTip(arg_79_0)
	arg_79_0.isTipLimitSkinShop = PlayerPrefs.GetInt("tipLimitSkinShopTime_", 0) <= pg.TimeMgr.GetInstance():GetServerTime()

	if arg_79_0.isTipLimitSkinShop then
		arg_79_0.nextTipLimitSkinShopTime = GetZeroTime()
	end
end

function var_0_0.ShouldTipTimeLimitSkinShop(arg_80_0)
	return arg_80_0.isTipLimitSkinShop
end

function var_0_0.SetNextTipTimeLimitSkinShop(arg_81_0)
	if arg_81_0.isTipLimitSkinShop and arg_81_0.nextTipLimitSkinShopTime then
		PlayerPrefs.SetInt("tipLimitSkinShopTime_", arg_81_0.nextTipLimitSkinShopTime)
		PlayerPrefs.Save()

		arg_81_0.nextTipLimitSkinShopTime = nil
		arg_81_0.isTipLimitSkinShop = false
	end
end

function var_0_0.WorldBossProgressTipFlag(arg_82_0, arg_82_1)
	if arg_82_0.WorldBossProgressTipValue ~= arg_82_1 then
		arg_82_0.WorldBossProgressTipValue = arg_82_1

		PlayerPrefs.SetString("_WorldBossProgressTipFlag_", arg_82_1)
		PlayerPrefs.Save()
	end
end

function var_0_0.GetWorldBossProgressTipFlag(arg_83_0)
	if not arg_83_0.WorldBossProgressTipValue then
		local var_83_0 = pg.gameset.joint_boss_ticket.description
		local var_83_1 = var_83_0[1] + var_83_0[2]
		local var_83_2 = var_83_0[1] .. "&" .. var_83_1
		local var_83_3 = PlayerPrefs.GetString("_WorldBossProgressTipFlag_", var_83_2)

		arg_83_0.WorldBossProgressTipValue = var_83_3

		return var_83_3
	else
		return arg_83_0.WorldBossProgressTipValue
	end
end

function var_0_0.GetWorldBossProgressTipTable(arg_84_0)
	local var_84_0 = arg_84_0:GetWorldBossProgressTipFlag()

	if not var_84_0 or var_84_0 == "" then
		return {}
	end

	return string.split(var_84_0, "&")
end

function var_0_0.GetChatFlag(arg_85_0)
	if not arg_85_0.chatFlag then
		local var_85_0 = {
			ChatConst.ChannelWorld,
			ChatConst.ChannelPublic,
			ChatConst.ChannelFriend
		}

		if getProxy(GuildProxy):getRawData() then
			table.insert(var_85_0, ChatConst.ChannelGuild)
		end

		arg_85_0.chatFlag = PlayerPrefs.GetInt("chat__setting", IndexConst.Flags2Bits(var_85_0))
	end

	return arg_85_0.chatFlag
end

function var_0_0.SetChatFlag(arg_86_0, arg_86_1)
	if arg_86_0.chatFlag ~= arg_86_1 then
		arg_86_0.chatFlag = arg_86_1

		PlayerPrefs.SetInt("chat__setting", arg_86_1)
		PlayerPrefs.Save()
	end
end

function var_0_0.IsShowActivityMapSPTip()
	local var_87_0 = getProxy(PlayerProxy):getRawData()

	return pg.TimeMgr.GetInstance():GetServerTime() > PlayerPrefs.GetInt("ActivityMapSPTip" .. var_87_0.id, 0)
end

function var_0_0.SetActivityMapSPTip()
	local var_88_0 = getProxy(PlayerProxy):getRawData()

	PlayerPrefs.SetInt("ActivityMapSPTip" .. var_88_0.id, GetZeroTime())
	PlayerPrefs.Save()
end

function var_0_0.IsTipNewTheme(arg_89_0)
	local var_89_0 = pg.backyard_theme_template
	local var_89_1 = var_89_0.all[#var_89_0.all]
	local var_89_2 = var_89_0[var_89_1].ids[1]
	local var_89_3 = pg.furniture_shop_template[var_89_2]
	local var_89_4 = getProxy(PlayerProxy):getRawData().id
	local var_89_5 = PlayerPrefs.GetInt(var_89_4 .. "IsTipNewTheme" .. var_89_1, 0) == 0

	if var_89_3 and var_89_3.new == 1 and pg.TimeMgr.GetInstance():inTime(var_89_3.time) and var_89_5 then
		arg_89_0.lastThemeId = var_89_1
	else
		arg_89_0.lastThemeId = nil
	end

	return arg_89_0.lastThemeId ~= nil
end

function var_0_0.UpdateNewThemeValue(arg_90_0)
	if arg_90_0.lastThemeId then
		local var_90_0 = arg_90_0.lastThemeId
		local var_90_1 = getProxy(PlayerProxy):getRawData().id

		PlayerPrefs.SetInt(var_90_1 .. "IsTipNewTheme" .. var_90_0, 1)
		PlayerPrefs.Save()
	end
end

function var_0_0.GetNewGemFurnitureLocalCache(arg_91_0)
	if not arg_91_0.cacheGemFuruitures then
		arg_91_0.cacheGemFuruitures = {}

		local var_91_0 = getProxy(PlayerProxy):getRawData().id
		local var_91_1 = PlayerPrefs.GetString(var_91_0 .. "IsTipNewGenFurniture")

		if var_91_1 ~= "" then
			local var_91_2 = string.split(var_91_1, "#")

			for iter_91_0, iter_91_1 in ipairs(var_91_2) do
				arg_91_0.cacheGemFuruitures[tonumber(iter_91_1)] = true
			end
		end
	end

	return arg_91_0.cacheGemFuruitures
end

function var_0_0.IsTipNewGemFurniture(arg_92_0)
	local var_92_0 = arg_92_0:GetNewGemFurnitureLocalCache()
	local var_92_1 = getProxy(DormProxy):GetTag7Furnitures()

	if _.any(var_92_1, function(arg_93_0)
		return pg.furniture_shop_template[arg_93_0].new == 1 and not var_92_0[arg_93_0]
	end) then
		arg_92_0.newGemFurniture = var_92_1
	else
		arg_92_0.newGemFurniture = nil
	end

	return arg_92_0.newGemFurniture ~= nil
end

function var_0_0.UpdateNewGemFurnitureValue(arg_94_0)
	if arg_94_0.newGemFurniture then
		for iter_94_0, iter_94_1 in pairs(arg_94_0.newGemFurniture) do
			arg_94_0.cacheGemFuruitures[iter_94_1] = true
		end

		local var_94_0 = table.concat(arg_94_0.newGemFurniture, "#")
		local var_94_1 = getProxy(PlayerProxy):getRawData().id

		PlayerPrefs.SetString(var_94_1 .. "IsTipNewGenFurniture", var_94_0)
		PlayerPrefs.Save()
	end
end

function var_0_0.GetRandomFlagShipList(arg_95_0)
	if arg_95_0.randomFlagShipList then
		return arg_95_0.randomFlagShipList
	end

	local var_95_0 = getProxy(PlayerProxy):getRawData().id
	local var_95_1 = PlayerPrefs.GetString("RandomFlagShipList" .. var_95_0, "")

	if var_95_1 == "" then
		arg_95_0.randomFlagShipList = {}
	else
		arg_95_0.randomFlagShipList = string.split(var_95_1, "#")
	end

	return arg_95_0.randomFlagShipList
end

function var_0_0.IsRandomFlagShip(arg_96_0, arg_96_1)
	if not arg_96_0.randomFlagShipMap then
		arg_96_0.randomFlagShipMap = {}

		for iter_96_0, iter_96_1 in ipairs(arg_96_0:GetRandomFlagShipList()) do
			arg_96_0.randomFlagShipMap[iter_96_1] = true
		end
	end

	return arg_96_0.randomFlagShipMap[arg_96_1] == true
end

function var_0_0.IsOpenRandomFlagShip(arg_97_0)
	local var_97_0 = arg_97_0:GetRandomFlagShipList()
	local var_97_1 = getProxy(BayProxy)

	return #var_97_0 > 0 and _.any(var_97_0, function(arg_98_0)
		local var_98_0, var_98_1 = ShipPhantom.UnpackMark(arg_98_0)

		return var_97_1:RawGetShipById(var_98_0) ~= nil
	end)
end

function var_0_0.UpdateRandomFlagShipList(arg_99_0, arg_99_1)
	arg_99_0.randomFlagShipMap = nil
	arg_99_0.randomFlagShipList = arg_99_1

	for iter_99_0, iter_99_1 in ipairs(arg_99_1) do
		local var_99_0 = getProxy(BayProxy):GetShipPhantom(iter_99_1)

		if var_99_0 and var_99_0.phantomId > 0 then
			pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildPhantom(var_99_0:getSkinId()))
		end
	end

	local var_99_1 = table.concat(arg_99_1, "#")
	local var_99_2 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetString("RandomFlagShipList" .. var_99_2, var_99_1)
	PlayerPrefs.Save()
end

function var_0_0.GetPrevRandomFlagShipTime(arg_100_0)
	if arg_100_0.prevRandomFlagShipTime then
		return arg_100_0.prevRandomFlagShipTime
	end

	local var_100_0 = getProxy(PlayerProxy):getRawData().id

	arg_100_0.prevRandomFlagShipTime = PlayerPrefs.GetInt("RandomFlagShipTime" .. var_100_0, 0)

	return arg_100_0.prevRandomFlagShipTime
end

function var_0_0.SetPrevRandomFlagShipTime(arg_101_0, arg_101_1)
	if arg_101_0.prevRandomFlagShipTime == arg_101_1 then
		return
	end

	arg_101_0.prevRandomFlagShipTime = arg_101_1

	local var_101_0 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetInt("RandomFlagShipTime" .. var_101_0, arg_101_1)
	PlayerPrefs.Save()
end

function var_0_0.GetFlagShipDisplayMode(arg_102_0)
	if not arg_102_0.flagShipDisplayMode then
		local var_102_0 = getProxy(PlayerProxy):getRawData().id

		arg_102_0.flagShipDisplayMode = PlayerPrefs.GetInt("flag-ship-display-mode" .. var_102_0, FlAG_SHIP_DISPLAY_ALL)
	end

	return arg_102_0.flagShipDisplayMode
end

function var_0_0.SetFlagShipDisplayMode(arg_103_0, arg_103_1)
	if arg_103_0.flagShipDisplayMode ~= arg_103_1 then
		arg_103_0.flagShipDisplayMode = arg_103_1

		local var_103_0 = getProxy(PlayerProxy):getRawData().id

		PlayerPrefs.SetInt("flag-ship-display-mode" .. var_103_0, arg_103_1)
		PlayerPrefs.Save()

		if arg_103_1 == FlAG_SHIP_DISPLAY_ONLY_EDUCATECHAR then
			arg_103_0:SetFlagCgShipDisplayMode(FlAG_SHIP_DISPLAY_NO_CG)
		end

		if arg_103_1 == FlAG_SHIP_DISPLAY_ALL and arg_103_0:GetFlagCgShipDisplayMode() == FlAG_SHIP_DISPLAY_ONLY_CG then
			arg_103_0:SetFlagCgShipDisplayMode(FlAG_SHIP_DISPLAY_ALL_CG)
		end
	end
end

function var_0_0.SetFlagCgShipDisplayMode(arg_104_0, arg_104_1)
	if arg_104_0.flagCgShipDisplayMode ~= arg_104_1 then
		arg_104_0.flagCgShipDisplayMode = arg_104_1

		local var_104_0 = getProxy(PlayerProxy):getRawData().id

		PlayerPrefs.SetInt("flag-cg-ship-display-mode" .. var_104_0, arg_104_1)
		PlayerPrefs.Save()

		if arg_104_1 == FlAG_SHIP_DISPLAY_ONLY_CG then
			arg_104_0:SetFlagShipDisplayMode(FlAG_SHIP_DISPLAY_NO_EDUCATECHAR)
		end

		if arg_104_1 == FlAG_SHIP_DISPLAY_ALL_CG and arg_104_0:GetFlagShipDisplayMode() == FlAG_SHIP_DISPLAY_ONLY_EDUCATECHAR then
			arg_104_0:SetFlagShipDisplayMode(FlAG_SHIP_DISPLAY_ALL)
		end
	end
end

function var_0_0.GetFlagCgShipDisplayMode(arg_105_0)
	if not arg_105_0.flagCgShipDisplayMode then
		local var_105_0 = getProxy(PlayerProxy):getRawData().id

		arg_105_0.flagCgShipDisplayMode = PlayerPrefs.GetInt("flag-cg-ship-display-mode" .. var_105_0, FlAG_SHIP_DISPLAY_ALL_CG)
	end

	return arg_105_0.flagCgShipDisplayMode
end

function var_0_0.RecordContinuousOperationAutoSubStatus(arg_106_0, arg_106_1)
	if arg_106_1 then
		return
	end

	local var_106_0 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetInt("AutoBotCOFlag" .. var_106_0, 1)
	PlayerPrefs.Save()
end

function var_0_0.ResetContinuousOperationAutoSub(arg_107_0)
	local var_107_0 = getProxy(PlayerProxy):getRawData().id

	if PlayerPrefs.GetInt("AutoBotCOFlag" .. var_107_0, 0) == 0 then
		return
	end

	pg.m02:sendNotification(GAME.AUTO_SUB, {
		isActiveSub = true,
		system = SYSTEM_ACT_BOSS
	})
	PlayerPrefs.SetInt("AutoBotCOFlag" .. var_107_0, 0)
	PlayerPrefs.Save()
end

function var_0_0.SetWorkbenchDailyTip(arg_108_0)
	local var_108_0 = getProxy(PlayerProxy):getRawData().id
	local var_108_1 = GetZeroTime()

	PlayerPrefs.SetInt("WorkbenchDailyTip" .. var_108_0, var_108_1)
	PlayerPrefs.Save()
end

function var_0_0.IsTipWorkbenchDaily(arg_109_0)
	local var_109_0 = getProxy(PlayerProxy):getRawData().id

	return pg.TimeMgr.GetInstance():GetServerTime() > PlayerPrefs.GetInt("WorkbenchDailyTip" .. var_109_0, 0)
end

function var_0_0.IsDisplayResultPainting(arg_110_0)
	local var_110_0 = PlayerPrefs.HasKey(BATTLERESULT_SKIP_DISPAY_PAINTING)
	local var_110_1 = false

	if var_110_0 then
		var_110_1 = PlayerPrefs.GetInt(BATTLERESULT_SKIP_DISPAY_PAINTING) <= 0

		PlayerPrefs.DeleteKey(BATTLERESULT_SKIP_DISPAY_PAINTING)
		PlayerPrefs.SetInt(BATTLERESULT_DISPAY_PAINTING, var_110_1 and 1 or 0)
		PlayerPrefs.Save()
	else
		var_110_1 = PlayerPrefs.GetInt(BATTLERESULT_DISPAY_PAINTING, 0) >= 1
	end

	return var_110_1
end

function var_0_0.IsDisplayCommanderCatCustomName(arg_111_0)
	if not arg_111_0.customFlag then
		local var_111_0 = getProxy(PlayerProxy):getRawData().id

		arg_111_0.customFlag = PlayerPrefs.GetInt("DisplayCommanderCatCustomName" .. var_111_0, 0) == 0
	end

	return arg_111_0.customFlag
end

function var_0_0.SetDisplayCommanderCatCustomName(arg_112_0, arg_112_1)
	if arg_112_1 == arg_112_0.customFlag then
		return
	end

	arg_112_0.customFlag = arg_112_1

	local var_112_0 = arg_112_0.customFlag and 0 or 1
	local var_112_1 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetInt("DisplayCommanderCatCustomName" .. var_112_1, var_112_0)
	PlayerPrefs.Save()
end

function var_0_0.GetCommanderQuicklyToolRarityConfig(arg_113_0)
	if not arg_113_0.quicklyToolRarityConfig then
		local var_113_0 = getProxy(PlayerProxy):getRawData().id
		local var_113_1 = PlayerPrefs.GetString("CommanderQuicklyToolRarityConfig" .. var_113_0, "1#1#1")
		local var_113_2 = string.split(var_113_1, "#")

		arg_113_0.quicklyToolRarityConfig = _.map(var_113_2, function(arg_114_0)
			return tonumber(arg_114_0) == 1
		end)
	end

	return arg_113_0.quicklyToolRarityConfig
end

function var_0_0.SaveCommanderQuicklyToolRarityConfig(arg_115_0, arg_115_1)
	local var_115_0 = false

	for iter_115_0, iter_115_1 in ipairs(arg_115_0.quicklyToolRarityConfig) do
		if arg_115_1[iter_115_0] ~= iter_115_1 then
			var_115_0 = true

			break
		end
	end

	if var_115_0 then
		arg_115_0.quicklyToolRarityConfig = arg_115_1

		local var_115_1 = _.map(arg_115_0.quicklyToolRarityConfig, function(arg_116_0)
			return arg_116_0 and "1" or "0"
		end)
		local var_115_2 = table.concat(var_115_1, "#")
		local var_115_3 = getProxy(PlayerProxy):getRawData().id

		PlayerPrefs.SetString("CommanderQuicklyToolRarityConfig" .. var_115_3, var_115_2)
		PlayerPrefs.Save()
	end
end

function var_0_0.GetCommanderLockFlagRarityConfig(arg_117_0)
	if not arg_117_0.lockFlagRarityConfig then
		local var_117_0 = getProxy(PlayerProxy):getRawData().id
		local var_117_1 = PlayerPrefs.GetString("CommanderLockFlagRarityConfig_" .. var_117_0, "1#0#0")
		local var_117_2 = string.split(var_117_1, "#")

		arg_117_0.lockFlagRarityConfig = _.map(var_117_2, function(arg_118_0)
			return tonumber(arg_118_0) == 1
		end)
	end

	return arg_117_0.lockFlagRarityConfig
end

function var_0_0.SaveCommanderLockFlagRarityConfig(arg_119_0, arg_119_1)
	local var_119_0 = false

	for iter_119_0, iter_119_1 in ipairs(arg_119_0.lockFlagRarityConfig) do
		if arg_119_1[iter_119_0] ~= iter_119_1 then
			var_119_0 = true

			break
		end
	end

	if var_119_0 then
		arg_119_0.lockFlagRarityConfig = arg_119_1

		local var_119_1 = _.map(arg_119_0.lockFlagRarityConfig, function(arg_120_0)
			return arg_120_0 and "1" or "0"
		end)
		local var_119_2 = table.concat(var_119_1, "#")
		local var_119_3 = getProxy(PlayerProxy):getRawData().id

		PlayerPrefs.SetString("CommanderLockFlagRarityConfig_" .. var_119_3, var_119_2)
		PlayerPrefs.Save()
	end
end

function var_0_0.GetCommanderLockFlagTalentConfig(arg_121_0)
	if not arg_121_0.lockFlagTalentConfig then
		local var_121_0 = getProxy(PlayerProxy):getRawData().id
		local var_121_1 = PlayerPrefs.GetString("CommanderLockFlagTalentConfig" .. var_121_0, "")
		local var_121_2 = {}

		if var_121_1 == "" then
			for iter_121_0, iter_121_1 in ipairs(CommanderCatUtil.GetAllTalentNames()) do
				var_121_2[iter_121_1.id] = true
			end
		else
			for iter_121_2, iter_121_3 in ipairs(string.split(var_121_1, "#")) do
				local var_121_3 = string.split(iter_121_3, "*")

				if #var_121_3 == 2 then
					var_121_2[tonumber(var_121_3[1])] = tonumber(var_121_3[2]) == 1
				end
			end
		end

		arg_121_0.lockFlagTalentConfig = var_121_2
	end

	return arg_121_0.lockFlagTalentConfig
end

function var_0_0.SaveCommanderLockFlagTalentConfig(arg_122_0, arg_122_1)
	arg_122_0.lockFlagTalentConfig = arg_122_1

	local var_122_0 = {}

	for iter_122_0, iter_122_1 in pairs(arg_122_1) do
		table.insert(var_122_0, iter_122_0 .. "*" .. (iter_122_1 and "1" or "0"))
	end

	local var_122_1 = table.concat(var_122_0, "#")
	local var_122_2 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetString("CommanderLockFlagTalentConfig" .. var_122_2, var_122_1)
	PlayerPrefs.Save()
end

function var_0_0.GetMainPaintingVariantFlag(arg_123_0, arg_123_1)
	if not arg_123_0.mainPaintingVariantFlag then
		arg_123_0.mainPaintingVariantFlag = {}
	end

	if not arg_123_0.mainPaintingVariantFlag[arg_123_1] then
		local var_123_0 = getProxy(PlayerProxy):getRawData().id
		local var_123_1 = PlayerPrefs.GetInt(arg_123_1 .. "_mainMeshImagePainting_ex_" .. var_123_0, 0)

		arg_123_0.mainPaintingVariantFlag[arg_123_1] = var_123_1
	end

	return arg_123_0.mainPaintingVariantFlag[arg_123_1]
end

function var_0_0.SwitchMainPaintingVariantFlag(arg_124_0, arg_124_1)
	local var_124_0 = 1 - arg_124_0:GetMainPaintingVariantFlag(arg_124_1)

	arg_124_0.mainPaintingVariantFlag[arg_124_1] = var_124_0

	local var_124_1 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetInt(arg_124_1 .. "_mainMeshImagePainting_ex_" .. var_124_1, var_124_0)
	PlayerPrefs.Save()
end

function var_0_0.IsTipDay(arg_125_0, arg_125_1, arg_125_2, arg_125_3)
	local var_125_0 = getProxy(PlayerProxy):getRawData().id

	return PlayerPrefs.GetInt(var_125_0 .. "educate_char_" .. arg_125_1 .. arg_125_2 .. arg_125_3, 0) == 1
end

function var_0_0.RecordTipDay(arg_126_0, arg_126_1, arg_126_2, arg_126_3)
	local var_126_0 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetInt(var_126_0 .. "educate_char_" .. arg_126_1 .. arg_126_2 .. arg_126_3, 1)
	PlayerPrefs.Save()
end

function var_0_0.UpdateEducateCharTip(arg_127_0, arg_127_1)
	local var_127_0 = getProxy(PlayerProxy):getRawData().id
	local var_127_1 = NewEducateHelper.GetAllUnlockSecretaryIds()
	local var_127_2 = {}

	for iter_127_0, iter_127_1 in ipairs(arg_127_1 or {}) do
		var_127_2[iter_127_1] = true
	end

	for iter_127_2, iter_127_3 in ipairs(var_127_1 or {}) do
		local var_127_3 = var_127_0 .. "educate_char_tip" .. iter_127_3

		if var_127_2[iter_127_3] ~= true then
			PlayerPrefs.SetInt(var_127_3, 1)
			PlayerPrefs.Save()
		end
	end

	arg_127_0:RefillEducateCharTipList()
end

function var_0_0.RefillEducateCharTipList(arg_128_0)
	local var_128_0 = getProxy(PlayerProxy):getRawData().id

	arg_128_0.educateCharTipList = {}

	if LOCK_EDUCATE_SYSTEM then
		return
	end

	local var_128_1 = NewEducateHelper.GetAllUnlockSecretaryIds()

	for iter_128_0, iter_128_1 in ipairs(var_128_1 or {}) do
		if PlayerPrefs.GetInt(var_128_0 .. "educate_char_tip" .. iter_128_1, 0) == 1 then
			table.insert(arg_128_0.educateCharTipList, iter_128_1)
		end
	end
end

function var_0_0.ShouldEducateCharTip(arg_129_0)
	if NewEducateHelper.GetEducateCharSlotMaxCnt() == 0 then
		return false
	end

	if not arg_129_0.educateCharTipList or #arg_129_0.educateCharTipList == 0 then
		arg_129_0:RefillEducateCharTipList()
	end

	return _.any(arg_129_0.educateCharTipList, function(arg_130_0)
		return NewEducateHelper.IsUnlockDefaultShip(arg_130_0)
	end)
end

function var_0_0._ShouldEducateCharTip(arg_131_0, arg_131_1)
	if not arg_131_0.educateCharTipList or #arg_131_0.educateCharTipList == 0 then
		arg_131_0:RefillEducateCharTipList()
	end

	if table.contains(arg_131_0.educateCharTipList, arg_131_1) and NewEducateHelper.IsUnlockDefaultShip(arg_131_1) then
		return true
	end

	return false
end

function var_0_0.ClearEducateCharTip(arg_132_0, arg_132_1)
	if not arg_132_0:_ShouldEducateCharTip(arg_132_1) then
		return false
	end

	table.removebyvalue(arg_132_0.educateCharTipList, arg_132_1)

	local var_132_0 = getProxy(PlayerProxy):getRawData().id .. "educate_char_tip" .. arg_132_1

	if PlayerPrefs.HasKey(var_132_0) then
		PlayerPrefs.DeleteKey(var_132_0)
		PlayerPrefs.Save()
	end

	pg.m02:sendNotification(GAME.CLEAR_EDUCATE_TIP, {
		id = arg_132_1
	})

	return true
end

function var_0_0.GetMainSceneThemeStyle(arg_133_0)
	if PlayerPrefs.GetInt(USAGE_NEW_MAINUI, 1) == 1 then
		return NewMainScene.THEME_MELLOW
	else
		return NewMainScene.THEME_CLASSIC
	end
end

function var_0_0.IsMellowStyle(arg_134_0)
	local var_134_0 = arg_134_0:GetMainSceneThemeStyle()

	return NewMainScene.THEME_MELLOW == var_134_0
end

function var_0_0.GetMainSceneScreenSleepTime(arg_135_0)
	if pg.NewGuideMgr.GetInstance():IsBusy() then
		return SleepTimeout.SystemSetting
	end

	local var_135_0 = pg.settings_other_template[20]

	if PlayerPrefs.GetInt(_G[var_135_0.name], var_135_0.default) == 1 then
		return SleepTimeout.NeverSleep
	else
		return SleepTimeout.SystemSetting
	end
end

function var_0_0.ShowL2dResetInMainScene(arg_136_0)
	local var_136_0 = pg.settings_other_template[21]

	return PlayerPrefs.GetInt(_G[var_136_0.name], var_136_0.default) == 1
end

function var_0_0.GetRecommendLowEnerySkipEnable(arg_137_0)
	local var_137_0 = pg.settings_other_template[25]

	return PlayerPrefs.GetInt(_G[var_137_0.name], var_137_0.default) == 1
end

local var_0_1 = "ISLAND_REST_EVENT"

function var_0_0.ShouldTipIslandRestEvet(arg_138_0)
	local var_138_0 = getProxy(PlayerProxy):getRawData().id

	return PlayerPrefs.GetInt(var_0_1 .. var_138_0, 0) < pg.TimeMgr.GetInstance():GetServerTime()
end

function var_0_0.RecordIslandRestEvet(arg_139_0)
	local var_139_0 = GetZeroTime()
	local var_139_1 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetInt(var_0_1 .. var_139_1, var_139_0)
	PlayerPrefs.Save()
end

local var_0_2 = "NPC_FLAG_SHIP_EVENT"

function var_0_0.SetNpcFlagShipRecord(arg_140_0, arg_140_1)
	local var_140_0 = _.select(arg_140_1, function(arg_141_0)
		local var_141_0 = getProxy(BayProxy):RawGetShipById(arg_141_0)

		return var_141_0 and var_141_0:isActivityNpc()
	end)
	local var_140_1 = _.map(var_140_0, function(arg_142_0)
		local var_142_0 = getProxy(BayProxy):RawGetShipById(arg_142_0)

		return arg_142_0 .. "@" .. var_142_0.configId
	end)
	local var_140_2 = ""

	if #var_140_1 > 0 then
		var_140_2 = table.concat(var_140_1, "#")
	end

	local var_140_3 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetString(var_0_2 .. var_140_3, var_140_2)
	PlayerPrefs.SetInt("_" .. var_0_2 .. var_140_3, #arg_140_1)
	PlayerPrefs.Save()
end

function var_0_0.GetNpcFlagShipRecord(arg_143_0)
	local var_143_0 = getProxy(PlayerProxy):getRawData().id
	local var_143_1 = PlayerPrefs.GetString(var_0_2 .. var_143_0, "")
	local var_143_2 = PlayerPrefs.GetInt("_" .. var_0_2 .. var_143_0, 0)
	local var_143_3 = string.split(var_143_1, "#")
	local var_143_4 = {}

	for iter_143_0, iter_143_1 in ipairs(var_143_3) do
		if iter_143_1 and iter_143_1 ~= "" then
			local var_143_5 = string.split(iter_143_1, "@")

			if #var_143_5 == 2 and tonumber(var_143_5[1]) and tonumber(var_143_5[2]) then
				table.insert(var_143_4, {
					tonumber(var_143_5[1]),
					tonumber(var_143_5[2])
				})
			end
		end
	end

	return var_143_4, var_143_2
end

function var_0_0.Reset(arg_144_0)
	arg_144_0:resetEquipSceneIndex()
	arg_144_0:resetActivityLayerIndex()

	arg_144_0.isStopBuildSpeedupReamind = false

	arg_144_0:RestoreFrameRate()

	arg_144_0.randomFlagShipList = nil
	arg_144_0.prevRandomFlagShipTime = nil
	arg_144_0.randomFlagShipMap = nil
	arg_144_0.educateCharTipList = {}
end

function var_0_0.IsExchangeCodeActive()
	return getGameset("exchangecode_ios_on")[1] == 1
end

return var_0_0
