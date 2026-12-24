local var_0_0 = class("FurnitureSystem", import("view.dorm3d.Core.BaseSystem"))

var_0_0.REFRESH_SLOTS = "FurnitureSystem.REFRESH_SLOTS"
var_0_0.REFRESH_SLOTS_DEFAULT = "FurnitureSystem.REFRESH_SLOTS_DEFAULT"
var_0_0.REFRESH_SLOTS_EMPTY = "FurnitureSystem.REFRESH_SLOTS_EMPTY"
var_0_0.DISPLAY_SLOTS = "FurnitureSystem.DISPLAY_SLOTS"
var_0_0.HIDE_SLOTS = "FurnitureSystem.HIDE_SLOTS"
var_0_0.UPDATE_DISPLAY_SLOTS = "FurnitureSystem.UPDATE_DISPLAY_SLOTS"
var_0_0.REFRESH_DONE = "FurnitureSystem.REFRESH_DONE"

function var_0_0.OnInit(arg_1_0)
	arg_1_0.slotRoot = arg_1_0:GetFurnitureSlotRoot()

	assert(arg_1_0.slotRoot, "FurnitureSystem requires FurnitureSlots root")

	arg_1_0.slotDict = {}
	arg_1_0.displaySlots = nil
	arg_1_0.slotTriggers = {}
	arg_1_0.cancelSlotLoads = {}
	arg_1_0.slotLoadedRequests = {}
	arg_1_0.artSceneChanging = false

	arg_1_0:InitSlots()
end

function var_0_0.RegisterEvents(arg_2_0)
	arg_2_0:Bind(var_0_0.REFRESH_SLOTS, function(arg_3_0, arg_3_1, arg_3_2)
		arg_2_0:RefreshSlots(arg_3_1, arg_3_2)
	end)
	arg_2_0:Bind(var_0_0.REFRESH_SLOTS_DEFAULT, function(arg_4_0, arg_4_1)
		arg_2_0:RefreshSlotsDefault(arg_4_1)
	end)
	arg_2_0:Bind(var_0_0.REFRESH_SLOTS_EMPTY, function(arg_5_0, arg_5_1)
		arg_2_0:RefreshSlotsEmpty(arg_5_1)
	end)
	arg_2_0:Bind(var_0_0.DISPLAY_SLOTS, function(arg_6_0, arg_6_1)
		arg_2_0:DisplayFurnitureSlots(arg_6_1)
	end)
	arg_2_0:Bind(var_0_0.HIDE_SLOTS, function()
		arg_2_0:HideFurnitureSlots()
	end)
	arg_2_0:Bind(var_0_0.UPDATE_DISPLAY_SLOTS, function(arg_8_0, arg_8_1)
		arg_2_0:UpdateDisplaySlots(arg_8_1)
	end)
	arg_2_0:Bind(Dorm3dRoomTemplateScene.ART_SCENE_WILL_CHANGE, function()
		arg_2_0.artSceneChanging = true

		for iter_9_0, iter_9_1 in pairs(arg_2_0.slotDict or {}) do
			iter_9_1.model = nil
			iter_9_1.sceneHides = {}
		end
	end)
	arg_2_0:Bind(Dorm3dRoomTemplateScene.ART_SCENE_CHANGED, function()
		arg_2_0.artSceneChanging = false

		arg_2_0:RebindModels()
	end)
end

function var_0_0.InitSlots(arg_11_0)
	local var_11_0 = arg_11_0:GetRoom()

	assert(var_11_0, "FurnitureSystem requires room")

	local var_11_1 = arg_11_0:GetModelRoot()
	local var_11_2 = var_11_0:GetSlots()
	local var_11_3 = var_11_1:GetComponentsInChildren(typeof(Transform), true):ToTable()

	_.each(var_11_2, function(arg_12_0)
		local var_12_0 = arg_12_0:GetFurnitureName()
		local var_12_1 = arg_12_0:GetConfigID()
		local var_12_2 = arg_11_0.slotRoot:Find(tostring(var_12_1))

		if not var_12_2 then
			errorMsg("Not Find Slot: " .. var_12_1)

			return
		end

		local var_12_3 = {
			trans = var_12_2,
			name = var_12_0,
			sceneHides = {}
		}
		local var_12_4 = var_12_2:Find("Selector")

		if var_12_4 then
			local var_12_5 = GetOrAddComponent(var_12_4, typeof(EventTriggerListener))

			var_12_5:AddPointClickFunc(function()
				arg_11_0:Emit(Dorm3dRoomMediator.ON_CLICK_FURNITURE_SLOT, var_12_1)
			end)
			setActive(var_12_4, false)

			arg_11_0.slotTriggers[var_12_1] = var_12_5
		end

		for iter_12_0, iter_12_1 in ipairs(var_11_3) do
			if iter_12_1.name == var_12_0 then
				var_12_3.model = iter_12_1

				break
			end
		end

		arg_11_0.slotDict[var_12_1] = var_12_3
	end)
end

function var_0_0.RefreshSlots(arg_14_0, arg_14_1, arg_14_2)
	if arg_14_0.artSceneChanging then
		existCall(arg_14_2)

		return
	end

	arg_14_1 = arg_14_1 or arg_14_0:GetRoom()

	assert(arg_14_1, "FurnitureSystem requires room")

	local var_14_0 = arg_14_1:GetSlots()
	local var_14_1 = arg_14_1:GetFurnitures()
	local var_14_2 = arg_14_0:GetModelRoot()
	local var_14_3 = arg_14_0:GetLoader()

	arg_14_0:Emit(Dorm3dRoomTemplateScene.SHOW_BLOCK)
	arg_14_0:CancelSlotLoads()

	local var_14_4 = false

	table.ParallelIpairsAsync(var_14_0, function(arg_15_0, arg_15_1, arg_15_2)
		local var_15_0 = arg_15_1:GetConfigID()
		local var_15_1 = arg_14_0.slotDict[var_15_0]

		if not var_15_1 then
			return arg_15_2()
		end

		local var_15_2 = _.detect(var_14_1, function(arg_16_0)
			return arg_16_0:GetSlotID() == var_15_0
		end)
		local var_15_3 = var_15_2 and var_15_2:GetModel(arg_14_0:GetTimeIndex()) or false
		local var_15_4 = var_15_1.model

		local function var_15_5(arg_17_0)
			var_15_1.displayModelName = var_15_3
			var_15_1.furnitureId = var_15_2 and var_15_2:GetConfigID()

			if var_15_4 then
				setActive(var_15_4, var_15_3 == "")
			end

			table.Foreach(var_15_1.sceneHides or {}, function(arg_18_0, arg_18_1)
				setActive(arg_18_1.trans, arg_18_1.visible)
			end)

			var_15_1.sceneHides = {}

			if not arg_17_0 then
				return
			end

			local var_17_0 = arg_17_0:getConfig("scene_hides")

			if type(var_17_0) == "table" and #var_17_0 > 0 then
				table.Ipairs(var_17_0, function(arg_19_0, arg_19_1)
					local var_19_0 = var_14_2:Find(arg_19_1)

					assert(var_19_0, string.format("dorm3d_furniture_template:%d scene_hides missing scene item :%s", arg_17_0:GetConfigID(), arg_19_1))
					table.insert(var_15_1.sceneHides, {
						name = arg_19_1,
						trans = var_19_0,
						visible = isActive(var_19_0)
					})
					setActive(var_19_0, false)
				end)
			end
		end

		if var_15_3 == false or var_15_3 == "" then
			arg_14_0:CancelSlotRequest(arg_14_0.slotLoadedRequests, var_15_0)

			var_15_1.loadedModel = nil

			var_15_5()

			return arg_15_2()
		end

		local var_15_6 = var_15_1.trans
		local var_15_7 = false
		local var_15_8
		local var_15_9 = var_14_3:GetPrefab("dorm3d/furniture/prefabs/" .. var_15_3, "", true, function(arg_20_0, arg_20_1)
			var_15_7 = true
			arg_14_0.cancelSlotLoads[var_15_0] = nil

			arg_14_0:CancelSlotRequest(arg_14_0.slotLoadedRequests, var_15_0)

			arg_14_0.slotLoadedRequests[var_15_0] = arg_20_1

			setParent(arg_20_0, var_15_6)

			var_15_1.loadedModel = tf(arg_20_0)

			var_15_5(var_15_2)
			arg_15_2()
		end)

		if not var_15_7 then
			arg_14_0.cancelSlotLoads[var_15_0] = function()
				var_14_4 = true

				var_14_3:CancelRequest(var_15_9)
				arg_15_2()
			end
		end
	end, function()
		arg_14_0:Emit(Dorm3dRoomTemplateScene.HIDE_BLOCK)

		if var_14_4 then
			return
		end

		existCall(arg_14_2)
		warning("RefreshSlots", "Done")
		arg_14_0:Emit(var_0_0.REFRESH_DONE)
	end)
end

function var_0_0.CancelSlotLoads(arg_23_0)
	for iter_23_0, iter_23_1 in pairs(arg_23_0.cancelSlotLoads or {}) do
		arg_23_0.cancelSlotLoads[iter_23_0] = nil

		iter_23_1()
	end
end

function var_0_0.CancelSlotRequest(arg_24_0, arg_24_1, arg_24_2)
	local var_24_0 = arg_24_1[arg_24_2]

	if not var_24_0 then
		return
	end

	arg_24_1[arg_24_2] = nil

	arg_24_0:GetLoader():CancelRequest(var_24_0)
end

function var_0_0.RefreshSlotsDefault(arg_25_0, arg_25_1)
	local var_25_0 = Clone(arg_25_0:GetRoom())

	var_25_0.furnitures = {}

	for iter_25_0, iter_25_1 in ipairs(var_25_0:GetSlots()) do
		local var_25_1 = iter_25_1:GetDefaultFurniture()

		if var_25_1 > 0 then
			table.insert(var_25_0.furnitures, Dorm3dFurniture.New({
				configId = var_25_1,
				slotId = iter_25_1:GetConfigID()
			}))
		end
	end

	arg_25_0:RefreshSlots(var_25_0, arg_25_1)
end

function var_0_0.RefreshSlotsEmpty(arg_26_0, arg_26_1)
	local var_26_0 = Clone(arg_26_0:GetRoom())

	var_26_0.furnitures = {}

	arg_26_0:RefreshSlots(var_26_0, arg_26_1)
end

function var_0_0.CheckSceneItemActive(arg_27_0, arg_27_1)
	local var_27_0 = true
	local var_27_1

	table.Checkout(arg_27_0.slotDict, function(arg_28_0, arg_28_1)
		if underscore.detect(arg_28_1.sceneHides, function(arg_29_0)
			return arg_29_0.trans == arg_27_1
		end) then
			var_27_0 = false
			var_27_1 = arg_28_1.furnitureId

			return false
		end
	end)

	return var_27_0, var_27_1
end

function var_0_0.GetSlotByID(arg_30_0, arg_30_1)
	assert(arg_30_0.isInitialized, "FurnitureSystem is not initialized")

	return arg_30_0.displaySlots and arg_30_0.displaySlots[arg_30_1] and arg_30_0.displaySlots[arg_30_1].trans
end

function var_0_0.GetFurnitureRoot(arg_31_0, arg_31_1)
	for iter_31_0, iter_31_1 in pairs(arg_31_0.slotDict) do
		if iter_31_1.furnitureId == arg_31_1 then
			if iter_31_1.displayModelName == "" then
				return iter_31_1.model
			end

			return iter_31_1.loadedModel
		end
	end
end

function var_0_0.HideFurnitureSlots(arg_32_0)
	if not arg_32_0.displaySlots then
		return
	end

	arg_32_0:UpdateDisplaySlots({})
	table.Foreach(arg_32_0.displaySlots, function(arg_33_0, arg_33_1)
		local var_33_0 = arg_33_1.trans:Find("Selector")

		if not IsNil(var_33_0) then
			setActive(var_33_0, false)
		end
	end)

	arg_32_0.displaySlots = nil
end

function var_0_0.DisplayFurnitureSlots(arg_34_0, arg_34_1)
	arg_34_0:HideFurnitureSlots()

	arg_34_0.displaySlots = {}

	_.each(arg_34_1, function(arg_35_0)
		local var_35_0 = arg_34_0.slotDict[arg_35_0]

		arg_34_0.displaySlots[arg_35_0] = var_35_0

		if not var_35_0 then
			errorMsg("Slot " .. arg_35_0 .. " Not Binding Scene Object")

			return
		end

		local var_35_1 = var_35_0.trans:Find("Selector")

		if var_35_1 then
			setActive(var_35_1, true)
		end
	end)
end

function var_0_0.UpdateDisplaySlots(arg_36_0, arg_36_1)
	table.Foreach(arg_36_0.displaySlots, function(arg_37_0, arg_37_1)
		local var_37_0 = arg_37_1.trans
		local var_37_1 = var_37_0:Find("Selector")

		if not IsNil(var_37_1) then
			setActive(var_37_0:Find("Selector/Normal"), arg_36_1[arg_37_0] == 0)
			setActive(var_37_0:Find("Selector/Active"), arg_36_1[arg_37_0] == 1)
			setActive(var_37_0:Find("Selector/Ban"), arg_36_1[arg_37_0] == 2)
		end

		local var_37_2 = arg_37_1.model

		if arg_37_1.displayModelName and arg_37_1.displayModelName ~= "" then
			var_37_2 = var_37_0:GetChild(var_37_0.childCount - 1)
		end

		if not var_37_2 then
			return
		end

		local var_37_3 = arg_36_1[arg_37_0] == 1 and Color.NewHex("3F83AE73") or Color.New(0, 0, 0, 0)
		local var_37_4 = var_37_2:GetComponentsInChildren(typeof(Renderer), true)

		table.IpairsCArray(var_37_4, function(arg_38_0, arg_38_1)
			local var_38_0 = arg_38_1.material

			if var_38_0 and var_38_0:HasProperty("_FinalTint") then
				var_38_0:SetColor("_FinalTint", var_37_3)
			end
		end)
	end)
end

function var_0_0.OnDispose(arg_39_0)
	arg_39_0:CancelSlotLoads()

	for iter_39_0, iter_39_1 in pairs(arg_39_0.slotTriggers or {}) do
		iter_39_1:RemovePointClickFunc()
	end

	arg_39_0.slotTriggers = nil
	arg_39_0.displaySlots = nil
	arg_39_0.slotDict = nil
	arg_39_0.slotRoot = nil
end

function var_0_0.RebindModels(arg_40_0)
	if not arg_40_0.slotDict then
		return
	end

	local var_40_0 = arg_40_0:GetModelRoot():GetComponentsInChildren(typeof(Transform), true):ToTable()

	table.Foreach(arg_40_0.slotDict, function(arg_41_0, arg_41_1)
		arg_41_1.model = nil
		arg_41_1.sceneHides = {}

		for iter_41_0, iter_41_1 in ipairs(var_40_0) do
			if iter_41_1.name == arg_41_1.name then
				arg_41_1.model = iter_41_1

				break
			end
		end
	end)
end

return var_0_0
