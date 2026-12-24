local var_0_0 = class("BaseSystem")

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2)
	arg_1_0.event = arg_1_1
	arg_1_0.scene = arg_1_2
	arg_1_0.context = arg_1_0:WrapContext(arg_1_2)
	arg_1_0.bindings = {}
	arg_1_0.isInitialized = false
end

function var_0_0.WrapContext(arg_2_0, arg_2_1)
	return {
		GetModelRoot = function()
			return arg_2_1:GetModelRoot()
		end,
		GetCurrentLadyEnv = function()
			return arg_2_1:GetCurrentLadyEnv()
		end,
		GetLadyBaseZone = function(arg_5_0)
			return arg_2_1:GetLadyBaseZone(arg_5_0)
		end,
		GetSceneItem = function(arg_6_0)
			return arg_2_1:GetSceneItem(arg_6_0)
		end,
		GetFurnitureSlotRoot = function()
			return arg_2_1.slotRoot
		end,
		GetZoneByName = function(arg_8_0)
			return arg_2_1:GetZoneByName(arg_8_0)
		end,
		GetIKPointByName = function(arg_9_0)
			return arg_2_1:GetIKPointByName(arg_9_0)
		end,
		GetLoader = function()
			return arg_2_1.dormLoader
		end,
		MoveObjectToBaseScene = function(arg_11_0)
			arg_2_1:MoveObjectToBaseScene(arg_11_0)
		end,
		GetRoom = function()
			return arg_2_1.room
		end,
		GetTimeIndex = function()
			return arg_2_1.contextData and arg_2_1.contextData.timeIndex
		end,
		CheckSceneItemActive = function(arg_14_0)
			if arg_2_1.CheckSceneItemActive then
				return arg_2_1:CheckSceneItemActive(arg_14_0)
			end

			return true
		end,
		IsModeInHidePending = function(arg_15_0)
			if arg_2_1.IsModeInHidePending then
				return arg_2_1:IsModeInHidePending(arg_15_0)
			end

			return false
		end,
		GetIsInFurnitureSelect = function()
			return arg_2_1.isInFurnitureSelect
		end,
		GetSceneRaycaster = function()
			return arg_2_1.sceneRaycaster
		end,
		GetPlayer = function()
			return arg_2_1.player
		end,
		GetLadyDict = function()
			return arg_2_1.ladyDict
		end,
		GetSkinDict = function()
			return arg_2_1.skinDict
		end,
		GetMainCameraTF = function()
			return arg_2_1.mainCameraTF
		end,
		GetPosConfigRoot = function()
			return arg_2_1.posConfigRoot
		end,
		GetCameraRoot = function()
			return arg_2_1.cameraRoot
		end,
		GetApartment = function()
			return arg_2_1.apartment
		end,
		GetUIState = function()
			return arg_2_1.uiState
		end,
		GetCamBrain = function()
			return arg_2_1.camBrain
		end,
		GetCameras = function()
			return arg_2_1.cameras
		end,
		GetRaycastCamera = function()
			return arg_2_1.raycastCamera
		end,
		GetNowTimelinePlayer = function()
			return arg_2_1.nowTimelinePlayer
		end,
		_raw = arg_2_1
	}
end

function var_0_0.Init(arg_30_0)
	if arg_30_0.isInitialized then
		warning(arg_30_0.__cname .. " already initialized")

		return
	end

	arg_30_0.isInitialized = true

	arg_30_0:OnInit()
	arg_30_0:RegisterEvents()
end

function var_0_0.OnInit(arg_31_0)
	return
end

function var_0_0.RegisterEvents(arg_32_0)
	return
end

function var_0_0.Emit(arg_33_0, arg_33_1, ...)
	arg_33_0.event:emit(arg_33_1, ...)
end

function var_0_0.Bind(arg_34_0, arg_34_1, arg_34_2)
	arg_34_0.bindings[arg_34_1] = arg_34_0.bindings[arg_34_1] or {}

	table.insert(arg_34_0.bindings[arg_34_1], arg_34_2)
	arg_34_0.event:connect(arg_34_1, arg_34_2)
end

function var_0_0.Unbind(arg_35_0, arg_35_1)
	local var_35_0 = arg_35_0.bindings[arg_35_1]

	if not var_35_0 then
		return
	end

	for iter_35_0, iter_35_1 in ipairs(var_35_0) do
		arg_35_0.event:disconnect(arg_35_1, iter_35_1)
	end

	arg_35_0.bindings[arg_35_1] = nil
end

function var_0_0.UnbindAll(arg_36_0)
	for iter_36_0, iter_36_1 in pairs(arg_36_0.bindings) do
		arg_36_0:Unbind(iter_36_0)
	end

	arg_36_0.bindings = {}
end

function var_0_0.Update(arg_37_0, arg_37_1)
	if not arg_37_0.isInitialized then
		return
	end

	arg_37_0:OnUpdate(arg_37_1)
end

function var_0_0.OnUpdate(arg_38_0, arg_38_1)
	return
end

function var_0_0.LateUpdate(arg_39_0, arg_39_1)
	if not arg_39_0.isInitialized then
		return
	end

	arg_39_0:OnLateUpdate(arg_39_1)
end

function var_0_0.OnLateUpdate(arg_40_0, arg_40_1)
	return
end

function var_0_0.HandleNotification(arg_41_0, arg_41_1, arg_41_2)
	if not arg_41_0.isInitialized then
		return
	end

	arg_41_0:OnHandleNotification(arg_41_1, arg_41_2)
end

function var_0_0.OnHandleNotification(arg_42_0, arg_42_1, arg_42_2)
	return
end

function var_0_0.GetInterests()
	return {}
end

function var_0_0.Func(arg_44_0, arg_44_1, ...)
	if not arg_44_0.isInitialized then
		return nil
	end

	local var_44_0 = arg_44_0.scene

	if not var_44_0 then
		warning("Scene is nil")

		return nil
	end

	local var_44_1 = var_44_0[arg_44_1]

	if not var_44_1 then
		warning("Method " .. arg_44_1 .. " not found in scene")

		return nil
	end

	return var_44_1(var_44_0, ...)
end

function var_0_0.Get(arg_45_0, arg_45_1)
	if not arg_45_0.isInitialized then
		return nil
	end

	return arg_45_0.scene[arg_45_1]
end

function var_0_0.GetModelRoot(arg_46_0)
	return arg_46_0.context.GetModelRoot()
end

function var_0_0.GetCurrentLadyEnv(arg_47_0)
	return arg_47_0.context.GetCurrentLadyEnv()
end

function var_0_0.GetLadyBaseZone(arg_48_0, arg_48_1)
	return arg_48_0.context.GetLadyBaseZone(arg_48_1)
end

function var_0_0.GetSceneItem(arg_49_0, arg_49_1)
	return arg_49_0.context.GetSceneItem(arg_49_1)
end

function var_0_0.GetFurnitureSlotRoot(arg_50_0)
	return arg_50_0.context.GetFurnitureSlotRoot()
end

function var_0_0.GetZoneByName(arg_51_0, arg_51_1)
	return arg_51_0.context.GetZoneByName(arg_51_1)
end

function var_0_0.GetIKPointByName(arg_52_0, arg_52_1)
	return arg_52_0.context.GetIKPointByName(arg_52_1)
end

function var_0_0.GetLoader(arg_53_0)
	return arg_53_0.context.GetLoader()
end

function var_0_0.MoveObjectToBaseScene(arg_54_0, arg_54_1)
	arg_54_0.context.MoveObjectToBaseScene(arg_54_1)
end

function var_0_0.GetRoom(arg_55_0)
	return arg_55_0.context.GetRoom()
end

function var_0_0.GetTimeIndex(arg_56_0)
	return arg_56_0.context.GetTimeIndex()
end

function var_0_0.CheckSceneItemActive(arg_57_0, arg_57_1)
	return arg_57_0.context.CheckSceneItemActive(arg_57_1)
end

function var_0_0.IsModeInHidePending(arg_58_0, arg_58_1)
	return arg_58_0.context.IsModeInHidePending(arg_58_1)
end

function var_0_0.GetIsInFurnitureSelect(arg_59_0)
	return arg_59_0.context.GetIsInFurnitureSelect()
end

function var_0_0.GetSceneRaycaster(arg_60_0)
	return arg_60_0.context.GetSceneRaycaster()
end

function var_0_0.GetPlayer(arg_61_0)
	return arg_61_0.context.GetPlayer()
end

function var_0_0.GetLadyDict(arg_62_0)
	return arg_62_0.context.GetLadyDict()
end

function var_0_0.GetSkinDict(arg_63_0)
	return arg_63_0.context.GetSkinDict()
end

function var_0_0.GetMainCameraTF(arg_64_0)
	return arg_64_0.context.GetMainCameraTF()
end

function var_0_0.GetPosConfigRoot(arg_65_0)
	return arg_65_0.context.GetPosConfigRoot()
end

function var_0_0.GetCameraRoot(arg_66_0)
	return arg_66_0.context.GetCameraRoot()
end

function var_0_0.GetApartment(arg_67_0)
	return arg_67_0.context.GetApartment()
end

function var_0_0.GetUIState(arg_68_0)
	return arg_68_0.context.GetUIState()
end

function var_0_0.GetCamBrain(arg_69_0)
	return arg_69_0.context.GetCamBrain()
end

function var_0_0.GetCameras(arg_70_0)
	return arg_70_0.context.GetCameras()
end

function var_0_0.GetRaycastCamera(arg_71_0)
	return arg_71_0.context.GetRaycastCamera()
end

function var_0_0.GetNowTimelinePlayer(arg_72_0)
	return arg_72_0.context.GetNowTimelinePlayer()
end

function var_0_0.IsOpen()
	return true
end

function var_0_0.GetName(arg_74_0)
	return arg_74_0.__cname or "BaseSystem"
end

function var_0_0.Dispose(arg_75_0)
	arg_75_0:OnDispose()
	arg_75_0:UnbindAll()

	arg_75_0.event = nil
	arg_75_0.context = nil
	arg_75_0.scene = nil
	arg_75_0.isInitialized = false
end

function var_0_0.OnDispose(arg_76_0)
	return
end

return var_0_0
