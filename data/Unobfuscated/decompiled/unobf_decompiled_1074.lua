
local _Players = game:GetService('Players')
local _UserInputService = game:GetService('UserInputService')
local _TweenService = game:GetService('TweenService')
local _PlayerGui = _Players.LocalPlayer:WaitForChild('PlayerGui')
local u5 = {
    Background = Color3.fromRGB(32, 34, 37),
    Secondary = Color3.fromRGB(47, 49, 54),
    Accent = Color3.fromRGB(114, 137, 218),
    Text = Color3.fromRGB(255, 255, 255),
    TextDark = Color3.fromRGB(185, 187, 190),
}
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'FunctionUtilityGui'
_ScreenGui.Parent = _PlayerGui

local _Frame = Instance.new('Frame')

_Frame.Name = 'MainFrame'
_Frame.Size = UDim2.new(0, 320, 0, 330)
_Frame.Position = UDim2.new(0.5, -160, 0.5, -165)
_Frame.BackgroundColor3 = u5.Background
_Frame.Parent = _ScreenGui

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Name = 'Title'
_TextLabel.Size = UDim2.new(1, 0, 0, 40)
_TextLabel.Position = UDim2.new(0, 0, 0, 0)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = 'Function Utility'
_TextLabel.TextColor3 = u5.Text
_TextLabel.TextSize = 20
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.Parent = _Frame

local function v14(p9, p10, p11)
    local _TextButton = Instance.new('TextButton')

    _TextButton.Name = p9
    _TextButton.Size = UDim2.new(1, -20, 0, 35)
    _TextButton.Position = p11
    _TextButton.BackgroundColor3 = u5.Secondary
    _TextButton.Text = p10
    _TextButton.TextColor3 = u5.Text
    _TextButton.Font = Enum.Font.GothamSemibold
    _TextButton.TextSize = 14
    _TextButton.AutoButtonColor = false
    _TextButton.Parent = _Frame

    _TextButton.MouseEnter:Connect(function()
        _TweenService:Create(_TextButton, TweenInfo.new(0.2), {
            BackgroundColor3 = u5.Accent,
        }):Play()
    end)
    _TextButton.MouseLeave:Connect(function()
        _TweenService:Create(_TextButton, TweenInfo.new(0.2), {
            BackgroundColor3 = u5.Secondary,
        }):Play()
    end)

    local _UICorner = Instance.new('UICorner')

    _UICorner.CornerRadius = UDim.new(0, 6)
    _UICorner.Parent = _TextButton

    return _TextButton
end

local _TextBox = Instance.new('TextBox')

_TextBox.Name = 'InputBox'
_TextBox.Size = UDim2.new(1, -20, 0, 35)
_TextBox.Position = UDim2.new(0, 10, 0, 50)
_TextBox.BackgroundColor3 = u5.Secondary
_TextBox.Text = ''
_TextBox.PlaceholderText = 'Enter function name'
_TextBox.TextColor3 = u5.Text
_TextBox.PlaceholderColor3 = u5.TextDark
_TextBox.Font = Enum.Font.GothamSemibold
_TextBox.TextSize = 14
_TextBox.Parent = _Frame
Instance.new('UICorner', _TextBox).CornerRadius = UDim.new(0, 6)

local _CopyButton = v14('CopyButton', 'Copy All Functions', UDim2.new(0, 10, 0, 95))
local _FireButton = v14('FireButton', 'Fire Function', UDim2.new(0, 10, 0, 140))
local _UpvaluesButton = v14('UpvaluesButton', 'Get Upvalues', UDim2.new(0, 10, 0, 185))
local _ConstantsButton = v14('ConstantsButton', 'Get Constants', UDim2.new(0, 10, 0, 230))

v14('SourceButton', 'Get Source', UDim2.new(0, 10, 0, 275))

local _UICorner2 = Instance.new('UICorner')

_UICorner2.CornerRadius = UDim.new(0, 10)
_UICorner2.Parent = _Frame

local _ImageLabel = Instance.new('ImageLabel')

_ImageLabel.Name = 'Shadow'
_ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
_ImageLabel.Size = UDim2.new(1, 47, 1, 47)
_ImageLabel.ZIndex = -1
_ImageLabel.Image = 'rbxassetid://6014261993'
_ImageLabel.ImageColor3 = Color3.fromRGB(0, 0, 0)
_ImageLabel.ImageTransparency = 0.5
_ImageLabel.ScaleType = Enum.ScaleType.Slice
_ImageLabel.SliceCenter = Rect.new(49, 49, 450, 450)
_ImageLabel.Parent = _Frame

local u22 = false
local u23 = nil
local u24 = nil
local u25 = nil

local function u28(p26)
    local v27 = p26.Position - u24

    _Frame.Position = UDim2.new(u25.X.Scale, u25.X.Offset + v27.X, u25.Y.Scale, u25.Y.Offset + v27.Y)
end

_Frame.InputBegan:Connect(function(p29)
    if p29.UserInputType == Enum.UserInputType.MouseButton1 then
        u22 = true
        u24 = p29.Position
        u25 = _Frame.Position

        p29.Changed:Connect(function()
            if p29.UserInputState == Enum.UserInputState.End then
                u22 = false
            end
        end)
    end
end)
_Frame.InputChanged:Connect(function(p30)
    if p30.UserInputType == Enum.UserInputType.MouseMovement then
        u23 = p30
    end
end)
_UserInputService.InputChanged:Connect(function(p31)
    if p31 == u23 and u22 then
        u28(p31)
    end
end)

local u32 = {
    'extrapolate',
    'IsA',
    'JSONDecode',
    'JSONEncode',
    'generateClassData',
    'generatePropertyData',
    'GetService',
    'GetTextBoundsAsync',
    'Destroy',
    '__newindex',
    'create',
    'viewingEnded',
    'viewingStarted',
    'updateSize',
    '_updateTextBounds',
    'totalChildrenChanged',
    'wait',
    'ceil',
    'typeof',
    'pcall',
    'CollectScripts',
    'ParseObject',
    'GetPropertyXml',
    'GetProperty',
    'IsExcludedItem',
    'pullApi',
    'sanitiseStringValue',
    'getProperty',
    'isService',
    'new',
    'getConstants',
    'getUpvalues',
    'fireFunction',
    'fromOffset',
    'spawn',
    'format',
    'setmetatable',
    'max',
    'clamp',
    'atan2',
    'assert',
    '_updateVertices',
    '__index',
    '_updateScale',
    '_updateRadius',
    '_updatePosition',
    'handleLabelAndImageChangesUnstaggered',
    'setCaptionEnabled',
    'checkIfOutsideParentXBounds',
    'updatePosition',
    'Pather',
    'CharacterAdded',
    'HumanoidStateEnabledChanged',
    'Hide',
    'GetUserJumpEnabled',
    'SetUserJumpEnabled',
    'UpdateJump',
    'UpdateMovement',
    'Stop',
    'Start',
    'OnTouchEnded',
    'OnTouchChanged',
    'OnTouchBegan',
    'DisconnectEvents',
    'GetEquippedTool',
    'getCollidableExtentsSize',
    'OnInputEnded',
    'Enable',
    'MoveStick',
    'DoMove',
    'InputInFrame',
    'FadeThumbstickFrame',
    'GetIsJumping',
    'DisconnectGamepadConnectionListeners',
    'disconnectAll',
    'disconnect',
    'trackBoundFunction',
    'trackConnection',
    'IsMoveVectorCameraRelative',
    'GetMoveVector',
    'OnTouchMovementModeChange',
    'OnComputerMovementModeChange',
    'OnCharacterRemoving',
    'OnCharacterAdded',
    'Disable',
    'GetActiveController',
    'Decompile',
    'AppendSharedStrings',
    'CreateBaseDirectory',
    'getClassFromApi',
    'sanitiseNumberValue',
    'convertToBitValue',
    'isViableDecompileScript',
    'newHandler',
    'shallowMerge',
    '_calculateFill',
    '__tostring',
    '__iter',
    'staggeredCallback',
    'updateHotkey',
    'HandleMoveTo',
    'UpdateIgnoreTag',
    'placePathWaypoint',
    'Reset',
    'setGoal',
    '_GetFirstPersonLocalOffset',
    '_GetThirdPersonLocalOffset',
    'SetCameraToSubjectDistance',
    'SetInitialOrientation',
    'updateProperty',
    'OnTap',
    'setInputEnabled',
    'getRotation',
    'enableCameraToggleInput',
    'createTrailDots',
    'CreateTween',
    'OnCurrentGamepadDisconnected',
    'UnbindContextActions',
    'BindContextActions',
    'GetHighestPriorityGamepad',
    'ConnectFocusEventListeners',
    'GetClickToMoveController',
    'Update',
    'GamepadZoomPress',
    'setCameraModeToastOpen',
    'setCameraModeToastEnabled',
    'SetZoomParameters',
    'playerRemoving',
    'playerAdded',
    'OnEnabledChanged',
    'OnGameSettingsTouchMovementModeChanged',
    'StepZoom',
    'GetCameraToggleOffset',
    'getPanning',
    'inputEnded',
    'inputChanged',
    'inputBegan',
    'thumbstick',
    'getRotationActivated',
    'resetInputForFrameEnd',
    'OnLocalPlayerCameraPropertyChanged',
    'ReleaseSpring',
    'GetZoomRadius',
    'Step',
    'GetCameraHeight',
    'GetHumanoid',
    'Cleanup',
    'OnDevTouchMovementModeChanged',
    'OnDynamicThumbstickEnabled',
    'OnCurrentCameraChanged',
    'OnViewportSizeChanged',
    'GetSubjectPosition',
    'GetSubjectCFrame',
    'GetHumanoidRootPart',
    'CreateEndWaypoint',
    'SetCameraMovementMode',
    'setTogglePan',
    'getTogglePan',
    'getHoldPan',
    'getInputEnabled',
    'TweenInFrom',
    'pointerAction',
    'gamepadReset',
    'gamepadZoomPress',
    'keypress',
    'isInDynamicThumbstickArea',
    'IsFiniteVector3',
    'OnUserGameSettingsPropertyChanged',
    'SetIgnoredPartsTag',
    'GetWaypointsAlwaysOnTop',
    'SetWaypointsAlwaysOnTop',
    'GetEndWaypointTexture',
    'SetEndWaypointTexture',
    'GetWaypointRadius',
    'SetWaypointRadius',
    'GetWaypointTexture',
    'SetWaypointTexture',
    'FindCharacterAncestor',
    'DoFadeInBackground',
    'LayoutMiddleImages',
    'OnCameraTypeChanged',
    'UpdateMouseLockAvailability',
    'IsValidPartToModify',
    'SetMode',
    'CharacterOutlineBehavior',
    'UpdateRotationCamera',
    'addDrift',
    'StartFadeFromBlack',
    'UpdateThirdPersonFollowTransform',
    'UpdateThirdPersonComfortTransform',
    'UpdateImmersionCamera',
    'matchSize',
    'Create',
    'DisplayFailureWaypoint',
    'NewDisplayModel',
    'ConnectGamepadConnectionListeners',
    'OnNewGamepadConnected',
    'SwitchToController',
    'UpdateTouchGuiVisibility',
    'OnHumanoidSeated',
    'updateVRMoveVector',
    'getGamepadRightThumbstickPosition',
    'GetEstimatedVRTorsoFrame',
    'Disconnect',
    'CancelFailureAnimation',
    'SelectComputerMovementModule',
    'ActivateCameraController',
    'stepAnimate',
    'keyFrameReachedFunc',
    'stopAllAnimations',
    'onTextFocusGained',
    'CreateTouchGuiContainer',
    'SetupCharacterAddedFunction',
    'HumanoidChanged',
    'GetUnreachableWaypointTimeout',
    'SetUnreachableWaypointTimeout',
    'GetAgentSizeIncreaseFactor',
    'SetAgentSizeIncreaseFactor',
    'GetUseDirectPath',
    'EnableMouseLock',
    'OnMouseLockToggled',
    'GetMouseLockOffset',
    'SetUseDirectPath',
    'onPlatformStanding',
    'onSeated',
    'onFallingDown',
    'onGettingUp',
    'onDied',
    '__call',
    'GetIgnoredPartsTag',
    'GetFailureAnimationEnabled',
    'CircleBehavior',
    'CornerBehavior',
    'SetFailureAnimationEnabled',
    'GetShowPath',
    'UpdateFadeFromBlack',
    'ResetZoom',
    'SetShowPath',
    'LeaveFirstPerson',
    'UpdateFirstPersonTransform',
    'OnRenderStepped',
    'updateVisibility',
    'CreatePathDisplay',
    'queryViewport',
    'updateProjection',
    'UpdateMouseBehavior',
    'resetTouchState',
    'playToolAnimation',
    'start',
    'ApplyVRTransform',
    'GetModuleName',
    'CalculateNewLookVector',
    'GetCameraToSubjectDistance',
    'LoadNumberValueParameters',
    'SetAndBoundsCheckDistanceValues',
    'SetAndBoundsCheckElevationValues',
    'SetAndBoundsCheckAzimuthValues',
    'LoadOrCreateNumberValueParameter',
    'IsMouseLocked',
    'DoMouseLockSwitch',
    'OnBoundKeysObjectChanged',
    'GetBindableToggleEvent',
    'GetIsMouseLocked',
    'IsInFirstPerson',
    'OnNewCameraSubject',
    'GetHumanoidPartToFollow',
    'CalculateNewLookVectorVRFromArg',
    'CalculateNewLookVectorFromArg',
    'CalculateNewLookCFrameFromArg',
    'GetCameraLookVector',
    'GetMeasuredDistanceToFocus',
    'EnterFirstPerson',
    'InFirstPerson',
    'SetMouseLockOffset',
    'SetIsMouseLocked',
    'GetCameraMovementMode',
    'GetCameraType',
    'SetCameraType',
    'UpdateForDistancePropertyChange',
    'GetEnabled',
    'InputTranslationToCameraAngleChange',
    'OnPlayerCameraPropertyChange',
    'OnDynamicThumbstickDisabled',
    'GetSubjectRotVelocity',
    'GetSubjectVelocity',
    'GetBodyPartToFollow',
    'getUserFlag',
    'adjustTouchPitchSensitivity',
    'thumbstickCurve',
    'SetSubject',
    'ConvertCameraModeEnumToStandard',
    'GamepadLinearToCurve',
    'SetupTransparency',
    'TeardownTransparency',
    'CachePartsRecursive',
    'RotateVectorByAngleAndRound',
    'GetAngleBetweenXZVectors',
    'IsFinite',
    'Round',
    'sanitizeAngle',
    'getLooseBoundingSphere',
    'mapClamp',
    'map',
    'step',
    'HasToolAncestor',
    'onAxis',
    'OnPlayerAdded',
    'OnCameraSubjectChanged',
    'ShouldUseVehicleCamera',
    'GetControls',
    'GetCameras',
    'CharacterRemoving',
    'GetOcclusionMode',
    'GetObscuredParts',
    'CheckTorsoReference',
    'LimbMoveBehavior',
    'MoveBehavior',
    'LimbBehavior',
    'RayIntersection',
    'AssertTypes',
    'getItemWidth',
    'copyAllFunctions',
    'setTransform',
    'NormalizeAngle',
    'getCFrame',
    'GetAvatarFeetWorldYValue',
    'getToolAnim',
    'rootMotionCompensation',
    'findExistingAnimationInSet',
    'getWidth',
    'SetupAutoPilot',
    'ComputeSteer',
    'ComputeThrottle',
    'OnSteerLeft',
    'statesMatch',
    'getModifications',
    'getClippedClone',
    'getRealInstance',
    'getInstanceValue',
    'getThemeValue',
    'OnSteerRight',
    'OnThrottleDeccel',
    'OnThrottleAccel',
    'joinFeature',
    'getClippedContainer',
    'formatStateName',
    'reverseTable',
    'round',
    'createStagger',
    'setDropdown',
    'freezeMenu',
    'setFrozenMenu',
    'updateBorderSize',
    'CreateWaypointTemplates',
    'UpdateActiveControlModuleEnabled',
    'queryPoint',
    'processDeleteChild',
    'getIconToHighlight',
    'set',
    'change',
    'removeWith',
    'remove',
    'merge',
    'apply',
    'refresh',
    'setVisible',
    'generateUID',
    'copyTable',
    'LinkToInstances',
    'Get',
    'Remove',
    'AddObject',
    'AddPromise',
    'Is',
    'acquireRunnerThreadAndCallEventHandler',
    'Connect',
    'runEventHandlerInFreeThread',
    'destroy',
    'clipOutside',
    'getDropdown',
    'joinDropdown',
    'joinMenu',
    'setCaption',
    'align',
    'setTheme',
    'removeModificationWith',
    'removeModification',
    'modifyChildTheme',
    'modifyTheme',
    'updateParent',
    'refreshAppearance',
    'getInstance',
    'setDisplayOrder',
    'setTopbarEnabled',
    'getIconByUID',
    'getIcons',
    'rollAnimation',
    'scriptChildModified',
    'unbindRoot',
    'bindRoot',
    'unbindNodeDescend',
    'Save',
    'ParseProperty',
    '_newImage',
    'checkGamepadEnabled',
    'updateScreenGui',
    'EnableButton',
    'RunFailureTween',
    'SelectTouchModule',
    'UpdateComfortCamera',
    'UpdateStepRotation',
    '_StepRotation',
    'Popper',
    'getCollisionPoint',
    'testPromotion',
    'touchChanged',
    'touchEnded',
    'touchBegan',
    'GetCameraControlChoice',
    'ActivateOcclusionModule',
    'GetCameraMovementModeFromSettings',
    'stopToolAnimations',
    'setAnimationSpeed',
    'updateAvailableIcons',
    'initializeSoundSystem',
    'updateSelectedObject',
    'switchToAnim',
    'update',
    'setIndicatorVisible',
    'selectionChanged',
    'updateCenteredHoldersHeight',
    'CleanupPath',
    'PlayFailureAnimation',
    'MoveTo',
    'Raycast',
    'FadeThumbstick',
    'calculateRawMoveVector',
    'SmartCircleBehavior',
    'StartVREdgeBlur',
    'updateBounds',
    'characterRemoving',
    'characterAdded',
    'disableCameraToggleInput',
    'getZoomDelta',
    'restoreRotationType',
    'setRotationTypeOverride',
    'restoreMouseBehavior',
    'setMouseBehaviorOverride',
    'restoreMouseIcon',
    'setMouseIconOverride',
    'onSwimming',
    'onFreeFall',
    'onClimbing',
    'onJumping',
    'playAnimation',
    'getHeightScale',
    'configureAnimationSet',
    'terminate',
    'getRealXPositions',
    'registerButton',
    'rebuild',
    'LinkToInstance',
    'modifyBaseTheme',
    'resetInputDevices',
    'onRunning',
    'updateBoundary',
    'processNode',
    'cancel',
    'delay',
    'defer',
    'desynchronize',
    'synchronize',
    'setfenv',
    'getfenv',
    'collectgarbage',
    'Version',
    'version',
    'Stats',
    'stats',
    'require',
    'warn',
    'PluginManager',
    'UserSettings',
    'settings',
    'loadstring',
    'printidentity',
    'Spawn',
    'Delay',
    'Wait',
    'ElapsedTime',
    'elapsedTime',
    'time',
    'tick',
    'print',
    'fromCurrent',
    'fromId',
    'fromName',
    'fromEnum',
    'fromIsoDate',
    'fromLocalTime',
    'fromUniversalTime',
    'fromUnixTimestampMillis',
    'fromUnixTimestamp',
    'now',
    'fromExisting',
    'clear',
    'size',
    'increment',
    'cloneAndFreeze',
    'clone',
    'isFrozen',
    'fromScale',
    'Blue',
    'Green',
    'Yellow',
    'Red',
    'Black',
    'DarkGray',
    'Gray',
    'White',
    'Random',
    'New',
    'palette',
    'random',
    'fromHex',
    'fromHSV',
    'toHSV',
    'fromRGB',
    'min',
    'fromAxis',
    'FromAxis',
    'fromNormalId',
    'FromNormalId',
    'fromRotationBetweenVectors',
    'lookAlong',
    'lookAt',
    'fromMatrix',
    'fromAxisAngle',
    'fromEulerAngles',
    'fromOrientation',
    'fromEulerAnglesYXZ',
    'Angles',
    'fromEulerAnglesXYZ',
    'animateTool',
    'toolKeyFrameReachedFunc',
    'playEmote',
    'setRunSpeed',
    'configureAnimationSetOld',
    'getRigScale',
    'getAvailableIcons',
    'modify',
    'localPlayerRespawned',
    'Add',
    'Fire',
    'getObject',
    'addToReplicatedStorage',
    'setIndicator',
    'notify',
    'setState',
    'getIcon',
    'processAddChild',
    'onFocusReleased',
    'Move',
    'OnLastInputTypeChanged',
    'UpdateEnabled',
    'newPhysicalPropertiesWithClampedMsgClosure',
    'pairs',
    'ipairs',
    'setRight',
    'setMid',
    'setLeft',
    'setCornerRadius',
    'setOrder',
    'setLabel',
    'setImage',
    'disableOverlay',
    'clearNotices',
    'deselect',
    'select',
    'setEnabled',
    'setBehaviour',
    'getStateGroup',
    'getInstanceOrCollective',
    'getCollective',
    'setName',
    'UpdateEdgeBlur',
    'GetVRFocus',
    'OnHeadScaleChanged',
    'GamepadReset',
    'Once',
    'DisconnectAll',
    '_stopBoundFn',
    '_startBoundFn',
    'parsePath',
    'getRelativeVelocity',
    'leave',
    'setCaptionHint',
    'oneClick',
    'autoDeselect',
    'debounce',
    'unlock',
    'lock',
    'addToJanitor',
    'call',
    'unbindToggleKey',
    'bindToggleKey',
    'unbindEvent',
    'bindEvent',
    '_setToggleItemsVisible',
    '_updateSelectionInstances',
    'unbindToggleItem',
    'bindToggleItem',
    'setTextFont',
    'setTextSize',
    'setImageRatio',
    'setImageScale',
    'setWidth',
    'setMenu',
    'fill',
    'copy',
    'len',
    'writestring',
    'readstring',
    'writef64',
    'writef32',
    'writeu32',
    'writei32',
    'writeu16',
    'writei16',
    'writeu8',
    'writei8',
    'readf64',
    'readf32',
    'readu32',
    'readi32',
    'readu16',
    'readi16',
    'readu8',
    'readi8',
    'tostring',
    'fromstring',
    'difftime',
    'date',
    'clock',
    'byteswap',
    'countrz',
    'countlz',
    'rshift',
    'rrotate',
    'replace',
    'lshift',
    'lrotate',
    'extract',
    'btest',
    'bxor',
    'bor',
    'bnot',
    'band',
    'arshift',
    'nfdnormalize',
    'nfcnormalize',
    'graphemes',
    'codes',
    'char',
    'codepoint',
    'offset',
    'dumpcodesize',
    'dumprefs',
    'dumpheap',
    'resetmemorycategory',
    'setmemorycategory',
    'getmemorycategory',
    'loadmodule',
    'profileend',
    'profilebegin',
    'traceback',
    'info',
    'unpack',
    'isfrozen',
    'freeze',
    'find',
    'move',
    'pack',
    'sort',
    'insert',
    'maxn',
    'getn',
    'foreachi',
    'foreach',
    'concat',
    'sign',
    'noise',
    'tan',
    'tanh',
    'sqrt',
    'sin',
    'sinh',
    'randomseed',
    'rad',
    'pow',
    'modf',
    'log',
    'log10',
    'ldexp',
    'frexp',
    'fmod',
    'floor',
    'exp',
    'deg',
    'cos',
    'cosh',
    'atan',
    'asin',
    'acos',
    'abs',
    'packsize',
    'split',
    'upper',
    'sub',
    'reverse',
    'rep',
    'match',
    'lower',
    'gsub',
    'gmatch',
    'byte',
    'resume',
    'close',
    'isyieldable',
    'yield',
    'wrap',
    'status',
    'running',
    'xpcall',
    'type',
    'tonumber',
    'rawlen',
    'rawset',
    'rawget',
    'rawequal',
    'newproxy',
    'next',
    'getmetatable',
    'gcinfo',
    'error',
}

local function v46()
    local v33, v34, v35 = ipairs(u32)
    local v36 = {}
    local v37 = {}
    local v38 = {}

    while true do
        local v39

        v35, v39 = v33(v34, v35)

        if v35 == nil then
            break
        end

        v36[v39] = true
    end

    local v40, v41, v42 = pairs(getgc())

    while true do
        local v43

        v42, v43 = v40(v41, v42)

        if v42 == nil then
            break
        end
        if type(v43) == 'function' then
            local v44 = debug.getinfo(v43)

            if v44.name and not (v37[v44.name] or v36[v44.name]) then
                table.insert(v38, v44.name)

                v37[v44.name] = true
            end
        end
    end

    local v45 = table.concat(v38, '\n')

    setclipboard(v45)
end
local function v52()
    local _Text = _TextBox.Text
    local v48, v49, v50 = pairs(getgc())

    while true do
        local v51

        v50, v51 = v48(v49, v50)

        if v50 == nil then
            break
        end
        if type(v51) == 'function' and debug.getinfo(v51).name == _Text then
            pcall(v51)

            return
        end
    end
end
local function v64()
    local _Text2 = _TextBox.Text
    local v54, v55, v56 = pairs(getgc())

    while true do
        local v57

        v56, v57 = v54(v55, v56)

        if v56 == nil then
            break
        end
        if type(v57) == 'function' and debug.getinfo(v57).name == _Text2 then
            local v58 = debug.getupvalues(v57)
            local v59, v60, v61 = pairs(v58)
            local v62 = ''

            while true do
                local v63

                v61, v63 = v59(v60, v61)

                if v61 == nil then
                    break
                end

                v62 = v62 .. v61 .. ': ' .. tostring(v63) .. '\n'
            end

            setclipboard(v62)

            return
        end
    end
end
local function v72()
    local _Text3 = _TextBox.Text
    local v66, v67, v68 = pairs(getgc())

    while true do
        local v69

        v68, v69 = v66(v67, v68)

        if v68 == nil then
            break
        end
        if type(v69) == 'function' and debug.getinfo(v69).name == _Text3 then
            local v70 = debug.getconstants(v69)
            local v71 = table.concat(v70, '\n')

            setclipboard(v71)

            return
        end
    end
end

_CopyButton.MouseButton1Click:Connect(v46)
_FireButton.MouseButton1Click:Connect(v52)
_UpvaluesButton.MouseButton1Click:Connect(v64)
_ConstantsButton.MouseButton1Click:Connect(v72)
