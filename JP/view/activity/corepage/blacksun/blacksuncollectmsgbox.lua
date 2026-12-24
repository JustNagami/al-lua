local var_0_0 = class("BlackSunCollectMsgBox", import("view.activity.CorePage.VeritasAcademy.VeritasAcademyCollectMsgBox"))

function var_0_0.getUIName(arg_1_0)
	return "BlackSunCollectMsgBox"
end

function var_0_0.Init(arg_2_0)
	var_0_0.super.Init(arg_2_0)
end

function var_0_0.Show(arg_3_0, arg_3_1)
	var_0_0.super.Show(arg_3_0, arg_3_1)

	local var_3_0 = arg_3_0.iconTF:Find("icon_bg/frame")

	if not IsNil(var_3_0) then
		for iter_3_0 = 1, var_3_0.childCount do
			setActive(var_3_0:GetChild(iter_3_0 - 1), false)
		end
	end
end

return var_0_0
