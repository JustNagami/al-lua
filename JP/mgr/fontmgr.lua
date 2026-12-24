pg = pg or {}

local var_0_0 = pg

var_0_0.FontMgr = singletonClass("FontMgr")

local var_0_1 = var_0_0.FontMgr

var_0_1.FONT_NAME_IMPACT = "impact"

function var_0_1.Init(arg_1_0, arg_1_1)
	print("initializing font manager...")

	local var_1_0 = {}

	for iter_1_0, iter_1_1 in pairs({
		weijichuanFont = "weijichuanFont",
		remfont = "remfont",
		chuanjiadanFont = "chuanjiadanFont",
		heitibold = "ZhunYuan_Bold",
		crifont = "crifont",
		heiti = "zhunyuan",
		explofont = "explofont",
		impact = "impact",
		countnumber = "countnumber",
		weaponcountfont = "weaponcountfont",
		missfont = "missfont",
		treatfont = "treatfont",
		MStiffHei = "MStiffHei",
		lvnumber = "lvnumber",
		number = "number",
		sourcehanserifcn = "sourcehanserifcn-bold_0",
		bankgthd = "bankgthd"
	}) do
		table.insert(var_1_0, function(arg_2_0)
			AssetBundleHelper.StoreAssetBundle("font/" .. iter_1_1, true, false, function(arg_3_0)
				arg_2_0()
			end)
		end)
	end

	parallelAsync(var_1_0, function(arg_4_0)
		arg_1_1(arg_4_0)
	end)
end

local var_0_2 = {
	ZhunYuan_Bold = true,
	ZhunYuan = true,
	["SourceHanSerifCN-Bold_0"] = true,
	MStiffHei = true
}
local var_0_3

function var_0_1.GetDefaultFont()
	if not var_0_3 or IsNil(var_0_3) then
		var_0_3 = LoadAny("font/zhunyuan", "", typeof(UnityEngine.Font))
	end

	return var_0_3
end

function var_0_1.IsHanCheckExempt(arg_6_0)
	return var_0_2[arg_6_0] == true
end

function var_0_1.FindFirstHanPosition(arg_7_0)
	local var_7_0 = 1
	local var_7_1 = #arg_7_0
	local var_7_2 = string.byte

	while var_7_0 <= var_7_1 do
		local var_7_3 = var_7_2(arg_7_0, var_7_0)

		if var_7_3 < 192 then
			var_7_0 = var_7_0 + 1
		elseif var_7_3 < 224 then
			var_7_0 = var_7_0 + 2
		elseif var_7_3 < 240 then
			local var_7_4, var_7_5 = var_7_2(arg_7_0, var_7_0 + 1, var_7_0 + 2)

			if var_7_4 and var_7_5 and var_7_4 >= 128 and var_7_4 <= 191 and var_7_5 >= 128 and var_7_5 <= 191 then
				local var_7_6 = var_7_3 % 16 * 4096 + var_7_4 % 64 * 64 + var_7_5 % 64

				if var_7_6 >= 19968 and var_7_6 <= 40959 or var_7_6 >= 13312 and var_7_6 <= 19903 or var_7_6 >= 63744 and var_7_6 <= 64255 then
					return var_7_0
				end
			end

			var_7_0 = var_7_0 + 3
		else
			local var_7_7, var_7_8, var_7_9 = var_7_2(arg_7_0, var_7_0 + 1, var_7_0 + 3)

			if var_7_3 <= 244 and var_7_7 and var_7_8 and var_7_9 and var_7_7 >= 128 and var_7_7 <= 191 and var_7_8 >= 128 and var_7_8 <= 191 and var_7_9 >= 128 and var_7_9 <= 191 then
				local var_7_10 = var_7_3 % 8 * 262144 + var_7_7 % 64 * 4096 + var_7_8 % 64 * 64 + var_7_9 % 64

				if var_7_10 >= 131072 and var_7_10 <= 192095 or var_7_10 >= 194560 and var_7_10 <= 195103 or var_7_10 >= 196608 and var_7_10 <= 210047 then
					return var_7_0
				end
			end

			var_7_0 = var_7_0 + 4
		end
	end

	return nil
end

function var_0_1.SplitTextAtFirstHan(arg_8_0)
	local var_8_0 = var_0_1.FindFirstHanPosition(arg_8_0)

	if not var_8_0 then
		return arg_8_0, "", nil
	end

	return string.sub(arg_8_0, 1, var_8_0 - 1), string.sub(arg_8_0, var_8_0), var_8_0
end

function var_0_1.SplitTextFontRuns(arg_9_0, arg_9_1, arg_9_2)
	local var_9_0 = {}
	local var_9_1 = {}
	local var_9_2
	local var_9_3
	local var_9_4 = {
		i = true,
		color = true,
		size = true,
		material = true,
		b = true
	}

	local function var_9_5()
		if not var_9_2 then
			return
		end

		for iter_10_0 = #var_9_1, 1, -1 do
			var_9_2[#var_9_2 + 1] = "</" .. var_9_1[iter_10_0].name .. ">"
		end

		var_9_0[#var_9_0 + 1] = {
			text = table.concat(var_9_2),
			useHanFont = var_9_3
		}
		var_9_2 = nil
	end

	local var_9_6 = 1
	local var_9_7 = #arg_9_0

	while var_9_6 <= var_9_7 do
		local var_9_8
		local var_9_9
		local var_9_10
		local var_9_11

		if arg_9_1 and string.byte(arg_9_0, var_9_6) == 60 then
			local var_9_12, var_9_13, var_9_14, var_9_15 = string.find(arg_9_0, "<(/?)(%a+)[^>]*>", var_9_6)

			if var_9_12 == var_9_6 and var_9_4[var_9_15] then
				var_9_8, var_9_9, var_9_10 = var_9_13, var_9_14 == "/", var_9_15
				var_9_11 = string.sub(arg_9_0, var_9_6, var_9_13)
			end
		end

		if var_9_8 then
			if var_9_2 then
				var_9_2[#var_9_2 + 1] = var_9_11
			end

			if var_9_9 then
				if var_9_1[#var_9_1] and var_9_1[#var_9_1].name == var_9_10 then
					var_9_1[#var_9_1] = nil
				end
			else
				var_9_1[#var_9_1 + 1] = {
					name = var_9_10,
					token = var_9_11
				}
			end

			var_9_6 = var_9_8 + 1
		else
			local var_9_16 = string.byte(arg_9_0, var_9_6)
			local var_9_17 = var_9_16 < 192 and 1 or var_9_16 < 224 and 2 or var_9_16 < 240 and 3 or 4
			local var_9_18 = string.sub(arg_9_0, var_9_6, var_9_6 + var_9_17 - 1)
			local var_9_19 = var_9_16 >= 128 and (not arg_9_2 or var_0_1.FindFirstHanPosition(var_9_18) ~= nil)

			if var_9_2 and var_9_3 ~= var_9_19 then
				var_9_5()
			end

			if not var_9_2 then
				var_9_2, var_9_3 = {}, var_9_19

				for iter_9_0, iter_9_1 in ipairs(var_9_1) do
					var_9_2[#var_9_2 + 1] = iter_9_1.token
				end
			end

			var_9_2[#var_9_2 + 1] = var_9_18
			var_9_6 = var_9_6 + var_9_17
		end
	end

	var_9_5()

	return var_9_0
end

function var_0_1.CheckTextFontHaveHan(arg_11_0, arg_11_1)
	if not arg_11_0 or var_0_1.IsHanCheckExempt(arg_11_0.name) then
		return false, nil
	end

	local var_11_0 = var_0_1.FindFirstHanPosition(arg_11_1)

	return var_11_0 ~= nil, var_11_0
end
