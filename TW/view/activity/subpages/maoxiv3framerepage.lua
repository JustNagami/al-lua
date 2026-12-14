local var_0_0 = class("MaoxiV3FrameRePage", import(".TemplatePage.NewFrameTemplatePage"))

function var_0_0.OnInit(arg_1_0)
	var_0_0.super.OnInit(arg_1_0)

	if arg_1_0.gotTag then
		print("got tag is exit")

		if arg_1_0.gotTag:Find("Text") then
			print("got text is exit")
		end
	else
		print("got tag is nil")
	end
end

return var_0_0
