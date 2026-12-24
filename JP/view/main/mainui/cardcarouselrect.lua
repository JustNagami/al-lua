local var_0_0 = class("CardCarouselRect")
local var_0_1 = import("view.main.MainUI.CardCarouselPerspective")
local var_0_2 = {
	interval = 2,
	moveTime = 0.45,
	frontCount = 3,
	sideOffsetY = 0,
	shadePath = "shade",
	sideAngleZ = 0,
	sideScale = 0.9,
	sidePerspective = 0.09,
	sideDarkness = 0.45,
	cardGap = 28,
	sideAngleY = 25
}

function var_0_0.CreateConfig(arg_1_0)
	local var_1_0 = {}

	for iter_1_0, iter_1_1 in pairs(var_0_2) do
		var_1_0[iter_1_0] = iter_1_1
	end

	for iter_1_2, iter_1_3 in pairs(arg_1_0 or {}) do
		var_1_0[iter_1_2] = iter_1_3
	end

	return var_1_0
end

local function var_0_3(arg_2_0)
	return math.max(0, math.min(1, arg_2_0))
end

function var_0_0.Ctor(arg_3_0, arg_3_1, arg_3_2, arg_3_3)
	assert(not IsNil(arg_3_1), "CardCarouselRect: container is nil")
	assert(not IsNil(arg_3_2), "CardCarouselRect: itemTpl is nil")

	arg_3_3 = var_0_0.CreateConfig(arg_3_3)
	arg_3_0.container = tf(arg_3_1)
	arg_3_0.itemTpl = tf(arg_3_2)
	arg_3_0.interval = arg_3_3.interval
	arg_3_0.moveTime = arg_3_3.moveTime
	arg_3_0.frontCount = arg_3_3.frontCount
	arg_3_0.cardGap = arg_3_3.cardGap
	arg_3_0.spacing = arg_3_3.spacing or arg_3_0.itemTpl.sizeDelta.x + arg_3_0.cardGap
	arg_3_0.sideScale = arg_3_3.sideScale
	arg_3_0.sideDarkness = arg_3_3.sideDarkness
	arg_3_0.sidePerspective = arg_3_3.sidePerspective
	arg_3_0.perspectiveMaterial = arg_3_3.perspectiveMaterial
	arg_3_0.sideAngleY = arg_3_3.sideAngleY
	arg_3_0.sideAngleZ = arg_3_3.sideAngleZ
	arg_3_0.sideOffsetY = arg_3_3.sideOffsetY
	arg_3_0.shadePath = arg_3_3.shadePath

	assert(arg_3_0.interval > 0, "CardCarouselRect: interval must be > 0")
	assert(arg_3_0.moveTime > 0, "CardCarouselRect: moveTime must be > 0")
	assert(arg_3_0.frontCount > 0 and arg_3_0.frontCount % 2 == 1, "CardCarouselRect: frontCount must be a positive odd integer")

	arg_3_0.frontRadius = (arg_3_0.frontCount - 1) * 0.5

	assert(arg_3_0.spacing > 0, "CardCarouselRect: spacing must be > 0")
	assert(arg_3_0.sideScale > 0, "CardCarouselRect: sideScale must be > 0")
	assert(arg_3_0.sidePerspective >= 0 and arg_3_0.sidePerspective <= 0.5, "CardCarouselRect: sidePerspective must be between 0 and 0.5")
	assert(arg_3_0.sidePerspective == 0 or not IsNil(arg_3_0.perspectiveMaterial), "CardCarouselRect: perspectiveMaterial is required when perspective is enabled")

	arg_3_0.sideDarkness = var_0_3(arg_3_0.sideDarkness)

	local var_3_0 = arg_3_0.itemTpl:Find(arg_3_0.shadePath)

	assert(not IsNil(var_3_0) and not IsNil(var_3_0:GetComponent(typeof(Image))), "CardCarouselRect: itemTpl needs a black Image child at " .. arg_3_0.shadePath)

	arg_3_0.items = {}
	arg_3_0.running = false
	arg_3_0.moving = false
	arg_3_0.disposed = false

	arg_3_0:_InitPosition()
	setActive(arg_3_0.itemTpl, false)
end

function var_0_0._InitPosition(arg_4_0)
	local var_4_0 = arg_4_0.itemTpl.sizeDelta

	assert(var_4_0.x > 0 and var_4_0.y > 0, "CardCarouselRect: itemTpl must have a fixed positive size")

	local var_4_1 = var_4_0.x + (arg_4_0.frontCount - 1) * arg_4_0.spacing
	local var_4_2 = arg_4_0.container.anchoredPosition
	local var_4_3 = arg_4_0.container.pivot
	local var_4_4 = Vector2(var_4_2.x + (0.5 - var_4_3.x) * var_4_1, var_4_2.y + (0.5 - var_4_3.y) * var_4_0.y)

	arg_4_0.container.pivot = Vector2(0.5, 0.5)
	arg_4_0.container.sizeDelta = Vector2(var_4_1, var_4_0.y)
	arg_4_0.container.anchoredPosition = var_4_4
end

function var_0_0._Prepare(arg_5_0, arg_5_1)
	arg_5_1.anchorMin = Vector2(0.5, 0.5)
	arg_5_1.anchorMax = Vector2(0.5, 0.5)
	arg_5_1.pivot = Vector2(0.5, 0.5)

	local var_5_0 = arg_5_1:Find(arg_5_0.shadePath)
	local var_5_1 = var_5_0:GetComponent(typeof(Image))

	var_5_1.raycastTarget = false

	setActive(var_5_0, true)
	var_5_0:SetAsLastSibling()

	local var_5_2 = {
		tf = arg_5_1,
		group = GetOrAddComponent(arg_5_1, typeof(CanvasGroup)),
		shade = var_5_1
	}

	arg_5_0:_RefreshItemPerspective(var_5_2)

	return var_5_2
end

function var_0_0._RefreshItemPerspective(arg_6_0, arg_6_1)
	if arg_6_0.sidePerspective == 0 then
		return
	end

	if arg_6_1.perspective then
		arg_6_1.perspective:Refresh()
	else
		arg_6_1.perspective = var_0_1.New(arg_6_1.tf, arg_6_0.perspectiveMaterial)
	end
end

function var_0_0._RefreshPerspective(arg_7_0)
	for iter_7_0, iter_7_1 in ipairs(arg_7_0.items) do
		arg_7_0:_RefreshItemPerspective(iter_7_1)
	end
end

function var_0_0.ClearPerspective(arg_8_0)
	for iter_8_0, iter_8_1 in ipairs(arg_8_0.items) do
		if iter_8_1.perspective then
			iter_8_1.perspective:Dispose()

			iter_8_1.perspective = nil
		end
	end
end

function var_0_0.AddItem(arg_9_0)
	assert(not arg_9_0.disposed, "CardCarouselRect has been disposed")
	arg_9_0:_StopTimer()
	arg_9_0:_CancelAnimation()

	local var_9_0 = cloneTplTo(arg_9_0.itemTpl, arg_9_0.container)

	table.insert(arg_9_0.items, arg_9_0:_Prepare(var_9_0))
	arg_9_0:_RefreshPerspective()
	arg_9_0:_Render(0)

	if arg_9_0.running then
		arg_9_0:_Schedule()
	end

	return var_9_0
end

function var_0_0._Bounds(arg_10_0)
	local var_10_0 = #arg_10_0.items
	local var_10_1 = arg_10_0.frontRadius + 1
	local var_10_2 = -math.min(var_10_1, math.floor((var_10_0 - 1) / 2))
	local var_10_3 = var_10_2 + var_10_0 - 1
	local var_10_4 = math.min(var_10_1, var_10_3)

	return var_10_2, var_10_3, var_10_4, (var_10_2 + var_10_4) * 0.5
end

function var_0_0._RenderItem(arg_11_0, arg_11_1, arg_11_2, arg_11_3)
	if IsNil(arg_11_1.tf) then
		return
	end

	local var_11_0, var_11_1, var_11_2, var_11_3 = arg_11_0:_Bounds()
	local var_11_4 = arg_11_2 - var_11_3
	local var_11_5 = var_0_3(math.abs(var_11_4) - arg_11_0.frontRadius)
	local var_11_6 = 1 + (arg_11_0.sideScale - 1) * var_11_5
	local var_11_7 = var_11_4 < 0 and -1 or 1
	local var_11_8 = var_0_3(math.min(arg_11_2 - var_11_0 + 1, var_11_2 + 1 - arg_11_2))

	arg_11_1.tf.anchoredPosition3D = Vector3(var_11_4 * arg_11_0.spacing, var_11_5 * arg_11_0.sideOffsetY, 0)
	arg_11_1.tf.localScale = Vector3(var_11_6, var_11_6, 1)
	arg_11_1.tf.localEulerAngles = Vector3(0, -var_11_7 * var_11_5 * arg_11_0.sideAngleY, var_11_7 * var_11_5 * arg_11_0.sideAngleZ)
	arg_11_1.group.alpha = var_11_8
	arg_11_1.group.interactable = not arg_11_3 and not arg_11_0.moving and var_11_8 > 0.99
	arg_11_1.group.blocksRaycasts = arg_11_1.group.interactable
	arg_11_1.shade.color = Color.New(0, 0, 0, var_11_5 * arg_11_0.sideDarkness)

	if arg_11_1.perspective then
		arg_11_1.perspective:Apply(var_11_7 * var_11_5 * arg_11_0.sidePerspective)
	end
end

function var_0_0._Render(arg_12_0, arg_12_1)
	if #arg_12_0.items == 0 then
		return
	end

	local var_12_0, var_12_1 = arg_12_0:_Bounds()

	for iter_12_0, iter_12_1 in ipairs(arg_12_0.items) do
		arg_12_0:_RenderItem(iter_12_1, var_12_0 + iter_12_0 - 1 - arg_12_1, false)
	end

	if arg_12_0.ghost then
		arg_12_0:_RenderItem(arg_12_0.ghost, var_12_1 + 1 - arg_12_1, true)
	end
end

function var_0_0._DestroyGhost(arg_13_0)
	if arg_13_0.ghost then
		if arg_13_0.ghost.perspective then
			arg_13_0.ghost.perspective:Dispose()
		end

		if not IsNil(arg_13_0.ghost.tf) then
			setActive(arg_13_0.ghost.tf, false)
			Object.Destroy(go(arg_13_0.ghost.tf))
		end

		arg_13_0.ghost = nil
	end
end

function var_0_0.Next(arg_14_0)
	if arg_14_0.disposed or arg_14_0.moving or #arg_14_0.items < 2 then
		return false
	end

	if IsNil(arg_14_0.container) or not go(arg_14_0.container).activeInHierarchy then
		arg_14_0:Stop()

		return false
	end

	arg_14_0:_StopTimer()
	arg_14_0:_RefreshPerspective()

	local var_14_0, var_14_1, var_14_2 = arg_14_0:_Bounds()

	if var_14_1 == var_14_2 then
		arg_14_0.ghost = arg_14_0:_Prepare(cloneTplTo(arg_14_0.items[1].tf, arg_14_0.container))
	end

	arg_14_0.moving = true

	arg_14_0:_Render(0)

	arg_14_0.tweenId = LeanTween.value(go(arg_14_0.container), 0, 1, arg_14_0.moveTime):setEase(LeanTweenType.easeInOutSine):setIgnoreTimeScale(true):setOnUpdate(System.Action_float(function(arg_15_0)
		arg_14_0:_Render(arg_15_0)
	end)):setOnComplete(System.Action(function()
		arg_14_0.tweenId = nil

		table.insert(arg_14_0.items, table.remove(arg_14_0.items, 1))

		arg_14_0.moving = false

		arg_14_0:_DestroyGhost()
		arg_14_0:_Render(0)

		if arg_14_0.running then
			arg_14_0:_Schedule()
		end
	end)).id

	return true
end

function var_0_0._StopTimer(arg_17_0)
	if arg_17_0.timer then
		arg_17_0.timer:Stop()

		arg_17_0.timer = nil
	end
end

function var_0_0._Schedule(arg_18_0)
	arg_18_0:_StopTimer()

	if not arg_18_0.running or #arg_18_0.items < 2 then
		return
	end

	arg_18_0.timer = Timer.New(function()
		arg_18_0.timer = nil

		arg_18_0:Next()
	end, arg_18_0.interval, 1, false)

	arg_18_0.timer:Start()
end

function var_0_0.Start(arg_20_0)
	assert(not arg_20_0.disposed, "CardCarouselRect has been disposed")
	arg_20_0:_RefreshPerspective()

	if arg_20_0.running then
		return
	end

	arg_20_0.running = true

	if not arg_20_0.moving then
		arg_20_0:_Schedule()
	end
end

function var_0_0._CancelAnimation(arg_21_0)
	if arg_21_0.tweenId ~= nil then
		LeanTween.cancel(arg_21_0.tweenId)

		arg_21_0.tweenId = nil
	end

	arg_21_0.moving = false

	arg_21_0:_DestroyGhost()
	arg_21_0:_Render(0)
end

function var_0_0.Stop(arg_22_0)
	arg_22_0.running = false

	arg_22_0:_StopTimer()
	arg_22_0:_CancelAnimation()
end

function var_0_0.Dispose(arg_23_0)
	if arg_23_0.disposed then
		return
	end

	arg_23_0:Stop()
	arg_23_0:ClearPerspective()

	arg_23_0.disposed = true

	for iter_23_0, iter_23_1 in ipairs(arg_23_0.items) do
		if not IsNil(iter_23_1.tf) then
			setActive(iter_23_1.tf, false)
			Object.Destroy(go(iter_23_1.tf))
		end
	end

	arg_23_0.items = {}
end

return var_0_0
