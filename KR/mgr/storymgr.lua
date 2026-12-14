pg = pg or {}
pg.StoryMgr = singletonClass("StoryMgr")

local var_0_0 = pg.StoryMgr
local var_0_1 = PlayerPrefs.GetInt("storyEnable")

var_0_0.ENABLE = true

if var_0_1 == 1 then
	var_0_0.ENABLE = false
end

local var_0_2 = false
local var_0_3 = 1
local var_0_4 = createLog("StoryMgr", LOG_STORY)
local var_0_5 = pg.ship_skin_template
local var_0_6 = {}
local var_0_7 = {}
local var_0_8 = {}

local function var_0_9(arg_1_0)
	var_0_4("load story: " .. arg_1_0.id)
	table.insert(var_0_6, arg_1_0)

	var_0_7[arg_1_0.id] = arg_1_0
end

local var_0_10 = {
	"",
	"JP",
	"KR",
	"US"
}

function var_0_0.GetStoryByName(arg_2_0, arg_2_1)
	local var_2_0 = var_0_10[PLATFORM_CODE]

	if arg_2_1 == "index" then
		arg_2_1 = arg_2_1 .. var_2_0
	end

	local var_2_1 = "GameCfg.story" .. "." .. arg_2_1

	if Application.isEditor then
		print("Story Path:", var_2_1)
	end

	local var_2_2, var_2_3 = pcall(function()
		return require(var_2_1)
	end)

	if not var_2_2 then
		errorMsg("不存在剧情ID对应的Lua:" .. arg_2_1)
	end

	return var_2_2 and var_2_3
end

function var_0_0.Ctor(arg_4_0)
	arg_4_0._go = nil
end

local var_0_11 = {
	BG = 3,
	ASIDE = 1,
	DIALOG = 2
}
local var_0_12 = {
	RIGHT = 1,
	CENTER = 2,
	LEFT = 0
}
local var_0_13 = 0.3
local var_0_14 = 1

function var_0_0.Init(arg_5_0, arg_5_1)
	print("initializing story manager...")
	PoolMgr.GetInstance():GetUI("StoryUI", true, function(arg_6_0)
		arg_5_0._go = arg_6_0

		arg_5_0:Load()
		arg_5_1()
	end)
end

function var_0_0.Load(arg_7_0)
	arg_7_0._go:SetActive(false)

	arg_7_0.UIOverlay = GameObject.Find("Overlay/UIOverlay")

	arg_7_0._go.transform:SetParent(arg_7_0.UIOverlay.transform, false)

	arg_7_0._curtain = findTF(arg_7_0._go, "curtain")
	arg_7_0._curtainCG = arg_7_0._curtain:GetComponent(typeof(CanvasGroup))
	arg_7_0._option_tpl = findTF(arg_7_0._go, "options_panel/options/option_tpl")

	arg_7_0._option_tpl:SetParent(tf(arg_7_0._go), false)
	SetActive(arg_7_0._option_tpl, false)

	arg_7_0._dialogue = findTF(arg_7_0._go, "dialogue")
	arg_7_0._asideContainer = findTF(arg_7_0._go, "aside")
	arg_7_0._asideTpl = findTF(arg_7_0._go, "aside_txt_tpl")
	arg_7_0._asideContainer2 = findTF(arg_7_0._go, "aside_2")
	arg_7_0._asideTpl2 = findTF(arg_7_0._go, "aside_txt_tpl_2")
	arg_7_0._asideSignDate = findTF(arg_7_0._go, "aside_sign_date")
	arg_7_0._bg = findTF(arg_7_0._go, "bg")
	arg_7_0._bg1 = findTF(arg_7_0._go, "bg/bg_type1")
	arg_7_0._bg2 = findTF(arg_7_0._go, "bg/bg_type2")
	arg_7_0._bgCG = GetOrAddComponent(arg_7_0._bg, typeof(CanvasGroup))
	arg_7_0._main = findTF(arg_7_0._go, "dialogue/main")
	arg_7_0.content = findTF(arg_7_0._go, "dialogue/main/content")
	arg_7_0.nextTF = findTF(arg_7_0._go, "dialogue/main/next")
	arg_7_0.actorLeft = findTF(arg_7_0._go, "dialogue/actor/actor_left")
	arg_7_0.nameLeft = findTF(arg_7_0._go, "dialogue/main/name_left")
	arg_7_0.actorRight = findTF(arg_7_0._go, "dialogue/actor/actor_right")
	arg_7_0.nameRight = findTF(arg_7_0._go, "dialogue/main/name_right")
	arg_7_0.actorMiddle = findTF(arg_7_0._go, "dialogue/actor/actor_middle")
	arg_7_0.actors = {
		arg_7_0.actorLeft,
		arg_7_0.actorRight,
		arg_7_0.actorMiddle
	}
	arg_7_0.options = findTF(arg_7_0._go, "options_panel")
	arg_7_0.optionsCg = arg_7_0.options:GetComponent(typeof(CanvasGroup))
	arg_7_0.optionsContainer = findTF(arg_7_0._go, "options_panel/options")
	arg_7_0.optionsBg = findTF(arg_7_0._go, "options_panel/bg")
	arg_7_0.skipBtn = findTF(arg_7_0._go, "skip_button")
	arg_7_0.typeWriter = arg_7_0.content:GetComponent(typeof(Typewriter))
	arg_7_0._subBg = findTF(arg_7_0._bg, "sub")

	setActive(arg_7_0._subBg, false)

	arg_7_0._effectPanel = findTF(arg_7_0._go, "effect")
	arg_7_0._effectCG = GetOrAddComponent(arg_7_0._effectPanel, "CanvasGroup")
	arg_7_0._flash = findTF(arg_7_0._go, "flash")
	arg_7_0._flashCG = arg_7_0._flash:GetComponent(typeof(CanvasGroup))
	arg_7_0.effectObjs = {}
	arg_7_0.posActorLeft = arg_7_0.actorLeft.localPosition
	arg_7_0.posActorMiddle = arg_7_0.actorMiddle.localPosition
	arg_7_0.posActorRight = arg_7_0.actorRight.localPosition
	arg_7_0.material1 = findTF(arg_7_0._go, "material1"):GetComponent(typeof(Image)).material
	arg_7_0.material2 = findTF(arg_7_0._go, "material2"):GetComponent(typeof(Image)).material
end

function var_0_0.IsPlayed(arg_8_0, arg_8_1, arg_8_2)
	local var_8_0 = getProxy(PlayerProxy)

	if var_8_0 then
		return var_8_0:getData():IsPlayed(arg_8_1, arg_8_2)
	end

	return false
end

function var_0_0.Reset(arg_9_0)
	return
end

function var_0_0.hideEffects(arg_10_0)
	for iter_10_0 = 1, arg_10_0._effectPanel.childCount do
		local var_10_0 = arg_10_0._effectPanel:GetChild(iter_10_0 - 1)

		if var_10_0 then
			setActive(var_10_0, false)
		end
	end
end

local var_0_15 = {
	"LevelScene",
	"BattleScene",
	"EventListScene",
	"MilitaryExerciseScene",
	"DailyLevelScene"
}

function var_0_0.PlayOnTaskAdded(arg_11_0, arg_11_1, arg_11_2, arg_11_3, arg_11_4, arg_11_5)
	local var_11_0 = getProxy(ContextProxy):getCurrentContext()

	if not table.contains(var_0_15, var_11_0.viewComponent.__cname) then
		arg_11_0:Play(arg_11_1, arg_11_2, arg_11_3, arg_11_4, arg_11_5)
	end
end

local function var_0_16()
	local var_12_0 = getProxy(ContextProxy):getContextByMediator(LevelMediator2)

	if var_12_0 then
		return var_12_0.data.chapterVO
	end
end

function var_0_0.Play(arg_13_0, arg_13_1, arg_13_2, arg_13_3, arg_13_4, arg_13_5)
	if not arg_13_0:GetStoryByName(arg_13_1) then
		return arg_13_2 and arg_13_2()
	end

	arg_13_0._effectCG.alpha = 1

	local var_13_0 = getProxy(ChapterProxy)
	local var_13_1 = false

	if var_0_16() and var_13_0 then
		local var_13_2 = var_13_0:getActiveChapter()

		if var_13_2 then
			local var_13_3 = "skip_events_on_" .. var_13_2.id

			if PlayerPrefs.GetInt(var_13_3, 1) == 0 then
				var_13_1 = true
			end
		end
	end

	arg_13_3 = arg_13_3 or var_13_1
	arg_13_0.force = arg_13_3

	if arg_13_0.storyId then
		arg_13_0:addQuery(arg_13_1, arg_13_2)

		return false
	end

	arg_13_0.storyId = arg_13_1

	var_0_9(arg_13_0:GetStoryByName(arg_13_1))

	local var_13_4 = var_0_7[arg_13_1]

	if (var_0_2 and true or var_13_4.type ~= var_0_3) and not arg_13_0.ENABLE and arg_13_0:IsPlayed(arg_13_1) then
		if arg_13_2 then
			arg_13_2(true)
		end

		arg_13_0.storyId = nil

		arg_13_0:popQuery()

		return false
	end

	if not arg_13_3 and var_13_4.once and arg_13_0:IsPlayed(arg_13_1) then
		if arg_13_2 then
			arg_13_2(true)
		end

		arg_13_0.storyId = nil

		arg_13_0:popQuery()

		return false
	end

	arg_13_0:StartStory(var_13_4, function()
		arg_13_0.keepSeletedOptions = true

		if arg_13_0.nextEpisode and not arg_13_0:isRecall() then
			arg_13_0:Play(arg_13_0.nextEpisode)
		end

		if arg_13_2 then
			arg_13_2()
		end

		arg_13_0.keepSeletedOptions = false
	end, arg_13_4, arg_13_5)

	return true
end

function var_0_0.getSelectedOptions(arg_15_0)
	return arg_15_0.selectedOptions
end

function var_0_0.storyLog(arg_16_0, arg_16_1)
	var_0_9(arg_16_0:GetStoryByName(arg_16_1))

	local var_16_0 = var_0_7[arg_16_1]

	if not var_16_0 then
		print("no story:" .. arg_16_1 .. "|" .. #var_0_7)

		return ""
	end

	local var_16_1 = ""

	local function var_16_2(arg_17_0)
		string.gsub(arg_17_0 or "", "{namecode:(%d+)}", function(arg_18_0)
			local var_18_0 = pg.name_code[tonumber(arg_18_0)]

			return var_18_0 and var_18_0.name
		end)
	end

	for iter_16_0, iter_16_1 in ipairs(var_16_0.scripts) do
		if iter_16_1.say then
			local var_16_3 = ""

			if not iter_16_1.actorName and not iter_16_1.actor then
				var_16_3 = "背景音\n"
			elseif iter_16_1.actor > 0 then
				var_16_3, iter_16_0 = arg_16_0:getNameAndPainting(iter_16_1)
			elseif iter_16_1.actor == 0 then
				return "指挥官"
			elseif iter_16_1.actor == -1 then
				return "秘书舰"
			end

			var_16_1 = var_16_1 .. "\n" .. HXSet.hxLan(var_16_3, true) .. ":\n" .. HXSet.hxLan(iter_16_1.say, true)
		end

		if iter_16_1.sequence then
			for iter_16_2, iter_16_3 in pairs(iter_16_1.sequence) do
				if iter_16_3 and iter_16_3[1] then
					var_16_1 = var_16_1 .. "\n旁白:\n" .. iter_16_3[1]
				end
			end
		end
	end

	return var_16_1
end

function var_0_0.isRecall(arg_19_0)
	return getProxy(ContextProxy):getCurrentContext().mediator == CollectionMediator
end

function var_0_0.StartStory(arg_20_0, arg_20_1, arg_20_2, arg_20_3, arg_20_4)
	pg.CriMgr.GetInstance():StopCV_V3()

	if not arg_20_0.keepSeletedOptions then
		arg_20_0.selectedOptions = {}
	end

	arg_20_0.nextEpisode = nil
	arg_20_0.optionFlag = 0

	local var_20_0 = false

	arg_20_0.interactive = true

	local var_20_1 = (arg_20_1.skippable or arg_20_0:IsPlayed(arg_20_1.id)) and not arg_20_3

	setActive(arg_20_0.skipBtn, not arg_20_4)
	pg.m02:sendNotification(GAME.STORY_BEGIN, arg_20_1.id)
	pg.DelegateInfo.New(arg_20_0)
	pg.m02:sendNotification(GAME.STORY_UPDATE, {
		storyId = arg_20_1.id
	})
	setText(arg_20_0._asideSignDate, "")
	removeAllChildren(arg_20_0.actorLeft:Find("fitter"))
	removeAllChildren(arg_20_0.actorLeft:Find("actor_sub"))
	removeAllChildren(arg_20_0.actorRight:Find("fitter"))
	removeAllChildren(arg_20_0.actorRight:Find("actor_sub"))
	removeAllChildren(arg_20_0.actorMiddle:Find("fitter"))
	removeAllChildren(arg_20_0.actorMiddle:Find("actor_sub"))
	SetActive(arg_20_0.options, false)

	arg_20_0.optionsBg.transform.localPosition = Vector3(1485, 40)

	if arg_20_0.tweenObjs then
		for iter_20_0, iter_20_1 in ipairs(arg_20_0.tweenObjs) do
			LeanTween.cancel(iter_20_1)
		end

		arg_20_0.tweenObjs = {}
	end

	if type(arg_20_1.jumpto) == "string" then
		arg_20_0.nextEpisode = arg_20_1.jumpto
	end

	if type(arg_20_1.jumpto) == "function" then
		arg_20_0.nextEpisode = arg_20_1.jumpto()
	end

	if arg_20_1.randFlag then
		local var_20_2 = 0
		local var_20_3 = {}

		for iter_20_2, iter_20_3 in ipairs(arg_20_1.randFlag) do
			var_20_2 = var_20_2 + iter_20_3[2]

			table.insert(var_20_3, {
				iter_20_3[1],
				var_20_2
			})
		end

		local var_20_4 = math.random(1, var_20_2)

		for iter_20_4, iter_20_5 in ipairs(var_20_3) do
			if var_20_4 <= iter_20_5[2] then
				arg_20_0.optionFlag = iter_20_5[1]

				break
			end
		end
	end

	local var_20_5

	var_20_5 = coroutine.wrap(function()
		for iter_21_0, iter_21_1 in ipairs(arg_20_1.scripts) do
			if iter_21_1.say then
				iter_21_1.say = HXSet.hxLan(iter_21_1.say)
			end

			if iter_21_1.optionFlag and arg_20_0.optionFlag ~= iter_21_1.optionFlag then
				-- block empty
			elseif var_20_0 and not iter_21_1.options and (not iter_21_1.compulsory or arg_20_0:isRecall()) then
				-- block empty
			else
				var_20_0 = false

				local var_21_0 = true

				setActive(arg_20_0._flash, false)

				arg_20_0.blackSkip = false

				local var_21_1 = iter_21_1.mode or arg_20_1.mode

				if var_21_1 == var_0_11.ASIDE then
					if iter_21_1.flashout then
						arg_20_0:flashout(iter_21_1, function()
							arg_20_0:initAside(iter_21_1)

							if table.getCount(iter_21_1.sequence or {}) == 0 then
								var_21_0 = nil
							end
						end)
					else
						arg_20_0:initAside(iter_21_1)

						if table.getCount(iter_21_1.sequence or {}) == 0 then
							var_21_0 = nil
						end
					end
				elseif var_21_1 == var_0_11.DIALOG then
					if iter_21_1.flashout then
						arg_20_0:flashout(iter_21_1, function()
							arg_20_0:initDialog(iter_21_1)
						end)
					else
						arg_20_0:initDialog(iter_21_1)
					end
				elseif var_21_1 == var_0_11.BG then
					if iter_21_1.flashout then
						arg_20_0:flashout(iter_21_1, function()
							arg_20_0:initBg(iter_21_1)
						end)
					else
						arg_20_0:initBg(iter_21_1)
					end
				end

				if iter_21_1.options then
					arg_20_0.skipBtn:GetComponent(typeof(Button)).interactable = false

					if not iter_21_1.typewriter then
						arg_20_0:initOptions(iter_21_1, function()
							var_20_5()
						end)
					else
						function arg_20_0.typeWriteCallback()
							if arg_20_0.storyId == nil then
								return
							end

							arg_20_0.typeWriteCallback = nil

							arg_20_0:initOptions(iter_21_1, function()
								var_20_5()
							end)
						end
					end
				end

				if iter_21_1.effects then
					arg_20_0:setEffects(iter_21_1.effects)
				end

				SetActive(arg_20_0.nextTF, true)

				if iter_21_1.bgm then
					if iter_21_1.bgmDelay then
						pg.CriMgr.GetInstance():StopBGM(true)

						arg_20_0.stopBGM = true

						LeanTween.delayedCall(iter_21_1.bgmDelay, System.Action(function()
							if arg_20_0.storyId == arg_20_1.id then
								arg_20_0.bgm = iter_21_1.bgm
								arg_20_0.stopBGM = nil

								pg.CriMgr.GetInstance():PlayBGM(iter_21_1.bgm, true)
							end
						end))
					else
						arg_20_0.bgm = iter_21_1.bgm
						arg_20_0.stopBGM = nil

						pg.CriMgr.GetInstance():PlayBGM(iter_21_1.bgm, true)
					end
				elseif iter_21_1.stopbgm then
					pg.CriMgr.GetInstance():StopBGM(true)

					arg_20_0.stopBGM = true
				end

				if iter_21_1.flash then
					arg_20_0._flash:GetComponent(typeof(Image)).color = iter_21_1.flash.black and Color(0, 0, 0) or Color(1, 1, 1)
					arg_20_0._flashCG.alpha = iter_21_1.flash.alpha[1]

					setActive(arg_20_0._flash, true)

					for iter_21_2 = 1, iter_21_1.flash.number do
						LeanTween.alpha(rtf(arg_20_0._flash), iter_21_1.flash.alpha[2], iter_21_1.flash.dur and iter_21_1.flash.dur / 2 or iter_21_1.flash.dur1):setFrom(iter_21_1.flash.alpha[1]):setDelay((iter_21_2 - 1) * iter_21_1.flash.delay):setUseEstimatedTime(true):setOnComplete(System.Action(function()
							LeanTween.alpha(rtf(arg_20_0._flash), iter_21_1.flash.alpha[1], iter_21_1.flash.dur and iter_21_1.flash.dur / 2 or iter_21_1.flash.dur2):setFrom(iter_21_1.flash.alpha[2]):setUseEstimatedTime(true):setOnComplete(System.Action(function()
								if iter_21_2 >= iter_21_1.flash.number then
									setActive(arg_20_0._flash, false)
								end
							end)):setDelay(iter_21_1.flash.wait)
						end))
					end
				end

				if iter_21_1.flashN then
					arg_20_0._flash:GetComponent(typeof(Image)).color = iter_21_1.flashN.color and Color(iter_21_1.flashN.color[1], iter_21_1.flashN.color[2], iter_21_1.flashN.color[3]) or Color(0, 0, 0)

					setActive(arg_20_0._flash, true)

					for iter_21_3, iter_21_4 in ipairs(iter_21_1.flashN.alpha) do
						LeanTween.value(go(arg_20_0._flash), iter_21_4[1], iter_21_4[2], iter_21_4[3]):setDelay(iter_21_4[4] or 0):setUseEstimatedTime(true):setOnUpdate(System.Action_float(function(arg_31_0)
							arg_20_0._flashCG.alpha = arg_31_0
						end))
					end
				end

				if iter_21_1.dialogShake then
					arg_20_0.interactive = false

					LeanTween.moveX(arg_20_0._dialogue, iter_21_1.dialogShake.x, iter_21_1.dialogShake.speed):setDelay(iter_21_1.dialogShake.delay or 0):setLoopPingPong(iter_21_1.dialogShake.number):setOnComplete(System.Action(function()
						arg_20_0.interactive = true
					end))
				end

				if iter_21_1.soundeffect then
					if iter_21_1.seDelay then
						LeanTween.delayedCall(iter_21_1.seDelay, System.Action(function()
							arg_20_0.bgm = iter_21_1.bgm
							arg_20_0.stopBGM = nil

							pg.CriMgr.GetInstance():PlaySoundEffect_V3(iter_21_1.soundeffect)
						end))
					else
						pg.CriMgr.GetInstance():PlaySoundEffect_V3(iter_21_1.soundeffect)
					end
				end

				if iter_21_1.movie then
					pg.CriMgr.GetInstance():StopBGM()
					playMovie(iter_21_1.movie, function()
						onNextTick(function()
							if not arg_20_0.stopBGM then
								if arg_20_0.bgm then
									pg.CriMgr.GetInstance():ResumeStoryBGM()
								else
									pg.CriMgr.GetInstance():ResumeNormalBGM()
								end
							end

							var_20_5()
						end)
					end)

					var_21_0 = true
				end

				if type(iter_21_1.jumpto) == "string" then
					arg_20_0.nextEpisode = iter_21_1.jumpto

					break
				end

				if type(iter_21_1.jumpto) == "function" then
					arg_20_0.nextEpisode = iter_21_1.jumpto()

					break
				end

				if var_21_0 then
					coroutine.yield()
				end
			end
		end

		if not arg_20_1.continueBgm then
			pg.CriMgr.GetInstance():ResumeNormalBGM()
		end

		pg.CriMgr.GetInstance():StopSE_V3()

		if not var_20_0 and arg_20_1.fadeOut then
			if arg_20_1.noWaitFade and arg_20_2 then
				arg_20_2()
				arg_20_0:fadeOut(arg_20_1.fadeType, arg_20_1.fadeOut)
			else
				arg_20_0:fadeOut(arg_20_1.fadeType, arg_20_1.fadeOut, arg_20_2)
			end

			var_20_0 = true
		elseif not var_20_0 and arg_20_1.occlusion then
			arg_20_0.occlusion = true
			arg_20_0.blackScreenTimer = Timer.New(function()
				arg_20_0:EndStory()
				arg_20_0.blackScreenTimer:Stop()

				arg_20_0.blackScreenTimer = nil
				arg_20_0.occlusion = nil

				if arg_20_2 then
					arg_20_2()
				end
			end, arg_20_1.occlusion, 1)

			arg_20_0.blackScreenTimer:Start()

			var_20_0 = true
		else
			arg_20_0:EndStory(arg_20_2)
		end
	end)

	arg_20_0._go.transform:SetAsLastSibling()
	SetActive(arg_20_0._go, true)
	onButton(arg_20_0, arg_20_0.skipBtn, function()
		if (not arg_20_0.interactive or var_20_0) and not arg_20_0.blackSkip then
			return
		end

		local function var_37_0()
			if arg_20_0.inTypeWritter then
				local var_38_0 = arg_20_0.typeWritterSpeedUp * Time.timeScale

				arg_20_0.typeWriter:setSpeed(var_38_0)
			end

			local var_38_1 = go(arg_20_0._go):GetComponentsInChildren(typeof(Transform))

			for iter_38_0 = 0, var_38_1.Length - 1 do
				LeanTween.cancel(go(var_38_1[iter_38_0]), true)
			end

			var_20_0 = true

			var_20_5()
		end

		if var_20_1 then
			var_37_0()
		else
			pg.MsgboxMgr.GetInstance():ShowMsgBox({
				parent = rtf(arg_20_0._go),
				content = i18n("story_skip_confirm"),
				onYes = function()
					var_37_0()
				end
			})
		end
	end)
	onButton(arg_20_0, arg_20_0._go, function()
		if arg_20_0.inTypeWritter then
			local var_40_0 = arg_20_0.typeWritterSpeedUp * Time.timeScale

			arg_20_0.typeWriter:setSpeed(var_40_0)

			return
		end

		if not arg_20_0.interactive then
			return
		end

		if arg_20_0.blankScreen then
			return
		end

		if arg_20_0.occlusion then
			return
		end

		if arg_20_0.inflashin then
			return
		end

		if arg_20_0.inflashout then
			return
		end

		if arg_20_0.inAction then
			return
		end

		if arg_20_0.inFadeOut then
			arg_20_0.inFadeOut = false

			LeanTween.cancel(go(arg_20_0._curtain))
			arg_20_0:EndStory(arg_20_2)

			return
		end

		var_20_5()
	end)
	var_20_5()
end

function var_0_0.fadeOut(arg_41_0, arg_41_1, arg_41_2, arg_41_3)
	local var_41_0 = arg_41_1 == 1 and arg_41_0._curtain or arg_41_0._bg
	local var_41_1 = arg_41_1 == 1 and arg_41_0._curtainCG or arg_41_0._bgCG

	arg_41_0.inFadeOut = true

	setActive(var_41_0, true)
	LeanTween.value(go(var_41_0), 1, 0, arg_41_2):setUseEstimatedTime(true):setOnUpdate(System.Action_float(function(arg_42_0)
		var_41_1.alpha = arg_42_0
		arg_41_0._effectCG.alpha = arg_42_0
	end)):setOnComplete(System.Action(function()
		if arg_41_0.inFadeOut then
			arg_41_0:EndStory(arg_41_3)

			arg_41_0.inFadeOut = false
		end
	end))
	LeanTween.alpha(rtf(arg_41_0._go), 0, arg_41_2):setUseEstimatedTime(true)

	if go(arg_41_0._asideContainer).activeSelf then
		for iter_41_0 = 1, arg_41_0._asideContainer.childCount do
			LeanTween.textAlpha(arg_41_0._asideContainer:GetChild(iter_41_0 - 1), 0, arg_41_2):setUseEstimatedTime(true)
		end
	end

	if go(arg_41_0._asideContainer2).activeSelf then
		for iter_41_1 = 1, arg_41_0._asideContainer2.childCount do
			LeanTween.textAlpha(arg_41_0._asideContainer2:GetChild(iter_41_1 - 1), 0, arg_41_2):setUseEstimatedTime(true)
		end
	end

	if go(arg_41_0._dialogue).activeSelf then
		SetActive(arg_41_0._dialogue, false)
	end
end

function var_0_0.initAside(arg_44_0, arg_44_1)
	local var_44_0 = (not arg_44_1.asideType or arg_44_1.asideType == 1) and arg_44_0._asideContainer or arg_44_0._asideContainer2
	local var_44_1 = (not arg_44_1.asideType or arg_44_1.asideType == 1) and arg_44_0._asideTpl or arg_44_0._asideTpl2

	var_0_4("enter aside mode............")
	SetActive(var_44_0, true)
	setActive(arg_44_0._curtain, true)

	arg_44_0._curtainCG.alpha = arg_44_1.alpha or 1
	arg_44_0.interactive = false
	arg_44_0.blackSkip = true

	removeAllChildren(var_44_0)
	setActive(arg_44_0._subBg, false)

	local var_44_2 = arg_44_1.bgSpeed or 0.5

	if arg_44_1.bgFade and arg_44_0.preBg then
		arg_44_0.interactive = false

		LeanTween.value(go(arg_44_0._bg), 1, 0, var_44_2):setUseEstimatedTime(true):setOnUpdate(System.Action_float(function(arg_45_0)
			arg_44_0._bgCG.alpha = arg_45_0
		end)):setDelay(delay or 0):setOnComplete(System.Action(function()
			arg_44_0.interactive = true
			arg_44_0.preBg = nil

			setActive(arg_44_0._bg, false)
		end))
	else
		arg_44_0.preBg = nil

		setActive(arg_44_0._bg, false)
	end

	if arg_44_0.preStep and arg_44_1.paintingFadeOut then
		arg_44_0.interactive = false

		arg_44_0:paintingFadeOut(arg_44_0.preStep, arg_44_1, function()
			arg_44_0.interactive = true

			SetActive(arg_44_0._dialogue, false)
		end)
	else
		SetActive(arg_44_0._dialogue, false)
	end

	local function var_44_3()
		local var_48_0 = 0
		local var_48_1

		for iter_48_0, iter_48_1 in ipairs(arg_44_1.sequence or {}) do
			local var_48_2 = iter_48_1[2]
			local var_48_3 = cloneTplTo(var_44_1, var_44_0)
			local var_48_4 = HXSet.hxLan(iter_48_1[1])

			setActive(var_48_3, true)
			setText(var_48_3, var_48_4)
			setTextAlpha(var_48_3, 0)

			var_48_1 = LeanTween.textAlpha(var_48_3, 1, arg_44_1.sequenceSpd or 1):setDelay(var_48_2):setUseEstimatedTime(true)
		end

		if arg_44_1.signDate then
			local var_48_5 = arg_44_1.signDate[2]

			setText(arg_44_0._asideSignDate, arg_44_1.signDate[1])
			setTextAlpha(arg_44_0._asideSignDate, 0)

			var_48_1 = LeanTween.textAlpha(arg_44_0._asideSignDate, 1, arg_44_1.sequenceSpd or 1):setDelay(var_48_5):setUseEstimatedTime(true)

			if arg_44_1.signDate[3] then
				setAnchoredPosition(arg_44_0._asideSignDate, Vector2(arg_44_1.signDate[3][1], arg_44_1.signDate[3][2]))
			end
		else
			setText(arg_44_0._asideSignDate, "")
		end

		if var_48_1 then
			var_48_1:setOnComplete(System.Action(function()
				arg_44_0.interactive = true

				if arg_44_1.autoComplete then
					triggerButton(arg_44_0._go)
				end
			end))
		end
	end

	if arg_44_1.flashin then
		arg_44_0:flashin(arg_44_1, function()
			var_44_3()
		end)
	else
		var_44_3()
	end

	if table.getCount(arg_44_1.sequence or {}) == 0 then
		arg_44_0.interactive = true
	end

	if arg_44_1.bgName then
		arg_44_0._bgCG.alpha = 1

		setActive(arg_44_0._bg2, false)
		setActive(arg_44_0._bg1, false)

		local var_44_4 = arg_44_1.useBg2 and arg_44_0._bg2 or arg_44_0._bg1

		var_44_4:GetComponent(typeof(Image)).color = Color.New(1, 1, 1)

		setActive(arg_44_0._bg, true)
		setActive(var_44_4, true)

		local var_44_5 = LoadSprite("bg/" .. arg_44_1.bgName)

		setImageSprite(var_44_4, var_44_5)
	end

	if arg_44_1.bgShadow then
		local var_44_6 = arg_44_1.useBg2 and arg_44_0._bg2 or arg_44_0._bg1
		local var_44_7 = var_44_6:GetComponent(typeof(Image))

		LeanTween.value(go(var_44_6), arg_44_1.bgShadow[1], arg_44_1.bgShadow[2], arg_44_1.bgShadow[3]):setUseEstimatedTime(true):setOnUpdate(System.Action_float(function(arg_51_0)
			var_44_7.color = Color.New(arg_51_0, arg_51_0, arg_51_0)
		end))
	end
end

function var_0_0.initDialog(arg_52_0, arg_52_1)
	var_0_4("enter dialogue mode............")
	SetActive(arg_52_0._dialogue, true)
	SetActive(arg_52_0._asideContainer, false)
	SetActive(arg_52_0._asideContainer2, false)
	setText(arg_52_0._asideSignDate, "")
	setActive(arg_52_0._subBg, false)
	setActive(arg_52_0._curtain, false)

	arg_52_0.actorLeft.localPosition = arg_52_0.posActorLeft
	arg_52_0.actorRight.localPosition = arg_52_0.posActorRight
	arg_52_0.actorMiddle.localPosition = arg_52_0.posActorMiddle

	local var_52_0 = arg_52_1.bgSpeed or 0.5

	if arg_52_1.bgFade and arg_52_0.preBg then
		arg_52_0.interactive = false

		LeanTween.value(go(arg_52_0._bg), 1, 0, var_52_0):setUseEstimatedTime(true):setOnUpdate(System.Action_float(function(arg_53_0)
			arg_52_0._bgCG.alpha = arg_53_0
		end)):setDelay(delay or 0):setOnComplete(System.Action(function()
			arg_52_0.interactive = true
			arg_52_0.preBg = nil

			setActive(arg_52_0._bg, false)
		end))
	else
		setActive(arg_52_0._bg, false)
	end

	if arg_52_1.bgName then
		arg_52_0._bgCG.alpha = 1

		setActive(arg_52_0._bg2, false)
		setActive(arg_52_0._bg1, false)

		local var_52_1 = arg_52_1.useBg2 and arg_52_0._bg2 or arg_52_0._bg1

		var_52_1:GetComponent(typeof(Image)).color = Color.New(1, 1, 1)

		setActive(arg_52_0._bg, true)
		setActive(var_52_1, true)

		local var_52_2 = LoadSprite("bg/" .. arg_52_1.bgName)

		setImageSprite(var_52_1, var_52_2)
	end

	local var_52_3 = arg_52_1.side or 0
	local var_52_4, var_52_5 = arg_52_0:getTagetActorTF(var_52_3)

	_.each(arg_52_0.actors, function(arg_55_0)
		if LeanTween.isTweening(arg_55_0.gameObject) then
			LeanTween.cancel(go(arg_55_0), true)
		end

		setActive(arg_55_0, arg_55_0 == var_52_4)
	end)
	setActive(arg_52_0.actorLeft, var_52_4 == arg_52_0.actorLeft and arg_52_1.actor)
	setActive(arg_52_0.actorRight, var_52_4 == arg_52_0.actorRight and arg_52_1.actor)
	setActive(arg_52_0.actorMiddle, var_52_4 == arg_52_0.actorMiddle and arg_52_1.actor)
	setActive(arg_52_0.nameLeft, var_52_5 == arg_52_0.nameLeft and (arg_52_1.actor or arg_52_1.actorName) and not arg_52_1.withoutActorName)
	setActive(arg_52_0.nameRight, var_52_5 == arg_52_0.nameRight and (arg_52_1.actor or arg_52_1.actorName) and not arg_52_1.withoutActorName)

	if arg_52_1.actorPosition then
		var_52_4.localPosition = Vector3(var_52_4.localPosition.x + (arg_52_1.actorPosition.x or 0), var_52_4.localPosition.y + (arg_52_1.actorPosition.y or 0), 0)
	end

	var_52_4:SetAsLastSibling()

	if arg_52_1.actor then
		local var_52_6, var_52_7 = arg_52_0:getNameAndPainting(arg_52_1)
		local var_52_8 = arg_52_1.painting or {}

		var_52_6 = arg_52_1.nameColor and setColorStr(var_52_6, arg_52_1.nameColor) or setColorStr(var_52_6, COLOR_WHITE)

		setText(var_52_5:Find("Text"), HXSet.hxLan(var_52_6))

		if not arg_52_1.withoutPainting then
			if arg_52_0.preStep and arg_52_1.paintingFadeOut then
				arg_52_0.interactive = false

				setActive(var_52_4, false)
				setActive(arg_52_0._main, false)
				arg_52_0:paintingFadeOut(arg_52_0.preStep, arg_52_1, function()
					setActive(var_52_4, true)
					setActive(arg_52_0._main, true)

					arg_52_0.interactive = true
				end)
			end

			local function var_52_9(arg_57_0)
				local var_57_0 = findTF(arg_57_0, "face")
				local var_57_1 = ShipExpressionHelper.SetExpression(arg_57_0, var_52_7, "default")

				if arg_52_1.expression then
					local var_57_2 = GetSpriteFromAtlas("paintingface/" .. var_52_7, arg_52_1.expression)

					setActive(var_57_0, var_57_1 or arg_52_1.expression)
					setImageSprite(var_57_0, var_57_2)
				end

				local var_57_3 = findTF(arg_57_0, "shadow")

				if var_57_3 then
					setActive(var_57_3, arg_52_1.actorShadow)
				end

				if defaultValue(arg_52_1.recordPaint, true) then
					local var_57_4

					var_57_4 = var_52_3 ~= var_0_12.CENTER
				end

				local var_57_5 = arg_52_1.actorScale or 1
				local var_57_6 = arg_52_1.dir and arg_52_1.dir < 0 and -1 or 1

				var_52_4.transform.localScale = Vector3(var_57_6 * var_57_5, var_57_5, var_57_5)

				if arg_52_0.preStep and arg_52_0.preStep.side == arg_52_1.side and arg_52_1.side ~= var_0_12.CENTER then
					local var_57_7, var_57_8, var_57_9 = arg_52_0:getTagetActorTF(arg_52_1.side)

					setActive(var_57_9, true)

					return
				end

				arg_52_0:updatePainting(var_52_4, arg_52_1.paintingNoise)

				if arg_52_1.paingtingGray then
					setGray(arg_57_0, true)
				else
					setGray(arg_57_0, false)
				end

				if arg_52_0.targetActorTF and var_0_12.CENTER ~= arg_52_1.side and not arg_52_1.hideOther then
					setActive(arg_52_0.targetActorTF, true)
					arg_52_0:setFade(arg_52_0.targetActorTF, 1, var_52_8.alpha or var_0_13, var_52_8.time or var_0_14)
				end

				if arg_52_0.targetActorTF ~= var_52_4 then
					arg_52_0:setFade(var_52_4, var_52_8.alpha or var_0_13, 1, var_52_8.time or var_0_14)

					arg_52_0.targetActorTF = var_52_4
				end
			end

			setPaintingPrefab(var_52_4, var_52_7 .. (arg_52_1.hidePaintObj and "_n" or ""), "duihua")
			arg_52_0:setSubActors(var_52_4, arg_52_1.subActors)
			var_52_9(findTF(var_52_4, "fitter"):GetChild(0))

			if arg_52_1.shake then
				local var_52_10 = arg_52_1.shake.x or 0
				local var_52_11 = arg_52_1.shake.y or 10
				local var_52_12 = tf(var_52_4).localPosition

				LeanTween.move(rtf(var_52_4), Vector3(var_52_12.x + var_52_10, var_52_12.y + var_52_11, 0), 1 / (arg_52_1.shake.speed or 1)):setLoopPingPong(arg_52_1.shake.number or 1):setUseEstimatedTime(true)
			end

			if arg_52_1.action then
				local var_52_13 = findTF(var_52_4, "fitter"):GetChild(0)
				local var_52_14 = 0

				for iter_52_0, iter_52_1 in ipairs(arg_52_1.action) do
					if iter_52_1.type == "shake" then
						local var_52_15 = iter_52_1.x or 0
						local var_52_16 = iter_52_1.y or 10

						LeanTween.move(rtf(var_52_4), Vector3(tf(var_52_4).localPosition.x + var_52_15, tf(var_52_4).localPosition.y + var_52_16, 0), iter_52_1.dur or 1):setLoopPingPong(iter_52_1.number or 1):setUseEstimatedTime(true):setDelay(iter_52_1.delay or 0)

						var_52_14 = (iter_52_1.delay or 0) + (iter_52_1.dur or 1) * iter_52_1.number
					elseif iter_52_1.type == "zoom" then
						if not iter_52_1.from then
							local var_52_17 = {
								0,
								0,
								0
							}
						end

						local var_52_18 = iter_52_1.to or {
							1,
							1,
							1
						}
						local var_52_19 = iter_52_1.dur

						LeanTween.scale(rtf(var_52_4), Vector3(var_52_18[1], var_52_18[2], var_52_18[3]), var_52_19):setDelay(iter_52_1.delay or 0)

						var_52_14 = (iter_52_1.delay or 0) + (iter_52_1.dur or 0)
					elseif iter_52_1.type == "rotate" then
						LeanTween.rotate(rtf(var_52_4), iter_52_1.value, iter_52_1.dur or 1):setLoopPingPong(iter_52_1.number or 1):setUseEstimatedTime(true):setDelay(iter_52_1.delay or 0)

						var_52_14 = (iter_52_1.delay or 0) + (iter_52_1.dur or 1) * iter_52_1.number
					elseif iter_52_1.type == "move" then
						local var_52_20 = iter_52_1.x or 0
						local var_52_21 = iter_52_1.y or 0

						LeanTween.move(rtf(var_52_4), Vector3(tf(var_52_4).localPosition.x + var_52_20, tf(var_52_4).localPosition.y + var_52_21, 0), iter_52_1.dur or 1):setDelay(iter_52_1.delay or 0)

						var_52_14 = (iter_52_1.delay or 0) + (iter_52_1.dur or 1)
					end
				end

				arg_52_0.inAction = true

				LeanTween.delayedCall(var_52_14, System.Action(function()
					arg_52_0.inAction = nil
				end))
			end
		else
			removeAllChildren(var_52_4:Find("fitter"))
			removeAllChildren(var_52_4:Find("actor_sub"))
		end
	else
		removeAllChildren(var_52_4:Find("fitter"))
		removeAllChildren(var_52_4:Find("actor_sub"))

		if arg_52_1.actorName then
			local var_52_22 = arg_52_1.nameColor and setColorStr(arg_52_1.actorName, arg_52_1.nameColor) or setColorStr(arg_52_1.actorName, COLOR_WHITE)
			local var_52_23 = HXSet.hxLan(var_52_22)

			setText(var_52_5:Find("Text"), HXSet.hxLan(var_52_23))
		end
	end

	local function var_52_24()
		setText(arg_52_0.content, arg_52_1.say or "...")

		if arg_52_1.typewriter then
			arg_52_0:TypeWriter(arg_52_1)
		end
	end

	if arg_52_1.flashin then
		arg_52_0:flashin(arg_52_1, function()
			var_52_24()
		end)
	else
		var_52_24()
	end

	arg_52_0.preStep = arg_52_1

	if arg_52_1.blackBg then
		setActive(arg_52_0._curtain, true)

		arg_52_0._curtainCG.alpha = 1
	end
end

function var_0_0.flashin(arg_61_0, arg_61_1, arg_61_2)
	arg_61_0.inflashin = true

	setText(arg_61_0.content, "")

	arg_61_0._flash:GetComponent(typeof(Image)).color = arg_61_1.flashin.black and Color(0, 0, 0) or Color(1, 1, 1)
	arg_61_0._flashCG.alpha = arg_61_1.flashin.alpha[1]

	setActive(arg_61_0._flash, true)
	LeanTween.value(go(arg_61_0._flash), arg_61_1.flashin.alpha[1], arg_61_1.flashin.alpha[2], arg_61_1.flashin.dur):setDelay(arg_61_1.flashin.delay):setUseEstimatedTime(true):setOnUpdate(System.Action_float(function(arg_62_0)
		arg_61_0._flashCG.alpha = arg_62_0
	end)):setOnComplete(System.Action(function()
		if arg_61_2 then
			arg_61_2()
		end

		arg_61_0.inflashin = nil
	end))
end

function var_0_0.flashout(arg_64_0, arg_64_1, arg_64_2)
	arg_64_0.inflashout = true
	arg_64_0._flash:GetComponent(typeof(Image)).color = arg_64_1.flashout.black and Color(0, 0, 0) or Color(1, 1, 1)
	arg_64_0._flashCG.alpha = arg_64_1.flashout.alpha[1]

	setActive(arg_64_0._flash, true)
	LeanTween.value(go(arg_64_0._flash), arg_64_1.flashout.alpha[1], arg_64_1.flashout.alpha[2], arg_64_1.flashout.dur):setUseEstimatedTime(true):setOnUpdate(System.Action_float(function(arg_65_0)
		arg_64_0._flashCG.alpha = arg_65_0
	end)):setOnComplete(System.Action(function()
		if arg_64_2 then
			arg_64_2()
		end

		arg_64_0.inflashout = nil
	end))
end

function var_0_0.TypeWriter(arg_67_0, arg_67_1, arg_67_2)
	local var_67_0 = arg_67_1.typewriter
	local var_67_1 = (var_67_0.speed or 0.1) * Time.timeScale

	arg_67_0.inTypeWritter = true
	arg_67_0.typeWritterSpeedUp = var_67_0.speedUp or var_67_1

	arg_67_0.typeWriter:setSpeed(var_67_1)
	arg_67_0.typeWriter:Play()

	function arg_67_0.typeWriter.endFunc()
		arg_67_0.inTypeWritter = false
		arg_67_0.typeWritterSpeedUp = nil

		local var_68_0 = arg_67_0.typeWriteCallback

		if var_68_0 then
			var_68_0()
		end
	end
end

function var_0_0.getTagetActorTF(arg_69_0, arg_69_1)
	local var_69_0
	local var_69_1
	local var_69_2

	if arg_69_1 == var_0_12.LEFT then
		var_69_0 = arg_69_0.actorLeft
		var_69_1 = arg_69_0.nameLeft
		var_69_2 = arg_69_0.actorRight
	elseif arg_69_1 == var_0_12.RIGHT then
		var_69_0 = arg_69_0.actorRight
		var_69_1 = arg_69_0.nameRight
		var_69_2 = arg_69_0.actorLeft
	elseif arg_69_1 == var_0_12.CENTER then
		var_69_0 = arg_69_0.actorMiddle
		var_69_1 = arg_69_0.nameLeft
	end

	return var_69_0, var_69_1, var_69_2
end

function var_0_0.paintingFadeOut(arg_70_0, arg_70_1, arg_70_2, arg_70_3)
	local var_70_0 = arg_70_2.painting or {}

	if arg_70_1.side == arg_70_2.side then
		if arg_70_3 then
			arg_70_3()
		end

		return
	end

	local var_70_1 = arg_70_0:getTagetActorTF(arg_70_1.side)
	local var_70_2 = arg_70_2.paintingFadeOut.side
	local var_70_3 = arg_70_2.paintingFadeOut.time
	local var_70_4, var_70_5 = arg_70_0:getNameAndPainting(arg_70_1)

	setActive(var_70_1, true)

	local var_70_6 = var_70_1.anchoredPosition
	local var_70_7 = arg_70_0:getTagetActorTF(var_70_2)

	setPaintingPrefab(var_70_7, var_70_5, "duihua")

	local var_70_8 = arg_70_1.actorScale or 1
	local var_70_9 = arg_70_1.dir and arg_70_1.dir < 0 and -1 or 1

	var_70_7.transform.localScale = Vector3(var_70_9 * var_70_8, var_70_8, var_70_8)

	arg_70_0:setSubActors(var_70_7, arg_70_1.subActors)
	arg_70_0:setFade(var_70_7, 1, var_70_0.alpha or var_0_13, 0)
	LeanTween.moveX(rtf(var_70_1), var_70_7.localPosition.x, var_70_3):setUseEstimatedTime(true):setOnComplete(System.Action(function()
		if arg_70_3 then
			arg_70_3()
		end

		setActive(var_70_1, false)
		setActive(var_70_7, true)

		var_70_1.anchoredPosition = var_70_6
	end))
	arg_70_0:setFade(var_70_1, 1, var_70_0.alpha or var_0_13, var_70_3)
end

function var_0_0.setScale(arg_72_0, arg_72_1, arg_72_2, arg_72_3, arg_72_4)
	LeanTween.scale(rtf(arg_72_1), arg_72_3, arg_72_4):setUseEstimatedTime(true):setFrom(arg_72_2)
end

function var_0_0.setCurtainFade(arg_73_0, arg_73_1)
	if arg_73_0.inFadeOut then
		return
	end

	LeanTween.value(go(target), 1, 0, arg_73_1):setUseEstimatedTime(true):setOnUpdate(System.Action_float(function(arg_74_0)
		arg_73_0._curtainCG.alpha = arg_74_0
	end))
end

function var_0_0.setFade(arg_75_0, arg_75_1, arg_75_2, arg_75_3, arg_75_4)
	local var_75_0 = {}
	local var_75_1 = {}

	local function var_75_2(arg_76_0)
		local var_76_0 = arg_76_0:GetComponent(typeof(Image))

		if IsNil(var_76_0) then
			return
		end

		local var_76_1 = var_76_0.material.shader.name == "UI/GrayScale" and {
			name = "_GrayScale",
			color = Color.New(0.21176470588235294, 0.7137254901960784, 0.07058823529411765)
		} or var_76_0.material.shader.name == "UI/Line_Add_Blue" and {
			name = "_GrayScale",
			color = Color.New(1, 1, 1, 0.5882352941176471)
		} or {
			name = "_Color",
			color = Color.white
		}

		table.insert(var_75_1, var_76_1)

		if var_76_0.material == var_76_0.defaultGraphicMaterial then
			var_76_0.material = Material.Instantiate(var_76_0.defaultGraphicMaterial)
			findTF(arg_76_0, "face"):GetComponent(typeof(Image)).material = var_76_0.material

			local var_76_2 = findTF(arg_76_0, "shadow")

			if var_76_2 then
				var_76_2:GetComponent(typeof(Image)):GetComponent(typeof(Image)).material = var_76_0.material
			end

			local var_76_3 = findTF(arg_76_0, "layers")

			if var_76_3 then
				for iter_76_0 = 0, var_76_3.childCount - 1 do
					local var_76_4 = var_76_3:GetChild(iter_76_0)

					if var_76_4 then
						local var_76_5 = var_76_4:GetComponent(typeof(Image))

						if var_76_5 then
							var_76_5:GetComponent(typeof(Image)).material = var_76_0.material
						end
					end
				end
			end

			local var_76_6 = findTF(arg_76_0, "hx")

			if var_76_6 then
				for iter_76_1 = 0, var_76_6.childCount - 1 do
					local var_76_7 = var_76_6:GetChild(iter_76_1)

					if var_76_7 then
						local var_76_8 = var_76_7:GetComponent(typeof(Image))

						if var_76_8 then
							var_76_8:GetComponent(typeof(Image)).material = var_76_0.material
						end
					end
				end
			end
		end

		table.insert(var_75_0, var_76_0.material)
	end

	local var_75_3 = findTF(arg_75_1, "fitter")

	if var_75_3.childCount > 0 then
		local var_75_4 = var_75_3:GetChild(0)

		var_75_2(var_75_4)
	end

	local var_75_5 = findTF(arg_75_1, "actor_sub")

	if var_75_5 and var_75_5.childCount > 0 then
		for iter_75_0 = 1, var_75_5.childCount do
			var_75_2(findTF(var_75_5:GetChild(iter_75_0 - 1), "fitter"):GetChild(0))
		end
	end

	arg_75_0.interactive = false

	LeanTween.value(go(arg_75_1), arg_75_2, arg_75_3, arg_75_4):setOnUpdate(System.Action_float(function(arg_77_0)
		for iter_77_0, iter_77_1 in ipairs(var_75_0) do
			if not IsNil(iter_77_1) then
				iter_77_1:SetColor(var_75_1[iter_77_0].name, var_75_1[iter_77_0].color * Color.New(arg_77_0, arg_77_0, arg_77_0))
			end
		end
	end)):setOnComplete(System.Action(function()
		arg_75_0.interactive = true
	end))
end

function var_0_0.initBg(arg_79_0, arg_79_1)
	var_0_4("enter bg mode............")
	setActive(arg_79_0._bg, true)
	SetActive(arg_79_0._asideContainer, false)
	SetActive(arg_79_0._asideContainer2, false)
	setActive(arg_79_0.actorLeft, false)
	setActive(arg_79_0.actorRight, false)
	setActive(arg_79_0.actorMiddle, false)
	setActive(arg_79_0._curtain, false)
	setActive(arg_79_0._dialogue, true)

	if arg_79_1.blackBg then
		setActive(arg_79_0._curtain, true)

		arg_79_0._curtainCG.alpha = 1
	end

	if arg_79_1.flashin then
		arg_79_0:flashin(arg_79_1)
	end

	local var_79_0 = arg_79_1.side or 0

	setActive(arg_79_0.nameRight, arg_79_1.side == 1)
	setActive(arg_79_0.nameLeft, arg_79_1.side == 0)

	local function var_79_1(arg_80_0, arg_80_1, arg_80_2, arg_80_3, arg_80_4)
		LeanTween.value(go(arg_79_0._bg), arg_80_0, arg_80_1, arg_80_2):setUseEstimatedTime(true):setOnUpdate(System.Action_float(function(arg_81_0)
			arg_79_0._bgCG.alpha = arg_81_0
		end)):setDelay(arg_80_3 or 0):setOnComplete(System.Action(function()
			if arg_80_4 then
				arg_80_4()
			end
		end))
	end

	local var_79_2 = arg_79_1.bgSpeed or 0.5

	if arg_79_1.bgName then
		arg_79_0._bgCG.alpha = 1

		setActive(arg_79_0._subBg, false)
		setActive(arg_79_0._bg2, false)
		setActive(arg_79_0._bg1, false)

		local var_79_3 = arg_79_1.useBg2 and arg_79_0._bg2 or arg_79_0._bg1

		var_79_3:GetComponent(typeof(Image)).color = Color.New(1, 1, 1)

		setActive(arg_79_0._bg, true)
		setActive(var_79_3, true)

		local var_79_4 = LoadSprite("bg/" .. arg_79_1.bgName)

		if arg_79_0.preBg and arg_79_0.preBg ~= arg_79_1.bgName then
			arg_79_0.interactive = false

			var_79_1(1, 0, var_79_2, 0, function()
				setImageSprite(var_79_3, var_79_4)
				var_79_1(0, 1, var_79_2, 0, function()
					arg_79_0.interactive = true
				end)
			end)
		elseif arg_79_0.preBg and arg_79_0.preBg == arg_79_1.bgName then
			-- block empty
		else
			arg_79_0._bgCG.alpha = 0

			setImageSprite(var_79_3, var_79_4)
			var_79_1(0, 1, var_79_2, 0)
		end

		arg_79_0.preBg = arg_79_1.bgName
	end

	if arg_79_1.bgFade then
		arg_79_0.interactive = false

		var_79_1(1, 0, var_79_2, 0, function()
			arg_79_0.interactive = true

			if arg_79_1.blankScreen then
				arg_79_0.blankScreen = true

				SetActive(arg_79_0._curtain, true)

				arg_79_0.blankScreenTimer = Timer.New(function()
					SetActive(arg_79_0._curtain, false)

					arg_79_0.blankScreen = nil

					triggerButton(arg_79_0._go)
				end, arg_79_1.blankScreen, 1)

				arg_79_0.blankScreenTimer:Start()
			end
		end)
		SetActive(arg_79_0._dialogue, false)
	end

	if arg_79_1.subBgName then
		setActive(arg_79_0._subBg, true)

		local var_79_5 = LoadSprite("bg/" .. arg_79_1.subBgName.name)

		setImageSprite(arg_79_0._subBg, var_79_5, true)

		local var_79_6 = arg_79_1.subBgName.anchors or {
			0.5,
			0.5,
			0.5,
			0.5
		}

		arg_79_0._subBg.anchorMin = Vector2(var_79_6[1], var_79_6[2])
		arg_79_0._subBg.anchorMax = Vector2(var_79_6[3], var_79_6[4])

		local var_79_7 = arg_79_1.subBgName.pivot or {
			0.5,
			0.5
		}

		arg_79_0._subBg.pivot = Vector2(var_79_7[1], var_79_7[2])

		local var_79_8 = arg_79_1.subBgName.pos or {
			0,
			0
		}

		arg_79_0._subBg.anchoredPosition = Vector2(var_79_8[1], var_79_8[2])
	end

	setText(arg_79_0.content, arg_79_1.say or "...")
	setActive(arg_79_0._dialogue, arg_79_1.say)

	if arg_79_1.typewriter then
		arg_79_0:TypeWriter(arg_79_1)
	end

	local var_79_9 = arg_79_0:getNameAndPainting(arg_79_1)

	if var_79_0 == 0 then
		setText(arg_79_0.nameLeft:Find("Text"), var_79_9)
	else
		setText(arg_79_0.nameRight:Find("Text"), var_79_9)
	end
end

function var_0_0.getNameAndPainting(arg_87_0, arg_87_1)
	local var_87_0 = ""
	local var_87_1 = ""
	local var_87_2 = arg_87_1.actor

	if not var_87_2 then
		-- block empty
	elseif var_87_2 > 0 then
		print(var_87_2)
		assert(var_0_5[var_87_2], "warning!!! actor is not skinId")

		local var_87_3 = var_0_5[var_87_2].ship_group
		local var_87_4 = ShipGroup.getDefaultShipConfig(var_87_3)

		if not var_87_4 then
			var_87_0 = var_0_5[var_87_2].name
		else
			var_87_0 = Ship.getShipName(var_87_4.id)
		end

		var_87_1 = var_0_5[var_87_2].painting
	elseif var_87_2 == 0 then
		local var_87_5 = getProxy(PlayerProxy)

		assert(var_87_5, "玩家还未创建 检查剧情配置 actor == 0")

		var_87_0 = var_87_5:getData().name
		var_87_1 = "unknown"
	elseif var_87_2 == -1 then
		local var_87_6 = getProxy(PlayerProxy)

		if var_87_6 then
			local var_87_7 = var_87_6:getData()
			local var_87_8 = getProxy(BayProxy):getShipById(var_87_7.character)

			var_87_0 = var_87_8.name
			var_87_1 = var_87_8:getPainting()
		end
	end

	if arg_87_1.actorName then
		var_87_0 = HXSet.hxLan(arg_87_1.actorName)
	end

	if not arg_87_1.painting then
		local var_87_9 = {}
	end

	var_87_0 = arg_87_1.nameColor and setColorStr(var_87_0, arg_87_1.nameColor) or setColorStr(var_87_0, COLOR_WHITE)

	return var_87_0, var_87_1
end

function var_0_0.initOptions(arg_88_0, arg_88_1, arg_88_2)
	var_0_4("enter bg Options............")

	if not arg_88_0.optionItems then
		arg_88_0.optionItems = {}
	end

	arg_88_0:removeOptBtns()

	for iter_88_0, iter_88_1 in ipairs(arg_88_1.options) do
		local var_88_0 = arg_88_0.optionItems[iter_88_0]

		if not var_88_0 then
			var_88_0 = cloneTplTo(arg_88_0._option_tpl, arg_88_0.optionsContainer)
			arg_88_0.optionItems[iter_88_0] = var_88_0
		end

		local var_88_1 = findTF(var_88_0, "option")

		var_88_1.transform.localPosition = Vector2(421, 0)

		setActive(var_88_0, true)

		local var_88_2 = HXSet.hxLan(iter_88_1.content)

		setButtonText(var_88_1, var_88_2)
		onButton(arg_88_0, var_88_1, function()
			arg_88_0:hideOptions(iter_88_0, function()
				arg_88_0.optionFlag = iter_88_1.flag

				table.insert(arg_88_0.selectedOptions, arg_88_0.optionFlag)

				if arg_88_2() then
					arg_88_2()
				end
			end)
		end)
	end

	arg_88_0:showOptions()
end

function var_0_0.showOptions(arg_91_0)
	setActive(arg_91_0.options, true)

	local var_91_0 = 0

	LeanTween.cancel(go(arg_91_0.optionsBg))
	LeanTween.moveX(arg_91_0.optionsBg, 0, 0.5)
	LeanTween.rotate(rtf(arg_91_0.optionsBg), 360, 5):setLoopClamp()

	for iter_91_0, iter_91_1 in ipairs(arg_91_0.optionItems) do
		if isActive(iter_91_1) then
			local var_91_1 = findTF(iter_91_1, "option")

			LeanTween.moveX(var_91_1, 0, 0.4):setDelay(var_91_0 * 0.1)

			var_91_0 = var_91_0 + 1
		end
	end

	arg_91_0.optionsCg.interactable = false

	LeanTween.value(go(arg_91_0.options), 0, 1, 0.2):setOnUpdate(System.Action_float(function(arg_92_0)
		arg_91_0.optionsCg.alpha = arg_92_0
	end))
	LeanTween.delayedCall(var_91_0 * 0.1, System.Action(function()
		arg_91_0.optionsCg.interactable = true
	end))
end

function var_0_0.hideOptions(arg_94_0, arg_94_1, arg_94_2)
	local var_94_0 = 0

	LeanTween.cancel(go(arg_94_0.optionsBg))
	LeanTween.moveX(arg_94_0.optionsBg, 525, 0.5)
	LeanTween.rotate(rtf(arg_94_0.optionsBg), -360, 5)

	for iter_94_0, iter_94_1 in ipairs(arg_94_0.optionItems) do
		if isActive(iter_94_1) and iter_94_0 ~= arg_94_1 then
			local var_94_1 = findTF(iter_94_1, "option")

			LeanTween.moveX(var_94_1, 632, 0.4):setDelay(var_94_0 * 0.1)

			var_94_0 = var_94_0 + 1
		end
	end

	arg_94_0.optionsCg.interactable = false

	LeanTween.value(go(arg_94_0.options), 1, 0, 0.2):setOnUpdate(System.Action_float(function(arg_95_0)
		arg_94_0.optionsCg.alpha = arg_95_0
	end)):setDelay(var_94_0 * 0.1 + 0.8)
	LeanTween.delayedCall(var_94_0 * 0.1 + 1, System.Action(function()
		arg_94_0.skipBtn:GetComponent(typeof(Button)).interactable = true
		arg_94_0.optionsCg.interactable = true

		setActive(arg_94_0.options, false)
		LeanTween.cancel(go(arg_94_0.optionsBg))

		if arg_94_2 then
			arg_94_2()
		end
	end))
end

function var_0_0.removeOptBtns(arg_97_0)
	if not arg_97_0.optionItems then
		return
	end

	for iter_97_0, iter_97_1 in ipairs(arg_97_0.optionItems) do
		setActive(iter_97_1, false)
	end
end

function var_0_0.setEffects(arg_98_0, arg_98_1)
	for iter_98_0, iter_98_1 in pairs(arg_98_1) do
		if iter_98_1.name then
			LeanTween.delayedCall(iter_98_1.delay or 0, System.Action(function()
				local var_99_0 = findTF(arg_98_0._effectPanel, iter_98_1.name)

				if not var_99_0 then
					local var_99_1 = arg_98_0.effectObjs[iter_98_1.name]

					if arg_98_0.isLoadingEffect then
						-- block empty
					elseif not var_99_1 then
						arg_98_0.isLoadingEffect = true

						LoadAndInstantiateAsync("ui", iter_98_1.name, function(arg_100_0)
							arg_98_0.isLoadingEffect = nil
							arg_100_0.name = iter_98_1.name

							setParent(arg_100_0, arg_98_0._effectPanel.transform)
							setActive(arg_100_0, iter_98_1.active)

							arg_98_0.effectObjs[iter_98_1.name] = {}
							arg_98_0.effectObjs[iter_98_1.name][1] = iter_98_1.name
							arg_98_0.effectObjs[iter_98_1.name][2] = arg_100_0
						end)
					else
						setActive(var_99_1[2], iter_98_1.active)
					end
				else
					SetActive(var_99_0, iter_98_1.active)

					if not iter_98_1.active and iter_98_1.destory and arg_98_0.effectObjs[iter_98_1.name] then
						Object.Destroy(arg_98_0.effectObjs[iter_98_1.name][2])

						arg_98_0.effectObjs[iter_98_1.name] = nil
					end
				end
			end))
		end
	end
end

function var_0_0.EndStory(arg_101_0, arg_101_1)
	pg.DelegateInfo.Dispose(arg_101_0)
	arg_101_0:removeOptBtns()

	arg_101_0.preStep = nil
	arg_101_0.targetActorTF = nil
	arg_101_0.inTypeWritter = nil
	arg_101_0.interactive = nil
	arg_101_0.blankScreen = nil
	arg_101_0.inFadeOut = nil

	arg_101_0:hideEffects()

	arg_101_0.preBg = nil
	arg_101_0.stopBGM = nil
	arg_101_0.blackSkip = nil
	arg_101_0.bgm = nil

	setActive(arg_101_0.actorRight, false)
	setActive(arg_101_0.actorLeft, false)
	setActive(arg_101_0.actorMiddle, false)

	local var_101_0 = arg_101_0.storyId

	pg.m02:sendNotification(GAME.STORY_UPDATE, {
		storyId = var_101_0
	})

	arg_101_0.storyId = nil

	SetActive(arg_101_0._go, false)
	LeanTween.alpha(rtf(arg_101_0._go), 0.6823529411764706, 0):setUseEstimatedTime(true)
	pg.m02:sendNotification(GAME.STORY_END, var_101_0)

	for iter_101_0, iter_101_1 in pairs(arg_101_0.effectObjs) do
		PoolMgr.GetInstance():ReturnUI(iter_101_1[1], iter_101_1[2])
	end

	arg_101_0.effectObjs = {}

	if arg_101_1 then
		arg_101_1()
	end

	arg_101_0:popQuery()
end

function var_0_0.setSubActors(arg_102_0, arg_102_1, arg_102_2)
	local var_102_0 = findTF(arg_102_1, "actor_sub")

	if not var_102_0 then
		return
	end

	removeAllChildren(var_102_0)

	if not arg_102_2 then
		return
	end

	local var_102_1 = findTF(arg_102_1, "tpl")

	for iter_102_0, iter_102_1 in ipairs(arg_102_2) do
		local var_102_2, var_102_3 = arg_102_0:getNameAndPainting({
			actor = iter_102_1.actor
		})
		local var_102_4 = cloneTplTo(var_102_1, var_102_0)

		setPaintingPrefab(var_102_4, var_102_3, "duihua")

		local var_102_5 = findTF(var_102_4, "fitter"):GetChild(0)
		local var_102_6 = findTF(var_102_5, "face")
		local var_102_7 = ShipExpressionHelper.SetExpression(var_102_5, var_102_3, "default")

		if iter_102_1.expression then
			local var_102_8 = GetSpriteFromAtlas("paintingface/" .. var_102_3, iter_102_1.expression)

			setActive(var_102_6, var_102_7 or iter_102_1.expression)
			setImageSprite(var_102_6, var_102_8)
		end

		if iter_102_1.pos then
			setAnchoredPosition(var_102_4, iter_102_1.pos)
		end

		if iter_102_1.dir then
			local var_102_9 = arg_102_2.scale or 1

			var_102_4.transform.localScale = Vector3(iter_102_1.dir * var_102_9, var_102_9, var_102_9)
		end

		arg_102_0:updatePainting(var_102_4, iter_102_1.paintingNoise)
	end
end

function var_0_0.popQuery(arg_103_0)
	if table.getCount(var_0_8) > 0 then
		local var_103_0 = var_0_8[1]

		table.remove(var_0_8, 1)

		if var_103_0 then
			arg_103_0:Play(var_103_0[1], var_103_0[2])
		end
	end
end

function var_0_0.addQuery(arg_104_0, arg_104_1, arg_104_2)
	table.insert(var_0_8, {
		arg_104_1,
		arg_104_2
	})
end

function var_0_0.isActive(arg_105_0)
	return isActive(arg_105_0._go)
end

function var_0_0.updatePainting(arg_106_0, arg_106_1, arg_106_2)
	if not arg_106_0.tweenObjs then
		arg_106_0.tweenObjs = {}
	end

	local function var_106_0(arg_107_0)
		arg_107_0.material:SetFloat("_LineGray", 0.3)
		arg_107_0.material:SetFloat("_TearDistance", 0)
		LeanTween.cancel(arg_107_0.gameObject)

		arg_106_0.tweenObjs[arg_107_0.gameObject] = arg_107_0.gameObject

		LeanTween.value(arg_107_0.gameObject, 0, 2, 2):setLoopClamp():setOnUpdate(System.Action_float(function(arg_108_0)
			if arg_108_0 >= 1.2 then
				arg_107_0.material:SetFloat("_LineGray", 0.3)
			elseif arg_108_0 >= 1.1 then
				arg_107_0.material:SetFloat("_LineGray", 0.45)
			elseif arg_108_0 >= 1.03 then
				arg_107_0.material:SetFloat("_TearDistance", 0)
			elseif arg_108_0 >= 1 then
				arg_107_0.material:SetFloat("_TearDistance", 0.3)
			elseif arg_108_0 >= 0.35 then
				arg_107_0.material:SetFloat("_LineGray", 0.3)
			elseif arg_108_0 >= 0.3 then
				arg_107_0.material:SetFloat("_LineGray", 0.4)
			elseif arg_108_0 >= 0.25 then
				arg_107_0.material:SetFloat("_LineGray", 0.3)
			elseif arg_108_0 >= 0.2 then
				arg_107_0.material:SetFloat("_LineGray", 0.4)
			end
		end))
	end

	local var_106_1 = findTF(arg_106_1, "fitter"):GetChild(0)

	if var_106_1 then
		local var_106_2 = GetComponent(var_106_1, "MeshImage")

		if not var_106_2 then
			return
		end

		if arg_106_2 then
			var_106_2.material = arg_106_0.material1

			var_106_2.material:SetFloat("_LineDensity", 7)
			var_106_0(var_106_2)
		else
			LeanTween.cancel(var_106_2.gameObject)

			var_106_2.material = nil
		end

		local var_106_3 = findTF(var_106_1, "face")

		if var_106_3 and isActive(var_106_3) then
			local var_106_4 = GetComponent(var_106_3, "Image")

			if arg_106_2 then
				var_106_4.material = arg_106_0.material1

				var_106_4.material:SetFloat("_LineDensity", 7)
				var_106_0(var_106_4)
			else
				LeanTween.cancel(var_106_4.gameObject)

				var_106_4.material = nil
			end
		end

		local var_106_5 = findTF(var_106_1, "layers")

		if var_106_5 and isActive(var_106_5) then
			for iter_106_0 = 0, var_106_5.childCount - 1 do
				local var_106_6 = var_106_5:GetChild(iter_106_0)
				local var_106_7 = GetComponent(var_106_6, "Image")

				if arg_106_2 then
					var_106_7.material = arg_106_0.material1

					var_106_7.material:SetFloat("_LineDensity", 7)
					var_106_0(var_106_7)
				else
					LeanTween.cancel(var_106_7.gameObject)

					var_106_7.material = nil
				end
			end
		end

		local var_106_8 = findTF(var_106_1, "hx")

		if var_106_8 and isActive(var_106_8) then
			if arg_106_2 then
				setActive(var_106_8, false)
			else
				setActive(var_106_8, true)
			end
		end
	end
end
