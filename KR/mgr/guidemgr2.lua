pg = pg or {}
pg.GuideMgr2 = singletonClass("GuideMgr2")

local var_0_0 = pg.GuideMgr2
local var_0_1 = createLog("GuideMgr2", LOG_GUIDE2)

var_0_0.ENABLE_GUIDE = true
var_0_0.MANAGER_STATE = {
	LOADING = 0,
	STOP = 3,
	IDLE = 1,
	BUSY = 2
}

local var_0_2 = 0.1
local var_0_3 = 0.5
local var_0_4 = 1
local var_0_5 = 2
local var_0_6 = 3
local var_0_7 = 4
local var_0_8 = 5
local var_0_9 = 1
local var_0_10 = 2
local var_0_11 = 3
local var_0_12 = 6
local var_0_13 = {
	MODE2 = 2,
	MODE1 = 1
}
local var_0_14 = 3
local var_0_15 = 0.5
local var_0_16 = require("GameCfg.guide.style")
local var_0_17 = require("GameCfg.guide.commonEvent")

function var_0_0.Init(arg_1_0, arg_1_1)
	print("initializing guide2 manager...")

	arg_1_0.managerState = var_0_0.MANAGER_STATE.LOADING, PoolMgr.GetInstance():GetUI("GuideUI", true, function(arg_2_0)
		arg_1_0._go = arg_2_0

		arg_1_0._go:SetActive(false)

		arg_1_0.UIOverlay = tf(GameObject.Find("Overlay/UIOverlay"))

		arg_1_0._go.transform:SetParent(arg_1_0.UIOverlay, false)

		arg_1_0.guiderTF = findTF(arg_1_0._go, "Guider")
		arg_1_0.styleTF1 = findTF(arg_1_0.guiderTF, "mode1")
		arg_1_0.styleTF2 = findTF(arg_1_0.guiderTF, "mode2")

		SetActive(arg_1_0.guiderTF, false)

		arg_1_0._bg = findTF(arg_1_0._go, "BG")
		arg_1_0.bgAlpha = arg_1_0._bg:GetComponent(typeof(CanvasGroup))
		arg_1_0.fingerTF = findTF(arg_1_0._go, "finger")

		SetActive(arg_1_0.fingerTF, false)

		arg_1_0.fingerSprites = {}

		eachChild(findTF(arg_1_0._go, "resources"), function(arg_3_0)
			local var_3_0 = arg_3_0:GetComponent(typeof(Image)).sprite

			table.insert(arg_1_0.fingerSprites, var_3_0)
		end)

		arg_1_0.horizontalSlip = arg_1_0._go:GetComponent(typeof(HorizontalSlip))
		arg_1_0.managerState = var_0_0.MANAGER_STATE.IDLE

		pg.GuideMgr.GetInstance():Init(arg_1_1)
	end)
end

function var_0_0.updateCurrentGuideStep(arg_4_0, arg_4_1)
	var_0_1("current guide index--->" .. arg_4_1)

	if not var_0_0.ENABLE_GUIDE or arg_4_1 >= GUIDE_FINALE then
		arg_4_0:AbortGuide("disable guide")

		return
	end

	local var_4_0
	local var_4_1 = arg_4_1 == 0 and 1 or require("GameCfg.guide.G" .. arg_4_1).nextId

	var_0_1("load Guider id =======" .. var_4_1)

	if var_4_1 >= GUIDE_FINALE then
		arg_4_0:AbortGuide("nextId greater than final", true)

		return
	end

	local var_4_2 = require("GameCfg.guide.G" .. var_4_1)

	if var_4_2.condition then
		local var_4_3 = arg_4_0:passGuider(var_4_2.condition)
		local var_4_4 = true

		if var_4_2.condition_1 then
			var_4_4 = arg_4_0:passGuider(var_4_2.condition_1)
		end

		if not var_4_3 or not var_4_4 then
			var_0_1("<color=red>条件不符合。。。。load next id>></color>" .. var_4_2.nextId)
			arg_4_0:updateCurrentGuideStep(var_4_2.id)

			return
		end
	end

	arg_4_0.currentGuide = var_4_2
	arg_4_0.curEvents = Clone(arg_4_0.currentGuide.events)
end

function var_0_0.passGuider(arg_5_0, arg_5_1)
	local var_5_0 = getProxy(arg_5_1[1])

	if var_5_0 then
		local var_5_1 = var_5_0[arg_5_1[2]](var_5_0, arg_5_1[5])

		if not arg_5_0:Match(arg_5_1[3], var_5_1, arg_5_1[4]) then
			return false
		end
	end

	return true
end

local var_0_18 = 807

function var_0_0.updateSystemGuideStep(arg_6_0, arg_6_1)
	var_0_1("load System Guider id =======" .. arg_6_1)

	arg_6_0.currentGuide = require("GameCfg.guide.G" .. arg_6_1)

	if arg_6_0.currentGuide.condition and not arg_6_0:passGuider(arg_6_0.currentGuide.condition) then
		if arg_6_0.currentGuide.nextId > var_0_18 then
			arg_6_0:AbortGuide("system guide finished", true, arg_6_0.currentGuide.id)
		else
			arg_6_0:updateSystemGuideStep(arg_6_0.currentGuide.nextId)
		end

		return
	end

	arg_6_0.curEvents = Clone(arg_6_0.currentGuide.events)
end

function var_0_0.dispatch(arg_7_0, arg_7_1)
	local var_7_0 = arg_7_1.func

	if not arg_7_0.curEvents then
		var_0_1("disable guider")

		if var_7_0 then
			var_7_0()
		end

		return
	end

	if not arg_7_0.currentGuide.permit and (not var_0_0.ENABLE_GUIDE or arg_7_0.currentGuide.id >= GUIDE_FINALE) then
		var_0_1("disable guider...")
		var_0_1(arg_7_0.curEvents)
		var_0_1(arg_7_0.currentGuide)

		if var_7_0 then
			var_7_0()
		end

		return
	end

	var_0_1("Event name ===" .. arg_7_1.event)

	local var_7_1 = arg_7_0.curEvents[arg_7_1.event]

	if not var_7_1 then
		var_0_1("should exist event...." .. arg_7_1.event)

		if var_7_0 then
			var_7_0()
		end

		return
	end

	if var_7_1.commonEvent then
		local var_7_2 = var_0_17[var_7_1.commonEvent]

		var_7_1.action = var_7_2.action
		var_7_1.viewComponent = var_7_2.viewComponent
	end

	if arg_7_0.managerState ~= var_0_0.MANAGER_STATE.IDLE then
		var_0_1("manager busy...")

		if var_7_0 then
			var_7_0()
		end

		return
	end

	local var_7_3 = defaultValue(arg_7_1.checkView, true)
	local var_7_4 = var_7_1.viewComponent

	if var_7_3 and arg_7_1.viewComponent ~= var_7_4 then
		var_0_1("not in the current scene...")
		var_0_1("data view == " .. arg_7_1.viewComponent)
		var_0_1("event view == " .. var_7_4)

		if var_7_0 then
			var_7_0()
		end

		return
	end

	if var_7_1.condition and arg_7_0:condition(arg_7_1, var_7_1) == false then
		if var_7_1.branch and arg_7_0:condition(arg_7_1, var_7_1.branch) then
			if var_7_1.branch.rockBack then
				pg.m02:sendNotification(GAME.UPDATE_GUIDE_INDEX, {
					index = var_7_1.branch.rockBack
				})
			end

			if var_7_1.branch.newEvent then
				local var_7_5 = var_7_1.branch.newEvent

				arg_7_0:dispatch({
					viewComponent = var_7_5.viewComponent,
					event = var_7_5.name,
					data = var_7_5.data
				})
			end
		end

		if var_7_1.failEvent then
			arg_7_0:dispatchNewEvent(var_7_1.failEvent)
		end

		if var_7_0 then
			var_7_0()
		end

		return
	end

	if var_7_1.verify and not arg_7_0:verify(var_7_1.verify) then
		if var_7_0 then
			var_7_0()
		end

		return
	end

	arg_7_0:startGuide(var_7_1, arg_7_1, var_7_0)
end

function var_0_0.startGuide(arg_8_0, arg_8_1, arg_8_2, arg_8_3)
	pg.DelegateInfo.New(arg_8_0)

	arg_8_0.waitProcess = coroutine.wrap(function()
		var_0_1("start guider .......")

		arg_8_0.managerState = var_0_0.MANAGER_STATE.BUSY

		pg.m02:sendNotification(GAME.START_GUIDE)
		arg_8_0._go.transform:SetAsLastSibling()
		arg_8_0._go:SetActive(true)
		SetActive(arg_8_0.fingerTF, false)

		arg_8_0.bgAlpha.alpha = 0.2

		if arg_8_2.isView then
			arg_8_0.checkViewHandle = arg_8_2.viewComponent

			coroutine.yield()
		end

		arg_8_0.waitProcess = nil

		arg_8_0:doCurrEvent(arg_8_1, arg_8_3)

		arg_8_0.PreEvent = arg_8_2.event
	end)

	arg_8_0.waitProcess()
end

function var_0_0.dispatchLoaded(arg_10_0, arg_10_1)
	if arg_10_0.checkViewHandle and arg_10_1.viewComponent == arg_10_0.checkViewHandle and arg_10_0.waitProcess then
		Canvas.ForceUpdateCanvases()
		arg_10_0.waitProcess()

		arg_10_0.checkViewHandle = nil
	end
end

function var_0_0.condition(arg_11_0, arg_11_1, arg_11_2)
	for iter_11_0, iter_11_1 in ipairs(arg_11_2.condition) do
		local var_11_0

		if iter_11_1[4] == var_0_9 then
			var_11_0 = arg_11_1.arg
		elseif iter_11_1[4] == var_0_10 then
			var_11_0 = arg_11_1.data
		elseif iter_11_1[4] == var_0_11 then
			var_11_0 = arg_11_0
		elseif iter_11_1[4] == var_0_12 then
			var_11_0 = ys.Battle.BattleDataProxy.GetInstance():GetStatistics()
		end

		if arg_11_0:Match(iter_11_1[2], var_11_0[iter_11_1[1]], iter_11_1[3]) == false then
			var_0_1("condition mismatch.......")
			var_0_1(var_11_0[iter_11_1[1]])
			var_0_1(iter_11_1[3])

			return false
		end
	end

	return true
end

function var_0_0.verify(arg_12_0, arg_12_1)
	local var_12_0 = arg_12_0.currentGuide.verify.condition
	local var_12_1 = getProxy(var_12_0[1])
	local var_12_2 = var_12_1[var_12_0[2]](var_12_1)

	if not arg_12_0:Match(var_12_0[3], var_12_2, var_12_0[4]) then
		var_0_1("verify failed.......")

		if arg_12_1.action then
			arg_12_0:dispatchNewEvent(arg_12_1)
		else
			arg_12_0:dispatchNewEvent(arg_12_0.currentGuide.verify)
		end

		if arg_12_1.closePath then
			local var_12_3 = GameObject.Find(arg_12_1.closePath)

			if not IsNil(var_12_3) then
				triggerButton(var_12_3)
			end
		end

		return false
	end

	if arg_12_1.continue then
		local var_12_4 = arg_12_1.continue.condition
		local var_12_5 = getProxy(var_12_4[1])
		local var_12_6 = var_12_5[var_12_4[2]](var_12_5)

		if not arg_12_0:Match(var_12_4[3], var_12_6, var_12_4[4]) then
			arg_12_0:dispatchNewEvent(arg_12_1.continue)

			return false
		end
	end

	var_0_1("verify successed.......")

	return true
end

function var_0_0.doCurrEvent(arg_13_0, arg_13_1, arg_13_2)
	local var_13_0 = table.getCount(arg_13_1.action or {})

	if var_13_0 == 0 or var_13_0 == 1 and arg_13_1.action.newEvent then
		arg_13_0:finishCurrEvent(arg_13_1, arg_13_2)
		arg_13_0:dispatchNewEvent(arg_13_1)

		return
	end

	if arg_13_1.uiWait then
		arg_13_0.interactive = false
		arg_13_0.waitTimer = Timer.New(function()
			arg_13_0.interactive = true

			arg_13_0.waitTimer:Stop()

			arg_13_0.waitTimer = nil
		end, arg_13_1.uiWait, 1)

		arg_13_0.waitTimer:Start()
	else
		arg_13_0.interactive = true
	end

	onButton(arg_13_0, arg_13_0._go, function()
		if not arg_13_0.interactive then
			var_0_1("ui mask............")

			return
		end

		arg_13_0:finishCurrEvent(arg_13_1, arg_13_2)
		arg_13_0:dispatchNewEvent(arg_13_1)

		if arg_13_1.action.say and arg_13_1.action.say.goScene then
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE[arg_13_1.action.say.goScene])
		end
	end, SFX_PANEL)
	setButtonEnabled(arg_13_0._go, not arg_13_1.action.ui)

	if arg_13_1.action.say then
		arg_13_0:updateContent(arg_13_1.action.say, arg_13_1.text)
	end

	SetActive(arg_13_0.guiderTF, arg_13_1.action.say and arg_13_1.action.say.text)

	if arg_13_1.action.ui then
		arg_13_0:updateUI(arg_13_1, arg_13_2)
	end
end

function var_0_0.finishCurrEvent(arg_16_0, arg_16_1, arg_16_2)
	if not arg_16_1.openUI then
		arg_16_0._go:SetActive(false)
	end

	if arg_16_1.updateIndex then
		pg.m02:sendNotification(GAME.UPDATE_GUIDE_INDEX, {
			cmd = true,
			index = arg_16_0.currentGuide.id
		})
	end

	pg.DelegateInfo.Dispose(arg_16_0)

	arg_16_0.bgAlpha.alpha = 0.2

	removeOnButton(arg_16_0._go)
	SetParent(arg_16_0.fingerTF, tf(arg_16_0._go), false)
	SetActive(arg_16_0.fingerTF, false)
	SetActive(arg_16_0.guiderTF, false)

	if arg_16_0.cloneTarget then
		SetActive(arg_16_0.cloneTarget, false)
		Destroy(arg_16_0.cloneTarget)

		arg_16_0.cloneTarget = nil
	end

	if arg_16_0.targetTimer then
		arg_16_0.targetTimer:Stop()

		arg_16_0.targetTimer = nil
	end

	if arg_16_0.contentTarget then
		SetActive(arg_16_0.contentTarget, false)
		Destroy(arg_16_0.contentTarget)

		arg_16_0.contentTarget = nil
	end

	if arg_16_1.redundancys then
		for iter_16_0, iter_16_1 in pairs(arg_16_1.redundancys) do
			local var_16_0 = arg_16_0.curEvents[iter_16_1]

			if var_16_0 and not var_16_0.retain then
				var_0_1("redundancy event remove......" .. iter_16_1)

				arg_16_0.curEvents[iter_16_1] = nil
			end
		end
	end

	if arg_16_1.finish then
		var_0_1("finish guider id == " .. arg_16_0.currentGuide.id)
		pg.m02:sendNotification(GAME.UPDATE_GUIDE_INDEX, {
			index = arg_16_0.currentGuide.id
		})

		if arg_16_1.finishEvent then
			pg.m02:sendNotification(GAME.GUIDE_FINISH)
		end
	end

	var_0_1("finish guider event")

	arg_16_0.managerState = var_0_0.MANAGER_STATE.IDLE

	if not arg_16_0.isWake then
		pg.m02:sendNotification(GAME.END_GUIDE)
	end

	if arg_16_1.enabelGuild then
		arg_16_0:AbortGuide("solt guild end ")
	end

	arg_16_0.isWake = nil

	if arg_16_2 then
		arg_16_2()
	end

	if arg_16_1.endEvent then
		var_0_1("new endEvent......")
		arg_16_0:startGuide(arg_16_1.endEvent[1], {})
	end

	if not arg_16_1.retain then
		for iter_16_2, iter_16_3 in pairs(arg_16_0.curEvents or {}) do
			if iter_16_3 == arg_16_1 then
				var_0_1("event remove......" .. iter_16_2)

				arg_16_0.curEvents[iter_16_2] = nil

				break
			end
		end
	end
end

function var_0_0.updateContent(arg_17_0, arg_17_1, arg_17_2)
	local var_17_0 = {}

	if arg_17_1.style then
		var_17_0 = arg_17_1.style
	elseif arg_17_1.commonStyle then
		var_17_0 = var_0_16[arg_17_1.commonStyle]
	end

	local var_17_1 = var_17_0.dir or 1
	local var_17_2 = var_17_0.mode or 1
	local var_17_3 = var_17_0.posX or 0
	local var_17_4 = var_17_0.posY or 0
	local var_17_5 = var_17_0.alpha or 0.8

	if var_17_0.ui then
		local var_17_6 = GameObject.Find(var_17_0.ui.path)

		arg_17_0.contentTarget = arg_17_0:cloneGO(var_17_6.gameObject, arg_17_0.UIOverlay, var_17_0.ui)

		onButton(arg_17_0, arg_17_0.contentTarget, function()
			triggerButton(arg_17_0._go)
		end)
	end

	SetActive(arg_17_0.styleTF1, var_17_2 == var_0_13.MODE1)
	SetActive(arg_17_0.styleTF2, var_17_2 == var_0_13.MODE2)

	local var_17_7

	if var_17_2 == var_0_13.MODE1 then
		var_17_7 = arg_17_0.styleTF1
	elseif var_17_2 == var_0_13.MODE2 then
		var_17_7 = arg_17_0.styleTF2
	end

	arg_17_0.bgAlpha.alpha = var_17_5

	local var_17_8 = var_17_1 == 1 and Vector3(1, 1, 1) or Vector3(-1, 1, 1)

	var_17_7.localScale = var_17_8

	local var_17_9 = var_17_7:Find("content")

	var_17_9.localScale = var_17_8

	local var_17_10 = arg_17_2 and arg_17_2 or arg_17_1.text or ""

	setText(var_17_9, var_17_10)
	arg_17_0:checkTextAlign(var_17_9)
	setAnchoredPosition(arg_17_0.guiderTF, Vector3(var_17_3, var_17_4, 0))
end

function var_0_0.checkTextAlign(arg_19_0, arg_19_1)
	local var_19_0 = arg_19_0:getTextRowNum(arg_19_1)
	local var_19_1 = arg_19_1:GetComponent(typeof(Text))

	if var_19_0 > 1 then
		var_19_1.alignment = TextAnchor.MiddleLeft
	else
		var_19_1.alignment = TextAnchor.MiddleCenter
	end
end

function var_0_0.getTextRowNum(arg_20_0, arg_20_1)
	local var_20_0 = arg_20_1:GetComponent(typeof(Text))
	local var_20_1 = var_20_0.text

	var_20_0.text = ""

	local var_20_2 = var_20_0.preferredHeight

	var_20_0.text = var_20_1

	return math.floor(var_20_0.preferredHeight / var_20_2)
end

function var_0_0.updateUI(arg_21_0, arg_21_1, arg_21_2)
	local var_21_0 = arg_21_1.action.ui
	local var_21_1 = arg_21_1.action.ui.triggerType

	if arg_21_0.cloneTimer then
		arg_21_0.cloneTimer:Stop()

		arg_21_0.cloneTimer = nil
	end

	if var_21_0.delay then
		arg_21_0:addTimer(var_21_0.delay, function()
			arg_21_0:StartSearch(arg_21_1, arg_21_2)
		end)
	else
		arg_21_0:StartSearch(arg_21_1, arg_21_2)
	end
end

function var_0_0.cloneGO(arg_23_0, arg_23_1, arg_23_2, arg_23_3)
	local var_23_0 = tf(Instantiate(arg_23_1))

	var_23_0.sizeDelta = tf(arg_23_1).sizeDelta

	SetActive(var_23_0, true)
	var_23_0:SetParent(arg_23_2, false)

	if arg_23_3.pos then
		var_23_0.localPosition = Vector3(arg_23_3.pos.x or tf(arg_23_1).localPosition.x, arg_23_3.pos.y, 0)
	else
		if arg_23_0.targetTimer then
			arg_23_0.targetTimer:Stop()

			arg_23_0.targetTimer = nil
		end

		arg_23_0.targetTimer = Timer.New(function()
			if not IsNil(arg_23_1) and not IsNil(var_23_0) then
				var_23_0.position = arg_23_1.transform.position

				local var_24_0 = var_23_0.localPosition

				var_23_0.localPosition = Vector3(var_24_0.x, var_24_0.y, 0)
			end
		end, 0.5, -1)

		arg_23_0.targetTimer:Start()
		arg_23_0.targetTimer.func()
	end

	local var_23_1 = arg_23_3.scale or 1

	var_23_0.localScale = Vector3(var_23_1, var_23_1, var_23_1)

	if arg_23_3.eulerAngles then
		var_23_0.eulerAngles = Vector3(arg_23_3.eulerAngles[1], arg_23_3.eulerAngles[2], arg_23_3.eulerAngles[3])
	else
		var_23_0.eulerAngles = Vector3(0, 0, 0)
	end

	if arg_23_3.clearColor then
		var_23_0:GetComponent(typeof(Image)).color = Color.New(0, 0, 0, 0)
	end

	return var_23_0
end

function var_0_0.StartSearch(arg_25_0, arg_25_1, arg_25_2)
	local var_25_0 = arg_25_1.action.ui
	local var_25_1 = var_25_0.path

	if var_25_0.condition then
		local var_25_2 = getProxy(var_25_0.condition[1])
		local var_25_3 = var_25_2[var_25_0.condition[2]](var_25_2)

		if arg_25_0:Match(var_25_0.condition[3], var_25_3, var_25_0.condition[4]) then
			var_25_1 = var_25_0.path_1
		end
	end

	local var_25_4 = GameObject.Find(var_25_1)

	if IsNil(var_25_4) then
		arg_25_0:ReSearchTarget(var_25_1, function()
			arg_25_0:StartSearch(arg_25_1, arg_25_2)
		end, function()
			arg_25_0:AbortGuide("target is nil>>1" .. var_25_1, true)
		end, var_0_15, var_0_14)

		return
	end

	if var_25_0.tweenPath then
		var_0_1("tweenPath>>>>" .. var_25_0.tweenPath)

		local var_25_5 = var_0_3
		local var_25_6 = GameObject.Find(var_25_0.tweenPath)

		if LeanTween.isTweening(var_25_6) then
			var_25_5 = LeanTween.getTakeTime(var_25_6)

			var_0_1("tweenPath time : " .. var_25_5)
			assert(var_25_5 > 0, "tween time less than zero")
		else
			var_0_1("<color=red> no animating >>> </color>" .. var_25_6.name)
		end

		arg_25_0:addTimer(var_25_5, function()
			arg_25_0:SearchTarget(var_25_4, arg_25_1, arg_25_2)
		end)
	else
		arg_25_0:SearchTarget(var_25_4, arg_25_1, arg_25_2)
	end
end

function var_0_0.SearchTarget(arg_29_0, arg_29_1, arg_29_2, arg_29_3)
	local var_29_0 = arg_29_2.action.ui

	arg_29_1 = tf(arg_29_1)

	if var_29_0.childIndex then
		if var_29_0.childIndex == "#" then
			if arg_29_1.childCount == 0 then
				arg_29_0:AbortGuide("childCount is zero", true)

				return
			end

			local var_29_1

			for iter_29_0 = 0, arg_29_1.childCount - 1 do
				local var_29_2 = arg_29_1:GetChild(iter_29_0)

				if var_29_2.gameObject.name ~= "-1" then
					var_29_1 = var_29_2
				end
			end

			arg_29_1 = var_29_1
		elseif var_29_0.childIndex == "*" then
			arg_29_1 = arg_29_1:Find(arg_29_0:GetFlagShipId())
		elseif var_29_0.childIndex == "%" then
			arg_29_1 = arg_29_1:Find(arg_29_0:getDailyId())
		else
			local var_29_3 = 0

			for iter_29_1 = 0, arg_29_1.childCount - 1 do
				local var_29_4 = arg_29_1:GetChild(iter_29_1)

				if var_29_4.gameObject.activeSelf then
					if var_29_3 == var_29_0.childIndex then
						arg_29_1 = var_29_4

						break
					end

					var_29_3 = var_29_3 + 1
				end
			end
		end

		if IsNil(arg_29_1) then
			arg_29_0:AbortGuide("target is nil>>2>>>childIndex>>>" .. var_29_0.childIndex, true)

			return
		end
	end

	if var_29_0.hide ~= nil then
		SetActive(arg_29_1, not var_29_0.hide)

		if var_29_0.hidePaths then
			for iter_29_2, iter_29_3 in ipairs(var_29_0.hidePaths) do
				SetActive(GameObject.Find(iter_29_3), not var_29_0.hide)
			end
		end

		arg_29_0:finishCurrEvent(arg_29_2, arg_29_3)
		arg_29_0:dispatchNewEvent(arg_29_2)
	else
		arg_29_0.cloneTarget = arg_29_0:cloneGO(arg_29_1.gameObject, arg_29_0.UIOverlay, var_29_0)

		arg_29_0:addTargetListener(arg_29_1, arg_29_2)
		arg_29_0:setFinger(arg_29_1, arg_29_0.cloneTarget, var_29_0)
	end
end

function var_0_0.ReSearchTarget(arg_30_0, arg_30_1, arg_30_2, arg_30_3, arg_30_4, arg_30_5)
	local var_30_0 = 0
	local var_30_1 = Time.realtimeSinceStartup

	local function var_30_2()
		arg_30_0.searchTimer:Stop()

		arg_30_0.searchTimer = nil
	end

	arg_30_0.searchTimer = Timer.New(function()
		var_0_1("ReSearchTarget.....>>" .. var_30_0)

		local var_32_0 = GameObject.Find(arg_30_1)

		if not IsNil(var_32_0) then
			if arg_30_2 then
				arg_30_2()
			end

			var_30_2()
		end

		var_30_0 = var_30_0 + 1

		if var_30_0 == arg_30_5 and IsNil(var_32_0) then
			var_0_1("cost time>>>" .. Time.realtimeSinceStartup - var_30_1)

			if arg_30_3 then
				arg_30_3()
			end

			var_30_2()
		end
	end, arg_30_4, arg_30_5)

	arg_30_0.searchTimer:Start()
end

function var_0_0.addTimer(arg_33_0, arg_33_1, arg_33_2)
	if arg_33_0.cloneTimer then
		arg_33_0.cloneTimer:Stop()

		arg_33_0.cloneTimer = nil
	end

	arg_33_0.cloneTimer = Timer.New(function()
		arg_33_0.cloneTimer:Stop()

		arg_33_0.cloneTimer = nil

		if arg_33_2 then
			arg_33_2()
		end
	end, arg_33_1 + var_0_2, 1)

	arg_33_0.cloneTimer:Start()
end

function var_0_0.setFinger(arg_35_0, arg_35_1, arg_35_2, arg_35_3)
	SetActive(arg_35_0.fingerTF, true)

	local var_35_0 = arg_35_1.sizeDelta.x / 2
	local var_35_1 = arg_35_1.sizeDelta.y / 2
	local var_35_2 = arg_35_3.scale and 1 / arg_35_3.scale or 1

	arg_35_0.fingerTF.localScale = Vector3(var_35_2, var_35_2, 1)

	if LeanTween.isTweening(go(arg_35_0.fingerTF)) then
		LeanTween.cancel(go(arg_35_0.fingerTF))
	end

	local var_35_3 = arg_35_3.fingerPos and Vector3(arg_35_3.fingerPos.posX, arg_35_3.fingerPos.posY, 0) or Vector3(var_35_0, -var_35_1, 0)

	if arg_35_2 then
		arg_35_0.fingerTF:SetParent(arg_35_2, false)
	end

	setAnchoredPosition(arg_35_0.fingerTF, var_35_3)
	LeanTween.play(arg_35_0.fingerTF, arg_35_0.fingerSprites):setLoopPingPong()
end

function var_0_0.addTargetListener(arg_36_0, arg_36_1, arg_36_2)
	local var_36_0 = arg_36_2.action.ui
	local var_36_1

	if var_36_0.childPath then
		var_36_1 = findTF(arg_36_1, var_36_0.childPath)
	elseif var_36_0.eventPath then
		var_36_1 = findTF(arg_36_1, var_36_0.eventPath)
	else
		var_36_1 = arg_36_1
	end

	local var_36_2 = var_36_0.triggerType and var_36_0.triggerType[1] or var_0_4

	arg_36_0.lastTriggleType = var_36_2

	eachChild(arg_36_0.cloneTarget, function(arg_37_0)
		GetOrAddComponent(arg_37_0, typeof(CanvasGroup)).blocksRaycasts = false
	end)

	if arg_36_0.cloneTarget:GetComponent(typeof(Image)) == nil then
		go(arg_36_0.cloneTarget):AddComponent(typeof(Image)).color = Color(0, 0, 0, 0)
	end

	if var_36_2 == var_0_4 then
		onButton(arg_36_0, arg_36_0.cloneTarget, function()
			arg_36_0:finishCurrEvent(arg_36_2, callback)

			if not var_36_0.verify or not not arg_36_0:verify(var_36_0.verify) then
				local var_38_0 = arg_36_2

				if var_36_0.clickCondition and not arg_36_0:passGuider(var_36_0.clickCondition) then
					var_38_0 = var_36_0
				end

				if not IsNil(var_36_1) then
					triggerButton(var_36_1)
				end

				arg_36_0:dispatchNewEvent(var_38_0)
			end
		end, SFX_PANEL)
	elseif var_36_2 == var_0_5 then
		onToggle(arg_36_0, arg_36_0.cloneTarget, function(arg_39_0)
			if arg_39_0 then
				arg_36_0:finishCurrEvent(arg_36_2, callback)

				if not var_36_0.verify or not not arg_36_0:verify(var_36_0.verify) then
					local var_39_0 = arg_36_2

					if var_36_0.clickCondition and not arg_36_0:passGuider(var_36_0.clickCondition) then
						var_39_0 = var_36_0
					end

					if not IsNil(var_36_1) then
						triggerToggle(var_36_1, var_36_0.triggerType[2] or true)
					end

					arg_36_0:dispatchNewEvent(var_39_0)
				end
			end
		end, SFX_PANEL)
	elseif var_36_2 == var_0_6 or var_36_2 == var_0_8 then
		local var_36_3 = arg_36_0.cloneTarget:GetComponent(typeof(EventTriggerListener))
		local var_36_4 = arg_36_1:GetComponent(typeof(EventTriggerListener))
		local var_36_5 = true
		local var_36_6 = 0
		local var_36_7 = var_36_2 == var_0_8

		if var_36_7 then
			var_36_5 = false
		end

		var_36_3:AddPointUpFunc(function(arg_40_0, arg_40_1)
			if Time.time - var_36_6 > (var_36_0.triggerType[2] or 0.5) and var_36_7 then
				var_36_5 = true
			end

			var_36_4:OnPointerUp(arg_40_1)

			if var_36_5 then
				arg_36_0:finishCurrEvent(arg_36_2, callback)
			else
				pg.m02:sendNotification(GAME.START_GUIDE)
			end
		end)
		var_36_3:AddPointDownFunc(function(arg_41_0, arg_41_1)
			var_36_6 = Time.time

			var_36_4:OnPointerDown(arg_41_1)

			if var_36_7 and var_36_0.wake then
				pg.m02:sendNotification(GAME.END_GUIDE)

				arg_36_0.isWake = true
			end

			playSoundEffect(SFX_PANEL)
		end)
	elseif var_36_2 == var_0_7 then
		GetOrAddComponent(go(arg_36_0.cloneTarget), typeof(EventTriggerListener)):AddPointDownFunc(function(arg_42_0, arg_42_1)
			arg_36_0:finishCurrEvent(arg_36_2, callback)
			playSoundEffect(SFX_PANEL)
		end)
	end
end

function var_0_0.dispatchNewEvent(arg_43_0, arg_43_1)
	var_0_1("newEvent ready.....")

	if arg_43_0.managerState == var_0_0.MANAGER_STATE.IDLE then
		var_0_1(arg_43_1.action.newEvent)

		local var_43_0 = arg_43_1.action.newEvent

		if var_43_0 then
			var_0_1("start dispatch new event.....")
			arg_43_0:dispatch({
				viewComponent = var_43_0.viewComponent,
				event = var_43_0.name,
				data = var_43_0.data,
				isView = var_43_0.isView
			})
		else
			var_0_1("newEvent dispatch failed>>>no event.....")
		end
	else
		var_0_1("newEvent dispatch failed>> mgr busy.....")
	end

	if arg_43_1.inject then
		assert(arg_43_1.retain, "必须保留事件")

		local var_43_1 = arg_43_0.curEvents[arg_43_1.inject]

		arg_43_1.action = var_43_1.action
		arg_43_1.viewComponent = var_43_1.viewComponent
	end
end

function var_0_0.Match(arg_44_0, arg_44_1, arg_44_2, arg_44_3)
	if arg_44_1 == "=" then
		return arg_44_2 == arg_44_3
	elseif arg_44_1 == "<" then
		return arg_44_2 < arg_44_3
	elseif arg_44_1 == ">" then
		return arg_44_3 < arg_44_2
	elseif arg_44_1 == "<=" then
		return arg_44_2 <= arg_44_3
	elseif arg_44_1 == ">=" then
		return arg_44_3 <= arg_44_2
	elseif arg_44_1 == "~=" then
		return arg_44_2 ~= arg_44_3
	else
		return false
	end
end

function var_0_0.GetFlagShipId(arg_45_0)
	if not arg_45_0.shipId then
		arg_45_0.shipId = getProxy(SettingsProxy):GetSelectedShipId()
	end

	return arg_45_0.shipId
end

function var_0_0.getDailyId(arg_46_0)
	local var_46_0 = pg.TimeMgr.GetInstance():GetServerWeek()
	local var_46_1 = pg.expedition_daily_template

	for iter_46_0, iter_46_1 in pairs(var_46_1.all) do
		if table.contains(var_46_1[iter_46_1].weekday, tonumber(var_46_0)) then
			var_0_1("daily id >>>" .. iter_46_1)

			return iter_46_1
		end
	end
end

function var_0_0.onDisconnected(arg_47_0)
	if arg_47_0._go and var_0_0.MANAGER_STATE.BUSY == arg_47_0.managerState then
		arg_47_0.isBreak = true

		SetActive(arg_47_0._go, false)

		if arg_47_0.cloneTarget then
			SetActive(arg_47_0.cloneTarget, false)
		end
	end
end

function var_0_0.onReconneceted(arg_48_0)
	if arg_48_0._go and arg_48_0.isBreak then
		SetActive(arg_48_0._go, true)

		arg_48_0.isBreak = nil

		if arg_48_0.cloneTarget then
			SetActive(arg_48_0.cloneTarget, true)
		end
	end
end

function var_0_0.ClearGuide(arg_49_0)
	if arg_49_0.cloneTimer then
		arg_49_0.cloneTimer:Stop()

		arg_49_0.cloneTimer = nil
	end

	if arg_49_0.targetTimer then
		arg_49_0.targetTimer:Stop()

		arg_49_0.targetTimer = nil
	end

	if arg_49_0.cloneTarget then
		SetParent(arg_49_0.fingerTF, arg_49_0._go)
		Destroy(arg_49_0.cloneTarget)

		arg_49_0.cloneTarget = nil
	end

	arg_49_0._go:SetActive(false)
	removeOnButton(arg_49_0._go)

	if arg_49_0.curEvents then
		arg_49_0.curEvents = nil
	end

	if arg_49_0.contentTarget then
		removeOnButton(arg_49_0.contentTarget)
		Destroy(arg_49_0.contentTarget)

		arg_49_0.contentTarget = nil
	end

	if arg_49_0.currentGuide then
		arg_49_0.currentGuide = nil
	end
end

function var_0_0.Reset(arg_50_0)
	var_0_1("RESET..................")

	if var_0_0.ENABLE_GUIDE == false then
		var_0_0.ENABLE_GUIDE = true
	end

	arg_50_0.managerState = var_0_0.MANAGER_STATE.IDLE
end

function var_0_0.AbortGuide(arg_51_0, arg_51_1, arg_51_2, arg_51_3)
	var_0_1("Guide Abort............" .. arg_51_1)
	arg_51_0:ClearGuide()

	var_0_0.ENABLE_GUIDE = false
	arg_51_0.managerState = var_0_0.MANAGER_STATE.STOP

	if arg_51_2 then
		var_0_1("destroyGuide")
		pg.m02:sendNotification(GAME.UPDATE_GUIDE_INDEX, {
			index = arg_51_3 or GUIDE_FINALE
		})
	end
end

function var_0_0.QuitGuide(arg_52_0)
	var_0_1("Guide qiut............")
	arg_52_0:ClearGuide()

	arg_52_0.managerState = var_0_0.MANAGER_STATE.IDLE
end
