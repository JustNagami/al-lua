local var_0_0 = class("CardCarouselPerspective")
local var_0_1 = typeof("UnityEngine.CanvasRenderer")
local var_0_2 = typeof("System.Int32")
local var_0_3 = {
	var_0_2
}
local var_0_4 = {
	0
}

local function var_0_5(arg_1_0)
	local var_1_0, var_1_1 = pcall(ReflectionHelp.RefGetProperty, var_0_1, "popMaterialCount", arg_1_0)

	if var_1_0 and type(var_1_1) == "number" then
		return var_1_1
	end

	return 0
end

local function var_0_6(arg_2_0, arg_2_1, arg_2_2, arg_2_3, arg_2_4, arg_2_5)
	if IsNil(arg_2_0) then
		return
	end

	local var_2_0 = arg_2_0:GetInstanceID()

	if arg_2_1[var_2_0] then
		return
	end

	arg_2_1[var_2_0] = true

	arg_2_0:SetMatrix("_CardWorldToLocal", arg_2_2)
	arg_2_0:SetMatrix("_CardLocalToWorld", arg_2_3)
	arg_2_0:SetFloat("_CardHalfWidth", arg_2_4)
	arg_2_0:SetFloat("_CardPerspective", arg_2_5)
end

function var_0_0.Ctor(arg_3_0, arg_3_1, arg_3_2)
	assert(not IsNil(arg_3_2), "CardCarouselPerspective: materialTemplate is nil")

	arg_3_0.root = arg_3_1
	arg_3_0.strength = 0
	arg_3_0.bindings = {}
	arg_3_0.materials = {}
	arg_3_0.disposed = false
	arg_3_0.materialTemplate = arg_3_2

	arg_3_0:Refresh()

	arg_3_0.renderHandle = LateUpdateBeat:CreateListener(arg_3_0.Render, arg_3_0)

	LateUpdateBeat:AddListener(arg_3_0.renderHandle)
end

function var_0_0.Refresh(arg_4_0)
	local var_4_0 = arg_4_0.root:GetComponentsInChildren(typeof(UnityEngine.UI.Graphic), true):ToTable()

	for iter_4_0, iter_4_1 in ipairs(var_4_0) do
		local var_4_1 = iter_4_1:GetInstanceID()

		if not arg_4_0.bindings[var_4_1] then
			local var_4_2 = iter_4_1.material
			local var_4_3 = var_4_2:GetInstanceID()
			local var_4_4 = arg_4_0.materials[var_4_3]

			if not var_4_4 then
				var_4_4 = Material.New(arg_4_0.materialTemplate)

				var_4_4:CopyPropertiesFromMaterial(var_4_2)

				arg_4_0.materials[var_4_3] = var_4_4
			end

			arg_4_0.bindings[var_4_1] = {
				graphic = iter_4_1,
				original = var_4_2
			}
			iter_4_1.material = var_4_4
		end
	end
end

function var_0_0.Apply(arg_5_0, arg_5_1)
	arg_5_0.strength = arg_5_1
end

function var_0_0.Render(arg_6_0)
	if arg_6_0.disposed then
		return
	end

	if IsNil(arg_6_0.root) then
		arg_6_0:Dispose()

		return
	end

	if not go(arg_6_0.root).activeInHierarchy then
		return
	end

	local var_6_0 = arg_6_0.root.worldToLocalMatrix
	local var_6_1 = arg_6_0.root.localToWorldMatrix
	local var_6_2 = arg_6_0.root.sizeDelta.x * 0.5
	local var_6_3 = {}

	for iter_6_0, iter_6_1 in pairs(arg_6_0.bindings) do
		local var_6_4 = iter_6_1.graphic

		if not IsNil(var_6_4) and var_6_4.isActiveAndEnabled then
			var_0_6(var_6_4.material, var_6_3, var_6_0, var_6_1, var_6_2, arg_6_0.strength)
			var_0_6(var_6_4.materialForRendering, var_6_3, var_6_0, var_6_1, var_6_2, arg_6_0.strength)

			local var_6_5 = var_6_4.canvasRenderer

			if iter_6_1.popMaterialCount == nil then
				iter_6_1.popMaterialCount = var_0_5(var_6_5)
			end

			for iter_6_2 = 0, iter_6_1.popMaterialCount - 1 do
				var_0_4[1] = iter_6_2

				local var_6_6 = ReflectionHelp.RefCallMethodEx(var_0_1, "GetPopMaterial", var_6_5, var_0_3, var_0_4)

				var_0_6(var_6_6, var_6_3, var_6_0, var_6_1, var_6_2, arg_6_0.strength)
			end
		end
	end
end

function var_0_0.Dispose(arg_7_0)
	if arg_7_0.disposed then
		return
	end

	arg_7_0.disposed = true

	if arg_7_0.renderHandle then
		LateUpdateBeat:RemoveListener(arg_7_0.renderHandle)

		arg_7_0.renderHandle = nil
	end

	for iter_7_0, iter_7_1 in pairs(arg_7_0.bindings) do
		if not IsNil(iter_7_1.graphic) then
			iter_7_1.graphic.material = iter_7_1.original
		end
	end

	for iter_7_2, iter_7_3 in pairs(arg_7_0.materials) do
		Object.Destroy(iter_7_3)
	end

	arg_7_0.bindings = {}
	arg_7_0.materials = {}
end

return var_0_0
