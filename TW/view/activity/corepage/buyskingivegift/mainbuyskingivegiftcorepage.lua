local var_0_0 = class("MainBuySkinGiveGiftCorePage", import("view.activity.CorePage.CoreActivityMainScene"))

var_0_0.optionsPath = {
	"adapt/TopPage/top/btn_home"
}

function var_0_0.getUIName(arg_1_0)
	return "MainBuySkinGiveGiftCorePage"
end

function var_0_0.init(arg_2_0)
	var_0_0.super.init(arg_2_0)

	arg_2_0.btnBack = arg_2_0._tf:Find("adapt/TopPage/top/btn_back")
end

function var_0_0.OnToggleUpdate(arg_3_0, arg_3_1, arg_3_2)
	arg_3_0:OnToggleName(arg_3_1, arg_3_2)
end

return var_0_0
