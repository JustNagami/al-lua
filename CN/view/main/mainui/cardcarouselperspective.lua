local var_0_0 = class("CardCarouselPerspective")

local function var_0_1(arg_1_0, arg_1_1, arg_1_2, arg_1_3, arg_1_4, arg_1_5)
	if IsNil(arg_1_0) then
		return
	end

	local var_1_0 = arg_1_0:GetInstanceID()

	if arg_1_1[var_1_0] then
		return
	end

	arg_1_1[var_1_0] = true

	arg_1_0:SetMatrix("_CardWorldToLocal", arg_1_2)
	arg_1_0:SetMatrix("_CardLocalToWorld", arg_1_3)
	arg_1_0:SetFloat("_CardHalfWidth", arg_1_4)
	arg_1_0:SetFloat("_CardPerspective", arg_1_5)
end

function var_0_0.Ctor(arg_2_0, arg_2_1, arg_2_2)
	assert(not IsNil(arg_2_2), "CardCarouselPerspective: materialTemplate is nil")

	arg_2_0.root = arg_2_1
	arg_2_0.strength = 0
	arg_2_0.bindings = {}
	arg_2_0.materials = {}
	arg_2_0.disposed = false
	arg_2_0.materialTemplate = arg_2_2

	arg_2_0:Refresh()

	arg_2_0.renderHandle = LateUpdateBeat:CreateListener(arg_2_0.Render, arg_2_0)

	LateUpdateBeat:AddListener(arg_2_0.renderHandle)
end

function var_0_0.Refresh(arg_3_0)
	local var_3_0 = arg_3_0.root:GetComponentsInChildren(typeof(UnityEngine.UI.Graphic), true):ToTable()

	for iter_3_0, iter_3_1 in ipairs(var_3_0) do
		local var_3_1 = iter_3_1:GetInstanceID()

		if not arg_3_0.bindings[var_3_1] then
			local var_3_2 = iter_3_1.material
			local var_3_3 = var_3_2:GetInstanceID()
			local var_3_4 = arg_3_0.materials[var_3_3]

			if not var_3_4 then
				var_3_4 = Material.New(arg_3_0.materialTemplate)

				var_3_4:CopyPropertiesFromMaterial(var_3_2)

				arg_3_0.materials[var_3_3] = var_3_4
			end

			arg_3_0.bindings[var_3_1] = {
				graphic = iter_3_1,
				original = var_3_2
			}
			iter_3_1.material = var_3_4
		end
	end
end

function var_0_0.Apply(arg_4_0, arg_4_1)
	arg_4_0.strength = arg_4_1
end

function var_0_0.Render(arg_5_0)
	if arg_5_0.disposed then
		return
	end

	if IsNil(arg_5_0.root) then
		arg_5_0:Dispose()

		return
	end

	if not go(arg_5_0.root).activeInHierarchy then
		return
	end

	local var_5_0 = arg_5_0.root.worldToLocalMatrix
	local var_5_1 = arg_5_0.root.localToWorldMatrix
	local var_5_2 = arg_5_0.root.sizeDelta.x * 0.5
	local var_5_3 = {}

	for iter_5_0, iter_5_1 in pairs(arg_5_0.bindings) do
		local var_5_4 = iter_5_1.graphic

		if not IsNil(var_5_4) and var_5_4.isActiveAndEnabled then
			var_0_1(var_5_4.material, var_5_3, var_5_0, var_5_1, var_5_2, arg_5_0.strength)
			var_0_1(var_5_4.materialForRendering, var_5_3, var_5_0, var_5_1, var_5_2, arg_5_0.strength)

			local var_5_5 = var_5_4.canvasRenderer

			for iter_5_2 = 0, var_5_5.popMaterialCount - 1 do
				var_0_1(var_5_5:GetPopMaterial(iter_5_2), var_5_3, var_5_0, var_5_1, var_5_2, arg_5_0.strength)
			end
		end
	end
end

function var_0_0.Dispose(arg_6_0)
	if arg_6_0.disposed then
		return
	end

	arg_6_0.disposed = true

	if arg_6_0.renderHandle then
		LateUpdateBeat:RemoveListener(arg_6_0.renderHandle)

		arg_6_0.renderHandle = nil
	end

	for iter_6_0, iter_6_1 in pairs(arg_6_0.bindings) do
		if not IsNil(iter_6_1.graphic) then
			iter_6_1.graphic.material = iter_6_1.original
		end
	end

	for iter_6_2, iter_6_3 in pairs(arg_6_0.materials) do
		Object.Destroy(iter_6_3)
	end

	arg_6_0.bindings = {}
	arg_6_0.materials = {}
end

return var_0_0
