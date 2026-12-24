local var_0_0 = class("WinterFestival2026ShrineSelectShipView", import(".WinterFestival2025ShrineSelectShipView"))

function var_0_0.setUIData(arg_1_0)
	local var_1_0 = arg_1_0._tf:Find("Res")

	arg_1_0.shipCardSpriteList = {}

	for iter_1_0 = 1, 7 do
		local var_1_1 = getImageSprite(var_1_0:Find("ShipCard" .. iter_1_0))

		table.insert(arg_1_0.shipCardSpriteList, var_1_1)
	end

	arg_1_0.shipNameSpriteList = {}

	for iter_1_1 = 1, 7 do
		local var_1_2 = getImageSprite(var_1_0:Find("ShipName" .. iter_1_1))

		table.insert(arg_1_0.shipNameSpriteList, var_1_2)
	end

	arg_1_0.shipNameTextList = {
		Ship.getShipName(206071),
		Ship.getShipName(105141),
		Ship.getShipName(702051),
		Ship.getShipName(402101),
		Ship.getShipName(202121),
		Ship.getShipName(802021),
		Ship.getShipName(407011)
	}
	arg_1_0.cardPosList = {
		{
			x = -75.5,
			y = 290
		},
		{
			x = -75.5,
			y = 67.5
		},
		{
			x = -75.5,
			y = -155
		},
		{
			x = -75.5,
			y = -377.5
		},
		{
			x = 82,
			y = 290
		},
		{
			x = 82,
			y = 67.5
		},
		{
			x = 82,
			y = -155
		}
	}
	arg_1_0.confirmPosList = {
		{
			x = -372,
			y = 15
		},
		{
			x = -75,
			y = 15
		},
		{
			x = 226,
			y = 15
		},
		{
			x = 523,
			y = 15
		},
		{
			x = -224,
			y = -350
		},
		{
			x = 80,
			y = -350
		},
		{
			x = 380,
			y = -350
		}
	}
end

return var_0_0
