local var_0_0 = class("CarWashScene", import("view.dorm3d.Core.Dorm3dBaseScene"))

function var_0_0.getUIName(arg_1_0)
	return "Dorm3dCarWashUI"
end

function var_0_0.getResource(arg_2_0)
	local var_2_0 = var_0_0.super.getResource(arg_2_0)

	for iter_2_0, iter_2_1 in ipairs(Dorm3dHxHelper.GetMaterialResources(arg_2_0.contextData.groupId)) do
		table.insert(var_2_0, iter_2_1)
	end

	return var_2_0
end

function var_0_0.forceGC(arg_3_0)
	return true
end

function var_0_0.GetDefaultSystemClasses()
	return CarWashConst.GetDefaultSystemClasses()
end

function var_0_0.loadingQueue(arg_5_0)
	return function(arg_6_0)
		pg.SceneAnimMgr.GetInstance():Dorm3DSceneChange(function(arg_7_0)
			return arg_6_0(arg_7_0)
		end)
	end
end

function var_0_0.preload(arg_8_0, arg_8_1)
	arg_8_0.dormLoader = Dorm3dLoader.New(arg_8_0)
	arg_8_0.sceneInfo = {
		{
			name = "map_carwash_01",
			path = "dorm3d/scenesres/scenes/carwash/map_carwash_01_scene"
		},
		{
			name = "carwash_gameplay",
			path = "dorm3d/scenesres/scenes/carwash/carwash_gameplay_scene"
		}
	}
	arg_8_0.hxHelper = Dorm3dHxHelper.New()

	seriesAsync({
		function(arg_9_0)
			arg_8_0.hxHelper:LoadMaterials(arg_8_0.dormLoader, arg_8_0.contextData.groupId, arg_9_0)
		end,
		function(arg_10_0)
			SceneOpMgr.Inst:LoadSceneAsync(arg_8_0.sceneInfo[1].path, arg_8_0.sceneInfo[1].name, LoadSceneMode.Additive, function(arg_11_0, arg_11_1)
				SceneManager.SetActiveScene(arg_11_0)
				arg_10_0()
			end)
		end,
		function(arg_12_0)
			SceneOpMgr.Inst:LoadSceneAsync(arg_8_0.sceneInfo[2].path, arg_8_0.sceneInfo[2].name, LoadSceneMode.Additive, function(arg_13_0, arg_13_1)
				arg_12_0()
			end)
		end,
		function(arg_14_0)
			local var_14_0 = pg.dorm3d_carwash[arg_8_0.contextData.groupId].character_prefab

			arg_8_0.dormLoader:GetPrefab(var_14_0, "", true, function(arg_15_0)
				arg_8_0.ladyGO = arg_15_0

				arg_14_0()
			end)
		end,
		function(arg_16_0)
			arg_8_0.extraProps = {}

			local var_16_0 = arg_8_0:CollectExtraPropABPaths()

			if #var_16_0 == 0 then
				arg_16_0()

				return
			end

			local var_16_1 = underscore.map(var_16_0, function(arg_17_0)
				return function(arg_18_0)
					arg_8_0.dormLoader:GetPrefab(arg_17_0, "", true, function(arg_19_0)
						setActive(arg_19_0, false)

						local var_19_0 = arg_19_0:GetComponent(typeof(Animator)) or arg_19_0:GetComponentInChildren(typeof(Animator), true)

						assert(var_19_0, "CarWash extra prop Animator not found: " .. tostring(arg_17_0))

						arg_8_0.extraProps[arg_17_0] = {
							ab = arg_17_0,
							go = arg_19_0,
							tf = arg_19_0.transform,
							animator = var_19_0
						}

						arg_18_0()
					end)
				end
			end)

			parallelAsync(var_16_1, arg_16_0)
		end
	}, arg_8_1)
end

function var_0_0.CollectExtraPropABPaths(arg_20_0)
	local var_20_0 = pg.dorm3d_carwash[arg_20_0.contextData.groupId]
	local var_20_1 = {}
	local var_20_2 = {}

	local function var_20_3(arg_21_0)
		if type(arg_21_0) ~= "table" or not arg_21_0[1] or arg_21_0[1] == "" then
			return
		end

		local var_21_0 = arg_21_0[1]

		if not var_20_2[var_21_0] then
			var_20_2[var_21_0] = true

			table.insert(var_20_1, var_21_0)
		end
	end

	local var_20_4 = {}

	for iter_20_0, iter_20_1 in ipairs(var_20_0.pos or {}) do
		table.insert(var_20_4, iter_20_1)
	end

	if var_20_0.pos_phase2 and var_20_0.pos_phase2 ~= 0 then
		table.insert(var_20_4, var_20_0.pos_phase2)
	end

	for iter_20_2, iter_20_3 in ipairs(var_20_4) do
		local var_20_5 = pg.dorm3d_carwash_pos[iter_20_3]

		if var_20_5 then
			var_20_3(var_20_5.extra_item)

			for iter_20_4, iter_20_5 in ipairs(var_20_5.fury_anim or {}) do
				local var_20_6 = pg.dorm3d_carwash_animation[iter_20_5]

				if var_20_6 then
					var_20_3(var_20_6.extra_item)
				end
			end
		end
	end

	return var_20_1
end

function var_0_0.willExit(arg_22_0)
	var_0_0.super.willExit(arg_22_0)

	if arg_22_0.updateHandler then
		UpdateBeat:RemoveListener(arg_22_0.updateHandler)

		arg_22_0.updateHandler = nil
	end

	arg_22_0.dormLoader:Dispose()

	arg_22_0.hxHelper = nil

	local var_22_0 = underscore.map(arg_22_0.sceneInfo, function(arg_23_0)
		return function(arg_24_0)
			SceneOpMgr.Inst:UnloadSceneAsync(arg_23_0.path, arg_23_0.name, arg_24_0)
		end
	end)

	seriesAsync(var_22_0, function()
		return
	end)
end

function var_0_0.init(arg_26_0)
	arg_26_0:InitSceneRefs()
	arg_26_0:InitExtraSystem({
		CarWashGameFlowSystem
	})
	arg_26_0:InitPage()
	arg_26_0:InitExtraSystem(CarWashConst.GetGameplaySystemClasses())
	arg_26_0:InitHX()
end

function var_0_0.InitHX(arg_27_0)
	arg_27_0.holyLightRoot = arg_27_0._tf:Find("HolyLightRoot")

	arg_27_0.hxHelper:Apply(arg_27_0.ladyGO.transform)
	Dorm3dHxHelper.HideCharacterPart(arg_27_0.ladyGO.transform, nil, true)
	Dorm3dHxHelper.ShowHolyLight({
		arg_27_0.ladyGO.transform
	}, arg_27_0.holyLightRoot, true)
end

function var_0_0.InitPage(arg_28_0)
	arg_28_0.mainPage = CarWashMainPage.New(arg_28_0._tf, arg_28_0.event, arg_28_0.contextData)
	arg_28_0.gamePage = CarWashGamePage.New(arg_28_0._tf:Find("game"), arg_28_0.event, arg_28_0.contextData)
	arg_28_0.phase2Page = CarWashPhase2Page.New(arg_28_0._tf:Find("phase2"), arg_28_0.event, arg_28_0.contextData)
	arg_28_0.endPage = CarWashEndPage.New(arg_28_0._tf:Find("end"), arg_28_0.event, arg_28_0.contextData)
end

function var_0_0.InitSceneRefs(arg_29_0)
	setActive(GameObject.Find("Camera"), false)

	arg_29_0.mainCameraGO = GameObject.Find("BackYardMainCamera")
	arg_29_0.mainCameraTF = arg_29_0.mainCameraGO.transform
	arg_29_0.mainCamera = arg_29_0.mainCameraGO:GetComponent(typeof(Camera))
	arg_29_0.cameraRoot = GameObject.Find("CM Cameras").transform
	arg_29_0.raycastCamera = arg_29_0.mainCameraTF:Find("CameraForRaycast"):GetComponent(typeof(Camera))
	arg_29_0.sceneRaycaster = arg_29_0.raycastCamera:GetComponent(typeof(UnityEngine.EventSystems.PhysicsRaycaster))
end

function var_0_0.didEnter(arg_30_0)
	arg_30_0:emit(CarWashGameFlowSystem.START_GAME, function()
		arg_30_0:StartUpdate()
	end)
end

function var_0_0.StartUpdate(arg_32_0)
	if arg_32_0.updateHandler then
		return
	end

	arg_32_0.updateHandler = UpdateBeat:CreateListener(function()
		xpcall(function()
			arg_32_0:Update()
		end, function(...)
			errorMsg(debug.traceback(...))
		end)
	end)

	UpdateBeat:AddListener(arg_32_0.updateHandler)
end

function var_0_0.Update(arg_36_0)
	if arg_36_0.exited then
		return
	end

	if arg_36_0.systemManager then
		arg_36_0.systemManager:Update(Time.deltaTime)
	end
end

return var_0_0
