local var_0_0 = {}

var_0_0.clearSprites = true

function var_0_0.Destroy(arg_1_0)
	if UIUtil.IsGameObject(arg_1_0) and arg_1_0.scene:IsValid() then
		Object.Destroy(arg_1_0)

		return true
	end

	return false
end

return var_0_0
