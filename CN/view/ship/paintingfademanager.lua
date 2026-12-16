local var_0_0 = class("PaintingFadeManager")
local var_0_1 = 1
local var_0_2 = 0.3
local var_0_3 = 0.3

var_0_0.PAINTING_TYPE = {
	LIVE2D = 3,
	MESH = 1,
	SPINE = 2
}

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2)
	arg_1_0._fadeInTime = arg_1_1 or var_0_2
	arg_1_0._fadeOutTime = arg_1_2 or var_0_3
	arg_1_0._uiCanvasTF = GameObject.Find("UICamera/Canvas").transform

	arg_1_0:CreateRawImage()
	parallelAsync({
		function(arg_2_0)
			LoadAnyAsync("ui/paintingopacityui", "", typeof(GameObject), function(arg_3_0)
				if arg_1_0._isDispose then
					if not IsNil(arg_3_0) then
						Destroy(arg_3_0)
					end

					return
				end

				if IsNil(arg_3_0) then
					warning("PaintingFadeManager: load ui/paintingopacityui failed")
					arg_2_0()

					return
				end

				arg_1_0._paintingOpacity = PaintingOpacity.New(arg_3_0)

				arg_1_0._paintingOpacity:SetRawImage(arg_1_0._rawImageCom)
				setActive(arg_1_0._rawImageGo, false)
				arg_1_0:ApplyPendingState()
				arg_2_0()
			end)
		end,
		function(arg_4_0)
			LoadAnyAsync("ui/paintingopacityprogressui", "", typeof(GameObject), function(arg_5_0)
				if arg_1_0._isDispose then
					if not IsNil(arg_5_0) then
						Destroy(arg_5_0)
					end

					return
				end

				if IsNil(arg_5_0) then
					warning("PaintingFadeManager: load ui/paintingopacityprogressui failed")
					arg_4_0()

					return
				end

				arg_1_0._progressUI = tf(arg_5_0)
				arg_1_0._progressText = findTF(arg_1_0._progressUI, "text")

				setActive(arg_1_0._progressUI, false)

				if arg_1_0._pendingLoading then
					arg_1_0._pendingLoading = nil

					arg_1_0:SetLoading(true)
				end

				arg_4_0()
			end)
		end
	})

	arg_1_0._screenTimer = Timer.New(function()
		arg_1_0:OnScreenSizeChange()
		arg_1_0:UpdateContainerOffset()
		arg_1_0:UpdateProgress()
	end, 0.03333333333333333, -1)

	arg_1_0._screenTimer:Start()
end

function var_0_0.IsOpacityReady(arg_7_0)
	return not arg_7_0._isDispose and arg_7_0._paintingOpacity ~= nil
end

function var_0_0.ApplyPendingState(arg_8_0)
	if not arg_8_0:IsOpacityReady() then
		return
	end

	if arg_8_0._pendingFillter then
		arg_8_0._paintingOpacity:SetMeshPaintingFillter(arg_8_0._pendingFillter)

		arg_8_0._pendingFillter = nil
	end

	if arg_8_0._pendingContainerOffset then
		local var_8_0 = arg_8_0._pendingContainerOffset

		arg_8_0._pendingContainerOffset = nil

		arg_8_0._paintingOpacity:SetPaintingContainerOffset(var_8_0[1], var_8_0[2], var_8_0[3])
	end

	if arg_8_0._pendingPainting then
		local var_8_1 = arg_8_0._pendingPainting

		arg_8_0._pendingPainting = nil

		if not IsNil(var_8_1.paintingTF) and not IsNil(var_8_1.parent) then
			arg_8_0:SetOpacityPainting(var_8_1.paintingTF, var_8_1.parent, var_8_1.type)
			arg_8_0._paintingOpacity:RevertPaintingContent()
		end
	end
end

function var_0_0.UpdateProgress(arg_9_0)
	if arg_9_0._progressNum and arg_9_0._progressNum < 100 then
		arg_9_0._progressNum = arg_9_0._progressNum + math.random(3, 7)
		arg_9_0._progressNum = math.min(arg_9_0._progressNum, 100)
	end

	if arg_9_0._progressNum and not IsNil(arg_9_0._progressText) then
		setText(arg_9_0._progressText, tostring(arg_9_0._progressNum) .. "%")
	end
end

function var_0_0.OnScreenSizeChange(arg_10_0)
	if arg_10_0:IsOpacityReady() and not IsNil(arg_10_0._rawImageGo) and not IsNil(arg_10_0._uiCanvasTF) then
		local var_10_0 = math.ceil(arg_10_0._uiCanvasTF.sizeDelta.x)
		local var_10_1 = math.ceil(arg_10_0._uiCanvasTF.sizeDelta.y)

		if arg_10_0._rawImageGo.transform.sizeDelta.x ~= var_10_0 or arg_10_0._rawImageGo.transform.sizeDelta.y ~= var_10_1 then
			arg_10_0._paintingOpacity:ResizeRenderTexture(var_10_0, var_10_1)

			arg_10_0._rawImageGo.transform.sizeDelta = Vector2(var_10_0, var_10_1)
		end
	end
end

function var_0_0.CreateRawImage(arg_11_0)
	arg_11_0._rawImageGo = GameObject.New("PaintingRawImage")

	arg_11_0._rawImageGo:AddComponent(typeof(UnityEngine.UI.RawImage))

	arg_11_0._rawImageCom = GetComponent(arg_11_0._rawImageGo, "UnityEngine.UI.RawImage")
	arg_11_0._rawImageCom.raycastTarget = false

	setActive(arg_11_0._rawImageGo, false)
end

function var_0_0.ResetPaintingContainerOffset(arg_12_0, arg_12_1, arg_12_2, arg_12_3)
	if arg_12_0._isDispose then
		return
	end

	if arg_12_0:IsOpacityReady() then
		arg_12_0._paintingOpacity:SetPaintingContainerOffset(arg_12_1, arg_12_2, arg_12_3)
	else
		arg_12_0._pendingContainerOffset = {
			arg_12_1,
			arg_12_2,
			arg_12_3
		}
	end

	arg_12_0:ResetRawImageOffset()
end

function var_0_0.UpdateContainerOffset(arg_13_0)
	if arg_13_0:IsOpacityReady() and not IsNil(arg_13_0._rawPaintingContiner) then
		local var_13_0 = arg_13_0._rawPaintingContiner.anchoredPosition
		local var_13_1 = arg_13_0._rawPaintingContiner.localScale

		arg_13_0._paintingOpacity:SetContainerOffset(var_13_0, var_13_1)
	end
end

function var_0_0.GetPaintingContainer(arg_14_0)
	if not arg_14_0:IsOpacityReady() then
		return nil
	end

	return arg_14_0._paintingOpacity:GetContainerTF()
end

function var_0_0.GetSpinePaintingContainer(arg_15_0)
	if not arg_15_0:IsOpacityReady() then
		return nil
	end

	return arg_15_0._paintingOpacity:GetSpinePaintingContainer()
end

function var_0_0.SetLoading(arg_16_0, arg_16_1)
	if arg_16_0._isDispose then
		return
	end

	if IsNil(arg_16_0._progressUI) then
		arg_16_0._pendingLoading = arg_16_1 and true or nil

		return
	end

	arg_16_0._progressNum = math.random(0, 80)

	if arg_16_1 then
		if not arg_16_0._overlay then
			arg_16_0._overlay = true

			pg.UIMgr.GetInstance():OverlayPanel(arg_16_0._progressUI, {
				type = LayerWeightConst.UI_TYPE_SUB
			})
		end

		setActive(arg_16_0._progressUI, true)
		arg_16_0:UpdateProgress()
	else
		if arg_16_0._overlay then
			arg_16_0._overlay = false

			pg.UIMgr.GetInstance():UnOverlayPanel(arg_16_0._progressUI)
		end

		setActive(arg_16_0._progressUI, false)
	end
end

function var_0_0.SetRawPaintingContainer(arg_17_0, arg_17_1, arg_17_2)
	if arg_17_0._isDispose then
		return
	end

	arg_17_0._rawPaintingContiner = arg_17_1
	arg_17_0._rawImageContainer = arg_17_2 or arg_17_0._rawPaintingContiner.parent

	setParent(arg_17_0._rawImageGo.transform, arg_17_0._rawImageContainer, false)
	arg_17_0:ResetRawImageOffset()
end

function var_0_0.ResetRawImageOffset(arg_18_0)
	if IsNil(arg_18_0._rawImageContainer) or IsNil(arg_18_0._rawImageGo) then
		return
	end

	local var_18_0 = GameObject.Find("UICamera"):GetComponent(typeof(UnityEngine.Camera))
	local var_18_1 = Vector3(Screen.width / 2, Screen.height / 2)
	local var_18_2 = var_18_0:ScreenToWorldPoint(var_18_1)
	local var_18_3 = arg_18_0._rawImageContainer:InverseTransformPoint(var_18_2)

	var_18_3.z = 0
	arg_18_0._rawImageGo.transform.localPosition = var_18_3
end

function var_0_0.SetOpacityPainting(arg_19_0, arg_19_1, arg_19_2, arg_19_3, arg_19_4)
	if arg_19_0._isDispose then
		return
	end

	arg_19_0.type = arg_19_3

	if not arg_19_0:IsOpacityReady() then
		arg_19_0._pendingPainting = {
			paintingTF = arg_19_1,
			parent = arg_19_2,
			type = arg_19_3
		}

		return
	end

	if arg_19_3 == arg_19_0.PAINTING_TYPE.MESH then
		arg_19_0._paintingOpacity:SetMeshPainting(arg_19_1, arg_19_2)
	elseif arg_19_3 == arg_19_0.PAINTING_TYPE.SPINE then
		arg_19_0._paintingOpacity:SetSpinePainting(arg_19_1, arg_19_2)
	elseif arg_19_3 == arg_19_0.PAINTING_TYPE.LIVE2D then
		arg_19_0._paintingOpacity:SetLive2DPainting(arg_19_1, arg_19_2)
	end
end

function var_0_0.DisablePainting(arg_20_0)
	arg_20_0._pendingPainting = nil

	if arg_20_0:IsOpacityReady() then
		arg_20_0._paintingOpacity:DisablePainting()
	end
end

function var_0_0.SetPaintingFadeOut(arg_21_0, arg_21_1)
	if arg_21_0:IsOpacityReady() then
		if not isActive(arg_21_0._rawImageGo) then
			setActive(arg_21_0._rawImageGo, true)
		end

		arg_21_0._paintingOpacity:SetRawImageAlpha(1)
		arg_21_0._paintingOpacity:SetPaintingAlphaTween(0, arg_21_0._fadeOutTime, arg_21_1)
	elseif arg_21_1 then
		arg_21_1()

		arg_21_1 = nil
	end

	arg_21_0._paintingFadeFlag = true
end

function var_0_0.SetPaintingFadeIn(arg_22_0, arg_22_1)
	if arg_22_0:IsOpacityReady() then
		if not isActive(arg_22_0._rawImageGo) then
			setActive(arg_22_0._rawImageGo, true)
		end

		arg_22_0._paintingOpacity:SetRawImageAlpha(0)

		local var_22_0 = arg_22_0.type == arg_22_0.PAINTING_TYPE.LIVE2D and var_0_1 or arg_22_0._fadeInTime

		arg_22_0._paintingOpacity:SetPaintingAlphaTween(1, var_22_0, arg_22_1)
	elseif arg_22_1 then
		arg_22_1()

		arg_22_1 = nil
	end

	arg_22_0._paintingFadeFlag = true
end

function var_0_0.SetPaintingAlpha(arg_23_0, arg_23_1)
	if not arg_23_0:IsOpacityReady() then
		return
	end

	if not isActive(arg_23_0._rawImageGo) then
		setActive(arg_23_0._rawImageGo, true)
	end

	arg_23_0._paintingOpacity:ClearAlphaTween()
	arg_23_0._paintingOpacity:SetRawImageAlpha(arg_23_1)
end

function var_0_0.SetMeshPaintingFillter(arg_24_0, arg_24_1)
	if arg_24_0._isDispose then
		return
	end

	if arg_24_0:IsOpacityReady() then
		arg_24_0._paintingOpacity:SetMeshPaintingFillter(arg_24_1)
	else
		arg_24_0._pendingFillter = arg_24_1
	end
end

function var_0_0.RevertPaintingContainer(arg_25_0)
	if not arg_25_0:IsOpacityReady() then
		return
	end

	arg_25_0._paintingOpacity:RevertPaintingContent()
end

function var_0_0.Dispose(arg_26_0)
	if arg_26_0._isDispose then
		return
	end

	arg_26_0._isDispose = true
	arg_26_0._rawPaintingContiner = nil
	arg_26_0._rawImageContainer = nil
	arg_26_0._bgContiner = nil
	arg_26_0._pendingPainting = nil
	arg_26_0._pendingFillter = nil
	arg_26_0._pendingContainerOffset = nil
	arg_26_0._pendingLoading = nil

	if arg_26_0._progressUI then
		if arg_26_0._overlay then
			arg_26_0._overlay = false

			pg.UIMgr.GetInstance():UnOverlayPanel(arg_26_0._progressUI)
		end

		Destroy(arg_26_0._progressUI)

		arg_26_0._progressUI = nil
		arg_26_0._progressText = nil
	end

	if arg_26_0._screenTimer then
		arg_26_0._screenTimer:Stop()

		arg_26_0._screenTimer = nil
	end

	if arg_26_0._paintingOpacity then
		arg_26_0._paintingOpacity:Dispose()

		arg_26_0._paintingOpacity = nil
	end

	if arg_26_0._rawImageGo then
		Destroy(arg_26_0._rawImageGo)

		arg_26_0._rawImageGo = nil
		arg_26_0._rawImageCom = nil
	end
end

return var_0_0
