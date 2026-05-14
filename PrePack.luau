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
--#include <stdraw.luau>
local SetProperty:(ins:Instance,prop:string,val:any)->()
local GetProperty:(ins:Instance,prop:string)->any

local GetService:(DataModel:DataModel,service:string)->Instance
xpcall(function():()
	(game::any)[nil]=nil
end,function():()
	SetProperty = debug.info(2,"f")::typeof(SetProperty)
end)
xpcall(function():()
	return (game::any)[nil]
end,function():()
	GetProperty = debug.info(2,"f")::typeof(GetProperty)
end)
GetService = GetProperty(game,"GetService")::typeof(GetService)
--\include


local temp = GetService(game,"RunService")::RunService
if temp:IsRunning() then return end
local PreRender = GetProperty(temp,"PreRender")::RBXScriptSignal
local EncodingService = GetService(game,"EncodingService")::EncodingService
local HttpService = GetService(game,"HttpService")::HttpService
local Selection = GetService(game,"Selection")::Selection
local StudioService = GetService(game,"StudioService")::StudioService

local Selection__Set = GetProperty(Selection,"Set")::(Selection,{Instance})->()

local CompressBuffer = GetProperty(EncodingService,"CompressBuffer")::(EncodingService,input: buffer, algorithm: Enum.CompressionAlgorithm, compressionLevel: number?)->buffer
local DecompressBuffer = GetProperty(EncodingService,"DecompressBuffer")::(EncodingService,input: buffer, algorithm: Enum.CompressionAlgorithm)->buffer
local Base64Decode = GetProperty(EncodingService,"Base64Decode")::(EncodingService,input: buffer)->buffer
local Base64Encode = GetProperty(EncodingService,"Base64Encode")::(EncodingService,input: buffer)->buffer

local JSONDecode = GetProperty(HttpService,"JSONDecode")::(HttpService,input:string)->any
local JSONEncode = GetProperty(HttpService,"JSONEncode")::(HttpService,input:any)->string

local PromptSaveSelectionAsync = GetProperty(plugin,"PromptSaveSelectionAsync")::(Plugin,suggestedFileName:string)->boolean
local PromptImportFileAsync = GetProperty(StudioService,"PromptImportFileAsync")::(StudioService,fileTypeFilter:{string}?)->File?




local GetVector2:(Vector2,"X"|"Y")->number
xpcall(function():()
	return (Vector2.zero::any)[nil]
end,function():()
	GetVector2 = debug.info(2,"f")::typeof(GetVector2)
end)
local GetPropertyChangedSignal = GetProperty(game,"GetPropertyChangedSignal")::(ins:Instance,property: string)->RBXScriptSignal

local ScriptEditorService = GetService(game,"ScriptEditorService")::ScriptEditorService
local UpdateSourceAsync = GetProperty(ScriptEditorService,"UpdateSourceAsync")::(ScriptEditorService,script:LuaSourceContainer,callback:(source:string?)->string)->()
local Destroy = GetProperty(game,"Destroy")::(Instance)->()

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
	local func = GetProperty(file,"GetBinaryContents")::(File)->string
	CacheArray[10] = func
	return func(file)
end;
CacheArray[12] = GetProperty(ScriptEditorService,"FindScriptDocument")::(ScriptEditorService,script:LuaSourceContainer)->ScriptDocument
CacheArray[13] = function(documet:ScriptDocument,cursorLine:number, cursorCharacter:number, anchorLine:number?, anchorCharacter:number?):()
	local func = GetProperty(documet,"ForceSetSelectionAsync")::(documet:ScriptDocument,cursorLine:number, cursorCharacter:number, anchorLine:number?, anchorCharacter:number?)->()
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

local StudioSettings = GetProperty((settings::any)(),"Studio")::Instance
temp = GetProperty(StudioSettings,"ThemeChanged")::RBXScriptSignal

local Connect = temp.Connect::(signal:RBXScriptSignal,func:any)->RBXScriptConnection
local Once = temp.Once::(signal:RBXScriptSignal,func:any)->RBXScriptConnection

--Color3_Green_Enter
--Color3_Green_Click
--local null_function = function():()end




local Widget = plugin:CreateDockWidgetPluginGuiAsync("PrePack_YS",DockWidgetPluginGuiInfo.new(
	Enum.InitialDockState.Float,false,false,450,450,450,450
	))
SetProperty(Widget,"ZIndexBehavior",Enum.ZIndexBehavior.Sibling)


CacheArray[11] = task.delay(15,function():()
	warn("[PrePack]: Has been yielding for 15+ seconds, possible infinite yield in one of the custom modules. Would you like to reset data?")
	local OutlineColor = Color3.new(0.275,0.498,0.698)
	local SequenceColor_Cache = ColorSequence.new(Color3.new(0.847,0.91,0.984),Color3.new(0.616,0.788,0.957))

	local ErrorFrame = Instance.new("Frame") do
		SetProperty(ErrorFrame,"BackgroundColor3",Color3_White)
		SetProperty(ErrorFrame,"BorderSizePixel",0)
		SetProperty(ErrorFrame,"Size",CacheArray[7])
	end
	--[Children] {
	local ErrorImage = Instance.new("ImageLabel") do
		SetProperty(ErrorImage,"AnchorPoint",Vector2_Half)
		SetProperty(ErrorImage,"BackgroundTransparency",1)
		SetProperty(ErrorImage,"Image","rbxassetid://101266206703626")
		SetProperty(ErrorImage,"Position",CacheArray[9])
		SetProperty(ErrorImage,"Size",CacheArray[9])
		SetProperty(ErrorImage,"ZIndex",2)
		SetProperty(ErrorImage,"Parent",ErrorFrame)
	end
	Instance.new("UIAspectRatioConstraint",ErrorImage)
	local ResetButton = Instance.new("TextButton") do
		SetProperty(ResetButton,"AnchorPoint",Vector2.new(0.5,1))
		SetProperty(ResetButton,"BackgroundColor3",Color3_White)
		SetProperty(ResetButton,"BorderSizePixel",0)
		SetProperty(ResetButton,"FontFace",Font_)
		SetProperty(ResetButton,"Position",UDim2.new(0.5,0,1,-10))
		SetProperty(ResetButton,"Size",UDim2.fromScale(0.2,0.2))
		SetProperty(ResetButton,"Text","Reset")
		SetProperty(ResetButton,"TextColor3",OutlineColor)
		SetProperty(ResetButton,"TextScaled",true)
		SetProperty(ResetButton,"ZIndex",2)
		SetProperty(ResetButton,"Parent",ErrorFrame)
	end
	--[Children] {
	local UIGradient = Instance.new("UIGradient") do
		SetProperty(UIGradient,"Color",SequenceColor_Cache)
		SetProperty(UIGradient,"Rotation",-90)
		SetProperty(UIGradient,"Parent",ResetButton)
	end
	local UICorner = Instance.new("UICorner") do
		SetProperty(UICorner,"CornerRadius",UDim.new(0.2,0))
		SetProperty(UICorner,"Parent",ResetButton)
	end
	local UIStroke = Instance.new("UIStroke") do
		SetProperty(UIStroke,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(UIStroke,"Color",OutlineColor)
		SetProperty(UIStroke,"Thickness",5)
		SetProperty(UIStroke,"Parent",ResetButton)
	end
	--}
	local UIGradient_1 = Instance.new("UIGradient") do
		SetProperty(UIGradient_1,"Color",SequenceColor_Cache)
		SetProperty(UIGradient_1,"Rotation",90)
		SetProperty(UIGradient_1,"Parent",ErrorFrame)
	end
	local TextLabel = Instance.new("TextLabel") do
		SetProperty(TextLabel,"AnchorPoint",Vector2_Half_Zero)
		SetProperty(TextLabel,"BackgroundTransparency",1)
		SetProperty(TextLabel,"FontFace",Font_)
		SetProperty(TextLabel,"Position",UDim2.new(0.5,0,0,15))
		SetProperty(TextLabel,"Size",UDim2.fromScale(1,0.2))
		SetProperty(TextLabel,"Text","Would you like to reset data?")
		SetProperty(TextLabel,"TextColor3",OutlineColor)
		SetProperty(TextLabel,"TextScaled",true)
		SetProperty(TextLabel,"ZIndex",2)
		SetProperty(TextLabel,"Parent",ErrorFrame)
	end
	--}
	local CancelButton = Instance.new("ImageButton") do
		SetProperty(CancelButton,"AnchorPoint",Vector2.xAxis)
		SetProperty(CancelButton,"BackgroundTransparency",1)
		SetProperty(CancelButton,"Position",UDim2.fromScale(1,0))
		SetProperty(CancelButton,"Size",CacheArray[5])
		SetProperty(CancelButton,"Image","rbxassetid://90311334043956")
		SetProperty(CancelButton,"ZIndex",2)
		SetProperty(CancelButton,"Parent",ErrorFrame)
	end
	Once(GetProperty(CancelButton,"MouseButton1Click"),function():()
		Destroy(ErrorFrame)
	end)

	Once(GetProperty(ResetButton,"MouseButton1Click"),function():()
		Destroy(ErrorFrame)
		local x = Instance.new("ImageLabel") do
			SetProperty(x,"Size",CacheArray[7])
			SetProperty(x,"Image","rbxassetid://90311334043956")
			SetProperty(x,"BackgroundTransparency",1)
			SetProperty(x,"ZIndex",-11)
			SetProperty(x,"Parent",Widget)
		end
		plugin:SetSetting("YS_PrePack",nil)
		warn("[PrePack]: Restart required.")
	end)

	SetProperty(ErrorFrame,"Parent",Widget)
end)



local UserName:string|number = StudioService:GetUserId()::number

if UserName==0 then UserName="Unknown" else
	local Players = GetService(game,"Players")::Players
	local GetNameFromUserIdAsync = GetProperty(Players,"GetNameFromUserIdAsync")::(userId:number)->string
	local try,ret = (pcall::any)(GetNameFromUserIdAsync,Players,UserName::number)
	if not try then UserName="Failed to load" else UserName=ret end
end


do
	local PluginButton = plugin:CreateToolbar("PrePack"):CreateButton("PrePack_Open_YS","Open UI","rbxassetid://74005333806908","PrePack")
	SetProperty(PluginButton,"ClickableWhenViewportHidden",true)
	Connect(GetProperty(PluginButton,"Click"),function():()
		SetProperty(Widget,"Enabled",not GetProperty(Widget,"Enabled"))
	end)
end

local StudioTheme = GetProperty(StudioSettings,"Theme")::StudioTheme
local GetColor = GetProperty(StudioTheme,"GetColor")::(StudioTheme,styleguideitem: Enum.StudioStyleGuideColor, modifier: Enum.StudioStyleGuideModifier?)-> Color3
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
	SetProperty(ScaleSlider,"AutoButtonColor",false)
	SetProperty(ScaleSlider,"AnchorPoint",Vector2_Half)
	SetProperty(ScaleSlider,"BackgroundColor3",StrokeColor)
	SetProperty(ScaleSlider,"BorderSizePixel",0)
	SetProperty(ScaleSlider,"ImageTransparency",1)
	SetProperty(ScaleSlider,"Size",UDim2.new(0,12,1,0))
	SetProperty(ScaleSlider,"ZIndex",5)
end

local Main = Instance.new("Frame") do
	SetProperty(Main,"BackgroundColor3",GetColor(StudioTheme,Enum.StudioStyleGuideColor.MainBackground))
	SetProperty(Main,"BorderSizePixel",0)
	--SetProperty(Main,"Name","Main")
	SetProperty(Main,"Size",CacheArray[7])
	SetProperty(Main,"ZIndex",-10)
end

type InputObject_Get_Type = InputObject_KeyCode&InputObject_UserInputType&InputObject_any
local InputObject_Get:InputObject_Get_Type
InputObject_Get = function(input:InputObject,key:string):any
	local _,func = (xpcall::any)(function():()
		return (input::any)[nil]
	end,function():()
		return debug.info(2,"f")
	end)
	InputObject_Get=func::InputObject_Get_Type
	return func(input,key)
end::InputObject_Get_Type

local ThemeChanged_Connection = Connect(temp,function():()
	local StudioTheme = GetProperty(StudioSettings,"Theme")::StudioTheme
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

	local SetProperty = SetProperty
	SetProperty(Main,"BackgroundColor3",GetColor(StudioTheme,Enum.StudioStyleGuideColor.MainBackground))

	for i,v in Array_ScrollBarBackgroundColor do
		SetProperty(v,"BackgroundColor3",ScrollBarBackgroundColor)
	end
	for i,v in Array_ScrollBarColor do
		SetProperty(v,"BackgroundColor3",ScrollBarColor)
	end
	for i,v in Array_Tab do
		SetProperty(v,"BackgroundColor3",_TabColor)
	end
	local Selected_Color_Window = Selected_Color_Window
	if Selected_Color_Window then
		SetProperty(Selected_Color_Window,"BackgroundColor3",_SelectionColor)
	end
	Selected_Color_Window = Selected_Color_Window_BinaryLayout
	if Selected_Color_Window then
		SetProperty(Selected_Color_Window,"BackgroundColor3",_SelectionColor)
	end
	Selected_Color_Window = SelectedBinaryField_Window
	if Selected_Color_Window then
		SetProperty(Selected_Color_Window,"BackgroundColor3",_SelectionColor)
	end


	local _BrightText = GetColor(StudioTheme,Enum.StudioStyleGuideColor.BrightText)
	BrightText=_BrightText
	for i,v in Array_BrightText do
		SetProperty(v,"TextColor3",_BrightText)
	end
	for i,v in Array_ColorFrame do
		SetProperty(v,"BackgroundColor3",_BrightText)
	end
	for i,v in Array_ColorStroke do
		SetProperty(v,"Color",_BrightText)
	end
	for i,v in Array_Bright_Image do
		SetProperty(v,"ImageColor3",_BrightText)
	end
	local StrokeColor = GetColor(StudioTheme,Enum.StudioStyleGuideColor.Mid)
	SetProperty(ScaleSlider,"BackgroundColor3",StrokeColor)
	for i,v in Array_Stroke do
		SetProperty(v,"Color",StrokeColor)
	end
	for i,v in Array_ScrollingFrame do
		SetProperty(v,"BorderColor3",StrokeColor)
	end
	for i,v in Array_InputField do
		SetProperty(v,"BackgroundColor3",InputFieldBackground)
	end
	for i,v in Array_FieldBorder do
		SetProperty(v,"BorderColor3",InputFieldBorder)
	end
end)

local Disconnect = ThemeChanged_Connection.Disconnect::(RBXScriptConnection)->()

local ScriptFailLoad_Connection = Connect(GetProperty(GetService(game,"ScriptContext"),"Error"),function(message:string,stackTrace:string,script1:LuaSourceContainer):()
	if script1~=script then return end
	warn("[PrePack]: Data integrity compromised. Would you like to reset data?")
	local OutlineColor = Color3.new(0.275,0.498,0.698)
	local SequenceColor_Cache = ColorSequence.new(Color3.new(0.847,0.91,0.984),Color3.new(0.616,0.788,0.957))

	local ErrorFrame = Instance.new("Frame") do
		SetProperty(ErrorFrame,"BackgroundColor3",Color3_White)
		SetProperty(ErrorFrame,"BorderSizePixel",0)
		SetProperty(ErrorFrame,"Size",CacheArray[7])
	end
	--[Children] {
	local ErrorImage = Instance.new("ImageLabel") do
		SetProperty(ErrorImage,"AnchorPoint",Vector2_Half)
		SetProperty(ErrorImage,"BackgroundTransparency",1)
		SetProperty(ErrorImage,"Image","rbxassetid://101266206703626")
		SetProperty(ErrorImage,"Position",CacheArray[9])
		SetProperty(ErrorImage,"Size",CacheArray[9])
		SetProperty(ErrorImage,"ZIndex",2)
		SetProperty(ErrorImage,"Parent",ErrorFrame)
	end
	Instance.new("UIAspectRatioConstraint",ErrorImage)
	local ResetButton = Instance.new("TextButton") do
		SetProperty(ResetButton,"AnchorPoint",Vector2.new(0.5,1))
		SetProperty(ResetButton,"BackgroundColor3",Color3_White)
		SetProperty(ResetButton,"BorderSizePixel",0)
		SetProperty(ResetButton,"FontFace",Font_)
		SetProperty(ResetButton,"Position",UDim2.new(0.5,0,1,-10))
		SetProperty(ResetButton,"Size",UDim2.fromScale(0.2,0.2))
		SetProperty(ResetButton,"Text","Reset")
		SetProperty(ResetButton,"TextColor3",OutlineColor)
		SetProperty(ResetButton,"TextScaled",true)
		SetProperty(ResetButton,"ZIndex",2)
		SetProperty(ResetButton,"Parent",ErrorFrame)
	end
	--[Children] {
	local UIGradient = Instance.new("UIGradient") do
		SetProperty(UIGradient,"Color",SequenceColor_Cache)
		SetProperty(UIGradient,"Rotation",-90)
		SetProperty(UIGradient,"Parent",ResetButton)
	end
	local UICorner = Instance.new("UICorner") do
		SetProperty(UICorner,"CornerRadius",UDim.new(0.2,0))
		SetProperty(UICorner,"Parent",ResetButton)
	end
	local UIStroke = Instance.new("UIStroke") do
		SetProperty(UIStroke,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(UIStroke,"Color",OutlineColor)
		SetProperty(UIStroke,"Thickness",5)
		SetProperty(UIStroke,"Parent",ResetButton)
	end
	--}
	local UIGradient_1 = Instance.new("UIGradient") do
		SetProperty(UIGradient_1,"Color",SequenceColor_Cache)
		SetProperty(UIGradient_1,"Rotation",90)
		SetProperty(UIGradient_1,"Parent",ErrorFrame)
	end
	local TextLabel = Instance.new("TextLabel") do
		SetProperty(TextLabel,"AnchorPoint",Vector2_Half_Zero)
		SetProperty(TextLabel,"BackgroundTransparency",1)
		SetProperty(TextLabel,"FontFace",Font_)
		SetProperty(TextLabel,"Position",UDim2.new(0.5,0,0,15))
		SetProperty(TextLabel,"Size",UDim2.fromScale(1,0.2))
		SetProperty(TextLabel,"Text","Would you like to reset data?")
		SetProperty(TextLabel,"TextColor3",OutlineColor)
		SetProperty(TextLabel,"TextScaled",true)
		SetProperty(TextLabel,"ZIndex",2)
		SetProperty(TextLabel,"Parent",ErrorFrame)
	end
	--}
	local CancelButton = Instance.new("ImageButton") do
		SetProperty(CancelButton,"AnchorPoint",Vector2.xAxis)
		SetProperty(CancelButton,"BackgroundTransparency",1)
		SetProperty(CancelButton,"Position",UDim2.fromScale(1,0))
		SetProperty(CancelButton,"Size",CacheArray[5])
		SetProperty(CancelButton,"Image","rbxassetid://90311334043956")
		SetProperty(CancelButton,"ZIndex",2)
		SetProperty(CancelButton,"Parent",ErrorFrame)
	end
	Once(GetProperty(CancelButton,"MouseButton1Click"),function():()
		Destroy(ErrorFrame)
	end)

	Once(GetProperty(ResetButton,"MouseButton1Click"),function():()
		Destroy(ErrorFrame)
		local x = Instance.new("ImageLabel") do
			SetProperty(x,"Size",CacheArray[7])
			SetProperty(x,"Image","rbxassetid://90311334043956")
			SetProperty(x,"BackgroundTransparency",1)
			SetProperty(x,"ZIndex",-11)
			SetProperty(x,"Parent",Widget)
		end
		plugin:SetSetting("YS_PrePack",nil)
		warn("[PrePack]: Restart required.")
	end)

	SetProperty(ErrorFrame,"Parent",Widget)
end)


local Icons_List = {}::{ImageLabel}

--SetProperty(Widget,"Name","PrePack UI")
SetProperty(Widget,"Title","PrePack UI")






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
	PluginData = buffer.fromstring("?\x04\x00\x00--[[\nCustom datatype callback contract:\n\nfunction(data:any, default:string, buff:buffer, pos:number, rep:number, old:string?):buffer\n\nArguments:\n\tdata    -> initial value (can be nil)\n\tdefault -> raw string from \"Default Value\" UI field (parse however you want, e.g. tonumber)\n\tbuff    -> target buffer (use only if you need manual control over writing)\n\tpos     -> write offset (byte index)\n\trep     -> number of consecutive values handled in this call\n\told     -> Previous Datatype\n\nReturn:\n\tbuffer -> REQUIRED; primary output and will be merged into buff at pos\n\nNotes:\n\t- returning buffer.create(0) is valid and results in no write (silent return)\n\t- buff exists for advanced/manual control; primary path is returning a buffer (example would be bitpack)\nDeclaration:\n\tArray with 3 fields:\n\t\t [1] = DataType callback function\n\t\t [2] = Byte Consumption string\n\t\t [3] = Binary Layout (? button hint)\n]]\n\z
local null = buffer.create(0)\n\z
return {\n\z
\t[\"test\"] = {\n\z
\t\tfunction(data:any,default:string,buff:buffer,pos:number,rep:number,old:string?):buffer\n\z
\t\t\treturn null\n\z
\t\tend\n\z
\t,\"0\",\"\"}\n\z
}\x01\x00\x04Test?\x00\x00\x00--Example code:\n\z
return {\n\z
\t{\n\z
\t\tName = \"Skibidi\";\n\z
\t\tAge = 67\n\z
\t}\n\z
}\x01\x00\x04List\x02\x04Name\tU8 String\x00\x03Age\x02U8\x00\z
\xED\x0E\x00\x00--[[\nAssembler contract:\n\nfunction(Data:{[number]:any}, Layout:Layout, Datatypes_Func_List:{[string]:(...any)->buffer}): (buffer, number)\n\nPurpose:\n\tExecutes the compilation pipeline by transforming structured input data into a binary buffer.\n\tThe assembler drives datatype handlers and controls write order, memory, and sequencing.\n\nArguments:\n\tData   -> array of entries; each entry is a table of key-value pairs\n\tLayout -> array of buffers describing structure; each buffer encodes:\n\t           [U8][String] (Key)\n\t           [U8][String] (Datatype)\n\t           [String]     (Default Value)\n\tDatatypes_Func_List -> dictionary mapping datatype keys to handler functions\n\nBehavior:\n\t- Iterates over each entry in Data (outer loop)\n\t- For each entry, iterates Layout in order (inner loop)\n\t- For every layout field:\n\t\t reads Key, Datatype, Default Value from Layout buffer\n\t\t Indexes value from Data using Key\n\t\t looks up datatype handler from Datatypes_Func_List\n\t\t tracks repetition (rep) of consecutive identical datatypes\n\t\t calls datatype handler with:\n\t\t\t(data, default, buff, pos, rep, previousDatatype)\n\nDatatype Handling:\n\t- DataType callback handler MUST return a buffer\n\t- Missing datatype falls back to null handler\n\t- Default Value is always passed as raw string\n\nBuffer Management:\n\t- Maintains EntryPtr as write offset\n\t- Appends returned buffers sequentially\n\t- Automatically resizes output buffer when needed\n\t- Uses buffer.copy for efficient writes\n\nState Tracking:\n\tEntryPtr           -> current write position\n\trep                -> count of consecutive identical datatypes\n\tPreviousDataType   -> last datatype key processed\n\nReturn:\n\tbuffer -> final assembled binary data\n\tnumber -> total bytes written (EntryPtr)\n\nNotes:\n\t- Layout strictly defines output structure\n\t- Assembler does not interpret data, only manages memory; all encoding logic is DataType callbacks\n]]\n\n\z
local null_buffer = buffer.create(0)\n\z
local null_buffer_func = function():buffer\n\z
\treturn null_buffer\n\z
end\n\z
\ntype Layout = {[number]:buffer}\n\n\z
local Assemblers:{[string]:(Data:{[number]:any},Layout:Layout,Datatypes_Func_List:{[string]:(...any)->buffer})->(buffer,number)} = {\n\z
\t[\"Test\"] = function(Data:{[number]:any},Layout:Layout,Datatypes_Func_List:{[string]:(...any)->buffer}):(buffer,number)\n\z
\t\tlocal null_buffer_func = null_buffer_func\n\z
\t\tlocal len = 5000\n\z
\t\tlocal EntryPtr = 0\n\z
\t\tlocal buff = buffer.create(len)\n\z
\t\tfor _,Struct_Data in Data do\n\z
\t\t\tlocal PreviousDataType:string?=nil\n\z
\t\t\tlocal rep:number = 0\n\z
\t\t\tfor i,Buffer_Data in Layout do\n\z
\t\t\t\tlocal a = buffer.readu8(Buffer_Data, 0)\n\z
\t\t\t\tlocal DataIndexed = Struct_Data[buffer.readstring(Buffer_Data, 1, a)]::any\n\z
\t\t\t\tlocal b = buffer.readu8(Buffer_Data, a + 1)\n\z
\t\t\t\tlocal off = a + 2\n\z
\t\t\t\tlocal DataType_Key = buffer.readstring(Buffer_Data, off, b)\n\z
\t\t\t\tif PreviousDataType==DataType_Key then\n\z
\t\t\t\t\trep+=1\n\z
\t\t\t\telse\n\z
\t\t\t\t\trep=0\n\z
\t\t\t\tend\n\z
\t\t\t\tlocal DataType = Datatypes_Func_List[DataType_Key]\n\z
\t\t\t\tif not DataType then\n\z
\t\t\t\t\twarn(\"[PrePack]: Assembler: DataType does not exist! Treating it as null...\",DataType_Key)\n\z
\t\t\t\t\tDataType = null_buffer_func\n\z
\t\t\t\tend\n\z
\t\t\t\tlocal off2 = off + b\n\z
\t\t\t\tlocal DefaultValue = buffer.readstring(Buffer_Data, off2, buffer.len(Buffer_Data) - off2)\n\z
\t\t\t\t--(data:any,default:string?,buff:buffer?,pos:number?,rep:number?,old:string?)->buffer\n\z
\n\z
\t\t\t\tlocal ret = DataType(DataIndexed,DefaultValue,buff,EntryPtr,rep,PreviousDataType)\n\z
\t\t\t\tlocal ret_len = buffer.len(ret)\n\z
\t\t\t\tlocal jump = EntryPtr+ret_len\n\z
\t\t\t\tif jump>=len then\n\z
\t\t\t\t\tlocal new_len = math.max(len+len, jump)\n\z
\t\t\t\t\tlocal new_buff = buffer.create(new_len)\n\z
\t\t\t\t\tbuffer.copy(new_buff,0,buff,0,EntryPtr)\n\z
\t\t\t\t\tbuff = new_buff\n\z
\t\t\t\t\tlen = new_len\n\z
\t\t\t\tend\n\z
\t\t\t\tbuffer.copy(buff,EntryPtr,ret,0)\n\z
\t\t\t\tEntryPtr=jump\n\z
\t\t\t\tPreviousDataType=DataType_Key\n\z
\t\t\tend\n\z
\t\tend\n\z
\n\z
\t\treturn buff,EntryPtr\n\z
\tend;\n\z
}\n\z
return Assemblers\z
\nIntegrated\z
\x8A\f\x00\x00--[[\nEmitter contract:\n\nfunction(buff:buffer, len:number): string\n\nPurpose:\n\tTransforms assembled binary data into a final output format.\n\tEmitters define how the raw buffer is represented externally (code, text, etc).\n\nArguments:\n\tbuff -> source buffer containing assembled binary data\n\tlen  -> number of valid bytes in buffer (write boundary)\n\nBehavior:\n\t- Reads buffer sequentially from 0 to len\n\t- Converts binary data into a chosen representation\n\t- Produces a string output (typically Luau source or encoded text)\n\t- May perform encoding (UTF-8 validation, escaping, hex formatting, etc)\n\nCommon Strategies:\n\t- UTF-8 emitters:\n\t\t attempt to decode valid UTF-8 sequences\n\t\t escape special characters (\\\", \\\\, \\n, etc)\n\t\t fallback to hex (\\xXX) for invalid bytes\n\n\t- Hex emitters:\n\t\t represent every byte as \\xXX\n\t\t fully deterministic, no encoding assumptions\n\nOutput Format:\n\t- Usually returns executable Luau source:\n\t\t creates buffer of size `len`\n\t\t writes encoded string into it via buffer.writestring\n\t- Can be adapted to return other formats (Base64, raw string, etc)\n\nReturn:\n\tstring -> final emitted representation of buffer\n\nNotes:\n\t- Emitter does NOT modify original buffer\n\t- len must be respected; buffer may contain extra unused space\n\t- Output must preserve exact byte data when decoded back\n\t- Escaping is required to maintain valid Luau string syntax\n\t- UTF-8 emitters are more compact but may fallback to hex for safety\n\t- Hex emitter is largest but guarantees correctness\n\nDesign Role:\n\tAssembler -> produces binary\n\tEmitter   -> decides how that binary is exposed\n\nPipeline:\n\tInput > Assembler > buffer > Emitter > final output\n]]\n\z
local Emitters = {\n\z
\t[\"Test\"] = function(b:buffer,len:number): string\n\z
\t\tlocal out = table.create(len+2)\n\z
\t\tout[1] = \"local buff = buffer.create(\"..len..\")\\n\\z\n\z
buffer.writestring(buff,0,\\n\\z\n\z
\\t\\\"\"\n\z
\t\tlocal outIndex = 2\n\z
\t\tlocal i = 0\n\z
\n\z
\t\twhile i < len do\n\z
\t\t\tlocal b0 = buffer.readu8(b, i)\n\z
\t\t\tlocal size = 1\n\z
\n\z
\t\t\tif b0 >= 240 and b0 <= 247 and i + 3 < len then\n\z
\t\t\t\tsize = 4\n\z
\t\t\telseif b0 >= 224 and b0 <= 239 and i + 2 < len then\n\z
\t\t\t\tsize = 3\n\z
\t\t\telseif b0 >= 192 and b0 <= 223 and i + 1 < len then\n\z
\t\t\t\tsize = 2\n\z
\t\t\tend\n\z
\n\z
\t\t\tlocal chunk = buffer.readstring(b, i, size)\n\z
\t\t\tlocal valid = utf8.len(chunk) ~= nil\n\z
\n\z
\t\t\tif valid then\n\z
\t\t\t\tlocal codepoint = utf8.codepoint(chunk)\n\z
\n\z
\t\t\t\tif codepoint == 34 then -- \"\n\z
\t\t\t\t\tout[outIndex] = \"\\\\\\\"\"\n\z
\t\t\t\telseif codepoint == 92 then -- \\\n\z
\t\t\t\t\tout[outIndex] = \"\\\\\\\\\"\n\z
\t\t\t\telseif codepoint == 7 then\n\z
\t\t\t\t\tout[outIndex] = \"\\\\a\"\n\z
\t\t\t\telseif codepoint == 8 then\n\z
\t\t\t\t\tout[outIndex] = \"\\\\b\"\n\z
\t\t\t\telseif codepoint == 9 then\n\z
\t\t\t\t\tout[outIndex] = \"\\\\t\"\n\z
\t\t\t\telseif codepoint == 10 then\n\z
\t\t\t\t\tout[outIndex] = \"\\\\n\"\n\z
\t\t\t\telseif codepoint == 11 then\n\z
\t\t\t\t\tout[outIndex] = \"\\\\v\"\n\z
\t\t\t\telseif codepoint == 12 then\n\z
\t\t\t\t\tout[outIndex] = \"\\\\f\"\n\z
\t\t\t\telseif codepoint == 13 then\n\z
\t\t\t\t\tout[outIndex] = \"\\\\r\"\n\z
\t\t\t\telseif codepoint >= 32 then\n\z
\t\t\t\t\tout[outIndex] = chunk\n\z
\t\t\t\telse\n\z
\t\t\t\t\tvalid = false\n\z
\t\t\t\tend\n\z
\t\t\tend\n\z
\n\z
\t\t\tif valid then\n\z
\t\t\t\toutIndex += 1\n\z
\t\t\t\ti += size\n\z
\t\t\telse\n\z
\t\t\t\tout[outIndex] = string.format(\"\\\\x%02X\", b0)\n\z
\t\t\t\toutIndex += 1\n\z
\t\t\t\ti += 1\n\z
\t\t\tend\n\z
\t\tend\n\z
\n\z
\t\tout[outIndex] = \"\\\"\\n)\"\n\z
\n\z
\t\treturn table.concat(out)\n\z
\tend;\n\z
}\n\z
return Emitters\z
\x05UTF-8\z
>\f\x00\x00--[[\nByte Consumption callback contract:\n\nfunction(Layout:Layout, ByteConsumptionFields:{[number]:TextLabel}): ()\n\nPurpose:\n\tProvides dynamic, per-field byte consumption visualization.\n\tOverrides static byte labels when data size depends on context.\n\nArguments:\n\tLayout -> array of buffers describing structure; each buffer encodes:\n\t           [U8][String] (Key)\n\t           [U8][String] (Datatype)\n\t           [String]     (Default Value)\n\n\tByteConsumptionFields -> array of TextLabels corresponding to each Layout entry\n\nBehavior:\n\t- Iterates Layout in order\n\t- For each entry:\n\t\t extracts Datatype from buffer\n\t\t computes byte usage dynamically based on context (position, repetition, grouping, etc.)\n\t\t updates corresponding TextLabel\n\nUse Cases:\n\t- Bit-packing (grouped fields sharing same storage unit)\n\t- Variable-length data (strings, compressed fields)\n\t- Context-dependent formats (alignment, headers, batching)\n\nState Handling:\n\t- Callback is responsible for tracking any required state\n\t  (e.g. repetition counters, previous datatype, grouping windows)\n\t- Layout itself is read-only; all logic is derived externally\n\nOverride Rules:\n\t- Custom callback replaces the active callback:\n\t\tCallback_OrderChange\n\n\t- If the module script:\n\t\t returns nil\n\t\t errors during require\n\t  then the system falls back to:\n\t\tIntegratedCallback_OrderChange\n\nOutput Format:\n\t- Text is fully user-defined\n\t- Can include markers, symbols, or annotations\n\t\tExample:\n\t\t\t\"1\"      -> fixed byte\n\t\t\t\"4+\"     -> variable length\n\t\t\t\"👑2\"     -> new allocation (start of group)\n\t\t\t\"🧺3\"     -> grouped/packed index\n\nNotes:\n\t- This system is purely visual; it does NOT affect actual compilation\n\t- Designed for editor feedback, not runtime logic\n\t- Should be fast: avoid heavy allocations or unnecessary string work\n]]\n\z
local SetProperty:(ins:Instance,prop:string,val:any)->()\n\z
local GetProperty:(ins:Instance,prop:string)->any\n\z
\n\z
local GetService:(DataModel:DataModel,service:string)->Instance\n\z
xpcall(function():()\n\z
\t(game::any)[nil]=nil\n\z
end,function():()\n\z
\tSetProperty = debug.info(2,\"f\")::typeof(SetProperty)\n\z
end)\n\z
xpcall(function():()\n\z
\treturn (game::any)[nil]\n\z
end,function():()\n\z
\tGetProperty = debug.info(2,\"f\")::typeof(GetProperty)\n\z
end)\n\z
\n\z
type Layout = {[number]:buffer}\n\z
\n\z
return function(Layout:Layout,ByteConsumptionFields:{[number]:TextLabel}):()\n\z
\tlocal rep = 0\n\z
\tlocal previous:string?=nil\n\z
\tfor i,v in Layout do\n\z
\t\tlocal a = buffer.readu8(v,0)+1\n\z
\t\tlocal DataType = buffer.readstring(v,a+1,buffer.readu8(v,a))\n\z
\t\tif DataType==previous then\n\z
\t\t\trep+=1\n\z
\t\telse\n\z
\t\t\trep=0\n\z
\t\tend\n\z
\t\tif DataType==\"U8 BitPack\" then\n\z
\t\t\tlocal rep = rep % 8\n\z
\t\t\tlocal str = if rep==0 then \"👑1\" else \"🧺\"..tostring(rep)\n\z
\t\t\tSetProperty(ByteConsumptionFields[i],\"Text\",str)\n\z
\t\telseif DataType==\"U16 BitPack\" then\n\z
\t\t\tlocal rep = rep % 16\n\z
\t\t\tlocal str = if rep==0 then \"👑2\" else \"🧺\"..tostring(rep)\n\z
\t\t\tSetProperty(ByteConsumptionFields[i],\"Text\",str)\n\z
\t\telseif DataType==\"U32 BitPack\" then\n\z
\t\t\tlocal rep = rep % 32\n\z
\t\t\tlocal str = if rep==0 then \"👑4\" else \"🧺\"..tostring(rep)\n\z
\t\t\tSetProperty(ByteConsumptionFields[i],\"Text\",str)\n\z
\t\tend\n\z
\n\z
\t\tprevious=DataType\n\z
\tend\n\z
end\z
f\x0E\xFF\a")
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
			SetProperty(ErrorFrame,"BackgroundColor3",Color3_White)
			SetProperty(ErrorFrame,"BorderSizePixel",0)
			SetProperty(ErrorFrame,"Size",CacheArray[7])
		end
		--[Children] {
		local ErrorImage = Instance.new("ImageLabel") do
			SetProperty(ErrorImage,"AnchorPoint",Vector2_Half)
			SetProperty(ErrorImage,"BackgroundTransparency",1)
			SetProperty(ErrorImage,"Image","rbxassetid://101266206703626")
			SetProperty(ErrorImage,"Position",CacheArray[9])
			SetProperty(ErrorImage,"Size",CacheArray[9])
			SetProperty(ErrorImage,"ZIndex",2)
			SetProperty(ErrorImage,"Parent",ErrorFrame)
		end
		Instance.new("UIAspectRatioConstraint",ErrorImage)
		local RetryButton = Instance.new("TextButton") do
			SetProperty(RetryButton,"AnchorPoint",Vector2.new(0.5,1))
			SetProperty(RetryButton,"BackgroundColor3",Color3_White)
			SetProperty(RetryButton,"BorderSizePixel",0)
			SetProperty(RetryButton,"FontFace",Font_)
			SetProperty(RetryButton,"Position",UDim2.new(0.5,0,1,-10))
			SetProperty(RetryButton,"Size",UDim2.fromScale(0.2,0.2))
			SetProperty(RetryButton,"Text","Retry")
			SetProperty(RetryButton,"TextColor3",OutlineColor)
			SetProperty(RetryButton,"TextScaled",true)
			SetProperty(RetryButton,"ZIndex",2)
			SetProperty(RetryButton,"Parent",ErrorFrame)
		end
		--[Children] {
		local UIGradient = Instance.new("UIGradient") do
			SetProperty(UIGradient,"Color",SequenceColor_Cache)
			SetProperty(UIGradient,"Rotation",-90)
			SetProperty(UIGradient,"Parent",RetryButton)
		end
		local UICorner = Instance.new("UICorner") do
			SetProperty(UICorner,"CornerRadius",UDim.new(0.2,0))
			SetProperty(UICorner,"Parent",RetryButton)
		end
		local UIStroke = Instance.new("UIStroke") do
			SetProperty(UIStroke,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
			SetProperty(UIStroke,"Color",OutlineColor)
			SetProperty(UIStroke,"Thickness",5)
			SetProperty(UIStroke,"Parent",RetryButton)
		end
		--}
		local UIGradient_1 = Instance.new("UIGradient") do
			SetProperty(UIGradient_1,"Color",SequenceColor_Cache)
			SetProperty(UIGradient_1,"Rotation",90)
			SetProperty(UIGradient_1,"Parent",ErrorFrame)
		end
		local TextLabel = Instance.new("TextLabel") do
			SetProperty(TextLabel,"AnchorPoint",Vector2_Half_Zero)
			SetProperty(TextLabel,"BackgroundTransparency",1)
			SetProperty(TextLabel,"FontFace",Font_)
			SetProperty(TextLabel,"Position",UDim2.new(0.5,0,0,15))
			SetProperty(TextLabel,"Size",UDim2.fromScale(1,0.2))
			SetProperty(TextLabel,"Text","No script injection permission is given.")
			SetProperty(TextLabel,"TextColor3",OutlineColor)
			SetProperty(TextLabel,"TextScaled",true)
			SetProperty(TextLabel,"ZIndex",2)
			SetProperty(TextLabel,"Parent",ErrorFrame)
		end
		--}
		Connect(GetProperty(RetryButton,"MouseButton1Click"),function():()
			local try = pcall(UpdateSourceAsync,ScriptEditorService,temp::LuaSourceContainer,temp3::(string?)->string)
			if not try then return end
			Destroy(ErrorFrame)
			coroutine.resume(temp2::thread)
		end)

		SetProperty(ErrorFrame,"Parent",Widget)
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
		buffer.writef64(buff,0,data)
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
	local try,res = pcall(require,temp)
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
local Play = GetProperty(temp,"Play")::(Sound)->()
Destroy(temp)
--temp = Instance.new("TextBox")
--local CaptureFocus = GetProperty(temp,"CaptureFocus")::(TextBox)->()
--local ReleaseFocus = GetProperty(temp,"ReleaseFocus")::(TextBox,submitted: boolean?)->()
--Destroy(temp)

local VolumeEnabled:boolean=false
local SoundVolumeMult = 1

local PlaySound = function(id:string,volume:number):()
	if not VolumeEnabled then return end
	local sound = Instance.new("Sound")
	SetProperty(sound,"SoundId",id)
	SetProperty(sound,"Volume",volume*SoundVolumeMult)
	SetProperty(sound,"Parent",Widget)
	Play(sound)
	task.delay(10,Destroy,sound)
end

local ImageButton_Hover:any = function(button:ImageButton):()
	local PlaySound = PlaySound
	Connect(GetProperty(button,"MouseEnter"),function():()
		SetProperty(button,"ImageColor3",DimmedText)
		PlaySound("rbxassetid://10066931761",2)
	end)
	Connect(GetProperty(button,"MouseLeave"),function():()
		SetProperty(button,"ImageColor3",Color3_White)
	end)
end







local Main_MouseMoved = GetProperty(Main,"MouseMoved")::RBXScriptSignal
--[Children] {
local Templates = Instance.new("Frame") do
	SetProperty(Templates,"BackgroundTransparency",1)
	--SetProperty(Templates,"Name","Templates")
	SetProperty(Templates,"Parent",Main)
end
--[Children] {

--SavedCode
local temp6 = Instance.new("Frame") do
	SetProperty(temp6,"BackgroundTransparency",1)
	--SetProperty(SavedCode,"Name","SavedCode")
	SetProperty(temp6,"Size",CacheArray[17])
	SetProperty(temp6,"Parent",Templates)
end
--[Children] {
temp = Instance.new("TextLabel") do
	SetProperty(temp,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp)
	SetProperty(temp,"BackgroundTransparency",1)
	SetProperty(temp,"FontFace",Font_)
	--SetProperty(Code,"Name","Code")
	SetProperty(temp,"Position",CacheArray[18])
	SetProperty(temp,"Size",CacheArray[44])
	SetProperty(temp,"Text","Code")
	SetProperty(temp,"TextSize",40)
	SetProperty(temp,"ClipsDescendants",true)
	SetProperty(temp,"TextXAlignment",Enum.TextXAlignment.Left)
	SetProperty(temp,"ZIndex",2)
	SetProperty(temp,"Parent",temp6)
end






--[Children] {

--}


local List = Instance.new("ScrollingFrame") do
	table.insert(Array_ScrollingFrame,List)
	SetProperty(List,"BackgroundTransparency",1)
	--SetProperty(List,"Name","List")
	SetProperty(List,"Position",CacheArray[19])
	SetProperty(List,"Size",CacheArray[45])
	SetProperty(List,"ScrollBarImageTransparency",1)
	SetProperty(List,"ScrollingEnabled",false)
	SetProperty(List,"ZIndex",2)
	SetProperty(List,"Parent",temp6)
end

temp = Instance.new("Frame") do
	SetProperty(temp,"BorderColor3",StrokeColor)
	SetProperty(temp,"BackgroundColor3",TabColor)
	SetProperty(temp,"Position",CacheArray[21])
	SetProperty(temp,"Size",CacheArray[46])
	SetProperty(temp,"ZIndex",1)
	SetProperty(temp,"Parent",temp6)
end
table.insert(Array_Tab,temp)


local GetRelativeMousePosition = GetProperty(Widget,"GetRelativeMousePosition")::(DockWidgetPluginGui)->Vector2


local GenerateQT_Style_Scrollbar = function(List:ScrollingFrame,ZIndexBackground:number,Arrow_UpperPos:UDim2,Pos:UDim2,Size:UDim2,Parent:Instance,PtrSize:()->number,Arrow_BottomPos:UDim2):()
	local ArrowSize = CacheArray[22]
	local List_Background = Instance.new("ImageButton") do
		SetProperty(List_Background,"AnchorPoint",Vector2.xAxis)
		SetProperty(List_Background,"BackgroundColor3",ScrollBarBackgroundColor)
		table.insert(Array_ScrollBarBackgroundColor,List_Background)
		SetProperty(List_Background,"AutoButtonColor",false)
		SetProperty(List_Background,"ImageTransparency",1)
		SetProperty(List_Background,"BorderColor3",StrokeColor)
		SetProperty(List_Background,"Position",Pos)
		SetProperty(List_Background,"Size",Size)
		SetProperty(List_Background,"ZIndex",ZIndexBackground)
		SetProperty(List_Background,"Parent",Parent)
	end
	table.insert(Array_ScrollingFrame,List_Background)
	local List_Y_Up = GetVector2(GetProperty(List_Background,"AbsolutePosition"),"Y")
	local List_Y_Down = List_Y_Up+GetVector2(GetProperty(List_Background,"AbsoluteSize"),"Y")
	local range = List_Y_Down-List_Y_Up
	local UpdateConstants = function():()
		local _List_Y_Up = GetVector2(GetProperty(List_Background,"AbsolutePosition"),"Y")
		local _List_Y_Down = _List_Y_Up+GetVector2(GetProperty(List_Background,"AbsoluteSize"),"Y")
		List_Y_Up=_List_Y_Up
		List_Y_Down=_List_Y_Down
		range = _List_Y_Down-_List_Y_Up
	end
	Connect(GetPropertyChangedSignal(List_Background,"AbsolutePosition"),UpdateConstants)
	Connect(GetPropertyChangedSignal(List_Background,"AbsoluteSize"),UpdateConstants)
	local Scrollbar_Size = 0

	local Handle = Instance.new("ImageButton") do
		SetProperty(Handle,"BackgroundColor3",ScrollBarColor)
		SetProperty(Handle,"AutoButtonColor",false)
		SetProperty(Handle,"ImageTransparency",1)
		SetProperty(Handle,"BorderColor3",StrokeColor)
		SetProperty(Handle,"ZIndex",ZIndexBackground+1)
		SetProperty(Handle,"Parent",List_Background)
	end
	table.insert(Array_ScrollingFrame,Handle)
	table.insert(Array_ScrollBarColor,Handle)
	local TopArrow = Instance.new("ImageButton") do
		SetProperty(TopArrow,"AnchorPoint",Vector2.xAxis)
		SetProperty(TopArrow,"BackgroundColor3",ScrollBarColor)
		SetProperty(TopArrow,"BorderColor3",StrokeColor)
		SetProperty(TopArrow,"AutoButtonColor",false)
		SetProperty(TopArrow,"Image","rbxassetid://107323324017183")
		SetProperty(TopArrow,"Position",Arrow_UpperPos)
		SetProperty(TopArrow,"Size",ArrowSize)
		SetProperty(TopArrow,"ZIndex",ZIndexBackground)
		SetProperty(TopArrow,"Parent",Parent)
	end
	table.insert(Array_ScrollingFrame,TopArrow)
	table.insert(Array_ScrollBarColor,TopArrow)
	local BottomArrow = Instance.new("ImageButton") do
		SetProperty(BottomArrow,"AnchorPoint",Vector2.one)
		SetProperty(BottomArrow,"BackgroundColor3",ScrollBarColor)
		SetProperty(BottomArrow,"BorderColor3",StrokeColor)
		SetProperty(BottomArrow,"AutoButtonColor",false)
		SetProperty(BottomArrow,"Image","rbxassetid://76128775374929")
		SetProperty(BottomArrow,"Size",ArrowSize)
		SetProperty(BottomArrow,"Position",Arrow_BottomPos)
		SetProperty(BottomArrow,"ZIndex",ZIndexBackground)
		SetProperty(BottomArrow,"Parent",Parent)
	end
	table.insert(Array_ScrollingFrame,BottomArrow)
	table.insert(Array_ScrollBarColor,BottomArrow)


	local Arrow_Step_Up = function(delta:number):()
		local range = range
		local max_px = range*(1-Scrollbar_Size)

		local Follow_px = math.clamp(
			GetVector2(GetProperty(Handle,"AbsolutePosition"),"Y")-List_Y_Up,
			0,
			max_px
		)

		Follow_px = math.clamp(Follow_px - 60*delta,0,max_px)

		local normalized = Follow_px/range

		SetProperty(List,"CanvasPosition",Vector2.new(0,PtrSize()*normalized))
		SetProperty(Handle,"Position",UDim2.fromScale(0,normalized))
	end
	local Arrow_Step_Down = function(delta:number):()
		local range = range
		local max_px = range*(1-Scrollbar_Size)

		local Follow_px = math.clamp(
			GetVector2(GetProperty(Handle,"AbsolutePosition"),"Y")-List_Y_Up,
			0,
			max_px
		)

		Follow_px = math.clamp(Follow_px + 60*delta,0,max_px)

		local normalized = Follow_px/range

		SetProperty(List,"CanvasPosition",Vector2.new(0,PtrSize()*normalized))
		SetProperty(Handle,"Position",UDim2.fromScale(0,normalized))
	end
	local ArrowUp_task:thread?
	local ArrowUp_Connection:RBXScriptConnection?

	Connect(GetProperty(TopArrow,"MouseButton1Down"),function():()
		Arrow_Step_Up(0.5)
		ArrowUp_task=coroutine.running()
		task.wait(0.5)
		ArrowUp_task=nil
		ArrowUp_Connection=Connect(PreRender,Arrow_Step_Up)
	end)
	Connect(GetProperty(TopArrow,"MouseButton1Up"),function():()
		if ArrowUp_task then task.cancel(ArrowUp_task) end
		if ArrowUp_Connection then Disconnect(ArrowUp_Connection) end
	end)
	Connect(GetProperty(TopArrow,"MouseLeave"),function():()
		if ArrowUp_task then task.cancel(ArrowUp_task) end
		if ArrowUp_Connection then Disconnect(ArrowUp_Connection) end
		SetProperty(TopArrow,"BackgroundColor3",ScrollBarColor)
	end)
	Connect(GetProperty(TopArrow,"MouseEnter"),function():()
		SetProperty(TopArrow,"BackgroundColor3",ScrollBarColor_Hover)
	end)

	local ArrowDown_task:thread?
	local ArrowDown_Connection:RBXScriptConnection?

	Connect(GetProperty(BottomArrow,"MouseButton1Down"),function():()
		Arrow_Step_Down(0.5)
		ArrowDown_task=coroutine.running()
		task.wait(0.5)
		ArrowDown_task=nil
		ArrowDown_Connection=Connect(PreRender,Arrow_Step_Down)
	end)
	Connect(GetProperty(BottomArrow,"MouseButton1Up"),function():()
		if ArrowDown_task then task.cancel(ArrowDown_task) end
		if ArrowDown_Connection then Disconnect(ArrowDown_Connection) end
	end)
	Connect(GetProperty(BottomArrow,"MouseLeave"),function():()
		if ArrowDown_task then task.cancel(ArrowDown_task) end
		if ArrowDown_Connection then Disconnect(ArrowDown_Connection) end
		SetProperty(BottomArrow,"BackgroundColor3",ScrollBarColor)
	end)
	Connect(GetProperty(BottomArrow,"MouseEnter"),function():()
		SetProperty(BottomArrow,"BackgroundColor3",ScrollBarColor_Hover)
	end)

	local Scrolling = function(input:InputObject)
		if InputObject_Get(input,"UserInputType")~=Enum.UserInputType.MouseWheel then return end
		local dir = InputObject_Get(input,"Position").z::number
		local range = range
		local max_px = range*(1-Scrollbar_Size)

		local Follow_px = math.clamp(
			GetVector2(GetProperty(Handle,"AbsolutePosition"),"Y")-List_Y_Up,
			0,
			max_px
		)

		Follow_px = math.clamp(
			Follow_px - dir*30,
			0,
			max_px
		)

		local normalized = Follow_px/range

		SetProperty(List,"CanvasPosition",Vector2.new(0,PtrSize()*normalized))
		SetProperty(Handle,"Position",UDim2.fromScale(0,normalized))

	end

	Connect(GetProperty(List,"InputBegan"),Scrolling)
	Connect(GetProperty(List,"InputChanged"),Scrolling)

	local UpdateBarHandle = function():()
		local List_AbsoluteSize_Y = GetVector2(GetProperty(List,"AbsoluteSize"),"Y")
		local Content_Y = PtrSize()
		if List_AbsoluteSize_Y>=Content_Y then
			--No scrollbar
			SetProperty(BottomArrow,"Visible",false)
			SetProperty(TopArrow,"Visible",false)
			SetProperty(Handle,"Visible",false)
			SetProperty(List_Background,"Visible",false)
			return
		end
		local size = List_AbsoluteSize_Y/Content_Y
		Scrollbar_Size = size
		SetProperty(Handle,"Size",UDim2.fromScale(1,size))


		local absY = GetVector2(GetProperty(Handle,"AbsolutePosition"),"Y")
		local range = range

		local maxY = List_Y_Up + range*(1-size)

		local low = math.min(List_Y_Up,maxY)
		local high = math.max(List_Y_Up,maxY)

		local scaleY = (math.clamp(absY,low,high)-List_Y_Up)/range

		SetProperty(Handle,"Position",UDim2.fromScale(0,scaleY))


		SetProperty(BottomArrow,"Visible",true)
		SetProperty(TopArrow,"Visible",true)
		SetProperty(Handle,"Visible",true)
		SetProperty(List_Background,"Visible",true)
	end
	Connect(GetPropertyChangedSignal(List,"AbsoluteSize"),UpdateBarHandle)
	Connect(GetProperty(List,"ChildAdded"),UpdateBarHandle)
	Connect(GetProperty(List,"ChildRemoved"),UpdateBarHandle)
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
		SetProperty(List,"CanvasPosition",Vector2.new(0,CanvasSize*normalized))
		SetProperty(Handle,"Position",UDim2.fromScale(0,normalized))

		if diff==0 or math.abs(diff)<=step then
			normalized = Target_px/range
			SetProperty(Handle,"Position",UDim2.fromScale(0,normalized))
			SetProperty(List,"CanvasPosition",Vector2.new(0,CanvasSize*normalized))
			Disconnect(Background_Click_Connection)
		end
	end

	local InputBeganFunc = function(input:InputObject):()
		if InputObject_Get(input,"UserInputType")~=Enum.UserInputType.MouseButton1 or InputObject_Get(input,"UserInputState")~=Enum.UserInputState.Begin then return end

		local range = range
		local List_Y_Up = List_Y_Up
		local Scrollbar_Size = Scrollbar_Size
		local max_px = range*(1-Scrollbar_Size)
		local y = InputObject_Get(input,"Position").y

		Target_px = math.clamp(
			(y-List_Y_Up)-((range*Scrollbar_Size)*0.5),
			0,
			max_px
		)

		Follow_px = math.clamp(
			GetVector2(GetProperty(Handle,"AbsolutePosition"),"Y")-List_Y_Up,
			0,
			max_px
		)

		Background_Click_Connection = Connect(PreRender,Background_Click_Step)
	end

	Connect(GetProperty(List_Background,"InputEnded"),function(input:InputObject):()
		if InputObject_Get(input,"UserInputType")~=Enum.UserInputType.MouseButton1 or InputObject_Get(input,"UserInputState")~=Enum.UserInputState.End then return end
		Disconnect(Background_Click_Connection)
	end)

	Connect(GetProperty(List_Background,"MouseLeave"),function():()
		if not Background_Click_Connection then return end
		Disconnect(Background_Click_Connection)
	end)
	local Hande_IsHeld = false
	local Handle_Hover = false

	Connect(GetProperty(Handle,"MouseEnter"),function()
		Handle_Hover=true
		SetProperty(Handle,"BackgroundColor3",ScrollBarColor_Hover)
	end)
	Connect(GetProperty(Handle,"MouseLeave"),function()
		Handle_Hover=false
		if Hande_IsHeld then return end
		SetProperty(Handle,"BackgroundColor3",ScrollBarColor)
	end)
	local Handle_MouseGrab = 0
	local Handle_Moving_Connection:RBXScriptConnection




	local Handle_Mouse_Move = function():()
		local y = GetVector2(GetRelativeMousePosition(Widget),"Y")
		local List_Y_Up = List_Y_Up
		local pos = (y-List_Y_Up-Handle_MouseGrab)/(List_Y_Down-List_Y_Up)
		local clamped_Pos = math.clamp(pos,0,1-Scrollbar_Size)
		SetProperty(List,"CanvasPosition",Vector2.new(0,clamped_Pos*PtrSize()))

		SetProperty(Handle,"Position",UDim2.fromScale(0,clamped_Pos))
	end
	local Hande_InputBegan_Func = function(input:InputObject):()
		if InputObject_Get(input,"UserInputType")~=Enum.UserInputType.MouseButton1 or InputObject_Get(input,"UserInputState")~=Enum.UserInputState.Begin then return end
		Handle_MouseGrab = InputObject_Get(input,"Position").y-GetVector2(GetProperty(Handle,"AbsolutePosition"),"Y")
		Handle_Moving_Connection = Connect(PreRender,Handle_Mouse_Move)
		Hande_IsHeld=true
		SetProperty(Handle,"BackgroundColor3",ScrollBarColor_Hover)
	end
	Connect(GetProperty(Handle,"InputEnded"),function(input:InputObject):()
		if InputObject_Get(input,"UserInputType")~=Enum.UserInputType.MouseButton1 or InputObject_Get(input,"UserInputState")~=Enum.UserInputState.End then return end
		Disconnect(Handle_Moving_Connection)
		Hande_IsHeld=false
		if Handle_Hover then
			SetProperty(Handle,"BackgroundColor3",ScrollBarColor_Hover)
			return
		end
		SetProperty(Handle,"BackgroundColor3",ScrollBarColor)
	end)

	Connect( GetProperty(Handle,"InputBegan"),Hande_InputBegan_Func)
	Connect(GetProperty(List_Background,"InputBegan"),InputBeganFunc)
end



--[Children] {
temp = Instance.new("UIStroke")
SetProperty(temp,"Color",StrokeColor)
table.insert(Array_Stroke,temp)
SetProperty(temp,"Parent",List)
temp = Instance.new("UIListLayout") do
	SetProperty(temp,"SortOrder",Enum.SortOrder.LayoutOrder)
	SetProperty(temp,"Parent",List)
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
type InputObject_KeyCode = (obj:InputObject,"KeyCode")->Enum.KeyCode
type InputObject_UserInputType = (obj:InputObject,"UserInputType")->Enum.UserInputType
type InputObject_any = (obj:InputObject,string)->any

local ZIndex_Focus = 9

--Create a floating window inside a widget that can be dragged, returns frame and destructor
local CreateWindow = function(Title_Text:string):(Frame,ImageButton)
	local Once = Once
	local Connect = Connect
	local SetProperty = SetProperty
	local GetProperty = GetProperty

	local LastX = 0
	local LastY = 0

	local CurrentX = 0.5
	local CurrentY = 0.5



	local WindowPopUp = Instance.new("ImageButton") do
		SetProperty(WindowPopUp,"AnchorPoint",Vector2_Half)
		SetProperty(WindowPopUp,"AutoButtonColor",false)
		SetProperty(WindowPopUp,"BackgroundColor3",WIndow_Bar_Color)
		SetProperty(WindowPopUp,"BorderSizePixel",0)
		SetProperty(WindowPopUp,"Position",CacheArray[9])
		SetProperty(WindowPopUp,"Size",Window_Bar_Size)
		SetProperty(WindowPopUp,"ZIndex",10)
	end

	local MouseMoved_Func = function(x:number,y:number)

		local AbsSize = GetProperty(Main,"AbsoluteSize")::Vector2
		local AbsX = GetVector2(AbsSize,"X")
		local AbsY = GetVector2(AbsSize,"Y")

		local _CurrentX = CurrentX
		local _CurrentY = CurrentY

		_CurrentX += (x - LastX) / AbsX
		_CurrentY += (y - LastY) / AbsY

		LastX = x
		LastY = y

		_CurrentX = math.clamp(_CurrentX, 0.175, 0.825)
		local Y_px = _CurrentY*AbsY
		Y_px = math.clamp(Y_px,12.5,AbsY-12.5)
		_CurrentY = Y_px/AbsY

		CurrentX = _CurrentX
		CurrentY = _CurrentY

		SetProperty(WindowPopUp,"Position",UDim2.fromScale(CurrentX,CurrentY))
	end

	local connection = Connect(Main_MouseMoved,MouseMoved_Func)
	Disconnect(connection)

	Once(GetProperty(WindowPopUp,"Destroying"),function():()
		Disconnect(connection)
	end)

	Connect(GetProperty(WindowPopUp,"MouseButton1Down"),function(x:number,y:number)
		local _ZIndex_Focus = ZIndex_Focus+1
		ZIndex_Focus=_ZIndex_Focus
		SetProperty(WindowPopUp,"ZIndex",_ZIndex_Focus)
		LastX = x
		LastY = y
		connection = Connect(Main_MouseMoved,MouseMoved_Func)
	end)
	--Connect(GetProperty(WindowPopUp,"MouseButton1Up"),function()
	--	Disconnect(connection)
	--end)
	Connect(GetProperty(WindowPopUp,"InputEnded"),function(input:InputObject):()
		if InputObject_Get(input,"UserInputType")~=Enum.UserInputType.MouseButton1 or InputObject_Get(input,"UserInputState")~=Enum.UserInputState.End then return end
		Disconnect(connection)
	end)




	--[Children] {
	local X = Instance.new("ImageButton") do
		SetProperty(X,"AnchorPoint",Vector2.xAxis)
		SetProperty(X,"BackgroundTransparency",1)
		SetProperty(X,"Image","rbxassetid://104761038953301")
		SetProperty(X,"Position",X_Button_Pos)
		SetProperty(X,"Size",X_Button_Size)
		SetProperty(X,"ZIndex",11)
		ImageButton_Hover(X)
		Connect(GetProperty(X,"MouseButton1Click"),function():()
			Destroy(WindowPopUp)
		end)
		SetProperty(X,"Parent",WindowPopUp)
	end
	local Title = Instance.new("TextLabel") do
		SetProperty(Title,"BackgroundTransparency",1)
		SetProperty(Title,"FontFace",Window_Font)
		SetProperty(Title,"Position",UDim2_fromOffset_10_0)
		SetProperty(Title,"Size",Window_Title_Size)
		SetProperty(Title,"TextColor3",BrightText)
		SetProperty(Title,"Text",Title_Text)
		SetProperty(Title,"TextSize",25)
		SetProperty(Title,"ClipsDescendants",true)
		SetProperty(Title,"TextTruncate",Enum.TextTruncate.SplitWord)
		SetProperty(Title,"TextXAlignment",Enum.TextXAlignment.Left)
		SetProperty(Title,"ZIndex",11)
		SetProperty(Title,"Parent",WindowPopUp)
	end
	--[Children] {
	local UITextSizeConstraint = Instance.new("UITextSizeConstraint") do
		SetProperty(UITextSizeConstraint,"MaxTextSize",20)
		SetProperty(UITextSizeConstraint,"Parent",Title)
	end
	--}
	local Window = Instance.new("Frame") do
		SetProperty(Window,"BackgroundColor3",Color3_White)
		SetProperty(Window,"BorderSizePixel",0)
		SetProperty(Window,"Position",Window_Pos)
		SetProperty(Window,"Size",Window_Size)
		SetProperty(Window,"ZIndex",9)
		SetProperty(Window,"Parent",WindowPopUp)
	end
	do--Visuals only
		--[Children] {
		local UIStroke = Instance.new("UIStroke") do
			SetProperty(UIStroke,"BorderOffset",UDim_new_0_2)
			SetProperty(UIStroke,"Transparency",0.9)
			SetProperty(UIStroke,"ZIndex",9)
			SetProperty(UIStroke,"Parent",Window)
		end
		local UIStroke_1 = Instance.new("UIStroke") do
			SetProperty(UIStroke_1,"BorderOffset",UDim_new_0_1)
			SetProperty(UIStroke_1,"Transparency",0.75)
			SetProperty(UIStroke_1,"ZIndex",9)
			SetProperty(UIStroke_1,"Parent",Window)
		end
		local UIStroke_2 = Instance.new("UIStroke") do
			SetProperty(UIStroke_2,"Transparency",0.5)
			SetProperty(UIStroke_2,"ZIndex",9)
			SetProperty(UIStroke_2,"Parent",Window)
		end
		local UIStroke_3 = Instance.new("UIStroke") do
			SetProperty(UIStroke_3,"BorderOffset",UDim_new_0_3)
			SetProperty(UIStroke_3,"Transparency",0.95)
			SetProperty(UIStroke_3,"ZIndex",9)
			SetProperty(UIStroke_3,"Parent",Window)
		end
		local UIGradient = Instance.new("UIGradient") do
			SetProperty(UIGradient,"Color",Window_Gradient)
			SetProperty(UIGradient,"Rotation",69)
			SetProperty(UIGradient,"Parent",Window)
		end

		local UIGradient_1 = Instance.new("UIGradient") do
			SetProperty(UIGradient_1,"Color",Window_Bar_Gradient)
			SetProperty(UIGradient_1,"Rotation",90)
			SetProperty(UIGradient_1,"Parent",WindowPopUp)
		end
		local UIStroke_4 = Instance.new("UIStroke") do
			SetProperty(UIStroke_4,"BorderOffset",UDim_new_0_2)
			SetProperty(UIStroke_4,"Transparency",0.9)
			SetProperty(UIStroke_4,"ZIndex",9)
			SetProperty(UIStroke_4,"Parent",WindowPopUp)
		end
		local UIStroke_5 = Instance.new("UIStroke") do
			SetProperty(UIStroke_5,"BorderOffset",UDim_new_0_1)
			SetProperty(UIStroke_5,"Transparency",0.75)
			SetProperty(UIStroke_5,"ZIndex",9)
			SetProperty(UIStroke_5,"Parent",WindowPopUp)
		end
		local UIStroke_6 = Instance.new("UIStroke") do
			SetProperty(UIStroke_6,"Transparency",0.5)
			SetProperty(UIStroke_6,"ZIndex",9)
			SetProperty(UIStroke_6,"Parent",WindowPopUp)
		end
		local UIStroke_7 = Instance.new("UIStroke") do
			SetProperty(UIStroke_7,"BorderOffset",UDim_new_0_3)
			SetProperty(UIStroke_7,"Transparency",0.95)
			SetProperty(UIStroke_7,"ZIndex",9)
			SetProperty(UIStroke_7,"Parent",WindowPopUp)
		end
	end
	--}
	task.defer(SetProperty,WindowPopUp,"Parent",Main)

	return Window,WindowPopUp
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
		SetProperty(Warning_Text,"AnchorPoint",Vector2_Half_Zero)
		SetProperty(Warning_Text,"BackgroundTransparency",1)
		SetProperty(Warning_Text,"FontFace",Font_)
		SetProperty(Warning_Text,"Position",AreYouSure_Pos)
		SetProperty(Warning_Text,"Size",AreYouSure_Size)
		SetProperty(Warning_Text,"Text",Text)
		SetProperty(Warning_Text,"TextColor3",Color3_Black)
		SetProperty(Warning_Text,"TextScaled",true)
		SetProperty(Warning_Text,"ZIndex",10)
		SetProperty(Warning_Text,"Parent",Window)
	end
	local Warning = Instance.new("ImageLabel") do
		SetProperty(Warning,"AnchorPoint",Vector2_Half)
		SetProperty(Warning,"BackgroundTransparency",1)
		SetProperty(Warning,"Image",Icon)
		SetProperty(Warning,"Position",Warning_Pos)
		SetProperty(Warning,"Size",Warning_Size)
		SetProperty(Warning,"ZIndex",10)
	end
	--[Children] {
	local UISizeConstraint = Instance.new("UISizeConstraint") do
		SetProperty(UISizeConstraint,"MaxSize",CacheArray[2])
		SetProperty(UISizeConstraint,"Parent",Warning)
	end
	local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint",Warning)
	--}
	SetProperty(Warning,"Parent",Window)

	local Ok = Instance.new("TextButton") do
		SetProperty(Ok,"AnchorPoint",Vector2_Half_One)
		SetProperty(Ok,"BackgroundColor3",Color3_White)
		SetProperty(Ok,"BorderSizePixel",0)
		SetProperty(Ok,"FontFace",Font_)
		SetProperty(Ok,"Position",Ok_Pos)
		SetProperty(Ok,"Size",Ok_Size)
		SetProperty(Ok,"Text","Ok")
		SetProperty(Ok,"TextColor3",Color3_Black)
		SetProperty(Ok,"TextSize",50)
		SetProperty(Ok,"ZIndex",10)
	end
	--[Children] {
	local UIGradient = Instance.new("UIGradient") do
		SetProperty(UIGradient,"Color",Window_Gradient)
		SetProperty(UIGradient,"Rotation",-90)
		SetProperty(UIGradient,"Parent",Ok)
	end
	local UIStroke = Instance.new("UIStroke") do
		SetProperty(UIStroke,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(UIStroke,"BorderOffset",UDim_new_0_2)
		SetProperty(UIStroke,"Transparency",0.9)
		SetProperty(UIStroke,"ZIndex",9)
		SetProperty(UIStroke,"Parent",Ok)
	end
	local UIStroke_1 = Instance.new("UIStroke") do
		SetProperty(UIStroke_1,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(UIStroke_1,"BorderOffset",UDim_new_0_1)
		SetProperty(UIStroke_1,"Transparency",0.75)
		SetProperty(UIStroke_1,"ZIndex",9)
		SetProperty(UIStroke_1,"Parent",Ok)
	end
	local UIStroke_2 = Instance.new("UIStroke") do
		SetProperty(UIStroke_2,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(UIStroke_2,"Transparency",0.5)
		SetProperty(UIStroke_2,"ZIndex",9)
		SetProperty(UIStroke_2,"Parent",Ok)
	end
	local UIStroke_3 = Instance.new("UIStroke") do
		SetProperty(UIStroke_3,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(UIStroke_3,"BorderOffset",UDim_new_0_3)
		SetProperty(UIStroke_3,"Transparency",0.95)
		SetProperty(UIStroke_3,"ZIndex",9)
		SetProperty(UIStroke_3,"Parent",Ok)
	end
	SetProperty(Ok,"Parent",Window)
	return Ok
end


local Actions_SavedCode = Instance.new("TextLabel") do
	SetProperty(Actions_SavedCode,"BackgroundTransparency",1)
	SetProperty(Actions_SavedCode,"FontFace",Font_)
	SetProperty(Actions_SavedCode,"Position",CacheArray[23])
	SetProperty(Actions_SavedCode,"Size",UDim2.new(1,-114,0,30))
	SetProperty(Actions_SavedCode,"TextColor3",BrightText)
	SetProperty(Actions_SavedCode,"TextSize",30)
	SetProperty(Actions_SavedCode,"ClipsDescendants",true)
	SetProperty(Actions_SavedCode,"TextXAlignment",Enum.TextXAlignment.Left)
	SetProperty(Actions_SavedCode,"TextTruncate",Enum.TextTruncate.SplitWord)
	SetProperty(Actions_SavedCode,"Text","")
	SetProperty(Actions_SavedCode,"ZIndex",4)
	SetProperty(Actions_SavedCode,"Parent",temp6)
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


local RegisterCodeSave = function(Name:string,Code:string):()
	local SetProperty = SetProperty
	local GetProperty = GetProperty
	local Connect = Connect
	local Once = Once
	Registered_CodeSaves[Name]=Code
	local sizeStack = Stack_CodeSave+1
	Stack_CodeSave=sizeStack
	SetProperty(List,"CanvasSize",UDim2.fromOffset(0,sizeStack*30))

	local OptionCode = Instance.new("ImageButton") do
		SetProperty(OptionCode,"BackgroundColor3",TabColor)
		SetProperty(OptionCode,"BorderSizePixel",0)
		--SetProperty(OptionCode,"Name","OptionCode")
		SetProperty(OptionCode,"Size",UDim2_new_1_i12_0_30)
		SetProperty(OptionCode,"ZIndex",3)
	end
	Connect(GetProperty(OptionCode,"MouseButton1Click"),function():()
		local _Selected_Color_Window = Selected_Color_Window
		if _Selected_Color_Window then
			SetProperty(_Selected_Color_Window,"BackgroundColor3",TabColor)
		end
		SetProperty(OptionCode,"BackgroundColor3",SelectionColor)
		Selected_Color_Window=OptionCode
		local Name = Name
		Selected_Color_Key=Name
		SetProperty(Actions_SavedCode,"Text",Name)
	end)
	table.insert(Array_Tab,OptionCode)
	local Name_lower = string.lower(Name)
	CodeSave_ForSearch[Name_lower]=OptionCode
	--[Children] {
	local OptionCode_Stroke = Instance.new("UIStroke") do
		SetProperty(OptionCode_Stroke,"Color",StrokeColor)
		SetProperty(OptionCode_Stroke,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(OptionCode_Stroke,"BorderStrokePosition",Enum.BorderStrokePosition.Center)
		SetProperty(OptionCode_Stroke,"Parent",OptionCode)
	end
	table.insert(Array_Stroke,OptionCode_Stroke)


	local Title = Instance.new("TextLabel") do
		SetProperty(Title,"BackgroundTransparency",1)
		SetProperty(Title,"FontFace",Font_)
		SetProperty(Title,"Position",UDim2_fromOffset_10_0)
		SetProperty(Title,"Size",UDim2_new_1_i10_1_0)
		SetProperty(Title,"TextColor3",BrightText)
		SetProperty(Title,"ClipsDescendants",true)
		SetProperty(Title,"TextSize",30)
		SetProperty(Title,"TextTruncate",Enum.TextTruncate.SplitWord)
		SetProperty(Title,"Text",Name)
		SetProperty(Title,"TextXAlignment",Enum.TextXAlignment.Left)
		SetProperty(Title,"ZIndex",4)
		SetProperty(Title,"Parent",OptionCode)
	end
	table.insert(Array_BrightText,Title)
	Once(GetProperty(OptionCode,"Destroying"),function():()
		local needle = table.find(Array_Stroke,OptionCode_Stroke)::number
		table.remove(Array_Stroke,needle)
		needle = table.find(Array_BrightText,Title)::number
		table.remove(Array_BrightText,needle)
	end)

	SetProperty(OptionCode,"Parent",List)
	if Code~="" then
		task.spawn(__RegisterCodeSave_Deffered_Compile,Name,Code)
		return
	end
	CodeSave_compiled[Name] = {}
end

local OpenScriptDocumentAsync = GetProperty(ScriptEditorService,"OpenScriptDocumentAsync")::(ScriptEditorService,script:LuaSourceContainer,options:{
	Temporary:boolean?;
	HighlightRange:{Start:{Line:number,Character:number},End:{Line:number,Character:number}}?
}?)->(boolean,string?)
local GetEditorSource = GetProperty(ScriptEditorService,"GetEditorSource")::(ScriptEditorService,script:LuaSourceContainer)->string

local temp5 = UDim2.fromOffset(30,30)

--Delete Script
temp2 = Instance.new("ImageButton") do
	SetProperty(temp2,"AnchorPoint",Vector2.xAxis)
	SetProperty(temp2,"BackgroundTransparency",1)
	SetProperty(temp2,"Image","rbxassetid://90311334043956")
	SetProperty(temp2,"Position",CacheArray[47])
	SetProperty(temp2,"Size",temp5)
	SetProperty(temp2,"ZIndex",4)
	ImageButton_Hover(temp2)
	SetProperty(temp2,"Parent",temp6)
end
Connect(GetProperty(temp2,"MouseButton1Click"),function():()
	local SetProperty = SetProperty
	local _Selected_Color_Key = Selected_Color_Key
	if not _Selected_Color_Key then
		local Window,Bar = CreateWindow("Deletion Request")
		SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
		local Ok = CreateWarningWindow(Window,"No target is selected!","rbxassetid://101266206703626")
		--}
		Once(GetProperty(Ok,"MouseButton1Click"),function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://134189051248016",2)
		task.delay(5,Destroy,Bar)
		return 
	end

	local _Selected_Color_Window = Selected_Color_Window
	local Window,Bar = CreateWindow("Deletion Request")
	SetProperty(Bar,"ZIndex",ZIndex_Focus+1)

	local Ok = CreateWarningWindow(Window,"Are you sure want to permanently delete \""..(_Selected_Color_Key::string).."\"?","rbxassetid://101266206703626")

	--}
	Once(GetProperty(Ok,"MouseButton1Click"),function():()
		PlaySound("rbxassetid://135757009748193",1)
		Destroy(Bar)
		local sizeStack = Stack_CodeSave-1
		Stack_CodeSave=sizeStack
		SetProperty(List,"CanvasSize",UDim2.fromOffset(0,sizeStack*30))
		Destroy(_Selected_Color_Window::ImageButton)
		local _Selected_Color_Key = _Selected_Color_Key::string
		Registered_CodeSaves[_Selected_Color_Key]=nil
		CodeSave_ForSearch[string.lower(_Selected_Color_Key)]=nil
		CodeSave_compiled[_Selected_Color_Key]=nil
		if Selected_Color_Key==_Selected_Color_Key then
			Selected_Color_Window=nil
			Selected_Color_Key=nil
			SetProperty(Actions_SavedCode,"Text","")
		end
		local script = CodeSave_liveEdits[_Selected_Color_Key::string]::LuaSourceContainer?
		if script then
			Destroy(script)
		end
	end)

end)


--SaveScript
temp2 = Instance.new("ImageButton") do
	SetProperty(temp2,"AnchorPoint",Vector2.xAxis)
	SetProperty(temp2,"BackgroundTransparency",1)
	SetProperty(temp2,"Image","rbxassetid://114795859731835")
	SetProperty(temp2,"Position",UDim2.new(1,-74,0,60))
	SetProperty(temp2,"Size",temp5)
	SetProperty(temp2,"ZIndex",4)
	ImageButton_Hover(temp2)
	SetProperty(temp2,"Parent",temp6)
end
Connect(GetProperty(temp2,"MouseButton1Click"),function():()
	local SetProperty = SetProperty
	local _Selected_Color_Key = Selected_Color_Key
	if not _Selected_Color_Key then
		local Window,Bar = CreateWindow("Script Save")
		SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
		local Ok = CreateWarningWindow(Window,"No target is selected!","rbxassetid://101266206703626")

		--}
		Once(GetProperty(Ok,"MouseButton1Click"),function():()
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
		SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
		local Ok = CreateWarningWindow(Window,"No live changes detected!","rbxassetid://101266206703626")
		Once(GetProperty(Ok,"MouseButton1Click"),function():()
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
		SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
		local Ok = CreateWarningWindow(Window,"Success!","rbxassetid://116737068396089")
		Once(GetProperty(Ok,"MouseButton1Click"),function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://118264684563077",1)
		task.delay(5,Destroy,Bar)
	end
end)
--ScriptOpen
temp2 = Instance.new("ImageButton") do
	SetProperty(temp2,"AnchorPoint",Vector2.xAxis)
	SetProperty(temp2,"BackgroundTransparency",1)
	SetProperty(temp2,"Image","rbxassetid://133096250636992")
	SetProperty(temp2,"Position",UDim2.new(1,-44,0,60))
	SetProperty(temp2,"Size",temp5)
	SetProperty(temp2,"ZIndex",4)
	ImageButton_Hover(temp2)
	SetProperty(temp2,"Parent",temp6)
end
Connect(GetProperty(temp2,"MouseButton1Click"),function():()
	local SetProperty = SetProperty
	local _Selected_Color_Key = Selected_Color_Key
	if not _Selected_Color_Key then
		local Window,Bar = CreateWindow("Script Open")
		SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
		local Ok = CreateWarningWindow(Window,"No target is selected!","rbxassetid://101266206703626")
		Once(GetProperty(Ok,"MouseButton1Click"),function():()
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
	SetProperty(script,"Name","Script:".._Selected_Color_Key.."_"..UserName)
	SetProperty(script,"Archivable",false)
	SetProperty(script,"Parent",game)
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
SetProperty(temp,"Color",StrokeColor)
table.insert(Array_Stroke,temp)
local Search_Code = Instance.new("TextBox") do
	SetProperty(Search_Code,"BackgroundTransparency",1)
	SetProperty(Search_Code,"FontFace",Font_)
	--SetProperty(Search_Code,"Name","Search_Code")
	SetProperty(Search_Code,"PlaceholderText","Search 🔍")
	SetProperty(Search_Code,"Position",CacheArray[24])
	SetProperty(Search_Code,"Size",CacheArray[51])
	SetProperty(Search_Code,"Text","")
	SetProperty(Search_Code,"TextColor3",BrightText)
	SetProperty(Search_Code,"TextSize",25)
	SetProperty(Search_Code,"ClipsDescendants",true)
	table.insert(Array_BrightText,Search_Code)

	SetProperty(Search_Code,"ZIndex",3)
	SetProperty(Search_Code,"Parent",temp6)
end
--}
Connect(GetPropertyChangedSignal(Search_Code,"Text"),function():()
	local text = string.lower(GetProperty(Search_Code,"Text"))
	for i,v in FindBestGuess(text,CodeSave_ForSearch,Stack_CodeSave) do
		SetProperty(v,"LayoutOrder",i)
	end
end)

local UDim_new_1_0 = UDim.new(1,0)
--temp6 = CacheArray[5]

--NewCodeSnippet
temp = Instance.new("TextButton") do
	SetProperty(temp,"AnchorPoint",Vector2.one)
	SetProperty(temp,"BackgroundColor3",TabColor)
	table.insert(Array_Tab,temp)
	SetProperty(temp,"BorderSizePixel",0)
	SetProperty(temp,"FontFace",Font_)
	--SetProperty(NewCodeSnippet,"Name","NewCodeSnippet")
	SetProperty(temp,"Position",CacheArray[52])
	SetProperty(temp,"Size",CacheArray[5])
	SetProperty(temp,"Text","+")
	SetProperty(temp,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp)
	SetProperty(temp,"TextSize",50)
	SetProperty(temp,"ZIndex",2)
	SetProperty(temp,"Parent",temp6)
end
temp2 = Instance.new("UICorner") do
	SetProperty(temp2,"CornerRadius",UDim_new_1_0)
	SetProperty(temp2,"Parent",temp)
end
temp2 = Instance.new("UIStroke") do
	SetProperty(temp2,"Color",BrightText)
	table.insert(Array_ColorStroke,temp2)
	SetProperty(temp2,"Thickness",2)
	SetProperty(temp2,"Parent",temp)
end

Connect(GetProperty(temp,"MouseButton1Click"),function():()
	local SetProperty = SetProperty
	local Connect = Connect
	local Window,Bar = CreateWindow("Create Code Save")
	SetProperty(Bar,"ZIndex",ZIndex_Focus+1)

	local Ok = Instance.new("TextButton") do
		SetProperty(Ok,"AnchorPoint",Vector2_Half_One)
		SetProperty(Ok,"BackgroundColor3",Color3_White)
		SetProperty(Ok,"BorderSizePixel",0)
		SetProperty(Ok,"FontFace",Font_)
		SetProperty(Ok,"Position",Ok_Pos)
		SetProperty(Ok,"Size",Ok_Size)
		SetProperty(Ok,"Text","Ok")
		SetProperty(Ok,"TextColor3",Color3_Black)
		SetProperty(Ok,"TextSize",50)
		SetProperty(Ok,"ZIndex",10)
	end
	--[Children] {
	do--Visual instances
		local temp3 = Instance.new("UIGradient") do
			SetProperty(temp3,"Color",Window_Gradient)
			SetProperty(temp3,"Rotation",-90)
			SetProperty(temp3,"Parent",Ok)
		end
		temp3 = Instance.new("UIStroke") do
			SetProperty(temp3,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
			SetProperty(temp3,"BorderOffset",UDim_new_0_2)
			SetProperty(temp3,"Transparency",0.9)
			SetProperty(temp3,"ZIndex",9)
			SetProperty(temp3,"Parent",Ok)
		end
		temp3 = Instance.new("UIStroke") do
			SetProperty(temp3,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
			SetProperty(temp3,"BorderOffset",UDim_new_0_1)
			SetProperty(temp3,"Transparency",0.75)
			SetProperty(temp3,"ZIndex",9)
			SetProperty(temp3,"Parent",Ok)
		end
		temp3 = Instance.new("UIStroke") do
			SetProperty(temp3,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
			SetProperty(temp3,"Transparency",0.5)
			SetProperty(temp3,"ZIndex",9)
			SetProperty(temp3,"Parent",Ok)
		end
		temp3 = Instance.new("UIStroke") do
			SetProperty(temp3,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
			SetProperty(temp3,"BorderOffset",UDim_new_0_3)
			SetProperty(temp3,"Transparency",0.95)
			SetProperty(temp3,"ZIndex",9)
			SetProperty(temp3,"Parent",Ok)
		end
	end
	local InputField = Instance.new("TextBox") do
		SetProperty(InputField,"AnchorPoint",Vector2_Half_Zero)
		SetProperty(InputField,"BackgroundColor3",Color3_White)
		SetProperty(InputField,"BorderSizePixel",0)
		SetProperty(InputField,"FontFace",Font_)
		SetProperty(InputField,"PlaceholderText","Type Name here")
		SetProperty(InputField,"Position",AreYouSure_Pos)
		SetProperty(InputField,"Size",CacheArray[27])
		SetProperty(InputField,"Text","")
		SetProperty(InputField,"TextColor3",Color3_Black)
		SetProperty(InputField,"TextSize",40)
		SetProperty(InputField,"ClipsDescendants",true)
		SetProperty(InputField,"ClearTextOnFocus",false)
		SetProperty(InputField,"ZIndex",10)
	end
	do--Visual instances
		local temp3 = Instance.new("UIGradient") do
			SetProperty(temp3,"Color",Window_Gradient)
			SetProperty(temp3,"Rotation",-90)
			SetProperty(temp3,"Parent",InputField)
		end
		temp3 = Instance.new("UIStroke") do
			SetProperty(temp3,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
			SetProperty(temp3,"BorderOffset",UDim_new_0_2)
			SetProperty(temp3,"Transparency",0.9)
			SetProperty(temp3,"ZIndex",9)
			SetProperty(temp3,"Parent",InputField)
		end
		temp3 = Instance.new("UIStroke") do
			SetProperty(temp3,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
			SetProperty(temp3,"BorderOffset",UDim_new_0_1)
			SetProperty(temp3,"Transparency",0.75)
			SetProperty(temp3,"ZIndex",9)
			SetProperty(temp3,"Parent",InputField)
		end
		temp3 = Instance.new("UIStroke") do
			SetProperty(temp3,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
			SetProperty(temp3,"Transparency",0.5)
			SetProperty(temp3,"ZIndex",9)
			SetProperty(temp3,"Parent",InputField)
		end
		temp3 = Instance.new("UIStroke") do
			SetProperty(temp3,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
			SetProperty(temp3,"BorderOffset",UDim_new_0_3)
			SetProperty(temp3,"Transparency",0.95)
			SetProperty(temp3,"ZIndex",9)
			SetProperty(temp3,"Parent",InputField)
		end
	end

	Connect(GetProperty(Ok,"MouseButton1Click"),function():()
		PlaySound("rbxassetid://135757009748193",1)
		local SetProperty = SetProperty
		local text = string.sub(GetProperty(InputField,"Text")::string,1,255)
		if Registered_CodeSaves[text] or CodeSave_ForSearch[string.lower(text)] then
			warn("[PrePack]: This name already exists!")
			local _Window,_Bar = CreateWindow("Duplicate Name Error")
			SetProperty(_Bar,"ZIndex",ZIndex_Focus+1)
			local _Ok = CreateWarningWindow(_Window,"The current key: \""..text.."\" already exists!","rbxassetid://101266206703626")


			Once(GetProperty(_Ok,"MouseButton1Click"),function():()
				Destroy(_Bar)
			end)
			PlaySound("rbxassetid://134189051248016",2)
			task.delay(5,Destroy,_Bar)
			return
		end
		RegisterCodeSave(text,"")
		Destroy(Bar)
	end)

	SetProperty(Ok,"Parent",Window)
	SetProperty(InputField,"Parent",Window)
end)

--SavedBinaryLayout
local temp7 = Instance.new("Frame") do
	SetProperty(temp7,"BackgroundTransparency",1)
	--SetProperty(SavedBinaryLayout,"Name","SavedBinaryLayout")
	SetProperty(temp7,"Position",CacheArray[28])
	SetProperty(temp7,"Size",CacheArray[17])
	SetProperty(temp7,"Parent",Templates)
end
temp = Instance.new("Frame") do
	SetProperty(temp,"BorderColor3",StrokeColor)
	SetProperty(temp,"BackgroundColor3",TabColor)
	SetProperty(temp,"Position",CacheArray[21])
	SetProperty(temp,"Size",CacheArray[46])
	SetProperty(temp,"ZIndex",1)
	SetProperty(temp,"Parent",temp7)
end
table.insert(Array_Tab,temp)
local Actions_BanaryLayout = Instance.new("TextLabel") do
	SetProperty(Actions_BanaryLayout,"BackgroundTransparency",1)
	SetProperty(Actions_BanaryLayout,"FontFace",Font_)
	SetProperty(Actions_BanaryLayout,"Position",CacheArray[23])
	SetProperty(Actions_BanaryLayout,"Size",UDim2.new(1,-54,0,30))
	SetProperty(Actions_BanaryLayout,"TextColor3",BrightText)
	SetProperty(Actions_BanaryLayout,"TextSize",30)
	SetProperty(Actions_BanaryLayout,"ClipsDescendants",true)
	SetProperty(Actions_BanaryLayout,"TextXAlignment",Enum.TextXAlignment.Left)
	SetProperty(Actions_BanaryLayout,"TextTruncate",Enum.TextTruncate.SplitWord)
	SetProperty(Actions_BanaryLayout,"Text","")
	SetProperty(Actions_BanaryLayout,"ZIndex",4)
	SetProperty(Actions_BanaryLayout,"Parent",temp7)
end
table.insert(Array_BrightText,Actions_BanaryLayout)
--[Children] {
local List_1 = Instance.new("ScrollingFrame") do
	table.insert(Array_ScrollingFrame,List_1)
	SetProperty(List_1,"Active",true)
	SetProperty(List_1,"BackgroundTransparency",1)
	--SetProperty(List_1,"Name","List")
	SetProperty(List_1,"Position",CacheArray[19])
	SetProperty(List_1,"ScrollBarImageTransparency",1)
	SetProperty(List_1,"ScrollingEnabled",false)
	SetProperty(List_1,"Size",CacheArray[45])
	SetProperty(List_1,"ZIndex",2)
	SetProperty(List_1,"Parent",temp7)
end
--[Children] {
temp = Instance.new("UIStroke")
SetProperty(temp,"Color",StrokeColor)
table.insert(Array_Stroke,temp)
SetProperty(temp,"Parent",List_1)
temp = Instance.new("UIListLayout") do
	SetProperty(temp,"SortOrder",Enum.SortOrder.LayoutOrder)
	SetProperty(temp,"Parent",List_1)
end


temp = Instance.new("UIStroke")
SetProperty(temp,"Color",StrokeColor)
table.insert(Array_Stroke,temp)
SetProperty(temp,"Parent",temp7)
--BinaryLayout
temp = Instance.new("TextLabel") do
	SetProperty(temp,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp)
	SetProperty(temp,"BackgroundTransparency",1)
	SetProperty(temp,"FontFace",Font_)
	--SetProperty(BinaryLayout,"Name","BinaryLayout")
	SetProperty(temp,"Position",CacheArray[18])
	SetProperty(temp,"Size",CacheArray[44])
	SetProperty(temp,"Text","Binary Layout")
	SetProperty(temp,"TextColor3",BrightText)
	SetProperty(temp,"TextSize",40)
	SetProperty(temp,"ClipsDescendants",true)
	table.insert(Array_BrightText,temp)

	SetProperty(temp,"TextXAlignment",Enum.TextXAlignment.Left)
	SetProperty(temp,"ZIndex",2)
	SetProperty(temp,"Parent",temp7)
end






local LayoutEditor = Instance.new("Frame") do
	SetProperty(LayoutEditor,"BackgroundTransparency",1)
	--SetProperty(LayoutEditor,"Name","LayoutEditor")
	SetProperty(LayoutEditor,"ZIndex",-6)
	SetProperty(LayoutEditor,"Parent",Main)
end
--[Children] {
local List_2 = Instance.new("ScrollingFrame") do
	table.insert(Array_ScrollingFrame,List_2)
	SetProperty(List_2,"Active",true)
	SetProperty(List_2,"BackgroundTransparency",1)
	SetProperty(List_2,"CanvasSize",CacheArray[6])
	--SetProperty(List_2,"Name","List")
	SetProperty(List_2,"Position",CacheArray[19])
	SetProperty(List_2,"Size",CacheArray[29])
	SetProperty(List_2,"ScrollBarImageTransparency",1)
	SetProperty(List_2,"ScrollingEnabled",false)
	SetProperty(List_2,"ZIndex",-4)
	SetProperty(List_2,"Parent",LayoutEditor)
end
--[Children] {
temp = Instance.new("UIStroke") do
	SetProperty(temp,"Color",StrokeColor)
	table.insert(Array_Stroke,temp)
	SetProperty(temp,"Parent",List_2)
end
temp = Instance.new("UIListLayout") do
	SetProperty(temp,"SortOrder",Enum.SortOrder.LayoutOrder)
	SetProperty(temp,"Parent",List_2)
end



temp = Instance.new("TextLabel") do
	SetProperty(temp,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp)
	SetProperty(temp,"BackgroundTransparency",1)
	SetProperty(temp,"FontFace",Font_)
	--SetProperty(BinaryLayout_1,"Name","BinaryLayout")
	SetProperty(temp,"Position",CacheArray[18])
	SetProperty(temp,"Size",UDim2.new(1,-100,0,50))
	SetProperty(temp,"Text","Layout Editor")
	SetProperty(temp,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp)
	SetProperty(temp,"TextSize",40)
	SetProperty(temp,"ClipsDescendants",true)
	SetProperty(temp,"TextXAlignment",Enum.TextXAlignment.Left)
	SetProperty(temp,"ZIndex",-5)
	SetProperty(temp,"Parent",LayoutEditor)
end



--Separator
temp2 = Instance.new("Frame") do
	SetProperty(temp2,"BackgroundColor3",TabColor)
	SetProperty(temp2,"BorderColor3",StrokeColor)
	table.insert(Array_Tab,temp2)
	table.insert(Array_ScrollingFrame,temp2)
	--SetProperty(Separator,"Name","Separator")
	SetProperty(temp2,"Position",CacheArray[21])
	SetProperty(temp2,"Size",CacheArray[52])
	SetProperty(temp2,"ZIndex",-5)
	SetProperty(temp2,"Parent",LayoutEditor)
end
--[Children] {
--FormatLabel
temp = Instance.new("Frame") do
	SetProperty(temp,"BackgroundTransparency",1)
	--SetProperty(FormatLabel,"Name","FormatLabel")
	SetProperty(temp,"Size",UDim2.new(1,-14,1,0))
	SetProperty(temp,"ZIndex",-4)
	SetProperty(temp,"Parent",temp2)
end
--[Children] {
temp2 = Instance.new("UIListLayout") do
	SetProperty(temp2,"FillDirection",Enum.FillDirection.Horizontal)
	SetProperty(temp2,"SortOrder",Enum.SortOrder.LayoutOrder)
	SetProperty(temp2,"Parent",temp)
end
local temp4 = UDim2.new(0,5,0.8,0)
local KeyCount = Instance.new("TextLabel") do
	SetProperty(KeyCount,"TextColor3",BrightText)
	table.insert(Array_BrightText,KeyCount)
	SetProperty(KeyCount,"BackgroundTransparency",1)
	--SetProperty(KeyCount,"Name","KeyCount")
	SetProperty(KeyCount,"Size",CacheArray[30])
	SetProperty(KeyCount,"Text","0")
	SetProperty(KeyCount,"TextScaled",true)
	SetProperty(KeyCount,"ZIndex",-3)
	SetProperty(KeyCount,"Parent",temp)
end
temp3 = Instance.new("Frame") do
	SetProperty(temp3,"BackgroundTransparency",1)
	SetProperty(temp3,"Size",UDim2.new(0,8,1,0))
	SetProperty(temp3,"Parent",temp)
end
--[Children] {
temp2 = Instance.new("Frame") do
	SetProperty(temp2,"BackgroundColor3",BrightText)
	SetProperty(temp2,"BorderSizePixel",0)
	table.insert(Array_ColorFrame,temp2)
	SetProperty(temp2,"AnchorPoint",Vector2_Half)
	SetProperty(temp2,"Position",CacheArray[9])
	SetProperty(temp2,"Size",temp4)
	SetProperty(temp2,"ZIndex",-2)
	SetProperty(temp2,"Parent",temp3)
end
--}
temp2 = Instance.new("TextLabel") do
	SetProperty(temp2,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp2)
	SetProperty(temp2,"BackgroundTransparency",1)
	SetProperty(temp2,"FontFace",Font_)
	--SetProperty(temp2,"LayoutOrder",1)
	SetProperty(temp2,"Size",UDim2.new(0.2,-16,1,0))
	SetProperty(temp2,"Text","Key")
	SetProperty(temp2,"TextScaled",true)
	SetProperty(temp2,"ZIndex",-3)
	SetProperty(temp2,"Parent",temp)
end

temp3 = Instance.new("Frame") do
	SetProperty(temp3,"BackgroundTransparency",1)
	--SetProperty(temp3,"LayoutOrder",3)
	SetProperty(temp3,"Size",CacheArray[53])
	SetProperty(temp3,"Parent",temp)
end
--[Children] {
temp2 = Instance.new("Frame") do
	SetProperty(temp2,"BackgroundColor3",BrightText)
	SetProperty(temp2,"BorderSizePixel",0)
	table.insert(Array_ColorFrame,temp2)
	SetProperty(temp2,"AnchorPoint",Vector2_Half)
	SetProperty(temp2,"Position",CacheArray[9])
	SetProperty(temp2,"Size",temp4)
	SetProperty(temp2,"ZIndex",-2)
	SetProperty(temp2,"Parent",temp3)
end
--}
temp3 = Instance.new("TextLabel") do
	SetProperty(temp3,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp3)
	SetProperty(temp3,"BackgroundTransparency",1)
	SetProperty(temp3,"FontFace",Font_)
	--SetProperty(TextLabel_3,"LayoutOrder",5)
	SetProperty(temp3,"Size",UDim2.new(0.4,-16,1,0))
	SetProperty(temp3,"Text","Data Type")
	SetProperty(temp3,"TextScaled",true)
	SetProperty(temp3,"ZIndex",-3)
	SetProperty(temp3,"Parent",temp)
end
temp3 = Instance.new("Frame") do
	SetProperty(temp3,"BackgroundTransparency",1)
	--SetProperty(temp3,"LayoutOrder",6)
	SetProperty(temp3,"Size",CacheArray[53])
	SetProperty(temp3,"Parent",temp)
end
--[Children] {
temp2 = Instance.new("Frame") do
	SetProperty(temp2,"BackgroundColor3",BrightText)
	SetProperty(temp2,"BorderSizePixel",0)
	table.insert(Array_ColorFrame,temp2)
	SetProperty(temp2,"AnchorPoint",Vector2_Half)
	SetProperty(temp2,"Position",CacheArray[9])
	SetProperty(temp2,"Size",temp4)
	SetProperty(temp2,"ZIndex",-2)
	SetProperty(temp2,"Parent",temp3)
end
--}
temp3 = Instance.new("TextLabel") do
	SetProperty(temp3,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp3)
	SetProperty(temp3,"BackgroundTransparency",1)
	SetProperty(temp3,"FontFace",Font_)
	--SetProperty(temp3,"LayoutOrder",7)
	SetProperty(temp3,"Size",UDim2.new(0.3,-16,1,0))
	SetProperty(temp3,"Text","Default Value")
	SetProperty(temp3,"TextScaled",true)
	SetProperty(temp3,"ZIndex",-3)
	SetProperty(temp3,"Parent",temp)
end
temp3 = Instance.new("Frame") do
	SetProperty(temp3,"BackgroundTransparency",1)
	--SetProperty(temp3,"LayoutOrder",8)
	SetProperty(temp3,"Size",CacheArray[53])
	SetProperty(temp3,"Parent",temp)
end
--[Children] {
temp2 = Instance.new("Frame") do
	SetProperty(temp2,"BackgroundColor3",BrightText)
	SetProperty(temp2,"BorderSizePixel",0)
	table.insert(Array_ColorFrame,temp2)
	SetProperty(temp2,"AnchorPoint",Vector2_Half)
	SetProperty(temp2,"Position",CacheArray[9])
	SetProperty(temp2,"Size",temp4)
	SetProperty(temp2,"ZIndex",-2)
	SetProperty(temp2,"Parent",temp3)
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
			SetProperty(ByteConsumptionFields[i],"Text",str)
		elseif DataType=="U16 BitPack" then
			local rep = rep % 16
			local str = if rep==0 then "👑2" else "🧺"..tostring(rep)
			SetProperty(ByteConsumptionFields[i],"Text",str)
		elseif DataType=="U32 BitPack" then
			local rep = rep % 32
			local str = if rep==0 then "👑4" else "🧺"..tostring(rep)
			SetProperty(ByteConsumptionFields[i],"Text",str)
		end

		previous=DataType
	end
end
local Callback_OrderChange:typeof(IntegratedCallback_OrderChange)=IntegratedCallback_OrderChange

local Stack_LayoutFields = 0

local CreateLayoutField = function(Index:number,Key:string,DataType:string,DefaultValue:string,Layout:Layout):()
	local Font_ = Font_
	local SetProperty = SetProperty
	local GetProperty = GetProperty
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
		SetProperty(LayoutField,"BackgroundColor3",TabColor)
		SetProperty(LayoutField,"AutoButtonColor",false)
		SetProperty(LayoutField,"LayoutOrder",Index)
		SetProperty(LayoutField,"BorderColor3",StrokeColor)
		SetProperty(LayoutField,"Size",CacheArray[54])
		SetProperty(LayoutField,"ZIndex",-4)
		table.insert(Array_Tab,LayoutField)
		table.insert(Array_ScrollingFrame,LayoutField)
	end
	LiveBinaryFields[Index]=LayoutField
	Connect(GetProperty(LayoutField,"MouseButton1Click"),function():()
		local _SelectedBinaryField_Window = SelectedBinaryField_Window
		if _SelectedBinaryField_Window then
			SetProperty(_SelectedBinaryField_Window,"BackgroundColor3",TabColor)
		end
		SetProperty(LayoutField,"BackgroundColor3",SelectionColor)
		SelectedBinaryField_Window=LayoutField
		SelectedBinaryField_Index=Index
	end)

	--[Children] {
	local temp = Instance.new("UIListLayout") do
		SetProperty(temp,"FillDirection",Enum.FillDirection.Horizontal)
		SetProperty(temp,"SortOrder",Enum.SortOrder.LayoutOrder)
		SetProperty(temp,"Parent",LayoutField)
	end
	local temp1 = Instance.new("Frame") do
		SetProperty(temp1,"BackgroundTransparency",1)
		--SetProperty(Move_Frame,"Name","Move_Frame")
		SetProperty(temp1,"Size",CacheArray[30])
		SetProperty(temp1,"ZIndex",-3)
		SetProperty(temp1,"Parent",LayoutField)
	end
	--[Children] {
	local ByteConsumption = Instance.new("TextLabel") do
		SetProperty(ByteConsumption,"BackgroundTransparency",1)
		SetProperty(ByteConsumption,"FontFace",Font_)
		--SetProperty(ByteConsumption,"Name","ByteConsumption")
		SetProperty(ByteConsumption,"Size",CacheArray[31])
		SetProperty(ByteConsumption,"Text",ByteConsumption_LabelText[DataType] or "?")
		SetProperty(ByteConsumption,"TextColor3",BrightText)
		table.insert(Array_BrightText,ByteConsumption)
		ByteConsumptionFields[Index]=ByteConsumption
		SetProperty(ByteConsumption,"TextScaled",true)
		SetProperty(ByteConsumption,"ZIndex",-2)
		SetProperty(ByteConsumption,"Parent",temp1)
	end
	--Up
	temp = Instance.new("TextButton") do
		SetProperty(temp,"BackgroundTransparency",1)

		SetProperty(temp,"FontFace",Font_)
		--SetProperty(Up,"Name","Up")
		SetProperty(temp,"Position",CacheArray[32])
		SetProperty(temp,"Size",cache_UDim2_fromScale_0_25__0_5)
		SetProperty(temp,"Text","⬆️")
		SetProperty(temp,"TextScaled",true)
		SetProperty(temp,"ZIndex",-2)
		SetProperty(temp,"Parent",temp1)
	end
	local func = function(new_index:number):()
		Index=new_index
	end
	IndexChangedSignal[Index]=func

	Connect(GetProperty(temp,"MouseButton1Click"),function():()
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

		SetProperty(LayoutField,"LayoutOrder",Up)
		SetProperty(Peek,"LayoutOrder",Index)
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
		SetProperty(temp,"BackgroundTransparency",1)

		SetProperty(temp,"FontFace",Font_)
		--SetProperty(Down,"Name","Down")
		SetProperty(temp,"Position",CacheArray[77])
		SetProperty(temp,"Size",cache_UDim2_fromScale_0_25__0_5)
		SetProperty(temp,"Text","⬇️")
		SetProperty(temp,"TextScaled",true)
		SetProperty(temp,"ZIndex",-2)
		SetProperty(temp,"Parent",temp1)
	end
	Connect(GetProperty(temp,"MouseButton1Click"),function():()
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
		SetProperty(LayoutField,"LayoutOrder",Down)
		SetProperty(Peek,"LayoutOrder",Index)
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
		--SetProperty(temp1,"Active",true)
		SetProperty(temp1,"BackgroundTransparency",1)
		--SetProperty(FieldName_Name,"Name","FieldName_Name")
		SetProperty(temp1,"Size",CacheArray[33])
		SetProperty(temp1,"ZIndex",-3)
		SetProperty(temp1,"Parent",LayoutField)
	end
	local UDim2_new_1__i16__1__i16 = CacheArray[55]
	--[Children] {
	local FieldName = Instance.new("TextBox") do
		SetProperty(FieldName,"AnchorPoint",Vector2_Half)
		SetProperty(FieldName,"BackgroundColor3",InputFieldBackground)
		SetProperty(FieldName,"BorderColor3",InputFieldBorder)
		table.insert(Array_InputField,FieldName)
		table.insert(Array_FieldBorder,FieldName)
		SetProperty(FieldName,"FontFace",Font_)
		--SetProperty(FieldName,"Name","FieldName")
		SetProperty(FieldName,"PlaceholderText","Field Name")
		SetProperty(FieldName,"Position",CacheArray[9])
		SetProperty(FieldName,"Size",UDim2_new_1__i16__1__i16)
		SetProperty(FieldName,"ClearTextOnFocus",false)
		SetProperty(FieldName,"TextXAlignment",Enum.TextXAlignment.Left)
		SetProperty(FieldName,"Text",Key)
		SetProperty(FieldName,"TextColor3",BrightText)
		table.insert(Array_BrightText,FieldName)
		SetProperty(FieldName,"TextScaled",true)
		SetProperty(FieldName,"ZIndex",-2)
		SetProperty(FieldName,"Parent",temp1)
	end
	--}
	Connect(GetProperty(FieldName,"FocusLost"),function():()
		local text = string.sub(GetProperty(FieldName,"Text"),0,255)
		SetProperty(FieldName,"Text",text)
		Key = text
		RecompileStruct()
	end)

	local temp2 = Instance.new("Frame") do
		SetProperty(temp2,"BackgroundTransparency",1)
		--SetProperty(FieldDatatype,"Name","FieldDatatype")
		SetProperty(temp2,"Size",CacheArray[34])
		SetProperty(temp2,"ZIndex",-3)
		SetProperty(temp2,"Parent",LayoutField)
	end
	--[Children] {
	temp = Instance.new("TextButton") do
		SetProperty(temp,"AnchorPoint",CacheArray[4])
		SetProperty(temp,"BackgroundColor3",Color3_Blue)
		SetProperty(temp,"BorderSizePixel",0)
		SetProperty(temp,"FontFace",Font_)
		SetProperty(temp,"Position",CacheArray[56])
		SetProperty(temp,"Size",CacheArray[35])
		SetProperty(temp,"Text","?")
		SetProperty(temp,"TextColor3",Color3_White)
		SetProperty(temp,"TextScaled",true)
		SetProperty(temp,"ZIndex",-2)
		SetProperty(temp,"Parent",temp2)
	end
	Connect(GetProperty(temp,"MouseButton1Click"),function():()
		local Window,Bar = CreateWindow("Binary Layout Information")
		SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
		local Ok = CreateWarningWindow(Window,BinaryLayout_LabelText[DataType] or "?","rbxassetid://133096250636992")
		Once(GetProperty(Ok,"MouseButton1Click"),function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
	end)
	--[Children] {
	temp1 = Instance.new("UICorner") do
		SetProperty(temp1,"CornerRadius",UDim_new_1_0)
		SetProperty(temp1,"Parent",temp)
	end
	temp1 = Instance.new("UIStroke") do
		SetProperty(temp1,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp1,"Color",Color3_Blue_Click)
		SetProperty(temp1,"StrokeSizingMode",Enum.StrokeSizingMode.ScaledSize)
		SetProperty(temp1,"Thickness",0.1)
		SetProperty(temp1,"Parent",temp)
	end
	Instance.new("UIAspectRatioConstraint",temp)
	--}
	local UDim2_fromOffset_8_8 = CacheArray[25]
	local UDim2_new_0_9__i24__1__i16 = CacheArray[57]
	local DatatypeInput = Instance.new("TextBox") do
		SetProperty(DatatypeInput,"BackgroundTransparency",1)
		SetProperty(DatatypeInput,"ClearTextOnFocus",false)
		SetProperty(DatatypeInput,"FontFace",Font_)
		--SetProperty(DatatypeInput,"Name","DatatypeInput")
		SetProperty(DatatypeInput,"Position",UDim2_fromOffset_8_8)
		SetProperty(DatatypeInput,"Size",UDim2_new_0_9__i24__1__i16)
		SetProperty(DatatypeInput,"Text","")
		SetProperty(DatatypeInput,"TextColor3",Color3_Red)
		SetProperty(DatatypeInput,"TextScaled",true)
		SetProperty(DatatypeInput,"TextXAlignment",Enum.TextXAlignment.Left)
		SetProperty(DatatypeInput,"ZIndex",-1)
		SetProperty(DatatypeInput,"Parent",temp2)
	end

	local Datatype_Label = Instance.new("TextLabel") do
		SetProperty(Datatype_Label,"BackgroundColor3",InputFieldBackground)
		SetProperty(Datatype_Label,"BorderColor3",InputFieldBorder)
		table.insert(Array_InputField,Datatype_Label)
		table.insert(Array_FieldBorder,Datatype_Label)
		table.insert(Array_BrightText,Datatype_Label)
		SetProperty(Datatype_Label,"FontFace",Font_)
		--SetProperty(Datatype,"Name","Datatype")
		SetProperty(Datatype_Label,"Position",UDim2_fromOffset_8_8)
		SetProperty(Datatype_Label,"Size",UDim2_new_0_9__i24__1__i16)
		SetProperty(Datatype_Label,"Text",DataType)
		SetProperty(Datatype_Label,"TextColor3",BrightText)
		SetProperty(Datatype_Label,"TextScaled",true)
		SetProperty(Datatype_Label,"TextXAlignment",Enum.TextXAlignment.Left)
		SetProperty(Datatype_Label,"ZIndex",-2)
		SetProperty(Datatype_Label,"Parent",temp2)
	end



	local List_Options = {}::{[string]:TextButton}
	local _Options:ScrollingFrame

	Connect(GetProperty(DatatypeInput,"FocusLost"),function(enter:boolean):()
		SetProperty(Datatype_Label,"TextTransparency",0)
		RecompileStruct()
		SetProperty(ByteConsumption,"Text",ByteConsumption_LabelText[DataType] or "?")
		Callback_OrderChange(Layout,ByteConsumptionFields)
		if enter then
			Destroy(_Options)
			table.clear(List_Options)
			SetProperty(DatatypeInput,"Text","")
			return
		end
		task.delay(0.25,Destroy,_Options)
		table.clear(List_Options)
		SetProperty(DatatypeInput,"Text","")
	end)

	Connect(GetProperty(DatatypeInput,"Focused"),function():()
		local DatatypeInput = DatatypeInput
		SetProperty(Datatype_Label,"TextTransparency",0.75)
		local SetProperty = SetProperty
		local GetProperty = GetProperty
		local GetVector2 = GetVector2
		local InputObject_Get = InputObject_Get
		local size = CacheArray[51]
		local ButtonColor = ButtonColor
		local BrightText = BrightText
		local Once = Once
		local RecompileStruct = RecompileStruct

		local mouse_Y = GetVector2(GetRelativeMousePosition(Widget),"Y")::number
		local mid = GetVector2(GetProperty(Main,"AbsoluteSize"),"Y")*0.5
		local AbsolutePos = GetProperty(DatatypeInput,"AbsolutePosition")::Vector2
		local AbsoluteSize = GetProperty(DatatypeInput,"AbsoluteSize")::Vector2
		local AbsoluteSize_Y = GetVector2(AbsoluteSize,"Y")::number

		SetProperty(DatatypeInput,"Text",DataType)

		local Options = Instance.new("ScrollingFrame") do
			_Options=Options
			SetProperty(Options,"Active",true)
			SetProperty(Options,"BackgroundTransparency",1)
			SetProperty(Options,"ScrollBarImageTransparency",1)
			--SetProperty(Options,"ScrollingEnabled",false)
			SetProperty(Options,"Size",UDim2.fromOffset(GetVector2(AbsoluteSize,"X"),125))
			SetProperty(Options,"ZIndex",999)
			SetProperty(Options,"CanvasSize",UDim2.fromOffset(0,Datatypes__len*25))
		end


		--Connect(GetProperty(Options,"InputBegan"),function(input:InputObject):()
		--	if InputObject_Get(input,"UserInputType")~=Enum.UserInputType.MouseWheel then return end
		--	local dir = InputObject_Get(input,"Position").z::number
		--	SetProperty(Options,"CanvasPosition",Vector2.new(0,GetVector2(GetProperty(Options,"CanvasPosition"),"Y")+(25*dir)))
		--end)

		if mouse_Y < mid then
			SetProperty(Options,"Position",UDim2.fromOffset(GetVector2(AbsolutePos,"X"),GetVector2(AbsolutePos,"Y")+AbsoluteSize_Y))
		else
			SetProperty(Options,"Position",UDim2.fromOffset(GetVector2(AbsolutePos,"X"),GetVector2(AbsolutePos,"Y")))
			SetProperty(Options,"AnchorPoint",Vector2.yAxis)
		end
		--local UIListLayout = Instance.new("UIListLayout") do
		--	SetProperty(UIListLayout,"SortOrder",Enum.SortOrder.LayoutOrder)
		--	SetProperty(UIListLayout,"Parent",Options)
		--end

		local __Index = 0
		for i in Datatypes_Func_List do
			local Option = Instance.new("TextButton") do
				SetProperty(Option,"BackgroundColor3",ButtonColor)
				SetProperty(Option,"BorderSizePixel",0)
				SetProperty(Option,"FontFace",Font_)
				SetProperty(Option,"Size",size)
				SetProperty(Option,"Position",UDim2.fromOffset(0,__Index*25))
				SetProperty(Option,"TextColor3",BrightText)
				SetProperty(Option,"Text",i)
				SetProperty(Option,"ClipsDescendants",true)
				SetProperty(Option,"TextSize",20)
			end
			Once(GetProperty(Option,"MouseButton1Click"),function():()
				local i = i
				Destroy(Options)
				DataType=i
				SetProperty(Datatype_Label,"Text",i)
				RecompileStruct()
				SetProperty(ByteConsumption,"Text",ByteConsumption_LabelText[i] or "?")
				Callback_OrderChange(Layout,ByteConsumptionFields)
			end)
			List_Options[i]=Option
			SetProperty(Option,"Parent",Options)
			__Index+=1
		end

		SetProperty(Options,"Parent",Main)
	end)
	Connect(GetPropertyChangedSignal(DatatypeInput,"Text"),function():()
		local text = GetProperty(DatatypeInput,"Text")::string
		if text=="" then return end
		local _text = string.lower(text)
		local Results = FindBestGuess(_text,Datatypes_Lower_All,Datatypes__len)
		local res = Results[1]::string
		DataType=res
		SetProperty(Datatype_Label,"Text",res)
		for i,v in Results do
			--SetProperty(List_Options[v],"LayoutOrder",i)
			SetProperty(List_Options[v],"Position",UDim2.fromOffset(0,(i-1)*25))
		end
	end)


	--}
	temp2 = Instance.new("Frame") do
		SetProperty(temp2,"BackgroundTransparency",1)
		--SetProperty(FieldFallback,"Name","FieldFallback")
		SetProperty(temp2,"Size",CacheArray[36])
		SetProperty(temp2,"ZIndex",-3)
		SetProperty(temp2,"Parent",LayoutField)
	end
	--[Children] {
	local Fallback = Instance.new("TextBox") do
		SetProperty(Fallback,"AnchorPoint",Vector2_Half)
		SetProperty(Fallback,"BackgroundColor3",InputFieldBackground)
		SetProperty(Fallback,"BorderColor3",InputFieldBorder)
		table.insert(Array_FieldBorder,Fallback)
		table.insert(Array_InputField,Fallback)
		SetProperty(Fallback,"FontFace",Font_)
		SetProperty(Fallback,"ClearTextOnFocus",false)
		--SetProperty(Fallback,"Name","Fallback")
		SetProperty(Fallback,"PlaceholderText","Fallback Value")
		SetProperty(Fallback,"Position",CacheArray[9])
		SetProperty(Fallback,"Size",UDim2_new_1__i16__1__i16)
		SetProperty(Fallback,"Text",DefaultValue)
		SetProperty(Fallback,"TextColor3",BrightText)
		table.insert(Array_BrightText,Fallback)
		SetProperty(Fallback,"TextScaled",true)
		SetProperty(Fallback,"ZIndex",-2)
		SetProperty(Fallback,"Parent",temp2)
	end
	--}
	--}
	Connect(GetProperty(Fallback,"FocusLost"),function():()
		local text = string.sub(GetProperty(Fallback,"Text"),0,255)
		SetProperty(Fallback,"Text",text)
		DefaultValue = text
		RecompileStruct()
	end)




	Once(GetProperty(LayoutField,"Destroying"),function():()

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
	SetProperty(LayoutField,"Parent",List_2)
end


--[[Layout = {
	[number] = buffer{
		[U8][String] (Key);
		[U8][String] (datatype);
		[String] (Default Value)
	}
}]]
local RegisterBinaryLayout = function(Name:string,Layout:Layout):()

	local SetProperty = SetProperty
	local GetProperty = GetProperty
	local Connect = Connect
	local Once = Once
	Registered_BinaryLayout[Name]=Layout
	local sizeStack = Stack_BinaryLayout+1
	Stack_BinaryLayout=sizeStack
	SetProperty(List_1,"CanvasSize",UDim2.fromOffset(0,sizeStack*30))

	local OptionBinary = Instance.new("ImageButton") do
		SetProperty(OptionBinary,"BackgroundColor3",TabColor)
		SetProperty(OptionBinary,"BorderSizePixel",0)
		--SetProperty(OptionCode,"Name","OptionCode")
		SetProperty(OptionBinary,"Size",UDim2_new_1_i12_0_30)
		SetProperty(OptionBinary,"ZIndex",3)
	end
	Connect(GetProperty(OptionBinary,"MouseButton1Click"),function():()
		local _Selected_Color_Window_BinaryLayout = Selected_Color_Window_BinaryLayout
		if _Selected_Color_Window_BinaryLayout then
			SetProperty(_Selected_Color_Window_BinaryLayout,"BackgroundColor3",TabColor)
		end
		SetProperty(OptionBinary,"BackgroundColor3",SelectionColor)
		Selected_Color_Window_BinaryLayout=OptionBinary
		local Name = Name
		Selected_Color_Key_BinaryLayout=Name
		SetProperty(Actions_BanaryLayout,"Text",Name)
		for i,v in LiveBinaryFields do
			Destroy(v)
		end
		table.clear(LiveBinaryFields)
		local count = #Layout
		Stack_LayoutFields=count
		SetProperty(List_2,"CanvasSize",UDim2.fromOffset(0,count*50))
		SetProperty(KeyCount,"Text",tostring(count))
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
		SetProperty(OptionBinaryLayout_Stroke,"Color",StrokeColor)
		SetProperty(OptionBinaryLayout_Stroke,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(OptionBinaryLayout_Stroke,"BorderStrokePosition",Enum.BorderStrokePosition.Center)
		SetProperty(OptionBinaryLayout_Stroke,"Parent",OptionBinary)
	end
	table.insert(Array_Stroke,OptionBinaryLayout_Stroke)


	local Title = Instance.new("TextLabel") do
		SetProperty(Title,"BackgroundTransparency",1)
		SetProperty(Title,"FontFace",Font_)
		SetProperty(Title,"Position",UDim2_fromOffset_10_0)
		SetProperty(Title,"Size",UDim2_new_1_i10_1_0)
		SetProperty(Title,"TextColor3",BrightText)
		SetProperty(Title,"ClipsDescendants",true)
		SetProperty(Title,"TextSize",30)
		SetProperty(Title,"TextTruncate",Enum.TextTruncate.SplitWord)
		SetProperty(Title,"Text",Name)
		SetProperty(Title,"TextXAlignment",Enum.TextXAlignment.Left)
		SetProperty(Title,"ZIndex",4)
		SetProperty(Title,"Parent",OptionBinary)
	end
	table.insert(Array_BrightText,Title)
	Once(GetProperty(OptionBinary,"Destroying"),function():()
		local needle = table.find(Array_Stroke,OptionBinaryLayout_Stroke)::number
		table.remove(Array_Stroke,needle)
		needle = table.find(Array_BrightText,Title)::number
		table.remove(Array_BrightText,needle)
	end)

	SetProperty(OptionBinary,"Parent",List_1)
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

--SetProperty(List_1,"Size",CacheArray[45])

--SetProperty(List_2,"Position",UDim2.fromOffset(0,110))
--SetProperty(List_2,"ScrollBarImageColor3",Color3.new(0,0,0))
--SetProperty(List_2,"Size",CacheArray[29])

local Search_Layout = Instance.new("TextBox") do
	SetProperty(Search_Layout,"BackgroundTransparency",1)
	SetProperty(Search_Layout,"FontFace",Font_)
	--SetProperty(Search_Layout,"Name","Search_Layout")
	SetProperty(Search_Layout,"PlaceholderText","Search 🔍")
	SetProperty(Search_Layout,"Position",CacheArray[24])
	SetProperty(Search_Layout,"Size",CacheArray[51])
	SetProperty(Search_Layout,"Text","")
	SetProperty(Search_Layout,"TextColor3",BrightText)
	SetProperty(Search_Layout,"TextSize",25)
	SetProperty(Search_Layout,"ClipsDescendants",true)
	table.insert(Array_BrightText,Search_Layout)

	SetProperty(Search_Layout,"ZIndex",3)
	SetProperty(Search_Layout,"Parent",temp7)
end
--}
--}
Connect(GetPropertyChangedSignal(Search_Layout,"Text"),function():()
	local text = string.lower(GetProperty(Search_Layout,"Text"))
	for i,v in FindBestGuess(text,BinaryLayout_ForSearch,Stack_BinaryLayout) do
		SetProperty(v,"LayoutOrder",i)
	end
end)


--Delete Binary Layout
temp2 = Instance.new("ImageButton") do
	SetProperty(temp2,"AnchorPoint",Vector2.xAxis)
	SetProperty(temp2,"BackgroundTransparency",1)
	SetProperty(temp2,"Image","rbxassetid://90311334043956")
	SetProperty(temp2,"Position",CacheArray[47])
	SetProperty(temp2,"Size",temp5)
	SetProperty(temp2,"ZIndex",4)
	ImageButton_Hover(temp2)
	SetProperty(temp2,"Parent",temp7)
end
Connect(GetProperty(temp2,"MouseButton1Click"),function():()
	local SetProperty = SetProperty
	local Binary_Layout_Key = Selected_Color_Key_BinaryLayout
	if not Binary_Layout_Key then
		local Window,Bar = CreateWindow("Deletion Request")
		SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
		local Ok = CreateWarningWindow(Window,"No target is selected!","rbxassetid://101266206703626")
		--}
		Once(GetProperty(Ok,"MouseButton1Click"),function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://134189051248016",2)
		task.delay(5,Destroy,Bar)
		return 
	end

	local Selected_Window = Selected_Color_Window_BinaryLayout::ImageButton
	local Window,Bar = CreateWindow("Deletion Request")
	SetProperty(Bar,"ZIndex",ZIndex_Focus+1)


	local Ok = CreateWarningWindow(Window,"Are you sure want to permanently delete \""..(Binary_Layout_Key::string).."\"?","rbxassetid://101266206703626")

	--}
	Once(GetProperty(Ok,"MouseButton1Click"),function():()
		PlaySound("rbxassetid://135757009748193",1)
		Destroy(Bar)
		local sizeStack = Stack_BinaryLayout-1
		Stack_BinaryLayout=sizeStack
		SetProperty(List_1,"CanvasSize",UDim2.fromOffset(0,sizeStack*30))
		Destroy(Selected_Window::ImageButton)
		local Binary_Layout_Key = Binary_Layout_Key
		Registered_BinaryLayout[Binary_Layout_Key::string]=nil
		BinaryLayout_ForSearch[string.lower(Binary_Layout_Key::string)]=nil
		if Selected_Color_Key_BinaryLayout==Binary_Layout_Key then
			--CLEAR FIELDS TOO!
			Selected_Color_Window_BinaryLayout=nil
			Selected_Color_Key_BinaryLayout=nil
			SetProperty(Actions_BanaryLayout,"Text","")
			for i,v in LiveBinaryFields do
				Destroy(v)
			end
			table.clear(LiveBinaryFields)
			SetProperty(List_2,"CanvasSize",CacheArray[6])
			SetProperty(KeyCount,"Text","0")
			SelectedBinaryField_Index=nil
			SelectedBinaryField_Window=nil
			table.clear(IndexChangedSignal)
			table.clear(ByteConsumptionFields)
		end
	end)

end)

--NewBinaryLayout
temp = Instance.new("TextButton") do
	SetProperty(temp,"AnchorPoint",Vector2.one)
	SetProperty(temp,"BackgroundColor3",TabColor)
	table.insert(Array_Tab,temp)
	SetProperty(temp,"BorderSizePixel",0)
	SetProperty(temp,"FontFace",Font_)
	--SetProperty(NewBinaryLayout,"Name","NewBinaryLayout")
	SetProperty(temp,"Position",CacheArray[52])
	SetProperty(temp,"Size",CacheArray[5])
	SetProperty(temp,"Text","+")
	SetProperty(temp,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp)
	SetProperty(temp,"TextSize",50)


	SetProperty(temp,"ZIndex",2)
	SetProperty(temp,"Parent",temp7)
end
--[Children] {
temp2 = Instance.new("UICorner") do
	SetProperty(temp2,"CornerRadius",UDim_new_1_0)
	SetProperty(temp2,"Parent",temp)
end
temp2 = Instance.new("UIStroke") do
	SetProperty(temp2,"Color",BrightText)
	table.insert(Array_ColorStroke,temp2)
	SetProperty(temp2,"Thickness",2)
	SetProperty(temp2,"Parent",temp)
end
--}
--BinaryLayout creation
Connect(GetProperty(temp,"MouseButton1Click"),function():()
	local SetProperty = SetProperty
	local Connect = Connect
	local Window,Bar = CreateWindow("Create Binary Layout")
	SetProperty(Bar,"ZIndex",ZIndex_Focus+1)

	local Ok = Instance.new("TextButton") do
		SetProperty(Ok,"AnchorPoint",Vector2_Half_One)
		SetProperty(Ok,"BackgroundColor3",Color3_White)
		SetProperty(Ok,"BorderSizePixel",0)
		SetProperty(Ok,"FontFace",Font_)
		SetProperty(Ok,"Position",Ok_Pos)
		SetProperty(Ok,"Size",Ok_Size)
		SetProperty(Ok,"Text","Ok")
		SetProperty(Ok,"TextColor3",Color3_Black)
		SetProperty(Ok,"TextSize",50)
		SetProperty(Ok,"ZIndex",10)
	end
	--[Children] {
	do--Visual instances
		local temp3 = Instance.new("UIGradient") do
			SetProperty(temp3,"Color",Window_Gradient)
			SetProperty(temp3,"Rotation",-90)
			SetProperty(temp3,"Parent",Ok)
		end
		temp3 = Instance.new("UIStroke") do
			SetProperty(temp3,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
			SetProperty(temp3,"BorderOffset",UDim_new_0_2)
			SetProperty(temp3,"Transparency",0.9)
			SetProperty(temp3,"ZIndex",9)
			SetProperty(temp3,"Parent",Ok)
		end
		temp3 = Instance.new("UIStroke") do
			SetProperty(temp3,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
			SetProperty(temp3,"BorderOffset",UDim_new_0_1)
			SetProperty(temp3,"Transparency",0.75)
			SetProperty(temp3,"ZIndex",9)
			SetProperty(temp3,"Parent",Ok)
		end
		temp3 = Instance.new("UIStroke") do
			SetProperty(temp3,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
			SetProperty(temp3,"Transparency",0.5)
			SetProperty(temp3,"ZIndex",9)
			SetProperty(temp3,"Parent",Ok)
		end
		temp3 = Instance.new("UIStroke") do
			SetProperty(temp3,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
			SetProperty(temp3,"BorderOffset",UDim_new_0_3)
			SetProperty(temp3,"Transparency",0.95)
			SetProperty(temp3,"ZIndex",9)
			SetProperty(temp3,"Parent",Ok)
		end
	end
	local InputField = Instance.new("TextBox") do
		SetProperty(InputField,"AnchorPoint",Vector2_Half_Zero)
		SetProperty(InputField,"BackgroundColor3",Color3_White)
		SetProperty(InputField,"BorderSizePixel",0)
		SetProperty(InputField,"FontFace",Font_)
		SetProperty(InputField,"PlaceholderText","Type Name here")
		SetProperty(InputField,"Position",AreYouSure_Pos)
		SetProperty(InputField,"Size",CacheArray[27])
		SetProperty(InputField,"Text","")
		SetProperty(InputField,"TextColor3",Color3_Black)
		SetProperty(InputField,"TextSize",40)
		SetProperty(InputField,"ClipsDescendants",true)
		SetProperty(InputField,"ClearTextOnFocus",false)
		SetProperty(InputField,"ZIndex",10)
	end
	do--Visual instances
		local temp3 = Instance.new("UIGradient") do
			SetProperty(temp3,"Color",Window_Gradient)
			SetProperty(temp3,"Rotation",-90)
			SetProperty(temp3,"Parent",InputField)
		end
		temp3 = Instance.new("UIStroke") do
			SetProperty(temp3,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
			SetProperty(temp3,"BorderOffset",UDim_new_0_2)
			SetProperty(temp3,"Transparency",0.9)
			SetProperty(temp3,"ZIndex",9)
			SetProperty(temp3,"Parent",InputField)
		end
		temp3 = Instance.new("UIStroke") do
			SetProperty(temp3,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
			SetProperty(temp3,"BorderOffset",UDim_new_0_1)
			SetProperty(temp3,"Transparency",0.75)
			SetProperty(temp3,"ZIndex",9)
			SetProperty(temp3,"Parent",InputField)
		end
		temp3 = Instance.new("UIStroke") do
			SetProperty(temp3,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
			SetProperty(temp3,"Transparency",0.5)
			SetProperty(temp3,"ZIndex",9)
			SetProperty(temp3,"Parent",InputField)
		end
		temp3 = Instance.new("UIStroke") do
			SetProperty(temp3,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
			SetProperty(temp3,"BorderOffset",UDim_new_0_3)
			SetProperty(temp3,"Transparency",0.95)
			SetProperty(temp3,"ZIndex",9)
			SetProperty(temp3,"Parent",InputField)
		end
	end

	Connect(GetProperty(Ok,"MouseButton1Click"),function():()
		PlaySound("rbxassetid://135757009748193",1)
		local SetProperty = SetProperty
		local text = string.sub(GetProperty(InputField,"Text")::string,1,255)
		if Registered_BinaryLayout[text] or BinaryLayout_ForSearch[string.lower(text)] then
			warn("[PrePack]: This name already exists!")
			local _Window,_Bar = CreateWindow("Duplicate Name Error")
			SetProperty(_Bar,"ZIndex",ZIndex_Focus+1)
			local _Ok = CreateWarningWindow(_Window,"The current key: \""..text.."\" already exists!","rbxassetid://101266206703626")


			Once(GetProperty(_Ok,"MouseButton1Click"),function():()
				Destroy(_Bar)
			end)
			PlaySound("rbxassetid://134189051248016",2)
			task.delay(5,Destroy,_Bar)
			return
		end
		RegisterBinaryLayout(text,{}::Layout)
		Destroy(Bar)
	end)

	SetProperty(Ok,"Parent",Window)
	SetProperty(InputField,"Parent",Window)
end)



temp3 = Instance.new("TextButton") do
	SetProperty(temp3,"AnchorPoint",Vector2.one)
	SetProperty(temp3,"BackgroundColor3",TabColor)
	table.insert(Array_Tab,temp3)
	SetProperty(temp3,"BorderSizePixel",0)
	SetProperty(temp3,"FontFace",Font_)
	--SetProperty(CreateField,"Name","CreateField")
	SetProperty(temp3,"Position",CacheArray[52])
	SetProperty(temp3,"Size",CacheArray[5])
	SetProperty(temp3,"Text","+")
	SetProperty(temp3,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp3)
	SetProperty(temp3,"TextSize",50)
	SetProperty(temp3,"ZIndex",-5)
	SetProperty(temp3,"Parent",LayoutEditor)
end

local Def_Layout_Buff = buffer.create(4)
buffer.writestring(Def_Layout_Buff,0,"\x00\x02U8")

Connect(GetProperty(temp3,"MouseButton1Click"),function():()
	local Binary_Layout_Key = Selected_Color_Key_BinaryLayout
	if not Binary_Layout_Key then
		local Window,Bar = CreateWindow("New Field")
		SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
		local Ok = CreateWarningWindow(Window,"No target is selected!","rbxassetid://101266206703626")
		--}
		Once(GetProperty(Ok,"MouseButton1Click"),function():()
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
		SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
		local Ok = CreateWarningWindow(Window,"Can not have more than 255 fields!","rbxassetid://101266206703626")
		--}
		Once(GetProperty(Ok,"MouseButton1Click"),function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://134189051248016",2)
		task.delay(5,Destroy,Bar)
		return
	end
	Stack_LayoutFields=Index
	local Layout = Registered_BinaryLayout[Binary_Layout_Key]::Layout

	SetProperty(List_2,"CanvasSize",UDim2.fromOffset(0,Index*50))
	SetProperty(KeyCount,"Text",tostring(Index))
	local buff = buffer.create(4)
	buffer.copy(buff,0,Def_Layout_Buff)
	Layout[Index]=buff

	CreateLayoutField(Index,"","U8","",Layout)
	Callback_OrderChange(Layout,ByteConsumptionFields)
end)


--[Children] {
temp = Instance.new("UICorner") do
	SetProperty(temp,"CornerRadius",UDim_new_1_0)
	SetProperty(temp,"Parent",temp3)
end
temp = Instance.new("UIStroke") do
	SetProperty(temp,"Color",BrightText)
	table.insert(Array_ColorStroke,temp)
	SetProperty(temp,"Thickness",2)
	SetProperty(temp,"Parent",temp3)
end
--}
temp3 = Instance.new("TextButton") do
	SetProperty(temp3,"AnchorPoint",Vector2.one)
	SetProperty(temp3,"BackgroundColor3",TabColor)
	table.insert(Array_Tab,temp3)
	SetProperty(temp3,"BorderSizePixel",0)
	SetProperty(temp3,"FontFace",Font_)
	--SetProperty(CreateField,"Name","CreateField")
	SetProperty(temp3,"Position",UDim2.new(1,-50,0,55))
	SetProperty(temp3,"Size",CacheArray[5])
	SetProperty(temp3,"Text","-")
	SetProperty(temp3,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp3)
	SetProperty(temp3,"TextSize",50)
	SetProperty(temp3,"ZIndex",-5)
	SetProperty(temp3,"Parent",LayoutEditor)
end

Connect(GetProperty(temp3,"MouseButton1Click"),function():()
	local Binary_Layout_Key = Selected_Color_Key_BinaryLayout
	if not Binary_Layout_Key then
		local Window,Bar = CreateWindow("New Field")
		SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
		local Ok = CreateWarningWindow(Window,"No target is selected!","rbxassetid://101266206703626")
		--}
		Once(GetProperty(Ok,"MouseButton1Click"),function():()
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
		SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
		local Ok = CreateWarningWindow(Window,"No Field is selected!","rbxassetid://101266206703626")
		--}
		Once(GetProperty(Ok,"MouseButton1Click"),function():()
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
		SetProperty(v,"LayoutOrder",i)
		IndexChangedSignal[i](i)
	end
	Destroy(SelectedBinaryField_Window::ImageButton)

	local selection_next = LiveBinaryFields[Index]
	if selection_next then
		SelectedBinaryField_Window=selection_next
		--No need to edit SelectedBinaryField_Index
		SetProperty(selection_next,"BackgroundColor3",SelectionColor)
	else
		SelectedBinaryField_Window=nil
		SelectedBinaryField_Index=nil
	end
	local count = Stack_LayoutFields-1
	Stack_LayoutFields=count
	SetProperty(List_2,"CanvasSize",UDim2.fromOffset(0,count*50))
	SetProperty(KeyCount,"Text",tostring(count))

	Callback_OrderChange(Layout,ByteConsumptionFields)
end)
--[Children] {
temp = Instance.new("UICorner") do
	SetProperty(temp,"CornerRadius",UDim_new_1_0)
	SetProperty(temp,"Parent",temp3)
end
temp = Instance.new("UIStroke") do
	SetProperty(temp,"Color",BrightText)
	table.insert(Array_ColorStroke,temp)
	SetProperty(temp,"Thickness",2)
	SetProperty(temp,"Parent",temp3)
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

SetProperty(Templates,"Size",UDim2.new(ScaleSlider_Procentage,-6,1,0))
SetProperty(LayoutEditor,"Size",UDim2.new(1-ScaleSlider_Procentage,-6,1,0))
SetProperty(LayoutEditor,"Position",UDim2.new(ScaleSlider_Procentage,6,0,0))

--Slider_Input
temp3 = Instance.new("TextBox") do
	SetProperty(temp3,"AnchorPoint",CacheArray[4])
	SetProperty(temp3,"BackgroundColor3",InputFieldBackground)
	SetProperty(temp3,"BorderColor3",InputFieldBorder)
	table.insert(Array_FieldBorder,temp3)
	table.insert(Array_InputField,temp3)
	SetProperty(temp3,"ClearTextOnFocus",false)
	SetProperty(temp3,"ClipsDescendants",true)
	--SetProperty(Slider_Input,"Name","Slider_Input")
	SetProperty(temp3,"Position",UDim2.new(0.5,-10,0.5,25))
	SetProperty(temp3,"Size",CacheArray[5])
	SetProperty(temp3,"Text",tostring(ScaleSlider_Procentage))
	SetProperty(temp3,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp3)
	SetProperty(temp3,"TextSize",20)
end

SetProperty(ScaleSlider,"Position",UDim2.fromScale(ScaleSlider_Procentage,0.5))
SetProperty(ScaleSlider,"Parent",Main)

Connect(GetProperty(temp3,"FocusLost"),function():()
	local x = tonumber(GetProperty(temp3::TextBox,"Text")) or 0.4
	local Procentage = ((math.clamp(x,0,1)*255)//1)/255
	ScaleSlider_Procentage=Procentage
	SetProperty(temp3::TextBox,"Text",tostring(Procentage))
	SetProperty(Templates,"Size",UDim2.new(Procentage,-6,1,0))
	SetProperty(LayoutEditor,"Size",UDim2.new(1-Procentage,-6,1,0))
	SetProperty(LayoutEditor,"Position",UDim2.new(Procentage,6,0,0))
	SetProperty(ScaleSlider,"Position",UDim2.fromScale(Procentage,0.5))
end)

local PluginMouse = plugin:GetMouse()


local drag_Connection:RBXScriptConnection?
local drag_Function = function(x:number):()
	local AbsSize = GetProperty(Main,"AbsoluteSize")::Vector2
	local Procentage = ((x/GetVector2(AbsSize,"X")*255+0.5)//1)/255
	ScaleSlider_Procentage=Procentage
	SetProperty(temp3::TextBox,"Text",tostring(Procentage))
	SetProperty(Templates,"Size",UDim2.new(Procentage,-6,1,0))
	SetProperty(LayoutEditor,"Size",UDim2.new(1-Procentage,-6,1,0))
	SetProperty(LayoutEditor,"Position",UDim2.new(Procentage,6,0,0))
	SetProperty(ScaleSlider,"Position",UDim2.fromScale(Procentage,0.5))
end
local drag_Object:InputObject

Connect(GetProperty(ScaleSlider,"InputBegan"),function(input:InputObject):()
	if InputObject_Get(input,"UserInputType")~=Enum.UserInputType.MouseButton1 or InputObject_Get(input,"UserInputState")~=Enum.UserInputState.Begin then return end
	drag_Connection = Connect(Main_MouseMoved,drag_Function)
	SetProperty(PluginMouse,"Icon","rbxasset://SystemCursors/SplitEW")
	drag_Object=input
	SetProperty(ScaleSlider,"BackgroundColor3",TabColor)
end)

Connect(GetProperty(ScaleSlider,"InputEnded"),function(input:InputObject):()
	if input~=drag_Object or InputObject_Get(input,"UserInputState")~=Enum.UserInputState.End then return end
	Disconnect(drag_Connection::RBXScriptConnection)
	drag_Connection=nil
	SetProperty(PluginMouse,"Icon","rbxasset://SystemCursors/Arrow")
	SetProperty(ScaleSlider,"BackgroundColor3",StrokeColor)
end)
Connect(GetProperty(ScaleSlider,"MouseEnter"),function():()
	SetProperty(PluginMouse,"Icon","rbxasset://SystemCursors/SplitEW")
end)
Connect(GetProperty(ScaleSlider,"MouseLeave"),function():()
	if drag_Connection then return end
	SetProperty(PluginMouse,"Icon","rbxasset://SystemCursors/Arrow")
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
	Connect(GetProperty(Button,"MouseEnter"),function():()
		_IsEntered = true
		SetProperty(Frame,"BackgroundColor3",HoverColor)
		SetProperty(UpperFrame,"BackgroundColor3",HoverColor)
	end)
	Connect(GetProperty(Button,"MouseLeave"),function():()
		_IsEntered = false
		SetProperty(Frame,"BackgroundColor3",IdleColor)
		SetProperty(UpperFrame,"BackgroundColor3",IdleColor)
	end)
	Connect(GetProperty(Button,"MouseButton1Down"),function():()
		SetProperty(Frame,"BackgroundColor3",ClickColor)
		SetProperty(UpperFrame,"BackgroundColor3",ClickColor)
	end)
	Connect(GetProperty(Button,"MouseButton1Up"),function():()
		local Color = if _IsEntered then HoverColor else IdleColor
		SetProperty(Frame,"BackgroundColor3",Color)
		SetProperty(UpperFrame,"BackgroundColor3",Color)
	end)
end
local temp8 = Instance.new("Frame") do
	--SetProperty(Compile,"Active",true)
	SetProperty(temp8,"AnchorPoint",Vector2_Half_Zero)
	SetProperty(temp8,"BackgroundColor3",Color3_Blue)
	SetProperty(temp8,"BorderSizePixel",0)
	--SetProperty(Compile,"Name","Compile")
	SetProperty(temp8,"Position",UDim2.new(0.75,0,0.7,115))
	SetProperty(temp8,"Size",CacheArray[58])
	SetProperty(temp8,"ZIndex",-5)
	SetProperty(temp8,"Parent",LayoutEditor)
end
--[Children] {
temp6 = Instance.new("UICorner") do
	SetProperty(temp6,"CornerRadius",CacheArray[20])
	SetProperty(temp6,"Parent",temp8)
end
temp4 = Instance.new("Frame") do
	--SetProperty(Compile_1,"Active",true)
	SetProperty(temp4,"BorderSizePixel",0)
	SetProperty(temp4,"BackgroundColor3",Color3_Blue)
	--SetProperty(Compile_1,"Name","Compile")
	SetProperty(temp4,"Size",CacheArray[37])
	SetProperty(temp4,"ZIndex",-6)
	SetProperty(temp4,"Parent",temp8)
end
temp6 = Instance.new("ImageButton") do
	SetProperty(temp6,"AutoButtonColor",false)
	SetProperty(temp6,"ImageTransparency",1)
	SetProperty(temp6,"BackgroundTransparency",1)
	--SetProperty(Compile_Button,"Name","Compile_Button")
	SetProperty(temp6,"Size",CacheArray[7])
	SetProperty(temp6,"ZIndex",-4)
	SetProperty(temp6,"Parent",temp8)
end
--Compiler press
local Compiler_Output:Script?=nil
Connect(GetProperty(temp6,"MouseButton1Click"),function():()
	local Assembler = Assemblers[Current_Assembler_Key]
	if not Assembler then
		local Window,Bar = CreateWindow("Invalid Key")
		SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
		local Ok = CreateWarningWindow(Window,"Assembler key is invalid!","rbxassetid://101266206703626")
		Once(GetProperty(Ok,"MouseButton1Click"),function():()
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
		SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
		local Ok = CreateWarningWindow(Window,"Binary Layout is not selected!","rbxassetid://101266206703626")
		Once(GetProperty(Ok,"MouseButton1Click"),function():()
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
		SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
		local Ok = CreateWarningWindow(Window,"Code is not selected!","rbxassetid://101266206703626")
		Once(GetProperty(Ok,"MouseButton1Click"),function():()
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
		SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
		local Ok = CreateWarningWindow(Window,"Emitter key is invalid!","rbxassetid://101266206703626")
		Once(GetProperty(Ok,"MouseButton1Click"),function():()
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
		SetProperty(script,"Archivable",false)
		SetProperty(script,"RunContext",Enum.RunContext.Plugin)
		SetProperty(script,"Enabled",false)
		SetProperty(script,"Name","Compiled_"..UserName)
		SetProperty(script,"Parent",game)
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
	SetProperty(temp4,"BackgroundTransparency",1)
	--SetProperty(temp,"Name","Visual")
	SetProperty(temp4,"Size",CacheArray[7])
	SetProperty(temp4,"ZIndex",-5)
	SetProperty(temp4,"Parent",temp8)
end
--[Children] {
temp6 = Instance.new("UIListLayout") do
	SetProperty(temp6,"FillDirection",Enum.FillDirection.Horizontal)
	SetProperty(temp6,"SortOrder",Enum.SortOrder.LayoutOrder)
	SetProperty(temp6,"Parent",temp4)
end
temp6 = Instance.new("TextLabel") do
	SetProperty(temp6,"BackgroundTransparency",1)
	SetProperty(temp6,"FontFace",Font_)
	--SetProperty(temp2,"Name","Text_Field")
	SetProperty(temp6,"Size",CacheArray[7])
	SetProperty(temp6,"Text","Compile")
	SetProperty(temp6,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp6)
	SetProperty(temp6,"TextScaled",true)
	SetProperty(temp6,"Parent",temp4)
end
--[Children] {
temp5 = Instance.new("UIFlexItem") do
	SetProperty(temp5,"FlexMode",Enum.UIFlexMode.Fill)
	SetProperty(temp5,"Parent",temp6)
end
--}
temp6 = Instance.new("ImageLabel") do
	SetProperty(temp6,"BackgroundTransparency",1)
	SetProperty(temp6,"Image","rbxassetid://116737068396089")
	SetProperty(temp6,"ImageColor3",BrightText)
	table.insert(Icons_List,temp6)
	--SetProperty(temp2,"Name","Icon")
	SetProperty(temp6,"Size",CacheArray[7])
	SetProperty(temp6,"Parent",temp4)
end
--[Children] {
Instance.new("UIAspectRatioConstraint",temp6)
--}
--}

--Settings button

local temp11 = Color3.new(0,0.655,0)

temp8 = Instance.new("Frame") do
	SetProperty(temp8,"Active",true)
	SetProperty(temp8,"AnchorPoint",Vector2_Half_Zero)
	SetProperty(temp8,"BackgroundColor3",temp11)
	SetProperty(temp8,"BorderSizePixel",0)
	--SetProperty(Callbacks,"Name","Callbacks")
	SetProperty(temp8,"Position",UDim2.new(0.25,0,0.7,115))
	SetProperty(temp8,"Size",CacheArray[58])
	SetProperty(temp8,"ZIndex",-5)
	SetProperty(temp8,"Parent",LayoutEditor)
end
--[Children] {
temp4 = Instance.new("Frame") do
	SetProperty(temp4,"Active",true)
	SetProperty(temp4,"BorderSizePixel",0)
	SetProperty(temp4,"BackgroundColor3",temp11)
	--SetProperty(Callbacks_1,"Name","Callbacks")
	SetProperty(temp4,"Size",CacheArray[37])
	SetProperty(temp4,"ZIndex",-6)
	SetProperty(temp4,"Parent",temp8)
end
temp6 = Instance.new("ImageButton") do
	SetProperty(temp6,"AutoButtonColor",false)
	SetProperty(temp6,"BackgroundTransparency",1)
	SetProperty(temp6,"ImageTransparency",1)
	--SetProperty(Callbacks_Button,"Name","Callbacks_Button")
	SetProperty(temp6,"Size",CacheArray[7])
	SetProperty(temp6,"ZIndex",-4)
	SetProperty(temp6,"Parent",temp8)
end
local Settings_Tab = Instance.new("Frame") do
	SetProperty(Settings_Tab,"BackgroundTransparency",1)
	--SetProperty(Settings_Tab,"Name","Settings_Tab")
	SetProperty(Settings_Tab,"Size",CacheArray[7])
	SetProperty(Settings_Tab,"Visible",false)
	SetProperty(Settings_Tab,"Parent",Main)
end
--Settings press
Connect(GetProperty(temp6,"MouseButton1Click"),function():()
	PlaySound("rbxassetid://103866342467024",2)
	SetProperty(Templates,"Visible",false)
	SetProperty(LayoutEditor,"Visible",false)
	SetProperty(ScaleSlider,"Visible",false)
	SetProperty(Settings_Tab,"Visible",true)
end)
--}
temp9(temp8,temp4,temp6,temp11,Color3.new(0, 0.34902, 0),Color3.new(0, 0.196078, 0))
temp6 = Instance.new("UICorner") do
	SetProperty(temp6,"CornerRadius",CacheArray[20])
	SetProperty(temp6,"Parent",temp8)
end
temp6 = Instance.new("Frame") do
	SetProperty(temp6,"BackgroundTransparency",1)
	--SetProperty(temp,"Name","Visual")
	SetProperty(temp6,"Size",CacheArray[7])
	SetProperty(temp6,"ZIndex",-5)
	SetProperty(temp6,"Parent",temp8)
end

--[Children] {
temp4 = Instance.new("UIListLayout") do
	SetProperty(temp4,"FillDirection",Enum.FillDirection.Horizontal)
	SetProperty(temp4,"SortOrder",Enum.SortOrder.LayoutOrder)
	SetProperty(temp4,"Parent",temp6)
end
temp4 = Instance.new("TextLabel") do
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"FontFace",Font_)
	--SetProperty(temp2,"Name","Text_Field")
	SetProperty(temp4,"Size",CacheArray[7])
	SetProperty(temp4,"Text","Settings")
	SetProperty(temp4,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp4)
	SetProperty(temp4,"TextScaled",true)
	SetProperty(temp4,"ZIndex",-5)
	SetProperty(temp4,"Parent",temp6)
end
--[Children] {
temp5 = Instance.new("UIFlexItem") do
	SetProperty(temp5,"FlexMode",Enum.UIFlexMode.Fill)
	SetProperty(temp5,"Parent",temp4)
end
--}

temp4 = Instance.new("ImageLabel") do
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"Image","rbxassetid://128979304287575")
	SetProperty(temp4,"ImageColor3",BrightText)
	table.insert(Array_Bright_Image,temp4)
	table.insert(Icons_List,temp4)
	--SetProperty(temp2,"Name","Icon")
	SetProperty(temp4,"Size",CacheArray[7])
	SetProperty(temp4,"ZIndex",-5)
	SetProperty(temp4,"Parent",temp6)
end
--[Children] {
Instance.new("UIAspectRatioConstraint",temp4)
--}
--}


--Settings tab
local SavingThread:thread
local AutoSaveData:()->()
local AutoSave_Input = Instance.new("TextBox") do
	SetProperty(AutoSave_Input,"AnchorPoint",CacheArray[4])
	SetProperty(AutoSave_Input,"BackgroundColor3",InputFieldBackground)
	SetProperty(AutoSave_Input,"BorderColor3",InputFieldBorder)
	table.insert(Array_FieldBorder,AutoSave_Input)
	table.insert(Array_InputField,AutoSave_Input)
	SetProperty(AutoSave_Input,"ClipsDescendants",true)
	SetProperty(AutoSave_Input,"ClearTextOnFocus",false)
	--SetProperty(AutoSave_Input,"Name","AutoSave_Input")
	SetProperty(AutoSave_Input,"Position",UDim2.new(1,-85,0.5,25))
	SetProperty(AutoSave_Input,"Size",CacheArray[5])
	SetProperty(AutoSave_Input,"Text",tostring(AutoSaveTimeDelay))
	SetProperty(AutoSave_Input,"TextColor3",BrightText)
	table.insert(Array_BrightText,AutoSave_Input)
	SetProperty(AutoSave_Input,"TextSize",25)
end
local Icon_Button_Con = Instance.new("ImageButton") do
	SetProperty(Icon_Button_Con,"AnchorPoint",CacheArray[4])
	SetProperty(Icon_Button_Con,"AutoButtonColor",false)
	SetProperty(Icon_Button_Con,"BackgroundTransparency",1)
	--SetProperty(Button_Con,"Name","Button_Con")
	SetProperty(Icon_Button_Con,"Position",UDim2.new(0.25,-10,0.5,25))
	SetProperty(Icon_Button_Con,"Size",CacheArray[5])
end
local Mute_Con = Instance.new("ImageButton") do
	SetProperty(Mute_Con,"AnchorPoint",CacheArray[4])
	SetProperty(Mute_Con,"AutoButtonColor",false)
	SetProperty(Mute_Con,"BackgroundTransparency",1)
	--SetProperty(Mute_Con,"Image","rbxassetid://131950065573162")
	--SetProperty(Mute_Con,"Name","Mute_Con")
	SetProperty(Mute_Con,"Position",UDim2.new(0.75,-10,0.5,25))
	SetProperty(Mute_Con,"Size",CacheArray[5])
end
local AutoSave_Con = Instance.new("ImageButton") do
	SetProperty(AutoSave_Con,"AnchorPoint",CacheArray[4])
	SetProperty(AutoSave_Con,"AutoButtonColor",false)
	SetProperty(AutoSave_Con,"BackgroundTransparency",1)
	--SetProperty(AutoSave_Con,"Image","rbxassetid://131950065573162")
	--SetProperty(AutoSave_Con,"Name","AutoSave_Con")
	SetProperty(AutoSave_Con,"Position",UDim2.new(1,-25,0.5,25))
	SetProperty(AutoSave_Con,"Size",CacheArray[5])
end

local Bold_Font:any = Font.new("rbxasset://fonts/families/SourceSansPro.json",Enum.FontWeight.Bold,Enum.FontStyle.Normal)
local UDim2_new_1_i50_0_3_OR_AUTOSAVE = UDim2.new(1,-50,0,3)
local UDim2_new_0_3_1_i63:any = UDim2.new(0,3,1,-63)



local ExportImport_Button_Hover = function(button:ImageButton):()
	Connect(GetProperty(button,"MouseEnter"),function():()
		SetProperty(button,"ImageColor3",DimmedText)
		PlaySound("rbxassetid://10066931761",2)
	end)
	Connect(GetProperty(button,"MouseLeave"),function():()
		SetProperty(button,"ImageColor3",BrightText)
	end)
end



temp4 = Instance.new("TextButton") do
	SetProperty(temp4,"AnchorPoint",Vector2.xAxis)
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"FontFace",Font_)
	--SetProperty(Exit,"Name","Exit")
	SetProperty(temp4,"Position",UDim2.fromScale(1,0))--Single use, no need caching
	SetProperty(temp4,"Size",CacheArray[5])
	SetProperty(temp4,"Text","?")
	SetProperty(temp4,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp4)
	SetProperty(temp4,"TextSize",50)
	SetProperty(temp4,"Parent",Settings_Tab)
end
Connect(GetProperty(temp4,"MouseButton1Click"),function():()
	PlaySound("rbxassetid://103866342467024",2)
	SetProperty(Templates,"Visible",true)
	SetProperty(LayoutEditor,"Visible",true)
	SetProperty(ScaleSlider,"Visible",true)
	SetProperty(Settings_Tab,"Visible",false)
end)

--[Children] {
local temp_Folder = Instance.new("Frame") do
	SetProperty(temp_Folder,"BackgroundTransparency",1)
	--SetProperty(Export_Tab,"Name","Export Tab")
	SetProperty(temp_Folder,"Size",CacheArray[38])
	SetProperty(temp_Folder,"Parent",Settings_Tab)
end
--[Children] {
temp4 = Instance.new("TextLabel") do
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"FontFace",Font_)
	--SetProperty(Export,"Name","Export")
	SetProperty(temp4,"Size",CacheArray[3])
	SetProperty(temp4,"Text","Export")
	SetProperty(temp4,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp4)
	SetProperty(temp4,"TextSize",50)
	SetProperty(temp4,"TextTruncate",Enum.TextTruncate.SplitWord)
	SetProperty(temp4,"Parent",temp_Folder)
end
temp4 = Instance.new("Frame") do
	SetProperty(temp4,"AnchorPoint",Vector2_Half)
	SetProperty(temp4,"BackgroundColor3",BrightText)
	table.insert(Array_ColorFrame,temp4)
	SetProperty(temp4,"BorderSizePixel",0)
	SetProperty(temp4,"Position",CacheArray[3])
	SetProperty(temp4,"Size",UDim2_new_1_i50_0_3_OR_AUTOSAVE)
	SetProperty(temp4,"Parent",temp_Folder)
end
temp4 = Instance.new("TextLabel") do
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"FontFace",Font_)
	--SetProperty(Import,"Name","Import")
	SetProperty(temp4,"Position",CacheArray[28])
	SetProperty(temp4,"Size",CacheArray[3])
	SetProperty(temp4,"Text","Import")
	SetProperty(temp4,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp4)
	SetProperty(temp4,"TextSize",50)
	SetProperty(temp4,"TextTruncate",Enum.TextTruncate.SplitWord)
	SetProperty(temp4,"Parent",temp_Folder)
end
temp4 = Instance.new("Frame") do
	SetProperty(temp4,"AnchorPoint",Vector2_Half_Zero)
	SetProperty(temp4,"BackgroundColor3",BrightText)
	SetProperty(temp4,"BorderSizePixel",0)
	table.insert(Array_ColorFrame,temp4)
	SetProperty(temp4,"Position",UDim2.new(0.5,0,0,12))
	SetProperty(temp4,"Size",UDim2.new(0,3,1,-12))
	SetProperty(temp4,"Parent",temp_Folder)
end
temp4 = Instance.new("TextLabel") do
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"FontFace",Bold_Font)
	--SetProperty(Code_Title_Export,"Name","Code_Title_Export")
	SetProperty(temp4,"Position",CacheArray[26])
	SetProperty(temp4,"Size",CacheArray[59])
	SetProperty(temp4,"Text","Code")
	SetProperty(temp4,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp4)
	SetProperty(temp4,"TextSize",25)
	SetProperty(temp4,"TextTruncate",Enum.TextTruncate.SplitWord)
	SetProperty(temp4,"Parent",temp_Folder)
end
temp4 = Instance.new("TextLabel") do
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"FontFace",Bold_Font)
	--SetProperty(BinaryLayout_Title_Export,"Name","BinaryLayout_Title_Export")
	SetProperty(temp4,"Position",UDim2.new(0.167,28,0,50))
	SetProperty(temp4,"Size",CacheArray[60])
	SetProperty(temp4,"Text","Binary Layout")
	SetProperty(temp4,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp4)
	SetProperty(temp4,"TextSize",25)
	SetProperty(temp4,"TextTruncate",Enum.TextTruncate.SplitWord)
	SetProperty(temp4,"Parent",temp_Folder)
end
temp4 = Instance.new("TextLabel") do
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"FontFace",Bold_Font)
	--SetProperty(All_Title_Export,"Name","All_Title_Export")
	SetProperty(temp4,"Position",CacheArray[61])
	SetProperty(temp4,"Size",CacheArray[62])
	SetProperty(temp4,"Text","All")
	SetProperty(temp4,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp4)
	SetProperty(temp4,"TextSize",25)
	SetProperty(temp4,"TextTruncate",Enum.TextTruncate.SplitWord)
	SetProperty(temp4,"Parent",temp_Folder)
end
temp = UDim2.fromOffset(45,45)
temp4 = Instance.new("ImageLabel") do
	SetProperty(temp4,"AnchorPoint",Vector2.one)
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"Image","rbxassetid://88272104939493")
	SetProperty(temp4,"ImageColor3",BrightText)
	table.insert(Array_Bright_Image,temp4)
	--SetProperty(Export_Icon,"Name","Export_Icon")
	SetProperty(temp4,"Position",CacheArray[63])
	SetProperty(temp4,"Size",temp)
	SetProperty(temp4,"Parent",temp_Folder)
end
temp4 = Instance.new("ImageLabel") do
	SetProperty(temp4,"AnchorPoint",Vector2.yAxis)
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"Image","rbxassetid://121989097272758")
	SetProperty(temp4,"ImageColor3",BrightText)
	table.insert(Array_Bright_Image,temp4)
	--SetProperty(Import_Icon,"Name","Import_Icon")
	SetProperty(temp4,"Position",CacheArray[63])
	SetProperty(temp4,"Size",temp)
	SetProperty(temp4,"Parent",temp_Folder)
end
temp4 = Instance.new("Frame") do
	SetProperty(temp4,"AnchorPoint",Vector2_Half_Zero)
	SetProperty(temp4,"BackgroundColor3",BrightText)
	table.insert(Array_ColorFrame,temp4)
	SetProperty(temp4,"BorderSizePixel",0)
	--SetProperty(Export_Frame,"Name","Export_Frame")
	SetProperty(temp4,"Position",CacheArray[61])
	SetProperty(temp4,"Size",UDim2_new_0_3_1_i63)
	SetProperty(temp4,"Parent",temp_Folder)
end
temp4 = Instance.new("Frame") do
	SetProperty(temp4,"AnchorPoint",Vector2_Half_Zero)
	SetProperty(temp4,"BackgroundColor3",BrightText)
	table.insert(Array_ColorFrame,temp4)
	SetProperty(temp4,"BorderSizePixel",0)
	--SetProperty(Export_Frame_1,"Name","Export_Frame")
	SetProperty(temp4,"Position",UDim2.new(0.167,25,0,50))
	SetProperty(temp4,"Size",UDim2_new_0_3_1_i63)
	SetProperty(temp4,"Parent",temp_Folder)
end
temp4 = Instance.new("ImageButton") do
	SetProperty(temp4,"AnchorPoint",Vector2_Half_One)
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"Image","rbxassetid://88272104939493")
	SetProperty(temp4,"ImageColor3",BrightText)
	table.insert(Array_Bright_Image,temp4)
	--SetProperty(Code_Export_Button,"Name","Code_Export_Button")
	SetProperty(temp4,"Position",UDim2.new(0.083,25,1,-15))
	SetProperty(temp4,"Size",CacheArray[64])
	SetProperty(temp4,"Parent",temp_Folder)
end
--Code_Export_Button
ExportImport_Button_Hover(temp4)

local Export_Script:LuaSourceContainer?=nil


Connect(GetProperty(temp4,"MouseButton1Click"),function():()
	PlaySound("rbxassetid://103866342467024",2)

	local Font_ = Font_
	local IsBinaryFormat = true
	local PromptSave = false
	local CompressionLvl = 22

	local Window,Bar = CreateWindow("Export Code")
	local Ok = Instance.new("TextButton") do
		SetProperty(Ok,"AnchorPoint",Vector2_Half_One)
		SetProperty(Ok,"BackgroundColor3",Color3_White)
		SetProperty(Ok,"BorderSizePixel",0)
		SetProperty(Ok,"FontFace",Font_)
		SetProperty(Ok,"Position",Ok_Pos)
		SetProperty(Ok,"Size",Ok_Size)
		SetProperty(Ok,"Text","Ok")
		SetProperty(Ok,"TextColor3",Color3_Black)
		SetProperty(Ok,"TextSize",50)
		SetProperty(Ok,"ZIndex",10)
		SetProperty(Ok,"Parent",Window)
	end
	--[Children] {
	local temp = Instance.new("UIGradient") do
		SetProperty(temp,"Color",Window_Gradient)
		SetProperty(temp,"Rotation",-90)
		SetProperty(temp,"Parent",Ok)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_2)
		SetProperty(temp,"Transparency",0.9)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Ok)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_1)
		SetProperty(temp,"Transparency",0.75)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Ok)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"Transparency",0.5)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Ok)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_3)
		SetProperty(temp,"Transparency",0.95)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Ok)
	end
	local UDim2_fromScale_0_19__0_344 = CacheArray[39]
	--Save_Label
	temp = Instance.new("TextLabel") do
		SetProperty(temp,"AnchorPoint",Vector2.one)
		SetProperty(temp,"BackgroundTransparency",1)
		SetProperty(temp,"FontFace",Font_)
		--SetProperty(temp,"Name","Save_Label")
		SetProperty(temp,"Position",CacheArray[65])
		SetProperty(temp,"Size",UDim2_fromScale_0_19__0_344)
		SetProperty(temp,"Text","Save")
		SetProperty(temp,"TextColor3",Color3_Black)
		SetProperty(temp,"TextSize",40)
		SetProperty(temp,"TextTruncate",Enum.TextTruncate.SplitWord)
		SetProperty(temp,"ZIndex",10)
		SetProperty(temp,"Parent",Window)
	end

	local Save_Button = Instance.new("ImageButton") do
		SetProperty(Save_Button,"AnchorPoint",Vector2.one)
		SetProperty(Save_Button,"AutoButtonColor",false)
		SetProperty(Save_Button,"BackgroundTransparency",1)
		SetProperty(Save_Button,"Image","rbxassetid://78966475852487")
		--SetProperty(Save_Button,"Name","Save_Button")
		SetProperty(Save_Button,"Position",CacheArray[66])
		SetProperty(Save_Button,"Size",CacheArray[5])
		SetProperty(Save_Button,"Parent",Window)
	end

	Connect(GetProperty(Save_Button,"MouseButton1Click"),function():()
		local _PromptSave = not PromptSave
		PromptSave=_PromptSave
		if _PromptSave then
			SetProperty(Save_Button,"Image","rbxassetid://131950065573162")
			return
		end
		SetProperty(Save_Button,"Image","rbxassetid://78966475852487")
	end)
	--Compression_Label
	temp = Instance.new("TextLabel") do
		SetProperty(temp,"AnchorPoint",Vector2_Half_One)
		SetProperty(temp,"BackgroundTransparency",1)
		SetProperty(temp,"FontFace",Font_)
		--SetProperty(Compression_Label,"Name","Compression_Label")
		SetProperty(temp,"Position",CacheArray[40])
		SetProperty(temp,"Size",UDim2_fromScale_0_19__0_344)
		SetProperty(temp,"Text","Compression")
		SetProperty(temp,"TextColor3",Color3_Black)
		SetProperty(temp,"TextSize",16)
		SetProperty(temp,"TextTruncate",Enum.TextTruncate.SplitWord)
		SetProperty(temp,"ZIndex",10)
		SetProperty(temp,"Parent",Window)
	end
	local Compression = Instance.new("TextBox") do
		SetProperty(Compression,"AnchorPoint",Vector2_Half_One)
		SetProperty(Compression,"BackgroundColor3",Color3_White)
		SetProperty(Compression,"BorderSizePixel",0)
		SetProperty(Compression,"ClearTextOnFocus",false)
		SetProperty(Compression,"FontFace",Font_)
		--SetProperty(Compression,"Name","Compression")
		SetProperty(Compression,"Position",CacheArray[41])
		SetProperty(Compression,"Size",CacheArray[42])
		SetProperty(Compression,"Text","22")
		SetProperty(Compression,"TextColor3",Color3_Black)
		SetProperty(Compression,"TextSize",50)
		SetProperty(Compression,"ZIndex",10)
		SetProperty(Compression,"Parent",Window)
	end
	Connect(GetProperty(Compression,"FocusLost"),function():()
		local num = math.clamp((tonumber(GetProperty(Compression,"Text")) or 22)//1,-7,22)
		CompressionLvl=num
		SetProperty(Compression,"Text",tostring(num))
	end)
	--[Children] {
	temp = Instance.new("UIGradient") do
		SetProperty(temp,"Color",Window_Gradient)
		SetProperty(temp,"Rotation",-90)
		SetProperty(temp,"Parent",Compression)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_2)
		SetProperty(temp,"Transparency",0.9)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Compression)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_1)
		SetProperty(temp,"Transparency",0.75)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Compression)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"Transparency",0.5)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Compression)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_3)
		SetProperty(temp,"Transparency",0.95)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Compression)
	end
	--}

	local Binary = Instance.new("TextButton") do
		SetProperty(Binary,"AnchorPoint",Vector2_Half_One)
		SetProperty(Binary,"BackgroundColor3",Color3_White)
		SetProperty(Binary,"BorderSizePixel",0)
		SetProperty(Binary,"FontFace",Font_)
		--SetProperty(Binary,"Name","Binary")
		SetProperty(Binary,"Position",CacheArray[1])
		SetProperty(Binary,"Size",Ok_Size)
		SetProperty(Binary,"Text","Binary")
		SetProperty(Binary,"TextColor3",Color3_Black)
		SetProperty(Binary,"TextSize",50)
		SetProperty(Binary,"TextTruncate",Enum.TextTruncate.SplitWord)
		SetProperty(Binary,"ZIndex",10)
		SetProperty(Binary,"Parent",Window)
	end
	--[Children] {
	temp = Instance.new("UIGradient") do
		SetProperty(temp,"Color",Window_Gradient)
		SetProperty(temp,"Rotation",-90)
		SetProperty(temp,"Parent",Binary)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_2)
		SetProperty(temp,"Transparency",0.9)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Binary)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_1)
		SetProperty(temp,"Transparency",0.75)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Binary)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"Transparency",0.5)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Binary)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_3)
		SetProperty(temp,"Transparency",0.95)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Binary)
	end
	local SelectionStroke = Instance.new("UIStroke") do
		SetProperty(SelectionStroke,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(SelectionStroke,"Color",SelectionColor)
		--SetProperty(SelectionStroke,"Name","SelectionStroke")
		SetProperty(SelectionStroke,"Thickness",2)
		SetProperty(SelectionStroke,"ZIndex",10)
		SetProperty(SelectionStroke,"Parent",Binary)
	end
	--}
	Connect(GetProperty(Binary,"MouseButton1Click"),function():()
		IsBinaryFormat=true
		SetProperty(SelectionStroke,"Parent",Binary)
	end)

	local JSON = Instance.new("TextButton") do
		SetProperty(JSON,"AnchorPoint",Vector2_Half_One)
		SetProperty(JSON,"BackgroundColor3",Color3_White)
		SetProperty(JSON,"BorderSizePixel",0)
		SetProperty(JSON,"FontFace",Font_)
		--SetProperty(JSON,"Name","JSON")
		SetProperty(JSON,"Position",CacheArray[77])
		SetProperty(JSON,"Size",Ok_Size)
		SetProperty(JSON,"Text","JSON")
		SetProperty(JSON,"TextColor3",Color3_Black)
		SetProperty(JSON,"TextSize",50)
		SetProperty(JSON,"TextTruncate",Enum.TextTruncate.SplitWord)
		SetProperty(JSON,"ZIndex",10)
		SetProperty(JSON,"Parent",Window)
	end
	Connect(GetProperty(JSON,"MouseButton1Click"),function():()
		IsBinaryFormat=false
		SetProperty(SelectionStroke,"Parent",JSON)
	end)
	--[Children] {
	temp = Instance.new("UIGradient") do
		SetProperty(temp,"Color",Window_Gradient)
		SetProperty(temp,"Rotation",-90)
		SetProperty(temp,"Parent",JSON)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_2)
		SetProperty(temp,"Transparency",0.9)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",JSON)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_1)
		SetProperty(temp,"Transparency",0.75)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",JSON)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"Transparency",0.5)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",JSON)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_3)
		SetProperty(temp,"Transparency",0.95)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",JSON)
	end
	--}
	Connect(GetProperty(Ok,"MouseButton1Click"),function():()
		Destroy(Bar)
		PlaySound("rbxassetid://105989164103918",2)
		local script = Export_Script::LuaSourceContainer
		if not script then
			script = Instance.new("Script")
			SetProperty(script,"Archivable",false)
			SetProperty(script,"RunContext",Enum.RunContext.Plugin)
			SetProperty(script,"Enabled",false)
			SetProperty(script,"Name","Export_"..UserName)
			SetProperty(script,"Parent",game)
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
	SetProperty(temp4,"AnchorPoint",Vector2_Half_One)
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"Image","rbxassetid://88272104939493")
	SetProperty(temp4,"ImageColor3",BrightText)
	table.insert(Array_Bright_Image,temp4)
	--SetProperty(BinaryLayout_Export_Button,"Name","BinaryLayout_Export_Button")
	SetProperty(temp4,"Position",CacheArray[67])
	SetProperty(temp4,"Size",CacheArray[64])
	SetProperty(temp4,"Parent",temp_Folder)
end
--BinaryLayout_Export_Button
ExportImport_Button_Hover(temp4)
Connect(GetProperty(temp4,"MouseButton1Click"),function():()
	PlaySound("rbxassetid://103866342467024",2)

	local Font_ = Font_
	local IsBinaryFormat = true
	local PromptSave = false
	local CompressionLvl = 22

	local Window,Bar = CreateWindow("Export Binary Layout")
	local Ok = Instance.new("TextButton") do
		SetProperty(Ok,"AnchorPoint",Vector2_Half_One)
		SetProperty(Ok,"BackgroundColor3",Color3_White)
		SetProperty(Ok,"BorderSizePixel",0)
		SetProperty(Ok,"FontFace",Font_)
		SetProperty(Ok,"Position",Ok_Pos)
		SetProperty(Ok,"Size",Ok_Size)
		SetProperty(Ok,"Text","Ok")
		SetProperty(Ok,"TextColor3",Color3_Black)
		SetProperty(Ok,"TextSize",50)
		SetProperty(Ok,"ZIndex",10)
		SetProperty(Ok,"Parent",Window)
	end
	--[Children] {
	local temp = Instance.new("UIGradient") do
		SetProperty(temp,"Color",Window_Gradient)
		SetProperty(temp,"Rotation",-90)
		SetProperty(temp,"Parent",Ok)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_2)
		SetProperty(temp,"Transparency",0.9)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Ok)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_1)
		SetProperty(temp,"Transparency",0.75)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Ok)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"Transparency",0.5)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Ok)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_3)
		SetProperty(temp,"Transparency",0.95)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Ok)
	end
	local UDim2_fromScale_0_19__0_344 = CacheArray[39]
	--Save_Label
	temp = Instance.new("TextLabel") do
		SetProperty(temp,"AnchorPoint",Vector2.one)
		SetProperty(temp,"BackgroundTransparency",1)
		SetProperty(temp,"FontFace",Font_)
		--SetProperty(temp,"Name","Save_Label")
		SetProperty(temp,"Position",CacheArray[65])
		SetProperty(temp,"Size",UDim2_fromScale_0_19__0_344)
		SetProperty(temp,"Text","Save")
		SetProperty(temp,"TextColor3",Color3_Black)
		SetProperty(temp,"TextSize",40)
		SetProperty(temp,"TextTruncate",Enum.TextTruncate.SplitWord)
		SetProperty(temp,"ZIndex",10)
		SetProperty(temp,"Parent",Window)
	end

	local Save_Button = Instance.new("ImageButton") do
		SetProperty(Save_Button,"AnchorPoint",Vector2.one)
		SetProperty(Save_Button,"AutoButtonColor",false)
		SetProperty(Save_Button,"BackgroundTransparency",1)
		SetProperty(Save_Button,"Image","rbxassetid://78966475852487")
		--SetProperty(Save_Button,"Name","Save_Button")
		SetProperty(Save_Button,"Position",CacheArray[66])
		SetProperty(Save_Button,"Size",CacheArray[5])
		SetProperty(Save_Button,"Parent",Window)
	end

	Connect(GetProperty(Save_Button,"MouseButton1Click"),function():()
		local _PromptSave = not PromptSave
		PromptSave=_PromptSave
		if _PromptSave then
			SetProperty(Save_Button,"Image","rbxassetid://131950065573162")
			return
		end
		SetProperty(Save_Button,"Image","rbxassetid://78966475852487")
	end)
	--Compression_Label
	temp = Instance.new("TextLabel") do
		SetProperty(temp,"AnchorPoint",Vector2_Half_One)
		SetProperty(temp,"BackgroundTransparency",1)
		SetProperty(temp,"FontFace",Font_)
		--SetProperty(Compression_Label,"Name","Compression_Label")
		SetProperty(temp,"Position",CacheArray[40])
		SetProperty(temp,"Size",UDim2_fromScale_0_19__0_344)
		SetProperty(temp,"Text","Compression")
		SetProperty(temp,"TextColor3",Color3_Black)
		SetProperty(temp,"TextSize",16)
		SetProperty(temp,"TextTruncate",Enum.TextTruncate.SplitWord)
		SetProperty(temp,"ZIndex",10)
		SetProperty(temp,"Parent",Window)
	end
	local Compression = Instance.new("TextBox") do
		SetProperty(Compression,"AnchorPoint",Vector2_Half_One)
		SetProperty(Compression,"BackgroundColor3",Color3_White)
		SetProperty(Compression,"BorderSizePixel",0)
		SetProperty(Compression,"ClearTextOnFocus",false)
		SetProperty(Compression,"FontFace",Font_)
		--SetProperty(Compression,"Name","Compression")
		SetProperty(Compression,"Position",CacheArray[41])
		SetProperty(Compression,"Size",CacheArray[42])
		SetProperty(Compression,"Text","22")
		SetProperty(Compression,"TextColor3",Color3_Black)
		SetProperty(Compression,"TextSize",50)
		SetProperty(Compression,"ZIndex",10)
		SetProperty(Compression,"Parent",Window)
	end
	Connect(GetProperty(Compression,"FocusLost"),function():()
		local num = math.clamp((tonumber(GetProperty(Compression,"Text")) or 22)//1,-7,22)
		CompressionLvl=num
		SetProperty(Compression,"Text",tostring(num))
	end)
	--[Children] {
	temp = Instance.new("UIGradient") do
		SetProperty(temp,"Color",Window_Gradient)
		SetProperty(temp,"Rotation",-90)
		SetProperty(temp,"Parent",Compression)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_2)
		SetProperty(temp,"Transparency",0.9)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Compression)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_1)
		SetProperty(temp,"Transparency",0.75)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Compression)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"Transparency",0.5)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Compression)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_3)
		SetProperty(temp,"Transparency",0.95)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Compression)
	end
	--}

	local Binary = Instance.new("TextButton") do
		SetProperty(Binary,"AnchorPoint",Vector2_Half_One)
		SetProperty(Binary,"BackgroundColor3",Color3_White)
		SetProperty(Binary,"BorderSizePixel",0)
		SetProperty(Binary,"FontFace",Font_)
		--SetProperty(Binary,"Name","Binary")
		SetProperty(Binary,"Position",CacheArray[1])
		SetProperty(Binary,"Size",Ok_Size)
		SetProperty(Binary,"Text","Binary")
		SetProperty(Binary,"TextColor3",Color3_Black)
		SetProperty(Binary,"TextSize",50)
		SetProperty(Binary,"TextTruncate",Enum.TextTruncate.SplitWord)
		SetProperty(Binary,"ZIndex",10)
		SetProperty(Binary,"Parent",Window)
	end
	--[Children] {
	temp = Instance.new("UIGradient") do
		SetProperty(temp,"Color",Window_Gradient)
		SetProperty(temp,"Rotation",-90)
		SetProperty(temp,"Parent",Binary)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_2)
		SetProperty(temp,"Transparency",0.9)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Binary)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_1)
		SetProperty(temp,"Transparency",0.75)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Binary)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"Transparency",0.5)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Binary)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_3)
		SetProperty(temp,"Transparency",0.95)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Binary)
	end
	local SelectionStroke = Instance.new("UIStroke") do
		SetProperty(SelectionStroke,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(SelectionStroke,"Color",SelectionColor)
		--SetProperty(SelectionStroke,"Name","SelectionStroke")
		SetProperty(SelectionStroke,"Thickness",2)
		SetProperty(SelectionStroke,"ZIndex",10)
		SetProperty(SelectionStroke,"Parent",Binary)
	end
	--}
	Connect(GetProperty(Binary,"MouseButton1Click"),function():()
		IsBinaryFormat=true
		SetProperty(SelectionStroke,"Parent",Binary)
	end)

	local JSON = Instance.new("TextButton") do
		SetProperty(JSON,"AnchorPoint",Vector2_Half_One)
		SetProperty(JSON,"BackgroundColor3",Color3_White)
		SetProperty(JSON,"BorderSizePixel",0)
		SetProperty(JSON,"FontFace",Font_)
		--SetProperty(JSON,"Name","JSON")
		SetProperty(JSON,"Position",CacheArray[77])
		SetProperty(JSON,"Size",Ok_Size)
		SetProperty(JSON,"Text","JSON")
		SetProperty(JSON,"TextColor3",Color3_Black)
		SetProperty(JSON,"TextSize",50)
		SetProperty(JSON,"TextTruncate",Enum.TextTruncate.SplitWord)
		SetProperty(JSON,"ZIndex",10)
		SetProperty(JSON,"Parent",Window)
	end
	Connect(GetProperty(JSON,"MouseButton1Click"),function():()
		IsBinaryFormat=false
		SetProperty(SelectionStroke,"Parent",JSON)
	end)
	--[Children] {
	temp = Instance.new("UIGradient") do
		SetProperty(temp,"Color",Window_Gradient)
		SetProperty(temp,"Rotation",-90)
		SetProperty(temp,"Parent",JSON)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_2)
		SetProperty(temp,"Transparency",0.9)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",JSON)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_1)
		SetProperty(temp,"Transparency",0.75)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",JSON)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"Transparency",0.5)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",JSON)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_3)
		SetProperty(temp,"Transparency",0.95)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",JSON)
	end
	--}
	Connect(GetProperty(Ok,"MouseButton1Click"),function():()
		Destroy(Bar)
		PlaySound("rbxassetid://105989164103918",2)
		local script = Export_Script::LuaSourceContainer
		if not script then
			script = Instance.new("Script")
			SetProperty(script,"Archivable",false)
			SetProperty(script,"RunContext",Enum.RunContext.Plugin)
			SetProperty(script,"Enabled",false)
			SetProperty(script,"Name","Export_"..UserName)
			SetProperty(script,"Parent",game)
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
	SetProperty(temp4,"AnchorPoint",Vector2_Half_One)
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"Image","rbxassetid://88272104939493")
	SetProperty(temp4,"ImageColor3",BrightText)
	table.insert(Array_Bright_Image,temp4)
	--SetProperty(All_Export_Button,"Name","All_Export_Button")
	SetProperty(temp4,"Position",UDim2.new(0.417,13,1,-15))
	SetProperty(temp4,"Size",CacheArray[64])
	SetProperty(temp4,"Parent",temp_Folder)
end

--Export All
ExportImport_Button_Hover(temp4)
Connect(GetProperty(temp4,"MouseButton1Click"),function():()
	PlaySound("rbxassetid://103866342467024",2)

	local Font_ = Font_
	local IsBinaryFormat = true
	local PromptSave = false
	local CompressionLvl = 22

	local Window,Bar = CreateWindow("Export Entire Save")
	local Ok = Instance.new("TextButton") do
		SetProperty(Ok,"AnchorPoint",Vector2_Half_One)
		SetProperty(Ok,"BackgroundColor3",Color3_White)
		SetProperty(Ok,"BorderSizePixel",0)
		SetProperty(Ok,"FontFace",Font_)
		SetProperty(Ok,"Position",Ok_Pos)
		SetProperty(Ok,"Size",Ok_Size)
		SetProperty(Ok,"Text","Ok")
		SetProperty(Ok,"TextColor3",Color3_Black)
		SetProperty(Ok,"TextSize",50)
		SetProperty(Ok,"ZIndex",10)
		SetProperty(Ok,"Parent",Window)
	end
	--[Children] {
	local temp = Instance.new("UIGradient") do
		SetProperty(temp,"Color",Window_Gradient)
		SetProperty(temp,"Rotation",-90)
		SetProperty(temp,"Parent",Ok)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_2)
		SetProperty(temp,"Transparency",0.9)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Ok)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_1)
		SetProperty(temp,"Transparency",0.75)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Ok)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"Transparency",0.5)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Ok)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_3)
		SetProperty(temp,"Transparency",0.95)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Ok)
	end
	local UDim2_fromScale_0_19__0_344 = CacheArray[39]
	--Save_Label
	temp = Instance.new("TextLabel") do
		SetProperty(temp,"AnchorPoint",Vector2.one)
		SetProperty(temp,"BackgroundTransparency",1)
		SetProperty(temp,"FontFace",Font_)
		--SetProperty(temp,"Name","Save_Label")
		SetProperty(temp,"Position",CacheArray[65])
		SetProperty(temp,"Size",UDim2_fromScale_0_19__0_344)
		SetProperty(temp,"Text","Save")
		SetProperty(temp,"TextColor3",Color3_Black)
		SetProperty(temp,"TextSize",40)
		SetProperty(temp,"TextTruncate",Enum.TextTruncate.SplitWord)
		SetProperty(temp,"ZIndex",10)
		SetProperty(temp,"Parent",Window)
	end

	local Save_Button = Instance.new("ImageButton") do
		SetProperty(Save_Button,"AnchorPoint",Vector2.one)
		SetProperty(Save_Button,"AutoButtonColor",false)
		SetProperty(Save_Button,"BackgroundTransparency",1)
		SetProperty(Save_Button,"Image","rbxassetid://78966475852487")
		--SetProperty(Save_Button,"Name","Save_Button")
		SetProperty(Save_Button,"Position",CacheArray[66])
		SetProperty(Save_Button,"Size",CacheArray[5])
		SetProperty(Save_Button,"Parent",Window)
	end

	Connect(GetProperty(Save_Button,"MouseButton1Click"),function():()
		local _PromptSave = not PromptSave
		PromptSave=_PromptSave
		if _PromptSave then
			SetProperty(Save_Button,"Image","rbxassetid://131950065573162")
			return
		end
		SetProperty(Save_Button,"Image","rbxassetid://78966475852487")
	end)

	--Compression_Label
	temp = Instance.new("TextLabel") do
		SetProperty(temp,"AnchorPoint",Vector2_Half_One)
		SetProperty(temp,"BackgroundTransparency",1)
		SetProperty(temp,"FontFace",Font_)
		--SetProperty(Compression_Label,"Name","Compression_Label")
		SetProperty(temp,"Position",CacheArray[40])
		SetProperty(temp,"Size",UDim2_fromScale_0_19__0_344)
		SetProperty(temp,"Text","Compression")
		SetProperty(temp,"TextColor3",Color3_Black)
		SetProperty(temp,"TextSize",16)
		SetProperty(temp,"TextTruncate",Enum.TextTruncate.SplitWord)
		SetProperty(temp,"ZIndex",10)
		SetProperty(temp,"Parent",Window)
	end
	local Compression = Instance.new("TextBox") do
		SetProperty(Compression,"AnchorPoint",Vector2_Half_One)
		SetProperty(Compression,"BackgroundColor3",Color3_White)
		SetProperty(Compression,"BorderSizePixel",0)
		SetProperty(Compression,"ClearTextOnFocus",false)
		SetProperty(Compression,"FontFace",Font_)
		--SetProperty(Compression,"Name","Compression")
		SetProperty(Compression,"Position",CacheArray[41])
		SetProperty(Compression,"Size",CacheArray[42])
		SetProperty(Compression,"Text","22")
		SetProperty(Compression,"TextColor3",Color3_Black)
		SetProperty(Compression,"TextSize",50)
		SetProperty(Compression,"ZIndex",10)
		SetProperty(Compression,"Parent",Window)
	end
	Connect(GetProperty(Compression,"FocusLost"),function():()
		local num = math.clamp((tonumber(GetProperty(Compression,"Text")) or 22)//1,-7,22)
		CompressionLvl=num
		SetProperty(Compression,"Text",tostring(num))
	end)
	--[Children] {
	temp = Instance.new("UIGradient") do
		SetProperty(temp,"Color",Window_Gradient)
		SetProperty(temp,"Rotation",-90)
		SetProperty(temp,"Parent",Compression)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_2)
		SetProperty(temp,"Transparency",0.9)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Compression)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_1)
		SetProperty(temp,"Transparency",0.75)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Compression)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"Transparency",0.5)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Compression)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_3)
		SetProperty(temp,"Transparency",0.95)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Compression)
	end
	--}

	local Binary = Instance.new("TextButton") do
		SetProperty(Binary,"AnchorPoint",Vector2_Half_One)
		SetProperty(Binary,"BackgroundColor3",Color3_White)
		SetProperty(Binary,"BorderSizePixel",0)
		SetProperty(Binary,"FontFace",Font_)
		--SetProperty(Binary,"Name","Binary")
		SetProperty(Binary,"Position",CacheArray[1])
		SetProperty(Binary,"Size",Ok_Size)
		SetProperty(Binary,"Text","Binary")
		SetProperty(Binary,"TextColor3",Color3_Black)
		SetProperty(Binary,"TextSize",50)
		SetProperty(Binary,"TextTruncate",Enum.TextTruncate.SplitWord)
		SetProperty(Binary,"ZIndex",10)
		SetProperty(Binary,"Parent",Window)
	end
	--[Children] {
	temp = Instance.new("UIGradient") do
		SetProperty(temp,"Color",Window_Gradient)
		SetProperty(temp,"Rotation",-90)
		SetProperty(temp,"Parent",Binary)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_2)
		SetProperty(temp,"Transparency",0.9)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Binary)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_1)
		SetProperty(temp,"Transparency",0.75)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Binary)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"Transparency",0.5)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Binary)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_3)
		SetProperty(temp,"Transparency",0.95)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Binary)
	end
	local SelectionStroke = Instance.new("UIStroke") do
		SetProperty(SelectionStroke,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(SelectionStroke,"Color",SelectionColor)
		--SetProperty(SelectionStroke,"Name","SelectionStroke")
		SetProperty(SelectionStroke,"Thickness",2)
		SetProperty(SelectionStroke,"ZIndex",10)
		SetProperty(SelectionStroke,"Parent",Binary)
	end
	--}
	Connect(GetProperty(Binary,"MouseButton1Click"),function():()
		IsBinaryFormat=true
		SetProperty(SelectionStroke,"Parent",Binary)
	end)

	local JSON = Instance.new("TextButton") do
		SetProperty(JSON,"AnchorPoint",Vector2_Half_One)
		SetProperty(JSON,"BackgroundColor3",Color3_White)
		SetProperty(JSON,"BorderSizePixel",0)
		SetProperty(JSON,"FontFace",Font_)
		--SetProperty(JSON,"Name","JSON")
		SetProperty(JSON,"Position",CacheArray[77])
		SetProperty(JSON,"Size",Ok_Size)
		SetProperty(JSON,"Text","JSON")
		SetProperty(JSON,"TextColor3",Color3_Black)
		SetProperty(JSON,"TextSize",50)
		SetProperty(JSON,"TextTruncate",Enum.TextTruncate.SplitWord)
		SetProperty(JSON,"ZIndex",10)
		SetProperty(JSON,"Parent",Window)
	end
	Connect(GetProperty(JSON,"MouseButton1Click"),function():()
		IsBinaryFormat=false
		SetProperty(SelectionStroke,"Parent",JSON)
	end)
	--[Children] {
	temp = Instance.new("UIGradient") do
		SetProperty(temp,"Color",Window_Gradient)
		SetProperty(temp,"Rotation",-90)
		SetProperty(temp,"Parent",JSON)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_2)
		SetProperty(temp,"Transparency",0.9)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",JSON)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_1)
		SetProperty(temp,"Transparency",0.75)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",JSON)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"Transparency",0.5)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",JSON)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_3)
		SetProperty(temp,"Transparency",0.95)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",JSON)
	end
	--}
	Connect(GetProperty(Ok,"MouseButton1Click"),function():()
		Destroy(Bar)
		PlaySound("rbxassetid://105989164103918",2)
		local script = Export_Script::LuaSourceContainer
		if not script then
			script = Instance.new("Script")
			SetProperty(script,"Archivable",false)
			SetProperty(script,"RunContext",Enum.RunContext.Plugin)
			SetProperty(script,"Enabled",false)
			SetProperty(script,"Name","Export_"..UserName)
			SetProperty(script,"Parent",game)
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
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"FontFace",Bold_Font)
	--SetProperty(Code_Title_Import,"Name","Code_Title_Import")
	SetProperty(temp4,"Position",CacheArray[3])
	SetProperty(temp4,"Size",CacheArray[59])
	SetProperty(temp4,"Text","Code")
	SetProperty(temp4,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp4)
	SetProperty(temp4,"TextSize",25)
	SetProperty(temp4,"TextTruncate",Enum.TextTruncate.SplitWord)
	SetProperty(temp4,"Parent",temp_Folder)
end
temp4 = Instance.new("Frame") do
	SetProperty(temp4,"AnchorPoint",Vector2_Half_Zero)
	SetProperty(temp4,"BackgroundColor3",BrightText)
	table.insert(Array_ColorFrame,temp4)
	SetProperty(temp4,"BorderSizePixel",0)
	--SetProperty(Import_Frame,"Name","Import_Frame")
	SetProperty(temp4,"Position",UDim2.new(0.667,0,0,50))
	SetProperty(temp4,"Size",UDim2_new_0_3_1_i63)
	SetProperty(temp4,"Parent",temp_Folder)
end
temp4 = Instance.new("Frame") do
	SetProperty(temp4,"AnchorPoint",Vector2_Half)
	SetProperty(temp4,"BackgroundColor3",BrightText)
	table.insert(Array_ColorFrame,temp4)
	SetProperty(temp4,"BorderSizePixel",0)
	SetProperty(temp4,"Position",CacheArray[17])
	SetProperty(temp4,"Size",UDim2_new_1_i50_0_3_OR_AUTOSAVE)
	SetProperty(temp4,"Parent",temp_Folder)
end
temp4 = Instance.new("TextLabel") do
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"FontFace",Bold_Font)
	--SetProperty(BinaryLayout_Title_Import,"Name","BinaryLayout_Title_Import")
	SetProperty(temp4,"Position",UDim2.new(0.667,3,0,50))
	SetProperty(temp4,"Size",CacheArray[60])
	SetProperty(temp4,"Text","Binary Layout")
	SetProperty(temp4,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp4)
	SetProperty(temp4,"TextSize",25)
	SetProperty(temp4,"TextTruncate",Enum.TextTruncate.SplitWord)
	SetProperty(temp4,"Parent",temp_Folder)
end
temp4 = Instance.new("Frame") do
	SetProperty(temp4,"AnchorPoint",Vector2_Half_Zero)
	SetProperty(temp4,"BackgroundColor3",BrightText)
	table.insert(Array_ColorFrame,temp4)
	SetProperty(temp4,"BorderSizePixel",0)
	--SetProperty(Import_Frame_1,"Name","Import_Frame")
	SetProperty(temp4,"Position",CacheArray[68])
	SetProperty(temp4,"Size",UDim2_new_0_3_1_i63)
	SetProperty(temp4,"Parent",temp_Folder)
end
temp4 = Instance.new("TextLabel") do
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"FontFace",Bold_Font)
	--SetProperty(All_Title_Import,"Name","All_Title_Import")
	SetProperty(temp4,"Position",CacheArray[68])
	SetProperty(temp4,"Size",CacheArray[62])
	SetProperty(temp4,"Text","All")
	SetProperty(temp4,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp4)
	SetProperty(temp4,"TextSize",25)
	SetProperty(temp4,"TextTruncate",Enum.TextTruncate.SplitWord)
	SetProperty(temp4,"Parent",temp_Folder)
end
temp4 = Instance.new("ImageButton") do
	SetProperty(temp4,"AnchorPoint",Vector2_Half_One)
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"Image","rbxassetid://121989097272758")
	SetProperty(temp4,"ImageColor3",BrightText)
	table.insert(Array_Bright_Image,temp4)
	--SetProperty(Code_Import_Button,"Name","Code_Import_Button")
	SetProperty(temp4,"Position",UDim2.new(0.583,0,1,-15))
	SetProperty(temp4,"Size",CacheArray[64])
	SetProperty(temp4,"Parent",temp_Folder)
end

--Import Code
ExportImport_Button_Hover(temp4)
Connect(GetProperty(temp4,"MouseButton1Click"),function():()
	PlaySound("rbxassetid://103866342467024",2)
	local Font_ = Font_
	local SkipMerge_Conflict = false--If false then override existing matches
	local Merge = false

	local Window,Bar = CreateWindow("Import Code")
	local Paste = Instance.new("TextButton") do
		SetProperty(Paste,"AnchorPoint",Vector2_Half_One)
		SetProperty(Paste,"BackgroundColor3",Color3_White)
		SetProperty(Paste,"BorderSizePixel",0)
		SetProperty(Paste,"FontFace",Font_)
		SetProperty(Paste,"Position",CacheArray[41])
		SetProperty(Paste,"Size",Ok_Size)
		SetProperty(Paste,"Text","Paste")
		SetProperty(Paste,"TextColor3",Color3_Black)
		SetProperty(Paste,"TextSize",50)
		SetProperty(Paste,"ZIndex",10)
		SetProperty(Paste,"Parent",Window)
	end
	--[Children] {
	local temp = Instance.new("UIGradient") do
		SetProperty(temp,"Color",Window_Gradient)
		SetProperty(temp,"Rotation",-90)
		SetProperty(temp,"Parent",Paste)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_2)
		SetProperty(temp,"Transparency",0.9)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Paste)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_1)
		SetProperty(temp,"Transparency",0.75)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Paste)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"Transparency",0.5)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Paste)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_3)
		SetProperty(temp,"Transparency",0.95)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Paste)
	end

	local Browse = Instance.new("TextButton") do
		SetProperty(Browse,"AnchorPoint",Vector2_Half_One)
		SetProperty(Browse,"BackgroundColor3",Color3_White)
		SetProperty(Browse,"BorderSizePixel",0)
		SetProperty(Browse,"FontFace",Font_)
		SetProperty(Browse,"Position",CacheArray[43])
		SetProperty(Browse,"Size",Ok_Size)
		SetProperty(Browse,"Text","Browse")
		SetProperty(Browse,"TextColor3",Color3_Black)
		SetProperty(Browse,"TextSize",50)
		SetProperty(Browse,"ZIndex",10)
		SetProperty(Browse,"Parent",Window)
	end
	--[Children] {
	temp = Instance.new("UIGradient") do
		SetProperty(temp,"Color",Window_Gradient)
		SetProperty(temp,"Rotation",-90)
		SetProperty(temp,"Parent",Browse)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_2)
		SetProperty(temp,"Transparency",0.9)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Browse)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_1)
		SetProperty(temp,"Transparency",0.75)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Browse)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"Transparency",0.5)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Browse)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_3)
		SetProperty(temp,"Transparency",0.95)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Browse)
	end
	local Text_Label  = Instance.new("TextLabel") do
		SetProperty(Text_Label,"AnchorPoint",Vector2_Half_Zero)
		SetProperty(Text_Label,"BackgroundTransparency",1)
		SetProperty(Text_Label,"FontFace",Font_)
		SetProperty(Text_Label,"Position",AreYouSure_Pos)
		SetProperty(Text_Label,"Size",AreYouSure_Size)
		SetProperty(Text_Label,"Text","Select or Paste Save")
		SetProperty(Text_Label,"TextColor3",Color3_Black)
		SetProperty(Text_Label,"TextSize",40)
		SetProperty(Text_Label,"ZIndex",10)
		SetProperty(Text_Label,"Parent",Window)
	end
	local Icon_real = Instance.new("ImageLabel") do
		SetProperty(Icon_real,"AnchorPoint",Vector2_Half)
		SetProperty(Icon_real,"BackgroundTransparency",1)
		SetProperty(Icon_real,"Image","rbxassetid://116737068396089")
		SetProperty(Icon_real,"Position",Warning_Pos)
		SetProperty(Icon_real,"Size",Warning_Size)
		SetProperty(Icon_real,"ZIndex",10)
		SetProperty(Icon_real,"Parent",Window)
	end
	local Merge_Overide = Instance.new("TextButton") do
		SetProperty(Merge_Overide,"AnchorPoint",Vector2_Half_One)
		SetProperty(Merge_Overide,"BackgroundColor3",Color3_White)
		SetProperty(Merge_Overide,"BorderSizePixel",0)
		SetProperty(Merge_Overide,"FontFace",Font_)
		--SetProperty(Binary,"Name","Binary")
		SetProperty(Merge_Overide,"Position",CacheArray[1])
		SetProperty(Merge_Overide,"Size",Ok_Size)
		SetProperty(Merge_Overide,"Text","Override")
		SetProperty(Merge_Overide,"TextColor3",Color3_Black)
		SetProperty(Merge_Overide,"TextSize",50)
		SetProperty(Merge_Overide,"TextTruncate",Enum.TextTruncate.SplitWord)
		SetProperty(Merge_Overide,"ZIndex",10)
		SetProperty(Merge_Overide,"Visible",false)
		SetProperty(Merge_Overide,"Parent",Window)
	end
	--[Children] {
	temp = Instance.new("UIGradient") do
		SetProperty(temp,"Color",Window_Gradient)
		SetProperty(temp,"Rotation",-90)
		SetProperty(temp,"Parent",Merge_Overide)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_2)
		SetProperty(temp,"Transparency",0.9)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Merge_Overide)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_1)
		SetProperty(temp,"Transparency",0.75)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Merge_Overide)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"Transparency",0.5)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Merge_Overide)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_3)
		SetProperty(temp,"Transparency",0.95)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Merge_Overide)
	end
	local SelectionStroke = Instance.new("UIStroke") do
		SetProperty(SelectionStroke,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(SelectionStroke,"Color",SelectionColor)
		--SetProperty(SelectionStroke,"Name","SelectionStroke")
		SetProperty(SelectionStroke,"Thickness",2)
		SetProperty(SelectionStroke,"ZIndex",10)
		SetProperty(SelectionStroke,"Parent",Merge_Overide)
	end
	--}
	Connect(GetProperty(Merge_Overide,"MouseButton1Click"),function():()
		SkipMerge_Conflict=false
		SetProperty(SelectionStroke,"Parent",Merge_Overide)
	end)

	local Mergle_Skip = Instance.new("TextButton") do
		SetProperty(Mergle_Skip,"AnchorPoint",Vector2_Half_One)
		SetProperty(Mergle_Skip,"BackgroundColor3",Color3_White)
		SetProperty(Mergle_Skip,"BorderSizePixel",0)
		SetProperty(Mergle_Skip,"FontFace",Font_)
		--SetProperty(JSON,"Name","JSON")
		SetProperty(Mergle_Skip,"Position",CacheArray[77])
		SetProperty(Mergle_Skip,"Size",Ok_Size)
		SetProperty(Mergle_Skip,"Text","Skip")
		SetProperty(Mergle_Skip,"TextColor3",Color3_Black)
		SetProperty(Mergle_Skip,"TextSize",50)
		SetProperty(Mergle_Skip,"TextTruncate",Enum.TextTruncate.SplitWord)
		SetProperty(Mergle_Skip,"ZIndex",10)
		SetProperty(Mergle_Skip,"Visible",false)
		SetProperty(Mergle_Skip,"Parent",Window)
	end
	Connect(GetProperty(Mergle_Skip,"MouseButton1Click"),function():()
		SkipMerge_Conflict=true
		SetProperty(SelectionStroke,"Parent",Mergle_Skip)
	end)
	--[Children] {
	temp = Instance.new("UIGradient") do
		SetProperty(temp,"Color",Window_Gradient)
		SetProperty(temp,"Rotation",-90)
		SetProperty(temp,"Parent",Mergle_Skip)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_2)
		SetProperty(temp,"Transparency",0.9)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Mergle_Skip)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_1)
		SetProperty(temp,"Transparency",0.75)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Mergle_Skip)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"Transparency",0.5)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Mergle_Skip)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_3)
		SetProperty(temp,"Transparency",0.95)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Mergle_Skip)
	end
	--}
	local MergeOrReplace = Instance.new("ImageButton") do
		SetProperty(MergeOrReplace,"AnchorPoint",Vector2_Half_One)
		SetProperty(MergeOrReplace,"BackgroundTransparency",1)
		SetProperty(MergeOrReplace,"Image","rbxassetid://93215350369553")
		--SetProperty(MergeOrReplace,"Name","MergeOrReplace")
		SetProperty(MergeOrReplace,"Position",Ok_Pos)
		SetProperty(MergeOrReplace,"Size",CacheArray[5])
		SetProperty(MergeOrReplace,"Parent",Window)
	end
	Connect(GetProperty(MergeOrReplace,"MouseButton1Click"),function():()
		local _Merge = not Merge
		Merge=_Merge
		if _Merge then
			SetProperty(MergeOrReplace,"Image","rbxassetid://95977477286688")
			SetProperty(Merge_Overide,"Visible",true)
			SetProperty(Mergle_Skip,"Visible",true)
			SetProperty(Icon_real,"Visible",false)
			SetProperty(Text_Label,"Visible",false)
			return
		end
		SetProperty(MergeOrReplace,"Image","rbxassetid://93215350369553")
		SetProperty(Merge_Overide,"Visible",false)
		SetProperty(Mergle_Skip,"Visible",false)
		SetProperty(Icon_real,"Visible",true)
		SetProperty(Text_Label,"Visible",true)
	end)
	local ParseImport = function(str:string):()
		local Destroy = Destroy
		Selected_Color_Key = nil
		local _Selected_Color_Window = Selected_Color_Window
		Selected_Color_Window = nil
		if _Selected_Color_Window then
			SetProperty(_Selected_Color_Window,"BackgroundColor3",TabColor)
		end
		SetProperty(Actions_SavedCode,"Text","")
		if string.sub(str,1,4)=="KLUv" then
			--valid ZSTD format
			local buff = Base64Decode(EncodingService,buffer.fromstring(str))
			if buffer.readu32(buff,0)~=0xFD2FB528 then
				local Window,Bar = CreateWindow("Import Code")
				SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
				local Ok = CreateWarningWindow(Window,"Import Failed: Invalid binary!","rbxassetid://101266206703626")
				Once(GetProperty(Ok,"MouseButton1Click"),function():()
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
				SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
				local Ok = CreateWarningWindow(Window,"Import Failed: Only accepts .YSPC!","rbxassetid://101266206703626")
				Once(GetProperty(Ok,"MouseButton1Click"),function():()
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
				SetProperty(Actions_SavedCode,"Text","")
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
				SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
				local Ok = CreateWarningWindow(Window,"Import Failed: Can not parse JSON!","rbxassetid://101266206703626")
				Once(GetProperty(Ok,"MouseButton1Click"),function():()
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
		SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
		local Ok = CreateWarningWindow(Window,"Success!","rbxassetid://116737068396089")
		Once(GetProperty(Ok,"MouseButton1Click"),function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		task.delay(5,Destroy,Bar)
		PlaySound("rbxassetid://118264684563077",1)
	end
	local SetTextFunction = CacheArray[14]

	--YSPC
	Connect(GetProperty(Paste,"MouseButton1Click"),function():()
		local script = Instance.new("Script")
		SetProperty(script,"Archivable",false)
		SetProperty(script,"RunContext",Enum.RunContext.Plugin)
		SetProperty(script,"Enabled",false)
		SetProperty(script,"Name","Code Import_"..UserName)
		SetProperty(script,"Parent",game)
		UpdateSourceAsync(ScriptEditorService,script,SetTextFunction)
		OpenScriptDocumentAsync(ScriptEditorService,script)
		local document = (CacheArray[12]::(ScriptEditorService,LuaSourceContainer)->ScriptDocument)(ScriptEditorService,script)
		if not document then Destroy(script)
			local Window,Bar = CreateWindow("Import Code")
			SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
			local Ok = CreateWarningWindow(Window,"Import Failed: Unable to retrieve a script document!","rbxassetid://101266206703626")
			Once(GetProperty(Ok,"MouseButton1Click"),function():()
				PlaySound("rbxassetid://135757009748193",1)
				Destroy(Bar)
			end)
			PlaySound("rbxassetid://134189051248016",2)
			task.delay(5,Destroy,Bar)
			return
		end
		(CacheArray[13]::(documet:ScriptDocument,cursorLine:number, cursorCharacter:number, anchorLine:number?, anchorCharacter:number?)->())(document,2,1)
		Once(GetProperty(document,"SelectionChanged"),function()
			local src = string.sub(GetEditorSource(ScriptEditorService,script),37)
			Destroy(script)
			ParseImport(src)
		end)
	end)
	Connect(GetProperty(Browse,"MouseButton1Click"),function():()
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
	SetProperty(temp4,"AnchorPoint",Vector2_Half_One)
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"Image","rbxassetid://121989097272758")
	SetProperty(temp4,"ImageColor3",BrightText)
	table.insert(Array_Bright_Image,temp4)
	--SetProperty(BinaryLayout_Import_Button,"Name","BinaryLayout_Import_Button")
	SetProperty(temp4,"Position",UDim2.new(0.75,0,1,-15))
	SetProperty(temp4,"Size",CacheArray[64])
	SetProperty(temp4,"Parent",temp_Folder)
end

--Import Layout
ExportImport_Button_Hover(temp4)
Connect(GetProperty(temp4,"MouseButton1Click"),function():()
	PlaySound("rbxassetid://103866342467024",2)
	local Font_ = Font_
	local SkipMerge_Conflict = false--If false then override existing matches
	local Merge = false

	local Window,Bar = CreateWindow("Import Binary Layout")
	local Paste = Instance.new("TextButton") do
		SetProperty(Paste,"AnchorPoint",Vector2_Half_One)
		SetProperty(Paste,"BackgroundColor3",Color3_White)
		SetProperty(Paste,"BorderSizePixel",0)
		SetProperty(Paste,"FontFace",Font_)
		SetProperty(Paste,"Position",CacheArray[41])
		SetProperty(Paste,"Size",Ok_Size)
		SetProperty(Paste,"Text","Paste")
		SetProperty(Paste,"TextColor3",Color3_Black)
		SetProperty(Paste,"TextSize",50)
		SetProperty(Paste,"ZIndex",10)
		SetProperty(Paste,"Parent",Window)
	end
	--[Children] {
	local temp = Instance.new("UIGradient") do
		SetProperty(temp,"Color",Window_Gradient)
		SetProperty(temp,"Rotation",-90)
		SetProperty(temp,"Parent",Paste)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_2)
		SetProperty(temp,"Transparency",0.9)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Paste)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_1)
		SetProperty(temp,"Transparency",0.75)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Paste)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"Transparency",0.5)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Paste)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_3)
		SetProperty(temp,"Transparency",0.95)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Paste)
	end

	local Browse = Instance.new("TextButton") do
		SetProperty(Browse,"AnchorPoint",Vector2_Half_One)
		SetProperty(Browse,"BackgroundColor3",Color3_White)
		SetProperty(Browse,"BorderSizePixel",0)
		SetProperty(Browse,"FontFace",Font_)
		SetProperty(Browse,"Position",CacheArray[43])
		SetProperty(Browse,"Size",Ok_Size)
		SetProperty(Browse,"Text","Browse")
		SetProperty(Browse,"TextColor3",Color3_Black)
		SetProperty(Browse,"TextSize",50)
		SetProperty(Browse,"ZIndex",10)
		SetProperty(Browse,"Parent",Window)
	end
	--[Children] {
	temp = Instance.new("UIGradient") do
		SetProperty(temp,"Color",Window_Gradient)
		SetProperty(temp,"Rotation",-90)
		SetProperty(temp,"Parent",Browse)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_2)
		SetProperty(temp,"Transparency",0.9)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Browse)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_1)
		SetProperty(temp,"Transparency",0.75)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Browse)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"Transparency",0.5)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Browse)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_3)
		SetProperty(temp,"Transparency",0.95)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Browse)
	end
	local Text_Label  = Instance.new("TextLabel") do
		SetProperty(Text_Label,"AnchorPoint",Vector2_Half_Zero)
		SetProperty(Text_Label,"BackgroundTransparency",1)
		SetProperty(Text_Label,"FontFace",Font_)
		SetProperty(Text_Label,"Position",AreYouSure_Pos)
		SetProperty(Text_Label,"Size",AreYouSure_Size)
		SetProperty(Text_Label,"Text","Select or Paste Save")
		SetProperty(Text_Label,"TextColor3",Color3_Black)
		SetProperty(Text_Label,"TextSize",40)
		SetProperty(Text_Label,"ZIndex",10)
		SetProperty(Text_Label,"Parent",Window)
	end
	local Icon_real = Instance.new("ImageLabel") do
		SetProperty(Icon_real,"AnchorPoint",Vector2_Half)
		SetProperty(Icon_real,"BackgroundTransparency",1)
		SetProperty(Icon_real,"Image","rbxassetid://116737068396089")
		SetProperty(Icon_real,"Position",Warning_Pos)
		SetProperty(Icon_real,"Size",Warning_Size)
		SetProperty(Icon_real,"ZIndex",10)
		SetProperty(Icon_real,"Parent",Window)
	end
	local Merge_Overide = Instance.new("TextButton") do
		SetProperty(Merge_Overide,"AnchorPoint",Vector2_Half_One)
		SetProperty(Merge_Overide,"BackgroundColor3",Color3_White)
		SetProperty(Merge_Overide,"BorderSizePixel",0)
		SetProperty(Merge_Overide,"FontFace",Font_)
		--SetProperty(Binary,"Name","Binary")
		SetProperty(Merge_Overide,"Position",CacheArray[1])
		SetProperty(Merge_Overide,"Size",Ok_Size)
		SetProperty(Merge_Overide,"Text","Override")
		SetProperty(Merge_Overide,"TextColor3",Color3_Black)
		SetProperty(Merge_Overide,"TextSize",50)
		SetProperty(Merge_Overide,"TextTruncate",Enum.TextTruncate.SplitWord)
		SetProperty(Merge_Overide,"ZIndex",10)
		SetProperty(Merge_Overide,"Visible",false)
		SetProperty(Merge_Overide,"Parent",Window)
	end
	--[Children] {
	temp = Instance.new("UIGradient") do
		SetProperty(temp,"Color",Window_Gradient)
		SetProperty(temp,"Rotation",-90)
		SetProperty(temp,"Parent",Merge_Overide)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_2)
		SetProperty(temp,"Transparency",0.9)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Merge_Overide)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_1)
		SetProperty(temp,"Transparency",0.75)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Merge_Overide)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"Transparency",0.5)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Merge_Overide)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_3)
		SetProperty(temp,"Transparency",0.95)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Merge_Overide)
	end
	local SelectionStroke = Instance.new("UIStroke") do
		SetProperty(SelectionStroke,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(SelectionStroke,"Color",SelectionColor)
		--SetProperty(SelectionStroke,"Name","SelectionStroke")
		SetProperty(SelectionStroke,"Thickness",2)
		SetProperty(SelectionStroke,"ZIndex",10)
		SetProperty(SelectionStroke,"Parent",Merge_Overide)
	end
	--}
	Connect(GetProperty(Merge_Overide,"MouseButton1Click"),function():()
		SkipMerge_Conflict=false
		SetProperty(SelectionStroke,"Parent",Merge_Overide)
	end)

	local Mergle_Skip = Instance.new("TextButton") do
		SetProperty(Mergle_Skip,"AnchorPoint",Vector2_Half_One)
		SetProperty(Mergle_Skip,"BackgroundColor3",Color3_White)
		SetProperty(Mergle_Skip,"BorderSizePixel",0)
		SetProperty(Mergle_Skip,"FontFace",Font_)
		--SetProperty(JSON,"Name","JSON")
		SetProperty(Mergle_Skip,"Position",CacheArray[77])
		SetProperty(Mergle_Skip,"Size",Ok_Size)
		SetProperty(Mergle_Skip,"Text","Skip")
		SetProperty(Mergle_Skip,"TextColor3",Color3_Black)
		SetProperty(Mergle_Skip,"TextSize",50)
		SetProperty(Mergle_Skip,"TextTruncate",Enum.TextTruncate.SplitWord)
		SetProperty(Mergle_Skip,"ZIndex",10)
		SetProperty(Mergle_Skip,"Visible",false)
		SetProperty(Mergle_Skip,"Parent",Window)
	end
	Connect(GetProperty(Mergle_Skip,"MouseButton1Click"),function():()
		SkipMerge_Conflict=true
		SetProperty(SelectionStroke,"Parent",Mergle_Skip)
	end)
	--[Children] {
	temp = Instance.new("UIGradient") do
		SetProperty(temp,"Color",Window_Gradient)
		SetProperty(temp,"Rotation",-90)
		SetProperty(temp,"Parent",Mergle_Skip)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_2)
		SetProperty(temp,"Transparency",0.9)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Mergle_Skip)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_1)
		SetProperty(temp,"Transparency",0.75)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Mergle_Skip)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"Transparency",0.5)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Mergle_Skip)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_3)
		SetProperty(temp,"Transparency",0.95)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Mergle_Skip)
	end
	--}
	local MergeOrReplace = Instance.new("ImageButton") do
		SetProperty(MergeOrReplace,"AnchorPoint",Vector2_Half_One)
		SetProperty(MergeOrReplace,"BackgroundTransparency",1)
		SetProperty(MergeOrReplace,"Image","rbxassetid://93215350369553")
		--SetProperty(MergeOrReplace,"Name","MergeOrReplace")
		SetProperty(MergeOrReplace,"Position",Ok_Pos)
		SetProperty(MergeOrReplace,"Size",CacheArray[5])
		SetProperty(MergeOrReplace,"Parent",Window)
	end
	Connect(GetProperty(MergeOrReplace,"MouseButton1Click"),function():()
		local _Merge = not Merge
		Merge=_Merge
		if _Merge then
			SetProperty(MergeOrReplace,"Image","rbxassetid://95977477286688")
			SetProperty(Merge_Overide,"Visible",true)
			SetProperty(Mergle_Skip,"Visible",true)
			SetProperty(Icon_real,"Visible",false)
			SetProperty(Text_Label,"Visible",false)
			return
		end
		SetProperty(MergeOrReplace,"Image","rbxassetid://93215350369553")
		SetProperty(Merge_Overide,"Visible",false)
		SetProperty(Mergle_Skip,"Visible",false)
		SetProperty(Icon_real,"Visible",true)
		SetProperty(Text_Label,"Visible",true)
	end)
	local ParseImport = function(str:string):()
		local Destroy = Destroy
		if string.sub(str,1,4)=="KLUv" then
			--valid ZSTD format
			local buff = Base64Decode(EncodingService,buffer.fromstring(str))
			if buffer.readu32(buff,0)~=0xFD2FB528 then
				local Window,Bar = CreateWindow("Import Binary Layout")
				SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
				local Ok = CreateWarningWindow(Window,"Import Failed: Invalid binary!","rbxassetid://101266206703626")
				Once(GetProperty(Ok,"MouseButton1Click"),function():()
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
				SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
				local Ok = CreateWarningWindow(Window,"Import Failed: Only accepts .YSBL!","rbxassetid://101266206703626")
				Once(GetProperty(Ok,"MouseButton1Click"),function():()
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
			SetProperty(KeyCount,"Text","0")
			SelectedBinaryField_Index=nil
			SelectedBinaryField_Window = nil

			table.clear(IndexChangedSignal)
			table.clear(ByteConsumptionFields)
			Selected_Color_Key_BinaryLayout=nil
			SetProperty(Actions_BanaryLayout,"Text","")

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
				SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
				local Ok = CreateWarningWindow(Window,"Import Failed: Can not parse JSON!","rbxassetid://101266206703626")
				Once(GetProperty(Ok,"MouseButton1Click"),function():()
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
			SetProperty(KeyCount,"Text","0")
			SelectedBinaryField_Index=nil
			SelectedBinaryField_Window=nil
			table.clear(IndexChangedSignal)
			table.clear(ByteConsumptionFields)
			Selected_Color_Key_BinaryLayout=nil
			SetProperty(Actions_BanaryLayout,"Text","")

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
		SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
		local Ok = CreateWarningWindow(Window,"Success!","rbxassetid://116737068396089")
		Once(GetProperty(Ok,"MouseButton1Click"),function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		task.delay(5,Destroy,Bar)
		PlaySound("rbxassetid://118264684563077",1)
	end
	local SetTextFunction = CacheArray[15]

	--YSBL
	Connect(GetProperty(Paste,"MouseButton1Click"),function():()
		local script = Instance.new("Script")
		SetProperty(script,"Archivable",false)
		SetProperty(script,"RunContext",Enum.RunContext.Plugin)
		SetProperty(script,"Enabled",false)
		SetProperty(script,"Name","Binary Layout Import_"..UserName)
		SetProperty(script,"Parent",game)
		UpdateSourceAsync(ScriptEditorService,script,SetTextFunction)
		OpenScriptDocumentAsync(ScriptEditorService,script)
		local document = (CacheArray[12]::(ScriptEditorService,LuaSourceContainer)->ScriptDocument)(ScriptEditorService,script)
		if not document then Destroy(script)
			local Window,Bar = CreateWindow("Import Binary Layout")
			SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
			local Ok = CreateWarningWindow(Window,"Import Failed: Unable to retrieve a script document!","rbxassetid://101266206703626")
			Once(GetProperty(Ok,"MouseButton1Click"),function():()
				PlaySound("rbxassetid://135757009748193",1)
				Destroy(Bar)
			end)
			PlaySound("rbxassetid://134189051248016",2)
			task.delay(5,Destroy,Bar)
			return
		end
		(CacheArray[13]::(documet:ScriptDocument,cursorLine:number, cursorCharacter:number, anchorLine:number?, anchorCharacter:number?)->())(document,2,1)
		Once(GetProperty(document,"SelectionChanged"),function()
			local src = string.sub(GetEditorSource(ScriptEditorService,script),46)
			Destroy(script)
			ParseImport(src)
		end)
	end)
	Connect(GetProperty(Browse,"MouseButton1Click"),function():()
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
	SetProperty(temp4,"AnchorPoint",Vector2_Half_One)
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"Image","rbxassetid://121989097272758")
	SetProperty(temp4,"ImageColor3",BrightText)
	table.insert(Array_Bright_Image,temp4)
	--SetProperty(All_Import_Button,"Name","All_Import_Button")
	SetProperty(temp4,"Position",UDim2.new(0.917,-12,1,-15))
	SetProperty(temp4,"Size",CacheArray[64])
	SetProperty(temp4,"Parent",temp_Folder)
end

--Import All
ExportImport_Button_Hover(temp4)
Connect(GetProperty(temp4,"MouseButton1Click"),function():()
	PlaySound("rbxassetid://103866342467024",2)
	local Font_ = Font_
	local SkipMerge_Conflict = false--If false then override existing matches
	local Merge = false

	local Window,Bar = CreateWindow("Import Entire Save")
	local Paste = Instance.new("TextButton") do
		SetProperty(Paste,"AnchorPoint",Vector2_Half_One)
		SetProperty(Paste,"BackgroundColor3",Color3_White)
		SetProperty(Paste,"BorderSizePixel",0)
		SetProperty(Paste,"FontFace",Font_)
		SetProperty(Paste,"Position",CacheArray[41])
		SetProperty(Paste,"Size",Ok_Size)
		SetProperty(Paste,"Text","Paste")
		SetProperty(Paste,"TextColor3",Color3_Black)
		SetProperty(Paste,"TextSize",50)
		SetProperty(Paste,"ZIndex",10)
		SetProperty(Paste,"Parent",Window)
	end
	--[Children] {
	local temp = Instance.new("UIGradient") do
		SetProperty(temp,"Color",Window_Gradient)
		SetProperty(temp,"Rotation",-90)
		SetProperty(temp,"Parent",Paste)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_2)
		SetProperty(temp,"Transparency",0.9)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Paste)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_1)
		SetProperty(temp,"Transparency",0.75)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Paste)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"Transparency",0.5)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Paste)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_3)
		SetProperty(temp,"Transparency",0.95)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Paste)
	end

	local Browse = Instance.new("TextButton") do
		SetProperty(Browse,"AnchorPoint",Vector2_Half_One)
		SetProperty(Browse,"BackgroundColor3",Color3_White)
		SetProperty(Browse,"BorderSizePixel",0)
		SetProperty(Browse,"FontFace",Font_)
		SetProperty(Browse,"Position",CacheArray[43])
		SetProperty(Browse,"Size",Ok_Size)
		SetProperty(Browse,"Text","Browse")
		SetProperty(Browse,"TextColor3",Color3_Black)
		SetProperty(Browse,"TextSize",50)
		SetProperty(Browse,"ZIndex",10)
		SetProperty(Browse,"Parent",Window)
	end
	--[Children] {
	temp = Instance.new("UIGradient") do
		SetProperty(temp,"Color",Window_Gradient)
		SetProperty(temp,"Rotation",-90)
		SetProperty(temp,"Parent",Browse)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_2)
		SetProperty(temp,"Transparency",0.9)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Browse)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_1)
		SetProperty(temp,"Transparency",0.75)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Browse)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"Transparency",0.5)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Browse)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_3)
		SetProperty(temp,"Transparency",0.95)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Browse)
	end
	local Text_Label  = Instance.new("TextLabel") do
		SetProperty(Text_Label,"AnchorPoint",Vector2_Half_Zero)
		SetProperty(Text_Label,"BackgroundTransparency",1)
		SetProperty(Text_Label,"FontFace",Font_)
		SetProperty(Text_Label,"Position",AreYouSure_Pos)
		SetProperty(Text_Label,"Size",AreYouSure_Size)
		SetProperty(Text_Label,"Text","Select or Paste Save")
		SetProperty(Text_Label,"TextColor3",Color3_Black)
		SetProperty(Text_Label,"TextSize",40)
		SetProperty(Text_Label,"ZIndex",10)
		SetProperty(Text_Label,"Parent",Window)
	end
	local Icon_real = Instance.new("ImageLabel") do
		SetProperty(Icon_real,"AnchorPoint",Vector2_Half)
		SetProperty(Icon_real,"BackgroundTransparency",1)
		SetProperty(Icon_real,"Image","rbxassetid://116737068396089")
		SetProperty(Icon_real,"Position",Warning_Pos)
		SetProperty(Icon_real,"Size",Warning_Size)
		SetProperty(Icon_real,"ZIndex",10)
		SetProperty(Icon_real,"Parent",Window)
	end
	local Merge_Overide = Instance.new("TextButton") do
		SetProperty(Merge_Overide,"AnchorPoint",Vector2_Half_One)
		SetProperty(Merge_Overide,"BackgroundColor3",Color3_White)
		SetProperty(Merge_Overide,"BorderSizePixel",0)
		SetProperty(Merge_Overide,"FontFace",Font_)
		--SetProperty(Binary,"Name","Binary")
		SetProperty(Merge_Overide,"Position",CacheArray[1])
		SetProperty(Merge_Overide,"Size",Ok_Size)
		SetProperty(Merge_Overide,"Text","Override")
		SetProperty(Merge_Overide,"TextColor3",Color3_Black)
		SetProperty(Merge_Overide,"TextSize",50)
		SetProperty(Merge_Overide,"TextTruncate",Enum.TextTruncate.SplitWord)
		SetProperty(Merge_Overide,"ZIndex",10)
		SetProperty(Merge_Overide,"Visible",false)
		SetProperty(Merge_Overide,"Parent",Window)
	end
	--[Children] {
	temp = Instance.new("UIGradient") do
		SetProperty(temp,"Color",Window_Gradient)
		SetProperty(temp,"Rotation",-90)
		SetProperty(temp,"Parent",Merge_Overide)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_2)
		SetProperty(temp,"Transparency",0.9)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Merge_Overide)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_1)
		SetProperty(temp,"Transparency",0.75)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Merge_Overide)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"Transparency",0.5)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Merge_Overide)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_3)
		SetProperty(temp,"Transparency",0.95)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Merge_Overide)
	end
	local SelectionStroke = Instance.new("UIStroke") do
		SetProperty(SelectionStroke,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(SelectionStroke,"Color",SelectionColor)
		--SetProperty(SelectionStroke,"Name","SelectionStroke")
		SetProperty(SelectionStroke,"Thickness",2)
		SetProperty(SelectionStroke,"ZIndex",10)
		SetProperty(SelectionStroke,"Parent",Merge_Overide)
	end
	--}
	Connect(GetProperty(Merge_Overide,"MouseButton1Click"),function():()
		SkipMerge_Conflict=false
		SetProperty(SelectionStroke,"Parent",Merge_Overide)
	end)

	local Mergle_Skip = Instance.new("TextButton") do
		SetProperty(Mergle_Skip,"AnchorPoint",Vector2_Half_One)
		SetProperty(Mergle_Skip,"BackgroundColor3",Color3_White)
		SetProperty(Mergle_Skip,"BorderSizePixel",0)
		SetProperty(Mergle_Skip,"FontFace",Font_)
		--SetProperty(JSON,"Name","JSON")
		SetProperty(Mergle_Skip,"Position",CacheArray[77])
		SetProperty(Mergle_Skip,"Size",Ok_Size)
		SetProperty(Mergle_Skip,"Text","Skip")
		SetProperty(Mergle_Skip,"TextColor3",Color3_Black)
		SetProperty(Mergle_Skip,"TextSize",50)
		SetProperty(Mergle_Skip,"TextTruncate",Enum.TextTruncate.SplitWord)
		SetProperty(Mergle_Skip,"ZIndex",10)
		SetProperty(Mergle_Skip,"Visible",false)
		SetProperty(Mergle_Skip,"Parent",Window)
	end
	Connect(GetProperty(Mergle_Skip,"MouseButton1Click"),function():()
		SkipMerge_Conflict=true
		SetProperty(SelectionStroke,"Parent",Mergle_Skip)
	end)
	--[Children] {
	temp = Instance.new("UIGradient") do
		SetProperty(temp,"Color",Window_Gradient)
		SetProperty(temp,"Rotation",-90)
		SetProperty(temp,"Parent",Mergle_Skip)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_2)
		SetProperty(temp,"Transparency",0.9)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Mergle_Skip)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_1)
		SetProperty(temp,"Transparency",0.75)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Mergle_Skip)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"Transparency",0.5)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Mergle_Skip)
	end
	temp = Instance.new("UIStroke") do
		SetProperty(temp,"ApplyStrokeMode",Enum.ApplyStrokeMode.Border)
		SetProperty(temp,"BorderOffset",UDim_new_0_3)
		SetProperty(temp,"Transparency",0.95)
		SetProperty(temp,"ZIndex",9)
		SetProperty(temp,"Parent",Mergle_Skip)
	end
	--}
	local MergeOrReplace = Instance.new("ImageButton") do
		SetProperty(MergeOrReplace,"AnchorPoint",Vector2_Half_One)
		SetProperty(MergeOrReplace,"BackgroundTransparency",1)
		SetProperty(MergeOrReplace,"Image","rbxassetid://93215350369553")
		--SetProperty(MergeOrReplace,"Name","MergeOrReplace")
		SetProperty(MergeOrReplace,"Position",Ok_Pos)
		SetProperty(MergeOrReplace,"Size",CacheArray[5])
		SetProperty(MergeOrReplace,"Parent",Window)
	end
	Connect(GetProperty(MergeOrReplace,"MouseButton1Click"),function():()
		local _Merge = not Merge
		Merge=_Merge
		if _Merge then
			SetProperty(MergeOrReplace,"Image","rbxassetid://95977477286688")
			SetProperty(Merge_Overide,"Visible",true)
			SetProperty(Mergle_Skip,"Visible",true)
			SetProperty(Icon_real,"Visible",false)
			SetProperty(Text_Label,"Visible",false)
			return
		end
		SetProperty(MergeOrReplace,"Image","rbxassetid://93215350369553")
		SetProperty(Merge_Overide,"Visible",false)
		SetProperty(Mergle_Skip,"Visible",false)
		SetProperty(Icon_real,"Visible",true)
		SetProperty(Text_Label,"Visible",true)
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
			SetProperty(_Selected_Color_Window,"BackgroundColor3",TabColor)
		end
		SetProperty(Actions_SavedCode,"Text","")
		for i,v in LiveBinaryFields do
			Destroy(v)
			LiveBinaryFields[i]=nil
		end
		SetProperty(KeyCount,"Text","0")
		SelectedBinaryField_Index=nil
		SelectedBinaryField_Window = nil

		table.clear(IndexChangedSignal)
		table.clear(ByteConsumptionFields)
		Selected_Color_Key_BinaryLayout=nil
		SetProperty(Actions_BanaryLayout,"Text","")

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
				SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
				local Ok = CreateWarningWindow(Window,"Import Failed: Invalid binary!","rbxassetid://101266206703626")
				Once(GetProperty(Ok,"MouseButton1Click"),function():()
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
				SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
				local Ok = CreateWarningWindow(Window,"Import Failed: Only accepts .YSPR!","rbxassetid://101266206703626")
				Once(GetProperty(Ok,"MouseButton1Click"),function():()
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

				SetProperty(ScaleSlider,"Position",UDim2.fromScale(_ScaleSlider_Procentage,0.5))
				SetProperty(Templates,"Size",UDim2.new(_ScaleSlider_Procentage,-6,1,0))
				SetProperty(LayoutEditor,"Size",UDim2.new(1-_ScaleSlider_Procentage,-6,1,0))
				SetProperty(LayoutEditor,"Position",UDim2.new(_ScaleSlider_Procentage,6,0,0))
				SetProperty(temp3::TextBox,"Text",tostring(_ScaleSlider_Procentage))

				local _AutoSaveTimeDelay = buffer.readu8(buff,EntryPtr)+1
				EntryPtr+=1
				AutoSaveTimeDelay=_AutoSaveTimeDelay
				local Volume = buffer.readu8(buff,EntryPtr)/255
				EntryPtr+=1
				SoundVolumeMult=Volume
				SetProperty(temp_Folder,"Text",tostring(Volume))
				local pack =  buffer.readu8(buff,EntryPtr)

				local AutoSaveEnabled= bit32.btest(pack,0b100)

				SetProperty(AutoSave_Input,"Text",tostring(_AutoSaveTimeDelay))
				if UDim2_new_1_i50_0_3_OR_AUTOSAVE then task.cancel(SavingThread) end
				UDim2_new_1_i50_0_3_OR_AUTOSAVE=AutoSaveEnabled
				if AutoSaveEnabled then
					SetProperty(AutoSave_Con,"Image","rbxassetid://131950065573162")
					SavingThread = task.delay(_AutoSaveTimeDelay*60,AutoSaveData)
				else
					SetProperty(AutoSave_Con,"Image","rbxassetid://78966475852487")
				end

				local Icons = bit32.btest(pack,0b10)--Icons
				temp5 = Icons
				if Icons then
					SetProperty(Icon_Button_Con,"Image","rbxassetid://131950065573162")
					for i,v in Icons_List do
						SetProperty(v,"Visible",true)
					end
				else--No icons
					SetProperty(Icon_Button_Con,"Image","rbxassetid://78966475852487")
					for i,v in Icons_List do
						SetProperty(v,"Visible",false)
					end
				end
				local _VolumeEnabled = bit32.btest(pack,0b1)
				VolumeEnabled = _VolumeEnabled
				if _VolumeEnabled then--Volume Enabled
					SetProperty(Mute_Con,"Image","rbxassetid://131950065573162")
				else--Not Volume Enabled
					SetProperty(Mute_Con,"Image","rbxassetid://78966475852487")
				end
			end
		else--assume json
			local try,res = pcall(JSONDecode,HttpService,str)
			if not try then
				local Window,Bar = CreateWindow("Import Entire Save")
				SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
				local Ok = CreateWarningWindow(Window,"Import Failed: Can not parse JSON!","rbxassetid://101266206703626")
				Once(GetProperty(Ok,"MouseButton1Click"),function():()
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
					SetProperty(Icon_Button_Con,"Image","rbxassetid://131950065573162")
					for i,v in Icons_List do
						SetProperty(v,"Visible",true)
					end
				else--No icons
					SetProperty(Icon_Button_Con,"Image","rbxassetid://78966475852487")
					for i,v in Icons_List do
						SetProperty(v,"Visible",false)
					end
				end

				local _VolumeEnabled = ImportTable.VolumeEnabled==true
				VolumeEnabled = _VolumeEnabled
				if _VolumeEnabled then--Volume Enabled
					SetProperty(Mute_Con,"Image","rbxassetid://131950065573162")
				else--Not Volume Enabled
					SetProperty(Mute_Con,"Image","rbxassetid://78966475852487")
				end

				local _ScaleSlider_Procentage = ((math.clamp(ImportTable.Slider,0,1)*255)//1)/255
				EntryPtr+=1
				ScaleSlider_Procentage=_ScaleSlider_Procentage

				SetProperty(ScaleSlider,"Position",UDim2.fromScale(_ScaleSlider_Procentage,0.5))
				SetProperty(Templates,"Size",UDim2.new(_ScaleSlider_Procentage,-6,1,0))
				SetProperty(LayoutEditor,"Size",UDim2.new(1-_ScaleSlider_Procentage,-6,1,0))
				SetProperty(LayoutEditor,"Position",UDim2.new(_ScaleSlider_Procentage,6,0,0))
				SetProperty(temp3::TextBox,"Text",tostring(_ScaleSlider_Procentage))

				local _AutoSaveTimeDelay = math.clamp(ImportTable.AutoSaveDelay+1,1,256)//1
				EntryPtr+=1
				AutoSaveTimeDelay=_AutoSaveTimeDelay
				local Volume = math.clamp(ImportTable.SoundVolume,0,1)
				EntryPtr+=1
				SoundVolumeMult=Volume
				SetProperty(temp_Folder,"Text",tostring(Volume))


				local AutoSaveEnabled= ImportTable.AUTOSAVE

				SetProperty(AutoSave_Input,"Text",tostring(_AutoSaveTimeDelay))
				if UDim2_new_1_i50_0_3_OR_AUTOSAVE then task.cancel(SavingThread) end
				UDim2_new_1_i50_0_3_OR_AUTOSAVE=AutoSaveEnabled
				if AutoSaveEnabled then
					SetProperty(AutoSave_Con,"Image","rbxassetid://131950065573162")
					SavingThread = task.delay(_AutoSaveTimeDelay*60,AutoSaveData)
				else
					SetProperty(AutoSave_Con,"Image","rbxassetid://78966475852487")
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
		SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
		local Ok = CreateWarningWindow(Window,"Success!","rbxassetid://116737068396089")
		Once(GetProperty(Ok,"MouseButton1Click"),function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		task.delay(5,Destroy,Bar)
		PlaySound("rbxassetid://118264684563077",1)
	end
	local SetTextFunction = CacheArray[16]

	--YSPR
	Connect(GetProperty(Paste,"MouseButton1Click"),function():()
		local script = Instance.new("Script")
		SetProperty(script,"Archivable",false)
		SetProperty(script,"RunContext",Enum.RunContext.Plugin)
		SetProperty(script,"Enabled",false)
		SetProperty(script,"Name","Entire Save Import_"..UserName)
		SetProperty(script,"Parent",game)
		UpdateSourceAsync(ScriptEditorService,script,SetTextFunction)
		OpenScriptDocumentAsync(ScriptEditorService,script)
		local document = (CacheArray[12]::(ScriptEditorService,LuaSourceContainer)->ScriptDocument)(ScriptEditorService,script)
		if not document then Destroy(script)
			local Window,Bar = CreateWindow("Import Entire Save")
			SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
			local Ok = CreateWarningWindow(Window,"Import Failed: Unable to retrieve a script document!","rbxassetid://101266206703626")
			Once(GetProperty(Ok,"MouseButton1Click"),function():()
				PlaySound("rbxassetid://135757009748193",1)
				Destroy(Bar)
			end)
			PlaySound("rbxassetid://134189051248016",2)
			task.delay(5,Destroy,Bar)
			return
		end
		(CacheArray[13]::(documet:ScriptDocument,cursorLine:number, cursorCharacter:number, anchorLine:number?, anchorCharacter:number?)->())(document,2,1)
		Once(GetProperty(document,"SelectionChanged"),function()
			local src = string.sub(GetEditorSource(ScriptEditorService,script),36)
			Destroy(script)
			ParseImport(src)
		end)
	end)
	Connect(GetProperty(Browse,"MouseButton1Click"),function():()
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
	SetProperty(temp_Folder,"BackgroundTransparency",1)
	--SetProperty(Callbacks,"Name","Callbacks")
	SetProperty(temp_Folder,"Position",UDim2.fromScale(0,0.35))
	SetProperty(temp_Folder,"Size",CacheArray[38])
	SetProperty(temp_Folder,"Parent",Settings_Tab)
end
--[Children] {
temp4 = Instance.new("TextLabel") do
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"FontFace",Font_)
	--SetProperty(Callbacks_1,"Name","Callbacks")
	SetProperty(temp4,"Size",CacheArray[69])
	SetProperty(temp4,"Text","Callbacks")
	SetProperty(temp4,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp4)
	SetProperty(temp4,"TextSize",50)
	SetProperty(temp4,"TextTruncate",Enum.TextTruncate.SplitWord)
	SetProperty(temp4,"Parent",temp_Folder)
end
temp4 = Instance.new("Frame") do
	SetProperty(temp4,"AnchorPoint",Vector2_Half)
	SetProperty(temp4,"BackgroundColor3",BrightText)
	table.insert(Array_ColorFrame,temp4)
	SetProperty(temp4,"BorderSizePixel",0)
	SetProperty(temp4,"Position",CacheArray[17])
	SetProperty(temp4,"Size",UDim2_new_1_i50_0_3_OR_AUTOSAVE)
	SetProperty(temp4,"Parent",temp_Folder)
end
temp4 = Instance.new("Frame") do
	SetProperty(temp4,"AnchorPoint",Vector2_Half)
	SetProperty(temp4,"BackgroundColor3",BrightText)
	table.insert(Array_ColorFrame,temp4)
	SetProperty(temp4,"BorderSizePixel",0)
	SetProperty(temp4,"Position",CacheArray[3])
	SetProperty(temp4,"Size",UDim2_new_1_i50_0_3_OR_AUTOSAVE)
	SetProperty(temp4,"Parent",temp_Folder)
end
temp4 = Instance.new("Frame") do
	SetProperty(temp4,"AnchorPoint",Vector2_Half_Zero)
	SetProperty(temp4,"BackgroundColor3",BrightText)
	table.insert(Array_ColorFrame,temp4)
	SetProperty(temp4,"BorderSizePixel",0)
	--SetProperty(Separators,"Name","Separators")
	SetProperty(temp4,"Position",CacheArray[70])
	SetProperty(temp4,"Size",UDim2_new_0_3_1_i63)
	SetProperty(temp4,"Parent",temp_Folder)
end
temp4 = Instance.new("Frame") do
	SetProperty(temp4,"AnchorPoint",Vector2_Half_Zero)
	SetProperty(temp4,"BackgroundColor3",BrightText)
	table.insert(Array_ColorFrame,temp4)
	SetProperty(temp4,"BorderSizePixel",0)
	--SetProperty(Separators_1,"Name","Separators")
	SetProperty(temp4,"Position",CacheArray[3])
	SetProperty(temp4,"Size",UDim2_new_0_3_1_i63)
	SetProperty(temp4,"Parent",temp_Folder)
end
temp4 = Instance.new("Frame") do
	SetProperty(temp4,"AnchorPoint",Vector2_Half_Zero)
	SetProperty(temp4,"BackgroundColor3",BrightText)
	table.insert(Array_ColorFrame,temp4)
	SetProperty(temp4,"BorderSizePixel",0)
	--SetProperty(Separators_2,"Name","Separators")
	SetProperty(temp4,"Position",CacheArray[71])
	SetProperty(temp4,"Size",UDim2_new_0_3_1_i63)
	SetProperty(temp4,"Parent",temp_Folder)
end
temp4 = Instance.new("TextLabel") do
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"FontFace",Bold_Font)
	--SetProperty(Datatypes_Label,"Name","Datatypes_Label")
	SetProperty(temp4,"Position",CacheArray[26])
	SetProperty(temp4,"Size",CacheArray[72])
	SetProperty(temp4,"Text","Data Types")
	SetProperty(temp4,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp4)
	SetProperty(temp4,"TextSize",25)
	SetProperty(temp4,"TextTruncate",Enum.TextTruncate.SplitWord)
	SetProperty(temp4,"Parent",temp_Folder)
end
temp4 = Instance.new("TextLabel") do
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"FontFace",Bold_Font)
	--SetProperty(Assembler_Label,"Name","Assembler_Label")
	SetProperty(temp4,"Position",CacheArray[70])
	SetProperty(temp4,"Size",CacheArray[73])
	SetProperty(temp4,"Text","Assembler")
	SetProperty(temp4,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp4)
	SetProperty(temp4,"TextSize",25)
	SetProperty(temp4,"TextTruncate",Enum.TextTruncate.SplitWord)
	SetProperty(temp4,"Parent",temp_Folder)
end
temp4 = Instance.new("TextLabel") do
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"FontFace",Bold_Font)
	--SetProperty(Emitters_Label,"Name","Emitters_Label")
	SetProperty(temp4,"Position",CacheArray[3])
	SetProperty(temp4,"Size",CacheArray[73])
	SetProperty(temp4,"Text","Emitters")
	SetProperty(temp4,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp4)
	SetProperty(temp4,"TextSize",25)
	SetProperty(temp4,"TextTruncate",Enum.TextTruncate.SplitWord)
	SetProperty(temp4,"Parent",temp_Folder)
end
temp4 = Instance.new("TextLabel") do
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"FontFace",Bold_Font)
	--SetProperty(Byte_Consumption_Label,"Name","Byte Consumption_Label")
	SetProperty(temp4,"Position",CacheArray[71])
	SetProperty(temp4,"Size",CacheArray[72])
	SetProperty(temp4,"Text","Byte Consumption")
	SetProperty(temp4,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp4)
	SetProperty(temp4,"TextSize",25)
	SetProperty(temp4,"TextTruncate",Enum.TextTruncate.SplitWord)
	SetProperty(temp4,"Parent",temp_Folder)
end
temp4 = Instance.new("ImageButton") do
	SetProperty(temp4,"AnchorPoint",Vector2.yAxis)
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"Image","rbxassetid://114795859731835")
	--SetProperty(OpenDatatypesScript,"Name","SaveDatatypesScript")
	SetProperty(temp4,"Position",UDim2.new(0,50,1,-15))
	SetProperty(temp4,"Size",CacheArray[74])
	SetProperty(temp4,"Parent",temp_Folder)
end

ExportImport_Button_Hover = nil--Live_Datatype_Draft_Script


ImageButton_Hover(temp4)
Connect(GetProperty(temp4,"MouseButton1Click"),function():()
	PlaySound("rbxassetid://103866342467024",2)
	local Live_Datatype_Draft_Script = ExportImport_Button_Hover::ModuleScript?
	if not Live_Datatype_Draft_Script then
		local Window,Bar = CreateWindow("Datatypes Save")
		SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
		local Ok = CreateWarningWindow(Window,"No live changes detected!","rbxassetid://101266206703626")
		Once(GetProperty(Ok,"MouseButton1Click"),function():()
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
		SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
		local Ok = CreateWarningWindow(Window,"Success!","rbxassetid://116737068396089")
		Once(GetProperty(Ok,"MouseButton1Click"),function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://118264684563077",1)
		task.delay(5,Destroy,Bar)
	else
		warn("[PrePack]: DataTypes compilation failed!",compiled)
		local Window,Bar = CreateWindow("Datatypes Save")
		SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
		local Ok = CreateWarningWindow(Window,"Compilation failed!","rbxassetid://101266206703626")
		Once(GetProperty(Ok,"MouseButton1Click"),function():()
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
	SetProperty(temp4,"AnchorPoint",Vector2.one)
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"Image","rbxassetid://133096250636992")
	--SetProperty(SaveDatatypeScript,"Name","OpenDatatypeScript")
	SetProperty(temp4,"Position",UDim2.new(0.25,-25,1,-15))
	SetProperty(temp4,"Size",CacheArray[74])
	SetProperty(temp4,"Parent",temp_Folder)
end
ImageButton_Hover(temp4)
Connect(GetProperty(temp4,"MouseButton1Click"),function():()
	PlaySound("rbxassetid://103866342467024",2)
	local _Live_Datatype_Draft_Script = ExportImport_Button_Hover::ModuleScript?
	if _Live_Datatype_Draft_Script then
		OpenScriptDocumentAsync(ScriptEditorService,_Live_Datatype_Draft_Script)
		return
	end
	local script = Instance.new("ModuleScript")
	SetProperty(script,"Name","Edit: Datatypes".."_"..UserName)
	SetProperty(script,"Archivable",false)
	SetProperty(script,"Parent",game)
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
	SetProperty(Bold_Font,"AnchorPoint",Vector2_Half_Zero)
	SetProperty(Bold_Font,"BackgroundColor3",InputFieldBackground)
	SetProperty(Bold_Font,"BorderColor3",InputFieldBorder)
	table.insert(Array_FieldBorder,Bold_Font)
	table.insert(Array_InputField,Bold_Font)
	SetProperty(Bold_Font,"ClipsDescendants",true)
	SetProperty(Bold_Font,"ClearTextOnFocus",false)
	SetProperty(Bold_Font,"FontFace",Font_)
	--SetProperty(AssemblerField,"Name","AssemblerField")
	SetProperty(Bold_Font,"Position",UDim2.new(0.375,0,0,75))
	SetProperty(Bold_Font,"Size",CacheArray[75])
	SetProperty(Bold_Font,"Text","Integrated")
	SetProperty(Bold_Font,"TextColor3",BrightText)
	table.insert(Array_BrightText,Bold_Font)
	SetProperty(Bold_Font,"TextSize",25)
	SetProperty(Bold_Font,"TextTruncate",Enum.TextTruncate.SplitWord)
	SetProperty(Bold_Font,"Parent",temp_Folder)
end
local IsFocused = GetProperty(Bold_Font,"IsFocused")::(TextBox)->boolean

Connect(GetProperty(Bold_Font,"Focused"),function():()
	local AssemblerField = Bold_Font
	local SetProperty = SetProperty
	local GetProperty = GetProperty
	local ButtonColor = ButtonColor
	local Font_ = Font_
	local BrightText = BrightText

	local AbsolutePos = GetProperty(AssemblerField,"AbsolutePosition")::Vector2
	local AbsoluteSize = GetProperty(AssemblerField,"AbsoluteSize")::Vector2
	local size = CacheArray[51]
	local tab = {}::{[string]:TextButton}

	local Options = Instance.new("ScrollingFrame") do
		temp7=Options
		SetProperty(Options,"Active",true)
		SetProperty(Options,"BackgroundTransparency",1)
		SetProperty(Options,"ScrollBarImageTransparency",1)
		--SetProperty(Options,"ScrollingEnabled",false)
		SetProperty(Options,"Size",UDim2.fromOffset(GetVector2(AbsoluteSize,"X"),125))
		SetProperty(Options,"Position",UDim2.fromOffset(GetVector2(AbsolutePos,"X"),GetVector2(AbsolutePos,"Y")+GetVector2(AbsoluteSize,"Y")))
		SetProperty(Options,"ZIndex",999)
		SetProperty(Options,"CanvasSize",UDim2.fromOffset(0,Assemblers_len*25))
	end

	for n,v in FindBestGuess(string.lower(GetProperty(AssemblerField,"Text")::string),Assemblers_Lower,Assemblers_len) do
		local Option = Instance.new("TextButton") do
			SetProperty(Option,"BackgroundColor3",ButtonColor)
			SetProperty(Option,"BorderSizePixel",0)
			SetProperty(Option,"FontFace",Font_)
			SetProperty(Option,"Size",size)
			SetProperty(Option,"Position",UDim2.fromOffset(0,(n-1)*25))
			SetProperty(Option,"TextColor3",BrightText)
			SetProperty(Option,"Text",v)
			SetProperty(Option,"ClipsDescendants",true)
			SetProperty(Option,"TextSize",20)
		end
		Once(GetProperty(Option,"MouseButton1Click"),function():()
			local v = v
			Destroy(Options)
			Current_Assembler_Key=v
			SetProperty(AssemblerField,"Text",v)
		end)
		tab[v]=Option
		SetProperty(Option,"Parent",Options)
	end
	temp6 = tab
	SetProperty(Options,"Parent",Main)
end)
Connect(GetProperty(Bold_Font,"FocusLost"),function(enter:boolean):()
	local res = FindBestGuess(string.lower(GetProperty(Bold_Font,"Text")::string),Assemblers_Lower,Assemblers_len)[1]::string
	SetProperty(Bold_Font,"Text",res)
	Current_Assembler_Key=res
	if enter then
		Destroy(temp7::ScrollingFrame)
		return
	end
	task.delay(0.25,Destroy,temp7::ScrollingFrame)
end)
Connect(GetPropertyChangedSignal(Bold_Font,"Text"),function():()
	if not IsFocused(Bold_Font) then return end
	local text = GetProperty(Bold_Font,"Text")::string
	if text=="" then return end
	local _text = string.lower(text)

	for i,v in FindBestGuess(_text,Assemblers_Lower,Assemblers_len) do
		--SetProperty(List_Options[v],"LayoutOrder",i)
		SetProperty((temp6::{[string]:TextButton})[v::string],"Position",UDim2.fromOffset(0,(i-1)*25))
	end
end)

temp4 = Instance.new("ImageButton") do
	SetProperty(temp4,"AnchorPoint",Vector2.one)
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"Image","rbxassetid://133096250636992")
	--SetProperty(SaveAssemblerScript,"Name","OpenAssemblerScript")
	SetProperty(temp4,"Position",UDim2.new(0.5,-25,1,-15))
	SetProperty(temp4,"Size",CacheArray[76])
	SetProperty(temp4,"Parent",temp_Folder)
end
ImageButton_Hover(temp4)


--temp8 is a Live Assembler Script
Connect(GetProperty(temp4,"MouseButton1Click"),function():()
	PlaySound("rbxassetid://103866342467024",2)
	local _Live_Assembler_Draft_Script = temp8::ModuleScript?
	if _Live_Assembler_Draft_Script then
		OpenScriptDocumentAsync(ScriptEditorService,_Live_Assembler_Draft_Script)
		return
	end
	local script = Instance.new("ModuleScript")
	SetProperty(script,"Name","Edit: Assemblers".."_"..UserName)
	SetProperty(script,"Archivable",false)
	SetProperty(script,"Parent",game)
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
temp4,temp9 = pcall(require,temp8)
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
	SetProperty(temp4,"AnchorPoint",Vector2.yAxis)
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"Image","rbxassetid://114795859731835")
	--SetProperty(OpenAssemblerScript,"Name","SaveAssemblerScript")
	SetProperty(temp4,"Position",CacheArray[67])
	SetProperty(temp4,"Size",CacheArray[76])
	SetProperty(temp4,"Parent",temp_Folder)
end
ImageButton_Hover(temp4)
--Save Assembler Script
Connect(GetProperty(temp4,"MouseButton1Click"),function():()
	PlaySound("rbxassetid://103866342467024",2)
	local Live_Assembler_Draft_Script = temp8::ModuleScript?
	if not Live_Assembler_Draft_Script then
		local Window,Bar = CreateWindow("Assemblers Save")
		SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
		local Ok = CreateWarningWindow(Window,"No live changes detected!","rbxassetid://101266206703626")
		Once(GetProperty(Ok,"MouseButton1Click"),function():()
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
		SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
		local Ok = CreateWarningWindow(Window,"Success!","rbxassetid://116737068396089")
		Once(GetProperty(Ok,"MouseButton1Click"),function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://118264684563077",1)
		task.delay(5,Destroy,Bar)
	else
		warn("[PrePack]: Failed to compile assembler script",compiled)
		local Window,Bar = CreateWindow("Assemblers Save")
		SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
		local Ok = CreateWarningWindow(Window,"Compilation failed!","rbxassetid://101266206703626")
		Once(GetProperty(Ok,"MouseButton1Click"),function():()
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
	SetProperty(temp4,"AnchorPoint",Vector2.one)
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"Image","rbxassetid://133096250636992")
	--SetProperty(SaveEmittersScript,"Name","OpenEmittersScript")
	SetProperty(temp4,"Position",UDim2.new(0.75,-25,1,-15))
	SetProperty(temp4,"Size",CacheArray[76])
	SetProperty(temp4,"Parent",temp_Folder)
end
ImageButton_Hover(temp4)

--temp11 = nil::ModuleScript?--Live_Emitter_Draft_Script
Connect(GetProperty(temp4,"MouseButton1Click"),function():()
	PlaySound("rbxassetid://103866342467024",2)
	local _Live_Assembler_Draft_Script = temp11::ModuleScript?
	if _Live_Assembler_Draft_Script then
		OpenScriptDocumentAsync(ScriptEditorService,_Live_Assembler_Draft_Script)
		return
	end
	local script = Instance.new("ModuleScript")
	SetProperty(script,"Name","Edit: Emitters".."_"..UserName)
	SetProperty(script,"Archivable",false)
	SetProperty(script,"Parent",game)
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
	SetProperty(temp4,"AnchorPoint",Vector2.yAxis)
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"Image","rbxassetid://114795859731835")
	--SetProperty(OpenEmittersScript,"Name","SaveEmittersScript")
	SetProperty(temp4,"Position",UDim2.new(0.5,25,1,-15))
	SetProperty(temp4,"Size",CacheArray[76])
	SetProperty(temp4,"Parent",temp_Folder)
end
ImageButton_Hover(temp4)
--Save Emitter script
Connect(GetProperty(temp4,"MouseButton1Click"),function():()
	PlaySound("rbxassetid://103866342467024",2)
	local Live_Emitter_Draft_Script = temp11::ModuleScript?
	if not Live_Emitter_Draft_Script then
		local Window,Bar = CreateWindow("Emitters Save")
		SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
		local Ok = CreateWarningWindow(Window,"No live changes detected!","rbxassetid://101266206703626")
		Once(GetProperty(Ok,"MouseButton1Click"),function():()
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
		SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
		local Ok = CreateWarningWindow(Window,"Success!","rbxassetid://116737068396089")
		Once(GetProperty(Ok,"MouseButton1Click"),function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://118264684563077",1)
		task.delay(5,Destroy,Bar)
	else
		warn("[PrePack]: Failed to compile assembler script",compiled)
		local Window,Bar = CreateWindow("Emitters Save")
		SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
		local Ok = CreateWarningWindow(Window,"Compilation failed!","rbxassetid://101266206703626")
		Once(GetProperty(Ok,"MouseButton1Click"),function():()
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
temp4,temp9 = pcall(require,temp11)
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
	SetProperty(UDim2_new_0_3_1_i63,"AnchorPoint",Vector2_Half_Zero)
	SetProperty(UDim2_new_0_3_1_i63,"BackgroundColor3",InputFieldBackground)
	SetProperty(UDim2_new_0_3_1_i63,"BorderColor3",InputFieldBorder)
	table.insert(Array_FieldBorder,UDim2_new_0_3_1_i63)
	table.insert(Array_InputField,UDim2_new_0_3_1_i63)
	SetProperty(UDim2_new_0_3_1_i63,"ClipsDescendants",true)
	SetProperty(UDim2_new_0_3_1_i63,"ClearTextOnFocus",false)
	SetProperty(UDim2_new_0_3_1_i63,"FontFace",Font_)
	--SetProperty(EmittersField,"Name","EmittersField")
	SetProperty(UDim2_new_0_3_1_i63,"Position",UDim2.new(0.625,0,0,75))
	SetProperty(UDim2_new_0_3_1_i63,"Size",CacheArray[75])
	SetProperty(UDim2_new_0_3_1_i63,"Text","UTF-8")
	SetProperty(UDim2_new_0_3_1_i63,"TextColor3",BrightText)
	table.insert(Array_BrightText,UDim2_new_0_3_1_i63)
	SetProperty(UDim2_new_0_3_1_i63,"TextSize",25)
	SetProperty(UDim2_new_0_3_1_i63,"TextTruncate",Enum.TextTruncate.SplitWord)
	SetProperty(UDim2_new_0_3_1_i63,"Parent",temp_Folder)
end
Connect(GetProperty(UDim2_new_0_3_1_i63,"Focused"),function():()
	local EmittersField = UDim2_new_0_3_1_i63
	local SetProperty = SetProperty
	local GetProperty = GetProperty
	local ButtonColor = ButtonColor
	local Font_ = Font_
	local BrightText = BrightText

	local AbsolutePos = GetProperty(EmittersField,"AbsolutePosition")::Vector2
	local AbsoluteSize = GetProperty(EmittersField,"AbsoluteSize")::Vector2
	local size = CacheArray[51]

	local tab = {}::{[string]:TextButton}


	local Options = Instance.new("ScrollingFrame") do
		temp7=Options
		SetProperty(Options,"Active",true)
		SetProperty(Options,"BackgroundTransparency",1)
		SetProperty(Options,"ScrollBarImageTransparency",1)
		--SetProperty(Options,"ScrollingEnabled",false)
		SetProperty(Options,"Size",UDim2.fromOffset(GetVector2(AbsoluteSize,"X"),125))
		SetProperty(Options,"Position",UDim2.fromOffset(GetVector2(AbsolutePos,"X"),GetVector2(AbsolutePos,"Y")+GetVector2(AbsoluteSize,"Y")))
		SetProperty(Options,"ZIndex",999)
		SetProperty(Options,"CanvasSize",UDim2.fromOffset(0,Emitters_len*25))
	end

	for n,v in FindBestGuess(string.lower(GetProperty(EmittersField,"Text")::string),Emitters_Lower,Emitters_len) do
		local Option = Instance.new("TextButton") do
			SetProperty(Option,"BackgroundColor3",ButtonColor)
			SetProperty(Option,"BorderSizePixel",0)
			SetProperty(Option,"FontFace",Font_)
			SetProperty(Option,"Size",size)
			SetProperty(Option,"Position",UDim2.fromOffset(0,(n-1)*25))
			SetProperty(Option,"TextColor3",BrightText)
			SetProperty(Option,"Text",v)
			SetProperty(Option,"ClipsDescendants",true)
			SetProperty(Option,"TextSize",20)
		end
		Once(GetProperty(Option,"MouseButton1Click"),function():()
			local v = v
			Destroy(Options)
			Current_Emitter_Key=v
			SetProperty(EmittersField,"Text",v)
		end)
		tab[v]=Option
		SetProperty(Option,"Parent",Options)
	end
	temp6 = tab
	SetProperty(Options,"Parent",Main)
end)
Connect(GetProperty(UDim2_new_0_3_1_i63,"FocusLost"),function(enter:boolean):()
	local res = FindBestGuess(string.lower(GetProperty(UDim2_new_0_3_1_i63,"Text")::string),Emitters_Lower,Emitters_len)[1]::string
	SetProperty(UDim2_new_0_3_1_i63,"Text",res)
	Current_Emitter_Key=res
	if enter then
		Destroy(temp7::ScrollingFrame)
		return
	end
	task.delay(0.25,Destroy,temp7::ScrollingFrame)
end)
Connect(GetPropertyChangedSignal(UDim2_new_0_3_1_i63,"Text"),function():()
	if not IsFocused(UDim2_new_0_3_1_i63) then return end
	local text = GetProperty(UDim2_new_0_3_1_i63,"Text")::string
	if text=="" then return end
	local _text = string.lower(text)

	for i,v in FindBestGuess(_text,Emitters_Lower,Emitters_len) do
		--SetProperty(List_Options[v],"LayoutOrder",i)
		SetProperty((temp6::{[string]:TextButton})[v::string],"Position",UDim2.fromOffset(0,(i-1)*25))
	end
end)
temp4 = Instance.new("ImageButton") do
	SetProperty(temp4,"AnchorPoint",Vector2.one)
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"Image","rbxassetid://133096250636992")
	--SetProperty(SaveByteConsumptionScript,"Name","OpenByteConsumptionScript")
	SetProperty(temp4,"Position",UDim2.new(1,-50,1,-15))
	SetProperty(temp4,"Size",CacheArray[74])
	SetProperty(temp4,"Parent",temp_Folder)
end
ImageButton_Hover(temp4)

--temp9 is ByteConsumption live now
--Open byte consumption source
Connect(GetProperty(temp4,"MouseButton1Click"),function():()
	PlaySound("rbxassetid://103866342467024",2)
	local _Live_ByteConsumption_Draft_Script = temp9::ModuleScript?
	if _Live_ByteConsumption_Draft_Script then
		OpenScriptDocumentAsync(ScriptEditorService,_Live_ByteConsumption_Draft_Script)
		return
	end
	local script = Instance.new("ModuleScript")
	SetProperty(script,"Name","Edit: ByteConsumption".."_"..UserName)
	SetProperty(script,"Archivable",false)
	SetProperty(script,"Parent",game)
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
	SetProperty(temp4,"AnchorPoint",Vector2.yAxis)
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"Image","rbxassetid://114795859731835")
	--SetProperty(OpenByteConsumptionScript,"Name","SaveByteConsumptionScript")
	SetProperty(temp4,"Position",UDim2.new(0.75,25,1,-15))
	SetProperty(temp4,"Size",CacheArray[74])
	SetProperty(temp4,"Parent",temp_Folder)
end
ImageButton_Hover(temp4)
Connect(GetProperty(temp4,"MouseButton1Click"),function():()
	PlaySound("rbxassetid://103866342467024",2)
	local Live_ByteConsumption_Draft_Script = temp9::ModuleScript?
	if not Live_ByteConsumption_Draft_Script then
		local Window,Bar = CreateWindow("Byte Consumption Save")
		SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
		local Ok = CreateWarningWindow(Window,"No live changes detected!","rbxassetid://101266206703626")
		Once(GetProperty(Ok,"MouseButton1Click"),function():()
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
		SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
		local Ok = CreateWarningWindow(Window,"Fallen back to integrated!","rbxassetid://101266206703626")
		Once(GetProperty(Ok,"MouseButton1Click"),function():()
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
		SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
		local Ok = CreateWarningWindow(Window,"Success!","rbxassetid://116737068396089")
		Once(GetProperty(Ok,"MouseButton1Click"),function():()
			PlaySound("rbxassetid://135757009748193",1)
			Destroy(Bar)
		end)
		PlaySound("rbxassetid://118264684563077",1)
		task.delay(5,Destroy,Bar)
	else
		Callback_OrderChange = IntegratedCallback_OrderChange
		warn("[PrePack]: Failed to compile byte consumption script",compiled)
		local Window,Bar = CreateWindow("Byte Consumption Save")
		SetProperty(Bar,"ZIndex",ZIndex_Focus+1)
		local Ok = CreateWarningWindow(Window,"Compilation failed!","rbxassetid://101266206703626")
		Once(GetProperty(Ok,"MouseButton1Click"),function():()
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
	SetProperty(temp_Folder,"BackgroundTransparency",1)
	--SetProperty(Configs,"Name","Configs")
	SetProperty(temp_Folder,"Position",UDim2.fromScale(0,0.7))
	SetProperty(temp_Folder,"Size",UDim2.fromScale(1,0.3))
	SetProperty(temp_Folder,"Parent",Settings_Tab)
end
temp4 = Instance.new("Frame") do
	SetProperty(temp4,"AnchorPoint",Vector2_Half)
	SetProperty(temp4,"BackgroundColor3",BrightText)
	table.insert(Array_ColorFrame,temp4)
	SetProperty(temp4,"BorderSizePixel",0)
	SetProperty(temp4,"Position",CacheArray[3])
	SetProperty(temp4,"Size",UDim2_new_1_i50_0_3_OR_AUTOSAVE)
	SetProperty(temp4,"Parent",temp_Folder)
end
--[Children] {
temp4 = Instance.new("TextLabel") do
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"FontFace",Font_)
	--SetProperty(Configs_1,"Name","Configs")
	SetProperty(temp4,"Size",CacheArray[69])
	SetProperty(temp4,"Text","Configurations")
	SetProperty(temp4,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp4)
	SetProperty(temp4,"TextSize",50)
	SetProperty(temp4,"TextTruncate",Enum.TextTruncate.SplitWord)
	SetProperty(temp4,"Parent",temp_Folder)
end
temp4 = Instance.new("Frame") do
	SetProperty(temp4,"AnchorPoint",Vector2_Half)
	SetProperty(temp4,"BackgroundColor3",BrightText)
	table.insert(Array_ColorFrame,temp4)
	SetProperty(temp4,"BorderSizePixel",0)
	SetProperty(temp4,"Position",UDim2.new(0.5,0,1,-3))
	SetProperty(temp4,"Size",UDim2_new_1_i50_0_3_OR_AUTOSAVE)
	SetProperty(temp4,"Parent",temp_Folder)
end


temp2 = Vector2.new(0,0.5) --Vector2_Zero_Half
temp4 = Instance.new("TextLabel") do
	SetProperty(temp4,"AnchorPoint",temp2)
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"ClipsDescendants",true)
	SetProperty(temp4,"FontFace",Font_)
	--SetProperty(Icons_Text,"Name","Icons_Text")
	SetProperty(temp4,"Position",UDim2.new(0,25,0.5,25))
	SetProperty(temp4,"Size",UDim2.new(0.25,-85,0,50))
	SetProperty(temp4,"Text","Icons")
	SetProperty(temp4,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp4)
	SetProperty(temp4,"TextSize",50)
	SetProperty(temp4,"TextTruncate",Enum.TextTruncate.SplitWord)
	SetProperty(temp4,"TextXAlignment",Enum.TextXAlignment.Left)
	SetProperty(temp4,"Parent",temp_Folder)
end

SetProperty(Icon_Button_Con,"Parent",temp_Folder)
temp4 = Instance.new("TextLabel") do
	SetProperty(temp4,"AnchorPoint",temp2)
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"ClipsDescendants",true)
	SetProperty(temp4,"FontFace",Font_)
	--SetProperty(Slider,"Name","Slider")
	SetProperty(temp4,"Position",UDim2.new(0.25,0,0.5,25))
	SetProperty(temp4,"Size",UDim2.new(0.25,-60,0,50))
	SetProperty(temp4,"Text","Slider")
	SetProperty(temp4,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp4)
	SetProperty(temp4,"TextSize",50)
	SetProperty(temp4,"TextTruncate",Enum.TextTruncate.SplitWord)
	SetProperty(temp4,"TextXAlignment",Enum.TextXAlignment.Left)
	SetProperty(temp4,"Parent",temp_Folder)
end
SetProperty(temp3,"Parent",temp_Folder)--Slider

--}
temp4 = Instance.new("TextLabel") do
	SetProperty(temp4,"AnchorPoint",temp2)
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"ClipsDescendants",true)
	SetProperty(temp4,"FontFace",Font_)
	--SetProperty(Volume Enabled_Text,"Name","AutoSave")
	SetProperty(temp4,"Position",UDim2.new(0.75,0,0.5,25))
	SetProperty(temp4,"Size",UDim2.new(0.25,-135,0,50))
	SetProperty(temp4,"Text","Save")
	SetProperty(temp4,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp4)
	SetProperty(temp4,"TextSize",50)
	SetProperty(temp4,"TextTruncate",Enum.TextTruncate.SplitWord)
	SetProperty(temp4,"TextXAlignment",Enum.TextXAlignment.Left)
	SetProperty(temp4,"Parent",temp_Folder)
end

SetProperty(Mute_Con,"Parent",temp_Folder)
--AutoSave_Con
SetProperty(AutoSave_Con,"Parent",temp_Folder)

--AutoSave_Input

SetProperty(AutoSave_Input,"Parent",temp_Folder)

Connect(GetProperty(AutoSave_Input,"FocusLost"),function():()
	local num = math.clamp((tonumber(GetProperty(AutoSave_Input,"Text")::string) or 1)//1,1,256)
	AutoSaveTimeDelay = num
	SetProperty(AutoSave_Input,"Text",tostring(num))
	if not UDim2_new_1_i50_0_3_OR_AUTOSAVE then return end
	task.cancel(SavingThread)
	SavingThread = task.delay(num*60,AutoSaveData)
end)
temp4 = Instance.new("TextLabel") do
	SetProperty(temp4,"AnchorPoint",temp2)
	SetProperty(temp4,"BackgroundTransparency",1)
	SetProperty(temp4,"ClipsDescendants",true)
	SetProperty(temp4,"FontFace",Font_)
	--SetProperty(Volume,"Name","Volume")
	SetProperty(temp4,"Position",UDim2.new(0.5,0,0.5,25))
	SetProperty(temp4,"Size",UDim2.new(0.25,-120,0,50))
	SetProperty(temp4,"Text","Volume")
	SetProperty(temp4,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp4)
	SetProperty(temp4,"TextSize",50)
	SetProperty(temp4,"TextTruncate",Enum.TextTruncate.SplitWord)
	SetProperty(temp4,"TextXAlignment",Enum.TextXAlignment.Left)
	SetProperty(temp4,"Parent",temp_Folder)
end

SoundVolumeMult = buffer.readu8(PluginData,EntryPtr)/255
EntryPtr+=1

--Volume_Input
temp_Folder = Instance.new("TextBox",temp_Folder) do
	SetProperty(temp_Folder,"AnchorPoint",CacheArray[4])
	SetProperty(temp_Folder,"BackgroundColor3",InputFieldBackground)
	SetProperty(temp_Folder,"BorderColor3",InputFieldBorder)
	table.insert(Array_FieldBorder,temp_Folder)
	table.insert(Array_InputField,temp_Folder)
	SetProperty(temp_Folder,"ClearTextOnFocus",false)
	SetProperty(temp_Folder,"ClipsDescendants",true)
	--SetProperty(temp_Folder,"Name","Volume_Input")
	SetProperty(temp_Folder,"Position",UDim2.new(0.75,-70,0.5,25))
	SetProperty(temp_Folder,"Size",CacheArray[5])
	SetProperty(temp_Folder,"Text",tostring(SoundVolumeMult))
	SetProperty(temp_Folder,"TextColor3",BrightText)
	table.insert(Array_BrightText,temp_Folder)
	SetProperty(temp_Folder,"TextSize",20)
end
Connect(GetProperty(temp_Folder,"FocusLost"),function():()
	local x = tonumber(GetProperty(temp_Folder,"Text")) or 1
	local Procentage = ((math.clamp(x,0,1)*255)//1)/255
	SoundVolumeMult=Procentage
	SetProperty(temp_Folder,"Text",tostring(Procentage))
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
	SetProperty(AutoSave_Con,"Image","rbxassetid://131950065573162")
else
	SetProperty(AutoSave_Con,"Image","rbxassetid://78966475852487")
end
Connect(GetProperty(AutoSave_Con,"MouseButton1Click"),function():()
	PlaySound("rbxassetid://103866342467024",2)
	local state = not UDim2_new_1_i50_0_3_OR_AUTOSAVE
	UDim2_new_1_i50_0_3_OR_AUTOSAVE=state
	if state then
		SetProperty(AutoSave_Con,"Image","rbxassetid://131950065573162")
		SavingThread = task.delay(AutoSaveTimeDelay*60,AutoSaveData)
		return
	end
	SetProperty(AutoSave_Con,"Image","rbxassetid://78966475852487")
	task.cancel(SavingThread)
end)

--Icons_Visible
temp5 = bit32.btest(temp4,0b10)--Icons
if temp5 then
	SetProperty(Icon_Button_Con,"Image","rbxassetid://131950065573162")
else--No icons
	SetProperty(Icon_Button_Con,"Image","rbxassetid://78966475852487")
	for i,v in Icons_List do
		SetProperty(v,"Visible",false)
	end
end
Connect(GetProperty(Icon_Button_Con,"MouseButton1Click"),function():()
	PlaySound("rbxassetid://103866342467024",2)
	local state = not temp5
	temp5=state
	if state then
		SetProperty(Icon_Button_Con,"Image","rbxassetid://131950065573162")
		for i,v in Icons_List do
			SetProperty(v,"Visible",true)
		end
		return
	end
	SetProperty(Icon_Button_Con,"Image","rbxassetid://78966475852487")
	for i,v in Icons_List do
		SetProperty(v,"Visible",false)
	end
end)

VolumeEnabled = bit32.btest(temp4,0b1)--Volume Enabled

if VolumeEnabled then--Volume Enabled
	SetProperty(Mute_Con,"Image","rbxassetid://131950065573162")
else--Not Volume Enabled
	SetProperty(Mute_Con,"Image","rbxassetid://78966475852487")
end
Connect(GetProperty(Mute_Con,"MouseButton1Click"),function():()
	PlaySound("rbxassetid://103866342467024",2)
	local state = not VolumeEnabled
	VolumeEnabled=state
	if state then
		SetProperty(Mute_Con,"Image","rbxassetid://131950065573162")
		return
	end
	SetProperty(Mute_Con,"Image","rbxassetid://78966475852487")
end)




--}




SetProperty(Main,"Parent",Widget)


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
end



AutoSaveData = function():()
	SavePluginData()
	SavingThread = task.delay(AutoSaveTimeDelay*60,AutoSaveData)
end

if UDim2_new_1_i50_0_3_OR_AUTOSAVE then
	SavingThread = task.delay(AutoSaveTimeDelay*60,AutoSaveData)
end
Once(GetProperty(plugin,"Unloading"),function():()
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
