local var_0_0 = class("WinterFestival2026ShrineView", import(".WinterFestival2025ShrineView"))

var_0_0.SHRINE_SELECT_SHIP_VIEW_CLS = WinterFestival2026ShrineSelectShipView

function var_0_0.setUIData(arg_1_0)
	local var_1_0 = arg_1_0._tf:Find("Res")
	local var_1_1 = getImageSprite(var_1_0:Find("CurBuff1"))
	local var_1_2 = getImageSprite(var_1_0:Find("CurBuff2"))
	local var_1_3 = getImageSprite(var_1_0:Find("CurBuff3"))

	arg_1_0.curBuffSpriteList = {
		var_1_1,
		var_1_2,
		var_1_3
	}
	arg_1_0.shipCardSpriteList = {}

	for iter_1_0 = 1, 7 do
		local var_1_4 = getImageSprite(var_1_0:Find("ShipCard" .. iter_1_0))

		table.insert(arg_1_0.shipCardSpriteList, var_1_4)
	end

	arg_1_0.shipNameSpriteList = {}

	for iter_1_1 = 1, 7 do
		local var_1_5 = getImageSprite(var_1_0:Find("ShipName" .. iter_1_1))

		table.insert(arg_1_0.shipNameSpriteList, var_1_5)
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
	arg_1_0.curBuffPosStart = 217
	arg_1_0.curBuffPosEnd = -130

	setText(arg_1_0._tf:Find("Data/Count2"), i18n("winterwish_20251225_tip1"))
	setText(arg_1_0._tf:Find("Data/Count/Tip"), i18n("winterwish_20251225_tip2"))

	arg_1_0.countText = arg_1_0._tf:Find("Data/Count/Text")
	arg_1_0.countText2 = arg_1_0._tf:Find("Data/Count2/BG/Text")
end

return var_0_0
