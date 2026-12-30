ys = ys or {}

local var_0_0 = ys

var_0_0.Battle.BattleScaleBullet = class("BattleScaleBullet", var_0_0.Battle.BattleBullet)
var_0_0.Battle.BattleScaleBullet.__name = "BattleScaleBullet"

local var_0_1 = var_0_0.Battle.BattleScaleBullet

function var_0_1.Ctor(arg_1_0)
	var_0_1.super.Ctor(arg_1_0)
end

function var_0_1.TraceLifecycle(arg_2_0, arg_2_1, arg_2_2, arg_2_3)
	arg_2_2 = arg_2_2 or arg_2_0._factory and arg_2_0._factory:GetSceneMediator()

	local var_2_0 = arg_2_0._bulletData
	local var_2_1 = var_2_0 and var_2_0:GetUniqueID()
	local var_2_2 = var_2_0 and var_2_0:GetTemplate()
	local var_2_3 = arg_2_2 and arg_2_2._bulletList
	local var_2_4 = arg_2_2 and arg_2_2._dataProxy
	local var_2_5 = var_2_4 and var_2_4:GetBulletList()
	local var_2_6 = var_2_3 and var_2_3[var_2_1]
	local var_2_7 = var_2_5 and var_2_5[var_2_1]

	originalPrint(string.format("[ScaleBulletTrace] stage=%s frame=%s uid=%s template=%s view=%s data=%s disposed=%s dataDisposed=%s go=%s goNil=%s tf=%s tfNil=%s temp=%s scene=%s sceneView=%s sceneMatch=%s dataEntry=%s dataMatch=%s", arg_2_1, tostring(Time.frameCount), tostring(var_2_1), tostring(var_2_2 and var_2_2.id), tostring(arg_2_0), tostring(var_2_0), tostring(arg_2_0._disposed), tostring(var_2_0 and var_2_0._disposed), tostring(arg_2_0._go), tostring(IsNil(arg_2_0._go)), tostring(arg_2_0._tf), tostring(IsNil(arg_2_0._tf)), tostring(arg_2_0._isTempGO), tostring(arg_2_2), tostring(var_2_6), tostring(var_2_6 == arg_2_0), tostring(var_2_7), tostring(var_2_0 ~= nil and var_2_7 == var_2_0)))

	if arg_2_3 then
		originalPrint(debug.traceback("[ScaleBulletTrace] " .. arg_2_1, 2))
	end
end

function var_0_1.AddModel(arg_3_0, arg_3_1)
	arg_3_0:TraceLifecycle("model.begin")

	local var_3_0 = var_0_1.super.AddModel(arg_3_0, arg_3_1)

	arg_3_0:TraceLifecycle("model.end")

	return var_3_0
end

function var_0_1.AddTempModel(arg_4_0, arg_4_1)
	var_0_1.super.AddTempModel(arg_4_0, arg_4_1)
	arg_4_0:TraceLifecycle("temp.ready")
end

function var_0_1.Dispose(arg_5_0)
	arg_5_0:TraceLifecycle("dispose.begin", nil, true)
	var_0_1.super.Dispose(arg_5_0)
	arg_5_0:TraceLifecycle("dispose.end")
end

function var_0_1.Update(arg_6_0, arg_6_1)
	var_0_1.super.Update(arg_6_0, arg_6_1)
	arg_6_0:updateModelScale()
end

function var_0_1.updateModelScale(arg_7_0)
	if not arg_7_0._scaleTraceInvalidLogged and (arg_7_0._disposed or not arg_7_0._bulletData or IsNil(arg_7_0._go) or IsNil(arg_7_0._tf)) then
		arg_7_0._scaleTraceInvalidLogged = true

		arg_7_0:TraceLifecycle("update.invalid", nil, true)
	end

	local var_7_0

	var_7_0.x, var_7_0 = arg_7_0._bulletData:GetBoxSize().x * 2, arg_7_0._tf.localScale
	arg_7_0._tf.localScale = var_7_0
end
