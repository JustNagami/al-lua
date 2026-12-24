local var_0_0 = class("ShadowCityCollectMsgBox", import("view.activity.CorePage.DOA.DOACoreActivityMsgBox"))

function var_0_0.getUIName(arg_1_0)
	return "ShadowCityCollectMsgBox"
end

function var_0_0.OnInit(arg_2_0)
	var_0_0.super.OnInit(arg_2_0)
	setText(arg_2_0.window:Find("top/title"), i18n("island_get_way"))
end

function var_0_0.Show(arg_3_0, arg_3_1)
	var_0_0.super.Show(arg_3_0, arg_3_1)

	local var_3_0 = #arg_3_1.skipable_list

	arg_3_0:setWindowSize(var_3_0 - 1)
end

function var_0_0.setWindowSize(arg_4_0, arg_4_1)
	setSizeDelta(arg_4_0.window:Find("bg"), Vector2(769, 440 + 50 * arg_4_1))
end

return var_0_0
