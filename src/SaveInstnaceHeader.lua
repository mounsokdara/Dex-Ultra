local function notify(text)
    warn("[Dex Loader] " .. tostring(text))
end

if getgenv().daraNativeSave == nil then
    getgenv().daraNativeSave = getgenv().synsaveinstance or getgenv().saveinstance or false
end
local nativeSave = getgenv().daraNativeSave

local ownSaveInstance = (function()

local classProps={
Accessory={"AccessoryType:e"},
AccessoryDescription={"AccessoryType:e","AssetId:l","Instance:r","IsLayered:b","Order:i","Position:v3","Rotation:v3","Scale:v3"},
Accoutrement={"AttachmentPoint:cf"},
AdGui={"AdShape:e","EnableVideoAds:b","FallbackImage:ct","FallbackImageContent:ct"},
AdPlacement={"ActivationInstance:r","AdFormat:e","PlacementId:l"},
AirController={"BalanceMaxTorque:f","BalanceSpeed:f","MaintainAngularMomentum:b","MaintainLinearMomentum:b","MoveMaxForce:f","TurnMaxTorque:f","TurnSpeedFactor:f"},
AlignOrientation={"AlignType:e","CFrame:cf","MaxAngularVelocity:f","MaxTorque:f","Mode:e","PrimaryAxisOnly:b","ReactionTorqueEnabled:b","Responsiveness:f","RigidityEnabled:b"},
AlignPosition={"ApplyAtCenterOfMass:b","ForceLimitMode:e","ForceRelativeTo:e","MaxAxesForce:v3","MaxForce:f","MaxVelocity:f","Mode:e","Position:v3","ReactionForceEnabled:b","Responsiveness:f","RigidityEnabled:b"},
AngularVelocity={"AngularVelocity:v3","MaxTorque:f","ReactionTorqueEnabled:b","RelativeTo:e"},
Animation={"AnimationContent:ct","AnimationId:ct"},
AnimationClip={"Loop:b","Priority:e"},
AnimationConstraint={"AngularDamping:f","AngularStrength:f","IsKinematic:b","LinearDamping:f","LinearStrength:f","MaxForce:f","MaxTorque:f","Transform:cf"},
AnimationImportData={"ForceNewVersion:b","VersionedAssetId:l"},
AnimationNodeDefinition={"NodeId:s","NodeType:e"},
AnimationPlayer={"AnimationContent:ct","AutoPlay:b","Enabled:b","Loop:b","Speed:f","Track:s"},
AnimationTrack={"Priority:e"},
AnimationValueNodeDefinition={"NodeId:s","NodeType:e"},
Animator={"PreferLodEnabled:b"},
ArcHandles={"Axes:ax"},
AssetDeliveryProxy={"Interface:s","Port:i","StartServer:b"},
AssetPatchSettings={"ContentId:s","OutputPath:s","PatchId:s"},
AssetService={"AllowInsertFreeAssets:b"},
Atmosphere={"Color:c3","Decay:c3","Density:f","Glare:f","Haze:f","Offset:f"},
Attachment={"CFrame:cf","Visible:b"},
AudioAnalyzer={"SpectrumEnabled:b","WindowSize:e"},
AudioChannelMixer={"Layout:e"},
AudioChannelSplitter={"Layout:e"},
AudioChorus={"Bypass:b","Depth:f","Mix:f","Rate:f"},
AudioCompressor={"Attack:f","Bypass:b","MakeupGain:f","Ratio:f","Release:f","Threshold:f"},
AudioDeviceInput={"AccessType:e","Active:b","Muted:b","Player:r","Volume:f"},
AudioDeviceOutput={"Player:r"},
AudioDistortion={"Bypass:b","Level:f"},
AudioEcho={"Bypass:b","DelayTime:f","DryLevel:f","Feedback:f","RampTime:f","WetLevel:f"},
AudioEmitter={"AcousticSimulationEnabled:b","AudioInteractionGroup:s","DiffractionEnabled:e","DistanceAttenuationBounds:nr","DistanceAttenuationMode:e","OcclusionEnabled:e","PositionInstance:r","PositionType:e","ReverbEnabled:e"},
AudioEqualizer={"Bypass:b","HighGain:f","LowGain:f","MidGain:f","MidRange:nr"},
AudioFader={"Bypass:b","Volume:f"},
AudioFilter={"Bypass:b","FilterType:e","Frequency:f","Gain:f","Q:f"},
AudioFlanger={"Bypass:b","Depth:f","Mix:f","Rate:f"},
AudioGate={"Attack:f","Bypass:b","Release:f","Threshold:nr"},
AudioLimiter={"Bypass:b","MaxLevel:f","Release:f"},
AudioListener={"AcousticSimulationEnabled:b","AudioInteractionGroup:s","DiffractionEnabled:e","OcclusionEnabled:e","PositionInstance:r","PositionType:e","ReverbEnabled:e"},
AudioPitchShifter={"Bypass:b","Pitch:f","WindowSize:e"},
AudioPlayer={"Asset:ct","AudioContent:ct","AutoLoad:b","AutoPlay:b","LoopRegion:nr","Looping:b","PlaybackRegion:nr","PlaybackSpeed:d","TimePosition:d","Volume:f"},
AudioRecorder={"IsRecording:b"},
AudioReverb={"Bypass:b","DecayRatio:f","DecayTime:f","Density:f","Diffusion:f","DryLevel:f","EarlyDelayTime:f","HighCutFrequency:f","LateDelayTime:f","LowShelfFrequency:f","LowShelfGain:f","ReferenceFrequency:f","WetLevel:f"},
AudioSearchParams={"Album:s","Artist:s","AudioSubType:e","MaxDuration:i","MaxPageSize:i","MinDuration:i","SearchKeyword:s","SortType:e","Tag:s","Title:s"},
AudioSpeechToText={"Enabled:b","Text:s"},
AudioStreamReader={"Layout:e","WindowSize:e"},
AudioStreamWriter={"Layout:e","WindowSize:e"},
AudioTextToSpeech={"AutoLocalize:b","Looping:b","Pitch:f","PlaybackSpeed:f","Speed:f","Text:s","TimePosition:d","VoiceId:s","Volume:f"},
AudioTremolo={"Bypass:b","Depth:f","Duty:f","Frequency:f","Shape:f","Skew:f","Square:f"},
AudioWindSynthesizer={"Enabled:b","PositionInstance:r","PositionType:e","Profile:e","Volume:f"},
AuroraScriptObject={"BehaviorWeak:r","BoundInstanceWeak:r","FrameId:i","LODLevel:i","PriorFrameInvoked:i"},
AvatarAbilityRules={"CharacterControllerMode:e","EnableClimbing:b","EnableCrouching:b","EnableFallingDown:b","EnableGettingUp:b","EnableHolding:b","EnableJumping:b","EnableReaching:b","EnableRunning:b","EnableSitting:b","EnableSprinting:b","EnableSwimming:b","EnableTurning:b"},
AvatarAccessoryRules={"AccessoryMode:e","BackAccessoryOverride:l","EnableEmissives:b","EnableSound:b","EnableSpawnEffects:b","EnableVFX:b","FaceAccessoryOverride:l","FrontAccessoryOverride:l","HairAccessoryOverride:l","HeadAccessoryOverride:l","LimitBounds:v3","LimitMethod:e","NeckAccessoryOverride:l","ShoulderAccessoryOverride:l","WaistAccessoryOverride:l"},
AvatarAnimationRules={"AnimationPacksMode:e","ClimbAnimationOverride:l","FallAnimationOverride:l","IdleAltAnimationOverride:l","IdleAnimationOverride:l","JumpAnimationOverride:l","MoodAnimationOverride:l","RunAnimationOverride:l","SwimAnimationOverride:l","SwimIdleAnimationOverride:l","WalkAnimationOverride:l"},
AvatarBodyRules={"AvatarType:e","BuildMode:e","CustomBuildBodyType:nr","CustomBuildHead:nr","CustomBuildHeight:nr","CustomBuildProportions:nr","CustomBuildWidth:nr","CustomWorldHeight:nr","HeadOverride:l","LeftArmOverride:l","LeftLegOverride:l","RightArmOverride:l","RightLegOverride:l","ScaleMode:e","TorsoOverride:l"},
AvatarClothingRules={"ClassicPantsOverride:l","ClassicShirtOverride:l","ClassicTShirtOverride:l","ClothingMode:e","DressSkirtAccessoryOverride:l","JacketAccessoryOverride:l","LeftShoeAccessoryOverride:l","LimitBounds:v3","PantsAccessoryOverride:l","RightShoeAccessoryOverride:l","ShirtAccessoryOverride:l","ShortsAccessoryOverride:l","SweaterAccessoryOverride:l","TShirtAccessoryOverride:l"},
AvatarCollisionRules={"BodyPartsCollidableOnDeath:b","CollisionMode:e","HitboxSize:v3","SingleColliderSize:v3","TouchAndQueryDetectionMode:e"},
AvatarEffectDescription={"AssetId:l","EffectType:e"},
AvatarSettings={"RulesSchemaVersion:i"},
BackpackItem={"TextureContent:ct","TextureId:ct"},
BallSocketConstraint={"LimitsEnabled:b","Radius:f","Restitution:f","TwistLimitsEnabled:b","TwistLowerAngle:f","TwistUpperAngle:f","UpperAngle:f"},
BaseCoreGuiConfiguration={"Enabled:b"},
BaseImportData={"ImportName:s","ShouldImport:b"},
BasePart={"Anchored:b","AudioCanCollide:b","BackSurface:e","BottomSurface:e","CFrame:cf","CanCollide:b","CanQuery:b","CanTouch:b","CastShadow:b","CollisionGroup:s","CustomPhysicalProperties:pp","EnableFluidForces:b","FrontSurface:e","LeftSurface:e","Locked:b","Massless:b","Material:e","PivotOffset:cf","Reflectance:f","RightSurface:e","RootPriority:i","TopSurface:e","Transparency:f"},
BaseScript={"Disabled:b","RunContext:e"},
BaseWrap={"CageMeshContent:ct","CageMeshId:ct","CageOrigin:cf","HSRAssetId:ct","HSRContent:ct","ImportOrigin:cf"},
Beam={"Attachment0:r","Attachment1:r","Brightness:f","Color:cs","CurveSize0:f","CurveSize1:f","Enabled:b","FaceCamera:b","LightEmission:f","LightInfluence:f","Segments:i","Texture:ct","TextureContent:ct","TextureLength:f","TextureMode:e","TextureSpeed:f","Transparency:ns","Width0:f","Width1:f","ZOffset:f"},
BillboardGui={"Active:b","Adornee:r","AlwaysOnTop:b","Brightness:f","ClipsDescendants:b","ExtentsOffset:v3","ExtentsOffsetWorldSpace:v3","LightInfluence:f","MaxDistance:f","PlayerToHideFrom:r","Size:u2","SizeOffset:v2","StudsOffset:v3","StudsOffsetWorldSpace:v3"},
BloomEffect={"Intensity:f","Size:f","Threshold:f"},
BlurEffect={"Size:f"},
BodyAngularVelocity={"AngularVelocity:v3","MaxTorque:v3","P:f"},
BodyColors={"HeadColor3:c3","LeftArmColor3:c3","LeftLegColor3:c3","RightArmColor3:c3","RightLegColor3:c3","TorsoColor3:c3"},
BodyForce={"Force:v3"},
BodyGyro={"CFrame:cf","D:f","MaxTorque:v3","P:f"},
BodyPartDescription={"AssetId:l","BodyPart:e","Color:c3","HeadShape:s","Instance:r"},
BodyPosition={"D:f","MaxForce:v3","P:f","Position:v3"},
BodyThrust={"Force:v3","Location:v3"},
BodyVelocity={"MaxForce:v3","P:f","Velocity:v3"},
BoolValue={"Value:b"},
BoxHandleAdornment={"DoubleSided:b","Shading:e","Size:v3"},
BrickColorValue={"Value:bc"},
BubbleChatConfiguration={"AdorneeName:s","BackgroundColor3:c3","BackgroundTransparency:d","BubbleDuration:f","BubblesSpacing:f","Enabled:b","Font:e","FontFace:fo","LocalPlayerStudsOffset:v3","MaxBubbles:f","MaxDistance:f","MinimizeDistance:f","TailVisible:b","TextColor3:c3","TextSize:l","VerticalStudsOffset:f"},
BuoyancySensor={"FullySubmerged:b","TouchingSurface:b"},
CFrameValue={"Value:cf"},
Camera={"CFrame:cf","CameraSubject:r","CameraType:e","FieldOfView:f","FieldOfViewMode:e","Focus:cf","HeadLocked:b","HeadScale:f","OrthographicMode:e","OrthographicSize:f","ProjectionType:e","VRTiltAndRollEnabled:b","ViewStretch:f"},
CanvasGroup={"GroupColor3:c3","GroupTransparency:f"},
CapturesViewConfiguration={"Open:b"},
ChannelSelectorSoundEffect={"Channel:i"},
ChannelTabsConfiguration={"BackgroundColor3:c3","BackgroundTransparency:d","Enabled:b","FontFace:fo","HoverBackgroundColor3:c3","SelectedTabTextColor3:c3","TextColor3:c3","TextSize:l","TextStrokeColor3:c3","TextStrokeTransparency:d"},
CharacterMesh={"BaseTextureContent:ct","BaseTextureId:l","BodyPart:e","MeshContent:ct","MeshId:l","OverlayTextureContent:ct","OverlayTextureId:l"},
Chat={"BubbleChatEnabled:b","IsAutoMigrated:b","LoadDefaultChat:b"},
ChatInputBarConfiguration={"AutocompleteEnabled:b","BackgroundColor3:c3","BackgroundTransparency:d","Enabled:b","FontFace:fo","KeyboardKeyCode:e","PlaceholderColor3:c3","TargetTextChannel:r","TextColor3:c3","TextSize:l","TextStrokeColor3:c3","TextStrokeTransparency:d"},
ChatWindowConfiguration={"BackgroundColor3:c3","BackgroundTransparency:d","Enabled:b","FontFace:fo","HeightScale:f","HorizontalAlignment:e","TextChannelDisplayMode:e","TextColor3:c3","TextSize:l","TextStrokeColor3:c3","TextStrokeTransparency:d","VerticalAlignment:e","WidthScale:f"},
ChorusSoundEffect={"Depth:f","Mix:f","Rate:f"},
ClickDetector={"CursorIcon:ct","CursorIconContent:ct","MaxActivationDistance:f"},
ClimbController={"AccelerationTime:f","BalanceMaxTorque:f","BalanceSpeed:f","MoveMaxForce:f"},
Clothing={"Color3:c3"},
CloudClientService={"RobloxRealityFilterEnabled:b"},
Clouds={"Color:c3","Cover:f","Density:f","Enabled:b"},
Color3Value={"Value:c3"},
ColorCorrectionEffect={"Brightness:f","ColorLutContent:ct","ColorLutIntensity:f","Contrast:f","Saturation:f","TintColor:c3"},
ColorGradingEffect={"TonemapperPreset:e"},
CompositeValueCurve={"CurveType:e"},
CompressorSoundEffect={"Attack:f","GainMakeup:f","Ratio:f","Release:f","SideChain:r","Threshold:f"},
ConeHandleAdornment={"DoubleSided:b","Height:f","Hollow:b","Radius:f","Shading:e"},
Constraint={"Attachment0:r","Attachment1:r","Color:bc","Enabled:b","Visible:b"},
ControlState={"Owner:r"},
ControllerBase={"BalanceRigidityEnabled:b","MoveSpeedFactor:f"},
ControllerManager={"ActiveController:r","BaseMoveSpeed:f","BaseTurnSpeed:f","ClimbSensor:r","FacingDirection:v3","GroundSensor:r","MovingDirection:v3","RootPart:r","UpDirection:v3"},
ControllerPartSensor={"HitFrame:cf","HitNormal:v3","LadderSearchHeight:f","LadderSearchOffset:f","SearchDistance:f","SensedMaterial:e","SensedPart:r","SensorMode:e"},
CoreGui={"SelectionImageObject:r"},
CoreGuiConfiguration={"CapturesViewConfiguration:r","PlayerListConfiguration:r","SelfViewConfiguration:r"},
CustomEventReceiver={"Source:r"},
CylinderHandleAdornment={"Angle:f","DoubleSided:b","Height:f","InnerRadius:f","Radius:f","Shading:e"},
CylindricalConstraint={"AngularActuatorType:e","AngularLimitsEnabled:b","AngularResponsiveness:f","AngularRestitution:f","AngularSpeed:f","AngularVelocity:f","InclinationAngle:f","LowerAngle:f","MotorMaxAngularAcceleration:f","MotorMaxTorque:f","RotationAxisVisible:b","ServoMaxTorque:f","TargetAngle:f","UpperAngle:f"},
DataModelMesh={"Offset:v3","Scale:v3","VertexColor:v3"},
DataStoreGetOptions={"UseCache:b"},
DataStoreOptions={"AllScopes:b"},
DataStoreService={"AutomaticRetry:b"},
DebugSettings={"IsScriptStackTracingEnabled:b","ReportSoundWarnings:b","TickCountPreciseOverride:e"},
DebuggerBreakpoint={"Condition:s","ContinueExecution:b","IsEnabled:b","LogExpression:s","isContextDependentBreakpoint:b"},
DebuggerConnectionManager={"Timeout:d"},
DebuggerWatch={"Expression:s"},
Decal={"AutoLocalize:b","Color3:c3","EmissiveMaskContent:ct","EmissiveStrength:f","EmissiveTint:c3","MetalnessMap:ct","MetalnessMapContent:ct","NormalMap:ct","NormalMapContent:ct","ResampleMode:e","Rotation:f","RoughnessMap:ct","RoughnessMapContent:ct","Texture:ct","TextureContent:ct","TexturePack:ct","TexturePackContent:ct","Transparency:f","UVOffset:v2","UVScale:v2","ZIndex:i"},
DeferredAssetManagerService={"JoiningPlaceId:l","JoiningUniverseId:l","PregameLoadingScreenOnly:b"},
DepthOfFieldEffect={"FarIntensity:f","FocusDistance:f","InFocusRadius:f","NearIntensity:f"},
Dialog={"BehaviorType:e","ConversationDistance:f","GoodbyeChoiceActive:b","GoodbyeDialog:s","InitialPrompt:s","Purpose:e","Tone:e","TriggerDistance:f","TriggerOffset:v3"},
DialogChoice={"GoodbyeChoiceActive:b","GoodbyeDialog:s","ResponseDialog:s","UserDialog:s"},
DigitsRigDescription={"Index1:r","Index1TposeAdjustment:cf","Index2:r","Index2TposeAdjustment:cf","Index3:r","Index3TposeAdjustment:cf","IndexRange:v3","IndexSize:f","Middle1:r","Middle1TposeAdjustment:cf","Middle2:r","Middle2TposeAdjustment:cf","Middle3:r","Middle3TposeAdjustment:cf","MiddleRange:v3","MiddleSize:f","Pinky1:r","Pinky1TposeAdjustment:cf","Pinky2:r","Pinky2TposeAdjustment:cf","Pinky3:r","Pinky3TposeAdjustment:cf","PinkyRange:v3","PinkySize:f","Ring1:r","Ring1TposeAdjustment:cf","Ring2:r","Ring2TposeAdjustment:cf","Ring3:r","Ring3TposeAdjustment:cf","RingRange:v3","RingSize:f","Side:e","Thumb1:r","Thumb1TposeAdjustment:cf","Thumb2:r","Thumb2TposeAdjustment:cf","Thumb3:r","Thumb3TposeAdjustment:cf","ThumbRange:v3","ThumbSize:f"},
DistortionSoundEffect={"Level:f"},
DoubleConstrainedValue={"MaxValue:d","MinValue:d"},
DragDetector={"ActivatedCursorIcon:ct","ActivatedCursorIconContent:ct","ApplyAtCenterOfMass:b","DragFrame:cf","DragStyle:e","Enabled:b","GamepadModeSwitchKeyCode:e","KeyboardModeSwitchKeyCode:e","MaxDragAngle:f","MaxDragTranslation:v3","MaxForce:f","MaxTorque:f","MinDragAngle:f","MinDragTranslation:v3","Orientation:v3","PermissionPolicy:e","ReferenceInstance:r","ResponseStyle:e","Responsiveness:f","RunLocally:b","TrackballRadialPullFactor:f","TrackballRollFactor:f","VRSwitchKeyCode:e"},
DynamicRotate={"BaseAngle:f"},
EchoSoundEffect={"Delay:f","DryLevel:f","Feedback:f","WetLevel:f"},
EqualizerSoundEffect={"HighGain:f","LowGain:f","MidGain:f"},
EulerRotationCurve={"RotationOrder:e"},
ExperienceInviteOptions={"InviteMessageId:s","InviteUser:l","LaunchData:s","PromptMessage:s"},
Explosion={"BlastPressure:f","BlastRadius:f","DestroyJointRadiusPercent:f","ExplosionType:e","Position:v3","TimeScale:f","Visible:b"},
FaceInstance={"Face:e"},
FacialAnimationStreamingServiceV2={"ServiceState:i"},
Feature={"FaceId:e","InOut:e","LeftRight:e","TopBottom:e"},
FeatureSearchParams={"AnchorCostScale:f","AnchorIgnoresTagFilters:b","AnchorRow:i","MaxDistance:f","MaxResults:i","NormalizationKey:l","ReturnChannelCosts:b","SelectionMode:e","SelectionSeed:l","SelectionTemperature:f"},
FileMesh={"MeshContent:ct","MeshId:ct","TextureContent:ct","TextureId:ct"},
Fire={"Color:c3","Enabled:b","SecondaryColor:c3","TimeScale:f"},
Flag={"TeamColor:bc"},
FlagStand={"TeamColor:bc"},
FlangeSoundEffect={"Depth:f","Mix:f","Rate:f"},
FloorWire={"CycleOffset:f","From:r","StudsBetweenTextures:f","Texture:ct","TextureSize:v2","To:r","Velocity:f","WireRadius:f"},
Folder={"ExplorerIconContent:ct","IconTint:c3"},
FollowRotationBoneBehavior={"CounterRotate:b","Driver:r","Weight:f"},
FollowTwistBoneBehavior={"Axis:e","AxisMode:e","CounterRotate:b","Driver:r","EndBone:r","StartBone:r","Weight:f"},
ForceField={"Visible:b"},
Frame={"Style:e"},
FunctionalTest={"Description:s"},
GamepadService={"GamepadCursorEnabled:b"},
GetTextBoundsParams={"Font:fo","RichText:b","Size:f","Text:s","Width:f"},
Glue={"F0:v3","F1:v3","F2:v3","F3:v3"},
GroundController={"AccelerationLean:f","AccelerationTime:f","BalanceMaxTorque:f","BalanceSpeed:f","DecelerationTime:f","Friction:f","FrictionWeight:f","GroundOffset:f","StandForce:f","StandSpeed:f","TurnSpeedFactor:f"},
GroupImportData={"Anchored:b","ImportAsModelAsset:b","InsertInWorkspace:b"},
GuiBase2d={"AutoLocalize:b","RootLocalizationTable:r","SelectionBehaviorDown:e","SelectionBehaviorLeft:e","SelectionBehaviorRight:e","SelectionBehaviorUp:e","SelectionGroup:b"},
GuiBase3d={"Color3:c3","Transparency:f","Visible:b"},
GuiButton={"AutoButtonColor:b","HoverHapticEffect:r","Modal:b","PressHapticEffect:r","Selected:b","Style:e"},
GuiObject={"Active:b","AnchorPoint:v2","AutomaticSize:e","BackgroundColor3:c3","BackgroundTransparency:f","BorderColor3:c3","BorderMode:e","BorderSizePixel:i","ClipsDescendants:b","Interactable:b","LayoutOrder:i","NextSelectionDown:r","NextSelectionLeft:r","NextSelectionRight:r","NextSelectionUp:r","Position:u2","Rotation:f","Selectable:b","SelectionImageObject:r","SelectionOrder:i","Size:u2","SizeConstraint:e","Visible:b","ZIndex:i"},
GuiService={"AutoSelectGuiEnabled:b","DisplayScalingMode:e","GuiNavigationEnabled:b","SelectedObject:r"},
HandleAdornment={"AdornCullingMode:e","AlwaysOnTop:b","CFrame:cf","SizeRelativeOffset:v3","ZIndex:i"},
Handles={"Faces:fa","Style:e"},
HapticEffect={"Looped:b","Position:v3","Radius:f","Type:e"},
Highlight={"Adornee:r","DepthMode:e","Enabled:b","FillColor:c3","FillTransparency:f","OutlineColor:c3","OutlineTransparency:f"},
HingeConstraint={"ActuatorType:e","AngularResponsiveness:f","AngularSpeed:f","AngularVelocity:f","LimitsEnabled:b","LowerAngle:f","MotorMaxAcceleration:f","MotorMaxTorque:f","Radius:f","Restitution:f","ServoMaxTorque:f","TargetAngle:f","UpperAngle:f"},
HopperBin={"Active:b","BinType:e"},
HttpService={"HttpEnabled:b"},
Humanoid={"AutoJumpEnabled:b","AutoRotate:b","AutomaticScalingEnabled:b","BreakJointsOnDeath:b","DisplayDistanceType:e","DisplayName:s","EvaluateStateMachine:b","HealthDisplayDistance:f","HealthDisplayType:e","HipHeight:f","JumpHeight:f","JumpPower:f","MaxHealth:f","MaxSlopeAngle:f","NameDisplayDistance:f","NameOcclusion:e","RequiresNeck:b","RigType:e","UseJumpPower:b","WalkSpeed:f"},
HumanoidDescription={"BodyTypeScale:f","ClimbAnimation:l","DepthScale:f","Face:l","FallAnimation:l","GraphicTShirt:l","HeadScale:f","HeightScale:f","IdleAnimation:l","JumpAnimation:l","MoodAnimation:l","Pants:l","ProportionScale:f","RunAnimation:l","Shirt:l","StaticFacialAnimation:b","SwimAnimation:l","UseAvatarSettings:b","WalkAnimation:l","WidthScale:f"},
HumanoidRigDescription={"Chest:r","ChestRangeMax:v3","ChestRangeMin:v3","ChestSize:f","ChestTposeAdjustment:cf","HeadBase:r","HeadBaseRangeMax:v3","HeadBaseRangeMin:v3","HeadBaseSize:f","HeadBaseTposeAdjustment:cf","LeftAnkle:r","LeftAnkleRangeMax:v3","LeftAnkleRangeMin:v3","LeftAnkleSize:f","LeftAnkleTposeAdjustment:cf","LeftClavicle:r","LeftClavicleRangeMax:v3","LeftClavicleRangeMin:v3","LeftClavicleSize:f","LeftClavicleTposeAdjustment:cf","LeftElbow:r","LeftElbowRangeMax:v3","LeftElbowRangeMin:v3","LeftElbowSize:f","LeftElbowTposeAdjustment:cf","LeftHip:r","LeftHipRangeMax:v3","LeftHipRangeMin:v3","LeftHipSize:f","LeftHipTposeAdjustment:cf","LeftKnee:r","LeftKneeRangeMax:v3","LeftKneeRangeMin:v3","LeftKneeSize:f","LeftKneeTposeAdjustment:cf","LeftShoulder:r","LeftShoulderRangeMax:v3","LeftShoulderRangeMin:v3","LeftShoulderSize:f","LeftShoulderTposeAdjustment:cf","LeftToeBase:r","LeftToeBaseRangeMax:v3","LeftToeBaseRangeMin:v3","LeftToeBaseSize:f","LeftToeBaseTposeAdjustment:cf","LeftWrist:r","LeftWristRangeMax:v3","LeftWristRangeMin:v3","LeftWristSize:f","LeftWristTposeAdjustment:cf","Neck:r","NeckRangeMax:v3","NeckRangeMin:v3","NeckSize:f","NeckTposeAdjustment:cf","OriginOffset:cf","RightAnkle:r","RightAnkleRangeMax:v3","RightAnkleRangeMin:v3","RightAnkleSize:f","RightAnkleTposeAdjustment:cf","RightClavicle:r","RightClavicleRangeMax:v3","RightClavicleRangeMin:v3","RightClavicleSize:f","RightClavicleTposeAdjustment:cf","RightElbow:r","RightElbowRangeMax:v3","RightElbowRangeMin:v3","RightElbowSize:f","RightElbowTposeAdjustment:cf","RightHip:r","RightHipRangeMax:v3","RightHipRangeMin:v3","RightHipSize:f","RightHipTposeAdjustment:cf","RightKnee:r","RightKneeRangeMax:v3","RightKneeRangeMin:v3","RightKneeSize:f","RightKneeTposeAdjustment:cf","RightShoulder:r","RightShoulderRangeMax:v3","RightShoulderRangeMin:v3","RightShoulderSize:f","RightShoulderTposeAdjustment:cf","RightToeBase:r","RightToeBaseRangeMax:v3","RightToeBaseRangeMin:v3","RightToeBaseSize:f","RightToeBaseTposeAdjustment:cf","RightWrist:r","RightWristRangeMax:v3","RightWristRangeMin:v3","RightWristSize:f","RightWristTposeAdjustment:cf","Root:r","RootRangeMax:v3","RootRangeMin:v3","RootSize:f","RootTposeAdjustment:cf","Spine:r","SpineRangeMax:v3","SpineRangeMin:v3","SpineSize:f","SpineTposeAdjustment:cf","Waist:r","WaistRangeMax:v3","WaistRangeMin:v3","WaistSize:f","WaistTposeAdjustment:cf"},
IKControl={"ChainRoot:r","Enabled:b","EndEffector:r","EndEffectorOffset:cf","Offset:cf","Pole:r","Priority:i","SmoothTime:f","Target:r","Type:e","Weight:f"},
ImageButton={"HoverImage:ct","HoverImageContent:ct","Image:ct","ImageColor3:c3","ImageContent:ct","ImageRectOffset:v2","ImageRectSize:v2","ImageTransparency:f","PressedImage:ct","PressedImageContent:ct","ResampleMode:e","ScaleType:e","SliceCenter:rc","SliceScale:f","TileSize:u2"},
ImageHandleAdornment={"DoubleSided:b","Image:ct","ImageContent:ct","Size:v2"},
ImageLabel={"Image:ct","ImageColor3:c3","ImageContent:ct","ImageRectOffset:v2","ImageRectSize:v2","ImageTransparency:f","ResampleMode:e","ScaleType:e","SliceCenter:rc","SliceScale:f","TileSize:u2"},
IncrementalPatchBuilder={"AddPathsToBundle:b","BuildDebouncePeriod:d","HighCompression:b","SerializePatch:b","UseFileLevelCompressionInsteadOfChunk:b","ZstdCompression:b"},
InputAction={"DisplayName:s","Enabled:b","Type:e"},
InputActionLabel={"FontFace:fo","ImageColor3:c3","ImageTransparency:f","InputAction:r","TextColor3:c3","TextSize:f","TextTransparency:f","TextWrapped:b","TextXAlignment:e","TextYAlignment:e"},
InputBinding={"Backward:e","ClampMagnitudeToOne:b","Deadzone:nr","DisplayImage:ct","DisplayName:s","Down:e","Forward:e","KeyCode:e","Left:e","PointerIndex:i","PressedThreshold:f","PrimaryModifier:e","ReleasedThreshold:f","ResponseCurve:f","Right:e","Scale:f","SecondaryModifier:e","Type:e","UIButton:r","UIModifier:r","Up:e","Vector2Scale:v2","Vector3Scale:v3"},
InputContext={"Enabled:b","Priority:i","Sink:b"},
Instance={"Name:s","SourceAssetId:l"},
InstanceAdornment={"Adornee:r"},
IntConstrainedValue={"MaxValue:l","MinValue:l"},
IntValue={"Value:l"},
JointInstance={"C0:cf","C1:cf","Enabled:b","Part0:r","Part1:r"},
Keyframe={"Time:f"},
KeyframeMarker={"Value:s"},
KeyframeSequence={"AuthoredHipHeight:f"},
LayerCollector={"Enabled:b","InputSinkEnabled:e","ResetOnSpawn:b","ZIndexBehavior:e"},
Light={"Brightness:f","Color:c3","Enabled:b","Shadows:b"},
Lighting={"Ambient:c3","Brightness:f","ColorShift_Bottom:c3","ColorShift_Top:c3","EnvironmentDiffuseScale:f","EnvironmentSpecularScale:f","ExposureCompensation:f","ExtendLightRangeTo120:e","FogColor:c3","FogEnd:f","FogStart:f","GeographicLatitude:f","GlobalShadows:b","LightAttenuationMode:e","LightingStyle:e","OutdoorAmbient:c3","PrioritizeLightingQuality:b","ShadowSoftness:f","TimeOfDay:s"},
LineForce={"ApplyAtCenterOfMass:b","InverseSquareLaw:b","Magnitude:f","MaxForce:f","ReactionForceEnabled:b"},
LineHandleAdornment={"Length:f","Thickness:f"},
LinearVelocity={"ForceLimitMode:e","ForceLimitsEnabled:b","LineDirection:v3","LineVelocity:f","MaxAxesForce:v3","MaxForce:f","MaxPlanarAxesForce:v2","PlaneVelocity:v2","PrimaryTangentAxis:v3","ReactionForceEnabled:b","RelativeTo:e","SecondaryTangentAxis:v3","VectorVelocity:v3","VelocityConstraintMode:e"},
LocalizationTable={"SourceLocaleId:s"},
MakeupDescription={"AssetId:l","Instance:r","MakeupType:e","Order:i"},
MaterialImportData={"DiffuseFilePath:s","DiffuseVersionedAssetId:l","EmissiveFilePath:s","EmissiveVersionedAssetId:l","MetalnessFilePath:s","MetalnessVersionedAssetId:l","NormalFilePath:s","NormalVersionedAssetId:l","RoughnessFilePath:s","RoughnessVersionedAssetId:l"},
MaterialService={"AsphaltName:s","BasaltName:s","BrickName:s","CardboardName:s","CarpetName:s","CeramicTilesName:s","ClayRoofTilesName:s","CobblestoneName:s","ConcreteName:s","CorrodedMetalName:s","CrackedLavaName:s","DiamondPlateName:s","FabricName:s","FoilName:s","GlacierName:s","GraniteName:s","GrassName:s","GroundName:s","IceName:s","LeafyGrassName:s","LeatherName:s","LimestoneName:s","MarbleName:s","MetalName:s","MudName:s","PavementName:s","PebbleName:s","PlasterName:s","PlasticName:s","RockName:s","RoofShinglesName:s","RubberName:s","SaltName:s","SandName:s","SandstoneName:s","SlateName:s","SmoothPlasticName:s","SnowName:s","WoodName:s","WoodPlanksName:s"},
MaterialVariant={"AlphaMode:e","BaseMaterial:e","ColorMap:ct","ColorMapContent:ct","CustomPhysicalProperties:pp","EmissiveMaskContent:ct","EmissiveStrength:f","EmissiveTint:c3","MaterialPattern:e","MetalnessMap:ct","MetalnessMapContent:ct","NormalMap:ct","NormalMapContent:ct","RoughnessMap:ct","RoughnessMapContent:ct","StudsPerTile:f"},
MeshImportData={"Anchored:b","CageMeshIntersectedPreview:b","CageNonManifoldPreview:b","CageOverlappingVerticesPreview:b","CageUVMisMatchedPreview:b","DoubleSided:b","IgnoreVertexColors:b","IrrelevantCageModifiedPreview:b","MeshHoleDetectedPreview:b","OuterCageFarExtendedFromMeshPreview:b","UseImportedPivot:b","VersionedAssetId:l"},
MeshPart={"DoubleSided:b","HasSkinnedMesh:b","MeshContent:ct","MeshId:ct","RenderFidelity:e","TextureContent:ct","TextureID:ct"},
Message={"Text:s"},
MetaBreakpoint={"Condition:s","ContinueExecution:b","Enabled:b","Line:i","LogMessage:s","RemoveOnHit:b","Script:s"},
MicroProfilerService={"ContextLabel:s"},
Model={"ExplorerIconContent:ct","LevelOfDetail:e","ModelStreamingMode:e","PrimaryPart:r"},
ModuleScript={"Source:ps"},
Motor={"DesiredAngle:f","MaxVelocity:f"},
Mouse={"Icon:ct","IconContent:ct","TargetFilter:r"},
NetworkSettings={"HttpProxyEnabled:b","HttpProxyURL:s","InboundNetworkJitterMs:f","InboundNetworkLossPercent:f","InboundNetworkMinDelayMs:f","IncomingReplicationLag:d","OutboundNetworkJitterMs:f","OutboundNetworkLossPercent:f","OutboundNetworkMinDelayMs:f","PrintJoinSizeBreakdown:b","PrintPhysicsErrors:b","PrintStreamInstanceQuota:b","RandomizeJoinInstanceOrder:b","RenderStreamedRegions:b","ShowActiveAnimationAsset:b"},
NoCollisionConstraint={"Enabled:b","Part0:r","Part1:r"},
Noise={"NoiseType:e","Seed:i"},
NumberPose={"Value:d"},
NumberValue={"Value:d"},
ObjectValue={"Value:r"},
PVAdornment={"Adornee:r"},
PackageLink={"AutoUpdate:b","DefaultName:s","ModifiedState:i"},
Packages={"IsDehydrated:b","OverridesRecalculated:b","ShellPackagesCount:i","SkippedInstancesCount:i"},
Pants={"PantsTemplate:ct","PantsTemplateContent:ct"},
PartAdornment={"Adornee:r"},
PartOperation={"RenderFidelity:e","SmoothingAngle:f","TriangleCount:i","UsePartColor:b"},
ParticleEmitter={"Acceleration:v3","Brightness:f","Color:cs","Drag:f","EmissionDirection:e","Enabled:b","FlipbookBlendFrames:b","FlipbookFramerate:nr","FlipbookIncompatible:s","FlipbookLayout:e","FlipbookMode:e","FlipbookSizeX:i","FlipbookSizeY:i","FlipbookStartRandom:b","Lifetime:nr","LightEmission:f","LightInfluence:f","LockedToPart:b","Orientation:e","Rate:f","RotSpeed:nr","Rotation:nr","Shape:e","ShapeInOut:e","ShapePartial:f","ShapeStyle:e","Size:ns","Speed:nr","SpreadAngle:v2","Squash:ns","Texture:ct","TextureContent:ct","TimeScale:f","Transparency:ns","VelocityInheritance:f","WindAffectsDrag:b","ZOffset:f"},
ParticleEmitter2D={"Acceleration:v2","Blend:f","Brightness:f","Color:cs","Drag:f","EmissionAngle:f","EmissionMode:e","EmissionOffset:v2","EmissionSpread:v2","Enabled:b","FlipbookBlendFrames:b","FlipbookFramerate:nr","FlipbookLayout:e","FlipbookMode:e","FlipbookSizeX:i","FlipbookSizeY:i","FlipbookStartRandom:b","Lifetime:nr","LightInfluence:f","LockedToParent:b","Rate:f","RotSpeed:nr","Rotation:nr","Size:ns","Speed:nr","SpreadAngle:f","Squash:ns","TextureContent:ct","TimeScale:f","Transparency:ns","ZIndex:i"},
PatchMapping={"FlattenTree:b","PatchId:s","TargetPath:s"},
Path2D={"Closed:b","Color3:c3","Thickness:f","Transparency:f","Visible:b","ZIndex:i"},
PathfindingLink={"Attachment0:r","Attachment1:r","IsBidirectional:b","Label:s"},
PathfindingModifier={"Label:s","PassThrough:b"},
PhysicsSettings={"AllowSleep:b","AreAnchorsShown:b","AreAssembliesShown:b","AreAssemblyCentersOfMassShown:b","AreAwakePartsHighlighted:b","AreBodyTypesShown:b","AreCollisionCostsShown:b","AreConstraintForcesShownForSelectedOrHoveredInstances:b","AreConstraintTorquesShownForSelectedOrHoveredInstances:b","AreContactForcesShownForSelectedOrHoveredAssemblies:b","AreContactIslandsShown:b","AreContactPointsShown:b","AreGravityForcesShownForSelectedOrHoveredAssemblies:b","AreJointCoordinatesShown:b","AreMagnitudesShownForDrawnForcesAndTorques:b","AreMechanismsShown:b","AreModelCoordsShown:b","AreNonAnchorsShown:b","AreOwnersShown:b","ArePartCoordsShown:b","AreRegionsShown:b","AreSolverIslandsShown:b","AreTerrainReplicationRegionsShown:b","AreTimestepsShown:b","AreUnalignedPartsShown:b","AreWorldCoordsShown:b","CollisionGeomDrawOriginalParts:b","CollisionGeomMatchPartTransparency:b","CollisionGeomOverlayTransparency:f","CollisionGeomShowCollidableParts:b","CollisionGeomShowCollisionGroup:s","CollisionGeomShowQueryableParts:b","CollisionGeomShowTouchableParts:b","DisableCSGv2:b","DisableCSGv3ForPlugins:b","DrawConstraintsNetForce:b","DrawContactsNetForce:b","DrawShapecast:b","DrawTotalNetForce:b","EnableForceVisualizationSmoothing:b","FluidForceDrawScale:f","ForceCSGv2:b","ForceDrawScale:f","ForceVisualizationSmoothingSteps:i","IsInterpolationThrottleShown:b","IsReceiveAgeShown:b","IsTreeShown:b","PhysicsEnvironmentalThrottle:e","ShowDecompositionGeometry:b","ShowFluidForcesForSelectedOrHoveredMechanisms:b","ShowInstanceNamesForDrawnForcesAndTorques:b","SolverConvergenceMetricType:e","SolverConvergenceVisualizationMode:e","ThrottleAdjustTime:d","TorqueDrawScale:f","UseCSGv2:b"},
PitchShiftSoundEffect={"Octave:f"},
Player={"AutoJumpEnabled:b","CameraMaxZoomDistance:f","CameraMinZoomDistance:f","CameraMode:e","Character:r","CharacterAppearanceId:l","DevCameraOcclusionMode:e","DevComputerCameraMode:e","DevComputerMovementMode:e","DevEnableMouseLock:b","DevTouchCameraMode:e","DevTouchMovementMode:e","HealthDisplayDistance:f","InputLatency:i","NameDisplayDistance:f","Neutral:b","ReplicationFocus:r","RespawnLocation:r","Team:r","TeamColor:bc","TeleportedIn:b"},
PlayerEmulatorService={"CustomPoliciesEnabled:b","EmulatedCountryCode:s","EmulatedGameLocale:s","PlayerEmulationEnabled:b","PseudolocalizationEnabled:b","TextElongationFactor:i"},
PlayerGui={"ScreenOrientation:e","SelectionImageObject:r"},
PlayerListConfiguration={"Open:b"},
Players={"BanningEnabled:b","CharacterAutoLoads:b","MaxPlayersInternal:i","PreferredPlayersInternal:i","RespawnTime:f","UseStrafingAnimations:b"},
Plugin={"DisableUIDragDetectorDrags:b","IsDebuggable:b"},
PluginCapabilities={"Manifest:s"},
PluginGui={"Title:s"},
PluginMenu={"Visible:b"},
PointLight={"Range:f"},
PolicyService={"IsLuobuServer:e","LuobuWhitelisted:e"},
Pose={"CFrame:cf"},
PoseBase={"EasingDirection:e","EasingStyle:e","Weight:f"},
PostEffect={"Enabled:b"},
ProceduralModel={"Generator:r","Size:v3"},
ProximityPrompt={"ActionText:s","AutoLocalize:b","ClickablePrompt:b","Enabled:b","Exclusivity:e","GamepadKeyCode:e","HoldDuration:f","KeyboardKeyCode:e","MaxActivationDistance:f","MaxIndicatorDistance:f","ObjectText:s","RequiresLineOfSight:b","RootLocalizationTable:r","Style:e","UIOffset:v2"},
ProximityPromptService={"Enabled:b","MaxIndicatorsVisible:i","MaxPromptsVisible:i"},
PyramidHandleAdornment={"DoubleSided:b","Height:f","Shading:e","Sides:i","Size:f"},
RealtimeMedia={"ForwardInput:b"},
ReflectionMetadataClass={"ExplorerImageIndex:i","ExplorerOrder:i","Insertable:b","PreferredParent:s","ServiceVisibility:e"},
ReflectionMetadataItem={"Browsable:b","ClassCategory:s","ClientOnly:b","Constraint:s","Deprecated:b","EditingDisabled:b","EditorType:s","FFlag:s","IsBackend:b","PropertyOrder:i","ScriptContext:s","ServerOnly:b","SliderScaling:s","UIMaximum:d","UIMinimum:d","UINumTicks:d"},
RenderSettings={"AutoFRMLevel:i","EagerBulkExecution:b","EditQualityLevel:e","Enable VR Mode:b","ExportMergeByMaterial:b","FrameRateManager:e","GraphicsMode:e","MeshCacheSize:i","MeshPartDetailLevel:e","QualityLevel:e","ReloadAssets:b","RenderCSGTrianglesDebug:b","ShowBoundingBoxes:b","ViewMode:e"},
RenderingTest={"CFrame:cf","ComparisonDiffThreshold:i","ComparisonMethod:e","ComparisonPsnrThreshold:f","Description:s","FieldOfView:f","PerfTest:b","QualityAuto:b","QualityLevel:i","RenderingTestFrameCount:i","ShouldSkip:b","Ticket:s","Timeout:i"},
ReverbSoundEffect={"DecayTime:f","Density:f","Diffusion:f","DryLevel:f","WetLevel:f"},
RocketPropulsion={"CartoonFactor:f","MaxSpeed:f","MaxThrust:f","MaxTorque:v3","Target:r","TargetOffset:v3","TargetRadius:f","ThrustD:f","ThrustP:f","TurnD:f","TurnP:f"},
RodConstraint={"Length:f","LimitAngle0:f","LimitAngle1:f","LimitsEnabled:b","Thickness:f"},
RootImportData={"AddModelToInventory:b","Anchored:b","AnimationIdForRestPose:f","ExistingPackageId:s","ImportAsModelAsset:b","ImportAsPackage:b","InsertInWorkspace:b","InsertWithScenePosition:b","InvertNegativeFaces:b","KeepZeroInfluenceBones:b","MergeMeshes:b","PhysicalConstraintType:e","PreferredUploadId:l","RestPose:e","RigScale:e","RigType:e","RigVisualization:b","ScaleFactor:f","ScaleUnit:e","UseSceneOriginAsPivot:b","UsesCages:b","VersionedAssetId:l","WorldForward:e","WorldUp:e"},
RopeConstraint={"Length:f","Restitution:f","Thickness:f","WinchEnabled:b","WinchForce:f","WinchResponsiveness:f","WinchSpeed:f","WinchTarget:f"},
SafetyService={"IsCaptureModeForReport:b"},
ScreenGui={"ClipToDeviceSafeArea:b","DisplayOrder:i","SafeAreaCompatibility:e","ScreenInsets:e"},
ScreenshotHud={"CameraButtonIcon:ct","CameraButtonIconContent:ct","CameraButtonPosition:u2","CloseButtonPosition:u2","CloseWhenScreenshotTaken:b","HideCoreGuiForCaptures:b","HidePlayerGuiForCaptures:b","Visible:b"},
Script={"Source:ps"},
ScrollingFrame={"AutomaticCanvasSize:e","BottomImage:ct","BottomImageContent:ct","CanvasPosition:v2","CanvasSize:u2","ElasticBehavior:e","HorizontalScrollBarInset:e","MidImage:ct","MidImageContent:ct","ScrollBarImageColor3:c3","ScrollBarImageTransparency:f","ScrollBarThickness:i","ScrollingDirection:e","ScrollingEnabled:b","TopImage:ct","TopImageContent:ct","VerticalScrollBarInset:e","VerticalScrollBarPosition:e"},
Seat={"Disabled:b"},
SelectionBox={"LineThickness:f","StudioSelectionBox:b","SurfaceColor3:c3","SurfaceTransparency:f"},
SelectionLasso={"Humanoid:r"},
SelectionPartLasso={"Part:r"},
SelectionPointLasso={"Point:v3"},
SelectionSphere={"SurfaceColor3:c3","SurfaceTransparency:f"},
SelfViewConfiguration={"Open:b"},
SensorBase={"UpdateType:e"},
ServerScriptService={"LoadStringEnabled:b"},
Shirt={"ShirtTemplate:ct","ShirtTemplateContent:ct"},
ShirtGraphic={"Color3:c3","Graphic:ct","TextureContent:ct"},
SkateboardPlatform={"Steer:i","StickyWheels:b","Throttle:i"},
Skin={"SkinColor:bc"},
Sky={"CelestialBodiesShown:b","MoonAngularSize:f","MoonTextureContent:ct","MoonTextureId:ct","SkyboxBackContent:ct","SkyboxBk:ct","SkyboxDn:ct","SkyboxDownContent:ct","SkyboxFrontContent:ct","SkyboxFt:ct","SkyboxLeftContent:ct","SkyboxLf:ct","SkyboxOrientation:v3","SkyboxRightContent:ct","SkyboxRt:ct","SkyboxUp:ct","SkyboxUpContent:ct","StarCount:i","SunAngularSize:f","SunTextureContent:ct","SunTextureId:ct"},
SlidingBallConstraint={"ActuatorType:e","LimitsEnabled:b","LinearResponsiveness:f","LowerLimit:f","MotorMaxAcceleration:f","MotorMaxForce:f","Restitution:f","ServoMaxForce:f","Size:f","Speed:f","TargetPosition:f","UpperLimit:f","Velocity:f"},
Smoke={"Color:c3","Enabled:b","TimeScale:f"},
Sound={"AcousticSimulationEnabled:b","AudioContent:ct","LoopRegion:nr","Looped:b","PlayOnRemove:b","PlaybackRegion:nr","PlaybackRegionsEnabled:b","PlaybackSpeed:f","Playing:b","RollOffMaxDistance:f","RollOffMinDistance:f","RollOffMode:e","SoundGroup:r","SoundId:ct","TimePosition:d","Volume:f"},
SoundEffect={"Enabled:b","Priority:i"},
SoundGroup={"Volume:f"},
SoundService={"AcousticSimulationEnabled:b","AmbientReverb:e","AudioApiByDefault:e","CharacterSoundsUseNewApi:e","DefaultListenerLocation:e","DiffractionEnabled:b","DistanceFactor:f","DopplerScale:f","IsNewExpForAudioApiByDefault:b","ListenerCFrame:cf","ListenerObject:r","ListenerType:e","OcclusionEnabled:b","RespectFilteringEnabled:b","ReverbEnabled:b","RolloffScale:f","VolumetricAudio:e"},
Sparkles={"Enabled:b","SparkleColor:c3","TimeScale:f"},
SpawnLocation={"AllowTeamChangeOnTouch:b","Duration:i","Enabled:b","Neutral:b","TeamColor:bc"},
SpecialMesh={"MeshType:e"},
SphereHandleAdornment={"DoubleSided:b","Radius:f","Shading:e"},
SpotLight={"Angle:f","Face:e","Range:f"},
SpringConstraint={"Coils:f","Damping:f","FreeLength:f","LimitsEnabled:b","MaxForce:f","MaxLength:f","MinLength:f","Radius:f","Stiffness:f","Thickness:f"},
StarterGui={"ClipsDescendantsSupportsRotation:e","RtlTextSupport:e","ScreenOrientation:e","ShowDevelopmentGui:b","StudioDefaultStyleSheet:r","StudioInsertWidgetLayerCollectorAutoLinkStyleSheet:r","VirtualCursorMode:e"},
StarterPlayer={"AllowCustomAnimations:b","AutoJumpEnabled:b","CameraMaxZoomDistance:f","CameraMinZoomDistance:f","CameraMode:e","CharacterBreakJointsOnDeath:b","CharacterJumpHeight:f","CharacterJumpPower:f","CharacterMaxSlopeAngle:f","CharacterUseJumpPower:b","CharacterWalkSpeed:f","ClassicDeath:b","CreateDefaultPlayerModule:b","DevCameraOcclusionMode:e","DevComputerCameraMovementMode:e","DevComputerMovementMode:e","DevTouchCameraMovementMode:e","DevTouchMovementMode:e","EnableDynamicHeads:e","EnableMouseLockOption:b","GameSettingsAvatar:e","GameSettingsR15Collision:e","HealthDisplayDistance:f","LoadCharacterAppearance:b","LuaCharacterController:e","NameDisplayDistance:f","PlaceAvatarRules:r","PlayerModuleStatus:i","UseImprovedCharacterEvents:e","UserEmotesEnabled:b"},
StateMachineDefinition={"NodeId:s"},
StateMachineTransitionDefinition={"From:r","Priority:i","To:r","TransitionId:s"},
StringValue={"Value:s"},
Studio={"ActionOnAutoResumeSync:e","ActionOnStopSync:e","Active Color:c3","Active Hover Over Color:c3","Always Save Script Changes:b","Animate Hover Over:b","Animation Skeleton Scale:f","Animation Skeleton Transparency:f","AutoPlayAnimatedImages:b","AutoResumeSyncOnPlaceOpen:b","AutoUpdateEnabled:b","Auto Clean Empty Line:b","Auto Closing Brackets:b","Auto Closing Quotes:b","Auto Delete Closing Brackets and Quotes:b","Auto Indent Rule:e","Auto-Recovery Enabled:b","Auto-Recovery Interval (Minutes):i","AutocompleteAcceptanceBehavior:e","Automatically trigger AI Code Completion:b","Basic Objects Display Mode:e","CameraAltLeftMouseToRotate:b","CameraFocusFillPercent:f","CameraKeyMoveSmoothing:b","CameraMouseMultiplier:f","CameraNavigationModel:e","CameraNavigationModelLocked:b","CameraRotateCursorLock:e","CameraRotateShiftFactor:f","CameraShiftFactor:f","CameraTweenFocus:b","CameraZoomToMousePosition:b","Camera Mouse Wheel Speed:f","Camera Orbit Speed:f","Camera Pan Speed:f","Camera Shift Speed:f","Camera Speed:f","Camera Speed Adjust Binding:e","Camera Zoom to Mouse Position:b","Clear Output On Start:b","CommandBarEnterExec:b","CommandBarHistoryLen:i","CommandBarLocalState:b","DefaultScriptSyncFileType:e","DeprecatedObjectsShown:b","DisplayLanguage:s","DraggerActiveColor:c3","DraggerLengthFactor:f","DraggerMajorGridIncrement:i","DraggerMaxSoftSnaps:i","DraggerPassiveColor:c3","DraggerScaleFactor:f","DraggerShowAxisTicks:b","DraggerShowDraggedPoint:b","DraggerShowHoverRuler:b","DraggerShowMeasurement:b","DraggerShowNegativeAxes:b","DraggerShowPlanes:b","DraggerShowTargetSnap:b","DraggerShowTrackball:b","DraggerShowWhileDragging:b","DraggerSoftSnapMarginFactor:f","DraggerSummonMarginFactor:f","DraggerTiltRotateDuration:f","EnableCodeAssist:b","EnableFindOnType:b","EnableIndentationRulers:b","EnableOnTypeAutocomplete:b","EnableOvertypeMode:b","EnableSelectionTooltips:b","EnableStudioStreaming:b","Enable Autocomplete:b","Enable Autocomplete Doc View:b","Enable Client/Server MDI:b","Enable CoreScript Debugger:b","Enable Flag Editor:b","Enable Http Sandboxing:b","Enable Internal Beta Features:b","Enable Internal Features:b","Enable Script Analysis:b","Enable Scrollbar Markers:b","Enable Signature Help:b","Enable Signature Help Doc View:b","Enable Temporary Tabs:b","Enable Temporary Tabs In Explorer:b","Enable Type Hover:b","ExternalEditorMode:e","Format On Paste:b","Format On Type:b","Highlight Current Line:b","Highlight Occurances:b","Hover Animate Speed:e","Hover Box Thickness:f","Hover Line Thickness:i","Hover Over Color:c3","Indent Using Spaces:b","LargeFileLineCountThreshold:i","LargeFileThreshold:i","Line Thickness:f","LoadAllBuiltinPluginsInRunModes:b","LoadInternalPlugins:b","LoadUserPluginsInRunModes:b","LuaDebuggerEnabled:b","Main Volume:f","MaxFindReplaceAllResults:i","Maximum Output Lines:i","Only Play Audio from Window in Focus:b","Output Layout Mode:e","PermissionLevelShown:e","Physical Draggers Select Scope By Default:b","Pivot Snap To Geometry Color:c3","PluginDebuggingEnabled:b","PreferredTextSize:e","ReloadBuiltinPluginsOnChange:b","ReloadLocalPluginsOnChange:b","Respect Studio shortcuts when game has focus:b","Rulers:s","RuntimeUndoBehavior:e","ScriptEditorShouldShowPluginMethods:b","ScriptTimeoutLength:i","Script Editor Color Preset:e","Scroll Past Last Line:b","Select Color:c3","Select/Hover Color:c3","Selection Box Thickness:f","Selection Line Thickness:i","Set Pivot of Imported Parts:b","ShowCorePackagesInExplorer:b","Show Animation Skeleton:b","Show Animation Skeleton Attachments:b","Show Animation Skeleton Axes:b","Show Animation Skeleton Rotations:b","Show Animation Skeleton Text:b","Show Core GUI in Explorer while Playing:b","Show Diagnostics Bar:b","Show FileSyncService:b","Show Hidden Objects in Explorer:b","Show Hover Over:b","Show Light Guides:b","Show Navigation Labels:b","Show Navigation Mesh:b","Show Pathfinding Links:b","Show Plugin GUI Service in Explorer:b","Show Singly Selected Attachment Parent Frame:b","Show Whitespace:b","Show plus button on hover in Explorer:b","Skip Closing Brackets and Quotes:b","Tab Width:i","Text Wrapping:b","UseDefaultExternalEditor:b","Use Bounding Box Move Handles:b","VAxisColor:c3","XAxisColor:c3","YAxisColor:c3","ZAxisColor:c3"},
StudioActionOverride={"Enabled:b"},
StudioAttachment={"AutoHideParent:b","IsArrowVisible:b","Offset:v2","SourceAnchorPoint:v2","TargetAnchorPoint:v2"},
StudioCameraService={"FocusDistance:f","GraspDistance:f","LoggingEnabled:b"},
StudioData={"EnableScriptCollabByDefaultOnLoad:b"},
StudioPublishService={"PublishLocked:b"},
StudioService={"Secrets:s"},
StudioTestService={"EditModeActive:b"},
StyleDerive={"Priority:i","StyleSheet:r"},
StyleLink={"StyleSheet:r"},
StyleRule={"Priority:i","Selector:s"},
SunRaysEffect={"Intensity:f","Spread:f"},
SurfaceAppearance={"AlphaMode:e","Color:c3","ColorMap:ct","ColorMapContent:ct","EmissiveMaskContent:ct","EmissiveStrength:f","EmissiveTint:c3","MetalnessMap:ct","MetalnessMapContent:ct","NormalMap:ct","NormalMapContent:ct","ResampleMode:e","RoughnessMap:ct","RoughnessMapContent:ct","SurfaceSlot:i","TexturePack:ct","TexturePackContent:ct"},
SurfaceGui={"AlwaysOnTop:b","Brightness:f","CanvasSize:v2","ClipsDescendants:b","LightInfluence:f","MaxDistance:f","PixelsPerStud:f","SizingMode:e","ToolPunchThroughDistance:f","ZOffset:f"},
SurfaceGuiBase={"Active:b","Adornee:r","Face:e"},
SurfaceLight={"Angle:f","Face:e","Range:f"},
SurfaceSelection={"TargetSurface:e"},
SwimController={"AccelerationTime:f","PitchMaxTorque:f","PitchSpeedFactor:f","RollMaxTorque:f","RollSpeedFactor:f"},
SyncScriptBuilder={"CompileTarget:e","CoverageInfo:b","DebugInfo:b","PackAsSource:b"},
TaskScheduler={"ThreadPoolConfig:e"},
Team={"AutoAssignable:b","TeamColor:bc"},
TeleportOptions={"ForcePublicServer:b","ReservedServerId:s","ServerInstanceId:s","VipServerId:s"},
Terrain={"Decoration:b","GrassLength:f","SmoothVoxelsUpgraded:b","WaterColor:c3","WaterReflectance:f","WaterTransparency:f","WaterWaveSize:f","WaterWaveSpeed:f"},
TerrainDetail={"ColorMap:ct","ColorMapContent:ct","EmissiveMaskContent:ct","EmissiveStrength:f","EmissiveTint:c3","Face:e","MaterialPattern:e","MetalnessMap:ct","MetalnessMapContent:ct","NormalMap:ct","NormalMapContent:ct","RoughnessMap:ct","RoughnessMapContent:ct","StudsPerTile:f"},
TestService={"AutoRuns:b","Description:s","ExecuteWithStudioRun:b","IsPhysicsEnvironmentalThrottled:b","IsSleepAllowed:b","NumberOfPlayers:i","SimulateSecondsLag:d","ThrottlePhysicsToRealtime:b","Timeout:d"},
TextBox={"ClearTextOnFocus:b","FontFace:fo","LineHeight:f","LocalizationMatchIdentifier:s","LocalizationMatchedSourceText:s","MaxVisibleGraphemes:i","MultiLine:b","OpenTypeFeatures:s","PlaceholderColor3:c3","PlaceholderText:s","RichText:b","ShowNativeInput:b","Text:s","TextColor3:c3","TextDirection:e","TextEditable:b","TextScaled:b","TextSize:f","TextStrokeColor3:c3","TextStrokeTransparency:f","TextTransparency:f","TextTruncate:e","TextWrapped:b","TextXAlignment:e","TextYAlignment:e"},
TextButton={"FontFace:fo","LineHeight:f","LocalizationMatchIdentifier:s","LocalizationMatchedSourceText:s","MaxVisibleGraphemes:i","OpenTypeFeatures:s","RichText:b","Text:s","TextColor3:c3","TextDirection:e","TextScaled:b","TextSize:f","TextStrokeColor3:c3","TextStrokeTransparency:f","TextTransparency:f","TextTruncate:e","TextWrapped:b","TextXAlignment:e","TextYAlignment:e"},
TextChannel={"AddPlayersOnJoin:b"},
TextChannelWindow={"FontFace:fo","Target:r","UseDefaultFont:b"},
TextChatCommand={"AutocompleteVisible:b","Enabled:b","PrimaryAlias:s","SecondaryAlias:s"},
TextChatMessage={"BubbleChatMessageProperties:r","ChatWindowMessageProperties:r","TextChannel:r","TextSource:r"},
TextChatService={"ChatTranslationFTUXShown:b","ChatTranslationToggleEnabled:b","ChatVersion:e","CreateDefaultCommands:b","CreateDefaultTextChannels:b","HasSeenDeprecationDialog:b","IsLegacyChatDisabled:b","PlatformIntegratedChat:e"},
TextDocument={"TextContent:ct"},
TextGenerator={"Seed:i","SystemPrompt:s","Temperature:f","TopP:f"},
TextLabel={"FontFace:fo","LineHeight:f","LocalizationMatchIdentifier:s","LocalizationMatchedSourceText:s","MaxVisibleGraphemes:i","OpenTypeFeatures:s","RichText:b","Text:s","TextColor3:c3","TextDirection:e","TextScaled:b","TextSize:f","TextStrokeColor3:c3","TextStrokeTransparency:f","TextTransparency:f","TextTruncate:e","TextWrapped:b","TextXAlignment:e","TextYAlignment:e"},
TextSource={"CanSend:b"},
Texture={"OffsetStudsU:f","OffsetStudsV:f","StudsPerTileU:f","StudsPerTileV:f"},
Tool={"CanBeDropped:b","Enabled:b","Grip:cf","ManualActivationOnly:b","RequiresHandle:b","ToolTip:s"},
Torque={"RelativeTo:e","Torque:v3"},
TorsionSpringConstraint={"Coils:f","Damping:f","LimitsEnabled:b","MaxAngle:f","MaxTorque:f","Radius:f","Restitution:f","Stiffness:f"},
TrackerLodController={"AudioMode:e","VideoExtrapolationMode:e","VideoLodMode:e","VideoMode:e"},
Trail={"Attachment0:r","Attachment1:r","Brightness:f","Color:cs","Enabled:b","FaceCamera:b","Lifetime:f","LightEmission:f","LightInfluence:f","MaxLength:f","MinLength:f","Texture:ct","TextureContent:ct","TextureLength:f","TextureMode:e","Transparency:ns","WidthScale:ns"},
TremoloSoundEffect={"Depth:f","Duty:f","Frequency:f"},
TriangleMeshPart={"UnscaledCofm:v3","UnscaledVolInertiaDiags:v3","UnscaledVolInertiaOffDiags:v3","UnscaledVolume:f"},
UIAspectRatioConstraint={"AspectRatio:f","AspectType:e","DominantAxis:e"},
UIBlur={"Color:c3","Enabled:b","Strength:e","Transparency:f"},
UICorner={"BottomLeftRadius:ud","BottomRightRadius:ud","TopLeftRadius:ud","TopRightRadius:ud"},
UIDragDetector={"ActivatedCursorIcon:ct","ActivatedCursorIconContent:ct","BoundingBehavior:e","BoundingUI:r","CursorIcon:ct","CursorIconContent:ct","DragAxis:v2","DragRelativity:e","DragRotation:f","DragSpace:e","DragStyle:e","DragUDim2:u2","Enabled:b","MaxDragAngle:f","MaxDragTranslation:u2","MinDragAngle:f","MinDragTranslation:u2","ReferenceUIInstance:r","ResponseStyle:e","Selectable:b","SelectionModeDragSpeed:u2","SelectionModeRotateSpeed:f","UIDragSpeedAxisMapping:e"},
UIFlexItem={"FlexMode:e","GrowRatio:f","ItemLineAlignment:e","ShrinkRatio:f"},
UIGradient={"Color:cs","Enabled:b","Offset:v2","Rotation:f","Scale:f","TileMode:e","Transparency:ns","Type:e"},
UIGridLayout={"CellPadding:u2","CellSize:u2","FillDirectionMaxCells:i","StartCorner:e"},
UIGridStyleLayout={"FillDirection:e","HorizontalAlignment:e","SortOrder:e","VerticalAlignment:e"},
UIListLayout={"HorizontalFlex:e","ItemLineAlignment:e","Padding:ud","VerticalFlex:e","Wraps:b"},
UIPadding={"PaddingBottom:ud","PaddingLeft:ud","PaddingRight:ud","PaddingTop:ud"},
UIPageLayout={"Animated:b","Circular:b","EasingDirection:e","EasingStyle:e","GamepadInputEnabled:b","Padding:ud","ScrollWheelInputEnabled:b","TouchInputEnabled:b","TweenTime:f"},
UIScale={"Scale:f"},
UIShadow={"BlurRadius:ud","Color:c3","Enabled:b","Inset:b","Mode:e","Offset:u2","ShowBehindParent:b","Spread:u2","Transparency:f","ZIndex:i"},
UISizeConstraint={"MaxSize:v2","MinSize:v2"},
UIStroke={"ApplyStrokeMode:e","BorderOffset:ud","BorderStrokePosition:e","Color:c3","Enabled:b","LineJoinMode:e","StrokeSizingMode:e","Thickness:f","Transparency:f","ZIndex:i"},
UITableLayout={"FillEmptySpaceColumns:b","FillEmptySpaceRows:b","MajorAxis:e","Padding:u2"},
UITextSizeConstraint={"MaxTextSize:i","MinTextSize:i"},
UniversalConstraint={"LimitsEnabled:b","MaxAngle:f","Radius:f","Restitution:f"},
UserGameSettings={"AllTutorialsDisabled:b","BadgeVisible:b","CameraMode:e","CameraYInverted:b","ChatTranslationEnabled:b","ChatTranslationFTUXShown:b","ChatTranslationLocale:s","ChatTranslationToggleEnabled:b","ChatVisible:b","ComputerCameraMovementMode:e","ComputerMovementMode:e","ControlMode:e","DefaultCameraID:s","FramerateCap:i","Fullscreen:b","GamepadCameraSensitivity:f","GraphicsOptimizationMode:e","GraphicsQualityLevel:i","HapticStrength:f","HasEverUsedVR:b","MasterVolume:f","MasterVolumeStudio:f","MaxQualityEnabled:b","MicroProfilerWebServerEnabled:b","MouseSensitivity:f","MouseSensitivityFirstPerson:v2","MouseSensitivityThirdPerson:v2","OnScreenProfilerEnabled:b","PartyVoiceVolume:f","PeoplePageLayout:e","PerformanceStatsVisible:b","PlayerHeight:f","PlayerListVisible:b","PlayerNamesEnabled:b","PreferredTextSize:e","PreferredTransparency:f","QualityResetLevel:i","RCCProfilerRecordFrameRate:i","RCCProfilerRecordTimeFrame:i","ReadAloud:b","ReducedMotion:b","SavedQualityLevel:e","StartMaximized:b","StartScreenPosition:v2","StartScreenSize:v2","TouchCameraMovementMode:e","TouchMovementMode:e","UIScaleMultiplierHundredths:i","UiNavigationKeyBindEnabled:b","UsedCoreGuiIsVisibleToggle:b","UsedCustomGuiIsVisibleToggle:b","UsedHideHudShortcut:b","VRComfortSetting:e","VREnabled:b","VRRotationIntensity:i","VRSafetyBubbleMode:e","VRSmoothRotationEnabled:b","VRSmoothRotationEnabledCustomOption:b","VRThirdPersonFollowCamEnabled:b","VRThirdPersonFollowCamEnabledCustomOption:b","VignetteEnabled:b","VignetteEnabledCustomOption:b","VoiceChatVolume:f"},
UserInputService={"MouseBehavior:e","MouseIcon:ct","MouseIconContent:ct","MouseIconEnabled:b"},
VRService={"AutomaticScaling:e","AvatarGestures:b","ControllerModels:e","FadeOutViewOnCollision:b","LaserPointer:e"},
Vector3Value={"Value:v3"},
VectorForce={"ApplyAtCenterOfMass:b","Force:v3","RelativeTo:e"},
VehicleSeat={"Disabled:b","HeadsUpDisplay:b","MaxSpeed:f","Steer:i","SteerFloat:f","Throttle:i","ThrottleFloat:f","Torque:f","TurnSpeed:f"},
VelocityMotor={"CurrentAngle:f","DesiredAngle:f","Hole:r","MaxVelocity:f"},
VideoDeviceInput={"Active:b","CameraId:s","CaptureQuality:e"},
VideoDisplay={"ResampleMode:e","ScaleType:e","TileSize:u2","VideoColor3:c3","VideoRectOffset:v2","VideoRectSize:v2","VideoTransparency:f"},
VideoFrame={"InternalVideoUsage:e","Looped:b","MaximumResolution:e","Playing:b","RollOffMaxDistance:f","RollOffMinDistance:f","RollOffMode:e","TimePosition:d","Video:ct","VideoContent:ct","Volume:f"},
VideoPlayer={"InternalVideoUsage:e","Looping:b","MaximumResolution:e","PlaybackSpeed:f","TimePosition:d","VideoContent:ct","Volume:f"},
ViewportFrame={"Ambient:c3","ImageColor3:c3","ImageTransparency:f","LightColor:c3","LightDirection:v3"},
VisualizationMode={"Enabled:b","Title:s","ToolTip:s"},
VisualizationModeCategory={"Enabled:b","Title:s"},
VoiceChatService={"DefaultDistanceAttenuation:e","EnableDefaultVoice:b","EnableVoiceVolumeControls:e","UseAudioApi:e"},
Wire={"SourceInstance:r","SourceName:s","TargetInstance:r","TargetName:s"},
WireframeHandleAdornment={"Scale:v3","Thickness:f"},
Workspace={"AirDensity:f","AirTurbulenceIntensity:f","AllowThirdPartySales:b","AuthorityMode:e","AvatarUnificationMode:e","ClientAnimatorThrottling:e","CurrentCamera:r","DistributedGameTime:d","EnableSLIMAvatars:e","ExpandedTerrain:e","FallHeightEnabled:b","FallenPartsDestroyHeight:f","FluidForces:e","GlobalWind:v3","Gravity:f","IKControlConstraintSupport:e","ImprovedPhysicsReplication:e","InputSinkEnabled:e","LayeredClothingCacheOptimizations:e","LuauTypeCheckMode:e","MapTVRemoteToGamepadKeycodes:e","MeshPartHeadsAndAccessories:e","MeshStreamingAndImprovedLods:e","ModelStreamingBehavior:e","NextGenerationPhysicsSolver:e","NextGenerationReplication:e","ParticlesUseDynamicWind:e","PathfindingUseImprovedSearch:e","PhysicsSteppingMethod:e","PlayerCharacterDestroyBehavior:e","PlayerScriptsUseInputActionSystem:e","PredictiveStreamingMode:e","RejectCharacterDeletions:e","RenderingCacheOptimizations:e","ReplicateInstanceDestroySetting:e","ReplicationFrequency:e","ReplicationThroughput:e","Retargeting:e","SandboxedInstanceMode:e","StreamOutBehavior:e","StreamingAdaptiveRadius:b","StreamingEnabled:b","StreamingIntegrityMode:e","StreamingMinRadius:i","StreamingTargetRadius:i","TouchEventsUseCollisionGroups:e","TouchesUseCollisionGroups:b","UseFixedSimulation:e","UseNewLuauTypeSolver:e","ValidateEnabledProximityPrompt:e"},
WorldModel={"UseWorkspaceCollisionGroups:b"},
WorldRoot={"AutoSimulate:b","GravityDirection:v3","SimulationRate:f","Wind:f","WindDirection:v3"},
WrapLayer={"AutoSkin:e","BindOffset:cf","Enabled:b","NonUniformScaleContent:ct","Order:i","ReferenceMeshContent:ct","ReferenceMeshId:ct","ReferenceOrigin:cf","RotateUniformScaleContent:ct","TargetShaping:f","UniformScaleContent:ct"},
WrapTextureTransfer={"ReferenceCageMeshContent:ct","UVMaxBound:v2","UVMinBound:v2"}
}
local classSuper={Accessory="Accoutrement",AccessoryDescription="Instance",AccountService="Instance",Accoutrement="Instance",AchievementService="Instance",ActivityHistoryEventService="Instance",Actor="Model",AdGui="SurfaceGuiBase",AdPlacement="Instance",AdPortal="Instance",AdService="Instance",AdvancedDragger="Instance",AirController="ControllerBase",AlignOrientation="Constraint",AlignPosition="Constraint",AnalyticsService="Instance",AngularVelocity="Constraint",AnimatedImageService="Instance",Animation="Instance",AnimationClip="Instance",AnimationClipProvider="Instance",AnimationConstraint="Constraint",AnimationController="Instance",AnimationFromVideoCreatorService="Instance",AnimationFromVideoCreatorStudioService="Instance",AnimationGraphDefinition="AnimationClip",AnimationImportData="BaseImportData",AnimationNode="Object",AnimationNodeDefinition="Instance",AnimationPlayer="Instance",AnimationRigData="Instance",AnimationStreamTrack="Instance",AnimationTrack="Instance",AnimationValueNodeDefinition="Instance",AnimationValueOutputDefinition="Instance",Animator="Instance",Annotation="Instance",AnnotationsService="Instance",AppAgeSignalsService="Instance",AppHandle="Object",AppLifecycleObserverService="Instance",AppRatingPromptService="Instance",AppStorageService="LocalStorageService",AppUpdateService="Instance",ArcHandles="HandlesBase",AssetCounterService="Instance",AssetDeliveryProxy="Instance",AssetImportService="Instance",AssetImportSession="ImportSession",AssetManagerService="Instance",AssetPatchSettings="Instance",AssetQualityService="Instance",AssetService="Instance",AssetSoundEffect="CustomSoundEffect",Atmosphere="Instance",AtmosphereSensor="SensorBase",Attachment="Instance",AudioAnalyzer="Instance",AudioChannelMixer="Instance",AudioChannelSplitter="Instance",AudioChorus="Instance",AudioCompressor="Instance",AudioDeviceInput="Instance",AudioDeviceOutput="Instance",AudioDistortion="Instance",AudioEcho="Instance",AudioEmitter="Instance",AudioEqualizer="Instance",AudioFader="Instance",AudioFilter="Instance",AudioFlanger="Instance",AudioFocusService="Instance",AudioGate="Instance",AudioLimiter="Instance",AudioListener="Instance",AudioPages="Pages",AudioPitchShifter="Instance",AudioPlayer="Instance",AudioRecorder="Instance",AudioReverb="Instance",AudioSearchParams="Instance",AudioSpeechToText="Instance",AudioStreamReader="Instance",AudioStreamWriter="Instance",AudioTextToSpeech="Instance",AudioTremolo="Instance",AudioWindSynthesizer="Instance",AuroraScriptObject="Instance",AvatarAbilityRules="Instance",AvatarAccessoryRules="Instance",AvatarAnimationRules="Instance",AvatarBodyRules="Instance",AvatarChatService="Instance",AvatarClothingRules="Instance",AvatarCollisionRules="Instance",AvatarCreationService="Instance",AvatarEditorService="Instance",AvatarEffectDescription="Instance",AvatarImportService="Instance",AvatarRules="Instance",AvatarSettings="Instance",BackendReplicatedStorage="Instance",BackendServerScriptService="Instance",BackendServerStorage="Instance",Backpack="Instance",BackpackItem="Model",BadgeService="Instance",BallSocketConstraint="Constraint",BanHistoryPages="Pages",BaseCoreGuiConfiguration="Instance",BaseImportData="Instance",BasePart="PVInstance",BasePlayerGui="Instance",BaseRemoteEvent="Instance",BaseScript="LuaSourceContainer",BaseWrap="Instance",Beam="Instance",BevelMesh="DataModelMesh",BillboardGui="LayerCollector",BinaryStringValue="ValueBase",BindableEvent="Instance",BindableFunction="Instance",Blob="Object",BlockMesh="BevelMesh",BloomEffect="PostEffect",BlurEffect="PostEffect",BodyAngularVelocity="BodyMover",BodyColors="CharacterAppearance",BodyForce="BodyMover",BodyGyro="BodyMover",BodyMover="Instance",BodyPartDescription="Instance",BodyPosition="BodyMover",BodyThrust="BodyMover",BodyVelocity="BodyMover",Bone="Attachment",BoolValue="ValueBase",BoxHandleAdornment="HandleAdornment",BranchService="Instance",Breakpoint="Instance",BrickColorValue="ValueBase",BrowserService="Instance",BubbleChatConfiguration="TextChatConfigurations",BubbleChatMessageProperties="TextChatMessageProperties",BugReporterService="Instance",BuoyancySensor="SensorBase",CFrameValue="ValueBase",CSGDictionaryService="FlyweightService",CacheableContentProvider="Instance",CallingService="Instance",CalloutService="Instance",Camera="PVInstance",CanvasGroup="GuiObject",Capture="Object",CaptureService="Instance",CapturesPages="Pages",CapturesViewConfiguration="BaseCoreGuiConfiguration",CatalogPages="Pages",ChangeHistoryService="Instance",ChangeHistoryStreamingService="Instance",ChannelSelectorSoundEffect="CustomSoundEffect",ChannelTabsConfiguration="TextChatConfigurations",CharacterAppearance="Instance",CharacterMesh="CharacterAppearance",Chat="Instance",ChatInputBarConfiguration="TextChatConfigurations",ChatWindowConfiguration="TextChatConfigurations",ChatWindowMessageProperties="TextChatMessageProperties",ChorusSoundEffect="SoundEffect",ClickDetector="Instance",ClientReplicator="NetworkReplicator",ClientStorageService="Instance",ClimbController="ControllerBase",Clothing="CharacterAppearance",CloudCRUDService="Instance",CloudClientService="Instance",CloudExecutionService="Instance",CloudLocalizationTable="LocalizationTable",Clouds="Instance",ClusterPacketCache="Instance",Collaborator="Instance",CollaboratorsService="Instance",CollectionService="Instance",Color3Value="ValueBase",ColorCorrectionEffect="PostEffect",ColorGradingEffect="PostEffect",CommerceService="Instance",CompositeValueCurve="Instance",CompressorSoundEffect="SoundEffect",ConeHandleAdornment="HandleAdornment",ConfigService="Instance",ConfigSnapshot="Object",Configuration="Instance",ConfigureServerService="Instance",ConnectivityService="Instance",Constraint="Instance",ContentProvider="Instance",ContextActionService="Instance",ControlState="Instance",Controller="Instance",ControllerBase="Instance",ControllerManager="Instance",ControllerPartSensor="ControllerSensor",ControllerSensor="SensorBase",ControllerService="Instance",CookiesService="Instance",CoreGui="BasePlayerGui",CoreGuiConfiguration="Instance",CorePackages="Instance",CoreScript="BaseScript",CoreScriptDebuggingManagerHelper="Instance",CoreScriptSyncService="Instance",CornerWedgePart="BasePart",CreationDBService="Instance",CreatorStoreService="Instance",CrossDMScriptChangeListener="Instance",CurveAnimation="AnimationClip",CustomEvent="Instance",CustomEventReceiver="Instance",CustomLog="Instance",CustomSoundEffect="SoundEffect",CylinderHandleAdornment="HandleAdornment",CylinderMesh="BevelMesh",CylindricalConstraint="SlidingBallConstraint",DataModel="ServiceProvider",DataModelDiff="Object",DataModelMesh="Instance",DataModelSession="Instance",DataStore="GlobalDataStore",DataStoreGetOptions="Instance",DataStoreIncrementOptions="Instance",DataStoreInfo="Instance",DataStoreKey="Instance",DataStoreKeyInfo="Instance",DataStoreKeyPages="Pages",DataStoreListingPages="Pages",DataStoreObjectVersionInfo="Instance",DataStoreOptions="Instance",DataStorePages="Pages",DataStoreService="Instance",DataStoreSetOptions="Instance",DataStoreVersionPages="Pages",Debris="Instance",DebugSettings="Instance",DebuggablePluginWatcher="Instance",DebuggerBreakpoint="Instance",DebuggerConnection="Instance",DebuggerConnectionManager="Instance",DebuggerLuaResponse="Instance",DebuggerManager="Instance",DebuggerUIService="Instance",DebuggerVariable="Instance",DebuggerWatch="Instance",Decal="FaceInstance",DeferredAssetManagerService="Instance",DepthOfFieldEffect="PostEffect",DesignFoundationsService="Instance",DeviceDisplayService="Instance",DeviceIdService="Instance",Dialog="Instance",DialogChoice="Instance",DigitsRigDescription="Instance",DisplayWakeLock="Instance",DistortionSoundEffect="SoundEffect",DockWidgetPluginGui="PluginGui",DoubleConstrainedValue="ValueBase",DraftsService="Instance",DragDetector="ClickDetector",Dragger="Instance",DraggerService="Instance",DynamicRotate="JointInstance",EchoSoundEffect="SoundEffect",EditableImage="Object",EditableMesh="Object",EditableService="Instance",EditorSourceService="Instance",EncodingService="Instance",EqualizerSoundEffect="SoundEffect",EulerRotationCurve="Instance",EventIngestService="Instance",ExampleV2Service="Instance",ExecutedRemoteCommand="Object",ExperienceAuthService="Instance",ExperienceInviteOptions="Instance",ExperienceNotificationService="Instance",ExperienceService="Instance",ExperienceStateCaptureService="Instance",ExperienceStateRecordingService="Instance",ExplorerFilter="Instance",ExplorerFilterAutocompleter="Instance",ExplorerServiceVisibilityService="Instance",Explosion="Instance",ExternalIdentityService="Instance",FaceAnimatorService="Instance",FaceControls="Instance",FaceInstance="Instance",FacialAgeEstimationService="Instance",FacialAnimationRecordingService="Instance",FacialAnimationStreamingServiceStats="Instance",FacialAnimationStreamingServiceV2="Instance",FacialAnimationStreamingSubsessionStats="Instance",FacsImportData="BaseImportData",Feature="Instance",FeatureMatchingService="Instance",FeatureMatchingSession="Object",FeatureMatchingTable="Instance",FeatureRestrictionManager="Instance",FeatureSearchParams="Object",File="Instance",FileManagerService="Instance",FileMesh="DataModelMesh",FilePickerService="Instance",FileSyncReplicationService="Instance",Fire="Instance",Flag="Tool",FlagStand="Part",FlagStandService="Instance",FlangeSoundEffect="SoundEffect",FloatCurve="Instance",FloorWire="GuiBase3d",FluidForceSensor="SensorBase",FlyweightService="Instance",Folder="Instance",FollowRotationBoneBehavior="Instance",FollowTwistBoneBehavior="Instance",ForceField="Instance",FormFactorPart="BasePart",Frame="GuiObject",FriendPages="Pages",FriendService="Instance",FriendsCallingInstance="Instance",FriendsCallingParticipant="Instance",FriendsCallingService="Instance",FunctionalTest="Instance",GameDownloaderService="Instance",GamePassService="Instance",GameSettings="Instance",GamepadService="Instance",GeneratedFolder="Folder",GenerationService="Instance",GenericChallengeService="Instance",GenericSettings="ServiceProvider",Geometry="Instance",GeometryService="Instance",GetTextBoundsParams="Instance",GlobalDataStore="Instance",GlobalSettings="GenericSettings",Glue="JointInstance",GongService="Instance",GroundController="ControllerBase",GroupImportData="BaseImportData",GroupService="Instance",GuiBase="Instance",GuiBase2d="GuiBase",GuiBase3d="GuiBase",GuiButton="GuiObject",GuiLabel="GuiObject",GuiMain="ScreenGui",GuiObject="GuiBase2d",GuiService="Instance",GuidRegistryService="Instance",HSRDataContentProvider="CacheableContentProvider",HandleAdornment="PVAdornment",Handles="HandlesBase",HandlesBase="PartAdornment",HapticEffect="Instance",HapticService="Instance",HarmonyService="Instance",Hat="Accoutrement",HeapProfilerService="Instance",HeatmapQueryService="Instance",HeatmapService="Instance",HeightmapImporterService="Instance",HiddenPlayerService="Instance",HiddenSurfaceRemovalAsset="Instance",Highlight="Instance",HingeConstraint="Constraint",Hint="Message",Hole="Feature",Hopper="Instance",HopperBin="BackpackItem",HttpRbxApiService="Instance",HttpRequest="Instance",HttpService="Instance",Humanoid="Instance",HumanoidController="Controller",HumanoidDescription="Instance",HumanoidRigDescription="Instance",IKControl="Instance",ILegacyStudioBridge="Instance",IXPService="Instance",ImageButton="GuiButton",ImageHandleAdornment="HandleAdornment",ImageLabel="GuiLabel",ImageScreenCaptureService="Instance",ImportSession="Instance",IncrementalPatchBuilder="Instance",InputAction="Instance",InputActionLabel="GuiObject",InputBinding="Instance",InputContext="Instance",InputObject="Instance",InputReplayService="Instance",InsertService="Instance",Instance="Object",InstanceAdornment="GuiBase3d",InstanceExtensionsService="Instance",InstanceFileSyncService="Instance",InstanceRegistryService="Instance",IntConstrainedValue="ValueBase",IntValue="ValueBase",IntegrityService="Instance",IntentService="Instance",InternalMessagingService="Instance",InternalMessagingServiceVerifier="Instance",IntersectOperation="PartOperation",InventoryPages="Pages",JointImportData="BaseImportData",JointInstance="Instance",JointsService="Instance",KeyboardService="Instance",Keyframe="Instance",KeyframeMarker="Instance",KeyframeSequence="AnimationClip",KeyframeSequenceProvider="Instance",LanguageService="Instance",LayerCollector="GuiBase2d",LegacyStudioBridge="ILegacyStudioBridge",Light="Instance",Lighting="Instance",LineForce="Constraint",LineHandleAdornment="HandleAdornment",LinearVelocity="Constraint",LinkingService="Instance",LiveScriptingService="Instance",LiveSyncService="Instance",LocalDebuggerConnection="DebuggerConnection",LocalScript="Script",LocalStorageService="Instance",LocalizationService="Instance",LocalizationTable="Instance",LodDataEntity="Instance",LodDataService="Instance",LogReporterService="Instance",LogService="Instance",Logger="Object",LoginService="Instance",LuaSettings="Instance",LuaSourceContainer="Instance",LuaWebService="Instance",LuauExpression="Object",LuauExpressionService="Instance",LuauScriptAnalyzerService="Instance",MLModelDeliveryService="Instance",MLService="Instance",MLSession="Object",MakeupDescription="Instance",ManualGlue="ManualSurfaceJointInstance",ManualSurfaceJointInstance="JointInstance",ManualWeld="ManualSurfaceJointInstance",MarkerCurve="Instance",MarketplaceService="Instance",MatchmakingService="Instance",MaterialGenerationService="Instance",MaterialImportData="BaseImportData",MaterialService="Instance",MaterialVariant="Instance",MemStorageConnection="Instance",MemStorageService="Instance",MemoryStoreDistributedCounter="Instance",MemoryStoreHashMap="Instance",MemoryStoreHashMapPages="Pages",MemoryStoreQueue="Instance",MemoryStoreService="Instance",MemoryStoreSortedMap="Instance",MeshContentProvider="CacheableContentProvider",MeshImportData="BaseImportData",MeshPart="TriangleMeshPart",Message="Instance",MessageBusConnection="Instance",MessageBusService="Instance",MessagingService="Instance",MetaBreakpoint="Instance",MetaBreakpointContext="Instance",MetaBreakpointManager="Instance",MicroProfilerService="Instance",Model="PVInstance",ModelInfoService="Instance",ModerationService="Instance",ModuleScript="LuaSourceContainer",MomentsService="Instance",Motor="JointInstance",Motor6D="Motor",MotorFeature="Feature",Mouse="Instance",MouseService="Instance",MultipleDocumentInterfaceInstance="Instance",NegateOperation="PartOperation",NetworkClient="NetworkPeer",NetworkMarker="Instance",NetworkPeer="Instance",NetworkReplicator="Instance",NetworkServer="NetworkPeer",NetworkSettings="Instance",NoCollisionConstraint="Instance",Noise="Instance",NonReplicatedCSGDictionaryService="FlyweightService",NotificationService="Instance",NumberPose="PoseBase",NumberValue="ValueBase",ObjectValue="ValueBase",OmniRecommendationsService="Instance",OpenCloudApiV1="Instance",OpenCloudService="Instance",OperationGraph="Instance",OrderedDataStore="GlobalDataStore",OutfitPages="Pages",OutputLink="Object",PVAdornment="GuiBase3d",PVInstance="Instance",PackageLink="Instance",PackageService="Instance",PackageUIService="Instance",Packages="Instance",Pages="Instance",Pants="Clothing",ParabolaAdornment="PVAdornment",Part="FormFactorPart",PartAdornment="GuiBase3d",PartOperation="TriangleMeshPart",PartOperationAsset="Instance",ParticipantHandle="Object",ParticleEmitter="Instance",ParticleEmitter2D="Instance",PartyEmulatorService="Instance",PatchBundlerFileWatch="Instance",PatchMapping="Instance",Path="Instance",Path2D="GuiBase",Path3D="Instance",PathfindingLink="Instance",PathfindingModifier="Instance",PathfindingService="Instance",PausedState="Instance",PausedStateBreakpoint="PausedState",PausedStateException="PausedState",PerformanceControlService="Instance",PermissionsService="Instance",PhysicsActivitySensor="SensorBase",PhysicsService="Instance",PhysicsSettings="Instance",PickedFile="Object",PinShortcutService="Instance",PitchShiftSoundEffect="SoundEffect",PlaceAssetIdsService="Instance",PlaceSettings="Instance",PlaceStatsService="Instance",PlacesService="Instance",Plane="PlaneConstraint",PlaneConstraint="Constraint",Platform="Part",PlatformCloudStorageService="Instance",PlatformFriendsService="Instance",PlatformLibraries="Instance",Player="Instance",PlayerData="Instance",PlayerDataService="Instance",PlayerEmulatorService="Instance",PlayerGui="BasePlayerGui",PlayerHydrationService="Instance",PlayerListConfiguration="BaseCoreGuiConfiguration",PlayerMouse="Mouse",PlayerScripts="Instance",PlayerViewService="Instance",Players="Instance",Plugin="Instance",PluginAction="Instance",PluginCapabilities="Instance",PluginConnection="Object",PluginConnectionService="Instance",PluginDebugService="Instance",PluginDragEvent="Instance",PluginGui="LayerCollector",PluginGuiService="Instance",PluginManagementService="Instance",PluginManager="Instance",PluginManagerInterface="Instance",PluginMenu="Instance",PluginMouse="Mouse",PluginPolicyService="Instance",PluginToolbar="Instance",PluginToolbarButton="Instance",PointLight="Light",PointsService="Instance",PolicyService="Instance",PopLatencyService="Instance",Pose="PoseBase",PoseBase="Instance",PostEffect="Instance",Preloaded="Instance",PrismaticConstraint="SlidingBallConstraint",ProceduralBehaviorSchedulerService="Instance",ProceduralModel="Model",ProcessInstancePhysicsService="Instance",ProjectService="Instance",ProximityPrompt="Instance",ProximityPromptService="Instance",PublishService="Instance",PyramidHandleAdornment="HandleAdornment",QWidgetPluginGui="PluginGui",QueueService="Instance",RTAnimationTracker="Instance",RayValue="ValueBase",RbxAnalyticsService="Instance",RealtimeMedia="Instance",RecommendationPages="Pages",RecommendationService="Instance",ReflectionMetadata="Instance",ReflectionMetadataCallbacks="Instance",ReflectionMetadataClass="ReflectionMetadataItem",ReflectionMetadataClasses="Instance",ReflectionMetadataEnum="ReflectionMetadataItem",ReflectionMetadataEnumItem="ReflectionMetadataItem",ReflectionMetadataEnums="Instance",ReflectionMetadataEvents="Instance",ReflectionMetadataFunctions="Instance",ReflectionMetadataItem="Instance",ReflectionMetadataMember="ReflectionMetadataItem",ReflectionMetadataProperties="Instance",ReflectionMetadataYieldFunctions="Instance",ReflectionService="Instance",RelativeGui="GuiObject",RemoteCommandService="Instance",RemoteCursorService="Instance",RemoteDebuggerServer="Instance",RemoteEvent="BaseRemoteEvent",RemoteFunction="Instance",RenderSettings="Instance",RenderingTest="Instance",ReplicatedFirst="Instance",ReplicatedStorage="Instance",RequestOrchestratorService="Instance",ReverbSoundEffect="SoundEffect",RibbonNotificationService="Instance",RigidConstraint="Constraint",RobloxPluginGuiService="Instance",RobloxReplicatedStorage="Instance",RobloxSerializableInstance="Instance",RobloxServerStorage="Instance",RocketPropulsion="BodyMover",RodConstraint="Constraint",RolloutValidation="Instance",RolloutValidationService="Instance",RomarkRbxAnalyticsService="Instance",RomarkService="Instance",RootImportData="BaseImportData",RopeConstraint="Constraint",Rotate="JointInstance",RotateP="DynamicRotate",RotateV="DynamicRotate",RotationCurve="Instance",RtMessagingService="Instance",RunService="Instance",RunningAverageItemDouble="StatsItem",RunningAverageItemInt="StatsItem",RunningAverageTimeIntervalItem="StatsItem",RuntimeContentService="Instance",RuntimeScriptService="Instance",SafetyService="Instance",SceneAnalysisService="Instance",SceneSnapshot="Object",ScreenGui="LayerCollector",ScreenshotCapture="Capture",ScreenshotHud="Instance",Script="BaseScript",ScriptBuilder="Instance",ScriptChangeService="Instance",ScriptCloneWatcher="Instance",ScriptCloneWatcherHelper="Instance",ScriptCommitService="Instance",ScriptContext="Instance",ScriptDebugger="Instance",ScriptDebuggerService="Instance",ScriptDocument="Instance",ScriptEditorService="Instance",ScriptProfilerService="Instance",ScriptRegistrationService="Instance",ScriptRuntime="Instance",ScriptScannerService="Instance",ScriptService="Instance",ScrollingFrame="GuiObject",Seat="Part",Selection="Instance",SelectionBox="InstanceAdornment",SelectionHighlightManager="Instance",SelectionLasso="GuiBase3d",SelectionPartLasso="SelectionLasso",SelectionPointLasso="SelectionLasso",SelectionSphere="PVAdornment",SelfViewConfiguration="BaseCoreGuiConfiguration",SensorBase="Instance",SerializationService="Instance",ServerReplicator="NetworkReplicator",ServerScriptService="Instance",ServerStorage="Instance",ServiceProvider="Instance",ServiceVisibilityService="Instance",SessionCheckService="Instance",SessionService="Instance",SessionStorage="Instance",SharedTableRegistry="Instance",Shirt="Clothing",ShirtGraphic="CharacterAppearance",SkateboardController="Controller",SkateboardPlatform="Part",Skin="CharacterAppearance",Sky="Instance",SlidingBallConstraint="Constraint",SlimAnimationDataEntity="Instance",SlimAnimationReplicationService="Instance",SlimContentProvider="CacheableContentProvider",SlimDebugSettings="Instance",SlimReplicationService="Instance",SlimService="Instance",Smoke="Instance",SmoothVoxelsUpgraderService="Instance",Snap="JointInstance",SocialService="Instance",SolidModelContentProvider="CacheableContentProvider",Sound="Instance",SoundEffect="Instance",SoundGroup="Instance",SoundService="Instance",SoundShimService="Instance",Sparkles="Instance",SpawnLocation="Part",SpawnerService="Instance",SpecialMesh="FileMesh",SphereHandleAdornment="HandleAdornment",SpotLight="Light",SpringConstraint="Constraint",StackFrame="Instance",StandalonePluginScripts="Instance",StandardPages="Pages",StandardQueue="Instance",StartPageService="Instance",StarterCharacterScripts="StarterPlayerScripts",StarterGear="Instance",StarterGui="BasePlayerGui",StarterPack="Instance",StarterPlayer="Instance",StarterPlayerScripts="Instance",StartupMessageService="Instance",StateMachineDefinition="Instance",StateMachineTransitionDefinition="Instance",Stats="Instance",StatsItem="Instance",Status="Model",StopWatchReporter="Instance",StringValue="ValueBase",Studio="Instance",StudioActionOverride="Object",StudioAssetService="Instance",StudioAttachment="Instance",StudioCallout="Instance",StudioCameraService="Instance",StudioCaptureService="Instance",StudioData="Instance",StudioDeviceEmulatorService="Instance",StudioDeviceSimulatorService="Instance",StudioObjectBase="Instance",StudioPublishService="Instance",StudioScreenshotCapture="Instance",StudioScriptDebugEventListener="Instance",StudioSdkService="Instance",StudioService="Instance",StudioTestService="Instance",StudioTheme="Instance",StudioUserService="Instance",StudioWidget="StudioObjectBase",StudioWidgetsService="Instance",StyleBase="Instance",StyleDerive="Instance",StyleLink="Instance",StyleQuery="Instance",StyleRule="StyleBase",StyleSheet="StyleBase",StylingService="Instance",SunRaysEffect="PostEffect",SurfaceAppearance="Instance",SurfaceGui="SurfaceGuiBase",SurfaceGuiBase="LayerCollector",SurfaceLight="Light",SurfaceSelection="PartAdornment",SwimController="ControllerBase",SyncScriptBuilder="ScriptBuilder",SystemThemeService="Instance",TaskScheduler="Instance",Team="Instance",TeamCreateData="Instance",TeamCreatePublishService="Instance",TeamCreateService="Instance",Teams="Instance",TelemetryService="Instance",TeleportAsyncResult="Instance",TeleportOptions="Instance",TeleportService="Instance",TemporaryCageMeshProvider="Instance",TemporaryScriptService="Instance",Terrain="BasePart",TerrainDetail="Instance",TerrainIterateOperation="Object",TerrainModifyOperation="Object",TerrainReadOperation="Object",TerrainRegion="Instance",TerrainWriteOperation="Object",TestCase="Object",TestCoordinatorService="Instance",TestExecutionContext="Object",TestFailure="Object",TestResult="Object",TestRunResult="Object",TestService="Instance",TestSuite="Object",TextBox="GuiObject",TextBoxService="Instance",TextButton="GuiButton",TextChannel="Instance",TextChannelWindow="GuiObject",TextChatCommand="Instance",TextChatConfigurations="Instance",TextChatMessage="Instance",TextChatMessageProperties="Instance",TextChatService="Instance",TextDocument="Instance",TextFilterResult="Instance",TextFilterTranslatedResult="Instance",TextGenerator="Instance",TextLabel="GuiLabel",TextService="Instance",TextSource="Instance",Texture="Decal",TextureGenerationPartGroup="Instance",TextureGenerationService="Instance",TextureGenerationUnwrappingRequest="Instance",ThirdPartyUserService="Instance",ThreadState="Instance",TimerService="Instance",ToastNotificationService="Instance",Tool="BackpackItem",Torque="Constraint",TorsionSpringConstraint="Constraint",TotalCountTimeIntervalItem="StatsItem",TouchInputService="Instance",TouchTransmitter="Instance",TraceRouteService="Instance",TracerService="Instance",TrackerLodController="Instance",TrackerStreamAnimation="Instance",Trail="Instance",Translator="Instance",TremoloSoundEffect="SoundEffect",TriangleMeshPart="BasePart",TrussPart="BasePart",TutorialService="Instance",Tween="TweenBase",TweenBase="Instance",TweenService="Instance",UGCAvatarService="Instance",UGCValidationService="Instance",UIAspectRatioConstraint="UIConstraint",UIBase="Instance",UIBlur="UIComponent",UIComponent="UIBase",UIConstraint="UIComponent",UICorner="UIComponent",UIDragDetector="UIComponent",UIDragDetectorService="Instance",UIFlexItem="UIComponent",UIGradient="UIComponent",UIGridLayout="UIGridStyleLayout",UIGridStyleLayout="UILayout",UILayout="UIComponent",UIListLayout="UIGridStyleLayout",UIPadding="UIComponent",UIPageLayout="UIGridStyleLayout",UIScale="UIComponent",UIShadow="UIComponent",UISizeConstraint="UIConstraint",UIStroke="UIComponent",UITableLayout="UIGridStyleLayout",UITextSizeConstraint="UIConstraint",UnionOperation="PartOperation",UniqueIdLookupService="Instance",UniversalConstraint="Constraint",UnreliableRemoteEvent="BaseRemoteEvent",UnvalidatedAssetService="Instance",UserGameSettings="Instance",UserInputService="Instance",UserService="Instance",UserSettings="GenericSettings",UserStorageService="LocalStorageService",VRService="Instance",VRStatusService="Instance",ValueBase="Instance",ValueCurve="Instance",Vector3Curve="Instance",Vector3Value="ValueBase",VectorForce="Constraint",VehicleController="Controller",VehicleSeat="BasePart",VelocityMotor="JointInstance",VersionControlService="Instance",VideoCapture="Capture",VideoCaptureService="Instance",VideoDeviceInput="Instance",VideoDisplay="GuiObject",VideoFrame="GuiObject",VideoPlayer="Instance",VideoSampler="Object",VideoScreenCaptureService="Instance",VideoService="Instance",ViewportCamera="Camera",ViewportFrame="GuiObject",VirtualInput="Object",VirtualInputManager="Instance",VirtualUser="Instance",VisibilityCheckDispatcher="Instance",Visit="Instance",VisualizationMode="Instance",VisualizationModeCategory="Instance",VisualizationModeService="Instance",VoiceChatInternal="Instance",VoiceChatService="Instance",VoxelBuffer="Object",WebSocketClient="Instance",WebSocketService="Instance",WebStreamClient="Object",WebViewService="Instance",WedgePart="FormFactorPart",Weld="JointInstance",WeldConstraint="Instance",WindowProtocolService="Instance",Wire="Instance",WireframeHandleAdornment="HandleAdornment",Workspace="WorldRoot",WorkspaceAnnotation="Annotation",WorldModel="WorldRoot",WorldRoot="Model",WrapContentProvider="CacheableContentProvider",WrapDeformer="BaseWrap",WrapLayer="BaseWrap",WrapTarget="BaseWrap",WrapTextureTransfer="Instance"}

local extraProps = {
	BasePart = { { "Size", "v3", "size" }, { "Color", "c3u8", "Color3uint8" } },
	Part = { { "Shape", "e", "shape" } },
}

local defaultServices = {
	Workspace = true, Lighting = true, ReplicatedFirst = true, ReplicatedStorage = true,
	StarterGui = true, StarterPack = true, StarterPlayer = true, SoundService = true,
	Teams = true, TextChatService = true, MaterialService = true, Chat = true,
	LocalizationService = true, TestService = true, VoiceChatService = true,
}

local ignoredClasses = {
	Player = true, PlayerGui = true, PlayerScripts = true, Backpack = true,
	CoreGui = true, CorePackages = true, RobloxPluginGuiService = true,
}

local propCache = {}
local function getProps(className)
	local cached = propCache[className]
	if cached then
		return cached
	end
	local chain = {}
	local current = className
	local guard = 0
	while current and guard < 40 do
		table.insert(chain, 1, current)
		current = classSuper[current]
		guard = guard + 1
	end
	local list = {}
	local seen = {}
	for _, name in ipairs(chain) do
		local entries = classProps[name]
		if entries then
			for _, entry in ipairs(entries) do
				local propName, typeCode = entry:match("^([^:]+):(.+)$")
				if propName and not seen[propName] then
					seen[propName] = true
					table.insert(list, { propName, typeCode, propName })
				end
			end
		end
		local extra = extraProps[name]
		if extra then
			for _, item in ipairs(extra) do
				if not seen[item[3]] then
					seen[item[3]] = true
					table.insert(list, { item[1], item[2], item[3] })
				end
			end
		end
	end
	propCache[className] = list
	return list
end

local function esc(value)
	local text = tostring(value)
	text = text:gsub("%c", function(char)
		if char == "\n" or char == "\r" or char == "\t" then
			return char
		end
		return ""
	end)
	text = text:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub('"', "&quot;"):gsub("'", "&apos;")
	return text
end

local function cdata(value)
	local text = tostring(value)
	text = text:gsub("[\0-\8\11\12\14-\31]", "")
	text = text:gsub("]]>", "]]]]><![CDATA[>")
	return text
end

local function fmtFloat(number)
	if number ~= number then
		return "NAN"
	end
	if number == math.huge then
		return "INF"
	end
	if number == -math.huge then
		return "-INF"
	end
	return string.format("%.9g", number)
end

local function fmtInt(number)
	number = tonumber(number) or 0
	if number ~= number or number == math.huge or number == -math.huge then
		return "0"
	end
	return string.format("%.0f", number)
end

local base64Chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local function base64(data)
	local parts = {}
	for index = 1, #data, 3 do
		local byteA, byteB, byteC = data:byte(index, index + 2)
		local number = byteA * 65536 + (byteB or 0) * 256 + (byteC or 0)
		local idx1 = math.floor(number / 262144) % 64
		local idx2 = math.floor(number / 4096) % 64
		local idx3 = math.floor(number / 64) % 64
		local idx4 = number % 64
		parts[#parts + 1] = base64Chars:sub(idx1 + 1, idx1 + 1)
			.. base64Chars:sub(idx2 + 1, idx2 + 1)
			.. (byteB and base64Chars:sub(idx3 + 1, idx3 + 1) or "=")
			.. (byteC and base64Chars:sub(idx4 + 1, idx4 + 1) or "=")
	end
	return table.concat(parts)
end

local function enumValue(value)
	if typeof(value) == "EnumItem" then
		return value.Value
	end
	return tonumber(value) or 0
end

local function contentUrl(value)
	if typeof(value) == "Content" then
		local ok, uri = pcall(function()
			return value.Uri
		end)
		return ok and uri or ""
	end
	return tostring(value or "")
end

local ser = {}
ser.s = function(name, value)
	return '<string name="' .. name .. '">' .. esc(value) .. "</string>"
end
ser.ps = function(name, value)
	return '<ProtectedString name="' .. name .. '"><![CDATA[' .. cdata(value) .. "]]></ProtectedString>"
end
ser.b = function(name, value)
	return '<bool name="' .. name .. '">' .. (value and "true" or "false") .. "</bool>"
end
ser.i = function(name, value)
	return '<int name="' .. name .. '">' .. fmtInt(value) .. "</int>"
end
ser.l = function(name, value)
	return '<int64 name="' .. name .. '">' .. fmtInt(value) .. "</int64>"
end
ser.f = function(name, value)
	return '<float name="' .. name .. '">' .. fmtFloat(value) .. "</float>"
end
ser.d = function(name, value)
	return '<double name="' .. name .. '">' .. fmtFloat(value) .. "</double>"
end
ser.e = function(name, value)
	return '<token name="' .. name .. '">' .. fmtInt(enumValue(value)) .. "</token>"
end
ser.v2 = function(name, value)
	return '<Vector2 name="' .. name .. '"><X>' .. fmtFloat(value.X) .. "</X><Y>" .. fmtFloat(value.Y) .. "</Y></Vector2>"
end
ser.v3 = function(name, value)
	return '<Vector3 name="' .. name .. '"><X>' .. fmtFloat(value.X) .. "</X><Y>" .. fmtFloat(value.Y)
		.. "</Y><Z>" .. fmtFloat(value.Z) .. "</Z></Vector3>"
end
ser.cf = function(name, value)
	local x, y, z, r00, r01, r02, r10, r11, r12, r20, r21, r22 = value:GetComponents()
	return '<CoordinateFrame name="' .. name .. '"><X>' .. fmtFloat(x) .. "</X><Y>" .. fmtFloat(y) .. "</Y><Z>"
		.. fmtFloat(z) .. "</Z><R00>" .. fmtFloat(r00) .. "</R00><R01>" .. fmtFloat(r01) .. "</R01><R02>"
		.. fmtFloat(r02) .. "</R02><R10>" .. fmtFloat(r10) .. "</R10><R11>" .. fmtFloat(r11) .. "</R11><R12>"
		.. fmtFloat(r12) .. "</R12><R20>" .. fmtFloat(r20) .. "</R20><R21>" .. fmtFloat(r21) .. "</R21><R22>"
		.. fmtFloat(r22) .. "</R22></CoordinateFrame>"
end
ser.c3 = function(name, value)
	return '<Color3 name="' .. name .. '"><R>' .. fmtFloat(value.R) .. "</R><G>" .. fmtFloat(value.G)
		.. "</G><B>" .. fmtFloat(value.B) .. "</B></Color3>"
end
ser.c3u8 = function(name, value)
	local red = math.floor(value.R * 255 + 0.5)
	local green = math.floor(value.G * 255 + 0.5)
	local blue = math.floor(value.B * 255 + 0.5)
	return '<Color3uint8 name="' .. name .. '">' .. fmtInt(4278190080 + red * 65536 + green * 256 + blue) .. "</Color3uint8>"
end
ser.ud = function(name, value)
	return '<UDim name="' .. name .. '"><S>' .. fmtFloat(value.Scale) .. "</S><O>" .. fmtInt(value.Offset) .. "</O></UDim>"
end
ser.u2 = function(name, value)
	return '<UDim2 name="' .. name .. '"><XS>' .. fmtFloat(value.X.Scale) .. "</XS><XO>" .. fmtInt(value.X.Offset)
		.. "</XO><YS>" .. fmtFloat(value.Y.Scale) .. "</YS><YO>" .. fmtInt(value.Y.Offset) .. "</YO></UDim2>"
end
ser.rc = function(name, value)
	return '<Rect2D name="' .. name .. '"><min><X>' .. fmtFloat(value.Min.X) .. "</X><Y>" .. fmtFloat(value.Min.Y)
		.. "</Y></min><max><X>" .. fmtFloat(value.Max.X) .. "</X><Y>" .. fmtFloat(value.Max.Y) .. "</Y></max></Rect2D>"
end
ser.bc = function(name, value)
	return '<int name="' .. name .. '">' .. fmtInt(value.Number) .. "</int>"
end
ser.ct = function(name, value)
	local url = contentUrl(value)
	if url == "" then
		return '<Content name="' .. name .. '"><null></null></Content>'
	end
	return '<Content name="' .. name .. '"><url>' .. esc(url) .. "</url></Content>"
end
ser.r = function(name, value, context)
	local referent = value and context.refs[value]
	return '<Ref name="' .. name .. '">' .. (referent or "null") .. "</Ref>"
end
ser.ns = function(name, value)
	local parts = {}
	for _, keypoint in ipairs(value.Keypoints) do
		parts[#parts + 1] = fmtFloat(keypoint.Time) .. " " .. fmtFloat(keypoint.Value) .. " " .. fmtFloat(keypoint.Envelope) .. " "
	end
	return '<NumberSequence name="' .. name .. '">' .. table.concat(parts) .. "</NumberSequence>"
end
ser.cs = function(name, value)
	local parts = {}
	for _, keypoint in ipairs(value.Keypoints) do
		parts[#parts + 1] = fmtFloat(keypoint.Time) .. " " .. fmtFloat(keypoint.Value.R) .. " "
			.. fmtFloat(keypoint.Value.G) .. " " .. fmtFloat(keypoint.Value.B) .. " 0 "
	end
	return '<ColorSequence name="' .. name .. '">' .. table.concat(parts) .. "</ColorSequence>"
end
ser.nr = function(name, value)
	return '<NumberRange name="' .. name .. '">' .. fmtFloat(value.Min) .. " " .. fmtFloat(value.Max) .. " </NumberRange>"
end
ser.pp = function(name, value)
	if not value then
		return '<PhysicalProperties name="' .. name .. '"><CustomPhysics>false</CustomPhysics></PhysicalProperties>'
	end
	return '<PhysicalProperties name="' .. name .. '"><CustomPhysics>true</CustomPhysics><Density>'
		.. fmtFloat(value.Density) .. "</Density><Friction>" .. fmtFloat(value.Friction) .. "</Friction><Elasticity>"
		.. fmtFloat(value.Elasticity) .. "</Elasticity><FrictionWeight>" .. fmtFloat(value.FrictionWeight)
		.. "</FrictionWeight><ElasticityWeight>" .. fmtFloat(value.ElasticityWeight) .. "</ElasticityWeight></PhysicalProperties>"
end
ser.fo = function(name, value)
	local style = typeof(value.Style) == "EnumItem" and value.Style.Name:lower() or "normal"
	return '<Font name="' .. name .. '"><Family><url>' .. esc(contentUrl(value.Family)) .. "</url></Family><Weight>"
		.. fmtInt(enumValue(value.Weight)) .. "</Weight><Style>" .. style .. "</Style></Font>"
end
ser.fa = function(name, value)
	local mask = (value.Right and 1 or 0) + (value.Top and 2 or 0) + (value.Back and 4 or 0)
		+ (value.Left and 8 or 0) + (value.Bottom and 16 or 0) + (value.Front and 32 or 0)
	return '<Faces name="' .. name .. '"><faces>' .. mask .. "</faces></Faces>"
end
ser.ax = function(name, value)
	local mask = (value.X and 1 or 0) + (value.Y and 2 or 0) + (value.Z and 4 or 0)
	return '<Axes name="' .. name .. '"><axes>' .. mask .. "</axes></Axes>"
end

local function readProperty(instance, name)
	local ok, value = pcall(function()
		return instance[name]
	end)
	if ok then
		return true, value
	end
	if gethiddenproperty then
		local hiddenOk, hiddenValue = pcall(gethiddenproperty, instance, name)
		if hiddenOk then
			return true, hiddenValue
		end
	end
	return false
end

local function yieldNow()
	if task and task.wait then
		task.wait()
	end
end

local statusGui, statusLabel
local statusToken = 0

local function setStatus(text, finished)
	statusToken = statusToken + 1
	local token = statusToken
	if not statusGui or not statusGui.Parent then
		local gui = Instance.new("ScreenGui")
		gui.Name = "DexSaveStatus"
		gui.ResetOnSpawn = false
		gui.IgnoreGuiInset = true
		gui.DisplayOrder = 2147483647

		local label = Instance.new("TextLabel")
		label.Name = "Status"
		label.BackgroundTransparency = 1
		label.AnchorPoint = Vector2.new(1, 0)
		label.Position = UDim2.new(1, -10, 0, 10)
		label.TextXAlignment = Enum.TextXAlignment.Right
		label.Size = UDim2.new(0, 0, 0, 0)
		label.AutomaticSize = Enum.AutomaticSize.XY
		label.Font = Enum.Font.Code
		label.TextSize = 13
		label.TextColor3 = Color3.fromRGB(0, 255, 80)
		label.TextStrokeColor3 = Color3.new(0, 0, 0)
		label.TextStrokeTransparency = 0.35
		label.Parent = gui

		local parent = (gethui and gethui()) or game:GetService("CoreGui")
		gui.Parent = parent
		statusGui = gui
		statusLabel = label
	end
	statusLabel.Text = text
	if finished then
		task.delay(6, function()
			if token == statusToken and statusGui then
				statusGui:Destroy()
				statusGui = nil
				statusLabel = nil
			end
		end)
	end
end

local function status(text, finished)
	pcall(setStatus, text, finished)
end

local function saveInstance(options)
	options = options or {}
	local showStatus = options.ShowStatus ~= false
	local function report(text, finished)
		if showStatus then status(text, finished) end
	end
	local scriptsDone = 0
	report("Saving: starting...")
	local root = options.Object or game
	local isGame = root == game
	local decompileEnabled = options.Decompile ~= false
	local decompileTimeout = tonumber(options.DecompileTimeout) or 10
	local removeCharacters = options.RemovePlayerCharacters ~= false
	local filePath = tostring(options.FilePath or ("Place_" .. tostring(game.PlaceId) .. "_" .. tostring(os.time())))
	local extension = isGame and ".rbxlx" or ".rbxmx"
	if not filePath:lower():match("%.rbxlx?$") and not filePath:lower():match("%.rbxmx?$") then
		filePath = filePath .. extension
	end

	local Players = game:GetService("Players")
	local CollectionService = game:GetService("CollectionService")

	local characters = {}
	if removeCharacters then
		for _, player in ipairs(Players:GetPlayers()) do
			if player.Character then
				characters[player.Character] = true
			end
		end
	end
	local ignoreInstances = {}
	local ignoreNames = {}
	for _, entry in ipairs(options.IgnoreList or {}) do
		if typeof(entry) == "Instance" then
			ignoreInstances[entry] = true
		elseif type(entry) == "string" then
			ignoreNames[entry] = true
		end
	end

	local context = { refs = {}, kids = {} }
	local counter = 0
	local processed = 0

	local function shouldSave(instance)
		local ok, className = pcall(function()
			return instance.ClassName
		end)
		if not ok then
			return false
		end
		if ignoredClasses[className] or ignoreNames[className] or ignoreInstances[instance] or characters[instance] then
			return false
		end
		return true
	end

	local function collect(instance)
		counter = counter + 1
		context.refs[instance] = "RBX" .. counter
		local kids = {}
		context.kids[instance] = kids
		local ok, children = pcall(function()
			return instance:GetChildren()
		end)
		if ok then
			for _, child in ipairs(children) do
				if shouldSave(child) then
					kids[#kids + 1] = child
					collect(child)
				end
			end
		end
		processed = processed + 1
		if processed % 400 == 0 then
			report("Saving: collecting instances... " .. counter)
			yieldNow()
		end
	end

	local roots = {}
	if isGame then
		for _, child in ipairs(game:GetChildren()) do
			local ok, className = pcall(function()
				return child.ClassName
			end)
			if ok and (defaultServices[className] or (options.SavePlayers and className == "Players")) then
				roots[#roots + 1] = child
			end
		end
	else
		roots[1] = root
	end
	for _, extra in ipairs(options.ExtraInstances or {}) do
		if typeof(extra) == "Instance" then
			roots[#roots + 1] = extra
		end
	end
	for _, rootInstance in ipairs(roots) do
		collect(rootInstance)
	end
	report("Saving: collected " .. counter .. " instances")

	local buffer = {}
	local bufferSize = 0
	local started = false
	local function flush()
		local text = table.concat(buffer)
		buffer = {}
		bufferSize = 0
		if not started then
			writefile(filePath, text)
			started = true
		else
			appendfile(filePath, text)
		end
	end
	local function push(text)
		buffer[#buffer + 1] = text
		bufferSize = bufferSize + #text
		if appendfile and bufferSize > 2097152 then
			flush()
		end
	end

	local function getSource(instance)
		if not decompileEnabled or type(decompile) ~= "function" then
			return "-- Source not saved (decompile disabled or unavailable)"
		end
		scriptsDone = scriptsDone + 1
		report("Saving: decompiling scripts... " .. scriptsDone .. "  (" .. tostring(instance.Name) .. ")")
		local finished = false
		local result
		task.spawn(function()
			local ok, value = pcall(decompile, instance)
			result = ok and value or ("-- Decompile failed: " .. tostring(value))
			finished = true
		end)
		local startTime = os.clock()
		while not finished and os.clock() - startTime < decompileTimeout do
			task.wait()
		end
		if not finished then
			return "-- Decompile timed out"
		end
		return tostring(result or "")
	end

	local written = 0
	local function writeInstance(instance)
		local className = instance.ClassName
		push('<Item class="' .. esc(className) .. '" referent="' .. context.refs[instance] .. '"><Properties>')
		local isScript = false
		pcall(function()
			isScript = instance:IsA("LuaSourceContainer")
		end)
		for _, prop in ipairs(getProps(className)) do
			local readName, typeCode, xmlName = prop[1], prop[2], prop[3]
			local serializer = ser[typeCode]
			if serializer then
				local ok, value
				if typeCode == "ps" and readName == "Source" and isScript then
					ok, value = true, getSource(instance)
				else
					ok, value = readProperty(instance, readName)
				end
				if ok and (value ~= nil or typeCode == "r" or typeCode == "pp") then
					local built, xml = pcall(serializer, esc(xmlName), value, context)
					if built and xml then
						push(xml)
					end
				end
			end
		end
		local tagsOk, tags = pcall(function()
			return CollectionService:GetTags(instance)
		end)
		if tagsOk and tags and #tags > 0 then
			push('<BinaryString name="Tags">' .. base64(table.concat(tags, "\0")) .. "</BinaryString>")
		end
		push("</Properties>")
		for _, child in ipairs(context.kids[instance] or {}) do
			writeInstance(child)
		end
		push("</Item>")
		written = written + 1
		if written % 25 == 0 then
			report(string.format("Saving: writing %d/%d (%d%%)", written, counter, math.floor(written / math.max(counter, 1) * 100)))
		end
		if written % 400 == 0 then
			yieldNow()
		end
	end

	push('<roblox xmlns:xmime="http://www.w3.org/2005/05/xmlmime" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="http://www.roblox.com/roblox.xsd" version="4">')
	push('<Meta name="ExplicitAutoJoints">true</Meta>')
	for _, rootInstance in ipairs(roots) do
		writeInstance(rootInstance)
	end
	push("</roblox>")
	flush()
	report("Saved " .. written .. " instances to " .. filePath, true)
	warn("[SaveInstance] Saved " .. written .. " instances to " .. filePath)
	return filePath
end

return saveInstance

end)()

local function forcedXml(first, filename, extra)
    local options = {}
    if typeof(first) == "Instance" then
        options.Object = first
    elseif type(first) == "table" then
        for key, value in pairs(first) do
            options[key] = value
        end
    end
    if type(filename) == "string" then
        options.FilePath = filename
    end
    if type(extra) == "table" then
        for key, value in pairs(extra) do
            options[key] = value
        end
    end
    options.Binary = false
    options.XML = true
    if options.FilePath then
        options.FilePath = tostring(options.FilePath)
            :gsub("%.txt$", "")
            :gsub("%.rbxlx?$", "")
            :gsub("%.rbxm$", "")
            :gsub("%.rbxmx$", "")
    end
    local ok, result = pcall(ownSaveInstance, options)
    if ok then
        return result
    end
    status("Save failed: " .. tostring(result), true)
    notify("Own SaveInstance failed: " .. tostring(result))
    if nativeSave then
        notify("Trying the executor's native saveinstance...")
        local nativeOk, nativeResult = pcall(nativeSave, options)
        if nativeOk then
            return nativeResult
        end
        notify("Native saveinstance failed: " .. tostring(nativeResult))
    end
end

getgenv().saveinstance = forcedXml

local dexSource = [=[

local selection
local nodes = {}

local oldgame = game
local game = workspace.Parent

cloneref = cloneref or function(ref)
	if not getreg then return ref end
	
	local InstanceList
	
	local a = Instance.new("Part")
	for _, c in pairs(getreg()) do
		if type(c) == "table" and #c then
			if rawget(c, "__mode") == "kvs" then
				for d, e in pairs(c) do
					if e == a then
						InstanceList = c
						break
					end
				end
			end
		end
	end
	local f = {}
	function f.invalidate(g)
		if not InstanceList then
			return
		end
		for b, c in pairs(InstanceList) do
			if c == g then
				InstanceList[b] = nil
				return g
			end
		end
	end
	return f.invalidate
end
