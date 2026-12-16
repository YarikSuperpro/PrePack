--!strict
--!optimize 2
--!native
--[[
Copyright 2026 Yarik_superpro

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
	You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
	See the License for the specific language governing permissions and
		limitations under the License.
]]


local temp = game:GetService("RunService")::RunService
if temp:IsRunning() then return end
local SavedPrePackAPI:any=plugin:GetSetting("YS_PrePack_API")
local PreRender = temp.PreRender::RBXScriptSignal
local EncodingService = game:GetService("EncodingService")::EncodingService
local HttpService = game:GetService("HttpService")::HttpService
local Selection = game:GetService("Selection")::Selection
local StudioService = game:GetService("StudioService")::StudioService

local Selection__Set = Selection.Set::(Selection,{Instance})->()

local CompressBuffer = EncodingService.CompressBuffer::(EncodingService,input: buffer, algorithm: Enum.CompressionAlgorithm, compressionLevel: number?)->buffer
local DecompressBuffer = EncodingService.DecompressBuffer::(EncodingService,input: buffer, algorithm: Enum.CompressionAlgorithm)->buffer
local Base64Decode = EncodingService.Base64Decode::(EncodingService,input: buffer)->buffer
local Base64Encode = EncodingService.Base64Encode::(EncodingService,input: buffer)->buffer

local JSONDecode = HttpService.JSONDecode::(HttpService,input:string)->any
local JSONEncode = HttpService.JSONEncode::(HttpService,input:any)->string

local PromptSaveSelectionAsync = plugin.PromptSaveSelectionAsync::(Plugin,suggestedFileName:string)->boolean
local PromptImportFileAsync = StudioService.PromptImportFileAsync::(StudioService,fileTypeFilter:{string}?)->File?




local GetPropertyChangedSignal = game.GetPropertyChangedSignal::(ins:Instance,property: string)->RBXScriptSignal

local ScriptEditorService = game:GetService("ScriptEditorService")::ScriptEditorService
local UpdateSourceAsync = ScriptEditorService.UpdateSourceAsync::(ScriptEditorService,script:LuaSourceContainer,callback:(source:string?)->string)->()
local Destroy = game.Destroy::(Instance)->()

local CacheArray:{any} = {}
CacheArray[1] = UDim2.fromScale(0.25,0.5);
CacheArray[2] = Vector2.new(50,50);
CacheArray[3] = UDim2.new(0.5,0,0,50);
CacheArray[4] = Vector2.new(1,0.5);
CacheArray[5] = UDim2.fromOffset(50,50);
CacheArray[6] = UDim2.fromScale(0,0);
CacheArray[7] = UDim2.fromScale(1,1);
CacheArray[8] = {"lua";"luau";"txt";"json";"yspr";"ysbl";"yspc"};
CacheArray[9] = UDim2.fromScale(0.5,0.5);
CacheArray[10] = function(file:File):string
	local func = file.GetBinaryContents::(File)->string
	CacheArray[10] = func
	return func(file)
end;
CacheArray[12] = ScriptEditorService.FindScriptDocument::(ScriptEditorService,script:LuaSourceContainer)->ScriptDocument
CacheArray[13] = function(documet:ScriptDocument,cursorLine:number, cursorCharacter:number, anchorLine:number?, anchorCharacter:number?):()
	local func = documet.ForceSetSelectionAsync::(documet:ScriptDocument,cursorLine:number, cursorCharacter:number, anchorLine:number?, anchorCharacter:number?)->()
	CacheArray[13] = func
	func(documet,cursorLine,cursorCharacter,anchorLine,anchorCharacter)
end
CacheArray[14]=function():string
	return "--Please paste the code save below:\n"
end
CacheArray[15] = function():string
	return "--Please paste the binary layout save below:\n"
end
CacheArray[16] = function():string
	return "--Please paste the the save below:\n"
end
CacheArray[17] = UDim2.fromScale(0.5,1)
CacheArray[18] = UDim2.fromOffset(0,10)
CacheArray[19] = UDim2.fromOffset(0,115)
CacheArray[20] = UDim.new(0.25,0)
CacheArray[21] = UDim2.fromOffset(0,60)
CacheArray[22] = UDim2.fromOffset(14,14)
CacheArray[23] = UDim2.fromOffset(10,60)
CacheArray[24] = UDim2.fromOffset(0,90)
CacheArray[25] = UDim2.fromOffset(8,8)
CacheArray[26] = UDim2.fromOffset(25,50)
CacheArray[27] = UDim2.fromScale(0.7,0.544)
CacheArray[28] = UDim2.fromScale(0.5,0)
CacheArray[29] = UDim2.fromScale(1,0.7)
CacheArray[30] = UDim2.fromScale(0.1,1)
CacheArray[31] = UDim2.fromScale(0.75,1)
CacheArray[32] = UDim2.fromScale(0.75,0)
CacheArray[33] = UDim2.fromScale(0.2,1)
CacheArray[34] = UDim2.fromScale(0.4,1)
CacheArray[35] = UDim2.fromScale(0.1,0.8)
CacheArray[36] = UDim2.fromScale(0.3,1)
CacheArray[37] = UDim2.fromScale(1,0.25)
CacheArray[38] = UDim2.fromScale(1,0.35)
CacheArray[39] = UDim2.fromScale(0.19,0.344)
CacheArray[40] = UDim2.fromScale(0.1,0.966)
CacheArray[41] = UDim2.fromScale(0.25,0.966)
CacheArray[42] = UDim2.fromScale(0.1,0.344)
CacheArray[43] = UDim2.fromScale(0.75,0.966)
CacheArray[44] = UDim2.new(1,-50,0,50)
CacheArray[45] = UDim2.new(1,0,1,-115)
CacheArray[46] = UDim2.new(1,0,0,30)
CacheArray[47] = UDim2.new(1,-14,0,60)
CacheArray[48] = UDim2.new(1,0,0,115)
CacheArray[49] = UDim2.new(1,0,0,129)
CacheArray[50] = UDim2.new(0,14,1,-143)
CacheArray[51] = UDim2.new(1,0,0,25)
CacheArray[52] = UDim2.new(1,0,0,55)
CacheArray[53] = UDim2.new(0,16,1,0)
CacheArray[54] = UDim2.new(1,-14,0,50)
CacheArray[55] = UDim2.new(1,-16,1,-16)
CacheArray[56] = UDim2.new(1,-8,0.5,0)
CacheArray[57] = UDim2.new(0.9,-24,1,-16)
CacheArray[58] = UDim2.new(0.4,0,0.3,-120)
CacheArray[59] = UDim2.new(0.167,0,0,25)
CacheArray[60] = UDim2.new(0.167,-6,0,25)
CacheArray[61] = UDim2.new(0.333,25,0,50)
CacheArray[62] = UDim2.new(0.167,-25,0,25)
CacheArray[63] = UDim2.new(0.5,0,0,45)
CacheArray[64] = UDim2.new(0.14,0,1,-90)
CacheArray[65] = UDim2.new(1,-66,0.966,0)
CacheArray[66] = UDim2.new(1,-10,0.966,0)
CacheArray[67] = UDim2.new(0.25,25,1,-15)
CacheArray[68] = UDim2.new(0.833,0,0,50)
CacheArray[69] = UDim2.new(1,0,0,50)
CacheArray[70] = UDim2.new(0.25,0,0,50)
CacheArray[71] = UDim2.new(0.75,0,0,50)
CacheArray[72] = UDim2.new(0.25,-25,0,25)
CacheArray[73] = UDim2.new(0.25,0,0,25)
CacheArray[74] = UDim2.new(0.065,0,1,-90)
CacheArray[75] = UDim2.new(0.2,0,0,25)
CacheArray[76] = UDim2.new(0.065,0,1,-115)
CacheArray[77] = UDim2.fromScale(0.75,0.5)

local Vector2_Half = Vector2.new(0.5,0.5)
local Vector2_Half_Zero = Vector2.new(0.5,0)
local Vector2_Half_One = Vector2.new(0.5,1)

local Color3_Blue = Color3.new(0.2,0.373,1)--Color3_Blue
--Color3_Blue_Enter
local Color3_Blue_Click:Color3 = Color3.new(0.0588235, 0.109804, 0.290196)

local Font_ = Font.new("rbxasset://fonts/families/SourceSansPro.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal)
local Color3_White = Color3.new(1,1,1)
local Color3_Black = Color3.new(0,0,0)
local Color3_Red = Color3.new(1,0,0)

local StudioSettings = ((settings::any)()).Studio::any
temp = StudioSettings.ThemeChanged::RBXScriptSignal

local Connect = temp.Connect::(signal:RBXScriptSignal,func:any)->RBXScriptConnection
local Once = temp.Once::(signal:RBXScriptSignal,func:any)->RBXScriptConnection

--Color3_Green_Enter
--Color3_Green_Click
--local null_function = function():()end




local Widget = plugin:CreateDockWidgetPluginGuiAsync("PrePack_YS",DockWidgetPluginGuiInfo.new(
	Enum.InitialDockState.Float,false,false,450,450,120,120
	))
Widget.ZIndexBehavior = Enum.ZIndexBehavior.Sibling


CacheArray[11] = task.delay(15,function():()
	warn("[PrePack]: Has been yielding for 15+ seconds, possible infinite yield in one of the custom modules. Would you like to reset data?")
	local OutlineColor = Color3.new(0.275,0.498,0.698)
	local SequenceColor_Cache = ColorSequence.new(Color3.new(0.847,0.91,0.984),Color3.new(0.616,0.788,0.957))

	local ErrorFrame = Instance.new("Frame") do
		ErrorFrame.BackgroundColor3 = Color3_White
		ErrorFrame.BorderSizePixel = 0
		ErrorFrame.Size = CacheArray[7]
	end
	--[Children] {
	local ErrorImage = Instance.new("ImageLabel") do
		ErrorImage.AnchorPoint = Vector2_Half
		ErrorImage.BackgroundTransparency = 1
		ErrorImage.Image = "rbxassetid://101266206703626"
		ErrorImage.Position = CacheArray[9]
		ErrorImage.Size = CacheArray[9]
		ErrorImage.ZIndex = 2
		ErrorImage.Parent = ErrorFrame
	end
	Instance.new("UIAspectRatioConstraint",ErrorImage)
	local ResetButton = Instance.new("TextButton") do
		ResetButton.AnchorPoint = Vector2.new(0.5,1)
		ResetButton.BackgroundColor3 = Color3_White
		ResetButton.BorderSizePixel = 0
		ResetButton.FontFace = Font_
		ResetButton.Position = UDim2.new(0.5,0,1,-10)
		ResetButton.Size = UDim2.fromScale(0.2,0.2)
		ResetButton.Text = "Reset"
		ResetButton.TextColor3 = OutlineColor
		ResetButton.TextScaled = true
		ResetButton.ZIndex = 2
		ResetButton.Parent = ErrorFrame
	end
	--[Children] {
	local UIGradient = Instance.new("UIGradient") do
		UIGradient.Color = SequenceColor_Cache
		UIGradient.Rotation = -90
		UIGradient.Parent = ResetButton
	end
	local UICorner = Instance.new("UICorner") do
		UICorner.CornerRadius = UDim.new(0.2,0)
		UICorner.Parent = ResetButton
	end
	local UIStroke = Instance.new("UIStroke") do
		UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		UIStroke.Color = OutlineColor
		UIStroke.Thickness = 5
		UIStroke.Parent = ResetButton
	end
	--}
	local UIGradient_1 = Instance.new("UIGradient") do
		UIGradient_1.Color = SequenceColor_Cache
		UIGradient_1.Rotation = 90
		UIGradient_1.Parent = ErrorFrame
	end
	local TextLabel = Instance.new("TextLabel") do
		TextLabel.AnchorPoint = Vector2_Half_Zero
		TextLabel.BackgroundTransparency = 1
		TextLabel.FontFace = Font_
		TextLabel.Position = UDim2.new(0.5,0,0,15)
		TextLabel.Size = UDim2.fromScale(1,0.2)
		TextLabel.Text = "Would you like to reset data?"
		TextLabel.TextColor3 = OutlineColor
		TextLabel.TextScaled = true
		TextLabel.ZIndex = 2
		TextLabel.Parent = ErrorFrame
	end
	--}
	local CancelButton = Instance.new("ImageButton") do
		CancelButton.AnchorPoint = Vector2.xAxis
		CancelButton.BackgroundTransparency = 1
		CancelButton.Position = UDim2.fromScale(1,0)
		CancelButton.Size = CacheArray[5]
		CancelButton.Image = "rbxassetid://90311334043956"
		CancelButton.ZIndex = 2
		CancelButton.Parent = ErrorFrame
	end
	Once(CancelButton.MouseButton1Click,function():()
		Destroy(ErrorFrame)
	end)

	Once(ResetButton.MouseButton1Click,function():()
		Destroy(ErrorFrame)
		local x = Instance.new("ImageLabel") do
			x.Size = CacheArray[7]
			x.Image = "rbxassetid://90311334043956"
			x.BackgroundTransparency = 1
			x.ZIndex = -11
			x.Parent = Widget
		end
		plugin:SetSetting("YS_PrePack",nil)
		warn("[PrePack]: Restart required.")
	end)

	ErrorFrame.Parent = Widget
end)



local UserName:string|number = StudioService:GetUserId()::number

if UserName==0 then UserName="Unknown" else
	local Players = game:GetService("Players")::Players
	local GetNameFromUserIdAsync = Players.GetNameFromUserIdAsync::(userId:number)->string
	local try,ret = (pcall::any)(GetNameFromUserIdAsync,Players,UserName::number)
	if not try then UserName="Failed to load" else UserName=ret end
end


do
	local PluginButton = plugin:CreateToolbar("PrePack"):CreateButton("PrePack_Open_YS","Open UI","rbxassetid://74005333806908","PrePack")
	PluginButton.ClickableWhenViewportHidden = true
	Connect(PluginButton.Click,function():()
		Widget.Enabled = not Widget.Enabled
	end)
end

local StudioTheme = StudioSettings.Theme::StudioTheme
local GetColor = StudioTheme.GetColor::(StudioTheme,styleguideitem: Enum.StudioStyleGuideColor, modifier: Enum.StudioStyleGuideModifier?)-> Color3
local BrightText = GetColor(StudioTheme,Enum.StudioStyleGuideColor.BrightText)
local StrokeColor = GetColor(StudioTheme,Enum.StudioStyleGuideColor.Mid)
local SelectionColor = GetColor(StudioTheme,Enum.StudioStyleGuideColor.ScriptSelectionBackground)
local TabColor = GetColor(StudioTheme,Enum.StudioStyleGuideColor.Tab)
local ButtonColor = GetColor(StudioTheme,Enum.StudioStyleGuideColor.Button)
local ScrollBarBackgroundColor = GetColor(StudioTheme,Enum.StudioStyleGuideColor.ScrollBarBackground)
local ScrollBarColor = GetColor(StudioTheme,Enum.StudioStyleGuideColor.ScrollBar)
local ScrollBarColor_Hover = GetColor(StudioTheme,Enum.StudioStyleGuideColor.ScrollBar,Enum.StudioStyleGuideModifier.Hover)
local InputFieldBackground = GetColor(StudioTheme,Enum.StudioStyleGuideColor.InputFieldBackground)
local InputFieldBorder = GetColor(StudioTheme,Enum.StudioStyleGuideColor.InputFieldBorder)
local DimmedText = GetColor(StudioTheme,Enum.StudioStyleGuideColor.DimmedText)


local Array_ScrollBarColor = {}::{GuiObject}
local Array_Tab = {}::{GuiObject}
local Array_ScrollingFrame = {}::{ScrollingFrame|Frame|ImageButton}
local Array_Stroke = {}::{UIStroke}
local Array_BrightText = {}::{TextBox|TextLabel|TextButton}
local Array_Bright_Image = {}::{ImageButton|ImageLabel}
local Array_ColorFrame = {}::{GuiObject}
local Array_ColorStroke = {}::{UIStroke}
--local Array_MainBackground = {}::{GuiObject}
local Array_InputField = {}::{GuiObject}
local Array_FieldBorder = {}::{GuiObject}
local Array_ScrollBarBackgroundColor = table.create(3)::{GuiObject}

local Selected_Color_Window:ImageButton?
local Selected_Color_Window_BinaryLayout:ImageButton?
local SelectedBinaryField_Window:ImageButton?=nil

type JSON_BinaryLayout = {
	[number]:{Key:string,DataType:string;DefaultValue:string}
}
type JSON_Code = {[string]:string}
type ExportJSON = {
	Code:JSON_Code;
	BinaryLayout:{[string]:JSON_BinaryLayout};
	DataTypesSource:string;
	AssemblersSource:string;
	Assembler_Key:string;
	Emitters:string;
	Emitter_Key:string;
	ByteConsumption_Source:string;
	Slider:number;
	AutoSaveDelay:number;
	AUTOSAVE:boolean;
	SoundVolume:number;
	VolumeEnabled:boolean;
	Icons:boolean;
}

local ScaleSlider = Instance.new("ImageButton") do
	ScaleSlider.AutoButtonColor = false
	ScaleSlider.AnchorPoint = Vector2_Half
	ScaleSlider.BackgroundColor3 = StrokeColor
	ScaleSlider.BorderSizePixel = 0
	ScaleSlider.ImageTransparency = 1
	ScaleSlider.Size = UDim2.new(0,12,1,0)
	ScaleSlider.ZIndex = 5
end

-- The editor keeps its usable layout; small dock widgets scroll in both axes.
local ContentViewport = Instance.new("ScrollingFrame")
ContentViewport.Name = "EditorViewport"
ContentViewport.BackgroundTransparency = 1
ContentViewport.BorderSizePixel = 0
ContentViewport.Size = UDim2.fromScale(1,1)
ContentViewport.CanvasSize = UDim2.fromOffset(700,500)
ContentViewport.ScrollingDirection = Enum.ScrollingDirection.XY
ContentViewport.ElasticBehavior = Enum.ElasticBehavior.Never
ContentViewport.ScrollBarThickness = 6
ContentViewport.ScrollBarImageColor3 = ScrollBarColor
ContentViewport.ZIndex = -10
ContentViewport.Parent = Widget

local Main = Instance.new("Frame") do
	Main.BackgroundColor3 = GetColor(StudioTheme,Enum.StudioStyleGuideColor.MainBackground)
	Main.BorderSizePixel = 0
	Main.Size = CacheArray[7]
	Main.ZIndex = -10
end


local ThemeChanged_Connection = Connect(temp,function():()
	local StudioTheme = StudioSettings.Theme::StudioTheme
	--local MainBackground = GetColor(StudioTheme,Enum.StudioStyleGuideColor.MainBackground)
	local _SelectionColor = GetColor(StudioTheme,Enum.StudioStyleGuideColor.ScriptSelectionBackground)
	local ButtonColor = GetColor(StudioTheme,Enum.StudioStyleGuideColor.Button)
	local ScrollBarBackgroundColor = GetColor(StudioTheme,Enum.StudioStyleGuideColor.ScrollBarBackground)
	local ScrollBarColor = GetColor(StudioTheme,Enum.StudioStyleGuideColor.ScrollBar)
	local InputFieldBackground = GetColor(StudioTheme,Enum.StudioStyleGuideColor.InputFieldBackground)
	local InputFieldBorder = GetColor(StudioTheme,Enum.StudioStyleGuideColor.InputFieldBorder)
	DimmedText = GetColor(StudioTheme,Enum.StudioStyleGuideColor.DimmedText)
	ScrollBarColor_Hover = GetColor(StudioTheme,Enum.StudioStyleGuideColor.ScrollBar,Enum.StudioStyleGuideModifier.Hover)

	SelectionColor=_SelectionColor

	local _TabColor = GetColor(StudioTheme,Enum.StudioStyleGuideColor.Tab)
	TabColor=_TabColor
	Main.BackgroundColor3 = GetColor(StudioTheme,Enum.StudioStyleGuideColor.MainBackground)

	for i,v in Array_ScrollBarBackgroundColor do
		v.BackgroundColor3 = ScrollBarBackgroundColor
	end
	for i,v in Array_ScrollBarColor do
		v.BackgroundColor3 = ScrollBarColor
	end
	for i,v in Array_Tab do
		v.BackgroundColor3 = _TabColor
	end
	local Selected_Color_Window = Selected_Color_Window
	if Selected_Color_Window then
		Selected_Color_Window.BackgroundColor3 = _SelectionColor
	end
	Selected_Color_Window = Selected_Color_Window_BinaryLayout
	if Selected_Color_Window then
		Selected_Color_Window.BackgroundColor3 = _SelectionColor
	end
	Selected_Color_Window = SelectedBinaryField_Window
	if Selected_Color_Window then
		Selected_Color_Window.BackgroundColor3 = _SelectionColor
	end


	local _BrightText = GetColor(StudioTheme,Enum.StudioStyleGuideColor.BrightText)
	BrightText=_BrightText
	for i,v in Array_BrightText do
		v.TextColor3 = _BrightText
	end
	for i,v in Array_ColorFrame do
		v.BackgroundColor3 = _BrightText
	end
	for i,v in Array_ColorStroke do
		v.Color = _BrightText
	end
	for i,v in Array_Bright_Image do
		v.ImageColor3 = _BrightText
	end
	local StrokeColor = GetColor(StudioTheme,Enum.StudioStyleGuideColor.Mid)
	ScaleSlider.BackgroundColor3 = StrokeColor
	for i,v in Array_Stroke do
		v.Color = StrokeColor
	end
	for i,v in Array_ScrollingFrame do
		v.BorderColor3 = StrokeColor
	end
	for i,v in Array_InputField do
		v.BackgroundColor3 = InputFieldBackground
	end
	for i,v in Array_FieldBorder do
		v.BorderColor3 = InputFieldBorder
	end
end)

local Disconnect = ThemeChanged_Connection.Disconnect::(RBXScriptConnection)->()

local ScriptFailLoad_Connection = Connect((game:GetService("ScriptContext")).Error,function(message:string,stackTrace:string,script1:LuaSourceContainer):()
	if script1~=script then return end
	warn("[PrePack]: Data integrity compromised. Would you like to reset data?")
	local OutlineColor = Color3.new(0.275,0.498,0.698)
	local SequenceColor_Cache = ColorSequence.new(Color3.new(0.847,0.91,0.984),Color3.new(0.616,0.788,0.957))

	local ErrorFrame = Instance.new("Frame") do
		ErrorFrame.BackgroundColor3 = Color3_White
		ErrorFrame.BorderSizePixel = 0
		ErrorFrame.Size = CacheArray[7]
	end
	--[Children] {
	local ErrorImage = Instance.new("ImageLabel") do
		ErrorImage.AnchorPoint = Vector2_Half
		ErrorImage.BackgroundTransparency = 1
		ErrorImage.Image = "rbxassetid://101266206703626"
		ErrorImage.Position = CacheArray[9]
		ErrorImage.Size = CacheArray[9]
		ErrorImage.ZIndex = 2
		ErrorImage.Parent = ErrorFrame
	end
	Instance.new("UIAspectRatioConstraint",ErrorImage)
	local ResetButton = Instance.new("TextButton") do
		ResetButton.AnchorPoint = Vector2.new(0.5,1)
		ResetButton.BackgroundColor3 = Color3_White
		ResetButton.BorderSizePixel = 0
		ResetButton.FontFace = Font_
		ResetButton.Position = UDim2.new(0.5,0,1,-10)
		ResetButton.Size = UDim2.fromScale(0.2,0.2)
		ResetButton.Text = "Reset"
		ResetButton.TextColor3 = OutlineColor
		ResetButton.TextScaled = true
		ResetButton.ZIndex = 2
		ResetButton.Parent = ErrorFrame
	end
	--[Children] {
	local UIGradient = Instance.new("UIGradient") do
		UIGradient.Color = SequenceColor_Cache
		UIGradient.Rotation = -90
		UIGradient.Parent = ResetButton
	end
	local UICorner = Instance.new("UICorner") do
		UICorner.CornerRadius = UDim.new(0.2,0)
		UICorner.Parent = ResetButton
	end
	local UIStroke = Instance.new("UIStroke") do
		UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		UIStroke.Color = OutlineColor
		UIStroke.Thickness = 5
		UIStroke.Parent = ResetButton
	end
	--}
	local UIGradient_1 = Instance.new("UIGradient") do
		UIGradient_1.Color = SequenceColor_Cache
		UIGradient_1.Rotation = 90
		UIGradient_1.Parent = ErrorFrame
	end
	local TextLabel = Instance.new("TextLabel") do
		TextLabel.AnchorPoint = Vector2_Half_Zero
		TextLabel.BackgroundTransparency = 1
		TextLabel.FontFace = Font_
		TextLabel.Position = UDim2.new(0.5,0,0,15)
		TextLabel.Size = UDim2.fromScale(1,0.2)
		TextLabel.Text = "Would you like to reset data?"
		TextLabel.TextColor3 = OutlineColor
		TextLabel.TextScaled = true
		TextLabel.ZIndex = 2
		TextLabel.Parent = ErrorFrame
	end
	--}
	local CancelButton = Instance.new("ImageButton") do
		CancelButton.AnchorPoint = Vector2.xAxis
		CancelButton.BackgroundTransparency = 1
		CancelButton.Position = UDim2.fromScale(1,0)
		CancelButton.Size = CacheArray[5]
		CancelButton.Image = "rbxassetid://90311334043956"
		CancelButton.ZIndex = 2
		CancelButton.Parent = ErrorFrame
	end
	Once(CancelButton.MouseButton1Click,function():()
		Destroy(ErrorFrame)
	end)

	Once(ResetButton.MouseButton1Click,function():()
		Destroy(ErrorFrame)
		local x = Instance.new("ImageLabel") do
			x.Size = CacheArray[7]
			x.Image = "rbxassetid://90311334043956"
			x.BackgroundTransparency = 1
			x.ZIndex = -11
			x.Parent = Widget
		end
		plugin:SetSetting("YS_PrePack",nil)
		warn("[PrePack]: Restart required.")
	end)

	ErrorFrame.Parent = Widget
end)


local Icons_List = {}::{ImageLabel}

Widget.Title = "PrePack UI"






--{} is a comment of bytes while [] is an actual byte sequence
--{Custom datatype callbacks}[U32][String]
--{Code saves: number of them: Name lengh, string; Code lengh, string}[U16][U8][String][U32][String]
--{Binary Layout: number of them:  Name lengh,string;number of Keys: Key lengh,string; Datatype: lengh,string; Default Value: lengh,string}[U16][U8][String][U8][String][U8][U8][String][U8][String]
--{Assembler Source}[U32][String]
--{Current Assembler Key}[U8][String]
--{Emitter Source}[U32][String]
--{Current Emitter Key}[U8][String]
--{ByteCode consumption Source}[U32][String]
--{Last byte #4: Code/BinaryLayout vs Editor bar}[U8]
--{Last byte #3: Auto Save Delay (minutes)}[U8]
--{Last byte #2: Volume}[U8]
--{Last byte #1: bitpack AutoSave?Icons?Volume Enabled?}[U8]
temp = plugin:GetSetting("YS_PrePack")
local PluginData:buffer

if temp then
	PluginData = buffer.fromstring(temp)
	PluginData = Base64Decode(EncodingService,PluginData)
	PluginData = DecompressBuffer(EncodingService,PluginData,Enum.CompressionAlgorithm.Zstd)
else
	-- Source lengths are byte counts, computed when defaults are built.
	local chunks:{string} = {}
	local function WriteNumber(value:number, size:number):()
		local data = buffer.create(size)
		if size==4 then buffer.writeu32(data,0,value)
		elseif size==2 then buffer.writeu16(data,0,value)
		else buffer.writeu8(data,0,value) end
		table.insert(chunks,buffer.tostring(data))
	end
	local function WriteString(value:string, size:number):()
		WriteNumber(#value,size)
		table.insert(chunks,value)
	end
	WriteString([====[--[[
Custom datatype callback contract:

function(data:any, default:string, buff:buffer, pos:number, rep:number, old:string?):buffer

Arguments:
	data    -> initial value (can be nil)
	default -> raw string from "Default Value" UI field (parse however you want, e.g. tonumber)
	buff    -> target buffer (use only if you need manual control over writing)
	pos     -> write offset (byte index)
	rep     -> number of consecutive values handled in this call
	old     -> Previous Datatype

Return:
	buffer -> REQUIRED; primary output and will be merged into buff at pos

Notes:
	- returning buffer.create(0) is valid and results in no write (silent return)
	- buff exists for advanced/manual control; primary path is returning a buffer (example would be bitpack)
Declaration:
	Array with 3 fields:
		 [1] = DataType callback function
		 [2] = Byte Consumption string
		 [3] = Binary Layout (? button hint)
]]
local null = buffer.create(0)
return {
	["test"] = {
		function(data:any,default:string,buff:buffer,pos:number,rep:number,old:string?):buffer
			return null
		end
	,"0",""}
}]====],4)
	WriteNumber(1,2)
	WriteString("Test",1)
	WriteString([====[--Example code:
return {
	{
		Name = "Skibidi";
		Age = 67
	}
}]====],4)
	WriteNumber(1,2)
	WriteString("List",1)
	WriteNumber(2,1)
	WriteString("Name",1)
	WriteString("U8 String",1)
	WriteString("",1)
	WriteString("Age",1)
	WriteString("U8",1)
	WriteString("",1)
	WriteString([====[--[[
Assembler contract:

function(Data:{[number]:any}, Layout:Layout, Datatypes_Func_List:{[string]:(...any)->buffer}): (buffer, number)

Purpose:
	Executes the compilation pipeline by transforming structured input data into a binary buffer.
	The assembler drives datatype handlers and controls write order, memory, and sequencing.

Arguments:
	Data   -> array of entries; each entry is a table of key-value pairs
	Layout -> array of buffers describing structure; each buffer encodes:
	           [U8][String] (Key)
	           [U8][String] (Datatype)
	           [String]     (Default Value)
	Datatypes_Func_List -> dictionary mapping datatype keys to handler functions

Behavior:
	- Iterates over each entry in Data (outer loop)
	- For each entry, iterates Layout in order (inner loop)
	- For every layout field:
		 reads Key, Datatype, Default Value from Layout buffer
		 Indexes value from Data using Key
		 looks up datatype handler from Datatypes_Func_List
		 tracks repetition (rep) of consecutive identical datatypes
		 calls datatype handler with:
			(data, default, buff, pos, rep, previousDatatype)

Datatype Handling:
	- DataType callback handler MUST return a buffer
	- Missing datatype falls back to null handler
	- Default Value is always passed as raw string

Buffer Management:
	- Maintains EntryPtr as write offset
	- Appends returned buffers sequentially
	- Automatically resizes output buffer when needed
	- Uses buffer.copy for efficient writes

State Tracking:
	EntryPtr           -> current write position
	rep                -> count of consecutive identical datatypes
	PreviousDataType   -> last datatype key processed

Return:
	buffer -> final assembled binary data
	number -> total bytes written (EntryPtr)

Notes:
	- Layout strictly defines output structure
	- Assembler does not interpret data, only manages memory; all encoding logic is DataType callbacks
]]

local null_buffer = buffer.create(0)
local null_buffer_func = function():buffer
	return null_buffer
end

type Layout = {[number]:buffer}

local Assemblers:{[string]:(Data:{[number]:any},Layout:Layout,Datatypes_Func_List:{[string]:(...any)->buffer})->(buffer,number)} = {
	["Test"] = function(Data:{[number]:any},Layout:Layout,Datatypes_Func_List:{[string]:(...any)->buffer}):(buffer,number)
		local null_buffer_func = null_buffer_func
		local len = 5000
		local EntryPtr = 0
		local buff = buffer.create(len)
		for _,Struct_Data in Data do
			local PreviousDataType:string?=nil
			local rep:number = 0
			for i,Buffer_Data in Layout do
				local a = buffer.readu8(Buffer_Data, 0)
				local DataIndexed = Struct_Data[buffer.readstring(Buffer_Data, 1, a)]::any
				local b = buffer.readu8(Buffer_Data, a + 1)
				local off = a + 2
				local DataType_Key = buffer.readstring(Buffer_Data, off, b)
				if PreviousDataType==DataType_Key then
					rep+=1
				else
					rep=0
				end
				local DataType = Datatypes_Func_List[DataType_Key]
				if not DataType then
					warn("[PrePack]: Assembler: DataType does not exist! Treating it as null...",DataType_Key)
					DataType = null_buffer_func
				end
				local off2 = off + b
				local DefaultValue = buffer.readstring(Buffer_Data, off2, buffer.len(Buffer_Data) - off2)
				--(data:any,default:string?,buff:buffer?,pos:number?,rep:number?,old:string?)->buffer

				local ret = DataType(DataIndexed,DefaultValue,buff,EntryPtr,rep,PreviousDataType)
				local ret_len = buffer.len(ret)
				local jump = EntryPtr+ret_len
				if jump>=len then
					local new_len = math.max(len+len, jump)
					local new_buff = buffer.create(new_len)
					buffer.copy(new_buff,0,buff,0,EntryPtr)
					buff = new_buff
					len = new_len
				end
				buffer.copy(buff,EntryPtr,ret,0)
				EntryPtr=jump
				PreviousDataType=DataType_Key
			end
		end

		return buff,EntryPtr
	end;
}
return Assemblers]====],4)
	WriteString("Integrated",1)
	WriteString([====[--[[
Emitter contract:

function(buff:buffer, len:number): string

Purpose:
	Transforms assembled binary data into a final output format.
	Emitters define how the raw buffer is represented externally (code, text, etc).

Arguments:
	buff -> source buffer containing assembled binary data
	len  -> number of valid bytes in buffer (write boundary)

Behavior:
	- Reads buffer sequentially from 0 to len
	- Converts binary data into a chosen representation
	- Produces a string output (typically Luau source or encoded text)
	- May perform encoding (UTF-8 validation, escaping, hex formatting, etc)

Common Strategies:
	- UTF-8 emitters:
		 attempt to decode valid UTF-8 sequences
		 escape special characters (\", \\, \n, etc)
		 fallback to hex (\xXX) for invalid bytes

	- Hex emitters:
		 represent every byte as \xXX
		 fully deterministic, no encoding assumptions

Output Format:
	- Usually returns executable Luau source:
		 creates buffer of size `len`
		 writes encoded string into it via buffer.writestring
	- Can be adapted to return other formats (Base64, raw string, etc)

Return:
	string -> final emitted representation of buffer

Notes:
	- Emitter does NOT modify original buffer
	- len must be respected; buffer may contain extra unused space
	- Output must preserve exact byte data when decoded back
	- Escaping is required to maintain valid Luau string syntax
	- UTF-8 emitters are more compact but may fallback to hex for safety
	- Hex emitter is largest but guarantees correctness

Design Role:
	Assembler -> produces binary
	Emitter   -> decides how that binary is exposed

Pipeline:
	Input > Assembler > buffer > Emitter > final output
]]
local Emitters = {
	["Test"] = function(b:buffer,len:number): string
		local out = table.create(len+2)
		out[1] = "local buff = buffer.create("..len..")\n\z
buffer.writestring(buff,0,\n\z
\t\""
		local outIndex = 2
		local i = 0

		while i < len do
			local b0 = buffer.readu8(b, i)
			local size = 1

			if b0 >= 240 and b0 <= 247 and i + 3 < len then
				size = 4
			elseif b0 >= 224 and b0 <= 239 and i + 2 < len then
				size = 3
			elseif b0 >= 192 and b0 <= 223 and i + 1 < len then
				size = 2
			end

			local chunk = buffer.readstring(b, i, size)
			local valid = utf8.len(chunk) ~= nil

			if valid then
				local codepoint = utf8.codepoint(chunk)

				if codepoint == 34 then -- "
					out[outIndex] = "\\\""
				elseif codepoint == 92 then -- \
					out[outIndex] = "\\\\"
				elseif codepoint == 7 then
					out[outIndex] = "\\a"
				elseif codepoint == 8 then
					out[outIndex] = "\\b"
				elseif codepoint == 9 then
					out[outIndex] = "\\t"
				elseif codepoint == 10 then
					out[outIndex] = "\\n"
				elseif codepoint == 11 then
					out[outIndex] = "\\v"
				elseif codepoint == 12 then
					out[outIndex] = "\\f"
				elseif codepoint == 13 then
					out[outIndex] = "\\r"
				elseif codepoint >= 32 then
					out[outIndex] = chunk
				else
					valid = false
				end
			end

			if valid then
				outIndex += 1
				i += size
			else
				out[outIndex] = string.format("\\x%02X", b0)
				outIndex += 1
				i += 1
			end
		end

		out[outIndex] = "\"\n)"

		return table.concat(out)
	end;
}
return Emitters]====],4)
	WriteString("UTF-8",1)
	WriteString([====[--[[
Byte Consumption callback contract:

function(Layout:Layout, ByteConsumptionFields:{[number]:TextLabel}): ()

Purpose:
	Provides dynamic, per-field byte consumption visualization.
	Overrides static byte labels when data size depends on context.

Arguments:
	Layout -> array of buffers describing structure; each buffer encodes:
	           [U8][String] (Key)
	           [U8][String] (Datatype)
	           [String]     (Default Value)

	ByteConsumptionFields -> array of TextLabels corresponding to each Layout entry

Behavior:
	- Iterates Layout in order
	- For each entry:
		 extracts Datatype from buffer
		 computes byte usage dynamically based on context (position, repetition, grouping, etc.)
		 updates corresponding TextLabel

Use Cases:
	- Bit-packing (grouped fields sharing same storage unit)
	- Variable-length data (strings, compressed fields)
	- Context-dependent formats (alignment, headers, batching)

State Handling:
	- Callback is responsible for tracking any required state
	  (e.g. repetition counters, previous datatype, grouping windows)
	- Layout itself is read-only; all logic is derived externally

Override Rules:
	- Custom callback replaces the active callback:
		Callback_OrderChange

	- If the module script:
		 returns nil
		 errors during require
	  then the system falls back to:
		IntegratedCallback_OrderChange

Output Format:
	- Text is fully user-defined
	- Can include markers, symbols, or annotations
		Example:
			"1"      -> fixed byte
			"4+"     -> variable length
			"👑2"     -> new allocation (start of group)
			"🧺3"     -> grouped/packed index

Notes:
	- This system is purely visual; it does NOT affect actual compilation
	- Designed for editor feedback, not runtime logic
	- Should be fast: avoid heavy allocations or unnecessary string work
]]

type Layout = {[number]:buffer}

return function(Layout:Layout,ByteConsumptionFields:{[number]:TextLabel}):()
	local rep = 0
	local previous:string?=nil
	for i,v in Layout do
		local a = buffer.readu8(v,0)+1
		local DataType = buffer.readstring(v,a+1,buffer.readu8(v,a))
		if DataType==previous then
			rep+=1
		else
			rep=0
		end
		if DataType=="U8 BitPack" then
			local rep = rep % 8
			local str = if rep==0 then "👑1" else "🧺"..tostring(rep)
			ByteConsumptionFields[i].Text = str
		elseif DataType=="U16 BitPack" then
			local rep = rep % 16
			local str = if rep==0 then "👑2" else "🧺"..tostring(rep)
			ByteConsumptionFields[i].Text = str
		elseif DataType=="U32 BitPack" then
			local rep = rep % 32
			local str = if rep==0 then "👑4" else "🧺"..tostring(rep)
			ByteConsumptionFields[i].Text = str
		end

		previous=DataType
	end
end]====],4)
	WriteNumber(102,1)
	WriteNumber(14,1)
	WriteNumber(255,1)
	WriteNumber(7,1)
	PluginData = buffer.fromstring(table.concat(chunks))
end




local temp2 = coroutine.running()
local EntryPtr = buffer.readu32(PluginData,0)

temp = Instance.new("ModuleScript")
local DataTypes_Code_Source = buffer.readstring(PluginData,4,EntryPtr)
local temp3 = function():string
	return DataTypes_Code_Source
end

do
	local try = pcall(UpdateSourceAsync,ScriptEditorService,temp::LuaSourceContainer,temp3)
	if not try then
		warn("[PrePack]: No access to write scripts; callbacks cannot be loaded.")
		local OutlineColor = Color3.new(0.275,0.498,0.698)
		local SequenceColor_Cache = ColorSequence.new(Color3.new(0.847,0.91,0.984),Color3.new(0.616,0.788,0.957))

		local ErrorFrame = Instance.new("Frame") do
			ErrorFrame.BackgroundColor3 = Color3_White
			ErrorFrame.BorderSizePixel = 0
			ErrorFrame.Size = CacheArray[7]
		end
		--[Children] {
		local ErrorImage = Instance.new("ImageLabel") do
			ErrorImage.AnchorPoint = Vector2_Half
			ErrorImage.BackgroundTransparency = 1
			ErrorImage.Image = "rbxassetid://101266206703626"
			ErrorImage.Position = CacheArray[9]
			ErrorImage.Size = CacheArray[9]
			ErrorImage.ZIndex = 2
			ErrorImage.Parent = ErrorFrame
		end
		Instance.new("UIAspectRatioConstraint",ErrorImage)
		local RetryButton = Instance.new("TextButton") do
			RetryButton.AnchorPoint = Vector2.new(0.5,1)
			RetryButton.BackgroundColor3 = Color3_White
			RetryButton.BorderSizePixel = 0
			RetryButton.FontFace = Font_
			RetryButton.Position = UDim2.new(0.5,0,1,-10)
			RetryButton.Size = UDim2.fromScale(0.2,0.2)
			RetryButton.Text = "Retry"
			RetryButton.TextColor3 = OutlineColor
			RetryButton.TextScaled = true
			RetryButton.ZIndex = 2
			RetryButton.Parent = ErrorFrame
		end
		--[Children] {
		local UIGradient = Instance.new("UIGradient") do
			UIGradient.Color = SequenceColor_Cache
			UIGradient.Rotation = -90
			UIGradient.Parent = RetryButton
		end
		local UICorner = Instance.new("UICorner") do
			UICorner.CornerRadius = UDim.new(0.2,0)
			UICorner.Parent = RetryButton
		end
		local UIStroke = Instance.new("UIStroke") do
			UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			UIStroke.Color = OutlineColor
			UIStroke.Thickness = 5
			UIStroke.Parent = RetryButton
		end
		--}
		local UIGradient_1 = Instance.new("UIGradient") do
			UIGradient_1.Color = SequenceColor_Cache
			UIGradient_1.Rotation = 90
			UIGradient_1.Parent = ErrorFrame
		end
		local TextLabel = Instance.new("TextLabel") do
			TextLabel.AnchorPoint = Vector2_Half_Zero
			TextLabel.BackgroundTransparency = 1
			TextLabel.FontFace = Font_
			TextLabel.Position = UDim2.new(0.5,0,0,15)
			TextLabel.Size = UDim2.fromScale(1,0.2)
			TextLabel.Text = "No script injection permission is given."
			TextLabel.TextColor3 = OutlineColor
			TextLabel.TextScaled = true
			TextLabel.ZIndex = 2
			TextLabel.Parent = ErrorFrame
		end
		--}
		Connect(RetryButton.MouseButton1Click,function():()
			local try = pcall(UpdateSourceAsync,ScriptEditorService,temp::LuaSourceContainer,temp3::(string?)->string)
			if not try then return end
			Destroy(ErrorFrame)
			coroutine.resume(temp2::thread)
		end)

		ErrorFrame.Parent = Widget
		coroutine.yield()
	end
end
local null_buffer = buffer.create(0)
local null_buffer_func = function():buffer
	return null_buffer
end
type DataType_Function_Callback = (data:any,default:string?,buff:buffer?,pos:number?,rep:number?,old:string?)->buffer

local Datatypes_Func_List:{[string]:DataType_Function_Callback} = {
	["U8 BitPack"] = function(data:boolean?,default:string,buff:buffer,pos:number,rep:number):buffer
		if data==nil then
			data = default~=""
		end
		rep = rep % 8
		if rep==0 then
			local buff = buffer.create(1)
			if data then
				buffer.writeu8(buff,0,1)
				return buff
			end
			return buff
		end
		if data then
			pos-=1
			buffer.writeu8(buff,pos,bit32.bor(buffer.readu8(buff,pos),bit32.lshift(1,rep)))
		end
		return null_buffer
	end;
	["U16 BitPack"] = function(data:boolean?,default:string,buff:buffer,pos:number,rep:number):buffer
		if data==nil then
			data = default~=""
		end
		rep = rep % 16
		if rep==0 then
			local buff = buffer.create(2)
			if data then
				buffer.writeu16(buff,0,1)
				return buff
			end
			return buff
		end
		if data then
			pos-=2
			buffer.writeu16(buff,pos,bit32.bor(buffer.readu16(buff,pos),bit32.lshift(1,rep)))
		end
		return null_buffer
	end;
	["U32 BitPack"] = function(data:boolean?,default:string,buff:buffer,pos:number,rep:number):buffer
		if data==nil then
			data = default~=""
		end		
		rep = rep % 32
		if rep==0 then
			local buff = buffer.create(4)
			if data then
				buffer.writeu32(buff,0,1)
				return buff
			end
			return buff
		end
		if data then
			pos-=4
			buffer.writeu32(buff,pos,bit32.bor(buffer.readu32(buff,pos),bit32.lshift(1,rep)))
		end
		return null_buffer
	end;
	["U8"] = function(data:number?,default:string):buffer
		data = data or tonumber(default) or 0
		local buff = buffer.create(1)
		buffer.writeu8(buff,0,data)
		return buff
	end;
	["I8"] = function(data:number?,default:string):buffer
		data = data or tonumber(default) or 0
		local buff = buffer.create(1)
		buffer.writei8(buff,0,data)
		return buff
	end;
	["U16"] = function(data:number?,default:string):buffer
		data = data or tonumber(default) or 0
		local buff = buffer.create(2)
		buffer.writeu16(buff,0,data)
		return buff
	end;
	["I16"] = function(data:number?,default:string):buffer
		data = data or tonumber(default) or 0
		local buff = buffer.create(2)
		buffer.writei16(buff,0,data)
		return buff
	end;
	["U32"] = function(data:number?,default:string):buffer
		data = data or tonumber(default) or 0
		local buff = buffer.create(4)
		buffer.writeu32(buff,0,data)
		return buff
	end;
	["I32"] = function(data:number?,default:string):buffer
		data = data or tonumber(default) or 0
		local buff = buffer.create(4)
		buffer.writei32(buff,0,data)
		return buff
	end;
	["F32"] = function(data:number?,default:string):buffer
		data = data or tonumber(default) or 0
		local buff = buffer.create(4)
		buffer.writef32(buff,0,data)
		return buff
	end;
	["F64"] = function(data:number?,default:string):buffer
		data = data or tonumber(default) or 0
		local buff = buffer.create(8)
		buffer.writef64(buff,0,data)
		return buff
	end;
	["U8 String"] = function(data:string?,default:string):buffer
		data = data or default
		data = tostring(data)
		local len = math.min(#data,0xFF)
		local buff = buffer.create(len+1)
		buffer.writeu8(buff,0,len)
		buffer.writestring(buff,1,data,len)
		return buff
	end;
	["U16 String"] = function(data:string?,default:string):buffer
		data = data or default
		data = tostring(data)
		local len = math.min(#data,0xFFFF)
		local buff = buffer.create(len+2)
		buffer.writeu16(buff,0,len)
		buffer.writestring(buff,2,data,len)
		return buff
	end;
	["U32 String"] = function(data:string?,default:string):buffer
		data = data or default
		data = tostring(data)
		local len = math.min(#data,0xFFFFFFFF)
		local buff = buffer.create(len+4)
		buffer.writeu32(buff,0,len)
		buffer.writestring(buff,4,data,len)
		return buff
	end;
}
local ByteConsumption_LabelText = {
	["U8"] = "1";
	["I8"] = "1";
	["U16"] = "2";
	["I16"] = "2";
	["U32"] = "4";
	["I32"] = "4";
	["F32"] = "4";
	["F64"] = "8";
	["U8 String"] = "1+";
	["U16 String"] = "2+";
	["U32 String"] = "4+";

	["U8 BitPack"] = "1";
	["U16 BitPack"] = "2";
	["U32 BitPack"] = "4";
}::{[string]:string}
local BinaryLayout_LabelText = {
	["U8"] = "[U8]";
	["I8"] = "[I8]";
	["U16"] = "[U16]";
	["I16"] = "[I16]";
	["U32"] = "[U32]";
	["I32"] = "[I32]";
	["F32"] = "[F32]";
	["F64"] = "[F64]";
	["U8 String"] = "[U8][String]?";
	["U16 String"] = "[U16][String]?";
	["U32 String"] = "[U32][String]?";

	["U8 BitPack"] = "[U8]";
	["U16 BitPack"] = "[U16]";
	["U32 BitPack"] = "[U32]";
}::{[string]:string}

local gc_Custom_Datatypes_Inserted = {}::{string}--Lower

local Datatypes_Lower_All:{[string]:string} = {
	["u8"] = "U8";
	["i8"] = "I8";
	["u16"] = "U16";
	["i16"] = "I16";
	["u32"] = "U32";
	["i32"] = "I32";
	["f32"] = "F32";
	["f64"] = "F64";

	["u16 bitpack"] = "U16 BitPack";
	["u16 string"] = "U16 String";

	["u32 bitpack"] = "U32 BitPack";
	["u32 string"] = "U32 String";

	["u8 bitpack"] = "U8 BitPack";
	["u8 string"] = "U8 String";
}
local Datatypes__len = 14


do
	local try:boolean,res:any=true,{}
	if not SavedPrePackAPI then try,res=pcall(require,temp) end
	if not try or type(res)~="table" then
		warn("[PrePack]: Callbacks cannot be compiled:\n",res)
	else
		local gc_Custom = {}::{string}--Lower
		local _i=0
		for i,v in res do
			if type(i)~="string" then warn("[PrePack]: Callback key is not a string") continue end
			i = string.sub(i,1,255)
			local _lower = string.lower(i)
			if Datatypes_Lower_All[_lower] then warn("[PrePack]: Key already exists:",i) continue end
			if type(v)~="table" then warn("[PrePack]: Callback value is not a table") continue end
			local func = v[1]
			if type(func)~="function" then func = null_buffer_func warn("[PrePack]: Callback table[1] is not a function, skipping.") end
			Datatypes_Lower_All[_lower]=i
			_i+=1
			gc_Custom[_i]=_lower
			Datatypes_Func_List[i]=func::DataType_Function_Callback
			ByteConsumption_LabelText[i]=tostring(v[2] or "?")
			BinaryLayout_LabelText[i]=tostring(v[3] or "?")
		end
		Datatypes__len+=_i
		gc_Custom_Datatypes_Inserted=gc_Custom
	end
	Destroy(temp)

end


--Input has to be lower, Dict: {[lower]:original}, alloc: keys in Dict
local FindBestGuess = function<T>(input:string, Dict:{[string]:T},alloc:number):({T})

	local Values = table.create(alloc)::{string}
	local Scores = table.create(alloc)::{[number]:number}

	local count = 0

	local sub = string.sub
	local find = string.find
	local abs = math.abs
	local min = math.min


	for candidateLower:string, original:string in Dict do
		count += 1
		Values[count] = original

		local lenA = #input
		local lenB = #candidateLower
		local score:number

		if lenA == 0 then
			score = lenB
		elseif lenB == 0 then
			score = lenA
		else
			local d = table.create(lenA + 1)::{[number]:{[number]:number}}

			for i = 1, lenA + 1 do
				local row = table.create(lenB + 1)::{[number]:number}
				row[1] = i - 1
				d[i] = row
			end

			local firstRow = d[1]::{[number]:number}
			for j = 1, lenB + 1 do
				firstRow[j] = j - 1
			end

			for i = 2, lenA + 1 do
				local ai = sub(input, i - 1, i - 1)
				local row = d[i]
				local prevRow = d[i - 1]

				for j = 2, lenB + 1 do
					local cost = if ai == sub(candidateLower, j - 1, j - 1) then 0 else 1

					local deletion = prevRow[j] + 1
					local insertion = row[j - 1] + 1
					local substitution = prevRow[j - 1] + cost

					local best = min(deletion, insertion, substitution)

					if i > 2 and j > 2
						and ai == sub(candidateLower, j - 2, j - 2)
						and sub(input, i - 2, i - 2) == sub(candidateLower, j - 1, j - 1)
					then
						local transpose = d[i - 2][j - 2] + 1
						best = min(best, transpose)
					end

					row[j] = best
				end
			end

			score = d[lenA + 1][lenB + 1]
		end

		if sub(candidateLower, 1, #input) == input or sub(input, 1, #candidateLower) == candidateLower then
			score -= 2
		end

		if find(candidateLower, input, 1, true) or find(input, candidateLower, 1, true) then
			score -= 1
		end

		score += abs(#candidateLower - #input) * 0.25

		Scores[count] = score
	end

	for i = 1, count - 1 do
		local bestIndex = i

		for j = i + 1, count do
			if Scores[j] < Scores[bestIndex] then
				bestIndex = j
			end
		end

		if bestIndex ~= i then
			Scores[i], Scores[bestIndex] = Scores[bestIndex], Scores[i]
			Values[i], Values[bestIndex] = Values[bestIndex], Values[i]
		end
	end

	return Values
end

temp = Instance.new("Sound")
local Play = temp.Play::(Sound)->()
Destroy(temp)
--temp = Instance.new("TextBox")
--Destroy(temp)

local VolumeEnabled:boolean=false
local SoundVolumeMult = 1

local PlaySound = function(id:string,volume:number):()
	if not VolumeEnabled then return end
	local sound = Instance.new("Sound")
	sound.SoundId = id
	sound.Volume = volume*SoundVolumeMult
	sound.Parent = Widget
	Play(sound)
	task.delay(10,Destroy,sound)
end

-- Hints and floating windows use widget coordinates, outside the scrolled editor.
local PopupDragOwner:ImageButton?=nil
local HoveredButton:ImageButton?=nil
local HoveredColor:Color3=Color3_White
local Hint = Instance.new("Frame")
Hint.Name = "Hint"
Hint.BackgroundColor3 = TabColor
Hint.BorderColor3 = StrokeColor
Hint.Visible = false
Hint.ZIndex = 1000000
Hint.Parent = Widget
local Label_Hint = Instance.new("TextLabel")
Label_Hint.BackgroundTransparency = 1
Label_Hint.Position = UDim2.fromOffset(3,3)
Label_Hint.Size = UDim2.new(1,-6,1,-6)
Label_Hint.Font = Enum.Font.Legacy
Label_Hint.TextSize = 8
Label_Hint.TextColor3 = BrightText
Label_Hint.TextWrapped = true
Label_Hint.TextXAlignment = Enum.TextXAlignment.Left
Label_Hint.TextYAlignment = Enum.TextYAlignment.Top
Label_Hint.Parent = Hint
local ClearButtonHover = function():()
	local button = HoveredButton
	HoveredButton = nil
	Hint.Visible = false
	if button then button.ImageColor3 = HoveredColor end
end
local ImageButton_Hover:(ImageButton,string,Color3?)->()
do
	local TextService = game:GetService("TextService")
	local function PositionHint():()
		if not HoveredButton then return end
		local pointer = Widget:GetRelativeMousePosition()
		local size = Widget.AbsoluteSize
		local width = math.max(1,math.min(320,size.X)-6)
		local bounds = TextService:GetTextSize(Label_Hint.Text,8,Enum.Font.Legacy,Vector2.new(width,10000))
		local w,h = math.min(size.X,bounds.X+6),math.min(size.Y,bounds.Y+6)
		local x = if pointer.X>size.X*0.5 then pointer.X-w else pointer.X
		local y = pointer.Y+16
		if y+h>size.Y then y=pointer.Y-h-4 end
		Hint.Size = UDim2.fromOffset(w,h)
		Hint.Position = UDim2.fromOffset(math.clamp(x,0,math.max(0,size.X-w)),math.clamp(y,0,math.max(0,size.Y-h)))
	end
	Connect(Widget:GetPropertyChangedSignal("AbsoluteSize"),PositionHint)
	Connect(ContentViewport:GetPropertyChangedSignal("CanvasPosition"),ClearButtonHover)
	Connect(Widget.WindowFocusReleased,ClearButtonHover)
	Connect(StudioSettings.ThemeChanged,function():()
		local theme = StudioSettings.Theme
		Hint.BackgroundColor3 = GetColor(theme,Enum.StudioStyleGuideColor.Tab)
		Hint.BorderColor3 = GetColor(theme,Enum.StudioStyleGuideColor.Mid)
		Label_Hint.TextColor3 = GetColor(theme,Enum.StudioStyleGuideColor.BrightText)
		ContentViewport.ScrollBarImageColor3 = GetColor(theme,Enum.StudioStyleGuideColor.ScrollBar)
	end)
	ImageButton_Hover = function(button:ImageButton,HintText:string,NormalColor:Color3?):()
		Connect(button.MouseEnter,function():()
			if PopupDragOwner or HoveredButton==button then return end
			ClearButtonHover()
			HoveredButton = button
			HoveredColor = NormalColor or Color3_White
			button.ImageColor3 = DimmedText
			Label_Hint.Text = HintText
			PositionHint()
			Hint.Visible = true
			PlaySound("rbxassetid://10066931761",2)
		end)
		Connect(button.MouseMoved,function():()
			if HoveredButton==button then PositionHint() end
		end)
		local Leave = function():()
			if HoveredButton==button then ClearButtonHover() end
		end
		Connect(button.MouseLeave,Leave)
		Once(button.Destroying,Leave)
	end
end

-- Keep autocomplete overlays attached to visible inputs as any ancestor scrolls.
local TrackDropdown = function(options:ScrollingFrame,field:GuiObject):()
	local function PositionDropdown():()
		local origin = Widget.AbsolutePosition
		local size = Widget.AbsoluteSize
		local pos = field.AbsolutePosition-origin
		local fieldSize = field.AbsoluteSize
		local visible = field.Visible
		local ancestor = field.Parent
		while ancestor and ancestor~=Widget do
			if ancestor:IsA("GuiObject") then
				if not ancestor.Visible then visible=false end
				if ancestor.ClipsDescendants then
					local top = ancestor.AbsolutePosition-origin
					local extent = ancestor.AbsoluteSize
					if pos.X+fieldSize.X<=top.X or pos.X>=top.X+extent.X or pos.Y+fieldSize.Y<=top.Y or pos.Y>=top.Y+extent.Y then visible=false end
				end
			end
			ancestor = ancestor.Parent
		end
		options.Visible = visible
		local below = math.max(0,size.Y-pos.Y-fieldSize.Y)
		local above = math.max(0,pos.Y)
		local down = below>=math.min(125,above)
		local height = math.min(125,if down then below else above)
		local width = math.min(fieldSize.X,size.X)
		options.AnchorPoint = Vector2.zero
		options.Size = UDim2.fromOffset(width,height)
		options.Position = UDim2.fromOffset(math.clamp(pos.X,0,math.max(0,size.X-width)),if down then pos.Y+fieldSize.Y else pos.Y-height)
	end
	local connection = Connect(PreRender,PositionDropdown)
	Once(options.Destroying,function():() Disconnect(connection) end)
	PositionDropdown()
end

--[Children] {
local Templates = Instance.new("Frame") do
	Templates.BackgroundTransparency = 1
	Templates.Parent = Main
end
--[Children] {

--SavedCode
local temp6 = Instance.new("Frame") do
	temp6.BackgroundTransparency = 1
	temp6.Size = CacheArray[17]
	temp6.Parent = Templates
end
--[Children] {
temp = Instance.new("TextLabel") do
	temp.TextColor3 = BrightText
	table.insert(Array_BrightText,temp)
	temp.BackgroundTransparency = 1
	temp.FontFace = Font_
	temp.Position = CacheArray[18]
	temp.Size = CacheArray[44]
	temp.Text = "Code"
	temp.TextSize = 40
	temp.ClipsDescendants = true
	temp.TextXAlignment = Enum.TextXAlignment.Left
	temp.ZIndex = 2
	temp.Parent = temp6
end






--[Children] {

--}


local List = Instance.new("ScrollingFrame") do
	table.insert(Array_ScrollingFrame,List)
	List.BackgroundTransparency = 1
	List.Position = CacheArray[19]
	List.Size = CacheArray[45]
	List.ScrollBarImageTransparency = 1
	List.ScrollingEnabled = false
	List.ZIndex = 2
	List.Parent = temp6
end

temp = Instance.new("Frame") do
	temp.BorderColor3 = StrokeColor
	temp.BackgroundColor3 = TabColor
	temp.Position = CacheArray[21]
	temp.Size = CacheArray[46]
	temp.ZIndex = 1
	temp.Parent = temp6
end
table.insert(Array_Tab,temp)




local GenerateQT_Style_Scrollbar = function(List:ScrollingFrame,ZIndexBackground:number,Arrow_UpperPos:UDim2,Pos:UDim2,Size:UDim2,Parent:Instance,PtrSize:()->number,Arrow_BottomPos:UDim2):()
	local ArrowSize = CacheArray[22]
	local List_Background = Instance.new("ImageButton") do
		List_Background.AnchorPoint = Vector2.xAxis
		List_Background.BackgroundColor3 = ScrollBarBackgroundColor
		table.insert(Array_ScrollBarBackgroundColor,List_Background)
		List_Background.AutoButtonColor = false
		List_Background.ImageTransparency = 1
		List_Background.BorderColor3 = StrokeColor
		List_Background.Position = Pos
		List_Background.Size = Size
		List_Background.ZIndex = ZIndexBackground
		List_Background.Parent = Parent
	end
	table.insert(Array_ScrollingFrame,List_Background)
	local List_Y_Up = List_Background.AbsolutePosition.Y
	local List_Y_Down = List_Y_Up+List_Background.AbsoluteSize.Y
	local range = List_Y_Down-List_Y_Up
	local UpdateConstants = function():()
		local _List_Y_Up = List_Background.AbsolutePosition.Y
		local _List_Y_Down = _List_Y_Up+List_Background.AbsoluteSize.Y
		List_Y_Up=_List_Y_Up
		List_Y_Down=_List_Y_Down
		range = _List_Y_Down-_List_Y_Up
	end
	Connect(GetPropertyChangedSignal(List_Background,"AbsolutePosition"),UpdateConstants)
	Connect(GetPropertyChangedSignal(List_Background,"AbsoluteSize"),UpdateConstants)
	local Scrollbar_Size = 0

	local Handle = Instance.new("ImageButton") do
		Handle.BackgroundColor3 = ScrollBarColor
		Handle.AutoButtonColor = false
		Handle.ImageTransparency = 1
		Handle.BorderColor3 = StrokeColor
		Handle.ZIndex = ZIndexBackground+1
		Handle.Parent = List_Background
	end
	table.insert(Array_ScrollingFrame,Handle)
	table.insert(Array_ScrollBarColor,Handle)
	local TopArrow = Instance.new("ImageButton") do
		TopArrow.AnchorPoint = Vector2.xAxis
		TopArrow.BackgroundColor3 = ScrollBarColor
		TopArrow.BorderColor3 = StrokeColor
		TopArrow.AutoButtonColor = false
		TopArrow.Image = "rbxassetid://107323324017183"
		TopArrow.Position = Arrow_UpperPos
		TopArrow.Size = ArrowSize
		TopArrow.ZIndex = ZIndexBackground
		TopArrow.Parent = Parent
	end
	table.insert(Array_ScrollingFrame,TopArrow)
	table.insert(Array_ScrollBarColor,TopArrow)
	local BottomArrow = Instance.new("ImageButton") do
		BottomArrow.AnchorPoint = Vector2.one
		BottomArrow.BackgroundColor3 = ScrollBarColor
		BottomArrow.BorderColor3 = StrokeColor
		BottomArrow.AutoButtonColor = false
		BottomArrow.Image = "rbxassetid://76128775374929"
		BottomArrow.Size = ArrowSize
		BottomArrow.Position = Arrow_BottomPos
		BottomArrow.ZIndex = ZIndexBackground
		BottomArrow.Parent = Parent
	end
	table.insert(Array_ScrollingFrame,BottomArrow)
	table.insert(Array_ScrollBarColor,BottomArrow)


	local Arrow_Step_Up = function(delta:number):()
		local range = range
		local max_px = range*(1-Scrollbar_Size)

		local Follow_px = math.clamp(
			Handle.AbsolutePosition.Y-List_Y_Up,
			0,
			max_px
		)

		Follow_px = math.clamp(Follow_px - 60*delta,0,max_px)

		local normalized = Follow_px/range

		List.CanvasPosition = Vector2.new(0,PtrSize()*normalized)
		Handle.Position = UDim2.fromScale(0,normalized)
	end
	local Arrow_Step_Down = function(delta:number):()
		local range = range
		local max_px = range*(1-Scrollbar_Size)

		local Follow_px = math.clamp(
			Handle.AbsolutePosition.Y-List_Y_Up,
			0,
			max_px
		)

		Follow_px = math.clamp(Follow_px + 60*delta,0,max_px)

		local normalized = Follow_px/range

		List.CanvasPosition = Vector2.new(0,PtrSize()*normalized)
		Handle.Position = UDim2.fromScale(0,normalized)
	end
	local ArrowUp_task:thread?
	local ArrowUp_Connection:RBXScriptConnection?

	Connect(TopArrow.MouseButton1Down,function():()
		Arrow_Step_Up(0.5)
		ArrowUp_task=coroutine.running()
		task.wait(0.5)
		ArrowUp_task=nil
		ArrowUp_Connection=Connect(PreRender,Arrow_Step_Up)
	end)
	Connect(TopArrow.MouseButton1Up,function():()
		if ArrowUp_task then task.cancel(ArrowUp_task) end
		if ArrowUp_Connection then Disconnect(ArrowUp_Connection) end
	end)
	Connect(TopArrow.MouseLeave,function():()
		if ArrowUp_task then task.cancel(ArrowUp_task) end
		if ArrowUp_Connection then Disconnect(ArrowUp_Connection) end
		TopArrow.BackgroundColor3 = ScrollBarColor
	end)
	Connect(TopArrow.MouseEnter,function():()
		TopArrow.BackgroundColor3 = ScrollBarColor_Hover
	end)

	local ArrowDown_task:thread?
	local ArrowDown_Connection:RBXScriptConnection?

	Connect(BottomArrow.MouseButton1Down,function():()
		Arrow_Step_Down(0.5)
		ArrowDown_task=coroutine.running()
		task.wait(0.5)
		ArrowDown_task=nil
		ArrowDown_Connection=Connect(PreRender,Arrow_Step_Down)
	end)
	Connect(BottomArrow.MouseButton1Up,function():()
		if ArrowDown_task then task.cancel(ArrowDown_task) end
		if ArrowDown_Connection then Disconnect(ArrowDown_Connection) end
	end)
	Connect(BottomArrow.MouseLeave,function():()
		if ArrowDown_task then task.cancel(ArrowDown_task) end
		if ArrowDown_Connection then Disconnect(ArrowDown_Connection) end
		BottomArrow.BackgroundColor3 = ScrollBarColor
	end)
	Connect(BottomArrow.MouseEnter,function():()
		BottomArrow.BackgroundColor3 = ScrollBarColor_Hover
	end)

	local Scrolling = function(input:InputObject)
		if input.UserInputType~=Enum.UserInputType.MouseWheel then return end
		local dir = ((input.Position::any)::vector).z::number
		local range = range
		local max_px = range*(1-Scrollbar_Size)

		local Follow_px = math.clamp(
			Handle.AbsolutePosition.Y-List_Y_Up,
			0,
			max_px
		)

		Follow_px = math.clamp(
			Follow_px - dir*30,
			0,
			max_px
		)

		local normalized = Follow_px/range

		List.CanvasPosition = Vector2.new(0,PtrSize()*normalized)
		Handle.Position = UDim2.fromScale(0,normalized)

	end

	Connect(List.InputBegan,Scrolling)
	Connect(List.InputChanged,Scrolling)

	local UpdateBarHandle = function():()
		local List_AbsoluteSize_Y = List.AbsoluteSize.Y
		local Content_Y = PtrSize()
		if List_AbsoluteSize_Y>=Content_Y then
			--No scrollbar
			BottomArrow.Visible = false
			TopArrow.Visible = false
			Handle.Visible = false
			List_Background.Visible = false
			return
		end
		local size = List_AbsoluteSize_Y/Content_Y
		Scrollbar_Size = size
		Handle.Size = UDim2.fromScale(1,size)


		local absY = Handle.AbsolutePosition.Y
		local range = range

		local maxY = List_Y_Up + range*(1-size)

		local low = math.min(List_Y_Up,maxY)
		local high = math.max(List_Y_Up,maxY)

		local scaleY = (math.clamp(absY,low,high)-List_Y_Up)/range

		Handle.Position = UDim2.fromScale(0,scaleY)


		BottomArrow.Visible = true
		TopArrow.Visible = true
		Handle.Visible = true
		List_Background.Visible = true
	end
	Connect(GetPropertyChangedSignal(List,"AbsoluteSize"),UpdateBarHandle)
	Connect(List.ChildAdded,UpdateBarHandle)
	Connect(List.ChildRemoved,UpdateBarHandle)
	UpdateBarHandle()

	local Background_Click_Connection:RBXScriptConnection
	local Target_px = 0
	local Follow_px = 0

	local Background_Click_Step = function(delta:number):()
		local range = range
		local max_px = range*(1-Scrollbar_Size)
		local __Follow_px = Follow_px
		local Target_px = Target_px

		local diff = Target_px-__Follow_px
		local speed = 30 + math.abs(diff)*2 -- px per second
		local step = speed*delta

		local _Follow_px = __Follow_px + math.clamp(diff,-step,step)
		Follow_px = _Follow_px

		local normalized = _Follow_px/range
		local CanvasSize = PtrSize()
		List.CanvasPosition = Vector2.new(0,CanvasSize*normalized)
		Handle.Position = UDim2.fromScale(0,normalized)

		if diff==0 or math.abs(diff)<=step then
			normalized = Target_px/range
			Handle.Position = UDim2.fromScale(0,normalized)
			List.CanvasPosition = Vector2.new(0,CanvasSize*normalized)
			Disconnect(Background_Click_Connection)
		end
	end

	local InputBeganFunc = function(input:InputObject):()
		if input.UserInputType~=Enum.UserInputType.MouseButton1 or input.UserInputState~=Enum.UserInputState.Begin then return end

		local range = range
		local List_Y_Up = List_Y_Up
		local Scrollbar_Size = Scrollbar_Size
		local max_px = range*(1-Scrollbar_Size)
		local y = (Widget:GetRelativeMousePosition()+Widget.AbsolutePosition).Y

		Target_px = math.clamp(
			(y-List_Y_Up)-((range*Scrollbar_Size)*0.5),
			0,
			max_px
		)

		Follow_px = math.clamp(
			Handle.AbsolutePosition.Y-List_Y_Up,
			0,
			max_px
		)

		Background_Click_Connection = Connect(PreRender,Background_Click_Step)
	end

	Connect(List_Background.InputEnded,function(input:InputObject):()
		if input.UserInputType~=Enum.UserInputType.MouseButton1 or input.UserInputState~=Enum.UserInputState.End then return end
		Disconnect(Background_Click_Connection)
	end)

	Connect(List_Background.MouseLeave,function():()
		if not Background_Click_Connection then return end
		Disconnect(Background_Click_Connection)
	end)
	local Hande_IsHeld = false
	local Handle_Hover = false

	Connect(Handle.MouseEnter,function()
		Handle_Hover=true
		Handle.BackgroundColor3 = ScrollBarColor_Hover
	end)
	Connect(Handle.MouseLeave,function()
		Handle_Hover=false
		if Hande_IsHeld then return end
		Handle.BackgroundColor3 = ScrollBarColor
	end)
	local Handle_MouseGrab = 0
	local Handle_Moving_Connection:RBXScriptConnection?
	local Handle_Release_Connection:RBXScriptConnection?
	local StopHandleDrag = function():()
		if Handle_Moving_Connection then Disconnect(Handle_Moving_Connection);Handle_Moving_Connection=nil end
		if Handle_Release_Connection then Disconnect(Handle_Release_Connection);Handle_Release_Connection=nil end
		Hande_IsHeld=false
		Handle.BackgroundColor3 = if Handle_Hover then ScrollBarColor_Hover else ScrollBarColor
	end
	local handleFocusConnection = Connect(Widget.WindowFocusReleased,StopHandleDrag)
	Once(Handle.Destroying,function():()
		Disconnect(handleFocusConnection)
		StopHandleDrag()
	end)




	local Handle_Mouse_Move = function():()
		local y = (Widget:GetRelativeMousePosition()+Widget.AbsolutePosition).Y
		local List_Y_Up = List_Y_Up
		local pos = (y-List_Y_Up-Handle_MouseGrab)/math.max(1,List_Y_Down-List_Y_Up)
		local clamped_Pos = math.clamp(pos,0,1-Scrollbar_Size)
		List.CanvasPosition = Vector2.new(0,clamped_Pos*PtrSize())

		Handle.Position = UDim2.fromScale(0,clamped_Pos)
	end
	local Hande_InputBegan_Func = function(input:InputObject):()
		if input.UserInputType~=Enum.UserInputType.MouseButton1 or input.UserInputState~=Enum.UserInputState.Begin then return end
		StopHandleDrag()
		Handle_Release_Connection = Connect(input:GetPropertyChangedSignal("UserInputState"),function():()
			if input.UserInputState==Enum.UserInputState.End or input.UserInputState==Enum.UserInputState.Cancel then StopHandleDrag() end
		end)
		Handle_MouseGrab = (Widget:GetRelativeMousePosition()+Widget.AbsolutePosition).Y-Handle.AbsolutePosition.Y
		Handle_Moving_Connection = Connect(PreRender,Handle_Mouse_Move)
		Hande_IsHeld=true
		Handle.BackgroundColor3 = ScrollBarColor_Hover
	end
	Connect(Handle.InputEnded,function(input:InputObject):()
		if input.UserInputType==Enum.UserInputType.MouseButton1 then StopHandleDrag() end
	end)

	Connect( Handle.InputBegan,Hande_InputBegan_Func)
	Connect(List_Background.InputBegan,InputBeganFunc)
end



--[Children] {
temp = Instance.new("UIStroke")
temp.Color = StrokeColor
table.insert(Array_Stroke,temp)
temp.Parent = List
temp = Instance.new("UIListLayout") do
	temp.SortOrder = Enum.SortOrder.LayoutOrder
	temp.Parent = List
end

local Window_Bar_Size = UDim2.new(0.35,0,0,25)
local WIndow_Bar_Color = Color3.new(0.573,0.906,1)
local X_Button_Pos = UDim2.new(1,-2,0,2)
local X_Button_Size = UDim2.fromOffset(21,21)
local Window_Font = Font.new("rbxasset://fonts/families/JosefinSans.json",Enum.FontWeight.Bold,Enum.FontStyle.Normal)
local Window_Size = UDim2.new(1,0,0,150)
local Window_Pos = UDim2.fromScale(0,1)
local UDim_new_0_2 = UDim.new(0,2)
local UDim_new_0_1 = UDim.new(0,1)
local UDim_new_0_3 = UDim.new(0,3)
local Window_Gradient = ColorSequence.new({ColorSequenceKeypoint.new(0,Color3_White);ColorSequenceKeypoint.new(0.424,Color3.new(0.867,0.867,0.867));ColorSequenceKeypoint.new(1,Color3_White);})
local Window_Bar_Gradient = ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.new(0.616,0.616,0.616));ColorSequenceKeypoint.new(0.561,Color3.new(0.475,0.475,0.475));ColorSequenceKeypoint.new(1,Color3_White);})
local UDim2_fromOffset_10_0 = UDim2.fromOffset(10,0)
local Window_Title_Size = UDim2.new(1,-37,1,0)

local ZIndex_Focus = 9

--Create a floating window inside a widget that can be dragged, returns frame and destructor
local CreateWindow = function(Title_Text:string):(Frame,ImageButton)
	ClearButtonHover()
	ZIndex_Focus+=1
	local bar=Instance.new("ImageButton")
	bar.Active=true
	bar.ClipsDescendants=false
	bar.AutoButtonColor=false
	bar.BackgroundColor3=WIndow_Bar_Color
	bar.BackgroundTransparency=0
	bar.BorderSizePixel=0
	bar.Size=UDim2.fromOffset(420,25)
	bar.Position=UDim2.fromOffset(math.max(0,(Widget.AbsoluteSize.X-420)*0.5),math.min(50,math.max(0,Widget.AbsoluteSize.Y-25)))
	bar.ZIndex=ZIndex_Focus
	local scroll=Instance.new("ScrollingFrame")
	scroll.Active=true
	scroll.BackgroundColor3=Color3_White
	scroll.BackgroundTransparency=0
	scroll.BorderSizePixel=0
	scroll.Position=UDim2.fromOffset(0,25)
	scroll.Size=UDim2.fromOffset(420,150)
	scroll.CanvasSize=UDim2.fromOffset(420,150)
	scroll.ScrollingDirection=Enum.ScrollingDirection.XY
	scroll.ScrollBarThickness=6
	scroll.ScrollBarImageColor3=Color3_Black
	scroll.Parent=bar
	local content=Instance.new("Frame")
	content.BackgroundTransparency=1
	content.Size=UDim2.fromOffset(420,150)
	content.Parent=scroll
	local window=Instance.new("Frame")
	window.BackgroundColor3=Color3_White
	window.BackgroundTransparency=0
	window.BorderSizePixel=0
	window.Size=UDim2.new(1,0,0,150)
	window.Parent=content
	do--Visuals only
		--[Children] {
		local UIStroke = Instance.new("UIStroke") do
			UIStroke.BorderOffset=UDim_new_0_2
			UIStroke.Transparency=0.9
			UIStroke.ZIndex=9
			UIStroke.Parent=scroll
		end
		local UIStroke_1 = Instance.new("UIStroke") do
			UIStroke_1.BorderOffset=UDim_new_0_1
			UIStroke_1.Transparency=0.75
			UIStroke_1.ZIndex=9
			UIStroke_1.Parent=scroll
		end
		local UIStroke_2 = Instance.new("UIStroke") do
			UIStroke_2.Transparency=0.5
			UIStroke_2.ZIndex=9
			UIStroke_2.Parent=scroll
		end
		local UIStroke_3 = Instance.new("UIStroke") do
			UIStroke_3.BorderOffset=UDim_new_0_3
			UIStroke_3.Transparency=0.95
			UIStroke_3.ZIndex=9
			UIStroke_3.Parent=scroll
		end
		local UIGradient = Instance.new("UIGradient") do
			UIGradient.Color=Window_Gradient
			UIGradient.Rotation=69
			UIGradient.Parent=window
		end

		local UIGradient_1 = Instance.new("UIGradient") do
			UIGradient_1.Color=Window_Bar_Gradient
			UIGradient_1.Rotation=90
			UIGradient_1.Parent=bar
		end
		local UIStroke_4 = Instance.new("UIStroke") do
			UIStroke_4.BorderOffset=UDim_new_0_2
			UIStroke_4.Transparency=0.9
			UIStroke_4.ZIndex=9
			UIStroke_4.Parent=bar
		end
		local UIStroke_5 = Instance.new("UIStroke") do
			UIStroke_5.BorderOffset=UDim_new_0_1
			UIStroke_5.Transparency=0.75
			UIStroke_5.ZIndex=9
			UIStroke_5.Parent=bar
		end
		local UIStroke_6 = Instance.new("UIStroke") do
			UIStroke_6.Transparency=0.5
			UIStroke_6.ZIndex=9
			UIStroke_6.Parent=bar
		end
		local UIStroke_7 = Instance.new("UIStroke") do
			UIStroke_7.BorderOffset=UDim_new_0_3
			UIStroke_7.Transparency=0.95
			UIStroke_7.ZIndex=9
			UIStroke_7.Parent=bar
		end
	end
	local title=Instance.new("TextLabel")
	title.BackgroundTransparency=1
	title.FontFace=Window_Font
	title.Text=Title_Text
	title.TextColor3=BrightText
	title.TextSize=25
	title.ClipsDescendants=true
	title.TextXAlignment=Enum.TextXAlignment.Left
	title.TextTruncate=Enum.TextTruncate.SplitWord
	title.Position=UDim2.fromOffset(10,0)
	title.Size=UDim2.new(1,-37,1,0)
	title.Parent=bar
	local titleConstraint=Instance.new("UITextSizeConstraint")
	titleConstraint.MaxTextSize=20
	titleConstraint.Parent=title
	local close=Instance.new("ImageButton")
	close.AnchorPoint=Vector2.xAxis
	close.BackgroundTransparency=1
	close.Image="rbxassetid://104761038953301"
	close.Position=UDim2.new(1,-2,0,2)
	close.Size=UDim2.fromOffset(21,21)
	close.Parent=bar
	ImageButton_Hover(close,"Close Window")
	Connect(close.MouseButton1Click,function():() Destroy(bar) end)
	local x:number=bar.Position.X.Offset
	local y:number=bar.Position.Y.Offset
	local maxX:number=0
	local maxY:number=0
	local ResizeWindow = function():()
		local size=Widget.AbsoluteSize
		local width=math.min(420,size.X)
		maxX=math.max(0,size.X-width)
		maxY=math.max(0,size.Y-25)
		x=math.clamp(x,0,maxX)
		y=math.clamp(y,0,maxY)
		local height=window.Size.Y.Offset
		local canvasSize=UDim2.fromOffset(420,height)
		content.Size=canvasSize
		scroll.CanvasSize=canvasSize
		bar.Size=UDim2.fromOffset(width,25)
		bar.Position=UDim2.fromOffset(x,y)
		scroll.Size=UDim2.fromOffset(width,math.min(height,math.max(0,size.Y-y-25)))
	end
	local resizeConnection=Connect(GetPropertyChangedSignal(Widget,"AbsoluteSize"),ResizeWindow)
	Connect(GetPropertyChangedSignal(window,"Size"),ResizeWindow)
	local dragConnection:RBXScriptConnection?=nil
	local releaseConnection:RBXScriptConnection?=nil
	local StopDrag = function():()
		if dragConnection then Disconnect(dragConnection);dragConnection=nil end
		if releaseConnection then Disconnect(releaseConnection);releaseConnection=nil end
		if PopupDragOwner==bar then PopupDragOwner=nil end
	end
	Connect(bar.InputBegan,function(input:InputObject):()
		if input.UserInputType~=Enum.UserInputType.MouseButton1 then return end
		ZIndex_Focus+=1
		bar.ZIndex=ZIndex_Focus
		local pointer=Widget:GetRelativeMousePosition()
		local lastX,lastY=pointer.X,pointer.Y
		StopDrag()
		ClearButtonHover()
		PopupDragOwner=bar
		releaseConnection=Connect(GetPropertyChangedSignal(input,"UserInputState"),function():()
			local state=input.UserInputState
			if state==Enum.UserInputState.End or state==Enum.UserInputState.Cancel then StopDrag() end
		end)
		dragConnection=Connect(PreRender,function():()
			local nextPointer=Widget:GetRelativeMousePosition()
			local nextX,nextY=nextPointer.X,nextPointer.Y
			if nextX==lastX and nextY==lastY then return end
			x=math.clamp(x+nextX-lastX,0,maxX)
			y=math.clamp(y+nextY-lastY,0,maxY)
			lastX,lastY=nextX,nextY
			bar.Position=UDim2.fromOffset(x,y)
			scroll.Size=UDim2.fromOffset(bar.Size.X.Offset,math.min(window.Size.Y.Offset,math.max(0,Widget.AbsoluteSize.Y-y-25)))
		end)
	end)
	local focusConnection=Connect(Widget.WindowFocusReleased,StopDrag)
	Once(bar.Destroying,function():()
		Disconnect(resizeConnection)
		Disconnect(focusConnection)
		StopDrag()
	end)
	bar.Parent=Widget
	ResizeWindow()
	return window,bar
end

local Registered_CodeSaves = {}::{[string]:string}
local Selected_Color_Key:string?
local CodeSave_liveEdits = {}::{[string]:LuaSourceContainer}
local CodeSave_ForSearch = {}::{[string]:ImageButton}--Lower case
local CodeSave_compiled = {}::{[string]:{[number]:any}}

local UDim2_new_1_i12_0_30 = UDim2.new(1,-14,0,30)
local UDim2_new_1_i10_1_0 = UDim2.new(1,-10,1,0)
local Stack_CodeSave = 0
local Ok_Pos = UDim2.fromScale(0.5,0.966)
local Ok_Size = UDim2.fromScale(0.3,0.344)
local AreYouSure_Size = UDim2.fromScale(0.7,0.344)
local AreYouSure_Pos = UDim2.fromScale(0.5,0.034)
local Warning_Pos = UDim2.fromScale(0.081,0.199)
local Warning_Size = UDim2.fromScale(0.128,0.344)


local CreateWarningWindow = function(Window:Frame,Text:string,Icon:string):TextButton
	local Warning_Text = Instance.new("TextLabel") do
		Warning_Text.AnchorPoint = Vector2_Half_Zero
		Warning_Text.BackgroundTransparency = 1
		Warning_Text.FontFace = Font_
		Warning_Text.Position = AreYouSure_Pos
		Warning_Text.Size = AreYouSure_Size
		Warning_Text.Text = Text
		Warning_Text.TextColor3 = Color3_Black
		Warning_Text.TextScaled = true
		Warning_Text.ZIndex = 10
		Warning_Text.Parent = Window
	end
	local Warning = Instance.new("ImageLabel") do
		Warning.AnchorPoint = Vector2_Half
		Warning.BackgroundTransparency = 1
		Warning.Image = Icon
		Warning.Position = Warning_Pos
		Warning.Size = Warning_Size
		Warning.ZIndex = 10
	end
	--[Children] {
	local UISizeConstraint = Instance.new("UISizeConstraint") do
		UISizeConstraint.MaxSize = CacheArray[2]
		UISizeConstraint.Parent = Warning
	end
	local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint",Warning)
	--}
	Warning.Parent = Window

	local Ok = Instance.new("TextButton") do
		Ok.AnchorPoint = Vector2_Half_One
		Ok.BackgroundColor3 = Color3_White
		Ok.BorderSizePixel = 0
		Ok.FontFace = Font_
		Ok.Position = Ok_Pos
		Ok.Size = Ok_Size
		Ok.Text = "Ok"
		Ok.TextColor3 = Color3_Black
		Ok.TextSize = 50
		Ok.ZIndex = 10
	end
	--[Children] {
	local UIGradient = Instance.new("UIGradient") do
		UIGradient.Color = Window_Gradient
		UIGradient.Rotation = -90
		UIGradient.Parent = Ok
	end
	local UIStroke = Instance.new("UIStroke") do
		UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		UIStroke.BorderOffset = UDim_new_0_2
		UIStroke.Transparency = 0.9
		UIStroke.ZIndex = 9
		UIStroke.Parent = Ok
	end
	local UIStroke_1 = Instance.new("UIStroke") do
		UIStroke_1.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		UIStroke_1.BorderOffset = UDim_new_0_1
		UIStroke_1.Transparency = 0.75
		UIStroke_1.ZIndex = 9
		UIStroke_1.Parent = Ok
	end
	local UIStroke_2 = Instance.new("UIStroke") do
		UIStroke_2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		UIStroke_2.Transparency = 0.5
		UIStroke_2.ZIndex = 9
		UIStroke_2.Parent = Ok
	end
	local UIStroke_3 = Instance.new("UIStroke") do
		UIStroke_3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		UIStroke_3.BorderOffset = UDim_new_0_3
		UIStroke_3.Transparency = 0.95
		UIStroke_3.ZIndex = 9
		UIStroke_3.Parent = Ok
	end
	Ok.Parent = Window
	return Ok
end


local Actions_SavedCode = Instance.new("TextLabel") do
	Actions_SavedCode.BackgroundTransparency = 1
	Actions_SavedCode.FontFace = Font_
	Actions_SavedCode.Position = CacheArray[23]
	Actions_SavedCode.Size = UDim2.new(1,-114,0,30)
	Actions_SavedCode.TextColor3 = BrightText
	Actions_SavedCode.TextSize = 30
	Actions_SavedCode.ClipsDescendants = true
	Actions_SavedCode.TextXAlignment = Enum.TextXAlignment.Left
	Actions_SavedCode.TextTruncate = Enum.TextTruncate.SplitWord
	Actions_SavedCode.Text = ""
	Actions_SavedCode.ZIndex = 4
	Actions_SavedCode.Parent = temp6
end
table.insert(Array_BrightText,Actions_SavedCode)

local __RegisterCodeSave_Deffered_Compile = function(Key:string,Source:string):()
	local script = Instance.new("ModuleScript")
	UpdateSourceAsync(ScriptEditorService,script,function():string
		return Source
	end)
	local try,compiled = pcall(require,script)
	if not Registered_CodeSaves[Key] then
		Destroy(script)
		return
	end
	if try and type(compiled)=="table" then
		CodeSave_compiled[Key]=compiled
		Destroy(script)
		return
	end
	CodeSave_compiled[Key]={}
	Destroy(script)
end


local RegisterCodeSave = function(Name:string,Code:string,Compiled:{any}?):()
	local Connect = Connect
	local Once = Once
	Registered_CodeSaves[Name]=Code
	local sizeStack = Stack_CodeSave+1
	Stack_CodeSave=sizeStack
	List.CanvasSize = UDim2.fromOffset(0,sizeStack*30)

	local OptionCode = Instance.new("ImageButton") do
		OptionCode.BackgroundColor3 = TabColor
		OptionCode.BorderSizePixel = 0
		OptionCode.Size = UDim2_new_1_i12_0_30
		OptionCode.ZIndex = 3
	end
	Connect(OptionCode.MouseButton1Click,function():()
		local _Selected_Color_Window = Selected_Color_Window
		if _Selected_Color_Window then
			_Selected_Color_Window.BackgroundColor3 = TabColor
		end
		OptionCode.BackgroundColor3 = SelectionColor
		Selected_Color_Window=OptionCode
		local Name = Name
		Selected_Color_Key=Name
		Actions_SavedCode.Text = Name
	end)
	table.insert(Array_Tab,OptionCode)
	local Name_lower = string.lower(Name)
	CodeSave_ForSearch[Name_lower]=OptionCode
	--[Children] {
	local OptionCode_Stroke = Instance.new("UIStroke") do
		OptionCode_Stroke.Color = StrokeColor
		OptionCode_Stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		OptionCode_Stroke.BorderStrokePosition = Enum.BorderStrokePosition.Center
		OptionCode_Stroke.Parent = OptionCode
	end
	table.insert(Array_Stroke,OptionCode_Stroke)


	local Title = Instance.new("TextLabel") do
		Title.BackgroundTransparency = 1
		Title.FontFace = Font_
		Title.Position = UDim2_fromOffset_10_0
		Title.Size = UDim2_new_1_i10_1_0
		Title.TextColor3 = BrightText
		Title.ClipsDescendants = true
		Title.TextSize = 30
		Title.TextTruncate = Enum.TextTruncate.SplitWord
		Title.Text = Name
		Title.TextXAlignment = Enum.TextXAlignment.Left
		Title.ZIndex = 4
		Title.Parent = OptionCode
	end
	table.insert(Array_BrightText,Title)
	Once(OptionCode.Destroying,function():()
		local needle = table.find(Array_Stroke,OptionCode_Stroke)::number
		table.remove(Array_Stroke,needle)
		needle = table.find(Array_BrightText,Title)::number
		table.remove(Array_BrightText,needle)
	end)

	OptionCode.Parent = List
	if Compiled then CodeSave_compiled[Name]=Compiled;return end
	if Code~="" then
		task.spawn(__RegisterCodeSave_Deffered_Compile,Name,Code)
		return
	end
	CodeSave_compiled[Name] = {}
end

local OpenScriptDocumentAsync = ScriptEditorService.OpenScriptDocumentAsync::(ScriptEditorService,script:LuaSourceContainer,options:{
	Temporary:boolean?;
	HighlightRange:{Start:{Line:number,Character:number},End:{Line:number,Character:number}}?
}?)->(boolean,string?)
local GetEditorSource = ScriptEditorService.GetEditorSource::(ScriptEditorService,script:LuaSourceContainer)->string

local temp5 = UDim2.fromOffset(30,30)

--Delete Script
temp2 = Instance.new("ImageButton") do
	temp2.AnchorPoint = Vector2.xAxis
	temp2.BackgroundTransparency = 1
	temp2.Image = "rbxassetid://90311334043956"
	temp2.Position = CacheArray[47]
	temp2.Size = temp5
	temp2.ZIndex = 4
	ImageButton_Hover(temp2,"Delete selected code save")
	temp2.Parent = temp6
end
Connect(temp2.MouseButton1Click,function():()
	local _Selected_Color_Key = Selected_Color_Key
	if not _Selected_Color_Key then
		local Window,Bar = CreateWindow("Deletion Request")
		Bar.ZIndex = ZIndex_Focus+1
		local Ok = CreateWarningWindow(Window,"No target is selected!","rbxassetid://101266206703626")
		--}
		Once(Ok.MouseButton1Click,function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://134189051248016",2)
		task.delay(5,Destroy,Bar)
		return 
	end

	local _Selected_Color_Window = Selected_Color_Window
	local Window,Bar = CreateWindow("Deletion Request")
	Bar.ZIndex = ZIndex_Focus+1

	local Ok = CreateWarningWindow(Window,"Are you sure want to permanently delete \""..(_Selected_Color_Key::string).."\"?","rbxassetid://101266206703626")

	--}
	Once(Ok.MouseButton1Click,function():()
		PlaySound("rbxassetid://135757009748193",1)
		Destroy(Bar)
		local sizeStack = Stack_CodeSave-1
		Stack_CodeSave=sizeStack
		List.CanvasSize = UDim2.fromOffset(0,sizeStack*30)
		Destroy(_Selected_Color_Window::ImageButton)
		local _Selected_Color_Key = _Selected_Color_Key::string
		Registered_CodeSaves[_Selected_Color_Key]=nil
		CodeSave_ForSearch[string.lower(_Selected_Color_Key)]=nil
		CodeSave_compiled[_Selected_Color_Key]=nil
		if Selected_Color_Key==_Selected_Color_Key then
			Selected_Color_Window=nil
			Selected_Color_Key=nil
			Actions_SavedCode.Text = ""
		end
		local script = CodeSave_liveEdits[_Selected_Color_Key::string]::LuaSourceContainer?
		if script then
			Destroy(script)
		end
	end)

end)


--SaveScript
temp2 = Instance.new("ImageButton") do
	temp2.AnchorPoint = Vector2.xAxis
	temp2.BackgroundTransparency = 1
	temp2.Image = "rbxassetid://114795859731835"
	temp2.Position = UDim2.new(1,-74,0,60)
	temp2.Size = temp5
	temp2.ZIndex = 4
	ImageButton_Hover(temp2,"Save changes to the selected code save")
	temp2.Parent = temp6
end
Connect(temp2.MouseButton1Click,function():()
	local _Selected_Color_Key = Selected_Color_Key
	if not _Selected_Color_Key then
		local Window,Bar = CreateWindow("Script Save")
		Bar.ZIndex = ZIndex_Focus+1
		local Ok = CreateWarningWindow(Window,"No target is selected!","rbxassetid://101266206703626")

		--}
		Once(Ok.MouseButton1Click,function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://134189051248016",2)
		task.delay(5,Destroy,Bar)
		return 
	end
	local live = CodeSave_liveEdits[_Selected_Color_Key]
	local ScriptEditorService = ScriptEditorService
	if not live then
		local Window,Bar = CreateWindow("Script Save")
		Bar.ZIndex = ZIndex_Focus+1
		local Ok = CreateWarningWindow(Window,"No live changes detected!","rbxassetid://101266206703626")
		Once(Ok.MouseButton1Click,function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://134189051248016",2)
		task.delay(5,Destroy,Bar)
		return
	end

	local Code = GetEditorSource(ScriptEditorService,live)
	Registered_CodeSaves[_Selected_Color_Key]=Code

	local script = Instance.new("ModuleScript")
	UpdateSourceAsync(ScriptEditorService,script,function():string
		return Code
	end)
	local try,compiled = pcall(require,script)
	if try and type(compiled)=="table" then
		CodeSave_compiled[_Selected_Color_Key]=compiled
	else
		CodeSave_compiled[_Selected_Color_Key]={}
	end
	Destroy(script)

	do--Window
		local Window,Bar = CreateWindow("Script Save")
		Bar.ZIndex = ZIndex_Focus+1
		local Ok = CreateWarningWindow(Window,"Success!","rbxassetid://116737068396089")
		Once(Ok.MouseButton1Click,function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://118264684563077",1)
		task.delay(5,Destroy,Bar)
	end
end)
--ScriptOpen
temp2 = Instance.new("ImageButton") do
	temp2.AnchorPoint = Vector2.xAxis
	temp2.BackgroundTransparency = 1
	temp2.Image = "rbxassetid://133096250636992"
	temp2.Position = UDim2.new(1,-44,0,60)
	temp2.Size = temp5
	temp2.ZIndex = 4
	ImageButton_Hover(temp2,"Open the selected code save")
	temp2.Parent = temp6
end
Connect(temp2.MouseButton1Click,function():()
	local _Selected_Color_Key = Selected_Color_Key
	if not _Selected_Color_Key then
		local Window,Bar = CreateWindow("Script Open")
		Bar.ZIndex = ZIndex_Focus+1
		local Ok = CreateWarningWindow(Window,"No target is selected!","rbxassetid://101266206703626")
		Once(Ok.MouseButton1Click,function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://134189051248016",2)
		task.delay(5,Destroy,Bar)
		return 
	end
	local live = CodeSave_liveEdits[_Selected_Color_Key]
	local ScriptEditorService = ScriptEditorService
	if live then
		OpenScriptDocumentAsync(ScriptEditorService,live)
		return
	end
	local script = Instance.new("ModuleScript")
	script.Name = "Script:".._Selected_Color_Key.."_"..UserName
	script.Archivable = false
	script.Parent = game
	CodeSave_liveEdits[_Selected_Color_Key]=script
	Once(GetPropertyChangedSignal(script,"Parent"),function():()
		CodeSave_liveEdits[_Selected_Color_Key]=nil
	end)
	UpdateSourceAsync(ScriptEditorService,script,function():string
		return Registered_CodeSaves[_Selected_Color_Key]
	end)
	OpenScriptDocumentAsync(ScriptEditorService,script)

end)


EntryPtr+=4--entry for code saves
--[[
{Code saves: number of them:Name lengh, string;
Code lengh, string}[U16][U8][String][U32][String]

]]
temp = buffer.readu16(PluginData,EntryPtr)
temp2 = 0--slots completed
EntryPtr+=2
while temp2 < temp do
	temp2+=1
	--repeat while not all slots loaded
	local temp1 = buffer.readu8(PluginData,EntryPtr)
	EntryPtr+=1
	local Name = buffer.readstring(PluginData,EntryPtr,temp1)
	EntryPtr+=temp1
	temp1 = buffer.readu32(PluginData,EntryPtr)
	EntryPtr+=4
	local Code = buffer.readstring(PluginData,EntryPtr,temp1)
	EntryPtr+=temp1
	RegisterCodeSave(Name,Code)
end

GenerateQT_Style_Scrollbar(List,1,CacheArray[48],CacheArray[49],CacheArray[50],temp6,function():number
	return Stack_CodeSave*30
end,CacheArray[7]::UDim2)



temp = Instance.new("UIStroke",temp6)
temp.Color = StrokeColor
table.insert(Array_Stroke,temp)
local Search_Code = Instance.new("TextBox") do
	Search_Code.BackgroundTransparency = 1
	Search_Code.FontFace = Font_
	Search_Code.PlaceholderText = "Search 🔍"
	Search_Code.Position = CacheArray[24]
	Search_Code.Size = CacheArray[51]
	Search_Code.Text = ""
	Search_Code.TextColor3 = BrightText
	Search_Code.TextSize = 25
	Search_Code.ClipsDescendants = true
	table.insert(Array_BrightText,Search_Code)

	Search_Code.ZIndex = 3
	Search_Code.Parent = temp6
end
--}
Connect(GetPropertyChangedSignal(Search_Code,"Text"),function():()
	local text = string.lower(Search_Code.Text)
	for i,v in FindBestGuess(text,CodeSave_ForSearch,Stack_CodeSave) do
		v.LayoutOrder = i
	end
end)

local UDim_new_1_0 = UDim.new(1,0)
--temp6 = CacheArray[5]

--NewCodeSnippet
temp = Instance.new("TextButton") do
	temp.AnchorPoint = Vector2.one
	temp.BackgroundColor3 = TabColor
	table.insert(Array_Tab,temp)
	temp.BorderSizePixel = 0
	temp.FontFace = Font_
	temp.Position = CacheArray[52]
	temp.Size = CacheArray[5]
	temp.Text = "+"
	temp.TextColor3 = BrightText
	table.insert(Array_BrightText,temp)
	temp.TextSize = 50
	temp.ZIndex = 2
	temp.Parent = temp6
end
temp2 = Instance.new("UICorner") do
	temp2.CornerRadius = UDim_new_1_0
	temp2.Parent = temp
end
temp2 = Instance.new("UIStroke") do
	temp2.Color = BrightText
	table.insert(Array_ColorStroke,temp2)
	temp2.Thickness = 2
	temp2.Parent = temp
end

Connect(temp.MouseButton1Click,function():()
	local Connect = Connect
	local Window,Bar = CreateWindow("Create Code Save")
	Bar.ZIndex = ZIndex_Focus+1

	local Ok = Instance.new("TextButton") do
		Ok.AnchorPoint = Vector2_Half_One
		Ok.BackgroundColor3 = Color3_White
		Ok.BorderSizePixel = 0
		Ok.FontFace = Font_
		Ok.Position = Ok_Pos
		Ok.Size = Ok_Size
		Ok.Text = "Ok"
		Ok.TextColor3 = Color3_Black
		Ok.TextSize = 50
		Ok.ZIndex = 10
	end
	--[Children] {
	do--Visual instances
		local temp3 = Instance.new("UIGradient") do
			temp3.Color = Window_Gradient
			temp3.Rotation = -90
			temp3.Parent = Ok
		end
		temp3 = Instance.new("UIStroke") do
			temp3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			temp3.BorderOffset = UDim_new_0_2
			temp3.Transparency = 0.9
			temp3.ZIndex = 9
			temp3.Parent = Ok
		end
		temp3 = Instance.new("UIStroke") do
			temp3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			temp3.BorderOffset = UDim_new_0_1
			temp3.Transparency = 0.75
			temp3.ZIndex = 9
			temp3.Parent = Ok
		end
		temp3 = Instance.new("UIStroke") do
			temp3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			temp3.Transparency = 0.5
			temp3.ZIndex = 9
			temp3.Parent = Ok
		end
		temp3 = Instance.new("UIStroke") do
			temp3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			temp3.BorderOffset = UDim_new_0_3
			temp3.Transparency = 0.95
			temp3.ZIndex = 9
			temp3.Parent = Ok
		end
	end
	local InputField = Instance.new("TextBox") do
		InputField.AnchorPoint = Vector2_Half_Zero
		InputField.BackgroundColor3 = Color3_White
		InputField.BorderSizePixel = 0
		InputField.FontFace = Font_
		InputField.PlaceholderText = "Type Name here"
		InputField.Position = AreYouSure_Pos
		InputField.Size = CacheArray[27]
		InputField.Text = ""
		InputField.TextColor3 = Color3_Black
		InputField.TextSize = 40
		InputField.ClipsDescendants = true
		InputField.ClearTextOnFocus = false
		InputField.ZIndex = 10
	end
	do--Visual instances
		local temp3 = Instance.new("UIGradient") do
			temp3.Color = Window_Gradient
			temp3.Rotation = -90
			temp3.Parent = InputField
		end
		temp3 = Instance.new("UIStroke") do
			temp3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			temp3.BorderOffset = UDim_new_0_2
			temp3.Transparency = 0.9
			temp3.ZIndex = 9
			temp3.Parent = InputField
		end
		temp3 = Instance.new("UIStroke") do
			temp3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			temp3.BorderOffset = UDim_new_0_1
			temp3.Transparency = 0.75
			temp3.ZIndex = 9
			temp3.Parent = InputField
		end
		temp3 = Instance.new("UIStroke") do
			temp3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			temp3.Transparency = 0.5
			temp3.ZIndex = 9
			temp3.Parent = InputField
		end
		temp3 = Instance.new("UIStroke") do
			temp3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			temp3.BorderOffset = UDim_new_0_3
			temp3.Transparency = 0.95
			temp3.ZIndex = 9
			temp3.Parent = InputField
		end
	end

	Connect(Ok.MouseButton1Click,function():()
		PlaySound("rbxassetid://135757009748193",1)
		local text = string.sub(InputField.Text::string,1,255)
		if Registered_CodeSaves[text] or CodeSave_ForSearch[string.lower(text)] then
			warn("[PrePack]: This name already exists!")
			local _Window,_Bar = CreateWindow("Duplicate Name Error")
			_Bar.ZIndex = ZIndex_Focus+1
			local _Ok = CreateWarningWindow(_Window,"The current key: \""..text.."\" already exists!","rbxassetid://101266206703626")


			Once(_Ok.MouseButton1Click,function():()
				Destroy(_Bar)
			end)
			PlaySound("rbxassetid://134189051248016",2)
			task.delay(5,Destroy,_Bar)
			return
		end
		RegisterCodeSave(text,"")
		Destroy(Bar)
	end)

	Ok.Parent = Window
	InputField.Parent = Window
end)

--SavedBinaryLayout
local temp7 = Instance.new("Frame") do
	temp7.BackgroundTransparency = 1
	temp7.Position = CacheArray[28]
	temp7.Size = CacheArray[17]
	temp7.Parent = Templates
end
temp = Instance.new("Frame") do
	temp.BorderColor3 = StrokeColor
	temp.BackgroundColor3 = TabColor
	temp.Position = CacheArray[21]
	temp.Size = CacheArray[46]
	temp.ZIndex = 1
	temp.Parent = temp7
end
table.insert(Array_Tab,temp)
local Actions_BanaryLayout = Instance.new("TextLabel") do
	Actions_BanaryLayout.BackgroundTransparency = 1
	Actions_BanaryLayout.FontFace = Font_
	Actions_BanaryLayout.Position = CacheArray[23]
	Actions_BanaryLayout.Size = UDim2.new(1,-54,0,30)
	Actions_BanaryLayout.TextColor3 = BrightText
	Actions_BanaryLayout.TextSize = 30
	Actions_BanaryLayout.ClipsDescendants = true
	Actions_BanaryLayout.TextXAlignment = Enum.TextXAlignment.Left
	Actions_BanaryLayout.TextTruncate = Enum.TextTruncate.SplitWord
	Actions_BanaryLayout.Text = ""
	Actions_BanaryLayout.ZIndex = 4
	Actions_BanaryLayout.Parent = temp7
end
table.insert(Array_BrightText,Actions_BanaryLayout)
--[Children] {
local List_1 = Instance.new("ScrollingFrame") do
	table.insert(Array_ScrollingFrame,List_1)
	List_1.Active = true
	List_1.BackgroundTransparency = 1
	List_1.Position = CacheArray[19]
	List_1.ScrollBarImageTransparency = 1
	List_1.ScrollingEnabled = false
	List_1.Size = CacheArray[45]
	List_1.ZIndex = 2
	List_1.Parent = temp7
end
--[Children] {
temp = Instance.new("UIStroke")
temp.Color = StrokeColor
table.insert(Array_Stroke,temp)
temp.Parent = List_1
temp = Instance.new("UIListLayout") do
	temp.SortOrder = Enum.SortOrder.LayoutOrder
	temp.Parent = List_1
end


temp = Instance.new("UIStroke")
temp.Color = StrokeColor
table.insert(Array_Stroke,temp)
temp.Parent = temp7
--BinaryLayout
temp = Instance.new("TextLabel") do
	temp.TextColor3 = BrightText
	table.insert(Array_BrightText,temp)
	temp.BackgroundTransparency = 1
	temp.FontFace = Font_
	temp.Position = CacheArray[18]
	temp.Size = CacheArray[44]
	temp.Text = "Binary Layout"
	temp.TextColor3 = BrightText
	temp.TextSize = 40
	temp.ClipsDescendants = true
	table.insert(Array_BrightText,temp)

	temp.TextXAlignment = Enum.TextXAlignment.Left
	temp.ZIndex = 2
	temp.Parent = temp7
end






local LayoutEditor = Instance.new("Frame") do
	LayoutEditor.BackgroundTransparency = 1
	LayoutEditor.ZIndex = -6
	LayoutEditor.Parent = Main
end
--[Children] {
local List_2 = Instance.new("ScrollingFrame") do
	table.insert(Array_ScrollingFrame,List_2)
	List_2.Active = true
	List_2.BackgroundTransparency = 1
	List_2.CanvasSize = CacheArray[6]
	List_2.Position = CacheArray[19]
	List_2.Size = CacheArray[29]
	List_2.ScrollBarImageTransparency = 1
	List_2.ScrollingEnabled = false
	List_2.ZIndex = -4
	List_2.Parent = LayoutEditor
end
--[Children] {
temp = Instance.new("UIStroke") do
	temp.Color = StrokeColor
	table.insert(Array_Stroke,temp)
	temp.Parent = List_2
end
temp = Instance.new("UIListLayout") do
	temp.SortOrder = Enum.SortOrder.LayoutOrder
	temp.Parent = List_2
end



temp = Instance.new("TextLabel") do
	temp.TextColor3 = BrightText
	table.insert(Array_BrightText,temp)
	temp.BackgroundTransparency = 1
	temp.FontFace = Font_
	temp.Position = CacheArray[18]
	temp.Size = UDim2.new(1,-100,0,50)
	temp.Text = "Layout Editor"
	temp.TextColor3 = BrightText
	table.insert(Array_BrightText,temp)
	temp.TextSize = 40
	temp.ClipsDescendants = true
	temp.TextXAlignment = Enum.TextXAlignment.Left
	temp.ZIndex = -5
	temp.Parent = LayoutEditor
end



--Separator
temp2 = Instance.new("Frame") do
	temp2.BackgroundColor3 = TabColor
	temp2.BorderColor3 = StrokeColor
	table.insert(Array_Tab,temp2)
	table.insert(Array_ScrollingFrame,temp2)
	temp2.Position = CacheArray[21]
	temp2.Size = CacheArray[52]
	temp2.ZIndex = -5
	temp2.Parent = LayoutEditor
end
--[Children] {
--FormatLabel
temp = Instance.new("Frame") do
	temp.BackgroundTransparency = 1
	temp.Size = UDim2.new(1,-14,1,0)
	temp.ZIndex = -4
	temp.Parent = temp2
end
--[Children] {
temp2 = Instance.new("UIListLayout") do
	temp2.FillDirection = Enum.FillDirection.Horizontal
	temp2.SortOrder = Enum.SortOrder.LayoutOrder
	temp2.Parent = temp
end
local temp4 = UDim2.new(0,5,0.8,0)
local KeyCount = Instance.new("TextLabel") do
	KeyCount.TextColor3 = BrightText
	table.insert(Array_BrightText,KeyCount)
	KeyCount.BackgroundTransparency = 1
	KeyCount.Size = CacheArray[30]
	KeyCount.Text = "0"
	KeyCount.TextScaled = true
	KeyCount.ZIndex = -3
	KeyCount.Parent = temp
end
temp3 = Instance.new("Frame") do
	temp3.BackgroundTransparency = 1
	temp3.Size = UDim2.new(0,8,1,0)
	temp3.Parent = temp
end
--[Children] {
temp2 = Instance.new("Frame") do
	temp2.BackgroundColor3 = BrightText
	temp2.BorderSizePixel = 0
	table.insert(Array_ColorFrame,temp2)
	temp2.AnchorPoint = Vector2_Half
	temp2.Position = CacheArray[9]
	temp2.Size = temp4
	temp2.ZIndex = -2
	temp2.Parent = temp3
end
--}
temp2 = Instance.new("TextLabel") do
	temp2.TextColor3 = BrightText
	table.insert(Array_BrightText,temp2)
	temp2.BackgroundTransparency = 1
	temp2.FontFace = Font_
	temp2.Size = UDim2.new(0.2,-16,1,0)
	temp2.Text = "Key"
	temp2.TextScaled = true
	temp2.ZIndex = -3
	temp2.Parent = temp
end

temp3 = Instance.new("Frame") do
	temp3.BackgroundTransparency = 1
	temp3.Size = CacheArray[53]
	temp3.Parent = temp
end
--[Children] {
temp2 = Instance.new("Frame") do
	temp2.BackgroundColor3 = BrightText
	temp2.BorderSizePixel = 0
	table.insert(Array_ColorFrame,temp2)
	temp2.AnchorPoint = Vector2_Half
	temp2.Position = CacheArray[9]
	temp2.Size = temp4
	temp2.ZIndex = -2
	temp2.Parent = temp3
end
--}
temp3 = Instance.new("TextLabel") do
	temp3.TextColor3 = BrightText
	table.insert(Array_BrightText,temp3)
	temp3.BackgroundTransparency = 1
	temp3.FontFace = Font_
	temp3.Size = UDim2.new(0.4,-16,1,0)
	temp3.Text = "Data Type"
	temp3.TextScaled = true
	temp3.ZIndex = -3
	temp3.Parent = temp
end
temp3 = Instance.new("Frame") do
	temp3.BackgroundTransparency = 1
	temp3.Size = CacheArray[53]
	temp3.Parent = temp
end
--[Children] {
temp2 = Instance.new("Frame") do
	temp2.BackgroundColor3 = BrightText
	temp2.BorderSizePixel = 0
	table.insert(Array_ColorFrame,temp2)
	temp2.AnchorPoint = Vector2_Half
	temp2.Position = CacheArray[9]
	temp2.Size = temp4
	temp2.ZIndex = -2
	temp2.Parent = temp3
end
--}
temp3 = Instance.new("TextLabel") do
	temp3.TextColor3 = BrightText
	table.insert(Array_BrightText,temp3)
	temp3.BackgroundTransparency = 1
	temp3.FontFace = Font_
	temp3.Size = UDim2.new(0.3,-16,1,0)
	temp3.Text = "Default Value"
	temp3.TextScaled = true
	temp3.ZIndex = -3
	temp3.Parent = temp
end
temp3 = Instance.new("Frame") do
	temp3.BackgroundTransparency = 1
	temp3.Size = CacheArray[53]
	temp3.Parent = temp
end
--[Children] {
temp2 = Instance.new("Frame") do
	temp2.BackgroundColor3 = BrightText
	temp2.BorderSizePixel = 0
	table.insert(Array_ColorFrame,temp2)
	temp2.AnchorPoint = Vector2_Half
	temp2.Position = CacheArray[9]
	temp2.Size = temp4
	temp2.ZIndex = -2
	temp2.Parent = temp3
end
--}

--}
--}








type Layout = {[number]:buffer}

local Registered_BinaryLayout = {}::{[string]:Layout}
local Stack_BinaryLayout = 0
local Selected_Color_Key_BinaryLayout:string?
local BinaryLayout_ForSearch = {}::{[string]:ImageButton}--Lower case
local LiveBinaryFields = {}::{[number]:ImageButton}
local ByteConsumptionFields = {}::{[number]:TextLabel}
local IndexChangedSignal = {}::{[number]:(number)->()}

local SelectedBinaryField_Index:number?=nil

local IntegratedCallback_OrderChange = function(Layout:Layout,ByteConsumptionFields:{[number]:TextLabel}):()
	local rep = 0
	local previous:string?=nil
	for i,v in Layout do
		local a = buffer.readu8(v,0)+1
		local DataType = buffer.readstring(v,a+1,buffer.readu8(v,a))
		if DataType==previous then
			rep+=1
		else
			rep=0
		end
		if DataType=="U8 BitPack" then
			local rep = rep % 8
			local str = if rep==0 then "👑1" else "🧺"..tostring(rep)
			ByteConsumptionFields[i].Text = str
		elseif DataType=="U16 BitPack" then
			local rep = rep % 16
			local str = if rep==0 then "👑2" else "🧺"..tostring(rep)
			ByteConsumptionFields[i].Text = str
		elseif DataType=="U32 BitPack" then
			local rep = rep % 32
			local str = if rep==0 then "👑4" else "🧺"..tostring(rep)
			ByteConsumptionFields[i].Text = str
		end

		previous=DataType
	end
end
local Callback_OrderChange:typeof(IntegratedCallback_OrderChange)=IntegratedCallback_OrderChange

local Stack_LayoutFields = 0

local CreateLayoutField = function(Index:number,Key:string,DataType:string,DefaultValue:string,Layout:Layout):()
	local Font_ = Font_
	local CacheArray = CacheArray

	local cache_UDim2_fromScale_0_25__0_5 = CacheArray[1]

	local RecompileStruct = function():()
		local Key = Key
		local DataType = DataType
		local DefaultValue = DefaultValue

		local Key_len = #Key
		local DataType_len = #DataType
		local Offset = Key_len + 2
		local Offset_2 = Offset + DataType_len

		local buff = buffer.create(Offset_2 + #DefaultValue)

		buffer.writeu8(buff, 0, Key_len)
		buffer.writestring(buff, 1, Key)
		buffer.writeu8(buff, Key_len + 1, DataType_len)
		buffer.writestring(buff, Offset, DataType)
		buffer.writestring(buff, Offset_2, DefaultValue)

		Layout[Index]=buff
	end

	local LayoutField = Instance.new("ImageButton") do
		LayoutField.BackgroundColor3 = TabColor
		LayoutField.AutoButtonColor = false
		LayoutField.LayoutOrder = Index
		LayoutField.BorderColor3 = StrokeColor
		LayoutField.Size = CacheArray[54]
		LayoutField.ZIndex = -4
		table.insert(Array_Tab,LayoutField)
		table.insert(Array_ScrollingFrame,LayoutField)
	end
	LiveBinaryFields[Index]=LayoutField
	Connect(LayoutField.MouseButton1Click,function():()
		local _SelectedBinaryField_Window = SelectedBinaryField_Window
		if _SelectedBinaryField_Window then
			_SelectedBinaryField_Window.BackgroundColor3 = TabColor
		end
		LayoutField.BackgroundColor3 = SelectionColor
		SelectedBinaryField_Window=LayoutField
		SelectedBinaryField_Index=Index
	end)

	--[Children] {
	local temp = Instance.new("UIListLayout") do
		temp.FillDirection = Enum.FillDirection.Horizontal
		temp.SortOrder = Enum.SortOrder.LayoutOrder
		temp.Parent = LayoutField
	end
	local temp1 = Instance.new("Frame") do
		temp1.BackgroundTransparency = 1
		temp1.Size = CacheArray[30]
		temp1.ZIndex = -3
		temp1.Parent = LayoutField
	end
	--[Children] {
	local ByteConsumption = Instance.new("TextLabel") do
		ByteConsumption.BackgroundTransparency = 1
		ByteConsumption.FontFace = Font_
		ByteConsumption.Size = CacheArray[31]
		ByteConsumption.Text = ByteConsumption_LabelText[DataType] or "?"
		ByteConsumption.TextColor3 = BrightText
		table.insert(Array_BrightText,ByteConsumption)
		ByteConsumptionFields[Index]=ByteConsumption
		ByteConsumption.TextScaled = true
		ByteConsumption.ZIndex = -2
		ByteConsumption.Parent = temp1
	end
	--Up
	temp = Instance.new("TextButton") do
		temp.BackgroundTransparency = 1

		temp.FontFace = Font_
		temp.Position = CacheArray[32]
		temp.Size = cache_UDim2_fromScale_0_25__0_5
		temp.Text = "⬆️"
		temp.TextScaled = true
		temp.ZIndex = -2
		temp.Parent = temp1
	end
	local func = function(new_index:number):()
		Index=new_index
	end
	IndexChangedSignal[Index]=func

	Connect(temp.MouseButton1Click,function():()
		--Up
		local Layout = Layout
		local Index=Index
		local Up = Index-1
		local Peek = LiveBinaryFields[Up]
		if not Peek then return end
		local _SelectedBinaryField_Index = SelectedBinaryField_Index
		if _SelectedBinaryField_Index==Index then
			SelectedBinaryField_Index=Up
		end

		LayoutField.LayoutOrder = Up
		Peek.LayoutOrder = Index
		LiveBinaryFields[Up]=LayoutField
		LiveBinaryFields[Index]=Peek

		Peek = ByteConsumptionFields[Up]
		ByteConsumptionFields[Index]=Peek
		ByteConsumptionFields[Up]=ByteConsumption

		Peek = Layout[Up]
		Layout[Up]=Layout[Index]
		Layout[Index]=Peek

		--calling
		Peek = IndexChangedSignal[Up]
		IndexChangedSignal[Up]=func
		IndexChangedSignal[Index]=Peek
		Peek(Index)
		func(Up)
		Callback_OrderChange(Layout,ByteConsumptionFields)
	end)
	temp = Instance.new("TextButton") do
		temp.BackgroundTransparency = 1

		temp.FontFace = Font_
		temp.Position = CacheArray[77]
		temp.Size = cache_UDim2_fromScale_0_25__0_5
		temp.Text = "⬇️"
		temp.TextScaled = true
		temp.ZIndex = -2
		temp.Parent = temp1
	end
	Connect(temp.MouseButton1Click,function():()
		--Down
		local Layout = Layout
		local Index=Index
		local Down = Index+1
		local Peek = LiveBinaryFields[Down]
		if not Peek then return end
		local _SelectedBinaryField_Index = SelectedBinaryField_Index
		if _SelectedBinaryField_Index==Index then
			SelectedBinaryField_Index=Down
		end
		LayoutField.LayoutOrder = Down
		Peek.LayoutOrder = Index
		LiveBinaryFields[Down]=LayoutField
		LiveBinaryFields[Index]=Peek

		Peek = ByteConsumptionFields[Down]
		ByteConsumptionFields[Index]=Peek
		ByteConsumptionFields[Down]=ByteConsumption

		Peek = Layout[Down]
		Layout[Down]=Layout[Index]
		Layout[Index]=Peek

		--calling
		Peek = IndexChangedSignal[Down]
		IndexChangedSignal[Down]=func
		IndexChangedSignal[Index]=Peek
		Peek(Index)
		func(Down)
		Callback_OrderChange(Layout,ByteConsumptionFields)
	end)
	--}
	temp1 = Instance.new("Frame") do
		temp1.BackgroundTransparency = 1
		temp1.Size = CacheArray[33]
		temp1.ZIndex = -3
		temp1.Parent = LayoutField
	end
	local UDim2_new_1__i16__1__i16 = CacheArray[55]
	--[Children] {
	local FieldName = Instance.new("TextBox") do
		FieldName.AnchorPoint = Vector2_Half
		FieldName.BackgroundColor3 = InputFieldBackground
		FieldName.BorderColor3 = InputFieldBorder
		table.insert(Array_InputField,FieldName)
		table.insert(Array_FieldBorder,FieldName)
		FieldName.FontFace = Font_
		FieldName.PlaceholderText = "Field Name"
		FieldName.Position = CacheArray[9]
		FieldName.Size = UDim2_new_1__i16__1__i16
		FieldName.ClearTextOnFocus = false
		FieldName.TextXAlignment = Enum.TextXAlignment.Left
		FieldName.Text = Key
		FieldName.TextColor3 = BrightText
		table.insert(Array_BrightText,FieldName)
		FieldName.TextScaled = true
		FieldName.ZIndex = -2
		FieldName.Parent = temp1
	end
	--}
	Connect(FieldName.FocusLost,function():()
		local text = string.sub(FieldName.Text,0,255)
		FieldName.Text = text
		Key = text
		RecompileStruct()
	end)

	local temp2 = Instance.new("Frame") do
		temp2.BackgroundTransparency = 1
		temp2.Size = CacheArray[34]
		temp2.ZIndex = -3
		temp2.Parent = LayoutField
	end
	--[Children] {
	temp = Instance.new("TextButton") do
		temp.AnchorPoint = CacheArray[4]
		temp.BackgroundColor3 = Color3_Blue
		temp.BorderSizePixel = 0
		temp.FontFace = Font_
		temp.Position = CacheArray[56]
		temp.Size = CacheArray[35]
		temp.Text = "?"
		temp.TextColor3 = Color3_White
		temp.TextScaled = true
		temp.ZIndex = -2
		temp.Parent = temp2
	end
	Connect(temp.MouseButton1Click,function():()
		local Window,Bar = CreateWindow("Binary Layout Information")
		Bar.ZIndex = ZIndex_Focus+1
		local Ok = CreateWarningWindow(Window,BinaryLayout_LabelText[DataType] or "?","rbxassetid://133096250636992")
		Once(Ok.MouseButton1Click,function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
	end)
	--[Children] {
	temp1 = Instance.new("UICorner") do
		temp1.CornerRadius = UDim_new_1_0
		temp1.Parent = temp
	end
	temp1 = Instance.new("UIStroke") do
		temp1.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp1.Color = Color3_Blue_Click
		temp1.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
		temp1.Thickness = 0.1
		temp1.Parent = temp
	end
	Instance.new("UIAspectRatioConstraint",temp)
	--}
	local UDim2_fromOffset_8_8 = CacheArray[25]
	local UDim2_new_0_9__i24__1__i16 = CacheArray[57]
	local DatatypeInput = Instance.new("TextBox") do
		DatatypeInput.BackgroundTransparency = 1
		DatatypeInput.ClearTextOnFocus = false
		DatatypeInput.FontFace = Font_
		DatatypeInput.Position = UDim2_fromOffset_8_8
		DatatypeInput.Size = UDim2_new_0_9__i24__1__i16
		DatatypeInput.Text = ""
		DatatypeInput.TextColor3 = Color3_Red
		DatatypeInput.TextScaled = true
		DatatypeInput.TextXAlignment = Enum.TextXAlignment.Left
		DatatypeInput.ZIndex = -1
		DatatypeInput.Parent = temp2
	end

	local Datatype_Label = Instance.new("TextLabel") do
		Datatype_Label.BackgroundColor3 = InputFieldBackground
		Datatype_Label.BorderColor3 = InputFieldBorder
		table.insert(Array_InputField,Datatype_Label)
		table.insert(Array_FieldBorder,Datatype_Label)
		table.insert(Array_BrightText,Datatype_Label)
		Datatype_Label.FontFace = Font_
		Datatype_Label.Position = UDim2_fromOffset_8_8
		Datatype_Label.Size = UDim2_new_0_9__i24__1__i16
		Datatype_Label.Text = DataType
		Datatype_Label.TextColor3 = BrightText
		Datatype_Label.TextScaled = true
		Datatype_Label.TextXAlignment = Enum.TextXAlignment.Left
		Datatype_Label.ZIndex = -2
		Datatype_Label.Parent = temp2
	end



	local List_Options = {}::{[string]:TextButton}
	local _Options:ScrollingFrame

	Connect(DatatypeInput.FocusLost,function(enter:boolean):()
		Datatype_Label.TextTransparency = 0
		RecompileStruct()
		ByteConsumption.Text = ByteConsumption_LabelText[DataType] or "?"
		Callback_OrderChange(Layout,ByteConsumptionFields)
		if enter then
			Destroy(_Options)
			table.clear(List_Options)
			DatatypeInput.Text = ""
			return
		end
		task.delay(0.25,Destroy,_Options)
		table.clear(List_Options)
		DatatypeInput.Text = ""
	end)

	Connect(DatatypeInput.Focused,function():()
		local DatatypeInput = DatatypeInput
		Datatype_Label.TextTransparency = 0.75
		local size = CacheArray[51]
		local ButtonColor = ButtonColor
		local BrightText = BrightText
		local Once = Once
		local RecompileStruct = RecompileStruct

		local mouse_Y = (Widget:GetRelativeMousePosition()).Y::number
		local mid = Main.AbsoluteSize.Y*0.5
		local AbsolutePos = DatatypeInput.AbsolutePosition::Vector2
		local AbsoluteSize = DatatypeInput.AbsoluteSize::Vector2
		local AbsoluteSize_Y = AbsoluteSize.Y::number

		DatatypeInput.Text = DataType

		local Options = Instance.new("ScrollingFrame") do
			_Options=Options
			Options.Active = true
			Options.BackgroundTransparency = 1
			Options.ScrollBarImageTransparency = 1
			Options.Size = UDim2.fromOffset(AbsoluteSize.X,125)
			Options.ZIndex = 999
			Options.CanvasSize = UDim2.fromOffset(0,Datatypes__len*25)
		end


		--end)

		if mouse_Y < mid then
			Options.Position = UDim2.fromOffset(AbsolutePos.X,AbsolutePos.Y+AbsoluteSize_Y)
		else
			Options.Position = UDim2.fromOffset(AbsolutePos.X,AbsolutePos.Y)
			Options.AnchorPoint = Vector2.yAxis
		end
		--local UIListLayout = Instance.new("UIListLayout") do
		--end

		local __Index = 0
		for i in Datatypes_Func_List do
			local Option = Instance.new("TextButton") do
				Option.BackgroundColor3 = ButtonColor
				Option.BorderSizePixel = 0
				Option.FontFace = Font_
				Option.Size = size
				Option.Position = UDim2.fromOffset(0,__Index*25)
				Option.TextColor3 = BrightText
				Option.Text = i
				Option.ClipsDescendants = true
				Option.TextSize = 20
			end
			Once(Option.MouseButton1Click,function():()
				local i = i
				Destroy(Options)
				DataType=i
				Datatype_Label.Text = i
				RecompileStruct()
				ByteConsumption.Text = ByteConsumption_LabelText[i] or "?"
				Callback_OrderChange(Layout,ByteConsumptionFields)
			end)
			List_Options[i]=Option
			Option.Parent = Options
			__Index+=1
		end

		Options.Parent = Widget
		TrackDropdown(Options,DatatypeInput)
	end)
	Connect(GetPropertyChangedSignal(DatatypeInput,"Text"),function():()
		local text = DatatypeInput.Text::string
		if text=="" then return end
		local _text = string.lower(text)
		local Results = FindBestGuess(_text,Datatypes_Lower_All,Datatypes__len)
		local res = Results[1]::string
		DataType=res
		Datatype_Label.Text = res
		for i,v in Results do
			List_Options[v].Position = UDim2.fromOffset(0,(i-1)*25)
		end
	end)


	--}
	temp2 = Instance.new("Frame") do
		temp2.BackgroundTransparency = 1
		temp2.Size = CacheArray[36]
		temp2.ZIndex = -3
		temp2.Parent = LayoutField
	end
	--[Children] {
	local Fallback = Instance.new("TextBox") do
		Fallback.AnchorPoint = Vector2_Half
		Fallback.BackgroundColor3 = InputFieldBackground
		Fallback.BorderColor3 = InputFieldBorder
		table.insert(Array_FieldBorder,Fallback)
		table.insert(Array_InputField,Fallback)
		Fallback.FontFace = Font_
		Fallback.ClearTextOnFocus = false
		Fallback.PlaceholderText = "Fallback Value"
		Fallback.Position = CacheArray[9]
		Fallback.Size = UDim2_new_1__i16__1__i16
		Fallback.Text = DefaultValue
		Fallback.TextColor3 = BrightText
		table.insert(Array_BrightText,Fallback)
		Fallback.TextScaled = true
		Fallback.ZIndex = -2
		Fallback.Parent = temp2
	end
	--}
	--}
	Connect(Fallback.FocusLost,function():()
		local text = string.sub(Fallback.Text,0,255)
		Fallback.Text = text
		DefaultValue = text
		RecompileStruct()
	end)




	Once(LayoutField.Destroying,function():()

		local needle = table.find(Array_Tab,LayoutField)::number
		table.remove(Array_Tab,needle)
		needle = table.find(Array_ScrollingFrame,LayoutField)::number
		table.remove(Array_ScrollingFrame,needle)
		needle = table.find(Array_BrightText,ByteConsumption)::number
		table.remove(Array_BrightText,needle)
		needle = table.find(Array_InputField,FieldName)::number
		table.remove(Array_InputField,needle)
		needle = table.find(Array_FieldBorder,FieldName)::number
		table.remove(Array_FieldBorder,needle)
		needle = table.find(Array_InputField,Datatype_Label)::number
		table.remove(Array_InputField,needle)
		needle = table.find(Array_FieldBorder,Datatype_Label)::number
		table.remove(Array_FieldBorder,needle)
		needle = table.find(Array_BrightText,Datatype_Label)::number
		table.remove(Array_BrightText,needle)
		needle = table.find(Array_BrightText,Fallback)::number
		table.remove(Array_BrightText,needle)
		needle = table.find(Array_FieldBorder,Fallback)::number
		table.remove(Array_FieldBorder,needle)
		needle = table.find(Array_InputField,Fallback)::number
		table.remove(Array_InputField,needle)
		needle = table.find(Array_BrightText,FieldName)
		table.remove(Array_BrightText,needle)

	end)
	LayoutField.Parent = List_2
end


--[[Layout = {
	[number] = buffer{
		[U8][String] (Key);
		[U8][String] (datatype);
		[String] (Default Value)
	}
}]]
local RegisterBinaryLayout = function(Name:string,Layout:Layout):()
	local Connect = Connect
	local Once = Once
	Registered_BinaryLayout[Name]=Layout
	local sizeStack = Stack_BinaryLayout+1
	Stack_BinaryLayout=sizeStack
	List_1.CanvasSize = UDim2.fromOffset(0,sizeStack*30)

	local OptionBinary = Instance.new("ImageButton") do
		OptionBinary.BackgroundColor3 = TabColor
		OptionBinary.BorderSizePixel = 0
		OptionBinary.Size = UDim2_new_1_i12_0_30
		OptionBinary.ZIndex = 3
	end
	Connect(OptionBinary.MouseButton1Click,function():()
		local _Selected_Color_Window_BinaryLayout = Selected_Color_Window_BinaryLayout
		if _Selected_Color_Window_BinaryLayout then
			_Selected_Color_Window_BinaryLayout.BackgroundColor3 = TabColor
		end
		OptionBinary.BackgroundColor3 = SelectionColor
		Selected_Color_Window_BinaryLayout=OptionBinary
		local Name = Name
		Selected_Color_Key_BinaryLayout=Name
		Actions_BanaryLayout.Text = Name
		for i,v in LiveBinaryFields do
			Destroy(v)
		end
		table.clear(LiveBinaryFields)
		local count = #Layout
		Stack_LayoutFields=count
		List_2.CanvasSize = UDim2.fromOffset(0,count*50)
		KeyCount.Text = tostring(count)
		SelectedBinaryField_Index=nil
		SelectedBinaryField_Window=nil
		table.clear(IndexChangedSignal)
		table.clear(ByteConsumptionFields)



		for i,v in Layout do
			local a = buffer.readu8(v,0)
			local Key = buffer.readstring(v,1,a)

			local b = buffer.readu8(v,a+1)
			local DataType = buffer.readstring(v,a+2,b)

			local off = a + b + 2
			local DefaultValue = buffer.readstring(v,off,buffer.len(v)-off)
			CreateLayoutField(i,Key,DataType,DefaultValue,Layout)
		end
		Callback_OrderChange(Layout,ByteConsumptionFields)
	end)
	table.insert(Array_Tab,OptionBinary)
	local Name_lower = string.lower(Name)
	BinaryLayout_ForSearch[Name_lower]=OptionBinary
	--[Children] {
	local OptionBinaryLayout_Stroke = Instance.new("UIStroke") do
		OptionBinaryLayout_Stroke.Color = StrokeColor
		OptionBinaryLayout_Stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		OptionBinaryLayout_Stroke.BorderStrokePosition = Enum.BorderStrokePosition.Center
		OptionBinaryLayout_Stroke.Parent = OptionBinary
	end
	table.insert(Array_Stroke,OptionBinaryLayout_Stroke)


	local Title = Instance.new("TextLabel") do
		Title.BackgroundTransparency = 1
		Title.FontFace = Font_
		Title.Position = UDim2_fromOffset_10_0
		Title.Size = UDim2_new_1_i10_1_0
		Title.TextColor3 = BrightText
		Title.ClipsDescendants = true
		Title.TextSize = 30
		Title.TextTruncate = Enum.TextTruncate.SplitWord
		Title.Text = Name
		Title.TextXAlignment = Enum.TextXAlignment.Left
		Title.ZIndex = 4
		Title.Parent = OptionBinary
	end
	table.insert(Array_BrightText,Title)
	Once(OptionBinary.Destroying,function():()
		local needle = table.find(Array_Stroke,OptionBinaryLayout_Stroke)::number
		table.remove(Array_Stroke,needle)
		needle = table.find(Array_BrightText,Title)::number
		table.remove(Array_BrightText,needle)
	end)

	OptionBinary.Parent = List_1
end


--{Binary Layout: number of them:  Name lengh,string;number of Keys: Key lengh,string; Datatype: lengh,string; Default Value: lengh,string}[U16][U8][String][U8][String][U8][U8][String][U8][String]
temp = buffer.readu16(PluginData,EntryPtr)
temp2 = 0--slots completed
EntryPtr+=2

while temp2 < temp do
	temp2+=1
	--repeat while not all slots loaded
	local temp1 = buffer.readu8(PluginData,EntryPtr)
	EntryPtr+=1
	local Name = buffer.readstring(PluginData,EntryPtr,temp1)
	EntryPtr+=temp1
	temp3 = buffer.readu8(PluginData,EntryPtr)
	EntryPtr+=1
	local Layout = table.create(temp3::number)::{[number]:buffer}
	temp4 = 0
	while temp4<temp3 do
		temp4+=1
		local KeySize = buffer.readu8(PluginData,EntryPtr)
		local Entry_Copy = EntryPtr
		EntryPtr+=1
		--local Key = buffer.readstring(PluginData,EntryPtr,KeySize)--Key
		EntryPtr+=KeySize
		local DataType_len = buffer.readu8(PluginData,EntryPtr)
		EntryPtr+=1
		--local DataType = buffer.readstring(PluginData,EntryPtr,DataType_len)
		EntryPtr+=DataType_len
		temp1 = buffer.readu8(PluginData,EntryPtr)
		EntryPtr+=1
		--local DefaultValue = buffer.readstring(PluginData,EntryPtr,temp1)


		local KeySize_DataType_len_2 = KeySize+DataType_len+2

		local buff = buffer.create(KeySize_DataType_len_2+temp1)
		buffer.copy(buff,0,PluginData,Entry_Copy,KeySize_DataType_len_2)
		buffer.copy(buff,KeySize_DataType_len_2,PluginData,EntryPtr,temp1)
		EntryPtr+=temp1
		--buffer.writestring(buff,KeySize_DataType_len_2,DefaultValue)
		Layout[temp4]=buff
	end
	RegisterBinaryLayout(Name,Layout)
end

GenerateQT_Style_Scrollbar(List_1,1,CacheArray[48],CacheArray[49],CacheArray[50],temp7,function():number
	return Stack_BinaryLayout*30
end,CacheArray[7]::UDim2)
GenerateQT_Style_Scrollbar(List_2,1,CacheArray[48],CacheArray[49],UDim2.new(0,14,0.7,-28),LayoutEditor,function():number
	return Stack_LayoutFields*50
end,UDim2.new(1,0,0.7,115))



local Search_Layout = Instance.new("TextBox") do
	Search_Layout.BackgroundTransparency = 1
	Search_Layout.FontFace = Font_
	Search_Layout.PlaceholderText = "Search 🔍"
	Search_Layout.Position = CacheArray[24]
	Search_Layout.Size = CacheArray[51]
	Search_Layout.Text = ""
	Search_Layout.TextColor3 = BrightText
	Search_Layout.TextSize = 25
	Search_Layout.ClipsDescendants = true
	table.insert(Array_BrightText,Search_Layout)

	Search_Layout.ZIndex = 3
	Search_Layout.Parent = temp7
end
--}
--}
Connect(GetPropertyChangedSignal(Search_Layout,"Text"),function():()
	local text = string.lower(Search_Layout.Text)
	for i,v in FindBestGuess(text,BinaryLayout_ForSearch,Stack_BinaryLayout) do
		v.LayoutOrder = i
	end
end)


--Delete Binary Layout
temp2 = Instance.new("ImageButton") do
	temp2.AnchorPoint = Vector2.xAxis
	temp2.BackgroundTransparency = 1
	temp2.Image = "rbxassetid://90311334043956"
	temp2.Position = CacheArray[47]
	temp2.Size = temp5
	temp2.ZIndex = 4
	ImageButton_Hover(temp2,"Delete selected binary layout")
	temp2.Parent = temp7
end
Connect(temp2.MouseButton1Click,function():()
	local Binary_Layout_Key = Selected_Color_Key_BinaryLayout
	if not Binary_Layout_Key then
		local Window,Bar = CreateWindow("Deletion Request")
		Bar.ZIndex = ZIndex_Focus+1
		local Ok = CreateWarningWindow(Window,"No target is selected!","rbxassetid://101266206703626")
		--}
		Once(Ok.MouseButton1Click,function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://134189051248016",2)
		task.delay(5,Destroy,Bar)
		return 
	end

	local Selected_Window = Selected_Color_Window_BinaryLayout::ImageButton
	local Window,Bar = CreateWindow("Deletion Request")
	Bar.ZIndex = ZIndex_Focus+1


	local Ok = CreateWarningWindow(Window,"Are you sure want to permanently delete \""..(Binary_Layout_Key::string).."\"?","rbxassetid://101266206703626")

	--}
	Once(Ok.MouseButton1Click,function():()
		PlaySound("rbxassetid://135757009748193",1)
		Destroy(Bar)
		local sizeStack = Stack_BinaryLayout-1
		Stack_BinaryLayout=sizeStack
		List_1.CanvasSize = UDim2.fromOffset(0,sizeStack*30)
		Destroy(Selected_Window::ImageButton)
		local Binary_Layout_Key = Binary_Layout_Key
		Registered_BinaryLayout[Binary_Layout_Key::string]=nil
		BinaryLayout_ForSearch[string.lower(Binary_Layout_Key::string)]=nil
		if Selected_Color_Key_BinaryLayout==Binary_Layout_Key then
			--CLEAR FIELDS TOO!
			Selected_Color_Window_BinaryLayout=nil
			Selected_Color_Key_BinaryLayout=nil
			Actions_BanaryLayout.Text = ""
			for i,v in LiveBinaryFields do
				Destroy(v)
			end
			table.clear(LiveBinaryFields)
			List_2.CanvasSize = CacheArray[6]
			KeyCount.Text = "0"
			SelectedBinaryField_Index=nil
			SelectedBinaryField_Window=nil
			table.clear(IndexChangedSignal)
			table.clear(ByteConsumptionFields)
		end
	end)

end)

--NewBinaryLayout
temp = Instance.new("TextButton") do
	temp.AnchorPoint = Vector2.one
	temp.BackgroundColor3 = TabColor
	table.insert(Array_Tab,temp)
	temp.BorderSizePixel = 0
	temp.FontFace = Font_
	temp.Position = CacheArray[52]
	temp.Size = CacheArray[5]
	temp.Text = "+"
	temp.TextColor3 = BrightText
	table.insert(Array_BrightText,temp)
	temp.TextSize = 50


	temp.ZIndex = 2
	temp.Parent = temp7
end
--[Children] {
temp2 = Instance.new("UICorner") do
	temp2.CornerRadius = UDim_new_1_0
	temp2.Parent = temp
end
temp2 = Instance.new("UIStroke") do
	temp2.Color = BrightText
	table.insert(Array_ColorStroke,temp2)
	temp2.Thickness = 2
	temp2.Parent = temp
end
--}
--BinaryLayout creation
Connect(temp.MouseButton1Click,function():()
	local Connect = Connect
	local Window,Bar = CreateWindow("Create Binary Layout")
	Bar.ZIndex = ZIndex_Focus+1

	local Ok = Instance.new("TextButton") do
		Ok.AnchorPoint = Vector2_Half_One
		Ok.BackgroundColor3 = Color3_White
		Ok.BorderSizePixel = 0
		Ok.FontFace = Font_
		Ok.Position = Ok_Pos
		Ok.Size = Ok_Size
		Ok.Text = "Ok"
		Ok.TextColor3 = Color3_Black
		Ok.TextSize = 50
		Ok.ZIndex = 10
	end
	--[Children] {
	do--Visual instances
		local temp3 = Instance.new("UIGradient") do
			temp3.Color = Window_Gradient
			temp3.Rotation = -90
			temp3.Parent = Ok
		end
		temp3 = Instance.new("UIStroke") do
			temp3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			temp3.BorderOffset = UDim_new_0_2
			temp3.Transparency = 0.9
			temp3.ZIndex = 9
			temp3.Parent = Ok
		end
		temp3 = Instance.new("UIStroke") do
			temp3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			temp3.BorderOffset = UDim_new_0_1
			temp3.Transparency = 0.75
			temp3.ZIndex = 9
			temp3.Parent = Ok
		end
		temp3 = Instance.new("UIStroke") do
			temp3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			temp3.Transparency = 0.5
			temp3.ZIndex = 9
			temp3.Parent = Ok
		end
		temp3 = Instance.new("UIStroke") do
			temp3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			temp3.BorderOffset = UDim_new_0_3
			temp3.Transparency = 0.95
			temp3.ZIndex = 9
			temp3.Parent = Ok
		end
	end
	local InputField = Instance.new("TextBox") do
		InputField.AnchorPoint = Vector2_Half_Zero
		InputField.BackgroundColor3 = Color3_White
		InputField.BorderSizePixel = 0
		InputField.FontFace = Font_
		InputField.PlaceholderText = "Type Name here"
		InputField.Position = AreYouSure_Pos
		InputField.Size = CacheArray[27]
		InputField.Text = ""
		InputField.TextColor3 = Color3_Black
		InputField.TextSize = 40
		InputField.ClipsDescendants = true
		InputField.ClearTextOnFocus = false
		InputField.ZIndex = 10
	end
	do--Visual instances
		local temp3 = Instance.new("UIGradient") do
			temp3.Color = Window_Gradient
			temp3.Rotation = -90
			temp3.Parent = InputField
		end
		temp3 = Instance.new("UIStroke") do
			temp3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			temp3.BorderOffset = UDim_new_0_2
			temp3.Transparency = 0.9
			temp3.ZIndex = 9
			temp3.Parent = InputField
		end
		temp3 = Instance.new("UIStroke") do
			temp3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			temp3.BorderOffset = UDim_new_0_1
			temp3.Transparency = 0.75
			temp3.ZIndex = 9
			temp3.Parent = InputField
		end
		temp3 = Instance.new("UIStroke") do
			temp3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			temp3.Transparency = 0.5
			temp3.ZIndex = 9
			temp3.Parent = InputField
		end
		temp3 = Instance.new("UIStroke") do
			temp3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			temp3.BorderOffset = UDim_new_0_3
			temp3.Transparency = 0.95
			temp3.ZIndex = 9
			temp3.Parent = InputField
		end
	end

	Connect(Ok.MouseButton1Click,function():()
		PlaySound("rbxassetid://135757009748193",1)
		local text = string.sub(InputField.Text::string,1,255)
		if Registered_BinaryLayout[text] or BinaryLayout_ForSearch[string.lower(text)] then
			warn("[PrePack]: This name already exists!")
			local _Window,_Bar = CreateWindow("Duplicate Name Error")
			_Bar.ZIndex = ZIndex_Focus+1
			local _Ok = CreateWarningWindow(_Window,"The current key: \""..text.."\" already exists!","rbxassetid://101266206703626")


			Once(_Ok.MouseButton1Click,function():()
				Destroy(_Bar)
			end)
			PlaySound("rbxassetid://134189051248016",2)
			task.delay(5,Destroy,_Bar)
			return
		end
		RegisterBinaryLayout(text,{}::Layout)
		Destroy(Bar)
	end)

	Ok.Parent = Window
	InputField.Parent = Window
end)



temp3 = Instance.new("TextButton") do
	temp3.AnchorPoint = Vector2.one
	temp3.BackgroundColor3 = TabColor
	table.insert(Array_Tab,temp3)
	temp3.BorderSizePixel = 0
	temp3.FontFace = Font_
	temp3.Position = CacheArray[52]
	temp3.Size = CacheArray[5]
	temp3.Text = "+"
	temp3.TextColor3 = BrightText
	table.insert(Array_BrightText,temp3)
	temp3.TextSize = 50
	temp3.ZIndex = -5
	temp3.Parent = LayoutEditor
end

local Def_Layout_Buff = buffer.create(4)
buffer.writestring(Def_Layout_Buff,0,"\x00\x02U8")

Connect(temp3.MouseButton1Click,function():()
	local Binary_Layout_Key = Selected_Color_Key_BinaryLayout
	if not Binary_Layout_Key then
		local Window,Bar = CreateWindow("New Field")
		Bar.ZIndex = ZIndex_Focus+1
		local Ok = CreateWarningWindow(Window,"No target is selected!","rbxassetid://101266206703626")
		--}
		Once(Ok.MouseButton1Click,function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://134189051248016",2)
		task.delay(5,Destroy,Bar)
		return
	end
	local Index = Stack_LayoutFields+1
	if Index>255 then
		local Window,Bar = CreateWindow("New Field")
		Bar.ZIndex = ZIndex_Focus+1
		local Ok = CreateWarningWindow(Window,"Can not have more than 255 fields!","rbxassetid://101266206703626")
		--}
		Once(Ok.MouseButton1Click,function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://134189051248016",2)
		task.delay(5,Destroy,Bar)
		return
	end
	Stack_LayoutFields=Index
	local Layout = Registered_BinaryLayout[Binary_Layout_Key]::Layout

	List_2.CanvasSize = UDim2.fromOffset(0,Index*50)
	KeyCount.Text = tostring(Index)
	local buff = buffer.create(4)
	buffer.copy(buff,0,Def_Layout_Buff)
	Layout[Index]=buff

	CreateLayoutField(Index,"","U8","",Layout)
	Callback_OrderChange(Layout,ByteConsumptionFields)
end)


--[Children] {
temp = Instance.new("UICorner") do
	temp.CornerRadius = UDim_new_1_0
	temp.Parent = temp3
end
temp = Instance.new("UIStroke") do
	temp.Color = BrightText
	table.insert(Array_ColorStroke,temp)
	temp.Thickness = 2
	temp.Parent = temp3
end
--}
temp3 = Instance.new("TextButton") do
	temp3.AnchorPoint = Vector2.one
	temp3.BackgroundColor3 = TabColor
	table.insert(Array_Tab,temp3)
	temp3.BorderSizePixel = 0
	temp3.FontFace = Font_
	temp3.Position = UDim2.new(1,-50,0,55)
	temp3.Size = CacheArray[5]
	temp3.Text = "-"
	temp3.TextColor3 = BrightText
	table.insert(Array_BrightText,temp3)
	temp3.TextSize = 50
	temp3.ZIndex = -5
	temp3.Parent = LayoutEditor
end

Connect(temp3.MouseButton1Click,function():()
	local Binary_Layout_Key = Selected_Color_Key_BinaryLayout
	if not Binary_Layout_Key then
		local Window,Bar = CreateWindow("New Field")
		Bar.ZIndex = ZIndex_Focus+1
		local Ok = CreateWarningWindow(Window,"No target is selected!","rbxassetid://101266206703626")
		--}
		Once(Ok.MouseButton1Click,function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://134189051248016",2)
		task.delay(5,Destroy,Bar)
		return
	end
	local Layout = Registered_BinaryLayout[Binary_Layout_Key]::Layout
	local Index = SelectedBinaryField_Index
	if not Index then
		local Window,Bar = CreateWindow("New Field")
		Bar.ZIndex = ZIndex_Focus+1
		local Ok = CreateWarningWindow(Window,"No Field is selected!","rbxassetid://101266206703626")
		--}
		Once(Ok.MouseButton1Click,function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://134189051248016",2)
		task.delay(5,Destroy,Bar)
		return
	end
	local ByteConsumptionFields = ByteConsumptionFields
	table.remove(LiveBinaryFields,Index)
	table.remove(ByteConsumptionFields,Index)
	table.remove(Layout,Index)
	table.remove(IndexChangedSignal,Index)

	for i,v in LiveBinaryFields do
		if i<Index then continue end
		v.LayoutOrder = i
		IndexChangedSignal[i](i)
	end
	Destroy(SelectedBinaryField_Window::ImageButton)

	local selection_next = LiveBinaryFields[Index]
	if selection_next then
		SelectedBinaryField_Window=selection_next
		--No need to edit SelectedBinaryField_Index
		selection_next.BackgroundColor3 = SelectionColor
	else
		SelectedBinaryField_Window=nil
		SelectedBinaryField_Index=nil
	end
	local count = Stack_LayoutFields-1
	Stack_LayoutFields=count
	List_2.CanvasSize = UDim2.fromOffset(0,count*50)
	KeyCount.Text = tostring(count)

	Callback_OrderChange(Layout,ByteConsumptionFields)
end)
--[Children] {
temp = Instance.new("UICorner") do
	temp.CornerRadius = UDim_new_1_0
	temp.Parent = temp3
end
temp = Instance.new("UIStroke") do
	temp.Color = BrightText
	table.insert(Array_ColorStroke,temp)
	temp.Thickness = 2
	temp.Parent = temp3
end
--}


--Slider

--Assembler
temp3 = buffer.readu32(PluginData,EntryPtr)
EntryPtr+=4
local Assemblers_Source = buffer.readstring(PluginData,EntryPtr,temp3)
EntryPtr+=temp3::number
temp3 = buffer.readu8(PluginData,EntryPtr)
EntryPtr+=1
local Current_Assembler_Key = buffer.readstring(PluginData,EntryPtr,temp3)
EntryPtr+=temp3::number
--Emitter
temp3 = buffer.readu32(PluginData,EntryPtr)
EntryPtr+=4
local Emitters_Source = buffer.readstring(PluginData,EntryPtr,temp3)
EntryPtr+=temp3::number
temp3 = buffer.readu8(PluginData,EntryPtr)
EntryPtr+=1
local Current_Emitter_Key = buffer.readstring(PluginData,EntryPtr,temp3)
EntryPtr+=temp3::number
--Byte Consumption
temp3 = buffer.readu32(PluginData,EntryPtr)
EntryPtr+=4
local ByteConsumption_Source = buffer.readstring(PluginData,EntryPtr,temp3)
EntryPtr+=temp3::number



local ScaleSlider_Procentage = buffer.readu8(PluginData,EntryPtr)/255
EntryPtr+=1

local AutoSaveTimeDelay = buffer.readu8(PluginData,EntryPtr)+1
EntryPtr+=1

Templates.Size = UDim2.new(ScaleSlider_Procentage,-6,1,0)
LayoutEditor.Size = UDim2.new(1-ScaleSlider_Procentage,-6,1,0)
LayoutEditor.Position = UDim2.new(ScaleSlider_Procentage,6,0,0)

--Slider_Input
temp3 = Instance.new("TextBox") do
	temp3.AnchorPoint = CacheArray[4]
	temp3.BackgroundColor3 = InputFieldBackground
	temp3.BorderColor3 = InputFieldBorder
	table.insert(Array_FieldBorder,temp3)
	table.insert(Array_InputField,temp3)
	temp3.ClearTextOnFocus = false
	temp3.ClipsDescendants = true
	temp3.Position = UDim2.new(0.5,-10,0.5,25)
	temp3.Size = CacheArray[5]
	temp3.Text = tostring(ScaleSlider_Procentage)
	temp3.TextColor3 = BrightText
	table.insert(Array_BrightText,temp3)
	temp3.TextSize = 20
end

ScaleSlider.Position = UDim2.fromScale(ScaleSlider_Procentage,0.5)
ScaleSlider.Parent = Main

Connect(temp3.FocusLost,function():()
	local x = tonumber((temp3::TextBox).Text) or 0.4
	local Procentage = ((math.clamp(x,0,1)*255)//1)/255
	ScaleSlider_Procentage=Procentage
	do local propertyTarget = temp3::TextBox; propertyTarget.Text = tostring(Procentage) end
	Templates.Size = UDim2.new(Procentage,-6,1,0)
	LayoutEditor.Size = UDim2.new(1-Procentage,-6,1,0)
	LayoutEditor.Position = UDim2.new(Procentage,6,0,0)
	ScaleSlider.Position = UDim2.fromScale(Procentage,0.5)
end)

local PluginMouse = plugin:GetMouse()


local drag_Connection:RBXScriptConnection?
local drag_Function = function():()
	local pointer = Widget:GetRelativeMousePosition()+Widget.AbsolutePosition
	local fraction = math.clamp((pointer.X-Main.AbsolutePosition.X)/math.max(1,Main.AbsoluteSize.X),0,1)
	local Procentage = ((fraction*255+0.5)//1)/255
	ScaleSlider_Procentage=Procentage
	do local propertyTarget = temp3::TextBox; propertyTarget.Text = tostring(Procentage) end
	Templates.Size = UDim2.new(Procentage,-6,1,0)
	LayoutEditor.Size = UDim2.new(1-Procentage,-6,1,0)
	LayoutEditor.Position = UDim2.new(Procentage,6,0,0)
	ScaleSlider.Position = UDim2.fromScale(Procentage,0.5)
end
local drag_Object:InputObject?
local drag_Release_Connection:RBXScriptConnection?
local StopSplitterDrag = function():()
	if drag_Connection then Disconnect(drag_Connection);drag_Connection=nil end
	if drag_Release_Connection then Disconnect(drag_Release_Connection);drag_Release_Connection=nil end
	drag_Object=nil
	PluginMouse.Icon = "rbxasset://SystemCursors/Arrow"
	ScaleSlider.BackgroundColor3 = StrokeColor
end
Connect(Widget.WindowFocusReleased,StopSplitterDrag)
Once(ScaleSlider.Destroying,StopSplitterDrag)

Connect(ScaleSlider.InputBegan,function(input:InputObject):()
	if input.UserInputType~=Enum.UserInputType.MouseButton1 or input.UserInputState~=Enum.UserInputState.Begin then return end
	StopSplitterDrag()
	drag_Release_Connection = Connect(input:GetPropertyChangedSignal("UserInputState"),function():()
		if input.UserInputState==Enum.UserInputState.End or input.UserInputState==Enum.UserInputState.Cancel then StopSplitterDrag() end
	end)
	drag_Connection = Connect(PreRender,drag_Function)
	PluginMouse.Icon = "rbxasset://SystemCursors/SplitEW"
	drag_Object=input
	ScaleSlider.BackgroundColor3 = TabColor
end)

Connect(ScaleSlider.InputEnded,function(input:InputObject):()
	if input~=drag_Object then return end
	StopSplitterDrag()
end)
Connect(ScaleSlider.MouseEnter,function():()
	PluginMouse.Icon = "rbxasset://SystemCursors/SplitEW"
end)
Connect(ScaleSlider.MouseLeave,function():()
	if drag_Connection then return end
	PluginMouse.Icon = "rbxasset://SystemCursors/Arrow"
end)

type Emitter_Func = (buffer,number)->string
local Emitters:{[string]:Emitter_Func} = {
	["UTF-8"] = function(b:buffer,len:number): string
		local out = table.create(len+2)
		out[1] = "local buff = buffer.create("..len..")\n\z
buffer.writestring(buff,0,\n\z
\t\""
		local outIndex = 2
		local i = 0

		while i < len do
			local b0 = buffer.readu8(b, i)
			local size = 1

			if b0 >= 240 and b0 <= 247 and i + 3 < len then
				size = 4
			elseif b0 >= 224 and b0 <= 239 and i + 2 < len then
				size = 3
			elseif b0 >= 192 and b0 <= 223 and i + 1 < len then
				size = 2
			end

			local chunk = buffer.readstring(b, i, size)
			local valid = utf8.len(chunk) ~= nil

			if valid then
				local codepoint = utf8.codepoint(chunk)

				if codepoint == 34 then -- "
					out[outIndex] = "\\\""
				elseif codepoint == 92 then -- \
					out[outIndex] = "\\\\"
				elseif codepoint == 7 then
					out[outIndex] = "\\a"
				elseif codepoint == 8 then
					out[outIndex] = "\\b"
				elseif codepoint == 9 then
					out[outIndex] = "\\t"
				elseif codepoint == 10 then
					out[outIndex] = "\\n\\z\n"
				elseif codepoint == 11 then
					out[outIndex] = "\\v"
				elseif codepoint == 12 then
					out[outIndex] = "\\f"
				elseif codepoint == 13 then
					out[outIndex] = "\\r"
				elseif codepoint >= 32 then
					out[outIndex] = chunk
				else
					valid = false
				end
			end

			if valid then
				outIndex += 1
				i += size
			else
				out[outIndex] = string.format("\\x%02X", b0)
				outIndex += 1
				i += 1
			end
		end

		out[outIndex] = "\"\n)"

		return table.concat(out)
	end;
	["UTF-8_OneLine"] = function(b:buffer,len:number): string
		local out = table.create(len+2)
		out[1] = "local buff = buffer.create("..len..")\n\z
buffer.writestring(buff,0,\n\z
\t\""
		local outIndex = 2
		local i = 0

		while i < len do
			local b0 = buffer.readu8(b, i)
			local size = 1

			if b0 >= 240 and b0 <= 247 and i + 3 < len then
				size = 4
			elseif b0 >= 224 and b0 <= 239 and i + 2 < len then
				size = 3
			elseif b0 >= 192 and b0 <= 223 and i + 1 < len then
				size = 2
			end

			local chunk = buffer.readstring(b, i, size)
			local valid = utf8.len(chunk) ~= nil

			if valid then
				local codepoint = utf8.codepoint(chunk)

				if codepoint == 34 then -- "
					out[outIndex] = "\\\""
				elseif codepoint == 92 then -- \
					out[outIndex] = "\\\\"
				elseif codepoint == 7 then
					out[outIndex] = "\\a"
				elseif codepoint == 8 then
					out[outIndex] = "\\b"
				elseif codepoint == 9 then
					out[outIndex] = "\\t"
				elseif codepoint == 10 then
					out[outIndex] = "\\n"
				elseif codepoint == 11 then
					out[outIndex] = "\\v"
				elseif codepoint == 12 then
					out[outIndex] = "\\f"
				elseif codepoint == 13 then
					out[outIndex] = "\\r"
				elseif codepoint >= 32 then
					out[outIndex] = chunk
				else
					valid = false
				end
			end

			if valid then
				outIndex += 1
				i += size
			else
				out[outIndex] = string.format("\\x%02X", b0)
				outIndex += 1
				i += 1
			end
		end

		out[outIndex] = "\"\n)"

		return table.concat(out)
	end;
	["Hex"] = function(b:buffer,len:number): string
		local out = table.create(len + 2)
		out[1] = "local buff = buffer.create("..len..")\n\z
buffer.writestring(buff,0,\n\z
\t\""

		local n = 2
		for i = 0, len - 1 do
			out[n] = string.format("\\x%02X", buffer.readu8(b, i))
			n += 1
		end

		out[n] = "\"\n)"
		return table.concat(out)
	end
}

local Emitters_Lower = {
	["utf-8"]="UTF-8";
	["utf-8_oneline"] = "UTF-8_OneLine";
	["hex"]="Hex";
}
local Emitters_len = 3
local gc_Emitters = {}::{string}--Lower


type Assembler_Func = (Data:{[number]:any},Layout:Layout,Datatypes_Func_List:{[string]:(...any)->buffer})->(buffer,number)
local Assemblers:{[string]:Assembler_Func} = {
	["Integrated"] = function(Data:{[number]:any},Layout:Layout,Datatypes_Func_List:{[string]:(...any)->buffer}):(buffer,number)
		local null_buffer_func = null_buffer_func
		local len = 5000
		local EntryPtr = 0
		local buff = buffer.create(len)
		for _,Struct_Data in Data do
			local PreviousDataType:string?=nil
			local rep:number = 0
			for i,Buffer_Data in Layout do
				local a = buffer.readu8(Buffer_Data, 0)
				local DataIndexed = Struct_Data[buffer.readstring(Buffer_Data, 1, a)]::any
				local b = buffer.readu8(Buffer_Data, a + 1)
				local off = a + 2
				local DataType_Key = buffer.readstring(Buffer_Data, off, b)
				if PreviousDataType==DataType_Key then
					rep+=1
				else
					rep=0
				end
				local DataType = Datatypes_Func_List[DataType_Key]
				if not DataType then
					warn("[PrePack]: Assembler: DataType does not exist! Treating it as null...",DataType_Key)
					DataType = null_buffer_func
				end
				local off2 = off + b
				local DefaultValue = buffer.readstring(Buffer_Data, off2, buffer.len(Buffer_Data) - off2)
				--(data:any,default:string?,buff:buffer?,pos:number?,rep:number?,old:string?)->buffer

				local ret = DataType(DataIndexed,DefaultValue,buff,EntryPtr,rep,PreviousDataType)
				local ret_len = buffer.len(ret)
				local jump = EntryPtr+ret_len
				if jump>=len then
					local new_len = math.max(len+len, jump)
					local new_buff = buffer.create(new_len)
					buffer.copy(new_buff,0,buff,0,EntryPtr)
					buff = new_buff
					len = new_len
				end
				buffer.copy(buff,EntryPtr,ret,0)
				EntryPtr=jump
				PreviousDataType=DataType_Key
			end
		end

		return buff,EntryPtr
	end;
}

local Assemblers_Lower = {
	["integrated"] = "Integrated"
}
local Assemblers_len = 1
local gc_Assemblers = {}::{string}--Lower



local temp9  = function(Frame:Frame,UpperFrame:Frame,Button:ImageButton,IdleColor:Color3,HoverColor:Color3,ClickColor:Color3):()
	local _IsEntered = false
	Connect(Button.MouseEnter,function():()
		_IsEntered = true
		Frame.BackgroundColor3 = HoverColor
		UpperFrame.BackgroundColor3 = HoverColor
	end)
	Connect(Button.MouseLeave,function():()
		_IsEntered = false
		Frame.BackgroundColor3 = IdleColor
		UpperFrame.BackgroundColor3 = IdleColor
	end)
	Connect(Button.MouseButton1Down,function():()
		Frame.BackgroundColor3 = ClickColor
		UpperFrame.BackgroundColor3 = ClickColor
	end)
	Connect(Button.MouseButton1Up,function():()
		local Color = if _IsEntered then HoverColor else IdleColor
		Frame.BackgroundColor3 = Color
		UpperFrame.BackgroundColor3 = Color
	end)
end
local temp8 = Instance.new("Frame") do
	temp8.AnchorPoint = Vector2_Half_Zero
	temp8.BackgroundColor3 = Color3_Blue
	temp8.BorderSizePixel = 0
	temp8.Position = UDim2.new(0.75,0,0.7,115)
	temp8.Size = CacheArray[58]
	temp8.ZIndex = -5
	temp8.Parent = LayoutEditor
end
--[Children] {
temp6 = Instance.new("UICorner") do
	temp6.CornerRadius = CacheArray[20]
	temp6.Parent = temp8
end
temp4 = Instance.new("Frame") do
	temp4.BorderSizePixel = 0
	temp4.BackgroundColor3 = Color3_Blue
	temp4.Size = CacheArray[37]
	temp4.ZIndex = -6
	temp4.Parent = temp8
end
temp6 = Instance.new("ImageButton") do
	temp6.AutoButtonColor = false
	temp6.ImageTransparency = 1
	temp6.BackgroundTransparency = 1
	temp6.Size = CacheArray[7]
	temp6.ZIndex = -4
	temp6.Parent = temp8
end
--Compiler press
local Compiler_Output:Script?=nil
Connect(temp6.MouseButton1Click,function():()
	local Assembler = Assemblers[Current_Assembler_Key]
	if not Assembler then
		local Window,Bar = CreateWindow("Invalid Key")
		Bar.ZIndex = ZIndex_Focus+1
		local Ok = CreateWarningWindow(Window,"Assembler key is invalid!","rbxassetid://101266206703626")
		Once(Ok.MouseButton1Click,function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://134189051248016",2)
		task.delay(5,Destroy,Bar)
		return
	end
	local Selected_Color_Key_BinaryLayout = Selected_Color_Key_BinaryLayout
	if not Selected_Color_Key_BinaryLayout then
		local Window,Bar = CreateWindow("Invalid Key")
		Bar.ZIndex = ZIndex_Focus+1
		local Ok = CreateWarningWindow(Window,"Binary Layout is not selected!","rbxassetid://101266206703626")
		Once(Ok.MouseButton1Click,function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://134189051248016",2)
		task.delay(5,Destroy,Bar)
		return
	end
	local Selected_Color_Key = Selected_Color_Key
	if not Selected_Color_Key then
		local Window,Bar = CreateWindow("Invalid Key")
		Bar.ZIndex = ZIndex_Focus+1
		local Ok = CreateWarningWindow(Window,"Code is not selected!","rbxassetid://101266206703626")
		Once(Ok.MouseButton1Click,function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://134189051248016",2)
		task.delay(5,Destroy,Bar)
		return
	end
	local Emitter = Emitters[Current_Emitter_Key]
	if not Emitter then
		local Window,Bar = CreateWindow("Invalid Key")
		Bar.ZIndex = ZIndex_Focus+1
		local Ok = CreateWarningWindow(Window,"Emitter key is invalid!","rbxassetid://101266206703626")
		Once(Ok.MouseButton1Click,function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://134189051248016",2)
		task.delay(5,Destroy,Bar)
		return
	end

	PlaySound("rbxassetid://9116542106",2)
	--Compiling
	local buff,len = Assembler(CodeSave_compiled[Selected_Color_Key::string],Registered_BinaryLayout[Selected_Color_Key_BinaryLayout],Datatypes_Func_List)
	local str = Emitter(buff,len)
	local script = Compiler_Output::Script
	if not script then
		script = Instance.new("Script")
		script.Archivable = false
		script.RunContext = Enum.RunContext.Plugin
		script.Enabled = false
		script.Name = "Compiled_"..UserName
		script.Parent = game
		Once(GetPropertyChangedSignal(script,"Parent"),function():()
			Compiler_Output=nil
		end)
		Compiler_Output = script
	end
	UpdateSourceAsync(ScriptEditorService,script,function():string
		return str
	end)
	OpenScriptDocumentAsync(ScriptEditorService,script)
end)
temp9(temp8,temp4,temp6,Color3_Blue,Color3.new(0.133333, 0.25098, 0.670588),Color3_Blue_Click)
temp4 = Instance.new("Frame") do
	temp4.BackgroundTransparency = 1
	temp4.Size = CacheArray[7]
	temp4.ZIndex = -5
	temp4.Parent = temp8
end
--[Children] {
temp6 = Instance.new("UIListLayout") do
	temp6.FillDirection = Enum.FillDirection.Horizontal
	temp6.SortOrder = Enum.SortOrder.LayoutOrder
	temp6.Parent = temp4
end
temp6 = Instance.new("TextLabel") do
	temp6.BackgroundTransparency = 1
	temp6.FontFace = Font_
	temp6.Size = CacheArray[7]
	temp6.Text = "Compile"
	temp6.TextColor3 = BrightText
	table.insert(Array_BrightText,temp6)
	temp6.TextScaled = true
	temp6.Parent = temp4
end
--[Children] {
temp5 = Instance.new("UIFlexItem") do
	temp5.FlexMode = Enum.UIFlexMode.Fill
	temp5.Parent = temp6
end
--}
temp6 = Instance.new("ImageLabel") do
	temp6.BackgroundTransparency = 1
	temp6.Image = "rbxassetid://116737068396089"
	temp6.ImageColor3 = BrightText
	table.insert(Icons_List,temp6)
	temp6.Size = CacheArray[7]
	temp6.Parent = temp4
end
--[Children] {
Instance.new("UIAspectRatioConstraint",temp6)
--}
--}

--Settings button

local temp11 = Color3.new(0,0.655,0)

temp8 = Instance.new("Frame") do
	temp8.Active = true
	temp8.AnchorPoint = Vector2_Half_Zero
	temp8.BackgroundColor3 = temp11
	temp8.BorderSizePixel = 0
	temp8.Position = UDim2.new(0.25,0,0.7,115)
	temp8.Size = CacheArray[58]
	temp8.ZIndex = -5
	temp8.Parent = LayoutEditor
end
--[Children] {
temp4 = Instance.new("Frame") do
	temp4.Active = true
	temp4.BorderSizePixel = 0
	temp4.BackgroundColor3 = temp11
	temp4.Size = CacheArray[37]
	temp4.ZIndex = -6
	temp4.Parent = temp8
end
temp6 = Instance.new("ImageButton") do
	temp6.AutoButtonColor = false
	temp6.BackgroundTransparency = 1
	temp6.ImageTransparency = 1
	temp6.Size = CacheArray[7]
	temp6.ZIndex = -4
	temp6.Parent = temp8
end
local Settings_Tab = Instance.new("Frame") do
	Settings_Tab.BackgroundTransparency = 1
	Settings_Tab.Size = CacheArray[7]
	Settings_Tab.Visible = false
	Settings_Tab.Parent = Main
end
--Settings press
Connect(temp6.MouseButton1Click,function():()
	PlaySound("rbxassetid://103866342467024",2)
	Templates.Visible = false
	LayoutEditor.Visible = false
	ScaleSlider.Visible = false
	Settings_Tab.Visible = true
end)
--}
temp9(temp8,temp4,temp6,temp11,Color3.new(0, 0.34902, 0),Color3.new(0, 0.196078, 0))
temp6 = Instance.new("UICorner") do
	temp6.CornerRadius = CacheArray[20]
	temp6.Parent = temp8
end
temp6 = Instance.new("Frame") do
	temp6.BackgroundTransparency = 1
	temp6.Size = CacheArray[7]
	temp6.ZIndex = -5
	temp6.Parent = temp8
end

--[Children] {
temp4 = Instance.new("UIListLayout") do
	temp4.FillDirection = Enum.FillDirection.Horizontal
	temp4.SortOrder = Enum.SortOrder.LayoutOrder
	temp4.Parent = temp6
end
temp4 = Instance.new("TextLabel") do
	temp4.BackgroundTransparency = 1
	temp4.FontFace = Font_
	temp4.Size = CacheArray[7]
	temp4.Text = "Settings"
	temp4.TextColor3 = BrightText
	table.insert(Array_BrightText,temp4)
	temp4.TextScaled = true
	temp4.ZIndex = -5
	temp4.Parent = temp6
end
--[Children] {
temp5 = Instance.new("UIFlexItem") do
	temp5.FlexMode = Enum.UIFlexMode.Fill
	temp5.Parent = temp4
end
--}

temp4 = Instance.new("ImageLabel") do
	temp4.BackgroundTransparency = 1
	temp4.Image = "rbxassetid://128979304287575"
	temp4.ImageColor3 = BrightText
	table.insert(Array_Bright_Image,temp4)
	table.insert(Icons_List,temp4)
	temp4.Size = CacheArray[7]
	temp4.ZIndex = -5
	temp4.Parent = temp6
end
--[Children] {
Instance.new("UIAspectRatioConstraint",temp4)
--}
--}


--Settings tab
local SavingThread:thread
local AutoSaveData:()->()
local AutoSave_Input = Instance.new("TextBox") do
	AutoSave_Input.AnchorPoint = CacheArray[4]
	AutoSave_Input.BackgroundColor3 = InputFieldBackground
	AutoSave_Input.BorderColor3 = InputFieldBorder
	table.insert(Array_FieldBorder,AutoSave_Input)
	table.insert(Array_InputField,AutoSave_Input)
	AutoSave_Input.ClipsDescendants = true
	AutoSave_Input.ClearTextOnFocus = false
	AutoSave_Input.Position = UDim2.new(1,-85,0.5,25)
	AutoSave_Input.Size = CacheArray[5]
	AutoSave_Input.Text = tostring(AutoSaveTimeDelay)
	AutoSave_Input.TextColor3 = BrightText
	table.insert(Array_BrightText,AutoSave_Input)
	AutoSave_Input.TextSize = 25
end
local Icon_Button_Con = Instance.new("ImageButton") do
	Icon_Button_Con.AnchorPoint = CacheArray[4]
	Icon_Button_Con.AutoButtonColor = false
	Icon_Button_Con.BackgroundTransparency = 1
	Icon_Button_Con.Position = UDim2.new(0.25,-10,0.5,25)
	Icon_Button_Con.Size = CacheArray[5]
end
local Mute_Con = Instance.new("ImageButton") do
	Mute_Con.AnchorPoint = CacheArray[4]
	Mute_Con.AutoButtonColor = false
	Mute_Con.BackgroundTransparency = 1
	Mute_Con.Position = UDim2.new(0.75,-10,0.5,25)
	Mute_Con.Size = CacheArray[5]
end
local AutoSave_Con = Instance.new("ImageButton") do
	AutoSave_Con.AnchorPoint = CacheArray[4]
	AutoSave_Con.AutoButtonColor = false
	AutoSave_Con.BackgroundTransparency = 1
	AutoSave_Con.Position = UDim2.new(1,-25,0.5,25)
	AutoSave_Con.Size = CacheArray[5]
end

local Bold_Font:any = Font.new("rbxasset://fonts/families/SourceSansPro.json",Enum.FontWeight.Bold,Enum.FontStyle.Normal)
local UDim2_new_1_i50_0_3_OR_AUTOSAVE = UDim2.new(1,-50,0,3)
local UDim2_new_0_3_1_i63:any = UDim2.new(0,3,1,-63)



local ExportImport_Button_Hover = function(button:ImageButton,HintText:string):()
	ImageButton_Hover(button,HintText,BrightText)
end



temp4 = Instance.new("TextButton") do
	temp4.AnchorPoint = Vector2.xAxis
	temp4.BackgroundTransparency = 1
	temp4.FontFace = Font_
	temp4.Position = UDim2.fromScale(1,0)--Single use, no need caching
	temp4.Size = CacheArray[5]
	temp4.Text = "➡"
	temp4.TextColor3 = BrightText
	table.insert(Array_BrightText,temp4)
	temp4.TextSize = 50
	temp4.Parent = Settings_Tab
end
Connect(temp4.MouseButton1Click,function():()
	PlaySound("rbxassetid://103866342467024",2)
	Templates.Visible = true
	LayoutEditor.Visible = true
	ScaleSlider.Visible = true
	Settings_Tab.Visible = false
end)

--[Children] {
local temp_Folder = Instance.new("Frame") do
	temp_Folder.BackgroundTransparency = 1
	temp_Folder.Size = CacheArray[38]
	temp_Folder.Parent = Settings_Tab
end
--[Children] {
temp4 = Instance.new("TextLabel") do
	temp4.BackgroundTransparency = 1
	temp4.FontFace = Font_
	temp4.Size = CacheArray[3]
	temp4.Text = "Export"
	temp4.TextColor3 = BrightText
	table.insert(Array_BrightText,temp4)
	temp4.TextSize = 50
	temp4.TextTruncate = Enum.TextTruncate.SplitWord
	temp4.Parent = temp_Folder
end
temp4 = Instance.new("Frame") do
	temp4.AnchorPoint = Vector2_Half
	temp4.BackgroundColor3 = BrightText
	table.insert(Array_ColorFrame,temp4)
	temp4.BorderSizePixel = 0
	temp4.Position = CacheArray[3]
	temp4.Size = UDim2_new_1_i50_0_3_OR_AUTOSAVE
	temp4.Parent = temp_Folder
end
temp4 = Instance.new("TextLabel") do
	temp4.BackgroundTransparency = 1
	temp4.FontFace = Font_
	temp4.Position = CacheArray[28]
	temp4.Size = CacheArray[3]
	temp4.Text = "Import"
	temp4.TextColor3 = BrightText
	table.insert(Array_BrightText,temp4)
	temp4.TextSize = 50
	temp4.TextTruncate = Enum.TextTruncate.SplitWord
	temp4.Parent = temp_Folder
end
temp4 = Instance.new("Frame") do
	temp4.AnchorPoint = Vector2_Half_Zero
	temp4.BackgroundColor3 = BrightText
	temp4.BorderSizePixel = 0
	table.insert(Array_ColorFrame,temp4)
	temp4.Position = UDim2.new(0.5,0,0,12)
	temp4.Size = UDim2.new(0,3,1,-12)
	temp4.Parent = temp_Folder
end
temp4 = Instance.new("TextLabel") do
	temp4.BackgroundTransparency = 1
	temp4.FontFace = Bold_Font
	temp4.Position = CacheArray[26]
	temp4.Size = CacheArray[59]
	temp4.Text = "Code"
	temp4.TextColor3 = BrightText
	table.insert(Array_BrightText,temp4)
	temp4.TextSize = 25
	temp4.TextTruncate = Enum.TextTruncate.SplitWord
	temp4.Parent = temp_Folder
end
temp4 = Instance.new("TextLabel") do
	temp4.BackgroundTransparency = 1
	temp4.FontFace = Bold_Font
	temp4.Position = UDim2.new(0.167,28,0,50)
	temp4.Size = CacheArray[60]
	temp4.Text = "Binary Layout"
	temp4.TextColor3 = BrightText
	table.insert(Array_BrightText,temp4)
	temp4.TextSize = 25
	temp4.TextTruncate = Enum.TextTruncate.SplitWord
	temp4.Parent = temp_Folder
end
temp4 = Instance.new("TextLabel") do
	temp4.BackgroundTransparency = 1
	temp4.FontFace = Bold_Font
	temp4.Position = CacheArray[61]
	temp4.Size = CacheArray[62]
	temp4.Text = "All"
	temp4.TextColor3 = BrightText
	table.insert(Array_BrightText,temp4)
	temp4.TextSize = 25
	temp4.TextTruncate = Enum.TextTruncate.SplitWord
	temp4.Parent = temp_Folder
end
temp = UDim2.fromOffset(45,45)
temp4 = Instance.new("ImageLabel") do
	temp4.AnchorPoint = Vector2.one
	temp4.BackgroundTransparency = 1
	temp4.Image = "rbxassetid://88272104939493"
	temp4.ImageColor3 = BrightText
	table.insert(Array_Bright_Image,temp4)
	temp4.Position = CacheArray[63]
	temp4.Size = temp
	temp4.Parent = temp_Folder
end
temp4 = Instance.new("ImageLabel") do
	temp4.AnchorPoint = Vector2.yAxis
	temp4.BackgroundTransparency = 1
	temp4.Image = "rbxassetid://121989097272758"
	temp4.ImageColor3 = BrightText
	table.insert(Array_Bright_Image,temp4)
	temp4.Position = CacheArray[63]
	temp4.Size = temp
	temp4.Parent = temp_Folder
end
temp4 = Instance.new("Frame") do
	temp4.AnchorPoint = Vector2_Half_Zero
	temp4.BackgroundColor3 = BrightText
	table.insert(Array_ColorFrame,temp4)
	temp4.BorderSizePixel = 0
	temp4.Position = CacheArray[61]
	temp4.Size = UDim2_new_0_3_1_i63
	temp4.Parent = temp_Folder
end
temp4 = Instance.new("Frame") do
	temp4.AnchorPoint = Vector2_Half_Zero
	temp4.BackgroundColor3 = BrightText
	table.insert(Array_ColorFrame,temp4)
	temp4.BorderSizePixel = 0
	temp4.Position = UDim2.new(0.167,25,0,50)
	temp4.Size = UDim2_new_0_3_1_i63
	temp4.Parent = temp_Folder
end
temp4 = Instance.new("ImageButton") do
	temp4.AnchorPoint = Vector2_Half_One
	temp4.BackgroundTransparency = 1
	temp4.Image = "rbxassetid://88272104939493"
	temp4.ImageColor3 = BrightText
	table.insert(Array_Bright_Image,temp4)
	temp4.Position = UDim2.new(0.083,25,1,-15)
	temp4.Size = CacheArray[64]
	temp4.Parent = temp_Folder
end
--Code_Export_Button
ExportImport_Button_Hover(temp4,"Export code saves")

local Export_Script:LuaSourceContainer?=nil


Connect(temp4.MouseButton1Click,function():()
	PlaySound("rbxassetid://103866342467024",2)

	local Font_ = Font_
	local IsBinaryFormat = true
	local PromptSave = false
	local CompressionLvl = 22

	local Window,Bar = CreateWindow("Export Code")
	local Ok = Instance.new("TextButton") do
		Ok.AnchorPoint = Vector2_Half_One
		Ok.BackgroundColor3 = Color3_White
		Ok.BorderSizePixel = 0
		Ok.FontFace = Font_
		Ok.Position = Ok_Pos
		Ok.Size = Ok_Size
		Ok.Text = "Ok"
		Ok.TextColor3 = Color3_Black
		Ok.TextSize = 50
		Ok.ZIndex = 10
		Ok.Parent = Window
	end
	--[Children] {
	local temp = Instance.new("UIGradient") do
		temp.Color = Window_Gradient
		temp.Rotation = -90
		temp.Parent = Ok
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_2
		temp.Transparency = 0.9
		temp.ZIndex = 9
		temp.Parent = Ok
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_1
		temp.Transparency = 0.75
		temp.ZIndex = 9
		temp.Parent = Ok
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.Transparency = 0.5
		temp.ZIndex = 9
		temp.Parent = Ok
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_3
		temp.Transparency = 0.95
		temp.ZIndex = 9
		temp.Parent = Ok
	end
	local UDim2_fromScale_0_19__0_344 = CacheArray[39]
	--Save_Label
	temp = Instance.new("TextLabel") do
		temp.AnchorPoint = Vector2.one
		temp.BackgroundTransparency = 1
		temp.FontFace = Font_
		temp.Position = CacheArray[65]
		temp.Size = UDim2_fromScale_0_19__0_344
		temp.Text = "Save"
		temp.TextColor3 = Color3_Black
		temp.TextSize = 40
		temp.TextTruncate = Enum.TextTruncate.SplitWord
		temp.ZIndex = 10
		temp.Parent = Window
	end

	local Save_Button = Instance.new("ImageButton") do
		Save_Button.AnchorPoint = Vector2.one
		Save_Button.AutoButtonColor = false
		Save_Button.BackgroundTransparency = 1
		Save_Button.Image = "rbxassetid://78966475852487"
		Save_Button.Position = CacheArray[66]
		Save_Button.Size = CacheArray[5]
		Save_Button.Parent = Window
	end

	Connect(Save_Button.MouseButton1Click,function():()
		local _PromptSave = not PromptSave
		PromptSave=_PromptSave
		if _PromptSave then
			Save_Button.Image = "rbxassetid://131950065573162"
			return
		end
		Save_Button.Image = "rbxassetid://78966475852487"
	end)
	--Compression_Label
	temp = Instance.new("TextLabel") do
		temp.AnchorPoint = Vector2_Half_One
		temp.BackgroundTransparency = 1
		temp.FontFace = Font_
		temp.Position = CacheArray[40]
		temp.Size = UDim2_fromScale_0_19__0_344
		temp.Text = "Compression"
		temp.TextColor3 = Color3_Black
		temp.TextSize = 16
		temp.TextTruncate = Enum.TextTruncate.SplitWord
		temp.ZIndex = 10
		temp.Parent = Window
	end
	local Compression = Instance.new("TextBox") do
		Compression.AnchorPoint = Vector2_Half_One
		Compression.BackgroundColor3 = Color3_White
		Compression.BorderSizePixel = 0
		Compression.ClearTextOnFocus = false
		Compression.FontFace = Font_
		Compression.Position = CacheArray[41]
		Compression.Size = CacheArray[42]
		Compression.Text = "22"
		Compression.TextColor3 = Color3_Black
		Compression.TextSize = 50
		Compression.ZIndex = 10
		Compression.Parent = Window
	end
	Connect(Compression.FocusLost,function():()
		local num = math.clamp((tonumber(Compression.Text) or 22)//1,-7,22)
		CompressionLvl=num
		Compression.Text = tostring(num)
	end)
	--[Children] {
	temp = Instance.new("UIGradient") do
		temp.Color = Window_Gradient
		temp.Rotation = -90
		temp.Parent = Compression
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_2
		temp.Transparency = 0.9
		temp.ZIndex = 9
		temp.Parent = Compression
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_1
		temp.Transparency = 0.75
		temp.ZIndex = 9
		temp.Parent = Compression
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.Transparency = 0.5
		temp.ZIndex = 9
		temp.Parent = Compression
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_3
		temp.Transparency = 0.95
		temp.ZIndex = 9
		temp.Parent = Compression
	end
	--}

	local Binary = Instance.new("TextButton") do
		Binary.AnchorPoint = Vector2_Half_One
		Binary.BackgroundColor3 = Color3_White
		Binary.BorderSizePixel = 0
		Binary.FontFace = Font_
		Binary.Position = CacheArray[1]
		Binary.Size = Ok_Size
		Binary.Text = "Binary"
		Binary.TextColor3 = Color3_Black
		Binary.TextSize = 50
		Binary.TextTruncate = Enum.TextTruncate.SplitWord
		Binary.ZIndex = 10
		Binary.Parent = Window
	end
	--[Children] {
	temp = Instance.new("UIGradient") do
		temp.Color = Window_Gradient
		temp.Rotation = -90
		temp.Parent = Binary
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_2
		temp.Transparency = 0.9
		temp.ZIndex = 9
		temp.Parent = Binary
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_1
		temp.Transparency = 0.75
		temp.ZIndex = 9
		temp.Parent = Binary
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.Transparency = 0.5
		temp.ZIndex = 9
		temp.Parent = Binary
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_3
		temp.Transparency = 0.95
		temp.ZIndex = 9
		temp.Parent = Binary
	end
	local SelectionStroke = Instance.new("UIStroke") do
		SelectionStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		SelectionStroke.Color = SelectionColor
		SelectionStroke.Thickness = 2
		SelectionStroke.ZIndex = 10
		SelectionStroke.Parent = Binary
	end
	--}
	Connect(Binary.MouseButton1Click,function():()
		IsBinaryFormat=true
		SelectionStroke.Parent = Binary
	end)

	local JSON = Instance.new("TextButton") do
		JSON.AnchorPoint = Vector2_Half_One
		JSON.BackgroundColor3 = Color3_White
		JSON.BorderSizePixel = 0
		JSON.FontFace = Font_
		JSON.Position = CacheArray[77]
		JSON.Size = Ok_Size
		JSON.Text = "JSON"
		JSON.TextColor3 = Color3_Black
		JSON.TextSize = 50
		JSON.TextTruncate = Enum.TextTruncate.SplitWord
		JSON.ZIndex = 10
		JSON.Parent = Window
	end
	Connect(JSON.MouseButton1Click,function():()
		IsBinaryFormat=false
		SelectionStroke.Parent = JSON
	end)
	--[Children] {
	temp = Instance.new("UIGradient") do
		temp.Color = Window_Gradient
		temp.Rotation = -90
		temp.Parent = JSON
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_2
		temp.Transparency = 0.9
		temp.ZIndex = 9
		temp.Parent = JSON
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_1
		temp.Transparency = 0.75
		temp.ZIndex = 9
		temp.Parent = JSON
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.Transparency = 0.5
		temp.ZIndex = 9
		temp.Parent = JSON
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_3
		temp.Transparency = 0.95
		temp.ZIndex = 9
		temp.Parent = JSON
	end
	--}
	Connect(Ok.MouseButton1Click,function():()
		Destroy(Bar)
		PlaySound("rbxassetid://105989164103918",2)
		local script = Export_Script::LuaSourceContainer
		if not script then
			script = Instance.new("Script")
			script.Archivable = false
			script.RunContext = Enum.RunContext.Plugin
			script.Enabled = false
			script.Name = "Export_"..UserName
			script.Parent = game
			Once(GetPropertyChangedSignal(script,"Parent"),function():()
				Export_Script=nil
			end)
			Export_Script = script
		end
		local Registered_CodeSaves = Registered_CodeSaves
		if IsBinaryFormat then
			local len = 6
			local n = 0
			for i,v in Registered_CodeSaves do
				n+=1
				len += 5+#i+#v
			end
			local buff = buffer.create(len)
			buffer.writeu32(buff,0,0x43505359) --YSPC Code only file format
			buffer.writeu16(buff,4,n)
			local EntryPtr = 6
			for i,v in Registered_CodeSaves do
				--Name
				local i_len = #i
				buffer.writeu8(buff,EntryPtr,i_len)
				EntryPtr+=1
				buffer.writestring(buff,EntryPtr,i)
				EntryPtr+=i_len
				--Source
				local v_len = #v
				buffer.writeu32(buff,EntryPtr,v_len)
				EntryPtr+=4
				buffer.writestring(buff,EntryPtr,v)
				EntryPtr+=v_len
			end
			buff = CompressBuffer(EncodingService,buff,Enum.CompressionAlgorithm.Zstd,CompressionLvl)
			buff = Base64Encode(EncodingService,buff)
			local str = buffer.readstring(buff,0,buffer.len(buff))
			UpdateSourceAsync(ScriptEditorService,script,function():string
				return str
			end)
			OpenScriptDocumentAsync(ScriptEditorService,script)
			if PromptSave then
				Selection__Set(Selection,{script})
				PromptSaveSelectionAsync(plugin,"Export_yspc")
			end
			return
		end
		--json slop
		local tab = {}::JSON_Code
		for i,v in Registered_CodeSaves do
			tab[i]=v
		end
		local str = JSONEncode(HttpService,tab)
		UpdateSourceAsync(ScriptEditorService,script,function():string
			return str
		end)
		OpenScriptDocumentAsync(ScriptEditorService,script)
		if PromptSave then
			Selection__Set(Selection,{script})
			PromptSaveSelectionAsync(plugin,"Export_json")
		end
	end)
end)
--[Children] {
Instance.new("UIAspectRatioConstraint",temp4)
--}
temp4 = Instance.new("ImageButton") do
	temp4.AnchorPoint = Vector2_Half_One
	temp4.BackgroundTransparency = 1
	temp4.Image = "rbxassetid://88272104939493"
	temp4.ImageColor3 = BrightText
	table.insert(Array_Bright_Image,temp4)
	temp4.Position = CacheArray[67]
	temp4.Size = CacheArray[64]
	temp4.Parent = temp_Folder
end
--BinaryLayout_Export_Button
ExportImport_Button_Hover(temp4,"Export binary layouts")
Connect(temp4.MouseButton1Click,function():()
	PlaySound("rbxassetid://103866342467024",2)

	local Font_ = Font_
	local IsBinaryFormat = true
	local PromptSave = false
	local CompressionLvl = 22

	local Window,Bar = CreateWindow("Export Binary Layout")
	local Ok = Instance.new("TextButton") do
		Ok.AnchorPoint = Vector2_Half_One
		Ok.BackgroundColor3 = Color3_White
		Ok.BorderSizePixel = 0
		Ok.FontFace = Font_
		Ok.Position = Ok_Pos
		Ok.Size = Ok_Size
		Ok.Text = "Ok"
		Ok.TextColor3 = Color3_Black
		Ok.TextSize = 50
		Ok.ZIndex = 10
		Ok.Parent = Window
	end
	--[Children] {
	local temp = Instance.new("UIGradient") do
		temp.Color = Window_Gradient
		temp.Rotation = -90
		temp.Parent = Ok
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_2
		temp.Transparency = 0.9
		temp.ZIndex = 9
		temp.Parent = Ok
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_1
		temp.Transparency = 0.75
		temp.ZIndex = 9
		temp.Parent = Ok
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.Transparency = 0.5
		temp.ZIndex = 9
		temp.Parent = Ok
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_3
		temp.Transparency = 0.95
		temp.ZIndex = 9
		temp.Parent = Ok
	end
	local UDim2_fromScale_0_19__0_344 = CacheArray[39]
	--Save_Label
	temp = Instance.new("TextLabel") do
		temp.AnchorPoint = Vector2.one
		temp.BackgroundTransparency = 1
		temp.FontFace = Font_
		temp.Position = CacheArray[65]
		temp.Size = UDim2_fromScale_0_19__0_344
		temp.Text = "Save"
		temp.TextColor3 = Color3_Black
		temp.TextSize = 40
		temp.TextTruncate = Enum.TextTruncate.SplitWord
		temp.ZIndex = 10
		temp.Parent = Window
	end

	local Save_Button = Instance.new("ImageButton") do
		Save_Button.AnchorPoint = Vector2.one
		Save_Button.AutoButtonColor = false
		Save_Button.BackgroundTransparency = 1
		Save_Button.Image = "rbxassetid://78966475852487"
		Save_Button.Position = CacheArray[66]
		Save_Button.Size = CacheArray[5]
		Save_Button.Parent = Window
	end

	Connect(Save_Button.MouseButton1Click,function():()
		local _PromptSave = not PromptSave
		PromptSave=_PromptSave
		if _PromptSave then
			Save_Button.Image = "rbxassetid://131950065573162"
			return
		end
		Save_Button.Image = "rbxassetid://78966475852487"
	end)
	--Compression_Label
	temp = Instance.new("TextLabel") do
		temp.AnchorPoint = Vector2_Half_One
		temp.BackgroundTransparency = 1
		temp.FontFace = Font_
		temp.Position = CacheArray[40]
		temp.Size = UDim2_fromScale_0_19__0_344
		temp.Text = "Compression"
		temp.TextColor3 = Color3_Black
		temp.TextSize = 16
		temp.TextTruncate = Enum.TextTruncate.SplitWord
		temp.ZIndex = 10
		temp.Parent = Window
	end
	local Compression = Instance.new("TextBox") do
		Compression.AnchorPoint = Vector2_Half_One
		Compression.BackgroundColor3 = Color3_White
		Compression.BorderSizePixel = 0
		Compression.ClearTextOnFocus = false
		Compression.FontFace = Font_
		Compression.Position = CacheArray[41]
		Compression.Size = CacheArray[42]
		Compression.Text = "22"
		Compression.TextColor3 = Color3_Black
		Compression.TextSize = 50
		Compression.ZIndex = 10
		Compression.Parent = Window
	end
	Connect(Compression.FocusLost,function():()
		local num = math.clamp((tonumber(Compression.Text) or 22)//1,-7,22)
		CompressionLvl=num
		Compression.Text = tostring(num)
	end)
	--[Children] {
	temp = Instance.new("UIGradient") do
		temp.Color = Window_Gradient
		temp.Rotation = -90
		temp.Parent = Compression
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_2
		temp.Transparency = 0.9
		temp.ZIndex = 9
		temp.Parent = Compression
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_1
		temp.Transparency = 0.75
		temp.ZIndex = 9
		temp.Parent = Compression
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.Transparency = 0.5
		temp.ZIndex = 9
		temp.Parent = Compression
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_3
		temp.Transparency = 0.95
		temp.ZIndex = 9
		temp.Parent = Compression
	end
	--}

	local Binary = Instance.new("TextButton") do
		Binary.AnchorPoint = Vector2_Half_One
		Binary.BackgroundColor3 = Color3_White
		Binary.BorderSizePixel = 0
		Binary.FontFace = Font_
		Binary.Position = CacheArray[1]
		Binary.Size = Ok_Size
		Binary.Text = "Binary"
		Binary.TextColor3 = Color3_Black
		Binary.TextSize = 50
		Binary.TextTruncate = Enum.TextTruncate.SplitWord
		Binary.ZIndex = 10
		Binary.Parent = Window
	end
	--[Children] {
	temp = Instance.new("UIGradient") do
		temp.Color = Window_Gradient
		temp.Rotation = -90
		temp.Parent = Binary
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_2
		temp.Transparency = 0.9
		temp.ZIndex = 9
		temp.Parent = Binary
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_1
		temp.Transparency = 0.75
		temp.ZIndex = 9
		temp.Parent = Binary
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.Transparency = 0.5
		temp.ZIndex = 9
		temp.Parent = Binary
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_3
		temp.Transparency = 0.95
		temp.ZIndex = 9
		temp.Parent = Binary
	end
	local SelectionStroke = Instance.new("UIStroke") do
		SelectionStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		SelectionStroke.Color = SelectionColor
		SelectionStroke.Thickness = 2
		SelectionStroke.ZIndex = 10
		SelectionStroke.Parent = Binary
	end
	--}
	Connect(Binary.MouseButton1Click,function():()
		IsBinaryFormat=true
		SelectionStroke.Parent = Binary
	end)

	local JSON = Instance.new("TextButton") do
		JSON.AnchorPoint = Vector2_Half_One
		JSON.BackgroundColor3 = Color3_White
		JSON.BorderSizePixel = 0
		JSON.FontFace = Font_
		JSON.Position = CacheArray[77]
		JSON.Size = Ok_Size
		JSON.Text = "JSON"
		JSON.TextColor3 = Color3_Black
		JSON.TextSize = 50
		JSON.TextTruncate = Enum.TextTruncate.SplitWord
		JSON.ZIndex = 10
		JSON.Parent = Window
	end
	Connect(JSON.MouseButton1Click,function():()
		IsBinaryFormat=false
		SelectionStroke.Parent = JSON
	end)
	--[Children] {
	temp = Instance.new("UIGradient") do
		temp.Color = Window_Gradient
		temp.Rotation = -90
		temp.Parent = JSON
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_2
		temp.Transparency = 0.9
		temp.ZIndex = 9
		temp.Parent = JSON
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_1
		temp.Transparency = 0.75
		temp.ZIndex = 9
		temp.Parent = JSON
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.Transparency = 0.5
		temp.ZIndex = 9
		temp.Parent = JSON
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_3
		temp.Transparency = 0.95
		temp.ZIndex = 9
		temp.Parent = JSON
	end
	--}
	Connect(Ok.MouseButton1Click,function():()
		Destroy(Bar)
		PlaySound("rbxassetid://105989164103918",2)
		local script = Export_Script::LuaSourceContainer
		if not script then
			script = Instance.new("Script")
			script.Archivable = false
			script.RunContext = Enum.RunContext.Plugin
			script.Enabled = false
			script.Name = "Export_"..UserName
			script.Parent = game
			Once(GetPropertyChangedSignal(script,"Parent"),function():()
				Export_Script=nil
			end)
			Export_Script = script
		end
		local Registered_BinaryLayout = Registered_BinaryLayout
		if IsBinaryFormat then
			local len = 6
			local n = 0

			for i,v in Registered_BinaryLayout do
				n+=1
				len+=2+#i--Name + key count U8 tag
				for ii,Layout_buff in v do
					local a = buffer.readu8(Layout_buff,0)
					local Key = buffer.readstring(Layout_buff,1,a)

					local b = buffer.readu8(Layout_buff,a+1)
					local DataType = buffer.readstring(Layout_buff,a+2,b)

					local off = a + b + 2
					local DefaultValue = buffer.readstring(Layout_buff,off,buffer.len(Layout_buff)-off)

					len+=3+#Key+#DataType+#DefaultValue
				end
			end
			local buff = buffer.create(len)
			buffer.writeu32(buff,0,0x4C425359) --YSBL Binary Layout only file format
			buffer.writeu16(buff,4,n)
			local EntryPtr = 6

			for i,v in Registered_BinaryLayout do
				local i_len = #i
				buffer.writeu8(buff,EntryPtr,i_len)
				EntryPtr+=1
				buffer.writestring(buff,EntryPtr,i)
				EntryPtr+=i_len
				--COUNT OF THEM
				buffer.writeu8(buff,EntryPtr,#v)
				EntryPtr+=1

				for ii,Layout_buff in v do
					--Key
					local a = buffer.readu8(Layout_buff,0)
					buffer.writeu8(buff,EntryPtr,a)
					EntryPtr+=1
					local Key = buffer.readstring(Layout_buff,1,a)
					buffer.writestring(buff,EntryPtr,Key)
					EntryPtr+=a
					--DataType
					local b = buffer.readu8(Layout_buff,a+1)
					buffer.writeu8(buff,EntryPtr,b)
					EntryPtr+=1
					local DataType = buffer.readstring(Layout_buff,a+2,b)
					buffer.writestring(buff,EntryPtr,DataType)
					EntryPtr+=b
					--Default Value
					local off = a + b + 2
					local DefaultValue = buffer.readstring(Layout_buff,off,buffer.len(Layout_buff)-off)
					local DefaultValue_len = #DefaultValue
					buffer.writeu8(buff,EntryPtr,DefaultValue_len)
					EntryPtr+=1
					buffer.writestring(buff,EntryPtr,DefaultValue)
					EntryPtr+=DefaultValue_len
				end
			end
			buff = CompressBuffer(EncodingService,buff,Enum.CompressionAlgorithm.Zstd,CompressionLvl)
			buff = Base64Encode(EncodingService,buff)
			local str = buffer.readstring(buff,0,buffer.len(buff))
			UpdateSourceAsync(ScriptEditorService,script,function():string
				return str
			end)
			OpenScriptDocumentAsync(ScriptEditorService,script)
			if PromptSave then
				Selection__Set(Selection,{script})
				PromptSaveSelectionAsync(plugin,"Export_ysbl")
			end
			return
		end
		--json slop
		local tab = {}::{[string]:JSON_BinaryLayout}
		for i,v in Registered_BinaryLayout do
			local t = {}::JSON_BinaryLayout
			for ii,Layout_buff in v do
				local a = buffer.readu8(Layout_buff,0)
				local Key = buffer.readstring(Layout_buff,1,a)

				local b = buffer.readu8(Layout_buff,a+1)
				local DataType = buffer.readstring(Layout_buff,a+2,b)

				local off = a + b + 2
				local DefaultValue = buffer.readstring(Layout_buff,off,buffer.len(Layout_buff)-off)
				t[ii] = {Key=Key;DataType=DataType;DefaultValue=DefaultValue;}
			end
			tab[i]=t
		end
		local str = JSONEncode(HttpService,tab)
		UpdateSourceAsync(ScriptEditorService,script,function():string
			return str
		end)
		OpenScriptDocumentAsync(ScriptEditorService,script)
		if PromptSave then
			Selection__Set(Selection,{script})
			PromptSaveSelectionAsync(plugin,"Export_json")
		end
	end)

end)
--[Children] {
Instance.new("UIAspectRatioConstraint",temp4)
--}
temp4 = Instance.new("ImageButton") do
	temp4.AnchorPoint = Vector2_Half_One
	temp4.BackgroundTransparency = 1
	temp4.Image = "rbxassetid://88272104939493"
	temp4.ImageColor3 = BrightText
	table.insert(Array_Bright_Image,temp4)
	temp4.Position = UDim2.new(0.417,13,1,-15)
	temp4.Size = CacheArray[64]
	temp4.Parent = temp_Folder
end

--Export All
ExportImport_Button_Hover(temp4,"Export all plugin data")
Connect(temp4.MouseButton1Click,function():()
	PlaySound("rbxassetid://103866342467024",2)

	local Font_ = Font_
	local IsBinaryFormat = true
	local PromptSave = false
	local CompressionLvl = 22

	local Window,Bar = CreateWindow("Export Entire Save")
	local Ok = Instance.new("TextButton") do
		Ok.AnchorPoint = Vector2_Half_One
		Ok.BackgroundColor3 = Color3_White
		Ok.BorderSizePixel = 0
		Ok.FontFace = Font_
		Ok.Position = Ok_Pos
		Ok.Size = Ok_Size
		Ok.Text = "Ok"
		Ok.TextColor3 = Color3_Black
		Ok.TextSize = 50
		Ok.ZIndex = 10
		Ok.Parent = Window
	end
	--[Children] {
	local temp = Instance.new("UIGradient") do
		temp.Color = Window_Gradient
		temp.Rotation = -90
		temp.Parent = Ok
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_2
		temp.Transparency = 0.9
		temp.ZIndex = 9
		temp.Parent = Ok
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_1
		temp.Transparency = 0.75
		temp.ZIndex = 9
		temp.Parent = Ok
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.Transparency = 0.5
		temp.ZIndex = 9
		temp.Parent = Ok
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_3
		temp.Transparency = 0.95
		temp.ZIndex = 9
		temp.Parent = Ok
	end
	local UDim2_fromScale_0_19__0_344 = CacheArray[39]
	--Save_Label
	temp = Instance.new("TextLabel") do
		temp.AnchorPoint = Vector2.one
		temp.BackgroundTransparency = 1
		temp.FontFace = Font_
		temp.Position = CacheArray[65]
		temp.Size = UDim2_fromScale_0_19__0_344
		temp.Text = "Save"
		temp.TextColor3 = Color3_Black
		temp.TextSize = 40
		temp.TextTruncate = Enum.TextTruncate.SplitWord
		temp.ZIndex = 10
		temp.Parent = Window
	end

	local Save_Button = Instance.new("ImageButton") do
		Save_Button.AnchorPoint = Vector2.one
		Save_Button.AutoButtonColor = false
		Save_Button.BackgroundTransparency = 1
		Save_Button.Image = "rbxassetid://78966475852487"
		Save_Button.Position = CacheArray[66]
		Save_Button.Size = CacheArray[5]
		Save_Button.Parent = Window
	end

	Connect(Save_Button.MouseButton1Click,function():()
		local _PromptSave = not PromptSave
		PromptSave=_PromptSave
		if _PromptSave then
			Save_Button.Image = "rbxassetid://131950065573162"
			return
		end
		Save_Button.Image = "rbxassetid://78966475852487"
	end)

	--Compression_Label
	temp = Instance.new("TextLabel") do
		temp.AnchorPoint = Vector2_Half_One
		temp.BackgroundTransparency = 1
		temp.FontFace = Font_
		temp.Position = CacheArray[40]
		temp.Size = UDim2_fromScale_0_19__0_344
		temp.Text = "Compression"
		temp.TextColor3 = Color3_Black
		temp.TextSize = 16
		temp.TextTruncate = Enum.TextTruncate.SplitWord
		temp.ZIndex = 10
		temp.Parent = Window
	end
	local Compression = Instance.new("TextBox") do
		Compression.AnchorPoint = Vector2_Half_One
		Compression.BackgroundColor3 = Color3_White
		Compression.BorderSizePixel = 0
		Compression.ClearTextOnFocus = false
		Compression.FontFace = Font_
		Compression.Position = CacheArray[41]
		Compression.Size = CacheArray[42]
		Compression.Text = "22"
		Compression.TextColor3 = Color3_Black
		Compression.TextSize = 50
		Compression.ZIndex = 10
		Compression.Parent = Window
	end
	Connect(Compression.FocusLost,function():()
		local num = math.clamp((tonumber(Compression.Text) or 22)//1,-7,22)
		CompressionLvl=num
		Compression.Text = tostring(num)
	end)
	--[Children] {
	temp = Instance.new("UIGradient") do
		temp.Color = Window_Gradient
		temp.Rotation = -90
		temp.Parent = Compression
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_2
		temp.Transparency = 0.9
		temp.ZIndex = 9
		temp.Parent = Compression
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_1
		temp.Transparency = 0.75
		temp.ZIndex = 9
		temp.Parent = Compression
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.Transparency = 0.5
		temp.ZIndex = 9
		temp.Parent = Compression
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_3
		temp.Transparency = 0.95
		temp.ZIndex = 9
		temp.Parent = Compression
	end
	--}

	local Binary = Instance.new("TextButton") do
		Binary.AnchorPoint = Vector2_Half_One
		Binary.BackgroundColor3 = Color3_White
		Binary.BorderSizePixel = 0
		Binary.FontFace = Font_
		Binary.Position = CacheArray[1]
		Binary.Size = Ok_Size
		Binary.Text = "Binary"
		Binary.TextColor3 = Color3_Black
		Binary.TextSize = 50
		Binary.TextTruncate = Enum.TextTruncate.SplitWord
		Binary.ZIndex = 10
		Binary.Parent = Window
	end
	--[Children] {
	temp = Instance.new("UIGradient") do
		temp.Color = Window_Gradient
		temp.Rotation = -90
		temp.Parent = Binary
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_2
		temp.Transparency = 0.9
		temp.ZIndex = 9
		temp.Parent = Binary
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_1
		temp.Transparency = 0.75
		temp.ZIndex = 9
		temp.Parent = Binary
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.Transparency = 0.5
		temp.ZIndex = 9
		temp.Parent = Binary
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_3
		temp.Transparency = 0.95
		temp.ZIndex = 9
		temp.Parent = Binary
	end
	local SelectionStroke = Instance.new("UIStroke") do
		SelectionStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		SelectionStroke.Color = SelectionColor
		SelectionStroke.Thickness = 2
		SelectionStroke.ZIndex = 10
		SelectionStroke.Parent = Binary
	end
	--}
	Connect(Binary.MouseButton1Click,function():()
		IsBinaryFormat=true
		SelectionStroke.Parent = Binary
	end)

	local JSON = Instance.new("TextButton") do
		JSON.AnchorPoint = Vector2_Half_One
		JSON.BackgroundColor3 = Color3_White
		JSON.BorderSizePixel = 0
		JSON.FontFace = Font_
		JSON.Position = CacheArray[77]
		JSON.Size = Ok_Size
		JSON.Text = "JSON"
		JSON.TextColor3 = Color3_Black
		JSON.TextSize = 50
		JSON.TextTruncate = Enum.TextTruncate.SplitWord
		JSON.ZIndex = 10
		JSON.Parent = Window
	end
	Connect(JSON.MouseButton1Click,function():()
		IsBinaryFormat=false
		SelectionStroke.Parent = JSON
	end)
	--[Children] {
	temp = Instance.new("UIGradient") do
		temp.Color = Window_Gradient
		temp.Rotation = -90
		temp.Parent = JSON
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_2
		temp.Transparency = 0.9
		temp.ZIndex = 9
		temp.Parent = JSON
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_1
		temp.Transparency = 0.75
		temp.ZIndex = 9
		temp.Parent = JSON
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.Transparency = 0.5
		temp.ZIndex = 9
		temp.Parent = JSON
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_3
		temp.Transparency = 0.95
		temp.ZIndex = 9
		temp.Parent = JSON
	end
	--}
	Connect(Ok.MouseButton1Click,function():()
		Destroy(Bar)
		PlaySound("rbxassetid://105989164103918",2)
		local script = Export_Script::LuaSourceContainer
		if not script then
			script = Instance.new("Script")
			script.Archivable = false
			script.RunContext = Enum.RunContext.Plugin
			script.Enabled = false
			script.Name = "Export_"..UserName
			script.Parent = game
			Once(GetPropertyChangedSignal(script,"Parent"),function():()
				Export_Script=nil
			end)
			Export_Script = script
		end
		local Registered_BinaryLayout = Registered_BinaryLayout
		local Registered_CodeSaves = Registered_CodeSaves
		local DataTypes_Code_Source = DataTypes_Code_Source
		local Assemblers_Source = Assemblers_Source
		local Current_Assembler_Key = Current_Assembler_Key
		local Emitters_Source = Emitters_Source
		local Current_Emitter_Key = Current_Emitter_Key
		local ByteConsumption_Source = ByteConsumption_Source
		if IsBinaryFormat then
			local len_Datatype_Source = #DataTypes_Code_Source
			local len_Assemblers_Source = #Assemblers_Source
			local len_Current_Assembler_Key = #Current_Assembler_Key
			local len_Emitters_Source = #Emitters_Source
			local len_Current_Emitter_Key = #Current_Emitter_Key
			local len_ByteConsumption_Source = #ByteConsumption_Source

			local len = 30+len_Datatype_Source+len_Assemblers_Source+len_Current_Assembler_Key+len_Emitters_Source+len_Current_Emitter_Key+len_ByteConsumption_Source

			local n_Code = 0
			for i,v in Registered_CodeSaves do
				n_Code+=1
				len += 5+#i+#v
			end
			local n_BinaryLayout = 0

			for i,v in Registered_BinaryLayout do
				n_BinaryLayout+=1
				len+=2+#i--Name + key count U8 tag
				for ii,Layout_buff in v do
					local a = buffer.readu8(Layout_buff,0)
					local Key = buffer.readstring(Layout_buff,1,a)

					local b = buffer.readu8(Layout_buff,a+1)
					local DataType = buffer.readstring(Layout_buff,a+2,b)

					local off = a + b + 2
					local DefaultValue = buffer.readstring(Layout_buff,off,buffer.len(Layout_buff)-off)

					len+=3+#Key+#DataType+#DefaultValue
				end
			end




			local buff = buffer.create(len)
			buffer.writeu32(buff,0,0x52505359) --YSPR Export Entire PrePack save file format

			buffer.writeu32(buff,4,len_Datatype_Source)
			local EntryPtr = 8
			buffer.writestring(buff,EntryPtr,DataTypes_Code_Source)
			EntryPtr+=len_Datatype_Source

			buffer.writeu16(buff,EntryPtr,n_Code)
			EntryPtr+=2
			for i,v in Registered_CodeSaves do
				--Name
				local i_len = #i
				buffer.writeu8(buff,EntryPtr,i_len)
				EntryPtr+=1
				buffer.writestring(buff,EntryPtr,i)
				EntryPtr+=i_len
				--Source
				local v_len = #v
				buffer.writeu32(buff,EntryPtr,v_len)
				EntryPtr+=4
				buffer.writestring(buff,EntryPtr,v)
				EntryPtr+=v_len
			end
			buffer.writeu16(buff,EntryPtr,n_BinaryLayout)
			EntryPtr+=2

			for i,v in Registered_BinaryLayout do
				local i_len = #i
				buffer.writeu8(buff,EntryPtr,i_len)
				EntryPtr+=1
				buffer.writestring(buff,EntryPtr,i)
				EntryPtr+=i_len
				--COUNT OF THEM
				buffer.writeu8(buff,EntryPtr,#v)
				EntryPtr+=1

				for ii,Layout_buff in v do
					--Key
					local a = buffer.readu8(Layout_buff,0)
					buffer.writeu8(buff,EntryPtr,a)
					EntryPtr+=1
					local Key = buffer.readstring(Layout_buff,1,a)
					buffer.writestring(buff,EntryPtr,Key)
					EntryPtr+=a
					--DataType
					local b = buffer.readu8(Layout_buff,a+1)
					buffer.writeu8(buff,EntryPtr,b)
					EntryPtr+=1
					local DataType = buffer.readstring(Layout_buff,a+2,b)
					buffer.writestring(buff,EntryPtr,DataType)
					EntryPtr+=b
					--Default Value
					local off = a + b + 2
					local DefaultValue = buffer.readstring(Layout_buff,off,buffer.len(Layout_buff)-off)
					local DefaultValue_len = #DefaultValue
					buffer.writeu8(buff,EntryPtr,DefaultValue_len)
					EntryPtr+=1
					buffer.writestring(buff,EntryPtr,DefaultValue)
					EntryPtr+=DefaultValue_len
				end
			end

			buffer.writeu32(buff,EntryPtr,len_Assemblers_Source)
			EntryPtr+=4
			buffer.writestring(buff,EntryPtr,Assemblers_Source)
			EntryPtr+=len_Assemblers_Source

			buffer.writeu8(buff,EntryPtr,len_Current_Assembler_Key)
			EntryPtr+=1
			buffer.writestring(buff,EntryPtr,Current_Assembler_Key)
			EntryPtr+=len_Current_Assembler_Key

			buffer.writeu32(buff,EntryPtr,len_Emitters_Source)
			EntryPtr+=4
			buffer.writestring(buff,EntryPtr,Emitters_Source)
			EntryPtr+=len_Emitters_Source

			buffer.writeu8(buff,EntryPtr,len_Current_Emitter_Key)
			EntryPtr+=1
			buffer.writestring(buff,EntryPtr,Current_Emitter_Key)
			EntryPtr+=len_Current_Emitter_Key

			buffer.writeu32(buff,EntryPtr,len_ByteConsumption_Source)
			EntryPtr+=4
			buffer.writestring(buff,EntryPtr,ByteConsumption_Source)
			EntryPtr+=len_ByteConsumption_Source

			buffer.writeu8(buff,EntryPtr,(ScaleSlider_Procentage*255)//1)
			EntryPtr+=1
			buffer.writeu8(buff,EntryPtr,AutoSaveTimeDelay-1)
			EntryPtr+=1
			buffer.writeu8(buff,EntryPtr,(SoundVolumeMult*255)//1)
			EntryPtr+=1

			local pack = 0
			if VolumeEnabled then
				pack=1
			end
			if temp5 then
				pack = bit32.bor(pack,0b10)
			end
			if UDim2_new_1_i50_0_3_OR_AUTOSAVE then
				pack = bit32.bor(pack,0b100)
			end

			buffer.writeu8(buff,EntryPtr,pack)
			--EntryPtr+=1

			buff = CompressBuffer(EncodingService,buff,Enum.CompressionAlgorithm.Zstd,CompressionLvl)
			buff = Base64Encode(EncodingService,buff)
			local str = buffer.readstring(buff,0,buffer.len(buff))
			UpdateSourceAsync(ScriptEditorService,script,function():string
				return str
			end)
			OpenScriptDocumentAsync(ScriptEditorService,script)
			if PromptSave then
				Selection__Set(Selection,{script})
				PromptSaveSelectionAsync(plugin,"Export_yspr")
			end
			return
		end
		--json slop

		local Code_Export = {}::JSON_Code
		for i,v in Registered_CodeSaves do
			Code_Export[i]=v
		end
		local BinaryLayout_Export = {}::{[string]:JSON_BinaryLayout}
		for i,v in Registered_BinaryLayout do
			local t = {}::JSON_BinaryLayout
			for ii,Layout_buff in v do
				local a = buffer.readu8(Layout_buff,0)
				local Key = buffer.readstring(Layout_buff,1,a)

				local b = buffer.readu8(Layout_buff,a+1)
				local DataType = buffer.readstring(Layout_buff,a+2,b)

				local off = a + b + 2
				local DefaultValue = buffer.readstring(Layout_buff,off,buffer.len(Layout_buff)-off)
				t[ii] = {Key=Key;DataType=DataType;DefaultValue=DefaultValue;}
			end
			BinaryLayout_Export[i]=t
		end


		local Export_Table:ExportJSON = {
			Code = Code_Export;
			BinaryLayout = BinaryLayout_Export;
			DataTypesSource = DataTypes_Code_Source;
			AssemblersSource = Assemblers_Source;
			Assembler_Key = Current_Assembler_Key;
			Emitters = Emitters_Source;
			Emitter_Key = Current_Emitter_Key;
			ByteConsumption_Source = ByteConsumption_Source;
			Slider = ScaleSlider_Procentage;
			AutoSaveDelay = AutoSaveTimeDelay-1;
			AUTOSAVE = UDim2_new_1_i50_0_3_OR_AUTOSAVE::boolean;
			SoundVolume = SoundVolumeMult;
			VolumeEnabled = VolumeEnabled;
			Icons = temp5::boolean;
		}
		local str = JSONEncode(HttpService,Export_Table)
		UpdateSourceAsync(ScriptEditorService,script,function():string
			return str
		end)
		OpenScriptDocumentAsync(ScriptEditorService,script)
		if PromptSave then
			Selection__Set(Selection,{script})
			PromptSaveSelectionAsync(plugin,"Export_json")
		end
	end)



	--{} is a comment of bytes while [] is an actual byte sequence
	--{Custom datatype callbacks}[U32][String]
	--{Code saves: number of them: Name lengh, string; Code lengh, string}[U16][U8][String][U32][String]
	--{Binary Layout: number of them:  Name lengh,string;number of Keys: Key lengh,string; Datatype: lengh,string; Default Value: lengh,string}[U16][U8][String][U8][String][U8][U8][String][U8][String]
	--{Assembler Source}[U32][String]
	--{Current Assembler Key}[U8][String]
	--{Emitter Source}[U32][String]
	--{Current Emitter Key}[U8][String]
	--{ByteCode consumption Source}[U32][String]
	--{Last byte #4: Code/BinaryLayout vs Editor bar}[U8]
	--{Last byte #3: Auto Save Delay (minutes)}[U8]
	--{Last byte #2: Volume}[U8]
	--{Last byte #1: bitpack AutoSave?Icons?Volume Enabled?}[U8]

end)
--[Children] {
Instance.new("UIAspectRatioConstraint",temp4)
--}
temp4 = Instance.new("TextLabel") do
	temp4.BackgroundTransparency = 1
	temp4.FontFace = Bold_Font
	temp4.Position = CacheArray[3]
	temp4.Size = CacheArray[59]
	temp4.Text = "Code"
	temp4.TextColor3 = BrightText
	table.insert(Array_BrightText,temp4)
	temp4.TextSize = 25
	temp4.TextTruncate = Enum.TextTruncate.SplitWord
	temp4.Parent = temp_Folder
end
temp4 = Instance.new("Frame") do
	temp4.AnchorPoint = Vector2_Half_Zero
	temp4.BackgroundColor3 = BrightText
	table.insert(Array_ColorFrame,temp4)
	temp4.BorderSizePixel = 0
	temp4.Position = UDim2.new(0.667,0,0,50)
	temp4.Size = UDim2_new_0_3_1_i63
	temp4.Parent = temp_Folder
end
temp4 = Instance.new("Frame") do
	temp4.AnchorPoint = Vector2_Half
	temp4.BackgroundColor3 = BrightText
	table.insert(Array_ColorFrame,temp4)
	temp4.BorderSizePixel = 0
	temp4.Position = CacheArray[17]
	temp4.Size = UDim2_new_1_i50_0_3_OR_AUTOSAVE
	temp4.Parent = temp_Folder
end
temp4 = Instance.new("TextLabel") do
	temp4.BackgroundTransparency = 1
	temp4.FontFace = Bold_Font
	temp4.Position = UDim2.new(0.667,3,0,50)
	temp4.Size = CacheArray[60]
	temp4.Text = "Binary Layout"
	temp4.TextColor3 = BrightText
	table.insert(Array_BrightText,temp4)
	temp4.TextSize = 25
	temp4.TextTruncate = Enum.TextTruncate.SplitWord
	temp4.Parent = temp_Folder
end
temp4 = Instance.new("Frame") do
	temp4.AnchorPoint = Vector2_Half_Zero
	temp4.BackgroundColor3 = BrightText
	table.insert(Array_ColorFrame,temp4)
	temp4.BorderSizePixel = 0
	temp4.Position = CacheArray[68]
	temp4.Size = UDim2_new_0_3_1_i63
	temp4.Parent = temp_Folder
end
temp4 = Instance.new("TextLabel") do
	temp4.BackgroundTransparency = 1
	temp4.FontFace = Bold_Font
	temp4.Position = CacheArray[68]
	temp4.Size = CacheArray[62]
	temp4.Text = "All"
	temp4.TextColor3 = BrightText
	table.insert(Array_BrightText,temp4)
	temp4.TextSize = 25
	temp4.TextTruncate = Enum.TextTruncate.SplitWord
	temp4.Parent = temp_Folder
end
temp4 = Instance.new("ImageButton") do
	temp4.AnchorPoint = Vector2_Half_One
	temp4.BackgroundTransparency = 1
	temp4.Image = "rbxassetid://121989097272758"
	temp4.ImageColor3 = BrightText
	table.insert(Array_Bright_Image,temp4)
	temp4.Position = UDim2.new(0.583,0,1,-15)
	temp4.Size = CacheArray[64]
	temp4.Parent = temp_Folder
end

--Import Code
ExportImport_Button_Hover(temp4,"Import code saves")
Connect(temp4.MouseButton1Click,function():()
	PlaySound("rbxassetid://103866342467024",2)
	local Font_ = Font_
	local SkipMerge_Conflict = false--If false then override existing matches
	local Merge = false

	local Window,Bar = CreateWindow("Import Code")
	local Paste = Instance.new("TextButton") do
		Paste.AnchorPoint = Vector2_Half_One
		Paste.BackgroundColor3 = Color3_White
		Paste.BorderSizePixel = 0
		Paste.FontFace = Font_
		Paste.Position = CacheArray[41]
		Paste.Size = Ok_Size
		Paste.Text = "Paste"
		Paste.TextColor3 = Color3_Black
		Paste.TextSize = 50
		Paste.ZIndex = 10
		Paste.Parent = Window
	end
	--[Children] {
	local temp = Instance.new("UIGradient") do
		temp.Color = Window_Gradient
		temp.Rotation = -90
		temp.Parent = Paste
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_2
		temp.Transparency = 0.9
		temp.ZIndex = 9
		temp.Parent = Paste
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_1
		temp.Transparency = 0.75
		temp.ZIndex = 9
		temp.Parent = Paste
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.Transparency = 0.5
		temp.ZIndex = 9
		temp.Parent = Paste
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_3
		temp.Transparency = 0.95
		temp.ZIndex = 9
		temp.Parent = Paste
	end

	local Browse = Instance.new("TextButton") do
		Browse.AnchorPoint = Vector2_Half_One
		Browse.BackgroundColor3 = Color3_White
		Browse.BorderSizePixel = 0
		Browse.FontFace = Font_
		Browse.Position = CacheArray[43]
		Browse.Size = Ok_Size
		Browse.Text = "Browse"
		Browse.TextColor3 = Color3_Black
		Browse.TextSize = 50
		Browse.ZIndex = 10
		Browse.Parent = Window
	end
	--[Children] {
	temp = Instance.new("UIGradient") do
		temp.Color = Window_Gradient
		temp.Rotation = -90
		temp.Parent = Browse
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_2
		temp.Transparency = 0.9
		temp.ZIndex = 9
		temp.Parent = Browse
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_1
		temp.Transparency = 0.75
		temp.ZIndex = 9
		temp.Parent = Browse
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.Transparency = 0.5
		temp.ZIndex = 9
		temp.Parent = Browse
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_3
		temp.Transparency = 0.95
		temp.ZIndex = 9
		temp.Parent = Browse
	end
	local Text_Label  = Instance.new("TextLabel") do
		Text_Label.AnchorPoint = Vector2_Half_Zero
		Text_Label.BackgroundTransparency = 1
		Text_Label.FontFace = Font_
		Text_Label.Position = AreYouSure_Pos
		Text_Label.Size = AreYouSure_Size
		Text_Label.Text = "Select or Paste Save"
		Text_Label.TextColor3 = Color3_Black
		Text_Label.TextSize = 40
		Text_Label.ZIndex = 10
		Text_Label.Parent = Window
	end
	local Icon_real = Instance.new("ImageLabel") do
		Icon_real.AnchorPoint = Vector2_Half
		Icon_real.BackgroundTransparency = 1
		Icon_real.Image = "rbxassetid://116737068396089"
		Icon_real.Position = Warning_Pos
		Icon_real.Size = Warning_Size
		Icon_real.ZIndex = 10
		Icon_real.Parent = Window
	end
	local Merge_Overide = Instance.new("TextButton") do
		Merge_Overide.AnchorPoint = Vector2_Half_One
		Merge_Overide.BackgroundColor3 = Color3_White
		Merge_Overide.BorderSizePixel = 0
		Merge_Overide.FontFace = Font_
		Merge_Overide.Position = CacheArray[1]
		Merge_Overide.Size = Ok_Size
		Merge_Overide.Text = "Override"
		Merge_Overide.TextColor3 = Color3_Black
		Merge_Overide.TextSize = 50
		Merge_Overide.TextTruncate = Enum.TextTruncate.SplitWord
		Merge_Overide.ZIndex = 10
		Merge_Overide.Visible = false
		Merge_Overide.Parent = Window
	end
	--[Children] {
	temp = Instance.new("UIGradient") do
		temp.Color = Window_Gradient
		temp.Rotation = -90
		temp.Parent = Merge_Overide
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_2
		temp.Transparency = 0.9
		temp.ZIndex = 9
		temp.Parent = Merge_Overide
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_1
		temp.Transparency = 0.75
		temp.ZIndex = 9
		temp.Parent = Merge_Overide
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.Transparency = 0.5
		temp.ZIndex = 9
		temp.Parent = Merge_Overide
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_3
		temp.Transparency = 0.95
		temp.ZIndex = 9
		temp.Parent = Merge_Overide
	end
	local SelectionStroke = Instance.new("UIStroke") do
		SelectionStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		SelectionStroke.Color = SelectionColor
		SelectionStroke.Thickness = 2
		SelectionStroke.ZIndex = 10
		SelectionStroke.Parent = Merge_Overide
	end
	--}
	Connect(Merge_Overide.MouseButton1Click,function():()
		SkipMerge_Conflict=false
		SelectionStroke.Parent = Merge_Overide
	end)

	local Mergle_Skip = Instance.new("TextButton") do
		Mergle_Skip.AnchorPoint = Vector2_Half_One
		Mergle_Skip.BackgroundColor3 = Color3_White
		Mergle_Skip.BorderSizePixel = 0
		Mergle_Skip.FontFace = Font_
		Mergle_Skip.Position = CacheArray[77]
		Mergle_Skip.Size = Ok_Size
		Mergle_Skip.Text = "Skip"
		Mergle_Skip.TextColor3 = Color3_Black
		Mergle_Skip.TextSize = 50
		Mergle_Skip.TextTruncate = Enum.TextTruncate.SplitWord
		Mergle_Skip.ZIndex = 10
		Mergle_Skip.Visible = false
		Mergle_Skip.Parent = Window
	end
	Connect(Mergle_Skip.MouseButton1Click,function():()
		SkipMerge_Conflict=true
		SelectionStroke.Parent = Mergle_Skip
	end)
	--[Children] {
	temp = Instance.new("UIGradient") do
		temp.Color = Window_Gradient
		temp.Rotation = -90
		temp.Parent = Mergle_Skip
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_2
		temp.Transparency = 0.9
		temp.ZIndex = 9
		temp.Parent = Mergle_Skip
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_1
		temp.Transparency = 0.75
		temp.ZIndex = 9
		temp.Parent = Mergle_Skip
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.Transparency = 0.5
		temp.ZIndex = 9
		temp.Parent = Mergle_Skip
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_3
		temp.Transparency = 0.95
		temp.ZIndex = 9
		temp.Parent = Mergle_Skip
	end
	--}
	local MergeOrReplace = Instance.new("ImageButton") do
		MergeOrReplace.AnchorPoint = Vector2_Half_One
		MergeOrReplace.BackgroundTransparency = 1
		MergeOrReplace.Image = "rbxassetid://93215350369553"
		MergeOrReplace.Position = Ok_Pos
		MergeOrReplace.Size = CacheArray[5]
		MergeOrReplace.Parent = Window
	end
	Connect(MergeOrReplace.MouseButton1Click,function():()
		local _Merge = not Merge
		Merge=_Merge
		if _Merge then
			MergeOrReplace.Image = "rbxassetid://95977477286688"
			Merge_Overide.Visible = true
			Mergle_Skip.Visible = true
			Icon_real.Visible = false
			Text_Label.Visible = false
			return
		end
		MergeOrReplace.Image = "rbxassetid://93215350369553"
		Merge_Overide.Visible = false
		Mergle_Skip.Visible = false
		Icon_real.Visible = true
		Text_Label.Visible = true
	end)
	local ParseImport = function(str:string):()
		local Destroy = Destroy
		Selected_Color_Key = nil
		local _Selected_Color_Window = Selected_Color_Window
		Selected_Color_Window = nil
		if _Selected_Color_Window then
			_Selected_Color_Window.BackgroundColor3 = TabColor
		end
		Actions_SavedCode.Text = ""
		if string.sub(str,1,4)=="KLUv" then
			--valid ZSTD format
			local buff = Base64Decode(EncodingService,buffer.fromstring(str))
			if buffer.readu32(buff,0)~=0xFD2FB528 then
				local Window,Bar = CreateWindow("Import Code")
				Bar.ZIndex = ZIndex_Focus+1
				local Ok = CreateWarningWindow(Window,"Import Failed: Invalid binary!","rbxassetid://101266206703626")
				Once(Ok.MouseButton1Click,function():()
					PlaySound("rbxassetid://135757009748193",1)
					Destroy(Bar)
				end)
				PlaySound("rbxassetid://134189051248016",2)
				task.delay(5,Destroy,Bar)
				return
			end
			buff = DecompressBuffer(EncodingService,buff,Enum.CompressionAlgorithm.Zstd)
			if buffer.readu32(buff,0)~=0x43505359 then
				local Window,Bar = CreateWindow("Import Code")
				Bar.ZIndex = ZIndex_Focus+1
				local Ok = CreateWarningWindow(Window,"Import Failed: Only accepts .YSPC!","rbxassetid://101266206703626")
				Once(Ok.MouseButton1Click,function():()
					PlaySound("rbxassetid://135757009748193",1)
					Destroy(Bar)
				end)
				PlaySound("rbxassetid://134189051248016",2)
				task.delay(5,Destroy,Bar)
				return
			end
			PlaySound("rbxassetid://18256020821",2)
			--{Code saves: number of them: Name lengh, string; Code lengh, string}
			--[U16][U8][String][U32][String]

			local EntryPtr = 6
			local n = buffer.readu16(buff,4)
			local i = 0--slots completed
			if not Merge then
				--clean up current ones
				table.clear(Registered_CodeSaves)
				for i,v in CodeSave_liveEdits do
					Destroy(v)
				end
				table.clear(CodeSave_compiled)
				for i,v in CodeSave_ForSearch do
					Destroy(v)
					CodeSave_ForSearch[i]=nil
				end
				Actions_SavedCode.Text = ""
				while i < n do
					i+=1
					--repeat while not all slots loaded
					local temp1 = buffer.readu8(buff,EntryPtr)
					EntryPtr+=1
					local Name = buffer.readstring(buff,EntryPtr,temp1)
					EntryPtr+=temp1
					temp1 = buffer.readu32(buff,EntryPtr)
					EntryPtr+=4
					local Code = buffer.readstring(buff,EntryPtr,temp1)
					EntryPtr+=temp1
					RegisterCodeSave(Name,Code)
				end
			else
				if SkipMerge_Conflict then
					while i < n do
						i+=1
						--repeat while not all slots loaded
						local temp1 = buffer.readu8(buff,EntryPtr)
						EntryPtr+=1
						local Name = buffer.readstring(buff,EntryPtr,temp1)
						EntryPtr+=temp1
						temp1 = buffer.readu32(buff,EntryPtr)
						EntryPtr+=4
						local Code = buffer.readstring(buff,EntryPtr,temp1)
						EntryPtr+=temp1
						if Registered_CodeSaves[Name] or CodeSave_ForSearch[string.lower(Name)] then continue end
						RegisterCodeSave(Name,Code)
					end
				else--Override
					while i < n do
						i+=1
						--repeat while not all slots loaded
						local temp1 = buffer.readu8(buff,EntryPtr)
						EntryPtr+=1
						local Name = buffer.readstring(buff,EntryPtr,temp1)
						EntryPtr+=temp1
						temp1 = buffer.readu32(buff,EntryPtr)
						EntryPtr+=4
						local Code = buffer.readstring(buff,EntryPtr,temp1)
						EntryPtr+=temp1
						if Registered_CodeSaves[Name] or CodeSave_ForSearch[string.lower(Name)] then
							--Replacing
							Registered_CodeSaves[Name]=Code
							task.spawn(__RegisterCodeSave_Deffered_Compile,Name,Code)
							continue
						end
						RegisterCodeSave(Name,Code)
					end
				end
			end

		else--assume json
			local try,res = pcall(JSONDecode,HttpService,str)
			if not try then
				local Window,Bar = CreateWindow("Import Code")
				Bar.ZIndex = ZIndex_Focus+1
				local Ok = CreateWarningWindow(Window,"Import Failed: Can not parse JSON!","rbxassetid://101266206703626")
				Once(Ok.MouseButton1Click,function():()
					PlaySound("rbxassetid://135757009748193",1)
					Destroy(Bar)
				end)
				PlaySound("rbxassetid://134189051248016",2)
				task.delay(5,Destroy,Bar)
				return
			end
			PlaySound("rbxassetid://18256020821",2)
			if not Merge then
				--clean up current ones
				table.clear(Registered_CodeSaves)
				Stack_CodeSave = 0
				for i,v in CodeSave_liveEdits do
					Destroy(v)
				end
				table.clear(CodeSave_compiled)
				for i,v in CodeSave_ForSearch do
					Destroy(v)
					CodeSave_ForSearch[i]=nil
				end
				for i,v in res::{[string]:string} do
					if type(i)~="string" or type(v)~="string" then continue end
					i = string.sub(i,1,255)
					RegisterCodeSave(i,v)
				end
			else
				if SkipMerge_Conflict then
					for i,v in res::{[string]:string} do
						if type(i)~="string" or type(v)~="string" then continue end
						i = string.sub(i,1,255)
						if Registered_CodeSaves[i] or CodeSave_ForSearch[string.lower(i)] then continue end
						RegisterCodeSave(i,v)
					end
				else--Override
					for i,v in res::{[string]:string} do
						if type(i)~="string" or type(v)~="string" then continue end
						i = string.sub(i,1,255)
						if Registered_CodeSaves[i] or CodeSave_ForSearch[string.lower(i)] then
							--Replacing
							Registered_CodeSaves[i]=v
							task.spawn(__RegisterCodeSave_Deffered_Compile,i,v)
							continue
						end
						RegisterCodeSave(i,v)
					end
				end
			end
		end
		Destroy(Bar)
		local Window,Bar = CreateWindow("Import Code")
		Bar.ZIndex = ZIndex_Focus+1
		local Ok = CreateWarningWindow(Window,"Success!","rbxassetid://116737068396089")
		Once(Ok.MouseButton1Click,function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		task.delay(5,Destroy,Bar)
		PlaySound("rbxassetid://118264684563077",1)
	end
	local SetTextFunction = CacheArray[14]

	--YSPC
	Connect(Paste.MouseButton1Click,function():()
		local script = Instance.new("Script")
		script.Archivable = false
		script.RunContext = Enum.RunContext.Plugin
		script.Enabled = false
		script.Name = "Code Import_"..UserName
		script.Parent = game
		UpdateSourceAsync(ScriptEditorService,script,SetTextFunction)
		OpenScriptDocumentAsync(ScriptEditorService,script)
		local document = (CacheArray[12]::(ScriptEditorService,LuaSourceContainer)->ScriptDocument)(ScriptEditorService,script)
		if not document then Destroy(script)
			local Window,Bar = CreateWindow("Import Code")
			Bar.ZIndex = ZIndex_Focus+1
			local Ok = CreateWarningWindow(Window,"Import Failed: Unable to retrieve a script document!","rbxassetid://101266206703626")
			Once(Ok.MouseButton1Click,function():()
				PlaySound("rbxassetid://135757009748193",1)
				Destroy(Bar)
			end)
			PlaySound("rbxassetid://134189051248016",2)
			task.delay(5,Destroy,Bar)
			return
		end
		(CacheArray[13]::(documet:ScriptDocument,cursorLine:number, cursorCharacter:number, anchorLine:number?, anchorCharacter:number?)->())(document,2,1)
		Once(document.SelectionChanged,function()
			local src = string.sub(GetEditorSource(ScriptEditorService,script),37)
			Destroy(script)
			ParseImport(src)
		end)
	end)
	Connect(Browse.MouseButton1Click,function():()
		local file = PromptImportFileAsync(StudioService,CacheArray[8])
		if not file then
			Destroy(Bar)
			return
		end
		local str = (CacheArray[10]::(File)->string)(file)
		ParseImport(str)
	end)
end)
--[Children] {
Instance.new("UIAspectRatioConstraint",temp4)
--}
temp4 = Instance.new("ImageButton") do
	temp4.AnchorPoint = Vector2_Half_One
	temp4.BackgroundTransparency = 1
	temp4.Image = "rbxassetid://121989097272758"
	temp4.ImageColor3 = BrightText
	table.insert(Array_Bright_Image,temp4)
	temp4.Position = UDim2.new(0.75,0,1,-15)
	temp4.Size = CacheArray[64]
	temp4.Parent = temp_Folder
end

--Import Layout
ExportImport_Button_Hover(temp4,"Import binary layouts")
Connect(temp4.MouseButton1Click,function():()
	PlaySound("rbxassetid://103866342467024",2)
	local Font_ = Font_
	local SkipMerge_Conflict = false--If false then override existing matches
	local Merge = false

	local Window,Bar = CreateWindow("Import Binary Layout")
	local Paste = Instance.new("TextButton") do
		Paste.AnchorPoint = Vector2_Half_One
		Paste.BackgroundColor3 = Color3_White
		Paste.BorderSizePixel = 0
		Paste.FontFace = Font_
		Paste.Position = CacheArray[41]
		Paste.Size = Ok_Size
		Paste.Text = "Paste"
		Paste.TextColor3 = Color3_Black
		Paste.TextSize = 50
		Paste.ZIndex = 10
		Paste.Parent = Window
	end
	--[Children] {
	local temp = Instance.new("UIGradient") do
		temp.Color = Window_Gradient
		temp.Rotation = -90
		temp.Parent = Paste
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_2
		temp.Transparency = 0.9
		temp.ZIndex = 9
		temp.Parent = Paste
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_1
		temp.Transparency = 0.75
		temp.ZIndex = 9
		temp.Parent = Paste
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.Transparency = 0.5
		temp.ZIndex = 9
		temp.Parent = Paste
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_3
		temp.Transparency = 0.95
		temp.ZIndex = 9
		temp.Parent = Paste
	end

	local Browse = Instance.new("TextButton") do
		Browse.AnchorPoint = Vector2_Half_One
		Browse.BackgroundColor3 = Color3_White
		Browse.BorderSizePixel = 0
		Browse.FontFace = Font_
		Browse.Position = CacheArray[43]
		Browse.Size = Ok_Size
		Browse.Text = "Browse"
		Browse.TextColor3 = Color3_Black
		Browse.TextSize = 50
		Browse.ZIndex = 10
		Browse.Parent = Window
	end
	--[Children] {
	temp = Instance.new("UIGradient") do
		temp.Color = Window_Gradient
		temp.Rotation = -90
		temp.Parent = Browse
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_2
		temp.Transparency = 0.9
		temp.ZIndex = 9
		temp.Parent = Browse
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_1
		temp.Transparency = 0.75
		temp.ZIndex = 9
		temp.Parent = Browse
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.Transparency = 0.5
		temp.ZIndex = 9
		temp.Parent = Browse
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_3
		temp.Transparency = 0.95
		temp.ZIndex = 9
		temp.Parent = Browse
	end
	local Text_Label  = Instance.new("TextLabel") do
		Text_Label.AnchorPoint = Vector2_Half_Zero
		Text_Label.BackgroundTransparency = 1
		Text_Label.FontFace = Font_
		Text_Label.Position = AreYouSure_Pos
		Text_Label.Size = AreYouSure_Size
		Text_Label.Text = "Select or Paste Save"
		Text_Label.TextColor3 = Color3_Black
		Text_Label.TextSize = 40
		Text_Label.ZIndex = 10
		Text_Label.Parent = Window
	end
	local Icon_real = Instance.new("ImageLabel") do
		Icon_real.AnchorPoint = Vector2_Half
		Icon_real.BackgroundTransparency = 1
		Icon_real.Image = "rbxassetid://116737068396089"
		Icon_real.Position = Warning_Pos
		Icon_real.Size = Warning_Size
		Icon_real.ZIndex = 10
		Icon_real.Parent = Window
	end
	local Merge_Overide = Instance.new("TextButton") do
		Merge_Overide.AnchorPoint = Vector2_Half_One
		Merge_Overide.BackgroundColor3 = Color3_White
		Merge_Overide.BorderSizePixel = 0
		Merge_Overide.FontFace = Font_
		Merge_Overide.Position = CacheArray[1]
		Merge_Overide.Size = Ok_Size
		Merge_Overide.Text = "Override"
		Merge_Overide.TextColor3 = Color3_Black
		Merge_Overide.TextSize = 50
		Merge_Overide.TextTruncate = Enum.TextTruncate.SplitWord
		Merge_Overide.ZIndex = 10
		Merge_Overide.Visible = false
		Merge_Overide.Parent = Window
	end
	--[Children] {
	temp = Instance.new("UIGradient") do
		temp.Color = Window_Gradient
		temp.Rotation = -90
		temp.Parent = Merge_Overide
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_2
		temp.Transparency = 0.9
		temp.ZIndex = 9
		temp.Parent = Merge_Overide
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_1
		temp.Transparency = 0.75
		temp.ZIndex = 9
		temp.Parent = Merge_Overide
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.Transparency = 0.5
		temp.ZIndex = 9
		temp.Parent = Merge_Overide
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_3
		temp.Transparency = 0.95
		temp.ZIndex = 9
		temp.Parent = Merge_Overide
	end
	local SelectionStroke = Instance.new("UIStroke") do
		SelectionStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		SelectionStroke.Color = SelectionColor
		SelectionStroke.Thickness = 2
		SelectionStroke.ZIndex = 10
		SelectionStroke.Parent = Merge_Overide
	end
	--}
	Connect(Merge_Overide.MouseButton1Click,function():()
		SkipMerge_Conflict=false
		SelectionStroke.Parent = Merge_Overide
	end)

	local Mergle_Skip = Instance.new("TextButton") do
		Mergle_Skip.AnchorPoint = Vector2_Half_One
		Mergle_Skip.BackgroundColor3 = Color3_White
		Mergle_Skip.BorderSizePixel = 0
		Mergle_Skip.FontFace = Font_
		Mergle_Skip.Position = CacheArray[77]
		Mergle_Skip.Size = Ok_Size
		Mergle_Skip.Text = "Skip"
		Mergle_Skip.TextColor3 = Color3_Black
		Mergle_Skip.TextSize = 50
		Mergle_Skip.TextTruncate = Enum.TextTruncate.SplitWord
		Mergle_Skip.ZIndex = 10
		Mergle_Skip.Visible = false
		Mergle_Skip.Parent = Window
	end
	Connect(Mergle_Skip.MouseButton1Click,function():()
		SkipMerge_Conflict=true
		SelectionStroke.Parent = Mergle_Skip
	end)
	--[Children] {
	temp = Instance.new("UIGradient") do
		temp.Color = Window_Gradient
		temp.Rotation = -90
		temp.Parent = Mergle_Skip
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_2
		temp.Transparency = 0.9
		temp.ZIndex = 9
		temp.Parent = Mergle_Skip
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_1
		temp.Transparency = 0.75
		temp.ZIndex = 9
		temp.Parent = Mergle_Skip
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.Transparency = 0.5
		temp.ZIndex = 9
		temp.Parent = Mergle_Skip
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_3
		temp.Transparency = 0.95
		temp.ZIndex = 9
		temp.Parent = Mergle_Skip
	end
	--}
	local MergeOrReplace = Instance.new("ImageButton") do
		MergeOrReplace.AnchorPoint = Vector2_Half_One
		MergeOrReplace.BackgroundTransparency = 1
		MergeOrReplace.Image = "rbxassetid://93215350369553"
		MergeOrReplace.Position = Ok_Pos
		MergeOrReplace.Size = CacheArray[5]
		MergeOrReplace.Parent = Window
	end
	Connect(MergeOrReplace.MouseButton1Click,function():()
		local _Merge = not Merge
		Merge=_Merge
		if _Merge then
			MergeOrReplace.Image = "rbxassetid://95977477286688"
			Merge_Overide.Visible = true
			Mergle_Skip.Visible = true
			Icon_real.Visible = false
			Text_Label.Visible = false
			return
		end
		MergeOrReplace.Image = "rbxassetid://93215350369553"
		Merge_Overide.Visible = false
		Mergle_Skip.Visible = false
		Icon_real.Visible = true
		Text_Label.Visible = true
	end)
	local ParseImport = function(str:string):()
		local Destroy = Destroy
		if string.sub(str,1,4)=="KLUv" then
			--valid ZSTD format
			local buff = Base64Decode(EncodingService,buffer.fromstring(str))
			if buffer.readu32(buff,0)~=0xFD2FB528 then
				local Window,Bar = CreateWindow("Import Binary Layout")
				Bar.ZIndex = ZIndex_Focus+1
				local Ok = CreateWarningWindow(Window,"Import Failed: Invalid binary!","rbxassetid://101266206703626")
				Once(Ok.MouseButton1Click,function():()
					PlaySound("rbxassetid://135757009748193",1)
					Destroy(Bar)
				end)
				PlaySound("rbxassetid://134189051248016",2)
				task.delay(5,Destroy,Bar)
				return
			end
			buff = DecompressBuffer(EncodingService,buff,Enum.CompressionAlgorithm.Zstd)
			if buffer.readu32(buff,0)~=0x4C425359 then
				local Window,Bar = CreateWindow("Import Binary Layout")
				Bar.ZIndex = ZIndex_Focus+1
				local Ok = CreateWarningWindow(Window,"Import Failed: Only accepts .YSBL!","rbxassetid://101266206703626")
				Once(Ok.MouseButton1Click,function():()
					PlaySound("rbxassetid://135757009748193",1)
					Destroy(Bar)
				end)
				PlaySound("rbxassetid://134189051248016",2)
				task.delay(5,Destroy,Bar)
				return
			end
			PlaySound("rbxassetid://18256020821",2)
			--[[{Binary Layout: number of them:  Name lengh,string;number of Keys:
			Key lengh,string; Datatype: lengh,string; Default Value: lengh,string}
			[U16][U8][String][U8][String][U8][U8][String][U8][String]]

			local EntryPtr = 6
			local n = buffer.readu16(buff,4)
			local i = 0--slots completed

			for i,v in LiveBinaryFields do
				Destroy(v)
				LiveBinaryFields[i]=nil
			end
			KeyCount.Text = "0"
			SelectedBinaryField_Index=nil
			SelectedBinaryField_Window = nil

			table.clear(IndexChangedSignal)
			table.clear(ByteConsumptionFields)
			Selected_Color_Key_BinaryLayout=nil
			Actions_BanaryLayout.Text = ""

			if not Merge then
				--clean up current ones
				table.clear(Registered_BinaryLayout)
				Stack_BinaryLayout = 0
				for i,v in BinaryLayout_ForSearch do
					Destroy(v)
					BinaryLayout_ForSearch[i]=nil
				end

				while i < n do
					i+=1
					--repeat while not all slots loaded
					local temp1 = buffer.readu8(buff,EntryPtr)
					EntryPtr+=1
					local Name = buffer.readstring(buff,EntryPtr,temp1)
					EntryPtr+=temp1
					local i_i = buffer.readu8(buff,EntryPtr)
					EntryPtr+=1
					local Layout = table.create(i_i)::{[number]:buffer}
					local n_n = 0

					while n_n < i_i do
						n_n+=1
						local KeySize = buffer.readu8(buff,EntryPtr)
						local Entry_Copy = EntryPtr
						EntryPtr+=1
						--local Key = buffer.readstring(PluginData,EntryPtr,KeySize)--Key
						EntryPtr+=KeySize
						local DataType_len = buffer.readu8(buff,EntryPtr)
						EntryPtr+=1
						--local DataType = buffer.readstring(PluginData,EntryPtr,DataType_len)
						EntryPtr+=DataType_len
						temp1 = buffer.readu8(buff,EntryPtr)
						EntryPtr+=1
						--local DefaultValue = buffer.readstring(PluginData,EntryPtr,temp1)

						local KeySize_DataType_len_2 = KeySize+DataType_len+2

						local buff2 = buffer.create(KeySize_DataType_len_2+temp1)
						buffer.copy(buff2,0,buff,Entry_Copy,KeySize_DataType_len_2)
						buffer.copy(buff2,KeySize_DataType_len_2,buff,EntryPtr,temp1)
						EntryPtr+=temp1
						--buffer.writestring(buff,KeySize_DataType_len_2,DefaultValue)
						Layout[n_n]=buff2
					end
					RegisterBinaryLayout(Name,Layout)
				end

			else
				if SkipMerge_Conflict then
					while i < n do
						i+=1
						--repeat while not all slots loaded
						local temp1 = buffer.readu8(buff,EntryPtr)
						EntryPtr+=1
						local Name = buffer.readstring(buff,EntryPtr,temp1)
						EntryPtr+=temp1
						local i_i = buffer.readu8(buff,EntryPtr)
						EntryPtr+=1
						local Layout = table.create(i_i)::{[number]:buffer}
						local n_n = 0
						while n_n < i_i do
							n_n+=1
							local KeySize = buffer.readu8(buff,EntryPtr)
							local Entry_Copy = EntryPtr
							EntryPtr+=1
							--local Key = buffer.readstring(PluginData,EntryPtr,KeySize)--Key
							EntryPtr+=KeySize
							local DataType_len = buffer.readu8(buff,EntryPtr)
							EntryPtr+=1
							--local DataType = buffer.readstring(PluginData,EntryPtr,DataType_len)
							EntryPtr+=DataType_len
							temp1 = buffer.readu8(buff,EntryPtr)
							EntryPtr+=1
							--local DefaultValue = buffer.readstring(PluginData,EntryPtr,temp1)

							local KeySize_DataType_len_2 = KeySize+DataType_len+2

							local buff2 = buffer.create(KeySize_DataType_len_2+temp1)
							buffer.copy(buff2,0,buff,Entry_Copy,KeySize_DataType_len_2)
							buffer.copy(buff2,KeySize_DataType_len_2,buff,EntryPtr,temp1)
							EntryPtr+=temp1
							--buffer.writestring(buff,KeySize_DataType_len_2,DefaultValue)
							Layout[n_n]=buff2
						end
						if Registered_BinaryLayout[Name] or BinaryLayout_ForSearch[string.lower(Name)] then continue end
						RegisterBinaryLayout(Name,Layout)
					end
				else--Override
					while i < n do
						i+=1
						--repeat while not all slots loaded
						local temp1 = buffer.readu8(buff,EntryPtr)
						EntryPtr+=1
						local Name = buffer.readstring(buff,EntryPtr,temp1)
						EntryPtr+=temp1
						local i_i = buffer.readu8(buff,EntryPtr)
						EntryPtr+=1
						local Layout = table.create(i_i)::{[number]:buffer}
						local n_n = 0
						while n_n < i_i do
							n_n+=1
							local KeySize = buffer.readu8(buff,EntryPtr)
							local Entry_Copy = EntryPtr
							EntryPtr+=1
							--local Key = buffer.readstring(PluginData,EntryPtr,KeySize)--Key
							EntryPtr+=KeySize
							local DataType_len = buffer.readu8(buff,EntryPtr)
							EntryPtr+=1
							--local DataType = buffer.readstring(PluginData,EntryPtr,DataType_len)
							EntryPtr+=DataType_len
							temp1 = buffer.readu8(buff,EntryPtr)
							EntryPtr+=1
							--local DefaultValue = buffer.readstring(PluginData,EntryPtr,temp1)

							local KeySize_DataType_len_2 = KeySize+DataType_len+2

							local buff2 = buffer.create(KeySize_DataType_len_2+temp1)
							buffer.copy(buff2,0,buff,Entry_Copy,KeySize_DataType_len_2)
							buffer.copy(buff2,KeySize_DataType_len_2,buff,EntryPtr,temp1)
							EntryPtr+=temp1
							--buffer.writestring(buff,KeySize_DataType_len_2,DefaultValue)
							Layout[n_n]=buff2
						end
						if Registered_BinaryLayout[Name] or BinaryLayout_ForSearch[string.lower(Name)] then 
							Registered_BinaryLayout[Name] = Layout
							continue
						end
						RegisterBinaryLayout(Name,Layout)
					end
				end
			end

		else--assume json
			local try,res = pcall(JSONDecode,HttpService,str)
			if not try then
				local Window,Bar = CreateWindow("Import Binary Layout")
				Bar.ZIndex = ZIndex_Focus+1
				local Ok = CreateWarningWindow(Window,"Import Failed: Can not parse JSON!","rbxassetid://101266206703626")
				Once(Ok.MouseButton1Click,function():()
					PlaySound("rbxassetid://135757009748193",1)
					Destroy(Bar)
				end)
				PlaySound("rbxassetid://134189051248016",2)
				task.delay(5,Destroy,Bar)
				return
			end
			PlaySound("rbxassetid://18256020821",2)
			for i,v in LiveBinaryFields do
				Destroy(v)
				LiveBinaryFields[i]=nil
			end
			KeyCount.Text = "0"
			SelectedBinaryField_Index=nil
			SelectedBinaryField_Window=nil
			table.clear(IndexChangedSignal)
			table.clear(ByteConsumptionFields)
			Selected_Color_Key_BinaryLayout=nil
			Actions_BanaryLayout.Text = ""

			if not Merge then
				--clean up current ones
				table.clear(Registered_BinaryLayout)
				Stack_BinaryLayout = 0
				for i,v in BinaryLayout_ForSearch do
					Destroy(v)
					BinaryLayout_ForSearch[i]=nil
				end

				for Name,List_Layout in res::{[string]:JSON_BinaryLayout} do
					local SafeIndex = 0
					local Layout = {}::{[number]:buffer}
					for _,v in List_Layout do
						SafeIndex+=1
						local Key = v.Key
						Key = string.sub(Key,1,255)
						local KeySize = #Key
						local DataType = v.DataType
						DataType = string.sub(DataType,1,255)
						local DataType_len = #DataType
						local DefaultValue = v.DefaultValue
						DefaultValue = string.sub(DefaultValue,1,255)
						local DefaultValue_len = #DefaultValue
						local EntryPtr = KeySize+1

						local buff = buffer.create(KeySize+DataType_len+2+DefaultValue_len)
						buffer.writeu8(buff,0,KeySize)
						buffer.writestring(buff,1,Key)
						buffer.writeu8(buff,EntryPtr,DataType_len)
						EntryPtr+=1
						buffer.writestring(buff,EntryPtr,DataType)
						buffer.writestring(buff,EntryPtr+DataType_len,DefaultValue)

						Layout[SafeIndex]=buff
					end
					RegisterBinaryLayout(Name,Layout)
				end
			else
				if SkipMerge_Conflict then
					for Name,List_Layout in res::{[string]:JSON_BinaryLayout} do
						if Registered_BinaryLayout[Name] or BinaryLayout_ForSearch[string.lower(Name)] then continue end
						local SafeIndex = 0
						local Layout = {}::{[number]:buffer}
						for _,v in List_Layout do
							SafeIndex+=1
							local Key = v.Key
							Key = string.sub(Key,1,255)
							local KeySize = #Key
							local DataType = v.DataType
							DataType = string.sub(DataType,1,255)
							local DataType_len = #DataType
							local DefaultValue = v.DefaultValue
							DefaultValue = string.sub(DefaultValue,1,255)
							local DefaultValue_len = #DefaultValue
							local EntryPtr = KeySize+1

							local buff = buffer.create(KeySize+DataType_len+2+DefaultValue_len)
							buffer.writeu8(buff,0,KeySize)
							buffer.writestring(buff,1,Key)
							buffer.writeu8(buff,EntryPtr,DataType_len)
							EntryPtr+=1
							buffer.writestring(buff,EntryPtr,DataType)
							buffer.writestring(buff,EntryPtr+DataType_len,DefaultValue)

							Layout[SafeIndex]=buff
						end
						RegisterBinaryLayout(Name,Layout)
					end
				else--Override
					for Name,List_Layout in res::{[string]:JSON_BinaryLayout} do
						local SafeIndex = 0
						local Layout = {}::{[number]:buffer}
						for _,v in List_Layout do
							SafeIndex+=1
							local Key = v.Key
							Key = string.sub(Key,1,255)
							local KeySize = #Key
							local DataType = v.DataType
							DataType = string.sub(DataType,1,255)
							local DataType_len = #DataType
							local DefaultValue = v.DefaultValue
							DefaultValue = string.sub(DefaultValue,1,255)
							local DefaultValue_len = #DefaultValue
							local EntryPtr = KeySize+1

							local buff = buffer.create(KeySize+DataType_len+2+DefaultValue_len)
							buffer.writeu8(buff,0,KeySize)
							buffer.writestring(buff,1,Key)
							buffer.writeu8(buff,EntryPtr,DataType_len)
							EntryPtr+=1
							buffer.writestring(buff,EntryPtr,DataType)
							buffer.writestring(buff,EntryPtr+DataType_len,DefaultValue)

							Layout[SafeIndex]=buff
						end
						if Registered_BinaryLayout[Name] or BinaryLayout_ForSearch[string.lower(Name)] then
							Registered_BinaryLayout[Name] = Layout
							continue
						end
						RegisterBinaryLayout(Name,Layout)
					end
				end
			end
		end
		Destroy(Bar)
		local Window,Bar = CreateWindow("Import Binary Layout")
		Bar.ZIndex = ZIndex_Focus+1
		local Ok = CreateWarningWindow(Window,"Success!","rbxassetid://116737068396089")
		Once(Ok.MouseButton1Click,function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		task.delay(5,Destroy,Bar)
		PlaySound("rbxassetid://118264684563077",1)
	end
	local SetTextFunction = CacheArray[15]

	--YSBL
	Connect(Paste.MouseButton1Click,function():()
		local script = Instance.new("Script")
		script.Archivable = false
		script.RunContext = Enum.RunContext.Plugin
		script.Enabled = false
		script.Name = "Binary Layout Import_"..UserName
		script.Parent = game
		UpdateSourceAsync(ScriptEditorService,script,SetTextFunction)
		OpenScriptDocumentAsync(ScriptEditorService,script)
		local document = (CacheArray[12]::(ScriptEditorService,LuaSourceContainer)->ScriptDocument)(ScriptEditorService,script)
		if not document then Destroy(script)
			local Window,Bar = CreateWindow("Import Binary Layout")
			Bar.ZIndex = ZIndex_Focus+1
			local Ok = CreateWarningWindow(Window,"Import Failed: Unable to retrieve a script document!","rbxassetid://101266206703626")
			Once(Ok.MouseButton1Click,function():()
				PlaySound("rbxassetid://135757009748193",1)
				Destroy(Bar)
			end)
			PlaySound("rbxassetid://134189051248016",2)
			task.delay(5,Destroy,Bar)
			return
		end
		(CacheArray[13]::(documet:ScriptDocument,cursorLine:number, cursorCharacter:number, anchorLine:number?, anchorCharacter:number?)->())(document,2,1)
		Once(document.SelectionChanged,function()
			local src = string.sub(GetEditorSource(ScriptEditorService,script),46)
			Destroy(script)
			ParseImport(src)
		end)
	end)
	Connect(Browse.MouseButton1Click,function():()
		local file = PromptImportFileAsync(StudioService,CacheArray[8])
		if not file then
			Destroy(Bar)
			return
		end
		local str = (CacheArray[10]::(File)->string)(file)
		ParseImport(str)
	end)
end)
--[Children] {
Instance.new("UIAspectRatioConstraint",temp4)
--}
temp4 = Instance.new("ImageButton") do
	temp4.AnchorPoint = Vector2_Half_One
	temp4.BackgroundTransparency = 1
	temp4.Image = "rbxassetid://121989097272758"
	temp4.ImageColor3 = BrightText
	table.insert(Array_Bright_Image,temp4)
	temp4.Position = UDim2.new(0.917,-12,1,-15)
	temp4.Size = CacheArray[64]
	temp4.Parent = temp_Folder
end

--Import All
ExportImport_Button_Hover(temp4,"Import all plugin data")
Connect(temp4.MouseButton1Click,function():()
	PlaySound("rbxassetid://103866342467024",2)
	local Font_ = Font_
	local SkipMerge_Conflict = false--If false then override existing matches
	local Merge = false

	local Window,Bar = CreateWindow("Import Entire Save")
	local Paste = Instance.new("TextButton") do
		Paste.AnchorPoint = Vector2_Half_One
		Paste.BackgroundColor3 = Color3_White
		Paste.BorderSizePixel = 0
		Paste.FontFace = Font_
		Paste.Position = CacheArray[41]
		Paste.Size = Ok_Size
		Paste.Text = "Paste"
		Paste.TextColor3 = Color3_Black
		Paste.TextSize = 50
		Paste.ZIndex = 10
		Paste.Parent = Window
	end
	--[Children] {
	local temp = Instance.new("UIGradient") do
		temp.Color = Window_Gradient
		temp.Rotation = -90
		temp.Parent = Paste
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_2
		temp.Transparency = 0.9
		temp.ZIndex = 9
		temp.Parent = Paste
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_1
		temp.Transparency = 0.75
		temp.ZIndex = 9
		temp.Parent = Paste
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.Transparency = 0.5
		temp.ZIndex = 9
		temp.Parent = Paste
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_3
		temp.Transparency = 0.95
		temp.ZIndex = 9
		temp.Parent = Paste
	end

	local Browse = Instance.new("TextButton") do
		Browse.AnchorPoint = Vector2_Half_One
		Browse.BackgroundColor3 = Color3_White
		Browse.BorderSizePixel = 0
		Browse.FontFace = Font_
		Browse.Position = CacheArray[43]
		Browse.Size = Ok_Size
		Browse.Text = "Browse"
		Browse.TextColor3 = Color3_Black
		Browse.TextSize = 50
		Browse.ZIndex = 10
		Browse.Parent = Window
	end
	--[Children] {
	temp = Instance.new("UIGradient") do
		temp.Color = Window_Gradient
		temp.Rotation = -90
		temp.Parent = Browse
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_2
		temp.Transparency = 0.9
		temp.ZIndex = 9
		temp.Parent = Browse
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_1
		temp.Transparency = 0.75
		temp.ZIndex = 9
		temp.Parent = Browse
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.Transparency = 0.5
		temp.ZIndex = 9
		temp.Parent = Browse
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_3
		temp.Transparency = 0.95
		temp.ZIndex = 9
		temp.Parent = Browse
	end
	local Text_Label  = Instance.new("TextLabel") do
		Text_Label.AnchorPoint = Vector2_Half_Zero
		Text_Label.BackgroundTransparency = 1
		Text_Label.FontFace = Font_
		Text_Label.Position = AreYouSure_Pos
		Text_Label.Size = AreYouSure_Size
		Text_Label.Text = "Select or Paste Save"
		Text_Label.TextColor3 = Color3_Black
		Text_Label.TextSize = 40
		Text_Label.ZIndex = 10
		Text_Label.Parent = Window
	end
	local Icon_real = Instance.new("ImageLabel") do
		Icon_real.AnchorPoint = Vector2_Half
		Icon_real.BackgroundTransparency = 1
		Icon_real.Image = "rbxassetid://116737068396089"
		Icon_real.Position = Warning_Pos
		Icon_real.Size = Warning_Size
		Icon_real.ZIndex = 10
		Icon_real.Parent = Window
	end
	local Merge_Overide = Instance.new("TextButton") do
		Merge_Overide.AnchorPoint = Vector2_Half_One
		Merge_Overide.BackgroundColor3 = Color3_White
		Merge_Overide.BorderSizePixel = 0
		Merge_Overide.FontFace = Font_
		Merge_Overide.Position = CacheArray[1]
		Merge_Overide.Size = Ok_Size
		Merge_Overide.Text = "Override"
		Merge_Overide.TextColor3 = Color3_Black
		Merge_Overide.TextSize = 50
		Merge_Overide.TextTruncate = Enum.TextTruncate.SplitWord
		Merge_Overide.ZIndex = 10
		Merge_Overide.Visible = false
		Merge_Overide.Parent = Window
	end
	--[Children] {
	temp = Instance.new("UIGradient") do
		temp.Color = Window_Gradient
		temp.Rotation = -90
		temp.Parent = Merge_Overide
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_2
		temp.Transparency = 0.9
		temp.ZIndex = 9
		temp.Parent = Merge_Overide
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_1
		temp.Transparency = 0.75
		temp.ZIndex = 9
		temp.Parent = Merge_Overide
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.Transparency = 0.5
		temp.ZIndex = 9
		temp.Parent = Merge_Overide
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_3
		temp.Transparency = 0.95
		temp.ZIndex = 9
		temp.Parent = Merge_Overide
	end
	local SelectionStroke = Instance.new("UIStroke") do
		SelectionStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		SelectionStroke.Color = SelectionColor
		SelectionStroke.Thickness = 2
		SelectionStroke.ZIndex = 10
		SelectionStroke.Parent = Merge_Overide
	end
	--}
	Connect(Merge_Overide.MouseButton1Click,function():()
		SkipMerge_Conflict=false
		SelectionStroke.Parent = Merge_Overide
	end)

	local Mergle_Skip = Instance.new("TextButton") do
		Mergle_Skip.AnchorPoint = Vector2_Half_One
		Mergle_Skip.BackgroundColor3 = Color3_White
		Mergle_Skip.BorderSizePixel = 0
		Mergle_Skip.FontFace = Font_
		Mergle_Skip.Position = CacheArray[77]
		Mergle_Skip.Size = Ok_Size
		Mergle_Skip.Text = "Skip"
		Mergle_Skip.TextColor3 = Color3_Black
		Mergle_Skip.TextSize = 50
		Mergle_Skip.TextTruncate = Enum.TextTruncate.SplitWord
		Mergle_Skip.ZIndex = 10
		Mergle_Skip.Visible = false
		Mergle_Skip.Parent = Window
	end
	Connect(Mergle_Skip.MouseButton1Click,function():()
		SkipMerge_Conflict=true
		SelectionStroke.Parent = Mergle_Skip
	end)
	--[Children] {
	temp = Instance.new("UIGradient") do
		temp.Color = Window_Gradient
		temp.Rotation = -90
		temp.Parent = Mergle_Skip
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_2
		temp.Transparency = 0.9
		temp.ZIndex = 9
		temp.Parent = Mergle_Skip
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_1
		temp.Transparency = 0.75
		temp.ZIndex = 9
		temp.Parent = Mergle_Skip
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.Transparency = 0.5
		temp.ZIndex = 9
		temp.Parent = Mergle_Skip
	end
	temp = Instance.new("UIStroke") do
		temp.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		temp.BorderOffset = UDim_new_0_3
		temp.Transparency = 0.95
		temp.ZIndex = 9
		temp.Parent = Mergle_Skip
	end
	--}
	local MergeOrReplace = Instance.new("ImageButton") do
		MergeOrReplace.AnchorPoint = Vector2_Half_One
		MergeOrReplace.BackgroundTransparency = 1
		MergeOrReplace.Image = "rbxassetid://93215350369553"
		MergeOrReplace.Position = Ok_Pos
		MergeOrReplace.Size = CacheArray[5]
		MergeOrReplace.Parent = Window
	end
	Connect(MergeOrReplace.MouseButton1Click,function():()
		local _Merge = not Merge
		Merge=_Merge
		if _Merge then
			MergeOrReplace.Image = "rbxassetid://95977477286688"
			Merge_Overide.Visible = true
			Mergle_Skip.Visible = true
			Icon_real.Visible = false
			Text_Label.Visible = false
			return
		end
		MergeOrReplace.Image = "rbxassetid://93215350369553"
		Merge_Overide.Visible = false
		Mergle_Skip.Visible = false
		Icon_real.Visible = true
		Text_Label.Visible = true
	end)
	local ParseImport = function(str:string):()
		local ScriptEditorService = ScriptEditorService
		local RegisterCodeSave = RegisterCodeSave
		local RegisterBinaryLayout = RegisterBinaryLayout
		local Assemblers = Assemblers
		local Assemblers_Lower = Assemblers_Lower
		local BinaryLayout_LabelText = BinaryLayout_LabelText
		local ByteConsumption_LabelText = ByteConsumption_LabelText
		local Datatypes_Func_List = Datatypes_Func_List
		local Datatypes_Lower_All = Datatypes_Lower_All
		local Destroy = Destroy
		Selected_Color_Key = nil
		local _Selected_Color_Window = Selected_Color_Window
		Selected_Color_Window = nil
		if _Selected_Color_Window then
			_Selected_Color_Window.BackgroundColor3 = TabColor
		end
		Actions_SavedCode.Text = ""
		for i,v in LiveBinaryFields do
			Destroy(v)
			LiveBinaryFields[i]=nil
		end
		KeyCount.Text = "0"
		SelectedBinaryField_Index=nil
		SelectedBinaryField_Window = nil

		table.clear(IndexChangedSignal)
		table.clear(ByteConsumptionFields)
		Selected_Color_Key_BinaryLayout=nil
		Actions_BanaryLayout.Text = ""

		local Live_Assembler_Draft_Script = temp8::ModuleScript?
		if Live_Assembler_Draft_Script then
			Destroy(Live_Assembler_Draft_Script)
		end
		local Live_Emitter_Draft_Script = temp11::ModuleScript?
		if Live_Emitter_Draft_Script then
			Destroy(Live_Emitter_Draft_Script)
		end
		local Live_Datatype_Draft_Script = ExportImport_Button_Hover::ModuleScript?
		if Live_Datatype_Draft_Script then
			Destroy(Live_Datatype_Draft_Script)
		end
		for i,v in CodeSave_liveEdits do
			Destroy(v)
		end
		local _Live_ByteConsumption_Draft_Script = temp9::ModuleScript?
		if _Live_ByteConsumption_Draft_Script then
			Destroy(_Live_ByteConsumption_Draft_Script)
		end

		if string.sub(str,1,4)=="KLUv" then
			--valid ZSTD format
			local buff = Base64Decode(EncodingService,buffer.fromstring(str))
			if buffer.readu32(buff,0)~=0xFD2FB528 then
				local Window,Bar = CreateWindow("Import Entire Save")
				Bar.ZIndex = ZIndex_Focus+1
				local Ok = CreateWarningWindow(Window,"Import Failed: Invalid binary!","rbxassetid://101266206703626")
				Once(Ok.MouseButton1Click,function():()
					PlaySound("rbxassetid://135757009748193",1)
					Destroy(Bar)
				end)
				PlaySound("rbxassetid://134189051248016",2)
				task.delay(5,Destroy,Bar)
				return
			end
			buff = DecompressBuffer(EncodingService,buff,Enum.CompressionAlgorithm.Zstd)
			if buffer.readu32(buff,0)~=0x52505359 then
				local Window,Bar = CreateWindow("Import Entire Save")
				Bar.ZIndex = ZIndex_Focus+1
				local Ok = CreateWarningWindow(Window,"Import Failed: Only accepts .YSPR!","rbxassetid://101266206703626")
				Once(Ok.MouseButton1Click,function():()
					PlaySound("rbxassetid://135757009748193",1)
					Destroy(Bar)
				end)
				PlaySound("rbxassetid://134189051248016",2)
				task.delay(5,Destroy,Bar)
				return
			end
			PlaySound("rbxassetid://18256020821",2)


			local n = buffer.readu32(buff,4)
			local EntryPtr = n+8
			local i = 0--slots completed


			local Source = buffer.readstring(buff,8,n)
			local CompileScriptVar = Instance.new("ModuleScript")
			UpdateSourceAsync(ScriptEditorService,CompileScriptVar,function():string
				return Source
			end)

			local try,res = pcall(require,CompileScriptVar)
			if not try or type(res)~="table" then
				warn("[PrePack]: Callbacks cannot be compiled:\n",res)
			else
				local _gc_Custom_Datatypes_Inserted = gc_Custom_Datatypes_Inserted
				Datatypes__len-=#_gc_Custom_Datatypes_Inserted
				for i,v in _gc_Custom_Datatypes_Inserted do
					local big = Datatypes_Lower_All[v]
					Datatypes_Lower_All[v]=nil
					Datatypes_Func_List[big]=nil
					ByteConsumption_LabelText[big]=nil
					BinaryLayout_LabelText[big]=nil
					_gc_Custom_Datatypes_Inserted[i]=nil
				end

				local gc_Custom = {}::{string}--Lower
				local _i=0
				for i,v in res do
					if type(i)~="string" then warn("[PrePack]: Callback key is not a string") continue end
					i = string.sub(i,1,255)
					local _lower = string.lower(i)
					if Datatypes_Lower_All[_lower] then warn("[PrePack]: Key already exists:",i) continue end
					if type(v)~="table" then warn("[PrePack]: Callback value is not a table") continue end
					local func = v[1]
					if type(func)~="function" then func = null_buffer_func warn("[PrePack]: Callback table[1] is not a function, skipping.") end
					Datatypes_Lower_All[_lower]=i
					_i+=1
					gc_Custom[_i]=_lower
					Datatypes_Func_List[i]=func::DataType_Function_Callback
					ByteConsumption_LabelText[i]=tostring(v[2] or "?")
					BinaryLayout_LabelText[i]=tostring(v[3] or "?")
				end
				Datatypes__len+=_i
				gc_Custom_Datatypes_Inserted=gc_Custom
			end
			Destroy(CompileScriptVar)
			DataTypes_Code_Source=Source



			if not Merge then
				--clean up current ones
				table.clear(Registered_CodeSaves)
				table.clear(CodeSave_compiled)
				for i,v in CodeSave_ForSearch do
					Destroy(v)
					CodeSave_ForSearch[i]=nil
				end
				Stack_CodeSave = 0

				n = buffer.readu16(buff,EntryPtr)
				EntryPtr+=2

				while i < n do
					i+=1
					--repeat while not all slots loaded
					local temp1 = buffer.readu8(buff,EntryPtr)
					EntryPtr+=1
					local Name = buffer.readstring(buff,EntryPtr,temp1)
					EntryPtr+=temp1
					temp1 = buffer.readu32(buff,EntryPtr)
					EntryPtr+=4
					local Code = buffer.readstring(buff,EntryPtr,temp1)
					EntryPtr+=temp1
					RegisterCodeSave(Name,Code)
				end
				i=0
				n = buffer.readu16(buff,EntryPtr)
				EntryPtr+=2
				--clean up current ones
				table.clear(Registered_BinaryLayout)
				Stack_BinaryLayout = 0
				for i,v in BinaryLayout_ForSearch do
					Destroy(v)
					BinaryLayout_ForSearch[i]=nil
				end

				while i < n do
					i+=1
					--repeat while not all slots loaded
					local temp1 = buffer.readu8(buff,EntryPtr)
					EntryPtr+=1
					local Name = buffer.readstring(buff,EntryPtr,temp1)
					EntryPtr+=temp1
					local i_i = buffer.readu8(buff,EntryPtr)
					EntryPtr+=1
					local Layout = table.create(i_i)::{[number]:buffer}
					local n_n = 0

					while n_n < i_i do
						n_n+=1
						local KeySize = buffer.readu8(buff,EntryPtr)
						local Entry_Copy = EntryPtr
						EntryPtr+=1
						--local Key = buffer.readstring(PluginData,EntryPtr,KeySize)--Key
						EntryPtr+=KeySize
						local DataType_len = buffer.readu8(buff,EntryPtr)
						EntryPtr+=1
						--local DataType = buffer.readstring(PluginData,EntryPtr,DataType_len)
						EntryPtr+=DataType_len
						temp1 = buffer.readu8(buff,EntryPtr)
						EntryPtr+=1
						--local DefaultValue = buffer.readstring(PluginData,EntryPtr,temp1)

						local KeySize_DataType_len_2 = KeySize+DataType_len+2

						local buff2 = buffer.create(KeySize_DataType_len_2+temp1)
						buffer.copy(buff2,0,buff,Entry_Copy,KeySize_DataType_len_2)
						buffer.copy(buff2,KeySize_DataType_len_2,buff,EntryPtr,temp1)
						EntryPtr+=temp1
						--buffer.writestring(buff,KeySize_DataType_len_2,DefaultValue)
						Layout[n_n]=buff2
					end
					RegisterBinaryLayout(Name,Layout)
				end


				n = buffer.readu32(buff,EntryPtr)
				EntryPtr+=4
				Source = buffer.readstring(buff,EntryPtr,n)
				EntryPtr+=n

				CompileScriptVar = Instance.new("ModuleScript")
				UpdateSourceAsync(ScriptEditorService,CompileScriptVar,function():string
					return Source
				end)
				local try,compiled = pcall(require,CompileScriptVar)
				if try and type(compiled)=="table" then
					local __gc_Assemblers = gc_Assemblers
					Assemblers_len-=#__gc_Assemblers
					for i,v in __gc_Assemblers do
						local big = Assemblers_Lower[v]::string
						Assemblers_Lower[v]=nil
						Assemblers[big]=nil
					end
					local gc_Custom = {}::{string}--Lower
					local _i=0
					for i,v in compiled do
						if type(i)~="string" then warn("[PrePack]: Callback key is not a string") continue end
						i = string.sub(i,1,255)
						local _lower = string.lower(i)
						if Assemblers_Lower[_lower] then warn("[PrePack]: Key already exists:",i) continue end
						if type(v)~="function" then warn("[PrePack]: Callback is not a function, skipping.") continue end
						Assemblers_Lower[_lower]=i
						_i+=1
						gc_Custom[_i]=_lower
						Assemblers[i]=v::Assembler_Func
					end
					Assemblers_len+=_i
					gc_Assemblers=gc_Custom
					Assemblers_Source=Source
				end
				Destroy(CompileScriptVar)
				n = buffer.readu8(buff,EntryPtr)
				EntryPtr+=1
				Source = buffer.readstring(buff,EntryPtr,n)
				EntryPtr+=n
				Current_Assembler_Key = Source

				n = buffer.readu32(buff,EntryPtr)
				EntryPtr+=4
				Source = buffer.readstring(buff,EntryPtr,n)
				EntryPtr+=n

				CompileScriptVar = Instance.new("ModuleScript")
				UpdateSourceAsync(ScriptEditorService,CompileScriptVar,function():string
					return Source
				end)

				local try,compiled = pcall(require,CompileScriptVar)
				if try and type(compiled)=="table" then
					local __gc_Emitters = gc_Emitters
					Emitters_len-=#__gc_Emitters
					for i,v in __gc_Emitters do
						local big = Emitters_Lower[v]::string
						Emitters_Lower[v]=nil
						Emitters[big]=nil
					end
					local gc_Custom = {}::{string}--Lower
					local _i=0
					for i,v in compiled do
						if type(i)~="string" then warn("[PrePack]: Callback key is not a string") continue end
						i = string.sub(i,1,255)
						local _lower = string.lower(i)
						if Emitters_Lower[_lower] then warn("[PrePack]: Key already exists:",i) continue end
						if type(v)~="function" then warn("[PrePack]: Callback is not a function, skipping.") continue end
						Emitters_Lower[_lower]=i
						_i+=1
						gc_Custom[_i]=_lower
						Emitters[i]=v::Emitter_Func
					end
					Emitters_len+=_i
					gc_Emitters=gc_Custom
					Emitters_Source=Source
				end
				Destroy(CompileScriptVar)
				n = buffer.readu8(buff,EntryPtr)
				EntryPtr+=1
				Source = buffer.readstring(buff,EntryPtr,n)
				EntryPtr+=n
				Current_Emitter_Key = Source
			else
				if SkipMerge_Conflict then

					n = buffer.readu16(buff,EntryPtr)
					EntryPtr+=2

					while i < n do
						i+=1
						--repeat while not all slots loaded
						local temp1 = buffer.readu8(buff,EntryPtr)
						EntryPtr+=1
						local Name = buffer.readstring(buff,EntryPtr,temp1)
						EntryPtr+=temp1
						temp1 = buffer.readu32(buff,EntryPtr)
						EntryPtr+=4
						local Code = buffer.readstring(buff,EntryPtr,temp1)
						EntryPtr+=temp1
						if CodeSave_ForSearch[string.lower(Name)] then continue end
						RegisterCodeSave(Name,Code)
					end
					i=0
					n = buffer.readu16(buff,EntryPtr)
					EntryPtr+=2
					while i < n do
						i+=1
						--repeat while not all slots loaded
						local temp1 = buffer.readu8(buff,EntryPtr)
						EntryPtr+=1
						local Name = buffer.readstring(buff,EntryPtr,temp1)
						EntryPtr+=temp1
						local i_i = buffer.readu8(buff,EntryPtr)
						EntryPtr+=1
						local Layout = table.create(i_i)::{[number]:buffer}
						local n_n = 0

						while n_n < i_i do
							n_n+=1
							local KeySize = buffer.readu8(buff,EntryPtr)
							local Entry_Copy = EntryPtr
							EntryPtr+=1
							--local Key = buffer.readstring(PluginData,EntryPtr,KeySize)--Key
							EntryPtr+=KeySize
							local DataType_len = buffer.readu8(buff,EntryPtr)
							EntryPtr+=1
							--local DataType = buffer.readstring(PluginData,EntryPtr,DataType_len)
							EntryPtr+=DataType_len
							temp1 = buffer.readu8(buff,EntryPtr)
							EntryPtr+=1
							--local DefaultValue = buffer.readstring(PluginData,EntryPtr,temp1)

							local KeySize_DataType_len_2 = KeySize+DataType_len+2

							local buff2 = buffer.create(KeySize_DataType_len_2+temp1)
							buffer.copy(buff2,0,buff,Entry_Copy,KeySize_DataType_len_2)
							buffer.copy(buff2,KeySize_DataType_len_2,buff,EntryPtr,temp1)
							EntryPtr+=temp1
							--buffer.writestring(buff,KeySize_DataType_len_2,DefaultValue)
							Layout[n_n]=buff2
						end
						if Registered_BinaryLayout[Name] or BinaryLayout_ForSearch[string.lower(Name)] then continue end
						RegisterBinaryLayout(Name,Layout)
					end


					n = buffer.readu32(buff,EntryPtr)
					EntryPtr+=4
					Source = buffer.readstring(buff,EntryPtr,n)
					EntryPtr+=n

					CompileScriptVar = Instance.new("ModuleScript")
					UpdateSourceAsync(ScriptEditorService,CompileScriptVar,function():string
						return Source
					end)
					local try,compiled = pcall(require,CompileScriptVar)
					if try and type(compiled)=="table" then
						local __gc_Assemblers = gc_Assemblers
						Assemblers_len-=#__gc_Assemblers
						for i,v in __gc_Assemblers do
							local big = Assemblers_Lower[v]::string
							Assemblers_Lower[v]=nil
							Assemblers[big]=nil
						end
						local gc_Custom = {}::{string}--Lower
						local _i=0
						for i,v in compiled do
							if type(i)~="string" then warn("[PrePack]: Callback key is not a string") continue end
							i = string.sub(i,1,255)
							local _lower = string.lower(i)
							if Assemblers_Lower[_lower] then warn("[PrePack]: Key already exists:",i) continue end
							if type(v)~="function" then warn("[PrePack]: Callback is not a function, skipping.") continue end
							Assemblers_Lower[_lower]=i
							_i+=1
							gc_Custom[_i]=_lower
							Assemblers[i]=v::Assembler_Func
						end
						Assemblers_len+=_i
						gc_Assemblers=gc_Custom
						Assemblers_Source=Source
					end
					Destroy(CompileScriptVar)
					n = buffer.readu8(buff,EntryPtr)
					EntryPtr+=1
					Source = buffer.readstring(buff,EntryPtr,n)
					EntryPtr+=n
					Current_Assembler_Key = Source

					n = buffer.readu32(buff,EntryPtr)
					EntryPtr+=4
					Source = buffer.readstring(buff,EntryPtr,n)
					EntryPtr+=n

					CompileScriptVar = Instance.new("ModuleScript")
					UpdateSourceAsync(ScriptEditorService,CompileScriptVar,function():string
						return Source
					end)

					local try,compiled = pcall(require,CompileScriptVar)
					if try and type(compiled)=="table" then
						local __gc_Emitters = gc_Emitters
						Emitters_len-=#__gc_Emitters
						for i,v in __gc_Emitters do
							local big = Emitters_Lower[v]::string
							Emitters_Lower[v]=nil
							Emitters[big]=nil
						end
						local gc_Custom = {}::{string}--Lower
						local _i=0
						for i,v in compiled do
							if type(i)~="string" then warn("[PrePack]: Callback key is not a string") continue end
							i = string.sub(i,1,255)
							local _lower = string.lower(i)
							if Emitters_Lower[_lower] then warn("[PrePack]: Key already exists:",i) continue end
							if type(v)~="function" then warn("[PrePack]: Callback is not a function, skipping.") continue end
							Emitters_Lower[_lower]=i
							_i+=1
							gc_Custom[_i]=_lower
							Emitters[i]=v::Emitter_Func
						end
						Emitters_len+=_i
						gc_Emitters=gc_Custom
						Emitters_Source=Source
					end
					Destroy(CompileScriptVar)
					n = buffer.readu8(buff,EntryPtr)
					EntryPtr+=1
					Source = buffer.readstring(buff,EntryPtr,n)
					EntryPtr+=n
					Current_Emitter_Key = Source


				else--Override

					n = buffer.readu16(buff,EntryPtr)
					EntryPtr+=2

					while i < n do
						i+=1
						--repeat while not all slots loaded
						local temp1 = buffer.readu8(buff,EntryPtr)
						EntryPtr+=1
						local Name = buffer.readstring(buff,EntryPtr,temp1)
						EntryPtr+=temp1
						temp1 = buffer.readu32(buff,EntryPtr)
						EntryPtr+=4
						local Code = buffer.readstring(buff,EntryPtr,temp1)
						EntryPtr+=temp1
						local lower = string.lower(Name)
						local test = CodeSave_ForSearch[lower]
						if test then
							--Replacing
							for i in Registered_CodeSaves do
								local key = string.lower(i)
								if key~=lower then continue end
								CodeSave_ForSearch[lower]=nil
								CodeSave_ForSearch[Name]=test
								Registered_CodeSaves[i]=nil
								test = CodeSave_compiled[i]
								CodeSave_compiled[i]=nil
								CodeSave_compiled[Name] = test
								test = CodeSave_liveEdits[i]
								CodeSave_liveEdits[i]=nil
								CodeSave_liveEdits[Name] = test
								break
							end
							Registered_CodeSaves[Name]=Code
							task.spawn(__RegisterCodeSave_Deffered_Compile,Name,Code)
							continue
						end
						RegisterCodeSave(Name,Code)
					end
					i=0
					n = buffer.readu16(buff,EntryPtr)
					EntryPtr+=2

					while i < n do
						i+=1
						--repeat while not all slots loaded
						local temp1 = buffer.readu8(buff,EntryPtr)
						EntryPtr+=1
						local Name = buffer.readstring(buff,EntryPtr,temp1)
						EntryPtr+=temp1
						local i_i = buffer.readu8(buff,EntryPtr)
						EntryPtr+=1
						local Layout = table.create(i_i)::{[number]:buffer}
						local n_n = 0

						while n_n < i_i do
							n_n+=1
							local KeySize = buffer.readu8(buff,EntryPtr)
							local Entry_Copy = EntryPtr
							EntryPtr+=1
							--local Key = buffer.readstring(PluginData,EntryPtr,KeySize)--Key
							EntryPtr+=KeySize
							local DataType_len = buffer.readu8(buff,EntryPtr)
							EntryPtr+=1
							--local DataType = buffer.readstring(PluginData,EntryPtr,DataType_len)
							EntryPtr+=DataType_len
							temp1 = buffer.readu8(buff,EntryPtr)
							EntryPtr+=1
							--local DefaultValue = buffer.readstring(PluginData,EntryPtr,temp1)

							local KeySize_DataType_len_2 = KeySize+DataType_len+2

							local buff2 = buffer.create(KeySize_DataType_len_2+temp1)
							buffer.copy(buff2,0,buff,Entry_Copy,KeySize_DataType_len_2)
							buffer.copy(buff2,KeySize_DataType_len_2,buff,EntryPtr,temp1)
							EntryPtr+=temp1
							--buffer.writestring(buff,KeySize_DataType_len_2,DefaultValue)
							Layout[n_n]=buff2
						end
						local lower = string.lower(Name)
						local test = BinaryLayout_ForSearch[lower]
						if test then
							for i in Registered_BinaryLayout do
								local key = string.lower(i)
								if key~=lower then continue end
								Registered_BinaryLayout[i]=nil
								BinaryLayout_ForSearch[i]=nil
								BinaryLayout_ForSearch[Name]=test
								test = BinaryLayout_LabelText[i]
								BinaryLayout_LabelText[i]=nil
								BinaryLayout_LabelText[Name]=test
								break
							end
							Registered_BinaryLayout[Name] = Layout
							continue
						end
						RegisterBinaryLayout(Name,Layout)
					end


					n = buffer.readu32(buff,EntryPtr)
					EntryPtr+=4
					Source = buffer.readstring(buff,EntryPtr,n)
					EntryPtr+=n



					CompileScriptVar = Instance.new("ModuleScript")
					UpdateSourceAsync(ScriptEditorService,CompileScriptVar,function():string
						return Source
					end)
					local try,compiled = pcall(require,CompileScriptVar)
					if try and type(compiled)=="table" then
						local __gc_Assemblers = gc_Assemblers
						Assemblers_len-=#__gc_Assemblers
						for i,v in __gc_Assemblers do
							local big = Assemblers_Lower[v]::string
							Assemblers_Lower[v]=nil
							Assemblers[big]=nil
						end
						local gc_Custom = {}::{string}--Lower
						local _i=0
						for i,v in compiled do
							if type(i)~="string" then warn("[PrePack]: Callback key is not a string") continue end
							i = string.sub(i,1,255)
							local _lower = string.lower(i)
							if Assemblers_Lower[_lower] then warn("[PrePack]: Key already exists:",i) continue end
							if type(v)~="function" then warn("[PrePack]: Callback is not a function, skipping.") continue end
							Assemblers_Lower[_lower]=i
							_i+=1
							gc_Custom[_i]=_lower
							Assemblers[i]=v::Assembler_Func
						end
						Assemblers_len+=_i
						gc_Assemblers=gc_Custom
						Assemblers_Source=Source
					end
					Destroy(CompileScriptVar)
					n = buffer.readu8(buff,EntryPtr)
					EntryPtr+=1
					Source = buffer.readstring(buff,EntryPtr,n)
					EntryPtr+=n
					Current_Assembler_Key = Source

					n = buffer.readu32(buff,EntryPtr)
					EntryPtr+=4
					Source = buffer.readstring(buff,EntryPtr,n)
					EntryPtr+=n

					CompileScriptVar = Instance.new("ModuleScript")
					UpdateSourceAsync(ScriptEditorService,CompileScriptVar,function():string
						return Source
					end)

					local try,compiled = pcall(require,CompileScriptVar)
					if try and type(compiled)=="table" then
						local __gc_Emitters = gc_Emitters
						Emitters_len-=#__gc_Emitters
						for i,v in __gc_Emitters do
							local big = Emitters_Lower[v]::string
							Emitters_Lower[v]=nil
							Emitters[big]=nil
						end
						local gc_Custom = {}::{string}--Lower
						local _i=0
						for i,v in compiled do
							if type(i)~="string" then warn("[PrePack]: Callback key is not a string") continue end
							i = string.sub(i,1,255)
							local _lower = string.lower(i)
							if Emitters_Lower[_lower] then warn("[PrePack]: Key already exists:",i) continue end
							if type(v)~="function" then warn("[PrePack]: Callback is not a function, skipping.") continue end
							Emitters_Lower[_lower]=i
							_i+=1
							gc_Custom[_i]=_lower
							Emitters[i]=v::Emitter_Func
						end
						Emitters_len+=_i
						gc_Emitters=gc_Custom
						Emitters_Source=Source
					end
					Destroy(CompileScriptVar)
					n = buffer.readu8(buff,EntryPtr)
					EntryPtr+=1
					Source = buffer.readstring(buff,EntryPtr,n)
					EntryPtr+=n
					Current_Emitter_Key = Source

				end
			end
			do
				n = buffer.readu32(buff,EntryPtr)
				EntryPtr+=4
				Source = buffer.readstring(buff,EntryPtr,n)
				EntryPtr+=n
				CompileScriptVar = Instance.new("ModuleScript")
				UpdateSourceAsync(ScriptEditorService,CompileScriptVar,function():string
					return Source
				end)
				local try,ret = pcall(require,CompileScriptVar)
				if try and type(ret)=="function" then
					Callback_OrderChange = ret
				else
					Callback_OrderChange = IntegratedCallback_OrderChange
				end
				Destroy(CompileScriptVar)
				ByteConsumption_Source = Source

				local _ScaleSlider_Procentage = buffer.readu8(buff,EntryPtr)/255
				EntryPtr+=1
				ScaleSlider_Procentage=_ScaleSlider_Procentage

				ScaleSlider.Position = UDim2.fromScale(_ScaleSlider_Procentage,0.5)
				Templates.Size = UDim2.new(_ScaleSlider_Procentage,-6,1,0)
				LayoutEditor.Size = UDim2.new(1-_ScaleSlider_Procentage,-6,1,0)
				LayoutEditor.Position = UDim2.new(_ScaleSlider_Procentage,6,0,0)
				do local propertyTarget = temp3::TextBox; propertyTarget.Text = tostring(_ScaleSlider_Procentage) end

				local _AutoSaveTimeDelay = buffer.readu8(buff,EntryPtr)+1
				EntryPtr+=1
				AutoSaveTimeDelay=_AutoSaveTimeDelay
				local Volume = buffer.readu8(buff,EntryPtr)/255
				EntryPtr+=1
				SoundVolumeMult=Volume
				temp_Folder.Text = tostring(Volume)
				local pack =  buffer.readu8(buff,EntryPtr)

				local AutoSaveEnabled= bit32.btest(pack,0b100)

				AutoSave_Input.Text = tostring(_AutoSaveTimeDelay)
				if UDim2_new_1_i50_0_3_OR_AUTOSAVE then task.cancel(SavingThread) end
				UDim2_new_1_i50_0_3_OR_AUTOSAVE=AutoSaveEnabled
				if AutoSaveEnabled then
					AutoSave_Con.Image = "rbxassetid://131950065573162"
					SavingThread = task.delay(_AutoSaveTimeDelay*60,AutoSaveData)
				else
					AutoSave_Con.Image = "rbxassetid://78966475852487"
				end

				local Icons = bit32.btest(pack,0b10)--Icons
				temp5 = Icons
				if Icons then
					Icon_Button_Con.Image = "rbxassetid://131950065573162"
					for i,v in Icons_List do
						v.Visible = true
					end
				else--No icons
					Icon_Button_Con.Image = "rbxassetid://78966475852487"
					for i,v in Icons_List do
						v.Visible = false
					end
				end
				local _VolumeEnabled = bit32.btest(pack,0b1)
				VolumeEnabled = _VolumeEnabled
				if _VolumeEnabled then--Volume Enabled
					Mute_Con.Image = "rbxassetid://131950065573162"
				else--Not Volume Enabled
					Mute_Con.Image = "rbxassetid://78966475852487"
				end
			end
		else--assume json
			local try,res = pcall(JSONDecode,HttpService,str)
			if not try then
				local Window,Bar = CreateWindow("Import Entire Save")
				Bar.ZIndex = ZIndex_Focus+1
				local Ok = CreateWarningWindow(Window,"Import Failed: Can not parse JSON!","rbxassetid://101266206703626")
				Once(Ok.MouseButton1Click,function():()
					PlaySound("rbxassetid://135757009748193",1)
					Destroy(Bar)
				end)
				PlaySound("rbxassetid://134189051248016",2)
				task.delay(5,Destroy,Bar)
				return
			end
			PlaySound("rbxassetid://18256020821",2)

			--json slop
			local ImportTable = res::ExportJSON
			do
				local Icons = ImportTable.Icons
				if Icons then
					Icon_Button_Con.Image = "rbxassetid://131950065573162"
					for i,v in Icons_List do
						v.Visible = true
					end
				else--No icons
					Icon_Button_Con.Image = "rbxassetid://78966475852487"
					for i,v in Icons_List do
						v.Visible = false
					end
				end

				local _VolumeEnabled = ImportTable.VolumeEnabled==true
				VolumeEnabled = _VolumeEnabled
				if _VolumeEnabled then--Volume Enabled
					Mute_Con.Image = "rbxassetid://131950065573162"
				else--Not Volume Enabled
					Mute_Con.Image = "rbxassetid://78966475852487"
				end

				local _ScaleSlider_Procentage = ((math.clamp(ImportTable.Slider,0,1)*255)//1)/255
				EntryPtr+=1
				ScaleSlider_Procentage=_ScaleSlider_Procentage

				ScaleSlider.Position = UDim2.fromScale(_ScaleSlider_Procentage,0.5)
				Templates.Size = UDim2.new(_ScaleSlider_Procentage,-6,1,0)
				LayoutEditor.Size = UDim2.new(1-_ScaleSlider_Procentage,-6,1,0)
				LayoutEditor.Position = UDim2.new(_ScaleSlider_Procentage,6,0,0)
				do local propertyTarget = temp3::TextBox; propertyTarget.Text = tostring(_ScaleSlider_Procentage) end

				local _AutoSaveTimeDelay = math.clamp(ImportTable.AutoSaveDelay+1,1,256)//1
				EntryPtr+=1
				AutoSaveTimeDelay=_AutoSaveTimeDelay
				local Volume = math.clamp(ImportTable.SoundVolume,0,1)
				EntryPtr+=1
				SoundVolumeMult=Volume
				temp_Folder.Text = tostring(Volume)


				local AutoSaveEnabled= ImportTable.AUTOSAVE

				AutoSave_Input.Text = tostring(_AutoSaveTimeDelay)
				if UDim2_new_1_i50_0_3_OR_AUTOSAVE then task.cancel(SavingThread) end
				UDim2_new_1_i50_0_3_OR_AUTOSAVE=AutoSaveEnabled
				if AutoSaveEnabled then
					AutoSave_Con.Image = "rbxassetid://131950065573162"
					SavingThread = task.delay(_AutoSaveTimeDelay*60,AutoSaveData)
				else
					AutoSave_Con.Image = "rbxassetid://78966475852487"
				end

				local Source = ImportTable.DataTypesSource
				local CompileScriptVar = Instance.new("ModuleScript")
				UpdateSourceAsync(ScriptEditorService,CompileScriptVar,function():string
					return Source
				end)

				local try,res = pcall(require,CompileScriptVar)
				if not try or type(res)~="table" then
					warn("[PrePack]: Callbacks cannot be compiled:\n",res)
				else
					local _gc_Custom_Datatypes_Inserted = gc_Custom_Datatypes_Inserted
					Datatypes__len-=#_gc_Custom_Datatypes_Inserted
					for i,v in _gc_Custom_Datatypes_Inserted do
						local big = Datatypes_Lower_All[v]
						Datatypes_Lower_All[v]=nil
						Datatypes_Func_List[big]=nil
						ByteConsumption_LabelText[big]=nil
						BinaryLayout_LabelText[big]=nil
						_gc_Custom_Datatypes_Inserted[i]=nil
					end

					local gc_Custom = {}::{string}--Lower
					local _i=0
					for i,v in res do
						if type(i)~="string" then warn("[PrePack]: Callback key is not a string") continue end
						i = string.sub(i,1,255)
						local _lower = string.lower(i)
						if Datatypes_Lower_All[_lower] then warn("[PrePack]: Key already exists:",i) continue end
						if type(v)~="table" then warn("[PrePack]: Callback value is not a table") continue end
						local func = v[1]
						if type(func)~="function" then func = null_buffer_func warn("[PrePack]: Callback table[1] is not a function, skipping.") end
						Datatypes_Lower_All[_lower]=i
						_i+=1
						gc_Custom[_i]=_lower
						Datatypes_Func_List[i]=func::DataType_Function_Callback
						ByteConsumption_LabelText[i]=tostring(v[2] or "?")
						BinaryLayout_LabelText[i]=tostring(v[3] or "?")
					end
					Datatypes__len+=_i
					gc_Custom_Datatypes_Inserted=gc_Custom
				end
				Destroy(CompileScriptVar)
				DataTypes_Code_Source=Source


				Source = ImportTable.AssemblersSource


				CompileScriptVar = Instance.new("ModuleScript")
				UpdateSourceAsync(ScriptEditorService,CompileScriptVar,function():string
					return Source
				end)
				local try,compiled = pcall(require,CompileScriptVar)
				if try and type(compiled)=="table" then
					local __gc_Assemblers = gc_Assemblers
					Assemblers_len-=#__gc_Assemblers
					for i,v in __gc_Assemblers do
						local big = Assemblers_Lower[v]::string
						Assemblers_Lower[v]=nil
						Assemblers[big]=nil
					end
					local gc_Custom = {}::{string}--Lower
					local _i=0
					for i,v in compiled do
						if type(i)~="string" then warn("[PrePack]: Callback key is not a string") continue end
						i = string.sub(i,1,255)
						local _lower = string.lower(i)
						if Assemblers_Lower[_lower] then warn("[PrePack]: Key already exists:",i) continue end
						if type(v)~="function" then warn("[PrePack]: Callback is not a function, skipping.") continue end
						Assemblers_Lower[_lower]=i
						_i+=1
						gc_Custom[_i]=_lower
						Assemblers[i]=v::Assembler_Func
					end
					Assemblers_len+=_i
					gc_Assemblers=gc_Custom
					Assemblers_Source=Source
				end
				Destroy(CompileScriptVar)
				Current_Assembler_Key = ImportTable.Assembler_Key

				Source = ImportTable.Emitters

				CompileScriptVar = Instance.new("ModuleScript")
				UpdateSourceAsync(ScriptEditorService,CompileScriptVar,function():string
					return Source
				end)

				local try,compiled = pcall(require,CompileScriptVar)
				if try and type(compiled)=="table" then
					local __gc_Emitters = gc_Emitters
					Emitters_len-=#__gc_Emitters
					for i,v in __gc_Emitters do
						local big = Emitters_Lower[v]::string
						Emitters_Lower[v]=nil
						Emitters[big]=nil
					end
					local gc_Custom = {}::{string}--Lower
					local _i=0
					for i,v in compiled do
						if type(i)~="string" then warn("[PrePack]: Callback key is not a string") continue end
						i = string.sub(i,1,255)
						local _lower = string.lower(i)
						if Emitters_Lower[_lower] then warn("[PrePack]: Key already exists:",i) continue end
						if type(v)~="function" then warn("[PrePack]: Callback is not a function, skipping.") continue end
						Emitters_Lower[_lower]=i
						_i+=1
						gc_Custom[_i]=_lower
						Emitters[i]=v::Emitter_Func
					end
					Emitters_len+=_i
					gc_Emitters=gc_Custom
					Emitters_Source=Source
				end
				Destroy(CompileScriptVar)
				Current_Emitter_Key = ImportTable.Emitter_Key

				Source = ImportTable.ByteConsumption_Source
				CompileScriptVar = Instance.new("ModuleScript")
				UpdateSourceAsync(ScriptEditorService,CompileScriptVar,function():string
					return Source
				end)
				local try,ret = pcall(require,CompileScriptVar)
				if try and type(ret)=="function" then
					Callback_OrderChange = ret
				else
					Callback_OrderChange = IntegratedCallback_OrderChange
				end
				Destroy(CompileScriptVar)
				ByteConsumption_Source = Source
			end

			if not Merge then
				--clean up current ones
				table.clear(Registered_CodeSaves)
				table.clear(CodeSave_compiled)
				for i,v in CodeSave_ForSearch do
					Destroy(v)
					CodeSave_ForSearch[i]=nil
				end
				Stack_CodeSave = 0
				for i,v in ImportTable.Code do
					if type(i)~="string" or type(v)~="string" then continue end
					i = string.sub(i,1,255)
					RegisterCodeSave(i,v)
				end
				--clean up current ones
				table.clear(Registered_BinaryLayout)
				Stack_BinaryLayout = 0
				for i,v in BinaryLayout_ForSearch do
					Destroy(v)
					BinaryLayout_ForSearch[i]=nil
				end

				for Name,List_Layout in ImportTable.BinaryLayout do
					local SafeIndex = 0
					local Layout = {}::{[number]:buffer}
					for _,v in List_Layout do
						SafeIndex+=1
						local Key = v.Key
						Key = string.sub(Key,1,255)
						local KeySize = #Key
						local DataType = v.DataType
						DataType = string.sub(DataType,1,255)
						local DataType_len = #DataType
						local DefaultValue = v.DefaultValue
						DefaultValue = string.sub(DefaultValue,1,255)
						local DefaultValue_len = #DefaultValue
						local EntryPtr = KeySize+1

						local buff = buffer.create(KeySize+DataType_len+2+DefaultValue_len)
						buffer.writeu8(buff,0,KeySize)
						buffer.writestring(buff,1,Key)
						buffer.writeu8(buff,EntryPtr,DataType_len)
						EntryPtr+=1
						buffer.writestring(buff,EntryPtr,DataType)
						buffer.writestring(buff,EntryPtr+DataType_len,DefaultValue)

						Layout[SafeIndex]=buff
					end
					RegisterBinaryLayout(Name,Layout)
				end

			else
				if SkipMerge_Conflict then
					for i,v in ImportTable.Code do
						if type(i)~="string" or type(v)~="string" then continue end
						i = string.sub(i,1,255)
						if Registered_CodeSaves[i] or CodeSave_ForSearch[string.lower(i)] then continue end
						RegisterCodeSave(i,v)
					end
					for Name,List_Layout in ImportTable.BinaryLayout do
						if Registered_BinaryLayout[Name] or BinaryLayout_ForSearch[string.lower(Name)] then continue end
						local SafeIndex = 0
						local Layout = {}::{[number]:buffer}
						for _,v in List_Layout do
							SafeIndex+=1
							local Key = v.Key
							Key = string.sub(Key,1,255)
							local KeySize = #Key
							local DataType = v.DataType
							DataType = string.sub(DataType,1,255)
							local DataType_len = #DataType
							local DefaultValue = v.DefaultValue
							DefaultValue = string.sub(DefaultValue,1,255)
							local DefaultValue_len = #DefaultValue
							local EntryPtr = KeySize+1

							local buff = buffer.create(KeySize+DataType_len+2+DefaultValue_len)
							buffer.writeu8(buff,0,KeySize)
							buffer.writestring(buff,1,Key)
							buffer.writeu8(buff,EntryPtr,DataType_len)
							EntryPtr+=1
							buffer.writestring(buff,EntryPtr,DataType)
							buffer.writestring(buff,EntryPtr+DataType_len,DefaultValue)

							Layout[SafeIndex]=buff
						end
						RegisterBinaryLayout(Name,Layout)
					end
				else--Override
					for i,v in ImportTable.Code do
						if type(i)~="string" or type(v)~="string" then continue end
						i = string.sub(i,1,255)
						if Registered_CodeSaves[i] or CodeSave_ForSearch[string.lower(i)] then
							--Replacing
							Registered_CodeSaves[i]=v
							task.spawn(__RegisterCodeSave_Deffered_Compile,i,v)
							continue
						end
						RegisterCodeSave(i,v)
					end
					for Name,List_Layout in ImportTable.BinaryLayout do
						local SafeIndex = 0
						local Layout = {}::{[number]:buffer}
						for _,v in List_Layout do
							SafeIndex+=1
							local Key = v.Key
							Key = string.sub(Key,1,255)
							local KeySize = #Key
							local DataType = v.DataType
							DataType = string.sub(DataType,1,255)
							local DataType_len = #DataType
							local DefaultValue = v.DefaultValue
							DefaultValue = string.sub(DefaultValue,1,255)
							local DefaultValue_len = #DefaultValue
							local EntryPtr = KeySize+1

							local buff = buffer.create(KeySize+DataType_len+2+DefaultValue_len)
							buffer.writeu8(buff,0,KeySize)
							buffer.writestring(buff,1,Key)
							buffer.writeu8(buff,EntryPtr,DataType_len)
							EntryPtr+=1
							buffer.writestring(buff,EntryPtr,DataType)
							buffer.writestring(buff,EntryPtr+DataType_len,DefaultValue)

							Layout[SafeIndex]=buff
						end
						if Registered_BinaryLayout[Name] or BinaryLayout_ForSearch[string.lower(Name)] then
							Registered_BinaryLayout[Name] = Layout
							continue
						end
						RegisterBinaryLayout(Name,Layout)
					end
				end
			end
		end
		Destroy(Bar)
		local Window,Bar = CreateWindow("Import Entire Save")
		Bar.ZIndex = ZIndex_Focus+1
		local Ok = CreateWarningWindow(Window,"Success!","rbxassetid://116737068396089")
		Once(Ok.MouseButton1Click,function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		task.delay(5,Destroy,Bar)
		PlaySound("rbxassetid://118264684563077",1)
	end
	local SetTextFunction = CacheArray[16]

	--YSPR
	Connect(Paste.MouseButton1Click,function():()
		local script = Instance.new("Script")
		script.Archivable = false
		script.RunContext = Enum.RunContext.Plugin
		script.Enabled = false
		script.Name = "Entire Save Import_"..UserName
		script.Parent = game
		UpdateSourceAsync(ScriptEditorService,script,SetTextFunction)
		OpenScriptDocumentAsync(ScriptEditorService,script)
		local document = (CacheArray[12]::(ScriptEditorService,LuaSourceContainer)->ScriptDocument)(ScriptEditorService,script)
		if not document then Destroy(script)
			local Window,Bar = CreateWindow("Import Entire Save")
			Bar.ZIndex = ZIndex_Focus+1
			local Ok = CreateWarningWindow(Window,"Import Failed: Unable to retrieve a script document!","rbxassetid://101266206703626")
			Once(Ok.MouseButton1Click,function():()
				PlaySound("rbxassetid://135757009748193",1)
				Destroy(Bar)
			end)
			PlaySound("rbxassetid://134189051248016",2)
			task.delay(5,Destroy,Bar)
			return
		end
		(CacheArray[13]::(documet:ScriptDocument,cursorLine:number, cursorCharacter:number, anchorLine:number?, anchorCharacter:number?)->())(document,2,1)
		Once(document.SelectionChanged,function()
			local src = string.sub(GetEditorSource(ScriptEditorService,script),36)
			Destroy(script)
			ParseImport(src)
		end)
	end)
	Connect(Browse.MouseButton1Click,function():()
		local file = PromptImportFileAsync(StudioService,CacheArray[8])
		if not file then
			Destroy(Bar)
			return
		end
		local str = (CacheArray[10]::(File)->string)(file)
		ParseImport(str)
	end)
end)
--[Children] {
Instance.new("UIAspectRatioConstraint",temp4)
--}
--}
--Callbacks
temp_Folder = Instance.new("Frame") do
	temp_Folder.BackgroundTransparency = 1
	temp_Folder.Position = UDim2.fromScale(0,0.35)
	temp_Folder.Size = CacheArray[38]
	temp_Folder.Parent = Settings_Tab
end
--[Children] {
temp4 = Instance.new("TextLabel") do
	temp4.BackgroundTransparency = 1
	temp4.FontFace = Font_
	temp4.Size = CacheArray[69]
	temp4.Text = "Callbacks"
	temp4.TextColor3 = BrightText
	table.insert(Array_BrightText,temp4)
	temp4.TextSize = 50
	temp4.TextTruncate = Enum.TextTruncate.SplitWord
	temp4.Parent = temp_Folder
end
temp4 = Instance.new("Frame") do
	temp4.AnchorPoint = Vector2_Half
	temp4.BackgroundColor3 = BrightText
	table.insert(Array_ColorFrame,temp4)
	temp4.BorderSizePixel = 0
	temp4.Position = CacheArray[17]
	temp4.Size = UDim2_new_1_i50_0_3_OR_AUTOSAVE
	temp4.Parent = temp_Folder
end
temp4 = Instance.new("Frame") do
	temp4.AnchorPoint = Vector2_Half
	temp4.BackgroundColor3 = BrightText
	table.insert(Array_ColorFrame,temp4)
	temp4.BorderSizePixel = 0
	temp4.Position = CacheArray[3]
	temp4.Size = UDim2_new_1_i50_0_3_OR_AUTOSAVE
	temp4.Parent = temp_Folder
end
temp4 = Instance.new("Frame") do
	temp4.AnchorPoint = Vector2_Half_Zero
	temp4.BackgroundColor3 = BrightText
	table.insert(Array_ColorFrame,temp4)
	temp4.BorderSizePixel = 0
	temp4.Position = CacheArray[70]
	temp4.Size = UDim2_new_0_3_1_i63
	temp4.Parent = temp_Folder
end
temp4 = Instance.new("Frame") do
	temp4.AnchorPoint = Vector2_Half_Zero
	temp4.BackgroundColor3 = BrightText
	table.insert(Array_ColorFrame,temp4)
	temp4.BorderSizePixel = 0
	temp4.Position = CacheArray[3]
	temp4.Size = UDim2_new_0_3_1_i63
	temp4.Parent = temp_Folder
end
temp4 = Instance.new("Frame") do
	temp4.AnchorPoint = Vector2_Half_Zero
	temp4.BackgroundColor3 = BrightText
	table.insert(Array_ColorFrame,temp4)
	temp4.BorderSizePixel = 0
	temp4.Position = CacheArray[71]
	temp4.Size = UDim2_new_0_3_1_i63
	temp4.Parent = temp_Folder
end
temp4 = Instance.new("TextLabel") do
	temp4.BackgroundTransparency = 1
	temp4.FontFace = Bold_Font
	temp4.Position = CacheArray[26]
	temp4.Size = CacheArray[72]
	temp4.Text = "Data Types"
	temp4.TextColor3 = BrightText
	table.insert(Array_BrightText,temp4)
	temp4.TextSize = 25
	temp4.TextTruncate = Enum.TextTruncate.SplitWord
	temp4.Parent = temp_Folder
end
temp4 = Instance.new("TextLabel") do
	temp4.BackgroundTransparency = 1
	temp4.FontFace = Bold_Font
	temp4.Position = CacheArray[70]
	temp4.Size = CacheArray[73]
	temp4.Text = "Assembler"
	temp4.TextColor3 = BrightText
	table.insert(Array_BrightText,temp4)
	temp4.TextSize = 25
	temp4.TextTruncate = Enum.TextTruncate.SplitWord
	temp4.Parent = temp_Folder
end
temp4 = Instance.new("TextLabel") do
	temp4.BackgroundTransparency = 1
	temp4.FontFace = Bold_Font
	temp4.Position = CacheArray[3]
	temp4.Size = CacheArray[73]
	temp4.Text = "Emitters"
	temp4.TextColor3 = BrightText
	table.insert(Array_BrightText,temp4)
	temp4.TextSize = 25
	temp4.TextTruncate = Enum.TextTruncate.SplitWord
	temp4.Parent = temp_Folder
end
temp4 = Instance.new("TextLabel") do
	temp4.BackgroundTransparency = 1
	temp4.FontFace = Bold_Font
	temp4.Position = CacheArray[71]
	temp4.Size = CacheArray[72]
	temp4.Text = "Byte Consumption"
	temp4.TextColor3 = BrightText
	table.insert(Array_BrightText,temp4)
	temp4.TextSize = 25
	temp4.TextTruncate = Enum.TextTruncate.SplitWord
	temp4.Parent = temp_Folder
end
temp4 = Instance.new("ImageButton") do
	temp4.AnchorPoint = Vector2.yAxis
	temp4.BackgroundTransparency = 1
	temp4.Image = "rbxassetid://114795859731835"
	temp4.Position = UDim2.new(0,50,1,-15)
	temp4.Size = CacheArray[74]
	temp4.Parent = temp_Folder
end

ExportImport_Button_Hover = nil--Live_Datatype_Draft_Script


ImageButton_Hover(temp4,"Save datatype changes")
Connect(temp4.MouseButton1Click,function():()
	PlaySound("rbxassetid://103866342467024",2)
	local Live_Datatype_Draft_Script = ExportImport_Button_Hover::ModuleScript?
	if not Live_Datatype_Draft_Script then
		local Window,Bar = CreateWindow("Datatypes Save")
		Bar.ZIndex = ZIndex_Focus+1
		local Ok = CreateWarningWindow(Window,"No live changes detected!","rbxassetid://101266206703626")
		Once(Ok.MouseButton1Click,function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://134189051248016",2)
		task.delay(5,Destroy,Bar)
		return
	end
	local Code = GetEditorSource(ScriptEditorService,Live_Datatype_Draft_Script)
	DataTypes_Code_Source=Code

	local script = Instance.new("ModuleScript")
	UpdateSourceAsync(ScriptEditorService,script,function():string
		return Code
	end)
	local try,compiled = pcall(require,script)
	if try and type(compiled)=="table" then
		local __gc_Custom_Datatypes_Inserted = gc_Custom_Datatypes_Inserted
		Datatypes__len-=#__gc_Custom_Datatypes_Inserted
		for i,v in __gc_Custom_Datatypes_Inserted do
			local big = Datatypes_Lower_All[v]
			Datatypes_Lower_All[v]=nil
			Datatypes_Func_List[big]=nil
			ByteConsumption_LabelText[big]=nil
			BinaryLayout_LabelText[big]=nil
		end
		local gc_Custom = {}::{string}--Lower
		local _i=0
		for i,v in compiled do
			if type(i)~="string" then warn("[PrePack]: Callback key is not a string") continue end
			i = string.sub(i,1,255)
			local _lower = string.lower(i)
			if Datatypes_Lower_All[_lower] then warn("[PrePack]: Key already exists:",i) continue end
			if type(v)~="table" then warn("[PrePack]: Callback value is not a table") continue end
			local func = v[1]
			if type(func)~="function" then func = null_buffer_func warn("[PrePack]: Callback table[1] is not a function, skipping.") end
			Datatypes_Lower_All[_lower]=i
			_i+=1
			gc_Custom[_i]=_lower
			Datatypes_Func_List[i]=func::DataType_Function_Callback
			ByteConsumption_LabelText[i]=tostring(v[2] or "?")
			BinaryLayout_LabelText[i]=tostring(v[3] or "?")
		end
		Datatypes__len+=_i
		gc_Custom_Datatypes_Inserted=gc_Custom
		local Window,Bar = CreateWindow("Datatypes Save")
		Bar.ZIndex = ZIndex_Focus+1
		local Ok = CreateWarningWindow(Window,"Success!","rbxassetid://116737068396089")
		Once(Ok.MouseButton1Click,function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://118264684563077",1)
		task.delay(5,Destroy,Bar)
	else
		warn("[PrePack]: DataTypes compilation failed!",compiled)
		local Window,Bar = CreateWindow("Datatypes Save")
		Bar.ZIndex = ZIndex_Focus+1
		local Ok = CreateWarningWindow(Window,"Compilation failed!","rbxassetid://101266206703626")
		Once(Ok.MouseButton1Click,function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://134189051248016",2)
		task.delay(5,Destroy,Bar)
	end
	Destroy(script)
end)
--[Children] {
Instance.new("UIAspectRatioConstraint",temp4)
--}
temp4 = Instance.new("ImageButton") do
	temp4.AnchorPoint = Vector2.one
	temp4.BackgroundTransparency = 1
	temp4.Image = "rbxassetid://133096250636992"
	temp4.Position = UDim2.new(0.25,-25,1,-15)
	temp4.Size = CacheArray[74]
	temp4.Parent = temp_Folder
end
ImageButton_Hover(temp4,"Open datatype source")
Connect(temp4.MouseButton1Click,function():()
	PlaySound("rbxassetid://103866342467024",2)
	local _Live_Datatype_Draft_Script = ExportImport_Button_Hover::ModuleScript?
	if _Live_Datatype_Draft_Script then
		OpenScriptDocumentAsync(ScriptEditorService,_Live_Datatype_Draft_Script)
		return
	end
	local script = Instance.new("ModuleScript")
	script.Name = "Edit: Datatypes".."_"..UserName
	script.Archivable = false
	script.Parent = game
	ExportImport_Button_Hover = script::any
	Once(GetPropertyChangedSignal(script,"Parent"),function():()
		ExportImport_Button_Hover = nil
	end)
	UpdateSourceAsync(ScriptEditorService,script,function():string
		return DataTypes_Code_Source
	end)
	OpenScriptDocumentAsync(ScriptEditorService,script)
end)
--[Children] {
Instance.new("UIAspectRatioConstraint",temp4)
ExportImport_Button_Hover = nil
--}

--Generic_Field_ScrollingFrame
temp7 = nil::ScrollingFrame?
--AssemblerField
Bold_Font = Instance.new("TextBox") do
	Bold_Font.AnchorPoint = Vector2_Half_Zero
	Bold_Font.BackgroundColor3 = InputFieldBackground
	Bold_Font.BorderColor3 = InputFieldBorder
	table.insert(Array_FieldBorder,Bold_Font)
	table.insert(Array_InputField,Bold_Font)
	Bold_Font.ClipsDescendants = true
	Bold_Font.ClearTextOnFocus = false
	Bold_Font.FontFace = Font_
	Bold_Font.Position = UDim2.new(0.375,0,0,75)
	Bold_Font.Size = CacheArray[75]
	Bold_Font.Text = "Integrated"
	Bold_Font.TextColor3 = BrightText
	table.insert(Array_BrightText,Bold_Font)
	Bold_Font.TextSize = 25
	Bold_Font.TextTruncate = Enum.TextTruncate.SplitWord
	Bold_Font.Parent = temp_Folder
end
local IsFocused = Bold_Font.IsFocused::(TextBox)->boolean

Connect(Bold_Font.Focused,function():()
	local AssemblerField = Bold_Font
	local ButtonColor = ButtonColor
	local Font_ = Font_
	local BrightText = BrightText

	local AbsolutePos = AssemblerField.AbsolutePosition::Vector2
	local AbsoluteSize = AssemblerField.AbsoluteSize::Vector2
	local size = CacheArray[51]
	local tab = {}::{[string]:TextButton}

	local Options = Instance.new("ScrollingFrame") do
		temp7=Options
		Options.Active = true
		Options.BackgroundTransparency = 1
		Options.ScrollBarImageTransparency = 1
		Options.Size = UDim2.fromOffset(AbsoluteSize.X,125)
		Options.Position = UDim2.fromOffset(AbsolutePos.X,AbsolutePos.Y+AbsoluteSize.Y)
		Options.ZIndex = 999
		Options.CanvasSize = UDim2.fromOffset(0,Assemblers_len*25)
	end

	for n,v in FindBestGuess(string.lower(AssemblerField.Text::string),Assemblers_Lower,Assemblers_len) do
		local Option = Instance.new("TextButton") do
			Option.BackgroundColor3 = ButtonColor
			Option.BorderSizePixel = 0
			Option.FontFace = Font_
			Option.Size = size
			Option.Position = UDim2.fromOffset(0,(n-1)*25)
			Option.TextColor3 = BrightText
			Option.Text = v
			Option.ClipsDescendants = true
			Option.TextSize = 20
		end
		Once(Option.MouseButton1Click,function():()
			local v = v
			Destroy(Options)
			Current_Assembler_Key=v
			AssemblerField.Text = v
		end)
		tab[v]=Option
		Option.Parent = Options
	end
	temp6 = tab
	Options.Parent = Widget
	TrackDropdown(Options,AssemblerField)
end)
Connect(Bold_Font.FocusLost,function(enter:boolean):()
	local res = FindBestGuess(string.lower(Bold_Font.Text::string),Assemblers_Lower,Assemblers_len)[1]::string
	Bold_Font.Text = res
	Current_Assembler_Key=res
	if enter then
		Destroy(temp7::ScrollingFrame)
		return
	end
	task.delay(0.25,Destroy,temp7::ScrollingFrame)
end)
Connect(GetPropertyChangedSignal(Bold_Font,"Text"),function():()
	if not IsFocused(Bold_Font) then return end
	local text = Bold_Font.Text::string
	if text=="" then return end
	local _text = string.lower(text)

	for i,v in FindBestGuess(_text,Assemblers_Lower,Assemblers_len) do
		do local propertyTarget = (temp6::{[string]:TextButton})[v::string]; propertyTarget.Position = UDim2.fromOffset(0,(i-1)*25) end
	end
end)

temp4 = Instance.new("ImageButton") do
	temp4.AnchorPoint = Vector2.one
	temp4.BackgroundTransparency = 1
	temp4.Image = "rbxassetid://133096250636992"
	temp4.Position = UDim2.new(0.5,-25,1,-15)
	temp4.Size = CacheArray[76]
	temp4.Parent = temp_Folder
end
ImageButton_Hover(temp4,"Open assembler source")


--temp8 is a Live Assembler Script
Connect(temp4.MouseButton1Click,function():()
	PlaySound("rbxassetid://103866342467024",2)
	local _Live_Assembler_Draft_Script = temp8::ModuleScript?
	if _Live_Assembler_Draft_Script then
		OpenScriptDocumentAsync(ScriptEditorService,_Live_Assembler_Draft_Script)
		return
	end
	local script = Instance.new("ModuleScript")
	script.Name = "Edit: Assemblers".."_"..UserName
	script.Archivable = false
	script.Parent = game
	temp8=script::any
	Once(GetPropertyChangedSignal(script,"Parent"),function():()
		temp8=nil
	end)
	UpdateSourceAsync(ScriptEditorService,script,function():string
		return Assemblers_Source
	end)
	OpenScriptDocumentAsync(ScriptEditorService,script)
end)
--[Children] {
Instance.new("UIAspectRatioConstraint",temp4)
--}
temp8 = Instance.new("ModuleScript")
UpdateSourceAsync(ScriptEditorService,temp8,function():string
	return Assemblers_Source
end)
temp4,temp9=true,{}
if not SavedPrePackAPI then temp4,temp9=pcall(require,temp8) end
if temp4 and type(temp9)=="table" then
	local gc_Custom = {}::{string}--Lower
	local _i=0
	for i,v in temp9 do
		if type(i)~="string" then warn("[PrePack]: Callback key is not a string") continue end
		i = string.sub(i,1,255)
		local _lower = string.lower(i)
		if Assemblers_Lower[_lower] then warn("[PrePack]: Key already exists:",i) continue end
		if type(v)~="function" then warn("[PrePack]: Callback is not a function, skipping.") continue end
		Assemblers_Lower[_lower]=i
		_i+=1
		gc_Custom[_i]=_lower
		Assemblers[i]=v::Assembler_Func
	end
	Assemblers_len+=_i
	gc_Assemblers=gc_Custom
else
	warn("[PrePack]: Failed to compile assembler script",temp9)
end

Destroy(temp8)
temp8=nil


temp4 = Instance.new("ImageButton") do
	temp4.AnchorPoint = Vector2.yAxis
	temp4.BackgroundTransparency = 1
	temp4.Image = "rbxassetid://114795859731835"
	temp4.Position = CacheArray[67]
	temp4.Size = CacheArray[76]
	temp4.Parent = temp_Folder
end
ImageButton_Hover(temp4,"Save assembler changes")
--Save Assembler Script
Connect(temp4.MouseButton1Click,function():()
	PlaySound("rbxassetid://103866342467024",2)
	local Live_Assembler_Draft_Script = temp8::ModuleScript?
	if not Live_Assembler_Draft_Script then
		local Window,Bar = CreateWindow("Assemblers Save")
		Bar.ZIndex = ZIndex_Focus+1
		local Ok = CreateWarningWindow(Window,"No live changes detected!","rbxassetid://101266206703626")
		Once(Ok.MouseButton1Click,function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://134189051248016",2)
		task.delay(5,Destroy,Bar)
		return
	end
	local Code = GetEditorSource(ScriptEditorService,Live_Assembler_Draft_Script)
	Assemblers_Source=Code

	local script = Instance.new("ModuleScript")
	UpdateSourceAsync(ScriptEditorService,script,function():string
		return Code
	end)
	local try,compiled = pcall(require,script)
	if try and type(compiled)=="table" then
		local __gc_Assemblers = gc_Assemblers
		Assemblers_len-=#__gc_Assemblers
		for i,v in __gc_Assemblers do
			local big = Assemblers_Lower[v]::string
			Assemblers_Lower[v]=nil
			Assemblers[big]=nil
		end
		local gc_Custom = {}::{string}--Lower
		local _i=0
		for i,v in compiled do
			if type(i)~="string" then warn("[PrePack]: Callback key is not a string") continue end
			i = string.sub(i,1,255)
			local _lower = string.lower(i)
			if Assemblers_Lower[_lower] then warn("[PrePack]: Key already exists:",i) continue end
			if type(v)~="function" then warn("[PrePack]: Callback is not a function, skipping.") continue end
			Assemblers_Lower[_lower]=i
			_i+=1
			gc_Custom[_i]=_lower
			Assemblers[i]=v::Assembler_Func
		end
		Assemblers_len+=_i
		gc_Assemblers=gc_Custom
		local Window,Bar = CreateWindow("Assemblers Save")
		Bar.ZIndex = ZIndex_Focus+1
		local Ok = CreateWarningWindow(Window,"Success!","rbxassetid://116737068396089")
		Once(Ok.MouseButton1Click,function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://118264684563077",1)
		task.delay(5,Destroy,Bar)
	else
		warn("[PrePack]: Failed to compile assembler script",compiled)
		local Window,Bar = CreateWindow("Assemblers Save")
		Bar.ZIndex = ZIndex_Focus+1
		local Ok = CreateWarningWindow(Window,"Compilation failed!","rbxassetid://101266206703626")
		Once(Ok.MouseButton1Click,function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://134189051248016",2)
		task.delay(5,Destroy,Bar)
	end
	Destroy(script)
end)
--[Children] {
Instance.new("UIAspectRatioConstraint",temp4)
--}
temp4 = Instance.new("ImageButton") do
	temp4.AnchorPoint = Vector2.one
	temp4.BackgroundTransparency = 1
	temp4.Image = "rbxassetid://133096250636992"
	temp4.Position = UDim2.new(0.75,-25,1,-15)
	temp4.Size = CacheArray[76]
	temp4.Parent = temp_Folder
end
ImageButton_Hover(temp4,"Open emitter source")

--temp11 = nil::ModuleScript?--Live_Emitter_Draft_Script
Connect(temp4.MouseButton1Click,function():()
	PlaySound("rbxassetid://103866342467024",2)
	local _Live_Assembler_Draft_Script = temp11::ModuleScript?
	if _Live_Assembler_Draft_Script then
		OpenScriptDocumentAsync(ScriptEditorService,_Live_Assembler_Draft_Script)
		return
	end
	local script = Instance.new("ModuleScript")
	script.Name = "Edit: Emitters".."_"..UserName
	script.Archivable = false
	script.Parent = game
	temp11=script::any
	Once(GetPropertyChangedSignal(script,"Parent"),function():()
		temp11=nil
	end)
	UpdateSourceAsync(ScriptEditorService,script,function():string
		return Emitters_Source
	end)
	OpenScriptDocumentAsync(ScriptEditorService,script)
end)
--[Children] {
Instance.new("UIAspectRatioConstraint",temp4)
--}
temp4 = Instance.new("ImageButton") do
	temp4.AnchorPoint = Vector2.yAxis
	temp4.BackgroundTransparency = 1
	temp4.Image = "rbxassetid://114795859731835"
	temp4.Position = UDim2.new(0.5,25,1,-15)
	temp4.Size = CacheArray[76]
	temp4.Parent = temp_Folder
end
ImageButton_Hover(temp4,"Save emitter changes")
--Save Emitter script
Connect(temp4.MouseButton1Click,function():()
	PlaySound("rbxassetid://103866342467024",2)
	local Live_Emitter_Draft_Script = temp11::ModuleScript?
	if not Live_Emitter_Draft_Script then
		local Window,Bar = CreateWindow("Emitters Save")
		Bar.ZIndex = ZIndex_Focus+1
		local Ok = CreateWarningWindow(Window,"No live changes detected!","rbxassetid://101266206703626")
		Once(Ok.MouseButton1Click,function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://134189051248016",2)
		task.delay(5,Destroy,Bar)
		return
	end
	local Code = GetEditorSource(ScriptEditorService,Live_Emitter_Draft_Script)
	Emitters_Source=Code

	local script = Instance.new("ModuleScript")
	UpdateSourceAsync(ScriptEditorService,script,function():string
		return Code
	end)
	local try,compiled = pcall(require,script)
	if try and type(compiled)=="table" then
		local __gc_Emitters = gc_Emitters
		Emitters_len-=#__gc_Emitters
		for i,v in __gc_Emitters do
			local big = Emitters_Lower[v]::string
			Emitters_Lower[v]=nil
			Emitters[big]=nil
		end
		local gc_Custom = {}::{string}--Lower
		local _i=0
		for i,v in compiled do
			if type(i)~="string" then warn("[PrePack]: Callback key is not a string") continue end
			i = string.sub(i,1,255)
			local _lower = string.lower(i)
			if Emitters_Lower[_lower] then warn("[PrePack]: Key already exists:",i) continue end
			if type(v)~="function" then warn("[PrePack]: Callback is not a function, skipping.") continue end
			Emitters_Lower[_lower]=i
			_i+=1
			gc_Custom[_i]=_lower
			Emitters[i]=v::Emitter_Func
		end
		Emitters_len+=_i
		gc_Emitters=gc_Custom
		local Window,Bar = CreateWindow("Emitters Save")
		Bar.ZIndex = ZIndex_Focus+1
		local Ok = CreateWarningWindow(Window,"Success!","rbxassetid://116737068396089")
		Once(Ok.MouseButton1Click,function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://118264684563077",1)
		task.delay(5,Destroy,Bar)
	else
		warn("[PrePack]: Failed to compile assembler script",compiled)
		local Window,Bar = CreateWindow("Emitters Save")
		Bar.ZIndex = ZIndex_Focus+1
		local Ok = CreateWarningWindow(Window,"Compilation failed!","rbxassetid://101266206703626")
		Once(Ok.MouseButton1Click,function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://134189051248016",2)
		task.delay(5,Destroy,Bar)
	end
	Destroy(script)
end)
--[Children] {
Instance.new("UIAspectRatioConstraint",temp4)
temp11 = Instance.new("ModuleScript")
UpdateSourceAsync(ScriptEditorService,temp11,function():string
	return Emitters_Source
end)
temp4,temp9=true,{}
if not SavedPrePackAPI then temp4,temp9=pcall(require,temp11) end
if temp4 and type(temp9)=="table" then
	local gc_Custom = {}::{string}--Lower
	local _i=0
	for i,v in temp9 do
		if type(i)~="string" then warn("[PrePack]: Callback key is not a string") continue end
		i = string.sub(i,1,255)
		local _lower = string.lower(i)
		if Emitters_Lower[_lower] then warn("[PrePack]: Key already exists:",i) continue end
		if type(v)~="function" then warn("[PrePack]: Callback is not a function, skipping.") continue end
		Emitters_Lower[_lower]=i
		_i+=1
		gc_Custom[_i]=_lower
		Emitters[i]=v::Emitter_Func
	end
	Emitters_len+=_i
	gc_Emitters=gc_Custom
else
	warn("[PrePack]: Failed to compile assembler script",temp9)
end

Destroy(temp11)




--}
--EmittersField
UDim2_new_0_3_1_i63 = Instance.new("TextBox") do
	UDim2_new_0_3_1_i63.AnchorPoint = Vector2_Half_Zero
	UDim2_new_0_3_1_i63.BackgroundColor3 = InputFieldBackground
	UDim2_new_0_3_1_i63.BorderColor3 = InputFieldBorder
	table.insert(Array_FieldBorder,UDim2_new_0_3_1_i63)
	table.insert(Array_InputField,UDim2_new_0_3_1_i63)
	UDim2_new_0_3_1_i63.ClipsDescendants = true
	UDim2_new_0_3_1_i63.ClearTextOnFocus = false
	UDim2_new_0_3_1_i63.FontFace = Font_
	UDim2_new_0_3_1_i63.Position = UDim2.new(0.625,0,0,75)
	UDim2_new_0_3_1_i63.Size = CacheArray[75]
	UDim2_new_0_3_1_i63.Text = "UTF-8"
	UDim2_new_0_3_1_i63.TextColor3 = BrightText
	table.insert(Array_BrightText,UDim2_new_0_3_1_i63)
	UDim2_new_0_3_1_i63.TextSize = 25
	UDim2_new_0_3_1_i63.TextTruncate = Enum.TextTruncate.SplitWord
	UDim2_new_0_3_1_i63.Parent = temp_Folder
end
Connect(UDim2_new_0_3_1_i63.Focused,function():()
	local EmittersField = UDim2_new_0_3_1_i63
	local ButtonColor = ButtonColor
	local Font_ = Font_
	local BrightText = BrightText

	local AbsolutePos = EmittersField.AbsolutePosition::Vector2
	local AbsoluteSize = EmittersField.AbsoluteSize::Vector2
	local size = CacheArray[51]

	local tab = {}::{[string]:TextButton}


	local Options = Instance.new("ScrollingFrame") do
		temp7=Options
		Options.Active = true
		Options.BackgroundTransparency = 1
		Options.ScrollBarImageTransparency = 1
		Options.Size = UDim2.fromOffset(AbsoluteSize.X,125)
		Options.Position = UDim2.fromOffset(AbsolutePos.X,AbsolutePos.Y+AbsoluteSize.Y)
		Options.ZIndex = 999
		Options.CanvasSize = UDim2.fromOffset(0,Emitters_len*25)
	end

	for n,v in FindBestGuess(string.lower(EmittersField.Text::string),Emitters_Lower,Emitters_len) do
		local Option = Instance.new("TextButton") do
			Option.BackgroundColor3 = ButtonColor
			Option.BorderSizePixel = 0
			Option.FontFace = Font_
			Option.Size = size
			Option.Position = UDim2.fromOffset(0,(n-1)*25)
			Option.TextColor3 = BrightText
			Option.Text = v
			Option.ClipsDescendants = true
			Option.TextSize = 20
		end
		Once(Option.MouseButton1Click,function():()
			local v = v
			Destroy(Options)
			Current_Emitter_Key=v
			EmittersField.Text = v
		end)
		tab[v]=Option
		Option.Parent = Options
	end
	temp6 = tab
	Options.Parent = Widget
	TrackDropdown(Options,EmittersField)
end)
Connect(UDim2_new_0_3_1_i63.FocusLost,function(enter:boolean):()
	local res = FindBestGuess(string.lower(UDim2_new_0_3_1_i63.Text::string),Emitters_Lower,Emitters_len)[1]::string
	UDim2_new_0_3_1_i63.Text = res
	Current_Emitter_Key=res
	if enter then
		Destroy(temp7::ScrollingFrame)
		return
	end
	task.delay(0.25,Destroy,temp7::ScrollingFrame)
end)
Connect(GetPropertyChangedSignal(UDim2_new_0_3_1_i63,"Text"),function():()
	if not IsFocused(UDim2_new_0_3_1_i63) then return end
	local text = UDim2_new_0_3_1_i63.Text::string
	if text=="" then return end
	local _text = string.lower(text)

	for i,v in FindBestGuess(_text,Emitters_Lower,Emitters_len) do
		do local propertyTarget = (temp6::{[string]:TextButton})[v::string]; propertyTarget.Position = UDim2.fromOffset(0,(i-1)*25) end
	end
end)
temp4 = Instance.new("ImageButton") do
	temp4.AnchorPoint = Vector2.one
	temp4.BackgroundTransparency = 1
	temp4.Image = "rbxassetid://133096250636992"
	temp4.Position = UDim2.new(1,-50,1,-15)
	temp4.Size = CacheArray[74]
	temp4.Parent = temp_Folder
end
ImageButton_Hover(temp4,"Open byte consumption source")

--temp9 is ByteConsumption live now
--Open byte consumption source
Connect(temp4.MouseButton1Click,function():()
	PlaySound("rbxassetid://103866342467024",2)
	local _Live_ByteConsumption_Draft_Script = temp9::ModuleScript?
	if _Live_ByteConsumption_Draft_Script then
		OpenScriptDocumentAsync(ScriptEditorService,_Live_ByteConsumption_Draft_Script)
		return
	end
	local script = Instance.new("ModuleScript")
	script.Name = "Edit: ByteConsumption".."_"..UserName
	script.Archivable = false
	script.Parent = game
	temp9=script::any
	Once(GetPropertyChangedSignal(script,"Parent"),function():()
		temp9=nil
	end)
	UpdateSourceAsync(ScriptEditorService,script,function():string
		return ByteConsumption_Source
	end)
	OpenScriptDocumentAsync(ScriptEditorService,script)
end)
--[Children] {
Instance.new("UIAspectRatioConstraint",temp4)
--}
temp4 = Instance.new("ImageButton") do
	temp4.AnchorPoint = Vector2.yAxis
	temp4.BackgroundTransparency = 1
	temp4.Image = "rbxassetid://114795859731835"
	temp4.Position = UDim2.new(0.75,25,1,-15)
	temp4.Size = CacheArray[74]
	temp4.Parent = temp_Folder
end
ImageButton_Hover(temp4,"Save byte consumption changes")
Connect(temp4.MouseButton1Click,function():()
	PlaySound("rbxassetid://103866342467024",2)
	local Live_ByteConsumption_Draft_Script = temp9::ModuleScript?
	if not Live_ByteConsumption_Draft_Script then
		local Window,Bar = CreateWindow("Byte Consumption Save")
		Bar.ZIndex = ZIndex_Focus+1
		local Ok = CreateWarningWindow(Window,"No live changes detected!","rbxassetid://101266206703626")
		Once(Ok.MouseButton1Click,function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://134189051248016",2)
		task.delay(5,Destroy,Bar)
		return
	end
	local Code = GetEditorSource(ScriptEditorService,Live_ByteConsumption_Draft_Script)
	ByteConsumption_Source=Code

	local script = Instance.new("ModuleScript")
	UpdateSourceAsync(ScriptEditorService,script,function():string
		return Code
	end)
	local try,compiled = pcall(require,script)
	if type(compiled)~="function" then
		Callback_OrderChange = IntegratedCallback_OrderChange
		Destroy(script)
		local Window,Bar = CreateWindow("Byte Consumption Save")
		Bar.ZIndex = ZIndex_Focus+1
		local Ok = CreateWarningWindow(Window,"Fallen back to integrated!","rbxassetid://101266206703626")
		Once(Ok.MouseButton1Click,function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://134189051248016",2)
		task.delay(5,Destroy,Bar)
		return
	end
	if try then
		Callback_OrderChange = compiled::typeof(IntegratedCallback_OrderChange)
		local Window,Bar = CreateWindow("Byte Consumption Save")
		Bar.ZIndex = ZIndex_Focus+1
		local Ok = CreateWarningWindow(Window,"Success!","rbxassetid://116737068396089")
		Once(Ok.MouseButton1Click,function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://118264684563077",1)
		task.delay(5,Destroy,Bar)
	else
		Callback_OrderChange = IntegratedCallback_OrderChange
		warn("[PrePack]: Failed to compile byte consumption script",compiled)
		local Window,Bar = CreateWindow("Byte Consumption Save")
		Bar.ZIndex = ZIndex_Focus+1
		local Ok = CreateWarningWindow(Window,"Compilation failed!","rbxassetid://101266206703626")
		Once(Ok.MouseButton1Click,function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://134189051248016",2)
		task.delay(5,Destroy,Bar)
	end
	Destroy(script)
end)
--[Children] {
Instance.new("UIAspectRatioConstraint",temp4)
--}
--}

temp11 = Instance.new("ModuleScript")
UpdateSourceAsync(ScriptEditorService,temp11,function():string
	return ByteConsumption_Source
end)
temp4,temp2 = pcall(require,temp11)
if temp4 and type(temp2)=="function" then
	Callback_OrderChange = temp2::typeof(IntegratedCallback_OrderChange)
else
	warn("[PrePack]: Failed to compile bytecode consumption script",temp2)
end

Destroy(temp11)

temp9=nil
temp11 = nil::ModuleScript?--Live_Emitter_Draft_Script
temp_Folder = Instance.new("Frame") do
	temp_Folder.BackgroundTransparency = 1
	temp_Folder.Position = UDim2.fromScale(0,0.7)
	temp_Folder.Size = UDim2.fromScale(1,0.3)
	temp_Folder.Parent = Settings_Tab
end
temp4 = Instance.new("Frame") do
	temp4.AnchorPoint = Vector2_Half
	temp4.BackgroundColor3 = BrightText
	table.insert(Array_ColorFrame,temp4)
	temp4.BorderSizePixel = 0
	temp4.Position = CacheArray[3]
	temp4.Size = UDim2_new_1_i50_0_3_OR_AUTOSAVE
	temp4.Parent = temp_Folder
end
--[Children] {
temp4 = Instance.new("TextLabel") do
	temp4.BackgroundTransparency = 1
	temp4.FontFace = Font_
	temp4.Size = CacheArray[69]
	temp4.Text = "Configurations"
	temp4.TextColor3 = BrightText
	table.insert(Array_BrightText,temp4)
	temp4.TextSize = 50
	temp4.TextTruncate = Enum.TextTruncate.SplitWord
	temp4.Parent = temp_Folder
end
temp4 = Instance.new("Frame") do
	temp4.AnchorPoint = Vector2_Half
	temp4.BackgroundColor3 = BrightText
	table.insert(Array_ColorFrame,temp4)
	temp4.BorderSizePixel = 0
	temp4.Position = UDim2.new(0.5,0,1,-3)
	temp4.Size = UDim2_new_1_i50_0_3_OR_AUTOSAVE
	temp4.Parent = temp_Folder
end


temp2 = Vector2.new(0,0.5) --Vector2_Zero_Half
temp4 = Instance.new("TextLabel") do
	temp4.AnchorPoint = temp2
	temp4.BackgroundTransparency = 1
	temp4.ClipsDescendants = true
	temp4.FontFace = Font_
	temp4.Position = UDim2.new(0,25,0.5,25)
	temp4.Size = UDim2.new(0.25,-85,0,50)
	temp4.Text = "Icons"
	temp4.TextColor3 = BrightText
	table.insert(Array_BrightText,temp4)
	temp4.TextSize = 50
	temp4.TextTruncate = Enum.TextTruncate.SplitWord
	temp4.TextXAlignment = Enum.TextXAlignment.Left
	temp4.Parent = temp_Folder
end

Icon_Button_Con.Parent = temp_Folder
temp4 = Instance.new("TextLabel") do
	temp4.AnchorPoint = temp2
	temp4.BackgroundTransparency = 1
	temp4.ClipsDescendants = true
	temp4.FontFace = Font_
	temp4.Position = UDim2.new(0.25,0,0.5,25)
	temp4.Size = UDim2.new(0.25,-60,0,50)
	temp4.Text = "Slider"
	temp4.TextColor3 = BrightText
	table.insert(Array_BrightText,temp4)
	temp4.TextSize = 50
	temp4.TextTruncate = Enum.TextTruncate.SplitWord
	temp4.TextXAlignment = Enum.TextXAlignment.Left
	temp4.Parent = temp_Folder
end
temp3.Parent = temp_Folder--Slider

--}
temp4 = Instance.new("TextLabel") do
	temp4.AnchorPoint = temp2
	temp4.BackgroundTransparency = 1
	temp4.ClipsDescendants = true
	temp4.FontFace = Font_
	temp4.Position = UDim2.new(0.75,0,0.5,25)
	temp4.Size = UDim2.new(0.25,-135,0,50)
	temp4.Text = "Save"
	temp4.TextColor3 = BrightText
	table.insert(Array_BrightText,temp4)
	temp4.TextSize = 50
	temp4.TextTruncate = Enum.TextTruncate.SplitWord
	temp4.TextXAlignment = Enum.TextXAlignment.Left
	temp4.Parent = temp_Folder
end

Mute_Con.Parent = temp_Folder
--AutoSave_Con
AutoSave_Con.Parent = temp_Folder

--AutoSave_Input

AutoSave_Input.Parent = temp_Folder

Connect(AutoSave_Input.FocusLost,function():()
	local num = math.clamp((tonumber(AutoSave_Input.Text::string) or 1)//1,1,256)
	AutoSaveTimeDelay = num
	AutoSave_Input.Text = tostring(num)
	if not UDim2_new_1_i50_0_3_OR_AUTOSAVE then return end
	task.cancel(SavingThread)
	SavingThread = task.delay(num*60,AutoSaveData)
end)
temp4 = Instance.new("TextLabel") do
	temp4.AnchorPoint = temp2
	temp4.BackgroundTransparency = 1
	temp4.ClipsDescendants = true
	temp4.FontFace = Font_
	temp4.Position = UDim2.new(0.5,0,0.5,25)
	temp4.Size = UDim2.new(0.25,-120,0,50)
	temp4.Text = "Volume"
	temp4.TextColor3 = BrightText
	table.insert(Array_BrightText,temp4)
	temp4.TextSize = 50
	temp4.TextTruncate = Enum.TextTruncate.SplitWord
	temp4.TextXAlignment = Enum.TextXAlignment.Left
	temp4.Parent = temp_Folder
end

SoundVolumeMult = buffer.readu8(PluginData,EntryPtr)/255
EntryPtr+=1

--Volume_Input
temp_Folder = Instance.new("TextBox",temp_Folder) do
	temp_Folder.AnchorPoint = CacheArray[4]
	temp_Folder.BackgroundColor3 = InputFieldBackground
	temp_Folder.BorderColor3 = InputFieldBorder
	table.insert(Array_FieldBorder,temp_Folder)
	table.insert(Array_InputField,temp_Folder)
	temp_Folder.ClearTextOnFocus = false
	temp_Folder.ClipsDescendants = true
	temp_Folder.Position = UDim2.new(0.75,-70,0.5,25)
	temp_Folder.Size = CacheArray[5]
	temp_Folder.Text = tostring(SoundVolumeMult)
	temp_Folder.TextColor3 = BrightText
	table.insert(Array_BrightText,temp_Folder)
	temp_Folder.TextSize = 20
end
Connect(temp_Folder.FocusLost,function():()
	local x = tonumber(temp_Folder.Text) or 1
	local Procentage = ((math.clamp(x,0,1)*255)//1)/255
	SoundVolumeMult=Procentage
	temp_Folder.Text = tostring(Procentage)
end)
--}

temp4 = CacheArray[11]
if coroutine.status(temp4)=="suspended" then
	task.cancel(temp4)
	CacheArray[11]=false
end


--{PreLast byte: Volume}[U8]
--{Last byte: bitpack AutoSave?Icons?Volume Enabled?}[U8]
temp4 = buffer.readu8(PluginData,EntryPtr)

--AutoSave_bool
UDim2_new_1_i50_0_3_OR_AUTOSAVE = bit32.btest(temp4,0b100)
if UDim2_new_1_i50_0_3_OR_AUTOSAVE then
	AutoSave_Con.Image = "rbxassetid://131950065573162"
else
	AutoSave_Con.Image = "rbxassetid://78966475852487"
end
Connect(AutoSave_Con.MouseButton1Click,function():()
	PlaySound("rbxassetid://103866342467024",2)
	local state = not UDim2_new_1_i50_0_3_OR_AUTOSAVE
	UDim2_new_1_i50_0_3_OR_AUTOSAVE=state
	if state then
		AutoSave_Con.Image = "rbxassetid://131950065573162"
		SavingThread = task.delay(AutoSaveTimeDelay*60,AutoSaveData)
		return
	end
	AutoSave_Con.Image = "rbxassetid://78966475852487"
	task.cancel(SavingThread)
end)

--Icons_Visible
temp5 = bit32.btest(temp4,0b10)--Icons
if temp5 then
	Icon_Button_Con.Image = "rbxassetid://131950065573162"
else--No icons
	Icon_Button_Con.Image = "rbxassetid://78966475852487"
	for i,v in Icons_List do
		v.Visible = false
	end
end
Connect(Icon_Button_Con.MouseButton1Click,function():()
	PlaySound("rbxassetid://103866342467024",2)
	local state = not temp5
	temp5=state
	if state then
		Icon_Button_Con.Image = "rbxassetid://131950065573162"
		for i,v in Icons_List do
			v.Visible = true
		end
		return
	end
	Icon_Button_Con.Image = "rbxassetid://78966475852487"
	for i,v in Icons_List do
		v.Visible = false
	end
end)

VolumeEnabled = bit32.btest(temp4,0b1)--Volume Enabled

if VolumeEnabled then--Volume Enabled
	Mute_Con.Image = "rbxassetid://131950065573162"
else--Not Volume Enabled
	Mute_Con.Image = "rbxassetid://78966475852487"
end
Connect(Mute_Con.MouseButton1Click,function():()
	PlaySound("rbxassetid://103866342467024",2)
	local state = not VolumeEnabled
	VolumeEnabled=state
	if state then
		Mute_Con.Image = "rbxassetid://131950065573162"
		return
	end
	Mute_Con.Image = "rbxassetid://78966475852487"
end)




--}




Main.Parent = ContentViewport
do
	local function ResizeEditor():()
		local visible = ContentViewport.AbsoluteWindowSize
		local width,height = math.max(700,visible.X),math.max(500,visible.Y)
		Main.Size = UDim2.fromOffset(width,height)
		ContentViewport.CanvasSize = Main.Size
		ContentViewport.CanvasPosition = Vector2.new(
			math.clamp(ContentViewport.CanvasPosition.X,0,math.max(0,width-visible.X)),
			math.clamp(ContentViewport.CanvasPosition.Y,0,math.max(0,height-visible.Y)))
	end
	Connect(ContentViewport:GetPropertyChangedSignal("AbsoluteWindowSize"),ResizeEditor)
	ResizeEditor()
end


local DeletedDeclarations:{[string]:{[string]:boolean}}=if SavedPrePackAPI then SavedPrePackAPI.Deleted else plugin:GetSetting("YS_PrePack_Deleted") or {DataTypes={},Assemblers={},Emitters={}}
local SavePluginData = function():()
	local Registered_BinaryLayout = Registered_BinaryLayout
	local Registered_CodeSaves = Registered_CodeSaves
	local DataTypes_Code_Source = DataTypes_Code_Source
	local Assemblers_Source = Assemblers_Source
	local Current_Assembler_Key = Current_Assembler_Key
	local Emitters_Source = Emitters_Source
	local Current_Emitter_Key = Current_Emitter_Key
	local ByteConsumption_Source = ByteConsumption_Source

	local len_Datatype_Source = #DataTypes_Code_Source
	local len_Assemblers_Source = #Assemblers_Source
	local len_Current_Assembler_Key = #Current_Assembler_Key
	local len_Emitters_Source = #Emitters_Source
	local len_Current_Emitter_Key = #Current_Emitter_Key
	local len_ByteConsumption_Source = #ByteConsumption_Source

	local len = 26+len_Datatype_Source+len_Assemblers_Source+len_Current_Assembler_Key+len_Emitters_Source+len_Current_Emitter_Key+len_ByteConsumption_Source

	local n_Code = 0
	for i,v in Registered_CodeSaves do
		n_Code+=1
		len += 5+#i+#v
	end
	local n_BinaryLayout = 0

	for i,v in Registered_BinaryLayout do
		n_BinaryLayout+=1
		len+=2+#i--Name + key count U8 tag
		for ii,Layout_buff in v do
			local a = buffer.readu8(Layout_buff,0)
			local Key = buffer.readstring(Layout_buff,1,a)

			local b = buffer.readu8(Layout_buff,a+1)
			local DataType = buffer.readstring(Layout_buff,a+2,b)

			local off = a + b + 2
			local DefaultValue = buffer.readstring(Layout_buff,off,buffer.len(Layout_buff)-off)

			len+=3+#Key+#DataType+#DefaultValue
		end
	end

	local buff = buffer.create(len)

	buffer.writeu32(buff,0,len_Datatype_Source)
	local EntryPtr = 4
	buffer.writestring(buff,EntryPtr,DataTypes_Code_Source)
	EntryPtr+=len_Datatype_Source

	buffer.writeu16(buff,EntryPtr,n_Code)
	EntryPtr+=2
	for i,v in Registered_CodeSaves do
		--Name
		local i_len = #i
		buffer.writeu8(buff,EntryPtr,i_len)
		EntryPtr+=1
		buffer.writestring(buff,EntryPtr,i)
		EntryPtr+=i_len
		--Source
		local v_len = #v
		buffer.writeu32(buff,EntryPtr,v_len)
		EntryPtr+=4
		buffer.writestring(buff,EntryPtr,v)
		EntryPtr+=v_len
	end
	buffer.writeu16(buff,EntryPtr,n_BinaryLayout)
	EntryPtr+=2

	for i,v in Registered_BinaryLayout do
		local i_len = #i
		buffer.writeu8(buff,EntryPtr,i_len)
		EntryPtr+=1
		buffer.writestring(buff,EntryPtr,i)
		EntryPtr+=i_len
		--COUNT OF THEM
		buffer.writeu8(buff,EntryPtr,#v)
		EntryPtr+=1

		for ii,Layout_buff in v do
			--Key
			local a = buffer.readu8(Layout_buff,0)
			buffer.writeu8(buff,EntryPtr,a)
			EntryPtr+=1
			local Key = buffer.readstring(Layout_buff,1,a)
			buffer.writestring(buff,EntryPtr,Key)
			EntryPtr+=a
			--DataType
			local b = buffer.readu8(Layout_buff,a+1)
			buffer.writeu8(buff,EntryPtr,b)
			EntryPtr+=1
			local DataType = buffer.readstring(Layout_buff,a+2,b)
			buffer.writestring(buff,EntryPtr,DataType)
			EntryPtr+=b
			--Default Value
			local off = a + b + 2
			local DefaultValue = buffer.readstring(Layout_buff,off,buffer.len(Layout_buff)-off)
			local DefaultValue_len = #DefaultValue
			buffer.writeu8(buff,EntryPtr,DefaultValue_len)
			EntryPtr+=1
			buffer.writestring(buff,EntryPtr,DefaultValue)
			EntryPtr+=DefaultValue_len
		end
	end

	buffer.writeu32(buff,EntryPtr,len_Assemblers_Source)
	EntryPtr+=4
	buffer.writestring(buff,EntryPtr,Assemblers_Source)
	EntryPtr+=len_Assemblers_Source

	buffer.writeu8(buff,EntryPtr,len_Current_Assembler_Key)
	EntryPtr+=1
	buffer.writestring(buff,EntryPtr,Current_Assembler_Key)
	EntryPtr+=len_Current_Assembler_Key

	buffer.writeu32(buff,EntryPtr,len_Emitters_Source)
	EntryPtr+=4
	buffer.writestring(buff,EntryPtr,Emitters_Source)
	EntryPtr+=len_Emitters_Source

	buffer.writeu8(buff,EntryPtr,len_Current_Emitter_Key)
	EntryPtr+=1
	buffer.writestring(buff,EntryPtr,Current_Emitter_Key)
	EntryPtr+=len_Current_Emitter_Key

	buffer.writeu32(buff,EntryPtr,len_ByteConsumption_Source)
	EntryPtr+=4
	buffer.writestring(buff,EntryPtr,ByteConsumption_Source)
	EntryPtr+=len_ByteConsumption_Source

	buffer.writeu8(buff,EntryPtr,(ScaleSlider_Procentage*255)//1)
	EntryPtr+=1
	buffer.writeu8(buff,EntryPtr,AutoSaveTimeDelay-1)
	EntryPtr+=1
	buffer.writeu8(buff,EntryPtr,(SoundVolumeMult*255)//1)
	EntryPtr+=1

	local pack = 0
	if VolumeEnabled then
		pack=1
	end
	if temp5 then
		pack = bit32.bor(pack,0b10)
	end
	if UDim2_new_1_i50_0_3_OR_AUTOSAVE then
		pack = bit32.bor(pack,0b100)
	end

	buffer.writeu8(buff,EntryPtr,pack)

	buff = CompressBuffer(EncodingService,buff,Enum.CompressionAlgorithm.Zstd)
	buff = Base64Encode(EncodingService,buff)
	plugin:SetSetting("YS_PrePack",buffer.readstring(buff,0,buffer.len(buff)))
	plugin:SetSetting("YS_PrePack_API",{Version=1,Deleted=DeletedDeclarations})
end



--Source-based API. Package mutations are validated before touching live registries.
do
	(function():()
		type Source=string|LuaSourceContainer
		type Field={Key:string,DataType:string,DefaultValue:string?}
		type DeclarationLayout={Field}
		local sections:{string}={"DataTypes","Assemblers","Emitters"}
		local registries:{[string]:{[string]:any}}={DataTypes=Datatypes_Func_List,Assemblers=Assemblers,Emitters=Emitters}
		local aliases:{[string]:{[string]:string}}={DataTypes=Datatypes_Lower_All,Assemblers=Assemblers_Lower,Emitters=Emitters_Lower}
		local customList=function(section:string):{string}
			return if section=="DataTypes" then gc_Custom_Datatypes_Inserted elseif section=="Assemblers" then gc_Assemblers else gc_Emitters
		end
		local sourceKeys:{[string]:string}={DataTypes="DataTypesSource",Assemblers="AssemblersSource",Emitters="Emitters"}
		local managed:{[string]:{[string]:boolean}}={DataTypes={},Assemblers={},Emitters={}}
		local builtins:{[string]:{[string]:any}}={DataTypes={},Assemblers={},Emitters={}}
		local builtinBytes:{[string]:string}={}
		local builtinHints:{[string]:string}={}
		for _,section:string in sections do
			for name:string,value:any in registries[section] do
				if table.find(customList(section),string.lower(name)) then managed[section][name]=true
				else builtins[section][name]=value end
			end
		end
		for name:string in builtins.DataTypes do builtinBytes[name]=ByteConsumption_LabelText[name];builtinHints[name]=BinaryLayout_LabelText[name] end
		local names=function(registry:{[string]:any}):{string}
			local out:{string}={};for name:string in registry do out[#out+1]=name end;table.sort(out);return out
		end
		local keyOf=function(registry:{[string]:any},name:string):string?
			local lower:string=string.lower(name)
			for key:string in registry do if string.lower(key)==lower then return key end end
			return nil
		end
		local validName=function(name:string):()
			assert(type(name)=="string" and #name>0 and #name<=255,"Names must contain 1-255 bytes")
		end
		local text=function(source:Source):string
			return if typeof(source)=="Instance" then GetEditorSource(ScriptEditorService,source::LuaSourceContainer) else source::string
		end
		local compileSource=function(source:string):any
			local module:ModuleScript=Instance.new("ModuleScript")
			local ok:boolean,value:any=pcall(function():any
				UpdateSourceAsync(ScriptEditorService,module,function():string return source end)
				return (require::any)(module)
			end)
			Destroy(module)
			assert(ok,value)
			return value
		end
		local getSource=function(section:string):string
			if section=="DataTypes" then return DataTypes_Code_Source end
			if section=="Assemblers" then return Assemblers_Source end
			if section=="Emitters" then return Emitters_Source end
			assert(section=="ByteConsumption","Unknown source section")
			return ByteConsumption_Source
		end
		local assignSource=function(section:string,source:string):()
			if section=="DataTypes" then DataTypes_Code_Source=source
			elseif section=="Assemblers" then Assemblers_Source=source
			elseif section=="Emitters" then Emitters_Source=source
			else ByteConsumption_Source=source end
		end
		local mergeSource=function(previous:string,source:string,accepted:{[string]:string}):string
			if previous==source then return previous end
			local keys:{string}={}
			for lower:string,key:string in accepted do keys[#keys+1]="["..string.format("%q",lower).."]="..string.format("%q",key) end
			return "local out=(function()\n"..previous.."\nend)() local accepted={"..table.concat(keys,",").."} for k,v in (function()\n"..source.."\nend)() do local key=accepted[string.lower(k)] if key then out[key]=v end end return out"
		end
		local changeCount=function(section:string,delta:number):()
			if section=="DataTypes" then Datatypes__len+=delta elseif section=="Assemblers" then Assemblers_len+=delta else Emitters_len+=delta end
		end
		local validateEntries=function(section:string,values:any):()
			assert(type(values)=="table",section.." source must return a table")
			local seen:{[string]:boolean}={}
			for name:string,value:any in values do
				validName(name);local lower:string=string.lower(name)
				assert(not seen[lower],"Duplicate case-insensitive name: "..name);seen[lower]=true
				if section=="DataTypes" then assert(type(value)=="table" and type(value[1])=="function","Datatype must be {callback,byteHint?,layoutHint?}")
				else assert(type(value)=="function",section.." entry must be a function") end
			end
		end
		local deleteDeclaration=function(section:string,name:string,persist:boolean?):boolean
			local lower:string=string.lower(name);local key:string?=aliases[section][lower]
			if not key then return false end
			registries[section][key]=nil;aliases[section][lower]=nil;managed[section][key]=nil
			local list:{string}=customList(section)
			local index:number?=table.find(list,lower)
			if index then table.remove(list,index) end
			if section=="DataTypes" then ByteConsumption_LabelText[key]=nil;BinaryLayout_LabelText[key]=nil end
			changeCount(section,-1)
			if persist~=false then
				DeletedDeclarations[section][key]=true
				assignSource(section,"local out=(function()\n"..getSource(section).."\nend)() for k in out do if string.lower(k)=="..string.format("%q",lower).." then out[k]=nil end end return out")
			end
			if section=="Assemblers" and Current_Assembler_Key==key then Current_Assembler_Key="" end
			if section=="Emitters" and Current_Emitter_Key==key then Current_Emitter_Key="" end
			return true
		end
		local putEntries=function(section:string,values:{[string]:any},skip:boolean):{[string]:string}
			local accepted:{[string]:string}={}
			for name:string,value:any in values do
				local lower:string=string.lower(name);local key:string=aliases[section][lower] or name
				if skip and registries[section][key]~=nil then continue end
				if not aliases[section][lower] then changeCount(section,1) end
				local list:{string}=customList(section)
				if not builtins[section][key] and not table.find(list,lower) then list[#list+1]=lower end
				aliases[section][lower]=key;managed[section][key]=true;DeletedDeclarations[section][key]=nil
				accepted[lower]=key
				if section=="DataTypes" then
					registries[section][key]=value[1]
					ByteConsumption_LabelText[key]=tostring(value[2] or "?");BinaryLayout_LabelText[key]=tostring(value[3] or "?")
				else registries[section][key]=value end
			end
			return accepted
		end
		local encodeLayout=function(fields:DeclarationLayout):Layout
			assert(#fields<=255,"Layout exceeds 255 fields")
			local layout:Layout={}
			for i:number,field:Field in fields do
				validName(field.Key);validName(field.DataType)
				local default:string=field.DefaultValue or ""
				assert(type(default)=="string" and #default<=255,"DefaultValue must be a string of at most 255 bytes")
				local a:number=#field.Key;local b:number=#field.DataType
				local out:buffer=buffer.create(2+a+b+#default)
				buffer.writeu8(out,0,a);buffer.writestring(out,1,field.Key)
				buffer.writeu8(out,a+1,b);buffer.writestring(out,a+2,field.DataType);buffer.writestring(out,a+b+2,default)
				layout[i]=out
			end
			return layout
		end
		local getLayout=function(name:string):DeclarationLayout?
			local key:string?=keyOf(Registered_BinaryLayout,name)
			if not key then return nil end
			local out:DeclarationLayout={}
			for i:number,b:buffer in Registered_BinaryLayout[key] do
				local a:number=buffer.readu8(b,0);local t:number=buffer.readu8(b,a+1);local offset:number=a+t+2
				out[i]={Key=buffer.readstring(b,1,a),DataType=buffer.readstring(b,a+2,t),DefaultValue=buffer.readstring(b,offset,buffer.len(b)-offset)}
			end
			return out
		end
		local exportPackage=function():{[string]:any}
			local layouts:{[string]:DeclarationLayout}={}
			for name:string in Registered_BinaryLayout do layouts[name]=getLayout(name)::DeclarationLayout end
			local deleted:{[string]:{[string]:boolean}}={}
			for _,section:string in sections do deleted[section]=table.clone(DeletedDeclarations[section]) end
			return {Code=table.clone(Registered_CodeSaves),BinaryLayout=layouts,DataTypesSource=DataTypes_Code_Source,AssemblersSource=Assemblers_Source,Assembler_Key=Current_Assembler_Key,Emitters=Emitters_Source,Emitter_Key=Current_Emitter_Key,ByteConsumption_Source=ByteConsumption_Source,Deleted=deleted,Slider=ScaleSlider_Procentage,AutoSaveDelay=AutoSaveTimeDelay-1,AUTOSAVE=UDim2_new_1_i50_0_3_OR_AUTOSAVE,SoundVolume=SoundVolumeMult,VolumeEnabled=VolumeEnabled,Icons=temp5}
		end
		local load=function(input:Source|{[string]:any},skipConflicts:boolean?):()
			local package:{[string]:any}
			if typeof(input)=="Instance" then package=compileSource(text(input::LuaSourceContainer))
			elseif type(input)=="string" then
				local ok:boolean,value:any=pcall(JSONDecode,HttpService,input)
				package=if ok then value else compileSource(input)
			else package=input::{[string]:any} end
			assert(type(package)=="table","Package must be a table")
			local skip:boolean=skipConflicts~=false
			local codeSources:{[string]:string}={};local codeValues:{[string]:{any}}={}
			local layouts:{[string]:Layout}={};local sources:{[string]:string}={};local entries:{[string]:{[string]:any}}={}
			local consumption:any=nil
			for name:string,source:Source in package.Code or {} do
				validName(name);local key:string=keyOf(Registered_CodeSaves,name) or name
				if skip and Registered_CodeSaves[key]~=nil then continue end
				assert(codeSources[string.lower(key)]==nil,"Duplicate case-insensitive code name")
				local value:any=compileSource(text(source));assert(type(value)=="table","Code must return a data table")
				codeSources[string.lower(key)]=text(source);codeValues[key]=value
			end
			for name:string,fields:DeclarationLayout in package.BinaryLayout or {} do
				validName(name);local key:string=keyOf(Registered_BinaryLayout,name) or name
				if skip and Registered_BinaryLayout[key]~=nil then continue end
				assert(not keyOf(layouts,key),"Duplicate case-insensitive layout name")
				layouts[key]=encodeLayout(fields)
			end
			for _,section:string in sections do
				local value:Source?=package[sourceKeys[section]]
				if value then sources[section]=text(value);entries[section]=compileSource(sources[section]);validateEntries(section,entries[section]) end
			end
			if package.ByteConsumption_Source then
				sources.ByteConsumption=text(package.ByteConsumption_Source);consumption=compileSource(sources.ByteConsumption)
				assert(type(consumption)=="function","ByteConsumption source must return a function")
			end
			--All source compilation and field validation is complete before committing.
			for key:string,value:{any} in codeValues do
				local source:string=codeSources[string.lower(key)]
				if Registered_CodeSaves[key] then Registered_CodeSaves[key]=source;CodeSave_compiled[key]=value
				else RegisterCodeSave(key,source,value) end
			end
			for key:string,layout:Layout in layouts do
				if Registered_BinaryLayout[key] then
					local existing:Layout=Registered_BinaryLayout[key];table.clear(existing)
					for i:number,value:buffer in layout do existing[i]=value end
				else RegisterBinaryLayout(key,layout) end
			end
			for _,section:string in sections do
				if sources[section] then
					local accepted:{[string]:string}=putEntries(section,entries[section],skip)
					if next(accepted) then assignSource(section,mergeSource(getSource(section),sources[section],accepted)) end
				end
			end
			if consumption then Callback_OrderChange=consumption;ByteConsumption_Source=sources.ByteConsumption end
			if package.Assembler_Key then Current_Assembler_Key=package.Assembler_Key end
			if package.Emitter_Key then Current_Emitter_Key=package.Emitter_Key end
			if package.Deleted then
				for _,section:string in sections do
					for name:string in package.Deleted[section] or {} do
						local key:string=aliases[section][string.lower(name)] or name
						deleteDeclaration(section,key);DeletedDeclarations[section][key]=true
					end
				end
			end
		end
		local setSource=function(section:string,input:Source):()
			local source:string=text(input);local value:any=compileSource(source)
			if section=="ByteConsumption" then assert(type(value)=="function");Callback_OrderChange=value;ByteConsumption_Source=source;return end
			assert(registries[section],"Unknown source section");validateEntries(section,value)
			local assembler:string=Current_Assembler_Key;local emitter:string=Current_Emitter_Key
			local previous:{[string]:boolean}=table.clone(managed[section])
			for _,lower:string in customList(section) do local key=aliases[section][lower];if key then previous[key]=true end end
			for _,key:string in names(previous) do
				deleteDeclaration(section,key,false)
				if builtins[section][key] and not DeletedDeclarations[section][key] then
					registries[section][key]=builtins[section][key];aliases[section][string.lower(key)]=key;changeCount(section,1)
					if section=="DataTypes" then ByteConsumption_LabelText[key]=builtinBytes[key];BinaryLayout_LabelText[key]=builtinHints[key] end
				end
			end
			putEntries(section,value,false);assignSource(section,source)
			if Assemblers[assembler] then Current_Assembler_Key=assembler end
			if Emitters[emitter] then Current_Emitter_Key=emitter end
		end
		local singleSource=function(name:string,source:Source):string
			validName(name)
			return "local value=(function()\n"..text(source).."\nend)() return {["..string.format("%q",name).."]=value}"
		end
		local deleteCode=function(name:string):boolean
			local key:string?=keyOf(Registered_CodeSaves,name);if not key then return false end
			Registered_CodeSaves[key]=nil;CodeSave_compiled[key]=nil
			local lower:string=string.lower(key);local button=CodeSave_ForSearch[lower]
			if button then Destroy(button) end
			CodeSave_ForSearch[lower]=nil;Stack_CodeSave-=1;List.CanvasSize=UDim2.fromOffset(0,Stack_CodeSave*30)
			if CodeSave_liveEdits[key] then Destroy(CodeSave_liveEdits[key]);CodeSave_liveEdits[key]=nil end
			if Selected_Color_Key==key then Selected_Color_Key=nil;Selected_Color_Window=nil;Actions_SavedCode.Text="" end
			return true
		end
		local deleteLayout=function(name:string):boolean
			local key:string?=keyOf(Registered_BinaryLayout,name);if not key then return false end
			Registered_BinaryLayout[key]=nil
			local lower:string=string.lower(key);local button=BinaryLayout_ForSearch[lower]
			if button then Destroy(button) end
			BinaryLayout_ForSearch[lower]=nil;Stack_BinaryLayout-=1;List_1.CanvasSize=UDim2.fromOffset(0,Stack_BinaryLayout*30)
			if Selected_Color_Key_BinaryLayout==key then
				Selected_Color_Key_BinaryLayout=nil;Selected_Color_Window_BinaryLayout=nil;Actions_BanaryLayout.Text=""
				for _,field in LiveBinaryFields do Destroy(field) end
				table.clear(LiveBinaryFields);table.clear(IndexChangedSignal);table.clear(ByteConsumptionFields)
				SelectedBinaryField_Index=nil;SelectedBinaryField_Window=nil;Stack_LayoutFields=0;KeyCount.Text="0";List_2.CanvasSize=CacheArray[6]
			end
			return true
		end
		local API={
			Load=load;Merge=load;Save=SavePluginData;Export=exportPackage;
			ExportJSON=function():string return HttpService:JSONEncode(exportPackage()) end;
			GetSource=getSource;SetSource=setSource;UpdateSource=setSource;
			GetCode=function(name:string):string? local key=keyOf(Registered_CodeSaves,name);return if key then Registered_CodeSaves[key] else nil end;
			GetCodeData=function(name:string):{any}? local key=keyOf(CodeSave_compiled,name);return if key then CodeSave_compiled[key] else nil end;
			GetLayout=getLayout;
			GetDataType=function(name:string):(DataType_Function_Callback?,string?,string?) local key=Datatypes_Lower_All[string.lower(name)];if not key then return nil,nil,nil end;return Datatypes_Func_List[key],ByteConsumption_LabelText[key],BinaryLayout_LabelText[key] end;
			GetAssembler=function(name:string):Assembler_Func? local key=Assemblers_Lower[string.lower(name)];return if key then Assemblers[key] else nil end;
			GetEmitter=function(name:string):Emitter_Func? local key=Emitters_Lower[string.lower(name)];return if key then Emitters[key] else nil end;
			ListCodes=function():{string} return names(Registered_CodeSaves) end;
			ListLayouts=function():{string} return names(Registered_BinaryLayout) end;
			ListDataTypes=function():{string} return names(Datatypes_Func_List) end;
			ListAssemblers=function():{string} return names(Assemblers) end;
			ListEmitters=function():{string} return names(Emitters) end;
			DeleteCode=deleteCode;DeleteLayout=deleteLayout;
			DeleteDataType=function(name:string):boolean return deleteDeclaration("DataTypes",name) end;
			DeleteAssembler=function(name:string):boolean return deleteDeclaration("Assemblers",name) end;
			DeleteEmitter=function(name:string):boolean return deleteDeclaration("Emitters",name) end;
			RegisterCode=function(name:string,source:Source,skip:boolean?):() load({Code={[name]=source}},skip) end;
			RegisterLayout=function(name:string,fields:DeclarationLayout,skip:boolean?):() load({BinaryLayout={[name]=fields}},skip) end;
			UpdateCode=function(name:string,source:Source):() load({Code={[name]=source}},false) end;
			UpdateLayout=function(name:string,fields:DeclarationLayout):() load({BinaryLayout={[name]=fields}},false) end;
			RegisterDataTypes=function(source:Source,skip:boolean?):() load({DataTypesSource=source},skip) end;
			RegisterAssemblers=function(source:Source,skip:boolean?):() load({AssemblersSource=source},skip) end;
			RegisterEmitters=function(source:Source,skip:boolean?):() load({Emitters=source},skip) end;
			RegisterDataType=function(name:string,source:Source,skip:boolean?):() load({DataTypesSource=singleSource(name,source)},skip) end;
			RegisterAssembler=function(name:string,source:Source,skip:boolean?):() load({AssemblersSource=singleSource(name,source)},skip) end;
			RegisterEmitter=function(name:string,source:Source,skip:boolean?):() load({Emitters=singleSource(name,source)},skip) end;
			UpdateDataType=function(name:string,source:Source):() load({DataTypesSource=singleSource(name,source)},false) end;
			UpdateAssembler=function(name:string,source:Source):() load({AssemblersSource=singleSource(name,source)},false) end;
			UpdateEmitter=function(name:string,source:Source):() load({Emitters=singleSource(name,source)},false) end;
			SetAssembler=function(name:string):() local key=Assemblers_Lower[string.lower(name)];assert(key,"Assembler not found");Current_Assembler_Key=key end;
			SetEmitter=function(name:string):() local key=Emitters_Lower[string.lower(name)];assert(key,"Emitter not found");Current_Emitter_Key=key end;
			GetSelection=function():(string,string) return Current_Assembler_Key,Current_Emitter_Key end;
			Compile=function(data:{any}|string,layout:Layout|string,assembler:string?):(buffer,number)
				local values:{any}?
				if type(data)=="string" then local name=keyOf(CodeSave_compiled,data);values=if name then CodeSave_compiled[name] else nil else values=data end
				local fields:Layout?
				if type(layout)=="string" then local name=keyOf(Registered_BinaryLayout,layout);fields=if name then Registered_BinaryLayout[name] else nil else fields=layout end
				local key:string?=Assemblers_Lower[string.lower(assembler or Current_Assembler_Key)]
				assert(values,"Code not found");assert(fields,"Layout not found");assert(key,"Assembler not found")
				return Assemblers[key](values,fields,Datatypes_Func_List)
			end;
			Emit=function(data:buffer,length:number,emitter:string?):string
				local key:string?=Emitters_Lower[string.lower(emitter or Current_Emitter_Key)];assert(key,"Emitter not found")
				return Emitters[key](data,length)
			end;
		}
		--API saves replay sources once after the built-in registries are initialized.
		local deleted:{[string]:{[string]:boolean}}={}
		for _,section:string in sections do deleted[section]=table.clone(DeletedDeclarations[section]) end
		if SavedPrePackAPI then load({DataTypesSource=DataTypes_Code_Source,AssemblersSource=Assemblers_Source,Emitters=Emitters_Source},false) end
		for _,section:string in sections do
			for name:string in deleted[section] do deleteDeclaration(section,name,false);DeletedDeclarations[section][name]=true end
		end
		_G.PrePack=API
		Once(plugin.Unloading,function():() if _G.PrePack==API then _G.PrePack=nil end end)
	end)()
end

AutoSaveData = function():()
	SavePluginData()
	SavingThread = task.delay(AutoSaveTimeDelay*60,AutoSaveData)
end

if UDim2_new_1_i50_0_3_OR_AUTOSAVE then
	SavingThread = task.delay(AutoSaveTimeDelay*60,AutoSaveData)
end
Once(plugin.Unloading,function():()
	Disconnect(ThemeChanged_Connection)
	if UDim2_new_1_i50_0_3_OR_AUTOSAVE then
		task.cancel(SavingThread)
	end
	--save logic
	SavePluginData()

	local Export_Script = Export_Script
	if Export_Script then
		Destroy(Export_Script)
	end
	local Compiler_Output = Compiler_Output
	if Compiler_Output then
		Destroy(Compiler_Output)
	end
	local Live_Assembler = temp8::ModuleScript?
	if Live_Assembler then
		Destroy(Live_Assembler)
	end
	local Live_ByteConsumption = temp9::ModuleScript?
	if Live_ByteConsumption then
		Destroy(Live_ByteConsumption)
	end
	local Live_Emitter = temp11::ModuleScript?
	if Live_Emitter then
		Destroy(Live_Emitter)
	end
	local Live_Datatype_Draft_Script = ExportImport_Button_Hover::ModuleScript?
	if Live_Datatype_Draft_Script then
		Destroy(Live_Datatype_Draft_Script)
	end

	for i,v in CodeSave_liveEdits do
		Destroy(v)
	end
	--TODO cap keys in datatypes + assemblers at 255 chars
end)
Disconnect(ScriptFailLoad_Connection)