--[[
     _      ___         ____  ______
    | | /| / (_)__  ___/ / / / /  _/
    | |/ |/ / / _ \/ _  / /_/ // /  
    |__/|__/_/_//_/\_,_/\____/___/
    
    v1.6.65  |  2026-07-01  |  Roblox UI Library for scripts
    
    To view the source code, see the `src/` folder on the official GitHub repository.
    
    Author: Footagesus (Footages, .ftgs, oftgs)
    Github: https://github.com/Footagesus/WindUI
    Discord: https://discord.gg/ftgs-development-hub-1300692552005189632
    License: MIT
    Modified By: lexss
]]

type ConfigType__DARKLUA_TYPE_a={
Object:Instance,
Camera:Instance?,
Interactive:boolean?,
Height:number?,
Focused:boolean,

Window:any,
WindUI:any,
Tab:any,
Parent:Instance,
}local a a={cache={}, load=function(b)if not a.cache[b]then a.cache[b]={c=a[b]()}end return a.cache[b].c end}do function a.a()

local b

local d={
New=nil,
Init=nil,
Shapes={
Circle={
Image="rbxassetid://111665032676235",
Rect=Rect.new(512,512,512,512),
Radius=512,
},
CircleOutline={
Image="rbxassetid://108556680453287",
Rect=Rect.new(512,512,512,512),
Radius=512,
},
CircleGlass={
Image="rbxassetid://95600044758841",
Rect=Rect.new(512,512,512,512),
Radius=512,
},



SquircleH={
Image="rbxassetid://125083578015333",
Rect=Rect.new(512,325,512,325),
Radius=325,
},
SquircleHOutline={
Image="rbxassetid://107043713170567",
Rect=Rect.new(512,325,512,325),
Radius=325,
},
SquircleHGlass={
Image="rbxassetid://84819521201001",
Rect=Rect.new(512,325,512,325),
Radius=325,
},
["SquircleH-TL-TR"]={
Image="rbxassetid://90680657206619",
Rect=Rect.new(807,512,807,512),
Radius=325,
AutoChange=false,
},
["SquircleH-BL-BR"]={
Image="rbxassetid://99216342056719",
Rect=Rect.new(0,512,0,512),
Radius=325,
AutoChange=false,
},

SquircleV={
Image="rbxassetid://124965260437653",
Rect=Rect.new(325,512,325,512),
Radius=325,
},
SquircleVOutline={
Image="rbxassetid://88808835404198",
Rect=Rect.new(325,512,325,512),
Radius=325,
},
SquircleVGlass={
Image="rbxassetid://124982801466667",
Rect=Rect.new(325,512,325,512),
Radius=325,
},

Squircle={
Image="rbxassetid://89641024074289",
Rect=Rect.new(460,460,460,460),
Radius=310,
},
SquircleOutline={
Image="rbxassetid://74029063732681",
Rect=Rect.new(512,512,512,512),
Radius=310,
},
SquircleGlass={
Image="rbxassetid://131126436897551",
Rect=Rect.new(512,512,512,512),
Radius=310,
},

["Squircle-TL-TR"]={
Image="rbxassetid://75712142040725",
Rect=Rect.new(512,512,512,512),
Radius=310,
AutoChange=false,
},
["Squircle-BL-BR"]={
Image="rbxassetid://83676684425544",
Rect=Rect.new(512,0,512,0),
Radius=310,
AutoChange=false,
},Square=
{
Image="rbxassetid://82909646051652",
Rect=Rect.new(512,512,512,512),
Radius=512,
AutoChange=false,
},
},
}

function d.Init(e,f)
b=f
return e.New
end

function d.New(e,f,g,h,i,j,l)
local m={
Radius=f or 0,
Type=g or"Circle",
GetRadius=nil,
GetType=nil,
SetRadius=nil,
SetType=nil,
}

local p={
["Glass-0.7"]="SquircleGlass",
["Glass-1"]="SquircleGlass",
["Glass-1.4"]="SquircleGlass",
["Squircle-Outline"]="SquircleOutline",
}

local function GetShape(r)
return d.Shapes[p[r]or r]or d.Shapes.Circle
end

local r=b.New(j and"ImageButton"or"ImageLabel",{
Image="",
ScaleType=l~=false and"Slice"or nil,
SliceCenter=m.Type~="Squircle"and Rect.new(512,512,512,512)or nil,
SliceScale=1,
ThemeTag=h and h.ThemeTag or nil,
BackgroundTransparency=1,
},i)

for u,v in next,h do
if not table.find({"ThemeTag"},u)then
r[u]=v
end
end

function m.SetRadius(u,v)
m.Radius=v
r.SliceScale=math.max(v/GetShape(m.Type).Radius,0.0001)
return m
end

function m.SetType(u,v)
m.Type=v
local x=GetShape(v)
r.Image=x.Image
r.SliceCenter=x.Rect
m:SetRadius(m.Radius)
return m
end

function m.GetRadius(u)
return m.Radius
end

function m.GetType(u)
return m.Type
end

m:SetRadius(f)
m:SetType(g)

b.AddSignal(r:GetPropertyChangedSignal"AbsoluteSize",function()
local u=GetShape(m.Type)
if u.AutoChange==false then
return
end

if string.find(m.Type,"Squircle")then
local v=string.find(m.Type,"Glass")and"Glass"or nil
local x=string.find(m.Type,"Outline")and"Outline"or nil

local z=math.round(r.AbsoluteSize.X/b.UIScale)
local A=math.round(r.AbsoluteSize.Y/b.UIScale)

local B=m.Radius~=0 and m.Radius or math.min(z,A)/2
local C=d.Shapes.Squircle.Radius/1024
local F=B/math.min(z,A)

local G

if z>A then
if F>=C then
G="SquircleH"..(x or v or"")
else
G="Squircle"..(x or v or"")
end
elseif z<A then
if F>=C then
G="SquircleV"..(x or v or"")
else
G="Squircle"..(x or v or"")
end
else
if F>=C then
G="Circle"..(x or v or"")
else
G="Squircle"..(x or v or"")
end
end

if G~=m:GetType()then
m:SetType(G)
end
end
end)

return r,m
end

return d end function a.b()

local b=(cloneref or clonereference or function(b)return b end)

local d=b(game:GetService"ReplicatedStorage":WaitForChild("GetIcons",99999):InvokeServer())

local function parseIconString(e)
if type(e)=="string"then
local f=e:find":"
if f then
local g=e:sub(1,f-1)
local h=e:sub(f+1)
return g,h
end
end
return nil,e
end

function d.AddIcons(e,f)
if type(e)~="string"or type(f)~="table"then
error"AddIcons: packName must be string, iconsData must be table"
return
end

if not d.Icons[e]then
d.Icons[e]={
Icons={},
Spritesheets={}
}
end

for g,h in pairs(f)do
if type(h)=="number"or(type(h)=="string"and h:match"^rbxassetid://")then
local i=h
if type(h)=="number"then
i="rbxassetid://"..tostring(h)
end

d.Icons[e].Icons[g]={
Image=i,
ImageRectSize=Vector2.new(0,0),
ImageRectPosition=Vector2.new(0,0),
Parts=nil
}
d.Icons[e].Spritesheets[i]=i

elseif type(h)=="table"then
if h.Image and h.ImageRectSize and h.ImageRectPosition then
local i=h.Image
if type(i)=="number"then
i="rbxassetid://"..tostring(i)
end

d.Icons[e].Icons[g]={
Image=i,
ImageRectSize=h.ImageRectSize,
ImageRectPosition=h.ImageRectPosition,
Parts=h.Parts
}

if not d.Icons[e].Spritesheets[i]then
d.Icons[e].Spritesheets[i]=i
end
else
warn("AddIcons: Invalid spritesheet data format for icon '"..g.."'")
end
else
warn("AddIcons: Unsupported data type for icon '"..g.."': "..type(h))
end
end
end

function d.SetIconsType(e)
d.IconsType=e
end

local e
function d.Init(f,g)
d.New=f
d.IconThemeTag=g

e=f
return d
end

function d.Icon(f,g,h)
h=h~=false
local i,j=parseIconString(f)

local l=i or g or d.IconsType
local m=j

local p=d.Icons[l]

if p and p.Icons and p.Icons[m]then
return{
p.Spritesheets[tostring(p.Icons[m].Image)],
p.Icons[m],
}
elseif p and p[m]and string.find(p[m],"rbxassetid://")then
return h and{
p[m],
{ImageRectSize=Vector2.new(0,0),ImageRectPosition=Vector2.new(0,0)}
}or p[m]
end
return nil
end

function d.GetIcon(f,g)
return d.Icon(f,g,false)
end


function d.Icon2(f,g,h)
return d.Icon(f,g,true)
end

function d.Image(f)
local g={
Icon=f.Icon or nil,
Type=f.Type,
Colors=f.Colors or{(d.IconThemeTag or Color3.new(1,1,1)),Color3.new(1,1,1)},
Transparency=f.Transparency or{0,0},
Size=f.Size or UDim2.new(0,24,0,24),

IconFrame=nil,
}

local h={}
local i={}

for j,l in next,g.Colors do
h[j]={
ThemeTag=typeof(l)=="string"and l,
Color=typeof(l)=="Color3"and l,
}
end

for j,l in next,g.Transparency do
i[j]={
ThemeTag=typeof(l)=="string"and l,
Value=typeof(l)=="number"and l,
}
end


local j=d.Icon2(g.Icon,g.Type)
local l=typeof(j)=="string"and string.find(j,'rbxassetid://')

if d.New then
local m=e or d.New



local p=m("ImageLabel",{
Size=g.Size,
BackgroundTransparency=1,
ImageColor3=h[1].Color or nil,
ImageTransparency=i[1].Value or nil,
ThemeTag=h[1].ThemeTag and{
ImageColor3=h[1].ThemeTag,
ImageTransparency=i[1].ThemeTag,
},
Image=l and j or j[1],
ImageRectSize=l and nil or j[2].ImageRectSize,
ImageRectOffset=l and nil or j[2].ImageRectPosition,
})


if not l and j[2].Parts then
for r,u in next,j[2].Parts do
local v=d.Icon(u,g.Type)

m("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
ImageColor3=h[1+r].Color or nil,
ImageTransparency=i[1+r].Value or nil,
ThemeTag=h[1+r].ThemeTag and{
ImageColor3=h[1+r].ThemeTag,
ImageTransparency=i[1+r].ThemeTag,
},
Image=v[1],
ImageRectSize=v[2].ImageRectSize,
ImageRectOffset=v[2].ImageRectPosition,
Parent=p,
})
end
end

g.IconFrame=p
else
local m=Instance.new"ImageLabel"
m.Size=g.Size
m.BackgroundTransparency=1
m.ImageColor3=h[1].Color
m.ImageTransparency=i[1].Value or nil
m.Image=l and j or j[1]
m.ImageRectSize=l and nil or j[2].ImageRectSize
m.ImageRectOffset=l and nil or j[2].ImageRectPosition


if not l and j[2].Parts then
for p,r in next,j[2].Parts do
local u=d.Icon(r,g.Type)

local v=Instance.New"ImageLabel"
v.Size=UDim2.new(1,0,1,0)
v.BackgroundTransparency=1
v.ImageColor3=h[1+p].Color
v.ImageTransparency=i[1+p].Value or nil
v.Image=u[1]
v.ImageRectSize=u[2].ImageRectSize
v.ImageRectOffset=u[2].ImageRectPosition
v.Parent=m
end
end

g.IconFrame=m
end


return g
end

return d end function a.c()
return function(b)
return{


Primary="Icon",

White=Color3.new(1,1,1),
Black=Color3.new(0,0,0),

Dialog="Accent",

Background="Accent",
BackgroundTransparency=0,
Hover="Text",

PanelBackground="White",
PanelBackgroundTransparency=0.95,

WindowBackground="Background",

WindowShadow="Black",


WindowTopbarTitle="Text",
WindowTopbarAuthor="Text",
WindowTopbarIcon="Icon",
WindowTopbarButtonIcon="Icon",


WindowSearchBarBackground="Dialog",

TabBackground="Hover",
TabBackgroundHover="Hover",
TabBackgroundHoverTransparency=0.97,
TabBackgroundActive="Primary",
TabBackgroundActiveTransparency=0.18,
TabText="Text",
TabTextTransparency=0.3,
TabTextActive="Text",
TabIconActive="Icon",
TabTextTransparencyActive=0,
TabTitle="Text",
TabIcon="Icon",
TabIconTransparency=0.4,
TabIconTransparencyActive=0.1,
TabBorderTransparency=1,
TabBorderTransparencyActive=0.75,
TabBorder="White",

ElementBackground="Text",
ElementBackgroundTransparency=0.93,
ElementBorderTransparency=1,
WindowBorderTransparency=1,
GlassPanelTransparency=0,
NotificationBackgroundTransparency=0.05,
DropdownTransparency=0,
ElementBackgroundHover=b:AddColor("ElementBackground","#ffffff",0.1),
ElementTitle="Text",
ElementDesc="Text",
ElementIcon="Icon",

PopupBackground="Background",
PopupBackgroundTransparency="BackgroundTransparency",
PopupTitle="Text",
PopupContent="Text",
PopupIcon="Icon",

DialogBackground="Dialog",
DialogBackgroundTransparency="BackgroundTransparency",
DialogTitle="Text",
DialogContent="Text",
DialogIcon="Icon",

Toggle="Button",
ToggleBar="White",

Checkbox="Primary",
CheckboxIcon="White",
CheckboxBorder="White",
CheckboxBorderTransparency=0.75,

SliderIcon="Icon",

Slider="Primary",
SliderThumb="White",
SliderIconFrom="SliderIcon",
SliderIconTo="SliderIcon",

ProgressBar="Primary",
ProgressBarTrack="Text",
ProgressBarTrackTransparency=0.9,
ProgressBarText="Text",

Tooltip=Color3.fromHex"4C4C4C",
TooltipText="White",
TooltipSecondary="Primary",
TooltipSecondaryText="White",

TabSectionIcon="Icon",

SectionIcon="Icon",

SectionExpandIcon="Icon",
SectionExpandIconTransparency=0.4,
SectionBox="Text",
SectionBoxTransparency=0.95,
SectionBoxBorder="White",
SectionBoxBorderTransparency=0.75,
SectionBoxBackground="Text",
SectionBoxBackgroundTransparency=0.97,

SearchBarBorder="White",
SearchBarBorderTransparency=0.75,

Notification="Background",
Notification2="White",
Notification2Transparency=0.92,
NotificationTitle="Text",
NotificationTitleTransparency=0,
NotificationContent="Text",
NotificationContentTransparency=0.4,
NotificationDuration="White",
NotificationDurationTransparency=0.95,
NotificationBorder="White",
NotificationBorderTransparency=0.75,

DropdownTabBorder="White",
DropdownTabBackground="ElementBackground",
DropdownBackground="Background",

LabelBackground="White",
LabelBackgroundTransparency=0.95,

ViewportBackground="ElementBackground",
ViewportBackgroundTransparency="ElementBackgroundTransparency",
}
end end function a.d()

local b=(cloneref or clonereference or function(b)
return b
end)

local d=b(game:GetService"RunService")
local e=b(game:GetService"UserInputService")
local f=b(game:GetService"TweenService")
local g=b(game:GetService"LocalizationService")
local h=b(game:GetService"HttpService")

local i=a.load'a'local j=

d.Heartbeat

local l="https://raw.githubusercontent.com/Footagesus/Icons/main/Main-v2.lua"

local m
if d:IsStudio()or not writefile then
m=a.load'b'
else
m=loadstring(
game.HttpGet and game:HttpGet(l)or h:GetAsync(l)
)()
end

m.SetIconsType"lucide"

local p

local r
r={
Font="rbxassetid://12187365364",
Localization=nil,
CanDraggable=true,
Theme=nil,
Themes=nil,
Icons=m,
Signals={},
Objects={},
LocalizationObjects={},
UIScale=1,
FontObjects={},
Language=string.match(g.SystemLocaleId,"^[a-z]+"),
Request=http_request or(syn and syn.request)or request,
DefaultProperties={
ScreenGui={
ResetOnSpawn=false,
ZIndexBehavior="Sibling",
},
CanvasGroup={
BorderSizePixel=0,
BackgroundColor3=Color3.new(1,1,1),
},
Frame={
BorderSizePixel=0,
BackgroundColor3=Color3.new(1,1,1),
},
TextLabel={
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
Text="",
RichText=true,
TextColor3=Color3.new(1,1,1),
TextSize=14,
},
TextButton={
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
Text="",
AutoButtonColor=false,
TextColor3=Color3.new(1,1,1),
TextSize=14,
},
TextBox={
BackgroundColor3=Color3.new(1,1,1),
BorderColor3=Color3.new(0,0,0),
ClearTextOnFocus=false,
Text="",
TextColor3=Color3.new(0,0,0),
TextSize=14,
},
ImageLabel={
BackgroundTransparency=1,
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
},
ImageButton={
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
AutoButtonColor=false,
},
UIListLayout={
SortOrder="LayoutOrder",
},
ScrollingFrame={
ScrollBarImageTransparency=1,
BorderSizePixel=0,
},
VideoFrame={
BorderSizePixel=0,
},
},
Colors={
Red="#e53935",
Orange="#f57c00",
Green="#43a047",
Blue="#039be5",
White="#ffffff",
Grey="#484848",
},
ThemeFallbacks=nil,





















ThemeChangeCallbacks={},
}

function r.Init(u)
p=u

r.ThemeFallbacks=a.load'c'(r)

r.UIScale=u.UIScale

i:Init(r)
end

function r.AddSignal(u,v)
local x=u:Connect(v)
table.insert(r.Signals,x)
return x
end

function r.DisconnectAll()
for u,v in next,r.Signals do
local x=table.remove(r.Signals,u)
x:Disconnect()
end
end

function r.SafeCallback(u,...)
if not u then
return
end

local v,x=pcall(u,...)
if not v then
if p and p.Window and p.Window.Debug then local
z, A=x:find":%d+: "

warn("[ WindUI: DEBUG Mode ] "..x)

return p:Notify{
Title="DEBUG Mode: Error",
Content=not A and x or x:sub(A+1),
Duration=8,
}
end
end
end

function r.Gradient(u,v)
if p and p.Gradient then
return p:Gradient(u,v)
end

local x={}
local z={}

for A,B in next,u do
local C=tonumber(A)
if C then
C=math.clamp(C/100,0,1)
table.insert(x,ColorSequenceKeypoint.new(C,B.Color))
table.insert(z,NumberSequenceKeypoint.new(C,B.Transparency or 0))
end
end

table.sort(x,function(A,B)
return A.Time<B.Time
end)
table.sort(z,function(A,B)
return A.Time<B.Time
end)

if#x<2 then
error"ColorSequence requires at least 2 keypoints"
end

local A={
Color=ColorSequence.new(x),
Transparency=NumberSequence.new(z),
}

if v then
for B,C in pairs(v)do
A[B]=C
end
end

return A
end

function r.SetTheme(u)
local v=r.Theme
r.Theme=u
r.UpdateTheme(nil,false)

for x,z in next,r.ThemeChangeCallbacks do
r.SafeCallback(z,u,v)
end
end

function r.AddFontObject(u)
table.insert(r.FontObjects,u)
r.UpdateFont(r.Font)
end

function r.UpdateFont(u)
r.Font=u
for v,x in next,r.FontObjects do
x.FontFace=Font.new(u,x.FontFace.Weight,x.FontFace.Style)
end
end

function r.GetThemeProperty(u,v)
local function getValue(x,z)
local A=z[x]

if A==nil then
return nil
end

if typeof(A)=="string"and string.sub(A,1,1)=="#"then
return Color3.fromHex(A)
end

if typeof(A)=="Color3"then
return A
end

if typeof(A)=="number"then
return A
end

if typeof(A)=="table"and A.Color and A.Transparency then
return A
end

if typeof(A)=="function"then
return A(z)
end

return A
end

local x=getValue(u,v)
if x~=nil then
if typeof(x)=="string"and string.sub(x,1,1)~="#"then
local z=r.GetThemeProperty(x,v)
if z~=nil then
return z
end
else
return x
end
end

local z=r.ThemeFallbacks[u]
if z~=nil then
if typeof(z)=="string"and string.sub(z,1,1)~="#"then
return r.GetThemeProperty(z,v)
else
return getValue(u,{[u]=z})
end
end

x=getValue(u,r.Themes.Dark)
if x~=nil then
if typeof(x)=="string"and string.sub(x,1,1)~="#"then
local A=r.GetThemeProperty(x,r.Themes.Dark)
if A~=nil then
return A
end
else
return x
end
end

if z~=nil then
if typeof(z)=="string"and string.sub(z,1,1)~="#"then
return r.GetThemeProperty(z,r.Themes.Dark)
else
return getValue(u,{[u]=z})
end
end

return nil
end

function r.AddThemeObject(u,v,x)
if r.Objects[u]then
for z,A in pairs(v)do
r.Objects[u].Properties[z]=A
end
else
r.Objects[u]={Object=u,Properties=v}
end

if not x then
r.UpdateTheme(u,false)
end
return u
end

function r.AddLangObject(u)
local v=r.LocalizationObjects[u]
if not v then
return
end

local x=v.Object

r.SetLangForObject(u)

return x
end

function r.UpdateTheme(u,v,x,z,A,B)
local function ApplyTheme(C)
for F,G in pairs(C.Properties or{})do
local H=r.GetThemeProperty(G,r.Theme)
if H~=nil then
if typeof(H)=="Color3"then
local J=C.Object:FindFirstChild"LibraryGradient"
if J then
J:Destroy()
end

if x then
r.Tween(
C.Object,
z or 0.2,
{[F]=H},
A or Enum.EasingStyle.Quint,
B or Enum.EasingDirection.Out
):Play()
elseif v then
r.Tween(C.Object,0.08,{[F]=H}):Play()
else
C.Object[F]=H
end
elseif typeof(H)=="table"and H.Color and H.Transparency then
C.Object[F]=Color3.new(1,1,1)

local J=C.Object:FindFirstChild"LibraryGradient"
if not J then
J=Instance.new"UIGradient"
J.Name="LibraryGradient"
J.Parent=C.Object
end

J.Color=H.Color
J.Transparency=H.Transparency

for L,M in pairs(H)do
if L~="Color"and L~="Transparency"and J[L]~=nil then
J[L]=M
end
end
elseif typeof(H)=="number"then
if x then
r.Tween(
C.Object,
z or 0.2,
{[F]=H},
A or Enum.EasingStyle.Quint,
B or Enum.EasingDirection.Out
):Play()
elseif v then
r.Tween(C.Object,0.08,{[F]=H}):Play()
else
C.Object[F]=H
end
end
else
local J=C.Object:FindFirstChild"LibraryGradient"
if J then
J:Destroy()
end
end
end
end

if u then
local C=r.Objects[u]
if C then
ApplyTheme(C)
end
else
for C,F in pairs(r.Objects)do
ApplyTheme(F)
end
end
end

function r.SetThemeTag(u,v,x,z,A)
r.AddThemeObject(u,v)
r.UpdateTheme(u,false,true,x,z,A)
end

function r.SetLangForObject(u)
if r.Localization and r.Localization.Enabled then
local v=r.LocalizationObjects[u]
if not v then
return
end

local x=v.Object
local z=v.TranslationId

local A=r.Localization.Translations[r.Language]
if A and A[z]then
x.Text=A[z]
else
local B=r.Localization
and r.Localization.Translations
and r.Localization.Translations.en
or nil
if B and B[z]then
x.Text=B[z]
else
x.Text="["..z.."]"
end
end
end
end

function r.ChangeTranslationKey(u,v,x)
if r.Localization and r.Localization.Enabled then
local z=string.match(x,"^"..r.Localization.Prefix.."(.+)")
if z then
for A,B in ipairs(r.LocalizationObjects)do
if B.Object==v then
B.TranslationId=z
r.SetLangForObject(A)
return
end
end

table.insert(r.LocalizationObjects,{
TranslationId=z,
Object=v,
})
r.SetLangForObject(#r.LocalizationObjects)
end
end
end

function r.UpdateLang(u)
if u then
r.Language=u
end

for v=1,#r.LocalizationObjects do
local x=r.LocalizationObjects[v]
if x.Object and x.Object.Parent~=nil then
r.SetLangForObject(v)
else
r.LocalizationObjects[v]=nil
end
end
end

function r.SetLanguage(u)
r.Language=u
r.UpdateLang()
end

function r.Icon(u,v)
return m.Icon2(u,nil,v~=false)
end

function r.AddIcons(u,v)
return m.AddIcons(u,v)
end

function r.New(u,v,x)
local z=Instance.new(u)

for A,B in next,r.DefaultProperties[u]or{}do
z[A]=B
end

for A,B in next,v or{}do
if A~="ThemeTag"then
z[A]=B
end
if r.Localization and r.Localization.Enabled and A=="Text"then
local C=string.match(B,"^"..r.Localization.Prefix.."(.+)")
if C then
local F=#r.LocalizationObjects+1
r.LocalizationObjects[F]={TranslationId=C,Object=z}

r.SetLangForObject(F)
end
end
end

for A,B in next,x or{}do
B.Parent=z
end

if v and v.ThemeTag then
r.AddThemeObject(z,v.ThemeTag)
end
if v and v.FontFace then
r.AddFontObject(z)
end
return z
end

function r.Tween(u,v,x,...)
if r.Low then v=0.01 end
return f:Create(u,TweenInfo.new(v,...),x)
end








































































function r.NewRoundFrame(u,v,x,z,A,B)
return i:New(u,v,x,z,A,nil)
end

local u=r.New local v=
r.Tween

function r.SetDraggable(x)
r.CanDraggable=x
end

function r.Drag(x,z,A)
local B=p.GenerateGUID()

local C
local F=false
local G,H
local J

local L={
CanDraggable=true,
}

if not z or typeof(z)~="table"then
z={x}
end

local function update(M)
if not F or not L.CanDraggable then
return
end

local N=M.Position-G
r.Tween(L.GhostObj or x,0.02,{
Position=UDim2.new(
H.X.Scale,
H.X.Offset+N.X,
H.Y.Scale,
H.Y.Offset+N.Y
),
}):Play()
end

for M,N in pairs(z)do
N.InputBegan:Connect(function(O)
if not L.CanDraggable or F then
return
end

if
O.UserInputType==Enum.UserInputType.MouseButton1
or O.UserInputType==Enum.UserInputType.Touch
then
if p and p.CurrentInput and p.CurrentInput~=B then
return
end

p.CurrentInput=B

F=true
J=O
C=N
G=O.Position
H=x.Position

if A and typeof(A)=="function"then
A(true,C)
end
end
end)
end

e.InputChanged:Connect(function(M)
if not F then
return
end
if p.CurrentInput and p.CurrentInput~=B then
return
end

if J.UserInputType==Enum.UserInputType.MouseButton1 then
if M.UserInputType==Enum.UserInputType.MouseMovement then
update(M)
end
elseif J.UserInputType==Enum.UserInputType.Touch then
if M==J then
update(M)
end
end
end)

e.InputEnded:Connect(function(M)
if not F or p.CurrentInput~=B then
return
end

if
M==J
or(
J.UserInputType==Enum.UserInputType.MouseButton1
and M.UserInputType==Enum.UserInputType.MouseButton1
)
then
p.CurrentInput=nil
F=false
J=nil
C=nil

if A and typeof(A)=="function"then
A(false,nil)
end
end
end)

function L.Set(M,N)
L.CanDraggable=N
end

return L
end

m.Init(u,"Icon")

function r.SanitizeFilename(x)
local z=x:match"([^/]+)$"or x

z=z:gsub("%.[^%.]+$","")

z=z:gsub("[^%w%-_]","_")

if#z>50 then
z=z:sub(1,50)
end

return z
end

function r.Image(x,z,A,B,C,F,G,H)
B=B or"Temp"
z=r.SanitizeFilename(z)

local J=u("Frame",{
Size=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
},{
u("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
ScaleType="Crop",
ThemeTag=(r.Icon(x)or G)and{
ImageColor3=F and(H or"Icon")or nil,
}or nil,
},{
u("UICorner",{
CornerRadius=UDim.new(0,A),
}),
}),
})
if r.Icon(x)then
J.ImageLabel:Destroy()

local L=m.Image{
Icon=x,
Size=UDim2.new(1,0,1,0),
Colors={
(F and(H or"Icon")or false),
"Button",
},
}.IconFrame
L.Parent=J
elseif string.find(x,"http")and not string.find(x,"roblox.com")then
local L="GaleUI/"..B.."/assets/."..C.."-"..z..".png"
local M,N=pcall(function()
task.spawn(function()
local M=r.Request
and r.Request{
Url=x,
Method="GET",
}.Body
or{}

if not d:IsStudio()and writefile then
writefile(L,M)
end


local N,O=pcall(getcustomasset,L)
if N then
J.ImageLabel.Image=O
else
warn(
string.format(
"[ WindUI.Creator ] Failed to load custom asset '%s': %s",
L,
tostring(O)
)
)
J:Destroy()

return
end
end)
end)
if not M then
warn(
"[ WindUI.Creator ]  '"..identifyexecutor()
or"Studio".."' doesnt support the URL Images. Error: "..N
)

J:Destroy()
end
elseif x==""then
J.Visible=false
else
J.ImageLabel.Image=x
end

return J
end

function r.Color3ToHSB(x)
local z,A,B=x.R,x.G,x.B
local C=math.max(z,A,B)
local F=math.min(z,A,B)
local G=C-F

local H=0
if G~=0 then
if C==z then
H=(A-B)/G%6
elseif C==A then
H=(B-z)/G+2
else
H=(z-A)/G+4
end
H=H*60
else
H=0
end

local J=(C==0)and 0 or(G/C)
local L=C

return{
h=math.floor(H+0.5),
s=J,
b=L,
}
end

function r.GetPerceivedBrightness(x)
local z=x.R
local A=x.G
local B=x.B
return 0.299*z+0.587*A+0.114*B
end

function r.GetTextColorForHSB(x,z)
local A=r.Color3ToHSB(x)local
B, C, F=A.h, A.s, A.b
if r.GetPerceivedBrightness(x)>(z or 0.5)then
return Color3.fromHSV(B/360,0,0.05)
else
return Color3.fromHSV(B/360,0,0.98)
end
end

function r.GetAverageColor(x)
local z,A,B=0,0,0
local C=x.Color.Keypoints
for F,G in ipairs(C)do

z=z+G.Value.R
A=A+G.Value.G
B=B+G.Value.B
end
local F=#C
return Color3.new(z/F,A/F,B/F)
end

function r.GenerateUniqueID(x)
return h:GenerateGUID(false)
end

function r.OnThemeChange(x,z)
if typeof(z)~="function"then
return
end

local A=h:GenerateGUID(false)
r.ThemeChangeCallbacks[A]=z

return{
Disconnect=function()
r.ThemeChangeCallbacks[A]=nil
end,
}
end

function r.AddColor(x,z,A,B)
B=math.clamp(B or 1,0,1)
if typeof(A)=="string"then
A=Color3.fromHex(A)
end

return function(C)
local F
if typeof(z)=="string"and string.sub(z,1,1)~="#"then
F=r.GetThemeProperty(z,C)
elseif typeof(z)=="string"then
F=Color3.fromHex(z)
else
F=z
end

if not F or typeof(F)~="Color3"then
return nil
end

return Color3.new(
math.clamp(F.R+A.R*B,0,1),
math.clamp(F.G+A.G*B,0,1),
math.clamp(F.B+A.B*B,0,1)
)
end
end

function r.GetElementPosition(x,z,A,B)
if type(A)~="number"or A~=math.floor(A)then
return nil,1
end






local C=#z


if C==0 or A<1 or A>C then
return nil,2
end

local function isDelimiter(F)
if F==nil then
return true
end
local G=F.__type
return G=="Divider"or G=="Space"or G=="Section"
end

if isDelimiter(z[A])then
return nil,3
end

local function calculate(F,G)
if G==1 then
return"Squircle"
end
if F==1 then
return B and"SquircleH-TL-TR"or"Squircle-TL-TR"
end
if F==G then
return B and"SquircleH-BL-BR"or"Squircle-BL-BR"
end
return"Square"
end

local F=1
local G=0

for H=1,C do
local J=z[H]
if isDelimiter(J)then
if A>=F and A<=H-1 then
local L=A-F+1
return calculate(L,G)
end
F=H+1
G=0
else
G=G+1
end
end

if A>=F and A<=C then
local H=A-F+1
return calculate(H,G)
end

return nil,4
end

return r end function a.e()

local b={}







function b.New(d,e,f)
local g={
Enabled=e.Enabled or false,
Translations=e.Translations or{},
Prefix=e.Prefix or"loc:",
DefaultLanguage=e.DefaultLanguage or"en"
}

f.Localization=g

return g
end



return b end function a.f()
local b=a.load'd'
local d=b.New
local e=b.Tween

local f={
Size=UDim2.new(0,300,1,-156),
SizeLower=UDim2.new(0,300,1,-56),
UICorner=18,
UIPadding=14,

Holder=nil,
NotificationIndex=0,
Notifications={},
}

function f.Init(g)
local h={
Lower=false,
}

function h.SetLower(i)
h.Lower=i
h.Frame.Size=i and f.SizeLower or f.Size
end

h.Frame=d("Frame",{
Position=UDim2.new(1,-29,0,56),
AnchorPoint=Vector2.new(1,0),
Size=f.Size,
Parent=g,
BackgroundTransparency=1,




},{
d("UIListLayout",{
HorizontalAlignment="Center",
SortOrder="LayoutOrder",
VerticalAlignment="Bottom",
Padding=UDim.new(0,8),
}),
d("UIPadding",{
PaddingBottom=UDim.new(0,29),
}),
})
return h
end

function f.New(g)
local h={
Title=g.Title or"Notification",
Content=g.Content or nil,
Icon=g.Icon or nil,
IconThemed=g.IconThemed,
Background=g.Background,
BackgroundImageTransparency=g.BackgroundImageTransparency,
Duration=g.Duration or 5,
Buttons=g.Buttons or{},
CanClose=g.CanClose~=false,
UIElements={},
Closed=false,
}



f.NotificationIndex=f.NotificationIndex+1
f.Notifications[f.NotificationIndex]=h









local i

if h.Icon then





















i=b.Image(
h.Icon,
h.Title..":"..h.Icon,
0,
g.Window,
"Notification",
h.IconThemed
)
i.Size=UDim2.new(0,26,0,26)
i.Position=UDim2.new(0,f.UIPadding,0,f.UIPadding)

end

local l
if h.CanClose then
l=d("ImageButton",{
Image=b.Icon"x"[1],
ImageRectSize=b.Icon"x"[2].ImageRectSize,
ImageRectOffset=b.Icon"x"[2].ImageRectPosition,
BackgroundTransparency=1,
Size=UDim2.new(0,16,0,16),
Position=UDim2.new(1,-f.UIPadding,0,f.UIPadding),
AnchorPoint=Vector2.new(1,0),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=0.4,
},{
d("TextButton",{
Size=UDim2.new(1,8,1,8),
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Text="",
}),
})
end

local m=b.NewRoundFrame(f.UICorner,"Squircle",{
Size=UDim2.new(0,0,1,0),
ThemeTag={
ImageTransparency="NotificationDurationTransparency",
ImageColor3="NotificationDuration",
},

})

local p=d("Frame",{
Size=UDim2.new(1,h.Icon and-28-f.UIPadding or 0,1,0),
Position=UDim2.new(1,0,0,0),
AnchorPoint=Vector2.new(1,0),
BackgroundTransparency=1,
AutomaticSize="Y",
},{
d("UIPadding",{
PaddingTop=UDim.new(0,f.UIPadding),
PaddingLeft=UDim.new(0,f.UIPadding),
PaddingRight=UDim.new(0,f.UIPadding),
PaddingBottom=UDim.new(0,f.UIPadding),
}),
d("TextLabel",{
AutomaticSize="Y",
Size=UDim2.new(1,-30-f.UIPadding,0,0),
TextWrapped=true,
TextXAlignment="Left",
RichText=true,
BackgroundTransparency=1,
TextSize=18,
ThemeTag={
TextColor3="NotificationTitle",
TextTransparency="NotificationTitleTransparency",
},
Text=h.Title,
FontFace=Font.new(b.Font,Enum.FontWeight.SemiBold),
}),
d("UIListLayout",{
Padding=UDim.new(0,f.UIPadding/3),
}),
})

if h.Content then
d("TextLabel",{
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
TextWrapped=true,
TextXAlignment="Left",
RichText=true,
BackgroundTransparency=1,

TextSize=15,
ThemeTag={
TextColor3="NotificationContent",
TextTransparency="NotificationContentTransparency",
},
Text=h.Content,
FontFace=Font.new(b.Font,Enum.FontWeight.Medium),
Parent=p,
})
end

local r=b.NewRoundFrame(f.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
Position=UDim2.new(2,0,1,0),
AnchorPoint=Vector2.new(0,1),
AutomaticSize="Y",
ThemeTag={
ImageColor3="Notification",
ImageTransparency="NotificationBackgroundTransparency",
},

},{
b.NewRoundFrame(f.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Notification2",
ImageTransparency="Notification2Transparency",
},
}),
d("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Name="DurationFrame",
},{






d("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
ClipsDescendants=true,
},{
m,
}),




}),
d("ImageLabel",{
Name="Background",
Image=h.Background,
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
ScaleType="Crop",
ImageTransparency=h.BackgroundImageTransparency,

},{
d("UICorner",{
CornerRadius=UDim.new(0,f.UICorner),
}),
}),

p,
i,
l,
})

local u=d("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,0),
Parent=g.Holder,
},{
r,
})

function h.Close(v)
if not h.Closed then
h.Closed=true
e(
u,
0.45,
{Size=UDim2.new(1,0,0,-8)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
e(r,0.55,{Position=UDim2.new(2,0,1,0)},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
task.wait(0.45)
u:Destroy()
end
end

task.spawn(function()
task.wait()
e(
u,
0.45,
{Size=UDim2.new(1,0,0,r.AbsoluteSize.Y)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
e(r,0.45,{Position=UDim2.new(0,0,1,0)},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
if h.Duration then
m.Size=UDim2.new(0,r.DurationFrame.AbsoluteSize.X,1,0)
e(
r.DurationFrame.Frame,
h.Duration,
{Size=UDim2.new(0,0,1,0)},
Enum.EasingStyle.Linear,
Enum.EasingDirection.InOut
):Play()
task.wait(h.Duration)
h:Close()
end
end)

if l then
b.AddSignal(l.TextButton.MouseButton1Click,function()
h:Close()
end)
end


return h
end

return f end function a.g()












local b=4294967296;local d=b-1;local function c(e,f)local g,h=0,1;while e~=0 or f~=0 do local i,l=e%2,f%2;local m=(i+l)%2;g=g+m*h;e=math.floor(e/2)f=math.floor(f/2)h=h*2 end;return g%b end;local function k(e,f,g,...)local h;if f then e=e%b;f=f%b;h=c(e,f)if g then h=k(h,g,...)end;return h elseif e then return e%b else return 0 end end;local function n(e,f,g,...)local h;if f then e=e%b;f=f%b;h=(e+f-c(e,f))/2;if g then h=n(h,g,...)end;return h elseif e then return e%b else return d end end;local function o(e)return d-e end;local function q(e,f)if f<0 then return lshift(e,-f)end;return math.floor(e%4294967296/2^f)end;local function s(e,f)if f>31 or f<-31 then return 0 end;return q(e%b,f)end;local function lshift(e,f)if f<0 then return s(e,-f)end;return e*2^f%4294967296 end;local function t(e,f)e=e%b;f=f%32;local g=n(e,2^f-1)return s(e,f)+lshift(g,32-f)end;local e={0x428a2f98,0x71374491,0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,0x923f82a4,0xab1c5ed5,0xd807aa98,0x12835b01,0x243185be,0x550c7dc3,0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,0xe49b69c1,0xefbe4786,0x0fc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,0x76f988da,0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,0x06ca6351,0x14292967,0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,0x650a7354,0x766a0abb,0x81c2c92e,0x92722c85,0xa2bfe8a1,0xa81a664b,0xc24b8b70,0xc76c51a3,0xd192e819,0xd6990624,0xf40e3585,0x106aa070,0x19a4c116,0x1e376c08,0x2748774c,0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,0x5b9cca4f,0x682e6ff3,0x748f82ee,0x78a5636f,0x84c87814,0x8cc70208,0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2}local function w(f)return string.gsub(f,".",function(g)return string.format("%02x",string.byte(g))end)end;local function y(f,g)local h=""for i=1,g do local l=f%256;h=string.char(l)..h;f=(f-l)/256 end;return h end;local function D(f,g)local h=0;for i=g,g+3 do h=h*256+string.byte(f,i)end;return h end;local function E(f,g)local h=64-(g+9)%64;g=y(8*g,8)f=f.."\128"..string.rep("\0",h)..g;assert(#f%64==0)return f end;local function I(f)f[1]=0x6a09e667;f[2]=0xbb67ae85;f[3]=0x3c6ef372;f[4]=0xa54ff53a;f[5]=0x510e527f;f[6]=0x9b05688c;f[7]=0x1f83d9ab;f[8]=0x5be0cd19;return f end;local function K(f,g,h)local i={}for l=1,16 do i[l]=D(f,g+(l-1)*4)end;for l=17,64 do local m=i[l-15]local p=k(t(m,7),t(m,18),s(m,3))m=i[l-2]i[l]=(i[l-16]+p+i[l-7]+k(t(m,17),t(m,19),s(m,10)))%b end;local l,m,p,r,u,v,x,z=h[1],h[2],h[3],h[4],h[5],h[6],h[7],h[8]for A=1,64 do local B=k(t(l,2),t(l,13),t(l,22))local C=k(n(l,m),n(l,p),n(m,p))local F=(B+C)%b;local G=k(t(u,6),t(u,11),t(u,25))local H=k(n(u,v),n(o(u),x))local J=(z+G+H+e[A]+i[A])%b;z=x;x=v;v=u;u=(r+J)%b;r=p;p=m;m=l;l=(J+F)%b end;h[1]=(h[1]+l)%b;h[2]=(h[2]+m)%b;h[3]=(h[3]+p)%b;h[4]=(h[4]+r)%b;h[5]=(h[5]+u)%b;h[6]=(h[6]+v)%b;h[7]=(h[7]+x)%b;h[8]=(h[8]+z)%b end;local function Z(f)f=E(f,#f)local g=I{}for h=1,#f,64 do K(f,h,g)end;return w(y(g[1],4)..y(g[2],4)..y(g[3],4)..y(g[4],4)..y(g[5],4)..y(g[6],4)..y(g[7],4)..y(g[8],4))end;local f;local g={["\\"]="\\",["\""]="\"",["\b"]="b",["\f"]="f",["\n"]="n",["\r"]="r",["\t"]="t"}local h={["/"]="/"}for i,l in pairs(g)do h[l]=i end;local i=function(i)return"\\"..(g[i]or string.format("u%04x",i:byte()))end;local l=function(l)return"null"end;local m=function(m,p)local r={}p=p or{}if p[m]then error"circular reference"end;p[m]=true;if rawget(m,1)~=nil or next(m)==nil then local u=0;for v in pairs(m)do if type(v)~="number"then error"invalid table: mixed or invalid key types"end;u=u+1 end;if u~=#m then error"invalid table: sparse array"end;for v,x in ipairs(m)do table.insert(r,f(x,p))end;p[m]=nil;return"["..table.concat(r,",").."]"else for u,v in pairs(m)do if type(u)~="string"then error"invalid table: mixed or invalid key types"end;table.insert(r,f(u,p)..":"..f(v,p))end;p[m]=nil;return"{"..table.concat(r,",").."}"end end;local p=function(p)return'"'..p:gsub('[%z\1-\31\\"]',i)..'"'end;local r=function(r)if r~=r or r<=-math.huge or r>=math.huge then error("unexpected number value '"..tostring(r).."'")end;return string.format("%.14g",r)end;local u={["nil"]=l,table=m,string=p,number=r,boolean=tostring}f=function(v,x)local z=type(v)local A=u[z]if A then return A(v,x)end;error("unexpected type '"..z.."'")end;local v=function(v)return f(v)end;local x;local z=function(...)local z={}for A=1,select("#",...)do z[select(A,...)]=true end;return z end;local A=z(" ","\t","\r","\n")local B=z(" ","\t","\r","\n","]","}",",")local C=z("\\","/",'"',"b","f","n","r","t","u")local F=z("true","false","null")local G={["true"]=true,["false"]=false,null=nil}local H=function(H,J,L,M)for N=J,#H do if L[H:sub(N,N)]~=M then return N end end;return#H+1 end;local J=function(J,L,M)local N=1;local O=1;for P=1,L-1 do O=O+1;if J:sub(P,P)=="\n"then N=N+1;O=1 end end;error(string.format("%s at line %d col %d",M,N,O))end;local L=function(L)local M=math.floor;if L<=0x7f then return string.char(L)elseif L<=0x7ff then return string.char(M(L/64)+192,L%64+128)elseif L<=0xffff then return string.char(M(L/4096)+224,M(L%4096/64)+128,L%64+128)elseif L<=0x10ffff then return string.char(M(L/262144)+240,M(L%262144/4096)+128,M(L%4096/64)+128,L%64+128)end;error(string.format("invalid unicode codepoint '%x'",L))end;local M=function(M)local N=tonumber(M:sub(1,4),16)local O=tonumber(M:sub(7,10),16)if O then return L((N-0xd800)*0x400+O-0xdc00+0x10000)else return L(N)end end;local N=function(N,O)local P=""local Q=O+1;local R=Q;while Q<=#N do local S=N:byte(Q)if S<32 then J(N,Q,"control character in string")elseif S==92 then P=P..N:sub(R,Q-1)Q=Q+1;local T=N:sub(Q,Q)if T=="u"then local U=N:match("^[dD][89aAbB]%x%x\\u%x%x%x%x",Q+1)or N:match("^%x%x%x%x",Q+1)or J(N,Q-1,"invalid unicode escape in string")P=P..M(U)Q=Q+#U else if not C[T]then J(N,Q-1,"invalid escape char '"..T.."' in string")end;P=P..h[T]end;R=Q+1 elseif S==34 then P=P..N:sub(R,Q-1)return P,Q+1 end;Q=Q+1 end;J(N,O,"expected closing quote for string")end;local O=function(O,P)local Q=H(O,P,B)local R=O:sub(P,Q-1)local S=tonumber(R)if not S then J(O,P,"invalid number '"..R.."'")end;return S,Q end;local P=function(P,Q)local R=H(P,Q,B)local S=P:sub(Q,R-1)if not F[S]then J(P,Q,"invalid literal '"..S.."'")end;return G[S],R end;local Q=function(Q,R)local S={}local T=1;R=R+1;while 1 do local U;R=H(Q,R,A,true)if Q:sub(R,R)=="]"then R=R+1;break end;U,R=x(Q,R)S[T]=U;T=T+1;R=H(Q,R,A,true)local V=Q:sub(R,R)R=R+1;if V=="]"then break end;if V~=","then J(Q,R,"expected ']' or ','")end end;return S,R end;local R=function(R,S)local T={}S=S+1;while 1 do local U,V;S=H(R,S,A,true)if R:sub(S,S)=="}"then S=S+1;break end;if R:sub(S,S)~='"'then J(R,S,"expected string for key")end;U,S=x(R,S)S=H(R,S,A,true)if R:sub(S,S)~=":"then J(R,S,"expected ':' after key")end;S=H(R,S+1,A,true)V,S=x(R,S)T[U]=V;S=H(R,S,A,true)local W=R:sub(S,S)S=S+1;if W=="}"then break end;if W~=","then J(R,S,"expected '}' or ','")end end;return T,S end;local S={['"']=N,["0"]=O,["1"]=O,["2"]=O,["3"]=O,["4"]=O,["5"]=O,["6"]=O,["7"]=O,["8"]=O,["9"]=O,["-"]=O,t=P,f=P,n=P,["["]=Q,["{"]=R}x=function(T,U)local V=T:sub(U,U)local W=S[V]if W then return W(T,U)end;J(T,U,"unexpected character '"..V.."'")end;local T=function(T)if type(T)~="string"then error("expected argument of type string, got "..type(T))end;local U,V=x(T,H(T,1,A,true))V=H(T,V,A,true)if V<=#T then J(T,V,"trailing garbage")end;return U end;
local U,V,W=v,T,Z;





local X={}

local Y=(cloneref or clonereference or function(Y)return Y end)


function X.New(_,aa)

local ab=_;
local ac=aa;
local ad=true;


local ae=function(ae)end;


repeat task.wait(1)until game:IsLoaded();


local af=false;
local ag,ah,ai,aj,ak,al,am,an,ao=setclipboard or toclipboard,request or http_request or syn_request,string.char,tostring,string.sub,os.time,math.random,math.floor,gethwid or function()return Y(game:GetService"Players").LocalPlayer.UserId end
local ap,aq="",0;


local ar="https://api.platoboost.app";
local as=ah{
Url=ar.."/public/connectivity",
Method="GET"
};
if as.StatusCode~=200 and as.StatusCode~=429 then
ar="https://api.platoboost.net";
end


function cacheLink()
if aq+(600)<al()then
local at=ah{
Url=ar.."/public/start",
Method="POST",
Body=U{
service=ab,
identifier=W(ao())
},
Headers={
["Content-Type"]="application/json",
["User-Agent"]="Roblox/Exploit"
}
};

if at.StatusCode==200 then
local au=V(at.Body);

if au.success==true then
ap=au.data.url;
aq=al();
return true,ap
else
ae(au.message);
return false,au.message
end
elseif at.StatusCode==429 then
local au="you are being rate limited, please wait 20 seconds and try again.";
ae(au);
return false,au
end

local au="Failed to cache link.";
ae(au);
return false,au
else
return true,ap
end
end

cacheLink();


local at=function()
local at=""
for au=1,16 do
at=at..ai(an(am()*(26))+97)
end
return at
end


for au=1,5 do
local av=at();
task.wait(0.2)
if at()==av then
local aw="platoboost nonce error.";
ae(aw);
error(aw);
end
end


local au=function()
local au,av=cacheLink();

if au then
ag(av);
end
end


local av=function(av)
local aw=at();
local ax=ar.."/public/redeem/"..aj(ab);

local ay={
identifier=W(ao()),
key=av
}

if ad then
ay.nonce=aw;
end

local az=ah{
Url=ax,
Method="POST",
Body=U(ay),
Headers={
["Content-Type"]="application/json"
}
};

if az.StatusCode==200 then
local aA=V(az.Body);

if aA.success==true then
if aA.data.valid==true then
if ad then
if aA.data.hash==W("true".."-"..aw.."-"..ac)then
return true
else
ae"failed to verify integrity.";
return false
end
else
return true
end
else
ae"key is invalid.";
return false
end
else
if ak(aA.message,1,27)=="unique constraint violation"then
ae"you already have an active key, please wait for it to expire before redeeming it.";
return false
else
ae(aA.message);
return false
end
end
elseif az.StatusCode==429 then
ae"you are being rate limited, please wait 20 seconds and try again.";
return false
else
ae"server returned an invalid status code, please try again later.";
return false
end
end


local aw=function(aw)
if af==true then
return false,("A request is already being sent, please slow down.")
else
af=true;
end

local ax=at();
local ay=ar.."/public/whitelist/"..aj(ab).."?identifier="..W(ao()).."&key="..aw;

if ad then
ay=ay.."&nonce="..ax;
end

local az=ah{
Url=ay,
Method="GET",
};

af=false;

if az.StatusCode==200 then
local aA=V(az.Body);

if aA.success==true then
if aA.data.valid==true then
if ad then
if aA.data.hash==W("true".."-"..ax.."-"..ac)then
return true,""
else
return false,("failed to verify integrity.")
end
else
return true
end
else
if ak(aw,1,4)=="KEY_"then
return true,av(aw)
else
return false,("Key is invalid.")
end
end
else
return false,(aA.message)
end
elseif az.StatusCode==429 then
return false,("You are being rate limited, please wait 20 seconds and try again.")
else
return false,("Server returned an invalid status code, please try again later.")
end
end


local ax=function(ax)
local ay=at();
local az=ar.."/public/flag/"..aj(ab).."?name="..ax;

if ad then
az=az.."&nonce="..ay;
end

local aA=ah{
Url=az,
Method="GET",
};

if aA.StatusCode==200 then
local aB=V(aA.Body);

if aB.success==true then
if ad then
if aB.data.hash==W(aj(aB.data.value).."-"..ay.."-"..ac)then
return aB.data.value
else
ae"failed to verify integrity.";
return nil
end
else
return aB.data.value
end
else
ae(aB.message);
return nil
end
else
return nil
end
end


return{
Verify=aw,
GetFlag=ax,
Copy=au,
}
end


return X end function a.h()






local aa=(cloneref or clonereference or function(aa)
return aa
end)

local ab=aa(game:GetService"HttpService")
local ac={}

function ac.New(ad)
local ae=gethwid or function()
return aa(game:GetService"Players").LocalPlayer.UserId
end
local af,ag=request or http_request or syn_request,setclipboard or toclipboard

function ValidateKey(ah)
local ai="https://api.pandauth.com/api/v1/keys/validate"

local aj={
ServiceID=ad,
HWID=tostring(ae()),
Key=tostring(ah),
}

local ak=ab:JSONEncode(aj)
local al,am=pcall(function()
return af{
Url=ai,
Method="POST",
Headers={
["User-Agent"]="Roblox/Exploit",
["Content-Type"]="application/json",
},
Body=ak,
}
end)

if al and am then
if am.Success then
local an,ao=pcall(function()
return ab:JSONDecode(am.Body)
end)

if an and ao then
if ao.Authenticated_Status and ao.Authenticated_Status=="Success"then
return true,"Authenticated"
else
local ap=ao.Note or"Unknown reason"
return false,"Authentication failed: "..ap
end
else
return false,"JSON decode error"
end
else
warn(
" HTTP request was not successful. Code: "
..tostring(am.StatusCode)
.." Message: "
..am.StatusMessage
)
return false,"HTTP request failed: "..am.StatusMessage
end
else
return false,"Request pcall error"
end
end

function GetKeyLink()
return"https://new.pandadevelopment.net/getkey/"..tostring(ad).."?hwid="..tostring(ae())
end

function CopyLink()
return ag(GetKeyLink())
end

return{
Verify=ValidateKey,
Copy=CopyLink,
}
end

return ac end function a.i()







local aa={}

function aa.New(ab,ac)
local ad="https://sdkapi-public.luarmor.net/library.lua"

local ae=loadstring(game.HttpGet and game:HttpGet(ad)or HttpService:GetAsync(ad))()
local af=setclipboard or toclipboard

ae.script_id=ab

function ValidateKey(ag)
local ah=ae.check_key(ag)


if ah.code=="KEY_VALID"then
return true,"Whitelisted!"
elseif ah.code=="KEY_HWID_LOCKED"then
return false,"Key linked to a different HWID. Please reset it using our bot"
elseif ah.code=="KEY_INCORRECT"then
return false,"Key is wrong or deleted!"
else
return false,"Key check failed:"..ah.message.." Code: "..ah.code
end
end

function CopyLink()
af(tostring(ac))
end

return{
Verify=ValidateKey,
Copy=CopyLink,
}
end

return aa end function a.j()









local aa={}

function aa.New(ab,ac,ad)
JunkieProtected.API_KEY=ac
JunkieProtected.PROVIDER=ad
JunkieProtected.SERVICE_ID=ab

local function ValidateKey(ae)
if not ae or ae==""then
print"No key provided!"

return false,"No key provided. Please get a key."
end

local af=JunkieProtected.IsKeylessMode()
if af and af.keyless_mode then
print"Keyless mode enabled. Starting script..."
return true,"Keyless mode enabled. Starting script..."
end

local ag=JunkieProtected.ValidateKey{Key=ae}
if ag=="valid"then
print"Key is valid! Starting script..."
load()
if _G.JD_IsPremium then
print"Premium user detected!"
else
print"Standard user"
end

return true,"Key is valid!"
else
local ah=JunkieProtected.GetKeyLink()
print"Invalid key!"

return false,"Invalid key. Get one from:"..ah
end
end

local function copyLink()
local ae=JunkieProtected.GetKeyLink()

if setclipboard then
setclipboard(ae)
end
end
return{
Verify=ValidateKey,
Copy=copyLink
}
end

return aa end function a.k()



return{
platoboost={
Name="Platoboost",
Icon="rbxassetid://75920162824531",
Args={"ServiceId","Secret"},

New=a.load'g'.New
},
pandadevelopment={
Name="Panda Development",
Icon="panda",
Args={"ServiceId"},

New=a.load'h'.New
},
luarmor={
Name="Luarmor",
Icon="rbxassetid://130918283130165",
Args={"ScriptId","Discord"},

New=a.load'i'.New
},
junkiedevelopment={
Name="Junkie Development",
Icon="rbxassetid://106310347705078",
Args={"ServiceId","ApiKey","Provider"},

New=a.load'j'.New
},


}end function a.l()



return[[
{
    "name": "windui",
    "version": "1.6.65",
    "main": "./dist/main.lua",
    "repository": "https://github.com/Footagesus/WindUI",
    "discord": "https://discord.gg/ftgs-development-hub-1300692552005189632",
    "author": "Footagesus",
    "description": "Roblox UI Library for scripts",
    "license": "MIT",
    "scripts": {
        "dev": "bash build/build.sh dev $INPUT_FILE",
        "build": "bash build/build.sh build $INPUT_FILE",
        "live": "python3 -m http.server 8642",
        "watch": "chokidar . -i 'node_modules' -i 'dist' -i 'build' -c 'npm run dev --'",
        "live-build": "concurrently \"npm run live\" \"npm run watch --\"",
        "example-live-build": "INPUT_FILE=main_example.lua npm run live-build",
        "updater": "python3 updater/main.py"
    },
    "keywords": [
        "ui-library",
        "ui-design",
        "script",
        "script-hub",
        "exploiting"
    ],
    "devDependencies": {
        "chokidar-cli": "^3.0.0",
        "concurrently": "^9.2.0"
    }
}
]]end function a.m()

local aa={}

local ab=a.load'd'
local ac=ab.New
local ad=ab.Tween

function aa.New(ae,af,ag,ah,ai,aj,ak,al)
ah=ah or"Primary"
local am=al or(not ak and 10 or 999)
local an
if af and af~=""then
an=ac("ImageLabel",{
Image=ab.Icon(af)[1],
ImageRectSize=ab.Icon(af)[2].ImageRectSize,
ImageRectOffset=ab.Icon(af)[2].ImageRectPosition,
Size=UDim2.new(0,21,0,21),
BackgroundTransparency=1,
ImageColor3=ah=="White"and Color3.new(0,0,0)or nil,
ImageTransparency=ah=="White"and 0.4 or 0,
ThemeTag={
ImageColor3=ah~="White"and"Icon"or nil,
},
})
end

local ao=ac("TextButton",{
Size=UDim2.new(0,0,1,0),
AutomaticSize="X",
Parent=ai,
BackgroundTransparency=1,
},{
ab.NewRoundFrame(am,"Squircle",{
ThemeTag={
ImageColor3=(ah~="White"and ah~="Danger")and"Button"or nil,
},
ImageColor3=ah=="White"and Color3.new(1,1,1)or ah=="Danger"and Color3.fromHex"#ef4444"or nil,
Size=UDim2.new(1,0,1,0),
Name="Squircle",
ImageTransparency=(ah=="Primary"or ah=="White"or ah=="Danger")and 0 or 0.9,
}),

ab.NewRoundFrame(am,"Squircle",{



ImageColor3=Color3.new(1,1,1),
Size=UDim2.new(1,0,1,0),
Name="Special",
ImageTransparency=ah=="Secondary"and 0.95 or 1,
}),

ab.NewRoundFrame(am,"Shadow-sm",{



ImageColor3=Color3.new(0,0,0),
Size=UDim2.new(1,3,1,3),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Shadow",

ImageTransparency=1,
Visible=not ak,
}),

ab.NewRoundFrame(am,"SquircleGlass",{
ThemeTag={
ImageColor3="White",
},
Size=UDim2.new(1,1,1,1),

ImageTransparency=0.9,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Outline",
},{













}),

ab.NewRoundFrame(am,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Frame",
ThemeTag={
ImageColor3=ah~="White"and"Text"or nil,
},
ImageColor3=ah=="White"and Color3.new(0,0,0)or nil,
ImageTransparency=1,
},{
ac("UIPadding",{
PaddingLeft=UDim.new(0,16),
PaddingRight=UDim.new(0,16),
}),
ac("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,8),
VerticalAlignment="Center",
HorizontalAlignment="Center",
}),
an,
ac("TextLabel",{
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.SemiBold),
Text=ae or"Button",
ThemeTag={
TextColor3=(ah~="Primary"and ah~="White")and"Text",
},
TextColor3=ah=="Primary"and Color3.new(1,1,1)
or ah=="White"and Color3.new(0,0,0)
or nil,
AutomaticSize="XY",
TextSize=18,
}),
}),
})

ab.AddSignal(ao.MouseEnter,function()
ad(ao.Frame,0.047,{ImageTransparency=0.95}):Play()
end)
ab.AddSignal(ao.MouseLeave,function()
ad(ao.Frame,0.047,{ImageTransparency=1}):Play()
end)
ab.AddSignal(ao.MouseButton1Click,function()
if aj then
aj:Close()()
end
if ag then
ab.SafeCallback(ag)
end
end)

return ao
end

return aa end function a.n()

local aa={}

local ab=a.load'd'
local ac=ab.New local ad=
ab.Tween

function aa.New(ae,af,ag,ah,ai,aj,ak,al,am)
ah=ah or"Input"
local an=ak or 10
local ao
if af and af~=""then
ao=ac("ImageLabel",{
Image=ab.Icon(af)[1],
ImageRectSize=ab.Icon(af)[2].ImageRectSize,
ImageRectOffset=ab.Icon(af)[2].ImageRectPosition,
Size=UDim2.new(0,21,0,21),
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
})
end

local ap=ah=="Textarea"

local aq=ac("TextBox",{
BackgroundTransparency=1,
TextSize=17,
FontFace=Font.new(ab.Font,Enum.FontWeight.Regular),
Size=UDim2.new(1,ao and-29 or 0,1,0),
PlaceholderText=ae,
ClearTextOnFocus=al or false,
ClipsDescendants=true,
TextWrapped=ap,
MultiLine=ap,
TextXAlignment="Left",
TextYAlignment=ah~="Textarea"and"Center"or"Top",

ThemeTag={
PlaceholderColor3="PlaceholderText",
TextColor3="Text",
},
})

local ar=ac("Frame",{
Size=UDim2.new(1,0,0,42),
Parent=ag,
BackgroundTransparency=1,
},{
ac("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ab.NewRoundFrame(an,"Squircle",{
ThemeTag={
ImageColor3="Placeholder",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.85,
}),
not am and ab.NewRoundFrame(an-1,"SquircleGlass",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,1,1,1),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ImageTransparency=0.8,
})or nil,
ab.NewRoundFrame(an,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Frame",
ThemeTag={
ImageColor3="LabelBackground",
ImageTransparency="LabelBackgroundTransparency",
},


},{
ac("UIPadding",{
PaddingTop=UDim.new(0,ah~="Textarea"and 0 or 12),
PaddingLeft=UDim.new(0,12),
PaddingRight=UDim.new(0,12),
PaddingBottom=UDim.new(0,ah~="Textarea"and 0 or 12),
}),
ac("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,8),
VerticalAlignment=ah~="Textarea"and"Center"or"Top",
HorizontalAlignment="Left",
}),
ao,
aq,
}),
}),
})










if aj then
ab.AddSignal(aq:GetPropertyChangedSignal"Text",function()
if ai then
ab.SafeCallback(ai,aq.Text)
end
end)
else
ab.AddSignal(aq.FocusLost,function()
if ai then
ab.SafeCallback(ai,aq.Text)
end
end)
end

return ar
end

return aa end function a.o()

local aa=a.load'd'
local ab=aa.New
local ac=aa.Tween




local ad={
Holder=nil,

Parent=nil,
}

function ad.Create(ae,af,ag,ah,ai)
local aj={
UICorner=28,
UIPadding=12,

Window=ag,
WindUI=ah,

UIElements={},
}

if ae then
aj.UIPadding=0
end
if ae then
aj.UICorner=26
end

af=af or"Dialog"

if not ae then
aj.UIElements.FullScreen=ab("Frame",{
ZIndex=999,
BackgroundTransparency=1,
BackgroundColor3=Color3.fromHex"#000000",
Size=UDim2.new(1,0,1,0),
Active=false,
Visible=false,
Parent=ad.Parent
or(ag and ag.UIElements and ag.UIElements.Main and ag.UIElements.Main.Main),
},{
ab("UICorner",{
CornerRadius=UDim.new(0,ag.UICorner),
}),
})
end

ab("ImageLabel",{
Image="rbxassetid://8992230677",
ThemeTag={
ImageColor3="WindowShadow",

},
ImageTransparency=1,
Size=UDim2.new(1,100,1,100),
Position=UDim2.new(0,-50,0,-50),
ScaleType="Slice",
SliceCenter=Rect.new(99,99,99,99),
BackgroundTransparency=1,
ZIndex=-999999999999999,
Name="Blur",
})

aj.UIElements.Main=ab("Frame",{
Size=UDim2.new(0,280,0,0),
ThemeTag={
BackgroundColor3=af.."Background",
},
AutomaticSize="Y",
BackgroundTransparency=1,
Visible=false,
ZIndex=99999,
},{
ab("UIPadding",{
PaddingTop=UDim.new(0,aj.UIPadding),
PaddingLeft=UDim.new(0,aj.UIPadding),
PaddingRight=UDim.new(0,aj.UIPadding),
PaddingBottom=UDim.new(0,aj.UIPadding),
}),
})

aj.UIElements.MainContainer=aa.NewRoundFrame(aj.UICorner,"Squircle",{
Visible=false,

ImageTransparency=ae and 0.15 or 0,
Parent=ai or aj.UIElements.FullScreen,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
AutomaticSize="XY",
ThemeTag={
ImageColor3=af.."Background",
ImageTransparency=af.."BackgroundTransparency",
},
ZIndex=9999,
},{
aa.NewRoundFrame(aj.UICorner,"SquircleOutline",{Size=UDim2.fromScale(1,1),ImageTransparency=ag and ag.Transparent and 0.86 or 1,ThemeTag={ImageColor3="Text"},ZIndex=10000}),
aj.UIElements.Main,




















})

function aj.Open(ak)
if not ae then
aj.UIElements.FullScreen.Visible=true
aj.UIElements.FullScreen.Active=true
end

task.spawn(function()
aj.UIElements.MainContainer.Visible=true

if not ae then
ac(aj.UIElements.FullScreen,0.1,{BackgroundTransparency=0.65}):Play()
end
ac(aj.UIElements.MainContainer,0.1,{ImageTransparency=(ag and ag.Transparent and ah and tonumber(ah.TransparencyValue))or 0}):Play()


task.spawn(function()
task.wait(0.05)
aj.UIElements.Main.Visible=true
end)
end)
end
function aj.Close(ak)
if not ae then
ac(aj.UIElements.FullScreen,0.1,{BackgroundTransparency=1}):Play()
aj.UIElements.FullScreen.Active=false
task.spawn(function()
task.wait(0.1)
aj.UIElements.FullScreen.Visible=false
end)
end
aj.UIElements.Main.Visible=false

ac(aj.UIElements.MainContainer,0.1,{ImageTransparency=1}):Play()



task.spawn(function()
task.wait(0.1)
if not ae then
aj.UIElements.FullScreen:Destroy()
else
aj.UIElements.MainContainer:Destroy()
end
end)

return function()end
end


return aj
end

return ad end function a.p()

local aa={}

local ab=a.load'd'
local ac=ab.New
local ad=ab.Tween

local ae=a.load'm'.New
local af=a.load'n'.New

function aa.new(ag,ah,ai,aj)
local ak=a.load'o'
local al=ak.Create(true,"Popup",ag.Window,ag.WindUI,ag.WindUI.ScreenGui.KeySystem)

local am={}

local an

local ao=(ag.KeySystem.Thumbnail and ag.KeySystem.Thumbnail.Width)or 200

local ap=430
if ag.KeySystem.Thumbnail and ag.KeySystem.Thumbnail.Image then
ap=430+(ao/2)
end

al.UIElements.Main.AutomaticSize="Y"
al.UIElements.Main.Size=UDim2.new(0,ap,0,0)

local aq

if ag.Icon then
aq=
ab.Image(ag.Icon,ag.Title..":"..ag.Icon,0,"Temp","KeySystem",ag.IconThemed)
aq.Size=UDim2.new(0,24,0,24)
aq.LayoutOrder=-1
end

local ar=ac("TextLabel",{
AutomaticSize="XY",
BackgroundTransparency=1,
Text=ag.KeySystem.Title or ag.Title,
FontFace=Font.new(ab.Font,Enum.FontWeight.SemiBold),
ThemeTag={
TextColor3="Text",
},
TextSize=20,
})

local as=ac("TextLabel",{
AutomaticSize="XY",
BackgroundTransparency=1,
Text="Key System",
AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,0,0.5,0),
TextTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
ThemeTag={
TextColor3="Text",
},
TextSize=16,
})

local at=ac("Frame",{
BackgroundTransparency=1,
AutomaticSize="XY",
},{
ac("UIListLayout",{
Padding=UDim.new(0,14),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
aq,
ar,
})

local au=ac("Frame",{
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
},{





at,
as,
})

local av=af("Enter Key","key",nil,"Input",function(av)
an=av
end)

local aw
if ag.KeySystem.Note and ag.KeySystem.Note~=""then
aw=ac("TextLabel",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
Text=ag.KeySystem.Note,
TextSize=18,
TextTransparency=0.4,
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
RichText=true,
TextWrapped=true,
})
end

local ax=ac("Frame",{
Size=UDim2.new(1,0,0,42),
BackgroundTransparency=1,
},{
ac("Frame",{
BackgroundTransparency=1,
AutomaticSize="X",
Size=UDim2.new(0,0,1,0),
},{
ac("UIListLayout",{
Padding=UDim.new(0,9),
FillDirection="Horizontal",
}),
}),
})

local ay
if ag.KeySystem.Thumbnail and ag.KeySystem.Thumbnail.Image then
local az
if ag.KeySystem.Thumbnail.Title then
az=ac("TextLabel",{
Text=ag.KeySystem.Thumbnail.Title,
ThemeTag={
TextColor3="Text",
},
TextSize=18,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
AutomaticSize="XY",
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
})
end
ay=ac("ImageLabel",{
Image=ag.KeySystem.Thumbnail.Image,
BackgroundTransparency=1,
Size=UDim2.new(0,ao,1,-12),
Position=UDim2.new(0,6,0,6),
Parent=al.UIElements.Main,
ScaleType="Crop",
},{
az,
ac("UICorner",{
CornerRadius=UDim.new(0,20),
}),
})
end

ac("Frame",{

Size=UDim2.new(1,ay and-ao or 0,1,0),
Position=UDim2.new(0,ay and ao or 0,0,0),
BackgroundTransparency=1,
Parent=al.UIElements.Main,
},{
ac("Frame",{

Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ac("UIListLayout",{
Padding=UDim.new(0,18),
FillDirection="Vertical",
}),
au,
aw,
av,
ax,
ac("UIPadding",{
PaddingTop=UDim.new(0,16),
PaddingLeft=UDim.new(0,16),
PaddingRight=UDim.new(0,16),
PaddingBottom=UDim.new(0,16),
}),
}),
})





local az=ae("Exit","log-out",function()
al:Close()()
end,"Tertiary",ax.Frame)

if ay then
az.Parent=ay
az.Size=UDim2.new(0,0,0,42)
az.Position=UDim2.new(0,10,1,-10)
az.AnchorPoint=Vector2.new(0,1)
end

if ag.KeySystem.URL then
ae("Get key","key",function()
setclipboard(ag.KeySystem.URL)
end,"Secondary",ax.Frame)
end

if ag.KeySystem.API then








local aA=240
local aB=false
local b=ae("Get key","key",nil,"Secondary",ax.Frame)

local d=ab.NewRoundFrame(99,"Squircle",{
Size=UDim2.new(0,1,1,0),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=0.9,
})

ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(0,0,1,0),
AutomaticSize="X",
Parent=b.Frame,
},{
d,
ac("UIPadding",{
PaddingLeft=UDim.new(0,5),
PaddingRight=UDim.new(0,5),
}),
})

local f=ab.Image("chevron-down","chevron-down",0,"Temp","KeySystem",true)

f.Size=UDim2.new(1,0,1,0)

ac("Frame",{
Size=UDim2.new(0,21,0,21),
Parent=b.Frame,
BackgroundTransparency=1,
},{
f,
})

local g=ab.NewRoundFrame(15,"Squircle",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
ThemeTag={
ImageColor3="Background",
},
},{
ac("UIPadding",{
PaddingTop=UDim.new(0,5),
PaddingLeft=UDim.new(0,5),
PaddingRight=UDim.new(0,5),
PaddingBottom=UDim.new(0,5),
}),
ac("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,5),
}),
})

local h=ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(0,aA,0,0),
ClipsDescendants=true,
AnchorPoint=Vector2.new(1,0),
Parent=b,
Position=UDim2.new(1,0,1,15),
},{
g,
})

ac("TextLabel",{
Text="Select Service",
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
ThemeTag={TextColor3="Text"},
TextTransparency=0.2,
TextSize=16,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
TextWrapped=true,
TextXAlignment="Left",
Parent=g,
},{
ac("UIPadding",{
PaddingTop=UDim.new(0,10),
PaddingLeft=UDim.new(0,10),
PaddingRight=UDim.new(0,10),
PaddingBottom=UDim.new(0,10),
}),
})

for i,l in next,ag.KeySystem.API do
local m=ag.WindUI.Services[l.Type]
if m then
local p={}
for r,u in next,m.Args do
table.insert(p,l[u])
end

local r=m.New(table.unpack(p))
r.Type=l.Type
table.insert(am,r)

local u=ab.Image(
l.Icon or m.Icon or Icons[l.Type]or"user",
l.Icon or m.Icon or Icons[l.Type]or"user",
0,
"Temp",
"KeySystem",
true
)
u.Size=UDim2.new(0,24,0,24)

local v=ab.NewRoundFrame(10,"Squircle",{
Size=UDim2.new(1,0,0,0),
ThemeTag={ImageColor3="Text"},
ImageTransparency=1,
Parent=g,
AutomaticSize="Y",
},{
ac("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,10),
VerticalAlignment="Center",
}),
u,
ac("UIPadding",{
PaddingTop=UDim.new(0,10),
PaddingLeft=UDim.new(0,10),
PaddingRight=UDim.new(0,10),
PaddingBottom=UDim.new(0,10),
}),
ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,-34,0,0),
AutomaticSize="Y",
},{
ac("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,5),
HorizontalAlignment="Center",
}),
ac("TextLabel",{
Text=l.Title or m.Name,
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
ThemeTag={TextColor3="Text"},
TextTransparency=0.05,
TextSize=18,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
TextWrapped=true,
TextXAlignment="Left",
}),
ac("TextLabel",{
Text=l.Desc or"",
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Regular),
ThemeTag={TextColor3="Text"},
TextTransparency=0.2,
TextSize=16,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
TextWrapped=true,
Visible=l.Desc and true or false,
TextXAlignment="Left",
}),
}),
},true)

ab.AddSignal(v.MouseEnter,function()
ad(v,0.08,{ImageTransparency=0.95}):Play()
end)
ab.AddSignal(v.InputEnded,function()
ad(v,0.08,{ImageTransparency=1}):Play()
end)
ab.AddSignal(v.MouseButton1Click,function()
r.Copy()
ag.WindUI:Notify{
Title="Key System",
Content="Key link copied to clipboard.",
Image="key",
}
end)
end
end

ab.AddSignal(b.MouseButton1Click,function()
if not aB then
ad(
h,
0.3,
{Size=UDim2.new(0,aA,0,g.AbsoluteSize.Y+1)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ad(f,0.3,{Rotation=180},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
else
ad(
h,
0.25,
{Size=UDim2.new(0,aA,0,0)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ad(f,0.25,{Rotation=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
aB=not aB
end)
end

local function handleSuccess(aA)
al:Close()()
writefile((ag.Folder or"Temp").."/"..ah..".key",tostring(aA))
task.wait(0.4)
ai(true)
end

local aA=ae("Submit","arrow-right",function()
local aA=tostring(an or"empty")local aB=
ag.Folder or ag.Title

if ag.KeySystem.KeyValidator then
local b=ag.KeySystem.KeyValidator(aA)

if b then
if ag.KeySystem.SaveKey then
handleSuccess(aA)
else
al:Close()()
task.wait(0.4)
ai(true)
end
else
ag.WindUI:Notify{
Title="Key System. Error",
Content="Invalid key.",
Icon="triangle-alert",
}
end
elseif not ag.KeySystem.API then
local b=type(ag.KeySystem.Key)=="table"and table.find(ag.KeySystem.Key,aA)
or ag.KeySystem.Key==aA

if b then
if ag.KeySystem.SaveKey then
handleSuccess(aA)
else
al:Close()()
task.wait(0.4)
ai(true)
end
end
else
local b,d
for f,g in next,am do
local h,i=g.Verify(aA)
if h then
b,d=true,i
break
end
d=i
end

if b then
handleSuccess(aA)
else
ag.WindUI:Notify{
Title="Key System. Error",
Content=d,
Icon="triangle-alert",
}
end
end
end,"Primary",ax)

aA.AnchorPoint=Vector2.new(1,0.5)
aA.Position=UDim2.new(1,0,0.5,0)










al:Open()
end

return aa end function a.q()




local aa=(cloneref or clonereference or function(aa)return aa end)


local function map(ab,ac,ad,ae,af)
return(ab-ac)*(af-ae)/(ad-ac)+ae
end

local function viewportPointToWorld(ab,ac)
local ad=aa(game:GetService"Workspace").CurrentCamera:ScreenPointToRay(ab.X,ab.Y)
return ad.Origin+ad.Direction*ac
end

local function getOffset()
local ab=aa(game:GetService"Workspace").CurrentCamera.ViewportSize.Y
return map(ab,0,2560,8,56)
end

return{viewportPointToWorld,getOffset}end function a.r()



local aa=(cloneref or clonereference or function(aa)return aa end)


local ab=a.load'd'
local ac=ab.New


local ad,ae=unpack(a.load'q')
local af=Instance.new("Folder",aa(game:GetService"Workspace").CurrentCamera)


local function createAcrylic()
local ag=ac("Part",{
Name="Body",
Color=Color3.new(0,0,0),
Material=Enum.Material.Glass,
Size=Vector3.new(1,1,0),
Anchored=true,
CanCollide=false,
Locked=true,
CastShadow=false,
Transparency=0.98,
},{
ac("SpecialMesh",{
MeshType=Enum.MeshType.Brick,
Offset=Vector3.new(0,0,-1E-6),
}),
})

return ag
end


local function createAcrylicBlur(ag)
local ah={}

ag=ag or 0.001
local ai={
topLeft=Vector2.new(),
topRight=Vector2.new(),
bottomRight=Vector2.new(),
}
local aj=createAcrylic()
aj.Parent=af

local function updatePositions(ak,al)
ai.topLeft=al
ai.topRight=al+Vector2.new(ak.X,0)
ai.bottomRight=al+ak
end

local function render()
local ak=aa(game:GetService"Workspace").CurrentCamera
if ak then
ak=ak.CFrame
end
local al=ak
if not al then
al=CFrame.new()
end

local am=al
local an=ai.topLeft
local ao=ai.topRight
local ap=ai.bottomRight

local aq=ad(an,ag)
local ar=ad(ao,ag)
local as=ad(ap,ag)

local at=(ar-aq).Magnitude
local au=(ar-as).Magnitude

aj.CFrame=
CFrame.fromMatrix((aq+as)/2,am.XVector,am.YVector,am.ZVector)
aj.Mesh.Scale=Vector3.new(at,au,0)
end

local function onChange(ak)
local al=ae()
local am=ak.AbsoluteSize-Vector2.new(al,al)
local an=ak.AbsolutePosition+Vector2.new(al/2,al/2)

updatePositions(am,an)
task.spawn(render)
end

local function renderOnChange()
local ak=aa(game:GetService"Workspace").CurrentCamera
if not ak then
return
end

table.insert(ah,ak:GetPropertyChangedSignal"CFrame":Connect(render))
table.insert(ah,ak:GetPropertyChangedSignal"ViewportSize":Connect(render))
table.insert(ah,ak:GetPropertyChangedSignal"FieldOfView":Connect(render))
task.spawn(render)
end

aj.Destroying:Connect(function()
for ak,al in ah do
pcall(function()
al:Disconnect()
end)
end
end)

renderOnChange()

return onChange,aj
end

return function(ag)
local ah={}
local ai,aj=createAcrylicBlur(ag)

local ak=ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
})

ab.AddSignal(ak:GetPropertyChangedSignal"AbsolutePosition",function()
ai(ak)
end)

ab.AddSignal(ak:GetPropertyChangedSignal"AbsoluteSize",function()
ai(ak)
end)

ah.AddParent=function(al)
ab.AddSignal(al:GetPropertyChangedSignal"Visible",function()

end)
end

ah.SetVisibility=function(al)
aj.Transparency=al and 0.98 or 1
end

ah.Frame=ak
ah.Model=aj

return ah
end end function a.s()


local aa=a.load'd'
local ab=a.load'r'

local ac=aa.New

return function(ad)
local ae={}

ae.Frame=ac("Frame",{
Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,
BackgroundColor3=Color3.fromRGB(255,255,255),
BorderSizePixel=0,
},{












ac("UICorner",{
CornerRadius=UDim.new(0,8),
}),

ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
Name="Background",
ThemeTag={
BackgroundColor3="AcrylicMain",
},
},{
ac("UICorner",{
CornerRadius=UDim.new(0,8),
}),
}),

ac("Frame",{
BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
},{










}),

ac("ImageLabel",{
Image="rbxassetid://9968344105",
ImageTransparency=0.98,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.new(0,128,0,128),
Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,
},{
ac("UICorner",{
CornerRadius=UDim.new(0,8),
}),
}),

ac("ImageLabel",{
Image="rbxassetid://9968344227",
ImageTransparency=0.9,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.new(0,128,0,128),
Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,
ThemeTag={
ImageTransparency="AcrylicNoise",
},
},{
ac("UICorner",{
CornerRadius=UDim.new(0,8),
}),
}),

ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
ZIndex=2,
},{










}),
})


local af

task.wait()
if ad.UseAcrylic then
af=ab()

af.Frame.Parent=ae.Frame
ae.Model=af.Model
ae.AddParent=af.AddParent
ae.SetVisibility=af.SetVisibility
end

return ae,af
end end function a.t()



local aa=(cloneref or clonereference or function(aa)return aa end)


local ab={
AcrylicBlur=a.load'r',

AcrylicPaint=a.load's',
}

function ab.init()
local ac=Instance.new"DepthOfFieldEffect"
ac.FarIntensity=0
ac.InFocusRadius=0.1
ac.NearIntensity=1

local ad={}

function ab.Enable()
for ae,af in pairs(ad)do
af.Enabled=false
end
ac.Parent=aa(game:GetService"Lighting")
end

function ab.Disable()
for ae,af in pairs(ad)do
af.Enabled=af.enabled
end
ac.Parent=nil
end

local function registerDefaults()
local function register(ae)
if ae:IsA"DepthOfFieldEffect"then
ad[ae]={enabled=ae.Enabled}
end
end

for ae,af in pairs(aa(game:GetService"Lighting"):GetChildren())do
register(af)
end

if aa(game:GetService"Workspace").CurrentCamera then
for ae,af in pairs(aa(game:GetService"Workspace").CurrentCamera:GetChildren())do
register(af)
end
end
end

registerDefaults()
ab.Enable()
end

return ab end function a.u()

local aa={}

local ab=a.load'd'
local ac=ab.New local ad=
ab.Tween


function aa.new(ae,af)
local ag={
Title=ae.Title or"Dialog",
Content=ae.Content,
Icon=ae.Icon,
IconThemed=ae.IconThemed,
Thumbnail=ae.Thumbnail,
Buttons=ae.Buttons,

IconSize=22,
}

local ah=a.load'o'
local ai=ah.Create(true,"Popup",ae.WindUI.Window,ae.WindUI,af)

local aj=200

local ak=430
if ag.Thumbnail and ag.Thumbnail.Image then
ak=430+(aj/2)
end

ai.UIElements.Main.AutomaticSize="Y"
ai.UIElements.Main.Size=UDim2.new(0,ak,0,0)



local al

if ag.Icon then
al=ab.Image(
ag.Icon,
ag.Title..":"..ag.Icon,
0,
ae.WindUI.Window,
"Popup",
true,
ae.IconThemed,
"PopupIcon"
)
al.Size=UDim2.new(0,ag.IconSize,0,ag.IconSize)
al.LayoutOrder=-1
end


local am=ac("TextLabel",{
AutomaticSize="Y",
BackgroundTransparency=1,
Text=ag.Title,
TextXAlignment="Left",
FontFace=Font.new(ab.Font,Enum.FontWeight.SemiBold),
ThemeTag={
TextColor3="PopupTitle",
},
TextSize=20,
TextWrapped=true,
Size=UDim2.new(1,al and-ag.IconSize-14 or 0,0,0)
})

local an=ac("Frame",{
BackgroundTransparency=1,
AutomaticSize="XY",
},{
ac("UIListLayout",{
Padding=UDim.new(0,14),
FillDirection="Horizontal",
VerticalAlignment="Center"
}),
al,am
})

local ao=ac("Frame",{
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
},{





an,
})

local ap
if ag.Content and ag.Content~=""then
ap=ac("TextLabel",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
Text=ag.Content,
TextSize=18,
TextTransparency=.2,
ThemeTag={
TextColor3="PopupContent",
},
BackgroundTransparency=1,
RichText=true,
TextWrapped=true,
})
end

local aq=ac("Frame",{
Size=UDim2.new(1,0,0,42),
BackgroundTransparency=1,
},{
ac("UIListLayout",{
Padding=UDim.new(0,9),
FillDirection="Horizontal",
HorizontalAlignment="Right"
})
})

local ar
if ag.Thumbnail and ag.Thumbnail.Image then
local as
if ag.Thumbnail.Title then
as=ac("TextLabel",{
Text=ag.Thumbnail.Title,
ThemeTag={
TextColor3="Text",
},
TextSize=18,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
AutomaticSize="XY",
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
})
end
ar=ac("ImageLabel",{
Image=ag.Thumbnail.Image,
BackgroundTransparency=1,
Size=UDim2.new(0,aj,1,0),
Parent=ai.UIElements.Main,
ScaleType="Crop"
},{
as,
ac("UICorner",{
CornerRadius=UDim.new(0,0),
})
})
end

ac("Frame",{

Size=UDim2.new(1,ar and-aj or 0,1,0),
Position=UDim2.new(0,ar and aj or 0,0,0),
BackgroundTransparency=1,
Parent=ai.UIElements.Main
},{
ac("Frame",{

Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ac("UIListLayout",{
Padding=UDim.new(0,18),
FillDirection="Vertical",
}),
ao,
ap,
aq,
ac("UIPadding",{
PaddingTop=UDim.new(0,16),
PaddingLeft=UDim.new(0,16),
PaddingRight=UDim.new(0,16),
PaddingBottom=UDim.new(0,16),
})
}),
})

local as=a.load'm'.New

for at,au in next,ag.Buttons do
as(au.Title,au.Icon,au.Callback,au.Variant,aq,ai)
end

ai:Open()


return ag
end

return aa end function a.v()
return function(aa,ab)
return{
Dark={
Name="Dark",
Accent=Color3.fromHex"#1d1d21",
Dialog=Color3.fromHex"#19191c",
Outline=Color3.fromHex"#FFFFFF",
Text=Color3.fromHex"#F4F4F5",
Placeholder=Color3.fromHex"#8e8e96",
Background=Color3.fromHex"#0d0d0f",
Button=Color3.fromHex"#3f3f46",
Icon=Color3.fromHex"#a1a1aa",
Toggle=Color3.fromHex"#7c7c86",
Slider=Color3.fromHex"#a1a1aa",
Checkbox=Color3.fromHex"#a1a1aa",
PanelBackground=Color3.fromHex"#FFFFFF",
PanelBackgroundTransparency=0.95,
SliderIcon=Color3.fromHex"#908F95",
Primary=Color3.fromHex"#a1a1aa",
LabelBackground=Color3.fromHex"#000000",
LabelBackgroundTransparency=0.83,
ElementBackground=Color3.fromHex"#202023",
ElementBackgroundTransparency=0,
},

Cyan={
Name="Cyan",
Accent=Color3.fromHex"#18262d",
Dialog=Color3.fromHex"#131f26",
Outline=Color3.fromHex"#FFFFFF",
Text=Color3.fromHex"#F2F6F8",
Placeholder=Color3.fromHex"#94a7b1",
Background=Color3.fromHex"#0b1217",
Button=Color3.fromHex"#44525c",
Icon=Color3.fromHex"#a9bcc6",
Toggle=Color3.fromHex"#4aa8bc",
Slider=Color3.fromHex"#4aa8bc",
Checkbox=Color3.fromHex"#4aa8bc",
PanelBackground=Color3.fromHex"#FFFFFF",
PanelBackgroundTransparency=0.95,
SliderIcon=Color3.fromHex"#9fb3bd",
Primary=Color3.fromHex"#4aa8bc",
LabelBackground=Color3.fromHex"#000000",
LabelBackgroundTransparency=0.83,
ElementBackground=Color3.fromHex"#1b2830",
ElementBackgroundTransparency=0,
},

["Liquid Glass"]={
Name="Liquid Glass",
Accent=Color3.fromHex"#232327",
Dialog=Color3.fromHex"#202024",
Outline=Color3.fromHex"#FFFFFF",
Text=Color3.fromHex"#FFFFFF",
Placeholder=Color3.fromHex"#a3a3ab",
Background=Color3.fromHex"#1c1c20",
Button=Color3.fromHex"#4a4a52",
Icon=Color3.fromHex"#d4d4d8",
Toggle=Color3.fromHex"#7a7a86",
Slider=Color3.fromHex"#f4f4f5",
Checkbox=Color3.fromHex"#8b8b96",
PanelBackground=Color3.fromHex"#FFFFFF",
PanelBackgroundTransparency=0.95,
SliderIcon=Color3.fromHex"#d4d4d8",
Primary=Color3.fromHex"#a1a1aa",
LabelBackground=Color3.fromHex"#FFFFFF",
LabelBackgroundTransparency=0.9,
ElementBackground=Color3.fromHex"#FFFFFF",
ElementBackgroundTransparency=0.92,
TabBackgroundActive=Color3.fromHex"#FFFFFF",
TabBackgroundActiveTransparency=0.93,
TabTextActive=Color3.fromHex"#ffffff",
TabIconActive=Color3.fromHex"#ffffff",
ElementBorderTransparency=0.86,
WindowBorderTransparency=0.78,
GlassPanelTransparency=0.3,
NotificationBackgroundTransparency=0.35,
DropdownTransparency=0.2,
},

Light={
Name="Light",

Accent=Color3.fromHex"#efefef",
Dialog=Color3.fromHex"#f4f4f5",
Outline=Color3.fromHex"#ffffff",
Text=Color3.fromHex"#000000",
Placeholder=Color3.fromHex"#555555",
Background=Color3.fromHex"#FFFFFF",
Button=Color3.fromHex"#18181b",
Icon=Color3.fromHex"#52525b",
Toggle=Color3.fromHex"#0891b2",
Slider=Color3.fromHex"#0891b2",
Checkbox=Color3.fromHex"#0891b2",

DropdownTabBackground=Color3.fromHex"#bebebe",
DropdownBackground=Color3.fromHex"#ffffff",

TabBackground=Color3.fromHex"#ffffff",
TabBackgroundHover=Color3.fromHex"#f3f3f3",
TabBackgroundHoverTransparency=0,
TabBackgroundActive=Color3.fromHex"#efefef",
TabBackgroundActiveTransparency=0,

PanelBackground=Color3.fromHex"#efefef",
PanelBackgroundTransparency=0,

LabelBackground=Color3.fromHex"#efefef",
LabelBackgroundTransparency=0,

ElementBackground=Color3.fromHex"#ffffff",
ElementBackgroundTransparency=0,
},

Rose={
Name="Rose",

Accent=Color3.fromHex"#be185d",
Dialog=Color3.fromHex"#4c0519",

Text=Color3.fromHex"#fdf2f8",
Placeholder=Color3.fromHex"#d67aa6",
Background=Color3.fromHex"#1f0308",
Button=Color3.fromHex"#e95f74",
Icon=Color3.fromHex"#fb7185",

ElementBackground=Color3.fromHex"#381E23",
ElementBackgroundTransparency=0,
},

Plant={
Name="Plant",

Accent=Color3.fromHex"#166534",
Dialog=Color3.fromHex"#052e16",

Text=Color3.fromHex"#f0fdf4",
Placeholder=Color3.fromHex"#4fbf7a",
Background=Color3.fromHex"#0a1b0f",
Button=Color3.fromHex"#16a34a",
Icon=Color3.fromHex"#4ade80",

ElementBackground=Color3.fromHex"#28342A",
ElementBackgroundTransparency=0,
},

Red={
Name="Red",

Accent=Color3.fromHex"#991b1b",
Dialog=Color3.fromHex"#450a0a",

Text=Color3.fromHex"#fef2f2",
Placeholder=Color3.fromHex"#d95353",
Background=Color3.fromHex"#1c0606",
Button=Color3.fromHex"#dc2626",
Icon=Color3.fromHex"#ef4444",

ElementBackground=Color3.fromHex"#322221",
ElementBackgroundTransparency=0,
},

Indigo={
Name="Indigo",

Accent=Color3.fromHex"#3730a3",
Dialog=Color3.fromHex"#1e1b4b",

Text=Color3.fromHex"#f1f5f9",
Placeholder=Color3.fromHex"#7078d9",
Background=Color3.fromHex"#0f0a2e",
Button=Color3.fromHex"#4f46e5",
Icon=Color3.fromHex"#6366f1",

ElementBackground=Color3.fromHex"#282543",
ElementBackgroundTransparency=0,
},

Sky={
Name="Sky",

Accent=Color3.fromHex"#00d4ff",
Dialog=Color3.fromHex"#0a4d66",

Text=Color3.fromHex"#e6f7ff",
Placeholder=Color3.fromHex"#66b3cc",
Background=Color3.fromHex"#051a26",
Button=Color3.fromHex"#00a8cc",
Icon=Color3.fromHex"#2db8d9",

Toggle=Color3.fromHex"#00d9d9",
Slider=Color3.fromHex"#00d4ff",
Checkbox=Color3.fromHex"#00d4ff",

PanelBackground=Color3.fromHex"#0d3a47",
PanelBackgroundTransparency=0.8,

ElementBackground=Color3.fromHex"#172E3B",
ElementBackgroundTransparency=0,
},

Violet={
Name="Violet",

Accent=Color3.fromHex"#6d28d9",
Dialog=Color3.fromHex"#3c1361",

Text=Color3.fromHex"#faf5ff",
Placeholder=Color3.fromHex"#8f7ee0",
Background=Color3.fromHex"#1e0a3e",
Button=Color3.fromHex"#7c3aed",
Icon=Color3.fromHex"#8b5cf6",

ElementBackground=Color3.fromHex"#342650",
ElementBackgroundTransparency=0,
},

Amber={
Name="Amber",

Accent=aa:Gradient({
["0"]={Color=Color3.fromHex"#b45309",Transparency=0},
["100"]={Color=Color3.fromHex"#d97706",Transparency=0},
},{Rotation=45}),

Dialog=aa:Gradient({
["0"]={Color=Color3.fromHex"#451a03",Transparency=0},
["100"]={Color=Color3.fromHex"#6b2e05",Transparency=0},
},{Rotation=90}),






Text=aa:Gradient({
["0"]={Color=Color3.fromHex"#fffbeb",Transparency=0},
["100"]={Color=Color3.fromHex"#fff7ed",Transparency=0},
},{Rotation=45}),

Placeholder=aa:Gradient({
["0"]={Color=Color3.fromHex"#d1a326",Transparency=0},
["100"]={Color=Color3.fromHex"#fbbf24",Transparency=0},
},{Rotation=45}),

Background=aa:Gradient({
["0"]={Color=Color3.fromHex"#1c1003",Transparency=0},
["100"]={Color=Color3.fromHex"#3f210d",Transparency=0},
},{Rotation=90}),

Button=aa:Gradient({
["0"]={Color=Color3.fromHex"#d97706",Transparency=0},
["100"]={Color=Color3.fromHex"#f59e0b",Transparency=0},
},{Rotation=45}),

Icon=Color3.fromHex"#f59e0b",

Toggle=aa:Gradient({
["0"]={Color=Color3.fromHex"#d97706",Transparency=0},
["100"]={Color=Color3.fromHex"#f59e0b",Transparency=0},
},{Rotation=45}),

Slider=Color3.fromHex"#d97706",

Checkbox=aa:Gradient({
["0"]={Color=Color3.fromHex"#d97706",Transparency=0},
["100"]={Color=Color3.fromHex"#fbbf24",Transparency=0},
},{Rotation=45}),

PanelBackground=Color3.fromHex"#FFFFFF",
PanelBackgroundTransparency=0.95,

ElementBackground=Color3.fromHex"#3A2E22",
ElementBackgroundTransparency=0,
},

Emerald={
Name="Emerald",

Accent=Color3.fromHex"#047857",
Dialog=Color3.fromHex"#022c22",

Text=Color3.fromHex"#ecfdf5",
Placeholder=Color3.fromHex"#3fbf8f",
Background=Color3.fromHex"#011411",
Button=Color3.fromHex"#059669",
Icon=Color3.fromHex"#10b981",

ElementBackground=Color3.fromHex"#202E2A",
ElementBackgroundTransparency=0,
},

Midnight={
Name="Midnight",

Accent=Color3.fromHex"#1e3a8a",
Dialog=Color3.fromHex"#0c1e42",

Text=Color3.fromHex"#dbeafe",
Placeholder=Color3.fromHex"#2f74d1",
Background=Color3.fromHex"#0a0f1e",
Button=Color3.fromHex"#2563eb",
Primary=Color3.fromHex"#2563eb",
Icon=Color3.fromHex"#5591f4",

ElementBackground=Color3.fromHex"#242836",
ElementBackgroundTransparency=0,
},

Crimson={
Name="Crimson",

Accent=Color3.fromHex"#b91c1c",
Dialog=Color3.fromHex"#450a0a",

Text=Color3.fromHex"#fef2f2",
Placeholder=Color3.fromHex"#6f757b",
Background=Color3.fromHex"#0c0404",
Button=Color3.fromHex"#991b1b",
Icon=Color3.fromHex"#dc2626",

ElementBackground=Color3.fromHex"#251F1F",
ElementBackgroundTransparency=0,
},

MonokaiPro={
Name="Monokai Pro",

Accent=Color3.fromHex"#fc9867",
Dialog=Color3.fromHex"#1e1e1e",

Text=Color3.fromHex"#fcfcfa",
Placeholder=Color3.fromHex"#afafaf",
Background=Color3.fromHex"#191622",
Button=Color3.fromHex"#ab9df2",
Icon=Color3.fromHex"#a9dc76",

ElementBackground=Color3.fromHex"#323039",
ElementBackgroundTransparency=0,

Metadata={
PullRequest=23,
},
},

CottonCandy={
Name="Cotton Candy",

Accent=Color3.fromHex"#ec4899",
Dialog=Color3.fromHex"#2d1b3d",

Text=Color3.fromHex"#fdf2f8",
Placeholder=Color3.fromHex"#8a5fd3",
Background=Color3.fromHex"#1a0b2e",
Button=Color3.fromHex"#d946ef",
Slider=Color3.fromHex"#d946ef",
Icon=Color3.fromHex"#06b6d4",

ElementBackground=Color3.fromHex"#312643",
ElementBackgroundTransparency=0,
},

Mellowsi={
Name="Mellowsi",

Accent=Color3.fromHex"#342A1E",
Dialog=Color3.fromHex"#291C13",

Text=Color3.fromHex"#F5EBDD",
Placeholder=Color3.fromHex"#9C8A73",
Background=Color3.fromHex"#1C1002",
Button=Color3.fromHex"#342A1E",
Icon=Color3.fromHex"#C9B79C",

Toggle=Color3.fromHex"#a9873f",
Slider=Color3.fromHex"#C9A24D",
Checkbox=Color3.fromHex"#C9A24D",

ElementBackground=Color3.fromHex"#33291E",
ElementBackgroundTransparency=0,

Metadata={
PullRequest=52,
},
},

Rainbow={
Name="Rainbow",

Accent=aa:Gradient({
["0"]={Color=Color3.fromHex"#00ff41",Transparency=0},
["33"]={Color=Color3.fromHex"#00ffff",Transparency=0},
["66"]={Color=Color3.fromHex"#0080ff",Transparency=0},
["100"]={Color=Color3.fromHex"#8000ff",Transparency=0},
},{Rotation=45}),

Dialog=aa:Gradient({
["0"]={Color=Color3.fromHex"#ff0080",Transparency=0},
["25"]={Color=Color3.fromHex"#8000ff",Transparency=0},
["50"]={Color=Color3.fromHex"#0080ff",Transparency=0},
["75"]={Color=Color3.fromHex"#00ff80",Transparency=0},
["100"]={Color=Color3.fromHex"#ff8000",Transparency=0},
},{Rotation=135}),


Text=Color3.fromHex"#ffffff",
Placeholder=Color3.fromHex"#00ff80",

Background=aa:Gradient({
["0"]={Color=Color3.fromHex"#ff0040",Transparency=0},
["20"]={Color=Color3.fromHex"#ff4000",Transparency=0},
["40"]={Color=Color3.fromHex"#ffff00",Transparency=0},
["60"]={Color=Color3.fromHex"#00ff40",Transparency=0},
["80"]={Color=Color3.fromHex"#0040ff",Transparency=0},
["100"]={Color=Color3.fromHex"#4000ff",Transparency=0},
},{Rotation=90}),

Button=aa:Gradient({
["0"]={Color=Color3.fromHex"#ff0080",Transparency=0},
["25"]={Color=Color3.fromHex"#ff8000",Transparency=0},
["50"]={Color=Color3.fromHex"#ffff00",Transparency=0},
["75"]={Color=Color3.fromHex"#80ff00",Transparency=0},
["100"]={Color=Color3.fromHex"#00ffff",Transparency=0},
},{Rotation=60}),

Icon=Color3.fromHex"#ffffff",
},
}
end end function a.w()

local aa={}

local ab=a.load'd'
local ac=ab.New local ad=
ab.Tween

function aa.New(ae,af,ag,ah,ai,aj)
local ak=ai or 10
local al
if af and af~=""then
al=ac("ImageLabel",{
Image=ab.Icon(af)[1],
ImageRectSize=ab.Icon(af)[2].ImageRectSize,
ImageRectOffset=ab.Icon(af)[2].ImageRectPosition,
Size=UDim2.new(0,21,0,21),
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
})
end

local am=ac("TextLabel",{
BackgroundTransparency=1,
TextSize=17,
FontFace=Font.new(ab.Font,Enum.FontWeight.Regular),
Size=UDim2.new(1,al and-29 or 0,1,0),
TextXAlignment="Left",
ThemeTag={
TextColor3=ah and"Placeholder"or"Text",
},
Text=ae,
})

local an=ac("TextButton",{
Size=UDim2.new(1,0,0,42),
Parent=ag,
BackgroundTransparency=1,
Text="",
},{
ac("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ab.NewRoundFrame(ak,"Squircle",{
ThemeTag={
ImageColor3="Placeholder",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.85,
}),
not aj and ab.NewRoundFrame(ak,"SquircleGlass",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,1,1,1),
ImageTransparency=0.9,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
})or nil,
ab.NewRoundFrame(ak,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Frame",
ThemeTag={
ImageColor3="LabelBackground",
ImageTransparency="LabelBackgroundTransparency",
},


},{
ac("UIPadding",{
PaddingLeft=UDim.new(0,12),
PaddingRight=UDim.new(0,12),
}),
ac("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,8),
VerticalAlignment="Center",
HorizontalAlignment="Left",
}),
al,
am,
}),
}),
})

return an
end

return aa end function a.x()

local aa={}

local ab=cloneref or clonereference or function(ab)
return ab
end
local ac=ab(game:GetService"UserInputService")

local ad=a.load'd'
local ae=ad.New

function aa.New(af,ag,ah,ai,aj)
local ak=ae("Frame",{
Size=UDim2.new(0,ai,1,0),
BackgroundTransparency=1,
Position=UDim2.new(1,0,0,0),
AnchorPoint=Vector2.new(1,0),
Parent=ag,
ZIndex=999,
Active=true,
})

local al=ad.NewRoundFrame(ai/2,"Squircle",{
Size=UDim2.new(1,0,0,0),
ImageTransparency=0.85,
ThemeTag={ImageColor3="Text"},
Parent=ak,
})

local am=ae("Frame",{
Size=UDim2.new(1,12,1,12),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,
Active=true,
ZIndex=999,
Parent=al,
})

local an=ad:GenerateUniqueID()
local ao=false
local ap,aq

local function UpdateVisuals()
local ar=af.AbsoluteCanvasSize.Y
local as=af.AbsoluteWindowSize.Y

if ar<=as then
al.Visible=false
return
end

al.Visible=true

local at=math.clamp(as/ar,0.05,1)
al.Size=UDim2.new(1,0,at,0)

local au=ar-as
local av=1-at

if au>0 then
local aw=af.CanvasPosition.Y/au
al.Position=UDim2.new(0,0,math.clamp(aw*av,0,av),0)
else
al.Position=UDim2.new(0,0,0,0)
end
end

local function StopDrag()
if aj.CurrentInput==an then
aj.CurrentInput=nil
end
ao=false
af.ScrollingEnabled=true
if ap then
ap:Disconnect()
end
if aq then
aq:Disconnect()
end
end

ad.AddSignal(am.InputBegan,function(ar)
if
ar.UserInputType~=Enum.UserInputType.MouseButton1
and ar.UserInputType~=Enum.UserInputType.Touch
then
return
end
if ao then
return
end
if aj.CurrentInput and aj.CurrentInput~=an then
return
end

aj.CurrentInput=an

ao=true
af.ScrollingEnabled=false

local as=ar.Position.Y
local at=af.CanvasPosition.Y

ap=ac.InputChanged:Connect(function(au)
if
au.UserInputType==Enum.UserInputType.MouseMovement
or au.UserInputType==Enum.UserInputType.Touch
then
local av=au.Position.Y-as

local aw=af.AbsoluteCanvasSize.Y
local ax=af.AbsoluteWindowSize.Y
local ay=math.max(aw-ax,0)

local az=ak.AbsoluteSize.Y
local aA=al.AbsoluteSize.Y
local aB=math.max(az-aA,1)

local b=av*(ay/aB)

af.CanvasPosition=
Vector2.new(af.CanvasPosition.X,math.clamp(at+b,0,ay))
end
end)

aq=ac.InputEnded:Connect(function(au)
if au.UserInputType==ar.UserInputType then
if aj.CurrentInput and aj.CurrentInput~=an then
return
end

aj.CurrentInput=nil

StopDrag()
end
end)
end)

ad.AddSignal(af:GetPropertyChangedSignal"AbsoluteWindowSize",UpdateVisuals)
ad.AddSignal(af:GetPropertyChangedSignal"AbsoluteCanvasSize",UpdateVisuals)
ad.AddSignal(af:GetPropertyChangedSignal"CanvasPosition",UpdateVisuals)

UpdateVisuals()

return ak
end

return aa end function a.y()

local aa={}

local ab=a.load'd'
local ac=ab.New
local ad=ab.Tween

function aa.New(ae,af,ag)
local ah={
Title=af.Title or"Tag",
Icon=af.Icon,
Color=af.Color or Color3.fromHex"#0891b2",
Radius=af.Radius or 999,
Border=af.Border or false,

TagFrame=nil,
Height=26,
Padding=10,
TextSize=14,
IconSize=16,
}

local ai
if ah.Icon then
ai=ab.Image(ah.Icon,ah.Icon,0,af.Window,"Tag",false)

ai.Size=UDim2.new(0,ah.IconSize,0,ah.IconSize)
ai.ImageLabel.ImageColor3=typeof(ah.Color)=="Color3"
and ab.GetTextColorForHSB(ah.Color)
or typeof(ah.Color)=="string"
and(ab.GetTextColorForHSB(ab.GetThemeProperty(ah.Color,ab.Theme)))
end

local aj=ac("TextLabel",{
BackgroundTransparency=1,
AutomaticSize="XY",
TextSize=ah.TextSize,
FontFace=Font.new(ab.Font,Enum.FontWeight.SemiBold),
Text=ah.Title,
TextColor3=typeof(ah.Color)=="Color3"and ab.GetTextColorForHSB(ah.Color)or typeof(
ah.Color
)=="string"and(ab.GetTextColorForHSB(ab.GetThemeProperty(ah.Color,ab.Theme))),
})

local ak

if typeof(ah.Color)=="table"then
ak=ac"UIGradient"
for al,am in next,ah.Color do
ak[al]=am
end

aj.TextColor3=ab.GetTextColorForHSB(ab.GetAverageColor(ak))
if ai then
ai.ImageLabel.ImageColor3=ab.GetTextColorForHSB(ab.GetAverageColor(ak))
end
end

local al=ab.NewRoundFrame(ah.Radius,"Squircle",{
AutomaticSize="X",
Size=UDim2.new(0,0,0,ah.Height),
Parent=ag,
ImageColor3=typeof(ah.Color)=="Color3"and ah.Color
or typeof(ah.Color)=="table"and Color3.new(1,1,1)
or nil,
ThemeTag=typeof(ah.Color)=="string"and{
ImageColor3=ah.Color,
},
},{
ak,
ab.NewRoundFrame(ah.Radius+1,"SquircleGlass",{
Size=UDim2.new(1,1,1,1),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ThemeTag={
ImageColor3="White",
},
ImageTransparency=0.75,
}),
ac("Frame",{
Size=UDim2.new(0,0,1,0),
AutomaticSize="X",
Name="Content",
BackgroundTransparency=1,
},{
ai,
aj,
ac("UIPadding",{
PaddingLeft=UDim.new(0,ah.Padding),
PaddingRight=UDim.new(0,ah.Padding),
}),
ac("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
Padding=UDim.new(0,ah.Padding/1.5),
}),
}),
})

function ah.SetTitle(am,an)
ah.Title=an
aj.Text=an

return ah
end

function ah.SetColor(am,an)
ah.Color=an
if typeof(an)=="table"then
local ao=ab.GetAverageColor(an)
ad(aj,0.06,{TextColor3=ab.GetTextColorForHSB(ao)}):Play()
local ap=al:FindFirstChildOfClass"UIGradient"or ac("UIGradient",{Parent=al})
for aq,ar in next,an do
ap[aq]=ar
end
ad(al,0.06,{ImageColor3=Color3.new(1,1,1)}):Play()
else
if ak then
ak:Destroy()
end
ad(aj,0.06,{TextColor3=ab.GetTextColorForHSB(an)}):Play()
if ai then
ad(ai.ImageLabel,0.06,{ImageColor3=ab.GetTextColorForHSB(an)}):Play()
end
ad(al,0.06,{ImageColor3=an}):Play()
end

return ah
end

function ah.SetIcon(am,an)
ah.Icon=an

if an then
ai=ab.Image(an,an,0,af.Window,"Tag",false)

ai.Size=UDim2.new(0,ah.IconSize,0,ah.IconSize)
ai.Parent=al

if typeof(ah.Color)=="Color3"then
ai.ImageLabel.ImageColor3=ab.GetTextColorForHSB(ah.Color)
elseif typeof(ah.Color)=="table"then
ai.ImageLabel.ImageColor3=ab.GetTextColorForHSB(ab.GetAverageColor(ak))
end
else
if ai then
ai:Destroy()
ai=nil
end
end
return ah
end

function ah.Destroy(am)
al:Destroy()
return ah
end

ab:OnThemeChange(function(am,an)
aj.TextColor3=ab.GetTextColorForHSB(ab.GetThemeProperty(ah.Color,ab.Theme))
ai.ImageLabel.ImageColor3=
ab.GetTextColorForHSB(ab.GetThemeProperty(ah.Color,ab.Theme))
end)

return ah
end

return aa end function a.z()

local aa=(cloneref or clonereference or function(aa)return aa end)


local ab=aa(game:GetService"RunService")
local ac=aa(game:GetService"HttpService")

local ad

local ae
ae={
Folder=nil,
Path=nil,
Configs={},
Parser={
Colorpicker={
Save=function(af)
return{
__type=af.__type,
value=af.Default:ToHex(),
transparency=af.Transparency or nil,
}
end,
Load=function(af,ag)
if af and af.Update then
af:Update(Color3.fromHex(ag.value),ag.transparency or nil)
end
end
},
Dropdown={
Save=function(af)
return{
__type=af.__type,
value=af.Value,
}
end,
Load=function(af,ag)
if af and af.Select then
af:Select(ag.value)
end
end
},
Input={
Save=function(af)
return{
__type=af.__type,
value=af.Value,
}
end,
Load=function(af,ag)
if af and af.Set then
af:Set(ag.value)
end
end
},
Keybind={
Save=function(af)
return{
__type=af.__type,
value=af.Value,
}
end,
Load=function(af,ag)
if af and af.Set then
af:Set(ag.value)
end
end
},
Slider={
Save=function(af)
return{
__type=af.__type,
value=af.Value.Default,
}
end,
Load=function(af,ag)
if af and af.Set then
af:Set(tonumber(ag.value))
end
end
},
Performance={
Save=function(af)
return{
__type=af.__type,
value={ShowFPS=af.ShowFPS,ShowPing=af.ShowPing,ShowMemory=af.ShowMemory,ShowGraph=af.ShowGraph,UpdateRate=af.UpdateRate,HistorySeconds=af.HistorySeconds},
}
end,
Load=function(af,ag)
if af and af.Set then
af:Set(ag.value)
end
end
},
Toggle={
Save=function(af)
return{
__type=af.__type,
value=af.Value,
}
end,
Load=function(af,ag)
if af and af.Set then
af:Set(ag.value)
end
end
},
}
}

function ae.Init(af,ag)
if not ag.Folder then
warn"[ WindUI.ConfigManager ] Window.Folder is not specified."
return false
end
if ab:IsStudio()or not writefile then
warn"[ WindUI.ConfigManager ] The config system doesn't work in the studio."
return false
end

ad=ag
ae.Folder=ad.Folder
ae.Path="GaleUI/"..tostring(ae.Folder).."/config/"

if not isfolder(ae.Path)then
makefolder(ae.Path)
end

local ah=ae:AllConfigs()

for ai,aj in next,ah do
if isfile and readfile and isfile(aj..".json")then
ae.Configs[aj]=readfile(aj..".json")
end
end

return ae
end

function ae.SetPath(af,ag)
if not ag then
warn"[ WindUI.ConfigManager ] Custom path is not specified."
return false
end

ae.Path=ag
if not ag:match"/$"then
ae.Path=ag.."/"
end

if not isfolder(ae.Path)then
makefolder(ae.Path)
end

return true
end

function ae.CreateConfig(af,ag,ah)
local ai={
Path=ae.Path..ag..".json",
Elements={},
CustomData={},
AutoLoad=ah or false,
Version=1.2,
}

if not ag then
return false,"No config file is selected"
end

function ai.SetAsCurrent(aj)
ad:SetCurrentConfig(ai)
end

function ai.Register(aj,ak,al)
ai.Elements[ak]=al
end

function ai.Set(aj,ak,al)
ai.CustomData[ak]=al
end

function ai.Get(aj,ak)
return ai.CustomData[ak]
end

function ai.SetAutoLoad(aj,ak)
ai.AutoLoad=ak
end

function ai.Save(aj)
if ad.PendingFlags then
for ak,al in next,ad.PendingFlags do
ai:Register(ak,al)
end
end

local ak={
__version=ai.Version,
__elements={},
__autoload=ai.AutoLoad,
__custom=ai.CustomData
}

for al,am in next,ai.Elements do
if ae.Parser[am.__type]then
ak.__elements[tostring(al)]=ae.Parser[am.__type].Save(am)
end
end

local al=ac:JSONEncode(ak)
if writefile then
writefile(ai.Path,al)
end

return ak
end

function ai.Load(aj)
if isfile and not isfile(ai.Path)then
return false,"Config file does not exist"
end

local ak,al=pcall(function()
local ak=readfile or function()
warn"[ WindUI.ConfigManager ] The config system doesn't work in the studio."
return nil
end
return ac:JSONDecode(ak(ai.Path))
end)

if not ak then
return false,"Failed to parse config file"
end

if not al.__version then
local am={
__version=ai.Version,
__elements=al,
__custom={}
}
al=am
end

if ad.PendingFlags then
for am,an in next,ad.PendingFlags do
ai:Register(am,an)
end
end

for am,an in next,(al.__elements or{})do
if ai.Elements[am]and ae.Parser[an.__type]then
task.spawn(function()
ae.Parser[an.__type].Load(ai.Elements[am],an)
end)
end
end

ai.CustomData=al.__custom or{}

return ai.CustomData
end

function ai.Delete(aj)
if not delfile then
return false,"delfile function is not available"
end

if not isfile(ai.Path)then
return false,"Config file does not exist"
end

local ak,al=pcall(function()
delfile(ai.Path)
end)

if not ak then
return false,"Failed to delete config file: "..tostring(al)
end

ae.Configs[ag]=nil

if ad.CurrentConfig==ai then
ad.CurrentConfig=nil
end

return true,"Config deleted successfully"
end

function ai.GetData(aj)
return{
elements=ai.Elements,
custom=ai.CustomData,
autoload=ai.AutoLoad
}
end


if isfile(ai.Path)then
local aj,ak=pcall(function()
return ac:JSONDecode(readfile(ai.Path))
end)

if aj and ak and ak.__autoload then
ai.AutoLoad=true

task.spawn(function()
task.wait(0.5)
local al,am=pcall(function()
return ai:Load()
end)
if al then
if ad.Debug then print("[ WindUI.ConfigManager ] AutoLoaded config: "..ag)end
else
warn("[ WindUI.ConfigManager ] Failed to AutoLoad config: "..ag.." - "..tostring(am))
end
end)
end
end


ai:SetAsCurrent()
ae.Configs[ag]=ai
return ai
end

function ae.Config(af,ag,ah)
return ae:CreateConfig(ag,ah)
end

function ae.GetAutoLoadConfigs(af)
local ag={}

for ah,ai in pairs(ae.Configs)do
if ai.AutoLoad then
table.insert(ag,ah)
end
end

return ag
end

function ae.DeleteConfig(af,ag)
if not delfile then
return false,"delfile function is not available"
end

local ah=ae.Path..ag..".json"

if not isfile(ah)then
return false,"Config file does not exist"
end

local ai,aj=pcall(function()
delfile(ah)
end)

if not ai then
return false,"Failed to delete config file: "..tostring(aj)
end

ae.Configs[ag]=nil

if ad.CurrentConfig and ad.CurrentConfig.Path==ah then
ad.CurrentConfig=nil
end

return true,"Config deleted successfully"
end

function ae.AllConfigs(af)
if not listfiles then return{}end

local ag={}
if not isfolder(ae.Path)then
makefolder(ae.Path)
return ag
end

for ah,ai in next,listfiles(ae.Path)do
local aj=ai:match"([^\\/]+)%.json$"
if aj then
table.insert(ag,aj)
end
end

return ag
end

function ae.GetConfig(af,ag)
return ae.Configs[ag]
end

return ae end function a.A()
local aa={}

local ab=a.load'd'
local ac=ab.New
local ad=ab.Tween


local ae=(cloneref or clonereference or function(ae)return ae end)


ae(game:GetService"UserInputService")


function aa.New(af)
local ag={
Button=nil
}

local ah













local ai=ac("TextLabel",{
Text=af.Title,
TextSize=17,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
AutomaticSize="XY",
})

local aj=ac("Frame",{
Size=UDim2.new(0,36,0,36),
BackgroundTransparency=1,
Name="Drag",
},{
ac("ImageLabel",{
Image=ab.Icon"move"[1],
ImageRectOffset=ab.Icon"move"[2].ImageRectPosition,
ImageRectSize=ab.Icon"move"[2].ImageRectSize,
Size=UDim2.new(0,18,0,18),
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=.3,
})
})
local ak=ac("Frame",{
Size=UDim2.new(0,1,1,0),
Position=UDim2.new(0,36,0.5,0),
AnchorPoint=Vector2.new(0,0.5),
BackgroundColor3=Color3.new(1,1,1),
BackgroundTransparency=.9,
})

local al=ac("Frame",{
Size=UDim2.new(0,0,0,0),
Position=UDim2.new(0.5,0,0,28),
AnchorPoint=Vector2.new(0.5,0.5),
Parent=af.Parent,
BackgroundTransparency=1,
Active=true,
Visible=false,
})


local am=ac("UIScale",{
Scale=1,
})

local an=ac("Frame",{
Size=UDim2.new(0,0,0,44),
AutomaticSize="X",
Parent=al,
Active=false,
BackgroundTransparency=.25,
ZIndex=99,
BackgroundColor3=Color3.new(0,0,0),
},{
am,
ac("UICorner",{
CornerRadius=UDim.new(1,0)
}),
ac("UIStroke",{
Thickness=1,
ApplyStrokeMode="Border",
Color=Color3.new(1,1,1),
Transparency=0,
},{
ac("UIGradient",{
Color=ColorSequence.new(Color3.fromHex"40c9ff",Color3.fromHex"0891b2")
})
}),
aj,
ak,

ac("UIListLayout",{
Padding=UDim.new(0,4),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),

ac("TextButton",{
AutomaticSize="XY",
Active=true,
BackgroundTransparency=1,
Size=UDim2.new(0,0,0,36),

BackgroundColor3=Color3.new(1,1,1),
},{
ac("UICorner",{
CornerRadius=UDim.new(1,-4)
}),
ah,
ac("UIListLayout",{
Padding=UDim.new(0,af.UIPadding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ai,
ac("UIPadding",{
PaddingLeft=UDim.new(0,11),
PaddingRight=UDim.new(0,11),
}),
}),
ac("UIPadding",{
PaddingLeft=UDim.new(0,4),
PaddingRight=UDim.new(0,4),
})
})

ag.Button=an



function ag.SetIcon(ao,ap)
if ah then
ah:Destroy()
end
if ap then
ah=ab.Image(
ap,
af.Title,
0,
af.Folder,
"OpenButton",
true,
af.IconThemed
)
ah.Size=UDim2.new(0,22,0,22)
ah.LayoutOrder=-1
ah.Parent=ag.Button.TextButton
end
end

if af.Icon then
ag:SetIcon(af.Icon)
end



ab.AddSignal(an:GetPropertyChangedSignal"AbsoluteSize",function()
al.Size=UDim2.new(
0,an.AbsoluteSize.X,
0,an.AbsoluteSize.Y
)
end)

ab.AddSignal(an.TextButton.MouseEnter,function()
ad(an.TextButton,.1,{BackgroundTransparency=.93}):Play()
end)
ab.AddSignal(an.TextButton.MouseLeave,function()
ad(an.TextButton,.1,{BackgroundTransparency=1}):Play()
end)

local ao=ab.Drag(al)


function ag.Visible(ap,aq)
al.Visible=aq
end

function ag.SetScale(ap,aq)
am.Scale=aq
end

function ag.Edit(ap,aq)
local ar={
Title=aq.Title,
Icon=aq.Icon,
Enabled=aq.Enabled,
Position=aq.Position,
OnlyIcon=aq.OnlyIcon or false,
Draggable=aq.Draggable or nil,
OnlyMobile=aq.OnlyMobile,
CornerRadius=aq.CornerRadius or UDim.new(1,0),
StrokeThickness=aq.StrokeThickness or 2,
Scale=aq.Scale or 1,
Color=aq.Color
or ColorSequence.new(Color3.fromHex"40c9ff",Color3.fromHex"0891b2"),
}



if ar.Enabled==false then
af.IsOpenButtonEnabled=false
end

if ar.OnlyMobile~=false then
ar.OnlyMobile=true
else
af.IsPC=false
end


if ar.Draggable==false and aj and ak then
aj.Visible=ar.Draggable
ak.Visible=ar.Draggable

if ao then
ao:Set(ar.Draggable)
end
end

if ar.Position and al then
al.Position=ar.Position
end

if ar.OnlyIcon==true and ai then
ai.Visible=false
an.TextButton.UIPadding.PaddingLeft=UDim.new(0,7)
an.TextButton.UIPadding.PaddingRight=UDim.new(0,7)
elseif ar.OnlyIcon==false then
ai.Visible=true
an.TextButton.UIPadding.PaddingLeft=UDim.new(0,11)
an.TextButton.UIPadding.PaddingRight=UDim.new(0,11)
end





if ai then
if ar.Title then
ai.Text=ar.Title
ab:ChangeTranslationKey(ai,ar.Title)
elseif ar.Title==nil then

end
end

if ar.Icon then
ag:SetIcon(ar.Icon)
end

an.UIStroke.UIGradient.Color=ar.Color
if Glow then
Glow.UIGradient.Color=ar.Color
end

an.UICorner.CornerRadius=ar.CornerRadius
an.TextButton.UICorner.CornerRadius=UDim.new(ar.CornerRadius.Scale,ar.CornerRadius.Offset-4)
an.UIStroke.Thickness=ar.StrokeThickness

ag:SetScale(ar.Scale)
end

return ag
end



return aa end function a.B()
local aa={}

local ab=a.load'd'
local ac=ab.New
local ad=ab.Tween


function aa.New(ae,af,ag,ah,ai,aj)
local ak={
Container=nil,
TooltipSize=16,

TooltipArrowSizeX=ai=="Small"and 16 or 24,
TooltipArrowSizeY=ai=="Small"and 6 or 9,

PaddingX=ai=="Small"and 12 or 14,
PaddingY=ai=="Small"and 7 or 9,

Radius=999,

TitleFrame=nil,
}

ah=ah or""
aj=aj~=false

local al=ac("TextLabel",{
AutomaticSize="XY",
TextWrapped=aj,
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
Text=ae,
TextSize=ai=="Small"and 15 or 17,
TextTransparency=1,
ThemeTag={
TextColor3="Tooltip"..ah.."Text",
}
})

ak.TitleFrame=al

local am=ac("UIScale",{
Scale=.9
})

local an=ac("Frame",{
AnchorPoint=Vector2.new(0.5,0),
AutomaticSize="XY",
BackgroundTransparency=1,
Parent=af,

Visible=false
},{
ac("UISizeConstraint",{
MaxSize=Vector2.new(400,math.huge)
}),
ac("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
LayoutOrder=99,
Visible=ag,
Name="Arrow",
},{
ac("ImageLabel",{
Size=UDim2.new(0,ak.TooltipArrowSizeX,0,ak.TooltipArrowSizeY),
BackgroundTransparency=1,

Image="rbxassetid://105854070513330",
ThemeTag={
ImageColor3="Tooltip"..ah,
},
},{










}),
}),
ab.NewRoundFrame(ak.Radius,"Squircle",{
AutomaticSize="XY",
ThemeTag={
ImageColor3="Tooltip"..ah,
},
ImageTransparency=1,
Name="Background",
},{



ac("Frame",{



AutomaticSize="XY",
BackgroundTransparency=1,
},{
ac("UICorner",{
CornerRadius=UDim.new(0,16),
}),
ac("UIListLayout",{
Padding=UDim.new(0,12),
FillDirection="Horizontal",
VerticalAlignment="Center"
}),

al,
ac("UIPadding",{
PaddingTop=UDim.new(0,ak.PaddingY),
PaddingLeft=UDim.new(0,ak.PaddingX),
PaddingRight=UDim.new(0,ak.PaddingX),
PaddingBottom=UDim.new(0,ak.PaddingY),
}),
})
}),
am,
ac("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
VerticalAlignment="Center",
HorizontalAlignment="Center",
}),
})
ak.Container=an

function ak.Open(ao)
an.Visible=true


ad(an.Background,.2,{ImageTransparency=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(an.Arrow.ImageLabel,.2,{ImageTransparency=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(al,.2,{TextTransparency=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(am,.22,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end

function ak.Close(ao,ap)

ad(an.Background,.3,{ImageTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(an.Arrow.ImageLabel,.2,{ImageTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(al,.3,{TextTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(am,.35,{Scale=.9},Enum.EasingStyle.Quint,Enum.EasingDirection.In):Play()

ap=ap~=false
if ap then
task.wait(.35)

an.Visible=false
an:Destroy()
end
end

return ak
end



return aa end function a.C()
game:GetService"ReplicatedStorage"
local aa=a.load'd'
local ab=aa.New
local ac=aa.NewRoundFrame
local ad=aa.Tween

local ae=(cloneref or clonereference or function(ae)
return ae
end)

ae(game:GetService"UserInputService")

local af=a.load'y'

local function Color3ToHSB(ag)
local ah,ai,aj=ag.R,ag.G,ag.B
local ak=math.max(ah,ai,aj)
local al=math.min(ah,ai,aj)
local am=ak-al

local an=0
if am~=0 then
if ak==ah then
an=(ai-aj)/am%6
elseif ak==ai then
an=(aj-ah)/am+2
else
an=(ah-ai)/am+4
end
an=an*60
else
an=0
end

local ao=(ak==0)and 0 or(am/ak)
local ap=ak

return{
h=math.floor(an+0.5),
s=ao,
b=ap,
}
end

local function GetPerceivedBrightness(ag)
local ah=ag.R
local ai=ag.G
local aj=ag.B
return 0.299*ah+0.587*ai+0.114*aj
end

local function GetTextColorForHSB(ag)
local ah=Color3ToHSB(ag)local
ai, aj, ak=ah.h, ah.s, ah.b
if GetPerceivedBrightness(ag)>0.5 then
return Color3.fromHSV(ai/360,0,0.05)
else
return Color3.fromHSV(ai/360,0,0.98)
end
end

return function(ag)
local ah={
Title=ag.Title,
Desc=ag.Desc or nil,
Hover=ag.Hover,
Thumbnail=ag.Thumbnail,
ThumbnailSize=ag.ThumbnailSize or 80,
Image=ag.Image,
IconThemed=ag.IconThemed or false,
ImageSize=ag.ImageSize or 30,
Color=ag.Color,
Scalable=ag.Scalable,
Parent=ag.Parent,
Justify=ag.Justify or"Between",
UIPadding=ag.Window.ElementConfig.UIPadding,
UICorner=ag.Window.ElementConfig.UICorner,
Size=ag.Size or"Default",
Tags=ag.Tags or{},
UIElements={},

Index=ag.Index,
}

local ai=ah.Size=="Small"and-4 or ah.Size=="Large"and 4 or 0
local aj=ah.Size=="Small"and-4 or ah.Size=="Large"and 4 or 0

local ak=ah.ImageSize
local al=ah.ThumbnailSize
local am=true


local an=0

local ao
local ap
if ah.Thumbnail then
ao=aa.Image(
ah.Thumbnail,
ah.Title,
ag.Window.NewElements and ah.UICorner-11 or(ah.UICorner-4),
ag.Window.Folder,
"Thumbnail",
false,
ah.IconThemed
)
ao.Size=UDim2.new(1,0,0,al)
end
if ah.Image then
ap=aa.Image(
ah.Image,
ah.Title,
ag.Window.NewElements and ah.UICorner-11 or(ah.UICorner-4),
ag.Window.Folder,
"Image",
ah.IconThemed,
not ah.Color and true or false,
"ElementIcon"
)

if typeof(ah.Color)=="string"and not string.find(ah.Image,"rbxthumb")then
ap.ImageLabel.ImageColor3=GetTextColorForHSB(Color3.fromHex(aa.Colors[ah.Color]))
elseif typeof(ah.Color)=="Color3"and not string.find(ah.Image,"rbxthumb")then
ap.ImageLabel.ImageColor3=GetTextColorForHSB(ah.Color)
end

ap.Size=UDim2.new(0,ak,0,ak)

an=ak
end

local function CreateText(aq,ar)
local as=typeof(ah.Color)=="string"
and GetTextColorForHSB(Color3.fromHex(aa.Colors[ah.Color]))
or typeof(ah.Color)=="Color3"and GetTextColorForHSB(ah.Color)

return ab("TextLabel",{
BackgroundTransparency=1,
Text=aq or"",
TextSize=ar=="Desc"and 15 or 17,
TextXAlignment="Left",
ThemeTag={
TextColor3=not ah.Color and("Element"..ar)or nil,
},
TextColor3=ah.Color and as or nil,
TextTransparency=ar=="Desc"and 0.3 or 0,
TextWrapped=true,
Size=UDim2.new(ah.Justify=="Between"and 1 or 0,0,0,0),
AutomaticSize=ah.Justify=="Between"and"Y"or"XY",
FontFace=Font.new(aa.Font,ar=="Desc"and Enum.FontWeight.Medium or Enum.FontWeight.SemiBold),
})
end

local aq=CreateText(ah.Title,"Title")
local ar=CreateText(ah.Desc,"Desc")
if not ah.Title or ah.Title==""then
ar.Visible=false
end
if not ah.Desc or ah.Desc==""then
ar.Visible=false
end

ah.UIElements.Title=aq
ah.UIElements.Desc=ar

ah.UIElements.Container=ab("Frame",{
Size=UDim2.new(1,0,1,0),
AutomaticSize="Y",
BackgroundTransparency=1,
},{
ab("UIListLayout",{
Padding=UDim.new(0,ah.UIPadding),
FillDirection="Vertical",
VerticalAlignment="Center",
HorizontalAlignment=ah.Justify=="Between"and"Left"or"Center",
}),
ao,
ab("Frame",{
Size=UDim2.new(
ah.Justify=="Between"and 1 or 0,
ah.Justify=="Between"and-ag.TextOffset or 0,
0,
0
),
AutomaticSize=ah.Justify=="Between"and"Y"or"XY",
BackgroundTransparency=1,
Name="TitleFrame",
},{
ab("UIListLayout",{
Padding=UDim.new(0,ah.UIPadding),
FillDirection="Horizontal",
VerticalAlignment=ag.Window.NewElements and(ah.Justify=="Between"and"Top"or"Center")
or"Center",
HorizontalAlignment=ah.Justify~="Between"and ah.Justify or"Center",
}),
ap,
ab("Frame",{
BackgroundTransparency=1,
AutomaticSize=ah.Justify=="Between"and"Y"or"XY",
Size=UDim2.new(
ah.Justify=="Between"and 1 or 0,
ah.Justify=="Between"and(ap and-an-ah.UIPadding or-an)
or 0,
1,
0
),
Name="TitleFrame",
},{
ab("UIPadding",{
PaddingTop=UDim.new(0,(ag.Window.NewElements and ah.UIPadding/2 or 0)+aj),
PaddingLeft=UDim.new(0,(ag.Window.NewElements and ah.UIPadding/2 or 0)+ai),
PaddingRight=UDim.new(
0,
(ag.Window.NewElements and ah.UIPadding/2 or 0)+ai
),
PaddingBottom=UDim.new(
0,
(ag.Window.NewElements and ah.UIPadding/2 or 0)+aj
),
}),
ab("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Vertical",
VerticalAlignment="Center",
HorizontalAlignment="Left",
}),
ab("ScrollingFrame",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
LayoutOrder=-99,
BackgroundTransparency=1,
ScrollingDirection="X",
CanvasSize=UDim2.new(0,0,0,0),
ScrollBarThickness=0,
Visible=false,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Left",
Padding=UDim.new(0,ag.Window.UIPadding/2),
}),
}),
ab("Frame",{
Name="Space",
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
Visible=false,
}),
aq,
ar,
}),
}),
})

for as,at in next,ag.Tags or{}do
if not ah.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.Visible then
ah.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.Visible=true
ah.UIElements.Container.TitleFrame.TitleFrame.Space.Visible=true
end
af:New(at,ah.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame)
end

aa.AddSignal(
ah.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.UIListLayout:GetPropertyChangedSignal
"AbsoluteContentSize"
,
function()
ah.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.Size=UDim2.new(
1,
0,
0,
ah.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.UIListLayout.AbsoluteContentSize.Y
/ag.ParentConfig.UIScale
)
end
)





local as=aa.Image("lock","lock",0,ag.Window.Folder,"Lock",false)
as.Size=UDim2.new(0,20,0,20)
as.ImageLabel.ImageColor3=Color3.new(1,1,1)
as.ImageLabel.ImageTransparency=0.4

local at=ab("TextLabel",{
Text="Locked",
TextSize=18,
FontFace=Font.new(aa.Font,Enum.FontWeight.Medium),
AutomaticSize="XY",
BackgroundTransparency=1,
TextColor3=Color3.new(1,1,1),
TextTransparency=0.05,
})

local au=ab("Frame",{
Size=UDim2.new(1,ah.UIPadding*2,1,ah.UIPadding*2),
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ZIndex=9999999,
})

local av,aw=ac(ah.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.25,
ImageColor3=Color3.new(0,0,0),
Visible=false,
Active=false,
Parent=au,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
as,
at,
},nil,true)local

ax=ac(ah.UICorner,"Squircle-Outline",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
Active=false,
ThemeTag={
ImageColor3="Text",
},
Parent=au,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
},nil,true)

local ay,az=ac(ah.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
Active=false,
ThemeTag={
ImageColor3="Text",
},
Parent=au,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
},nil,true)local

aA=ac(ah.UICorner,"Squircle-Outline",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
Visible=false,
Active=false,
ThemeTag={
ImageColor3="Text",
},
Parent=au,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
ab("UIGradient",{
Name="HoverGradient",
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.new(1,1,1)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.25,0.9),
NumberSequenceKeypoint.new(0.5,0.3),
NumberSequenceKeypoint.new(0.75,0.9),
NumberSequenceKeypoint.new(1,1),
},
}),
},nil,true)

local aB,b=ac(ah.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
Active=false,
ThemeTag={
ImageColor3="Text",
},
Parent=au,
},{
ab("UIGradient",{
Name="HoverGradient",
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.new(1,1,1)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.25,0.9),
NumberSequenceKeypoint.new(0.5,0.3),
NumberSequenceKeypoint.new(0.75,0.9),
NumberSequenceKeypoint.new(1,1),
},
}),
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
},nil,true)

local d,f=ac(ah.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
ImageTransparency=ah.Color and 0.05 or(not ag.Window.NewElements and 0.93 or nil),



Parent=ag.Parent,
ThemeTag={
ImageColor3=not ah.Color and(ag.Window.NewElements and"ElementBackground"or"Text")or nil,
ImageTransparency=not ah.Color
and(ag.Window.NewElements and"ElementBackgroundTransparency"or nil)
or nil,
},
ImageColor3=ah.Color and(typeof(ah.Color)=="string"and Color3.fromHex(
aa.Colors[ah.Color]
)or typeof(ah.Color)=="Color3"and ah.Color)or nil,
},{
ac(ah.UICorner,"SquircleOutline",{Name="GlassOutline",Size=UDim2.new(1,ah.UIPadding*2,1,ah.UIPadding*2),Position=UDim2.fromOffset(-ah.UIPadding,-ah.UIPadding),ThemeTag={ImageColor3="Text",ImageTransparency="ElementBorderTransparency"}}),
ah.UIElements.Container,
au,
ab("UIPadding",{
PaddingTop=UDim.new(0,ah.UIPadding),
PaddingLeft=UDim.new(0,ah.UIPadding),
PaddingRight=UDim.new(0,ah.UIPadding),
PaddingBottom=UDim.new(0,ah.UIPadding),
}),
},true,true)

ah.UIElements.Main=d
ah.UIElements.Locked=av
if ag.Scalable then
local sc=Instance.new"UIScale"
sc.Parent=d
local over,down=false,false
local function Go()
ad(sc,down and 0.08 or 0.2,{Scale=down and 0.965 or over and 1.015 or 1},Enum.EasingStyle.Quad,Enum.EasingDirection.Out):Play()
end
local function IsPress(i)return i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch end
aa.AddSignal(d.MouseEnter,function()over=true Go()end)
aa.AddSignal(d.MouseLeave,function()over=false down=false Go()end)
aa.AddSignal(d.InputBegan,function(i)if IsPress(i)then down=true Go()end end)
aa.AddSignal(d.InputEnded,function(i)if IsPress(i)then down=false Go()end end)
end

if ah.Hover then
aa.AddSignal(d.MouseEnter,function()
if am then

ad(aB,0.12,{ImageTransparency=0.9}):Play()
ad(aA,0.12,{ImageTransparency=0.8}):Play()
aa.AddSignal(d.MouseMoved,function(g,h)
aB.HoverGradient.Offset=
Vector2.new(((g-d.AbsolutePosition.X)/d.AbsoluteSize.X)-0.5,0)
aA.HoverGradient.Offset=
Vector2.new(((g-d.AbsolutePosition.X)/d.AbsoluteSize.X)-0.5,0)
end)
end
end)
aa.AddSignal(d.InputEnded,function()
if am then

ad(aB,0.12,{ImageTransparency=1}):Play()
ad(aA,0.12,{ImageTransparency=1}):Play()
end
end)
end

function ah.SetTitle(g,h)
ah.Title=h
aq.Text=h
end

function ah.SetDesc(g,h)
ah.Desc=h
ar.Text=h or""
if not h then
ar.Visible=false
elseif not ar.Visible then
ar.Visible=true
end
end

function ah.Colorize(g,h,i)
if ah.Color then
h[i]=typeof(ah.Color)=="string"
and GetTextColorForHSB(Color3.fromHex(aa.Colors[ah.Color]))
or typeof(ah.Color)=="Color3"and GetTextColorForHSB(ah.Color)
or nil
end
end

if ag.ElementTable then
aa.AddSignal(aq:GetPropertyChangedSignal"Text",function()
if ah.Title~=aq.Text then
ah:SetTitle(aq.Text)
ag.ElementTable.Title=aq.Text
end
end)
aa.AddSignal(ar:GetPropertyChangedSignal"Text",function()
if ah.Desc~=ar.Text then
ah:SetDesc(ar.Text)
ag.ElementTable.Desc=ar.Text
end
end)
end





function ah.SetThumbnail(g,h,i)
ah.Thumbnail=h
if i then
ah.ThumbnailSize=i
al=i
end

if ao then
if h then
ao:Destroy()
ao=aa.Image(
h,
ah.Title,
ah.UICorner-3,
ag.Window.Folder,
"Thumbnail",
false,
ah.IconThemed
)
if ao then
ao.Size=UDim2.new(1,0,0,al)
ao.Parent=ah.UIElements.Container
local l=ah.UIElements.Container:FindFirstChild"UIListLayout"
if l then
ao.LayoutOrder=-1
end
end
else
ao.Visible=false
end
else
if h then
ao=aa.Image(
h,
ah.Title,
ah.UICorner-3,
ag.Window.Folder,
"Thumbnail",
false,
ah.IconThemed
)
if ao then
ao.Size=UDim2.new(1,0,0,al)
ao.Parent=ah.UIElements.Container
local l=ah.UIElements.Container:FindFirstChild"UIListLayout"
if l then
ao.LayoutOrder=-1
end
end
end
end
end

function ah.SetImage(g,h,i)
ah.Image=h
if i then
ah.ImageSize=i
ak=i
end

if h then
local l=ap and ap.Parent or ah.UIElements.Container.TitleFrame
if ap then
ap:Destroy()
end

ap=aa.Image(
h,
h,
ah.UICorner-3,
ag.Window.Folder,
"Image",
not ah.Color and true or false
)
if ap then
if typeof(ah.Color)=="string"and not string.find(ah.Image,"rbxthumb")then
ap.ImageLabel.ImageColor3=
GetTextColorForHSB(Color3.fromHex(aa.Colors[ah.Color]))
elseif typeof(ah.Color)=="Color3"and not string.find(ah.Image,"rbxthumb")then
ap.ImageLabel.ImageColor3=GetTextColorForHSB(ah.Color)
end

ap.Visible=true
ap.Parent=l
ap.LayoutOrder=-99

ap.Size=UDim2.new(0,ak,0,ak)
an=ah.ImageSize+ah.UIPadding
end
else
if ap then
ap.Visible=true
end
an=0
end

ah.UIElements.Container.TitleFrame.TitleFrame.Size=UDim2.new(1,-an,1,0)
end

function ah.Destroy(g)
d:Destroy()
end

function ah.Lock(g,h)
am=false
av.Active=true
av.Visible=true
at.Text=h or"Locked"
end

function ah.Unlock(g)
am=true
av.Active=false
av.Visible=false
end

function ah.Highlight(g)
local h=ab("UIGradient",{
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.new(1,1,1)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.1,0.9),
NumberSequenceKeypoint.new(0.5,0.3),
NumberSequenceKeypoint.new(0.9,0.9),
NumberSequenceKeypoint.new(1,1),
},
Rotation=0,
Offset=Vector2.new(-1,0),
Parent=ax,
})

local i=ab("UIGradient",{
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.new(1,1,1)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.15,0.8),
NumberSequenceKeypoint.new(0.5,0.1),
NumberSequenceKeypoint.new(0.85,0.8),
NumberSequenceKeypoint.new(1,1),
},
Rotation=0,
Offset=Vector2.new(-1,0),
Parent=ay,
})

ax.ImageTransparency=0.65
ay.ImageTransparency=0.88

ad(h,0.75,{
Offset=Vector2.new(1,0),
}):Play()

ad(i,0.75,{
Offset=Vector2.new(1,0),
}):Play()

task.spawn(function()
task.wait(0.75)
ax.ImageTransparency=1
ay.ImageTransparency=1
h:Destroy()
i:Destroy()
end)
end

function ah.UpdateShape(g)
if ag.Window.NewElements then
local h=aa:GetElementPosition(
g.Elements,
ah.Index,
ag.ParentConfig.ParentTable.__type=="HStack"or ag.ParentConfig.ParentTable.__type=="Group"
)

if h and d then
f:SetType(h)
aw:SetType(h)
az:SetType(h)

b:SetType(h)

end
end
end





return ah
end end function a.D()

local aa=a.load'd'
local ab=aa.New

local ac={}

local ad=a.load'm'.New

function ac.New(ae,af)
af.Hover=false
af.TextOffset=0
af.ParentConfig=af
af.IsButtons=af.Buttons and#af.Buttons>0 and true or false

local ag={
__type="Paragraph",
Title=af.Title or"Paragraph",
Desc=af.Desc or nil,

Locked=af.Locked or false,
}
local ah=a.load'C'(af)

ag.ParagraphFrame=ah
if af.Buttons and#af.Buttons>0 then
local ai=ab("Frame",{
Size=UDim2.new(1,0,0,38),
BackgroundTransparency=1,
AutomaticSize="Y",
Parent=ah.UIElements.Container,
},{
ab("UIListLayout",{
Padding=UDim.new(0,10),
FillDirection="Vertical",
}),
})

for aj,ak in next,af.Buttons do
local al=ad(
ak.Title,
ak.Icon,
ak.Callback,
ak.Variant or"White",
ai,
nil,
nil,
af.Window.NewElements and 999 or 10
)
al.Size=UDim2.new(1,0,0,38)

end
end

return ag.__type,ag
end

return ac end function a.E()

local aa=a.load'd'local ab=
aa.New

local ac={}

function ac.New(ad,ae)
local af={
__type="Button",
Title=ae.Title or"Button",
Desc=ae.Desc or nil,
Icon=ae.Icon or"mouse-pointer-click",
IconThemed=ae.IconThemed or false,
IconColor=ae.IconColor or nil,
Color=ae.Color,
Justify=ae.Justify or"Between",
IconAlign=ae.IconAlign or"Right",
Locked=ae.Locked or false,
LockedTitle=ae.LockedTitle,
Callback=ae.Callback or function()end,
UIElements={},
}

local ag=true

af.ButtonFrame=a.load'C'{
Title=af.Title,
Desc=af.Desc,
Parent=ae.Parent,




Window=ae.Window,
Color=af.Color,
Justify=af.Justify,
TextOffset=20,
Hover=true,
Scalable=true,
Tab=ae.Tab,
Index=ae.Index,
ElementTable=af,
ParentConfig=ae,
Size=ae.Size,
Tags=ae.Tags,
}














af.UIElements.ButtonIcon=aa.Image(
af.Icon,
af.Icon,
0,
ae.Window.Folder,
"Button",
not(af.Color or af.IconColor)and true or nil,
af.IconThemed
)

if af.IconColor then
af.UIElements.ButtonIcon.ImageLabel.ImageColor3=af.IconColor
end

af.UIElements.ButtonIcon.Size=UDim2.new(0,20,0,20)
af.UIElements.ButtonIcon.Parent=af.Justify=="Between"and af.ButtonFrame.UIElements.Main
or af.ButtonFrame.UIElements.Container.TitleFrame
af.UIElements.ButtonIcon.LayoutOrder=af.IconAlign=="Left"and-99999 or 99999
af.UIElements.ButtonIcon.AnchorPoint=Vector2.new(1,0.5)
af.UIElements.ButtonIcon.Position=UDim2.new(1,0,0.5,0)

af.ButtonFrame:Colorize(af.UIElements.ButtonIcon.ImageLabel,"ImageColor3")

function af.Lock(ah)
af.Locked=true
ag=false
return af.ButtonFrame:Lock(af.LockedTitle)
end
function af.Unlock(ah)
af.Locked=false
ag=true
return af.ButtonFrame:Unlock()
end

if af.Locked then
af:Lock()
end

aa.AddSignal(af.ButtonFrame.UIElements.Main.MouseButton1Click,function()
if ag then
task.spawn(function()
aa.SafeCallback(af.Callback)
end)
end
end)
return af.__type,af
end

return ac end function a.F()

local aa={}

local ab=a.load'd'
local ac=ab.New
local ad=ab.Tween

local ae=game:GetService"UserInputService"

function aa.New(af,ag,ah,ai,aj,ak,al)
local am={
GlassSpritesheet={
Id="rbxassetid://77297718671545",
MirroredId="rbxassetid://92258969882244",
Size=Vector2.new(102,128),
Total=80,
Cols=10,
},
}

function am.GetGlassFrame(an,ao:number):(string,Vector2,Vector2)
local ap=am.GlassSpritesheet
local aq:number

if ao<=0.4 then
aq=math.floor((ao/0.4)*(ap.Total-1))
elseif ao<0.6 then
aq=ap.Total-1
else
aq=math.floor(((ao-0.6)/0.4)*(ap.Total-1))
end

aq=math.clamp(aq,0,ap.Total-1)

local ar=ao>=0.6
if ar then
aq=(ap.Total-1)-aq
end

local as=ar and ap.MirroredId or ap.Id

return as,ap.Size,Vector2.new((aq%ap.Cols)*ap.Size.X,math.floor(aq/ap.Cols)*ap.Size.Y)
end

local an=12
local ao
if ag and ag~=""then
ao=ac("ImageLabel",{
Size=UDim2.new(0,13,0,13),
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Image=ab.Icon(ag)[1],
ImageRectOffset=ab.Icon(ag)[2].ImageRectPosition,
ImageRectSize=ab.Icon(ag)[2].ImageRectSize,
ImageTransparency=1,
ImageColor3=Color3.new(0,0,0),
})
end

local ap=ac("Frame",{
Size=UDim2.new(0,2,0,26),
BackgroundTransparency=1,
Parent=ai,
})

local aq=ab.NewRoundFrame(an,"Squircle",{
ImageTransparency=0.85,
ThemeTag={
ImageColor3="Text",
},
Parent=ap,
Size=UDim2.new(0,ak and(52)or(40.8),0,24),
AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(0,0,0.5,0),
Name="ToggleFrame",
},{
ab.NewRoundFrame(an,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Layer",
ThemeTag={
ImageColor3="Toggle",
},
ImageTransparency=1,
}),
ab.NewRoundFrame(an,"SquircleOutline",{
Size=UDim2.new(1,0,1,0),
Name="Stroke",
ImageColor3=Color3.new(1,1,1),
ImageTransparency=1,
},{
ac("UIGradient",{
Rotation=90,
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0),
NumberSequenceKeypoint.new(1,1),
},
}),
}),


ab.NewRoundFrame(an,"Squircle",{
Size=UDim2.new(0,ak and 30 or 20,0,20),
Position=UDim2.new(0,2,0.5,0),
AnchorPoint=Vector2.new(0,0.5),
ImageTransparency=1,
Name="Frame",
},{
ab.NewRoundFrame(an,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=0,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Bar",
},{
ab.New("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundColor3=Color3.new(1,1,1),
Name="Highlight",
BackgroundTransparency=1,
},{
ab.NewRoundFrame(9999,"SquircleGlass",{
Size=UDim2.new(1,1,1,1),
ImageColor3=Color3.new(1,1,1),
Name="SquircleGlass",
ImageTransparency=0.5,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
}),
ab.NewRoundFrame(an,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="GlassBackground",
ImageTransparency=0,
ThemeTag={
ImageColor3="ElementBackground",
},
ZIndex=-1,
}),
ac("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Name="Glass",
ImageTransparency=0,
},{
ac("UICorner",{
CornerRadius=UDim.new(1,0),
}),
}),






ab.NewRoundFrame(an,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="BarOverlay",
ThemeTag={
ImageColor3="ToggleBar",
},
ZIndex=999,
}),
}),
ao,
ac("UIScale",{
Scale=1,
}),
}),
}),
ac("TextButton",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
Name="Hitbox",
Text="",
}),
})

local ar
local as

local at=ak and 30 or 20
local au=aq.Size.X.Offset

function am.Set(av,aw,ax,ay)
if not ay then
if aw then
ad(aq.Frame,0.35,{
Position=UDim2.new(0,au-at-2,0.5,0),
},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
ab.SetThemeTag(aq.Frame.Bar.Highlight.Glass,{ImageColor3="Toggle"},0.15)

ad(
aq.Frame.Bar.Highlight.Glass,
0.15,
{ImageTransparency=0},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
else
ad(aq.Frame,0.35,{
Position=UDim2.new(0,2,0.5,0),
},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
ab.SetThemeTag(aq.Frame.Bar.Highlight.Glass,{ImageColor3="Text"},0.15)
ad(
aq.Frame.Bar.Highlight.Glass,
0.15,
{ImageTransparency=0.85},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
else
if aw then
aq.Frame.Position=UDim2.new(0,au-at-2,0.5,0)
else
aq.Frame.Position=UDim2.new(0,2,0.5,0)
end
end

if aw then
ad(aq.Layer,0.1,{
ImageTransparency=0,
}):Play()
ab.SetThemeTag(aq.Frame.Bar.Highlight.Glass,{ImageColor3="Toggle"},0.1)
ad(
aq.Frame.Bar.Highlight.Glass,
0.1,
{ImageTransparency=0},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()

if ao then
ad(ao,0.1,{
ImageTransparency=0,
}):Play()
end

local az,aA,aB=am:GetGlassFrame(1)

aq.Frame.Bar.Highlight.Glass.Image=az
aq.Frame.Bar.Highlight.Glass.ImageRectSize=aA
aq.Frame.Bar.Highlight.Glass.ImageRectOffset=aB
else
ad(aq.Layer,0.1,{
ImageTransparency=1,
}):Play()
ab.SetThemeTag(aq.Frame.Bar.Highlight.Glass,{ImageColor3="Text"},0.1)
ad(
aq.Frame.Bar.Highlight.Glass,
0.1,
{ImageTransparency=0.85},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()

if ao then
ad(ao,0.1,{
ImageTransparency=1,
}):Play()
end

local az,aA,aB=am:GetGlassFrame(0)

aq.Frame.Bar.Highlight.Glass.Image=az
aq.Frame.Bar.Highlight.Glass.ImageRectSize=aA
aq.Frame.Bar.Highlight.Glass.ImageRectOffset=aB
end

ax=ax~=false

task.spawn(function()
if aj and ax then
ab.SafeCallback(aj,aw)
end
end)
end

function am.Animate(av,aw,ax)
if not al.Window.IsToggleDragging then
al.Window.IsToggleDragging=true

local ay=aw.Position.X
local az=aw.Position.Y
local aA=aq.Frame.Position.X.Offset
local aB=false
local b=false

ad(
aq.Frame.Bar.UIScale,
0.28,
{Scale=1.5},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ad(
aq.Frame.Bar.Highlight.BarOverlay,
0.28,
{ImageTransparency=0.86},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()

if ar then
ar:Disconnect()
end

ar=ae.InputChanged:Connect(function(d)
if not al.Window.IsToggleDragging then
return
end
if
d.UserInputType~=Enum.UserInputType.MouseMovement
and d.UserInputType~=Enum.UserInputType.Touch
then
return
end
if aB then
return
end

local f=math.abs(d.Position.X-ay)
math.abs(d.Position.Y-az)

if not b and f>8 then
b=true
end

local g=d.Position.X-ay
local h=math.max(2,math.min(aA+g,au-at-2))

local i=math.clamp((h-2)/(au-at-4),0,1)

local l,m,p=am:GetGlassFrame(i)
aq.Frame.Bar.Highlight.Glass.Image=l
aq.Frame.Bar.Highlight.Glass.ImageRectSize=m
aq.Frame.Bar.Highlight.Glass.ImageRectOffset=p

ad(aq.Frame,0.12,{
Position=UDim2.new(0,h,0.5,0),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)

if as then
as:Disconnect()
end

as=ae.InputEnded:Connect(function(d)
if not al.Window.IsToggleDragging then
return
end
if
d.UserInputType~=Enum.UserInputType.MouseButton1
and d.UserInputType~=Enum.UserInputType.Touch
then
return
end

al.Window.IsToggleDragging=false

if ar then
ar:Disconnect()
ar=nil
end
if as then
as:Disconnect()
as=nil
end

al.WindUI.CurrentInput=nil

if aB then
return
end

if not b then
ax:Set(not ax.Value,true,false)
else
local f=aq.Frame.Position.X.Offset
local g=f+at/2
local h=g>au/2
ax:Set(h,true,false)
end

ad(
aq.Frame.Bar.UIScale,
0.23,
{Scale=1},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ad(
aq.Frame.Bar.Highlight.BarOverlay,
0.23,
{ImageTransparency=0},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end)
end
end

return ap,am
end

return aa end function a.G()

local aa={}

local ab=a.load'd'local ac=
ab.New
local ad=ab.Tween


function aa.New(ae,af,ag,ah,ai,aj)
local ak={}

af=af or"sfsymbols:checkmark"

local al=9

local am=ab.Image(
af,
af,
0,
(aj and aj.Window.Folder or"Temp"),
"Checkbox",
true,
false,
"CheckboxIcon"
)
am.Size=UDim2.new(1,-26+ag,1,-26+ag)
am.AnchorPoint=Vector2.new(0.5,0.5)
am.Position=UDim2.new(0.5,0,0.5,0)


local an=ab.NewRoundFrame(al,"Squircle",{
ImageTransparency=.85,
ThemeTag={
ImageColor3="Text"
},
Parent=ah,
Size=UDim2.new(0,26,0,26),
},{
ab.NewRoundFrame(al,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Layer",
ThemeTag={
ImageColor3="Checkbox",
},
ImageTransparency=1,
}),
ab.NewRoundFrame(al,"Glass-1.4",{
Size=UDim2.new(1,0,1,0),
Name="Stroke",
ThemeTag={
ImageColor3="CheckboxBorder",
ImageTransparency="CheckboxBorderTransparency",
},
},{







}),

am,
},true)

function ak.Set(ao,ap)
if ap then
ad(an.Layer,0.06,{
ImageTransparency=0,
}):Play()



ad(am.ImageLabel,0.06,{
ImageTransparency=0,
}):Play()
else
ad(an.Layer,0.05,{
ImageTransparency=1,
}):Play()



ad(am.ImageLabel,0.06,{
ImageTransparency=1,
}):Play()
end

task.spawn(function()
if ai then
ab.SafeCallback(ai,ap)
end
end)
end

return an,ak
end


return aa end function a.H()
local aa=a.load'd'local ab=
aa.New local ac=
aa.Tween

local ad=a.load'F'.New
local ae=a.load'G'.New

local af={}

function af.New(ag,ah)
local ai={
__type="Toggle",
Title=ah.Title or"Toggle",
Desc=ah.Desc or nil,
Locked=ah.Locked or false,
LockedTitle=ah.LockedTitle,
Value=ah.Value,
Icon=ah.Icon or nil,
IconSize=ah.IconSize or 23,
Type=ah.Type or"Toggle",
Callback=ah.Callback or function()end,
UIElements={},
}
ai.ToggleFrame=a.load'C'{
Title=ai.Title,
Desc=ai.Desc,




Window=ah.Window,
Parent=ah.Parent,
TextOffset=(52),
Hover=false,
Tab=ah.Tab,
Index=ah.Index,
ElementTable=ai,
ParentConfig=ah,
Tags=ah.Tags,
}

local aj=true

if ai.Value==nil then
ai.Value=false
end

function ai.Lock(ak)
ai.Locked=true
aj=false
return ai.ToggleFrame:Lock(ai.LockedTitle)
end
function ai.Unlock(ak)
ai.Locked=false
aj=true
return ai.ToggleFrame:Unlock()
end

if ai.Locked then
ai:Lock()
end

local ak=ai.Value

local al,am
if ai.Type=="Toggle"then
al,am=ad(
ak,
ai.Icon,
ai.IconSize,
ai.ToggleFrame.UIElements.Main,
ai.Callback,
ah.Window.NewElements,
ah
)
elseif ai.Type=="Checkbox"then
al,am=ae(
ak,
ai.Icon,
ai.IconSize,
ai.ToggleFrame.UIElements.Main,
ai.Callback,
ah
)
else
error("Unknown Toggle Type: "..tostring(ai.Type))
end

al.AnchorPoint=Vector2.new(1,ah.Window.NewElements and 0 or 0.5)
al.Position=UDim2.new(1,0,ah.Window.NewElements and 0 or 0.5,0)

function ai.Set(an,ao,ap,aq)
if aj then
am:Set(ao,ap,aq or false)
ak=ao
ai.Value=ao
end
end

ai:Set(ak,false,ah.Window.NewElements)

local an=ah.WindUI.GenerateGUID()

if ah.Window.NewElements and am.Animate then
if ai.Type=="Toggle"then
aa.AddSignal(al.ToggleFrame.Hitbox.InputBegan,function(ao)
if
not ah.Window.IsToggleDragging
and(
ao.UserInputType==Enum.UserInputType.MouseButton1
or ao.UserInputType==Enum.UserInputType.Touch
)
then
if ah.WindUI.CurrentInput and ah.WindUI.CurrentInput~=an then
return
end

ah.WindUI.CurrentInput=an
am:Animate(ao,ai)
end
end)
end





else
if ai.Type=="Toggle"then
aa.AddSignal(al.ToggleFrame.Hitbox.MouseButton1Click,function()
ai:Set(not ai.Value,nil,ah.Window.NewElements)
end)
elseif ai.Type=="Checkbox"then
aa.AddSignal(al.MouseButton1Click,function()
ai:Set(not ai.Value,nil,ah.Window.NewElements)
end)
end
end

return ai.__type,ai
end

return af end function a.I()

local aa=(cloneref or clonereference or function(aa)
return aa
end)

local ac=aa(game:GetService"UserInputService")
local ad=aa(game:GetService"RunService")

local ae=a.load'd'
local af=ae.New
local ag=ae.Tween

local ah={}

local ai=false

function ah.New(aj,ak)
local al={
__type="Slider",
Title=ak.Title or nil,
Desc=ak.Desc or nil,
Locked=ak.Locked or nil,
LockedTitle=ak.LockedTitle,
Value=ak.Value or{},
Icons=ak.Icons or nil,
IsTooltip=ak.IsTooltip or false,
IsTextbox=ak.IsTextbox,
Step=ak.Step or 1,
Callback=ak.Callback or function()end,
UIElements={},
IsFocusing=false,

Width=ak.Width or 130,
TextBoxWidth=ak.Window.NewElements and 40 or 30,
ThumbSize=13,
IconSize=26,
}
if al.Icons=={}then
al.Icons={
From="sfsymbols:sunMinFill",
To="sfsymbols:sunMaxFill",
}
end
if al.IsTextbox==nil and al.Title==nil then
al.IsTextbox=false
else
al.IsTextbox=al.IsTextbox~=false
end

local am
local an
local ao
local ap=al.Value.Default or al.Value.Min or 0

local aq=ap
local ar=(ap-(al.Value.Min or 0))/((al.Value.Max or 100)-(al.Value.Min or 0))

local as=true
local at=al.Step%1~=0

local function FormatValue(au)
if at then
return tonumber(string.format("%.2f",au))
end
return math.floor(au+0.5)
end

local function CalculateValue(au)
if at then
return math.floor(au/al.Step+0.5)*al.Step
else
return math.floor(au/al.Step+0.5)*al.Step
end
end

local au,av
local aw=32
if al.Icons then
if al.Icons.From then
au=ae.Image(
al.Icons.From,
al.Icons.From,
0,
ak.Window.Folder,
"SliderIconFrom",
true,
true,
"SliderIconFrom"
)
au.Size=UDim2.new(0,al.IconSize,0,al.IconSize)
aw=aw+al.IconSize-2
end
if al.Icons.To then
av=ae.Image(
al.Icons.To,
al.Icons.To,
0,
ak.Window.Folder,
"SliderIconTo",
true,
true,
"SliderIconTo"
)
av.Size=UDim2.new(0,al.IconSize,0,al.IconSize)
aw=aw+al.IconSize-2
end
end
al.SliderFrame=a.load'C'{
Title=al.Title,
Desc=al.Desc,
Parent=ak.Parent,
TextOffset=al.Width,
Hover=false,
Tab=ak.Tab,
Index=ak.Index,
Window=ak.Window,
ElementTable=al,
ParentConfig=ak,
Tags=ak.Tags,
}

al.UIElements.SliderIcon=ae.NewRoundFrame(99,"Squircle",{
ImageTransparency=0.95,
Size=UDim2.new(1,not al.IsTextbox and-aw or(-al.TextBoxWidth-8),0,4),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Frame",
ThemeTag={
ImageColor3="Text",
},
},{
ae.NewRoundFrame(99,"Squircle",{
Name="Frame",
Size=UDim2.new(ar,0,1,0),
ImageTransparency=0.1,
ThemeTag={
ImageColor3="Slider",
},
},{
ae.NewRoundFrame(99,"Squircle",{
Size=UDim2.new(
0,
ak.Window.NewElements and(al.ThumbSize*2)or(al.ThumbSize+2),
0,
ak.Window.NewElements and(al.ThumbSize+4)or(al.ThumbSize+2)
),
Position=UDim2.new(1,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ThemeTag={
ImageColor3="SliderThumb",
},
Name="Thumb",
},{
ae.NewRoundFrame(999,"SquircleGlass",{
Size=UDim2.new(1,0,1,0),
ImageColor3=Color3.new(1,1,1),
Name="Highlight",
ImageTransparency=0.5,
}),
}),
}),
})

al.UIElements.SliderContainer=af("Frame",{
Size=UDim2.new(al.Title==nil and 1 or 0,al.Title==nil and 0 or al.Width,0,0),
AutomaticSize="Y",
Position=UDim2.new(1,al.IsTextbox and(ak.Window.NewElements and-16 or 0)or 0,0.5,0),
AnchorPoint=Vector2.new(1,0.5),
BackgroundTransparency=1,
Parent=al.SliderFrame.UIElements.Main,
},{
af("UIListLayout",{
Padding=UDim.new(0,al.Title~=nil and 8 or 12),
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment=al.Icons
and(al.Icons.From and(al.Icons.To and"Center"or"Left")or al.Icons.To and"Right")
or"Center",
}),
au,
al.UIElements.SliderIcon,
av,
af("TextBox",{
Size=UDim2.new(0,al.TextBoxWidth,0,0),
TextXAlignment="Left",
Text=FormatValue(ap),
ThemeTag={
TextColor3="Text",
},
TextTransparency=0.4,
AutomaticSize="Y",
TextSize=15,
FontFace=Font.new(ae.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
LayoutOrder=-1,
Visible=al.IsTextbox,
}),
})

local ax
if al.IsTooltip then
ax=a.load'B'.New(
ap,
al.UIElements.SliderIcon.Frame.Thumb,
true,
"Secondary",
"Small",
false
)
ax.Container.AnchorPoint=Vector2.new(0.5,1)
ax.Container.Position=UDim2.new(0.5,0,0,-8)
end

function al.Lock(ay)
al.Locked=true
as=false
return al.SliderFrame:Lock(al.LockedTitle)
end
function al.Unlock(ay)
al.Locked=false
as=true
return al.SliderFrame:Unlock()
end

if al.Locked then
al:Lock()
end


local ay=ak.Tab.UIElements.ContainerFrame

function al.Set(az,aA,aB)
if as then
if
not al.IsFocusing
and not ai
and(
not aB
or(
aB.UserInputType==Enum.UserInputType.MouseButton1
or aB.UserInputType==Enum.UserInputType.Touch
)
)
then
if aB then
am=(aB.UserInputType==Enum.UserInputType.Touch)
ay.ScrollingEnabled=false
ai=true
pcall(function()
local w=ak.Window.NewElements and al.ThumbSize*2 or al.ThumbSize+2
local h=ak.Window.NewElements and al.ThumbSize+4 or al.ThumbSize+2
ag(al.UIElements.SliderIcon.Frame.Thumb,0.22,{Size=UDim2.new(0,w+8,0,h+8)},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
ag(al.UIElements.SliderContainer.TextBox,0.2,{TextSize=19,TextTransparency=0},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
end)

local b=am and aB.Position.X or ac:GetMouseLocation().X
local d=math.clamp(
(b-al.UIElements.SliderIcon.AbsolutePosition.X)
/al.UIElements.SliderIcon.AbsoluteSize.X,
0,
1
)
aA=CalculateValue(al.Value.Min+d*(al.Value.Max-al.Value.Min))
aA=math.clamp(aA,al.Value.Min or 0,al.Value.Max or 100)

if aA~=aq then
ag(al.UIElements.SliderIcon.Frame,0.12,{Size=UDim2.new(d,0,1,0)}):Play()
al.UIElements.SliderContainer.TextBox.Text=FormatValue(aA)
if ax then
ax.TitleFrame.Text=FormatValue(aA)
end
al.Value.Default=FormatValue(aA)
aq=aA
ae.SafeCallback(al.Callback,FormatValue(aA))
end

an=ad.RenderStepped:Connect(function()
local f=am and aB.Position.X or ac:GetMouseLocation().X
local g=math.clamp(
(f-al.UIElements.SliderIcon.AbsolutePosition.X)
/al.UIElements.SliderIcon.AbsoluteSize.X,
0,
1
)
aA=CalculateValue(al.Value.Min+g*(al.Value.Max-al.Value.Min))

if aA~=aq then
ag(al.UIElements.SliderIcon.Frame,0.12,{Size=UDim2.new(g,0,1,0)}):Play()
al.UIElements.SliderContainer.TextBox.Text=FormatValue(aA)
if ax then
ax.TitleFrame.Text=FormatValue(aA)
end
al.Value.Default=FormatValue(aA)
aq=aA
ae.SafeCallback(al.Callback,FormatValue(aA))
end
end)


ao=ac.InputEnded:Connect(function(f)
if
(
f.UserInputType==Enum.UserInputType.MouseButton1
or f.UserInputType==Enum.UserInputType.Touch
)and aB==f
then
an:Disconnect()
ao:Disconnect()
ai=false
ay.ScrollingEnabled=true

ak.WindUI.CurrentInput=nil
pcall(function()ag(al.UIElements.SliderContainer.TextBox,0.2,{TextSize=15,TextTransparency=0.4},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()end)

if true then
ag(al.UIElements.SliderIcon.Frame.Thumb,0.2,{
ImageTransparency=0,
Size=UDim2.new(
0,
ak.Window.NewElements and(al.ThumbSize*2)or(al.ThumbSize+2),
0,
ak.Window.NewElements and(al.ThumbSize+4)or(al.ThumbSize+2)
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()
end
if ax then
ax:Close(false)
end
end
end)
else
aA=math.clamp(aA,al.Value.Min or 0,al.Value.Max or 100)

local b=math.clamp(
(aA-(al.Value.Min or 0))/((al.Value.Max or 100)-(al.Value.Min or 0)),
0,
1
)
aA=CalculateValue(al.Value.Min+b*(al.Value.Max-al.Value.Min))

if aA~=aq then
ag(al.UIElements.SliderIcon.Frame,0.12,{Size=UDim2.new(b,0,1,0)}):Play()
al.UIElements.SliderContainer.TextBox.Text=FormatValue(aA)
if ax then
ax.TitleFrame.Text=FormatValue(aA)
end
al.Value.Default=FormatValue(aA)
aq=aA
ae.SafeCallback(al.Callback,FormatValue(aA))
end
end
end
end
end

function al.SetMax(az,aA)
al.Value.Max=aA

local aB=tonumber(al.Value.Default)or aq
if aB>aA then
al:Set(aA)
else
local b=
math.clamp((aB-(al.Value.Min or 0))/(aA-(al.Value.Min or 0)),0,1)
ag(al.UIElements.SliderIcon.Frame,0.1,{Size=UDim2.new(b,0,1,0)}):Play()
end
end

function al.SetMin(az,aA)
al.Value.Min=aA

local aB=tonumber(al.Value.Default)or aq
if aB<aA then
al:Set(aA)
else
local b=math.clamp((aB-aA)/((al.Value.Max or 100)-aA),0,1)
ag(al.UIElements.SliderIcon.Frame,0.1,{Size=UDim2.new(b,0,1,0)}):Play()
end
end

ae.AddSignal(al.UIElements.SliderContainer.TextBox.FocusLost,function(az)
local aA=tonumber(al.UIElements.SliderContainer.TextBox.Text)
if aA then
al:Set(aA)
else
al.UIElements.SliderContainer.TextBox.Text=FormatValue(aq)
if ax then
ax.TitleFrame.Text=FormatValue(aq)
end
end
end)

local az=ak.WindUI.GenerateGUID()

ae.AddSignal(al.UIElements.SliderContainer.InputBegan,function(aA)
if al.Locked or ai then
return
end
if
aA.UserInputType==Enum.UserInputType.MouseButton1
or aA.UserInputType==Enum.UserInputType.Touch
then
if ak.WindUI.CurrentInput and ak.WindUI.CurrentInput~=az then
return
end
ak.WindUI.CurrentInput=az

al:Set(ap,aA)


if ak.Window.NewElements then
ag(al.UIElements.SliderIcon.Frame.Thumb,0.24,{
ImageTransparency=0.85,
Size=UDim2.new(
0,
(ak.Window.NewElements and(al.ThumbSize*2)or al.ThumbSize)+8,
0,
al.ThumbSize+8
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
if ax then
ax:Open()
end

end
end)

return al.__type,al
end

return ah end function a.J()

local aa=a.load'd'
local ac=aa.New
local ad=aa.Tween

local ae={}

local function ToFiniteNumber(af)
local ag=tonumber(af)
if ag==nil or ag~=ag or math.abs(ag)==math.huge then
return nil
end

return ag
end

local function FormatNumber(af)
if af%1==0 then
return tostring(af)
end

return tostring(tonumber(string.format("%.2f",af)))
end

function ae.New(af,ag)
local ah=typeof(ag.Value)=="table"and ag.Value or{}
local ai=ToFiniteNumber(ah.Min)or ToFiniteNumber(ag.Min)or 0
local aj=ToFiniteNumber(ah.Max)or ToFiniteNumber(ag.Max)or 100

if ai>aj then
ai,aj=aj,ai
end

local ak=typeof(ag.Value)=="number"and ag.Value
or ToFiniteNumber(ah.Default)
or ToFiniteNumber(ag.Default)
or ai
ak=ToFiniteNumber(ak)or ai

local al=ag.Indeterminate==true

local am=ag.ShowValue
if am==nil then
am=not al
end

local an=math.max(ToFiniteNumber(ag.ValueWidth)or 44,0)

local ao={
__type="ProgressBar",
Title=ag.Title or"Progress",
Desc=ag.Desc or nil,
Value={
Min=ai,
Max=aj,
Default=math.clamp(ak,ai,aj),
},
ShowValue=am,
DisplayMode=ag.DisplayMode or"Percent",
Format=ag.Format,
Animate=ag.Animate~=false,
AnimationDuration=math.max(ToFiniteNumber(ag.AnimationDuration)or 0.15,0),
Indeterminate=al,
IndeterminateText=ag.IndeterminateText or"",
Speed=math.max(ToFiniteNumber(ag.Speed)or 1,0.01),
ControlGap=math.max(ToFiniteNumber(ag.ControlGap)or 16,0),
UIElements={},

Width=math.max(ToFiniteNumber(ag.Width)or 160,0),
ValueWidth=an,
}

local function GetRatio(ap)
if ao.Value.Max==ao.Value.Min then
return ap>=ao.Value.Max and 1 or 0
end

return math.clamp((ap-ao.Value.Min)/(ao.Value.Max-ao.Value.Min),0,1)
end

local function GetValueText(ap,aq)
if ao.Indeterminate then
return tostring(ao.IndeterminateText)
end

local ar=aq*100

if typeof(ao.Format)=="function"then
local as,at=
pcall(ao.Format,ap,ar,ao.Value.Min,ao.Value.Max)

if as and at~=nil then
return tostring(at)
end
end

if ao.DisplayMode=="Value"then
return FormatNumber(ap)
elseif ao.DisplayMode=="Fraction"then
return FormatNumber(ap).."/"..FormatNumber(ao.Value.Max)
end

return tostring(math.floor(ar+0.5)).."%"
end

ao.ProgressBarFrame=a.load'C'{
Title=ao.Title,
Desc=ao.Desc,
Parent=ag.Parent,
TextOffset=ao.Width+ao.ControlGap,
Hover=false,
Tab=ag.Tab,
Index=ag.Index,
Window=ag.Window,
ElementTable=ao,
ParentConfig=ag,
Tags=ag.Tags,
}

ao.UIElements.Fill=aa.NewRoundFrame(99,"Squircle",{
Name="Fill",
Size=ao.Indeterminate and UDim2.new(0.3,0,1,0)
or UDim2.new(GetRatio(ao.Value.Default),0,1,0),
Position=ao.Indeterminate and UDim2.new(-0.3,0,0,0)or UDim2.new(0,0,0,0),
ThemeTag={
ImageColor3="ProgressBar",
},
})

ao.UIElements.Bar=aa.NewRoundFrame(99,"Squircle",{
Name="Bar",
Size=UDim2.new(1,ao.ShowValue and-(ao.ValueWidth+8)or 0,0,6),
ClipsDescendants=true,
ImageTransparency=0.9,
ThemeTag={
ImageColor3="ProgressBarTrack",
ImageTransparency="ProgressBarTrackTransparency",
},
},{
ao.UIElements.Fill,
})

ao.UIElements.Value=ac("TextLabel",{
Name="Value",
Size=UDim2.new(0,ao.ValueWidth,0,20),
BackgroundTransparency=1,
FontFace=Font.new(aa.Font,Enum.FontWeight.Medium),
Text=GetValueText(ao.Value.Default,GetRatio(ao.Value.Default)),
TextSize=14,
TextTransparency=0.25,
TextTruncate="AtEnd",
TextXAlignment="Right",
Visible=ao.ShowValue,
ThemeTag={
TextColor3="ProgressBarText",
},
})

ao.UIElements.Container=ac("Frame",{
Name="ProgressBarContainer",
Size=UDim2.new(0,ao.Width,0,36),
Position=UDim2.new(1,0,ag.Window.NewElements and 0 or 0.5,0),
AnchorPoint=Vector2.new(1,ag.Window.NewElements and 0 or 0.5),
BackgroundTransparency=1,
Parent=ao.ProgressBarFrame.UIElements.Main,
},{
ac("UIListLayout",{
Padding=UDim.new(0,8),
FillDirection="Horizontal",
HorizontalAlignment="Right",
VerticalAlignment="Center",
}),
ao.UIElements.Bar,
ao.UIElements.Value,
})

if ao.Indeterminate then
local ap=ad(
ao.UIElements.Fill,
1/ao.Speed,
{Position=UDim2.new(1,0,0,0)},
Enum.EasingStyle.Linear,
Enum.EasingDirection.InOut,-1

)
aa.AddSignal(ao.UIElements.Bar.Destroying,function()
ap:Cancel()
end)
ap:Play()
end

local function Update(ap,aq)
local ar=ToFiniteNumber(ap)
if ar==nil then
return ao.Value.Default
end

ar=math.clamp(ar,ao.Value.Min,ao.Value.Max)
ao.Value.Default=ar

local as=GetRatio(ar)
local at=UDim2.new(as,0,1,0)

if ao.UIElements.Fill and not ao.Indeterminate then
if aq or not ao.Animate or ao.AnimationDuration<=0 then
ao.UIElements.Fill.Size=at
else
ad(
ao.UIElements.Fill,
ao.AnimationDuration,
{Size=at},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
end

ao.UIElements.Value.Text=GetValueText(ar,as)

return ar
end

function ao.Set(ap,aq)
return Update(aq,false)
end

function ao.Get(ap)
return ao.Value.Default
end

function ao.GetPercentage(ap)
return GetRatio(ao.Value.Default)*100
end

function ao.SetRange(ap,aq,ar)
aq=ToFiniteNumber(aq)
ar=ToFiniteNumber(ar)

if aq==nil or ar==nil then
return ao.Value.Min,ao.Value.Max
end

if aq>ar then
aq,ar=ar,aq
end

ao.Value.Min=aq
ao.Value.Max=ar
Update(ao.Value.Default,false)

return aq,ar
end

function ao.SetMin(ap,aq)
aq=ToFiniteNumber(aq)
if aq==nil then
return ao.Value.Min
end

ao:SetRange(aq,math.max(aq,ao.Value.Max))
return ao.Value.Min
end

function ao.SetMax(ap,aq)
aq=ToFiniteNumber(aq)
if aq==nil then
return ao.Value.Max
end

ao:SetRange(math.min(ao.Value.Min,aq),aq)
return ao.Value.Max
end

Update(ao.Value.Default,true)

return ao.__type,ao
end

return ae end function a.K()

local aa=(cloneref or clonereference or function(aa)
return aa
end)

local ac=aa(game:GetService"UserInputService")

local ad=a.load'd'
local ae=ad.New local af=
ad.Tween

local ag={
UICorner=6,
UIPadding=8,
}

local ah=a.load'w'.New

function ag.New(ai,aj)
local function NormalizeKeyCode(ak)
if typeof(ak)=="EnumItem"then
return ak.Name
elseif type(ak)=="string"then
return ak
else
return"F"
end
end

local ak={
__type="Keybind",
Title=aj.Title or"Keybind",
Desc=aj.Desc or nil,
Locked=aj.Locked or false,
LockedTitle=aj.LockedTitle,
Value=NormalizeKeyCode(aj.Value)or"F",
Callback=aj.Callback or function()end,
CanChange=aj.CanChange~=false,
Blacklist=aj.Blacklist or{},
Picking=false,
UIElements={},
}

local al={}

for am,an in next,ak.Blacklist do
table.insert(al,Enum.KeyCode[NormalizeKeyCode(an)])
end
table.insert(al,Enum.KeyCode[NormalizeKeyCode"Escape"])

local am=true

ak.KeybindFrame=a.load'C'{
Title=ak.Title,
Desc=ak.Desc,
Parent=aj.Parent,
TextOffset=85,
Hover=ak.CanChange,
Tab=aj.Tab,
Index=aj.Index,
Window=aj.Window,
ElementTable=ak,
ParentConfig=aj,
Tags=aj.Tags,
}

ak.UIElements.Keybind=ah(
ak.Value,
nil,
ak.KeybindFrame.UIElements.Main,
nil,
aj.Window.NewElements and 12 or 10
)

ak.UIElements.Keybind.Size=
UDim2.new(0,24+ak.UIElements.Keybind.Frame.Frame.TextLabel.TextBounds.X,0,42)
ak.UIElements.Keybind.AnchorPoint=Vector2.new(1,0.5)
ak.UIElements.Keybind.Position=UDim2.new(1,0,0.5,0)
ak.UIElements.Keybind.Interactable=false

ae("UIScale",{
Parent=ak.UIElements.Keybind,
Scale=0.85,
})

ad.AddSignal(
ak.UIElements.Keybind.Frame.Frame.TextLabel:GetPropertyChangedSignal"TextBounds",
function()
ak.UIElements.Keybind.Size=
UDim2.new(0,24+ak.UIElements.Keybind.Frame.Frame.TextLabel.TextBounds.X,0,42)
end
)

function ak.Lock(an)
ak.Locked=true
am=false
return ak.KeybindFrame:Lock(ak.LockedTitle)
end
function ak.Unlock(an)
ak.Locked=false
am=true
return ak.KeybindFrame:Unlock()
end

function ak.Set(an,ao)
local ap=NormalizeKeyCode(ao)
ak.Value=ap
ak.UIElements.Keybind.Frame.Frame.TextLabel.Text=ap
end

if ak.Locked then
ak:Lock()
end

local an

ad.AddSignal(ak.KeybindFrame.UIElements.Main.MouseButton1Click,function()
if am then
if ak.CanChange then
ak.Picking=true
ak.UIElements.Keybind.Frame.Frame.TextLabel.Text="..."



local ao
ao=ac.InputBegan:Connect(function(ap)
local aq

if ap.UserInputType==Enum.UserInputType.Keyboard then
if table.find(al,ap.KeyCode)then
aq=nil
return
else
aq=ap.KeyCode.Name
end
elseif
ap.UserInputType==Enum.UserInputType.MouseButton1
and not table.find(al,"MouseLeftButton")
then
aq="MouseLeftButton"
elseif
ap.UserInputType==Enum.UserInputType.MouseButton2
and not table.find(al,"MouseRightButton")
then
aq="MouseRightButton"
end

if an then
an:Disconnect()
end

an=ac.InputEnded:Connect(function(ar)
if
aq
and(
ar.KeyCode.Name==aq
or aq=="MouseLeft"and ar.UserInputType==Enum.UserInputType.MouseButton1
or aq=="MouseRight"and ar.UserInputType==Enum.UserInputType.MouseButton2
)
then
ak.Picking=false

ak.UIElements.Keybind.Frame.Frame.TextLabel.Text=aq
ak.Value=aq

ao:Disconnect()
an:Disconnect()
end
end)
end)
end
end
end)

ad.AddSignal(ac.InputBegan,function(ao,ap)
if ac:GetFocusedTextBox()then
return
end
if not am then
return
end
if ak.Picking then
return
end

if ao.UserInputType==Enum.UserInputType.Keyboard then
if ao.KeyCode.Name==ak.Value then
ad.SafeCallback(ak.Callback,ao.KeyCode.Name)
end
elseif ao.UserInputType==Enum.UserInputType.MouseButton1 and ak.Value=="MouseLeft"then
ad.SafeCallback(ak.Callback,"MouseLeft")
elseif ao.UserInputType==Enum.UserInputType.MouseButton2 and ak.Value=="MouseRight"then
ad.SafeCallback(ak.Callback,"MouseRight")
end
end)

return ak.__type,ak
end

return ag end function a.L()

local aa=a.load'd'local ac=
aa.New local ad=
aa.Tween

local ae={
UICorner=8,
UIPadding=8,
}local af=a.load'm'

.New
local ag=a.load'n'.New

function ae.New(ah,ai)
local aj={
__type="Input",
Title=ai.Title or"Input",
Desc=ai.Desc or nil,
Type=ai.Type or"Input",
Locked=ai.Locked or false,
LockedTitle=ai.LockedTitle,
InputIcon=ai.InputIcon or false,
Placeholder=ai.Placeholder or"Enter Text...",
Value=ai.Value or"",
Callback=ai.Callback or function()end,
ClearTextOnFocus=ai.ClearTextOnFocus or false,
UIElements={},

Width=150,
}

local ak=true

aj.InputFrame=a.load'C'{
Title=aj.Title,
Desc=aj.Desc,
Parent=ai.Parent,
TextOffset=aj.Width,
Hover=false,
Tab=ai.Tab,
Index=ai.Index,
Window=ai.Window,
ElementTable=aj,
ParentConfig=ai,
Tags=ai.Tags,
}

local al=ag(
aj.Placeholder,
aj.InputIcon,
aj.Type=="Textarea"and aj.InputFrame.UIElements.Container or aj.InputFrame.UIElements.Main,
aj.Type,
function(al)
aj:Set(al,true)
end,
nil,
ai.Window.NewElements and 12 or 10,
aj.ClearTextOnFocus
)

if aj.Type~="Textarea"then
al.Size=UDim2.new(0,aj.Width,0,36)
al.Position=UDim2.new(1,0,ai.Window.NewElements and 0 or 0.5,0)
al.AnchorPoint=Vector2.new(1,ai.Window.NewElements and 0 or 0.5)
local mf=aj.InputFrame.UIElements.Main
local tf=aj.InputFrame.UIElements.Container and aj.InputFrame.UIElements.Container:FindFirstChild"TitleFrame"
local function Fit()
local w=math.clamp(math.floor(mf.AbsoluteSize.X*0.42),90,aj.Width)
al.Size=UDim2.new(0,w,0,36)
if tf then tf.Size=UDim2.new(1,-w,0,0)end
end
aa.AddSignal(mf:GetPropertyChangedSignal"AbsoluteSize",Fit)
task.defer(Fit)
else
al.Size=UDim2.new(1,0,0,148)
end






function aj.Lock(am)
aj.Locked=true
ak=false
return aj.InputFrame:Lock(aj.LockedTitle)
end
function aj.Unlock(am)
aj.Locked=false
ak=true
return aj.InputFrame:Unlock()
end

function aj.Set(am,an,ao)
if ak then
aj.Value=an
aa.SafeCallback(aj.Callback,an)

if not ao then
al.Frame.Frame.TextBox.Text=an
end
end
end

function aj.SetPlaceholder(am,an)
al.Frame.Frame.TextBox.PlaceholderText=an
aj.Placeholder=an
end

aj:Set(aj.Value)
pcall(function()
local tb=al.Frame.Frame.TextBox
local ring=aa.NewRoundFrame(ai.Window.NewElements and 12 or 10,"SquircleOutline",{Name="GaleFocus",Size=UDim2.fromScale(1,1),ImageTransparency=1,ThemeTag={ImageColor3="Text"},ZIndex=6,Parent=al.Frame})
local sc=Instance.new"UIScale"
sc.Parent=al.Frame
aa.AddSignal(tb.Focused,function()
aa.Tween(ring,0.2,{ImageTransparency=0.35},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
aa.Tween(sc,0.28,{Scale=1.025},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
end)
aa.AddSignal(tb.FocusLost,function()
aa.Tween(ring,0.25,{ImageTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
aa.Tween(sc,0.22,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)
end)
if aj.Locked then
aj:Lock()
end

return aj.__type,aj
end

return ae end function a.M()

local aa=a.load'd'
local ae=aa.New

local af={}

function af.New(ag,ah)
local ai=ae("Frame",{
Size=ah.ParentType~="Group"and UDim2.new(1,0,0,1)or UDim2.new(0,1,1,0),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=.9,
ThemeTag={
BackgroundColor3="Text"
}
})
local aj=ae("Frame",{
Parent=ah.Parent,
Size=ah.ParentType~="Group"and UDim2.new(1,-7,0,7)or UDim2.new(0,7,1,-7),
BackgroundTransparency=1,
},{
ai
})

return"Divider",{__type="Divider",ElementFrame=aj}
end

return af end function a.N()
local aa={}

local ae=(cloneref or clonereference or function(ae)
return ae
end)

local af=ae(game:GetService"UserInputService")
local ag=ae(game:GetService"Players").LocalPlayer:GetMouse()
local ah=ae(game:GetService"Workspace").CurrentCamera local ai=

workspace.CurrentCamera

local aj=a.load'n'.New

local ak=a.load'd'
local al=ak.New
local am=ak.Tween

local an=0.67

function aa.New(ao,ap,aq,ar)
local as={}

if not ap.Callback then
local hasItemCb=false
for _,v in ipairs(ap.Values or{})do
if typeof(v)=="table"and type(v.Callback)=="function"then hasItemCb=true break end
end
if hasItemCb or ar~="Dropdown"then ar="Menu"end
end

ap.UIElements.UIListLayout=al("UIListLayout",{
Padding=UDim.new(0,aq.MenuPadding/1.5),
FillDirection="Vertical",
HorizontalAlignment="Center",
})

ap.UIElements.Menu=ak.NewRoundFrame(aq.MenuCorner,"Squircle",{
ThemeTag={
ImageColor3="DropdownBackground",
},
ImageTransparency=1,
Size=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(1,0),
Position=UDim2.new(1,0,0,0),
},{
al("UIPadding",{
PaddingTop=UDim.new(0,aq.MenuPadding),
PaddingLeft=UDim.new(0,aq.MenuPadding),
PaddingRight=UDim.new(0,aq.MenuPadding),
PaddingBottom=UDim.new(0,aq.MenuPadding),
}),
al("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,aq.MenuPadding),
}),
al("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,ap.SearchBarEnabled and-aq.MenuPadding-aq.SearchBarHeight),

ClipsDescendants=true,
LayoutOrder=999,
Name="Frame",
},{
al("UICorner",{
CornerRadius=UDim.new(0,aq.MenuCorner-aq.MenuPadding),
}),
al("ScrollingFrame",{
Size=UDim2.new(1,0,1,0),
ScrollBarThickness=0,
ScrollingDirection="Y",
AutomaticCanvasSize="Y",
CanvasSize=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
ScrollBarImageTransparency=1,
},{
ap.UIElements.UIListLayout,
}),
}),
})

ap.UIElements.MenuCanvas=al("Frame",{
Size=UDim2.new(0,ap.MenuWidth,0,300),
BackgroundTransparency=1,
Position=UDim2.new(-10,0,-10,0),
Visible=false,
Active=false,

Parent=ao.WindUI.DropdownGui,
AnchorPoint=Vector2.new(1,0),
},{
ap.UIElements.Menu,
al("UISizeConstraint",{
MinSize=Vector2.new(170,0),
MaxSize=Vector2.new(300,400),
}),
})

local function RecalculateCanvasSize()
ap.UIElements.Menu.Frame.ScrollingFrame.CanvasSize=
UDim2.fromOffset(0,ap.UIElements.UIListLayout.AbsoluteContentSize.Y)
end

local function RecalculateListSize()
local at=ao.WindUI.DropdownGui.AbsoluteSize.Y

local au=ap.UIElements.UIListLayout.AbsoluteContentSize.Y/ao.UIScale
local av=ap.SearchBarEnabled and(aq.SearchBarHeight+(aq.MenuPadding*3))
or(aq.MenuPadding*2)
local aw=au+av

if aw>at then
ap.UIElements.MenuCanvas.Size=
UDim2.fromOffset(ap.UIElements.MenuCanvas.AbsoluteSize.X,at)
else
ap.UIElements.MenuCanvas.Size=
UDim2.fromOffset(ap.UIElements.MenuCanvas.AbsoluteSize.X,aw)
end
end

function UpdatePosition()
local at=ap.UIElements.Dropdown or ap.DropdownFrame.UIElements.Main
local au=ap.UIElements.MenuCanvas

local av=ah.ViewportSize.Y
-(at.AbsolutePosition.Y+at.AbsoluteSize.Y)
-aq.MenuPadding
-54
local aw=au.AbsoluteSize.Y+aq.MenuPadding

local ax=-54
if av<aw then
ax=aw-av-54
end

au.Position=UDim2.new(
0,
at.AbsolutePosition.X+at.AbsoluteSize.X,
0,
at.AbsolutePosition.Y+at.AbsoluteSize.Y-ax+(aq.MenuPadding*2)
)
end

local at

function as.Display(au)
local av=ap.Values
local aw=""

if ap.Multi then
local ax={}
if typeof(ap.Value)=="table"then
for ay,az in ipairs(ap.Value)do
local aA=typeof(az)=="table"and az.Title or az
ax[aA]=true
end
end

for ay,az in ipairs(av)do
local aA=typeof(az)=="table"and az.Title or az
if ax[aA]then
aw=aw..aA..", "
end
end

if#aw>0 then
aw=aw:sub(1,#aw-2)
end
else
aw=typeof(ap.Value)=="table"and(ap.Value.Title or ap.Value[1])
or ap.Value
or""
end

if ap.UIElements.Dropdown then
ap.UIElements.Dropdown.Frame.Frame.TextLabel.Text=(aw==""and"--"or aw)
end
end

local function Callback(au)
as:Display()
if ap.Locked then
return
end

if ap.Callback then
task.spawn(function()
if ap.Locked then
return
end
ak.SafeCallback(ap.Callback,ap.Value)
end)
else
task.spawn(function()
if ap.Locked then
return
end
ak.SafeCallback(au)
end)
end
end

function as.LockValues(au,av)
if not av then
return
end

for aw,ax in next,ap.Tabs do
if ax and ax.UIElements and ax.UIElements.TabItem then
local ay=ax.Name
local az=false

for aA,aB in next,av do
if ay==aB then
az=true
break
end
end

if az then
am(ax.UIElements.TabItem,0.1,{ImageTransparency=1}):Play()

am(ax.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0.6}):Play()
if ax.UIElements.TabIcon then
am(ax.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0.6}):Play()
end

ax.UIElements.TabItem.Active=false
ax.Locked=true
else
if ax.Selected then
am(ax.UIElements.TabItem,0.1,{ImageTransparency=an}):Play()

am(ax.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0}):Play()
if ax.UIElements.TabIcon then
am(ax.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0}):Play()
end
else
am(ax.UIElements.TabItem,0.1,{ImageTransparency=1}):Play()

am(
ax.UIElements.TabItem.Frame.Title.TextLabel,
0.1,
{TextTransparency=ar=="Dropdown"and 0.4 or 0.05}
):Play()
if ax.UIElements.TabIcon then
am(
ax.UIElements.TabIcon.ImageLabel,
0.1,
{ImageTransparency=ar=="Dropdown"and 0.2 or 0}
):Play()
end
end

ax.UIElements.TabItem.Active=true
ax.Locked=false
end
end
end
end

function as.Refresh(au,av)
if ao.Window.Destroyed then
return
end

for aw,ax in next,ap.UIElements.Menu.Frame.ScrollingFrame:GetChildren()do
if not ax:IsA"UIListLayout"then
ax:Destroy()
end
end

ap.Tabs={}

if ap.SearchBarEnabled then
if not at then
at=aj("Search...","search",ap.UIElements.Menu,nil,function(aw)
for ax,ay in next,ap.Tabs do
if string.find(string.lower(ay.Name),string.lower(aw),1,true)then
ay.UIElements.TabItem.Visible=true
else
ay.UIElements.TabItem.Visible=false
end
RecalculateListSize()
RecalculateCanvasSize()
end
end,true)
at.Size=UDim2.new(1,0,0,aq.SearchBarHeight)
at.Position=UDim2.new(0,0,0,0)
at.Name="SearchBar"
end
end

for aw,ax in next,av do
if ax.Type~="Divider"then
local ay={
Name=typeof(ax)=="table"and ax.Title or ax,
Desc=typeof(ax)=="table"and ax.Desc or nil,
Icon=typeof(ax)=="table"and ax.Icon or nil,
IconSize=typeof(ax)=="table"and ax.IconSize or nil,
Original=ax,
Selected=false,
Locked=typeof(ax)=="table"and ax.Locked or false,
UIElements={},
}
local az
if ay.Icon then
az=ak.Image(ay.Icon,ay.Icon,0,ao.Window.Folder,"Dropdown",true)
az.Size=
UDim2.new(0,ay.IconSize or aq.TabIcon,0,ay.IconSize or aq.TabIcon)
az.ImageLabel.ImageTransparency=ar=="Dropdown"and 0.2 or 0
ay.UIElements.TabIcon=az
end
ay.UIElements.TabItem=ak.NewRoundFrame(
aq.MenuCorner-aq.MenuPadding,
"Squircle",
{
Size=UDim2.new(1,0,0,36),
AutomaticSize=ay.Desc and"Y",
ImageTransparency=1,
Parent=ap.UIElements.Menu.Frame.ScrollingFrame,

ThemeTag={
ImageColor3="DropdownTabBackground",
},
Active=not ay.Locked,
},
{
ak.NewRoundFrame(aq.MenuCorner-aq.MenuPadding,"Glass-1.4",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="DropdownTabBorder",
},
ImageTransparency=1,
Name="Highlight",
},{













}),
al("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
al("UIListLayout",{
Padding=UDim.new(0,aq.TabPadding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
al("UIPadding",{
PaddingTop=UDim.new(0,aq.TabPadding),
PaddingLeft=UDim.new(0,aq.TabPadding),
PaddingRight=UDim.new(0,aq.TabPadding),
PaddingBottom=UDim.new(0,aq.TabPadding),
}),
al("UICorner",{
CornerRadius=UDim.new(0,aq.MenuCorner-aq.MenuPadding),
}),
az,
al("Frame",{
Size=UDim2.new(1,az and-aq.TabPadding-aq.TabIcon or 0,0,0),
BackgroundTransparency=1,
AutomaticSize="Y",
Name="Title",
},{
al("TextLabel",{
Text=ay.Name,
TextXAlignment="Left",
FontFace=Font.new(ak.Font,Enum.FontWeight.Medium),
ThemeTag={
TextColor3="Text",
BackgroundColor3="Text",
},
TextSize=15,
BackgroundTransparency=1,
TextTransparency=ar=="Dropdown"and 0.4 or 0.05,
LayoutOrder=999,
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
}),
al("TextLabel",{
Text=ay.Desc or"",
TextXAlignment="Left",
FontFace=Font.new(ak.Font,Enum.FontWeight.Regular),
ThemeTag={
TextColor3="Text",
BackgroundColor3="Text",
},
TextSize=15,
BackgroundTransparency=1,
TextTransparency=ar=="Dropdown"and 0.6 or 0.35,
LayoutOrder=999,
AutomaticSize="Y",
TextWrapped=true,
Size=UDim2.new(1,0,0,0),
Visible=ay.Desc and true or false,
Name="Desc",
}),
al("UIListLayout",{
Padding=UDim.new(0,aq.TabPadding/3),
FillDirection="Vertical",
}),
}),
}),
},
true
)

if ay.Locked then
ay.UIElements.TabItem.Frame.Title.TextLabel.TextTransparency=0.6
if ay.UIElements.TabIcon then
ay.UIElements.TabIcon.ImageLabel.ImageTransparency=0.6
end
end

if ap.Multi and typeof(ap.Value)=="string"then
for aA,aB in next,ap.Values do
if typeof(aB)=="table"then
if aB.Title==ap.Value then
ap.Value={aB}
end
else
if aB==ap.Value then
ap.Value={ap.Value}
end
end
end
end

if ap.Multi then
local aA=false
if typeof(ap.Value)=="table"then
for aB,b in ipairs(ap.Value)do
local d=typeof(b)=="table"and b.Title or b
if d==ay.Name then
aA=true
break
end
end
end
ay.Selected=aA
else
local aA=typeof(ap.Value)=="table"and ap.Value.Title or ap.Value
ay.Selected=aA==ay.Name
end

if ay.Selected and not ay.Locked then
ay.UIElements.TabItem.ImageTransparency=an

ay.UIElements.TabItem.Frame.Title.TextLabel.TextTransparency=0
if ay.UIElements.TabIcon then
ay.UIElements.TabIcon.ImageLabel.ImageTransparency=0
end
end

ap.Tabs[aw]=ay

as:Display()

if ar=="Dropdown"then
ak.AddSignal(ay.UIElements.TabItem.MouseButton1Click,function()
if ap.Locked or ay.Locked then
return
end

if ap.Multi then
if not ay.Selected then
ay.Selected=true
am(
ay.UIElements.TabItem,
0.1,
{ImageTransparency=an}
):Play()

am(ay.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0}):Play()
if ay.UIElements.TabIcon then
am(ay.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0}):Play()
end
table.insert(ap.Value,ay.Original)
else
if not ap.AllowNone and#ap.Value==1 then
return
end
ay.Selected=false
am(ay.UIElements.TabItem,0.1,{ImageTransparency=1}):Play()

am(ay.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0.4}):Play()
if ay.UIElements.TabIcon then
am(ay.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0.2}):Play()
end

for aA,aB in next,ap.Value do
if typeof(aB)=="table"and(aB.Title==ay.Name)or(aB==ay.Name)then
table.remove(ap.Value,aA)
break
end
end
end
else
for aA,aB in next,ap.Tabs do
am(aB.UIElements.TabItem,0.1,{ImageTransparency=1}):Play()

am(
aB.UIElements.TabItem.Frame.Title.TextLabel,
0.1,
{TextTransparency=0.4}
):Play()
if aB.UIElements.TabIcon then
am(aB.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0.2}):Play()
end
aB.Selected=false
end
ay.Selected=true
am(ay.UIElements.TabItem,0.1,{ImageTransparency=an}):Play()

am(ay.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0}):Play()
if ay.UIElements.TabIcon then
am(ay.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0}):Play()
end
ap.Value=ay.Original
end
Callback()
end)
elseif ar=="Menu"then
if not ay.Locked then
ak.AddSignal(ay.UIElements.TabItem.MouseEnter,function()
am(ay.UIElements.TabItem,0.08,{ImageTransparency=an}):Play()
end)
ak.AddSignal(ay.UIElements.TabItem.InputEnded,function()
am(ay.UIElements.TabItem,0.08,{ImageTransparency=1}):Play()
end)
end
ak.AddSignal(ay.UIElements.TabItem.MouseButton1Click,function()
if ap.Locked or ay.Locked then
return
end
Callback(ax.Callback or function()end)
end)
end

RecalculateCanvasSize()
RecalculateListSize()
else a.load'M'
:New{Parent=ap.UIElements.Menu.Frame.ScrollingFrame}
end
end










ap.UIElements.MenuCanvas.Size=UDim2.new(
0,
ap.MenuWidth+6+6+5+5+18+6+6,
ap.UIElements.MenuCanvas.Size.Y.Scale,
ap.UIElements.MenuCanvas.Size.Y.Offset
)
Callback()

ap.Values=av
end

as:Refresh(ap.Values)

function as.Select(au,av)
if av then
ap.Value=av
else
if ap.Multi then
ap.Value={}
else
ap.Value=nil
end
end
as:Refresh(ap.Values)
end

RecalculateListSize()
RecalculateCanvasSize()

function as.Open(au)
if not ap.Locked then
ap.UIElements.Menu.Visible=true
ap.UIElements.MenuCanvas.Visible=true
ap.UIElements.MenuCanvas.Active=true
ap.UIElements.Menu.Size=UDim2.new(1,0,0,0)
local dt,ot=0,1
pcall(function()
local th=ao.WindUI.Theme
dt=tonumber(ak.GetThemeProperty("DropdownTransparency",th))or 0
ot=tonumber(ak.GetThemeProperty("ElementBorderTransparency",th))or 1
end)
local cv=ap.UIElements.MenuCanvas
local ol=cv:FindFirstChild"GaleDDOutline"
if not ol then
ol=ak.NewRoundFrame(aq.MenuCorner,"SquircleOutline",{Size=UDim2.new(1,0,0,0),ThemeTag={ImageColor3="Outline"},ImageTransparency=1,ZIndex=5})
ol.Name="GaleDDOutline"
ol.Parent=cv
end
local sc=cv:FindFirstChild"GaleScale"
if not sc then
sc=Instance.new"UIScale"
sc.Name="GaleScale"
sc.Parent=cv
end
sc.Scale=0.94
ol.Size=UDim2.new(1,0,0,0)
ol.ImageTransparency=1
am(sc,0.26,{Scale=1},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
am(ol,0.22,{Size=UDim2.new(1,0,1,0),ImageTransparency=ot},Enum.EasingStyle.Quart,Enum.EasingDirection.Out):Play()
am(ap.UIElements.Menu,0.22,{Size=UDim2.new(1,0,1,0),ImageTransparency=dt},Enum.EasingStyle.Quart,Enum.EasingDirection.Out):Play()

task.spawn(function()
task.wait(0.1)
if ap.Locked then
return
end
ap.Opened=true
end)

UpdatePosition()
end
end

function as.Close(au)
ap.Opened=false

am(ap.UIElements.Menu,0.2,{Size=UDim2.new(1,0,0,0),ImageTransparency=1},Enum.EasingStyle.Quart,Enum.EasingDirection.In):Play()
local cv=ap.UIElements.MenuCanvas
local ol=cv:FindFirstChild"GaleDDOutline"
if ol then am(ol,0.2,{Size=UDim2.new(1,0,0,0),ImageTransparency=1},Enum.EasingStyle.Quart,Enum.EasingDirection.In):Play()end
local sc=cv:FindFirstChild"GaleScale"
if sc then am(sc,0.2,{Scale=0.96},Enum.EasingStyle.Quart,Enum.EasingDirection.Out):Play()end
task.spawn(function()
task.wait(0.2)
if not ap.Opened then ap.UIElements.Menu.Visible=false end
end)

task.spawn(function()
task.wait(0.25)
ap.UIElements.MenuCanvas.Visible=false
ap.UIElements.MenuCanvas.Active=false
end)
end

ak.AddSignal(
(
ap.UIElements.Dropdown and ap.UIElements.Dropdown.MouseButton1Click
or ap.DropdownFrame.UIElements.Main.MouseButton1Click
),
function()
as:Open()
end
)

ak.AddSignal(af.InputBegan,function(au)
if
au.UserInputType==Enum.UserInputType.MouseButton1
or au.UserInputType==Enum.UserInputType.Touch
then
local av=ap.UIElements.MenuCanvas
local aw,ax=av.AbsolutePosition,av.AbsoluteSize

local ay=ap.UIElements.Dropdown or ap.DropdownFrame.UIElements.Main
local az=ay.AbsolutePosition
local aA=ay.AbsoluteSize

local aB=ag.X>=az.X
and ag.X<=az.X+aA.X
and ag.Y>=az.Y
and ag.Y<=az.Y+aA.Y

local b=ag.X>=aw.X
and ag.X<=aw.X+ax.X
and ag.Y>=aw.Y
and ag.Y<=aw.Y+ax.Y

if ao.Window.CanDropdown and ap.Opened and not aB and not b then
as:Close()
end
end
end)

ak.AddSignal(
ap.UIElements.Dropdown and ap.UIElements.Dropdown:GetPropertyChangedSignal"AbsolutePosition"
or ap.DropdownFrame.UIElements.Main:GetPropertyChangedSignal"AbsolutePosition",
UpdatePosition
)

return as
end

return aa end function a.O()

local aa=(cloneref or clonereference or function(aa)
return aa
end)

aa(game:GetService"UserInputService")
aa(game:GetService"Players").LocalPlayer:GetMouse()local ae=
aa(game:GetService"Workspace").CurrentCamera

local af=a.load'd'
local ag=af.New local ah=
af.Tween

local ai=a.load'w'.New local aj=a.load'n'
.New
local ak=a.load'N'.New local al=

workspace.CurrentCamera

local am={
UICorner=10,
UIPadding=12,
MenuCorner=15,
MenuPadding=5,
TabPadding=10,
SearchBarHeight=39,
TabIcon=18,
}

function am.New(an,ao)
local ap={
__type="Dropdown",
Title=ao.Title or"Dropdown",
Desc=ao.Desc or nil,
Locked=ao.Locked or false,
LockedTitle=ao.LockedTitle,
Values=ao.Values or{},
MenuWidth=ao.MenuWidth or 180,
Value=ao.Value,
AllowNone=ao.AllowNone,
SearchBarEnabled=ao.SearchBarEnabled==nil and #(ao.Values or{})>5 or ao.SearchBarEnabled==true,
Multi=ao.Multi,
Callback=ao.Callback or nil,

UIElements={},

Opened=false,
Tabs={},

Width=150,
}

if ap.Multi and not ap.Value then
ap.Value={}
end
if ap.Values and typeof(ap.Value)=="number"then
ap.Value=ap.Values[ap.Value]
end

ap.DropdownFrame=a.load'C'{
Title=ap.Title,
Desc=ap.Desc,
Parent=ao.Parent,
TextOffset=ap.Width,
Hover=false,
Tab=ao.Tab,
Index=ao.Index,
Window=ao.Window,
ElementTable=ap,
ParentConfig=ao,
Tags=ao.Tags,
}

do
ap.UIElements.Dropdown=
ai("",nil,ap.DropdownFrame.UIElements.Main,nil,ao.Window.NewElements and 12 or 10)

ap.UIElements.Dropdown.Frame.Frame.TextLabel.TextTruncate="AtEnd"
ap.UIElements.Dropdown.Frame.Frame.TextLabel.Size=
UDim2.new(1,ap.UIElements.Dropdown.Frame.Frame.TextLabel.Size.X.Offset-18-12-12,0,0)

ap.UIElements.Dropdown.Size=UDim2.new(0,ap.Width,0,36)
ap.UIElements.Dropdown.Position=UDim2.new(1,0,ao.Window.NewElements and 0 or 0.5,0)
ap.UIElements.Dropdown.AnchorPoint=Vector2.new(1,ao.Window.NewElements and 0 or 0.5)
local mf=ap.DropdownFrame.UIElements.Main
local tf=ap.DropdownFrame.UIElements.Container and ap.DropdownFrame.UIElements.Container:FindFirstChild"TitleFrame"
local function Fit()
local w=math.clamp(math.floor(mf.AbsoluteSize.X*0.42),90,ap.Width)
ap.UIElements.Dropdown.Size=UDim2.new(0,w,0,36)
if tf then tf.Size=UDim2.new(1,-w,0,0)end
end
af.AddSignal(mf:GetPropertyChangedSignal"AbsoluteSize",Fit)
task.defer(Fit)





end

ap.DropdownMenu=ak(ao,ap,am,"Dropdown")

ap.Display=ap.DropdownMenu.Display
ap.Refresh=ap.DropdownMenu.Refresh
ap.Select=ap.DropdownMenu.Select
ap.Open=ap.DropdownMenu.Open
ap.Close=ap.DropdownMenu.Close

ag("ImageLabel",{
Image=af.Icon"chevrons-up-down"[1],
ImageRectOffset=af.Icon"chevrons-up-down"[2].ImageRectPosition,
ImageRectSize=af.Icon"chevrons-up-down"[2].ImageRectSize,
Size=UDim2.new(0,18,0,18),
Position=UDim2.new(1,ap.UIElements.Dropdown and-12 or 0,0.5,0),
ThemeTag={
ImageColor3="Icon",
},
AnchorPoint=Vector2.new(1,0.5),
Parent=ap.UIElements.Dropdown and ap.UIElements.Dropdown.Frame
or ap.DropdownFrame.UIElements.Main,
})

function ap.Lock(aq)
ap.Locked=true
if ap.Opened or ap.UIElements.MenuCanvas.Visible then
ap:Close()
end
return ap.DropdownFrame:Lock(ap.LockedTitle)
end
function ap.Unlock(aq)
ap.Locked=false
return ap.DropdownFrame:Unlock()
end

if ap.Locked then
ap:Lock()
end

return ap.__type,ap
end

return am end function a.P()




local aa={}
local af={
lua={
"and",
"break",
"or",
"else",
"elseif",
"if",
"then",
"until",
"repeat",
"while",
"do",
"for",
"in",
"end",
"local",
"return",
"function",
"export",
},
rbx={
"game",
"workspace",
"script",
"math",
"string",
"table",
"task",
"wait",
"select",
"next",
"Enum",
"tick",
"assert",
"shared",
"loadstring",
"tonumber",
"tostring",
"type",
"typeof",
"unpack",
"Instance",
"CFrame",
"Vector3",
"Vector2",
"Color3",
"UDim",
"UDim2",
"Ray",
"BrickColor",
"OverlapParams",
"RaycastParams",
"Axes",
"Random",
"Region3",
"Rect",
"TweenInfo",
"collectgarbage",
"not",
"utf8",
"pcall",
"xpcall",
"_G",
"setmetatable",
"getmetatable",
"os",
"pairs",
"ipairs",
},
operators={
"#",
"+",
"-",
"*",
"%",
"/",
"^",
"=",
"~",
"=",
"<",
">",
},
}

local ag={
numbers=Color3.fromHex"#FAB387",
boolean=Color3.fromHex"#FAB387",
operator=Color3.fromHex"#94E2D5",
lua=Color3.fromHex"#CBA6F7",
rbx=Color3.fromHex"#F38BA8",
str=Color3.fromHex"#A6E3A1",
comment=Color3.fromHex"#9399B2",
null=Color3.fromHex"#F38BA8",
call=Color3.fromHex"#89B4FA",
self_call=Color3.fromHex"#89B4FA",
local_property=Color3.fromHex"#CBA6F7",
}

local function createKeywordSet(ai)
local ak={}
for al,am in ipairs(ai)do
ak[am]=true
end
return ak
end

local ai=createKeywordSet(af.lua)
local ak=createKeywordSet(af.rbx)
local al=createKeywordSet(af.operators)

local function getHighlight(am,an)
local ao=am[an]

if ag[ao.."_color"]then
return ag[ao.."_color"]
end

if tonumber(ao)then
return ag.numbers
elseif ao=="nil"then
return ag.null
elseif ao:sub(1,2)=="--"then
return ag.comment
elseif al[ao]then
return ag.operator
elseif ai[ao]then
return ag.lua
elseif ak[ao]then
return ag.rbx
elseif ao:sub(1,1)=='"'or ao:sub(1,1)=="'"then
return ag.str
elseif ao=="true"or ao=="false"then
return ag.boolean
end

if am[an+1]=="("then
if am[an-1]==":"then
return ag.self_call
end

return ag.call
end

if am[an-1]=="."then
if am[an-2]=="Enum"then
return ag.rbx
end

return ag.local_property
end
end

function aa.run(am,an)
if an~=nil then
for ao,ap in next,an do
ag[ao]=ap
end
end

local ao={}
local ap=""

local aq=false
local ar=false
local as=false

for at=1,#am do
local au=am:sub(at,at)

if ar then
if au=="\n"and not as then
table.insert(ao,ap)
table.insert(ao,au)
ap=""

ar=false
elseif am:sub(at-1,at)=="]]"and as then
ap=ap.."]"

table.insert(ao,ap)
ap=""

ar=false
as=false
else
ap=ap..au
end
elseif aq then
if au==aq and am:sub(at-1,at-1)~="\\"or au=="\n"then
ap=ap..au
aq=false
else
ap=ap..au
end
else
if am:sub(at,at+1)=="--"then
table.insert(ao,ap)
ap="-"
ar=true
as=am:sub(at+2,at+3)=="[["
elseif au=='"'or au=="'"then
table.insert(ao,ap)
ap=au
aq=au
elseif al[au]then
table.insert(ao,ap)
table.insert(ao,au)
ap=""
elseif au:match"[%w_]"then
ap=ap..au
else
table.insert(ao,ap)
table.insert(ao,au)
ap=""
end
end
end

table.insert(ao,ap)

local at={}

for au,av in ipairs(ao)do
local aw=getHighlight(ao,au)

if aw then
local ax=string.format(
'<font color = "#%s">%s</font>',
aw:ToHex(),
av:gsub("<","&lt;"):gsub(">","&gt;")
)

table.insert(at,ax)
else
table.insert(at,av)
end
end

return table.concat(at)
end

return aa end function a.Q()

local aa={}

local af=a.load'd'
local ag=af.New
local ai=af.Tween

local ak=a.load'P'

function aa.New(al,am,an,ao,ap)
local aq={
Radius=am.ElementConfig.UICorner,
Padding=am.NewElements and am.ElementConfig.UIPadding+4 or am.ElementConfig.UIPadding,

CodeFrame=nil,
}

local ar=ag("TextLabel",{
Text="",
TextColor3=Color3.fromHex"#CDD6F4",
TextTransparency=0,
TextSize=al.CodeSize,
TextWrapped=false,
LineHeight=1.15,
RichText=true,
TextXAlignment="Left",
Size=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
AutomaticSize="XY",
},{
ag("UIPadding",{
PaddingTop=UDim.new(0,aq.Padding+3),
PaddingLeft=UDim.new(0,aq.Padding+3),
PaddingRight=UDim.new(0,aq.Padding+3),
PaddingBottom=UDim.new(0,aq.Padding+3),
}),
})
ar.Font="Code"

local as=ag("ScrollingFrame",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
AutomaticCanvasSize=al.Height~=nil and"XY"or"X",
ScrollingDirection=al.Height~=nil and"XY"or"X",
ElasticBehavior="Never",
CanvasSize=UDim2.new(0,0,0,0),
ScrollBarThickness=0,
},{
ar,
})

local at=al.CanCopied
and ag("TextButton",{
BackgroundTransparency=1,
Size=UDim2.new(0,35,0,35),
Position=UDim2.new(1,-aq.Padding/2,0,aq.Padding/2),
AnchorPoint=Vector2.new(1,0),
Visible=ao and true or false,
},{
af.NewRoundFrame(aq.Radius-4,"Squircle",{



ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=1,
Size=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Button",
},{
ag("UIScale",{
Scale=1,
}),
ag("ImageLabel",{
Image=af.Icon"copy"[1],
ImageRectSize=af.Icon"copy"[2].ImageRectSize,
ImageRectOffset=af.Icon"copy"[2].ImageRectPosition,
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Size=UDim2.new(0,12,0,12),



ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=0.1,
}),
}),
})
or nil

local au,av=af.NewRoundFrame(aq.Radius,"SquircleOutline",{
Size=UDim2.new(1,0,1,0),



ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=0.955,
Visible=false,
})

local aw,ax=af.NewRoundFrame(aq.Radius,"Squircle-TL-TR",{



ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=0.96,
Size=UDim2.new(1,0,0,20+(aq.Padding*2)),
Visible=al.Title and true or false,
},{










ag("TextLabel",{
Text=al.Title,



TextColor3=Color3.fromHex"#ffffff",
TextTransparency=0.2,
TextSize=18,
AutomaticSize="Y",
FontFace=Font.new(af.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
BackgroundTransparency=1,
TextTruncate="AtEnd",
Size=UDim2.new(1,at and-20-(aq.Padding*2),0,0),
}),
ag("UIPadding",{

PaddingLeft=UDim.new(0,aq.Padding+3),
PaddingRight=UDim.new(0,aq.Padding+3),

}),
ag("UIListLayout",{
Padding=UDim.new(0,aq.Padding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
})

local ay,az=af.NewRoundFrame(aq.Radius,"Squircle",{



ImageColor3=Color3.fromHex"#212121",
ImageTransparency=0.035,
Size=al.Height~=nil
and UDim2.new(1,0,al.Height.Scale,al.Height.Offset==0 and-40 or al.Height.Offset)
or UDim2.new(1,0,0,20+(aq.Padding*2)),
AutomaticSize=al.Height~=nil and"None"or"Y",
Parent=an,
},{
au,
ag("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,al.Height~=nil and 1 or 0,0),
AutomaticSize=al.Height~=nil and"None"or"Y",
},{
aw,
as,
ag("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
}),
at,
},nil,true)

aq.CodeFrame=ay
aq.CodeFrameModule=az
aq.OutlineFrame=au
aq.OutlineFrameModule=av
aq.TopbarFrame=aw
aq.TopbarFrameModule=ax

af.AddSignal(ar:GetPropertyChangedSignal"TextBounds",function()
if al.Height~=nil then
as.Size=UDim2.new(1,0,1,al.Title~=nil and-(20+(aq.Padding*2))or nil)
else
as.Size=
UDim2.new(1,0,0,(ar.TextBounds.Y/(ap or 1))+((aq.Padding+3)*2))
end
end)

function aq.Set(aA)
ar.Text=ak.run(aA,al.CodeTheme)
end

function aq.Destroy()
ay:Destroy()
aq=nil
end

aq.Set(al.Code)

if at then
af.AddSignal(at.InputBegan,function(aA:InputObject)
if
aA.UserInputType==Enum.UserInputType.MouseButton1
or aA.UserInputType==Enum.UserInputType.Touch
then
ai(at.Button,0.05,{ImageTransparency=0.95}):Play()
ai(at.Button.UIScale,0.05,{Scale=0.9}):Play()
end
end)
af.AddSignal(at.InputEnded,function()
ai(at.Button,0.08,{ImageTransparency=1}):Play()
ai(at.Button.UIScale,0.08,{Scale=1}):Play()
end)
af.AddSignal(at.MouseButton1Click,function()
if ao then
ao()
local aA=af.Icon"check"
at.Button.ImageLabel.Image=aA[1]
at.Button.ImageLabel.ImageRectSize=aA[2].ImageRectSize
at.Button.ImageLabel.ImageRectOffset=aA[2].ImageRectPosition

task.delay(1,function()
local aB=af.Icon"copy"
at.Button.ImageLabel.Image=aB[1]
at.Button.ImageLabel.ImageRectSize=aB[2].ImageRectSize
at.Button.ImageLabel.ImageRectOffset=aB[2].ImageRectPosition
end)
end
end)
end

return aq
end

return aa end function a.R()

local aa=a.load'd'local af=
aa.New


local ag=a.load'Q'

local ai={}

function ai.New(ak,al)
local am={
__type="Code",
Title=al.Title,
Code=al.Code,
CodeSize=al.CodeSize or 18,
Height=al.Height,
CodeTheme=al.CodeTheme,
Locked=false,
CanCopied=al.CanCopied~=false,
OnCopy=al.OnCopy,

Index=al.Index,
}

local an=not am.Locked











local ao=ag.New(am,al.Window,al.Parent,function()
if an then
local ao=am.Title or"code"
local ap,aq=pcall(function()
if toclipboard then
toclipboard(am.Code)
end
if setclipboard then
setclipboard(am.Code)
end

if am.OnCopy then
am.OnCopy()
end
end)
if not ap then
al.WindUI:Notify{
Title="Error",
Content="The "..ao.." is not copied. Error: "..aq,
Icon="x",
Duration=5,
}
end
end
end,al.WindUI.UIScale)

function am.SetCode(ap,aq)
ao.Set(aq)
am.Code=aq
end

function am.Set(ap,aq)
return am.SetCode(aq)
end

function am.Destroy(ap)
ao.Destroy()
am=nil
end

function am.UpdateShape(ap)
if al.Window.NewElements then
local aq=aa:GetElementPosition(
ap.Elements,
am.Index,
al.ParentType=="HStack"or al.ParentType=="Group"
)

if aq and ao.CodeFrameModule then
ao.CodeFrameModule:SetType(aq)

print(aq)
ao.TopbarFrameModule:SetType(
table.find({"Squircle-BL-BR","SquircleH-BL-BR"},aq)~=nil and"Square"or aq
)
end
end
end

am.UIElements={Main=ao.CodeFrame}
am.ElementFrame=ao.CodeFrame

return am.__type,am
end

return ai end function a.S()

local aa=a.load'd'
local af=aa.New local ag=
aa.Tween

local ai=(cloneref or clonereference or function(ai)
return ai
end)

local ak=ai(game:GetService"UserInputService")
ai(game:GetService"TouchInputService")
local al=ai(game:GetService"RunService")
local am=ai(game:GetService"Players")local an=

al.RenderStepped
local ao=am.LocalPlayer
local ap=ao:GetMouse()

local aq=a.load'm'.New
local ar=a.load'n'.New

local as={
UICorner=9,

}

local at

function as.Colorpicker(au,av,aw,ax,ay)
local az={
__type="Colorpicker",
Title=av.Title,
Desc=av.Desc,
Default=av.Value or av.Default,
Callback=av.Callback,
Transparency=av.Transparency,
UIElements=av.UIElements,

TextPadding=10,
}

local aA={}
local aB=az.Transparency~=nil

function az.SetHSVFromRGB(b,d)
local f,g,h=Color3.toHSV(d)
az.Hue=f
az.Sat=g
az.Vib=h
end

az:SetHSVFromRGB(az.Default)

local b=a.load'o'
local d=b.Create(nil,"Dialog",aw,ax,aw.UIElements.Main.Main)

az.ColorpickerFrame=d

d.UIElements.Main.Size=UDim2.new(1,0,0,0)



local f,g,h=az.Hue,az.Sat,az.Vib

az.UIElements.Title=af("TextLabel",{
Text=az.Title,
TextSize=20,
FontFace=Font.new(aa.Font,Enum.FontWeight.SemiBold),
TextXAlignment="Left",
Size=UDim2.new(0,0,0,0),
AutomaticSize="Y",
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
Parent=d.UIElements.Main,
},{
af("UIPadding",{
PaddingTop=UDim.new(0,az.TextPadding/2),
PaddingLeft=UDim.new(0,az.TextPadding/2),
PaddingRight=UDim.new(0,az.TextPadding/2),
PaddingBottom=UDim.new(0,az.TextPadding/2),
}),
})





local i=af("Frame",{
Size=UDim2.new(1,0,1,0),
Position=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
})

local l=af("Frame",{
Size=UDim2.new(0,14,0,14),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0,0),
Parent=i,
BackgroundColor3=az.Default,
},{
af("UIStroke",{
Thickness=2,
Transparency=0.1,
ThemeTag={
Color="Text",
},
}),
af("UICorner",{
CornerRadius=UDim.new(1,0),
}),
})

az.UIElements.SatVibMap=af("ImageLabel",{
Size=UDim2.fromOffset(160,158),
Position=UDim2.fromOffset(0,40+az.TextPadding),
Image="rbxassetid://4155801252",
BackgroundColor3=Color3.fromHSV(f,1,1),
BackgroundTransparency=0,
Parent=d.UIElements.Main,
},{
af("UICorner",{
CornerRadius=UDim.new(0,8),
}),
aa.NewRoundFrame(8,"SquircleOutline",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.85,
ZIndex=99999,
},{
af("UIGradient",{
Rotation=45,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
},
}),
}),

l,
})

az.UIElements.Inputs=af("Frame",{
AutomaticSize="XY",
Size=UDim2.new(0,0,0,0),
Position=UDim2.fromOffset(
aB and 240 or 210,
40+az.TextPadding
),
BackgroundTransparency=1,
Parent=d.UIElements.Main,
},{
af("UIListLayout",{
Padding=UDim.new(0,4),
FillDirection="Vertical",
}),
})





local m=af("Frame",{
BackgroundColor3=az.Default,
Size=UDim2.fromScale(1,1),
BackgroundTransparency=az.Transparency,
},{
af("UICorner",{
CornerRadius=UDim.new(0,8),
}),
})

af("ImageLabel",{
Image="http://www.roblox.com/asset/?id=14204231522",
ImageTransparency=0.45,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.fromOffset(40,40),
BackgroundTransparency=1,
Position=UDim2.fromOffset(85,208+az.TextPadding),
Size=UDim2.fromOffset(75,24),
Parent=d.UIElements.Main,
},{
af("UICorner",{
CornerRadius=UDim.new(0,8),
}),
aa.NewRoundFrame(8,"SquircleOutline",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.85,
ZIndex=99999,
},{
af("UIGradient",{
Rotation=60,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
},
}),
}),







m,
})

local p=af("Frame",{
BackgroundColor3=az.Default,
Size=UDim2.fromScale(1,1),
BackgroundTransparency=0,
ZIndex=9,
},{
af("UICorner",{
CornerRadius=UDim.new(0,8),
}),
})

af("ImageLabel",{
Image="http://www.roblox.com/asset/?id=14204231522",
ImageTransparency=0.45,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.fromOffset(40,40),
BackgroundTransparency=1,
Position=UDim2.fromOffset(0,208+az.TextPadding),
Size=UDim2.fromOffset(75,24),
Parent=d.UIElements.Main,
},{
af("UICorner",{
CornerRadius=UDim.new(0,8),
}),







aa.NewRoundFrame(8,"SquircleOutline",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.85,
ZIndex=99999,
},{
af("UIGradient",{
Rotation=60,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
},
}),
}),
p,
})

local r={}

for u=0,1,0.1 do
table.insert(r,ColorSequenceKeypoint.new(u,Color3.fromHSV(u,1,1)))
end

local u=af("UIGradient",{
Color=ColorSequence.new(r),
Rotation=90,
})

local v=af("Frame",{
Size=UDim2.new(0,14,0,14),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0,0),
Parent=i,


BackgroundColor3=az.Default,
},{
af("UIStroke",{
Thickness=2,
Transparency=0.1,
ThemeTag={
Color="Text",
},
}),
af("UICorner",{
CornerRadius=UDim.new(1,0),
}),
})

local x=af("Frame",{
Size=UDim2.fromOffset(6,192),
Position=UDim2.fromOffset(180,40+az.TextPadding),
Parent=d.UIElements.Main,
},{
af("UICorner",{
CornerRadius=UDim.new(1,0),
}),
u,
i,
})

local function CreateNewInput(z,A)
local B=ar(z,nil,az.UIElements.Inputs,nil,nil,nil,nil,nil,true)

af("TextLabel",{
BackgroundTransparency=1,
TextTransparency=0.4,
TextSize=17,
FontFace=Font.new(aa.Font,Enum.FontWeight.Regular),
AutomaticSize="XY",
ThemeTag={
TextColor3="Placeholder",
},
AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,-12,0.5,0),
Parent=B.Frame,
Text=z,
})

af("UIScale",{
Parent=B,
Scale=0.85,
})

B.Frame.Frame.TextBox.Text=A
B.Size=UDim2.new(0,150,0,42)

return B
end

local function ToRGB(z)
return{
R=math.floor(z.R*255),
G=math.floor(z.G*255),
B=math.floor(z.B*255),
}
end

local z=CreateNewInput("Hex","#"..az.Default:ToHex())

local A=CreateNewInput("Red",ToRGB(az.Default).R)
local B=CreateNewInput("Green",ToRGB(az.Default).G)
local C=CreateNewInput("Blue",ToRGB(az.Default).B)
local F
if aB then
F=CreateNewInput("Alpha",((1-az.Transparency)*100).."%")
end

local G=af("Frame",{
Size=UDim2.new(0,0,0,40),
AutomaticSize="Y",
Position=UDim2.new(0,0,0,254+az.TextPadding),
BackgroundTransparency=1,
Parent=d.UIElements.Main,
LayoutOrder=4,
},{
af("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Horizontal",
HorizontalAlignment="Right",
}),






})

aa.AddSignal(d.UIElements.Main:GetPropertyChangedSignal"AbsoluteSize",function()
az.UIElements.Title.Size=UDim2.new(
0,
d.UIElements.Main.AbsoluteSize.X/av.UIScale-(d.UIPadding*2),
0,
0
)
G.Size=UDim2.new(
0,
d.UIElements.Main.AbsoluteSize.X/av.UIScale-d.UIPadding*2,
0,
40
)
end)

local H={
{
Title="Cancel",
Variant="Secondary",
Callback=function()
av.IsShowed=false
for H,J in next,aA do
J:Disconnect()
end
aA={}
end,
},
{
Title="Apply",

Variant="Primary",
Callback=function()
av.IsShowed=false
for H,J in next,aA do
J:Disconnect()
end
aA={}

ay(Color3.fromHSV(az.Hue,az.Sat,az.Vib),az.Transparency)
end,
},
}

for J,L in next,H do
local M=aq(
L.Title,
L.Icon,
L.Callback,
L.Variant,
G,
d,
true
)
M.Size=UDim2.new(0.5,-3,0,40)
M.AutomaticSize="None"
end

local J,L,M
if aB then
local N=af("Frame",{
Size=UDim2.new(1,0,1,0),
Position=UDim2.fromOffset(0,0),
BackgroundTransparency=1,
})

L=af("ImageLabel",{
Size=UDim2.new(0,14,0,14),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0,0),
ThemeTag={
BackgroundColor3="Text",
},
Parent=N,
},{
af("UIStroke",{
Thickness=2,
Transparency=0.1,
ThemeTag={
Color="Text",
},
}),
af("UICorner",{
CornerRadius=UDim.new(1,0),
}),
})

M=af("Frame",{
Size=UDim2.fromScale(1,1),
},{
af("UIGradient",{
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0),
NumberSequenceKeypoint.new(1,1),
},
Rotation=270,
}),
af("UICorner",{
CornerRadius=UDim.new(0,6),
}),
})

J=af("Frame",{
Size=UDim2.fromOffset(6,192),
Position=UDim2.fromOffset(210,40+az.TextPadding),
Parent=d.UIElements.Main,
BackgroundTransparency=1,
},{
af("UICorner",{
CornerRadius=UDim.new(1,0),
}),
af("ImageLabel",{
Image="rbxassetid://14204231522",
ImageTransparency=0.45,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.fromOffset(40,40),
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
},{
af("UICorner",{
CornerRadius=UDim.new(1,0),
}),
}),
M,
N,
})
end

function az.Round(N,O,P)
if P==0 then
return math.floor(O)
end
O=tostring(O)
return O:find"%."and tonumber(O:sub(1,O:find"%."+P))or O
end

function az.Update(N,O,P)
if O then
f,g,h=Color3.toHSV(O)
else
f,g,h=az.Hue,az.Sat,az.Vib
end

az.UIElements.SatVibMap.BackgroundColor3=Color3.fromHSV(f,1,1)
l.Position=UDim2.new(g,0,1-h,0)
l.BackgroundColor3=Color3.fromHSV(f,g,h)
p.BackgroundColor3=Color3.fromHSV(f,g,h)
v.BackgroundColor3=Color3.fromHSV(f,1,1)
v.Position=UDim2.new(0.5,0,f,0)

z.Frame.Frame.TextBox.Text="#"..Color3.fromHSV(f,g,h):ToHex()
A.Frame.Frame.TextBox.Text=ToRGB(Color3.fromHSV(f,g,h)).R
B.Frame.Frame.TextBox.Text=ToRGB(Color3.fromHSV(f,g,h)).G
C.Frame.Frame.TextBox.Text=ToRGB(Color3.fromHSV(f,g,h)).B

if P or aB then
p.BackgroundTransparency=az.Transparency or P
M.BackgroundColor3=Color3.fromHSV(f,g,h)
L.BackgroundColor3=Color3.fromHSV(f,g,h)
L.BackgroundTransparency=az.Transparency or P
L.Position=UDim2.new(0.5,0,1-az.Transparency or P,0)
F.Frame.Frame.TextBox.Text=az:Round(
(1-az.Transparency or P)*100,
0
).."%"
end
end

az:Update(az.Default,az.Transparency)

local function GetRGB()
local N=Color3.fromHSV(az.Hue,az.Sat,az.Vib)
return{R=math.floor(N.r*255),G=math.floor(N.g*255),B=math.floor(N.b*255)}
end



local function clamp(N,O,P)
return math.clamp(tonumber(N)or 0,O,P)
end

table.insert(
aA,
aa.AddSignal(z.Frame.Frame.TextBox.FocusLost,function(N)
if N then
local O=z.Frame.Frame.TextBox.Text:gsub("#","")
local P,Q=pcall(Color3.fromHex,O)
if P and typeof(Q)=="Color3"then
az.Hue,az.Sat,az.Vib=Color3.toHSV(Q)
az:Update()
az.Default=Q
end
end
end)
)

local function updateColorFromInput(N,O)
aa.AddSignal(N.Frame.Frame.TextBox.FocusLost,function(P)
if P then
local Q=N.Frame.Frame.TextBox
local R=GetRGB()
local S=clamp(Q.Text,0,255)
Q.Text=tostring(S)

R[O]=S
local T=Color3.fromRGB(R.R,R.G,R.B)
az.Hue,az.Sat,az.Vib=Color3.toHSV(T)
az:Update()
end
end)
end

updateColorFromInput(A,"R")
updateColorFromInput(B,"G")
updateColorFromInput(C,"B")

if aB then
aa.AddSignal(F.Frame.Frame.TextBox.FocusLost,function(N)
if N then
local O=F.Frame.Frame.TextBox
local P=clamp(O.Text,0,100)
O.Text=tostring(P)

az.Transparency=1-P*0.01
az:Update(nil,az.Transparency)
end
end)
end



local function UpdateSatVib(N,O)
local P=N.AbsolutePosition.X
local Q=P+N.AbsoluteSize.X
local R=N.AbsolutePosition.Y
local S=R+N.AbsoluteSize.Y

local T=math.clamp(ap.X,P,Q)
local U=math.clamp(ap.Y,R,S)

O.Sat=(T-P)/(Q-P)
O.Vib=1-((U-R)/(S-R))

O:Update()
end

local function UpdateHue(N,O)
local P=N.AbsolutePosition.Y
local Q=P+N.AbsoluteSize.Y

local R=math.clamp(ap.Y,P,Q)

O.Hue=(R-P)/(Q-P)

O:Update()
end

local function UpdateTransparency(N,O)
local P=N.AbsolutePosition.Y
local Q=P+N.AbsoluteSize.Y

local R=math.clamp(ap.Y,P,Q)

O.Transparency=1-((R-P)/(Q-P))

O:Update()
end

local N=ax.GenerateGUID()

table.insert(
aA,
ak.InputChanged:Connect(function(O)
if
O.UserInputType~=Enum.UserInputType.MouseMovement
and O.UserInputType~=Enum.UserInputType.Touch
then
return
end

if at=="SatVib"then
UpdateSatVib(az.UIElements.SatVibMap,az)
elseif at=="Hue"then
UpdateHue(x,az)
elseif at=="Transparency"then
UpdateTransparency(J,az)
end
end)
)

table.insert(
aA,
az.UIElements.SatVibMap.InputBegan:Connect(function(O)
if
O.UserInputType~=Enum.UserInputType.MouseButton1
and O.UserInputType~=Enum.UserInputType.Touch
then
return
end

if ax.CurrentInput and ax.CurrentInput~=N then
return
end
ax.CurrentInput=N

if at and at~="SatVib"then
return
end

at="SatVib"

UpdateSatVib(az.UIElements.SatVibMap,az)
end)
)

table.insert(
aA,
x.InputBegan:Connect(function(O)
if
O.UserInputType~=Enum.UserInputType.MouseButton1
and O.UserInputType~=Enum.UserInputType.Touch
then
return
end

if ax.CurrentInput and ax.CurrentInput~=N then
return
end
ax.CurrentInput=N

if at and at~="Hue"then
return
end

at="Hue"

UpdateHue(x,az)
end)
)

if J then
table.insert(
aA,
J.InputBegan:Connect(function(O)
if
O.UserInputType~=Enum.UserInputType.MouseButton1
and O.UserInputType~=Enum.UserInputType.Touch
then
return
end

if ax.CurrentInput and ax.CurrentInput~=N then
return
end
ax.CurrentInput=N

if at and at~="Transparency"then
return
end

at="Transparency"

UpdateTransparency(J,az)
end)
)
end

table.insert(
aA,
ak.InputEnded:Connect(function(O)
at=nil

if ax.CurrentInput and ax.CurrentInput~=N then
return
end
ax.CurrentInput=nil
end)
)

return az
end

function as.New(au,av)
local aw={
__type="Colorpicker",
Title=av.Title or"Colorpicker",
Desc=av.Desc or nil,
Locked=av.Locked or false,
LockedTitle=av.LockedTitle,
Default=av.Default or Color3.new(1,1,1),
Callback=av.Callback or function()end,

UIScale=av.UIScale,
Transparency=av.Transparency,
UIElements={},

IsShowed=false,
}

local ax=true



aw.ColorpickerFrame=a.load'C'{
Title=aw.Title,
Desc=aw.Desc,
Parent=av.Parent,
TextOffset=40,
Hover=false,
Tab=av.Tab,
Index=av.Index,
Window=av.Window,
ElementTable=aw,
ParentConfig=av,
Tags=av.Tags,
}

aw.UIElements.Colorpicker=aa.NewRoundFrame(as.UICorner,"Squircle",{
ImageTransparency=0,
Active=true,
ImageColor3=aw.Default,
Parent=aw.ColorpickerFrame.UIElements.Main,
Size=UDim2.new(0,26,0,26),
AnchorPoint=Vector2.new(1,0),
Position=UDim2.new(1,0,0,0),
ZIndex=2,
},{
aa.NewRoundFrame(as.UICorner,"SquircleGlass",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Outline",
},
ImageTransparency=0.55,
}),
},true)

function aw.Lock(ay)
aw.Locked=true
ax=false
return aw.ColorpickerFrame:Lock(aw.LockedTitle)
end
function aw.Unlock(ay)
aw.Locked=false
ax=true
return aw.ColorpickerFrame:Unlock()
end

if aw.Locked then
aw:Lock()
end

function aw.Update(ay,az,aA)
aw.UIElements.Colorpicker.ImageTransparency=aA or 0
aw.UIElements.Colorpicker.ImageColor3=az
aw.Default=az
if aA then
aw.Transparency=aA
end
end

function aw.Set(ay,az,aA)
return aw:Update(az,aA)
end

aa.AddSignal(aw.UIElements.Colorpicker.MouseButton1Click,function()
if ax and not aw.IsShowed then
aw.IsShowed=true

as:Colorpicker(aw,av.Window,av.WindUI,function(ay,az)
aw:Update(ay,az)
aw.Default=ay
aw.Transparency=az
aa.SafeCallback(aw.Callback,ay,az)
end).ColorpickerFrame
:Open()
end
end)

return aw.__type,aw
end

return as end function a.T()

local aa=a.load'd'
local af=aa.New
local ai=aa.Tween

local ak={}

function ak.New(al,am)
local an={
__type="Section",
Title=am.Title or"Section",
Desc=am.Desc,
Icon=am.Icon,
IconThemed=am.IconThemed,
TextXAlignment=am.TextXAlignment or"Left",
TextSize=am.TextSize or 19,
DescTextSize=am.DescTextSize or 16,
Box=am.Box or false,
BoxBorder=am.BoxBorder or false,
FontWeight=am.FontWeight or Enum.FontWeight.SemiBold,
DescFontWeight=am.DescFontWeight or Enum.FontWeight.Medium,
TextTransparency=am.TextTransparency or 0.05,
DescTextTransparency=am.DescTextTransparency or 0.4,
Opened=am.Opened~=false,
UIElements={},

HeaderSize=48,
IconSize=20,
Padding=10,

Elements={},

Expandable=false,
}

local ao

function an.SetIcon(ap,aq)
an.Icon=aq or nil
if ao then
ao:Destroy()
end
if aq then
ao=aa.Image(
aq,
aq..":"..an.Title,
0,
am.Window.Folder,
an.__type,
true,
an.IconThemed,
"SectionIcon"
)
ao.Size=UDim2.new(0,an.IconSize,0,an.IconSize)
end
end

local ap=af("Frame",{
Size=UDim2.new(0,an.IconSize,0,an.IconSize),
BackgroundTransparency=1,
Visible=false,
},{
af("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Image=aa.Icon"chevron-down"[1],
ImageRectSize=aa.Icon"chevron-down"[2].ImageRectSize,
ImageRectOffset=aa.Icon"chevron-down"[2].ImageRectPosition,
ThemeTag={
ImageTransparency="SectionExpandIconTransparency",
ImageColor3="SectionExpandIcon",
},
}),
})

if an.Icon then
an:SetIcon(an.Icon)
end

local aq=af("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
af("UIListLayout",{
FillDirection="Vertical",
HorizontalAlignment=an.TextXAlignment,
VerticalAlignment="Center",
Padding=UDim.new(0,4),
}),
})

local ar,as

local function createTitle(at,au)
return af("TextLabel",{
BackgroundTransparency=1,
TextXAlignment=an.TextXAlignment,
AutomaticSize="Y",
TextSize=au=="Title"and an.TextSize or an.DescTextSize,
TextTransparency=au=="Title"and an.TextTransparency or an.DescTextTransparency,
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(aa.Font,au=="Title"and an.FontWeight or an.DescFontWeight),


Text=at,
Size=UDim2.new(1,0,0,0),
TextWrapped=true,
Parent=aq,
})
end

ar=createTitle(an.Title,"Title")
if an.Desc then
as=createTitle(an.Desc,"Desc")
end

local function UpdateTitleSize()
local at=0
if ao then
at=at-(an.IconSize+8)
end
if ap.Visible then
at=at-(an.IconSize+8)
end
aq.Size=UDim2.new(1,at,0,0)
end

local at=aa.NewRoundFrame(am.Window.ElementConfig.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
Parent=am.Parent,

AutomaticSize="Y",
ThemeTag={
ImageTransparency=an.Box and"SectionBoxBackgroundTransparency"or nil,
ImageColor3="SectionBoxBackground",
},
ImageTransparency=not an.Box and 1 or nil,
},{
aa.NewRoundFrame(am.Window.ElementConfig.UICorner-1,"SquircleOutline",{
Size=UDim2.new(1,0,1,0),



ThemeTag={

ImageColor3="SectionBoxBorder",
},
ImageTransparency=an.Box and an.BoxBorder and 0.92 or 1,
Name="Outline",
ClipsDescendants=true,
},{
af("TextButton",{
Size=UDim2.new(1,0,0,an.Expandable and 0 or(not as and an.HeaderSize or 0)),
BackgroundTransparency=1,
AutomaticSize=(not an.Expandable or as)and"Y"or nil,
Text="",
Name="Top",
},{
an.Box and af("UIPadding",{
PaddingTop=UDim.new(
0,
am.Window.ElementConfig.UIPadding+(am.Window.NewElements and 4 or 0)
),
PaddingLeft=UDim.new(
0,
am.Window.ElementConfig.UIPadding+(am.Window.NewElements and 4 or 0)
),
PaddingRight=UDim.new(
0,
am.Window.ElementConfig.UIPadding+(am.Window.NewElements and 4 or 0)
),
PaddingBottom=UDim.new(
0,
am.Window.ElementConfig.UIPadding+(am.Window.NewElements and 4 or 0)
),
})or nil,
ao,
aq,
af("UIListLayout",{
Padding=UDim.new(0,8),
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Left",
}),
ap,
}),
af("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
Name="Content",
Visible=false,
Position=UDim2.new(0,0,0,an.HeaderSize+10),
},{
an.Box and af("UIPadding",{
PaddingLeft=UDim.new(0,am.Window.ElementConfig.UIPadding/1.5),
PaddingRight=UDim.new(0,am.Window.ElementConfig.UIPadding/1.5),
PaddingBottom=UDim.new(0,am.Window.ElementConfig.UIPadding/1.5),
})or nil,
af("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,am.Tab.Gap),
VerticalAlignment="Top",
}),
}),
}),
})





an.ElementFrame=at

at.Outline.Top:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
at.Outline.Content.Position=UDim2.new(0,0,0,(at.Outline.Top.AbsoluteSize.Y/am.UIScale)+10)

if an.Opened then
an:Open(true)
else
an.Close(true)
end
end)

local au=am.ElementsModule

au.Load(an,at.Outline.Content,au.Elements,am.Window,am.WindUI,function()
if not an.Expandable then
an.Expandable=true
ap.Visible=true
UpdateTitleSize()
end
end,au,am.UIScale,am.Tab)

UpdateTitleSize()

function an.SetTitle(av,aw)
an.Title=aw
ar.Text=aw
end

function an.SetDesc(av,aw)
an.Desc=aw
if not as then
as=createTitle(aw,"Desc")
end
as.Text=aw
end

function an.Destroy(av)
for aw,ax in next,an.Elements do
ax:Destroy()
end








at:Destroy()
end

function an.Open(av,aw)
if an.Expandable then
an.Opened=true
if aw then
at.Size=UDim2.new(
at.Size.X.Scale,
at.Size.X.Offset,
0,
at.Outline.Top.AbsoluteSize.Y/am.UIScale
+(at.Outline.Content.AbsoluteSize.Y/am.UIScale)
+10
)
ap.ImageLabel.Rotation=180
else
ai(at,0.33,{
Size=UDim2.new(
at.Size.X.Scale,
at.Size.X.Offset,
0,
at.Outline.Top.AbsoluteSize.Y/am.UIScale
+(at.Outline.Content.AbsoluteSize.Y/am.UIScale)
+10
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

ai(
ap.ImageLabel,
0.2,
{Rotation=180},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
end
end
function an.Close(av,aw)
if an.Expandable then
an.Opened=false
if aw then
at.Size=UDim2.new(
at.Size.X.Scale,
at.Size.X.Offset,
0,
(at.Outline.Top.AbsoluteSize.Y/am.UIScale)
)
ap.ImageLabel.Rotation=0
else
ai(at,0.26,{
Size=UDim2.new(
at.Size.X.Scale,
at.Size.X.Offset,
0,
(at.Outline.Top.AbsoluteSize.Y/am.UIScale)
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ai(
ap.ImageLabel,
0.2,
{Rotation=0},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
end
end

aa.AddSignal(at.Outline.Top.MouseButton1Click,function()
if an.Expandable then
if an.Opened then
an:Close()
else
an:Open()
end
end
end)

aa.AddSignal(at.Outline.Content.UIListLayout:GetPropertyChangedSignal"AbsoluteContentSize",function()
if an.Opened then
an:Open(true)
else
an:Close(true)
end
end)

task.defer(function()
if an.Expandable then








at.Size=
UDim2.new(at.Size.X.Scale,at.Size.X.Offset,0,at.Outline.Top.AbsoluteSize.Y/am.UIScale)
at.AutomaticSize="None"
at.Outline.Top.Size=UDim2.new(1,0,0,(not as and an.HeaderSize or 0))
at.Outline.Top.AutomaticSize=(not an.Expandable or as)and"Y"or"None"
at.Outline.Content.Visible=true
end
if an.Opened then
an:Open()
else
an:Close(true)
end
end)

return an.__type,an
end

return ak end function a.U()

local aa=a.load'd'
local af=aa.New

local ai={}

function ai.New(ak,al)
local am=af("Frame",{
Parent=al.Parent,
Size=not table.find({"Group","HStack"},al.ParentType)and UDim2.new(1,-7,0,7*(al.Columns or 1))or UDim2.new(0,7*(al.Columns or 1),0,0),
BackgroundTransparency=1,
})

return"Space",{__type="Space",ElementFrame=am}
end

return ai end function a.V()
local aa=a.load'd'
local af=aa.New

local ai={}

local function ParseAspectRatio(ak)
if type(ak)=="string"then
local al,am=ak:match"(%d+):(%d+)"
if al and am then
return tonumber(al)/tonumber(am)
end
elseif type(ak)=="number"then
return ak
end
return nil
end

function ai.New(ak,al)
local am={
__type="Image",
Image=al.Image or"",
AspectRatio=al.AspectRatio or"16:9",
Radius=al.Radius or al.Window.ElementConfig.UICorner,
}
local an=aa.Image(
am.Image,
am.Image,
am.Radius,
al.Window.Folder,
"Image",
false
)
if an and an.Parent then
an.Parent=al.Parent
an.Size=UDim2.new(1,0,0,0)
an.BackgroundTransparency=1












local ao=ParseAspectRatio(am.AspectRatio)
local ap

if ao then
ap=af("UIAspectRatioConstraint",{
Parent=an,
AspectRatio=ao,
AspectType="ScaleWithParentSize",
DominantAxis="Width"
})
end

function am.Destroy(aq)
an:Destroy()
end
end

return am.__type,am
end

return ai end function a.W()
local aa=a.load'd'
local af=aa.New

local ai={}

function ai.New(ak,al)
local am={
__type="Group",
Elements={},
ElementFrame=nil,
}

local an=af("Frame",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
AutomaticSize="Y",
Parent=al.Parent,
},{
af("UIListLayout",{
FillDirection="Horizontal",
HorizontalAlignment="Center",

Padding=UDim.new(0,al.Tab and al.Tab.Gap or(al.Window.NewElements and 1 or 6))
}),
})

am.ElementFrame=an

local ao=al.ElementsModule
ao.Load(
am,
an,
ao.Elements,
al.Window,
al.WindUI,
function(ap,aq)
local ar=al.Tab and al.Tab.Gap or(al.Window.NewElements and 1 or 6)

local as={}
local at=0

for au,av in next,aq do
if av.__type=="Space"then
at=at+(av.ElementFrame.Size.X.Offset or 6)
elseif av.__type=="Divider"then
at=at+(av.ElementFrame.Size.X.Offset or 1)
else
table.insert(as,av)
end
end

local au=#as
if au==0 then return end

local av=1/au

local aw=ar*(au-1)

local ax=-(aw+at)

local ay=math.floor(ax/au)
local az=ax-(ay*au)

for aA,aB in next,as do
local b=ay
if aA<=math.abs(az)then
b=b-1
end

if aB.ElementFrame then
aB.ElementFrame.Size=UDim2.new(av,b,1,0)
end
end
end,
ao,
al.UIScale,
al.Tab
)



return am.__type,am
end

return ai end function a.X()
local aa=a.load'd'
local af=aa.New

local ai={}

function ai.New(ak,al)
local am={
__type="HStack",
AutoSpace=al.AutoSpace or false,
Elements={},
ElementFrame=nil,
}

local an=af("Frame",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
AutomaticSize="Y",
Parent=al.Parent,
},{
af("UIListLayout",{
FillDirection="Horizontal",
HorizontalAlignment="Center",

Padding=UDim.new(0,al.Tab and al.Tab.Gap or(al.Window.NewElements and 1 or 6)),
}),
})

am.ElementFrame=an

local ao=al.ElementsModule
ao.Load(
am,
an,
ao.Elements,
al.Window,
al.WindUI,
function(ap,aq)
local ar=al.Tab and al.Tab.Gap or(al.Window.NewElements and 1 or 6)

local as={}
local at=0

for au,av in next,aq do
if av.__type=="Space"then
at=at+(av.ElementFrame.Size.X.Offset or 6)
elseif av.__type=="Divider"then
at=at+(av.ElementFrame.Size.X.Offset or 1)
else
table.insert(as,av)
end
end

local au=#as
if au==0 then
return
end

local av=1/au

local aw=ar*(au-1)

local ax=-(aw+at)

local ay=math.floor(ax/au)
local az=ax-(ay*au)

for aA,aB in next,as do
local b=ay
if aA<=math.abs(az)then
b=b-1
end

if aB.ElementFrame then
aB.ElementFrame.Size=UDim2.new(av,b,1,0)
end
end
end,
ao,
al.UIScale,
al.Tab
)

if am.AutoSpace then
for ap in next,ao.Elements do
if ap~="Space"and ap~="Divider"then
local aq=am[ap]
am[ap]=function(ar,as)
if#am.Elements>0 then
am:Space()
end
return aq(ar,as)
end
end
end
end

return am.__type,am
end

return ai end function a.Y()

local aa=a.load'd'
local af=aa.New

local ai={}

function ai.New(ak,al)
local am={
__type="VStack",
Elements={},
ElementFrame=nil,
}

local an=af("Frame",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
AutomaticSize="Y",
Parent=al.Parent,
},{
af("UIListLayout",{
FillDirection="Vertical",
HorizontalAlignment="Center",

Padding=UDim.new(0,al.Tab and al.Tab.Gap or(al.Window.NewElements and 1 or 6))
}),
})

am.ElementFrame=an

local ao=al.ElementsModule
ao.Load(
am,
an,
ao.Elements,
al.Window,
al.WindUI,







































nil,
ao,
al.UIScale,
al.Tab
)



return am.__type,am
end

return ai end function a.Z()
local aa=(cloneref or clonereference or function(aa)
return aa
end)

local af=aa(game:GetService"UserInputService")

local ai=a.load'd'
local ak=ai.New

local al={}














function al.New(am,an:ConfigType__DARKLUA_TYPE_a)
local ao={
__type="Viewport",
Object=an.Object,
Camera=an.Camera or Instance.new"Camera",
Interactive=an.Interactive or false,
Height=an.Height or 200,
Focused=an.Focused~=false,
}

local ap=false
local aq=false
local ar,as=0

local at=ai.NewRoundFrame(an.Window.ElementConfig.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,ao.Height),
Parent=an.Parent,
ThemeTag={
ImageColor3="ViewportBackground",
ImageTransparency="ViewportBackgroundTransparency",
},
},{
ak("CanvasGroup",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ak("UICorner",{
CornerRadius=UDim.new(0,an.Window.ElementConfig.UICorner),
}),
ak("ViewportFrame",{
Name="Viewport",
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
CurrentCamera=ao.Camera,
Active=ao.Interactive,
},{
ao.Object,
}),
}),
})

local function IsTouchInsideViewport(au)
local av=at.CanvasGroup.Viewport.AbsolutePosition
local aw=at.CanvasGroup.Viewport.AbsoluteSize

return au.X>=av.X
and au.X<=av.X+aw.X
and au.Y>=av.Y
and au.Y<=av.Y+aw.Y
end

local au=an.WindUI.GenerateGUID()

ai.AddSignal(at.CanvasGroup.Viewport.MouseEnter,function()
if ao.Interactive then
an.Tab.UIElements.ContainerFrame.ScrollingEnabled=false
end
end)

ai.AddSignal(at.CanvasGroup.Viewport.InputEnded,function(av)
if
av.UserInputType==Enum.UserInputType.MouseMovement
or av.UserInputType==Enum.UserInputType.Touch
then
an.Tab.UIElements.ContainerFrame.ScrollingEnabled=true
end
end)

ai.AddSignal(at.CanvasGroup.Viewport.InputBegan,function(av)
if ao.Interactive then
if
(av.UserInputType==Enum.UserInputType.MouseButton1)
or(av.UserInputType==Enum.UserInputType.Touch and not aq)
then
if an.WindUI.CurrentInput and an.WindUI.CurrentInput~=au then
return
end

an.WindUI.CurrentInput=au

ap=true
as=av.Position
end
end
end)

ai.AddSignal(af.InputEnded,function(av)
if ao.Interactive then
if
av.UserInputType==Enum.UserInputType.MouseButton1
or av.UserInputType==Enum.UserInputType.Touch
then
if an.WindUI.CurrentInput and an.WindUI.CurrentInput~=au then
return
end

an.WindUI.CurrentInput=nil

ap=false
end
end
end)

ai.AddSignal(af.InputChanged,function(av)
if ao.Interactive and ap and not aq then
if
av.UserInputType==Enum.UserInputType.MouseMovement
or av.UserInputType==Enum.UserInputType.Touch
then
local aw=av.Position-as
as=av.Position

local ax=ao.Object:GetPivot().Position
local ay=ao.Camera

local az=CFrame.fromAxisAngle(Vector3.new(0,1,0),-aw.X*0.02)
ay.CFrame=CFrame.new(ax)*az*CFrame.new(-ax)*ay.CFrame

local aA=CFrame.fromAxisAngle(ay.CFrame.RightVector,-aw.Y*0.02)
local aB=CFrame.new(ax)*aA*CFrame.new(-ax)*ay.CFrame

if aB.UpVector.Y>0.1 then
ay.CFrame=aB
end
end
end
end)

ai.AddSignal(at.CanvasGroup.Viewport.InputChanged,function(av)
if ao.Interactive then
if av.UserInputType==Enum.UserInputType.MouseWheel then
local aw=av.Position.Z*2
ao.Camera.CFrame+=ao.Camera.CFrame.LookVector*aw
end
end
end)

ai.AddSignal(af.TouchPinch,function(av,aw,ax,ay)
if not IsTouchInsideViewport(av[1])or not IsTouchInsideViewport(av[2])then
return
end
if ao.Interactive then
if ay==Enum.UserInputState.Begin then
aq=true
ap=false
ar=(av[1]-av[2]).Magnitude
elseif ay==Enum.UserInputState.Change then
if aq then
local az=(av[1]-av[2]).Magnitude
local aA=(az-ar)*0.03
ar=az
ao.Camera.CFrame+=ao.Camera.CFrame.LookVector*aA
end
elseif ay==Enum.UserInputState.End or ay==Enum.UserInputState.Cancel then
aq=false
end
end
end)

local function FocusCamera()
local av=ao.Object:IsA"BasePart"and ao.Object.Size
or select(2,ao.Object:GetBoundingBox(0))
local aw=math.max(av.X,av.Y,av.Z)
local ax=aw*2
local ay=ao.Object:GetPivot().Position

ao.Camera.CFrame=
CFrame.new(ay+Vector3.new(0,aw/2,ax),ay)
end

if ao.Focused then
FocusCamera()
end

function ao.SetObject(av,aw,ax)
if ax then
aw=aw:Clone()
end
if ao.Object then
ao.Object:Destroy()
end

ao.Object=aw
ao.Object.Parent=at.CanvasGroup.Viewport
end

function ao.SetHeight(av,aw)
at.Size=UDim2.new(1,0,0,aw)
end

function ao.Focus(av)
if ao.Object then
FocusCamera()
end
end

function ao.SetCamera(av,aw)
ao.Camera=aw
at.CanvasGroup.Viewport.CurrentCamera=aw
end

function ao.SetInteractive(av,aw)
ao.Interactive=aw
at.CanvasGroup.Viewport.Active=aw
end

ao.Main=at

return ao.__type,ao
end

return al end function a.af()

local Clone=(cloneref or clonereference or function(x)return x end)
local RunService=Clone(game:GetService"RunService")
local Stats=Clone(game:GetService"Stats")

local Creator=a.load'd'
local New=Creator.New

local GREEN=Color3.fromHex"#4ade80"
local GREY=Color3.fromHex"#a1a1aa"
local YELLOW=Color3.fromHex"#facc15"
local RED=Color3.fromHex"#f87171"

local LEFT_W=160
local GAP=10

local function GetPing()
local ok,v=pcall(function()
return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
end)
return ok and v or 0
end

local function GetMemory()
local ok,v=pcall(function()
return Stats:GetTotalMemoryUsageMb()
end)
return ok and v or 0
end

local function Max(t)
local m=0
for _,v in ipairs(t)do
if v>m then m=v end
end
return m
end

local function Seg(f,x1,y1,x2,y2)
local dx,dy=x2-x1,y2-y1
f.Size=UDim2.fromOffset(math.sqrt(dx*dx+dy*dy)+1,2)
f.Position=UDim2.fromOffset((x1+x2)/2,(y1+y2)/2)
f.Rotation=math.deg(math.atan2(dy,dx))
end

local function Label(props)
props.BackgroundTransparency=1
props.TextXAlignment=props.TextXAlignment or"Left"
props.FontFace=props.FontFace or Font.new(Creator.Font,Enum.FontWeight.Medium)
if props.ThemeTag==nil and not props.TextColor3 then
props.ThemeTag={TextColor3="Text"}
end
return New("TextLabel",props)
end

local function Icon(name,size,color,folder)
local holder=Creator.Image(name,"perf:"..name,0,folder,"Performance",false)
holder.Size=UDim2.fromOffset(size,size)
holder.AnchorPoint=Vector2.new(0.5,0.5)
holder.Position=UDim2.fromScale(0.5,0.5)
local img=holder:FindFirstChildWhichIsA"ImageLabel"
if img then img.ImageColor3=color end
return holder,img
end

local P={}

function P.New(_,cfg)
local el={
__type="Performance",
Title=cfg.Title or"Performance",
Desc=cfg.Desc,
ShowFPS=cfg.ShowFPS~=false,
ShowPing=cfg.ShowPing~=false,
ShowMemory=cfg.ShowMemory~=false,
ShowGraph=cfg.ShowGraph~=false,
UpdateRate=math.max(cfg.UpdateRate or 0.5,0.1),
HistorySeconds=math.max(cfg.HistorySeconds or 20,5),
Height=cfg.Height or 190,
Color=cfg.Color or a.acc(),
Paused=false,
FPS=0,Ping=0,Memory=0,
}

local accent=el.Color
local folder=cfg.Window.Folder
local bold=Font.new(Creator.Font,Enum.FontWeight.SemiBold)
local alive=true

local _,iconImg=Icon(cfg.Icon or"activity",16,accent,folder)
local iconHolder=iconImg and iconImg.Parent
local iconBox=Creator.NewRoundFrame(9,"Squircle",{
Size=UDim2.fromOffset(30,30),
ImageColor3=accent,
ImageTransparency=0.8,
},{iconHolder})

local titleLabel=Label{Text=el.Title,TextSize=16,FontFace=bold,AutomaticSize="XY"}

local header=New("Frame",{Size=UDim2.new(1,0,0,30),BackgroundTransparency=1},{
New("UIListLayout",{FillDirection="Horizontal",VerticalAlignment="Center",Padding=UDim.new(0,10)}),
iconBox,
titleLabel,
})

local bigNum=Label{Text="0",TextSize=30,FontFace=Font.new(Creator.Font,Enum.FontWeight.Bold),AutomaticSize="XY"}
local fpsBlock=New("Frame",{Size=UDim2.new(1,0,0,0),AutomaticSize="Y",BackgroundTransparency=1},{
New("UIListLayout",{FillDirection="Vertical",Padding=UDim.new(0,2)}),
Label{Text="Current FPS",TextSize=13,TextTransparency=0.35,AutomaticSize="XY"},
bigNum,
})

local function Pill(iconName,tag)
local value=Label{
Text="0",TextSize=14,FontFace=bold,
AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,36,0.5,0),AutomaticSize="XY",
}
local tagLabel=Label{
Text=tag,TextSize=12,FontFace=bold,TextColor3=GREEN,
AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-10,0.5,0),AutomaticSize="XY",
}
local holder,img=Icon(iconName,16,GREY,folder)
holder.Position=UDim2.new(0,18,0.5,0)
local pill=Creator.NewRoundFrame(10,"Squircle",{
Size=UDim2.new(1,0,0,32),
ThemeTag={ImageColor3="Text"},
ImageTransparency=0.93,
},{
holder,
value,
tagLabel,
New("Frame",{
Size=UDim2.new(0,1,0,16),
AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,-62,0.5,0),
BackgroundTransparency=0.9,
ThemeTag={BackgroundColor3="Text"},
}),
})
return pill,value,tagLabel,img
end

local pingPill,pingValue,pingTag,pingIcon=Pill("wifi","LIVE")
local memPill,memValue,memTag=Pill("cpu","MEM")
memTag.TextColor3=accent

local pills=New("Frame",{Size=UDim2.new(1,0,0,0),AutomaticSize="Y",BackgroundTransparency=1},{
New("UIListLayout",{FillDirection="Vertical",Padding=UDim.new(0,6),SortOrder="LayoutOrder"}),
pingPill,
memPill,
})
memPill.LayoutOrder=2

local left=New("Frame",{Size=UDim2.new(0,LEFT_W,1,0),BackgroundTransparency=1},{
New("UIListLayout",{FillDirection="Vertical",Padding=UDim.new(0,8),SortOrder="LayoutOrder"}),
header,fpsBlock,pills,
})
header.LayoutOrder=1
fpsBlock.LayoutOrder=2
pills.LayoutOrder=3

local graph=New("Frame",{
Position=UDim2.new(0,LEFT_W+GAP,0,0),
Size=UDim2.new(1,-(LEFT_W+GAP),1,-22),
BackgroundTransparency=1,
ClipsDescendants=true,
})

local axis=New("Frame",{
Position=UDim2.new(0,LEFT_W+GAP,1,0),
AnchorPoint=Vector2.new(0,1),
Size=UDim2.new(1,-(LEFT_W+GAP),0,16),
BackgroundTransparency=1,
},{
})

local card=Creator.NewRoundFrame(cfg.Window.ElementConfig.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,el.Height),
Parent=cfg.Parent,
ImageTransparency=not cfg.Window.NewElements and 0.93 or nil,
ThemeTag={
ImageColor3=cfg.Window.NewElements and"ElementBackground"or"Text",
ImageTransparency=cfg.Window.NewElements and"ElementBackgroundTransparency"or nil,
},
},{
New("UIPadding",{
PaddingTop=UDim.new(0,14),PaddingLeft=UDim.new(0,14),
PaddingRight=UDim.new(0,14),PaddingBottom=UDim.new(0,14),
}),
left,graph,axis,
})
el.ElementFrame=card

local fpsHist,pingHist={},{}
local cols,fpsSegs,pingSegs={},{},{}

local function Points()
return math.max(2,math.floor(el.HistorySeconds/el.UpdateRate)+1)
end

local axisConn
local function FitAxis()
local w=axis.AbsoluteSize.X
for _,c in ipairs(axis:GetChildren())do
if c:IsA"TextLabel"then
local i=c.LayoutOrder
c.Visible=w>=190 or(w>=110 and i%2==0)or i==4
end
end
end
local function BuildAxis()
for _,c in ipairs(axis:GetChildren())do
if c:IsA"TextLabel"then c:Destroy()end
end
for i=0,4 do
local last=i==4
Label{
Text=last and"Now"or string.format("%ds",math.floor(el.HistorySeconds*(1-i/4)+0.5)),
TextSize=12,
FontFace=last and bold or nil,
TextColor3=last and accent or nil,
TextTransparency=last and 0 or 0.45,
AutomaticSize="XY",
LayoutOrder=i,
Position=UDim2.fromScale(i/4,0),
AnchorPoint=Vector2.new(i/4,0),
Parent=axis,
}
end
FitAxis()
if not axisConn then axisConn=axis:GetPropertyChangedSignal"AbsoluteSize":Connect(FitAxis)end
end

local function Rebuild()
for _,t in ipairs{cols,fpsSegs,pingSegs}do
for _,f in ipairs(t)do f:Destroy()end
table.clear(t)
end
local n=Points()
for _=1,n do
table.insert(cols,New("Frame",{
BackgroundTransparency=1,ClipsDescendants=true,AnchorPoint=Vector2.new(0,1),Parent=graph,
},{
New("Frame",{
Name="Fill",BackgroundColor3=accent,AnchorPoint=Vector2.new(0,1),
Position=UDim2.fromScale(0,1),Size=UDim2.new(1,0,0,0),
},{
New("UIGradient",{Rotation=90,Transparency=NumberSequence.new(0.45,1)}),
}),
}))
end
for _=1,n-1 do
table.insert(pingSegs,New("Frame",{
BackgroundColor3=GREY,AnchorPoint=Vector2.new(0.5,0.5),Visible=false,Parent=graph,
}))
end
for _=1,n-1 do
table.insert(fpsSegs,New("Frame",{
BackgroundColor3=accent,AnchorPoint=Vector2.new(0.5,0.5),Visible=false,Parent=graph,
}))
end
while #fpsHist>n do table.remove(fpsHist,1)end
while #pingHist>n do table.remove(pingHist,1)end
BuildAxis()
end

local function Render()
local scale=cfg.WindUI.UIScale
local W,H=graph.AbsoluteSize.X/scale,graph.AbsoluteSize.Y/scale
local n=#cols
if W<=0 or H<=0 or n<2 then return end

local step=W/(n-1)
local shift=n-#fpsHist
local fpsMax=math.max(60,Max(fpsHist))*1.15
local pingMax=math.max(100,Max(pingHist))*1.15

local function Y(v,m)return H-math.clamp(v/m,0,1)*H end

for i=1,n do
local hi=i-shift
local col=cols[i]
local has=hi>=1 and el.ShowFPS
col.Visible=has
if has then
local h=H-Y(fpsHist[hi],fpsMax)
col.Position=UDim2.fromOffset((i-1)*step-step,H)
col.Size=UDim2.fromOffset(step+1,h)
col.Fill.Size=UDim2.new(1,0,0,H)
end
if i>=2 then
local f,p=fpsSegs[i-1],pingSegs[i-1]
local ok=hi>=2
f.Visible=ok and el.ShowFPS
p.Visible=ok and el.ShowPing
if ok then
Seg(f,(i-2)*step,Y(fpsHist[hi-1],fpsMax),(i-1)*step,Y(fpsHist[hi],fpsMax))
Seg(p,(i-2)*step,Y(pingHist[hi-1],pingMax),(i-1)*step,Y(pingHist[hi],pingMax))
end
end
end
end

local function Refresh()
bigNum.Text=string.format('%d <font size="16" transparency="0.45">fps</font>',math.floor(el.FPS+0.5))
pingValue.Text=string.format("%d ms",math.floor(el.Ping+0.5))
memValue.Text=string.format("%d MB",math.floor(el.Memory+0.5))
if pingIcon then
pingIcon.ImageColor3=el.Ping<100 and GREEN or el.Ping<200 and YELLOW or RED
end
pingTag.Text=el.Paused and"PAUSED"or"LIVE"
pingTag.TextColor3=el.Paused and GREY or GREEN
Render()
end

local function ApplyLayout()
local graphOn=el.ShowGraph and(el.ShowFPS or el.ShowPing)
fpsBlock.Visible=el.ShowFPS
pingPill.Visible=el.ShowPing
memPill.Visible=el.ShowMemory
pills.Visible=el.ShowPing or el.ShowMemory
graph.Visible=graphOn
axis.Visible=graphOn
left.Size=graphOn and UDim2.new(0,LEFT_W,1,0)or UDim2.new(1,0,1,0)
Render()
end

Rebuild()
ApplyLayout()
Refresh()

Creator.AddSignal(graph:GetPropertyChangedSignal"AbsoluteSize",Render)

if cfg.ShowTooltip~=false then
local tipText=Label{Text="",TextSize=12,RichText=true,AutomaticSize="XY",TextXAlignment="Left"}
local tip=Creator.NewRoundFrame(8,"Squircle",{
Size=UDim2.fromOffset(0,0),AutomaticSize="XY",Visible=false,ZIndex=30,Parent=card,
ThemeTag={ImageColor3="WindowSearchBarBackground"},
},{
Creator.NewRoundFrame(8,"SquircleOutline",{
Size=UDim2.fromScale(1,1),ImageTransparency=0.85,ThemeTag={ImageColor3="Text"},
}),
New("Frame",{Size=UDim2.fromOffset(0,0),AutomaticSize="XY",BackgroundTransparency=1},{
New("UIPadding",{
PaddingTop=UDim.new(0,6),PaddingBottom=UDim.new(0,6),
PaddingLeft=UDim.new(0,9),PaddingRight=UDim.new(0,9),
}),
tipText,
}),
})
local line=New("Frame",{
Size=UDim2.new(0,1,1,0),BackgroundColor3=accent,BackgroundTransparency=0.5,
Visible=false,Parent=graph,
})
local function HideTip()
tip.Visible=false
line.Visible=false
end
local function Hover(x)
local n=#cols
if n<2 then return end
local scale=cfg.WindUI.UIScale
local W=graph.AbsoluteSize.X
if W<=0 then return end
local rel=math.clamp((x-graph.AbsolutePosition.X)/W,0,1)
local i=math.floor(rel*(n-1)+0.5)+1
local hi=i-(n-#fpsHist)
if hi<1 or not fpsHist[hi]then
HideTip()
return
end
line.Position=UDim2.fromOffset((i-1)/(n-1)*W/scale,0)
line.Visible=true
local ago=(n-i)*el.UpdateRate
local out={string.format('<font transparency="0.5">%s</font>',ago>0.01 and string.format("%.1fs ago",ago)or"Now")}
if el.ShowFPS then
table.insert(out,string.format('<font color="#%s">●</font>  FPS  <b>%d</b>',accent:ToHex(),math.floor(fpsHist[hi]+0.5)))
end
if el.ShowPing then
local p=pingHist[hi]or 0
local c=p<100 and GREEN or p<200 and YELLOW or RED
table.insert(out,string.format('<font color="#%s">●</font>  Ping  <b>%d ms</b>',c:ToHex(),math.floor(p+0.5)))
end
tipText.Text=table.concat(out,"\n")
tip.Visible=true
local flip=rel>0.55
tip.AnchorPoint=Vector2.new(flip and 1 or 0,0)
tip.Position=UDim2.fromOffset((x-card.AbsolutePosition.X)/scale-14+(flip and-12 or 12),(graph.AbsolutePosition.Y-card.AbsolutePosition.Y)/scale-14+6)
end
local hit=New("TextButton",{
Text="",AutoButtonColor=false,BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),ZIndex=10,Parent=graph,
})
local function Track(i)
local t=i.UserInputType
if t==Enum.UserInputType.MouseMovement or t==Enum.UserInputType.Touch then Hover(i.Position.X)end
end
Creator.AddSignal(hit.InputChanged,Track)
Creator.AddSignal(hit.InputBegan,Track)
Creator.AddSignal(hit.MouseLeave,HideTip)
Creator.AddSignal(hit.InputEnded,function(i)
if i.UserInputType==Enum.UserInputType.Touch then HideTip()end
end)
end

local frames=0
local conn=Creator.AddSignal(RunService.RenderStepped,function()
frames=frames+1
end)

local function Shown()
local o=card
while o and o~=game do
if o:IsA"GuiObject"then
if not o.Visible then return false end
elseif o:IsA"LayerCollector"then
if not o.Enabled then return false end
end
o=o.Parent
end
return true
end
task.spawn(function()
local last=os.clock()
while alive and card:IsDescendantOf(game)do
task.wait(el.UpdateRate)
local now=os.clock()
local dt=now-last
if not Shown()then
frames=0
last=now
task.wait(0.5)
elseif dt>0 and not el.Paused then
el.FPS=frames/dt
el.Ping=GetPing()
el.Memory=GetMemory()
local n=Points()
table.insert(fpsHist,el.FPS)
table.insert(pingHist,el.Ping)
while #fpsHist>n do table.remove(fpsHist,1)end
while #pingHist>n do table.remove(pingHist,1)end
Refresh()
end
frames=0
last=now
end
end)

function el.Set(self,opts)
if typeof(opts)~="table"then return el end
for _,k in ipairs{"ShowFPS","ShowPing","ShowMemory","ShowGraph"}do
if opts[k]~=nil then el[k]=opts[k]==true end
end
local rebuild=false
if tonumber(opts.UpdateRate)then
el.UpdateRate=math.max(tonumber(opts.UpdateRate),0.1)
rebuild=true
end
if tonumber(opts.HistorySeconds)then
el.HistorySeconds=math.max(tonumber(opts.HistorySeconds),5)
rebuild=true
end
if opts.Title then el:SetTitle(opts.Title)end
if rebuild then Rebuild()end
ApplyLayout()
return el
end

function el.SetTitle(self,t)
el.Title=t
titleLabel.Text=t
end
function el.SetDesc(self,d)el.Desc=d end
function el.Pause(self)el.Paused=true Refresh()end
function el.Resume(self)el.Paused=false Refresh()end
function el.Get(self)return el.FPS,el.Ping,el.Memory end
function el.Destroy(self)
alive=false
conn:Disconnect()
card:Destroy()
end

return el.__type,el
end

return P
end


function a.ag()
local Clone=(cloneref or clonereference or function(x)return x end)
local Players=Clone(game:GetService"Players")
local HttpService=Clone(game:GetService"HttpService")
local TeleportService=Clone(game:GetService"TeleportService")
local MarketplaceService=Clone(game:GetService"MarketplaceService")
local Stats=Clone(game:GetService"Stats")

local Creator=a.load'd'
local New,Tween=Creator.New,Creator.Tween
local Tag=a.load'y'
local Perf=a.load'af'

local semi=Enum.FontWeight.SemiBold
local bold=Enum.FontWeight.Bold
local Q,O=Enum.EasingStyle.Quint,Enum.EasingDirection.Out

local function Lbl(parent,text,size,transp,weight,h,align)
return New("TextLabel",{
Parent=parent,
Text=text,
TextSize=size,
TextTransparency=transp or 0,
Size=UDim2.new(1,0,0,h or size+4),
BackgroundTransparency=1,
TextXAlignment=align or"Left",
TextTruncate="AtEnd",
RichText=true,
FontFace=Font.new(Creator.Font,weight or Enum.FontWeight.Medium),
ThemeTag={TextColor3="Text"},
})
end

local function Fmt(s)
s=math.floor(s)
if s>=3600 then return string.format("%dh %02dm",math.floor(s/3600),math.floor(s%3600/60))end
if s>=60 then return string.format("%dm %02ds",math.floor(s/60),s%60)end
return s.."s"
end

local D={}

function D.New(_,cfg)
local win=cfg.Window
local ui=cfg.WindUI
local folder=win.Folder
local glassTheme=ui.Theme and ui.Theme.Name=="Liquid Glass"
local accent=glassTheme and Color3.fromRGB(228,228,232)or cfg.Color or a.acc()
local plr=Players.LocalPlayer
local corner=win.ElementConfig.UICorner
local pad=14
local alive=true
local el={__type="Dashboard",Title=cfg.Title or"Dashboard",Desc=cfg.Desc}
if win.SetProfile then win:SetProfile{Show=cfg.ShowProfile,Source=cfg.Profile}end

ui.CensorListeners=ui.CensorListeners or{}
local function Censor(s)
if ui.CensorText then return ui:CensorText(s)end
return tostring(s)
end
local function Notify(t,m)
pcall(function()ui:Notify{Title=t,Content=m,Duration=3}end)
end

local root=New("Frame",{
Size=UDim2.new(1,0,0,0),AutomaticSize="Y",BackgroundTransparency=1,Parent=cfg.Parent,
},{
New("UIListLayout",{SortOrder="LayoutOrder",FillDirection="Vertical",Padding=UDim.new(0,8)}),
})
el.ElementFrame=root

local path=folder and writefile and isfile and("GaleUI/"..folder.."/dashboard.json")or nil
local data={Executions=0,Seconds=0}
if path then
if isfile(path)then
local ok,d=pcall(function()return HttpService:JSONDecode(readfile(path))end)
if ok and type(d)=="table"then
data.Executions=tonumber(d.Executions)or 0
data.Seconds=tonumber(d.Seconds)or 0
end
end
data.Executions=data.Executions+1
end
local function Save()
if path then
pcall(writefile,path,HttpService:JSONEncode(data))
end
end
Save()

local slides={}

local function Card(parent,size,plain)
local holder=New("Frame",{Parent=parent,Size=size,BackgroundTransparency=1})
local c=Creator.NewRoundFrame(corner,"Squircle",{
Parent=holder,
Size=UDim2.fromScale(1,1),
ImageTransparency=not win.NewElements and 0.93 or nil,
ThemeTag={
ImageColor3=win.NewElements and"ElementBackground"or"Text",
ImageTransparency=win.NewElements and"ElementBackgroundTransparency"or nil,
},
},{
New("UIPadding",{
PaddingTop=UDim.new(0,pad),PaddingLeft=UDim.new(0,pad),
PaddingRight=UDim.new(0,pad),PaddingBottom=UDim.new(0,pad),
}),
})
table.insert(slides,c)
return c,holder
end

local function ActionRow(parent,actions,h)
local n=#actions
local tiles=New("Frame",{Parent=parent,Size=UDim2.new(1,0,0,h),BackgroundTransparency=1},{
New("UIListLayout",{SortOrder="LayoutOrder",FillDirection="Horizontal",Padding=UDim.new(0,8),SortOrder="LayoutOrder"}),
})
for i,act in ipairs(actions)do
local bg=Creator.NewRoundFrame(12,"Squircle",{
Size=UDim2.fromScale(1,1),ImageTransparency=0.94,ThemeTag={ImageColor3="Text"},
})
local ring=Creator.NewRoundFrame(12,"SquircleOutline",{
Size=UDim2.fromScale(1,1),ImageTransparency=1,ImageColor3=accent,
})
local ic=Creator.Image(act[2],"dash:"..act[2],0,folder,"Dashboard",true)
ic.Size=UDim2.fromOffset(18,18)
ic.LayoutOrder=1
local lab=New("TextLabel",{
LayoutOrder=2,Text=act[1],TextSize=13,AutomaticSize="XY",BackgroundTransparency=1,
TextTransparency=0.2,FontFace=Font.new(Creator.Font,semi),ThemeTag={TextColor3="Text"},
})
local btn=New("TextButton",{
Parent=tiles,LayoutOrder=i,Text="",AutoButtonColor=false,
Size=UDim2.new(1/n,-(8*(n-1)/n),1,0),BackgroundTransparency=1,
},{
bg,ring,
New("Frame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=1},{
New("UIListLayout",{SortOrder="LayoutOrder",
FillDirection="Vertical",HorizontalAlignment="Center",VerticalAlignment="Center",
Padding=UDim.new(0,6),SortOrder="LayoutOrder",
}),
ic,lab,
}),
})
Creator.AddSignal(btn.MouseEnter,function()
Tween(bg,0.15,{ImageTransparency=0.88}):Play()
Tween(ring,0.15,{ImageTransparency=0.35}):Play()
end)
Creator.AddSignal(btn.MouseLeave,function()
Tween(bg,0.15,{ImageTransparency=0.94}):Play()
Tween(ring,0.15,{ImageTransparency=1}):Play()
end)
Creator.AddSignal(btn.MouseButton1Click,act[3])
end
return tiles
end

local sessionL,fpsStat,pingStat,playersStat

do
local c,holder=Card(root,UDim2.new(1,0,0,142))
local glow=New("Frame",{
Parent=c,Size=UDim2.new(1,pad*2,1,pad*2),Position=UDim2.fromOffset(-pad,-pad),
BackgroundColor3=accent,BackgroundTransparency=0.82,BorderSizePixel=0,
},{
New("UICorner",{CornerRadius=UDim.new(0,corner)}),
New("UIGradient",{
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.55,0.9),NumberSequenceKeypoint.new(1,1),
},
}),
})
local avatar=New("ImageLabel",{
Parent=c,Size=UDim2.fromOffset(68,68),Position=UDim2.new(0,0,0.5,0),AnchorPoint=Vector2.new(0,0.5),
BackgroundTransparency=0.9,ScaleType="Crop",ThemeTag={BackgroundColor3="Text"},
},{
New("UICorner",{CornerRadius=UDim.new(1,0)}),
New("UIStroke",{Color=accent,Thickness=2,Transparency=0.15}),
})
task.spawn(function()
local ok,img=pcall(function()
return Players:GetUserThumbnailAsync(plr.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size150x150)
end)
if ok then avatar.Image=img end
end)
local info=New("Frame",{
Parent=c,Position=UDim2.fromOffset(84,0),Size=UDim2.new(1,-190,1,0),BackgroundTransparency=1,
},{
New("UIListLayout",{SortOrder="LayoutOrder",FillDirection="Vertical",VerticalAlignment="Center",Padding=UDim.new(0,3)}),
})
local h=tonumber(os.date("%H"))or 12
local greet=h<11 and"GOOD MORNING"or h<15 and"GOOD AFTERNOON"or h<19 and"GOOD EVENING"or"GOOD NIGHT"
Lbl(info,greet,11,0.5,semi)
local nameL=Lbl(info,"",22,0,bold,28)
local userL=Lbl(info,"",13,0.5)
local function Names()
nameL.Text=Censor(plr.DisplayName)
userL.Text="@"..Censor(plr.Name)
avatar.ImageTransparency=ui.CensorName and 1 or 0
end
Names()
table.insert(ui.CensorListeners,Names)
local tags=New("Frame",{Parent=info,Size=UDim2.new(1,0,0,0),AutomaticSize="Y",BackgroundTransparency=1},{
New("UIListLayout",{SortOrder="LayoutOrder",FillDirection="Horizontal",VerticalAlignment="Center",Wraps=true,Padding=UDim.new(0,6)}),
})
local function Has(l)return type(l)=="table"and table.find(l,plr.UserId)~=nil end
local kinfo=ui.KeyInfo
local list={}
if Has(cfg.Owners or{10410490593,5807420921})then table.insert(list,{"Owner","crown","#f59e0b"})end
if Has(cfg.Kings)then table.insert(list,{"King","gem","#a78bfa"})end
if Has(cfg.Verified)then table.insert(list,{"Verified","badge-check","#22c55e"})end
if kinfo then
table.insert(list,{tostring(kinfo.Tier or"Premium"),"star","#f5b942"})
else
table.insert(list,{"Member","user","#94a3b8"})
end
for _,b in ipairs(cfg.Badges or{{Title="V"..(cfg.Version or"1.0")}})do
table.insert(list,{b.Title,b.Icon,b.Color and("#"..b.Color:ToHex())or nil})
end
for i,b in ipairs(list)do
local col=b[3]and Color3.fromHex(b[3])or accent
local pill=New("Frame",{
Parent=tags,LayoutOrder=i,Size=UDim2.fromOffset(0,24),AutomaticSize="X",BackgroundTransparency=1,
},{
Creator.NewRoundFrame(99,"Squircle",{
Size=UDim2.fromScale(1,1),ImageColor3=col,ImageTransparency=0.8,
}),
(Creator.NewRoundFrame(99,"SquircleOutline",{
Size=UDim2.fromScale(1,1),ImageColor3=col,ImageTransparency=0.45,
})),
})
local inner=New("Frame",{
Parent=pill,Size=UDim2.fromScale(0,1),AutomaticSize="X",BackgroundTransparency=1,
},{
New("UIListLayout",{SortOrder="LayoutOrder",FillDirection="Horizontal",VerticalAlignment="Center",Padding=UDim.new(0,4),SortOrder="LayoutOrder"}),
New("UIPadding",{PaddingLeft=UDim.new(0,9),PaddingRight=UDim.new(0,9)}),
})
if b[2]then
local ic=Creator.Image(b[2],"badge:"..b[2],0,folder,"Dashboard",true)
ic.Size=UDim2.fromOffset(12,12)
ic.LayoutOrder=1
ic.Parent=inner
pcall(function()ic.ImageLabel.ImageColor3=col end)
end
New("TextLabel",{
Parent=inner,LayoutOrder=2,Text=tostring(b[1]),TextSize=12,AutomaticSize="X",Size=UDim2.fromOffset(0,24),
BackgroundTransparency=1,TextColor3=col,FontFace=Font.new(Creator.Font,semi),
})
end
local right=New("Frame",{
Parent=c,AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,0,0.5,0),Size=UDim2.fromOffset(96,60),
BackgroundTransparency=1,
},{
New("UIListLayout",{SortOrder="LayoutOrder",FillDirection="Vertical",VerticalAlignment="Center",Padding=UDim.new(0,2)}),
})
Lbl(right,"SESSION",10,0.5,semi,12,"Right")
sessionL=New("TextLabel",{
Parent=right,Text="0s",TextSize=20,Size=UDim2.new(1,0,0,26),BackgroundTransparency=1,
TextXAlignment="Right",TextColor3=accent,FontFace=Font.new(Creator.Font,bold),
})
end

do
local row=New("Frame",{Parent=root,Size=UDim2.new(1,0,0,86),BackgroundTransparency=1},{
New("UIListLayout",{SortOrder="LayoutOrder",FillDirection="Horizontal",Padding=UDim.new(0,8)}),
})
local function Stat(icon,label,color)
local c=Card(row,UDim2.new(0.25,-6,1,0))
New("UIListLayout",{SortOrder="LayoutOrder",Parent=c,FillDirection="Vertical",Padding=UDim.new(0,2)})
local top=New("Frame",{Parent=c,Size=UDim2.new(1,0,0,18),BackgroundTransparency=1},{
New("UIListLayout",{SortOrder="LayoutOrder",FillDirection="Horizontal",VerticalAlignment="Center",Padding=UDim.new(0,6)}),
})
local ic=Creator.Image(icon,"stat:"..icon,0,folder,"Dashboard",true)
ic.Size=UDim2.fromOffset(15,15)
ic.Parent=top
Lbl(top,label,11,0.5,semi,14).Size=UDim2.new(1,-21,0,14)
local v=Lbl(c,"-",22,0,bold,28)
local track=New("Frame",{
Parent=c,Size=UDim2.new(1,0,0,3),BackgroundTransparency=0.88,BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,
},{New("UICorner",{CornerRadius=UDim.new(1,0)})})
local bar=New("Frame",{
Parent=track,Size=UDim2.new(0,0,1,0),BackgroundColor3=color,BorderSizePixel=0,
},{New("UICorner",{CornerRadius=UDim.new(1,0)})})
return{v=v,bar=bar}
end
fpsStat=Stat("gauge","FPS",accent)
pingStat=Stat("wifi","PING",Color3.fromHex"#facc15")
playersStat=Stat("users","PLAYERS",Color3.fromHex"#a78bfa")
local ex=Stat("play","EXECUTIONS",Color3.fromHex"#34d399")
ex.v.Text=tostring(data.Executions)
ex.bar.Size=UDim2.new(1,0,1,0)
end

if ui.KeyInfo and cfg.ShowKey~=false then
local ki=ui.KeyInfo
local c=Card(root,UDim2.new(1,0,0,3*26+pad*2))
New("UIListLayout",{SortOrder="LayoutOrder",Parent=c,FillDirection="Vertical"})
local rows={
{"Key",tostring(ki.Tier or"Premium")},
{"Expires",ui.KeyWhen and ui.KeyWhen(ki)or"-"},
{"Discord",ki.Name and Censor(ki.Name)or"-"},
}
for _,r in ipairs(rows)do
local f=New("Frame",{Parent=c,Size=UDim2.new(1,0,0,26),BackgroundTransparency=1})
Lbl(f,r[1],14,0.45,nil,26)
Lbl(f,tostring(r[2]),14,0,semi,26,"Right")
end
end

if cfg.Discord then
local dc={}
for k,v in next,cfg.Discord do
if v~=""then dc[k]=v end
end
local function Fetch(url)
local req=(syn and syn.request)or(http and http.request)or http_request or request
if req then
local ok,res=pcall(req,{Url=url,Method="GET",Headers={["User-Agent"]="Mozilla/5.0"}})
if ok and type(res)=="table"and res.Body and(res.StatusCode==nil or res.StatusCode==200)then return res.Body end
end
local ok,body=pcall(function()return game:HttpGet(url)end)
if ok then return body end
return nil
end
local code=tostring(dc.Invite or""):match("([%w%-_]+)/?$")or""
local c=Card(root,UDim2.new(1,0,0,196))
New("UIListLayout",{SortOrder="LayoutOrder",Parent=c,FillDirection="Vertical",Padding=UDim.new(0,10)})
local banner=Creator.NewRoundFrame(12,"Squircle",{
Parent=c,Size=UDim2.new(1,0,0,72),ImageTransparency=1,
})
New("UIPadding",{PaddingLeft=UDim.new(0,14),PaddingRight=UDim.new(0,14),Parent=banner})
local bannerImg=New("ImageLabel",{
Parent=banner,Position=UDim2.new(0,-28,0,-pad),Size=UDim2.new(1,56,0,106),
BackgroundColor3=Color3.fromHex"#5865F2",BackgroundTransparency=0.55,ScaleType="Crop",
ImageTransparency=0.3,ZIndex=0,BorderSizePixel=0,
},{
New("UICorner",{CornerRadius=UDim.new(0,corner)}),
New("UIGradient",{Rotation=90,Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.65,0.3),NumberSequenceKeypoint.new(1,1),
}}),
})
local logo=New("ImageLabel",{
Parent=banner,Size=UDim2.fromOffset(46,46),Position=UDim2.new(0,0,0.5,0),AnchorPoint=Vector2.new(0,0.5),
BackgroundColor3=Color3.fromHex"#5865F2",BackgroundTransparency=0.3,ScaleType="Crop",BorderSizePixel=0,
},{
New("UICorner",{CornerRadius=UDim.new(1,0)}),
New("UIStroke",{Color=Color3.new(1,1,1),Thickness=2,Transparency=0.6}),
})
local Gx=a.load'gx'
if dc.Logo then
task.spawn(function()
local img=Gx.Get(dc.Logo,folder)
if img then logo.Image=img end
end)
end
if dc.Banner then
task.spawn(function()
local img=Gx.Get(dc.Banner,folder)
if img then bannerImg.Image=img end
end)
end
local dName=Lbl(banner,tostring(dc.Name or"Discord"),16,0,bold,20)
dName.Position=UDim2.new(0,58,0,16)
dName.Size=UDim2.new(1,-58,0,20)
local stat=Lbl(banner,"●  - online   ·   - members",12,0.2,nil,16)
stat.Position=UDim2.new(0,58,0,40)
stat.Size=UDim2.new(1,-58,0,16)
task.spawn(function()
if code==""then return end
local ok,res=pcall(function()
local body=Fetch("https://discord.com/api/v9/invites/"..code.."?with_counts=true")or Fetch("https://discordapp.com/api/invites/"..code.."?with_counts=true")
return HttpService:JSONDecode(body)
end)
if ok and type(res)=="table"then
local g=res.guild
if g and g.name then dName.Text=g.name end
if g and not dc.Logo and g.icon and g.id then
local img=Gx.Get("https://cdn.discordapp.com/icons/"..g.id.."/"..g.icon..".png?size=128",folder)
if img then logo.Image=img end
end
local bn=g and(g.banner and("https://cdn.discordapp.com/banners/"..g.id.."/"..g.banner..".png?size=480")or g.splash and("https://cdn.discordapp.com/splashes/"..g.id.."/"..g.splash..".png?size=480"))
if bn and not dc.Banner then
local img=Gx.Get(bn,folder)
if img then bannerImg.Image=img end
end
stat.Text=string.format('<font color="#3ba55d">●</font>  %s online   ·   %s members',
tostring(res.approximate_presence_count or"-"),tostring(res.approximate_member_count or"-"))
end
end)
ActionRow(c,{
{"Join Server","log-in",function()
local req=(syn and syn.request)or http_request or request or(http and http.request)
local opened=false
if req and code~=""then
opened=pcall(function()
req({
Url="http://127.0.0.1:6463/rpc?v=1",Method="POST",
Headers={["Content-Type"]="application/json",Origin="https://discord.com"},
Body=HttpService:JSONEncode({cmd="INVITE_BROWSER",nonce=HttpService:GenerateGUID(false),args={code=code}}),
})
end)
end
if opened then
Notify("Opened in Discord","Accept the invite in your Discord app")
else
if setclipboard then pcall(setclipboard,"https://discord.gg/"..code)end
Notify("Link copied","https://discord.gg/"..code)
end
end},
{"Copy Link","link",function()
if setclipboard then pcall(setclipboard,"https://discord.gg/"..code)end
Notify("Copied","Discord invite")
end},
},44)
Lbl(c,"discord.gg/"..code,12,0.5,nil,16)
end

if cfg.ShowGame~=false then
local c=Card(root,UDim2.new(1,0,0,184))
New("UIListLayout",{SortOrder="LayoutOrder",Parent=c,FillDirection="Vertical",Padding=UDim.new(0,10)})
local top=New("Frame",{Parent=c,Size=UDim2.new(1,0,0,52),BackgroundTransparency=1},{
New("UIListLayout",{SortOrder="LayoutOrder",FillDirection="Horizontal",VerticalAlignment="Center",Padding=UDim.new(0,12)}),
})
New("ImageLabel",{
Parent=top,Size=UDim2.fromOffset(52,52),BackgroundTransparency=0.9,ScaleType="Crop",
Image="rbxthumb://type=GameIcon&id="..game.GameId.."&w=150&h=150",
ThemeTag={BackgroundColor3="Text"},
},{New("UICorner",{CornerRadius=UDim.new(0,12)})})
local txt=New("Frame",{Parent=top,Size=UDim2.new(1,-64,1,0),BackgroundTransparency=1},{
New("UIListLayout",{SortOrder="LayoutOrder",FillDirection="Vertical",VerticalAlignment="Center",Padding=UDim.new(0,2)}),
})
local gName=Lbl(txt,game.Name,16,0,semi,20)
local gMeta=Lbl(txt,"",13,0.5)
local creator=""
local function Meta()
gMeta.Text=string.format("%s%d/%d players",creator~=""and("by "..creator.."  ·  ")or"",#Players:GetPlayers(),Players.MaxPlayers)
end
Meta()
task.spawn(function()
local ok,info=pcall(function()return MarketplaceService:GetProductInfo(game.PlaceId)end)
if ok and info then
if info.Name then gName.Text=info.Name end
if info.Creator and info.Creator.Name then creator=info.Creator.Name end
Meta()
end
end)
local busy=false
local function Servers(order)
if not game.HttpGet then return nil end
local ok,res=pcall(function()
return HttpService:JSONDecode(game:HttpGet(string.format(
"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100",game.PlaceId,order)))
end)
if ok and type(res)=="table"then return res.data end
return nil
end
local function Join(id)
local ok=pcall(function()TeleportService:TeleportToPlaceInstance(game.PlaceId,id,plr)end)
if not ok then Notify("Teleport failed","Could not join the server")end
end
local function Pick(order,random)
if busy then return end
busy=true
task.spawn(function()
local list=Servers(order)
if not list then
Notify("Server list","Could not fetch servers")
else
local ok={}
for _,s in ipairs(list)do
if s.id~=game.JobId and s.playing and s.maxPlayers and s.playing<s.maxPlayers then table.insert(ok,s)end
end
if #ok==0 then
Notify("Server list","No other server found")
else
Join((random and ok[math.random(1,#ok)]or ok[1]).id)
end
end
task.wait(2)
busy=false
end)
end
ActionRow(c,{
{"Rejoin","refresh-cw",function()Join(game.JobId)end},
{"Hop","shuffle",function()Pick("Desc",true)end},
{"Lowest","users",function()Pick("Asc",false)end},
{"Job ID","copy",function()
if setclipboard then
pcall(setclipboard,game.JobId)
Notify("Job ID copied",game.JobId)
else
Notify("Job ID",game.JobId)
end
end},
},62)
local jid=game.JobId
local short=jid~=""and(jid:sub(1,8).."…"..jid:sub(-4))or"-"
Lbl(c,"Job "..short.."  ·  Place "..game.PlaceId,12,0.5,nil,16)
end

if cfg.ShowPerformance~=false then
el.Performance=select(2,Perf:New{
Window=win,WindUI=ui,Parent=root,Title="Performance",Color=accent,
ShowTooltip=cfg.ShowTooltip,
})
end

local totalL
do
local okE,exe=pcall(function()return(identifyexecutor())end)
local rows={
{"Executor",tostring(okE and exe or"Unknown")},
{"Place ID",tostring(game.PlaceId)},
{"Total time",Fmt(data.Seconds)},
}
local c=Card(root,UDim2.new(1,0,0,#rows*26+pad*2))
New("UIListLayout",{SortOrder="LayoutOrder",Parent=c,FillDirection="Vertical"})
for i,r in ipairs(rows)do
local f=New("Frame",{Parent=c,Size=UDim2.new(1,0,0,26),BackgroundTransparency=1})
Lbl(f,r[1],14,0.45,nil,26)
local v=Lbl(f,r[2],14,0,semi,26,"Right")
if i==3 then totalL=v end
end
end

local canvas=cfg.Tab and cfg.Tab.UIElements and cfg.Tab.UIElements.ContainerFrameCanvas
local function Play()
for i,c in ipairs(slides)do
c.Position=UDim2.fromOffset(0,16)
task.delay((i-1)*0.045,function()
Tween(c,0.4,{Position=UDim2.fromOffset(0,0)},Q,O):Play()
end)
end
end
if canvas then
Creator.AddSignal(canvas:GetPropertyChangedSignal"Visible",function()
if canvas.Visible then Play()end
end)
end

local started=os.clock()
local function Live()
local fps,ping=0,0
if el.Performance then
fps,ping=el.Performance.FPS,el.Performance.Ping
else
local ok,v=pcall(function()return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()end)
ping=ok and v or 0
fps=1/math.max(game:GetService"RunService".RenderStepped:Wait(),0.001)
end
fps=fps or 0
ping=ping or 0
fpsStat.v.Text=tostring(math.floor(fps+0.5))
pingStat.v.Text=math.floor(ping+0.5).."ms"
playersStat.v.Text=#Players:GetPlayers().."/"..Players.MaxPlayers
Tween(fpsStat.bar,0.4,{Size=UDim2.new(math.clamp(fps/144,0,1),0,1,0)}):Play()
Tween(pingStat.bar,0.4,{Size=UDim2.new(math.clamp(ping/300,0,1),0,1,0)}):Play()
Tween(playersStat.bar,0.4,{Size=UDim2.new(math.clamp(#Players:GetPlayers()/math.max(Players.MaxPlayers,1),0,1),0,1,0)}):Play()
end

task.spawn(function()
local n=0
while alive and root:IsDescendantOf(game)do
task.wait(1)
data.Seconds=data.Seconds+1
n=n+1
sessionL.Text=Fmt(os.clock()-started)
if totalL then totalL.Text=Fmt(data.Seconds)end
if canvas and canvas.Visible then Live()end
if n%30==0 then Save()end
end
Save()
end)

function el.SetTitle(self,t)el.Title=t end
function el.SetDesc(self,d)el.Desc=d end
function el.Destroy(self)
alive=false
Save()
if el.Performance then el.Performance:Destroy()end
root:Destroy()
end

return el.__type,el
end

return D
end

function a.ah()
local Creator=a.load'd'
local New=Creator.New
local C={}

function C.New(_,cfg)
local gap=cfg.Gap or 8
local itemGap=cfg.Tab and cfg.Tab.Gap or(cfg.Window.NewElements and 1 or 6)
local el={__type="Columns",Elements={}}
local root=New("Frame",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=cfg.Parent,
},{
New("UIListLayout",{FillDirection="Horizontal",Padding=UDim.new(0,gap),SortOrder="LayoutOrder"}),
})
el.ElementFrame=root
local em=cfg.ElementsModule

local function Side(name,order)
local f=New("Frame",{
Name=name,
LayoutOrder=order,
Size=UDim2.new(0.5,-gap/2,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=root,
},{
New("UIListLayout",{FillDirection="Vertical",Padding=UDim.new(0,itemGap),SortOrder="LayoutOrder"}),
})
local side={__type="Column",Elements={},ElementFrame=f}
local proxy=setmetatable({Elements={}},{__index=cfg.Tab})
em.Load(side,f,em.Elements,cfg.Window,cfg.WindUI,nil,em,cfg.UIScale,proxy)
return side
end

el.Left=Side("Left",1)
el.Right=Side("Right",2)
local lay=root:FindFirstChildOfClass"UIListLayout"
local stacked
local function Fit()
local sc=typeof(cfg.UIScale)=="number"and cfg.UIScale or 1
local narrow=root.AbsoluteSize.X/sc<(cfg.MinWidth or 340)
if narrow==stacked then return end
stacked=narrow
lay.FillDirection=narrow and Enum.FillDirection.Vertical or Enum.FillDirection.Horizontal
local sz=narrow and UDim2.new(1,0,0,0)or UDim2.new(0.5,-gap/2,0,0)
el.Left.ElementFrame.Size=sz
el.Right.ElementFrame.Size=sz
end
Creator.AddSignal(root:GetPropertyChangedSignal"AbsoluteSize",Fit)
task.defer(Fit)

function el.Destroy()
root:Destroy()
end

return el.__type,el
end

return C
end function a.ai()
local Creator=a.load'd'
local New,Tween=Creator.New,Creator.Tween
local T={}

function T.New(_,cfg)
local itemGap=cfg.Tab and cfg.Tab.Gap or(cfg.Window.NewElements and 1 or 6)
local el={__type="TabBox",Elements={},Tabs={},Selected=nil}
local em=cfg.ElementsModule

local root=New("Frame",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=cfg.Parent,
},{
New("UIListLayout",{FillDirection="Vertical",Padding=UDim.new(0,8),SortOrder="LayoutOrder"}),
})
el.ElementFrame=root

local bar=New("ScrollingFrame",{
LayoutOrder=1,
Size=UDim2.new(1,0,0,32),
BackgroundTransparency=1,
BorderSizePixel=0,
ScrollBarThickness=0,
ScrollingDirection="X",
AutomaticCanvasSize="X",
CanvasSize=UDim2.new(0,0,0,0),
Parent=root,
},{
New("UIListLayout",{FillDirection="Horizontal",Padding=UDim.new(0,6),VerticalAlignment="Center",SortOrder="LayoutOrder"}),
})

local pages=New("Frame",{
LayoutOrder=2,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=root,
})

function el.Select(_,i)
for j,t in ipairs(el.Tabs)do
local on=j==i
t.Page.Visible=on
Tween(t.Fill,0.2,{ImageTransparency=on and 0.12 or 1}):Play()
Tween(t.Label,0.2,{TextTransparency=on and 0 or 0.4}):Play()
Creator.SetThemeTag(t.Label,{TextColor3=on and"TabTextActive"or"Text"},0.2)
end
el.Selected=i
end

function el.Tab(_,tcfg)
tcfg=tcfg or{}
local idx=#el.Tabs+1

local page=New("Frame",{
Name="Page"..idx,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Visible=false,
Parent=pages,
},{
New("UIListLayout",{FillDirection="Vertical",Padding=UDim.new(0,itemGap),SortOrder="LayoutOrder"}),
})

local base=Creator.NewRoundFrame(99,"Squircle",{
Size=UDim2.fromScale(1,1),
ImageTransparency=0.93,
ThemeTag={ImageColor3="Text"},
})
local fill=Creator.NewRoundFrame(99,"Squircle",{
Size=UDim2.fromScale(1,1),
ImageTransparency=1,
ThemeTag={ImageColor3="TabBackgroundActive"},
})
local label=New("TextLabel",{
Text=tcfg.Title or("Tab "..idx),
TextSize=14,
TextTransparency=0.4,
AutomaticSize="XY",
BackgroundTransparency=1,
FontFace=Font.new(Creator.Font,Enum.FontWeight.SemiBold),
LayoutOrder=2,
ThemeTag={TextColor3="Text"},
})
local content=New("Frame",{
Size=UDim2.new(0,0,1,0),
AutomaticSize="X",
BackgroundTransparency=1,
},{
New("UIPadding",{PaddingLeft=UDim.new(0,12),PaddingRight=UDim.new(0,12)}),
New("UIListLayout",{FillDirection="Horizontal",VerticalAlignment="Center",Padding=UDim.new(0,6),SortOrder="LayoutOrder"}),
label,
})
if tcfg.Icon then
local ic=Creator.Image(tcfg.Icon,tcfg.Icon,0,cfg.Window.Folder,"TabBox",true)
ic.Size=UDim2.fromOffset(15,15)
ic.LayoutOrder=1
ic.Parent=content
end
local btn=New("TextButton",{
Text="",
AutoButtonColor=false,
LayoutOrder=idx,
Size=UDim2.new(0,0,0,30),
AutomaticSize="X",
BackgroundTransparency=1,
Parent=bar,
},{base,fill,content})

local tab={__type="TabBoxTab",Elements={},ElementFrame=page,Index=idx,Page=page,Fill=fill,Label=label}
function tab.Select()
el:Select(idx)
end
local proxy=setmetatable({Elements={}},{__index=cfg.Tab})
em.Load(tab,page,em.Elements,cfg.Window,cfg.WindUI,nil,em,cfg.UIScale,proxy)

el.Tabs[idx]=tab
if cfg.Fill then
tab.Btn=btn
content.AutomaticSize=Enum.AutomaticSize.None
content.Size=UDim2.fromScale(1,1)
content:FindFirstChildOfClass"UIListLayout".HorizontalAlignment=Enum.HorizontalAlignment.Center
local pd=content:FindFirstChildOfClass"UIPadding"
pd.PaddingLeft=UDim.new(0,4)
pd.PaddingRight=UDim.new(0,4)
label.TextSize=13
btn.AutomaticSize=Enum.AutomaticSize.None
local n=#el.Tabs
for _,t in ipairs(el.Tabs)do
t.Btn.Size=UDim2.new(1/n,-6*(n-1)/n,0,30)
end
end
Creator.AddSignal(btn.MouseButton1Click,function()
el:Select(idx)
end)
if idx==1 or tcfg.Selected then
el:Select(idx)
end
return tab
end

function el.Destroy()
root:Destroy()
end

return el.__type,el
end

return T
end

function a.aj()
local Creator=a.load'd'
local New,Tween=Creator.New,Creator.Tween
local UIS=game:GetService"UserInputService"
local Q,O=Enum.EasingStyle.Quint,Enum.EasingDirection.Out
local C={}

function C.New(_,cfg)
local win=cfg.Window
local ui=cfg.WindUI
local em=cfg.ElementsModule
local corner=win.ElementConfig.UICorner
local itemGap=cfg.Tab and cfg.Tab.Gap or(win.NewElements and 1 or 6)
local function Scale()return ui.UIScale or 1 end

local el={
__type="Container",
Elements={},
Title=cfg.Title or"Container",
Collapsed=false,
Detached=false,
}

local slot=New("Frame",{
Size=UDim2.new(1,0,0,0),AutomaticSize="Y",BackgroundTransparency=1,Parent=cfg.Parent,
})
el.ElementFrame=slot

local ph=Creator.NewRoundFrame(corner,"SquircleOutline",{
Size=UDim2.new(1,0,0,44),ImageTransparency=0.88,ThemeTag={ImageColor3="Text"},Visible=false,Parent=slot,
},{
New("TextLabel",{
Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text=el.Title.."  ·  detached",TextSize=13,
TextTransparency=0.55,FontFace=Font.new(Creator.Font,Enum.FontWeight.Medium),ThemeTag={TextColor3="Text"},
}),
})

local icon
if cfg.Icon then
icon=Creator.Image(cfg.Icon,cfg.Icon,0,win.Folder,"Container",true)
icon.Size=UDim2.fromOffset(16,16)
icon.LayoutOrder=1
end
local title=New("TextLabel",{
LayoutOrder=2,Text=el.Title,TextSize=14,BackgroundTransparency=1,TextXAlignment="Left",
TextTruncate="AtEnd",Size=UDim2.new(1,-(cfg.Icon and 24 or 0),1,0),
FontFace=Font.new(Creator.Font,Enum.FontWeight.SemiBold),ThemeTag={TextColor3="Text"},
})
local function Img(o)
if o:IsA"ImageLabel"then return o end
return o:FindFirstChildWhichIsA"ImageLabel"or o
end
local function IconBtn(name,anchorX)
local ic=Creator.Image(name,"container:"..name,0,win.Folder,"Container",true)
ic.Size=UDim2.fromOffset(16,16)
ic.AnchorPoint=Vector2.new(0.5,0.5)
ic.Position=UDim2.fromScale(0.5,0.5)
local b=New("TextButton",{
Text="",AutoButtonColor=false,Size=UDim2.fromOffset(26,26),BackgroundTransparency=1,
AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,anchorX,0.5,0),
},{ic})
return b,ic
end
local chevBtn,chevIcon=IconBtn("chevron-down",0)

local left=New("Frame",{Size=UDim2.new(1,-34,1,0),BackgroundTransparency=1},{
New("UIListLayout",{FillDirection="Horizontal",VerticalAlignment="Center",Padding=UDim.new(0,8),SortOrder="LayoutOrder"}),
icon,title,
})
local header=New("TextButton",{
Name="Header",LayoutOrder=1,Text="",AutoButtonColor=false,Size=UDim2.new(1,0,0,44),BackgroundTransparency=1,
},{
New("UIPadding",{PaddingLeft=UDim.new(0,14),PaddingRight=UDim.new(0,10)}),
left,chevBtn,
})

local divider=New("Frame",{
LayoutOrder=2,Size=UDim2.new(1,0,0,1),BackgroundTransparency=0.92,BorderSizePixel=0,
ThemeTag={BackgroundColor3="Text"},
})
local inner=New("Frame",{
Size=UDim2.new(1,0,0,0),AutomaticSize="Y",BackgroundTransparency=1,
},{
New("UIPadding",{
PaddingTop=UDim.new(0,10),PaddingLeft=UDim.new(0,10),PaddingRight=UDim.new(0,10),PaddingBottom=UDim.new(0,10),
}),
New("UIListLayout",{FillDirection="Vertical",Padding=UDim.new(0,itemGap),SortOrder="LayoutOrder"}),
})
local body=New("Frame",{
LayoutOrder=3,Size=UDim2.new(1,0,0,0),AutomaticSize="Y",BackgroundTransparency=1,ClipsDescendants=true,
},{inner})

local card=Creator.NewRoundFrame(corner,"Squircle",{
Name="ContainerCard",
Size=UDim2.new(1,0,0,0),AutomaticSize="Y",Parent=slot,
ImageTransparency=0.95,ThemeTag={ImageColor3="Text"},
},{
Creator.NewRoundFrame(corner,"SquircleOutline",{
Size=UDim2.fromScale(1,1),ImageTransparency=0.9,ThemeTag={ImageColor3="Text"},
}),
New("Frame",{Size=UDim2.new(1,0,0,0),AutomaticSize="Y",BackgroundTransparency=1},{
New("UIListLayout",{FillDirection="Vertical",SortOrder="LayoutOrder"}),
header,divider,body,
}),
})

local proxy=setmetatable({Elements={}},{__index=cfg.Tab})
em.Load(el,inner,em.Elements,win,ui,nil,em,cfg.UIScale,proxy)

function el.Fold(_,v)
if v==nil then v=not el.Collapsed end
if v==el.Collapsed then return end
el.Collapsed=v
Tween(chevIcon,0.25,{Rotation=v and-90 or 0},Q,O):Play()
if v then
body.AutomaticSize=Enum.AutomaticSize.None
body.Size=UDim2.new(1,0,0,body.AbsoluteSize.Y/Scale())
Tween(divider,0.2,{BackgroundTransparency=1},Enum.EasingStyle.Quad,O):Play()
local t=Tween(body,0.3,{Size=UDim2.new(1,0,0,0)},Enum.EasingStyle.Quart,O)
t:Play()
t.Completed:Connect(function()
if el.Collapsed then
body.Visible=false
divider.Visible=false
end
end)
else
divider.BackgroundTransparency=1
divider.Visible=true
Tween(divider,0.3,{BackgroundTransparency=0.92},Enum.EasingStyle.Quad,O):Play()
body.Visible=true
local h=inner.AbsoluteSize.Y/Scale()
inner.Position=UDim2.fromOffset(0,-10)
Tween(inner,0.32,{Position=UDim2.fromOffset(0,0)},Q,O):Play()
local t=Tween(body,0.38,{Size=UDim2.new(1,0,0,h)},Enum.EasingStyle.Back,O)
t:Play()
t.Completed:Connect(function()
if not el.Collapsed then
body.AutomaticSize=Enum.AutomaticSize.Y
body.Size=UDim2.new(1,0,0,0)
end
end)
end
end

local scaleObj
function el.Detach(_,v)
if v==nil then v=not el.Detached end
if v==el.Detached then return end
el.Detached=v
local gui=win.UIElements.Main.Parent
if v then
local abs=card.AbsolutePosition-gui.AbsolutePosition
local w=math.max(card.AbsoluteSize.X/Scale(),240)
ph.Visible=true
card.AutomaticSize=Enum.AutomaticSize.Y
card.Size=UDim2.fromOffset(w,0)
card.Position=UDim2.fromOffset(abs.X,abs.Y)
card.ZIndex=450
scaleObj=New("UIScale",{Scale=Scale(),Parent=card})
card.Parent=gui
Creator.SetThemeTag(card,{ImageColor3="WindowSearchBarBackground"})
card.ImageTransparency=0.02
else
ph.Visible=false
if scaleObj then scaleObj:Destroy()scaleObj=nil end
card.ZIndex=1
card.Position=UDim2.fromOffset(0,0)
card.Size=UDim2.new(1,0,0,0)
card.Parent=slot
Creator.SetThemeTag(card,{ImageColor3="Text"})
card.ImageTransparency=0.95
end
end

local dragging,start,origin=false,nil,nil
Creator.AddSignal(header.InputBegan,function(i)
if el.Detached and(i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch)then
dragging=true
start=i.Position
origin=card.Position
end
end)
Creator.AddSignal(UIS.InputChanged,function(i)
if dragging and(i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch)then
local d=i.Position-start
card.Position=UDim2.fromOffset(origin.X.Offset+d.X,origin.Y.Offset+d.Y)
end
end)
Creator.AddSignal(UIS.InputEnded,function(i)
if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
dragging=false
end
end)

Creator.AddSignal(chevBtn.MouseButton1Click,function()el:Fold()end)
local lastClick=0
Creator.AddSignal(header.MouseButton1Click,function()
local t=os.clock()
if cfg.Detachable~=false and t-lastClick<0.35 then
lastClick=0
el:Detach()
else
lastClick=t
end
end)

function el.SetTitle(_,t)
el.Title=t
title.Text=t
end
function el.Destroy()
if el.SubTitleLabel then el.SubTitleLabel:Destroy()end
card:Destroy()
slot:Destroy()
end

local okR,errR=pcall(function()
local tb=cfg.Tab
if tb and tb.UIElements and tb.UIElements.ContainerFrame and cfg.Parent and not cfg.Parent:FindFirstAncestor"ContainerCard"then
a.load'stb'.Reg(tb,el,slot,win,ui)
end
end)
if not okR then warn("[ GaleUI ] tab list: "..tostring(errR))end

if cfg.Collapsed then
task.defer(function()el:Fold(true)end)
end

return el.__type,el
end

return C
end

function a.ak()
--[[
	Ophyn Key System library (single-file bundle)

	Changes vs the previous bundle:
	  * utilities/panda fixed (CheckKey was pasted inside itself, so nothing compiled)
	  * shared utilities/http helper (request lookup + download/loadstring) used everywhere
	  * Lucide pack cached on disk
	  * invalid saved keys are deleted, Enter submits, 5 wrong keys = 30s lockout
	  * GUI mounts via gethui/CoreGui/PlayerGui and replaces a duplicate window
	  * get-key dropdown closes on outside click
	  * theme/font/gradient bindings are released when the window is destroyed
	  * removed dead modules (window/dialog, nothing.com/yeahnothing), renamed AirflowBlur
]]

local __modules = {}
local __cache = {}

local function import(path)
	local cached = __cache[path]
	if cached ~= nil then
		return cached
	end
	local loader = __modules[path]
	if not loader then
		error("module not found: " .. tostring(path))
	end
	local value = loader()
	__cache[path] = value
	return value
end

__modules["utilities/http"] = function()
	-- One place for "which HTTP function does this executor have" and "download + loadstring".
	local Http = {}

	local remoteCache = {} -- url -> loaded library

	function Http.request()
		return request
			or http_request
			or (syn and syn.request)
			or (http and http.request)
			or (fluxus and fluxus.request)
	end

	-- GET with optional retries. Returns body, or nil + reason.
	function Http.get(url, retries)
		local lastErr = "request failed"
		for attempt = 0, retries or 0 do
			if attempt > 0 then
				task.wait(0.4 * attempt)
			end

			local req = Http.request()
			if req then
				local ok, res = pcall(req, { Url = url, Method = "GET" })
				if ok and type(res) == "table" then
					if res.StatusCode == 200 and type(res.Body) == "string" and res.Body ~= "" then
						return res.Body
					end
					lastErr = "HTTP " .. tostring(res.StatusCode)
				elseif not ok then
					lastErr = tostring(res)
				end
			end

			local ok, body = pcall(function()
				return game:HttpGet(url)
			end)
			if ok and type(body) == "string" and body ~= "" then
				return body
			end
			if not ok then
				lastErr = tostring(body)
			end
		end
		return nil, lastErr
	end

	-- Downloads a Lua file, runs it and returns whatever it returns.
	-- Cached per url unless `fresh` is true. Returns lib, or nil + reason.
	function Http.loadRemote(url, retries, fresh)
		if not fresh and remoteCache[url] ~= nil then
			return remoteCache[url]
		end
		if not loadstring then
			return nil, "loadstring is not available"
		end

		local body, err = Http.get(url, retries or 1)
		if not body then
			return nil, err
		end

		local fn, compileErr = loadstring(body)
		if not fn then
			return nil, tostring(compileErr)
		end

		local ok, lib = pcall(fn)
		if not ok then
			return nil, tostring(lib)
		end

		if not fresh then
			remoteCache[url] = lib
		end
		return lib
	end

	return Http
end

__modules["images/images"] = function()
	-- All Roblox asset IDs (images, icons, and font) used by the UI.
	local Images = {
		FONT = "rbxassetid://12187365364",
		KEY = "rbxassetid://96510194465420",
		SUBMIT = "rbxassetid://113692007244654",
		LINK = "rbxassetid://114238209622913",
		DISCORD = "rbxassetid://127255077587058",
		GLOW = "rbxassetid://8992230677",
		LOGO = "rbxassetid://111673746737789",
		CLOSE_ICON = "rbxassetid://110786993356448",
		MOON_ICON = "rbxassetid://83380517901735",
		SHADOW = "rbxassetid://6014261993",
		GAME_PLACEHOLDER = "rbxassetid://74584987850498",
		KEYLESS = "rbxassetid://130551565616516",
	}

	return Images
end

__modules["variables"] = function()
	return {
		-- Window Config
		Title = "Ophyn",
		Description = "Key System",
		Logo = "rbxassetid://111673746737789", -- rbxassetid
		Theme = "Plant-Dark",
		Folder = "Ophyn-KSY",

		-- Buttons Config
		getkey = true,

		-- Intro Config
		Intro = "true", -- "false": fade-in on open, fade-out on close
		startintro_size = 80, -- initial square size
		squareintro_time = 1.2,
		squarecontorn = "true", -- "false": removes the outline around the intro square

		-- Themes Config
		Changelogocolor = true,
		Changeiconscolor = true,
		ChangeTheme = "true", -- "false": disable moon icon to change Theme

		-- Section Config
		discord_link = "",
		website_link = "",

		-- Cards ("true" / "false")
		Discord = "true",
		Website = "false",
		Informations = "true",

		-- Keyless mode: no key needed. Status becomes "Keyless" and Submit runs the Callback directly.
		Keyless = {
			enabled = false, -- true: turns keyless mode on
			disabletextbox = true, -- dims the key box and blocks typing
			disablegetkey = true, -- dims "Get a key" and blocks clicks
			showcard = true, -- shows the "Keyless Mode" card
			autoconfirm = false, -- true: runs the Callback automatically when the UI opens
		},

		-- Notification style
		NotifStyle = "1",

		-- Tabs style: "1" = Tabs in a column on the left, "2" = Tabs in a row under the topbar
		TabsStyle = "1",

		-- Games
		SupportedGames = {},

		-- Script Execution
		Callback = function(key)
			-- your script here
		end,
	}
end

__modules["utilities/jnkie"] = function()
	local Http = import("utilities/http")

	local SDK_URL = "https://jnkie.com/sdk/library.lua"

	local Jnkie = {}
	Jnkie.__index = Jnkie

	function Jnkie.new(config)
		config = config or {}
		local self = setmetatable({}, Jnkie)
		self.__isJnkieInstance = true
		self.service = config.Service or config.service
		self.identifier = config.Identifier or config.identifier
		self.provider = config.Provider or config.provider or "Mixed"
		self.client = nil
		self.loadError = nil

		if not self.service or self.service == "" then
			warn("[Jnkie] Service is missing — check your dashboard for the exact name")
		end
		if not self.identifier or self.identifier == "" then
			warn("[Jnkie] Identifier is missing — check your dashboard for your user ID")
		end

		return self
	end

	function Jnkie:_client()
		if self.client then
			return self.client
		end
		-- fresh = true: every instance gets its own library table, because we set
		-- service/identifier/provider on it below
		local lib, err = Http.loadRemote(SDK_URL, 1, true)
		if not lib then
			self.loadError = err
			warn("[Jnkie] failed to load SDK: " .. tostring(err))
			return nil
		end
		lib.service = self.service
		lib.identifier = self.identifier
		lib.provider = self.provider
		self.client = lib
		return lib
	end

	local function isSuccess(result)
		if type(result) ~= "table" then
			return false
		end
		if result.valid == true or result.success == true then
			return true
		end
		if result.message == "KEY_VALID" or result.message == "KEYLESS" then
			return true
		end
		return false
	end

	function Jnkie:CheckKey(key)
		local lib = self:_client()
		if not lib then
			return { valid = false, error = self.loadError or "SDK_LOAD_FAILED" }
		end
		local ok, result = pcall(lib.check_key, key)
		if not ok then
			return { valid = false, error = tostring(result) }
		end
		if type(result) ~= "table" then
			return { valid = false, error = "UNEXPECTED_RESPONSE: " .. tostring(result) }
		end
		result.valid = isSuccess(result)
		return result
	end

	function Jnkie:GetKeyLink()
		local lib = self:_client()
		if not lib then
			return nil, self.loadError or "SDK_LOAD_FAILED"
		end
		local ok, link, err = pcall(lib.get_key_link)
		if not ok then
			return nil, tostring(link)
		end
		return link, err
	end

	function Jnkie:Validator()
		local instance = self
		local adapter = setmetatable({
			__isJnkie = true,
			__instance = instance,
		}, {
			__call = function(_, key)
				local result = instance:CheckKey(key)
				local reason = result and (result.error or result.message)
				return result and result.valid == true, reason
			end,
		})
		return adapter
	end

	return Jnkie
end

__modules["utilities/lucide"] = function()
	-- Lucide icon support, backed by https://github.com/Footagesus/Icons (lucide/dist/Icons.lua).
	--
	-- Anywhere the UI takes an `Icon`, you can pass a Lucide name instead of an asset id:
	--   Tab:Section({ Title = "Main", Icon = "house" })
	--   Tab:Section({ Title = "Main", Icon = "lucide:house" }) -- same thing, explicit prefix
	--
	-- The pack is only downloaded the first time a Lucide name is used. It is then cached on
	-- disk (when the executor has readfile/writefile) so later runs don't wait for the network.

	local Http = import("utilities/http")

	local Lucide = {}

	local PACK_URL = "https://raw.githubusercontent.com/Footagesus/Icons/refs/heads/main/lucide/dist/Icons.lua"
	local CACHE_FOLDER = "Ophyn-KSY"
	local CACHE_FILE = CACHE_FOLDER .. "/lucide_pack.lua"
	local PREFIX = "lucide:"

	local pack = nil
	local failed = false
	local loading = false
	local preloaded = {}
	local warned = {}

	local function readCache()
		if not (isfile and readfile) then
			return nil
		end
		local ok, body = pcall(function()
			if isfile(CACHE_FILE) then
				return readfile(CACHE_FILE)
			end
		end)
		if ok and type(body) == "string" and body ~= "" then
			return body
		end
		return nil
	end

	local function writeCache(body)
		if not writefile then
			return
		end
		pcall(function()
			if isfolder and makefolder and not isfolder(CACHE_FOLDER) then
				makefolder(CACHE_FOLDER)
			end
			writefile(CACHE_FILE, body)
		end)
	end

	local function parsePack(body)
		local chunk, err = loadstring(body)
		if not chunk then
			error(err)
		end
		return chunk()
	end

	local function loadPack()
		if pack or failed then
			return pack
		end
		if loading then
			while loading do
				task.wait()
			end
			return pack
		end

		loading = true
		local ok, result = pcall(function()
			if not loadstring then
				error("loadstring is not available")
			end

			-- 1) disk cache
			local cached = readCache()
			if cached then
				local okParse, parsed = pcall(parsePack, cached)
				if okParse and type(parsed) == "table" then
					return parsed
				end
			end

			-- 2) network
			local body, err = Http.get(PACK_URL, 1)
			if not body then
				error("could not download the icon pack: " .. tostring(err))
			end
			local parsed = parsePack(body)
			if type(parsed) == "table" then
				writeCache(body)
			end
			return parsed
		end)
		loading = false

		if ok and type(result) == "table" then
			pack = result
		else
			failed = true
			warn("[Ophyn] Lucide icons unavailable: " .. tostring(result))
		end
		return pack
	end

	-- "rbxassetid://123" / 123 / "123" -> "rbxassetid://123"; anything else string-like is kept
	local function toAsset(value)
		if type(value) == "number" then
			return "rbxassetid://" .. tostring(math.floor(value))
		end
		if type(value) == "string" and value:match("^%d+$") then
			return "rbxassetid://" .. value
		end
		return value
	end

	-- true when `value` should be looked up in the Lucide pack (instead of used as an asset id)
	function Lucide.isName(value)
		if type(value) ~= "string" or value == "" then
			return false
		end
		if value:match("^%d+$") then
			return false -- bare asset id
		end
		if value:match("^rbx%a*://") or value:match("^https?://") then
			return false -- rbxassetid:// / rbxthumb:// / rbxasset:// / urls
		end
		return true
	end

	local function stripPrefix(name)
		if name:sub(1, #PREFIX):lower() == PREFIX then
			return name:sub(#PREFIX + 1)
		end
		return name
	end

	local function preload(sheet)
		if preloaded[sheet] then
			return
		end
		preloaded[sheet] = true
		task.spawn(function()
			pcall(function()
				game:GetService("ContentProvider"):PreloadAsync({ sheet })
			end)
		end)
	end

	-- Returns { Image = "rbxassetid://...", RectSize = Vector2, RectOffset = Vector2 }
	-- or nil when the name is unknown (or the pack could not be loaded).
	function Lucide.resolve(value)
		if not Lucide.isName(value) then
			return nil
		end

		local name = stripPrefix(value):lower():gsub("_", "-")
		local loaded = loadPack()
		if not loaded then
			return nil
		end

		local icons = loaded.Icons or loaded
		local entry = type(icons) == "table" and icons[name] or nil
		if type(entry) ~= "table" then
			if not warned[name] then
				warned[name] = true
				warn('[Ophyn] unknown Lucide icon "' .. tostring(value) .. '"')
			end
			return nil
		end

		local sheet = entry.Image
		if type(loaded.Spritesheets) == "table" and loaded.Spritesheets[tostring(entry.Image)] ~= nil then
			sheet = loaded.Spritesheets[tostring(entry.Image)]
		end
		sheet = toAsset(sheet)
		if type(sheet) ~= "string" then
			return nil
		end

		preload(sheet)
		return {
			Image = sheet,
			RectSize = entry.ImageRectSize or Vector2.new(0, 0),
			RectOffset = entry.ImageRectPosition or entry.ImageRectOffset or Vector2.new(0, 0),
		}
	end

	-- Points an ImageLabel/ImageButton at `value`, which can be a Lucide name or an asset id.
	-- Always resets the sprite rect, so an icon can be swapped between the two kinds safely.
	function Lucide.apply(label, value)
		local sprite = Lucide.resolve(value)
		if sprite then
			label.Image = sprite.Image
			label.ImageRectSize = sprite.RectSize
			label.ImageRectOffset = sprite.RectOffset
			return true
		end

		label.ImageRectSize = Vector2.new(0, 0)
		label.ImageRectOffset = Vector2.new(0, 0)
		if Lucide.isName(value) then
			label.Image = "" -- a Lucide name that could not be resolved: draw nothing
			return false
		end
		label.Image = value or ""
		return value ~= nil
	end

	return Lucide
end

__modules["utilities/panda"] = function()
	-- PandaAuth v4 adapter.
	local Http = import("utilities/http")

	local LIB_URL = "https://secure.pandauth.com/pv4/lib"

	local REASONS = {
		-- Not "invalid or expired": the Information card counts any reason containing "expir"
		-- as an expired key, so wrong keys would inflate that number.
		INVALID_KEY = "key is invalid.",
		RATE_LIMITED = "you are being rate limited, please wait a moment and try again.",
		NETWORK = "network error, please try again.",
		NO_SERVICE = "Panda ServiceId is missing or invalid.",
		NO_KEY = "key is empty.",
		NO_HTTP = "your executor doesn't support HTTP requests.",
		IDENTITY = "couldn't verify the Panda server identity, please try again later.",
		PROTOCOL = "Panda protocol error, please try again later.",
	}

	local Panda = {}
	Panda.__index = Panda

	function Panda.new(config)
		config = config or {}
		local self = setmetatable({}, Panda)

		local serviceId = config.ServiceId or config.Service or config.serviceId
		self.serviceId = serviceId ~= nil and tostring(serviceId) or ""
		self.debug = config.Debug == true

		self.lib = nil
		self.loading = false

		-- filled after a successful check
		self.isPremium = nil
		self.expiry = nil
		self.expiryUnix = nil
		self.timeLeft = nil

		if self.serviceId == "" then
			warn("[Panda] ServiceId is missing — check your Panda dashboard")
		end

		return self
	end

	-- Downloads + configures the Panda library once. Returns lib, or nil + reason.
	function Panda:_load()
		if self.lib then
			return self.lib
		end
		if self.serviceId == "" then
			return nil, REASONS.NO_SERVICE
		end

		while self.loading do
			task.wait(0.1)
		end
		if self.lib then
			return self.lib
		end

		self.loading = true
		local lib, err
		local ok, thrown = pcall(function()
			-- fresh = true: configure() below is per-instance (serviceId), don't share the table
			local result, loadErr = Http.loadRemote(LIB_URL, 1, true)
			if not result then
				err = "couldn't load the Panda library: " .. tostring(loadErr)
				return
			end
			if type(result) ~= "table" or type(result.configure) ~= "function" then
				err = "Panda library failed to initialize."
				return
			end

			local okConfig, configError = pcall(result.configure, {
				serviceId = self.serviceId,
				debug = self.debug,
				kickOnDetect = false,
			})
			if not okConfig then
				err = "couldn't configure the Panda library: " .. tostring(configError)
				return
			end
			lib = result
		end)
		self.loading = false -- always reset, even if something above threw

		if not ok then
			return nil, tostring(thrown)
		end
		if lib then
			self.lib = lib
			return lib
		end
		return nil, err
	end

	-- Returns valid (boolean), reason (string when invalid)
	function Panda:CheckKey(key)
		key = tostring(key or ""):match("^%s*(.-)%s*$")
		if key == "" then
			return false, REASONS.NO_KEY
		end

		local lib, err = self:_load()
		if not lib then
			return false, err
		end

		-- Preferred (PandaAuth v4): validateEx -> success, reason, isPremium
		if type(lib.validateEx) == "function" then
			local ok, success, reason, isPremium = pcall(lib.validateEx, key)
			if not ok then
				return false, tostring(success)
			end
			if success then
				self.isPremium = isPremium
				return true
			end
			return false, REASONS[reason] or tostring(reason or "key is invalid.")
		end

		-- Fallback: validate -> table | boolean
		if type(lib.validate) == "function" then
			local ok, result = pcall(lib.validate, key)
			if not ok then
				return false, tostring(result)
			end

			if result == true then
				return true
			end

			if type(result) == "table" then
				if result.success == true then
					self.isPremium = result.isPremium
					self.expiry = result.expiresAt
					self.expiryUnix = result.expiresAtUnix
					self.timeLeft = result.timeLeft
					return true
				end
				local reason = result.reason or result.error
				return false, REASONS[reason] or tostring(reason or "key is invalid.")
			end

			return false, "key is invalid."
		end

		return false, "Unsupported Panda library version."
	end

	function Panda:GetKeyLink()
		local lib, err = self:_load()
		if not lib then
			return nil, err
		end

		if type(lib.getKeyUrl) ~= "function" then
			return nil, "SDK does not support getKeyUrl()."
		end

		local ok, url = pcall(lib.getKeyUrl)
		if ok and type(url) == "string" and url ~= "" then
			return url
		end

		return nil, "Failed to obtain key link."
	end

	return Panda
end

__modules["utilities/platoboost"] = function()
	local HttpService = game:GetService("HttpService")
	local Players = game:GetService("Players")
	local Http = import("utilities/http")

	-- SHA-256 (hex digest) from the official Platoboost library.
	local sha256 = (function()
local a=2^32;local b=a-1;local function c(d,e)local f,g=0,1;while d~=0 or e~=0 do local h,i=d%2,e%2;local j=(h+i)%2;f=f+j*g;d=math.floor(d/2)e=math.floor(e/2)g=g*2 end;return f%a end;local function k(d,e,l,...)local m;if e then d=d%a;e=e%a;m=c(d,e)if l then m=k(m,l,...)end;return m elseif d then return d%a else return 0 end end;local function n(d,e,l,...)local m;if e then d=d%a;e=e%a;m=(d+e-c(d,e))/2;if l then m=n(m,l,...)end;return m elseif d then return d%a else return b end end;local function o(p)return b-p end;local function q(d,r)if r<0 then return lshift(d,-r)end;return math.floor(d%2^32/2^r)end;local function s(p,r)if r>31 or r<-31 then return 0 end;return q(p%a,r)end;local function lshift(d,r)if r<0 then return s(d,-r)end;return d*2^r%2^32 end;local function t(p,r)p=p%a;r=r%32;local u=n(p,2^r-1)return s(p,r)+lshift(u,32-r)end;local v={0x428a2f98,0x71374491,0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,0x923f82a4,0xab1c5ed5,0xd807aa98,0x12835b01,0x243185be,0x550c7dc3,0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,0xe49b69c1,0xefbe4786,0x0fc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,0x76f988da,0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,0x06ca6351,0x14292967,0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,0x650a7354,0x766a0abb,0x81c2c92e,0x92722c85,0xa2bfe8a1,0xa81a664b,0xc24b8b70,0xc76c51a3,0xd192e819,0xd6990624,0xf40e3585,0x106aa070,0x19a4c116,0x1e376c08,0x2748774c,0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,0x5b9cca4f,0x682e6ff3,0x748f82ee,0x78a5636f,0x84c87814,0x8cc70208,0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2}local function w(x)return string.gsub(x,".",function(l)return string.format("%02x",string.byte(l))end)end;local function y(z,A)local x=""for B=1,A do local C=z%256;x=string.char(C)..x;z=(z-C)/256 end;return x end;local function D(x,B)local A=0;for B=B,B+3 do A=A*256+string.byte(x,B)end;return A end;local function E(F,G)local H=64-(G+9)%64;G=y(8*G,8)F=F.."\128"..string.rep("\0",H)..G;assert(#F%64==0)return F end;local function I(J)J[1]=0x6a09e667;J[2]=0xbb67ae85;J[3]=0x3c6ef372;J[4]=0xa54ff53a;J[5]=0x510e527f;J[6]=0x9b05688c;J[7]=0x1f83d9ab;J[8]=0x5be0cd19;return J end;local function K(F,B,J)local L={}for M=1,16 do L[M]=D(F,B+(M-1)*4)end;for M=17,64 do local N=L[M-15]local O=k(t(N,7),t(N,18),s(N,3))N=L[M-2]L[M]=(L[M-16]+O+L[M-7]+k(t(N,17),t(N,19),s(N,10)))%a end;local d,e,l,P,Q,R,S,T=J[1],J[2],J[3],J[4],J[5],J[6],J[7],J[8]for B=1,64 do local O=k(t(d,2),t(d,13),t(d,22))local U=k(n(d,e),n(d,l),n(e,l))local V=(O+U)%a;local W=k(t(Q,6),t(Q,11),t(Q,25))local X=k(n(Q,R),n(o(Q),S))local Y=(T+W+X+v[B]+L[B])%a;T=S;S=R;R=Q;Q=(P+Y)%a;P=l;l=e;e=d;d=(Y+V)%a end;J[1]=(J[1]+d)%a;J[2]=(J[2]+e)%a;J[3]=(J[3]+l)%a;J[4]=(J[4]+P)%a;J[5]=(J[5]+Q)%a;J[6]=(J[6]+R)%a;J[7]=(J[7]+S)%a;J[8]=(J[8]+T)%a end;local function Z(F)F=E(F,#F)local J=I({})for B=1,#F,64 do K(F,B,J)end;return w(y(J[1],4)..y(J[2],4)..y(J[3],4)..y(J[4],4)..y(J[5],4)..y(J[6],4)..y(J[7],4)..y(J[8],4))end;
		return Z
	end)()

	local Platoboost = {}
	Platoboost.__index = Platoboost

	-- Tried in this order; the first one that answers is used.
	local HOSTS = { "https://api.platoboost.app", "https://api.platoboost.com", "https://api.platoboost.net" }
	local LINK_CACHE_TIME = 10 * 60
	local RATE_LIMIT_MESSAGE = "you are being rate limited, please wait 20 seconds and try again."
	local BAD_STATUS_MESSAGE = "server returned an invalid status code, please try again later."
	local JSON_HEADERS = { ["Content-Type"] = "application/json" }

	local rng = Random.new()

	local function getHwid()
		if gethwid then
			local ok, hwid = pcall(gethwid)
			if ok and hwid ~= nil and tostring(hwid) ~= "" then
				return tostring(hwid)
			end
		end
		local lp = Players.LocalPlayer
		return tostring(lp and lp.UserId or 0)
	end

	local function generateNonce()
		local chars = table.create(16)
		for i = 1, 16 do
			chars[i] = string.char(rng:NextInteger(97, 122))
		end
		return table.concat(chars)
	end

	local function decode(body)
		local ok, result = pcall(HttpService.JSONDecode, HttpService, body)
		if ok and type(result) == "table" then
			return result
		end
		return nil
	end

	function Platoboost.new(config)
		config = config or {}
		local self = setmetatable({}, Platoboost)
		self.__isPlatoboostInstance = true

		local service = config.ServiceId or config.Service or config.service
		self.service = tonumber(service) or service
		self.secret = config.Secret or config.secret

		local useNonce = config.UseNonce
		if useNonce == nil then
			useNonce = config.useNonce
		end
		self.useNonce = useNonce ~= false

		-- Optional: force one API host, e.g. Host = "https://api.platoboost.app"
		local host = config.Host or config.host
		if type(host) == "string" and host ~= "" then
			host = host:gsub("/+$", "")
			if not host:match("^https?://") then
				host = "https://" .. host
			end
			self.host = host
		end
		self.identifier = nil
		self.requestSending = false
		self.cachedLink = nil
		self.cachedTime = 0

		if self.service == nil or self.service == "" then
			warn("[Platoboost] ServiceId is missing — check your Platoboost dashboard")
		end
		if self.useNonce and (type(self.secret) ~= "string" or self.secret == "") then
			warn("[Platoboost] Secret is missing — keys can't be verified without it")
		end

		return self
	end

	-- Picks the first host that answers /public/connectivity (200 or 429).
	-- If none answers, the first one in HOSTS is used.
	function Platoboost:_host()
		if self.host then
			return self.host
		end
		local req = Http.request()
		if req then
			for _, host in ipairs(HOSTS) do
				local ok, res = pcall(req, { Url = host .. "/public/connectivity", Method = "GET" })
				if ok and type(res) == "table" and (res.StatusCode == 200 or res.StatusCode == 429) then
					self.host = host
					return self.host
				end
			end
		end
		self.host = HOSTS[1]
		return self.host
	end

	function Platoboost:_identifier()
		if not self.identifier then
			self.identifier = sha256(getHwid())
		end
		return self.identifier
	end

	function Platoboost:_send(options)
		local req = Http.request()
		if not req then
			return nil, "your executor doesn't support HTTP requests."
		end
		local ok, res = pcall(req, options)
		if not ok then
			return nil, tostring(res)
		end
		if type(res) ~= "table" then
			return nil, "invalid response from server."
		end
		return res
	end

	-- Returns link, or nil + reason
	function Platoboost:GetKeyLink()
		if self.cachedLink and self.cachedTime + LINK_CACHE_TIME > os.time() then
			return self.cachedLink
		end
		if self.service == nil or self.service == "" then
			return nil, "Platoboost ServiceId is missing."
		end

		local res, err = self:_send({
			Url = self:_host() .. "/public/start",
			Method = "POST",
			Body = HttpService:JSONEncode({
				service = self.service,
				identifier = self:_identifier(),
			}),
			Headers = JSON_HEADERS,
		})
		if not res then
			return nil, err
		end

		if res.StatusCode == 200 then
			local decoded = decode(res.Body)
			if decoded then
				if decoded.success == true and type(decoded.data) == "table" and decoded.data.url then
					self.cachedLink = decoded.data.url
					self.cachedTime = os.time()
					return self.cachedLink
				end
				return nil, tostring(decoded.message or "Failed to get link.")
			end
		elseif res.StatusCode == 429 then
			return nil, RATE_LIMIT_MESSAGE
		end
		return nil, "Failed to get link."
	end

	-- With UseNonce the server signs its answer with the secret; check it.
	function Platoboost:_integrityOk(data, nonce)
		if not self.useNonce then
			return true
		end
		return data.hash == sha256("true" .. "-" .. nonce .. "-" .. tostring(self.secret))
	end

	function Platoboost:_redeem(key)
		local nonce = generateNonce()
		local body = {
			identifier = self:_identifier(),
			key = key,
		}
		if self.useNonce then
			body.nonce = nonce
		end

		local res, err = self:_send({
			Url = self:_host() .. "/public/redeem/" .. tostring(self.service),
			Method = "POST",
			Body = HttpService:JSONEncode(body),
			Headers = JSON_HEADERS,
		})
		if not res then
			return false, err
		end
		if res.StatusCode == 429 then
			return false, RATE_LIMIT_MESSAGE
		end
		if res.StatusCode ~= 200 then
			return false, BAD_STATUS_MESSAGE
		end

		local decoded = decode(res.Body)
		if not decoded then
			return false, "invalid response from server."
		end
		if decoded.success ~= true then
			local message = tostring(decoded.message or "request failed.")
			if message:sub(1, 27) == "unique constraint violation" then
				return false, "you already have an active key, please wait for it to expire before redeeming it."
			end
			return false, message
		end

		local data = type(decoded.data) == "table" and decoded.data or {}
		if data.valid ~= true then
			return false, "key is invalid."
		end
		if not self:_integrityOk(data, nonce) then
			return false, "failed to verify integrity."
		end
		return true
	end

	function Platoboost:_verify(key)
		local nonce = generateNonce()
		local url = self:_host()
			.. "/public/whitelist/"
			.. tostring(self.service)
			.. "?identifier="
			.. self:_identifier()
			.. "&key="
			.. HttpService:UrlEncode(key)
		if self.useNonce then
			url = url .. "&nonce=" .. nonce
		end

		local res, err = self:_send({ Url = url, Method = "GET" })
		if not res then
			return false, err
		end
		if res.StatusCode == 429 then
			return false, RATE_LIMIT_MESSAGE
		end
		if res.StatusCode ~= 200 then
			return false, BAD_STATUS_MESSAGE
		end

		local decoded = decode(res.Body)
		if not decoded then
			return false, "invalid response from server."
		end
		if decoded.success ~= true then
			return false, tostring(decoded.message or "request failed.")
		end

		local data = type(decoded.data) == "table" and decoded.data or {}
		if data.valid == true then
			if not self:_integrityOk(data, nonce) then
				return false, "failed to verify integrity."
			end
			return true
		end

		-- Keys from the Platoboost site start with KEY_ and must be redeemed first
		if key:sub(1, 4) == "KEY_" then
			return self:_redeem(key)
		end
		return false, "key is invalid."
	end

	-- Returns valid (boolean), reason (string when invalid)
	function Platoboost:CheckKey(key)
		key = tostring(key or ""):match("^%s*(.-)%s*$")
		if key == "" then
			return false, "key is empty."
		end
		if self.service == nil or self.service == "" then
			return false, "Platoboost ServiceId is missing."
		end
		if self.useNonce and (type(self.secret) ~= "string" or self.secret == "") then
			return false, "Platoboost Secret is missing."
		end
		if self.requestSending then
			return false, "a request is already being sent, please slow down."
		end

		self.requestSending = true
		local ok, valid, reason = pcall(self._verify, self, key)
		self.requestSending = false

		if not ok then
			return false, tostring(valid)
		end
		return valid == true, reason
	end

	function Platoboost:Validator()
		local instance = self
		return setmetatable({
			__isPlatoboost = true,
			__instance = instance,
		}, {
			__call = function(_, key)
				return instance:CheckKey(key)
			end,
		})
	end

	return Platoboost
end

__modules["components/window/notification"] = function()
local Lighting = game:GetService("Lighting")

local Notification = {}

-- NotifStyle: "1" Stripe | "2" Pill | "3" Island | "4" Ring | "5" Solid (names work too)
local STYLE_BY_NAME = { stripe = "1", pill = "2", island = "3", ring = "4", solid = "5" }

function Notification.new(ctx)
	local C = ctx.C
	local make, frame, text, round = ctx.make, ctx.frame, ctx.text, ctx.round
	local tween, prep, fade = ctx.tween, ctx.prep, ctx.fade
	local root, cfg, Images = ctx.root, ctx.cfg, ctx.images
	local FONT, FONT_BOLD = ctx.FONT, ctx.FONT_BOLD
	local markBoldFont = ctx.markBoldFont

	local NOTIF_W = cfg.NOTIF_W
	local NOTIF_TRANSPARENCY = cfg.NOTIF_TRANSPARENCY
	local NOTIF_COLOR = cfg.NOTIF_COLOR
	local NOTIF_BLUR = cfg.NOTIF_BLUR

	local ISLAND_W = 260
	local RING_DOTS = 28
	local MAX_NOTIFS = 4

	local WHITE = Color3.fromRGB(255, 255, 255)
	local DARK = Color3.fromRGB(11, 11, 11)

	local ICONS = {
		key = { Images.KEY, 18 },
		submit = { Images.SUBMIT, 18 },
		link = { Images.LINK, 18 },
		discord = { Images.DISCORD, 18 },
		close = { Images.CLOSE_ICON, 14 },
		moon = { Images.MOON_ICON, 14 },
	}

	local function kindColor(kind)
		if kind == "success" then
			return C.success
		elseif kind == "warn" then
			return C.warn
		elseif kind == "error" then
			return C.error
		end
		return C.accent
	end

	-- Readable icon/text color on top of a filled color
	local function contrastOn(color)
		local luminance = 0.299 * color.R + 0.587 * color.G + 0.114 * color.B
		return luminance > 0.55 and DARK or WHITE
	end

	local function cardHover()
		return NOTIF_COLOR == "bg" and C.card or C.btn2
	end

	-- Bottom-right stack (Stripe, Pill, Ring, Solid)
	local cornerHolder = make("Frame", {
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -16, 1, -8),
		Size = UDim2.new(0, NOTIF_W, 1, -16),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 20,
	}, root)
	make("UIListLayout", {
		SortOrder = Enum.SortOrder.LayoutOrder,
		VerticalAlignment = Enum.VerticalAlignment.Bottom,
		HorizontalAlignment = Enum.HorizontalAlignment.Right,
	}, cornerHolder)

	-- Top-center stack (Island)
	local islandHolder = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 12),
		Size = UDim2.new(0, ISLAND_W, 1, -24),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 20,
	}, root)
	make("UIListLayout", {
		SortOrder = Enum.SortOrder.LayoutOrder,
		VerticalAlignment = Enum.VerticalAlignment.Top,
		HorizontalAlignment = Enum.HorizontalAlignment.Center,
	}, islandHolder)

	local notifCount = 0
	local activeNotifs = {}

	local Blur = { effect = nil, users = 0 }

	function Blur.to(size, time)
		if NOTIF_BLUR <= 0 then
			return
		end
		if not Blur.effect then
			local ok, effect = pcall(function()
				local e = Instance.new("BlurEffect")
				e.Name = "OphynBlur"
				e.Size = 0
				e.Parent = Lighting
				return e
			end)
			if not ok then
				return
			end
			Blur.effect = effect
		end
		tween(Blur.effect, time, { Size = size })
	end

	function Blur.acquire()
		Blur.users += 1
		Blur.to(NOTIF_BLUR, 0.35)
	end

	function Blur.release()
		Blur.users = math.max(Blur.users - 1, 0)
		if Blur.users == 0 and Blur.effect then
			Blur.to(0, 0.5)
		end
	end

	root.Destroying:Connect(function()
		if Blur.effect then
			Blur.effect:Destroy()
			Blur.effect = nil
		end
	end)

	-- Shared builders

	local function newWrapper(holder, width, height)
		return make("Frame", {
			LayoutOrder = notifCount,
			Size = UDim2.new(0, width, 0, height + 8),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
		}, holder)
	end

	local function newToast(wrapper, props, radius, strokeColor)
		props.BorderSizePixel = 0
		props.AutoButtonColor = false
		props.ClipsDescendants = true
		props.Text = ""
		local toast = make("TextButton", props, wrapper)
		round(toast, radius, strokeColor)
		local stroke = toast:FindFirstChildOfClass("UIStroke")
		if stroke then
			stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			stroke.Transparency = 0.35
		end
		return toast
	end

	local function label(parent, str, x, y, w, h, size, color, bold)
		local l = text(parent, str, x, y, w, h, size, color)
		if bold then
			-- Route through markBoldFont (not a raw FontFace assign) so this label
			-- is registered as bold in fontBindings; otherwise the next
			-- SetUIFont/SetTitleFont call flattens it back to the regular weight.
			markBoldFont(l)
		end
		l.TextTruncate = Enum.TextTruncate.AtEnd
		return l
	end

	local function iconImage(parent, spec, color, size)
		return make("ImageLabel", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 0),
			Size = UDim2.new(0, size, 0, size),
			BackgroundTransparency = 1,
			Image = spec[1],
			ImageColor3 = color,
		}, parent)
	end

	-- 1 · Stripe: color bar on the left + countdown line at the bottom
	local function buildStripe(title, message, color)
		local W, H = NOTIF_W, 62
		local wrapper = newWrapper(cornerHolder, W, H)
		local toast = newToast(wrapper, {
			Position = UDim2.new(0, 40, 0, 0),
			Size = UDim2.new(0, W, 0, H),
			BackgroundColor3 = C[NOTIF_COLOR],
			BackgroundTransparency = NOTIF_TRANSPARENCY,
		}, 10, C.stroke)

		round(frame(toast, 8, 10, 3, H - 20, color, 0), 2)
		label(toast, title, 22, 11, W - 36, 18, 13, C.text, true)
		label(toast, message, 22, 30, W - 36, 16, 12, C.muted)

		local trackW = W - 44
		round(frame(toast, 22, H - 9, trackW, 2, color, 0.8), 1)
		local fill = frame(toast, 22, H - 9, trackW, 2, color, 0)
		round(fill, 1)

		return {
			wrapper = wrapper,
			toast = toast,
			startPos = UDim2.new(0, 40, 0, 0),
			restPos = UDim2.new(0, 0, 0, 0),
			baseColor = C[NOTIF_COLOR],
			hoverColor = cardHover(),
			progress = function(fraction)
				tween(
					fill,
					0.06,
					{ Size = UDim2.new(0, math.floor(trackW * fraction), 0, 2) },
					Enum.EasingStyle.Linear
				)
			end,
		}
	end

	-- 2 · Pill: compact capsule; long text wraps to more lines (never cut)
	local function escapeRich(str)
		return (str:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))
	end

	local function buildPill(title, message, color, spec)
		local H = 36
		local wrapper = make("Frame", {
			LayoutOrder = notifCount,
			Size = UDim2.new(0, NOTIF_W, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
		}, cornerHolder)
		make("UIPadding", { PaddingBottom = UDim.new(0, 8) }, wrapper)

		local toast = newToast(wrapper, {
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, 40, 0, 0),
			Size = UDim2.new(0, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.XY,
			BackgroundColor3 = C[NOTIF_COLOR],
			BackgroundTransparency = NOTIF_TRANSPARENCY,
		}, H / 2, C.stroke)
		make("UISizeConstraint", { MinSize = Vector2.new(0, H) }, toast)
		make("UIPadding", {
			PaddingLeft = UDim.new(0, 6),
			PaddingRight = UDim.new(0, 14),
			PaddingTop = UDim.new(0, 6),
			PaddingBottom = UDim.new(0, 6),
		}, toast)
		make("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 8),
		}, toast)

		local badge = make("Frame", {
			LayoutOrder = 1,
			Size = UDim2.new(0, 24, 0, 24),
			BackgroundColor3 = color,
			BorderSizePixel = 0,
		}, toast)
		make("UICorner", { CornerRadius = UDim.new(1, 0) }, badge)
		iconImage(badge, spec, contrastOn(color), math.min(spec[2], 14))

		local rich = "<b>" .. escapeRich(title) .. "</b>"
		if message ~= "" then
			rich = rich .. '  <font color="#' .. C.muted:ToHex() .. '">' .. escapeRich(message) .. "</font>"
		end
		local body = make("TextLabel", {
			LayoutOrder = 2,
			Size = UDim2.new(0, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.XY,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			RichText = true,
			TextWrapped = true,
			Text = rich,
			TextSize = 13,
			TextColor3 = C.text,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Center,
			FontFace = FONT,
		}, toast)
		make("UISizeConstraint", { MaxSize = Vector2.new(NOTIF_W - 52, math.huge) }, body)

		return {
			wrapper = wrapper,
			toast = toast,
			startPos = UDim2.new(1, 40, 0, 0),
			restPos = UDim2.new(1, 0, 0, 0),
			baseColor = C[NOTIF_COLOR],
			hoverColor = cardHover(),
		}
	end

	-- 3 · Island: dark capsule at the top center that expands in
	local function buildIsland(title, message, color, spec)
		local W, H = ISLAND_W, 52
		local border = Color3.fromRGB(42, 42, 48)
		local wrapper = newWrapper(islandHolder, W, H)
		local toast = newToast(wrapper, {
			AnchorPoint = Vector2.new(0.5, 0),
			Position = UDim2.new(0.5, 0, 0, -70),
			Size = UDim2.new(0, H, 0, H),
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 0.06,
		}, H / 2, border)

		local badge = frame(toast, 10, 10, 32, 32, color, 0)
		make("UICorner", { CornerRadius = UDim.new(1, 0) }, badge)
		iconImage(badge, spec, contrastOn(color), spec[2])

		label(toast, title, 54, 9, W - 70, 16, 13, Color3.fromRGB(244, 244, 245), true)
		label(toast, message, 54, 27, W - 70, 14, 12, Color3.fromRGB(154, 154, 162))

		return {
			wrapper = wrapper,
			toast = toast,
			baseColor = Color3.fromRGB(0, 0, 0),
			hoverColor = Color3.fromRGB(22, 22, 26),
			enter = function(items)
				fade(items, 1, 0.25)
				tween(toast, 0.4, { Position = UDim2.new(0.5, 0, 0, 0) }, Enum.EasingStyle.Quint)
				task.delay(0.12, function()
					tween(toast, 0.5, { Size = UDim2.new(0, W, 0, H) }, Enum.EasingStyle.Quint)
				end)
			end,
			leave = function(items)
				fade(items, 0, 0.25)
				tween(
					toast,
					0.3,
					{ Size = UDim2.new(0, H, 0, H) },
					Enum.EasingStyle.Quint,
					Enum.EasingDirection.In
				)
				task.delay(0.15, function()
					tween(
						toast,
						0.3,
						{ Position = UDim2.new(0.5, 0, 0, -70) },
						Enum.EasingStyle.Quint,
						Enum.EasingDirection.In
					)
				end)
			end,
		}
	end

	-- 4 · Ring: icon inside a circular timer
	local function buildRing(title, message, color, spec)
		local W, H = NOTIF_W, 60
		local wrapper = newWrapper(cornerHolder, W, H)
		local toast = newToast(wrapper, {
			Position = UDim2.new(0, 40, 0, 0),
			Size = UDim2.new(0, W, 0, H),
			BackgroundColor3 = C[NOTIF_COLOR],
			BackgroundTransparency = NOTIF_TRANSPARENCY,
		}, 10, C.stroke)

		local ringBox = frame(toast, 10, 10, 40, 40)
		local dots = {}
		for i = 0, RING_DOTS - 1 do
			local angle = (i / RING_DOTS) * math.pi * 2 - math.pi / 2
			local dot = make("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0.5 + math.cos(angle) * 0.425, 0, 0.5 + math.sin(angle) * 0.425, 0),
				Size = UDim2.new(0, 3, 0, 3),
				BackgroundColor3 = color,
				BorderSizePixel = 0,
			}, ringBox)
			make("UICorner", { CornerRadius = UDim.new(1, 0) }, dot)
			dots[#dots + 1] = dot
		end
		iconImage(ringBox, spec, ctx.tintIcons and color or WHITE, math.min(spec[2], 18))

		label(toast, title, 62, 11, W - 76, 18, 13, C.text, true)
		label(toast, message, 62, 31, W - 76, 16, 12, C.muted)

		local lastLit = RING_DOTS
		return {
			wrapper = wrapper,
			toast = toast,
			startPos = UDim2.new(0, 40, 0, 0),
			restPos = UDim2.new(0, 0, 0, 0),
			baseColor = C[NOTIF_COLOR],
			hoverColor = cardHover(),
			progress = function(fraction)
				local lit = math.ceil(fraction * RING_DOTS)
				if lit >= lastLit then
					return
				end
				for i = lit + 1, lastLit do
					tween(dots[i], 0.15, { BackgroundTransparency = 0.82 })
				end
				lastLit = lit
			end,
		}
	end

	-- 5 · Solid: filled with the status color
	local function buildSolid(title, message, color, spec)
		local W, H = NOTIF_W, 58
		local onColor = contrastOn(color)
		local wrapper = newWrapper(cornerHolder, W, H)
		local toast = newToast(wrapper, {
			Position = UDim2.new(0, 40, 0, 0),
			Size = UDim2.new(0, W, 0, H),
			BackgroundColor3 = color,
			BackgroundTransparency = 0.04,
		}, 10, nil)

		local iconBox = frame(toast, 14, (H - 22) / 2, 22, 22)
		iconImage(iconBox, spec, onColor, math.min(spec[2] + 4, 22))

		label(toast, title, 48, 10, W - 62, 18, 13, onColor, true)
		label(toast, message, 48, 30, W - 62, 16, 12, onColor:Lerp(color, 0.35))

		return {
			wrapper = wrapper,
			toast = toast,
			startPos = UDim2.new(0, 40, 0, 0),
			restPos = UDim2.new(0, 0, 0, 0),
			baseColor = color,
			hoverColor = color:Lerp(WHITE, 0.12),
		}
	end

	local STYLES = {
		["1"] = buildStripe,
		["2"] = buildPill,
		["3"] = buildIsland,
		["4"] = buildRing,
		["5"] = buildSolid,
	}

	local function resolveKey()
		local raw = ctx.getStyle and ctx.getStyle() or "1"
		local key = (tostring(raw):lower():gsub("%s+", ""))
		key = STYLE_BY_NAME[key] or key
		return STYLES[key] and key or "1"
	end

	local function resolveStyle()
		return STYLES[resolveKey()]
	end

	local function notify(title, message, kind, iconKey, duration)
		kind = kind or "info"
		duration = duration or 3.5
		title = tostring(title or "")
		message = tostring(message or "")
		local color = kindColor(kind)
		local spec = ICONS[iconKey] or (kind == "error" and ICONS.close or ICONS.key)

		notifCount += 1
		Blur.acquire()

		local n = resolveStyle()(title, message, color, spec)
		local wrapper, toast = n.wrapper, n.toast

		local items = prep(toast)
		fade(items, 0)

		local handle = {}
		local dismissed = false
		function handle.dismiss()
			if dismissed then
				return
			end
			dismissed = true
			Blur.release()
			local idx = table.find(activeNotifs, handle)
			if idx then
				table.remove(activeNotifs, idx)
			end
			if n.leave then
				n.leave(items)
			else
				fade(items, 0, 0.25)
				tween(toast, 0.3, { Position = n.startPos }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
			end
			task.delay(0.28, function()
				local size = wrapper.Size
				local height = wrapper.AbsoluteSize.Y
				wrapper.AutomaticSize = Enum.AutomaticSize.None
				wrapper.Size = UDim2.new(size.X.Scale, size.X.Offset, 0, height)
				tween(wrapper, 0.2, { Size = UDim2.new(size.X.Scale, size.X.Offset, 0, 0) })
				task.delay(0.22, function()
					wrapper:Destroy()
				end)
			end)
		end

		toast.MouseButton1Click:Connect(handle.dismiss)

		if n.enter then
			n.enter(items)
		else
			fade(items, 1, 0.3)
			tween(toast, 0.45, { Position = n.restPos }, Enum.EasingStyle.Quint)
		end

		local hovering, hoverSince = false, 0
		toast.MouseEnter:Connect(function()
			if dismissed then
				return
			end
			hovering = true
			hoverSince = os.clock()
			tween(toast, 0.15, { BackgroundColor3 = n.hoverColor })
		end)
		toast.MouseLeave:Connect(function()
			if dismissed then
				return
			end
			hovering = false
			tween(toast, 0.15, { BackgroundColor3 = n.baseColor })
		end)

		task.spawn(function()
			local remaining = duration
			local started = os.clock()
			local last = started
			while not dismissed do
				task.wait(0.05)
				local now = os.clock()
				if not (hovering and now - hoverSince < 8) then
					remaining -= now - last
				end
				last = now
				if n.progress and now - started > 0.35 then
					n.progress(math.clamp(remaining / duration, 0, 1))
				end
				if remaining <= 0 then
					handle.dismiss()
					break
				end
			end
		end)

		table.insert(activeNotifs, handle)
		while #activeNotifs > MAX_NOTIFS do
			activeNotifs[1].dismiss()
		end

		return handle
	end

	local function dismissAll()
		for i = #activeNotifs, 1, -1 do
			activeNotifs[i].dismiss()
		end
	end

	return {
		notify = notify,
		dismissAll = dismissAll,
		styleKey = resolveKey,
		blur = Blur,
	}
end

return Notification
end

__modules["components/window/pages"] = function()
-- Page 2 of the window. It sits right below the Key System: a down arrow at the bottom
-- of the Key System slides the Key System up and brings this page in (a topbar, the Tabs
-- under it, and the content of the selected Tab: Sections and Paragraphs).
--
--   local OphynWindow = KeySystem.new({ ... })
--
--   local Tab = OphynWindow({ Title = "Main", Icon = "rbxassetid://..." })
--
--   Tab:Section({ Title = "Section", Icon = "rbxassetid://..." })
--
--   -- Tabs style: KeySystem:SetTabsStyle("1") = column on the left (default),
--   --             KeySystem:SetTabsStyle("2") = row right under the topbar.
--
--   -- Every Icon also accepts a Lucide icon name (https://lucide.dev/icons), loaded from
--   -- github.com/Footagesus/Icons the first time one is used:
--   local Tab = OphynWindow({ Title = "Main", Icon = "house" })
--   Tab:Section({ Title = "Section", Icon = "lucide:settings" })
--
--   Tab:Paragraph({
--       Title = "Paragraph",
--       Desc = "Test Paragraph",
--       Color = "Red", -- leave it blank to follow the theme
--       Buttons = { { Icon = "rbxassetid://...", Title = "Button 1", Callback = function() end } },
--   })

local Pages = {}

local NAMED_COLORS = {
	red = Color3.fromRGB(229, 57, 53),
	orange = Color3.fromRGB(245, 124, 0),
	yellow = Color3.fromRGB(250, 204, 21),
	green = Color3.fromRGB(34, 160, 80),
	teal = Color3.fromRGB(20, 160, 150),
	cyan = Color3.fromRGB(6, 182, 212),
	blue = Color3.fromRGB(59, 130, 246),
	indigo = Color3.fromRGB(99, 102, 241),
	purple = Color3.fromRGB(147, 51, 234),
	pink = Color3.fromRGB(236, 72, 153),
	grey = Color3.fromRGB(100, 100, 108),
	gray = Color3.fromRGB(100, 100, 108),
	white = Color3.fromRGB(245, 245, 245),
	black = Color3.fromRGB(16, 16, 16),
}

-- Accepts a Color3, a color name ("Red", "Blue", ...) or a hex string ("#RRGGBB").
-- Returns nil for anything else, which makes the Paragraph follow the theme.
local function parseColor(value)
	if value == nil or value == "" then
		return nil
	end
	if typeof(value) == "Color3" then
		return value
	end
	if type(value) == "string" then
		local named = NAMED_COLORS[value:lower()]
		if named then
			return named
		end
		local hex = value:match("^#?(%x%x%x%x%x%x)$")
		if hex then
			return Color3.fromHex(hex)
		end
	end
	return nil
end

function Pages.new(ctx)
	local C, make, round = ctx.C, ctx.make, ctx.round
	local tween, prep, fade = ctx.tween, ctx.prep, ctx.fade
	local setRole, icon, assetId = ctx.setRole, ctx.icon, ctx.assetId
	local contrastOn, iconRole, logoRole = ctx.contrastOn, ctx.iconRole, ctx.logoRole
	local FONT, FONT_BOLD, Images = ctx.FONT, ctx.FONT_BOLD, ctx.images
	local state, content, canvas = ctx.state, ctx.content, ctx.canvas
	local W, H = ctx.width, ctx.height

	local TOPBAR_H = 38
	local SIDE_W = 124
	local SLIDE_TIME = 0.55
	local Quint = Enum.EasingStyle.Quint

	-- Section title look: a bit bigger than before and slightly see-through
	local SECTION_TEXT_SIZE = 15
	local SECTION_TEXT_TRANSPARENCY = 0.35

	-- Switching Tabs: the content rises a few pixels while its elements fade in one after
	-- the other (the stagger is capped so a Tab with many elements doesn't feel slow)
	local TAB_SLIDE = 10
	local TAB_IN_TIME = 0.32
	local TAB_STAGGER = 0.045
	local TAB_STAGGER_MAX = 0.4

	-- Both arrows (down: show the Tabs / up: back to the Key System) reuse the Submit
	-- button's icon. If that icon points right, 90 turns it to point down and -90 up;
	-- change this if the arrows end up facing the wrong way.
	local NEXT_ARROW_ROTATION = 90
	local BACK_ARROW_ROTATION = -NEXT_ARROW_ROTATION

	-- Tabs style 2 (a row under the topbar)
	local TABS_BAR_H = 34
	local TAB_H_STYLE2 = 26

	-- false when "Change icons color" is off: icons stay white and are never recolored
	local tintIcons = type(iconRole("muted")) == "string"

	-- The arrows: the Submit button's icon in one single ImageLabel, rotated on the label
	-- itself (not on a parent frame) and placed with plain offsets, so it renders right
	-- from the first frame. `drop` pushes it down a few pixels inside its button.
	local function arrowIcon(parent, rotation, drop)
		local img = make("ImageLabel", {
			Name = "ArrowIcon",
			Position = UDim2.new(0.5, -8, 0.5, -8 + (drop or 0)),
			Size = UDim2.new(0, 16, 0, 16),
			BackgroundTransparency = 1,
			Image = Images.SUBMIT,
			ImageColor3 = iconRole("muted"),
			Rotation = rotation,
			ZIndex = 6,
		}, parent)
		task.spawn(function()
			pcall(function()
				game:GetService("ContentProvider"):PreloadAsync({ img })
			end)
		end)
		return img
	end

	local function tintArrow(img, color)
		if tintIcons then
			tween(img, 0.15, { ImageColor3 = color })
		end
	end

	local function line(parent, x, y, w, h)
		return make("Frame", {
			Position = UDim2.new(0, x, 0, y),
			Size = UDim2.new(0, w, 0, h),
			BackgroundColor3 = "stroke",
			BackgroundTransparency = 0,
			BorderSizePixel = 0,
		}, parent)
	end

	---------------------------------------------------------------------------
	-- The page itself: starts one window-height below, hidden
	---------------------------------------------------------------------------
	local page = make("Frame", {
		Name = "Page2",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, H),
		Size = UDim2.new(0, W, 0, H),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Visible = false,
	}, canvas)

	-- Topbar: logo + title on the left, back arrow + close on the right
	local topbar = make("Frame", {
		Name = "Topbar",
		Size = UDim2.new(0, W, 0, TOPBAR_H),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
	}, page)

	make("ImageLabel", {
		Position = UDim2.new(0, 14, 0, 9),
		Size = UDim2.new(0, 24, 0, 20),
		BackgroundTransparency = 1,
		Image = ctx.logo,
		ImageColor3 = logoRole("accent"),
		ScaleType = Enum.ScaleType.Fit,
	}, topbar)

	local pageTitle = make("TextLabel", {
		Position = UDim2.new(0, 46, 0, 0),
		Size = UDim2.new(0, W - 46 - 84, 1, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Text = ctx.title,
		TextSize = 14,
		TextColor3 = "text",
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		TextTruncate = Enum.TextTruncate.AtEnd,
		FontFace = FONT_BOLD,
	}, topbar)
	ctx.markTitleFont(pageTitle)

	local function topButton(rightOffset)
		local btn = make("TextButton", {
			Name = "TopButton",
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -rightOffset, 0, 6),
			Size = UDim2.new(0, 26, 0, 26),
			BackgroundColor3 = "card",
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			AutoButtonColor = false,
			Text = "",
			ZIndex = 5,
		}, topbar)
		make("UICorner", { CornerRadius = UDim.new(0, 7) }, btn)
		return btn
	end

	local closeBtn = topButton(12)
	local closeIcon = make("ImageLabel", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, 12, 0, 12),
		BackgroundTransparency = 1,
		Image = Images.CLOSE_ICON,
		ImageColor3 = iconRole("muted"),
		ZIndex = 6,
	}, closeBtn)

	local backBtn = topButton(40)
	local backIcon = arrowIcon(backBtn, BACK_ARROW_ROTATION, 0)

	closeBtn.MouseEnter:Connect(function()
		tween(closeBtn, 0.15, { BackgroundTransparency = 0 })
		if tintIcons then
			tween(closeIcon, 0.15, { ImageColor3 = C.text })
		end
	end)
	closeBtn.MouseLeave:Connect(function()
		tween(closeBtn, 0.15, { BackgroundTransparency = 1 })
		if tintIcons then
			tween(closeIcon, 0.15, { ImageColor3 = C.muted })
		end
	end)
	backBtn.MouseEnter:Connect(function()
		tween(backBtn, 0.15, { BackgroundTransparency = 0 })
		tintArrow(backIcon, C.text)
	end)
	backBtn.MouseLeave:Connect(function()
		tween(backBtn, 0.15, { BackgroundTransparency = 1 })
		tintArrow(backIcon, C.muted)
	end)

	-- Tabs style: "1" = column on the left, "2" = row right under the topbar
	local tabsStyle = "1"
	local function normalizeStyle(value)
		value = tostring(value or "1"):lower()
		if value == "2" or value == "horizontal" or value == "row" then
			return "2"
		end
		return "1"
	end
	if ctx.getTabsStyle then
		tabsStyle = normalizeStyle(ctx.getTabsStyle())
	end

	-- Style 1 draws the line under the topbar; style 2 draws it under the row of Tabs
	local topLine = line(page, 14, TOPBAR_H, W - 28, 1)
	local tabsLine = line(page, 14, TOPBAR_H + TABS_BAR_H, W - 28, 1)
	local sideLine = line(page, SIDE_W, TOPBAR_H + 10, 1, H - TOPBAR_H - 20)

	-- Tabs (a column in style 1, a row in style 2)
	local sidebar = make("ScrollingFrame", {
		Name = "Tabs",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		ElasticBehavior = Enum.ElasticBehavior.Never,
		ScrollBarThickness = 0,
	}, page)
	local sideLayout = make("UIListLayout", {
		Padding = UDim.new(0, 4),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, sidebar)
	local sidePadding = make("UIPadding", {}, sidebar)

	-- Where the selected Tab's content shows up
	local holder = make("Frame", {
		Name = "TabContent",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ClipsDescendants = true,
	}, page)

	-- mouse wheel scrolls the row sideways in style 2
	sidebar.InputChanged:Connect(function(input)
		if tabsStyle == "2" and input.UserInputType == Enum.UserInputType.MouseWheel then
			local maxX = math.max(0, sidebar.AbsoluteCanvasSize.X - sidebar.AbsoluteWindowSize.X)
			local x = sidebar.CanvasPosition.X - input.Position.Z * 30
			sidebar.CanvasPosition = Vector2.new(math.clamp(x, 0, maxX), 0)
		end
	end)

	local tabs = {}
	local current = nil

	local function applyTabsStyle()
		local row = tabsStyle == "2"

		topLine.Visible = not row
		sideLine.Visible = not row
		tabsLine.Visible = row

		sidebar.CanvasPosition = Vector2.new(0, 0)
		sidebar.AutomaticCanvasSize = Enum.AutomaticSize.None
		sidebar.CanvasSize = UDim2.new(0, 0, 0, 0)
		if row then
			sidebar.Position = UDim2.new(0, 0, 0, TOPBAR_H)
			sidebar.Size = UDim2.new(0, W, 0, TABS_BAR_H)
			sidebar.ScrollingDirection = Enum.ScrollingDirection.X
			sidebar.AutomaticCanvasSize = Enum.AutomaticSize.X
			sideLayout.FillDirection = Enum.FillDirection.Horizontal
			sideLayout.VerticalAlignment = Enum.VerticalAlignment.Center
			sidePadding.PaddingTop = UDim.new(0, 0)
			sidePadding.PaddingBottom = UDim.new(0, 0)
			sidePadding.PaddingLeft = UDim.new(0, 12)
			sidePadding.PaddingRight = UDim.new(0, 12)

			holder.Position = UDim2.new(0, 0, 0, TOPBAR_H + TABS_BAR_H + 1)
			holder.Size = UDim2.new(0, W, 0, H - TOPBAR_H - TABS_BAR_H - 1)
		else
			sidebar.Position = UDim2.new(0, 0, 0, TOPBAR_H + 1)
			sidebar.Size = UDim2.new(0, SIDE_W, 0, H - TOPBAR_H - 1)
			sidebar.ScrollingDirection = Enum.ScrollingDirection.Y
			sidebar.AutomaticCanvasSize = Enum.AutomaticSize.Y
			sideLayout.FillDirection = Enum.FillDirection.Vertical
			sideLayout.VerticalAlignment = Enum.VerticalAlignment.Top
			sidePadding.PaddingTop = UDim.new(0, 10)
			sidePadding.PaddingBottom = UDim.new(0, 10)
			sidePadding.PaddingLeft = UDim.new(0, 10)
			sidePadding.PaddingRight = UDim.new(0, 10)

			holder.Position = UDim2.new(0, SIDE_W + 1, 0, TOPBAR_H + 1)
			holder.Size = UDim2.new(0, W - SIDE_W - 1, 0, H - TOPBAR_H - 1)
		end

		for _, tab in ipairs(tabs) do
			tab.applyStyle()
		end
		if current then
			current.refresh()
		end
	end

	---------------------------------------------------------------------------
	-- Sliding between the Key System and this page
	---------------------------------------------------------------------------
	local opened, moving = false, false

	local function open()
		if opened or moving then
			return
		end
		opened, moving = true, true
		if ctx.onOpen then
			ctx.onOpen()
		end
		if current then
			current.refresh()
		end
		page.Visible = true
		tween(page, SLIDE_TIME, { Position = UDim2.new(0.5, 0, 0.5, 0) }, Quint)
		tween(content, SLIDE_TIME, { Position = UDim2.new(0.5, 0, 0.5, -H) }, Quint)
		task.delay(SLIDE_TIME + 0.05, function()
			moving = false
		end)
	end

	local function back()
		if not opened or moving then
			return
		end
		opened, moving = false, true
		tween(page, SLIDE_TIME, { Position = UDim2.new(0.5, 0, 0.5, H) }, Quint)
		tween(content, SLIDE_TIME, { Position = UDim2.new(0.5, 0, 0.5, 0) }, Quint)
		task.delay(SLIDE_TIME + 0.05, function()
			if not opened then
				page.Visible = false
			end
			moving = false
		end)
	end

	-- Used when the whole UI closes while this page is showing
	local function fadeOut(time)
		if not page.Visible then
			return
		end
		fade(prep(page), 0, time)
		task.delay(time, function()
			page.Visible = false
		end)
	end

	-- The down arrow, in the middle of the bottom of the Key System. It only shows up
	-- once there is at least one Tab, so a script that never creates one doesn't end up
	-- with an arrow that leads to an empty page.
	local nextBtn = make("TextButton", {
		Name = "NextPage",
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0, W / 2, 0, H - 2),
		Size = UDim2.new(0, 40, 0, 20),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		AutoButtonColor = false,
		Text = "",
		Visible = false,
		ZIndex = 5,
	}, content)
	-- Same icon as the Submit button (Images.SUBMIT), turned to point down
	local nextIcon = arrowIcon(nextBtn, NEXT_ARROW_ROTATION, 2)

	nextBtn.MouseEnter:Connect(function()
		tintArrow(nextIcon, C.text)
	end)
	nextBtn.MouseLeave:Connect(function()
		tintArrow(nextIcon, C.muted)
	end)
	nextBtn.MouseButton1Click:Connect(function()
		if not state.ready or state.closing then
			return
		end
		open()
	end)

	backBtn.MouseButton1Click:Connect(function()
		if not state.ready or state.closing then
			return
		end
		back()
	end)
	closeBtn.MouseButton1Click:Connect(function()
		ctx.requestClose()
	end)

	---------------------------------------------------------------------------
	-- Tabs
	---------------------------------------------------------------------------
	local function styleTab(tab, on)
		tween(tab.btn, 0.15, { BackgroundTransparency = on and 0 or 1 })
		setRole(tab.label, "TextColor3", on and "text" or "muted")
		if tab.iconImage then
			local role = iconRole(on and "accent" or "muted")
			if type(role) == "string" then
				setRole(tab.iconImage, "ImageColor3", role)
			end
		end
		tab.scroll.Visible = on
	end

	-- originals[inst][prop] = the resting transparency of that property, captured only once.
	-- Switching Tabs quickly (while an animation is still running) then never records a
	-- half-faded value as the "normal" one.
	local originals = setmetatable({}, { __mode = "k" })

	local function snapshot(child)
		local items = prep(child)
		for _, it in ipairs(items) do
			local saved = originals[it[1]]
			if not saved then
				saved = {}
				originals[it[1]] = saved
			end
			if saved[it[2]] == nil then
				saved[it[2]] = it[3]
			else
				it[3] = saved[it[2]]
			end
		end
		return items
	end

	-- Plays when a Tab becomes the selected one: the whole content rises a little and
	-- every element (Section / Paragraph) fades in, one after the other.
	local function animateIn(tab)
		tab.animId = (tab.animId or 0) + 1
		local id = tab.animId

		local children = {}
		for _, child in ipairs(tab.scroll:GetChildren()) do
			if child:IsA("GuiObject") then
				children[#children + 1] = child
			end
		end
		table.sort(children, function(a, b)
			return a.LayoutOrder < b.LayoutOrder
		end)
		if #children == 0 then
			return
		end

		local lists = {}
		for i, child in ipairs(children) do
			local items = snapshot(child)
			fade(items, 0) -- start fully transparent
			lists[i] = items
		end

		tab.scroll.Position = UDim2.new(0, 0, 0, TAB_SLIDE)
		tween(tab.scroll, TAB_IN_TIME + 0.08, { Position = UDim2.new(0, 0, 0, 0) }, Quint)

		local step = math.min(TAB_STAGGER, TAB_STAGGER_MAX / #children)
		for i, items in ipairs(lists) do
			task.delay((i - 1) * step, function()
				if tab.animId ~= id then
					return -- a newer animation took over this Tab
				end
				fade(items, 1, TAB_IN_TIME)
			end)
		end
	end

	local function selectTab(tab, animate)
		if current == tab then
			return
		end
		if current then
			styleTab(current, false)
		end
		current = tab
		styleTab(tab, true)
		tab.refresh()
		if animate ~= false and (opened or page.Visible) then
			animateIn(tab)
		end
	end

	-- OphynWindow({ Title = "...", Icon = "..." }) -> Tab
	local function createTab(props)
		if type(props) ~= "table" then
			props = { Title = props }
		end
		local title = props.Title ~= nil and tostring(props.Title) or "Tab"
		local image = assetId(props.Icon)

		local tab = {}

		-- Tab button: the icon comes first, then the text. The icon + text live in `inner`
		-- (it holds the layout and the side padding, so the button can size itself to the
		-- text in style 2).
		tab.btn = make("TextButton", {
			Name = "Tab",
			Size = UDim2.new(1, 0, 0, 30),
			BackgroundColor3 = "card",
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			AutoButtonColor = false,
			Text = "",
			LayoutOrder = #tabs + 1,
		}, sidebar)
		round(tab.btn, 7)

		tab.inner = make("Frame", {
			Name = "Inner",
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
		}, tab.btn)
		tab.pad = make("UIPadding", {}, tab.inner)
		make("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UDim.new(0, 6),
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
		}, tab.inner)

		if image then
			local iconHolder = icon(tab.inner, 0, 0, "muted", image)
			iconHolder.LayoutOrder = 1
			tab.iconImage = iconHolder:FindFirstChild("iconimage")
		end

		tab.label = make("TextLabel", {
			Size = UDim2.new(1, image and -22 or 0, 1, 0),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Text = title,
			TextSize = 12,
			TextColor3 = "muted",
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Center,
			TextTruncate = Enum.TextTruncate.AtEnd,
			FontFace = FONT,
			LayoutOrder = 2,
		}, tab.inner)

		-- Lays the button out for the current Tabs style (also runs when the style changes)
		tab.applyStyle = function()
			if tabsStyle == "2" then
				tab.btn.Size = UDim2.new(0, 0, 0, TAB_H_STYLE2)
				tab.btn.AutomaticSize = Enum.AutomaticSize.X
				tab.inner.Size = UDim2.new(0, 0, 1, 0)
				tab.inner.AutomaticSize = Enum.AutomaticSize.X
				tab.pad.PaddingLeft = UDim.new(0, 10)
				tab.pad.PaddingRight = UDim.new(0, 12)
				tab.label.Size = UDim2.new(0, 0, 1, 0)
				tab.label.AutomaticSize = Enum.AutomaticSize.X
			else
				tab.btn.AutomaticSize = Enum.AutomaticSize.None
				tab.btn.Size = UDim2.new(1, 0, 0, 30)
				tab.inner.AutomaticSize = Enum.AutomaticSize.None
				tab.inner.Size = UDim2.new(1, 0, 1, 0)
				tab.pad.PaddingLeft = UDim.new(0, 12)
				tab.pad.PaddingRight = UDim.new(0, 8)
				tab.label.AutomaticSize = Enum.AutomaticSize.None
				tab.label.Size = UDim2.new(1, image and -22 or 0, 1, 0)
			end
		end
		tab.applyStyle()

		-- The content of this Tab
		tab.scroll = make("ScrollingFrame", {
			Name = "TabContent",
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			CanvasSize = UDim2.new(0, 0, 0, 0),
			ScrollingDirection = Enum.ScrollingDirection.Y,
			ElasticBehavior = Enum.ElasticBehavior.Never,
			VerticalScrollBarInset = Enum.ScrollBarInset.None,
			ScrollBarThickness = 2,
			ScrollBarImageTransparency = 0.45,
			Visible = false,
		}, holder)
		setRole(tab.scroll, "ScrollBarImageColor3", "muted")

		local layout = make("UIListLayout", {
			Padding = UDim.new(0, 8),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}, tab.scroll)
		make("UIPadding", {
			PaddingTop = UDim.new(0, 12),
			PaddingBottom = UDim.new(0, 12),
			PaddingLeft = UDim.new(0, 12),
			PaddingRight = UDim.new(0, 14),
		}, tab.scroll)

		tab.refresh = function()
			tab.scroll.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 24)
		end
		layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(tab.refresh)

		tab.btn.MouseEnter:Connect(function()
			if current ~= tab then
				tween(tab.btn, 0.12, { BackgroundTransparency = 0.5 })
			end
		end)
		tab.btn.MouseLeave:Connect(function()
			if current ~= tab then
				tween(tab.btn, 0.12, { BackgroundTransparency = 1 })
			end
		end)
		tab.btn.MouseButton1Click:Connect(function()
			if state.closing then
				return
			end
			selectTab(tab)
		end)

		tabs[#tabs + 1] = tab
		if not nextBtn.Visible then
			nextBtn.Visible = true
			-- first time the arrow shows up: make the engine request/draw its image again
			task.defer(function()
				nextIcon.Image = ""
				nextIcon.Image = Images.SUBMIT
			end)
		end
		if not current then
			selectTab(tab, false)
		end

		-- Tab:Section / Tab:Paragraph
		local order = 0
		local function nextOrder()
			order = order + 1
			return order
		end

		local obj = {}

		function obj:Select()
			selectTab(tab)
			return self
		end

		-- Tab:Section({ Title = "...", Icon = "..." }): the icon comes first, then the text
		function obj:Section(p)
			p = type(p) == "table" and p or {}
			local sectionImage = assetId(p.Icon)

			local row = make("Frame", {
				Name = "Section",
				Size = UDim2.new(1, 0, 0, 26),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				LayoutOrder = nextOrder(),
			}, tab.scroll)
			make("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				Padding = UDim.new(0, 7),
				VerticalAlignment = Enum.VerticalAlignment.Center,
				SortOrder = Enum.SortOrder.LayoutOrder,
			}, row)

			if sectionImage then
				local iconHolder = icon(row, 0, 0, "accent", sectionImage)
				iconHolder.LayoutOrder = 1
			end

			local label = make("TextLabel", {
				Size = UDim2.new(1, sectionImage and -23 or 0, 1, 0),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Text = p.Title ~= nil and tostring(p.Title) or "Section",
				TextSize = SECTION_TEXT_SIZE,
				TextColor3 = "text",
				TextTransparency = SECTION_TEXT_TRANSPARENCY,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextYAlignment = Enum.TextYAlignment.Center,
				TextTruncate = Enum.TextTruncate.AtEnd,
				FontFace = FONT_BOLD,
				LayoutOrder = 2,
			}, row)

			local section = { Frame = row }
			function section:SetTitle(str)
				label.Text = tostring(str)
				return self
			end
			function section:Destroy()
				row:Destroy()
			end
			return section
		end

		-- Tab:Paragraph({ Title, Desc, Color, Buttons = { { Icon, Title, Callback } } })
		function obj:Paragraph(p)
			p = type(p) == "table" and p or {}
			local color = parseColor(p.Color) -- nil: follows the theme
			local onColor = color and contrastOn(color) or nil

			local box = make("Frame", {
				Name = "Paragraph",
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundColor3 = color or "card",
				BackgroundTransparency = 0,
				BorderSizePixel = 0,
				LayoutOrder = nextOrder(),
			}, tab.scroll)
			round(box, 8, (not color) and "stroke" or nil)
			make("UIPadding", {
				PaddingTop = UDim.new(0, 10),
				PaddingBottom = UDim.new(0, 10),
				PaddingLeft = UDim.new(0, 12),
				PaddingRight = UDim.new(0, 12),
			}, box)
			make("UIListLayout", {
				Padding = UDim.new(0, 6),
				SortOrder = Enum.SortOrder.LayoutOrder,
			}, box)

			local function paragraphLabel(layoutOrder, size, font, textColor, str, transparency)
				return make("TextLabel", {
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Text = str,
					TextSize = size,
					TextColor3 = textColor,
					TextTransparency = transparency,
					TextWrapped = true,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextYAlignment = Enum.TextYAlignment.Top,
					FontFace = font,
					LayoutOrder = layoutOrder,
					Visible = str ~= "",
				}, box)
			end

			local titleText = p.Title ~= nil and tostring(p.Title) or ""
			local descText = p.Desc ~= nil and tostring(p.Desc) or ""
			local titleLabel = paragraphLabel(1, 13, FONT_BOLD, onColor or "text", titleText, 0)
			local descLabel = paragraphLabel(2, 12, FONT, onColor or "muted", descText, onColor and 0.2 or 0)

			local buttons = type(p.Buttons) == "table" and p.Buttons or {}
			if #buttons > 0 then
				local row = make("Frame", {
					Name = "Buttons",
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					LayoutOrder = 3,
				}, box)
				make("UIListLayout", {
					FillDirection = Enum.FillDirection.Horizontal,
					Wraps = true,
					Padding = UDim.new(0, 6),
					SortOrder = Enum.SortOrder.LayoutOrder,
				}, row)

				for i, b in ipairs(buttons) do
					if type(b) == "table" then
						local btn = make("TextButton", {
							Name = "Button",
							Size = UDim2.new(0, 0, 0, 26),
							AutomaticSize = Enum.AutomaticSize.X,
							BackgroundColor3 = color and onColor or "btn2",
							BackgroundTransparency = color and 0.86 or 0,
							BorderSizePixel = 0,
							AutoButtonColor = false,
							Text = "",
							LayoutOrder = i,
						}, row)
						round(btn, 7, (not color) and "stroke" or nil)
						make("UIPadding", {
							PaddingLeft = UDim.new(0, 9),
							PaddingRight = UDim.new(0, 10),
						}, btn)
						make("UIListLayout", {
							FillDirection = Enum.FillDirection.Horizontal,
							Padding = UDim.new(0, 6),
							VerticalAlignment = Enum.VerticalAlignment.Center,
							SortOrder = Enum.SortOrder.LayoutOrder,
						}, btn)

						-- icon first, then the text
						local buttonImage = assetId(b.Icon)
						if buttonImage then
							local iconHolder = icon(btn, 0, 0, onColor or "text", buttonImage)
							iconHolder.LayoutOrder = 1
						end
						make("TextLabel", {
							Size = UDim2.new(0, 0, 1, 0),
							AutomaticSize = Enum.AutomaticSize.X,
							BackgroundTransparency = 1,
							BorderSizePixel = 0,
							Text = b.Title ~= nil and tostring(b.Title) or "Button",
							TextSize = 12,
							TextColor3 = onColor or "text",
							TextXAlignment = Enum.TextXAlignment.Left,
							TextYAlignment = Enum.TextYAlignment.Center,
							FontFace = FONT,
							LayoutOrder = 2,
						}, btn)

						btn.MouseEnter:Connect(function()
							if color then
								tween(btn, 0.12, { BackgroundTransparency = 0.72 })
							else
								tween(btn, 0.12, { BackgroundColor3 = C.btn2Hover })
							end
						end)
						btn.MouseLeave:Connect(function()
							if color then
								tween(btn, 0.12, { BackgroundTransparency = 0.86 })
							else
								tween(btn, 0.12, { BackgroundColor3 = C.btn2 })
							end
						end)
						btn.MouseButton1Click:Connect(function()
							if state.closing or type(b.Callback) ~= "function" then
								return
							end
							task.spawn(function()
								local ok, err = pcall(b.Callback)
								if not ok then
									warn("[Ophyn] Button callback error: " .. tostring(err))
								end
							end)
						end)
					end
				end
			end

			local paragraph = { Frame = box }
			function paragraph:SetTitle(str)
				titleLabel.Text = tostring(str)
				titleLabel.Visible = titleLabel.Text ~= ""
				return self
			end
			function paragraph:SetDesc(str)
				descLabel.Text = tostring(str)
				descLabel.Visible = descLabel.Text ~= ""
				return self
			end
			function paragraph:Destroy()
				box:Destroy()
			end
			return paragraph
		end

		return obj
	end

	applyTabsStyle()

	-- KeySystem:SetTabsStyle("1" / "2") works before or after the window exists: ui.lua
	-- calls this applier whenever the style changes. It returns false once the window is gone.
	if ctx.registerTabsStyle then
		ctx.registerTabsStyle(function()
			if not page.Parent then
				return false
			end
			local style = normalizeStyle(ctx.getTabsStyle and ctx.getTabsStyle())
			if style ~= tabsStyle then
				tabsStyle = style
				applyTabsStyle()
			end
			return true
		end)
	end

	return {
		createTab = createTab,
		open = open,
		back = back,
		fadeOut = fadeOut,
		isOpen = function()
			return opened
		end,
	}
end

return Pages
end

__modules["components/window/ui"] = function()
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local MarketplaceService = game:GetService("MarketplaceService")
local player = Players.LocalPlayer

local Images = import("images/images")
local Notification = import("components/window/notification")
local Variables = import("variables")
local Jnkie = import("utilities/jnkie")
local Platoboost = import("utilities/platoboost")
local Panda = import("utilities/panda")
local Pages = import("components/window/pages")
local Lucide = import("utilities/lucide")
local Http = import("utilities/http")

local FONT = Font.new(Images.FONT, Enum.FontWeight.Regular, Enum.FontStyle.Normal)
local FONT_BOLD = Font.new(Images.FONT, Enum.FontWeight.Bold, Enum.FontStyle.Normal)
local GLOW = Images.GLOW
local CLOSE_ICON = Images.CLOSE_ICON
local MOON_ICON = Images.MOON_ICON

local FINAL_W, FINAL_H = 460, 260

local NOTIF_W, NOTIF_H = 300, 70
local NOTIF_TRANSPARENCY = 0.28
local NOTIF_COLOR = "bg"
local NOTIF_BLUR = 6

local CHECK_TIME = 1
local SAVED_CHECK_TIME = 0.15

-- Wrong-key lockout: this many failed checks in a row locks Submit for LOCKOUT_TIME seconds
local MAX_FAILED_ATTEMPTS = 5
local LOCKOUT_TIME = 30

local WHITE = Color3.fromRGB(255, 255, 255)
local uiSettings = { tintIcons = true, tintLogo = true }

local function asBool(v, default)
	if v == nil then
		return default
	end
	if type(v) == "string" then
		return v:lower() == "true"
	end
	return v == true
end

local function assetId(v)
	if v == nil or v == "" then
		return nil
	end
	local str = tostring(v)
	if str:match("^%d+$") then
		return "rbxassetid://" .. str
	end
	return str
end

local function iconRole(role)
	return uiSettings.tintIcons and role or WHITE
end
local function logoRole(role)
	return uiSettings.tintLogo and role or WHITE
end

-- Parents the ScreenGui somewhere that works on this executor (gethui, CoreGui, PlayerGui)
-- and removes an older window with the same name, so re-executing doesn't stack windows.
local function mountGui(gui)
	if syn and syn.protect_gui then
		pcall(syn.protect_gui, gui)
	end
	local getters = {
		function()
			return gethui and gethui()
		end,
		function()
			return game:GetService("CoreGui")
		end,
		function()
			return player and player:FindFirstChildOfClass("PlayerGui")
		end,
	}
	for _, get in ipairs(getters) do
		local ok, parent = pcall(get)
		if ok and typeof(parent) == "Instance" then
			local old = parent:FindFirstChild(gui.Name)
			if old and old ~= gui then
				pcall(function()
					old:Destroy()
				end)
			end
			if pcall(function()
				gui.Parent = parent
			end) and gui.Parent == parent then
				return true
			end
		end
	end
	return false
end

local THEME_ORDER = {
	"Cyan",
	"Carmim",
	"Plant",
	"Plant-Dark",
	"Dark",
	"Light",
	"Violet",
	"Midnight",
	"Amber",
	"Indigo",
	"Amethyst",
}

local THEMES = {
	Amethyst = {
		bg = Color3.fromRGB(20, 16, 20),
		input = Color3.fromRGB(24, 19, 24),
		card = Color3.fromRGB(28, 22, 28),
		stroke = Color3.fromRGB(40, 32, 41),
		btn2 = Color3.fromRGB(42, 36, 43),
		btn2Hover = Color3.fromRGB(54, 47, 55),
		text = Color3.fromRGB(233, 229, 234),
		muted = Color3.fromRGB(125, 115, 126),
		accent = Color3.fromRGB(235, 199, 246),
		warn = Color3.fromRGB(240, 176, 108),
		success = Color3.fromRGB(120, 210, 140),
		error = Color3.fromRGB(240, 120, 120),

		submitBg = Color3.fromRGB(235, 199, 246),
		submitText = Color3.fromRGB(24, 18, 26),

		glowBase = Color3.fromRGB(226, 218, 230),
		glowFrom = Color3.fromRGB(255, 255, 255),
		glowTo = Color3.fromRGB(235, 199, 246),

		confetti = {
			Color3.fromRGB(235, 199, 246),
			Color3.fromRGB(120, 210, 140),
			Color3.fromRGB(255, 255, 255),
			Color3.fromRGB(240, 176, 108),
			Color3.fromRGB(150, 190, 255),
		},
	},


	Cyan = {
		bg = Color3.fromRGB(9, 17, 24),
		input = Color3.fromRGB(13, 24, 33),
		card = Color3.fromRGB(16, 30, 41),
		stroke = Color3.fromRGB(30, 52, 68),
		btn2 = Color3.fromRGB(27, 45, 58),
		btn2Hover = Color3.fromRGB(36, 60, 77),
		text = Color3.fromRGB(232, 240, 245),
		muted = Color3.fromRGB(116, 140, 155),
		accent = Color3.fromRGB(10, 163, 194),
		warn = Color3.fromRGB(240, 176, 108),
		success = Color3.fromRGB(120, 210, 140),
		error = Color3.fromRGB(240, 120, 120),

		submitBg = Color3.fromRGB(10, 163, 194),
		submitText = Color3.fromRGB(4, 20, 26),

		glowBase = Color3.fromRGB(120, 220, 240),
		glowFrom = Color3.fromRGB(150, 235, 250),
		glowTo = Color3.fromRGB(10, 163, 194),

		confetti = {
			Color3.fromRGB(10, 163, 194),
			Color3.fromRGB(120, 220, 240),
			Color3.fromRGB(255, 255, 255),
			Color3.fromRGB(240, 176, 108),
			Color3.fromRGB(120, 210, 140),
		},
	},

	Carmim = {
		bg = Color3.fromRGB(10, 10, 10),
		input = Color3.fromRGB(16, 14, 14),
		card = Color3.fromRGB(20, 17, 17),
		stroke = Color3.fromRGB(38, 32, 32),
		btn2 = Color3.fromRGB(32, 28, 28),
		btn2Hover = Color3.fromRGB(46, 40, 40),
		text = Color3.fromRGB(240, 236, 236),
		muted = Color3.fromRGB(130, 122, 122),
		accent = Color3.fromRGB(230, 45, 55),
		warn = Color3.fromRGB(240, 176, 108),
		success = Color3.fromRGB(120, 210, 140),
		error = Color3.fromRGB(240, 120, 120),

		submitBg = Color3.fromRGB(139, 17, 27),
		submitText = Color3.fromRGB(255, 255, 255),

		glowBase = Color3.fromRGB(255, 120, 120),
		glowFrom = Color3.fromRGB(255, 90, 90),
		glowTo = Color3.fromRGB(200, 20, 35),

		confetti = {
			Color3.fromRGB(230, 45, 55),
			Color3.fromRGB(255, 120, 120),
			Color3.fromRGB(255, 255, 255),
			Color3.fromRGB(240, 176, 108),
			Color3.fromRGB(150, 20, 30),
		},
	},

	Plant = {
		bg = Color3.fromRGB(28, 94, 56),
		input = Color3.fromRGB(23, 78, 46),
		card = Color3.fromRGB(34, 108, 65),
		stroke = Color3.fromRGB(58, 140, 92),
		btn2 = Color3.fromRGB(44, 122, 74),
		btn2Hover = Color3.fromRGB(56, 140, 88),
		text = Color3.fromRGB(255, 255, 255),
		muted = Color3.fromRGB(188, 226, 202),
		accent = Color3.fromRGB(255, 255, 255),
		warn = Color3.fromRGB(255, 214, 140),
		success = Color3.fromRGB(200, 255, 210),
		error = Color3.fromRGB(255, 150, 150),

		submitBg = Color3.fromRGB(96, 205, 122),
		submitText = Color3.fromRGB(14, 66, 36),

		glowBase = Color3.fromRGB(255, 255, 255),
		glowFrom = Color3.fromRGB(255, 255, 255),
		glowTo = Color3.fromRGB(235, 255, 240),

		confetti = {
			Color3.fromRGB(255, 255, 255),
			Color3.fromRGB(150, 235, 170),
			Color3.fromRGB(96, 205, 122),
			Color3.fromRGB(255, 214, 140),
			Color3.fromRGB(210, 255, 220),
		},
	},

	["Plant-Dark"] = {
		bg = Color3.fromRGB(10, 10, 10),
		input = Color3.fromRGB(14, 16, 14),
		card = Color3.fromRGB(18, 22, 19),
		stroke = Color3.fromRGB(34, 42, 36),
		btn2 = Color3.fromRGB(28, 34, 29),
		btn2Hover = Color3.fromRGB(40, 48, 42),
		text = Color3.fromRGB(238, 242, 238),
		muted = Color3.fromRGB(122, 132, 124),
		accent = Color3.fromRGB(70, 214, 110),
		warn = Color3.fromRGB(240, 176, 108),
		success = Color3.fromRGB(120, 220, 150),
		error = Color3.fromRGB(240, 120, 120),

		submitBg = Color3.fromRGB(22, 101, 52),
		submitText = Color3.fromRGB(255, 255, 255),

		glowBase = Color3.fromRGB(110, 255, 150),
		glowFrom = Color3.fromRGB(90, 240, 130),
		glowTo = Color3.fromRGB(30, 170, 70),

		confetti = {
			Color3.fromRGB(70, 214, 110),
			Color3.fromRGB(150, 245, 175),
			Color3.fromRGB(255, 255, 255),
			Color3.fromRGB(240, 176, 108),
			Color3.fromRGB(22, 101, 52),
		},
	},

	Dark = {
		bg = Color3.fromRGB(10, 10, 10),
		input = Color3.fromRGB(18, 18, 18),
		card = Color3.fromRGB(23, 23, 23),
		stroke = Color3.fromRGB(46, 46, 46),
		btn2 = Color3.fromRGB(34, 34, 34),
		btn2Hover = Color3.fromRGB(48, 48, 48),
		text = Color3.fromRGB(255, 255, 255),
		muted = Color3.fromRGB(150, 150, 150),
		accent = Color3.fromRGB(255, 255, 255),
		warn = Color3.fromRGB(240, 176, 108),
		success = Color3.fromRGB(120, 210, 140),
		error = Color3.fromRGB(240, 120, 120),

		submitBg = Color3.fromRGB(66, 66, 66),
		submitText = Color3.fromRGB(255, 255, 255),

		glowBase = Color3.fromRGB(255, 255, 255),
		glowFrom = Color3.fromRGB(255, 255, 255),
		glowTo = Color3.fromRGB(210, 210, 210),

		confetti = {
			Color3.fromRGB(255, 255, 255),
			Color3.fromRGB(200, 200, 200),
			Color3.fromRGB(140, 140, 140),
			Color3.fromRGB(240, 176, 108),
			Color3.fromRGB(120, 210, 140),
		},
	},

	Light = {
		bg = Color3.fromRGB(255, 255, 255),
		input = Color3.fromRGB(240, 240, 240),
		card = Color3.fromRGB(245, 245, 245),
		stroke = Color3.fromRGB(216, 216, 216),
		btn2 = Color3.fromRGB(232, 232, 232),
		btn2Hover = Color3.fromRGB(218, 218, 218),
		text = Color3.fromRGB(10, 10, 10),
		muted = Color3.fromRGB(110, 110, 110),
		accent = Color3.fromRGB(10, 10, 10),
		warn = Color3.fromRGB(196, 116, 24),
		success = Color3.fromRGB(28, 150, 72),
		error = Color3.fromRGB(210, 58, 58),

		submitBg = Color3.fromRGB(20, 20, 20),
		submitText = Color3.fromRGB(255, 255, 255),

		glowBase = Color3.fromRGB(30, 30, 30),
		glowFrom = Color3.fromRGB(60, 60, 60),
		glowTo = Color3.fromRGB(0, 0, 0),

		confetti = {
			Color3.fromRGB(10, 10, 10),
			Color3.fromRGB(90, 90, 90),
			Color3.fromRGB(160, 160, 160),
			Color3.fromRGB(230, 150, 50),
			Color3.fromRGB(50, 170, 100),
		},
	},

	Violet = {
		bg = Color3.fromRGB(94, 64, 162),
		input = Color3.fromRGB(78, 52, 140),
		card = Color3.fromRGB(108, 78, 180),
		stroke = Color3.fromRGB(136, 108, 204),
		btn2 = Color3.fromRGB(120, 90, 192),
		btn2Hover = Color3.fromRGB(136, 106, 208),
		text = Color3.fromRGB(255, 255, 255),
		muted = Color3.fromRGB(214, 202, 242),
		accent = Color3.fromRGB(255, 255, 255),
		warn = Color3.fromRGB(255, 214, 140),
		success = Color3.fromRGB(200, 255, 210),
		error = Color3.fromRGB(255, 160, 170),

		submitBg = Color3.fromRGB(58, 32, 112),
		submitText = Color3.fromRGB(255, 255, 255),

		glowBase = Color3.fromRGB(255, 255, 255),
		glowFrom = Color3.fromRGB(255, 255, 255),
		glowTo = Color3.fromRGB(240, 232, 255),

		confetti = {
			Color3.fromRGB(255, 255, 255),
			Color3.fromRGB(214, 190, 255),
			Color3.fromRGB(170, 130, 255),
			Color3.fromRGB(255, 214, 140),
			Color3.fromRGB(58, 32, 112),
		},
	},

	Midnight = {
		bg = Color3.fromRGB(26, 44, 104),
		input = Color3.fromRGB(18, 32, 80),
		card = Color3.fromRGB(34, 56, 124),
		stroke = Color3.fromRGB(62, 88, 158),
		btn2 = Color3.fromRGB(44, 70, 142),
		btn2Hover = Color3.fromRGB(58, 86, 164),
		text = Color3.fromRGB(255, 255, 255),
		muted = Color3.fromRGB(190, 204, 240),
		accent = Color3.fromRGB(255, 255, 255),
		warn = Color3.fromRGB(255, 214, 140),
		success = Color3.fromRGB(190, 255, 215),
		error = Color3.fromRGB(255, 150, 160),

		submitBg = Color3.fromRGB(52, 92, 196),
		submitText = Color3.fromRGB(255, 255, 255),

		glowBase = Color3.fromRGB(255, 255, 255),
		glowFrom = Color3.fromRGB(255, 255, 255),
		glowTo = Color3.fromRGB(226, 236, 255),

		confetti = {
			Color3.fromRGB(255, 255, 255),
			Color3.fromRGB(170, 200, 255),
			Color3.fromRGB(100, 150, 255),
			Color3.fromRGB(255, 214, 140),
			Color3.fromRGB(52, 92, 196),
		},
	},

	Amber = {
		bg = Color3.fromRGB(160, 84, 16),
		input = Color3.fromRGB(132, 68, 10),
		card = Color3.fromRGB(176, 98, 28),
		stroke = Color3.fromRGB(206, 132, 62),
		btn2 = Color3.fromRGB(186, 108, 38),
		btn2Hover = Color3.fromRGB(200, 122, 52),
		text = Color3.fromRGB(255, 255, 255),
		muted = Color3.fromRGB(255, 228, 196),
		accent = Color3.fromRGB(255, 255, 255),
		warn = Color3.fromRGB(255, 240, 170),
		success = Color3.fromRGB(215, 255, 205),
		error = Color3.fromRGB(110, 18, 18),

		submitBg = Color3.fromRGB(110, 50, 6),
		submitText = Color3.fromRGB(255, 255, 255),

		glowBase = Color3.fromRGB(255, 255, 255),
		glowFrom = Color3.fromRGB(255, 255, 255),
		glowTo = Color3.fromRGB(255, 240, 220),

		confetti = {
			Color3.fromRGB(255, 255, 255),
			Color3.fromRGB(255, 220, 160),
			Color3.fromRGB(255, 180, 90),
			Color3.fromRGB(255, 240, 170),
			Color3.fromRGB(110, 50, 6),
		},
	},

	Indigo = {
		bg = Color3.fromRGB(20, 14, 58),
		input = Color3.fromRGB(15, 10, 46),
		card = Color3.fromRGB(28, 20, 76),
		stroke = Color3.fromRGB(50, 40, 112),
		btn2 = Color3.fromRGB(38, 29, 96),
		btn2Hover = Color3.fromRGB(52, 42, 122),
		text = Color3.fromRGB(240, 238, 255),
		muted = Color3.fromRGB(150, 142, 204),
		accent = Color3.fromRGB(150, 132, 255),
		warn = Color3.fromRGB(240, 190, 120),
		success = Color3.fromRGB(120, 220, 160),
		error = Color3.fromRGB(255, 120, 140),

		submitBg = Color3.fromRGB(84, 64, 210),
		submitText = Color3.fromRGB(255, 255, 255),

		glowBase = Color3.fromRGB(160, 140, 255),
		glowFrom = Color3.fromRGB(140, 120, 255),
		glowTo = Color3.fromRGB(90, 70, 230),

		confetti = {
			Color3.fromRGB(150, 132, 255),
			Color3.fromRGB(200, 190, 255),
			Color3.fromRGB(255, 255, 255),
			Color3.fromRGB(240, 190, 120),
			Color3.fromRGB(84, 64, 210),
		},
	},
}

local themeIndex = 1

local C = {}
local function loadTheme(theme)
	for k, v in pairs(theme) do
		C[k] = v
	end
end

local COLOR_PROPS = {
	BackgroundColor3 = true,
	TextColor3 = true,
	ImageColor3 = true,
	Color = true,
	PlaceholderColor3 = true,
}
local bindings = {}
local gradients = {}

-- UI/Title font (Ophyn:SetUIFont / Ophyn:SetTitleFont). Every label built through make()
-- with FontFace = FONT or FONT_BOLD is tracked here so both setters can restyle text that
-- already exists, not just text built afterwards.
local fontBindings = {}
local fontSettings = { ui = nil, title = nil }

local function fontFor(entryFont)
	if entryFont.title and fontSettings.title then
		local t = fontSettings.title
		if entryFont.bold then
			return Font.new(t.Family, Enum.FontWeight.Bold, t.Style)
		end
		return t
	end
	if fontSettings.ui then
		local u = fontSettings.ui
		if entryFont.bold then
			return Font.new(u.Family, Enum.FontWeight.Bold, u.Style)
		end
		return u
	end
	return entryFont.bold and FONT_BOLD or FONT
end

local function applyFontAll()
	for _, entryFont in ipairs(fontBindings) do
		if entryFont.inst.Parent then
			entryFont.inst.FontFace = fontFor(entryFont)
		end
	end
end

-- Marks an already-created label as the window title, so SetTitleFont targets only it
-- (SetUIFont still applies to it too, as a fallback, same as everything else).
local function markTitleFont(inst)
	for _, entryFont in ipairs(fontBindings) do
		if entryFont.inst == inst then
			entryFont.title = true
			inst.FontFace = fontFor(entryFont)
			return
		end
	end
end

-- Same idea for a bold label created via text() then switched to FONT_BOLD afterwards,
-- so SetUIFont/SetTitleFont don't flatten it back to the regular weight later.
local function markBoldFont(inst)
	for _, entryFont in ipairs(fontBindings) do
		if entryFont.inst == inst then
			entryFont.bold = true
			inst.FontFace = fontFor(entryFont)
			return
		end
	end
end

-- Accepts a Font instance, a Roblox Enum.Font name ("Gotham", "SourceSansBold", ...), a
-- custom font family asset ("rbxassetid://..." or a bare numeric id), or a table
-- { Family = ..., Weight = ..., Style = ... }.
local function resolveFont(input)
	if input == nil then
		return nil
	end
	if typeof(input) == "Font" then
		return input
	end
	if type(input) == "table" then
		return Font.new(input.Family or input.family, input.Weight or Enum.FontWeight.Regular, input.Style or Enum.FontStyle.Normal)
	end
	local name = tostring(input)
	local ok, enumFont = pcall(function()
		return Enum.Font[name]
	end)
	if ok and typeof(enumFont) == "EnumItem" then
		return Font.fromEnum(enumFont)
	end
	local family = name
	if family:match("^%d+$") then
		family = "rbxassetid://" .. family
	end
	return Font.new(family, Enum.FontWeight.Regular, Enum.FontStyle.Normal)
end

local function make(class, props, parent)
	local inst = Instance.new(class)
	for k, v in pairs(props) do
		if type(v) == "string" and COLOR_PROPS[k] then
			bindings[#bindings + 1] = { inst, k, v }
			inst[k] = C[v]
		elseif k == "FontFace" and (v == FONT or v == FONT_BOLD) then
			fontBindings[#fontBindings + 1] = { inst = inst, bold = (v == FONT_BOLD), title = false }
			inst[k] = v
		else
			inst[k] = v
		end
	end
	inst.Parent = parent
	return inst
end

local function unbind(inst, prop)
	for i = #bindings, 1, -1 do
		local b = bindings[i]
		if b[1] == inst and b[2] == prop then
			table.remove(bindings, i)
		end
	end
end

local function setRole(inst, prop, role)
	local found = false
	for _, b in ipairs(bindings) do
		if b[1] == inst and b[2] == prop then
			b[3] = role
			found = true
			break
		end
	end
	if not found then
		bindings[#bindings + 1] = { inst, prop, role }
	end
	inst[prop] = C[role]
end

local function frame(parent, x, y, w, h, color, transparency)
	return make("Frame", {
		Position = UDim2.new(0, x, 0, y),
		Size = UDim2.new(0, w, 0, h),
		BackgroundColor3 = color or C.bg,
		BackgroundTransparency = transparency or 1,
		BorderSizePixel = 0,
	}, parent)
end

local function text(parent, str, x, y, w, h, size, color, align)
	return make("TextLabel", {
		Position = UDim2.new(0, x, 0, y),
		Size = UDim2.new(0, w, 0, h),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Text = str,
		TextSize = size,
		TextColor3 = color,
		TextXAlignment = align or Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		FontFace = FONT,
	}, parent)
end

local function round(parent, radius, strokeColor)
	make("UICorner", { CornerRadius = UDim.new(0, radius) }, parent)
	if strokeColor then
		make("UIStroke", {
			Thickness = 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
			Color = strokeColor,
		}, parent)
	end
end

local function icon(parent, x, y, color, image)
	local holder = frame(parent, x, y, 16, 16)
	make("ImageLabel", {
		Name = "iconglow",
		Size = UDim2.new(2, 0, 2, 0),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundTransparency = 1,
		Image = GLOW,
		ImageColor3 = color,
		ImageTransparency = 0.9,
		ZIndex = 0,
	}, holder)
	local img = make("ImageLabel", {
		Name = "iconimage",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		ImageColor3 = iconRole(color),
	}, holder)
	-- `image` can be an asset id or a Lucide icon name ("house" / "lucide:house")
	Lucide.apply(img, image)
	return holder
end

local function decor(parent, w, h, x, y, transparency, rotation)
	local img = make("ImageLabel", {
		Size = UDim2.new(0, w, 0, h),
		Position = UDim2.new(0, x, 0, y),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundTransparency = 1,
		Image = GLOW,
		ImageColor3 = "glowBase",
		ImageTransparency = transparency,
		ScaleType = Enum.ScaleType.Stretch,
	}, parent)
	local grad = make("UIGradient", {
		Rotation = rotation,
		Color = ColorSequence.new(C.glowFrom, C.glowTo),
	}, img)
	gradients[#gradients + 1] = grad
	return img
end

local function centered(parent, w, h)
	return make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, w, 0, h),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
	}, parent)
end

local function tween(inst, time, props, style, dir)
	local t = TweenService:Create(
		inst,
		TweenInfo.new(time, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out),
		props
	)
	t:Play()
	return t
end

local function ring(parent, size, thickness, color, transparency)
	local f = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, size, 0, size),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
	}, parent)
	make("UICorner", { CornerRadius = UDim.new(1, 0) }, f)
	local stroke = make("UIStroke", { Thickness = thickness, Color = color, Transparency = transparency }, f)
	return f, stroke
end

local function comet(stroke)
	make("UIGradient", {
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(0.35, 0),
			NumberSequenceKeypoint.new(0.7, 1),
			NumberSequenceKeypoint.new(1, 1),
		}),
	}, stroke)
end

local function prep(container)
	local items = {}
	local function add(inst)
		if inst:IsA("GuiObject") then
			items[#items + 1] = { inst, "BackgroundTransparency", inst.BackgroundTransparency }
			if inst:IsA("TextLabel") or inst:IsA("TextButton") or inst:IsA("TextBox") then
				items[#items + 1] = { inst, "TextTransparency", inst.TextTransparency }
			elseif inst:IsA("ImageLabel") or inst:IsA("ImageButton") then
				items[#items + 1] = { inst, "ImageTransparency", inst.ImageTransparency }
			elseif inst:IsA("ScrollingFrame") then
				items[#items + 1] = { inst, "ScrollBarImageTransparency", inst.ScrollBarImageTransparency }
			end
		elseif inst:IsA("UIStroke") then
			items[#items + 1] = { inst, "Transparency", inst.Transparency }
		end
	end
	add(container)
	for _, d in ipairs(container:GetDescendants()) do
		add(d)
	end
	return items
end

local function fade(items, alpha, time)
	for _, it in ipairs(items) do
		local inst, prop, orig = it[1], it[2], it[3]
		local target = 1 - (1 - orig) * alpha
		if time and time > 0 then
			tween(inst, time, { [prop] = target })
		else
			inst[prop] = target
		end
	end
end

local function tintTo(inst, color)
	if uiSettings.tintIcons then
		tween(inst, 0.15, { ImageColor3 = color })
	end
end

local function applyTheme(name, time)
	local theme = THEMES[name]
	if not theme then
		return
	end

	local oldFrom, oldTo = C.glowFrom, C.glowTo
	loadTheme(theme)

	local style, dir = Enum.EasingStyle.Sine, Enum.EasingDirection.InOut
	for i = #bindings, 1, -1 do
		local b = bindings[i]
		local inst = b[1]
		if inst.Parent == nil then
			table.remove(bindings, i)
		else
			tween(inst, time, { [b[2]] = C[b[3]] }, style, dir)
		end
	end

	local newFrom, newTo = C.glowFrom, C.glowTo
	local driver = Instance.new("NumberValue")
	local conn = driver.Changed:Connect(function(a)
		local seq = ColorSequence.new(oldFrom:Lerp(newFrom, a), oldTo:Lerp(newTo, a))
		for _, g in ipairs(gradients) do
			g.Color = seq
		end
	end)
	local t = tween(driver, time, { Value = 1 }, style, dir)
	t.Completed:Connect(function()
		conn:Disconnect()
		driver:Destroy()
		for _, g in ipairs(gradients) do
			g.Color = ColorSequence.new(newFrom, newTo)
		end
	end)
end

local UI = {}
UI.Jnkie = Jnkie

-- Get key button customisation (KeySystem:SetGetkeyTitle / :SetGetkeyIcon).
-- Stored here so it works before or after KeySystem.new, and updates a UI that is already open.
local getkeySettings = { title = nil, icon = nil }
local getkeyAppliers = {}

local function applyGetkeyAll()
	for _, apply in ipairs(getkeyAppliers) do
		apply()
	end
end

-- Get key dropdown (KeySystem:GetMethod). Each call adds one option:
-- Ophyn:GetMethod({ Title = "...", Icon = "rbxassetid://...", URL = "..." })
-- or, for a dynamic link (matches a custom service's GetKeyLink(ctx)):
-- Ophyn:GetMethod({ Title = "...", Icon = "...", GetKeyLink = function(ctx) return url end })
-- Once 2+ methods are registered, the get key button grows an arrow that opens a dropdown
-- to pick between them; picking one only changes the button's text/icon (SetGetkeyTitle
-- keeps working as the fallback label when no method is selected yet).
local getMethods = {}
local selectedMethodIndex = nil

function UI.GetMethod(entry)
	entry = entry or {}
	local method = {
		title = entry.Title ~= nil and tostring(entry.Title) or nil,
		icon = entry.Icon,
		url = entry.URL,
		getKeyLink = entry.GetKeyLink or entry.getKeyLink,
		fields = entry, -- extra custom fields, passed back as ctx to GetKeyLink
	}
	table.insert(getMethods, method)
	if not selectedMethodIndex then
		selectedMethodIndex = 1
	end
	applyGetkeyAll()
	return #getMethods
end

-- Readable icon/text color on top of a filled color
local function contrastOn(color)
	local luminance = 0.299 * color.R + 0.587 * color.G + 0.114 * color.B
	return luminance > 0.55 and Color3.fromRGB(11, 11, 11) or Color3.fromRGB(255, 255, 255)
end

-- Notification style (NotifStyle / KeySystem:SetNotifStyle). Read every time a notification is shown.
local notifSettings = { style = nil }

function UI.SetNotifStyle(style)
	notifSettings.style = style ~= nil and tostring(style) or nil
end

-- Tabs style (TabsStyle / KeySystem:SetTabsStyle): "1" Tabs in a column on the left (default),
-- "2" Tabs in a row right under the topbar. Works before or after KeySystem.new: windows that
-- already exist re-layout themselves through the appliers they registered.
local tabsSettings = { style = nil }
local tabsAppliers = {}

function UI.SetTabsStyle(style)
	tabsSettings.style = style ~= nil and tostring(style) or nil
	for i = #tabsAppliers, 1, -1 do
		if tabsAppliers[i]() == false then
			table.remove(tabsAppliers, i)
		end
	end
end

function UI.SetUIFont(font)
	fontSettings.ui = resolveFont(font)
	applyFontAll()
end

function UI.SetTitleFont(font)
	fontSettings.title = resolveFont(font)
	applyFontAll()
end

function UI.SetGetkeyTitle(title)
	getkeySettings.title = title ~= nil and tostring(title) or nil
	applyGetkeyAll()
end

function UI.SetGetkeyIcon(icon)
	getkeySettings.icon = icon
	applyGetkeyAll()
end

function UI.new(options)
	local cfg = {}
	for k, v in pairs(Variables) do
		cfg[k] = v
	end
	for k, v in pairs(options or {}) do
		cfg[k] = v
	end

	local HUB_NAME = tostring(cfg.Title)
	local HUB_SUBTITLE = tostring(cfg.Description)
	local FOLDER = cfg.Folder
	local LOGO = assetId(cfg.Logo) or Images.LOGO

	-- Preloads every icon (+ the logo) as early as possible. The Key System content
	-- only becomes visible/interactive once this finishes (see `iconsPreloaded`
	-- below), so icons and images are guaranteed to be loaded before the Key
	-- System is shown to the user.
	local iconsPreloaded = false
	task.spawn(function()
		pcall(function()
			local list = {}
			for _, id in pairs(Images) do
				if type(id) == "string" then
					table.insert(list, id)
				end
			end
			table.insert(list, LOGO)
			game:GetService("ContentProvider"):PreloadAsync(list)
		end)
		iconsPreloaded = true
	end)

	local INTRO_SIZE = tonumber(cfg.startintro_size) or 80
	local LOADING_TIME = 1 -- fixed: icons/images preload during this time
	local SQUARE_TIME = tonumber(cfg.squareintro_time) or 1.2
	local SHOW_SQUARE_CONTORN = asBool(cfg.squarecontorn, true)

	uiSettings.tintLogo = asBool(cfg.Changelogocolor, true)
	uiSettings.tintIcons = asBool(cfg.Changeiconscolor, true)
	local SHOW_GETKEY = asBool(cfg.getkey, true)
	local SHOW_CHANGE_THEME = asBool(cfg.ChangeTheme, true)

	local themeName = cfg.Theme
	if not THEMES[themeName] then
		themeName = "Amethyst"
	end
	themeIndex = table.find(THEME_ORDER, themeName) or 1
	loadTheme(THEMES[themeName])

	local DISCORD_LINK = tostring(cfg.discord_link or "")
	local WEBSITE_LINK = tostring(cfg.website_link or "")
	local HAS_DISCORD = DISCORD_LINK ~= ""
	local HAS_WEBSITE = WEBSITE_LINK ~= ""

	-- card = whether each card shows up at all, separate from whether a link is set.
	-- Discord and Information default to shown; Website defaults to whatever HAS_WEBSITE
	-- is (most people don't have one, so it stays hidden unless a link is actually given).
	-- What the person passes to KeySystem.new wins over the defaults in variables.lua.
	-- Accepts Discord/Website (or lowercase) as true/false or "true"/"false".
	local function cardFlag(default, ...)
		for _, source in ipairs({ options or {}, Variables }) do
			for _, key in ipairs({ ... }) do
				if source[key] ~= nil then
					return asBool(source[key], default)
				end
			end
		end
		return default
	end

	local SHOW_DISCORD_CARD = cardFlag(true, "Discord", "discord")
	local SHOW_WEBSITE_CARD = cardFlag(HAS_WEBSITE, "Website", "website")
	local SHOW_INFO_CARD = cardFlag(true, "Informations", "Information", "informations", "information")
	-- Intro: false = no intro animation, just fade in on open / fade out on close
	local SHOW_INTRO = cardFlag(true, "Intro", "intro")

	-- Keyless mode: Keyless = { disabletextbox, disablegetkey, showcard, autoconfirm }.
	-- Passing the table turns it on (enabled = false keeps it off); Keyless = true/false also works.
	-- What the person passes to KeySystem.new wins over variables.lua.
	local KL = { disabletextbox = true, disablegetkey = true, showcard = true, autoconfirm = false }
	local KEYLESS = false
	do
		local raw
		for _, source in ipairs({ options or {}, Variables }) do
			local v = source.Keyless
			if v == nil then
				v = source.keyless
			end
			if v ~= nil then
				raw = v
				break
			end
		end
		if type(raw) == "table" then
			KEYLESS = asBool(raw.enabled, true)
			for k, default in pairs(KL) do
				KL[k] = asBool(raw[k], default)
			end
		elseif raw ~= nil then
			KEYLESS = asBool(raw, false)
		end
	end
	local SHOW_KEYLESS_CARD = KEYLESS and KL.showcard

	-- Only Discord enabled (no Website card): it starts expanded to fill the free space.
	-- With the Keyless card on, Discord starts collapsed so both cards fit.
	local DISCORD_STARTS_OPEN = SHOW_DISCORD_CARD and not SHOW_WEBSITE_CARD and HAS_DISCORD and not SHOW_KEYLESS_CARD

	-- Notification style: "1" Stripe, "2" Pill, "3" Island, "4" Ring, "5" Solid
	local NOTIF_STYLE = "1"
	for _, source in ipairs({ options or {}, Variables }) do
		local value = source.NotifStyle
		if value == nil then
			value = source.notifstyle
		end
		if value ~= nil then
			NOTIF_STYLE = tostring(value)
			break
		end
	end

	local INVITE_DISPLAY, INVITE_URL, INVITE_CODE = "Not Configured", "", ""
	if HAS_DISCORD then
		local invite = DISCORD_LINK
		if not invite:find("[/.]") then
			invite = "discord.gg/" .. invite
		end
		INVITE_DISPLAY = invite:gsub("^https?://", "")
		INVITE_URL = invite:match("^https?://") and invite or ("https://" .. invite)
		INVITE_CODE = (INVITE_DISPLAY:gsub("[?#].*$", "")):match("([^/]+)/*$") or INVITE_DISPLAY
	end

	local WEBSITE_DISPLAY, WEBSITE_URL = "Not Configured", ""
	if HAS_WEBSITE then
		WEBSITE_DISPLAY = WEBSITE_LINK:gsub("^https?://", "")
		WEBSITE_URL = WEBSITE_LINK:match("^https?://") and WEBSITE_LINK or ("https://" .. WEBSITE_LINK)
	end

	-- KeySystem = { Key = {"1234", "5678"} or function(key) -> valid, reason, URL = "...", SaveKey = false,
	--               API = { { Type = "platoboost" | "panda" | "jnkie" | "custom", ... } } }
	local KEY_CFG = cfg.KeySystem or {}
	local KEY_LIST = KEY_CFG.Key

	-- Key services (KeySystem.API). Each entry is built by its Type.
	local SERVICE_BUILDERS = {
		platoboost = function(entry)
			return Platoboost.new(entry)
		end,
		-- { Type = "panda", ServiceId = "..." }
		panda = function(entry)
			return Panda.new(entry)
		end,
		-- { Type = "jnkie", Service = "...", Identifier = "...", Provider = "Mixed" }
		jnkie = function(entry)
			local instance = Jnkie.new(entry)
			return {
				CheckKey = function(_, key)
					local result = instance:CheckKey(key)
					local reason = result and (result.error or result.message)
					return result ~= nil and result.valid == true, reason
				end,
				GetKeyLink = function()
					return instance:GetKeyLink()
				end,
			}
		end,
	}

	-- Your own service:
	-- { Type = "custom", ServiceId = 1234, --[[ any fields you want ]]
	--   CheckKey = function(key, ctx) return valid, reason end,   -- required
	--   GetKeyLink = function(ctx) return url end }               -- optional ("Get a key" button)
	-- ctx = every field of the entry (ServiceId, Secret, ...) + ctx.Request
	-- (the executor's HTTP function, or nil). GetKeyLink can return nil, "reason" on failure.
	SERVICE_BUILDERS.custom = function(entry)
		local checker = entry.CheckKey or entry.checkKey
		if type(checker) ~= "function" then
			error("KeySystem.API custom entry needs a CheckKey function")
		end
		local getLink = entry.GetKeyLink or entry.getKeyLink

		-- Built on every call, so the person's own fields can override Request.
		local function context()
			local serviceCtx = { Request = Http.request() }
			for k, v in pairs(entry) do
				serviceCtx[k] = v
			end
			return serviceCtx
		end

		return {
			CheckKey = function(_, key)
				local valid, why = checker(key, context())
				return valid == true, why
			end,
			GetKeyLink = (type(getLink) == "function") and function()
				return getLink(context())
			end or nil,
		}
	end

	SERVICE_BUILDERS.pandaauth = SERVICE_BUILDERS.panda -- alias

	local apiEntries = type(KEY_CFG.API) == "table" and KEY_CFG.API or {}
	if apiEntries.Type ~= nil or apiEntries.type ~= nil then
		apiEntries = { apiEntries } -- a single entry without the outer list
	end

	local API_SERVICES = {}
	for i, entry in ipairs(apiEntries) do
		local kind = type(entry) == "table" and tostring(entry.Type or entry.type or ""):lower() or ""
		local builder = SERVICE_BUILDERS[kind]
		if builder then
			local ok, instance = pcall(builder, entry)
			if ok and instance then
				table.insert(API_SERVICES, instance)
			else
				warn("[" .. HUB_NAME .. "] KeySystem.API[" .. i .. "] failed to load: " .. tostring(instance))
			end
		else
			warn("[" .. HUB_NAME .. "] KeySystem.API[" .. i .. "] has an unknown Type: '" .. kind .. "'")
		end
	end

	if KEY_LIST == nil and #API_SERVICES == 0 then
		KEY_LIST = { "key" }
	end
	local KEY_URL = tostring(KEY_CFG.URL or "")
	local KEY_SAVE = asBool(KEY_CFG.SaveKey, false)

	-- Links used by the buttons (Get a key / Discord / Website)
	local LINKS = {
		getKey = KEY_URL,
		website = WEBSITE_URL,
		discord = INVITE_URL,
	}

	local function isCallable(v)
		if type(v) == "function" then
			return true
		end
		local mt = type(v) == "table" and getmetatable(v)
		return mt ~= nil and mt.__call ~= nil
	end

	-- Auto-detect a Jnkie.Validator() adapter so "Get a key" can call
	-- Jnkie:GetKeyLink() on its own, with no KeySystem.URL required.
	-- Also accepts a *raw* Jnkie instance (Key = jnkie instead of
	-- Key = jnkie:Validator()) and upgrades it automatically.
	if type(KEY_LIST) == "table" and KEY_LIST.__isJnkieInstance and not KEY_LIST.__isJnkie then
		KEY_LIST = KEY_LIST:Validator()
	end
	local KEY_JNKIE = type(KEY_LIST) == "table" and KEY_LIST.__isJnkie and KEY_LIST.__instance or nil

	-- Returns valid (boolean) and reason (string when invalid).
	-- Errors here are caught by the pcall in runKeyCheck ("Something went wrong").
	local function validateKey(key)
		local reason

		-- Key = { "a", "b" } | "a" | function(key) | Jnkie:Validator()
		if KEY_LIST ~= nil then
			if isCallable(KEY_LIST) then
				local valid, why = KEY_LIST(key)
				if valid then
					return true
				end
				reason = why
			elseif type(KEY_LIST) == "table" then
				for _, k in ipairs(KEY_LIST) do
					if tostring(k) == key then
						return true
					end
				end
			elseif tostring(KEY_LIST) == key then
				return true
			end
		end

		-- KeySystem.API (Platoboost / Panda / Jnkie / custom)
		for _, service in ipairs(API_SERVICES) do
			local ok, valid, why = pcall(service.CheckKey, service, key)
			if ok and valid then
				return true
			end
			reason = (ok and why) or (not ok and tostring(valid)) or reason
		end

		return false, reason
	end

	local function safeIsFile(path)
		if not isfile then
			return false
		end
		local ok, res = pcall(isfile, path)
		return ok and res == true
	end

	local function safeReadFile(path)
		if not readfile then
			return nil
		end
		local ok, res = pcall(readfile, path)
		if ok and type(res) == "string" then
			return res
		end
		return nil
	end

	local function safeWriteFile(path, contents)
		if not writefile then
			return false
		end
		if FOLDER and FOLDER ~= "" and isfolder and makefolder then
			local ok, exists = pcall(isfolder, FOLDER)
			if ok and not exists then
				pcall(makefolder, FOLDER)
			end
		end
		return pcall(writefile, path, contents) == true
	end

	-- Key file name = generated hash (deterministic: same Folder + Title = same file)
	local function hashName(seed)
		local bxor = bit32 and bit32.bxor
		local parts = {}
		for round = 1, 4 do
			local h = (2166136261 + round * 16777619) % 4294967296
			local input = seed .. "|" .. round
			for i = 1, #input do
				local b = input:byte(i)
				h = bxor and bxor(h, b) or ((h + b) % 4294967296)
				h = (h * 16777619) % 4294967296
			end
			parts[round] = string.format("%08x", h)
		end
		return table.concat(parts)
	end

	local KEY_HASH = hashName(tostring(FOLDER or "") .. "|" .. HUB_NAME)
	local KEY_FILE = (FOLDER and FOLDER ~= "" and (FOLDER .. "/" .. KEY_HASH)) or KEY_HASH

	local SAVED_KEY = nil
	if KEY_SAVE and safeIsFile(KEY_FILE) then
		local contents = safeReadFile(KEY_FILE)
		if contents then
			contents = contents:match("^%s*(.-)%s*$")
			if contents ~= "" then
				SAVED_KEY = contents
			end
		end
	end

	-- Information card stats: how many key checks were valid, how many came back
	-- expired, and when a key last passed. Stored locally per Folder + Title, same
	-- as the saved key, just under a different hashed file name.
	local STATS_HASH = hashName(tostring(FOLDER or "") .. "|" .. HUB_NAME .. "|stats")
	local STATS_FILE = (FOLDER and FOLDER ~= "" and (FOLDER .. "/" .. STATS_HASH)) or STATS_HASH

	local STATS = { valid = 0, expired = 0, last = 0 }
	do
		local contents = safeReadFile(STATS_FILE)
		if contents then
			local ok, data = pcall(function()
				return HttpService:JSONDecode(contents)
			end)
			if ok and type(data) == "table" then
				STATS.valid = tonumber(data.valid) or 0
				STATS.expired = tonumber(data.expired) or 0
				STATS.last = tonumber(data.last) or 0
			end
		end
	end

	local function saveStats()
		local ok, encoded = pcall(function()
			return HttpService:JSONEncode(STATS)
		end)
		if ok then
			safeWriteFile(STATS_FILE, encoded)
		end
	end

	local function formatAgo(ts)
		if not ts or ts <= 0 then
			return "Never"
		end
		local diff = os.time() - ts
		if diff < 60 then
			return "Just now"
		elseif diff < 3600 then
			return math.floor(diff / 60) .. " min ago"
		elseif diff < 86400 then
			return math.floor(diff / 3600) .. " h ago"
		else
			return math.floor(diff / 86400) .. " d ago"
		end
	end

	local state = { ready = false, closing = false }
	local snapLocked = false

	local root = Instance.new("ScreenGui")
	root.Name = "ophyn-ui-wow"
	root.Enabled = true
	root.DisplayOrder = 2147483647
	pcall(function() root.OnTopOfCoreBlur = true end)
	root.IgnoreGuiInset = true
	root.ResetOnSpawn = false
	root.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	root.ClipToDeviceSafeArea = true

	-- Release this window's entries from the shared binding tables when it goes away
	root.Destroying:Connect(function()
		for i = #bindings, 1, -1 do
			if bindings[i][1]:IsDescendantOf(root) then
				table.remove(bindings, i)
			end
		end
		for i = #gradients, 1, -1 do
			if gradients[i]:IsDescendantOf(root) then
				table.remove(gradients, i)
			end
		end
		for i = #fontBindings, 1, -1 do
			if fontBindings[i].inst:IsDescendantOf(root) then
				table.remove(fontBindings, i)
			end
		end
	end)

	local main = make("Frame", {
		Name = "Frame",
		Size = UDim2.new(0, INTRO_SIZE, 0, INTRO_SIZE),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
	}, root)

	local shadow = make("ImageLabel", {
		Size = UDim2.new(1, 50, 1, 50),
		Position = UDim2.new(0, -25, 0, -25),
		BackgroundTransparency = 1,
		Image = Images.SHADOW,
		ImageColor3 = Color3.fromRGB(0, 0, 0),
		ImageTransparency = 1,
		ScaleType = Enum.ScaleType.Slice,
		SliceCenter = Rect.new(49, 49, 450, 450),
	}, main)

	local canvas = make("Frame", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = "bg",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ClipsDescendants = true,
	}, main)
	local canvasCorner = make("UICorner", { CornerRadius = UDim.new(0, 10) }, canvas)

	local borderStroke = make("UIStroke", {
		Thickness = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Color = "accent",
		Transparency = 1,
	}, canvas)

	local decorGroup = make("CanvasGroup", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		GroupTransparency = 1,
	}, canvas)
	make("UICorner", { CornerRadius = UDim.new(0, 10) }, decorGroup)

	local bgFrame = centered(decorGroup, FINAL_W, FINAL_H)
	decor(bgFrame, 380, 140, 230, 266, 0.86, 270)
	decor(bgFrame, 100, 46, -8, 252, 0.75, 90)
	decor(bgFrame, 400, 184, 450, 8, 0.92, 90)
	decor(bgFrame, 70, 138, 5, -5, 0.78, 90)

	local ctx = {
		C = C,
		make = make,
		frame = frame,
		text = text,
		round = round,
		tween = tween,
		prep = prep,
		fade = fade,
		images = Images,
		FONT = FONT,
		FONT_BOLD = FONT_BOLD,
		markBoldFont = markBoldFont,
		root = root,
		canvas = canvas,
		state = state,
		tintIcons = uiSettings.tintIcons,
		-- wrong-key lockout (see MAX_FAILED_ATTEMPTS / LOCKOUT_TIME)
		attempts = { fails = 0, lockedUntil = 0 },
		getStyle = function()
			return notifSettings.style or NOTIF_STYLE
		end,
		cfg = {
			NOTIF_W = NOTIF_W,
			NOTIF_H = NOTIF_H,
			NOTIF_TRANSPARENCY = NOTIF_TRANSPARENCY,
			NOTIF_COLOR = NOTIF_COLOR,
			NOTIF_BLUR = NOTIF_BLUR,
		},
	}

	local notifs = Notification.new(ctx)
	local notify = notifs.notify
	local Blur = notifs.blur

	local intro = centered(canvas, FINAL_W, FINAL_H)

	local introLogo = make("ImageLabel", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, 64, 0, 58),
		BackgroundTransparency = 1,
		Image = LOGO,
		ImageColor3 = logoRole("accent"),
		ImageTransparency = 1,
		ScaleType = Enum.ScaleType.Fit,
	}, intro)

	local spinnerHolder = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 36),
		Size = UDim2.new(0, 36, 0, 36),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
	}, intro)

	local ringTrack = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, 24, 0, 24),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
	}, spinnerHolder)
	make("UICorner", { CornerRadius = UDim.new(1, 0) }, ringTrack)
	make("UIStroke", { Thickness = 2.5, Color = "muted", Transparency = 0.75 }, ringTrack)

	local spinner = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, 24, 0, 24),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
	}, spinnerHolder)
	make("UICorner", { CornerRadius = UDim.new(1, 0) }, spinner)
	local spinnerStroke = make("UIStroke", { Thickness = 2.5, Color = "accent" }, spinner)
	make("UIGradient", {
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(0.35, 0),
			NumberSequenceKeypoint.new(0.7, 1),
			NumberSequenceKeypoint.new(1, 1),
		}),
	}, spinnerStroke)

	local spin = TweenService:Create(
		spinner,
		TweenInfo.new(0.9, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1),
		{ Rotation = 360 }
	)

	local checkScreen = centered(canvas, FINAL_W, FINAL_H)
	checkScreen.Visible = false

	local ringHolder = centered(checkScreen, 64, 64)
	ringHolder.Position = UDim2.new(0.5, 0, 0.5, -12)
	local ringScale = make("UIScale", { Scale = 1 }, ringHolder)

	ring(ringHolder, 56, 3, "accent", 0)

	local P1, P2, P3 = Vector2.new(-12, 0), Vector2.new(-4, 9), Vector2.new(13, -9)
	local function makeBar(a, b)
		local d = b - a
		local bar = make("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, a.X, 0.5, a.Y),
			Size = UDim2.new(0, 0, 0, 3),
			Rotation = math.deg(math.atan2(d.Y, d.X)),
			BackgroundColor3 = "accent",
			BorderSizePixel = 0,
			Visible = false,
		}, ringHolder)
		make("UICorner", { CornerRadius = UDim.new(1, 0) }, bar)
		return { frame = bar, a = a, b = b, len = d.Magnitude }
	end
	local checkBar1 = makeBar(P1, P2)
	local checkBar2 = makeBar(P2, P3)

	local fxLayer = frame(checkScreen, 0, 0, FINAL_W, FINAL_H)
	fxLayer.ZIndex = 3

	local checkText = text(checkScreen, "Correct Key!", 0, 156, FINAL_W, 22, 16, "text", Enum.TextXAlignment.Center)
	markBoldFont(checkText)
	checkText.TextTransparency = 1

	local ringItems = prep(ringHolder)
	fade(ringItems, 0)

	local morph = centered(canvas, NOTIF_W, 62)
	morph.Visible = false

	-- "Loading Script.." card. It follows NotifStyle: the window shrinks into that notification's shape.
	local MORPH_TITLE, MORPH_HINT = "Loading Script..", "Can take 1-2s..."

	local function morphLoader(parent, size, thickness, arcColor, trackColor, trackTransparency)
		ring(parent, size, thickness, trackColor, trackTransparency)
		local arc, arcStroke = ring(parent, size, thickness, arcColor, 0)
		comet(arcStroke)
		return TweenService:Create(
			arc,
			TweenInfo.new(0.8, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1),
			{ Rotation = 360 }
		)
	end

	local function morphLabel(x, y, w, h, str, size, color, bold)
		local l = text(morph, str, x, y, w, h, size, color)
		if bold then
			markBoldFont(l)
		end
		return l
	end

	local function buildMorph(key)
		morph:ClearAllChildren()

		local w, h = NOTIF_W, 62
		local spec = {
			top = false,
			radius = 10,
			bg = C[NOTIF_COLOR],
			bgTransparency = NOTIF_TRANSPARENCY,
			border = C.stroke,
			borderTransparency = 0.35,
		}
		local spin

		if key == "2" then
			-- Pill
			w, h = 240, 36
			spec.radius = 18
			local box = frame(morph, 6, 6, 24, 24)
			spin = morphLoader(box, 20, 2, "accent", "muted", 0.75)
			make("TextLabel", {
				Position = UDim2.new(0, 38, 0, 0),
				Size = UDim2.new(0, w - 52, 0, h),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				RichText = true,
				Text = "<b>Loading script..</b>  <font color=\"#" .. C.muted:ToHex() .. "\">1-2s</font>",
				TextSize = 13,
				TextColor3 = "text",
				TextXAlignment = Enum.TextXAlignment.Left,
				TextYAlignment = Enum.TextYAlignment.Center,
				FontFace = FONT,
			}, morph)
		elseif key == "3" then
			-- Island
			w, h = 260, 52
			spec.top = true
			spec.radius = 26
			spec.bg = Color3.fromRGB(0, 0, 0)
			spec.bgTransparency = 0.06
			spec.border = Color3.fromRGB(42, 42, 48)
			local badge = frame(morph, 10, 10, 32, 32, "accent", 0.86)
			round(badge, 16, "accent")
			badge.UIStroke.Transparency = 0.6
			spin = morphLoader(badge, 16, 2, "accent", "muted", 0.75)
			morphLabel(54, 9, w - 70, 16, MORPH_TITLE, 13, Color3.fromRGB(244, 244, 245), true)
			morphLabel(54, 27, w - 70, 14, MORPH_HINT, 12, Color3.fromRGB(154, 154, 162))
		elseif key == "4" then
			-- Ring
			h = 60
			local box = frame(morph, 10, 10, 40, 40)
			spin = morphLoader(box, 34, 3, "accent", "muted", 0.75)
			morphLabel(62, 11, w - 76, 18, MORPH_TITLE, 13, "text", true)
			morphLabel(62, 31, w - 76, 16, MORPH_HINT, 12, "muted")
		elseif key == "5" then
			-- Solid
			h = 58
			local accent = C.accent
			local onColor = contrastOn(accent)
			spec.bg = accent
			spec.bgTransparency = 0.04
			spec.borderTransparency = 1
			local box = frame(morph, 14, (h - 22) / 2, 22, 22)
			spin = morphLoader(box, 20, 3, onColor, onColor, 0.75)
			morphLabel(48, 10, w - 62, 18, MORPH_TITLE, 13, onColor, true)
			morphLabel(48, 30, w - 62, 16, MORPH_HINT, 12, onColor:Lerp(accent, 0.35))
		else
			-- Stripe
			round(frame(morph, 8, 10, 3, h - 20, "accent", 0), 2)
			morphLabel(22, 11, w - 36, 18, MORPH_TITLE, 13, "text", true)
			morphLabel(22, 30, w - 36, 16, MORPH_HINT, 12, "muted")
			local trackW = w - 44
			round(frame(morph, 22, h - 9, trackW, 2, "accent", 0.8), 1)
			local fill = frame(morph, 22, h - 9, 0, 2, "accent", 0)
			round(fill, 1)
			spin = TweenService:Create(
				fill,
				TweenInfo.new(2.2, Enum.EasingStyle.Linear),
				{ Size = UDim2.new(0, trackW, 0, 2) }
			)
		end

		morph.Size = UDim2.new(0, w, 0, h)
		local items = prep(morph)
		fade(items, 0)

		spec.w, spec.h, spec.spin, spec.items = w, h, spin, items
		return spec
	end

	local content = centered(canvas, FINAL_W, FINAL_H)
	content.Visible = false

	local left = frame(content, 0, 0, 272, 260)

	make("ImageLabel", {
		Position = UDim2.new(0, 22, 0, 20),
		Size = UDim2.new(0, 36, 0, 32),
		BackgroundTransparency = 1,
		Image = LOGO,
		ImageColor3 = logoRole("accent"),
		ScaleType = Enum.ScaleType.Fit,
	}, left)

	local hubTitle = text(left, HUB_NAME, 66, 20, 190, 22, 20, "text")
	markTitleFont(hubTitle)
	hubTitle.TextTruncate = Enum.TextTruncate.AtEnd
	local hubSubtitle = text(left, HUB_SUBTITLE, 66, 42, 190, 14, 12, "muted")
	hubSubtitle.TextTruncate = Enum.TextTruncate.AtEnd

	local licenseLabel = text(left, "License key", 22, 78, 228, 14, 11, "muted")

	local inputBox = frame(left, 22, 96, 228, 36, "input", 0)
	inputBox.ClipsDescendants = true
	round(inputBox, 8, "stroke")
	icon(inputBox, 12, 10, "muted", Images.KEY)

	local KEY_MAX_LENGTH = 256

	local keyBox = make("TextBox", {
		Name = "TextBox",
		Position = UDim2.new(0, 38, 0, 0),
		Size = UDim2.new(1, -48, 1, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Text = "",
		TextSize = 13,
		TextColor3 = "text",
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		PlaceholderText = "Paste your key here",
		PlaceholderColor3 = "muted",
		ClearTextOnFocus = false,
		MultiLine = false,
		FontFace = FONT,
	}, inputBox)

	keyBox:GetPropertyChangedSignal("Text"):Connect(function()
		if #keyBox.Text > KEY_MAX_LENGTH then
			keyBox.Text = keyBox.Text:sub(1, KEY_MAX_LENGTH)
		end
	end)

	local submit = make("TextButton", {
		Name = "TextButton",
		Position = UDim2.new(0, 22, 0, 142),
		Size = UDim2.new(0, 110, 0, 34),
		BackgroundColor3 = "submitBg",
		BackgroundTransparency = 0.12,
		BorderSizePixel = 0,
		AutoButtonColor = false,
		Text = "Submit",
		TextSize = 13,
		TextColor3 = "submitText",
		FontFace = FONT,
	}, left)
	round(submit, 8)
	make("UIPadding", { PaddingLeft = UDim.new(0, 24) }, submit)
	icon(submit, -12, 9, "submitText", Images.SUBMIT)

	local getKey = make("TextButton", {
		Name = "TextButton",
		Position = UDim2.new(0, 140, 0, 142),
		Size = UDim2.new(0, 110, 0, 34),
		BackgroundColor3 = "btn2",
		BorderSizePixel = 0,
		AutoButtonColor = false,
		Text = "Get a key",
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextSize = 13,
		TextColor3 = "text",
		FontFace = FONT,
	}, left)
	round(getKey, 8, "stroke")
	local getKeyPadding = make("UIPadding", { PaddingLeft = UDim.new(0, 24) }, getKey)
	local getKeyIcon = icon(getKey, -12, 9, "text", Images.KEY)

	-- Dropdown arrow: a separate hit area over the button's right edge, only visible
	-- once there are 2+ methods (see Ophyn:GetMethod above). Being its own TextButton on
	-- top of "getKey" means clicking it never also fires getKey's own click below.
	local methodArrow = make("TextButton", {
		Name = "TextButton",
		Position = UDim2.new(1, -26, 0, 0),
		Size = UDim2.new(0, 26, 1, 0),
		BackgroundTransparency = 1,
		AutoButtonColor = false,
		Text = "\226\150\190", -- U+25BE, small down-pointing triangle
		TextSize = 11,
		TextColor3 = "text",
		FontFace = FONT,
		Visible = false,
	}, getKey)

	-- Dropdown list, parented to "main" (not "canvas") so it isn't clipped by the
	-- window's edges when it opens above/below the button.
	local methodDropdown = make("Frame", {
		Name = "GetKeyDropdown",
		BackgroundColor3 = "card",
		BorderSizePixel = 0,
		Visible = false,
		ZIndex = 50,
		ClipsDescendants = true,
	}, main)
	round(methodDropdown, 8, "stroke")

	local function closeMethodDropdown()
		methodDropdown.Visible = false
	end

	local function rebuildMethodDropdown()
		for _, child in ipairs(methodDropdown:GetChildren()) do
			if child:IsA("GuiObject") then
				child:Destroy()
			end
		end
		local rowH = 32
		for i, m in ipairs(getMethods) do
			local row = make("TextButton", {
				Name = "TextButton",
				Position = UDim2.new(0, 0, 0, (i - 1) * rowH),
				Size = UDim2.new(1, 0, 0, rowH),
				BackgroundTransparency = 1,
				AutoButtonColor = false,
				Text = "",
				ZIndex = 51,
			}, methodDropdown)
			icon(row, 10, 8, "text", assetId(m.icon) or Images.KEY)
			local label = text(row, m.title or ("Method " .. i), 34, 0, 96, rowH, 12, "text")
			label.ZIndex = 52
			row.MouseButton1Click:Connect(function()
				selectedMethodIndex = i
				applyGetkeyAll()
				closeMethodDropdown()
			end)
		end
		methodDropdown.Size = UDim2.new(0, 140, 0, rowH * math.max(#getMethods, 1))
	end

	methodArrow.MouseButton1Click:Connect(function()
		if not state.ready or state.closing or #getMethods < 2 or (KEYLESS and KL.disablegetkey) then
			return
		end
		if methodDropdown.Visible then
			closeMethodDropdown()
			return
		end
		rebuildMethodDropdown()
		local pos = getKey.AbsolutePosition - main.AbsolutePosition
		local h = methodDropdown.AbsoluteSize.Y
		methodDropdown.Position = UDim2.new(0, pos.X, 0, pos.Y - h - 6) -- opens upward
		methodDropdown.Visible = true
	end)

	-- Clicking anywhere outside the dropdown (or its arrow) closes it.
	-- root.IgnoreGuiInset = true, so input positions and Abs* coordinates line up.
	do
		local outsideConn = UserInputService.InputBegan:Connect(function(input)
			if not methodDropdown.Visible then
				return
			end
			local kind = input.UserInputType
			if kind ~= Enum.UserInputType.MouseButton1 and kind ~= Enum.UserInputType.Touch then
				return
			end
			local p = input.Position
			local function inside(gui)
				local a, s = gui.AbsolutePosition, gui.AbsoluteSize
				return p.X >= a.X and p.X <= a.X + s.X and p.Y >= a.Y and p.Y <= a.Y + s.Y
			end
			if not inside(methodDropdown) and not inside(methodArrow) then
				closeMethodDropdown()
			end
		end)
		root.Destroying:Connect(function()
			outsideConn:Disconnect()
		end)
	end

	local function applyGetkey()
		local method = getMethods[selectedMethodIndex or 0]
		local title = method and method.title
		local iconValue = method and method.icon
		if not title or title == "" then
			title = getkeySettings.title
		end
		getKey.Text = (title and title ~= "") and title or "Get a key"
		local image = getKeyIcon:FindFirstChild("iconimage")
		if image then
			Lucide.apply(image, assetId(iconValue) or assetId(getkeySettings.icon) or Images.KEY)
		end
		local showArrow = #getMethods > 1
		methodArrow.Visible = showArrow
		getKeyPadding.PaddingRight = showArrow and UDim.new(0, 20) or UDim.new(0, 0)
		if not showArrow then
			closeMethodDropdown()
		end
	end
	applyGetkey()
	table.insert(getkeyAppliers, applyGetkey)
	root.Destroying:Connect(function()
		local index = table.find(getkeyAppliers, applyGetkey)
		if index then
			table.remove(getkeyAppliers, index)
		end
	end)

	if not SHOW_GETKEY then
		getKey.Visible = false
		submit.Size = UDim2.new(0, 228, 0, 34)
	end

	-- Avatar + "Welcome Back / <name>!"
	local avatar = make("ImageLabel", {
		Position = UDim2.new(0, 22, 0, 214),
		Size = UDim2.new(0, 32, 0, 32),
		BackgroundColor3 = "input",
		BorderSizePixel = 0,
		Image = player and ("rbxthumb://type=AvatarHeadShot&id=" .. player.UserId .. "&w=150&h=150") or "",
		ScaleType = Enum.ScaleType.Crop,
	}, left)
	round(avatar, 16, "stroke")

	text(left, "Welcome Back", 62, 215, 188, 14, 11, "muted")
	local welcomeName = text(left, ((player and player.DisplayName) or "User") .. "!", 62, 229, 188, 16, 14, "text")
	markBoldFont(welcomeName)
	welcomeName.TextTruncate = Enum.TextTruncate.AtEnd

	frame(content, 272, 20, 1, 220, "stroke", 0)

	local right = frame(content, 273, 0, 187, 260)

	text(right, "Detected game", 20, 24, 147, 14, 11, "muted")

	local gameCard = frame(right, 20, 42, 147, 52, "card", 0)
	round(gameCard, 8)

	local gameImg = make("ImageLabel", {
		Position = UDim2.new(0, 9, 0, 9),
		Size = UDim2.new(0, 34, 0, 34),
		BackgroundColor3 = "input",
		BorderSizePixel = 0,
		Image = Images.GAME_PLACEHOLDER,
		ScaleType = Enum.ScaleType.Stretch,
	}, gameCard)
	round(gameImg, 7, "stroke")

	local gameName = text(gameCard, "Loading...", 52, 10, 90, 14, 12, "text")
	gameName.TextTruncate = Enum.TextTruncate.AtEnd
	local gameStatus = text(gameCard, "Checking...", 52, 27, 90, 13, 11, "muted")

	local rows = frame(right, 0, 0, 187, 260)

	text(rows, "Executor", 20, 106, 60, 14, 11, "muted")
	local executorLabel = text(rows, "Detecting...", 80, 106, 87, 14, 11, "text", Enum.TextXAlignment.Right)
	executorLabel.TextTruncate = Enum.TextTruncate.AtEnd

	text(rows, "Status", 20, 126, 60, 14, 11, "muted")
	local statusValue = text(rows, "Key required", 80, 126, 87, 14, 11, "warn", Enum.TextXAlignment.Right)

	local rightDivider = frame(right, 20, 148, 147, 1, "stroke", 0)

	-- Scrollable card list. Cards are laid out inside it (see layoutCards); once they
	-- no longer fit it can be scrolled with the wheel, by touch, or by dragging.
	-- CARD_PAD leaves room for the 1px outer card strokes, which would be clipped otherwise.
	local CARD_PAD = 2
	local CARD_VIEW_BOTTOM = 256 -- bottom edge of the visible card area
	local cardScroll = make("ScrollingFrame", {
		Name = "Cards",
		Position = UDim2.new(0, 20 - CARD_PAD, 0, 158 - CARD_PAD),
		Size = UDim2.new(0, 147 + CARD_PAD + 5, 0, CARD_VIEW_BOTTOM - 158 + CARD_PAD),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ElasticBehavior = Enum.ElasticBehavior.Never,
		VerticalScrollBarInset = Enum.ScrollBarInset.None,
		ScrollBarThickness = 2,
		ScrollBarImageTransparency = 0.45,
		ClipsDescendants = true,
	}, right)
	setRole(cardScroll, "ScrollBarImageColor3", "muted")

	local function linkButton(y, title, subtitle, image)
		local btn = make("TextButton", {
			Name = "TextButton",
			Position = UDim2.new(0, 20, 0, y),
			Size = UDim2.new(0, 147, 0, 40),
			BackgroundColor3 = "card",
			BorderSizePixel = 0,
			AutoButtonColor = false,
			Text = "",
		}, cardScroll)
		round(btn, 8, "stroke")
		local iconHolder = icon(btn, 11, 12, "accent", image)
		local titleLabel = text(btn, title, 36, 6, 106, 14, 12, "text")
		local subLabel = text(btn, subtitle, 36, 21, 106, 13, 11, "muted")
		subLabel.TextTruncate = Enum.TextTruncate.AtEnd
		return btn, iconHolder, titleLabel, subLabel
	end

	local discord, discordIcon, discordTitle, discordSub = linkButton(158, "Discord", INVITE_DISPLAY, Images.DISCORD)
	local website = linkButton(206, "Website", WEBSITE_DISPLAY, Images.LINK)
	discord.Visible = SHOW_DISCORD_CARD
	website.Visible = SHOW_WEBSITE_CARD
	discordTitle.TextTruncate = Enum.TextTruncate.AtEnd

	discord.ClipsDescendants = true

	local discordExtra = frame(discord, 0, 0, 147, 82)
	discordExtra.Visible = false

	local serverIcon = make("ImageLabel", {
		Position = UDim2.new(0, 9, 0, 7),
		Size = UDim2.new(0, 26, 0, 26),
		BackgroundColor3 = "input",
		BorderSizePixel = 0,
		Image = LOGO,
		ImageColor3 = logoRole("accent"),
		ScaleType = Enum.ScaleType.Fit,
	}, discordExtra)
	round(serverIcon, 8, "stroke")

	local linkHit = make("TextButton", {
		Position = UDim2.new(0, 40, 0, 19),
		Size = UDim2.new(0, 102, 0, 17),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		AutoButtonColor = false,
		Text = "",
	}, discordExtra)

	frame(discordExtra, 10, 41, 127, 1, "stroke", 0)

	local function statBlock(x, label, dotColor)
		local num = text(discordExtra, "...", x, 47, 62, 16, 13, "text")
		markBoldFont(num)
		local dot = frame(discordExtra, x, 66, 6, 6, dotColor, 0)
		make("UICorner", { CornerRadius = UDim.new(1, 0) }, dot)
		text(discordExtra, label, x + 10, 62, 50, 14, 10, "muted")
		return num
	end

	local onlineNum = statBlock(12, "Online", "success")
	local offlineNum = statBlock(80, "Offline", "muted")

	local extraItems = prep(discordExtra)
	local rowsItems = prep(rows)
	local discordIconItems = prep(discordIcon)

	-- Information card: local stats only (valid keys, expired keys, last used)
	local infoCard, infoIcon, infoTitle, infoSub = linkButton(254, "Information", "Tap to view", Images.KEY)
	infoCard.Visible = SHOW_INFO_CARD
	infoCard.ClipsDescendants = true
	infoTitle.TextTruncate = Enum.TextTruncate.AtEnd

	-- Expanded Information card: same look as the expanded Discord card
	local INFO_OPEN_H = 92
	-- Grouped in one table: UI.new is close to Lua's limit of 200 local variables.
	local infoUI = {}
	do
		local extra = frame(infoCard, 0, 0, 147, INFO_OPEN_H)
		extra.Visible = false
		infoUI.extra = extra

		local iconBox = frame(extra, 9, 7, 26, 26, "input", 0)
		round(iconBox, 8, "stroke")
		icon(iconBox, 5, 5, "accent", Images.KEY)

		frame(extra, 10, 41, 127, 1, "stroke", 0)

		local function stat(x, label, dotColor)
			local num = text(extra, "0", x, 46, 62, 16, 13, "text")
			markBoldFont(num)
			local dot = frame(extra, x, 66, 6, 6, dotColor, 0)
			make("UICorner", { CornerRadius = UDim.new(1, 0) }, dot)
			text(extra, label, x + 10, 62, 50, 14, 10, "muted")
			return num
		end
		infoUI.valid = stat(12, "Valid", "success")
		infoUI.expired = stat(80, "Expired", "warn")

		text(extra, "Last used", 12, 77, 56, 13, 10, "muted")
		local lastUsed = text(extra, "Never", 66, 77, 69, 13, 11, "text", Enum.TextXAlignment.Right)
		lastUsed.TextTruncate = Enum.TextTruncate.AtEnd
		infoUI.lastUsed = lastUsed
	end
	infoUI.extraItems = prep(infoUI.extra)
	infoUI.iconItems = prep(infoIcon)

	-- Keyless Mode card: informational only (no click)
	local keylessCard = linkButton(206, "Keyless Mode", "No key needed", Images.KEYLESS)
	keylessCard.Visible = SHOW_KEYLESS_CARD

	local closeBtn = make("TextButton", {
		Name = "CloseButton",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -12, 0, 12),
		Size = UDim2.new(0, 26, 0, 26),
		BackgroundColor3 = "card",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		AutoButtonColor = false,
		Text = "",
		ZIndex = 5,
	}, content)
	make("UICorner", { CornerRadius = UDim.new(0, 7) }, closeBtn)

	local closeIcon = make("ImageLabel", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, 12, 0, 12),
		BackgroundTransparency = 1,
		Image = CLOSE_ICON,
		ImageColor3 = iconRole("muted"),
		ZIndex = 6,
	}, closeBtn)

	local moonBtn = make("TextButton", {
		Name = "ThemeButton",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -38, 0, 12),
		Size = UDim2.new(0, 26, 0, 26),
		BackgroundColor3 = "card",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		AutoButtonColor = false,
		Text = "",
		ZIndex = 5,
	}, content)
	make("UICorner", { CornerRadius = UDim.new(0, 7) }, moonBtn)

	local moonIcon = make("ImageLabel", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, 10, 0, 10),
		BackgroundTransparency = 1,
		Image = MOON_ICON,
		ImageColor3 = iconRole("muted"),
		ZIndex = 6,
	}, moonBtn)
	moonBtn.Visible = SHOW_CHANGE_THEME

	local closeGui

	-- Page 2: a down arrow at the bottom of the Key System slides it up and brings in the
	-- topbar + Tabs (OphynWindow({ Title, Icon }), Tab:Section, Tab:Paragraph). Kept in ctx
	-- so it doesn't take another local in UI.new (already close to Lua's limit). It is built
	-- before prep(content) on purpose, so the arrow fades in and out with the Key System.
	ctx.pages = Pages.new({
		C = C,
		make = make,
		round = round,
		tween = tween,
		prep = prep,
		fade = fade,
		setRole = setRole,
		icon = icon,
		assetId = assetId,
		contrastOn = contrastOn,
		iconRole = iconRole,
		logoRole = logoRole,
		markTitleFont = markTitleFont,
		-- SetTabsStyle wins over TabsStyle from KeySystem.new({ ... }) / variables.lua
		getTabsStyle = function()
			if tabsSettings.style then
				return tabsSettings.style
			end
			for _, source in ipairs({ options or {}, Variables }) do
				local value = source.TabsStyle
				if value == nil then
					value = source.tabsstyle
				end
				if value ~= nil then
					return tostring(value)
				end
			end
			return "1"
		end,
		registerTabsStyle = function(apply)
			table.insert(tabsAppliers, apply)
		end,
		FONT = FONT,
		FONT_BOLD = FONT_BOLD,
		images = Images,
		canvas = canvas,
		content = content,
		state = state,
		width = FINAL_W,
		height = FINAL_H,
		title = HUB_NAME,
		logo = LOGO,
		onOpen = function()
			closeMethodDropdown()
		end,
		requestClose = function()
			if not state.ready or state.closing then
				return
			end
			task.spawn(closeGui)
		end,
	})

	-- Keyless mode: dim + lock the disabled parts. This runs BEFORE prep(content) on
	-- purpose, so the dimmed transparencies become the "original" values that
	-- fade() restores (a later fade-in would otherwise undo the dimming).
	if KEYLESS then
		local DIM = 0.5
		local function dim(container)
			local function apply(inst)
				if inst:IsA("GuiObject") then
					inst.BackgroundTransparency = 1 - (1 - inst.BackgroundTransparency) * DIM
					if inst:IsA("TextLabel") or inst:IsA("TextButton") or inst:IsA("TextBox") then
						inst.TextTransparency = 1 - (1 - inst.TextTransparency) * DIM
					elseif inst:IsA("ImageLabel") or inst:IsA("ImageButton") then
						inst.ImageTransparency = 1 - (1 - inst.ImageTransparency) * DIM
					end
				elseif inst:IsA("UIStroke") then
					inst.Transparency = 1 - (1 - inst.Transparency) * DIM
				end
			end
			apply(container)
			for _, d in ipairs(container:GetDescendants()) do
				apply(d)
			end
		end

		if KL.disabletextbox then
			dim(licenseLabel)
			dim(inputBox)
			pcall(function()
				keyBox.TextEditable = false
				keyBox.Active = false
				keyBox.Interactable = false
			end)
			keyBox.Focused:Connect(function()
				keyBox:ReleaseFocus()
			end)
		end

		if KL.disablegetkey then
			dim(getKey)
			pcall(function()
				getKey.Active = false
				getKey.Interactable = false
				methodArrow.Active = false
				methodArrow.Interactable = false
			end)
		end

		statusValue.Text = "Keyless"
		setRole(statusValue, "TextColor3", "accent")
	end

	local spinnerItems = prep(spinnerHolder)
	local contentItems = prep(content)
	fade(spinnerItems, 0)
	fade(contentItems, 0)

	local SUPPORTED_GAMES = {} -- [PlaceId] = true
	-- SupportedGames: { [PlaceId] = true, ... } or a plain list { PlaceId, PlaceId, ... }.
	-- What the person passes to KeySystem.new wins over the default in variables.lua.
	for _, source in ipairs({ options or {}, Variables }) do
		local value = source.SupportedGames
		if value == nil then
			value = source.supportedgames
		end
		if type(value) == "table" then
			for k, v in pairs(value) do
				if type(v) == "number" then
					SUPPORTED_GAMES[v] = true
				elseif v then
					SUPPORTED_GAMES[tonumber(k) or k] = true
				end
			end
			break
		end
	end

	task.spawn(function()
		local ok, info = pcall(function()
			return MarketplaceService:GetProductInfo(game.PlaceId)
		end)
		if state.closing then
			return
		end
		gameName.Text = (ok and type(info) == "table" and info.Name) or "Unknown game"

		if game.GameId ~= 0 then
			gameImg.Image = "rbxthumb://type=GameIcon&id=" .. game.GameId .. "&w=150&h=150"
		end

		if SUPPORTED_GAMES[game.PlaceId] then
			gameStatus.Text = "Supported"
			setRole(gameStatus, "TextColor3", "success")
		else
			gameStatus.Text = "Not in our list"
			setRole(gameStatus, "TextColor3", "muted")
		end
	end)

	local function detectExecutor()
		local ok, name = pcall(function()
			if identifyexecutor then
				return identifyexecutor()
			elseif getexecutorname then
				return getexecutorname()
			end
		end)
		if ok and name and tostring(name) ~= "" then
			return tostring(name)
		end
		return "Unknown"
	end

	executorLabel.Text = detectExecutor()

	local function copyLink(url, label, iconKey)
		if not state.ready or state.closing then
			return false
		end
		local fn = setclipboard or toclipboard
		local ok = fn and pcall(fn, url)
		if ok then
			notify(label .. " copied", "The link is in your clipboard.", "success", iconKey)
			return true
		end
		notify("Couldn't copy", url, "warn", iconKey, 5)
		return false
	end

	local fetchingKeyLink = false

	getKey.MouseButton1Click:Connect(function()
		if not state.ready or state.closing then
			return
		end
		if KEYLESS and KL.disablegetkey then
			return
		end

		if #getMethods > 0 then
			local method = getMethods[selectedMethodIndex or 1]
			if not method then
				return
			end
			if method.url and method.url ~= "" then
				copyLink(method.url, "Key link", "link")
				return
			end
			if type(method.getKeyLink) == "function" then
				if fetchingKeyLink then
					return
				end
				fetchingKeyLink = true
				task.spawn(function()
					local methodCtx = { Request = Http.request() }
					for k, v in pairs(method.fields or {}) do
						methodCtx[k] = v
					end
					local ok, link, err = pcall(method.getKeyLink, methodCtx)
					fetchingKeyLink = false
					if not state.ready or state.closing then
						return
					end
					if ok and link then
						copyLink(link, "Key link", "link")
					else
						notify("Couldn't get a key", tostring((not ok) and link or err or "Try again."), "warn", "link", 5)
					end
				end)
			end
			return
		end

		if LINKS.getKey ~= "" then
			copyLink(LINKS.getKey, "Key link", "link")
			return
		end

		-- Services that can generate a key link (KeySystem.API and Jnkie)
		local linkProviders = {}
		for _, service in ipairs(API_SERVICES) do
			if service.GetKeyLink then
				table.insert(linkProviders, function()
					return service:GetKeyLink()
				end)
			end
		end
		if KEY_JNKIE then
			table.insert(linkProviders, function()
				return KEY_JNKIE:GetKeyLink()
			end)
		end

		if #linkProviders > 0 then
			if fetchingKeyLink then
				return
			end
			fetchingKeyLink = true
			task.spawn(function()
				local link, err
				for _, getLink in ipairs(linkProviders) do
					local ok, res, res2 = pcall(getLink)
					if ok and res then
						link = res
						break
					end
					err = ok and res2 or (not ok and res) or err
				end
				fetchingKeyLink = false
				if not state.ready or state.closing then
					return
				end
				if link then
					copyLink(link, "Key link", "link")
				elseif err == "RATE_LIMITED" then
					notify("Slow down", "Wait 5 minutes before requesting another link.", "warn", "link", 5)
				else
					notify("Couldn't get a link", tostring(err or "Unknown error"), "warn", "link", 5)
				end
			end)
			return
		end

		if LINKS.website ~= "" then
			copyLink(LINKS.website, "Key link", "link")
			return
		end

		notify("No link set", "The key link isn't set.", "warn", "link")
	end)

	local httpRequest = Http.request()

	local discordInfo = { fetching = false, ok = false, iconLoaded = false, last = 0, online = 0, offline = 0 }

	local discordOpen = false
	local infoOpen = false

	local function anyCardOpen()
		return discordOpen or infoOpen
	end

	local function refreshDiscordTitle()
		local target = (discordOpen and discordInfo.name) or "Discord"
		if discordTitle.Text == target then
			return
		end
		if not state.ready then
			discordTitle.Text = target
			return
		end
		tween(discordTitle, 0.12, { TextTransparency = 1 })
		task.delay(0.12, function()
			if state.closing then
				return
			end
			discordTitle.Text = (discordOpen and discordInfo.name) or "Discord"
			tween(discordTitle, 0.15, { TextTransparency = 0 })
		end)
	end

	local function formatNumber(n)
		local reversed = tostring(math.floor(n)):reverse():gsub("(%d%d%d)", "%1,"):reverse()
		return (reversed:gsub("^,", ""))
	end

	local function applyDiscordInfo()
		if discordInfo.ok then
			onlineNum.Text = formatNumber(discordInfo.online)
			offlineNum.Text = formatNumber(discordInfo.offline)
		elseif discordInfo.fetching then
			onlineNum.Text = "..."
			offlineNum.Text = "..."
		else
			onlineNum.Text = "N/A"
			offlineNum.Text = "N/A"
		end
	end

	local function fetchDiscord()
		if discordInfo.fetching then
			return
		end
		discordInfo.fetching = true
		applyDiscordInfo()

		if httpRequest then
			local ok, res = pcall(httpRequest, {
				Url = "https://discord.com/api/v10/invites/" .. INVITE_CODE .. "?with_counts=true",
				Method = "GET",
			})
			if ok and res and res.StatusCode == 200 and res.Body then
				local okJson, data = pcall(function()
					return HttpService:JSONDecode(res.Body)
				end)
				if okJson and type(data) == "table" and data.approximate_member_count then
					local online = data.approximate_presence_count or 0
					discordInfo.online = online
					discordInfo.offline = math.max(data.approximate_member_count - online, 0)
					discordInfo.ok = true
					discordInfo.last = os.clock()
					if type(data.guild) == "table" and data.guild.name then
						discordInfo.name = data.guild.name
					end

					local guild = data.guild
					local getAsset = getcustomasset or getsynasset
					if guild and guild.icon and not discordInfo.iconLoaded and writefile and getAsset then
						local url = ("https://cdn.discordapp.com/icons/%s/%s.png?size=128"):format(guild.id, guild.icon)
						local okI, resI = pcall(httpRequest, { Url = url, Method = "GET" })
						if okI and resI and resI.StatusCode == 200 and resI.Body and #resI.Body > 0 then
							local okW, asset = pcall(function()
								local fileName = "discord_" .. INVITE_CODE .. ".png"
								if FOLDER and FOLDER ~= "" then
									if isfolder and makefolder and not isfolder(FOLDER) then
										makefolder(FOLDER)
									end
									fileName = FOLDER .. "/" .. fileName
								end
								writefile(fileName, resI.Body)
								return getAsset(fileName)
							end)
							if okW and asset then
								serverIcon.Image = asset
								unbind(serverIcon, "ImageColor3")
								serverIcon.ImageColor3 = Color3.fromRGB(255, 255, 255)
								serverIcon.ScaleType = Enum.ScaleType.Crop
								discordInfo.iconLoaded = true
							end
						end
					end
				end
			end
		end

		discordInfo.fetching = false
		applyDiscordInfo()
		refreshDiscordTitle()
	end

	if HAS_DISCORD then
		task.spawn(fetchDiscord)
	end

	-- Stacks whichever cards are enabled (Discord, Keyless, Website, Information, in
	-- that order) inside the scroll frame. Expanding a card (Discord / Information)
	-- pushes the cards below it down and moves the whole list up, hiding the
	-- Executor / Status rows. Anything that doesn't fit becomes scrollable.
	local CARD_GAP = 8
	local cardOrder = {}
	if SHOW_DISCORD_CARD then
		table.insert(cardOrder, discord)
	end
	if SHOW_KEYLESS_CARD then
		table.insert(cardOrder, keylessCard)
	end
	if SHOW_WEBSITE_CARD then
		table.insert(cardOrder, website)
	end
	if SHOW_INFO_CARD then
		table.insert(cardOrder, infoCard)
	end

	local function cardHeight(card)
		if card == discord and discordOpen then
			return 82
		end
		if card == infoCard and infoOpen then
			return INFO_OPEN_H
		end
		return 40
	end

	local layoutToken = 0

	-- focusCard: scrolled into view when the layout changes (used when a card expands)
	local function layoutCards(instant, focusCard)
		local Quint = Enum.EasingStyle.Quint
		local open = anyCardOpen()
		local divider = open and 106 or 148
		local top = open and 114 or 158

		local y = CARD_PAD
		local focusTop, focusBottom
		for _, card in ipairs(cardOrder) do
			local h = cardHeight(card)
			if card == focusCard then
				focusTop, focusBottom = y - CARD_PAD, y + h + CARD_PAD
			end
			if instant then
				card.Position = UDim2.new(0, CARD_PAD, 0, y)
				card.Size = UDim2.new(0, 147, 0, h)
			else
				tween(card, 0.55, {
					Position = UDim2.new(0, CARD_PAD, 0, y),
					Size = UDim2.new(0, 147, 0, h),
				}, Quint)
			end
			y = y + h + CARD_GAP
		end

		local canvasH = math.max(y - CARD_GAP + CARD_PAD, 0)
		local viewH = CARD_VIEW_BOTTOM - top + CARD_PAD
		local maxPos = math.max(canvasH - viewH, 0)
		local pos = cardScroll.CanvasPosition.Y
		local targetPos = math.clamp(pos, 0, maxPos)
		if focusTop then
			if focusBottom > targetPos + viewH then
				targetPos = focusBottom - viewH
			end
			if focusTop < targetPos then
				targetPos = focusTop
			end
			targetPos = math.clamp(targetPos, 0, maxPos)
		end

		local scrollPos = UDim2.new(0, 20 - CARD_PAD, 0, top - CARD_PAD)
		local scrollSize = UDim2.new(0, 147 + CARD_PAD + 5, 0, viewH)
		local canvasSize = UDim2.new(0, 0, 0, canvasH)

		layoutToken += 1
		local token = layoutToken

		if instant then
			rightDivider.Position = UDim2.new(0, 20, 0, divider)
			cardScroll.Position = scrollPos
			cardScroll.Size = scrollSize
			cardScroll.CanvasSize = canvasSize
			cardScroll.CanvasPosition = Vector2.new(0, targetPos)
			return
		end

		tween(rightDivider, 0.55, { Position = UDim2.new(0, 20, 0, divider) }, Quint)

		-- Grow the canvas right away (so the scroll target is reachable); shrink it only
		-- once the cards finished moving (so the position doesn't get clamped mid-tween).
		if canvasH >= cardScroll.CanvasSize.Y.Offset then
			cardScroll.CanvasSize = canvasSize
		else
			task.delay(0.58, function()
				if token == layoutToken then
					cardScroll.CanvasSize = canvasSize
				end
			end)
		end
		tween(cardScroll, 0.55, {
			Position = scrollPos,
			Size = scrollSize,
			CanvasPosition = Vector2.new(0, targetPos),
		}, Quint)
	end
	layoutCards(true)

	-- Dragging the card list with the mouse (the wheel and touch scroll natively).
	-- A drag never counts as a click on the card under the cursor.
	local suppressClick = false
	do
		local dragging, dragStartY, dragStartCanvas = false, 0, 0
		local function onPress(input)
			if input.UserInputType ~= Enum.UserInputType.MouseButton1 or dragging or not state.ready then
				return
			end
			if cardScroll.CanvasSize.Y.Offset <= cardScroll.AbsoluteSize.Y then
				return
			end
			dragging = true
			dragStartY = input.Position.Y
			dragStartCanvas = cardScroll.CanvasPosition.Y
		end
		cardScroll.InputBegan:Connect(onPress)
		for _, card in ipairs(cardOrder) do
			card.InputBegan:Connect(onPress)
		end
		local dragMove = UserInputService.InputChanged:Connect(function(input)
			if not dragging or input.UserInputType ~= Enum.UserInputType.MouseMovement then
				return
			end
			local delta = input.Position.Y - dragStartY
			if not suppressClick and math.abs(delta) < 5 then
				return
			end
			suppressClick = true
			local maxPos = math.max(cardScroll.CanvasSize.Y.Offset - cardScroll.AbsoluteSize.Y, 0)
			cardScroll.CanvasPosition = Vector2.new(0, math.clamp(dragStartCanvas - delta, 0, maxPos))
		end)
		local dragEnd = UserInputService.InputEnded:Connect(function(input)
			if input.UserInputType ~= Enum.UserInputType.MouseButton1 or not dragging then
				return
			end
			dragging = false
			task.delay(0.1, function()
				suppressClick = false
			end)
		end)
		root.Destroying:Connect(function()
			dragMove:Disconnect()
			dragEnd:Disconnect()
		end)
	end

	local discordToken = 0

	local function setDiscord(open)
		discordOpen = open
		refreshDiscordTitle()
		discordToken += 1
		local token = discordToken
		local Quint = Enum.EasingStyle.Quint

		layoutCards(false, open and discord or nil)

		local textX = open and 40 or 36
		tween(discordTitle, 0.4, { Position = UDim2.new(0, textX, 0, 6) }, Quint)
		tween(discordSub, 0.4, {
			Position = UDim2.new(0, textX, 0, 21),
			Size = UDim2.new(0, open and 102 or 106, 0, 13),
		}, Quint)

		fade(rowsItems, anyCardOpen() and 0 or 1, 0.25)
		fade(discordIconItems, open and 0 or 1, 0.2)

		if open then
			discordExtra.Visible = true
			fade(extraItems, 0)
			task.delay(0.15, function()
				if token == discordToken then
					fade(extraItems, 1, 0.3)
				end
			end)
			if not discordInfo.fetching and (not discordInfo.ok or os.clock() - discordInfo.last > 60) then
				task.spawn(fetchDiscord)
			end
		else
			fade(extraItems, 0, 0.15)
			tween(discordSub, 0.15, { TextColor3 = C.muted })
			task.delay(0.17, function()
				if token == discordToken then
					discordExtra.Visible = false
				end
			end)
		end
	end

	-- Same end state as setDiscord(true), without animation (content is still hidden at launch)
	if DISCORD_STARTS_OPEN then
		discordOpen = true
		discordToken += 1
		layoutCards(true)
		discordTitle.Position = UDim2.new(0, 40, 0, 6)
		discordSub.Position = UDim2.new(0, 40, 0, 21)
		discordSub.Size = UDim2.new(0, 102, 0, 13)
		fade(rowsItems, 0)
		fade(discordIconItems, 0)
		discordExtra.Visible = true
	end

	discord.MouseButton1Click:Connect(function()
		if not state.ready or state.closing or suppressClick then
			return
		end
		if not HAS_DISCORD then
			notify("Not configured", "No Discord link has been set.", "warn", "discord")
			return
		end
		setDiscord(not discordOpen)
	end)

	linkHit.MouseButton1Click:Connect(function()
		if suppressClick then
			return
		end
		copyLink(LINKS.discord, "Discord invite", "discord")
	end)
	linkHit.MouseEnter:Connect(function()
		if discordOpen then
			tween(discordSub, 0.15, { TextColor3 = C.accent })
		end
	end)
	linkHit.MouseLeave:Connect(function()
		tween(discordSub, 0.15, { TextColor3 = C.muted })
	end)
	website.MouseButton1Click:Connect(function()
		if not state.ready or state.closing or suppressClick then
			return
		end
		if not HAS_WEBSITE then
			notify("Not configured", "No website link has been set.", "warn", "link")
			return
		end
		copyLink(LINKS.website, "Website link", "link")
	end)

	local function refreshInfo()
		infoUI.valid.Text = formatNumber(STATS.valid)
		infoUI.expired.Text = formatNumber(STATS.expired)
		infoUI.lastUsed.Text = formatAgo(STATS.last)
	end
	refreshInfo()

	do
		local function setLabelText(label, str)
			if label.Text == str then
				return
			end
			if not state.ready then
				label.Text = str
				return
			end
			tween(label, 0.12, { TextTransparency = 1 })
			task.delay(0.12, function()
				if state.closing then
					return
				end
				label.Text = str
				tween(label, 0.15, { TextTransparency = 0 })
			end)
		end

		local infoToken = 0

		local function setInfo(open)
			infoOpen = open
			infoToken += 1
			local token = infoToken
			local Quint = Enum.EasingStyle.Quint

			if open then
				refreshInfo()
			end
			setLabelText(infoSub, open and "Key history" or "Tap to view")

			layoutCards(false, open and infoCard or nil)

			local textX = open and 40 or 36
			tween(infoTitle, 0.4, { Position = UDim2.new(0, textX, 0, 6) }, Quint)
			tween(infoSub, 0.4, {
				Position = UDim2.new(0, textX, 0, 21),
				Size = UDim2.new(0, open and 102 or 106, 0, 13),
			}, Quint)

			fade(rowsItems, anyCardOpen() and 0 or 1, 0.25)
			fade(infoUI.iconItems, open and 0 or 1, 0.2)

			if open then
				infoUI.extra.Visible = true
				fade(infoUI.extraItems, 0)
				task.delay(0.15, function()
					if token == infoToken then
						fade(infoUI.extraItems, 1, 0.3)
					end
				end)
			else
				fade(infoUI.extraItems, 0, 0.15)
				task.delay(0.17, function()
					if token == infoToken then
						infoUI.extra.Visible = false
					end
				end)
			end
		end

		infoCard.MouseButton1Click:Connect(function()
			if not state.ready or state.closing or suppressClick then
				return
			end
			setInfo(not infoOpen)
		end)
	end

	local checkingKey = false

	-- While a card is expanded the Executor/Status rows stay hidden, and the small
	-- icon of the expanded card is replaced by its bigger one
	local fadeContent
	do
		local rowsHidden, discordIconHidden, infoIconHidden = {}, {}, {}
		for _, it in ipairs(rowsItems) do
			rowsHidden[it[1]] = true
		end
		for _, it in ipairs(discordIconItems) do
			discordIconHidden[it[1]] = true
		end
		for _, it in ipairs(infoUI.iconItems) do
			infoIconHidden[it[1]] = true
		end

		function fadeContent(alpha, time)
			if anyCardOpen() and alpha > 0 then
				local filtered = {}
				for _, it in ipairs(contentItems) do
					local inst = it[1]
					local hide = rowsHidden[inst] or (discordOpen and discordIconHidden[inst]) or (infoOpen and infoIconHidden[inst])
					if not hide then
						filtered[#filtered + 1] = it
					end
				end
				fade(filtered, alpha, time)
			else
				fade(contentItems, alpha, time)
			end
		end
	end

	local function resetCheckScreen()
		ringScale.Scale = 0.6
		for _, b in ipairs({ checkBar1, checkBar2 }) do
			b.frame.Visible = false
			b.frame.Size = UDim2.new(0, 0, 0, 3)
		end
		checkText.TextTransparency = 1
		checkText.Position = UDim2.new(0, 0, 0, 162)
		fade(ringItems, 0)
	end

	local function drawBar(bar, time)
		bar.frame.Size = UDim2.new(0, 0, 0, 3)
		bar.frame.Position = UDim2.new(0.5, bar.a.X, 0.5, bar.a.Y)
		bar.frame.Visible = true
		local mid = (bar.a + bar.b) / 2
		tween(bar.frame, time, {
			Size = UDim2.new(0, bar.len, 0, 3),
			Position = UDim2.new(0.5, mid.X, 0.5, mid.Y),
		})
	end

	local function confetti(count, withPulse)
		local colors = C.confetti
		for i = 1, count do
			local angle = (i / count) * math.pi * 2 + math.random() * 0.3
			local dist = 70 + math.random() * 45
			local piece = make("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0.5, 0, 0.5, -12),
				Size = UDim2.new(0, math.random(4, 7), 0, math.random(3, 5)),
				BackgroundColor3 = colors[math.random(#colors)],
				BorderSizePixel = 0,
				Rotation = math.random(0, 360),
				ZIndex = 3,
			}, fxLayer)
			make("UICorner", { CornerRadius = UDim.new(0, 2) }, piece)

			local t = 0.55 + math.random() * 0.3
			tween(piece, t, {
				Position = UDim2.new(0.5, math.cos(angle) * dist, 0.5, -12 + math.sin(angle) * dist * 0.85 + 14),
				Rotation = piece.Rotation + math.random(-260, 260),
			}, Enum.EasingStyle.Quint)
			task.delay(t * 0.6, function()
				tween(piece, t * 0.8, { BackgroundTransparency = 1 })
			end)
			task.delay(t * 1.5 + 0.2, function()
				piece:Destroy()
			end)
		end

		if withPulse then
			local pulse, pulseStroke = ring(fxLayer, 56, 2, C.accent, 0.2)
			pulse.Position = UDim2.new(0.5, 0, 0.5, -12)
			tween(pulse, 0.7, { Size = UDim2.new(0, 150, 0, 150) }, Enum.EasingStyle.Quint)
			tween(pulseStroke, 0.7, { Transparency = 1 })
			task.delay(0.8, function()
				pulse:Destroy()
			end)
		end
	end

	local function runKeyCheck(key, isSavedKey)
		checkingKey = true
		state.ready = false
		notifs.dismissAll()

		local result
		task.spawn(function()
			if KEYLESS then
				result = { ok = true, valid = true }
				return
			end
			local ok, valid, reason = pcall(validateKey, key)
			result = { ok = ok, valid = valid, reason = reason }
		end)

		fadeContent(0, 0.25)
		task.wait(0.25)
		content.Visible = false
		spinnerHolder.Position = UDim2.new(0.5, 0, 0.5, 0)
		spin:Play()
		fade(spinnerItems, 1, 0.25)

		local minCheckTime = isSavedKey and SAVED_CHECK_TIME or CHECK_TIME
		local t0 = os.clock()
		repeat
			task.wait()
		until (result and os.clock() - t0 >= minCheckTime) or os.clock() - t0 > 15

		if not (result and result.ok and result.valid) then
			fade(spinnerItems, 0, 0.25)
			task.wait(0.25)
			spin:Cancel()
			content.Visible = true
			fadeContent(1, 0.35)
			if result and result.ok then
				-- The check completed and said "invalid": a saved key that fails is stale
				-- (expired / revoked), so forget it instead of retrying it on every launch.
				-- Network errors land in the else-branch below and never delete the key.
				if isSavedKey then
					if delfile and safeIsFile(KEY_FILE) then
						pcall(delfile, KEY_FILE)
					end
					keyBox.Text = ""
				end

				local attempts = ctx.attempts
				attempts.fails += 1
				if attempts.fails >= MAX_FAILED_ATTEMPTS then
					attempts.fails = 0
					attempts.lockedUntil = os.clock() + LOCKOUT_TIME
				end

				local detail = result.reason and tostring(result.reason) or "That key isn't valid. Get a new one."
				if detail:lower():find("expir") then
					STATS.expired += 1
					saveStats()
					refreshInfo()
				end
				notify("Invalid key", detail, "error")
			else
				local detail = result and result.valid and tostring(result.valid) or "Couldn't check your key. Try again."
				notify("Something went wrong", detail, "error")
			end
			task.wait(0.35)
			state.ready = true
			checkingKey = false
			return
		end

		ctx.attempts.fails = 0

		if KEYLESS then
			statusValue.Text = "Keyless"
			setRole(statusValue, "TextColor3", "accent")
			checkText.Text = "Keyless Access!"
		else
			statusValue.Text = "Key valid"
			setRole(statusValue, "TextColor3", "success")
			checkText.Text = isSavedKey and "Saved Key Found!" or "Correct Key!"

			if KEY_SAVE then
				safeWriteFile(KEY_FILE, key)
			end

			STATS.valid += 1
			STATS.last = os.time()
			saveStats()
		end

		fade(spinnerItems, 0, 0.25)
		task.wait(0.25)
		spin:Cancel()
		resetCheckScreen()
		checkScreen.Visible = true
		fade(ringItems, 1, 0.25)
		tween(ringScale, 0.45, { Scale = 1 }, Enum.EasingStyle.Back)
		task.wait(isSavedKey and 0.15 or 0.4)

		drawBar(checkBar1, 0.14)
		task.wait(0.14)
		drawBar(checkBar2, 0.22)
		task.wait(0.22)

		if isSavedKey then
			confetti(10, false)
		else
			confetti(22, true)
			task.delay(0.3, function()
				confetti(12, false)
			end)
		end

		task.wait(isSavedKey and 0.2 or 1)
		tween(checkText, 0.3, { TextTransparency = 0, Position = UDim2.new(0, 0, 0, 156) }, Enum.EasingStyle.Quint)
		task.wait(isSavedKey and 0.35 or 1)

		snapLocked = true
		fade(ringItems, 0, 0.2)
		tween(checkText, 0.2, { TextTransparency = 1 })
		task.wait(0.2)
		checkScreen.Visible = false
		local morphSpec = buildMorph(notifs.styleKey())
		morph.Visible = true
		morphSpec.spin:Play()
		Blur.acquire()

		local vp = root.AbsoluteSize
		local targetX, targetY
		if morphSpec.top then
			targetX = vp.X / 2
			targetY = 12 + morphSpec.h / 2
		else
			targetX = vp.X - 16 - morphSpec.w / 2
			targetY = vp.Y - 16 - morphSpec.h / 2
		end
		tween(main, 0.7, {
			Size = UDim2.new(0, morphSpec.w, 0, morphSpec.h),
			Position = UDim2.new(0, targetX, 0, targetY),
		}, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut)
		tween(canvas, 0.7, { BackgroundColor3 = morphSpec.bg, BackgroundTransparency = morphSpec.bgTransparency })
		tween(canvasCorner, 0.7, { CornerRadius = UDim.new(0, morphSpec.radius) })
		tween(decorGroup, 0.4, { GroupTransparency = 1 })
		tween(shadow, 0.5, { ImageTransparency = 1 })
		tween(borderStroke, 0.5, { Transparency = morphSpec.borderTransparency, Color = morphSpec.border })
		task.delay(0.35, function()
			fade(morphSpec.items, 1, 0.3)
		end)
		task.wait(0.75)

		task.wait(isSavedKey and 0.2 or 1)

		local runError
		task.spawn(function()
			local callback = cfg.Callback
			if type(callback) == "string" and callback ~= "" then
				if not loadstring then
					runError = "loadstring is not available"
					return
				end
				local fn, compileError = loadstring(callback)
				if not fn then
					runError = compileError
					return
				end
				callback = fn
			end
			if type(callback) == "function" then
				local ok, err = pcall(callback, key)
				if not ok then
					runError = err
				end
			end
		end)
		task.wait(0.3)

		morphSpec.spin:Cancel()
		Blur.release()
		fade(morphSpec.items, 0, 0.25)
		tween(canvas, 0.3, { BackgroundTransparency = 1 })
		tween(borderStroke, 0.3, { Transparency = 1 })
		task.wait(0.35)

		if runError then
			notify("Script error", tostring(runError):sub(1, 80), "error", nil, 5)
			task.wait(5.5)
		end
		root:Destroy()
	end

	-- Submit (button click or Enter in the key box). Kept on ctx instead of a new local:
	-- UI.new is close to Lua's limit of 200 locals.
	ctx.submit = function()
		if not state.ready or state.closing or checkingKey then
			return
		end

		if KEYLESS then
			runKeyCheck("") -- the Callback receives an empty key in keyless mode
			return
		end

		local locked = ctx.attempts.lockedUntil - os.clock()
		if locked > 0 then
			notify("Slow down", ("Too many wrong keys. Try again in %ds."):format(math.ceil(locked)), "warn", "key")
			return
		end

		local key = keyBox.Text:match("^%s*(.-)%s*$")
		if key == "" then
			notify("Empty key", "Paste your key in the box first.", "warn", "key")
			return
		end

		runKeyCheck(key)
	end

	submit.MouseButton1Click:Connect(ctx.submit)
	keyBox.FocusLost:Connect(function(enterPressed)
		if enterPressed then
			ctx.submit()
		end
	end)

	-- Close the UI (the X closes directly, no confirmation popup)
	closeGui = function()
		if state.closing then
			return
		end
		state.closing = true
		state.ready = false
		notifs.dismissAll()

		tintTo(closeIcon, C.muted)
		tween(closeBtn, 0.15, { BackgroundTransparency = 1 })

		if not SHOW_INTRO then
			-- No intro: plain fade-out
			fadeContent(0, 0.3)
			ctx.pages.fadeOut(0.3)
			tween(canvas, 0.35, { BackgroundTransparency = 1 })
			tween(decorGroup, 0.35, { GroupTransparency = 1 })
			tween(borderStroke, 0.35, { Transparency = 1 })
			tween(shadow, 0.35, { ImageTransparency = 1 })
			task.wait(0.4)
			root:Destroy()
			return
		end

		fadeContent(0, 0.2)
		ctx.pages.fadeOut(0.2)

		task.wait(0.2)
		content.Visible = false

		introLogo.Position = UDim2.new(0.5, 0, 0.5, 0)
		tween(introLogo, 0.4, { ImageTransparency = 0 })
		tween(borderStroke, 0.5, { Transparency = 0.55 })
		tween(main, 0.65, { Size = UDim2.new(0, INTRO_SIZE, 0, INTRO_SIZE) }, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut)
		task.wait(0.7)

		tween(canvas, 0.35, { BackgroundTransparency = 1 })
		tween(decorGroup, 0.35, { GroupTransparency = 1 })
		tween(introLogo, 0.35, { ImageTransparency = 1 })
		tween(borderStroke, 0.35, { Transparency = 1 })
		tween(shadow, 0.35, { ImageTransparency = 1 })
		task.wait(0.4)
		root:Destroy()
	end

	closeBtn.MouseButton1Click:Connect(function()
		if not state.ready or state.closing then
			return
		end
		task.spawn(closeGui)
	end)

	-- Hovers
	closeBtn.MouseEnter:Connect(function()
		if not state.ready or state.closing then
			return
		end
		tween(closeBtn, 0.15, { BackgroundTransparency = 0 })
		tintTo(closeIcon, C.text)
	end)
	closeBtn.MouseLeave:Connect(function()
		if not state.ready or state.closing then
			return
		end
		tween(closeBtn, 0.15, { BackgroundTransparency = 1 })
		tintTo(closeIcon, C.muted)
	end)
	moonBtn.MouseEnter:Connect(function()
		if not state.ready or state.closing then
			return
		end
		tween(moonBtn, 0.15, { BackgroundTransparency = 0 })
		tintTo(moonIcon, C.text)
	end)
	moonBtn.MouseLeave:Connect(function()
		tween(moonBtn, 0.15, { BackgroundTransparency = 1 })
		tintTo(moonIcon, C.muted)
	end)

	local THEME_ANIM_TIME = 1.6
	local switchingTheme = false

	local function switchTheme()
		if not state.ready or state.closing or checkingKey or switchingTheme then
			return
		end
		switchingTheme = true
		state.ready = false
		notifs.dismissAll()

		tintTo(moonIcon, C.muted)
		tween(moonBtn, 0.15, { BackgroundTransparency = 1 })
		fadeContent(0, 0.25)
		task.wait(0.25)
		content.Visible = false
		spinnerHolder.Position = UDim2.new(0.5, 0, 0.5, 0)
		spin:Play()
		fade(spinnerItems, 1, 0.25)
		task.wait(0.4)

		themeIndex = themeIndex % #THEME_ORDER + 1
		local name = THEME_ORDER[themeIndex]
		applyTheme(name, THEME_ANIM_TIME)
		task.wait(THEME_ANIM_TIME + 0.3)

		fade(spinnerItems, 0, 0.25)
		task.wait(0.25)
		spin:Cancel()
		content.Visible = true
		fadeContent(1, 0.35)
		notify("Theme: " .. name, "Theme applied.", "info", "moon")
		task.wait(0.35)

		state.ready = true
		switchingTheme = false
	end

	moonBtn.MouseButton1Click:Connect(function()
		task.spawn(switchTheme)
	end)

	if not mountGui(root) then
		root:Destroy()
		error("[" .. HUB_NAME .. "] couldn't find a place to mount the UI (gethui / CoreGui / PlayerGui all failed)")
	end

	local function snap()
		if snapLocked then
			return
		end
		local size = root.AbsoluteSize
		main.Position = UDim2.new(0, math.floor(size.X / 2), 0, math.floor(size.Y / 2))
	end
	snap()
	root:GetPropertyChangedSignal("AbsoluteSize"):Connect(snap)

	task.spawn(function()
		if SHOW_INTRO then
			main.Size = UDim2.new(0, INTRO_SIZE - 20, 0, INTRO_SIZE - 20)
			tween(main, 0.6, { Size = UDim2.new(0, INTRO_SIZE, 0, INTRO_SIZE) }, Enum.EasingStyle.Quint)
			tween(canvas, 0.5, { BackgroundTransparency = 0 })
			tween(decorGroup, 0.5, { GroupTransparency = 0 })
			tween(introLogo, 0.5, { ImageTransparency = 0 })
			if SHOW_SQUARE_CONTORN then
				tween(borderStroke, 0.5, { Transparency = 0.55 })
			end
			tween(shadow, 0.5, { ImageTransparency = 0.6 })
			task.wait(SQUARE_TIME)

			tween(borderStroke, 0.7, { Transparency = 1 })
			tween(main, 0.85, { Size = UDim2.new(0, FINAL_W, 0, FINAL_H) }, Enum.EasingStyle.Quint)
			tween(introLogo, 0.7, { Position = UDim2.new(0.5, 0, 0.5, -20) }, Enum.EasingStyle.Quint)
			task.wait(0.35)
			spin:Play()
			fade(spinnerItems, 1, 0.4)

			task.wait(LOADING_TIME)

			fade(spinnerItems, 0, 0.3)
			tween(introLogo, 0.3, { ImageTransparency = 1 })
			task.wait(0.2)
			spin:Cancel()
		else
			-- No intro animation: sit at final size, invisible, for LoadingTime (still
			-- needed to detect the game/executor and let icons finish preloading),
			-- then simply fade the whole window in.
			main.Size = UDim2.new(0, FINAL_W, 0, FINAL_H)
			task.wait(LOADING_TIME)

			tween(canvas, 0.5, { BackgroundTransparency = 0 })
			tween(decorGroup, 0.5, { GroupTransparency = 0 })
			tween(shadow, 0.5, { ImageTransparency = 0.6 })
			task.wait(0.25)
		end

		-- Make sure every icon/image finished preloading before the Key System
		-- content itself is loaded and shown.
		while not iconsPreloaded do
			task.wait()
		end

		content.Visible = true
		fadeContent(1, 0.45)
		task.wait(0.3)
		state.ready = true

		if KEYLESS then
			if KL.autoconfirm and not checkingKey then
				task.wait(0.15)
				runKeyCheck("") -- the Callback receives an empty key in keyless mode
			end
		elseif SAVED_KEY and not checkingKey then
			keyBox.Text = SAVED_KEY
			task.wait(0.15)
			runKeyCheck(SAVED_KEY, true)
		end
	end)

	-- KeySystem.new(...) returns this object: :SetGetkeyTitle / :SetGetkeyIcon, and everything else
	-- (Destroy, Enabled, Parent, ...) is forwarded to the ScreenGui.
	local api = {}
	function api:SetGetkeyTitle(title)
		UI.SetGetkeyTitle(title)
		return self
	end
	function api:SetGetkeyIcon(icon)
		UI.SetGetkeyIcon(icon)
		return self
	end
	function api:SetNotifStyle(style)
		UI.SetNotifStyle(style)
		return self
	end
	api.NotifStyle = api.SetNotifStyle
	function api:SetTabsStyle(style)
		UI.SetTabsStyle(style)
		return self
	end
	api.TabsStyle = api.SetTabsStyle
	function api:GetMethod(entry)
		UI.GetMethod(entry)
		return self
	end
	function api:SetUIFont(font)
		UI.SetUIFont(font)
		return self
	end
	function api:SetTitleFont(font)
		UI.SetTitleFont(font)
		return self
	end
	-- OphynWindow:Tab({ Title = "...", Icon = "..." }) -> Tab (same as OphynWindow({ ... }))
	function api:Tab(props)
		return ctx.pages.createTab(props)
	end
	api.Gui = root

	return setmetatable(api, {
		__call = function(_, props)
			return ctx.pages.createTab(props)
		end,
		__index = function(_, key)
			local value = root[key]
			if type(value) == "function" then
				return function(_, ...)
					return value(root, ...)
				end
			end
			return value
		end,
		__newindex = function(_, key, value)
			root[key] = value
		end,
	})
end

return UI
end

local KeySystem = {}

function KeySystem.new(options)
	return import("components/window/ui").new(options)
end

-- Works as KeySystem:SetGetkeyTitle("...") or KeySystem.SetGetkeyTitle("...")
local function firstArg(a, b)
	if a == KeySystem then
		return b
	end
	return a
end

function KeySystem.SetGetkeyTitle(a, b)
	import("components/window/ui").SetGetkeyTitle(firstArg(a, b))
	return KeySystem
end

function KeySystem.SetGetkeyIcon(a, b)
	import("components/window/ui").SetGetkeyIcon(firstArg(a, b))
	return KeySystem
end

-- Works as KeySystem:SetNotifStyle("3") / KeySystem:NotifStyle("3")
function KeySystem.SetNotifStyle(a, b)
	import("components/window/ui").SetNotifStyle(firstArg(a, b))
	return KeySystem
end

KeySystem.NotifStyle = KeySystem.SetNotifStyle

-- Works as KeySystem:SetTabsStyle("2") / KeySystem.SetTabsStyle("2") ("1": Tabs on the left,
-- "2": Tabs in a row under the topbar), before or after KeySystem.new(...).
function KeySystem.SetTabsStyle(a, b)
	import("components/window/ui").SetTabsStyle(firstArg(a, b))
	return KeySystem
end

KeySystem.TabsStyle = KeySystem.SetTabsStyle

-- Works as KeySystem:GetMethod({...}) / KeySystem.GetMethod({...}), same as the
-- other Set* helpers above: usable standalone, before KeySystem.new(...) exists.
function KeySystem.GetMethod(a, b)
	return import("components/window/ui").GetMethod(firstArg(a, b))
end

-- Works as KeySystem:SetUIFont("...") / KeySystem.SetUIFont("...")
function KeySystem.SetUIFont(a, b)
	import("components/window/ui").SetUIFont(firstArg(a, b))
	return KeySystem
end

-- Works as KeySystem:SetTitleFont("...") / KeySystem.SetTitleFont("...")
function KeySystem.SetTitleFont(a, b)
	import("components/window/ui").SetTitleFont(firstArg(a, b))
	return KeySystem
end

KeySystem.Jnkie = import("utilities/jnkie")

return KeySystem
end

function a.lexs()
local HttpService=game:GetService"HttpService"
local Players=game:GetService"Players"
local M={}

local function httpRequest(o)
local fn=(syn and syn.request)or(http and http.request)or http_request or request or(fluxus and fluxus.request)
if not fn then return nil,"your executor has no HTTP request function"end
local ok,res=pcall(fn,o)
if not ok then return nil,tostring(res)end
return res
end

local function getHwid()
local ok,id=pcall(function()
if gethwid then return gethwid()end
return game:GetService"RbxAnalyticsService":GetClientId()
end)
if ok and id and tostring(id)~=""then return tostring(id)end
return nil
end

function M.new(cfg)
local api=tostring(cfg.API or cfg.Url or""):gsub("/+$","")
local file=cfg.SaveFile or"LexsHub/key.txt"
local dir=file:match"^(.*)[/\\][^/\\]+$"
local self={}

function self.fromLoader()
local key=(getgenv and getgenv().script_key)or _G.script_key or script_key
if type(key)=="string"and key~=""then return key end
return nil
end

function self.readSaved()
if isfile and readfile and isfile(file)then
local ok,data=pcall(readfile,file)
if ok and data then
local key=tostring(data):gsub("%s+","")
if key~=""then return key end
end
end
return nil
end

function self.save(key)
if not writefile then return end
pcall(function()
if dir and makefolder and isfolder and not isfolder(dir)then makefolder(dir)end
writefile(file,key)
end)
end

function self.forget()
if delfile and isfile and isfile(file)then pcall(delfile,file)end
end

local function pick(t,...)
for _,k in ipairs{...}do
local v=t[k]
if v~=nil and v~=""then return v end
end
return nil
end

local function toTime(v)
if type(v)=="number"then
if v<=0 then return nil,true end
if v>1e12 then v=v/1000 end
return v
end
if type(v)=="string"then
local l=v:lower()
if l=="lifetime"or l=="never"or l=="permanent"or l=="forever"then return nil,true end
local n=tonumber(v)
if n then return toTime(n)end
local y,mo,d,h,mi,s=v:match"(%d+)-(%d+)-(%d+)[T ]?(%d*):?(%d*):?(%d*)"
if y then
local ok,t=pcall(os.time,{year=tonumber(y),month=tonumber(mo),day=tonumber(d),hour=tonumber(h)or 0,min=tonumber(mi)or 0,sec=tonumber(s)or 0})
if ok then return t end
end
end
return nil
end

function self.info(body)
body=type(body)=="table"and body or{}
local nested=type(body.user)=="table"and body.user or type(body.discord)=="table"and body.discord or{}
local info={Raw=body}
local raw=pick(body,"tier","plan","role","type","rank","status_type")
info.Tier="Premium"
local ex=pick(body,"expires","expiresAt","expires_at","expiry","expiration","expireAt","expire_at","expiredAt","expired_at","endsAt","ends_at","validUntil","valid_until")
if ex~=nil then
local t,life=toTime(ex)
info.Expires=t
info.Lifetime=life==true
end
if body.lifetime==true then info.Lifetime=true end
info.Name=pick(body,"discord_name","discordName","discord_username","discordUsername","display_name","displayName","username","name")
or pick(nested,"global_name","display_name","username","name")
local av=pick(body,"avatar_url","avatarUrl","discord_avatar","discordAvatar","avatar","pfp")or pick(nested,"avatar_url","avatar")
local id=pick(body,"discord_id","discordId","user_id","userId")or pick(nested,"id")
if type(av)=="string"and not av:find"^http"and id then
av="https://cdn.discordapp.com/avatars/"..tostring(id).."/"..av..".png?size=128"
end
info.Avatar=av
info.Id=id
info.Tag=pick(body,"discord_tag","discordTag")
info.Banner=pick(body,"banner_url","bannerUrl","banner")
if type(info.Banner)=="string"and not info.Banner:find"^http"then info.Banner=nil end
local ac=tonumber(body.accent or body.accent_color)
if ac then info.Accent=Color3.fromRGB(ac//65536%256,ac//256%256,ac%256)end
if type(body.avatar_sheet)=="string"then
info.Sheet={
Url=body.avatar_sheet,
Frames=tonumber(body.avatar_frames)or 1,
Cols=tonumber(body.avatar_cols)or 4,
Ms=tonumber(body.avatar_ms)or 80,
}
end
if type(body.banner_sheet)=="string"then
info.BSheet={
Url=body.banner_sheet,
Frames=tonumber(body.banner_frames)or 1,
Cols=tonumber(body.banner_cols)or 3,
W=tonumber(body.banner_w)or 240,
H=tonumber(body.banner_h)or 96,
Ms=tonumber(body.banner_ms)or 80,
}
end
local rl=body.roles
if type(rl)=="table"then
info.Roles={}
for _,r in ipairs(rl)do
if type(r)=="string"then
table.insert(info.Roles,{Name=r})
elseif type(r)=="table"and type(r.name or r.Name)=="string"then
local c
local hx=r.color or r.Color
if type(hx)=="string"then
local ok,v=pcall(Color3.fromHex,hx)
if ok then c=v end
end
table.insert(info.Roles,{Name=r.name or r.Name,Color=c})
end
end
end
if type(cfg.Tier)=="function"then
pcall(function()local r=cfg.Tier(body)if r then info.Tier=r end end)
end
if type(cfg.Profile)=="function"then
pcall(function()
local p=cfg.Profile(body)
if type(p)=="table"then
info.Name=p.Name or info.Name
info.Avatar=p.Avatar or info.Avatar
end
end)
end
return info
end

function self.when(info)
if info.Lifetime then return"Lifetime"end
if info.Expires then
local left=info.Expires-os.time()
local d=os.date("%d %b %Y",info.Expires)
if left<=0 then return"Expired "..d end
local days=math.floor(left/86400)
if days>=1 then return d.." ("..days.."d left)"end
return d.." ("..math.max(1,math.floor(left/3600)).."h left)"
end
return"Unknown"
end

function self.check(key)
if api==""then return false,"Lexs.API is not set"end
if type(key)~="string"or key==""then return false,"no key given"end
local hwid=getHwid()
if not hwid then return false,"could not read your HWID"end
local res,err=httpRequest({
Url=api.."/redeem",
Method="POST",
Headers={["Content-Type"]="application/json"},
Body=HttpService:JSONEncode({
key=key,
hwid=hwid,
gameId=game.GameId,
placeId=game.PlaceId,
username=Players.LocalPlayer and Players.LocalPlayer.Name or"unknown",
}),
})
if not res then return false,err end
local decoded,body=pcall(function()return HttpService:JSONDecode(res.Body)end)
if not decoded or type(body)~="table"then
return false,"unexpected answer from the key server (HTTP "..tostring(res.StatusCode)..")"
end
if body.status=="premium"then
return true,body.message or"ok",body
elseif body.status=="kick"then
return false,"HWID limit reached. Press Reset HWID in the Discord panel, then run the script again.",body
end
return false,body.message or"invalid key",body
end

return self
end

return M
end

function a.gx()
local M={}
local mem={}

function M.Get(url,folder)
if type(url)~="string"or url==""then return nil end
if url:find"^rbx"then return url end
if mem[url]~=nil then return mem[url]or nil end
if not(writefile and getcustomasset and isfile)then return nil end
local dir="GaleUI/"..tostring(folder or"Cache")
local tag=url:gsub("%W","")
local path=dir.."/img_"..#url.."_"..tag:sub(-28)..".png"
pcall(function()
if makefolder and isfolder then
if not isfolder("GaleUI")then makefolder("GaleUI")end
if not isfolder(dir)then makefolder(dir)end
end
if not isfile(path)then
local data
local okg,r=pcall(function()return game:HttpGet(url)end)
if okg and type(r)=="string"and#r>0 then data=r end
if not data then
local req=(syn and syn.request)or(http and http.request)or http_request or request
if req then
local okr,res=pcall(req,{Url=url,Method="GET"})
if okr and type(res)=="table"and res.Body and#res.Body>0 then data=res.Body end
end
end
if not data then return end
writefile(path,data)
end
mem[url]=getcustomasset(path)
end)
if mem[url]==nil then mem[url]=false end
return mem[url]or nil
end

return M
end

function a.acc()
local ok,t=pcall(function()return a.load'd'.Theme end)
local p=ok and t and t.Primary
if typeof(p)=="Color3"then return p end
return Color3.fromHex"#4aa8bc"
end
function a.il()
local Creator=a.load'd'
local New,Tween=Creator.New,Creator.Tween
local semi,bold=Enum.FontWeight.SemiBold,Enum.FontWeight.Bold
local L={}

function L.New(_,cfg)
local win=cfg.Window
local corner=win.ElementConfig.UICorner
local el={__type="InfoList",Title=cfg.Title,Rows={},Frames={}}

local holder=New("Frame",{Parent=cfg.Parent,Size=UDim2.new(1,0,0,0),AutomaticSize="Y",BackgroundTransparency=1})
Creator.NewRoundFrame(corner,"Squircle",{
Parent=holder,Size=UDim2.fromScale(1,1),
ImageTransparency=not win.NewElements and 0.93 or nil,
ThemeTag={
ImageColor3=win.NewElements and"ElementBackground"or"Text",
ImageTransparency=win.NewElements and"ElementBackgroundTransparency"or nil,
},
})
el.ElementFrame=holder
local inner=New("Frame",{Parent=holder,Size=UDim2.new(1,0,0,0),AutomaticSize="Y",BackgroundTransparency=1},{
New("UIPadding",{PaddingTop=UDim.new(0,12),PaddingLeft=UDim.new(0,14),PaddingRight=UDim.new(0,14),PaddingBottom=UDim.new(0,8)}),
New("UIListLayout",{FillDirection="Vertical",SortOrder="LayoutOrder",Padding=UDim.new(0,0)}),
})
local title=New("TextLabel",{
Parent=inner,LayoutOrder=0,Size=UDim2.new(1,0,0,26),BackgroundTransparency=1,Text=tostring(cfg.Title or""),
TextSize=15,TextXAlignment="Left",TextTruncate="AtEnd",Visible=cfg.Title~=nil,
FontFace=Font.new(Creator.Font,bold),ThemeTag={TextColor3="Text"},
})
local body=New("Frame",{Parent=inner,LayoutOrder=1,Size=UDim2.new(1,0,0,0),AutomaticSize="Y",BackgroundTransparency=1},{
New("UIListLayout",{FillDirection="Vertical",SortOrder="LayoutOrder",Padding=UDim.new(0,0)}),
})

local function Row(i,label,value,color)
local f=New("Frame",{Parent=body,LayoutOrder=i,Size=UDim2.new(1,0,0,30),BackgroundTransparency=1})
New("TextLabel",{
Parent=f,Size=UDim2.new(0.5,0,1,0),BackgroundTransparency=1,Text=tostring(label),TextSize=13,
TextXAlignment="Left",TextTruncate="AtEnd",FontFace=Font.new(Creator.Font,semi),ThemeTag={TextColor3="Text"},
})
local v=New("TextLabel",{
Name="GaleNoTr",Parent=f,AnchorPoint=Vector2.new(1,0),Position=UDim2.fromScale(1,0),Size=UDim2.new(0.5,0,1,0),
BackgroundTransparency=1,Text=tostring(value),TextSize=13,TextXAlignment="Right",TextTruncate="AtEnd",
FontFace=Font.new(Creator.Font,semi),ThemeTag=not color and{TextColor3="Text"}or nil,TextColor3=color,
})
New("Frame",{
Parent=f,AnchorPoint=Vector2.new(0,1),Position=UDim2.fromScale(0,1),Size=UDim2.new(1,0,0,1),
BackgroundTransparency=0.92,BorderSizePixel=0,ThemeTag={BackgroundColor3="Text"},
})
return f,v
end

local function Draw()
for _,f in ipairs(el.Frames)do f.Frame:Destroy()end
el.Frames={}
for i,r in ipairs(el.Rows)do
local f,v=Row(i,r.Label,r.Value,r.Color)
el.Frames[i]={Frame=f,Value=v,Label=r.Label}
end
local last=el.Frames[#el.Frames]
if last then
for _,c in ipairs(last.Frame:GetChildren())do
if c:IsA"Frame"then c.Visible=false end
end
end
end

local function Norm(r)
if type(r)~="table"then return{Label=tostring(r),Value=""}end
return{Label=r.Label or r.Title or r[1]or"",Value=r.Value or r[2]or"",Color=r.Color or r[3]}
end

function el.SetRows(_,rows)
el.Rows={}
for _,r in ipairs(rows or{})do table.insert(el.Rows,Norm(r))end
Draw()
end
function el.AddRow(_,label,value,color)
table.insert(el.Rows,Norm({label,value,color}))
Draw()
end
function el.Set(_,label,value)
for i,r in ipairs(el.Rows)do
if r.Label==label then
r.Value=value
local f=el.Frames[i]
if f then f.Value.Text=tostring(value)end
return true
end
end
if value~=nil then el:AddRow(label,value)end
return false
end
function el.SetTitle(_,t)
el.Title=t
title.Text=tostring(t or"")
title.Visible=t~=nil
end
function el.SetDesc()end
function el.Destroy()holder:Destroy()end

el:SetRows(cfg.Rows)
return el.__type,el
end

return L
end

function a.tb()
local Creator=a.load'd'
local New,Tween=Creator.New,Creator.Tween
local semi,bold=Enum.FontWeight.SemiBold,Enum.FontWeight.Bold
local T={}

function T.New(_,cfg)
local win=cfg.Window
local corner=win.ElementConfig.UICorner
local el={__type="Table",Title=cfg.Title,Rows={},Columns={}}
local total=0
for i,c in ipairs(cfg.Columns or{})do
local d=type(c)=="table"and c or{Title=c}
d.Width=d.Width or 1
total=total+d.Width
el.Columns[i]=d
end
local max=cfg.MaxRows
local counter=0

local holder=New("Frame",{Parent=cfg.Parent,Size=UDim2.new(1,0,0,0),AutomaticSize="Y",BackgroundTransparency=1})
Creator.NewRoundFrame(corner,"Squircle",{
Parent=holder,Size=UDim2.fromScale(1,1),
ImageTransparency=not win.NewElements and 0.93 or nil,
ThemeTag={
ImageColor3=win.NewElements and"ElementBackground"or"Text",
ImageTransparency=win.NewElements and"ElementBackgroundTransparency"or nil,
},
})
el.ElementFrame=holder
local inner=New("Frame",{Parent=holder,Size=UDim2.new(1,0,0,0),AutomaticSize="Y",BackgroundTransparency=1},{
New("UIPadding",{PaddingTop=UDim.new(0,12),PaddingLeft=UDim.new(0,12),PaddingRight=UDim.new(0,12),PaddingBottom=UDim.new(0,12)}),
New("UIListLayout",{FillDirection="Vertical",SortOrder="LayoutOrder",Padding=UDim.new(0,8)}),
})
local title=New("TextLabel",{
Parent=inner,LayoutOrder=0,Size=UDim2.new(1,0,0,22),BackgroundTransparency=1,Text=tostring(cfg.Title or""),
TextSize=15,TextXAlignment="Left",TextTruncate="AtEnd",Visible=cfg.Title~=nil,
FontFace=Font.new(Creator.Font,bold),ThemeTag={TextColor3="Text"},
})
local box=New("Frame",{Parent=inner,LayoutOrder=1,Size=UDim2.new(1,0,0,0),AutomaticSize="Y",BackgroundTransparency=1})
Creator.NewRoundFrame(corner-2,"Squircle",{
Parent=box,Size=UDim2.fromScale(1,1),ImageColor3=Color3.new(0,0,0),ImageTransparency=0.55,
})
Creator.NewRoundFrame(corner-2,"SquircleOutline",{
Parent=box,Size=UDim2.fromScale(1,1),ImageTransparency=0.9,ThemeTag={ImageColor3="Text"},
})
local rows=New("Frame",{Parent=box,Size=UDim2.new(1,0,0,0),AutomaticSize="Y",BackgroundTransparency=1},{
New("UIListLayout",{FillDirection="Vertical",SortOrder="LayoutOrder",Padding=UDim.new(0,0)}),
})

local function RowFrame(order,h)
return New("Frame",{
Parent=rows,LayoutOrder=order,Size=UDim2.new(1,0,0,h),BackgroundTransparency=1,
},{
New("UIPadding",{PaddingLeft=UDim.new(0,12),PaddingRight=UDim.new(0,12)}),
New("UIListLayout",{FillDirection="Horizontal",VerticalAlignment="Center",SortOrder="LayoutOrder"}),
})
end

local function Cell(parent,i,val,header)
local col=el.Columns[i]
local text,color=val,nil
if type(val)=="table"then
text=val.Text or val[1]
color=val.Color or val[2]
end
text=tostring(text==nil and""or text)
if not color and not header and col.Colors then color=col.Colors[text]end
if not color and not header and cfg.Colors and cfg.Colors[col.Title]then color=cfg.Colors[col.Title][text]end
return New("TextLabel",{
Name=header and"Cell"or"GaleNoTr",Parent=parent,LayoutOrder=i,Size=UDim2.new(col.Width/total,0,1,0),BackgroundTransparency=1,Text=text,
TextSize=header and 12 or 13,TextXAlignment="Left",TextTruncate="AtEnd",
TextTransparency=header and 0.45 or 0,
FontFace=Font.new(Creator.Font,header and Enum.FontWeight.Medium or semi),
ThemeTag=not color and{TextColor3="Text"}or nil,TextColor3=color,
})
end

local head=RowFrame(0,32)
for i,c in ipairs(el.Columns)do Cell(head,i,c.Title,true)end
New("Frame",{
Parent=rows,LayoutOrder=1,Size=UDim2.new(1,0,0,1),BackgroundTransparency=0.92,BorderSizePixel=0,
ThemeTag={BackgroundColor3="Text"},
})
local empty=New("TextLabel",{
Parent=rows,LayoutOrder=2,Size=UDim2.new(1,0,0,36),BackgroundTransparency=1,Text=cfg.Empty or"No data",
TextSize=12,TextTransparency=0.55,FontFace=Font.new(Creator.Font,Enum.FontWeight.Medium),ThemeTag={TextColor3="Text"},
})
local frames={}
local pagOn=cfg.Pagination~=false
local size=math.max(1,math.floor(cfg.PageSize or 5))
local page=1

local foot=New("Frame",{Parent=inner,LayoutOrder=2,Size=UDim2.new(1,0,0,28),BackgroundTransparency=1,Visible=false})
local function NavBtn(text,side)
local b=New("TextButton",{
Parent=foot,AnchorPoint=Vector2.new(side==0 and 0 or 1,0.5),Position=UDim2.new(side,0,0.5,0),Size=UDim2.fromOffset(78,26),
BackgroundTransparency=1,Text="",AutoButtonColor=false,
})
local bg=Creator.NewRoundFrame(8,"Squircle",{
Parent=b,Size=UDim2.fromScale(1,1),ImageTransparency=0.9,ThemeTag={ImageColor3="Text"},
})
local lb=New("TextLabel",{
Parent=b,Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text=text,TextSize=12,
FontFace=Font.new(Creator.Font,semi),ThemeTag={TextColor3="Text"},
})
b.MouseEnter:Connect(function()Tween(bg,0.15,{ImageTransparency=0.8}):Play()end)
b.MouseLeave:Connect(function()Tween(bg,0.2,{ImageTransparency=0.9}):Play()end)
return b,lb,bg
end
local prev,prevL=NavBtn("‹  Previous",0)
local nextB,nextL=NavBtn("Next  ›",1)
local pageL=New("TextLabel",{
Parent=foot,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.new(1,-170,1,0),
BackgroundTransparency=1,Text="",TextSize=12,TextTransparency=0.35,FontFace=Font.new(Creator.Font,Enum.FontWeight.Medium),
ThemeTag={TextColor3="Text"},
})

local function Pages()
if not pagOn then return 1 end
return math.max(1,math.ceil(#el.Rows/size))
end

local function Build(row,idx,animate)
local f=RowFrame(idx,34)
for i=1,#el.Columns do
local l=Cell(f,i,row[i])
if animate then
local t=l.TextTransparency
l.TextTransparency=1
Tween(l,0.3,{TextTransparency=t}):Play()
end
end
table.insert(frames,f)
end

local function Render(animateFirst)
for _,f in ipairs(frames)do f:Destroy()end
frames={}
local n=#el.Rows
local pc=Pages()
if page>pc then page=pc end
if page<1 then page=1 end
local from,to=1,n
if pagOn then
from=(page-1)*size+1
to=math.min(n,from+size-1)
end
for i=from,to do
Build(el.Rows[i],i-from+1,animateFirst and i==from)
end
empty.Visible=n==0
foot.Visible=pagOn and n>size
if foot.Visible then
pageL.Text="Page "..page.." / "..pc.."  ·  "..n.." rows"
prevL.TextTransparency=page>1 and 0 or 0.6
nextL.TextTransparency=page<pc and 0 or 0.6
end
end

prev.MouseButton1Click:Connect(function()
if page>1 then page=page-1 Render(false)end
end)
nextB.MouseButton1Click:Connect(function()
if page<Pages()then page=page+1 Render(false)end
end)

function el.AddRow(_,row)
table.insert(el.Rows,1,row)
if max then
while #el.Rows>max do table.remove(el.Rows)end
end
Render(page==1)
end
function el.SetRows(_,rows)
el.Rows={}
for i,r in ipairs(rows or{})do
if max and i>max then break end
el.Rows[i]=r
end
page=1
Render(false)
end
function el.SetPage(_,n)
page=tonumber(n)or 1
Render(false)
end
function el.GetPage()return page end
function el.SetPagination(_,on)
pagOn=on~=false
page=1
Render(false)
end
function el.SetPageSize(_,n)
size=math.max(1,math.floor(tonumber(n)or 5))
page=1
Render(false)
end
function el.Clear()el:SetRows{}end
function el.SetTitle(_,t)
el.Title=t
title.Text=tostring(t or"")
title.Visible=t~=nil
end
function el.SetDesc()end
function el.Destroy()holder:Destroy()end

el:SetRows(cfg.Rows)
return el.__type,el
end

return T
end

function a.gs()
local Creator=a.load'd'
local New,Tween=Creator.New,Creator.Tween
local UIS=game:GetService"UserInputService"
local Icons=a.load'ac'
local Q,O=Enum.EasingStyle.Quint,Enum.EasingDirection.Out
local S={}

local function Esc(s)
return(tostring(s or""):gsub("&","&amp;"):gsub("<","&lt;"):gsub(">","&gt;"))
end

local function Mark(text,tok)
text=tostring(text or"")
if tok==nil or tok==""then return Esc(text)end
local i,j=text:lower():find(tok,1,true)
if not i then return Esc(text)end
return Esc(text:sub(1,i-1)).."<b>"..Esc(text:sub(i,j)).."</b>"..Esc(text:sub(j+1))
end

local function IconOf(name)
local ok,ic=pcall(Creator.Icon,name or"search")
if ok and ic then return ic end
ok,ic=pcall(Creator.Icon,"search")
return ok and ic or nil
end

local function Collect(tabs)
local keys={}
for k in next,tabs do table.insert(keys,k)end
table.sort(keys,function(x,y)
if type(x)=="number"and type(y)=="number"then return x<y end
return tostring(x)<tostring(y)
end)
local items={}
for order,k in ipairs(keys)do
local tab=tabs[k]
local tt=tostring(tab.Title or"")
table.insert(items,{Kind="Tab",Title=tt,Crumb="Tab",Icon=Icons.Tab,Tab=tab,Idx=k,Order=order*1000,Low=tt:lower(),LowDesc="",LowCrumb=""})
local n=0
for ei,el in next,tab.Elements do
if el.__type~="Section"and el.Title then
n=n+1
local t=tostring(el.Title)
local d=el.Desc and tostring(el.Desc)or nil
table.insert(items,{
Kind=el.__type or"Element",Title=t,Desc=d,Crumb=tt,Icon=Icons[el.__type]or Icons.Tab,
Tab=tab,Idx=k,EIdx=ei,Order=order*1000+n,Low=t:lower(),LowDesc=d and d:lower()or"",LowCrumb=tt:lower(),
})
end
end
end
return items
end

local function Score(it,tokens)
local s=0
for _,t in ipairs(tokens)do
local p=it.Low:find(t,1,true)
if p then
if p==1 then s=s+100
elseif it.Low:sub(p-1,p-1)==" "then s=s+60
else s=s+40 end
elseif it.LowDesc:find(t,1,true)then
s=s+15
elseif it.LowCrumb:find(t,1,true)then
s=s+5
else
return 0
end
end
if it.Kind=="Tab"then s=s+10 end
return s
end

function S.new(tabModule,host,onClose)
local self={}
local conns={}
local rows={}
local shown={}
local sel=0
local closed=false
local token=0
local items=Collect(tabModule.Tabs)

local root=New("TextButton",{
Name="GaleSearch",Text="",AutoButtonColor=false,Size=UDim2.fromScale(1,1),
BackgroundColor3=Color3.new(0,0,0),BackgroundTransparency=1,ZIndex=99999990,Parent=host,
})
local scale=New("UIScale",{Scale=0.95})
local panel=New("Frame",{
Name="Panel",AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0.14,0),
Size=UDim2.new(1,-32,0,0),AutomaticSize="Y",BackgroundTransparency=1,Active=true,Parent=root,
},{
New("UISizeConstraint",{MaxSize=Vector2.new(460,math.huge)}),
scale,
})
Creator.NewRoundFrame(20,"Squircle",{
Parent=panel,Size=UDim2.fromScale(1,1),ThemeTag={ImageColor3="Dialog",ImageTransparency="GlassPanelTransparency"},
})
Creator.NewRoundFrame(20,"SquircleOutline",{
Parent=panel,Size=UDim2.fromScale(1,1),ImageTransparency=0.8,ThemeTag={ImageColor3="Primary"},
})
local content=New("Frame",{Parent=panel,Size=UDim2.new(1,0,0,0),AutomaticSize="Y",BackgroundTransparency=1},{
New("UIListLayout",{FillDirection="Vertical",SortOrder="LayoutOrder",Padding=UDim.new(0,0)}),
})

local head=New("Frame",{Parent=content,LayoutOrder=1,Size=UDim2.new(1,0,0,56),BackgroundTransparency=1})
local ic=IconOf("search")
New("ImageLabel",{
Parent=head,AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,18,0.5,0),Size=UDim2.fromOffset(18,18),
BackgroundTransparency=1,Image=ic and ic[1]or"",ImageRectSize=ic and ic[2].ImageRectSize or Vector2.zero,
ImageRectOffset=ic and ic[2].ImageRectPosition or Vector2.zero,ThemeTag={ImageColor3="Icon"},
})
local box=New("TextBox",{
Parent=head,Position=UDim2.fromOffset(46,0),Size=UDim2.new(1,-112,1,0),BackgroundTransparency=1,
Text="",PlaceholderText="Search tabs and options",ClearTextOnFocus=false,TextXAlignment="Left",TextSize=16,
FontFace=Font.new(Creator.Font,Enum.FontWeight.Medium),
ThemeTag={TextColor3="Text",PlaceholderColor3="Placeholder"},
})
local esc=New("TextButton",{
Parent=head,Text="ESC",TextSize=11,AutoButtonColor=false,AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,-14,0.5,0),Size=UDim2.fromOffset(40,22),BackgroundTransparency=0.92,
FontFace=Font.new(Creator.Font,Enum.FontWeight.SemiBold),ThemeTag={TextColor3="Text",BackgroundColor3="Text"},
},{New("UICorner",{CornerRadius=UDim.new(0,7)})})
New("Frame",{
Parent=content,LayoutOrder=2,Size=UDim2.new(1,0,0,1),BackgroundTransparency=0.92,BorderSizePixel=0,
ThemeTag={BackgroundColor3="Text"},
})
local scroll=New("ScrollingFrame",{
Parent=content,LayoutOrder=3,Size=UDim2.new(1,0,0,0),BackgroundTransparency=1,BorderSizePixel=0,
ScrollBarThickness=3,AutomaticCanvasSize="Y",CanvasSize=UDim2.new(0,0,0,0),ElasticBehavior="Never",
ScrollBarImageTransparency=0.6,
},{
New("UIPadding",{PaddingTop=UDim.new(0,8),PaddingBottom=UDim.new(0,8),PaddingLeft=UDim.new(0,8),PaddingRight=UDim.new(0,8)}),
New("UIListLayout",{FillDirection="Vertical",SortOrder="LayoutOrder",Padding=UDim.new(0,2)}),
})
local foot=New("TextLabel",{
Parent=content,LayoutOrder=4,Size=UDim2.new(1,0,0,26),BackgroundTransparency=1,TextSize=11,TextTransparency=0.55,
Text="↑ ↓ move     Enter open     Esc close",FontFace=Font.new(Creator.Font,Enum.FontWeight.Medium),
ThemeTag={TextColor3="Text"},
})

local function Fit()
local h=math.clamp(scroll.UIListLayout.AbsoluteContentSize.Y+16,0,340)
Tween(scroll,0.14,{Size=UDim2.new(1,0,0,h)},Q,O):Play()
end
table.insert(conns,scroll.UIListLayout:GetPropertyChangedSignal"AbsoluteContentSize":Connect(Fit))

function self.Close(_,instant)
if closed then return end
closed=true
for _,c in ipairs(conns)do c:Disconnect()end
conns={}
if onClose then pcall(onClose)end
Tween(scale,0.14,{Scale=0.96},Q,O):Play()
Tween(root,0.14,{BackgroundTransparency=1}):Play()
task.delay(0.16,function()root:Destroy()end)
end

local function Pick(i)
if rows[sel]then
Tween(rows[sel].Bg,0.08,{ImageTransparency=1}):Play()
rows[sel].Bar.Visible=false
end
sel=i
local r=rows[i]
if not r then return end
Tween(r.Bg,0.08,{ImageTransparency=0.9}):Play()
r.Bar.Visible=true
local top=r.Btn.AbsolutePosition.Y-scroll.AbsolutePosition.Y+scroll.CanvasPosition.Y
local bot=top+r.Btn.AbsoluteSize.Y
if top<scroll.CanvasPosition.Y then
scroll.CanvasPosition=Vector2.new(0,math.max(top-8,0))
elseif bot>scroll.CanvasPosition.Y+scroll.AbsoluteSize.Y then
scroll.CanvasPosition=Vector2.new(0,bot-scroll.AbsoluteSize.Y+8)
end
end

local function Go(it)
if not it then return end
self:Close()
task.defer(function()
tabModule:SelectTab(it.Idx)
if it.EIdx and it.Tab.ScrollToTheElement then
pcall(function()it.Tab:ScrollToTheElement(it.EIdx)end)
end
end)
end

local function Build(list,tok)
for _,r in ipairs(rows)do r.Btn:Destroy()end
rows={}
shown=list
sel=0
for _,c in ipairs(scroll:GetChildren())do
if c.Name=="Empty"then c:Destroy()end
end
if #list==0 then
New("TextLabel",{
Name="Empty",Parent=scroll,Size=UDim2.new(1,0,0,70),BackgroundTransparency=1,TextSize=14,TextTransparency=0.45,
Text="No results",FontFace=Font.new(Creator.Font,Enum.FontWeight.Medium),ThemeTag={TextColor3="Text"},
})
Fit()
return
end
for i,it in ipairs(list)do
local h=it.Desc and 52 or 44
local btn=New("TextButton",{
Parent=scroll,LayoutOrder=i,Text="",AutoButtonColor=false,Size=UDim2.new(1,0,0,h),BackgroundTransparency=1,
})
local bg=Creator.NewRoundFrame(12,"Squircle",{
Parent=btn,Size=UDim2.fromScale(1,1),ImageTransparency=1,ThemeTag={ImageColor3="Text"},
})
local bar=New("Frame",{
Parent=btn,AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,0,0.5,0),Size=UDim2.fromOffset(3,h-22),
BorderSizePixel=0,Visible=false,ThemeTag={BackgroundColor3="Primary"},
},{New("UICorner",{CornerRadius=UDim.new(1,0)})})
local ico=IconOf(it.Icon)
New("ImageLabel",{
Parent=btn,AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,14,0.5,0),Size=UDim2.fromOffset(18,18),
BackgroundTransparency=1,Image=ico and ico[1]or"",ImageRectSize=ico and ico[2].ImageRectSize or Vector2.zero,
ImageRectOffset=ico and ico[2].ImageRectPosition or Vector2.zero,ImageTransparency=0.1,ThemeTag={ImageColor3="Icon"},
})
New("TextLabel",{
Parent=btn,Position=UDim2.new(0,44,0,it.Desc and 8 or 0),Size=UDim2.new(1,-134,0,it.Desc and 18 or h),
BackgroundTransparency=1,RichText=true,Text=Mark(it.Title,tok),TextSize=14,TextXAlignment="Left",TextTruncate="AtEnd",
FontFace=Font.new(Creator.Font,Enum.FontWeight.Medium),ThemeTag={TextColor3="Text"},
})
if it.Desc then
New("TextLabel",{
Parent=btn,Position=UDim2.new(0,44,0,27),Size=UDim2.new(1,-134,0,16),BackgroundTransparency=1,RichText=true,
Text=Mark(it.Desc,tok),TextSize=12,TextTransparency=0.45,TextXAlignment="Left",TextTruncate="AtEnd",
FontFace=Font.new(Creator.Font,Enum.FontWeight.Regular),ThemeTag={TextColor3="Text"},
})
end
New("TextLabel",{
Parent=btn,AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-12,0.5,0),Size=UDim2.fromOffset(80,16),
BackgroundTransparency=1,Text=it.Kind=="Tab"and"Tab"or it.Crumb,TextSize=11,TextTransparency=0.55,TextXAlignment="Right",
TextTruncate="AtEnd",FontFace=Font.new(Creator.Font,Enum.FontWeight.Medium),ThemeTag={TextColor3="Text"},
})
rows[i]={Btn=btn,Bg=bg,Bar=bar}
btn.MouseEnter:Connect(function()if sel~=i then Pick(i)end end)
btn.MouseButton1Click:Connect(function()Go(it)end)
end
Pick(1)
Fit()
end

local function Run()
local q=box.Text:lower():gsub("^%s+",""):gsub("%s+$","")
local list={}
if q==""then
for _,it in ipairs(items)do
if it.Kind=="Tab"then table.insert(list,it)end
end
Build(list,"")
return
end
local tokens={}
for w in q:gmatch"%S+"do table.insert(tokens,w)end
local scored={}
for _,it in ipairs(items)do
local s=Score(it,tokens)
if s>0 then table.insert(scored,{it,s})end
end
table.sort(scored,function(x,y)
if x[2]~=y[2]then return x[2]>y[2]end
return x[1].Order<y[1].Order
end)
for i=1,math.min(#scored,30)do list[i]=scored[i][1]end
Build(list,tokens[1])
end

table.insert(conns,box:GetPropertyChangedSignal"Text":Connect(function()
token=token+1
local my=token
task.delay(0.06,function()
if my==token and not closed then Run()end
end)
end))
table.insert(conns,box.FocusLost:Connect(function(enter)
if enter then Go(shown[sel])end
end))
table.insert(conns,UIS.InputBegan:Connect(function(i)
if i.KeyCode==Enum.KeyCode.Escape then
self:Close()
elseif i.KeyCode==Enum.KeyCode.Down and #rows>0 then
Pick(sel%#rows+1)
elseif i.KeyCode==Enum.KeyCode.Up and #rows>0 then
Pick((sel-2)%#rows+1)
end
end))
table.insert(conns,esc.MouseButton1Click:Connect(function()self:Close()end))
table.insert(conns,root.MouseButton1Click:Connect(function()self:Close()end))

Run()
Tween(scale,0.2,{Scale=1},Q,O):Play()
Tween(root,0.2,{BackgroundTransparency=0.55}):Play()
task.defer(function()
if not closed then box:CaptureFocus()end
end)
if UIS.TouchEnabled and not UIS.KeyboardEnabled then foot.Visible=false end
return self
end

return S
end

function a.i18n()
local HttpService=game:GetService"HttpService"
local Players=game:GetService"Players"
local M={}
local LIST={
{"auto","Auto (system)"},
{"en","English"},
{"id","Indonesia"},
{"ms","Melayu"},
{"es","Español"},
{"pt","Português"},
{"fr","Français"},
{"de","Deutsch"},
{"ru","Русский"},
{"tr","Türkçe"},
{"vi","Tiếng Việt"},
{"ja","日本語"},
{"ko","한국어"},
{"zh-CN","中文"},
}
M.List=LIST
local DICT={
id={
["Auto (system)"]="Otomatis (sistem)",
["Search"]="Cari",
["Search..."]="Cari...",
["Search tabs and options"]="Cari tab dan opsi",
["No results"]="Tidak ada hasil",
["No results found"]="Hasil tidak ditemukan",
["Are you sure?"]="Apakah kamu yakin?",
["This will close and destroy the window. You will not be able to open it again."]="Ini akan menutup dan menghapus window. Kamu tidak bisa membukanya lagi.",
["Cancel"]="Batal",
["Yes, close"]="Ya, tutup",
["Apply"]="Terapkan",
["Submit"]="Kirim",
["Error"]="Error",
["Clear"]="Hapus",
["Close"]="Tutup",
["Confirm"]="Konfirmasi",
["OK"]="OK",
["Yes"]="Ya",
["No"]="Tidak",
["Notifications"]="Notifikasi",
["No notifications"]="Tidak ada notifikasi",
["Key System"]="Sistem Key",
["Paste your key here"]="Tempel key kamu di sini",
["Get a key"]="Dapatkan key",
["Invalid key."]="Key tidak valid.",
["Key valid"]="Key valid",
["Keyless Access!"]="Akses tanpa key!",
["This tab is Empty"]="Tab ini kosong",
["Key link copied to clipboard."]="Link key disalin ke clipboard.",
["Select Service"]="Pilih Layanan",
["Locked"]="Terkunci",
["Current FPS"]="FPS saat ini",
["Performance"]="Performa",
["Select"]="Pilih",
["Selected"]="Dipilih",
["Loading..."]="Memuat...",
["Key accepted"]="Key diterima",
["Plan"]="Paket",
["Time left"]="Sisa waktu",
["Never"]="Tidak pernah",
["Lifetime"]="Seumur hidup",
["Expired"]="Kedaluwarsa",
["Expires"]="Kedaluwarsa",
["Unknown"]="Tidak diketahui",
["PLAYING ON ROBLOX"]="BERMAIN DI ROBLOX",
["ROLES"]="ROLE",
["KEY"]="KEY",
["Roblox"]="Roblox",
["UI Settings"]="Pengaturan UI",
["Effects"]="Efek",
["Interface"]="Antarmuka",
["Themes"]="Tema",
["Configs"]="Konfigurasi",
["Theme"]="Tema",
["Config"]="Konfigurasi",
["Dim"]="Redupkan",
["Dim background"]="Redupkan latar",
["Darken the game behind the window"]="Gelapkan game di belakang window",
["Blur"]="Blur",
["Blur background"]="Blur latar",
["Blur the game behind the window"]="Buramkan game di belakang window",
["ESP Preview"]="Pratinjau ESP",
["Character preview panel on the left"]="Panel pratinjau karakter di sebelah kiri",
["ESP in game"]="ESP di game",
["Draw ESP on other players with the elements you pick"]="Gambar ESP pada pemain lain sesuai elemen yang dipilih",
["Low graphics"]="Grafik rendah",
["Fewer animations for weak devices"]="Animasi lebih sedikit untuk perangkat lemah",
["Transparent"]="Transparan",
["Window transparency"]="Transparansi window",
["Background opacity"]="Opasitas latar",
["Keybind list"]="Daftar keybind",
["Show active keybind toggles on screen"]="Tampilkan toggle keybind yang aktif di layar",
["Keybind list position"]="Posisi daftar keybind",
["Top Left"]="Kiri Atas",
["Top Center"]="Tengah Atas",
["Top Right"]="Kanan Atas",
["Left Middle"]="Kiri Tengah",
["Right Middle"]="Kanan Tengah",
["Left Bottom"]="Kiri Bawah",
["Bottom Center"]="Tengah Bawah",
["Right Bottom"]="Kanan Bawah",
["Bottom Left"]="Kiri Bawah",
["Bottom Right"]="Kanan Bawah",
["Left Top"]="Kiri Atas",
["Right Top"]="Kanan Atas",
["Censor username"]="Sensor username",
["Hide your name in the UI"]="Sembunyikan namamu di UI",
["Lock UI"]="Kunci UI",
["Keeps the window in place"]="Menjaga window tetap di tempat",
["Drag style"]="Gaya geser",
["Adaptive size"]="Ukuran adaptif",
["UI scale"]="Skala UI",
["Scale the UI to fit the screen"]="Sesuaikan skala UI dengan layar",
["Center window"]="Tengahkan window",
["Destroy UI"]="Hapus UI",
["Language"]="Bahasa",
["Auto-translate custom text"]="Terjemah otomatis teks kustom",
["Translate texts that are not in the built-in dictionary"]="Terjemahkan teks yang tidak ada di kamus bawaan",
["Accent"]="Aksen",
["Background"]="Latar",
["Outline"]="Garis tepi",
["Muted"]="Redup",
["Muted text"]="Teks redup",
["Surface"]="Permukaan",
["Status"]="Status",
["Holder"]="Holder",
["Checkbox"]="Kotak centang",
["Slider"]="Slider",
["Brackets"]="Kurung",
["Ghost"]="Hantu",
["Lighting"]="Pencahayaan",
["Reset colors"]="Reset warna",
["Features back to defaults"]="Fitur kembali ke bawaan",
["Reset"]="Reset",
["Image id (rbxassetid)"]="ID gambar (rbxassetid)",
["image id"]="id gambar",
["Config name"]="Nama konfigurasi",
["config name"]="nama konfigurasi",
["Config code"]="Kode konfigurasi",
["paste a config code..."]="tempel kode konfigurasi...",
["Save"]="Simpan",
["Load"]="Muat",
["Create"]="Buat",
["Delete"]="Hapus",
["Rename"]="Ganti nama",
["Import"]="Impor",
["Import code"]="Impor kode",
["Copy code"]="Salin kode",
["Autoload"]="Muat otomatis",
["Set autoload"]="Atur muat otomatis",
["Clear autoload"]="Hapus muat otomatis",
["Pick a config"]="Pilih konfigurasi",
["Pick or type a config name"]="Pilih atau ketik nama konfigurasi",
["Pick a config and type the new name"]="Pilih konfigurasi dan ketik nama baru",
["Type a config name first"]="Ketik nama konfigurasi dulu",
["Save it first"]="Simpan dulu",
["Config saved"]="Konfigurasi disimpan",
["Config loaded"]="Konfigurasi dimuat",
["Config created"]="Konfigurasi dibuat",
["Config deleted"]="Konfigurasi dihapus",
["Config renamed"]="Konfigurasi diganti nama",
["Config applied"]="Konfigurasi diterapkan",
["Config not found"]="Konfigurasi tidak ditemukan",
["Config code copied"]="Kode konfigurasi disalin",
["Imported"]="Diimpor",
["Invalid code"]="Kode tidak valid",
["Cleared"]="Dihapus",
["Not available"]="Tidak tersedia",
["Not supported here"]="Tidak didukung di sini",
["Off"]="Mati",
["On"]="Nyala",
["Needs writefile and a Folder in CreateWindow"]="Butuh writefile dan Folder di CreateWindow",
["setclipboard not available"]="setclipboard tidak tersedia",
["loaded: none   |   autoload: none"]="dimuat: tidak ada   |   muat otomatis: tidak ada",
["loaded: "]="dimuat: ",
["   |   autoload: "]="   |   muat otomatis: ",
["Copied"]="Disalin",
["Link copied"]="Link disalin",
["Copy Link"]="Salin Link",
["Job ID copied"]="ID Job disalin",
["Dashboard"]="Dasbor",
["Stats"]="Statistik",
["Server list"]="Daftar server",
["Join Server"]="Gabung Server",
["Rejoin"]="Gabung Ulang",
["Hop"]="Pindah",
["Job ID"]="ID Job",
["Place ID"]="ID Place",
["Players"]="Pemain",
["Executor"]="Executor",
["Total time"]="Total waktu",
["Discord"]="Discord",
["Discord invite"]="Undangan Discord",
["Opened in Discord"]="Dibuka di Discord",
["Accept the invite in your Discord app"]="Terima undangan di aplikasi Discord kamu",
["Could not fetch servers"]="Gagal mengambil server",
["Could not join the server"]="Gagal bergabung ke server",
["No other server found"]="Server lain tidak ditemukan",
["Teleport failed"]="Teleport gagal",
["Lowest"]="Terendah",
["Owner"]="Pemilik",
["King"]="King",
["Verified"]="Terverifikasi",
["Premium"]="Premium",
["GOOD MORNING"]="SELAMAT PAGI",
["GOOD AFTERNOON"]="SELAMAT SIANG",
["GOOD EVENING"]="SELAMAT SORE",
["GOOD NIGHT"]="SELAMAT MALAM",
["SESSION"]="SESI",
["PING"]="PING",
["PLAYERS"]="PEMAIN",
["EXECUTIONS"]="EKSEKUSI",
["●  - online   ·   - members"]="●  - online   ·   - anggota",
["ACTIVE TASKS"]="TUGAS AKTIF",
["No active toggles"]="Tidak ada toggle aktif",
["Tap to open"]="Ketuk untuk membuka",
["+0 more"]="+0 lagi",
["Manage Elements"]="Kelola Elemen",
["Box"]="Kotak",
["Name"]="Nama",
["Health"]="Darah",
["Health bar"]="Bar darah",
["Tool"]="Alat",
["Distance"]="Jarak",
["Snapline"]="Garis arah",
["Head dot"]="Titik kepala",
["Chams"]="Chams",
["Unarmed"]="Tanpa senjata",
["ESP Color"]="Warna ESP",
["Enabled"]="Aktif",
["Visible"]="Terlihat",
["Previous"]="Sebelumnya",
["Next"]="Berikutnya",
["‹  Previous"]="‹  Sebelumnya",
["Next  ›"]="Berikutnya  ›",
["No data"]="Tidak ada data",
["Empty"]="Kosong",
["Page 0 / 0  ·  0 rows"]="Halaman 0 / 0  ·  0 baris",
["0h 00m played  ·  session 0h 00m"]="0j 00m dimainkan  ·  sesi 0j 00m",
["↑ ↓ move     Enter open     Esc close"]="↑ ↓ pindah     Enter buka     Esc tutup",
["Tab"]="Tab",
["Section"]="Bagian",
["Element"]="Elemen",
["Settings"]="Pengaturan",
["Home"]="Beranda",
["Info"]="Info",
["Information"]="Informasi",
["Hide"]="Sembunyikan",
["Show"]="Tampilkan",
["Enable"]="Aktifkan",
["Disable"]="Nonaktifkan",
["Start"]="Mulai",
["Stop"]="Berhenti",
["Refresh"]="Segarkan",
["Update"]="Perbarui",
["Copy"]="Salin",
["Paste"]="Tempel",
["Open"]="Buka",
["Back"]="Kembali",
["Done"]="Selesai",
["Continue"]="Lanjut",
["Add"]="Tambah",
["Remove"]="Hapus",
["Edit"]="Ubah",
["Reset to default"]="Kembalikan ke bawaan",
["Success"]="Berhasil",
["Warning"]="Peringatan",
["Failed"]="Gagal",
["Info message"]="Pesan info",
["Welcome back"]="Selamat datang kembali",
["Settings saved"]="Pengaturan disimpan",
["Container list in tabs"]="Daftar container di tab",
["Show the containers of a tab under the tab"]="Tampilkan container tiap tab di bawah tab",
["Moving effect"]="Efek bergerak",
["Particles moving behind the UI"]="Partikel bergerak di belakang UI",
["0:0:0 played  ·  session 0:0:0"]="0:0:0 dimainkan  ·  sesi 0:0:0",
},
["es"]={
["Settings"]="Ajustes",
["UI Settings"]="Ajustes de UI",
["Search"]="Buscar",
["Search..."]="Buscar...",
["No results"]="Sin resultados",
["Cancel"]="Cancelar",
["Confirm"]="Confirmar",
["Close"]="Cerrar",
["Save"]="Guardar",
["Load"]="Cargar",
["Delete"]="Eliminar",
["Apply"]="Aplicar",
["Reset"]="Restablecer",
["Language"]="Idioma",
["Notifications"]="Notificaciones",
["No notifications"]="Sin notificaciones",
["Effects"]="Efectos",
["Interface"]="Interfaz",
["Themes"]="Temas",
["Configs"]="Configuraciones",
["Copied"]="Copiado",
["Success"]="Éxito",
["Warning"]="Advertencia",
["Failed"]="Falló",
["Enable"]="Activar",
["Disable"]="Desactivar",
["Show"]="Mostrar",
["Hide"]="Ocultar",
["Previous"]="Anterior",
["Next"]="Siguiente",
["Dashboard"]="Panel",
["Stats"]="Estadísticas",
["Server list"]="Lista de servidores",
["Join Server"]="Unirse al servidor",
["Transparent"]="Transparente",
["Low graphics"]="Gráficos bajos",
["Censor username"]="Censurar usuario",
["Are you sure?"]="¿Estás seguro?",
["Key accepted"]="Clave aceptada",
["Time left"]="Tiempo restante",
["Never"]="Nunca",
["Plan"]="Plan",
["Member"]="Miembro",
["Home"]="Inicio",
["Main"]="Principal",
["Misc"]="Varios",
["Features"]="Funciones",
["Error"]="Error",
["Yes"]="Sí",
["No"]="No",
["OK"]="OK",
["ROLES"]="ROLES",
["ACTIVE TASKS"]="TAREAS ACTIVAS",
["No active toggles"]="Sin toggles activos",
["Moving effect"]="Efecto en movimiento",
["Dim background"]="Atenuar fondo",
["Blur background"]="Desenfocar fondo",
["Name"]="Nombre",
["Auto-translate custom text"]="Traducir texto personalizado",
["Config name"]="Nombre de config",
["None"]="Ninguno",
},
["pt"]={
["Settings"]="Configurações",
["UI Settings"]="Configurações da UI",
["Search"]="Buscar",
["Search..."]="Buscar...",
["No results"]="Sem resultados",
["Cancel"]="Cancelar",
["Confirm"]="Confirmar",
["Close"]="Fechar",
["Save"]="Salvar",
["Load"]="Carregar",
["Delete"]="Excluir",
["Apply"]="Aplicar",
["Reset"]="Redefinir",
["Language"]="Idioma",
["Notifications"]="Notificações",
["No notifications"]="Sem notificações",
["Effects"]="Efeitos",
["Interface"]="Interface",
["Themes"]="Temas",
["Configs"]="Configs",
["Copied"]="Copiado",
["Success"]="Sucesso",
["Warning"]="Aviso",
["Failed"]="Falhou",
["Enable"]="Ativar",
["Disable"]="Desativar",
["Show"]="Mostrar",
["Hide"]="Ocultar",
["Previous"]="Anterior",
["Next"]="Próximo",
["Dashboard"]="Painel",
["Stats"]="Estatísticas",
["Server list"]="Lista de servidores",
["Join Server"]="Entrar no servidor",
["Transparent"]="Transparente",
["Low graphics"]="Gráficos baixos",
["Censor username"]="Censurar usuário",
["Are you sure?"]="Tem certeza?",
["Key accepted"]="Chave aceita",
["Time left"]="Tempo restante",
["Never"]="Nunca",
["Plan"]="Plano",
["Member"]="Membro",
["Home"]="Início",
["Main"]="Principal",
["Misc"]="Diversos",
["Features"]="Recursos",
["Error"]="Erro",
["Yes"]="Sim",
["No"]="Não",
["OK"]="OK",
["ROLES"]="CARGOS",
["ACTIVE TASKS"]="TAREFAS ATIVAS",
["No active toggles"]="Nenhum toggle ativo",
["Moving effect"]="Efeito em movimento",
["Dim background"]="Escurecer fundo",
["Blur background"]="Desfocar fundo",
["Name"]="Nome",
["Auto-translate custom text"]="Traduzir texto personalizado",
["Config name"]="Nome da config",
["None"]="Nenhum",
},
["ms"]={
["Settings"]="Tetapan",
["UI Settings"]="Tetapan UI",
["Search"]="Cari",
["Search..."]="Cari...",
["No results"]="Tiada hasil",
["Cancel"]="Batal",
["Confirm"]="Sahkan",
["Close"]="Tutup",
["Save"]="Simpan",
["Load"]="Muat",
["Delete"]="Padam",
["Apply"]="Guna",
["Reset"]="Tetap semula",
["Language"]="Bahasa",
["Notifications"]="Pemberitahuan",
["No notifications"]="Tiada pemberitahuan",
["Effects"]="Kesan",
["Interface"]="Antara muka",
["Themes"]="Tema",
["Configs"]="Konfigurasi",
["Copied"]="Disalin",
["Success"]="Berjaya",
["Warning"]="Amaran",
["Failed"]="Gagal",
["Enable"]="Aktifkan",
["Disable"]="Nyahaktifkan",
["Show"]="Tunjuk",
["Hide"]="Sembunyi",
["Previous"]="Sebelumnya",
["Next"]="Seterusnya",
["Dashboard"]="Papan pemuka",
["Stats"]="Statistik",
["Server list"]="Senarai pelayan",
["Join Server"]="Sertai pelayan",
["Transparent"]="Lutsinar",
["Low graphics"]="Grafik rendah",
["Censor username"]="Tapis nama pengguna",
["Are you sure?"]="Adakah anda pasti?",
["Key accepted"]="Kunci diterima",
["Time left"]="Masa berbaki",
["Never"]="Tidak pernah",
["Plan"]="Pelan",
["Member"]="Ahli",
["Home"]="Utama",
["Main"]="Utama",
["Misc"]="Pelbagai",
["Features"]="Ciri",
["Error"]="Ralat",
["Yes"]="Ya",
["No"]="Tidak",
["OK"]="OK",
["ROLES"]="PERANAN",
["ACTIVE TASKS"]="TUGAS AKTIF",
["No active toggles"]="Tiada togol aktif",
["Moving effect"]="Kesan bergerak",
["Dim background"]="Gelapkan latar",
["Blur background"]="Kaburkan latar",
["Name"]="Nama",
["Auto-translate custom text"]="Terjemah teks tersuai",
["Config name"]="Nama konfigurasi",
["None"]="Tiada",
},
["fr"]={
["Settings"]="Paramètres",
["UI Settings"]="Paramètres de l'UI",
["Search"]="Rechercher",
["Search..."]="Rechercher...",
["No results"]="Aucun résultat",
["Cancel"]="Annuler",
["Confirm"]="Confirmer",
["Close"]="Fermer",
["Save"]="Enregistrer",
["Load"]="Charger",
["Delete"]="Supprimer",
["Apply"]="Appliquer",
["Reset"]="Réinitialiser",
["Language"]="Langue",
["Notifications"]="Notifications",
["No notifications"]="Aucune notification",
["Effects"]="Effets",
["Interface"]="Interface",
["Themes"]="Thèmes",
["Configs"]="Configs",
["Copied"]="Copié",
["Success"]="Succès",
["Warning"]="Attention",
["Failed"]="Échec",
["Enable"]="Activer",
["Disable"]="Désactiver",
["Show"]="Afficher",
["Hide"]="Masquer",
["Previous"]="Précédent",
["Next"]="Suivant",
["Dashboard"]="Tableau de bord",
["Stats"]="Statistiques",
["Server list"]="Liste des serveurs",
["Join Server"]="Rejoindre le serveur",
["Transparent"]="Transparent",
["Low graphics"]="Graphismes bas",
["Censor username"]="Masquer le pseudo",
["Are you sure?"]="Êtes-vous sûr ?",
["Key accepted"]="Clé acceptée",
["Time left"]="Temps restant",
["Never"]="Jamais",
["Plan"]="Forfait",
["Member"]="Membre",
["Home"]="Accueil",
["Main"]="Principal",
["Misc"]="Divers",
["Features"]="Fonctions",
["Error"]="Erreur",
["Yes"]="Oui",
["No"]="Non",
["OK"]="OK",
["ROLES"]="RÔLES",
["ACTIVE TASKS"]="TÂCHES ACTIVES",
["No active toggles"]="Aucun toggle actif",
["Moving effect"]="Effet animé",
["Dim background"]="Assombrir l'arrière-plan",
["Blur background"]="Flouter l'arrière-plan",
["Name"]="Nom",
["Auto-translate custom text"]="Traduire le texte personnalisé",
["Config name"]="Nom de la config",
["None"]="Aucun",
},
["de"]={
["Settings"]="Einstellungen",
["UI Settings"]="UI-Einstellungen",
["Search"]="Suchen",
["Search..."]="Suchen...",
["No results"]="Keine Ergebnisse",
["Cancel"]="Abbrechen",
["Confirm"]="Bestätigen",
["Close"]="Schließen",
["Save"]="Speichern",
["Load"]="Laden",
["Delete"]="Löschen",
["Apply"]="Anwenden",
["Reset"]="Zurücksetzen",
["Language"]="Sprache",
["Notifications"]="Benachrichtigungen",
["No notifications"]="Keine Benachrichtigungen",
["Effects"]="Effekte",
["Interface"]="Oberfläche",
["Themes"]="Designs",
["Configs"]="Konfigurationen",
["Copied"]="Kopiert",
["Success"]="Erfolg",
["Warning"]="Warnung",
["Failed"]="Fehlgeschlagen",
["Enable"]="Aktivieren",
["Disable"]="Deaktivieren",
["Show"]="Anzeigen",
["Hide"]="Ausblenden",
["Previous"]="Zurück",
["Next"]="Weiter",
["Dashboard"]="Dashboard",
["Stats"]="Statistiken",
["Server list"]="Serverliste",
["Join Server"]="Server beitreten",
["Transparent"]="Transparent",
["Low graphics"]="Niedrige Grafik",
["Censor username"]="Benutzername zensieren",
["Are you sure?"]="Bist du sicher?",
["Key accepted"]="Schlüssel akzeptiert",
["Time left"]="Verbleibende Zeit",
["Never"]="Nie",
["Plan"]="Plan",
["Member"]="Mitglied",
["Home"]="Start",
["Main"]="Haupt",
["Misc"]="Verschiedenes",
["Features"]="Funktionen",
["Error"]="Fehler",
["Yes"]="Ja",
["No"]="Nein",
["OK"]="OK",
["ROLES"]="ROLLEN",
["ACTIVE TASKS"]="AKTIVE AUFGABEN",
["No active toggles"]="Keine aktiven Schalter",
["Moving effect"]="Bewegungseffekt",
["Dim background"]="Hintergrund abdunkeln",
["Blur background"]="Hintergrund weichzeichnen",
["Name"]="Name",
["Auto-translate custom text"]="Eigenen Text automatisch übersetzen",
["Config name"]="Konfigname",
["None"]="Keine",
},
["ru"]={
["Settings"]="Настройки",
["UI Settings"]="Настройки UI",
["Search"]="Поиск",
["Search..."]="Поиск...",
["No results"]="Ничего не найдено",
["Cancel"]="Отмена",
["Confirm"]="Подтвердить",
["Close"]="Закрыть",
["Save"]="Сохранить",
["Load"]="Загрузить",
["Delete"]="Удалить",
["Apply"]="Применить",
["Reset"]="Сбросить",
["Language"]="Язык",
["Notifications"]="Уведомления",
["No notifications"]="Нет уведомлений",
["Effects"]="Эффекты",
["Interface"]="Интерфейс",
["Themes"]="Темы",
["Configs"]="Конфиги",
["Copied"]="Скопировано",
["Success"]="Успешно",
["Warning"]="Внимание",
["Failed"]="Ошибка",
["Enable"]="Включить",
["Disable"]="Выключить",
["Show"]="Показать",
["Hide"]="Скрыть",
["Previous"]="Назад",
["Next"]="Далее",
["Dashboard"]="Панель",
["Stats"]="Статистика",
["Server list"]="Список серверов",
["Join Server"]="Войти на сервер",
["Transparent"]="Прозрачность",
["Low graphics"]="Низкая графика",
["Censor username"]="Скрыть имя",
["Are you sure?"]="Вы уверены?",
["Key accepted"]="Ключ принят",
["Time left"]="Осталось времени",
["Never"]="Никогда",
["Plan"]="План",
["Member"]="Участник",
["Home"]="Главная",
["Main"]="Основное",
["Misc"]="Разное",
["Features"]="Функции",
["Error"]="Ошибка",
["Yes"]="Да",
["No"]="Нет",
["OK"]="ОК",
["ROLES"]="РОЛИ",
["ACTIVE TASKS"]="АКТИВНЫЕ ЗАДАЧИ",
["No active toggles"]="Нет активных переключателей",
["Moving effect"]="Эффект движения",
["Dim background"]="Затемнить фон",
["Blur background"]="Размыть фон",
["Name"]="Имя",
["Auto-translate custom text"]="Автоперевод своего текста",
["Config name"]="Имя конфига",
["None"]="Нет",
},
["tr"]={
["Settings"]="Ayarlar",
["UI Settings"]="UI Ayarları",
["Search"]="Ara",
["Search..."]="Ara...",
["No results"]="Sonuç yok",
["Cancel"]="İptal",
["Confirm"]="Onayla",
["Close"]="Kapat",
["Save"]="Kaydet",
["Load"]="Yükle",
["Delete"]="Sil",
["Apply"]="Uygula",
["Reset"]="Sıfırla",
["Language"]="Dil",
["Notifications"]="Bildirimler",
["No notifications"]="Bildirim yok",
["Effects"]="Efektler",
["Interface"]="Arayüz",
["Themes"]="Temalar",
["Configs"]="Ayar dosyaları",
["Copied"]="Kopyalandı",
["Success"]="Başarılı",
["Warning"]="Uyarı",
["Failed"]="Başarısız",
["Enable"]="Etkinleştir",
["Disable"]="Devre dışı bırak",
["Show"]="Göster",
["Hide"]="Gizle",
["Previous"]="Önceki",
["Next"]="Sonraki",
["Dashboard"]="Panel",
["Stats"]="İstatistikler",
["Server list"]="Sunucu listesi",
["Join Server"]="Sunucuya katıl",
["Transparent"]="Saydam",
["Low graphics"]="Düşük grafik",
["Censor username"]="Kullanıcı adını gizle",
["Are you sure?"]="Emin misin?",
["Key accepted"]="Anahtar kabul edildi",
["Time left"]="Kalan süre",
["Never"]="Asla",
["Plan"]="Plan",
["Member"]="Üye",
["Home"]="Ana sayfa",
["Main"]="Ana",
["Misc"]="Diğer",
["Features"]="Özellikler",
["Error"]="Hata",
["Yes"]="Evet",
["No"]="Hayır",
["OK"]="Tamam",
["ROLES"]="ROLLER",
["ACTIVE TASKS"]="AKTİF GÖREVLER",
["No active toggles"]="Aktif anahtar yok",
["Moving effect"]="Hareket efekti",
["Dim background"]="Arka planı karart",
["Blur background"]="Arka planı bulanıklaştır",
["Name"]="Ad",
["Auto-translate custom text"]="Özel metni otomatik çevir",
["Config name"]="Ayar adı",
["None"]="Yok",
},
["vi"]={
["Settings"]="Cài đặt",
["UI Settings"]="Cài đặt UI",
["Search"]="Tìm kiếm",
["Search..."]="Tìm kiếm...",
["No results"]="Không có kết quả",
["Cancel"]="Hủy",
["Confirm"]="Xác nhận",
["Close"]="Đóng",
["Save"]="Lưu",
["Load"]="Tải",
["Delete"]="Xóa",
["Apply"]="Áp dụng",
["Reset"]="Đặt lại",
["Language"]="Ngôn ngữ",
["Notifications"]="Thông báo",
["No notifications"]="Không có thông báo",
["Effects"]="Hiệu ứng",
["Interface"]="Giao diện",
["Themes"]="Chủ đề",
["Configs"]="Cấu hình",
["Copied"]="Đã sao chép",
["Success"]="Thành công",
["Warning"]="Cảnh báo",
["Failed"]="Thất bại",
["Enable"]="Bật",
["Disable"]="Tắt",
["Show"]="Hiện",
["Hide"]="Ẩn",
["Previous"]="Trước",
["Next"]="Tiếp",
["Dashboard"]="Bảng điều khiển",
["Stats"]="Thống kê",
["Server list"]="Danh sách máy chủ",
["Join Server"]="Vào máy chủ",
["Transparent"]="Trong suốt",
["Low graphics"]="Đồ họa thấp",
["Censor username"]="Ẩn tên người dùng",
["Are you sure?"]="Bạn chắc chứ?",
["Key accepted"]="Đã nhận key",
["Time left"]="Thời gian còn lại",
["Never"]="Không bao giờ",
["Plan"]="Gói",
["Member"]="Thành viên",
["Home"]="Trang chủ",
["Main"]="Chính",
["Misc"]="Khác",
["Features"]="Tính năng",
["Error"]="Lỗi",
["Yes"]="Có",
["No"]="Không",
["OK"]="OK",
["ROLES"]="VAI TRÒ",
["ACTIVE TASKS"]="TÁC VỤ ĐANG CHẠY",
["No active toggles"]="Không có nút bật nào",
["Moving effect"]="Hiệu ứng chuyển động",
["Dim background"]="Làm tối nền",
["Blur background"]="Làm mờ nền",
["Name"]="Tên",
["Auto-translate custom text"]="Tự dịch văn bản tùy chỉnh",
["Config name"]="Tên cấu hình",
["None"]="Không",
},
["ja"]={
["Settings"]="設定",
["UI Settings"]="UI設定",
["Search"]="検索",
["Search..."]="検索...",
["No results"]="結果なし",
["Cancel"]="キャンセル",
["Confirm"]="確認",
["Close"]="閉じる",
["Save"]="保存",
["Load"]="読み込み",
["Delete"]="削除",
["Apply"]="適用",
["Reset"]="リセット",
["Language"]="言語",
["Notifications"]="通知",
["No notifications"]="通知なし",
["Effects"]="エフェクト",
["Interface"]="インターフェース",
["Themes"]="テーマ",
["Configs"]="コンフィグ",
["Copied"]="コピーしました",
["Success"]="成功",
["Warning"]="警告",
["Failed"]="失敗",
["Enable"]="有効にする",
["Disable"]="無効にする",
["Show"]="表示",
["Hide"]="非表示",
["Previous"]="前へ",
["Next"]="次へ",
["Dashboard"]="ダッシュボード",
["Stats"]="統計",
["Server list"]="サーバー一覧",
["Join Server"]="サーバーに参加",
["Transparent"]="透明",
["Low graphics"]="低画質",
["Censor username"]="ユーザー名を隠す",
["Are you sure?"]="よろしいですか？",
["Key accepted"]="キーが承認されました",
["Time left"]="残り時間",
["Never"]="無期限",
["Plan"]="プラン",
["Member"]="メンバー",
["Home"]="ホーム",
["Main"]="メイン",
["Misc"]="その他",
["Features"]="機能",
["Error"]="エラー",
["Yes"]="はい",
["No"]="いいえ",
["OK"]="OK",
["ROLES"]="ロール",
["ACTIVE TASKS"]="実行中のタスク",
["No active toggles"]="有効なトグルなし",
["Moving effect"]="動くエフェクト",
["Dim background"]="背景を暗くする",
["Blur background"]="背景をぼかす",
["Name"]="名前",
["Auto-translate custom text"]="カスタムテキストを自動翻訳",
["Config name"]="コンフィグ名",
["None"]="なし",
},
["ko"]={
["Settings"]="설정",
["UI Settings"]="UI 설정",
["Search"]="검색",
["Search..."]="검색...",
["No results"]="결과 없음",
["Cancel"]="취소",
["Confirm"]="확인",
["Close"]="닫기",
["Save"]="저장",
["Load"]="불러오기",
["Delete"]="삭제",
["Apply"]="적용",
["Reset"]="초기화",
["Language"]="언어",
["Notifications"]="알림",
["No notifications"]="알림 없음",
["Effects"]="효과",
["Interface"]="인터페이스",
["Themes"]="테마",
["Configs"]="설정 파일",
["Copied"]="복사됨",
["Success"]="성공",
["Warning"]="경고",
["Failed"]="실패",
["Enable"]="활성화",
["Disable"]="비활성화",
["Show"]="표시",
["Hide"]="숨기기",
["Previous"]="이전",
["Next"]="다음",
["Dashboard"]="대시보드",
["Stats"]="통계",
["Server list"]="서버 목록",
["Join Server"]="서버 참가",
["Transparent"]="투명",
["Low graphics"]="저사양 그래픽",
["Censor username"]="사용자 이름 가리기",
["Are you sure?"]="정말입니까?",
["Key accepted"]="키 승인됨",
["Time left"]="남은 시간",
["Never"]="없음",
["Plan"]="플랜",
["Member"]="멤버",
["Home"]="홈",
["Main"]="메인",
["Misc"]="기타",
["Features"]="기능",
["Error"]="오류",
["Yes"]="예",
["No"]="아니오",
["OK"]="확인",
["ROLES"]="역할",
["ACTIVE TASKS"]="실행 중인 작업",
["No active toggles"]="켜진 토글 없음",
["Moving effect"]="움직이는 효과",
["Dim background"]="배경 어둡게",
["Blur background"]="배경 흐리게",
["Name"]="이름",
["Auto-translate custom text"]="사용자 텍스트 자동 번역",
["Config name"]="설정 이름",
["None"]="없음",
},
["zh-CN"]={
["Settings"]="设置",
["UI Settings"]="UI设置",
["Search"]="搜索",
["Search..."]="搜索...",
["No results"]="无结果",
["Cancel"]="取消",
["Confirm"]="确认",
["Close"]="关闭",
["Save"]="保存",
["Load"]="加载",
["Delete"]="删除",
["Apply"]="应用",
["Reset"]="重置",
["Language"]="语言",
["Notifications"]="通知",
["No notifications"]="没有通知",
["Effects"]="特效",
["Interface"]="界面",
["Themes"]="主题",
["Configs"]="配置",
["Copied"]="已复制",
["Success"]="成功",
["Warning"]="警告",
["Failed"]="失败",
["Enable"]="启用",
["Disable"]="禁用",
["Show"]="显示",
["Hide"]="隐藏",
["Previous"]="上一页",
["Next"]="下一页",
["Dashboard"]="仪表盘",
["Stats"]="统计",
["Server list"]="服务器列表",
["Join Server"]="加入服务器",
["Transparent"]="透明",
["Low graphics"]="低画质",
["Censor username"]="隐藏用户名",
["Are you sure?"]="你确定吗？",
["Key accepted"]="密钥已接受",
["Time left"]="剩余时间",
["Never"]="永不",
["Plan"]="套餐",
["Member"]="成员",
["Home"]="首页",
["Main"]="主要",
["Misc"]="杂项",
["Features"]="功能",
["Error"]="错误",
["Yes"]="是",
["No"]="否",
["OK"]="确定",
["ROLES"]="角色",
["ACTIVE TASKS"]="活动任务",
["No active toggles"]="没有开启的开关",
["Moving effect"]="动态特效",
["Dim background"]="背景变暗",
["Blur background"]="背景模糊",
["Name"]="名称",
["Auto-translate custom text"]="自动翻译自定义文本",
["Config name"]="配置名称",
["None"]="无",
},
}
local state={code="en",lang="en",auto=true,attached=false,offline=0,sent=0,prov=1}
local cache={}
local inst=setmetatable({},{__mode="k"})
local roots={}
local rootConns={}
local pending={}
local queue={}
local queued={}
local listeners={}
local skip={}
local folder="GaleUI"
local saveAt=0
local fileOk=writefile~=nil and readfile~=nil and isfile~=nil

for _,l in ipairs(LIST)do
if l[1]~="auto"then skip[l[2]]=true end
end

function M.SkipAdd(s)
if type(s)=="string"and s~=""then skip[s]=true end
end

function M.System()
local id
pcall(function()id=Players.LocalPlayer.LocaleId end)
if type(id)~="string"or id==""then
pcall(function()id=game:GetService"LocalizationService".RobloxLocaleId end)
end
id=tostring(id or"en"):lower()
local p=id:match"^(%a+)"or"en"
if p=="zh"then return"zh-CN"end
for _,l in ipairs(LIST)do
if l[1]==p then return p end
end
return"en"
end

function M.Code()return state.code end
function M.Lang()return state.lang end
function M.OnChange(fn)table.insert(listeners,fn)end
function M.SetAuto(v)
state.auto=v~=false
if state.auto and state.lang~="en"then M.Refresh()end
end
function M.GetAuto()return state.auto end
function M.Add(code,t)
DICT[code]=DICT[code]or{}
for k,v in next,t do DICT[code][k]=v end
if state.lang==code then M.Refresh()end
end

local function Dir()
if not fileOk then return nil end
pcall(function()
if makefolder and isfolder and not isfolder(folder)then makefolder(folder)end
end)
return folder
end

local function LoadCache(lang)
if cache[lang]then return end
cache[lang]={}
local d=Dir()
if not d then return end
local p=d.."/lang_"..lang..".json"
pcall(function()
if isfile(p)then
local t=HttpService:JSONDecode(readfile(p))
if type(t)=="table"then
for k,v in next,t do if v==k then t[k]=nil end end
cache[lang]=t
end
end
end)
end

local function SaveCache()
local lang=state.lang
local c=cache[lang]
if not c or not fileOk then return end
local my=os.clock()
saveAt=my
task.delay(2,function()
if saveAt~=my then return end
local d=Dir()
if not d then return end
pcall(function()writefile(d.."/lang_"..lang..".json",HttpService:JSONEncode(c))end)
end)
end

local function SavePref()
local d=Dir()
if not d then return end
pcall(function()writefile(d.."/language.txt",state.code..(state.auto and""or"|noauto"))end)
end

function M.LoadPref()
local d=Dir()
if not d then return nil end
local ok,r=pcall(function()
local p=d.."/language.txt"
if isfile(p)then return readfile(p)end
end)
if ok and type(r)=="string"and r~=""then
local code,flag=r:match"^([^|]+)|?(.*)$"
return code,flag~="noauto"
end
return nil
end

local function Template(core)
local nums={}
local tpl=core:gsub("%d+",function(n)
nums[#nums+1]=n
return"0"
end)
return tpl,nums
end

local function Fill(t,nums)
if#nums==0 then return t end
local n=0
t:gsub("0",function()n=n+1 end)
if n~=#nums then return nil end
local i=0
return(t:gsub("0",function()
i=i+1
return nums[i]
end))
end

local function PlayerName(core)
if Players:FindFirstChild(core)then return true end
for _,p in ipairs(Players:GetPlayers())do
if p.DisplayName==core then return true end
end
return false
end

local function Online(core,tpl)
if#core>110 or#core<3 then return false end
if not core:find"%a%a%a"then return false end
if not core:find"%l"then return false end
if core:find"://"or core:find"rbx"or core:find"%l%u"or core:find"[_{}\\]"then return false end
if tpl:match"^%u+$"and#tpl<=5 then return false end
return true
end

local function Lookup(core)
local lang=state.lang
if lang=="en"then return nil end
local d=DICT[lang]
if d and d[core]then return d[core]end
local tpl,nums=Template(core)
if d and d[tpl]then
local r=Fill(d[tpl],nums)
if r then return r end
end
local c=cache[lang]
if c and c[tpl]then
local r=Fill(c[tpl],nums)
if r then return r end
return nil
end
return nil,tpl
end

local function Queue(tpl,o)
if not state.auto or state.offline>=3 or state.sent>=1500 then return end
if skip[tpl]then return end
local p=pending[tpl]
if not p then
p=setmetatable({},{__mode="k"})
pending[tpl]=p
end
p[o]=true
if not queued[tpl]then
queued[tpl]=true
table.insert(queue,tpl)
end
end

local function Translate(s,o)
if state.lang=="en"then return nil end
if type(s)~="string"or s==""then return nil end
if#s>200 or s:find"<"or not s:find"%a"then return nil end
if o.Name=="GaleNoTr"or o:GetAttribute"NoTr"then return nil end
local pre,core,post=s:match"^(%s*)(.-)(%s*)$"
if core==""or skip[core]then return nil end
local t,tpl=Lookup(core)
if t then return pre..t..post end
if tpl and state.auto and Online(core,tpl)and not PlayerName(core)then
Queue(tpl,o)
end
return nil
end

local function SetText(o,info)
local out=Translate(info.o,o)
if out and out~=info.o then
info.t=out
if o.Text~=out then o.Text=out end
else
info.t=nil
if o.Text~=info.o then o.Text=info.o end
end
end

local function SetHolder(o,info)
local out=Translate(info.po,o)
if out and out~=info.po then
info.pt=out
if o.PlaceholderText~=out then o.PlaceholderText=out end
else
info.pt=nil
if o.PlaceholderText~=info.po then o.PlaceholderText=info.po end
end
end

local function Track(o)
if inst[o]then return end
local text=o:IsA"TextLabel"or o:IsA"TextButton"
local box=o:IsA"TextBox"
if not(text or box)then return end
local info={c={}}
inst[o]=info
table.insert(info.c,o.Destroying:Connect(function()inst[o]=nil end))
if text then
info.o=o.Text
SetText(o,info)
table.insert(info.c,o:GetPropertyChangedSignal"Text":Connect(function()
local cur=o.Text
if cur==info.t then return end
info.o=cur
SetText(o,info)
end))
end
if box then
info.po=o.PlaceholderText
SetHolder(o,info)
table.insert(info.c,o:GetPropertyChangedSignal"PlaceholderText":Connect(function()
local cur=o.PlaceholderText
if cur==info.pt then return end
info.po=cur
SetHolder(o,info)
end))
end
end

local function Detach()
for o,info in next,inst do
for _,c in ipairs(info.c)do c:Disconnect()end
pcall(function()
if info.t and o.Text==info.t then o.Text=info.o end
if info.pt and o.PlaceholderText==info.pt then o.PlaceholderText=info.po end
end)
end
table.clear(inst)
for _,c in ipairs(rootConns)do c:Disconnect()end
table.clear(rootConns)
state.attached=false
end

local function Attach()
if state.attached then return end
state.attached=true
for _,r in ipairs(roots)do
if r and r.Parent then
table.insert(rootConns,r.DescendantAdded:Connect(function(d)
if state.lang~="en"then Track(d)end
end))
for _,d in ipairs(r:GetDescendants())do Track(d)end
end
end
end

function M.Refresh()
for o,info in next,inst do
pcall(function()
if info.o~=nil then
if o.Text~=info.t then info.o=o.Text end
SetText(o,info)
end
if info.po~=nil then
if o.PlaceholderText~=info.pt then info.po=o.PlaceholderText end
SetHolder(o,info)
end
end)
end
end

local function Fire()
for _,f in ipairs(listeners)do pcall(f,state.code,state.lang)end
end

function M.AddRoot(r)
if r then
table.insert(roots,r)
if state.attached then
table.insert(rootConns,r.DescendantAdded:Connect(function(d)
if state.lang~="en"then Track(d)end
end))
for _,d in ipairs(r:GetDescendants())do Track(d)end
end
end
end

function M.Set(code,noSave)
code=code or"en"
local eff=code=="auto"and M.System()or code
local ok=false
for _,l in ipairs(LIST)do
if l[1]==code then ok=true end
end
if not ok then return end
state.code=code
if eff==state.lang then
if not noSave then SavePref()end
Fire()
return
end
state.lang=eff
table.clear(pending)
table.clear(queue)
table.clear(queued)
if eff=="en"then
Detach()
else
LoadCache(eff)
if state.attached then M.Refresh()else Attach()end
end
if not noSave then SavePref()end
Fire()
end

local function Http(url)
local ok,r=pcall(function()return game:HttpGet(url)end)
if ok and type(r)=="string"and#r>0 then return r end
local req=(syn and syn.request)or(http and http.request)or http_request or request
if req then
local ok2,res=pcall(req,{Url=url,Method="GET"})
if ok2 and type(res)=="table"and type(res.Body)=="string"and#res.Body>0 and(res.StatusCode==nil or res.StatusCode==200)then
return res.Body
end
end
return nil
end

local function Split(full,batch)
local out={}
for line in(full.."\n"):gmatch"(.-)\n"do
out[#out+1]=(line:gsub("\r",""))
end
if#out~=#batch then return nil end
return out
end

local function Dec(body)
local ok,d=pcall(function()return HttpService:JSONDecode(body)end)
if ok and type(d)=="table"then return d end
end

local Providers={
function(lang,batch)
local q=table.concat(batch,"\n")
local body=Http("https://translate.googleapis.com/translate_a/single?client=gtx&sl=en&dt=t&tl="..lang.."&q="..HttpService:UrlEncode(q))
local d=body and Dec(body)
if not d or type(d[1])~="table"then return nil end
local parts={}
for _,seg in ipairs(d[1])do
if type(seg)=="table"and type(seg[1])=="string"then parts[#parts+1]=seg[1]end
end
local res=Split(table.concat(parts),batch)
if res or#batch==1 then return res end
local out={}
for i,s in ipairs(batch)do
local b1=Http("https://translate.googleapis.com/translate_a/single?client=gtx&sl=en&dt=t&tl="..lang.."&q="..HttpService:UrlEncode(s))
local d1=b1 and Dec(b1)
if not d1 or type(d1[1])~="table"then return nil end
local ps={}
for _,seg in ipairs(d1[1])do
if type(seg)=="table"and type(seg[1])=="string"then ps[#ps+1]=seg[1]end
end
out[i]=table.concat(ps)
end
return out
end,
function(lang,batch)
local l=lang:match"^(%a+)"
local q=table.concat(batch,"\n")
local body=Http("https://lingva.ml/api/v1/en/"..l.."/"..HttpService:UrlEncode(q))
local d=body and Dec(body)
if not d or type(d.translation)~="string"then return nil end
return Split(d.translation,batch)
end,
function(lang,batch)
local out={}
for i,s in ipairs(batch)do
local body=Http("https://api.mymemory.translated.net/get?q="..HttpService:UrlEncode(s).."&langpair=en|"..lang)
local d=body and Dec(body)
local r=d and type(d.responseData)=="table"and d.responseData.translatedText
if type(r)~="string"or r==""or r:find"MYMEMORY"then return nil end
out[i]=r
end
return out
end,
}

local function Fetch(lang,batch)
local n=#Providers
for k=0,n-1 do
local i=(state.prov+k-1)%n+1
local ok,out=pcall(Providers[i],lang,batch)
if ok and out then
state.prov=i
return out
end
end
return nil
end

task.spawn(function()
while not state.dead do
task.wait(0.4)
if state.lang~="en"and state.auto and#queue>0 and state.offline<3 then
local lang=state.lang
local batch={}
local size=0
while#queue>0 and size<600 and#batch<12 do
local tpl=table.remove(queue,1)
batch[#batch+1]=tpl
size=size+#tpl+1
end
local out=Fetch(lang,batch)
if state.lang~=lang then
for _,t in ipairs(batch)do queued[t]=nil end
elseif out then
state.offline=0
state.sent=state.sent+#batch
LoadCache(lang)
for i,tpl in ipairs(batch)do
local r=out[i]
if r==nil or r==""then r=tpl end
cache[lang][tpl]=r
queued[tpl]=nil
local p=pending[tpl]
pending[tpl]=nil
if p then
for o in next,p do
local info=inst[o]
if info and info.o and o.Parent then pcall(SetText,o,info)end
end
end
end
SaveCache()
else
state.offline=state.offline+1
for _,tpl in ipairs(batch)do
queued[tpl]=nil
task.delay(90,function()
if state.lang==lang and not queued[tpl]then
queued[tpl]=true
table.insert(queue,tpl)
end
end)
end
if state.offline>=3 then
if M.OnOffline then pcall(M.OnOffline)end
task.delay(90,function()state.offline=0 end)
end
end
end
end
end)

function M.Stop()
state.dead=true
Detach()
end

function M.T(s)
if type(s)~="string"then return s end
local pre,core,post=s:match"^(%s*)(.-)(%s*)$"
if core==""then return s end
local t=Lookup(core)
if t then return pre..t..post end
return s
end

return M
end

function a.stb()
local Creator=a.load'd'
local New,Tween=Creator.New,Creator.Tween
local Q,O=Enum.EasingStyle.Quint,Enum.EasingDirection.Out
local M={}
local function PadTop(f)
local p=f:FindFirstChildOfClass"UIPadding"
return p and p.PaddingTop.Offset or 0
end
local Subs=setmetatable({},{__mode="k"})

local function Setup(tab,win,ui)
local main=tab.UIElements and tab.UIElements.Main
if main and Subs[main]then return Subs[main]end
local canvas=tab.UIElements and tab.UIElements.ContainerFrameCanvas
local cf=tab.UIElements and tab.UIElements.ContainerFrame
if not(main and canvas and cf)then return nil end
local head=main:FindFirstChild"Frame"
if not head then return nil end
local function S()return ui.UIScale or 1 end
local sub={items={},open=false,collapsedBar=win._sbCollapsed==true}
Subs[main]=sub
local function Off()return sub.collapsedBar or win._subOff==true end
local function Hid()return Off()or sub.closed==true end

local clip=New("Frame",{
Name="GaleSub",BackgroundTransparency=1,ClipsDescendants=true,Size=UDim2.new(1,0,0,0),Visible=false,Parent=main,
})
local list=New("Frame",{
Name="List",BackgroundTransparency=1,Position=UDim2.fromOffset(0,0),Size=UDim2.new(1,0,0,0),AutomaticSize="Y",Parent=clip,
},{
New("UIListLayout",{FillDirection="Vertical",SortOrder="LayoutOrder",Padding=UDim.new(0,2)}),
New("UIPadding",{PaddingLeft=UDim.new(0,16),PaddingTop=UDim.new(0,4),PaddingBottom=UDim.new(0,4)}),
})
local line=New("Frame",{
Name="Line",BackgroundTransparency=0.82,BorderSizePixel=0,Position=UDim2.fromOffset(9,6),Size=UDim2.new(0,1,1,-12),Parent=clip,
ThemeTag={BackgroundColor3="TabTextActive"},
})
local bar=New("Frame",{
Name="Bar",BorderSizePixel=0,AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.fromOffset(3,14),Position=UDim2.fromOffset(9.5,16),
BackgroundTransparency=1,Parent=clip,ThemeTag={BackgroundColor3="TabTextActive"},
},{New("UICorner",{CornerRadius=UDim.new(1,0)})})

local chev=Creator.Image("chevron-down","gale_tab_chev",0,win.Folder,"Tab",true)
chev.Size=UDim2.fromOffset(14,14)
chev.AnchorPoint=Vector2.new(1,0.5)
chev.Visible=false
chev.Parent=main
pcall(function()Creator.SetThemeTag(chev.ImageLabel,{ImageColor3="TabIconActive"})end)
local hit=New("TextButton",{
Name="Hit",Text="",BackgroundTransparency=1,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(30,30),ZIndex=10,Parent=chev,
})
chev.ImageLabel.ImageTransparency=0.35

local function HeadH()return head.AbsoluteSize.Y/S()end
local function Place()
clip.Position=UDim2.fromOffset(0,HeadH()+2)
chev.Position=UDim2.new(1,-4,0,HeadH()/2)
end
Place()
head:GetPropertyChangedSignal"AbsoluteSize":Connect(Place)

local function Full()
local n=#sub.items
return n>0 and n*26+(n-1)*2+8 or 0
end
local function Apply(on,instant)
sub.open=on
local h=on and not Hid() and Full()or 0
if on and not Hid() then clip.Visible=true end
chev.Visible=#sub.items>0 and not Off()
Tween(chev.ImageLabel,0.25,{Rotation=on and not sub.closed and 180 or 0},Q,O):Play()
if instant then
clip.Size=UDim2.new(1,0,0,h)
if h==0 then clip.Visible=false end
return
end
local t=Tween(clip,0.32,{Size=UDim2.new(1,0,0,h)},Q,O)
t:Play()
t.Completed:Connect(function()
if not sub.open or Hid()then clip.Visible=false end
end)
end
sub.Apply=Apply
hit.MouseButton1Click:Connect(function()
if not sub.open then return end
sub.closed=not sub.closed
Apply(true)
end)

local function Refit()
if sub.open and not Hid() then
clip.Visible=true
Tween(clip,0.2,{Size=UDim2.new(1,0,0,Full())},Q,O):Play()
end
end
sub.Refit=Refit
list:GetPropertyChangedSignal"AbsoluteSize":Connect(Refit)

local function MoveBar(it,instant)
if not it then
Tween(bar,0.2,{BackgroundTransparency=1},Q,O):Play()
return
end
local y=(it.btn.AbsolutePosition.Y-clip.AbsolutePosition.Y+it.btn.AbsoluteSize.Y/2)/S()
if instant then
bar.Position=UDim2.fromOffset(9.5,y)
bar.BackgroundTransparency=0
else
Tween(bar,0.22,{Position=UDim2.fromOffset(9.5,y),BackgroundTransparency=0},Q,O):Play()
end
end

local function Mark(it,instant)
if sub.active==it then return end
sub.active=it
for _,o in ipairs(sub.items)do
Tween(o.btn,0.2,{TextTransparency=o==it and 0 or 0.45},Q,O):Play()
end
MoveBar(it,instant)
end
sub.Mark=Mark

local last=0
local function Spy()
if not sub.open or Hid()or#sub.items==0 then return end
local now=os.clock()
if now-last<0.06 then return end
last=now
local top=cf.AbsolutePosition.Y+(PadTop(cf)+30)*S()
local pick=sub.items[1]
for _,o in ipairs(sub.items)do
if o.slot.Parent and o.slot.AbsolutePosition.Y<=top then pick=o end
end
if cf.CanvasPosition.Y+cf.AbsoluteWindowSize.Y>=cf.AbsoluteCanvasSize.Y-4 and cf.CanvasPosition.Y>0 then
pick=sub.items[#sub.items]
end
Mark(pick)
end
cf:GetPropertyChangedSignal"CanvasPosition":Connect(Spy)
cf:GetPropertyChangedSignal"AbsoluteCanvasSize":Connect(function()task.defer(Spy)end)

canvas:GetPropertyChangedSignal"Visible":Connect(function()
if canvas.Visible then
Apply(true)
task.delay(0.05,function()last=0 Spy()end)
else
Apply(false)
end
end)

if win._onCollapse==nil then
win._subs={}
win._onCollapse=function(on)
for _,s in ipairs(win._subs)do
s.collapsedBar=on
s.Apply(s.open,true)
end
end
end
table.insert(win._subs,sub)

return sub
end

function M.Reg(tab,el,slot,win,ui)
if not tab or not tab.UIElements then return end
local sub=Setup(tab,win,ui)
if not sub then return end
local list=tab.UIElements.Main.GaleSub.List
local cf=tab.UIElements.ContainerFrame
local it={slot=slot,el=el}
local btn=New("TextButton",{
Name="Item",LayoutOrder=#sub.items+1,AutoButtonColor=false,BackgroundTransparency=1,Size=UDim2.new(1,0,0,26),
Text=tostring(el.Title or"Container"),TextSize=13,TextXAlignment="Left",TextTransparency=0.45,TextTruncate="AtEnd",
FontFace=Font.new(Creator.Font,Enum.FontWeight.Medium),Parent=list,
ThemeTag={TextColor3="TabTextActive"},
},{New("UIPadding",{PaddingLeft=UDim.new(0,10),PaddingRight=UDim.new(0,6)})})
it.btn=btn
table.insert(sub.items,it)
btn.MouseEnter:Connect(function()
if sub.active~=it then Tween(btn,0.12,{TextTransparency=0.2},Enum.EasingStyle.Quad,O):Play()end
end)
btn.MouseLeave:Connect(function()
if sub.active~=it then Tween(btn,0.18,{TextTransparency=0.45},Enum.EasingStyle.Quad,O):Play()end
end)
btn.Active=true
btn.ZIndex=5
local lastGo=0
local function Go()
local now=os.clock()
if now-lastGo<0.25 then return end
lastGo=now
local okG,errG=pcall(function()
local s=ui.UIScale or 1
local y=(slot.AbsolutePosition.Y-cf.AbsolutePosition.Y)/s+cf.CanvasPosition.Y-PadTop(cf)-4
sub.Mark(it)
game:GetService"TweenService":Create(cf,TweenInfo.new(0.45,Q,O),{CanvasPosition=Vector2.new(0,math.max(0,y))}):Play()
end)
if not okG then warn("[ GaleUI ] tab list click: "..tostring(errG))end
end
btn.Activated:Connect(Go)
btn.InputBegan:Connect(function(i)
if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then Go()end
end)
el.SubTitleLabel=btn
local canvas=tab.UIElements.ContainerFrameCanvas
if canvas.Visible then
sub.open=true
sub.Refit()
sub.Apply(true)
end
end

return M
end

function a._()

return{
Elements={
Paragraph=a.load'D',
Button=a.load'E',
Toggle=a.load'H',
Slider=a.load'I',
ProgressBar=a.load'J',
Keybind=a.load'K',
Input=a.load'L',
Dropdown=a.load'O',
Code=a.load'R',
Colorpicker=a.load'S',
Section=a.load'T',
Divider=a.load'M',
Space=a.load'U',
Image=a.load'V',
Group=a.load'W',
HStack=a.load'X',
VStack=a.load'Y',
Viewport=a.load'Z',
Performance=a.load'af',
Dashboard=a.load'ag',
Columns=a.load'ah',
TabBox=a.load'ai',
Container=a.load'aj',
ToggleKeybind=a.load'H',
Table=a.load'tb',
InfoList=a.load'il',

},
Load=function(aa,af,ai,ak,al,am,an,ao,ap)
for aq,ar in next,ai do
aa[aq]=function(as,at)
at=at or{}
at.Tab=ap or aa
at.ParentType=aa.__type
at.ParentTable=aa
at.Index=#aa.Elements+1
at.GlobalIndex=#ak.AllElements+1
at.Parent=af
at.Window=ak
at.WindUI=al
at.UIScale=ao
at.ElementsModule=an
if at.Flag==nil and ak.AutoFlag~=false and typeof(at.Title)=="string"and at.Title~=""and({Toggle=1,ToggleKeybind=1,Slider=1,Dropdown=1,Input=1,Colorpicker=1,Keybind=1})[aq]then
ak._fc=ak._fc or{}
local fk=aq..":"..at.Title
ak._fc[fk]=(ak._fc[fk]or 0)+1
at.Flag=ak._fc[fk]>1 and fk.."#"..ak._fc[fk]or fk
end
ak._lastEl=os.clock()
local kbOn=at.Keybind~=nil or aq=="ToggleKeybind"
if kbOn and ak._KBRefresh and type(at.Callback)=="function"then
local cb0=at.Callback
at.Callback=function(...)
local r=cb0(...)
ak._KBRefresh()
return r
end
end
local popFn
if aq=="Toggle"or aq=="ToggleKeybind"then
local cbT=type(at.Callback)=="function"and at.Callback or function()end
at.Callback=function(...)
if popFn then popFn()end
return cbT(...)
end
end
local au,av=ar:New(at)
pcall(function()
if popFn==nil and(aq=="Toggle"or aq=="ToggleKeybind")and av and av.ToggleFrame then
local sw=av.ToggleFrame.UIElements.Main:FindFirstChild("ToggleFrame",true)
if sw then
local sc=Instance.new"UIScale"
sc.Parent=sw
local Cr0=a.load'd'
popFn=function()
sc.Scale=0.8
Cr0.Tween(sc,0.5,{Scale=1},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
end
end
end
end)
if kbOn and ak._KB and aq~="Keybind"then pcall(ak._KB,av,at)end
if(aq=="Toggle"or aq=="ToggleKeybind")and not at.NoTask then
ak._TG=ak._TG or{}
table.insert(ak._TG,{El=av,Cfg=at})
end

if at.Flag and typeof(at.Flag)=="string"then
if ak.CurrentConfig then
ak.CurrentConfig:Register(at.Flag,av)

if ak.PendingConfigData and ak.PendingConfigData[at.Flag]then
local aw=ak.PendingConfigData[at.Flag]

local ax=ak.ConfigManager
if ax.Parser[aw.__type]then
task.defer(function()
local ay,az=pcall(function()
ax.Parser[aw.__type].Load(av,aw)
end)

if ay then
ak.PendingConfigData[at.Flag]=nil
else
warn(
"[ GaleUI ] Failed to apply pending config for '"
..at.Flag
.."': "
..tostring(az)
)
end
end)
end
end
else
ak.PendingFlags=ak.PendingFlags or{}
ak.PendingFlags[at.Flag]=av
end
ak._reg=ak._reg or{}
ak._def=ak._def or{}
ak._reg[at.Flag]=av
pcall(function()
local P=ak.ConfigManager and ak.ConfigManager.Parser
if P and P[av.__type]then ak._def[at.Flag]=P[av.__type].Save(av)end
end)
end

local aw
for ax,ay in next,av do
if typeof(ay)=="table"and ax~="ElementFrame"and ax:match"Frame$"then
aw=ay
break
end
end

if aw then
av.ElementFrame=aw.UIElements.Main
function av.SetTitle(ax,ay)
return aw.SetTitle and aw:SetTitle(ay)
end
function av.SetDesc(ax,ay)
return aw.SetDesc and aw:SetDesc(ay)
end
function av.SetImage(ax,ay,az)
return aw.SetImage and aw:SetImage(ay,az)
end
function av.SetThumbnail(ax,ay,az)
return aw.SetThumbnail and aw:SetThumbnail(ay,az)
end
function av.Highlight(ax)
aw:Highlight()
end
function av.Destroy(ax)
aw:Destroy()

table.remove(ak.AllElements,at.GlobalIndex)
table.remove(aa.Elements,at.Index)
table.remove(ap.Elements,at.Index)
aa:UpdateAllElementShapes(aa)
end
end

ak.AllElements[at.Index]=av
aa.Elements[at.Index]=av
if ap then
ap.Elements[at.Index]=av
end

if ak.NewElements then
aa:UpdateAllElementShapes(aa)
end

if am then
am(av,aa.Elements)
end
return av
end
end
function aa.UpdateAllElementShapes(aq,ar)
for as,at in next,ar.Elements do
local au
for av,aw in pairs(at)do
if typeof(aw)=="table"and av:match"Frame$"then
au=aw
break
end
end

if not au and at.UpdateShape then
au=at
end

if au then

au.Index=as
if au.UpdateShape then

au.UpdateShape(ar)
end
end
end
end
end,
}end function a.aa()

local aa=(cloneref or clonereference or function(aa)
return aa
end)

local af=game:GetService"Players"

aa(game:GetService"UserInputService")
local ai=af.LocalPlayer:GetMouse()

local ak=a.load'd'
local al=ak.New

local am=a.load'B'.New
local an=a.load'x'.New



local ao={


Tabs={},
Containers={},
SelectedTab=nil,
TabCount=0,
ToolTipParent=nil,
TabHighlight=nil,

OnChangeFunc=function(ao)end,
}

function ao.Init(ap,aq,ar,as)
Window=ap
WindUI=aq
ao.ToolTipParent=ar
ao.TabHighlight=as
return ao
end

function ao.New(ap,aq)
local ar={
__type="Tab",
Title=ap.Title or"Tab",
Desc=ap.Desc,
Icon=ap.Icon,
IconColor=ap.IconColor,
IconShape=ap.IconShape,
IconThemed=ap.IconThemed,
Locked=ap.Locked,
ShowTabTitle=ap.ShowTabTitle,
TabTitleAlign=ap.TabTitleAlign or"Left",
CustomEmptyPage=(ap.CustomEmptyPage and next(ap.CustomEmptyPage)~=nil)and ap.CustomEmptyPage
or{Icon="lucide:frown",IconSize=48,Title="This tab is Empty",Desc=nil},
Border=ap.Border,
Selected=false,
Index=nil,
Parent=ap.Parent,
UIElements={},
Elements={},
ContainerFrame=nil,
UICorner=Window.UICorner-(Window.UIPadding/2),

Gap=Window.NewElements and 1 or 6,

TabPaddingX=4+(Window.UIPadding/2),
TabPaddingY=3+(Window.UIPadding/2),
TitlePaddingY=0,
}









if ar.IconShape then
ar.TabPaddingX=2+(Window.UIPadding/4)
ar.TabPaddingY=2+(Window.UIPadding/4)
ar.TitlePaddingY=2+(Window.UIPadding/4)
end

ao.TabCount=ao.TabCount+1

local as=ao.TabCount
ar.Index=as

ar.UIElements.Main=ak.NewRoundFrame(ar.UICorner,"Squircle",{
BackgroundTransparency=1,
Size=UDim2.new(1,-7,0,0),
AutomaticSize="Y",
Parent=ap.Parent,
ThemeTag={
ImageColor3="TabBackground",
},
ImageTransparency=1,
},{
ak.NewRoundFrame(ar.UICorner-1,"Glass-1.4",{
Size=UDim2.new(1,1,1,1),
ThemeTag={
ImageColor3="TabBorder",
},
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ImageTransparency=1,
Name="Outline",
},{













}),
ak.NewRoundFrame(ar.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="Frame",
},{
al("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,2+(Window.UIPadding/2)),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
al("TextLabel",{
Text=ar.Title,
ThemeTag={
TextColor3="TabTitle",
},
TextTransparency=not ar.Locked and 0.4 or 0.7,
TextSize=15,
Size=UDim2.new(1,0,0,0),
FontFace=Font.new(ak.Font,Enum.FontWeight.Medium),
TextWrapped=true,
RichText=true,
AutomaticSize="Y",
LayoutOrder=2,
TextXAlignment="Left",
BackgroundTransparency=1,
},{
al("UIPadding",{
PaddingTop=UDim.new(0,ar.TitlePaddingY),


PaddingBottom=UDim.new(0,ar.TitlePaddingY),
}),
}),
al("UIPadding",{
PaddingTop=UDim.new(0,ar.TabPaddingY),
PaddingLeft=UDim.new(0,ar.TabPaddingX),
PaddingRight=UDim.new(0,ar.TabPaddingX),
PaddingBottom=UDim.new(0,ar.TabPaddingY),
}),
}),
},true)

local at=0
local au
local av

if ar.Icon then
au=ak.Image(
ar.Icon,
ar.Icon..":"..ar.Title,
0,
Window.Folder,
ar.__type,
ar.IconColor and false or true,
ar.IconThemed,
"TabIcon"
)
au.Size=UDim2.new(0,16,0,16)
if ar.IconColor then
au.ImageLabel.ImageColor3=ar.IconColor
end
if not ar.IconShape then
au.Parent=ar.UIElements.Main.Frame
ar.UIElements.Icon=au
au.ImageLabel.ImageTransparency=not ar.Locked and 0 or 0.7
at=-18-(Window.UIPadding/2)
ar.UIElements.Main.Frame.TextLabel.Size=UDim2.new(1,at,0,0)
elseif ar.IconColor then
ak.NewRoundFrame(
ar.IconShape~="Circle"and(ar.UICorner+5-(2+(Window.UIPadding/4)))or 9999,
"Squircle",
{
Size=UDim2.new(0,26,0,26),
ImageColor3=ar.IconColor,
Parent=ar.UIElements.Main.Frame,
},
{
au,
ak.NewRoundFrame(
ar.IconShape~="Circle"and(ar.UICorner+5-(2+(Window.UIPadding/4)))or 9999,
"Glass-1.4",
{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="White",
},
ImageTransparency=0,
Name="Outline",
},
{













}
),
}
)
au.AnchorPoint=Vector2.new(0.5,0.5)
au.Position=UDim2.new(0.5,0,0.5,0)
au.ImageLabel.ImageTransparency=0
au.ImageLabel.ImageColor3=ak.GetTextColorForHSB(ar.IconColor,0.68)
at=-28-(Window.UIPadding/2)
ar.UIElements.Main.Frame.TextLabel.Size=UDim2.new(1,at,0,0)
end

av=
ak.Image(ar.Icon,ar.Icon..":"..ar.Title,0,Window.Folder,ar.__type,true,ar.IconThemed)
av.Size=UDim2.new(0,16,0,16)
av.ImageLabel.ImageTransparency=not ar.Locked and 0 or 0.7
at=-30




end

ar.UIElements.ContainerFrame=al("ScrollingFrame",{
Size=UDim2.new(1,0,1,ar.ShowTabTitle and-((Window.UIPadding*2.4)+12)or 0),
BackgroundTransparency=1,
ScrollBarThickness=0,
ElasticBehavior="Never",
CanvasSize=UDim2.new(0,0,0,0),
AnchorPoint=Vector2.new(0,1),
Position=UDim2.new(0,0,1,0),
AutomaticCanvasSize="Y",

ScrollingDirection="Y",
},{
al("UIPadding",{
PaddingTop=UDim.new(0,not Window.HidePanelBackground and 20 or 10),
PaddingLeft=UDim.new(0,not Window.HidePanelBackground and 20 or 10),
PaddingRight=UDim.new(0,not Window.HidePanelBackground and 20 or 10),
PaddingBottom=UDim.new(0,not Window.HidePanelBackground and 20 or 10),
}),
al("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,ar.Gap),
HorizontalAlignment="Center",
}),
})





ar.UIElements.ContainerFrameCanvas=al("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Visible=false,
Parent=Window.UIElements.MainBar,
ZIndex=5,
},{
ar.UIElements.ContainerFrame,
al("Frame",{
Size=UDim2.new(1,-14,1,-14),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,
Name="ScrollSliderHolder",
}),
al("Frame",{
Size=UDim2.new(1,0,0,((Window.UIPadding*2.4)+12)),
BackgroundTransparency=1,
Visible=ar.ShowTabTitle or false,
Name="TabTitle",
},{
av,
al("TextLabel",{
Text=ar.Title,
ThemeTag={
TextColor3="Text",
},
TextSize=20,
TextTransparency=0.1,
Size=UDim2.new(0,0,1,0),
FontFace=Font.new(ak.Font,Enum.FontWeight.SemiBold),

RichText=true,
LayoutOrder=2,
TextXAlignment="Left",
BackgroundTransparency=1,
AutomaticSize="X",
}),
al("TextLabel",{
Text=ar.Desc or"",
Visible=ar.Desc~=nil and ar.Desc~="",
ThemeTag={TextColor3="Text"},
TextSize=13,
TextTransparency=0.55,
Size=UDim2.new(0,0,1,0),
FontFace=Font.new(ak.Font,Enum.FontWeight.Medium),
LayoutOrder=3,
TextXAlignment="Left",
BackgroundTransparency=1,
AutomaticSize="X",
}),
al("UIPadding",{
PaddingTop=UDim.new(0,20),
PaddingLeft=UDim.new(0,20),
PaddingRight=UDim.new(0,20),
PaddingBottom=UDim.new(0,20),
}),
al("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,10),
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment=ar.TabTitleAlign,
}),
}),
al("Frame",{
Size=UDim2.new(1,0,0,1),
BackgroundTransparency=0.9,
ThemeTag={
BackgroundColor3="Text",
},
Position=UDim2.new(0,0,0,((Window.UIPadding*2.4)+12)),
Visible=ar.ShowTabTitle or false,
}),
})

ao.Containers[as]=ar.UIElements.ContainerFrameCanvas
ao.Tabs[as]=ar

ar.ContainerFrame=ar.UIElements.ContainerFrameCanvas

ak.AddSignal(ar.UIElements.Main.MouseButton1Click,function()
if not ar.Locked then
ao:SelectTab(as)
end
end)

if Window.ScrollBarEnabled then
an(
ar.UIElements.ContainerFrame,
ar.UIElements.ContainerFrameCanvas.ScrollSliderHolder,
Window,
4,
WindUI
)
end

local aw
local ax
local ay
local az=false


if ar.Desc then
ak.AddSignal(ar.UIElements.Main.InputBegan,function()
az=true
ax=task.spawn(function()
task.wait(0.35)
if az and not aw then
aw=am(ar.Desc,ao.ToolTipParent,true)
aw.Container.AnchorPoint=Vector2.new(0.5,0.5)

local function updatePosition()
if aw then
aw.Container.Position=UDim2.new(0,ai.X,0,ai.Y-4)
end
end

updatePosition()
ay=ai.Move:Connect(updatePosition)
aw:Open()
end
end)
end)
end

ak.AddSignal(ar.UIElements.Main.MouseEnter,function()
if not ar.Locked then
ak.SetThemeTag(ar.UIElements.Main.Frame,{
ImageTransparency="TabBackgroundHoverTransparency",
ImageColor3="TabBackgroundHover",
},0.1)
end
end)
ak.AddSignal(ar.UIElements.Main.InputEnded,function()
if ar.Desc then
az=false
if ax then
task.cancel(ax)
ax=nil
end
if ay then
ay:Disconnect()
ay=nil
end
if aw then
aw:Close()
aw=nil
end
end

if not ar.Locked then
ak.SetThemeTag(ar.UIElements.Main.Frame,{
ImageTransparency="TabBorderTransparency",
},0.1)
end
end)

function ar.ScrollToTheElement(aA,aB)
ar.UIElements.ContainerFrame.ScrollingEnabled=false

ak.Tween(ar.UIElements.ContainerFrame,0.45,{
CanvasPosition=Vector2.new(
0,
ar.Elements[aB].ElementFrame.AbsolutePosition.Y
-ar.UIElements.ContainerFrame.AbsolutePosition.Y
-ar.UIElements.ContainerFrame.UIPadding.PaddingTop.Offset
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

task.spawn(function()
task.wait(0.48)

if ar.Elements[aB].Highlight then
ar.Elements[aB]:Highlight()
end
ar.UIElements.ContainerFrame.ScrollingEnabled=true
end)

return ar
end



local aA=a.load'_'

aA.Load(
ar,
ar.UIElements.ContainerFrame,
aA.Elements,
Window,
WindUI,
nil,
aA,
aq,
ar
)

function ar.LockAll(aB)

for b,d in next,Window.AllElements do
if d.Tab and d.Tab.Index and d.Tab.Index==ar.Index and d.Lock then
d:Lock()
end
end
end
function ar.UnlockAll(aB)
for b,d in next,Window.AllElements do
if d.Tab and d.Tab.Index and d.Tab.Index==ar.Index and d.Unlock then
d:Unlock()
end
end
end
function ar.GetLocked(aB)
local b={}

for d,f in next,Window.AllElements do
if f.Tab and f.Tab.Index and f.Tab.Index==ar.Index and f.Locked==true then
table.insert(b,f)
end
end

return b
end
function ar.GetUnlocked(aB)
local b={}

for d,f in next,Window.AllElements do
if f.Tab and f.Tab.Index and f.Tab.Index==ar.Index and f.Locked==false then
table.insert(b,f)
end
end

return b
end

function ar.Select(aB)
return ao:SelectTab(ar.Index)
end

task.spawn(function()
local aB
if ar.CustomEmptyPage.Icon then
aB=
ak.Image(ar.CustomEmptyPage.Icon,ar.CustomEmptyPage.Icon,0,"Temp","EmptyPage",true)
aB.Size=
UDim2.fromOffset(ar.CustomEmptyPage.IconSize or 48,ar.CustomEmptyPage.IconSize or 48)
end

local b=al("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,-Window.UIElements.Main.Main.Topbar.AbsoluteSize.Y),
Parent=ar.UIElements.ContainerFrame,
},{
al("UIListLayout",{
Padding=UDim.new(0,8),
SortOrder="LayoutOrder",
VerticalAlignment="Center",
HorizontalAlignment="Center",
FillDirection="Vertical",
}),











aB,
ar.CustomEmptyPage.Title and al("TextLabel",{
AutomaticSize="XY",
Text=ar.CustomEmptyPage.Title,
ThemeTag={
TextColor3="Text",
},
TextSize=18,
TextTransparency=0.5,
BackgroundTransparency=1,
FontFace=Font.new(ak.Font,Enum.FontWeight.Medium),
})or nil,
ar.CustomEmptyPage.Desc and al("TextLabel",{
AutomaticSize="XY",
Text=ar.CustomEmptyPage.Desc,
ThemeTag={
TextColor3="Text",
},
TextSize=15,
TextTransparency=0.65,
BackgroundTransparency=1,
FontFace=Font.new(ak.Font,Enum.FontWeight.Regular),
})or nil,
})





local d
d=ak.AddSignal(ar.UIElements.ContainerFrame.ChildAdded,function()
b.Visible=false
d:Disconnect()
end)
end)

return ar
end

function ao.OnChange(ap,aq)
ao.OnChangeFunc=aq
end

function ao.SelectTab(ap,aq)
if not ao.Tabs[aq].Locked then
ao.SelectedTab=aq

for ar,as in next,ao.Tabs do
if not as.Locked then
ak.SetThemeTag(as.UIElements.Main,{
ImageTransparency="TabBorderTransparency",
},0.15)
if as.Border then
ak.SetThemeTag(as.UIElements.Main.Outline,{
ImageTransparency="TabBorderTransparency",
},0.15)
end
ak.SetThemeTag(as.UIElements.Main.Frame.TextLabel,{
TextTransparency="TabTextTransparency",
TextColor3="TabTitle",
},0.15)
if as.UIElements.Icon and not as.IconColor then
ak.SetThemeTag(as.UIElements.Icon.ImageLabel,{
ImageTransparency="TabIconTransparency",
ImageColor3="TabIcon",
},0.15)
end
as.Selected=false
end
end
ak.SetThemeTag(ao.Tabs[aq].UIElements.Main,{
ImageColor3="TabBackgroundActive",
ImageTransparency="TabBackgroundActiveTransparency",
},0.15)
if ao.Tabs[aq].Border then
ak.SetThemeTag(ao.Tabs[aq].UIElements.Main.Outline,{
ImageTransparency="TabBorderTransparencyActive",
},0.15)
end
ak.SetThemeTag(ao.Tabs[aq].UIElements.Main.Frame.TextLabel,{
TextTransparency="TabTextTransparencyActive",
TextColor3="TabTextActive",
},0.15)
if ao.Tabs[aq].UIElements.Icon and not ao.Tabs[aq].IconColor then
ak.SetThemeTag(ao.Tabs[aq].UIElements.Icon.ImageLabel,{
ImageTransparency="TabIconTransparencyActive",
ImageColor3="TabIconActive",
},0.15)
end
ao.Tabs[aq].Selected=true

task.spawn(function()
for ar,as in next,ao.Containers do
as.AnchorPoint=Vector2.new(0,0.05)
as.Visible=false
end
ao.Containers[aq].Visible=true
local ar=game:GetService"TweenService"

local as=TweenInfo.new(0.15,Enum.EasingStyle.Quart,Enum.EasingDirection.Out)
local at=ar:Create(ao.Containers[aq],as,{
AnchorPoint=Vector2.new(0,0),
})
at:Play()
end)

ao.OnChangeFunc(aq)
end
end

return ao end function a.ab()

local aa={}


local af=a.load'd'
local ai=af.New
local ak=af.Tween

local al=a.load'aa'

function aa.New(am,an,ao,ap,aq)
local ar={
Title=am.Title or"Section",
Icon=am.Icon,
IconThemed=am.IconThemed,
Opened=am.Opened~=false,

HeaderSize=42,
IconSize=18,

Expandable=false,
}

local as
if ar.Icon then
as=af.Image(
ar.Icon,
ar.Icon,
0,
ao,
"Section",
true,
ar.IconThemed,
"TabSectionIcon"
)

as.Size=UDim2.new(0,ar.IconSize,0,ar.IconSize)
as.ImageLabel.ImageTransparency=.25
end

local at=ai("Frame",{
Size=UDim2.new(0,ar.IconSize,0,ar.IconSize),
BackgroundTransparency=1,
Visible=false
},{
ai("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Image=af.Icon"chevrons-up-down"[1],
ImageRectSize=af.Icon"chevrons-up-down"[2].ImageRectSize,
ImageRectOffset=af.Icon"chevrons-up-down"[2].ImageRectPosition,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=.7,
})
})

local au=ai("Frame",{
Size=UDim2.new(1,0,0,ar.HeaderSize),
BackgroundTransparency=1,
Parent=an,
ClipsDescendants=true,
},{
ai("TextButton",{
Size=UDim2.new(1,0,0,ar.HeaderSize),
BackgroundTransparency=1,
Text="",
},{
as,
ai("TextLabel",{
Text=ar.Title,
TextXAlignment="Left",
Size=UDim2.new(
1,
as and(-ar.IconSize-10)*2
or(-ar.IconSize-10),

1,
0
),
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(af.Font,Enum.FontWeight.SemiBold),
TextSize=14,
BackgroundTransparency=1,
TextTransparency=.7,

TextWrapped=true
}),
ai("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
Padding=UDim.new(0,10)
}),
at,
ai("UIPadding",{
PaddingLeft=UDim.new(0,11),
PaddingRight=UDim.new(0,11),
})
}),
ai("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
Name="Content",
Visible=true,
Position=UDim2.new(0,0,0,ar.HeaderSize)
},{
ai("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,aq.Gap),
VerticalAlignment="Bottom",
}),
})
})


function ar.Tab(av,aw)
if not ar.Expandable then
ar.Expandable=true
at.Visible=true
end
aw.Parent=au.Content
return al.New(aw,ap)
end

function ar.Open(av)
if ar.Expandable then
ar.Opened=true
ak(au,0.33,{
Size=UDim2.new(1,0,0,ar.HeaderSize+(au.Content.AbsoluteSize.Y/ap))
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

ak(at.ImageLabel,0.1,{Rotation=180},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end
function ar.Close(av)
if ar.Expandable then
ar.Opened=false
ak(au,0.26,{
Size=UDim2.new(1,0,0,ar.HeaderSize)
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ak(at.ImageLabel,0.1,{Rotation=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end

af.AddSignal(au.TextButton.MouseButton1Click,function()
if ar.Expandable then
if ar.Opened then
ar:Close()
else
ar:Open()
end
end
end)

af.AddSignal(au.Content.UIListLayout:GetPropertyChangedSignal"AbsoluteContentSize",function()
if ar.Opened then
ar:Open()
end
end)

if ar.Opened then
task.spawn(function()
task.wait()
ar:Open()
end)
end



return ar
end


return aa end function a.ac()
return{
Tab="table-of-contents",
Paragraph="type",
Button="square-mouse-pointer",
Toggle="toggle-right",
Slider="sliders-horizontal",
Keybind="command",
Input="text-cursor-input",
Dropdown="chevrons-up-down",
Code="terminal",
Colorpicker="palette",
Performance="activity",
Dashboard="layout-dashboard",
Columns="columns-2",
TabBox="layout-list",
Container="box",
Table="table",
InfoList="list",
}end function a.ad()
local aa=(cloneref or clonereference or function(aa)
return aa
end)

aa(game:GetService"UserInputService")

local af={
Margin=8,
Padding=9,
}

local ai=a.load'd'
local ak=ai.New
local al=ai.Tween

function af.new(am,an,ao)
local ap={
IconSize=18,
Padding=14,
Radius=22,
Width=400,
MaxHeight=380,

Icons=a.load'ac',
}

local aq=ak("TextBox",{
Text="",
PlaceholderText="Search...",
ThemeTag={
PlaceholderColor3="Placeholder",
TextColor3="Text",
},
Size=UDim2.new(1,-((ap.IconSize*2)+(ap.Padding*2)),0,0),
AutomaticSize="Y",
ClipsDescendants=true,
ClearTextOnFocus=false,
BackgroundTransparency=1,
TextXAlignment="Left",
FontFace=Font.new(ai.Font,Enum.FontWeight.Regular),
TextSize=18,
})

local ar=ak("ImageLabel",{
Image=ai.Icon"x"[1],
ImageRectSize=ai.Icon"x"[2].ImageRectSize,
ImageRectOffset=ai.Icon"x"[2].ImageRectPosition,
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=0.1,
Size=UDim2.new(0,ap.IconSize,0,ap.IconSize),
},{
ak("TextButton",{
Size=UDim2.new(1,8,1,8),
BackgroundTransparency=1,
Active=true,
ZIndex=999999999,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Text="",
}),
})

local as=ak("ScrollingFrame",{
Size=UDim2.new(1,0,0,0),
AutomaticCanvasSize="Y",
ScrollingDirection="Y",
ElasticBehavior="Never",
ScrollBarThickness=0,
CanvasSize=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
Visible=false,
},{
ak("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
ak("UIPadding",{
PaddingTop=UDim.new(0,ap.Padding),
PaddingLeft=UDim.new(0,ap.Padding),
PaddingRight=UDim.new(0,ap.Padding),
PaddingBottom=UDim.new(0,ap.Padding),
}),
})

local at=ai.NewRoundFrame(ap.Radius,"Squircle",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="WindowSearchBarBackground",
},
ImageTransparency=0,
},{
ai.NewRoundFrame(ap.Radius,"Squircle",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,

Visible=false,
ThemeTag={
ImageColor3="White",
},
ImageTransparency=1,
Name="Frame",
},{
ak("Frame",{
Size=UDim2.new(1,0,0,46),
BackgroundTransparency=1,
},{








ak("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ak("ImageLabel",{
Image=ai.Icon"search"[1],
ImageRectSize=ai.Icon"search"[2].ImageRectSize,
ImageRectOffset=ai.Icon"search"[2].ImageRectPosition,
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=0.1,
Size=UDim2.new(0,ap.IconSize,0,ap.IconSize),
}),
aq,
ar,
ak("UIListLayout",{
Padding=UDim.new(0,ap.Padding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ak("UIPadding",{
PaddingLeft=UDim.new(0,ap.Padding),
PaddingRight=UDim.new(0,ap.Padding),
}),
}),
}),
ak("Frame",{
BackgroundTransparency=1,
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
Name="Results",
},{
ak("Frame",{
Size=UDim2.new(1,0,0,1),
ThemeTag={
BackgroundColor3="Outline",
},
BackgroundTransparency=0.9,
Visible=false,
}),
as,
ak("UISizeConstraint",{
MaxSize=Vector2.new(ap.Width,ap.MaxHeight),
}),
}),
ak("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
}),
})

local au=ak("Frame",{
Size=UDim2.new(0,ap.Width,0,0),
AutomaticSize="Y",
Parent=an,
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
Visible=false,

ZIndex=99999999,
},{
ak("UIScale",{
Scale=0.9,
}),
at,















})

local function CreateSearchTab(av,aw,ax,ay,az,aA)
local aB=ak("TextButton",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=ay or nil,
},{
ai.NewRoundFrame(ap.Radius-11,"Squircle",{
Size=UDim2.new(1,0,0,0),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),

ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="Main",
},{
ai.NewRoundFrame(ap.Radius-11,"Glass-1",{
Size=UDim2.new(1,0,1,0),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ThemeTag={
ImageColor3="White",
},
ImageTransparency=1,
Name="Outline",
},{








ak("UIPadding",{
PaddingTop=UDim.new(0,ap.Padding-2),
PaddingLeft=UDim.new(0,ap.Padding),
PaddingRight=UDim.new(0,ap.Padding),
PaddingBottom=UDim.new(0,ap.Padding-2),
}),
ak("ImageLabel",{
Image=ai.Icon(ax)[1],
ImageRectSize=ai.Icon(ax)[2].ImageRectSize,
ImageRectOffset=ai.Icon(ax)[2].ImageRectPosition,
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=0.1,
Size=UDim2.new(0,ap.IconSize,0,ap.IconSize),
}),
ak("Frame",{
Size=UDim2.new(1,-ap.IconSize-ap.Padding,0,0),
BackgroundTransparency=1,
},{
ak("TextLabel",{
Text=av,
ThemeTag={
TextColor3="Text",
},
TextSize=17,
BackgroundTransparency=1,
TextXAlignment="Left",
FontFace=Font.new(ai.Font,Enum.FontWeight.Medium),
Size=UDim2.new(1,0,0,0),
TextTruncate="AtEnd",
AutomaticSize="Y",
Name="Title",
}),
ak("TextLabel",{
Text=aw or"",
Visible=aw and true or false,
ThemeTag={
TextColor3="Text",
},
TextSize=15,
TextTransparency=0.3,
BackgroundTransparency=1,
TextXAlignment="Left",
FontFace=Font.new(ai.Font,Enum.FontWeight.Medium),
Size=UDim2.new(1,0,0,0),
TextTruncate="AtEnd",
AutomaticSize="Y",
Name="Desc",
})or nil,
ak("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Vertical",
}),
}),
ak("UIListLayout",{
Padding=UDim.new(0,ap.Padding),
FillDirection="Horizontal",
}),
}),
},true),
ak("Frame",{
Name="ParentContainer",
Size=UDim2.new(1,-ap.Padding,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Visible=az,

},{
ai.NewRoundFrame(99,"Squircle",{
Size=UDim2.new(0,2,1,0),
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=0.9,
}),
ak("Frame",{
Size=UDim2.new(1,-ap.Padding-2,0,0),
Position=UDim2.new(0,ap.Padding+2,0,0),
BackgroundTransparency=1,
},{
ak("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
}),
}),
ak("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
HorizontalAlignment="Right",
}),
})



aB.Main.Size=UDim2.new(
1,
0,
0,
aB.Main.Outline.Frame.Desc.Visible
and(((ap.Padding-2)*2)+aB.Main.Outline.Frame.Title.TextBounds.Y+6+aB.Main.Outline.Frame.Desc.TextBounds.Y)
or(((ap.Padding-2)*2)+aB.Main.Outline.Frame.Title.TextBounds.Y)
)

ai.AddSignal(aB.Main.MouseEnter,function()
al(aB.Main,0.04,{ImageTransparency=0.95}):Play()

end)
ai.AddSignal(aB.Main.InputEnded,function()
al(aB.Main,0.08,{ImageTransparency=1}):Play()

end)
ai.AddSignal(aB.Main.MouseButton1Click,function()
if aA then
aA()
end
end)

return aB
end

local function ContainsText(av,aw)
if not aw or aw==""then
return false
end

if not av or av==""then
return false
end

local ax=string.lower(av)
local ay=string.lower(aw)

return string.find(ax,ay,1,true)~=nil
end

local function Search(av)
if not av or av==""then
return{}
end

local aw={}
for ax,ay in next,am.Tabs do
local az=ContainsText(ay.Title or"",av)
local aA={}

for aB,b in next,ay.Elements do
if b.__type~="Section"then
local d=ContainsText(b.Title or"",av)
local f=ContainsText(b.Desc or"",av)

if d or f then
aA[aB]={
Title=b.Title,
Desc=b.Desc,
Original=b,
__type=b.__type,
Index=aB,
}
end
end
end

if az or next(aA)~=nil then
aw[ax]={
Tab=ay,
Title=ay.Title,
Icon=ay.Icon,
Elements=aA,
}
end
end
return aw
end

ai.AddSignal(as.UIListLayout:GetPropertyChangedSignal"AbsoluteContentSize",function()

al(as,0.06,{
Size=UDim2.new(
1,
0,
0,
math.clamp(
as.UIListLayout.AbsoluteContentSize.Y+(ap.Padding*2),
0,
ap.MaxHeight
)
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()






end)

function ap.Open(av)
task.spawn(function()
at.Frame.Visible=true
au.Visible=true
al(au.UIScale,0.12,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)
end

function ap.Close(av,aw)
task.spawn(function()
ao()
at.Frame.Visible=false
al(au.UIScale,0.12,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

task.wait(0.12)
au.Visible=false
if aw then
au:Destroy()
end
end)
end

ai.AddSignal(ar.TextButton.MouseButton1Click,function()
ap:Close(true)
end)

ap:Open()

function ap.Search(av,aw)
aw=aw or""

local ax=Search(aw)

as.Visible=true
at.Frame.Results.Frame.Visible=true
for ay,az in next,as:GetChildren()do
if az.ClassName~="UIListLayout"and az.ClassName~="UIPadding"then
az:Destroy()
end
end

if ax and next(ax)~=nil then
for ay,az in next,ax do
local aA=ap.Icons.Tab
local aB=CreateSearchTab(az.Title,nil,aA,as,true,function()
ap:Close()
am:SelectTab(ay)
end)
if az.Elements and next(az.Elements)~=nil then
for b,d in next,az.Elements do
local f=ap.Icons[d.__type]
CreateSearchTab(
d.Title,
d.Desc,
f,
aB:FindFirstChild"ParentContainer"and aB.ParentContainer.Frame
or nil,
false,
function()
ap:Close()
am:SelectTab(ay)
if az.Tab.ScrollToTheElement then

az.Tab:ScrollToTheElement(d.Index)
end

end
)

end
end
end
elseif aw~=""then
ak("TextLabel",{
Size=UDim2.new(1,0,0,70),
Text="No results found",
TextSize=16,
ThemeTag={
TextColor3="Text",
},
TextTransparency=0.2,
BackgroundTransparency=1,
FontFace=Font.new(ai.Font,Enum.FontWeight.Medium),
Parent=as,
Name="NotFound",
})
else
as.Visible=false
at.Frame.Results.Frame.Visible=false
end
end

ai.AddSignal(aq:GetPropertyChangedSignal"Text",function()
ap:Search(aq.Text)
end)

return ap
end

return af end function a.ae()



local aa=(cloneref or clonereference or function(aa)
return aa
end)

local af=aa(game:GetService"UserInputService")
local ai=aa(game:GetService"RunService")
local ak=aa(game:GetService"Players")

local al=workspace.CurrentCamera

local am=a.load't'

local an=a.load'd'
local ao=an.New
local ap=an.Tween


local aq=a.load'w'.New
local ar=a.load'm'.New
local as=a.load'x'.New
local at=a.load'y'

local au=a.load'z'



return function(av)
local aw={
Title=av.Title or"UI Library",
Author=av.Author,
Icon=av.Icon or"rbxassetid://103875081318049",
IconSize=av.IconSize or 22,
IconThemed=av.IconThemed,
IconRadius=av.IconRadius or 0,
Folder=av.Folder,
Resizable=av.Resizable~=false,
Background=av.Background,
BackgroundImageTransparency=av.BackgroundImageTransparency or 0,
ShadowTransparency=av.ShadowTransparency or 0.6,
User=av.User or{},
Footer=av.Footer or{},
Topbar=av.Topbar or{Height=52,ButtonsType="Mac"},

Size=av.Size,

MinSize=av.MinSize or Vector2.new(560,350),
MaxSize=av.MaxSize or Vector2.new(850,560),

TopBarButtonIconSize=av.TopBarButtonIconSize,

ToggleKey=av.ToggleKey,
ElementsRadius=av.ElementsRadius,
Radius=av.Radius or 16,
Transparent=av.Transparent or false,
HideSearchBar=av.HideSearchBar~=false,
ScrollBarEnabled=av.ScrollBarEnabled or false,
SideBarWidth=av.SideBarWidth or 200,
Acrylic=av.Acrylic or false,
NewElements=av.NewElements or false,
IgnoreAlerts=av.IgnoreAlerts or false,
HidePanelBackground=av.HidePanelBackground or false,
AutoScale=av.AutoScale~=false,
OpenButton=av.OpenButton,
DragFrameSize=160,

Position=UDim2.new(0.5,0,0.5,0),
UICorner=16,
UIPadding=14,
UIElements={},
CanDropdown=true,
Closed=false,
Parent=av.Parent,
Destroyed=false,
IsFullscreen=false,
CanResize=av.Resizable~=false,
IsOpenButtonEnabled=true,

CurrentConfig=nil,
ConfigManager=nil,
AcrylicPaint=nil,
CurrentTab=nil,
TabModule=nil,

OnOpenCallback=nil,
OnCloseCallback=nil,
OnDestroyCallback=nil,

IsPC=false,

Gap=5,
UISettingsPad=(av.UISettings~=false)and 44 or 0,

TopBarButtons={},
AllElements={},

ElementConfig={},

PendingFlags={},

IsToggleDragging=false,
}

aw.UICorner=aw.Radius

aw.TopBarButtonIconSize=aw.TopBarButtonIconSize or(aw.Topbar.ButtonsType=="Mac"and 11 or 16)

aw.ElementConfig={
UIPadding=(aw.NewElements and 10 or 13),
UICorner=aw.ElementsRadius or(aw.NewElements and 23 or 16),
}

local ax=aw.Size or UDim2.new(0,660,0,500)
aw.Size=UDim2.new(
ax.X.Scale,
math.clamp(ax.X.Offset,aw.MinSize.X,aw.MaxSize.X),
ax.Y.Scale,
math.clamp(ax.Y.Offset,aw.MinSize.Y,aw.MaxSize.Y)
)

if aw.Topbar=={}then
aw.Topbar={Height=52,ButtonsType="Mac"}
end

if not ai:IsStudio()and aw.Folder and writefile then
if not isfolder("GaleUI/"..aw.Folder)then
makefolder("GaleUI/"..aw.Folder)
end
if not isfolder("GaleUI/"..aw.Folder.."/assets")then
makefolder("GaleUI/"..aw.Folder.."/assets")
end
if not isfolder(aw.Folder)then
makefolder(aw.Folder)
end
if not isfolder(aw.Folder.."/assets")then
makefolder(aw.Folder.."/assets")
end
end

local ay=ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
})

if aw.Folder then
aw.ConfigManager=au:Init(aw)
end

if aw.Acrylic then local
az=am.AcrylicPaint{UseAcrylic=aw.Acrylic}

aw.AcrylicPaint=az
end

local az=ao("Frame",{
Size=UDim2.new(0,32,0,32),
Position=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,
ZIndex=99,
Active=true,
},{
ao("ImageLabel",{
Size=UDim2.new(0,96,0,96),
BackgroundTransparency=1,
Image="rbxassetid://120997033468887",
Position=UDim2.new(0.5,-16,0.5,-16),
AnchorPoint=Vector2.new(0.5,0.5),
ImageTransparency=1,
}),
})
local aA=an.NewRoundFrame(aw.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
ImageColor3=Color3.new(0,0,0),
ZIndex=98,
Active=false,
},{
ao("ImageLabel",{
Size=UDim2.new(0,70,0,70),
Image=an.Icon"expand"[1],
ImageRectOffset=an.Icon"expand"[2].ImageRectPosition,
ImageRectSize=an.Icon"expand"[2].ImageRectSize,
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ImageTransparency=1,
}),
})

local aB=an.NewRoundFrame(aw.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
ImageColor3=Color3.new(0,0,0),
ZIndex=999,
Active=false,
})









aw.UIElements.SideBar=ao("ScrollingFrame",{
Size=UDim2.new(
1,
aw.ScrollBarEnabled and-3-(aw.UIPadding/2)or 0,
1,
not aw.HideSearchBar and-45 or 0
),
Position=UDim2.new(0,0,1,0),
AnchorPoint=Vector2.new(0,1),
BackgroundTransparency=1,
ScrollBarThickness=0,
ElasticBehavior="Never",
CanvasSize=UDim2.new(0,0,0,0),
AutomaticCanvasSize="Y",
ScrollingDirection="Y",
ClipsDescendants=true,
VerticalScrollBarPosition="Left",
},{
ao("Frame",{
BackgroundTransparency=1,
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
Name="Frame",
},{
ao("UIPadding",{



PaddingBottom=UDim.new(0,aw.UIPadding/2),
}),
ao("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,aw.Gap),
}),
}),
ao("UIPadding",{

PaddingLeft=UDim.new(0,aw.UIPadding/2),
PaddingRight=UDim.new(0,aw.UIPadding/2),
PaddingBottom=UDim.new(0,aw.UIPadding/2),
}),

})

aw.UIElements.SideBarContainer=ao("Frame",{
Size=UDim2.new(
0,
aw.SideBarWidth,
1,
(aw.User.Enabled and-aw.Topbar.Height-42-(aw.UIPadding*2)or-aw.Topbar.Height)-aw.UISettingsPad
),
Position=UDim2.new(0,0,0,aw.Topbar.Height),
BackgroundTransparency=1,
Visible=true,
},{
ao("Frame",{
Name="Content",
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,not aw.HideSearchBar and-45-aw.UIPadding or-aw.UIPadding/2),
Position=UDim2.new(0,0,1,-aw.UIPadding/2),
AnchorPoint=Vector2.new(0,1),
}),
aw.UIElements.SideBar,
})

if aw.ScrollBarEnabled then
as(
aw.UIElements.SideBar,
aw.UIElements.SideBarContainer.Content,
aw,
3,
av.WindUI
)
end

aw.UIElements.MainBar=ao("Frame",{
Size=UDim2.new(1,-aw.UIElements.SideBarContainer.AbsoluteSize.X,1,-aw.Topbar.Height),
Position=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(1,1),
BackgroundTransparency=1,
},{
an.NewRoundFrame(aw.UICorner-(aw.UIPadding/2),"Squircle",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="PanelBackground",
ImageTransparency="PanelBackgroundTransparency",
},


ZIndex=3,
Name="Background",
Visible=not aw.HidePanelBackground,
}),
ao("UIPadding",{

PaddingLeft=UDim.new(0,aw.UIPadding/2),
PaddingRight=UDim.new(0,aw.UIPadding/2),
PaddingBottom=UDim.new(0,aw.UIPadding/2),
}),
})

local b=ao("ImageLabel",{
Image="rbxassetid://8992230677",
ThemeTag={
ImageColor3="WindowShadow",

},
ImageTransparency=1,
Size=UDim2.new(1,100,1,100),
Position=UDim2.new(0,-50,0,-50),
ScaleType="Slice",
SliceCenter=Rect.new(99,99,99,99),
BackgroundTransparency=1,
ZIndex=-999999999999999,
Name="Blur",
})

if af.TouchEnabled and not af.KeyboardEnabled then
aw.IsPC=false
elseif af.KeyboardEnabled then
aw.IsPC=true
else
aw.IsPC=nil
end







local d
if aw.User then
local function GetUserThumb()local
f=ak:GetUserThumbnailAsync(
aw.User.Anonymous and 1 or ak.LocalPlayer.UserId,
Enum.ThumbnailType.HeadShot,
Enum.ThumbnailSize.Size420x420
)
return f
end

d=ao("TextButton",{
Size=UDim2.new(
0,
aw.UIElements.SideBarContainer.AbsoluteSize.X-(aw.UIPadding/2),
0,
42+aw.UIPadding
),
Position=UDim2.new(0,aw.UIPadding/2,1,-(aw.UIPadding/2)-aw.UISettingsPad),
AnchorPoint=Vector2.new(0,1),
BackgroundTransparency=1,
Visible=aw.User.Enabled or false,
},{
an.NewRoundFrame(aw.UICorner-(aw.UIPadding/2),"SquircleOutline",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="Outline",
},{
ao("UIGradient",{
Rotation=78,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
},
}),
}),
an.NewRoundFrame(aw.UICorner-(aw.UIPadding/2),"Squircle",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="UserIcon",
},{
ao("ImageLabel",{
Image=GetUserThumb(),
BackgroundTransparency=1,
Size=UDim2.new(0,42,0,42),
ThemeTag={
BackgroundColor3="Text",
},
BackgroundTransparency=0.93,
},{
ao("UICorner",{
CornerRadius=UDim.new(1,0),
}),
}),
ao("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
},{
ao("TextLabel",{
Text=aw.User.Anonymous and"Anonymous"or ak.LocalPlayer.DisplayName,
TextSize=17,
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(an.Font,Enum.FontWeight.SemiBold),
AutomaticSize="Y",
BackgroundTransparency=1,
Size=UDim2.new(1,-27,0,0),
TextTruncate="AtEnd",
TextXAlignment="Left",
Name="DisplayName",
}),
ao("TextLabel",{
Text=aw.User.Anonymous and"anonymous"or ak.LocalPlayer.Name,
TextSize=15,
TextTransparency=0.6,
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(an.Font,Enum.FontWeight.Medium),
AutomaticSize="Y",
BackgroundTransparency=1,
Size=UDim2.new(1,-27,0,0),
TextTruncate="AtEnd",
TextXAlignment="Left",
Name="UserName",
}),
ao("UIListLayout",{
Padding=UDim.new(0,4),
HorizontalAlignment="Left",
}),
}),
ao("UIListLayout",{
Padding=UDim.new(0,aw.UIPadding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ao("UIPadding",{
PaddingLeft=UDim.new(0,aw.UIPadding/2),
PaddingRight=UDim.new(0,aw.UIPadding/2),
}),
}),
})

function aw.User.Enable(f)
aw.User.Enabled=true
ap(
aw.UIElements.SideBarContainer,
0.25,
{Size=UDim2.new(0,aw.SideBarWidth,1,-aw.Topbar.Height-42-(aw.UIPadding*2)-aw.UISettingsPad)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
d.Visible=true
end
function aw.User.Disable(f)
aw.User.Enabled=false
ap(
aw.UIElements.SideBarContainer,
0.25,
{Size=UDim2.new(0,aw.SideBarWidth,1,-aw.Topbar.Height-aw.UISettingsPad)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
d.Visible=false
end
function aw.User.SetAnonymous(f,g)
if g~=false then
g=true
end
aw.User.Anonymous=g
d.UserIcon.ImageLabel.Image=GetUserThumb()
d.UserIcon.Frame.DisplayName.Text=g and"Anonymous"or ak.LocalPlayer.DisplayName
d.UserIcon.Frame.UserName.Text=g and"anonymous"or ak.LocalPlayer.Name
end

if aw.User.Enabled then
aw.User:Enable()
else
aw.User:Disable()
end

if aw.User.Callback then
an.AddSignal(d.MouseButton1Click,function()
aw.User.Callback()
end)
an.AddSignal(d.MouseEnter,function()
ap(d.UserIcon,0.04,{ImageTransparency=0.95}):Play()
ap(d.Outline,0.04,{ImageTransparency=0.85}):Play()
end)
an.AddSignal(d.InputEnded,function()
ap(d.UserIcon,0.04,{ImageTransparency=1}):Play()
ap(d.Outline,0.04,{ImageTransparency=1}):Play()
end)
end
end

local f
local g

local h=false
local i

local l=typeof(aw.Background)=="string"and string.match(aw.Background,"^video:(.+)")or nil

local m=typeof(aw.Background)=="string"
and not l
and string.match(aw.Background,"^https?://.+")
or nil

local p=typeof(aw.Background)=="string"
and not l
and string.match(aw.Background,"^rbxassetid://%d+")
or nil

local function GetImageExtension(r)
if not r or typeof(r)~="string"then
return".png"
end
local u=r:match"^([^?#]+)"or r
local v=u:match"%.(%w+)$"
if v then
v=v:lower()
if v=="jpg"or v=="jpeg"or v=="png"or v=="webp"then
return"."..v
end
end
return".png"
end



if typeof(aw.Background)=="string"and l then
h=true

if string.find(l,"http")then
local r=(aw.Folder or"Temp").."/assets/."..an.SanitizeFilename(l)..".webm"
if not isfile(r)then
local u,v=pcall(function()





local u=game.HttpGet and game:HttpGet(l)
or an.Request{
Url=l,
Method="GET",
Headers={["User-Agent"]="Roblox/Exploit"},
}.Body

writefile(r,u)
end)
if not u then
warn("[ WindUI.Window.Background ] Failed to download video: "..tostring(v))
end
end

local u,v=pcall(function()
return getcustomasset(r)
end)
if not u then
warn("[ WindUI.Window.Background ] Failed to load custom asset: "..tostring(v))
end
warn"[ WindUI.Window.Background ] VideoFrame may not work with custom video"
l=v
end

i=ao("VideoFrame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Video=l,
Looped=true,
Volume=0,
},{
ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
}),
})
i:Play()
elseif m then
local r=(aw.Folder or"Temp")
.."/assets/."
..an.SanitizeFilename(m)
..GetImageExtension(m)

if isfile and not isfile(r)then
local u,v=pcall(function()
local u=game.HttpGet and game:HttpGet(m)
or an.Request{
Url=m,
Method="GET",
Headers={["User-Agent"]="Roblox/Exploit"},
}.Body

writefile(r,u)
end)

if not u then
warn("[ Window.Background ] Failed to download image: "..tostring(v))
end
end

local u,v=pcall(function()
return getcustomasset(r)
end)

if not u then
warn("[ Window.Background ] Failed to load custom asset: "..tostring(v))
end

i=ao("ImageLabel",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Image=v,
ImageTransparency=0,
ScaleType="Crop",
},{
ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
}),
})
elseif p then
i=ao("ImageLabel",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Image=p,
ImageTransparency=0,
ScaleType="Crop",
},{
ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
}),
})
elseif aw.Background then
i=ao("ImageLabel",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Image=typeof(aw.Background)=="string"and aw.Background or"",
ImageTransparency=1,
ScaleType="Crop",
},{
ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
}),
})
end

local r=an.NewRoundFrame(99,"Squircle",{
ImageTransparency=0.8,
ImageColor3=Color3.new(1,1,1),
Size=UDim2.new(0,0,0,4),
Position=UDim2.new(0.5,0,1,4),
AnchorPoint=Vector2.new(0.5,0),
},{
ao("TextButton",{
Size=UDim2.new(1,12,1,12),
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
Active=true,
ZIndex=99,
Name="Frame",
}),
})

function createAuthor(u)
return ao("TextLabel",{
Text=u,
FontFace=Font.new(an.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
TextTransparency=0.35,
AutomaticSize="XY",
Parent=aw.UIElements.Main and aw.UIElements.Main.Main.Topbar.Left.Title,
TextXAlignment="Left",
TextSize=13,
LayoutOrder=2,
ThemeTag={
TextColor3="WindowTopbarAuthor",
},
Name="Author",
})
end

local u
local v

if aw.Author then
u=createAuthor(aw.Author)
end

local x=ao("TextLabel",{
Text=aw.Title,
FontFace=Font.new(an.Font,Enum.FontWeight.SemiBold),
BackgroundTransparency=1,
AutomaticSize="XY",
Name="Title",
TextXAlignment="Left",
TextSize=16,
ThemeTag={
TextColor3="WindowTopbarTitle",
},
})

aw.UIElements.Main=ao("Frame",{
Size=UDim2.new(aw.Size.X.Scale,aw.Size.X.Offset,0,0),
Position=aw.Position,
BackgroundTransparency=1,
Parent=av.Parent,
AnchorPoint=Vector2.new(0.5,0.5),
Active=true,

},{
av.WindUI.UIScaleObj,
aw.AcrylicPaint and aw.AcrylicPaint.Frame or nil,
b,
an.NewRoundFrame(aw.UICorner,"Squircle",{
ImageTransparency=1,
Size=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Background",
ThemeTag={
ImageColor3="WindowBackground",
},

},{
i,
r,
az,
}),




ay,
aA,
aB,
ao("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Name="Main",

Visible=false,
ZIndex=97,
},{
ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
}),
aw.UIElements.SideBarContainer,
aw.UIElements.MainBar,

d,

g,
ao("Frame",{
Size=UDim2.new(1,0,0,aw.Topbar.Height),
BackgroundTransparency=1,
BackgroundColor3=Color3.fromRGB(50,50,50),
Name="Topbar",
},{
f,






ao("Frame",{
AutomaticSize="X",
Size=UDim2.new(0,0,1,0),
BackgroundTransparency=1,
Name="Left",
},{
ao("UIListLayout",{
Padding=UDim.new(0,aw.UIPadding+4),
SortOrder="LayoutOrder",
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ao("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
Name="Title",
Size=UDim2.new(0,0,1,0),
LayoutOrder=2,
},{
ao("UIListLayout",{
Padding=UDim.new(0,0),
SortOrder="LayoutOrder",
FillDirection="Vertical",
VerticalAlignment="Center",
}),
x,
u,
}),
ao("UIPadding",{
PaddingLeft=UDim.new(0,4),
}),
}),
ao("CanvasGroup",{
Size=UDim2.new(0,0,1,0),
BackgroundTransparency=1,
Name="Center",
AnchorPoint=Vector2.new(0,0.5),
Position=UDim2.new(0,0,0.5,0),
AutomaticSize="Y",
Visible=false,
},{



ao("ScrollingFrame",{
Name="Holder",
BackgroundTransparency=1,
AutomaticSize="Y",
ScrollBarThickness=0,
ScrollingDirection="X",
AutomaticCanvasSize="X",
CanvasSize=UDim2.new(0,0,0,0),
Size=UDim2.new(1,0,1,0),


},{

ao("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Left",
Padding=UDim.new(0,aw.UIPadding/2),
}),
}),
}),
ao("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
Position=UDim2.new(aw.Topbar.ButtonsType=="Default"and 1 or 0,0,0.5,0),
AnchorPoint=Vector2.new(aw.Topbar.ButtonsType=="Default"and 1 or 0,0.5),
Name="Right",
},{
ao("UIListLayout",{
Padding=UDim.new(0,aw.Topbar.ButtonsType=="Default"and 9 or 0),
FillDirection="Horizontal",
SortOrder="LayoutOrder",
}),
}),
ao("UIPadding",{
PaddingTop=UDim.new(0,aw.UIPadding),
PaddingLeft=UDim.new(
0,
aw.Topbar.ButtonsType=="Default"and aw.UIPadding or aw.UIPadding-2
),
PaddingRight=UDim.new(0,8),
PaddingBottom=UDim.new(0,aw.UIPadding),
}),
}),
}),
})

an.AddSignal(aw.UIElements.Main.Main.Topbar.Left:GetPropertyChangedSignal"AbsoluteSize",function()
local z=0
local A=aw.UIElements.Main.Main.Topbar.Right.UIListLayout.AbsoluteContentSize.X
/av.WindUI.UIScale

z=aw.UIElements.Main.Main.Topbar.Left.AbsoluteSize.X/av.WindUI.UIScale
if aw.Topbar.ButtonsType~="Default"then
z=z+A+aw.UIPadding-4
end

aw.UIElements.Main.Main.Topbar.Center.Position=
UDim2.new(0,z+(aw.UIPadding/av.WindUI.UIScale),0.5,0)
aw.UIElements.Main.Main.Topbar.Center.Size=UDim2.new(
1,
-z
-(aw.UIPadding/av.WindUI.UIScale)
-(aw.Topbar.ButtonsType=="Default"and A+aw.UIPadding or 0),
1,
0
)
end)

if aw.Topbar.ButtonsType~="Default"then
an.AddSignal(aw.UIElements.Main.Main.Topbar.Right:GetPropertyChangedSignal"AbsoluteSize",function()
aw.UIElements.Main.Main.Topbar.Left.Position=UDim2.new(
0,
(aw.UIElements.Main.Main.Topbar.Right.AbsoluteSize.X/av.WindUI.UIScale)+aw.UIPadding-4,
0,
0
)
end)
end

function aw.CreateTopbarButton(z,A,B,C,F,G,H,J)
local L=an.Image(
B,
B,
0,
aw.Folder,
"WindowTopbarIcon",
aw.Topbar.ButtonsType=="Default"and true or false,
G,
"WindowTopbarButtonIcon"
)
L.Size=aw.Topbar.ButtonsType=="Default"
and UDim2.new(0,J or aw.TopBarButtonIconSize,0,J or aw.TopBarButtonIconSize)
or UDim2.new(0,0,0,0)
L.AnchorPoint=Vector2.new(0.5,0.5)
L.Position=UDim2.new(0.5,0,0.5,0)
L.ImageLabel.ImageTransparency=aw.Topbar.ButtonsType=="Default"and 0 or 1

if aw.Topbar.ButtonsType~="Default"then
L.ImageLabel.ImageColor3=an.GetTextColorForHSB(H)
end

local M=an.NewRoundFrame(
aw.Topbar.ButtonsType=="Default"and aw.UICorner-(aw.UIPadding/2)or 999,
"Squircle",
{
Size=aw.Topbar.ButtonsType=="Default"
and UDim2.new(0,aw.Topbar.Height-16,0,aw.Topbar.Height-16)
or UDim2.new(0,14,0,14),
LayoutOrder=F or 999,


ZIndex=9999,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ImageColor3=aw.Topbar.ButtonsType~="Default"and(H or Color3.fromHex"#ff3030")or nil,
ThemeTag=aw.Topbar.ButtonsType=="Default"and{
ImageColor3="Text",
}or nil,
ImageTransparency=aw.Topbar.ButtonsType=="Default"and 1 or 0,
},
{












L,
ao("UIScale",{
Scale=1,
}),
},
true
)

local N=ao("Frame",{
Size=aw.Topbar.ButtonsType~="Default"and UDim2.new(0,24,0,24)
or UDim2.new(0,aw.Topbar.Height-16,0,aw.Topbar.Height-16),
BackgroundTransparency=1,
Parent=aw.UIElements.Main.Main.Topbar.Right,
LayoutOrder=F or 999,
},{
M,
})



aw.TopBarButtons[100-F]={
Name=A,
Object=N,
}

an.AddSignal(M.MouseButton1Click,function()
if C then
C()
end
end)
an.AddSignal(M.MouseEnter,function()
if aw.Topbar.ButtonsType=="Default"then
ap(M,0.15,{ImageTransparency=0.93}):Play()


else

ap(
L.ImageLabel,
0.1,
{ImageTransparency=0},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ap(L,0.1,{
Size=UDim2.new(
0,
J or aw.TopBarButtonIconSize,
0,
J or aw.TopBarButtonIconSize
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end)

an.AddSignal(M.MouseButton1Down,function()
ap(M.UIScale,0.2,{Scale=0.9},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)

an.AddSignal(M.MouseLeave,function()
if aw.Topbar.ButtonsType=="Default"then
ap(M,0.1,{ImageTransparency=1}):Play()


else

ap(
L.ImageLabel,
0.1,
{ImageTransparency=1},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ap(
L,
0.1,
{Size=UDim2.new(0,0,0,0)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
end)

an.AddSignal(M.InputEnded,function()
ap(M.UIScale,0.2,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()
end)

return M
end

function aw.Topbar.Button(z,A:{
Name:string,
Icon:string,
Callback:any,
LayoutOrder:number,
IconThemed:boolean,
Color:Color3,
IconSize:number,
})
return aw:CreateTopbarButton(
A.Name,
A.Icon,
A.Callback,
A.LayoutOrder or 0,
A.IconThemed,
A.Color,
A.IconSize
)
end



local z=an.Drag(
aw.UIElements.Main,
{aw.UIElements.Main.Main.Topbar,r.Frame},
function(z,A)
if not aw.Closed then
if z and A==r.Frame then
ap(r,0.1,{ImageTransparency=0.35}):Play()
else
ap(r,0.2,{ImageTransparency=0.8}):Play()
end
aw.Position=aw.UIElements.Main.Position
aw.Dragging=z
if aw.OnDrag then pcall(aw.OnDrag,z)end
end
end
)
aw.DragObj=z

if not h and aw.Background and typeof(aw.Background)=="table"then
local A=ao"UIGradient"
for B,C in next,aw.Background do
A[B]=C
end

aw.UIElements.BackgroundGradient=an.NewRoundFrame(aw.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
Parent=aw.UIElements.Main.Background,
ImageTransparency=aw.Transparent and av.WindUI.TransparencyValue or 0,
},{
A,
})
end














aw.OpenButtonMain=a.load'A'.New(aw)

task.spawn(function()
if aw.Icon then
local A=ao("Frame",{
Size=UDim2.new(0,22,0,22),
BackgroundTransparency=1,
Parent=aw.UIElements.Main.Main.Topbar.Left,
})

v=an.Image(
aw.Icon,
aw.Title,
aw.IconRadius,
aw.Folder,
"Window",
true,
aw.IconThemed,
"WindowTopbarIcon"
)
v.Parent=A
v.Size=UDim2.new(0,aw.IconSize,0,aw.IconSize)
v.Position=UDim2.new(0.5,0,0.5,0)
v.AnchorPoint=Vector2.new(0.5,0.5)

aw.OpenButtonMain:SetIcon(aw.Icon)











else
aw.OpenButtonMain:SetIcon(aw.Icon)

end
end)

function aw.SetToggleKey(A,B)
aw.ToggleKey=B
end

function aw.SetTitle(A,B)
aw.Title=B
x.Text=B
end

function aw.SetAuthor(A,B)
aw.Author=B
if not u then
u=createAuthor(aw.Author)
end

u.Text=B
end

function aw.SetSize(A,B)
if typeof(B)=="UDim2"then
aw.Size=B

ap(aw.UIElements.Main,0.08,{Size=B},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end

function aw.SetBackgroundImage(A,B)
aw.UIElements.Main.Background.ImageLabel.Image=B
end
function aw.SetBackgroundImageTransparency(A,B)
if i and i:IsA"ImageLabel"then
i.ImageTransparency=math.floor(B*10+0.5)/10
end
aw.BackgroundImageTransparency=math.floor(B*10+0.5)/10
end

function aw.SetBackgroundTransparency(A,B)
local C=math.floor(tonumber(B)*10+0.5)/10
av.WindUI.TransparencyValue=C
aw:ToggleTransparency(C>0)
end

local A
local B
an.Icon"minimize"
an.Icon"maximize"

aw:CreateTopbarButton(
"Fullscreen",
aw.Topbar.ButtonsType=="Mac"and"rbxassetid://127426072704909"or"maximize",
function()
aw:ToggleFullscreen()
end,
(aw.Topbar.ButtonsType=="Default"and 998 or 999),
true,
Color3.fromHex"#60C762",
aw.Topbar.ButtonsType=="Mac"and 9 or nil
)

local function SetSize(C)
ap(aw.UIElements.Main,0.45,{
Size=not aw.IsFullscreen and B or UDim2.new(
0,
(av.WindUI.ScreenGui.AbsoluteSize.X-20)/av.WindUI.UIScale,
0,
(av.WindUI.ScreenGui.AbsoluteSize.Y-20-52)/av.WindUI.UIScale
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

ap(
aw.UIElements.Main,
0.45,
{Position=not aw.IsFullscreen and A or UDim2.new(0.5,0,0.5,26)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end

function aw.ToggleFullscreen(C)
local F=aw.IsFullscreen

z:Set(F)

if not F then
A=aw.UIElements.Main.Position
B=aw.UIElements.Main.Size

aw.CanResize=false
else
if aw.Resizable then
aw.CanResize=true
end
end

aw.IsFullscreen=not F

SetSize(true)
end

an.AddSignal(av.WindUI.ScreenGui:GetPropertyChangedSignal"AbsoluteSize",function()
if aw.IsFullscreen then
SetSize()
end
end)

aw:CreateTopbarButton("Minimize","minus",function()
if aw.Close then
aw:Close()
end






















end,(aw.Topbar.ButtonsType=="Default"and 997 or 998),nil,Color3.fromHex"#F4C948")

function aw.OnOpen(C,F)
aw.OnOpenCallback=F
end
function aw.OnClose(C,F)
aw.OnCloseCallback=F
end
function aw.OnDestroy(C,F)
aw.OnDestroyCallback=F
end

if av.WindUI.UseAcrylic then
aw.AcrylicPaint.AddParent(aw.UIElements.Main)
end

function aw.SetIconSize(C,F)
local G
if typeof(F)=="number"then
G=UDim2.new(0,F,0,F)
aw.IconSize=F
elseif typeof(F)=="UDim2"then
G=F
aw.IconSize=F.X.Offset
end

if v then
v.Size=G
end
end

function aw.Open(C)
if aw.Destroyed then
return
end
task.spawn(function()
if aw.OnOpenCallback then
task.spawn(function()
an.SafeCallback(aw.OnOpenCallback)
end)
end

task.wait(0.06)
aw.Closed=false
do
local gm=aw.UIElements.Main:FindFirstChild"GaleMin"
if not gm then gm=Instance.new"UIScale"gm.Name="GaleMin"gm.Parent=aw.UIElements.Main end
gm.Scale=0.9
ap(gm,0.5,{Scale=1},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
end

aw.UIElements.Main.Size=UDim2.new(aw.Size.X.Scale,aw.Size.X.Offset,0,100)
do
local rp=aw._rest or aw.UIElements.Main.Position
aw._rest=nil
aw.UIElements.Main.Position=rp+UDim2.fromOffset(0,18)
ap(aw.UIElements.Main,0.55,{Position=rp},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end

ap(aw.UIElements.Main,0.8,{

Size=aw.Size,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

if aw.UIElements.BackgroundGradient then
ap(aw.UIElements.BackgroundGradient,0.2,{
ImageTransparency=0,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end

aw.UIElements.Main.Background.ImageTransparency=1
ap(aw.UIElements.Main.Background,0.4,{

ImageTransparency=aw.Transparent and av.WindUI.TransparencyValue or 0,
},Enum.EasingStyle.Exponential,Enum.EasingDirection.Out):Play()

if i then
if i:IsA"VideoFrame"then
i.Visible=true
else
ap(i,0.2,{
ImageTransparency=aw.BackgroundImageTransparency,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end

if aw.OpenButtonMain and aw.IsOpenButtonEnabled then
aw.OpenButtonMain:Visible(false)
end









ap(
b,
0.25,
{ImageTransparency=aw.ShadowTransparency},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()




ap(
r,
0.45,
{Size=UDim2.new(0,aw.DragFrameSize,0,4),ImageTransparency=0.8},
Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out
):Play()
z:Set(true)

if aw.Resizable then
ap(
az.ImageLabel,
0.45,
{ImageTransparency=0.8},
Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out
):Play()
aw.CanResize=true
end

aw.CanDropdown=true
aw.UIElements.Main.Visible=true



aw.UIElements.Main:WaitForChild"Main".Visible=true

av.WindUI:ToggleAcrylic(true)

end)
end
function aw.Close(C)
if aw.Destroyed then
return
end

local F={}

if aw.OnCloseCallback then
task.spawn(function()
an.SafeCallback(aw.OnCloseCallback)
end)
end

av.WindUI:ToggleAcrylic(false)

if aw.UIElements.Main and aw.UIElements.Main:WaitForChild"Main"then
aw.UIElements.Main.Main.Visible=false
end

aw.CanDropdown=false
aw.Closed=true

if not aw._rest then aw._rest=aw.UIElements.Main.Position end
ap(aw.UIElements.Main,0.4,{Position=aw._rest+UDim2.fromOffset(0,14)},Enum.EasingStyle.Quint,Enum.EasingDirection.In):Play()
do
local gm=aw.UIElements.Main:FindFirstChild"GaleMin"
if not gm then gm=Instance.new"UIScale"gm.Name="GaleMin"gm.Parent=aw.UIElements.Main end
ap(gm,0.34,{Scale=0.88},Enum.EasingStyle.Quint,Enum.EasingDirection.In):Play()
end
if aw.UIElements.BackgroundGradient then
ap(aw.UIElements.BackgroundGradient,0.2,{
ImageTransparency=1,
},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()
end

ap(aw.UIElements.Main.Background,0.3,{

ImageTransparency=1,
},Enum.EasingStyle.Exponential,Enum.EasingDirection.InOut):Play()








if i then
if i:IsA"VideoFrame"then
i.Visible=false
else
ap(i,0.3,{
ImageTransparency=1,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end
ap(b,0.25,{ImageTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()




ap(
r,
0.3,
{Size=UDim2.new(0,0,0,4),ImageTransparency=1},
Enum.EasingStyle.Exponential,
Enum.EasingDirection.InOut
):Play()
ap(
az.ImageLabel,
0.3,
{ImageTransparency=1},
Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out
):Play()
z:Set(false)
aw.CanResize=false

task.spawn(function()
task.wait(0.4)

if not aw.Closed then
return
end

aw.UIElements.Main.Visible=false

if aw._rest then aw.UIElements.Main.Position=aw._rest end
if aw.OpenButtonMain and not aw.Destroyed and not aw.IsPC and aw.IsOpenButtonEnabled then
aw.OpenButtonMain:Visible(true)
end
end)

function F.Destroy(G)
task.spawn(function()
if aw.OnDestroyCallback then
task.spawn(function()
an.SafeCallback(aw.OnDestroyCallback)
end)
end

if aw.AcrylicPaint and aw.AcrylicPaint.Model then
aw.AcrylicPaint.Model:Destroy()
end

aw.Destroyed=true

task.wait(0.4)

av.WindUI.ScreenGui:Destroy()
av.WindUI.NotificationGui:Destroy()
av.WindUI.DropdownGui:Destroy()
av.WindUI.TooltipGui:Destroy()

an.DisconnectAll()

return
end)
end

return F
end
function aw.Destroy(C)
return aw:Close():Destroy()
end
function aw.Toggle(C)
if aw.Closed then
aw:Open()
else
aw:Close()
end
end

function aw.ToggleTransparency(C,F)

aw.Transparent=F
av.WindUI.Transparent=F

aw.UIElements.Main.Background.ImageTransparency=F and av.WindUI.TransparencyValue or 0


end

function aw.LockAll(C)
for F,G in next,aw.AllElements do
if G.Lock then
G:Lock()
end
end
end
function aw.UnlockAll(C)
for F,G in next,aw.AllElements do
if G.Unlock then
G:Unlock()
end
end
end
function aw.GetLocked(C)
local F={}

for G,H in next,aw.AllElements do
if H.Locked then
table.insert(F,H)
end
end

return F
end
function aw.GetUnlocked(C)
local F={}

for G,H in next,aw.AllElements do
if H.Locked==false then
table.insert(F,H)
end
end

return F
end

function aw.GetUIScale(C,F)
return av.WindUI.UIScale
end

function aw.SetUIScale(C,F)
av.WindUI.UIScale=F
ap(av.WindUI.UIScaleObj,0.2,{Scale=F},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
return aw
end

function aw.SetToTheCenter(C)
ap(
aw.UIElements.Main,
0.45,
{Position=UDim2.new(0.5,0,0.5,0)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
return aw
end

function aw.SetCurrentConfig(C,F)
aw.CurrentConfig=F
end

do
local C=40
local F=al.ViewportSize
local G=Vector2.new(aw.Size.X.Offset,aw.Size.Y.Offset)

if not aw.IsFullscreen and aw.AutoScale then
local H=F.X-(C*2)
local J=F.Y-(C*2)

local L=H/G.X
local M=J/G.Y

local N=math.min(L,M)

local O=0.3
local P=1.0

local Q=math.clamp(N,O,P)

local R=aw:GetUIScale()or 1
local S=0.05

if math.abs(Q-R)>S then
aw:SetUIScale(Q)
end
end
end

if aw.OpenButtonMain and aw.OpenButtonMain.Button then
an.AddSignal(aw.OpenButtonMain.Button.TextButton.MouseButton1Click,function()


aw:Open()
end)
end

an.AddSignal(af.InputBegan,function(C,F)
if F then
return
end

if aw.ToggleKey then
if C.KeyCode==aw.ToggleKey then
aw:Toggle()
end
end
end)

task.spawn(function()

aw:Open()
end)

function aw.EditOpenButton(C,F)
return aw.OpenButtonMain:Edit(F)
end

if aw.OpenButton and typeof(aw.OpenButton)=="table"then
aw:EditOpenButton(aw.OpenButton)
end

local C=a.load'aa'
local F=a.load'ab'
local G=C.Init(aw,av.WindUI,av.WindUI.TooltipGui)
G:OnChange(function(H)
aw.CurrentTab=H
end)

aw.TabModule=G

function aw.Tab(H,J)
J.Parent=aw.UIElements.SideBar.Frame
return G.New(J,av.WindUI.UIScale)
end

function aw.SelectTab(H,J)
G:SelectTab(J)
end

function aw.Section(H,J)
return F.New(
J,
aw.UIElements.SideBar.Frame,
aw.Folder,
av.WindUI.UIScale,
aw
)
end

function aw.IsResizable(H,J)
aw.Resizable=J
aw.CanResize=J
end

function aw.SetPanelBackground(H,J)
if typeof(J)=="boolean"then
aw.HidePanelBackground=J

aw.UIElements.MainBar.Background.Visible=J

if G then
for L,M in next,G.Containers do
M.ScrollingFrame.UIPadding.PaddingTop=UDim.new(0,aw.HidePanelBackground and 20 or 10)
M.ScrollingFrame.UIPadding.PaddingLeft=
UDim.new(0,aw.HidePanelBackground and 20 or 10)
M.ScrollingFrame.UIPadding.PaddingRight=
UDim.new(0,aw.HidePanelBackground and 20 or 10)
M.ScrollingFrame.UIPadding.PaddingBottom=
UDim.new(0,aw.HidePanelBackground and 20 or 10)
end
end
end
end

function aw.Divider(H)
local J=ao("Frame",{
Size=UDim2.new(1,0,0,1),
Position=UDim2.new(0.5,0,0,0),
AnchorPoint=Vector2.new(0.5,0),
BackgroundTransparency=0.9,
ThemeTag={
BackgroundColor3="Text",
},
})
local L=ao("Frame",{
Parent=aw.UIElements.SideBar.Frame,

Size=UDim2.new(1,-7,0,5),
BackgroundTransparency=1,
},{
J,
})

return L
end

local H=a.load'o'
function aw.Dialog(J,L)
local M={
Title=L.Title or"Dialog",
Width=L.Width or 320,
Content=L.Content,
Buttons=L.Buttons or{},

TextPadding=14,
}
local N=H.Create(false,"Dialog",aw,av.WindUI,aw.UIElements.Main.Main)

N.UIElements.Main.Size=UDim2.new(0,M.Width,0,0)

local O=ao("Frame",{
Size=UDim2.new(1,0,1,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=N.UIElements.Main,
},{
ao("UIListLayout",{
FillDirection="Vertical",

Padding=UDim.new(0,N.UIPadding),
}),
})

local P=ao("Frame",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=O,
},{
ao("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,N.UIPadding),
VerticalAlignment="Center",
}),
ao("UIPadding",{
PaddingTop=UDim.new(0,M.TextPadding/2),
PaddingLeft=UDim.new(0,M.TextPadding/2),
PaddingRight=UDim.new(0,M.TextPadding/2),
}),
})

local Q
if L.Icon then
Q=an.Image(
L.Icon,
M.Title..":"..L.Icon,
0,
aw,
"Dialog",
true,
L.IconThemed
)
Q.Size=UDim2.new(0,22,0,22)
Q.Parent=P
end

N.UIElements.UIListLayout=ao("UIListLayout",{
Padding=UDim.new(0,12),
FillDirection="Vertical",
HorizontalAlignment="Left",
VerticalFlex="SpaceBetween",
Parent=N.UIElements.Main,
})

ao("UISizeConstraint",{
MinSize=Vector2.new(180,20),
MaxSize=Vector2.new(400,math.huge),
Parent=N.UIElements.Main,
})

N.UIElements.Title=ao("TextLabel",{
Text=M.Title,
TextSize=20,
FontFace=Font.new(an.Font,Enum.FontWeight.SemiBold),
TextXAlignment="Left",
TextWrapped=true,
RichText=true,
Size=UDim2.new(1,Q and-26-N.UIPadding or 0,0,0),
AutomaticSize="Y",
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
Parent=P,
})
if M.Content then
ao("TextLabel",{
Text=M.Content,
TextSize=18,
TextTransparency=0.4,
TextWrapped=true,
RichText=true,
FontFace=Font.new(an.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
LayoutOrder=2,
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
Parent=O,
},{
ao("UIPadding",{
PaddingLeft=UDim.new(0,M.TextPadding/2),
PaddingRight=UDim.new(0,M.TextPadding/2),
PaddingBottom=UDim.new(0,M.TextPadding/2),
}),
})
end

local R=ao("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Horizontal",
HorizontalAlignment="Center",
HorizontalFlex="Fill",
})

local S=ao("Frame",{
Size=UDim2.new(1,0,0,36),
AutomaticSize="None",
BackgroundTransparency=1,
Parent=N.UIElements.Main,
LayoutOrder=4,
},{
R,






})

local T={}

for U,V in next,M.Buttons do
local W=
ar(V.Title,V.Icon,V.Callback,V.Variant,S,N,true)
table.insert(T,W)
W.Size=UDim2.new(1,0,1,0)
end





















































N:Open()

return N
end

local J=false

aw:CreateTopbarButton("Close","x",function()
if not J then
if not aw.IgnoreAlerts then
J=true

aw:Dialog{

Title="Are you sure?",
Icon="triangle-alert",
Content="This will close and destroy the window. You will not be able to open it again.",
Buttons={
{
Title="Cancel",

Callback=function()
J=false
end,
Variant="Secondary",
},
{
Title="Yes, close",

Callback=function()
J=false
aw:Destroy()
end,
Variant="Danger",
},
},
}
else
aw:Destroy()
end
end
end,(aw.Topbar.ButtonsType=="Default"and 999 or 997),nil,Color3.fromHex"#F4695F")

function aw.Tag(L,M)
if aw.UIElements.Main.Main.Topbar.Center.Visible==false then
aw.UIElements.Main.Main.Topbar.Center.Visible=true
end
M.Window=aw
return at:New(M,aw.UIElements.Main.Main.Topbar.Center.Holder)
end

local L=av.WindUI.GenerateGUID()

local function startResizing(M)
if aw.CanResize then
isResizing=true
aA.Active=true
initialSize=aw.UIElements.Main.Size
initialInputPosition=M.Position


ap(az.ImageLabel,0.1,{ImageTransparency=0.35}):Play()

an.AddSignal(M.Changed,function()
if M.UserInputState==Enum.UserInputState.End then
if av.WindUI.CurrentInput and av.WindUI.CurrentInput~=L then
return
end

av.WindUI.CurrentInput=nil

isResizing=false
aA.Active=false


ap(az.ImageLabel,0.17,{ImageTransparency=0.8}):Play()
end
end)
end
end

an.AddSignal(az.InputBegan,function(M)
if
M.UserInputType==Enum.UserInputType.MouseButton1
or M.UserInputType==Enum.UserInputType.Touch
then
if av.WindUI.CurrentInput and av.WindUI.CurrentInput~=L then
return
end
av.WindUI.CurrentInput=L

if aw.CanResize then
startResizing(M)
end
end
end)

an.AddSignal(af.InputChanged,function(M)
if
M.UserInputType==Enum.UserInputType.MouseMovement
or M.UserInputType==Enum.UserInputType.Touch
then
if isResizing and aw.CanResize then
local N=M.Position-initialInputPosition
local O=UDim2.new(0,initialSize.X.Offset+N.X*2,0,initialSize.Y.Offset+N.Y*2)

O=UDim2.new(
O.X.Scale,
math.clamp(O.X.Offset,aw.MinSize.X,aw.MaxSize.X),
O.Y.Scale,
math.clamp(O.Y.Offset,aw.MinSize.Y,aw.MaxSize.Y)
)

ap(aw.UIElements.Main,0.08,{
Size=O,
},Enum.EasingStyle.Quad,Enum.EasingDirection.Out):Play()

aw.Size=O
end
end
end)

an.AddSignal(az.MouseEnter,function()
if av.WindUI.CurrentInput and av.WindUI.CurrentInput~=L then
return
end
if not isResizing then
ap(az.ImageLabel,0.1,{ImageTransparency=0.35}):Play()
end
end)
an.AddSignal(az.MouseLeave,function()
if av.WindUI.CurrentInput and av.WindUI.CurrentInput~=L then
return
end
if not isResizing then
ap(az.ImageLabel,0.17,{ImageTransparency=0.8}):Play()
end
end)



local M=0
local N=0.4
local O
local P=0

function onDoubleClick()
aw:SetToTheCenter()
end

an.AddSignal(r.Frame.MouseButton1Up,function()
local Q=tick()
local R=aw.Position

P=P+1

if P==1 then
M=Q
O=R

task.spawn(function()
task.wait(N)
if P==1 then
P=0
O=nil
end
end)
elseif P==2 then
if Q-M<=N and R==O then
onDoubleClick()
end

P=0
O=nil
M=0
else
P=1
M=Q
O=R
end
end)



if not aw.HideSearchBar then
local Q=a.load'ad'
local R=false





















local S=aq("Search","search",aw.UIElements.SideBarContainer,true)
S.Size=UDim2.new(1,-aw.UIPadding/2,0,39)
S.Position=UDim2.new(0,aw.UIPadding/2,0,0)
pcall(function()
local ring=an.NewRoundFrame(10,"SquircleOutline",{Size=UDim2.fromScale(1,1),ImageTransparency=1,ImageColor3=a.acc(),Parent=S})
an.AddSignal(S.MouseEnter,function()ap(ring,0.15,{ImageTransparency=0.4}):Play()end)
an.AddSignal(S.MouseLeave,function()ap(ring,0.2,{ImageTransparency=1}):Play()end)
end)

an.AddSignal(S.MouseButton1Click,function()
if R then
return
end

Q.new(aw.TabModule,aw.UIElements.Main,function()

R=false
if aw.Resizable then
aw.CanResize=true
end

ap(aB,0.1,{ImageTransparency=1}):Play()
aB.Active=false
end)
ap(aB,0.1,{ImageTransparency=0.65}):Play()
aB.Active=true

R=true
aw.CanResize=false
end)
end



function aw.DisableTopbarButtons(Q,R)
for S,T in next,R do
for U,V in next,aw.TopBarButtons do
if V.Name==T then
V.Object.Visible=false
end
end
end
end



























do
local ok,err=pcall(function()
local Cr=a.load'd'
local Nw,Tw=Cr.New,Cr.Tween
local ui=av.WindUI
local main=aw.UIElements.Main.Main
local top=main.Topbar
local Q,O=Enum.EasingStyle.Quint,Enum.EasingDirection.Out
local function Font_(w)return Font.new(Cr.Font,w)end
pcall(function()
local TM0=aw.TabModule
local oNew=TM0.New
TM0.New=function(...)
local r=table.pack(oNew(...))
pcall(function()
local c=r[1].UIElements.ContainerFrameCanvas
Cr.AddSignal(c:GetPropertyChangedSignal"Visible",function()
if c.Visible then
c.Position=UDim2.new(0,0,0,10)
Tw(c,0.3,{Position=UDim2.new(0,0,0,0)},Q,O):Play()
end
end)
end)
return table.unpack(r,1,r.n)
end
end)
local Later={brand=0.15,island=0.3,profile=0.5}
local function Try(n,f)
local function run()
local t0=os.clock()
local s,e=pcall(f)
if not s then warn("[ GaleUI ] "..n.." failed: "..tostring(e))end
if av.Debug then print(string.format("[ GaleUI ] %s %.1f ms",n,(os.clock()-t0)*1000))end
end
if Later[n]and av.NoDefer~=true then task.delay(Later[n],run)else run()end
end

ui.CensorListeners=ui.CensorListeners or{}
if not ui.CensorText then
function ui.CensorText(self,s)
s=tostring(s or"")
if not self.CensorName then return s end
if #s<3 then return string.rep("•",#s)end
return s:sub(1,1)..string.rep("•",#s-2)..s:sub(-1)
end
function ui.SetCensor(self,v)
self.CensorName=v==true
local L=self.CensorListeners
for i=#L,1,-1 do
if not pcall(L[i],self.CensorName)then table.remove(L,i)end
end
end
end
Try("bell",function()
if av.Bell~=false then
ui.NotifyHistory=ui.NotifyHistory or{}
ui.NotifyListeners=ui.NotifyListeners or{}

local bell=Nw("TextButton",{
Name="Bell",Text="",AutoButtonColor=false,
Size=UDim2.fromOffset(28,28),
AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,-4,0.5,0),
BackgroundTransparency=1,
ZIndex=50,
Parent=top,
})
local hover=Cr.NewRoundFrame(999,"Squircle",{
Size=UDim2.fromScale(1,1),ImageTransparency=1,ThemeTag={ImageColor3="Text"},Parent=bell,
})
local icon=Cr.Image("bell","bell",0,aw.Folder,"WindowBell",true)
icon.Size=UDim2.fromOffset(16,16)
icon.AnchorPoint=Vector2.new(0.5,0.5)
icon.Position=UDim2.fromScale(0.5,0.5)
icon.Parent=bell

local sp
if aw.HideSearchBar and av.TopSearch~=false then
local sbase=Cr.NewRoundFrame(999,"Squircle",{Size=UDim2.fromScale(1,1),ImageTransparency=0.93,ThemeTag={ImageColor3="Text"}})
local sring=Cr.NewRoundFrame(999,"SquircleOutline",{Size=UDim2.fromScale(1,1),ImageTransparency=1,ImageColor3=a.acc()})
local sic=Cr.Image("search","search",0,aw.Folder,"TopSearch",true)
sic.Size=UDim2.fromOffset(14,14)
sic.LayoutOrder=1
sp=Nw("TextButton",{
Name="TopSearch",Text="",AutoButtonColor=false,
Size=UDim2.fromOffset(92,26),AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,-40,0.5,0),BackgroundTransparency=1,ZIndex=50,Parent=top,
},{
sbase,sring,
Nw("Frame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=1},{
Nw("UIPadding",{PaddingLeft=UDim.new(0,9)}),
Nw("UIListLayout",{FillDirection="Horizontal",VerticalAlignment="Center",Padding=UDim.new(0,6),SortOrder="LayoutOrder"}),
sic,
Nw("TextLabel",{
LayoutOrder=2,Text="Search",TextSize=12,TextTransparency=0.4,AutomaticSize="XY",
BackgroundTransparency=1,FontFace=Font_(Enum.FontWeight.Medium),ThemeTag={TextColor3="Text"},
}),
}),
})
local sopen=false
Cr.AddSignal(sp.MouseEnter,function()
Tw(sp,0.18,{Size=UDim2.fromOffset(108,26)},Q,O):Play()
Tw(sbase,0.15,{ImageTransparency=0.88}):Play()
Tw(sring,0.15,{ImageTransparency=0.4}):Play()
end)
Cr.AddSignal(sp.MouseLeave,function()
Tw(sp,0.18,{Size=UDim2.fromOffset(92,26)},Q,O):Play()
Tw(sbase,0.15,{ImageTransparency=0.93}):Play()
Tw(sring,0.2,{ImageTransparency=1}):Play()
end)
Cr.AddSignal(sp.MouseButton1Click,function()
if sopen then return end
sopen=true
a.load'gs'.new(aw.TabModule,aw.UIElements.Main,function()sopen=false end)
end)
end
local function Place()
local off=4
if aw.Topbar.ButtonsType=="Default"then
off=off+top.Right.AbsoluteSize.X/(ui.UIScale or 1)+8
end
bell.Position=UDim2.new(1,-off,0.5,0)
local o2=off+34
if aw._gear then
aw._gear.Position=UDim2.new(1,-o2,0.5,0)
o2=o2+34
end
if sp then sp.Position=UDim2.new(1,-o2,0.5,0)end
end
aw._PlaceTop=Place
Place()
Cr.AddSignal(top.Right:GetPropertyChangedSignal"AbsoluteSize",Place)

local badge=Nw("Frame",{
Size=UDim2.fromOffset(14,14),AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,0,0,0),
BackgroundColor3=Color3.fromHex"#ef4444",Visible=false,ZIndex=2,Parent=bell,
},{Nw("UICorner",{CornerRadius=UDim.new(1,0)})})
local badgeText=Nw("TextLabel",{
Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text="0",TextSize=9,
TextColor3=Color3.new(1,1,1),FontFace=Font_(Enum.FontWeight.Bold),Parent=badge,
})

local catcher=Nw("TextButton",{
Name="BellCatcher",Text="",AutoButtonColor=false,Position=UDim2.fromOffset(0,aw.Topbar.Height),
Size=UDim2.new(1,0,1,-aw.Topbar.Height),
BackgroundTransparency=1,Visible=false,ZIndex=9990,Parent=main,
})

local list=Nw("ScrollingFrame",{
Name="List",Position=UDim2.new(0,0,0,32),Size=UDim2.new(1,0,1,-32),
BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=2,
AutomaticCanvasSize="Y",CanvasSize=UDim2.new(0,0,0,0),
},{
Nw("UIListLayout",{Padding=UDim.new(0,6),SortOrder="LayoutOrder"}),
})
local empty=Nw("TextLabel",{
Position=UDim2.new(0,0,0,44),Size=UDim2.new(1,0,0,24),BackgroundTransparency=1,
Text="No notifications",TextSize=13,TextTransparency=0.5,
FontFace=Font_(Enum.FontWeight.Medium),ThemeTag={TextColor3="Text"},
})
local clear=Nw("TextButton",{
Text="Clear",TextSize=12,TextTransparency=0.4,BackgroundTransparency=1,
AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,0,0,0),Size=UDim2.new(0,46,1,0),
FontFace=Font_(Enum.FontWeight.Medium),ThemeTag={TextColor3="Text"},
})
local header=Nw("Frame",{Size=UDim2.new(1,0,0,24),BackgroundTransparency=1},{
Nw("TextLabel",{
Size=UDim2.new(1,-50,1,0),BackgroundTransparency=1,Text="Notifications",TextSize=15,
TextXAlignment="Left",FontFace=Font_(Enum.FontWeight.SemiBold),ThemeTag={TextColor3="Text"},
}),
clear,
})
local panelY=aw.Topbar.Height+6
local panel=Cr.NewRoundFrame(18,"Squircle",{
Name="BellPanel",
Size=UDim2.new(0,340,0.88,-panelY),
AnchorPoint=Vector2.new(1,0),
Position=UDim2.new(1,-(aw.UIPadding/2),0,panelY),
Visible=false,ZIndex=9991,Parent=main,
ThemeTag={ImageColor3="Dialog",ImageTransparency="GlassPanelTransparency"},
},{
Nw("UISizeConstraint",{MaxSize=Vector2.new(340,540)}),
Cr.NewRoundFrame(18,"SquircleOutline",{
Size=UDim2.fromScale(1,1),ImageTransparency=0.8,ThemeTag={ImageColor3="Primary"},
}),
Nw("Frame",{Name="Content",Size=UDim2.fromScale(1,1),BackgroundTransparency=1},{
Nw("UIPadding",{
PaddingTop=UDim.new(0,16),PaddingLeft=UDim.new(0,16),
PaddingRight=UDim.new(0,16),PaddingBottom=UDim.new(0,14),
}),
header,list,empty,
}),
})

local open,unread,counter=false,0,0
local entries={}
local function Badge()
badge.Visible=unread>0
badgeText.Text=unread>9 and"9+"or tostring(unread)
end
local function SetOpen(v)
open=v
catcher.Visible=v
panel.Visible=v
if v then
if aw._popClose then for k,f in next,aw._popClose do if k~="bell"then pcall(f)end end end
unread=0
Badge()
local cam=workspace.CurrentCamera
local out=cam~=nil and cam.ViewportSize.X-(main.AbsolutePosition.X+main.AbsoluteSize.X)>=340+16
panel.AnchorPoint=out and Vector2.new(0,0)or Vector2.new(1,0)
panel.Size=out and UDim2.new(0,340,0.88,0)or UDim2.new(0,340,0.88,-panelY)
panel.Position=out and UDim2.new(1,0,0,0)or UDim2.new(1,-(aw.UIPadding/2),0,panelY-10)
Tw(panel,0.25,{Position=out and UDim2.new(1,12,0,0)or UDim2.new(1,-(aw.UIPadding/2),0,panelY)},Q,O):Play()
end
end
aw._popClose=aw._popClose or{}
aw._popClose.bell=function()if open then SetOpen(false)end end
local function Add(rec)
if not bell:IsDescendantOf(game)then error"gone"end
counter=counter+1
local e=Nw("Frame",{
LayoutOrder=-counter,Size=UDim2.new(1,0,0,0),AutomaticSize="Y",BackgroundTransparency=1,Parent=list,
},{
Cr.NewRoundFrame(10,"Squircle",{
Size=UDim2.fromScale(1,1),ImageTransparency=0.94,ThemeTag={ImageColor3="Text"},
}),
Nw("Frame",{Size=UDim2.new(1,0,0,0),AutomaticSize="Y",BackgroundTransparency=1},{
Nw("UIPadding",{
PaddingTop=UDim.new(0,8),PaddingLeft=UDim.new(0,10),
PaddingRight=UDim.new(0,10),PaddingBottom=UDim.new(0,8),
}),
Nw("UIListLayout",{Padding=UDim.new(0,2),SortOrder="LayoutOrder"}),
Nw("TextLabel",{
LayoutOrder=1,Size=UDim2.new(1,0,0,0),AutomaticSize="Y",BackgroundTransparency=1,
Text=tostring(rec.Title or""),TextSize=13,TextWrapped=true,TextXAlignment="Left",
TextYAlignment="Top",FontFace=Font_(Enum.FontWeight.SemiBold),ThemeTag={TextColor3="Text"},
}),
Nw("TextLabel",{
LayoutOrder=2,Size=UDim2.new(1,0,0,0),AutomaticSize="Y",BackgroundTransparency=1,
Text=tostring(rec.Content or""),TextSize=12,TextTransparency=0.4,TextWrapped=true,
TextXAlignment="Left",TextYAlignment="Top",FontFace=Font_(Enum.FontWeight.Medium),
ThemeTag={TextColor3="Text"},
}),
}),
})
table.insert(entries,e)
empty.Visible=false
if not open then
unread=unread+1
Badge()
end
end

for i=#ui.NotifyHistory,1,-1 do Add(ui.NotifyHistory[i])end
unread=0
Badge()
table.insert(ui.NotifyListeners,Add)

Cr.AddSignal(bell.MouseButton1Click,function()SetOpen(not open)end)
Cr.AddSignal(catcher.MouseButton1Click,function()SetOpen(false)end)
Cr.AddSignal(clear.MouseButton1Click,function()
for _,e in ipairs(entries)do e:Destroy()end
entries={}
empty.Visible=true
end)
Cr.AddSignal(bell.MouseEnter,function()Tw(hover,0.15,{ImageTransparency=0.92}):Play()end)
Cr.AddSignal(bell.MouseLeave,function()Tw(hover,0.15,{ImageTransparency=1}):Play()end)
end
end)

Try("background",function()
local holder=aw.UIElements.Main.Background
local img=Nw("ImageLabel",{
Name="GaleBG",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ScaleType="Crop",
Image="",ImageTransparency=0.5,ZIndex=3,Visible=false,Parent=holder,
},{Nw("UICorner",{CornerRadius=UDim.new(0,aw.UICorner)})})
function ui.SetBackground(self,id)
id=tostring(id or"")
if id~=""and tonumber(id)then id="rbxassetid://"..id end
img.Image=id
img.Visible=id~=""
end
function ui.SetBackgroundOpacity(self,v)
img.ImageTransparency=1-math.clamp(tonumber(v)or 0,0,1)
end
if type(av.BackgroundImage)=="string"then ui:SetBackground(av.BackgroundImage)end
Nw("Frame",{Name="GaleRim",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ZIndex=4,Active=false,Parent=holder},{Cr.NewRoundFrame(aw.UICorner,"SquircleOutline",{Size=UDim2.fromScale(1,1),ThemeTag={ImageColor3="Text",ImageTransparency="WindowBorderTransparency"}}),Cr.NewRoundFrame(aw.UICorner,"SquircleOutline",{Position=UDim2.fromOffset(1,1),Size=UDim2.new(1,-2,1,-2),ThemeTag={ImageColor3="Text",ImageTransparency="WindowBorderTransparency"}})})
if av.Glow==true then
Nw("Frame",{
Name="GaleGlow",Size=UDim2.fromScale(1,1),BackgroundColor3=a.acc(),
BorderSizePixel=0,ZIndex=2,Active=false,Parent=holder,
},{
Nw("UICorner",{CornerRadius=UDim.new(0,aw.UICorner)}),
Nw("UIGradient",{
Rotation=135,
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0.82),
NumberSequenceKeypoint.new(0.55,0.95),
NumberSequenceKeypoint.new(1,1),
},
}),
})
end
end)
Try("drag style",function()
ui.DragStyle=ui.DragStyle or av.DragStyle or"Outline"
local acc=a.acc()
local Main=aw.UIElements.Main
local ghost
local function Fade(g)
for _,d in ipairs(g:GetDescendants())do
if d:IsA"ImageLabel"then Tw(d,0.2,{ImageTransparency=1}):Play()
elseif d:IsA"Frame"then Tw(d,0.2,{BackgroundTransparency=1}):Play()
elseif d:IsA"UIStroke"then Tw(d,0.2,{Transparency=1}):Play()
end
end
task.delay(0.22,function()g:Destroy()end)
end
local function Bar(g,x,y,w,h)
Nw("Frame",{
Size=UDim2.fromOffset(w,h),AnchorPoint=Vector2.new(x,y),
Position=UDim2.new(x,x==0 and 8 or-8,y,y==0 and 8 or-8),
BackgroundColor3=acc,BorderSizePixel=0,ZIndex=9971,Parent=g,
},{Nw("UICorner",{CornerRadius=UDim.new(1,0)})})
end
local function Make(kind)
local g=Nw("Frame",{
Name="GaleDragGhost",AnchorPoint=Main.AnchorPoint,Position=Main.Position,Size=Main.Size,
BackgroundTransparency=1,ZIndex=9970,Parent=Main.Parent,
})
local us=Main:FindFirstChildOfClass"UIScale"
if us then us:Clone().Parent=g end
local r=aw.UICorner
if kind=="Outline"then
Cr.NewRoundFrame(r,"Squircle",{Size=UDim2.fromScale(1,1),ImageColor3=acc,ImageTransparency=0.88,ZIndex=9970,Parent=g})
Cr.NewRoundFrame(r,"SquircleOutline",{Size=UDim2.fromScale(1,1),ImageColor3=acc,ImageTransparency=0.1,ZIndex=9971,Parent=g})
elseif kind=="Ghost"then
Cr.NewRoundFrame(r,"Squircle",{Size=UDim2.fromScale(1,1),ImageColor3=Color3.new(1,1,1),ImageTransparency=0.8,ZIndex=9970,Parent=g})
elseif kind=="Frame"then
Nw("Frame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ZIndex=9970,Parent=g},{
Nw("UIStroke",{Color=acc,Thickness=2,Transparency=0.1}),
Nw("UICorner",{CornerRadius=UDim.new(0,r)}),
})
elseif kind=="Brackets"then
Cr.NewRoundFrame(r,"Squircle",{Size=UDim2.fromScale(1,1),ImageColor3=acc,ImageTransparency=0.93,ZIndex=9970,Parent=g})
for _,x in ipairs{0,1}do
for _,y in ipairs{0,1}do
Bar(g,x,y,22,3)
Bar(g,x,y,3,22)
end
end
end
return g
end
aw.OnDrag=function(on)
if on then
local k=ui.DragStyle
if aw.Closed or not k or k=="Off"or not aw.DragObj then return end
ghost=Make(k)
aw.DragObj.GhostObj=ghost
else
local g=ghost
ghost=nil
if aw.DragObj then aw.DragObj.GhostObj=nil end
if g then
local p=g.Position
Tw(Main,0.22,{Position=p},Q,O):Play()
aw.Position=p
Fade(g)
end
end
end
end)
Try("language",function()
local Players=game:GetService"Players"
local L=a.load'i18n'
for _,r in ipairs{ui.ScreenGui,ui.NotificationGui,ui.DropdownGui,ui.TooltipGui}do L.AddRoot(r)end
L.SkipAdd(av.Title)
L.SkipAdd(av.Author)
L.SkipAdd(game.Name)
pcall(function()
L.SkipAdd(Players.LocalPlayer.Name)
L.SkipAdd(Players.LocalPlayer.DisplayName)
end)
for n in next,ui.Themes do L.SkipAdd(n)end
if type(ui.KeyInfo)=="table"then
L.SkipAdd(ui.KeyInfo.Name)
L.SkipAdd(ui.KeyInfo.Tag)
end
L.OnOffline=function()
pcall(function()ui:Notify{Title="Translation",Content="Online translation unavailable. Only built-in texts are translated.",Duration=5,Icon="languages"}end)
end
local saved,auto=L.LoadPref()
L.SetAuto(av.AutoTranslate~=false and auto~=false)
L.Set(av.Language or saved or"en",true)
aw.SetLanguage=function(_,c)L.Set(c)end
aw.GetLanguage=function()return L.Code()end
ui.SetLanguage=aw.SetLanguage
ui.AddTranslations=function(_,code,t)L.Add(code,t)end
aw._cleanups=aw._cleanups or{}
table.insert(aw._cleanups,function()L.Stop()end)
end)
Try("fx",function()
local RunService=game:GetService"RunService"
local FX={
Sakura={g="✿",n=22,c={Color3.fromRGB(255,183,197),Color3.fromRGB(255,205,215),Color3.fromRGB(250,160,185)},s={12,19},vy={0.05,0.1},vx={-0.03,0.0},sway=0.02,spin=60,a={0.1,0.35}},
Stars={g="✦",n=26,c={Color3.fromRGB(255,255,255),Color3.fromRGB(255,240,180),Color3.fromRGB(200,220,255)},s={8,15},vy={-0.004,0.004},vx={0,0.006},sway=0.0,spin=0,twinkle=true,a={0.1,0.5}},
Snow={g="●",n=34,c={Color3.fromRGB(255,255,255),Color3.fromRGB(230,240,255)},s={4,9},vy={0.06,0.14},vx={-0.01,0.01},sway=0.015,spin=0,a={0.05,0.4}},
Bubbles={g="○",n=18,c={Color3.fromRGB(190,225,255),Color3.fromRGB(210,240,255)},s={12,30},vy={-0.12,-0.05},vx={-0.005,0.005},sway=0.012,spin=0,a={0.2,0.55}},
Fireflies={g="●",n=22,c={Color3.fromRGB(255,236,130),Color3.fromRGB(190,255,140)},s={5,9},vy={-0.012,0.012},vx={-0.012,0.012},sway=0.03,spin=0,twinkle=true,wander=true,a={0.0,0.3}},
Hearts={g="♥",n=20,c={Color3.fromRGB(255,105,140),Color3.fromRGB(255,140,170),Color3.fromRGB(240,80,120)},s={12,21},vy={-0.1,-0.05},vx={-0.008,0.008},sway=0.02,spin=20,a={0.1,0.4}},
Rain={g="|",n=40,c={Color3.fromRGB(170,200,255),Color3.fromRGB(200,220,255)},s={13,19},vy={0.8,1.2},vx={0.05,0.08},sway=0,spin=0,rot=8,a={0.45,0.7}},
}
local NAMES={"None","Sakura","Stars","Snow","Bubbles","Fireflies","Hearts","Rain"}
local layer=Nw("Frame",{
Name="GaleFX",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ClipsDescendants=true,Active=false,ZIndex=60,
Visible=false,Parent=aw.UIElements.Main,
})
local cur="None"
local pool={}
local conn
local acc=0
local function R(r)return r[1]+(r[2]-r[1])*math.random()end

local function Clear()
if conn then conn:Disconnect()conn=nil end
for _,p in ipairs(pool)do p.o:Destroy()end
pool={}
layer.Visible=false
end

local function Respawn(p,def,top)
p.x=math.random()
p.y=top and-0.05 or math.random()
if def.vy[1]<0 and top then p.y=1.05 end
p.vy=R(def.vy)
p.vx=R(def.vx)
p.ph=math.random()*6.28
p.sp=0.6+math.random()*0.8
p.rv=def.spin>0 and(math.random()*2-1)*def.spin or 0
p.o.TextSize=math.floor(R(def.s))
p.o.TextColor3=def.c[math.random(1,#def.c)]
p.base=R(def.a)
end

local function Step(dt)
local def=FX[cur]
if not def then return end
local t=os.clock()
for _,p in ipairs(pool)do
p.y=p.y+p.vy*dt
p.x=p.x+p.vx*dt
if def.wander then
p.vx=p.vx+(math.random()-0.5)*0.02*dt*30
p.vy=p.vy+(math.random()-0.5)*0.02*dt*30
p.vx=math.clamp(p.vx,-0.03,0.03)
p.vy=math.clamp(p.vy,-0.03,0.03)
end
local sx=p.x+(def.sway>0 and math.sin(t*p.sp+p.ph)*def.sway or 0)
if p.y>1.08 or p.y<-0.08 or p.x<-0.05 or p.x>1.05 then
if def.wander then
p.x=math.random()
p.y=math.random()
else
Respawn(p,def,true)
if p.vy>0 then p.y=-0.05 else p.y=1.05 end
end
end
p.o.Position=UDim2.fromScale(sx,p.y)
if def.spin>0 then
p.rot=p.rot+p.rv*dt
p.o.Rotation=p.rot
end
if def.twinkle then
p.o.TextTransparency=math.clamp(p.base+(0.5+0.5*math.sin(t*p.sp*2+p.ph))*0.7,0,1)
end
end
end

local function Start(name)
Clear()
cur=name
local def=FX[name]
if not def then return end
local n=aw._low and math.ceil(def.n/2)or def.n
for i=1,n do
local o=Nw("TextLabel",{
Text=def.g,AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.fromOffset(0,0),AutomaticSize="XY",BackgroundTransparency=1,
TextTransparency=0.2,Rotation=def.rot or 0,Active=false,ZIndex=1,Parent=layer,
})
local p={o=o,rot=math.random()*360}
Respawn(p,def,false)
o.TextTransparency=p.base
table.insert(pool,p)
end
layer.Visible=true
acc=0
conn=RunService.Heartbeat:Connect(function(dt)
if aw.Closed or not aw.UIElements.Main.Visible then return end
acc=acc+dt
if acc<0.033 then return end
local d=math.min(acc,0.1)
acc=0
Step(d)
end)
end

function aw.SetEffect(_,name)
if type(name)~="string"or not(name=="None"or FX[name])then return end
if name==cur then return end
cur=name
if name=="None"then Clear()else Start(name)end
if aw._FXSync then aw._FXSync(name)end
end
function aw.GetEffect()return cur end
aw._FXNames=NAMES
ui.SetEffect=function(_,n)aw:SetEffect(n)end
aw._cleanups=aw._cleanups or{}
table.insert(aw._cleanups,function()Clear()layer:Destroy()end)
local first=av.MovingEffect
if type(first)=="string"and FX[first]then
cur="None"
task.defer(function()aw:SetEffect(first)end)
end
end)
Try("ui settings",function()
aw.AutoFlag=av.AutoFlag~=false
if av.UISettings==false then return end
local TM=aw.TabModule
local HttpService=game:GetService"HttpService"
local Lighting=game:GetService"Lighting"
local st
local ready=false
local tc={}
local tg={}
local busy=false
local blur
local MAP={
Accent={"Primary","Toggle","Slider","Checkbox"},
Background={"Background"},
Surface={"ElementBackground","Dialog"},
Text={"Text"},
Muted={"Placeholder","Icon"},
}
local kbDD
local langDD
local fxDD
local LG=a.load'i18n'
local codeByName,nameByCode={},{}
for _,l in ipairs(LG.List)do
codeByName[l[2]]=l[1]
nameByCode[l[1]]=l[2]
end
aw._subOff=av.ContainerList==false
local prefs={Dim=true,Blur=false,ESP=av.ESPPreview==true,KeybindList=av.KeybindList~=false,LowGfx=false,ContainerList=av.ContainerList~=false,ESPWorld=av.ESPEnabled==true}
local Pref={}

local dim=Nw("Frame",{
Name="GaleDim",Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(0,0,0),
BackgroundTransparency=1,ZIndex=-10,Visible=false,Active=false,BorderSizePixel=0,
Parent=aw.UIElements.Main.Parent,
})

local function ApplyFx(open)
if open==nil then open=not aw.Closed end
if prefs.Dim and open then
dim.Visible=true
Tw(dim,0.35,{BackgroundTransparency=0.55}):Play()
else
Tw(dim,0.25,{BackgroundTransparency=1}):Play()
task.delay(0.27,function()
if not(prefs.Dim and not aw.Closed)then dim.Visible=false end
end)
end
if prefs.Blur and open then
if not blur then blur=Nw("BlurEffect",{Name="GaleBlur",Size=0,Parent=Lighting})end
Tw(blur,0.35,{Size=14}):Play()
elseif blur then
Tw(blur,0.25,{Size=0}):Play()
end
end

local baseOpen,baseClose=aw.Open,aw.Close
aw.Open=function(...)
local r=baseOpen(...)
ApplyFx(true)
return r
end
aw.Close=function(...)
local r=baseClose(...)
ApplyFx(false)
return r
end

function Pref.Apply(k,v)
v=v==true
prefs[k]=v
if k=="Dim"or k=="Blur"then
ApplyFx()
elseif k=="ESP"then
if aw.ESP then aw.ESP:SetVisible(v)end
elseif k=="ESPWorld"then
if aw.ESP then aw.ESP:SetEnabled(v)end
elseif k=="KeybindList"then
if aw.KeybindList then aw.KeybindList:SetVisible(v)end
elseif k=="ContainerList"then
aw._subOff=not v
for _,s in ipairs(aw._subs or{})do pcall(s.Apply,s.open,true)end
elseif k=="LowGfx"then
aw._low=v
Cr.Low=v
local g=aw.UIElements.Main:FindFirstChild("GaleGlow",true)
if g then g.Visible=not v end
end
end
function Pref.Set(k,v)
Pref.Apply(k,v)
if tg[k]and not busy then
busy=true
pcall(function()tg[k]:Set(v==true)end)
busy=false
end
end
aw._PrefSet=Pref.Set

aw._cleanups=aw._cleanups or{}
table.insert(aw._cleanups,function()
dim:Destroy()
if blur then blur:Destroy()end
end)
task.delay(0.15,function()ApplyFx()end)
if prefs.ESP then task.defer(function()Pref.Apply("ESP",true)end)end

local function Th()return ui.Themes[(ui.Theme and ui.Theme.Name)or"Liquid Glass"]end
local function Hex(c)return"#"..c:ToHex():upper()end
local function Notify(t,c)pcall(function()ui:Notify{Title=t,Content=c,Duration=3}end)end
local glassOn=false
local function Glass(name)
task.defer(function()if aw._Retint then pcall(aw._Retint)end end)
if name=="Liquid Glass"then
glassOn=true
pcall(function()aw:SetBackgroundTransparency(0.4)end)
elseif glassOn then
glassOn=false
pcall(function()aw:ToggleTransparency(false)end)
end
end
task.defer(function()Glass(Th().Name)end)
local function ApplyColors()
local th=Th()
ui._orig=ui._orig or{}
if not ui._orig[th.Name]then
local o={}
ui._orig[th.Name]=o
for _,fs in next,MAP do
for _,f in ipairs(fs)do o[f]=th[f]end
end
end
for k,col in next,tc do
for _,f in ipairs(MAP[k])do th[f]=col end
end
ui:SetTheme(th.Name)
end
local function RestoreColors()
local th=Th()
local o=ui._orig and ui._orig[th.Name]
if o then
for f,v in next,o do th[f]=v end
end
tc={}
end
local function ThemeState()
local t={Theme=Th().Name,Prefs={},Keys=aw._KBState and aw._KBState()or nil,KBPos=aw.KeybindList and aw.KeybindList:GetPosition()or nil,ESPEl=aw.ESP and aw.ESP.Elements or nil,Lang=LG.Code(),FX=aw.GetEffect and aw:GetEffect()or"None"}
for k,v in next,prefs do t.Prefs[k]=v end
for k,c in next,tc do t[k]=Hex(c)end
return t
end
local function ApplyThemeState(t)
if type(t)~="table"then return end
RestoreColors()
if t.Theme and ui.Themes[t.Theme]then ui:SetTheme(t.Theme)
Glass(t.Theme)
end
for k in next,MAP do
if t[k]then
local ok,c=pcall(Color3.fromHex,t[k])
if ok then tc[k]=c end
end
end
ApplyColors()
if type(t.FX)=="string"and aw.SetEffect then aw:SetEffect(t.FX)end
if type(t.Prefs)=="table"then
for k,v in next,t.Prefs do
if prefs[k]~=nil then Pref.Set(k,v)end
end
end
if aw._KBApply then aw._KBApply(t.Keys)end
if type(t.ESPEl)=="table"and aw.ESP then
for k,v in next,t.ESPEl do aw.ESP:Set(k,v)end
end
if t.Lang and nameByCode[t.Lang]then
LG.Set(t.Lang)
if langDD then pcall(function()langDD:Select(nameByCode[t.Lang])end)end
end
if t.KBPos and kbDD then
pcall(function()kbDD:Select(t.KBPos)end)
if aw.KeybindList then aw.KeybindList:SetPosition(t.KBPos)end
end
end

local cm=aw.ConfigManager
local loaded,cfgName,sel,pasted=nil,"",nil,""
local statusEl,dd
local function Names()
if not cm then return{}end
local ok,l=pcall(function()return cm:AllConfigs()end)
return ok and l or{}
end
local function ReadJSON(n)
local p=cm.Path..n..".json"
if isfile and isfile(p)then
local ok,d=pcall(function()return HttpService:JSONDecode(readfile(p))end)
if ok and type(d)=="table"then return d,p end
end
return nil,p
end
local function Autoload()
for _,n in ipairs(Names())do
local d=ReadJSON(n)
if d and d.__autoload then return n end
end
end
local function SetAuto(n,v)
local d,p=ReadJSON(n)
if d then
d.__autoload=v
writefile(p,HttpService:JSONEncode(d))
end
local c=cm.Configs[n]
if type(c)=="table"then c.AutoLoad=v end
end
local function Status()
if statusEl then
pcall(function()statusEl:SetDesc("loaded: "..(loaded or"none").."   |   autoload: "..(Autoload()or"none"))end)
end
end
local function Refresh()
if dd then
local l={"--"}
for _,n in ipairs(Names())do table.insert(l,n)end
pcall(function()dd:Refresh(l)end)
end
Status()
end
local function Cfg(n)
local c=cm.Configs[n]
if type(c)~="table"then c=cm:CreateConfig(n)end
for f,e in next,(aw._reg or{})do c:Register(f,e)end
c:SetAsCurrent()
return c
end
local function Snapshot()
local P=cm and cm.Parser
local out={}
if P then
for f,e in next,(aw._reg or{})do
if P[e.__type]then
local ok,d=pcall(P[e.__type].Save,e)
if ok then out[f]=d end
end
end
end
return{GaleCfg=1,Elements=out,Theme=ThemeState()}
end

local act={}
function act.Create()
if not cm then return Notify("Config","Not supported here")end
if cfgName==""then return Notify("Config","Type a config name first")end
local c=Cfg(cfgName)
c:Set("GaleTheme",ThemeState())
c:Save()
loaded=cfgName
Refresh()
Notify("Config created",cfgName)
end
function act.Save()
if not cm then return Notify("Config","Not supported here")end
local n=cfgName~=""and cfgName or sel
if not n then return Notify("Config","Pick or type a config name")end
local c=Cfg(n)
c:Set("GaleTheme",ThemeState())
c:Save()
loaded=n
Refresh()
Notify("Config saved",n)
end
function act.Load()
if not cm then return Notify("Config","Not supported here")end
local n=sel or(cfgName~=""and cfgName or nil)
if not n then return Notify("Config","Pick a config")end
local c=Cfg(n)
local data,err=c:Load()
if data==false then return Notify("Config",tostring(err))end
if type(data)=="table"then ApplyThemeState(data.GaleTheme)end
loaded=n
Refresh()
Notify("Config loaded",n)
end
function act.Delete()
if not cm or not sel then return Notify("Config","Pick a config")end
local ok,err=cm:DeleteConfig(sel)
if ok then
if loaded==sel then loaded=nil end
Notify("Config deleted",sel)
sel=nil
else
Notify("Config",tostring(err))
end
Refresh()
end
function act.SetAuto()
local n=sel or loaded
if not cm or not n then return Notify("Config","Pick a config")end
if not ReadJSON(n)then return Notify("Config","Save it first")end
for _,x in ipairs(Names())do SetAuto(x,x==n)end
Refresh()
Notify("Autoload",n)
end
function act.ClearAuto()
if not cm then return end
for _,x in ipairs(Names())do SetAuto(x,false)end
Refresh()
Notify("Autoload","Cleared")
end
function act.Rename()
if not cm or not sel or cfgName==""then return Notify("Config","Pick a config and type the new name")end
local d=ReadJSON(sel)
if not d then return Notify("Config","Config not found")end
writefile(cm.Path..cfgName..".json",HttpService:JSONEncode(d))
pcall(delfile,cm.Path..sel..".json")
cm.Configs[sel]=nil
if loaded==sel then loaded=cfgName end
Notify("Config renamed",sel.." > "..cfgName)
sel=cfgName
Refresh()
end
function act.Reset()
local P=cm and cm.Parser
for f,d in next,(aw._def or{})do
local e=(aw._reg or{})[f]
if e and P and P[d.__type]then pcall(P[d.__type].Load,e,d)end
end
RestoreColors()
ui:SetTheme(Th().Name)
loaded=nil
Status()
Notify("Reset","Features back to defaults")
end
function act.Copy()
local s="GALE1:"..HttpService:JSONEncode(Snapshot())
if setclipboard then
pcall(setclipboard,s)
Notify("Copied","Config code copied")
else
Notify("Config","setclipboard not available")
end
end
function act.Import()
local s=(tostring(pasted):gsub("^%s*GALE1:",""):gsub("%s+$",""))
local ok,d=pcall(function()return HttpService:JSONDecode(s)end)
if not ok or type(d)~="table"or type(d.Elements)~="table"then return Notify("Import","Invalid code")end
local P=cm and cm.Parser
if not P then return Notify("Import","Not supported here")end
for f,data in next,d.Elements do
local e=(aw._reg or{})[f]
if e and type(data)=="table"and P[data.__type]then
task.spawn(function()pcall(P[data.__type].Load,e,data)end)
end
end
ApplyThemeState(d.Theme)
Notify("Imported","Config applied")
end

local function Build()
if st then return st end
st=TM.New({Title="UI Settings",Icon="settings",ShowTabTitle=false},ui.UIScale)
local names={}
for k in next,ui.Themes do table.insert(names,k)end
table.sort(names)

local TB=st:TabBox{Fill=true}

local E=TB:Tab{Title="Effects",Icon="sparkles"}
local function PT(tab,key,title,desc)
tg[key]=tab:Toggle{NoTask=true,
Title=title,Desc=desc,Value=prefs[key],Flag=false,
Callback=function(v)Pref.Apply(key,v)end,
}
end
fxDD=E:Dropdown{
Title="Moving effect",Desc="Particles moving behind the UI",Values=aw._FXNames or{"None"},
Value=aw.GetEffect and aw:GetEffect()or"None",Flag=false,
Callback=function(v)if aw.SetEffect then aw:SetEffect(v)end end,
}
aw._FXSync=function(n)
if fxDD and fxDD.Select then pcall(function()fxDD:Select(n)end)end
end
PT(E,"Dim","Dim background","Darken the game behind the window")
PT(E,"Blur","Blur background","Blur the game behind the window")
PT(E,"ESP","ESP Preview","Character preview panel on the left")
PT(E,"ESPWorld","ESP in game","Draw ESP on other players with the elements you pick")
PT(E,"LowGfx","Low graphics","Fewer animations for weak devices")
E:Toggle{NoTask=true,
Title="Transparent",Value=aw.Transparent==true,Flag=false,
Callback=function(v)aw:ToggleTransparency(v)end,
}
E:Slider{
Title="Window transparency",Step=0.05,Value={Min=0,Max=0.9,Default=0.15},Flag=false,
Callback=function(v)pcall(function()aw:SetBackgroundTransparency(v)end)end,
}

task.wait()
local I=TB:Tab{Title="Interface",Icon="layout-dashboard"}
PT(I,"KeybindList","Keybind list","Show active keybind toggles on screen")
PT(I,"ContainerList","Container list in tabs","Show the containers of a tab under the tab")
kbDD=I:Dropdown{
Title="Keybind list position",Values={"Left Middle","Left Top","Left Bottom","Right Middle","Right Top","Right Bottom","Top Center","Bottom Center","Center"},
Value=av.KeybindListPosition or"Left Middle",Flag=false,
Callback=function(v)
if aw.KeybindList then aw.KeybindList:SetPosition(v)end
end,
}
local langNames={}
for _,l in ipairs(LG.List)do table.insert(langNames,l[2])end
langDD=I:Dropdown{
Title="Language",Values=langNames,Value=nameByCode[LG.Code()]or"English",Flag=false,
Callback=function(v)
local c=codeByName[v]
if c and c~=LG.Code()then LG.Set(c)end
end,
}
I:Toggle{NoTask=true,
Title="Auto-translate custom text",Desc="Translate texts that are not in the built-in dictionary",Value=LG.GetAuto(),Flag=false,
Callback=function(v)LG.SetAuto(v)end,
}
I:Toggle{NoTask=true,
Title="Censor username",Desc="Hide your name in the UI",Value=ui.CensorName==true,Flag=false,
Callback=function(v)ui:SetCensor(v)end,
}
I:Toggle{NoTask=true,
Title="Lock UI",Desc="Keeps the window in place",Value=ui.UILocked==true,Flag=false,
Callback=function(v)
ui.UILocked=v
pcall(function()aw.DragObj:Set(not v)end)
end,
}
I:Dropdown{
Title="Drag style",Values={"Outline","Brackets","Ghost","Frame","Off"},Value=ui.DragStyle or"Outline",Flag=false,
Callback=function(v)ui.DragStyle=v end,
}
I:Toggle{NoTask=true,
Title="Adaptive size",Desc="Scale the UI to fit the screen",Value=false,Flag=false,
Callback=function(v)
local cam=workspace.CurrentCamera
local s=1
if v and cam then s=math.clamp(cam.ViewportSize.X/1100,0.6,1)end
aw:SetUIScale(s)
end,
}
I:Slider{
Title="UI scale",Step=0.05,Value={Min=0.5,Max=1.5,Default=ui.UIScale or 1},Flag=false,
Callback=function(v)aw:SetUIScale(v)end,
}
I:Button{Title="Center window",Flag=false,Callback=function()aw:SetToTheCenter()end}
I:Button{Title="Destroy UI",Color=Color3.fromHex"#ef4444",Flag=false,Callback=function()aw:Destroy()end}

task.wait()
local T=TB:Tab{Title="Themes",Icon="palette"}
T:Dropdown{
Title="Theme",Values=names,Value=Th().Name,Flag=false,
Callback=function(v)
RestoreColors()
ui:SetTheme(v)
Glass(v)
end,
}
T:Input{
Title="Background",Desc="Image id (rbxassetid)",Placeholder="image id",Flag=false,
Callback=function(v)ui:SetBackground(v)end,
}
T:Slider{
Title="Background opacity",Step=0.05,Value={Min=0,Max=1,Default=0.5},Flag=false,
Callback=function(v)ui:SetBackgroundOpacity(v)end,
}
local function CP(key,title,field)
local cur=Th()[field]
T:Colorpicker{
Title=title,Default=typeof(cur)=="Color3"and cur or Color3.new(1,1,1),Flag=false,
Callback=function(c)
tc[key]=c
ApplyColors()
end,
}
end
CP("Accent","Accent","Primary")
CP("Background","Background","Background")
CP("Surface","Surface","ElementBackground")
CP("Text","Text","Text")
CP("Muted","Muted text","Placeholder")
T:Button{Title="Reset colors",Flag=false,Callback=function()
RestoreColors()
ui:SetTheme(Th().Name)
end}

task.wait()
local C=TB:Tab{Title="Configs",Icon="save"}
if not cm then
C:Paragraph{Title="Not available",Desc="Needs writefile and a Folder in CreateWindow"}
else
C:Input{Title="Config name",Placeholder="config name",Flag=false,Callback=function(v)cfgName=v end}
local l={"--"}
for _,n in ipairs(Names())do table.insert(l,n)end
dd=C:Dropdown{
Title="Config",Values=l,Value="--",Flag=false,
Callback=function(v)sel=v~="--"and v or nil end,
}
local cols=C:Columns{Gap=6,MinWidth=200}
cols.Left:Button{Title="Create",Flag=false,Callback=act.Create}
cols.Right:Button{Title="Save",Flag=false,Callback=act.Save}
cols.Left:Button{Title="Load",Flag=false,Callback=act.Load}
cols.Right:Button{Title="Delete",Color=Color3.fromHex"#ef4444",Flag=false,Callback=act.Delete}
cols.Left:Button{Title="Set autoload",Flag=false,Callback=act.SetAuto}
cols.Right:Button{Title="Clear autoload",Flag=false,Callback=act.ClearAuto}
cols.Left:Button{Title="Rename",Flag=false,Callback=act.Rename}
cols.Right:Button{Title="Reset",Color=Color3.fromHex"#ef4444",Flag=false,Callback=act.Reset}
statusEl=C:Paragraph{Title="Status",Desc="loaded: none   |   autoload: none"}
C:Divider{}
C:Button{Title="Copy code",Flag=false,Callback=act.Copy}
C:Input{Title="Config code",Placeholder="paste a config code...",Flag=false,Callback=function(v)pasted=v end}
C:Button{Title="Import code",Flag=false,Callback=act.Import}
Status()
end
ready=true
return st
end

if cm and av.AutoLoadConfig~=false then
task.spawn(function()
local t0=os.clock()
repeat task.wait(0.5)until os.clock()-(aw._lastEl or t0)>1.5 or os.clock()-t0>20
local n=Autoload()
if n then
local ok,data=pcall(function()return Cfg(n):Load()end)
if ok and type(data)=="table"then ApplyThemeState(data.GaleTheme)end
loaded=n
Status()
end
end)
end

local open=false
local holder=Nw("Frame",{
Name="Holder",
Position=UDim2.new(0,8,0,44),
Size=UDim2.new(1,-16,1,-52),
BackgroundTransparency=1,
ClipsDescendants=true,
})
local catcher=Nw("TextButton",{
Name="SettingsCatcher",Text="",AutoButtonColor=false,Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,Visible=false,ZIndex=9990,Parent=main,
})
catcher.Position=UDim2.fromOffset(0,aw.Topbar.Height)
catcher.Size=UDim2.new(1,0,1,-aw.Topbar.Height)
local panelY=aw.Topbar.Height+6
local panel=Cr.NewRoundFrame(18,"Squircle",{
Name="SettingsPanel",
Size=UDim2.new(0,380,0.88,-panelY),
AnchorPoint=Vector2.new(1,0),
Position=UDim2.new(1,-(aw.UIPadding/2),0,panelY),
Visible=false,ZIndex=9991,Parent=main,
ThemeTag={ImageColor3="Dialog",ImageTransparency="GlassPanelTransparency"},
},{
Nw("UISizeConstraint",{MaxSize=Vector2.new(380,540)}),
Cr.NewRoundFrame(18,"SquircleOutline",{
Size=UDim2.fromScale(1,1),ThemeTag={ImageColor3="Primary"},ImageTransparency=0.8,
}),
Nw("TextLabel",{
Text="UI Settings",TextSize=15,Position=UDim2.new(0,18,0,14),Size=UDim2.new(1,-36,0,20),
BackgroundTransparency=1,TextXAlignment="Left",
FontFace=Font_(Enum.FontWeight.SemiBold),ThemeTag={TextColor3="Text"},
}),
holder,
})

local gear=Nw("TextButton",{
Name="GaleGear",Text="",AutoButtonColor=false,
Size=UDim2.fromOffset(28,28),AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,-38,0.5,0),BackgroundTransparency=1,ZIndex=50,Parent=top,
})
local gbg=Cr.NewRoundFrame(999,"Squircle",{
Size=UDim2.fromScale(1,1),ImageTransparency=1,ThemeTag={ImageColor3="Text"},Parent=gear,
})
local gicon=Cr.Image("settings","settings",0,aw.Folder,"WindowGear",true)
gicon.Size=UDim2.fromOffset(16,16)
gicon.AnchorPoint=Vector2.new(0.5,0.5)
gicon.Position=UDim2.fromScale(0.5,0.5)
gicon.Parent=gear
aw._gear=gear
if aw._PlaceTop then aw._PlaceTop()end

local function SetOpen(v)
open=v
catcher.Visible=v
panel.Visible=v
Tw(gbg,0.18,{ImageTransparency=v and 0.85 or 1}):Play()
Tw(gicon,0.3,{Rotation=v and 90 or 0},Q,O):Play()
if v and aw._popClose then for k,f in next,aw._popClose do if k~="settings"then pcall(f)end end end
if v then
Build()
while not ready do task.wait()end
if not open then return end
local canvas=st.UIElements.ContainerFrameCanvas
canvas.Parent=holder
canvas.Position=UDim2.fromOffset(0,0)
canvas.Size=UDim2.fromScale(1,1)
canvas.Visible=true
local cam=workspace.CurrentCamera
local out=cam~=nil and cam.ViewportSize.X-(main.AbsolutePosition.X+main.AbsoluteSize.X)>=380+16
panel.AnchorPoint=out and Vector2.new(0,0)or Vector2.new(1,0)
panel.Size=out and UDim2.new(0,380,0.88,0)or UDim2.new(0,380,0.88,-panelY)
panel.Position=out and UDim2.new(1,0,0,0)or UDim2.new(1,-(aw.UIPadding/2),0,panelY-10)
Tw(panel,0.25,{Position=out and UDim2.new(1,12,0,0)or UDim2.new(1,-(aw.UIPadding/2),0,panelY)},Q,O):Play()
end
end
task.delay(1.2,function()
if not st then Build()end
end)
aw._popClose=aw._popClose or{}
aw._popClose.settings=function()if open then SetOpen(false)end end
Cr.AddSignal(gear.MouseButton1Click,function()SetOpen(not open)end)
Cr.AddSignal(catcher.MouseButton1Click,function()SetOpen(false)end)
Cr.AddSignal(gear.MouseEnter,function()if not open then Tw(gbg,0.15,{ImageTransparency=0.9}):Play()end end)
Cr.AddSignal(gear.MouseLeave,function()if not open then Tw(gbg,0.15,{ImageTransparency=1}):Play()end end)
end)
Try("keybind",function()
local UIS=game:GetService"UserInputService"
local accent=a.acc()
local entries={}
local listening
local host=aw.UIElements.Main.Parent
local show=av.KeybindList~=false
local alive=true
local POS={
["Left Middle"]={Vector2.new(0,0.5),UDim2.new(0,14,0.5,0)},
["Left Top"]={Vector2.new(0,0),UDim2.new(0,14,0,74)},
["Left Bottom"]={Vector2.new(0,1),UDim2.new(0,14,1,-74)},
["Right Middle"]={Vector2.new(1,0.5),UDim2.new(1,-14,0.5,0)},
["Right Top"]={Vector2.new(1,0),UDim2.new(1,-14,0,74)},
["Right Bottom"]={Vector2.new(1,1),UDim2.new(1,-14,1,-74)},
["Top Center"]={Vector2.new(0.5,0),UDim2.new(0.5,0,0,14)},
["Bottom Center"]={Vector2.new(0.5,1),UDim2.new(0.5,0,1,-14)},
["Center"]={Vector2.new(0.5,0.5),UDim2.new(0.5,0,0.5,0)},
}
local ORDER={"Left Middle","Left Top","Left Bottom","Right Middle","Right Top","Right Bottom","Top Center","Bottom Center","Center"}
local posName=POS[av.KeybindListPosition]and av.KeybindListPosition or"Left Middle"

aw._cleanups=aw._cleanups or{}
local baseDestroy=aw.Destroy
aw.Destroy=function(self,...)
for _,f in ipairs(aw._cleanups)do pcall(f)end
return baseDestroy(self,...)
end

local hud=Cr.NewRoundFrame(14,"Squircle",{
Name="GaleKeybinds",
Size=UDim2.fromOffset(180,0),
AutomaticSize="Y",
AnchorPoint=POS[posName][1],
Position=POS[posName][2],
Visible=false,
ZIndex=6,
Parent=host,
ThemeTag={ImageColor3="Dialog",ImageTransparency="GlassPanelTransparency"},
},{
(Cr.NewRoundFrame(14,"SquircleOutline",{
Size=UDim2.fromScale(1,1),ImageColor3=accent,ImageTransparency=0.75,
})),
})
local content=Nw("Frame",{
Name="Content",Size=UDim2.new(1,0,0,0),AutomaticSize="Y",BackgroundTransparency=1,Parent=hud,
},{
Nw("UIPadding",{
PaddingTop=UDim.new(0,10),PaddingBottom=UDim.new(0,10),
PaddingLeft=UDim.new(0,10),PaddingRight=UDim.new(0,10),
}),
Nw("UIListLayout",{FillDirection="Vertical",Padding=UDim.new(0,6),SortOrder="LayoutOrder"}),
})
Nw("TextLabel",{
Name="Head",LayoutOrder=0,Text="KEYBINDS",TextSize=11,Size=UDim2.new(1,0,0,14),
BackgroundTransparency=1,TextXAlignment="Left",TextTransparency=0.4,
FontFace=Font_(Enum.FontWeight.Bold),ThemeTag={TextColor3="Text"},Parent=content,
})
local body=Nw("Frame",{
Name="Body",LayoutOrder=1,Size=UDim2.new(1,0,0,0),AutomaticSize="Y",BackgroundTransparency=1,Parent=content,
},{
Nw("UIListLayout",{FillDirection="Vertical",Padding=UDim.new(0,4),SortOrder="LayoutOrder"}),
})

local function KeyText(k)
return k and k.Name or"None"
end

local function Apply()
hud.Visible=show and#entries>0
end

local function Refresh()
for _,e in ipairs(entries)do
local on=e.El.Value==true
e.On=on
e.Dot.BackgroundColor3=on and accent or Color3.fromRGB(110,120,130)
e.Name.TextTransparency=on and 0 or 0.45
e.Chip.Text=listening==e and"..."or KeyText(e.Key)
e.HudKey.Text=KeyText(e.Key)
e.Row.Visible=e.Key~=nil or on
end
Apply()
end
aw._KBRefresh=Refresh

function aw._KB(el,cfg)
local row=el.ToggleFrame and el.ToggleFrame.UIElements and el.ToggleFrame.UIElements.Main
if not row then return end
local key
local kb=cfg.Keybind
if typeof(kb)=="EnumItem"then
key=kb
elseif type(kb)=="string"and kb~=""and kb~="None"then
local ok,k=pcall(function()return Enum.KeyCode[kb]end)
if ok then key=k end
end
local e={
El=el,
Key=key,
Id=type(cfg.Flag)=="string"and cfg.Flag or("kb:"..tostring(cfg.Title)),
}
e.Chip=Nw("TextButton",{
Name="KeybindChip",Text=KeyText(key),TextSize=11,AutoButtonColor=false,
AutomaticSize="X",Size=UDim2.fromOffset(0,22),
AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-64,0.5,0),
BackgroundTransparency=0.85,BackgroundColor3=accent,
FontFace=Font_(Enum.FontWeight.SemiBold),TextColor3=accent,ZIndex=3,Parent=row,
},{
Nw("UICorner",{CornerRadius=UDim.new(0,8)}),
Nw("UIPadding",{PaddingLeft=UDim.new(0,8),PaddingRight=UDim.new(0,8)}),
})
Cr.AddSignal(e.Chip.MouseButton1Click,function()
listening=e
Refresh()
end)
e.Row=Nw("Frame",{
Size=UDim2.new(1,0,0,20),BackgroundTransparency=1,LayoutOrder=#entries+1,Parent=body,
},{
Nw("UIListLayout",{FillDirection="Horizontal",VerticalAlignment="Center",Padding=UDim.new(0,8),SortOrder="LayoutOrder"}),
})
e.Dot=Nw("Frame",{
LayoutOrder=1,Size=UDim2.fromOffset(8,8),BackgroundColor3=accent,BorderSizePixel=0,Parent=e.Row,
},{Nw("UICorner",{CornerRadius=UDim.new(1,0)})})
e.Name=Nw("TextLabel",{
LayoutOrder=2,Text=tostring(cfg.Title or"Toggle"),TextSize=13,Size=UDim2.new(1,-66,1,0),
BackgroundTransparency=1,TextXAlignment="Left",TextTruncate="AtEnd",
FontFace=Font_(Enum.FontWeight.Medium),ThemeTag={TextColor3="Text"},Parent=e.Row,
})
e.HudKey=Nw("TextLabel",{
LayoutOrder=3,Text=KeyText(key),TextSize=11,Size=UDim2.fromOffset(40,16),
BackgroundTransparency=0.88,BackgroundColor3=accent,TextColor3=accent,
FontFace=Font_(Enum.FontWeight.SemiBold),Parent=e.Row,
},{Nw("UICorner",{CornerRadius=UDim.new(0,6)})})
table.insert(entries,e)
Refresh()
end

function aw._KBState()
local out={}
for _,e in ipairs(entries)do out[e.Id]=KeyText(e.Key)end
return out
end

function aw._KBApply(map)
if type(map)~="table"then return end
for _,e in ipairs(entries)do
local n=map[e.Id]
if n~=nil then
if n=="None"then
e.Key=nil
else
local ok,k=pcall(function()return Enum.KeyCode[n]end)
if ok then e.Key=k end
end
end
end
Refresh()
end

Cr.AddSignal(UIS.InputBegan,function(i,gp)
if i.UserInputType~=Enum.UserInputType.Keyboard then return end
if listening then
local e=listening
listening=nil
if i.KeyCode==Enum.KeyCode.Escape then
e.Key=nil
elseif i.KeyCode~=Enum.KeyCode.Unknown then
e.Key=i.KeyCode
end
Refresh()
return
end
if gp or UIS:GetFocusedTextBox()then return end
for _,e in ipairs(entries)do
if e.Key==i.KeyCode and not e.El.Locked then
e.El:Set(not e.El.Value)
end
end
end)

task.spawn(function()
while alive do
task.wait(0.25)
if hud.Visible then
for _,e in ipairs(entries)do
if(e.El.Value==true)~=e.On then
Refresh()
break
end
end
end
end
end)

aw.KeybindList={
Positions=ORDER,
SetPosition=function(_,name)
local p=POS[name]
if not p then return end
posName=name
hud.AnchorPoint=p[1]
hud.Position=p[2]
end,
GetPosition=function()return posName end,
SetVisible=function(_,v)
show=v==true
Apply()
end,
IsVisible=function()return show end,
}

table.insert(aw._cleanups,function()
alive=false
hud:Destroy()
end)
end)
Try("esp preview",function()
local Players=game:GetService"Players"
local accent=Color3.fromHex"#3aa6bd"
local plr=Players.LocalPlayer
local W=232
local white=Color3.new(1,1,1)
local ORDER={"Box","Name","Health","Tool","Distance","Snapline","HeadDot","Chams"}
local LABEL={Box="Box",Name="Name",Health="Health bar",Tool="Tool",Distance="Distance",Snapline="Snapline",HeadDot="Head dot",Chams="Chams"}
local esp={Enabled=false,Visible=false,Elements={Box=true,Name=true,Health=true,Tool=true,Distance=true,Snapline=false,HeadDot=false,Chams=false}}
local panel,vp,cam,clone,list,listOpen
local parts={}
local btns={}
local alive=true
local conns={}
local tracks={}
local orig={}
local ents={}
local StyleAll=function()end
local UpdatePill=function()end
local listeners={}
if type(av.ESPCallback)=="function"then table.insert(listeners,av.ESPCallback)end
local function Fire(name,v)
StyleAll()
for _,f in ipairs(listeners)do
task.spawn(pcall,f,name,v)
end
end
local token=0

aw._cleanups=aw._cleanups or{}

local function Tint(on)
if not clone then return end
for _,p in ipairs(clone:GetDescendants())do
if p:IsA"BasePart"and p.Name~="HumanoidRootPart"then
if on then
if not orig[p]then orig[p]={p.Color,p.Material,p.Transparency}end
p.Color=accent:Lerp(white,0.35)
p.Material=Enum.Material.Neon
p.Transparency=0.35
elseif orig[p]then
p.Color,p.Material,p.Transparency=orig[p][1],orig[p][2],orig[p][3]
orig[p]=nil
end
end
end
end

local function Layout()
if not panel then return end
local e=esp.Elements
parts.Box.Visible=e.Box
parts.Name.Visible=e.Name
parts.Health.Visible=e.Health
parts.Tool.Visible=e.Tool
parts.Dist.Visible=e.Distance
parts.Snap.Visible=e.Snapline
parts.Head.Visible=e.HeadDot
for k,b in next,btns do
Tw(b.Check,0.15,{BackgroundTransparency=e[k]and 0 or 1}):Play()
end
end

local function Stop()
for _,t in ipairs(tracks)do pcall(function()t:Stop(0)t:Destroy()end)end
tracks={}
end

local function Clear()
Stop()
orig={}
if clone then clone:Destroy()clone=nil end
end

local function Mirror()
Stop()
local char=plr.Character
local hum=char and char:FindFirstChildOfClass"Humanoid"
local chum=clone and clone:FindFirstChildOfClass"Humanoid"
if not(hum and chum)then return end
local real=hum:FindFirstChildOfClass"Animator"
local fake=chum:FindFirstChildOfClass"Animator"or Nw("Animator",{Parent=chum})
local function Play(tr)
if not clone then return end
local ok,t=pcall(function()return fake:LoadAnimation(tr.Animation)end)
if not(ok and t)then return end
t.Priority=tr.Priority
t.Looped=tr.Looped
table.insert(tracks,t)
t:Play(0.1,1,tr.Speed)
local c
c=tr.Stopped:Connect(function()
c:Disconnect()
pcall(function()t:Stop(0.15)end)
end)
end
if real then
for _,tr in ipairs(real:GetPlayingAnimationTracks())do Play(tr)end
table.insert(conns,real.AnimationPlayed:Connect(Play))
end
end

local function Frame()
if not(clone and cam)then return end
local ok,cf,size=pcall(function()return clone:GetBoundingBox()end)
if not ok then return end
local fov=math.rad(cam.FieldOfView)
local dist=(size.Y*0.5)/math.tan(fov/2)*1.18+size.Z*0.5
local root=clone:FindFirstChild"HumanoidRootPart"
local look=root and root.CFrame.LookVector or cf.LookVector
cam.CFrame=CFrame.lookAt(cf.Position+look*dist,cf.Position)
end

local function Load()
Clear()
local char=plr.Character
if not char then return end
local ok=pcall(function()
char.Archivable=true
clone=char:Clone()
end)
if not ok or not clone then return end
for _,d in ipairs(clone:GetDescendants())do
if d:IsA"BaseScript"or d:IsA"Sound"or d:IsA"ForceField"or d:IsA"Tool"then
d:Destroy()
end
end
local hum=clone:FindFirstChildOfClass"Humanoid"
if hum then hum.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None end
local root=clone:FindFirstChild"HumanoidRootPart"
if root then root.Anchored=true end
clone.Parent=vp
Frame()
if esp.Elements.Chams then Tint(true)end
end

local function Update()
if not(panel and panel.Visible)then return end
local char=plr.Character
local hum=char and char:FindFirstChildOfClass"Humanoid"
if hum then
local f=parts.Health:FindFirstChild"Fill"
local p=math.clamp(hum.Health/math.max(hum.MaxHealth,1),0,1)
Tw(f,0.2,{Size=UDim2.fromScale(1,p),BackgroundColor3=Color3.fromRGB(255*(1-p)+80*p,70+150*p,90)}):Play()
parts.HpText.Text=math.floor(hum.Health+0.5).." HP"
end
local tool=char and char:FindFirstChildOfClass"Tool"
parts.ToolText.Text=tool and tool.Name or"Unarmed"
local root=char and char:FindFirstChild"HumanoidRootPart"
local cur=workspace.CurrentCamera
if root and cur then
parts.Dist.Text=math.floor((cur.CFrame.Position-root.Position).Magnitude).."m"
end
end

local function Bind()
for _,c in ipairs(conns)do c:Disconnect()end
conns={}
local char=plr.Character
if not char then return end
local hum=char:FindFirstChildOfClass"Humanoid"
if hum then table.insert(conns,hum.HealthChanged:Connect(Update))end
table.insert(conns,char.ChildAdded:Connect(Update))
table.insert(conns,char.ChildRemoved:Connect(Update))
Mirror()
end

local function Corners(parent)
for _,d in ipairs{{0,0},{1,0},{0,1},{1,1}}do
local ax,ay=d[1],d[2]
Nw("Frame",{
AnchorPoint=Vector2.new(ax,ay),Position=UDim2.fromScale(ax,ay),Size=UDim2.fromOffset(16,2),
BackgroundColor3=white,BorderSizePixel=0,Parent=parent,
})
Nw("Frame",{
AnchorPoint=Vector2.new(ax,ay),Position=UDim2.fromScale(ax,ay),Size=UDim2.fromOffset(2,16),
BackgroundColor3=white,BorderSizePixel=0,Parent=parent,
})
end
end

local function Build()
if panel then return end
panel=Cr.NewRoundFrame(18,"Squircle",{
Name="GaleESP",
Size=UDim2.new(0,W,0.84,0),
Position=UDim2.new(0,-(W+12),0,0),
Visible=false,
ZIndex=4,
Parent=main,
ThemeTag={ImageColor3="Dialog",ImageTransparency="GlassPanelTransparency"},
})
Nw("UIStroke",{Color=white,Transparency=0.9,Thickness=1,ApplyStrokeMode="Border",Parent=panel})
Nw("Frame",{
Position=UDim2.fromOffset(16,19),Size=UDim2.fromOffset(8,8),BackgroundColor3=Color3.fromRGB(74,222,128),
BorderSizePixel=0,Parent=panel,
},{Nw("UICorner",{CornerRadius=UDim.new(1,0)})})
Nw("TextLabel",{
Text="ESP Preview",TextSize=14,Position=UDim2.fromOffset(32,14),Size=UDim2.new(0.6,-32,0,18),
BackgroundTransparency=1,TextXAlignment="Left",FontFace=Font_(Enum.FontWeight.Bold),
ThemeTag={TextColor3="Text"},Parent=panel,
})
local pill=Nw("TextButton",{
Text="",AutoButtonColor=false,AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-14,0,12),Size=UDim2.fromOffset(44,22),
BackgroundColor3=Color3.fromRGB(70,76,86),Parent=panel,
},{Nw("UICorner",{CornerRadius=UDim.new(1,0)})})
local knob=Nw("Frame",{
AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,3,0.5,0),Size=UDim2.fromOffset(16,16),
BackgroundColor3=white,BorderSizePixel=0,Parent=pill,
},{Nw("UICorner",{CornerRadius=UDim.new(1,0)})})
UpdatePill=function()
Tw(pill,0.15,{BackgroundColor3=esp.Enabled and accent or Color3.fromRGB(70,76,86)}):Play()
Tw(knob,0.15,{Position=esp.Enabled and UDim2.new(0,25,0.5,0)or UDim2.new(0,3,0.5,0)}):Play()
end
Cr.AddSignal(pill.MouseButton1Click,function()esp:SetEnabled(not esp.Enabled)end)
UpdatePill()

local mb=Nw("TextButton",{
Name="Manage",Text="",AutoButtonColor=false,
Position=UDim2.fromOffset(12,44),Size=UDim2.new(1,-24,0,36),BackgroundColor3=white,BackgroundTransparency=0.94,
ZIndex=6,Parent=panel,
},{
Nw("UICorner",{CornerRadius=UDim.new(0,11)}),
Nw("TextLabel",{
Text="Manage Elements",TextSize=13,Position=UDim2.fromOffset(14,0),Size=UDim2.new(1,-44,1,0),
BackgroundTransparency=1,TextXAlignment="Left",FontFace=Font_(Enum.FontWeight.Medium),
ThemeTag={TextColor3="Text"},ZIndex=6,
}),
})
local chev=Cr.Image("chevron-down","esp:chev",0,aw.Folder,"WindowGear",true)
chev.Size=UDim2.fromOffset(16,16)
chev.AnchorPoint=Vector2.new(1,0.5)
chev.Position=UDim2.new(1,-12,0.5,0)
chev.ZIndex=6
chev.Parent=mb

local area=Cr.NewRoundFrame(14,"Squircle",{
Position=UDim2.fromOffset(12,88),Size=UDim2.new(1,-24,1,-100),
ImageColor3=Color3.fromRGB(6,10,14),ImageTransparency=0.35,Parent=panel,
},{
Nw("UIGradient",{Rotation=90,Color=ColorSequence.new(Color3.fromRGB(70,86,100),Color3.fromRGB(255,255,255))}),
})
Nw("Frame",{
AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,1,-35),Size=UDim2.new(0.5,0,0,10),
BackgroundColor3=Color3.new(0,0,0),BackgroundTransparency=0.55,BorderSizePixel=0,Parent=area,
},{Nw("UICorner",{CornerRadius=UDim.new(1,0)})})
vp=Nw("ViewportFrame",{
Size=UDim2.fromScale(1,1),BackgroundTransparency=1,
Ambient=Color3.fromRGB(170,170,180),LightColor=Color3.fromRGB(255,255,255),Parent=area,
})
cam=Nw("Camera",{FieldOfView=30,Parent=vp})
vp.CurrentCamera=cam
local overlay=Nw("Frame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ZIndex=5,Parent=area})
parts.Name=Nw("TextLabel",{
AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,8),Size=UDim2.new(1,-16,0,16),
BackgroundTransparency=1,Text=plr.DisplayName,TextSize=13,TextColor3=white,TextTruncate="AtEnd",
FontFace=Font_(Enum.FontWeight.Medium),Parent=overlay,
})
parts.Box=Nw("Frame",{
AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.new(0.56,0,1,-70),
BackgroundTransparency=1,Parent=overlay,
})
Corners(parts.Box)
local ref=Nw("Frame",{
AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.new(0.56,0,1,-70),
BackgroundTransparency=1,Parent=overlay,
})
parts.Head=Nw("Frame",{
AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.075),Size=UDim2.fromOffset(9,9),
BackgroundTransparency=1,Visible=false,Parent=ref,
},{
Nw("UICorner",{CornerRadius=UDim.new(1,0)}),
Nw("UIStroke",{Color=Color3.fromRGB(255,90,90),Thickness=1.5}),
})
parts.Snap=Nw("Frame",{
AnchorPoint=Vector2.new(0.5,1),Position=UDim2.new(0.5,0,1,0),Size=UDim2.fromOffset(1,35),
BackgroundColor3=white,BackgroundTransparency=0.35,BorderSizePixel=0,Visible=false,Parent=overlay,
})
parts.Health=Nw("Frame",{
AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(0.22,-2,0.5,0),Size=UDim2.new(0,3,1,-70),
BackgroundColor3=Color3.fromRGB(30,36,44),BorderSizePixel=0,Parent=overlay,
},{
Nw("Frame",{
Name="Fill",AnchorPoint=Vector2.new(0,1),Position=UDim2.fromScale(0,1),Size=UDim2.fromScale(1,1),
BackgroundColor3=Color3.fromRGB(80,220,120),BorderSizePixel=0,
}),
})
parts.HpText=Nw("TextLabel",{
AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,8,1,-26),Size=UDim2.fromOffset(50,14),
BackgroundTransparency=1,Text="100 HP",TextSize=10,TextXAlignment="Left",TextColor3=Color3.fromRGB(190,205,215),
FontFace=Font_(Enum.FontWeight.Medium),Parent=overlay,
})
parts.Tool=Nw("Frame",{
AnchorPoint=Vector2.new(0.5,1),Position=UDim2.new(0.5,0,1,-8),Size=UDim2.new(1,-16,0,16),BackgroundTransparency=1,Parent=overlay,
},{
Nw("UIListLayout",{FillDirection="Horizontal",HorizontalAlignment="Center",VerticalAlignment="Center",Padding=UDim.new(0,5),SortOrder="LayoutOrder"}),
})
local ti=Cr.Image("swords","esp:tool",0,aw.Folder,"WindowGear",true)
ti.Size=UDim2.fromOffset(12,12)
ti.LayoutOrder=1
ti.Parent=parts.Tool
parts.ToolText=Nw("TextLabel",{
LayoutOrder=2,AutomaticSize="X",Size=UDim2.fromOffset(0,16),BackgroundTransparency=1,Text="Unarmed",TextSize=11,
TextColor3=white,FontFace=Font_(Enum.FontWeight.Medium),Parent=parts.Tool,
})
parts.Dist=Nw("TextLabel",{
AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,-10,1,-26),Size=UDim2.fromOffset(50,14),
BackgroundTransparency=1,Text="0m",TextSize=10,TextXAlignment="Right",TextColor3=Color3.fromRGB(190,205,215),
FontFace=Font_(Enum.FontWeight.Medium),Parent=overlay,
})
parts.Tint=Tint

list=Cr.NewRoundFrame(12,"Squircle",{
Name="List",Position=UDim2.new(0,12,0,84),
Size=UDim2.new(1,-24,0,0),Visible=false,ZIndex=8,ClipsDescendants=true,Parent=panel,
ThemeTag={ImageColor3="DropdownBackground",ImageTransparency="DropdownTransparency"},
},{
Nw("UIPadding",{PaddingTop=UDim.new(0,6),PaddingBottom=UDim.new(0,6),PaddingLeft=UDim.new(0,6),PaddingRight=UDim.new(0,6)}),
Nw("UIListLayout",{SortOrder="LayoutOrder",Padding=UDim.new(0,0)}),
})
local full=#ORDER*30+12
for i,name in ipairs(ORDER)do
local b=Nw("TextButton",{
LayoutOrder=i,Text="",AutoButtonColor=false,Size=UDim2.new(1,0,0,30),BackgroundColor3=white,
BackgroundTransparency=1,ZIndex=9,Parent=list,
},{
Nw("UICorner",{CornerRadius=UDim.new(0,8)}),
Nw("TextLabel",{
Text=LABEL[name],TextSize=12,Position=UDim2.fromOffset(10,0),Size=UDim2.new(1,-40,1,0),BackgroundTransparency=1,
TextXAlignment="Left",FontFace=Font_(Enum.FontWeight.Medium),ThemeTag={TextColor3="Text"},ZIndex=9,
}),
})
local ck=Nw("Frame",{
Name="Check",AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-10,0.5,0),Size=UDim2.fromOffset(10,10),
BackgroundColor3=accent,BackgroundTransparency=esp.Elements[name]and 0 or 1,BorderSizePixel=0,ZIndex=9,Parent=b,
},{
Nw("UICorner",{CornerRadius=UDim.new(1,0)}),
Nw("UIStroke",{Color=accent,Thickness=1.2}),
})
btns[name]={Check=ck}
Cr.AddSignal(b.MouseEnter,function()Tw(b,0.12,{BackgroundTransparency=0.92}):Play()end)
Cr.AddSignal(b.MouseLeave,function()Tw(b,0.12,{BackgroundTransparency=1}):Play()end)
Cr.AddSignal(b.MouseButton1Click,function()
esp.Elements[name]=not esp.Elements[name]
if name=="Chams"then Tint(esp.Elements.Chams)end
Layout()
Fire(name,esp.Elements[name])
end)
end
Cr.AddSignal(mb.MouseButton1Click,function()
listOpen=not listOpen
if listOpen then
list.Visible=true
Tw(list,0.22,{Size=UDim2.new(1,-24,0,full)},Q,O):Play()
else
Tw(list,0.16,{Size=UDim2.new(1,-24,0,0)}):Play()
task.delay(0.17,function()if not listOpen then list.Visible=false end end)
end
Tw(chev,0.2,{Rotation=listOpen and 180 or 0}):Play()
end)
Cr.AddSignal(plr.CharacterAdded,function()
if esp.Visible then
task.wait(1)
if esp.Visible and alive then
Load()
Bind()
Update()
end
end
end)
Layout()
end

function esp.SetVisible(_,v)
v=v==true
if v==esp.Visible then return end
esp.Visible=v
Fire("Visible",v)
token=token+1
local my=token
if v then
Build()
panel.Position=UDim2.new(0,-(W+12)+18,0,0)
panel.Visible=true
Tw(panel,0.3,{Position=UDim2.new(0,-(W+12),0,0)},Q,O):Play()
if not clone then Load()end
Bind()
Update()
task.spawn(function()
while alive and esp.Visible and token==my do
task.wait(0.5)
Update()
end
end)
elseif panel then
panel.Visible=false
Clear()
for _,c in ipairs(conns)do c:Disconnect()end
conns={}
end
end

function esp.Set(_,name,v)
if esp.Elements[name]~=nil then
esp.Elements[name]=v==true
if name=="Chams"then Tint(esp.Elements.Chams)end
Layout()
Fire(name,esp.Elements[name])
end
end
function esp.Get(_,name)
return esp.Elements[name]==true
end
function esp.OnChanged(_,fn)
if type(fn)~="function"then return end
table.insert(listeners,fn)
for k,v in next,esp.Elements do task.spawn(pcall,fn,k,v)end
end

local RunService=game:GetService"RunService"
local host=aw.UIElements.Main.Parent.Parent
local screen,folder,stepConn
local running=0

local function Kill(e)
if e.Frame then e.Frame:Destroy()end
if e.Line then e.Line:Destroy()end
if e.Cham then e.Cham:Destroy()end
end

local function Make(p,char)
if not screen then return nil end
local root=char:FindFirstChild"HumanoidRootPart"or char.PrimaryPart or char:FindFirstChild"Head"or char:FindFirstChildWhichIsA"BasePart"
local hum=char:FindFirstChildOfClass"Humanoid"
if not root then return nil end
local e={P=p,Char=char,Root=root,Hum=hum}
e.Frame=Nw("Frame",{Name=p.Name,BackgroundTransparency=1,Visible=false,Parent=screen})
e.Box=Nw("Frame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Parent=e.Frame})
Corners(e.Box)
e.Name=Nw("TextLabel",{
AnchorPoint=Vector2.new(0.5,1),Position=UDim2.new(0.5,0,0,-3),Size=UDim2.fromOffset(140,14),BackgroundTransparency=1,
Text=p.DisplayName,TextSize=12,TextColor3=white,TextStrokeTransparency=0.4,FontFace=Font_(Enum.FontWeight.Medium),Parent=e.Frame,
})
e.Health=Nw("Frame",{
AnchorPoint=Vector2.new(1,0),Position=UDim2.new(0,-5,0,0),Size=UDim2.new(0,3,1,0),
BackgroundColor3=Color3.fromRGB(30,36,44),BorderSizePixel=0,Parent=e.Frame,
},{
Nw("Frame",{
Name="Fill",AnchorPoint=Vector2.new(0,1),Position=UDim2.fromScale(0,1),Size=UDim2.fromScale(1,1),
BackgroundColor3=Color3.fromRGB(80,220,120),BorderSizePixel=0,
}),
})
e.Tool=Nw("TextLabel",{
AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,1,3),Size=UDim2.fromOffset(140,13),BackgroundTransparency=1,
Text="",TextSize=11,TextColor3=white,TextStrokeTransparency=0.4,FontFace=Font_(Enum.FontWeight.Medium),Parent=e.Frame,
})
e.Dist=Nw("TextLabel",{
AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,1,16),Size=UDim2.fromOffset(140,13),BackgroundTransparency=1,
Text="",TextSize=11,TextColor3=Color3.fromRGB(190,205,215),TextStrokeTransparency=0.4,FontFace=Font_(Enum.FontWeight.Medium),Parent=e.Frame,
})
e.Head=Nw("Frame",{
AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.07),Size=UDim2.fromOffset(7,7),
BackgroundColor3=Color3.fromRGB(255,90,90),BorderSizePixel=0,Parent=e.Frame,
},{Nw("UICorner",{CornerRadius=UDim.new(1,0)})})
e.Line=Nw("Frame",{
AnchorPoint=Vector2.new(0.5,0.5),BackgroundColor3=white,BackgroundTransparency=0.35,BorderSizePixel=0,Visible=false,Parent=screen,
})
e.Cham=Nw("Highlight",{
Adornee=char,FillColor=accent,FillTransparency=0.65,OutlineColor=white,OutlineTransparency=0.2,
DepthMode=Enum.HighlightDepthMode.AlwaysOnTop,Enabled=esp.Elements.Chams,Parent=folder,
})
return e
end

local function Style(e)
local el=esp.Elements
e.Box.Visible=el.Box
e.Name.Visible=el.Name
e.Health.Visible=el.Health
e.Tool.Visible=el.Tool
e.Dist.Visible=el.Distance
e.Head.Visible=el.HeadDot
e.Cham.Enabled=el.Chams
if not el.Snapline then e.Line.Visible=false end
end
StyleAll=function()
for _,e in next,ents do Style(e)end
end

local function Text(e)
local h=e.Hum
local p=h and math.clamp(h.Health/math.max(h.MaxHealth,1),0,1)or 1
local f=e.Health.Fill
f.Size=UDim2.fromScale(1,p)
f.BackgroundColor3=Color3.fromRGB(255*(1-p)+80*p,70+150*p,90)
local t=e.Char:FindFirstChildOfClass"Tool"
e.Tool.Text=t and t.Name or""
local c=workspace.CurrentCamera
e.Dist.Text=c and math.floor((c.CFrame.Position-e.Root.Position).Magnitude).."m"or""
end

local function Sync()
if not screen then return end
local seen={}
for _,p in ipairs(Players:GetPlayers())do
if p~=plr then
seen[p]=true
local char=p.Character
local e=ents[p]
if e and e.Char~=char then
Kill(e)
ents[p]=nil
e=nil
end
if e and not e.Root.Parent then
Kill(e)
ents[p]=nil
e=nil
end
if not e and char then
local ok,r=pcall(Make,p,char)
e=ok and r or nil
if e then
ents[p]=e
Style(e)
end
end
if e then pcall(Text,e)end
end
end
for p,e in next,ents do
if not seen[p]then
Kill(e)
ents[p]=nil
end
end
end

local function StepRaw()
local c=workspace.CurrentCamera
if not c then return end
local vp=c.ViewportSize
local snap=esp.Elements.Snapline
for _,e in next,ents do
local r=e.Root
if r.Parent and(not e.Hum or e.Hum.Health>0)then
local top,on1=c:WorldToViewportPoint(r.Position+Vector3.new(0,3,0))
local bot,on2=c:WorldToViewportPoint(r.Position-Vector3.new(0,3.2,0))
if(on1 or on2)and top.Z>0 and bot.Z>0 then
local h=math.max(math.abs(bot.Y-top.Y),6)
local w=h*0.55
e.Frame.Visible=true
e.Frame.Position=UDim2.fromOffset(math.floor(top.X-w/2),math.floor(math.min(top.Y,bot.Y)))
e.Frame.Size=UDim2.fromOffset(math.floor(w),math.floor(h))
if snap then
local dx,dy=bot.X-vp.X/2,bot.Y-vp.Y
e.Line.Visible=true
e.Line.Position=UDim2.fromOffset(vp.X/4+bot.X/2,vp.Y/2+bot.Y/2)
e.Line.Size=UDim2.fromOffset(math.sqrt(dx*dx+dy*dy),1)
e.Line.Rotation=math.deg(math.atan2(dy,dx))
end
else
e.Frame.Visible=false
e.Line.Visible=false
end
else
e.Frame.Visible=false
e.Line.Visible=false
end
end
end

local function Step()
local ok=pcall(StepRaw)
if not ok then
for _,e in next,ents do
if not(e.Frame and e.Frame.Parent)then Kill(e)ents[e.P]=nil end
end
end
end

function esp.SetEnabled(_,v)
v=v==true
if v==esp.Enabled then return end
esp.Enabled=v
running=running+1
local my=running
if stepConn then
stepConn:Disconnect()
stepConn=nil
end
for _,e in next,ents do Kill(e)end
ents={}
if screen then screen:Destroy()screen=nil end
if folder then folder:Destroy()folder=nil end
if v then
screen=Nw("ScreenGui",{Name="GaleESPWorld",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=2147482000,Parent=host})
folder=Nw("Folder",{Name="GaleESPChams",Parent=host})
pcall(Sync)
stepConn=RunService.RenderStepped:Connect(Step)
task.spawn(function()
while esp.Enabled and running==my and alive do
task.wait(0.3)
if esp.Enabled and running==my and alive then pcall(Sync)end
end
end)
end
Fire("Enabled",v)
if aw._PrefSet then aw._PrefSet("ESPWorld",v)end
UpdatePill()
end


aw.ESP=esp

if av.ESPEnabled==true then
task.defer(function()esp:SetEnabled(true)end)
end
if av.ESPPreview==true then
task.defer(function()esp:SetVisible(true)end)
end

table.insert(aw._cleanups,function()
alive=false
if stepConn then stepConn:Disconnect()end
if screen then screen:Destroy()end
if folder then folder:Destroy()end
Clear()
for _,c in ipairs(conns)do c:Disconnect()end
if panel then panel:Destroy()end
end)
end)
Try("profile",function()
if av.UISettings==false then return end
local Players=game:GetService"Players"
local plr=Players.LocalPlayer
local accent=ui.Themes[(ui.Theme and ui.Theme.Name)or"Liquid Glass"].Primary or Color3.fromHex"#3aa6bd"
local info=ui.KeyInfo or{}
local TierName=ui.KeyInfo and tostring(info.Tier or"Premium")or"Member"
local Gx=a.load'gx'

local base=Cr.NewRoundFrame(12,"Squircle",{
Size=UDim2.fromScale(1,1),ImageTransparency=0.95,ThemeTag={ImageColor3="Text"},
})
local ring=Cr.NewRoundFrame(12,"SquircleOutline",{
Size=UDim2.fromScale(1,1),ImageTransparency=1,ImageColor3=accent,
})
local avatar=Nw("ImageLabel",{
LayoutOrder=1,Size=UDim2.fromOffset(28,28),BackgroundTransparency=0.88,ScaleType="Crop",
ThemeTag={BackgroundColor3="Text"},
},{
Nw("UICorner",{CornerRadius=UDim.new(1,0)}),
Nw("UIStroke",{Color=accent,Thickness=1.5,Transparency=0.3}),
})
local nameL=Nw("TextLabel",{
Name="GaleNoTr",LayoutOrder=1,Size=UDim2.new(1,0,0,16),BackgroundTransparency=1,TextXAlignment="Left",TextTruncate="AtEnd",
Text="",TextSize=13,FontFace=Font_(Enum.FontWeight.SemiBold),ThemeTag={TextColor3="Text"},
})
local subL=Nw("TextLabel",{
LayoutOrder=2,Size=UDim2.new(1,0,0,13),BackgroundTransparency=1,TextXAlignment="Left",TextTruncate="AtEnd",
Text="",TextSize=11,TextTransparency=0.35,FontFace=Font_(Enum.FontWeight.Medium),ThemeTag={TextColor3="Text"},
})
local pill=Nw("TextButton",{
Name="GaleProfile",Text="",AutoButtonColor=false,
Size=UDim2.new(0,aw.SideBarWidth-aw.UIPadding,0,40),
Position=UDim2.new(0,aw.UIPadding/2,1,-aw.UIPadding/2),
AnchorPoint=Vector2.new(0,1),
BackgroundTransparency=1,
Parent=main,
},{
base,ring,
Nw("Frame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=1},{
Nw("UIPadding",{PaddingLeft=UDim.new(0,8),PaddingRight=UDim.new(0,8)}),
Nw("UIListLayout",{FillDirection="Horizontal",VerticalAlignment="Center",Padding=UDim.new(0,8),SortOrder="LayoutOrder"}),
avatar,
Nw("Frame",{LayoutOrder=2,Size=UDim2.new(1,-38,1,0),BackgroundTransparency=1},{
Nw("UIListLayout",{FillDirection="Vertical",VerticalAlignment="Center",Padding=UDim.new(0,1),SortOrder="LayoutOrder"}),
nameL,subL,
}),
}),
})

local source="Discord"
local function Fill()
local censor=ui.CensorName==true
local dc=source=="Discord"and info.Name~=nil
local n=dc and info.Name or plr.DisplayName
nameL.Text=censor and ui:CensorText(n)or n
subL.Text=dc and(TierName..(info.Lifetime and"  ·  Lifetime"or""))or("@"..(censor and ui:CensorText(plr.Name)or plr.Name))
avatar.ImageTransparency=censor and 1 or 0
end
local imgs={}
local sheetImg
local toks={}
local function Animate(label,alive,sh,W,H)
sh=sh or info.Sheet
W=W or 64
H=H or 64
if not sh then return end
local img=sh.Img
if img==nil then img=Gx.Get(sh.Url,aw.Folder)or false sh.Img=img end
if not img then return end
local tok={}
toks[label]=tok
label.Image=img
label.ImageRectSize=Vector2.new(W,H)
task.spawn(function()
local i=0
while toks[label]==tok and label.Parent and alive()do
label.ImageRectOffset=Vector2.new((i%sh.Cols)*W,(i//sh.Cols)*H)
i=(i+1)%math.max(sh.Frames,1)
task.wait(sh.Ms/1000)
end
end)
end
local function Still(label,img)
toks[label]=nil
label.ImageRectSize=Vector2.zero
label.ImageRectOffset=Vector2.zero
label.Image=img or""
end
local function PillAnim()
if source=="Discord"and info.Sheet then
Animate(avatar,function()return pill.Visible and aw.UIElements.Main.Visible end)
end
end
local function Avatar()
local dc=source=="Discord"and info.Avatar~=nil
local key=dc and"d"or"r"
if imgs[key]then
Still(avatar,imgs[key])
PillAnim()
return
end
task.spawn(function()
local img
if dc then img=Gx.Get(info.Avatar,aw.Folder)end
if not img then
local ok,res=pcall(function()
return Players:GetUserThumbnailAsync(plr.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size100x100)
end)
if ok then img=res end
end
if img then imgs[key]=img end
if img and avatar.Parent and((source=="Discord"and info.Avatar~=nil)==dc)then
Still(avatar,img)
PillAnim()
end
end)
end
Fill()
Avatar()
ui.CensorListeners=ui.CensorListeners or{}
table.insert(ui.CensorListeners,Fill)

function aw.SetProfile(_,o)
o=o or{}
if o.Show~=nil then pill.Visible=o.Show~=false end
if o.Source=="Roblox"or o.Source=="Discord"then
source=o.Source
Fill()
Avatar()
end
end
if av.Profile then aw:SetProfile(av.Profile)end

Cr.AddSignal(pill.MouseEnter,function()
Tw(base,0.15,{ImageTransparency=0.9}):Play()
Tw(ring,0.15,{ImageTransparency=0.55}):Play()
end)
Cr.AddSignal(pill.MouseLeave,function()
Tw(base,0.15,{ImageTransparency=0.95}):Play()
Tw(ring,0.2,{ImageTransparency=1}):Play()
end)
local actName,actTime,actIcon
local HttpService=game:GetService"HttpService"
local Act={Name=game.Name,Base=0,Start=os.time()}
local pkey=tostring(game.PlaceId)
local pfile="GaleUI/playtime.json"
local function Fmt(sec)
sec=math.max(0,math.floor(sec))
return string.format("%02d:%02d:%02d",sec//3600,sec%3600//60,sec%60)
end
pcall(function()
if isfile and readfile and isfile(pfile)then
local d=HttpService:JSONDecode(readfile(pfile))
Act.Base=tonumber(d[pkey])or 0
end
end)
task.spawn(function()
local ok,i=pcall(function()return game:GetService"MarketplaceService":GetProductInfo(game.PlaceId)end)
if ok and i and i.Name then Act.Name=i.Name end
if actName then actName.Text=Act.Name end
end)
local function SavePlay()
pcall(function()
if not(writefile and makefolder and isfolder)then return end
if not isfolder"GaleUI"then makefolder"GaleUI"end
local d={}
if isfile and readfile and isfile(pfile)then
local okr,r=pcall(function()return HttpService:JSONDecode(readfile(pfile))end)
if okr and type(r)=="table"then d=r end
end
d[pkey]=Act.Base+(os.time()-Act.Start)
writefile(pfile,HttpService:JSONEncode(d))
end)
end
task.spawn(function()
while pill.Parent do
task.wait(60)
SavePlay()
end
end)
local function ActText()
if not actTime then return end
local sess=os.time()-Act.Start
actTime.Text=Fmt(Act.Base+sess).." played  ·  session "..Fmt(sess)
actName.Text=Act.Name
end
local card
local cardOpen=false
local tickId=0
local catcher
local timeV,expV,tierV,nameC,tagC,avC,rolesBox,bannerF,bannerImg
local function Left()
if info.Lifetime then return"Lifetime"end
if not info.Expires then return"Unknown"end
local l=info.Expires-os.time()
if l<=0 then return"Expired"end
local d,h,m,sec=l//86400,l%86400//3600,l%3600//60,l%60
if d>0 then return string.format("%dd %dh %dm",d,h,m)end
return string.format("%dh %02dm %02ds",h,m,sec)
end
local function Row(parent,order,label)
local r=Nw("Frame",{LayoutOrder=order,Size=UDim2.new(1,0,0,22),BackgroundTransparency=1,Parent=parent})
Nw("TextLabel",{
Parent=r,Size=UDim2.new(0.4,0,1,0),BackgroundTransparency=1,Text=label,TextSize=12,TextTransparency=0.45,
TextXAlignment="Left",FontFace=Font_(Enum.FontWeight.Medium),ThemeTag={TextColor3="Text"},
})
return Nw("TextLabel",{
Parent=r,AnchorPoint=Vector2.new(1,0),Position=UDim2.fromScale(1,0),Size=UDim2.new(0.6,0,1,0),BackgroundTransparency=1,
Text="",TextSize=12,TextXAlignment="Right",TextTruncate="AtEnd",FontFace=Font_(Enum.FontWeight.SemiBold),ThemeTag={TextColor3="Text"},
})
end
local function Head(parent,order,text)
return Nw("TextLabel",{
Parent=parent,LayoutOrder=order,Size=UDim2.new(1,0,0,14),BackgroundTransparency=1,Text=text,TextSize=10,TextTransparency=0.5,
TextXAlignment="Left",FontFace=Font_(Enum.FontWeight.Bold),ThemeTag={TextColor3="Text"},
})
end
local function Chip(parent,order,text,color)
local c=Nw("Frame",{LayoutOrder=order,AutomaticSize="X",Size=UDim2.fromOffset(0,24),BackgroundTransparency=1,Parent=parent})
Cr.NewRoundFrame(12,"Squircle",{Parent=c,Size=UDim2.fromScale(1,1),ImageTransparency=0.88,ThemeTag={ImageColor3="Text"}})
Cr.NewRoundFrame(12,"SquircleOutline",{Parent=c,Size=UDim2.fromScale(1,1),ImageTransparency=0.8,ThemeTag={ImageColor3="Text"}})
Nw("Frame",{
Parent=c,Size=UDim2.fromOffset(8,8),Position=UDim2.new(0,9,0.5,0),AnchorPoint=Vector2.new(0,0.5),
BackgroundColor3=color or Color3.fromRGB(190,190,198),BorderSizePixel=0,
},{Nw("UICorner",{CornerRadius=UDim.new(1,0)})})
Nw("TextLabel",{
Parent=c,AutomaticSize="X",Size=UDim2.new(0,0,1,0),BackgroundTransparency=1,Text=text,TextSize=12,
FontFace=Font_(Enum.FontWeight.Medium),ThemeTag={TextColor3="Text"},
},{Nw("UIPadding",{PaddingLeft=UDim.new(0,24),PaddingRight=UDim.new(0,10)})})
return c
end

local function Refresh()
local dc=source=="Discord"and info.Name~=nil
local censor=ui.CensorName==true
local n=dc and info.Name or plr.DisplayName
nameC.Text=censor and ui:CensorText(n)or n
local tag=dc and(info.Tag or"")or plr.Name
tagC.Text=tag~=""and("@"..(censor and ui:CensorText(tag)or tag))or""
Still(avC,imgs[dc and"d"or"r"])
avC.ImageTransparency=censor and 1 or 0
if dc and info.Sheet then Animate(avC,function()return cardOpen end)end
local first=info.Roles and info.Roles[1]
bannerF.BackgroundColor3=info.Accent or first and first.Color or Color3.fromRGB(70,70,80)
bannerImg.ImageTransparency=1
toks[bannerImg]=nil
bannerImg.ImageRectSize=Vector2.zero
bannerImg.ImageRectOffset=Vector2.zero
bannerImg.Image=""
if av.Debug then
print("[ GaleUI ] profile banner="..tostring(info.Banner).." bsheet="..tostring(info.BSheet and info.BSheet.Url).." sheet="..tostring(info.Sheet and info.Sheet.Url))
end
if dc and(info.BSheet or info.Banner)then
task.spawn(function()
if info.BSheet then
Animate(bannerImg,function()return cardOpen end,info.BSheet,info.BSheet.W,info.BSheet.H)
end
if bannerImg.Image==""and info.Banner then
local img=Gx.Get(info.Banner,aw.Folder)
if img and bannerImg.Parent then
bannerImg.ImageRectSize=Vector2.zero
bannerImg.ImageRectOffset=Vector2.zero
bannerImg.Image=img
end
end
if bannerImg.Image~=""then Tw(bannerImg,0.3,{ImageTransparency=0}):Play()end
end)
end
for _,c in ipairs(rolesBox:GetChildren())do
if c:IsA"Frame"then c:Destroy()end
end
if info.Roles and#info.Roles>0 then
for i,r in ipairs(info.Roles)do Chip(rolesBox,i,r.Name,r.Color)end
else
Chip(rolesBox,1,TierName,nil)
end
tierV.Text=TierName
expV.Text=info.Lifetime and"Never"or info.Expires and os.date("%d %b %Y, %H:%M",info.Expires)or"Unknown"
timeV.Text=Left()
ActText()
end

local function BuildCard()
if card then return end
catcher=Nw("TextButton",{
Name="GaleProfileCatcher",Text="",AutoButtonColor=false,BackgroundTransparency=1,
Position=UDim2.fromOffset(0,aw.Topbar.Height),Size=UDim2.new(1,0,1,-aw.Topbar.Height),ZIndex=9980,Visible=false,Parent=main,
})
card=Cr.NewRoundFrame(18,"Squircle",{
Name="GaleProfileCard",AnchorPoint=Vector2.new(0,1),AutomaticSize="Y",Size=UDim2.fromOffset(300,0),
Position=UDim2.new(0,aw.UIPadding/2,1,-(aw.UIPadding/2+46)),Visible=false,ZIndex=9991,Parent=main,
ThemeTag={ImageColor3="Dialog",ImageTransparency="GlassPanelTransparency"},
},{
Cr.NewRoundFrame(18,"SquircleOutline",{Size=UDim2.fromScale(1,1),ImageTransparency=0.82,ThemeTag={ImageColor3="Text"}}),
Nw("UIScale",{Name="Sc",Scale=0.96}),
})
local body=Nw("Frame",{Parent=card,AutomaticSize="Y",Size=UDim2.new(1,0,0,0),BackgroundTransparency=1},{
Nw("UIPadding",{PaddingTop=UDim.new(0,10),PaddingLeft=UDim.new(0,10),PaddingRight=UDim.new(0,10),PaddingBottom=UDim.new(0,12)}),
Nw("UIListLayout",{FillDirection="Vertical",SortOrder="LayoutOrder",Padding=UDim.new(0,8)}),
})
local hd=Nw("Frame",{LayoutOrder=1,Size=UDim2.new(1,0,0,104),BackgroundTransparency=1,Parent=body})
bannerF=Nw("Frame",{Size=UDim2.new(1,0,0,72),BackgroundColor3=Color3.fromRGB(70,70,80),BackgroundTransparency=0.35,BorderSizePixel=0,Parent=hd},{
Nw("UICorner",{CornerRadius=UDim.new(0,12)}),
})
bannerImg=Nw("ImageLabel",{
Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ImageTransparency=1,ScaleType="Crop",Parent=bannerF,
},{Nw("UICorner",{CornerRadius=UDim.new(0,12)})})
avC=Nw("ImageLabel",{
Position=UDim2.fromOffset(12,40),Size=UDim2.fromOffset(64,64),BackgroundColor3=Color3.fromRGB(40,40,46),ScaleType="Crop",ZIndex=3,Parent=hd,
},{
Nw("UICorner",{CornerRadius=UDim.new(1,0)}),
Nw("UIStroke",{Color=Color3.fromRGB(26,26,30),Thickness=4}),
})
Nw("Frame",{
Position=UDim2.fromOffset(60,88),Size=UDim2.fromOffset(16,16),BackgroundColor3=Color3.fromRGB(74,222,128),ZIndex=4,Parent=hd,
},{
Nw("UICorner",{CornerRadius=UDim.new(1,0)}),
Nw("UIStroke",{Color=Color3.fromRGB(26,26,30),Thickness=3}),
})
local nm=Nw("Frame",{LayoutOrder=2,Size=UDim2.new(1,0,0,40),BackgroundTransparency=1,Parent=body},{
Nw("UIListLayout",{FillDirection="Vertical",SortOrder="LayoutOrder",Padding=UDim.new(0,1)}),
Nw("UIPadding",{PaddingLeft=UDim.new(0,4)}),
})
nameC=Nw("TextLabel",{
Name="GaleNoTr",LayoutOrder=1,Parent=nm,Size=UDim2.new(1,0,0,22),BackgroundTransparency=1,Text="",TextSize=18,TextXAlignment="Left",
TextTruncate="AtEnd",FontFace=Font_(Enum.FontWeight.Bold),ThemeTag={TextColor3="Text"},
})
tagC=Nw("TextLabel",{
Name="GaleNoTr",LayoutOrder=2,Parent=nm,Size=UDim2.new(1,0,0,15),BackgroundTransparency=1,Text="",TextSize=12,TextTransparency=0.45,
TextXAlignment="Left",TextTruncate="AtEnd",FontFace=Font_(Enum.FontWeight.Medium),ThemeTag={TextColor3="Text"},
})
local sec1=Nw("Frame",{LayoutOrder=3,AutomaticSize="Y",Size=UDim2.new(1,0,0,0),BackgroundTransparency=1,Parent=body},{
Nw("UIListLayout",{FillDirection="Vertical",SortOrder="LayoutOrder",Padding=UDim.new(0,6)}),
Nw("UIPadding",{PaddingLeft=UDim.new(0,4),PaddingRight=UDim.new(0,4)}),
})
Head(sec1,1,"ROLES")
rolesBox=Nw("Frame",{LayoutOrder=2,AutomaticSize="Y",Size=UDim2.new(1,0,0,0),BackgroundTransparency=1,Parent=sec1},{
Nw("UIListLayout",{FillDirection="Horizontal",Wraps=true,SortOrder="LayoutOrder",Padding=UDim.new(0,6)}),
})
local sec3=Nw("Frame",{LayoutOrder=4,AutomaticSize="Y",Size=UDim2.new(1,0,0,0),BackgroundTransparency=1,Parent=body},{
Nw("UIListLayout",{FillDirection="Vertical",SortOrder="LayoutOrder",Padding=UDim.new(0,6)}),
Nw("UIPadding",{PaddingLeft=UDim.new(0,4),PaddingRight=UDim.new(0,4)}),
})
Head(sec3,1,"PLAYING ON ROBLOX")
local actRow=Nw("Frame",{LayoutOrder=2,Size=UDim2.new(1,0,0,56),BackgroundTransparency=1,Parent=sec3})
Cr.NewRoundFrame(12,"Squircle",{Parent=actRow,Size=UDim2.fromScale(1,1),ImageTransparency=0.9,ThemeTag={ImageColor3="Text"}})
Cr.NewRoundFrame(12,"SquircleOutline",{Parent=actRow,Size=UDim2.fromScale(1,1),ImageTransparency=0.84,ThemeTag={ImageColor3="Text"}})
actIcon=Nw("ImageLabel",{
Parent=actRow,Position=UDim2.fromOffset(8,8),Size=UDim2.fromOffset(40,40),BackgroundTransparency=0.88,ScaleType="Crop",
Image="rbxthumb://type=GameIcon&id="..tostring(game.GameId).."&w=150&h=150",ThemeTag={BackgroundColor3="Text"},
},{Nw("UICorner",{CornerRadius=UDim.new(0,9)})})
actName=Nw("TextLabel",{
Name="GaleNoTr",Parent=actRow,Position=UDim2.fromOffset(58,9),Size=UDim2.new(1,-66,0,18),BackgroundTransparency=1,Text=Act.Name,TextSize=14,
TextXAlignment="Left",TextTruncate="AtEnd",FontFace=Font_(Enum.FontWeight.Bold),ThemeTag={TextColor3="Text"},
})
actTime=Nw("TextLabel",{
Parent=actRow,Position=UDim2.fromOffset(58,29),Size=UDim2.new(1,-66,0,16),BackgroundTransparency=1,Text="",TextSize=12,
TextXAlignment="Left",TextTruncate="AtEnd",TextTransparency=0.3,FontFace=Font_(Enum.FontWeight.Medium),ThemeTag={TextColor3="Text"},
})
local sec2=Nw("Frame",{LayoutOrder=5,AutomaticSize="Y",Size=UDim2.new(1,0,0,0),BackgroundTransparency=1,Parent=body},{
Nw("UIListLayout",{FillDirection="Vertical",SortOrder="LayoutOrder",Padding=UDim.new(0,2)}),
Nw("UIPadding",{PaddingLeft=UDim.new(0,4),PaddingRight=UDim.new(0,4)}),
})
Head(sec2,1,"KEY")
tierV=Row(sec2,2,"Plan")
expV=Row(sec2,3,"Expires")
timeV=Row(sec2,4,"Time left")
timeV.TextColor3=Color3.fromRGB(110,231,160)
Cr.AddSignal(catcher.MouseButton1Click,function()
if aw._popClose and aw._popClose.profile then aw._popClose.profile()end
end)
end

local function SetCard(v)
if v==cardOpen then return end
cardOpen=v
tickId=tickId+1
local my=tickId
BuildCard()
if v then
if aw._popClose then
for k,f in next,aw._popClose do if k~="profile"then pcall(f)end end
end
Refresh()
catcher.Visible=true
card.Visible=true
card.Position=UDim2.new(0,aw.UIPadding/2,1,-(aw.UIPadding/2+46)+8)
card.Sc.Scale=0.96
Tw(card,0.25,{Position=UDim2.new(0,aw.UIPadding/2,1,-(aw.UIPadding/2+46))},Q,O):Play()
Tw(card.Sc,0.25,{Scale=1},Q,O):Play()
task.spawn(function()
while cardOpen and tickId==my and card.Parent do
timeV.Text=Left()
ActText()
task.wait(1)
end
end)
else
catcher.Visible=false
Tw(card.Sc,0.15,{Scale=0.96}):Play()
task.delay(0.12,function()
if tickId==my then card.Visible=false end
end)
end
end

aw._popClose=aw._popClose or{}
aw._popClose.profile=function()SetCard(false)end
aw.ToggleProfileCard=function(_,v)SetCard(v==nil and not cardOpen or v==true)end
Cr.AddSignal(pill.MouseButton1Click,function()
SetCard(not cardOpen)
end)
table.insert(aw._cleanups or{},function()
if card then card:Destroy()end
if catcher then catcher:Destroy()end
SavePlay()
end)

if ui.KeyInfo and not ui._keyShown then
ui._keyShown=true
task.defer(function()
local when=ui.KeyWhen and ui.KeyWhen(ui.KeyInfo)or""
pcall(function()
ui:Notify{
Title="Key accepted",
Content=tostring(ui.KeyInfo.Tier or"Premium").."  ·  "..when,
Duration=6,
}
end)
end)
end
end)
Try("sidebar",function()
if av.ResizableSidebar==false then return end
local UIS=game:GetService"UserInputService"
local RunService=game:GetService"RunService"
local sc=aw.UIElements.SideBarContainer
local mb=aw.UIElements.MainBar
local par=sc and sc.Parent
if not(sc and mb and par)then return end
local MIN,MAX,SNAP=56,320,110
local w=aw.SideBarWidth
local collapsed=false
local hidden={}
local aligned={}
local glide=0
local alive=true
local conns={}

local function Pill()
return aw.UIElements.Main:FindFirstChild("GaleProfile",true)
end

local function Hide(l)
if collapsed and l:IsA"TextLabel"and l.Visible and not hidden[l]then
hidden[l]=true
l.Visible=false
end
end

local function Center(root,on)
for _,d in ipairs(root:GetDescendants())do
if d:IsA"UIListLayout"and d.FillDirection==Enum.FillDirection.Horizontal then
if on then
if aligned[d]==nil then aligned[d]=d.HorizontalAlignment end
d.HorizontalAlignment=Enum.HorizontalAlignment.Center
elseif aligned[d]~=nil then
d.HorizontalAlignment=aligned[d]
aligned[d]=nil
end
end
end
end

local function Collapse(on)
if on==collapsed then return end
collapsed=on
aw._sbCollapsed=on
if aw._onCollapse then pcall(aw._onCollapse,on)end
local p=Pill()
if on then
for _,r in ipairs{sc,p}do
if r then
for _,d in ipairs(r:GetDescendants())do Hide(d)end
Center(r,true)
end
end
else
for l in next,hidden do
if l.Parent then l.Visible=true end
end
hidden={}
Center(sc,false)
if p then Center(p,false)end
end
end

local handle=Nw("TextButton",{
Name="GaleSideGrip",Text="",AutoButtonColor=false,BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0,w,0,aw.Topbar.Height),
Size=UDim2.new(0,14,1,-aw.Topbar.Height-aw.UISettingsPad),ZIndex=50,Parent=par,
})
local line=Nw("Frame",{
AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.new(0,2,1,-24),
BackgroundColor3=a.acc(),BackgroundTransparency=0.92,BorderSizePixel=0,ZIndex=51,Parent=handle,
},{Nw("UICorner",{CornerRadius=UDim.new(1,0)})})

local function Apply(nw)
w=nw
aw.SideBarWidth=nw
local cs=sc.Size
sc.Size=UDim2.new(0,nw,cs.Y.Scale,cs.Y.Offset)
local ms=mb.Size
mb.Size=UDim2.new(1,-nw,ms.Y.Scale,ms.Y.Offset)
handle.Position=UDim2.new(0,nw,0,aw.Topbar.Height)
local p=Pill()
if p then p.Size=UDim2.new(0,nw-aw.UIPadding,0,40)end
Collapse(nw<=MIN+24)
end

local function Glide(target)
glide=glide+1
local my=glide
local from=w
local t0=os.clock()
task.spawn(function()
while alive and glide==my do
local t=math.min((os.clock()-t0)/0.2,1)
local k=1-(1-t)^4
Apply(math.floor(from+(target-from)*k))
if t>=1 then break end
RunService.RenderStepped:Wait()
end
end)
end

local dragging,startX,startW,scale,last=false,0,0,1,0
table.insert(conns,handle.MouseEnter:Connect(function()if not dragging then Tw(line,0.15,{BackgroundTransparency=0.55}):Play()end end))
table.insert(conns,handle.MouseLeave:Connect(function()if not dragging then Tw(line,0.2,{BackgroundTransparency=0.92}):Play()end end))

table.insert(conns,handle.InputBegan:Connect(function(i)
if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
dragging=true
glide=glide+1
startX=i.Position.X
startW=w
scale=sc.AbsoluteSize.X/math.max(w,1)
if scale<=0 then scale=1 end
Tw(line,0.1,{BackgroundTransparency=0.15,Size=UDim2.new(0,3,1,-24)}):Play()
local ch
ch=i.Changed:Connect(function()
if i.UserInputState==Enum.UserInputState.End then
ch:Disconnect()
dragging=false
Tw(line,0.2,{BackgroundTransparency=0.92,Size=UDim2.new(0,2,1,-24)}):Play()
if w<SNAP and w~=MIN then Glide(MIN)
elseif w>MAX then Glide(MAX)end
end
end)
end
end))

table.insert(conns,UIS.InputChanged:Connect(function(i)
if not dragging then return end
if i.UserInputType~=Enum.UserInputType.MouseMovement and i.UserInputType~=Enum.UserInputType.Touch then return end
local now=os.clock()
if now-last<0.025 then return end
last=now
local nw=math.floor(math.clamp(startW+(i.Position.X-startX)/scale,MIN,MAX))
if nw~=w then Apply(nw)end
end))

table.insert(conns,sc.DescendantAdded:Connect(function(d)
if collapsed then task.defer(Hide,d)end
end))

aw.SetSidebarWidth=function(_,n)
Glide(math.clamp(tonumber(n)or w,MIN,MAX))
end
aw.CollapseSidebar=function(_,on)
Glide(on~=false and MIN or 200)
end

if w<=MIN+24 then task.defer(Apply,w)end

aw._cleanups=aw._cleanups or{}
table.insert(aw._cleanups,function()
alive=false
for _,c in ipairs(conns)do c:Disconnect()end
handle:Destroy()
end)
end)
Try("brand",function()
if av.Brand==false then return end
local left=top.Left
local function Swap(root,list)
for _,d in ipairs(root:GetDescendants())do
for _,p in ipairs{"BackgroundColor3","TextColor3","ImageColor3","Color"}do
local ok,v=pcall(function()return d[p]end)
if ok and typeof(v)=="Color3"then
for _,m in ipairs(list)do
if v==m[1]then
pcall(function()d[p]=m[2]end)
break
end
end
end
end
end
end
local function GlassOn()
return ui.Theme~=nil and ui.Theme.Name=="Liquid Glass"
end
local function AccNow()
return GlassOn()and Color3.fromRGB(228,228,232)or a.acc()
end
local ACC=AccNow()
local SHA=ACC:Lerp(Color3.new(0,0,0),0.78)
local SHB=ACC:Lerp(Color3.new(0,0,0),0.7)
local function Asset(v)
if type(v)~="string"then return nil end
if tonumber(v)then return"rbxassetid://"..v end
if v:find("rbxassetid://",1,true)or v:find("^http")then return v end
end
local logo=Asset(aw.Icon)
local brand=Nw("Frame",{
Name="GaleBrand",LayoutOrder=0,AutomaticSize="XY",Size=UDim2.new(0,0,1,0),
BackgroundTransparency=1,Parent=left,
},{
Nw("UIListLayout",{FillDirection="Horizontal",VerticalAlignment="Center",Padding=UDim.new(0,10),SortOrder="LayoutOrder"}),
})
local box=Nw("Frame",{Name="Logo3D",Size=UDim2.fromOffset(34,34),BackgroundTransparency=1,LayoutOrder=1,Parent=brand})
local layers={}
local front
if logo then
Nw("ImageLabel",{
Size=UDim2.fromScale(1,1),Position=UDim2.fromOffset(7,8),BackgroundTransparency=1,Image=logo,
ImageColor3=Color3.new(0,0,0),ImageTransparency=0.8,ZIndex=0,Parent=box,
},{Nw("UICorner",{CornerRadius=UDim.new(0,8)})})
for d=4,1,-1 do
layers[d]=Nw("ImageLabel",{
Size=UDim2.fromScale(1,1),Position=UDim2.fromOffset(d,d),BackgroundTransparency=1,Image=logo,
ImageColor3=SHA,ZIndex=1,Parent=box,
},{Nw("UICorner",{CornerRadius=UDim.new(0,8)})})
end
front=Nw("ImageLabel",{
Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Image=logo,ZIndex=2,Parent=box,
},{
Nw("UICorner",{CornerRadius=UDim.new(0,8)}),
Nw("UIStroke",{Color=ACC,Thickness=1,Transparency=0.4}),
})
Cr.AddSignal(box.MouseEnter,function()
for d,l in next,layers do Tw(l,0.2,{Position=UDim2.fromOffset(d*2,d*2)},Q,O):Play()end
Tw(front,0.2,{Position=UDim2.fromOffset(-2,-2)},Q,O):Play()
end)
Cr.AddSignal(box.MouseLeave,function()
for d,l in next,layers do Tw(l,0.25,{Position=UDim2.fromOffset(d,d)},Q,O):Play()end
Tw(front,0.25,{Position=UDim2.fromOffset(0,0)},Q,O):Play()
end)
else
local ic=Cr.Image(aw.Icon or"box","brand",0,aw.Folder,"Brand",true)
ic.Size=UDim2.fromScale(1,1)
ic.Parent=box
end
local title=tostring(aw.Title or"HUB")
local size=#title<=10 and 24 or 18
local tb=Nw("Frame",{Name="Title3D",AutomaticSize="XY",Size=UDim2.fromOffset(0,0),BackgroundTransparency=1,LayoutOrder=2,Parent=brand})
for d=2,1,-1 do
Nw("TextLabel",{
Text=title,TextSize=size,Size=UDim2.fromScale(1,1),Position=UDim2.fromOffset(d,d),BackgroundTransparency=1,
TextXAlignment="Left",TextColor3=SHB,ZIndex=1,
FontFace=Font.new(Cr.Font,Enum.FontWeight.Bold),Parent=tb,
})
end
Nw("TextLabel",{
Text=title,TextSize=size,AutomaticSize="XY",Size=UDim2.fromOffset(0,0),BackgroundTransparency=1,
TextXAlignment="Left",ZIndex=2,FontFace=Font.new(Cr.Font,Enum.FontWeight.Bold),
ThemeTag={TextColor3="Text"},Parent=tb,
})
local function Hide(c)
if c~=brand and c:IsA"GuiObject"then c.Visible=false end
end
for _,c in ipairs(left:GetChildren())do Hide(c)end
Cr.AddSignal(left.ChildAdded,Hide)
aw._BrandRetint=function()
local n=AccNow()
local nA=n:Lerp(Color3.new(0,0,0),0.78)
local nB=n:Lerp(Color3.new(0,0,0),0.7)
Swap(left,{{ACC,n},{SHA,nA},{SHB,nB}})
ACC=n
SHA=nA
SHB=nB
end
end)
Try("island",function()
if av.Island==false then return end
local Players=game:GetService"Players"
local RunService=game:GetService"RunService"
local Stats=game:GetService"Stats"
local plr=Players.LocalPlayer
local gui=aw.UIElements.Main.Parent
local function Swap(root,list)
for _,d in ipairs(root:GetDescendants())do
for _,p in ipairs{"BackgroundColor3","TextColor3","ImageColor3","Color"}do
local ok,v=pcall(function()return d[p]end)
if ok and typeof(v)=="Color3"then
for _,m in ipairs(list)do
if v==m[1]then
pcall(function()d[p]=m[2]end)
break
end
end
end
end
end
end
local function GlassOn()
return ui.Theme~=nil and ui.Theme.Name=="Liquid Glass"
end
local function AccNow()
return GlassOn()and Color3.fromRGB(228,228,232)or a.acc()
end
local ACCENT=AccNow()
local BLUE=ACCENT
local BASEC=GlassOn()and Color3.fromRGB(26,26,30)or Color3.fromRGB(16,24,36)
local SOFTC=GlassOn()and Color3.fromRGB(44,44,50)or Color3.fromRGB(22,40,68)
local AMBER=Color3.fromHex"#facc15"
local BASEH,ROWH,MAXR=166,18,5
local EXPANDED=UDim2.fromOffset(300,BASEH)
local COLLH=36
local started=os.clock()
if av.OpenButton==nil then aw.IsOpenButtonEnabled=false end
local function Asset(v)
if type(v)~="string"then return nil end
if tonumber(v)then return"rbxassetid://"..v end
if v:find("rbxassetid://",1,true)or v:find("^http")then return v end
end
local rawTitle=tostring(aw.Title or"Hub")
local short=#rawTitle>8 and(rawTitle:sub(1,6)..".."or rawTitle)or rawTitle
local collW=12+26+8+#short*7.6+8+14+8+22+12+4
local COLLAPSED=UDim2.fromOffset(collW,COLLH)

local function Lbl(parent,text,size,weight,tr,x,y,w,h,align)
return Nw("TextLabel",{
Parent=parent,Text=text,TextSize=size,TextTransparency=tr or 0,BackgroundTransparency=1,
Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),TextXAlignment=align or"Left",
TextTruncate="AtEnd",FontFace=Font_(weight or Enum.FontWeight.Medium),TextColor3=Color3.new(1,1,1),
})
end

local compact=Nw("CanvasGroup",{Name="Compact",Size=UDim2.new(1,0,0,COLLH),BackgroundTransparency=1},{
Nw("UIListLayout",{FillDirection="Horizontal",HorizontalAlignment="Center",VerticalAlignment="Center",Padding=UDim.new(0,8),SortOrder="LayoutOrder"}),
Nw("UIPadding",{PaddingLeft=UDim.new(0,12),PaddingRight=UDim.new(0,12)}),
})
local logo=Asset(aw.Icon)
local bubble=Nw("Frame",{
LayoutOrder=1,Size=UDim2.fromOffset(26,26),BackgroundColor3=SOFTC,Parent=compact,
},{
Nw("UICorner",{CornerRadius=UDim.new(1,0)}),
Nw("UIStroke",{Color=BLUE,Thickness=1,Transparency=0.5}),
})
if logo then
Nw("ImageLabel",{
AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(16,16),
BackgroundTransparency=1,Image=logo,Parent=bubble,
},{Nw("UICorner",{CornerRadius=UDim.new(1,0)})})
else
local ic=Cr.Image(aw.Icon or"box","island",0,aw.Folder,"Island",true)
ic.AnchorPoint=Vector2.new(0.5,0.5)
ic.Position=UDim2.fromScale(0.5,0.5)
ic.Size=UDim2.fromOffset(14,14)
ic.Parent=bubble
end
local cTitle=Nw("TextLabel",{
LayoutOrder=2,Text=short,TextSize=13,AutomaticSize="X",Size=UDim2.new(0,0,1,0),BackgroundTransparency=1,
TextColor3=Color3.new(1,1,1),FontFace=Font_(Enum.FontWeight.SemiBold),Parent=compact,
})
local barsBox=Nw("Frame",{LayoutOrder=3,Size=UDim2.fromOffset(14,14),BackgroundTransparency=1,Parent=compact},{
Nw("UIListLayout",{FillDirection="Horizontal",VerticalAlignment="Bottom",Padding=UDim.new(0,2)}),
})
local bars={}
for i,h in ipairs{6,12,8,10}do
bars[i]=Nw("Frame",{
Size=UDim2.fromOffset(2,h),BackgroundColor3=BLUE,BorderSizePixel=0,LayoutOrder=i,Parent=barsBox,
},{Nw("UICorner",{CornerRadius=UDim.new(1,0)})})
end
local cFps=Nw("TextLabel",{
LayoutOrder=4,Text="60",TextSize=13,Size=UDim2.fromOffset(22,COLLH),BackgroundTransparency=1,
TextXAlignment="Right",TextColor3=BLUE,FontFace=Font_(Enum.FontWeight.Bold),Parent=compact,
})

local full=Nw("CanvasGroup",{
Name="Full",AnchorPoint=Vector2.new(0.5,0),Position=UDim2.fromScale(0.5,0),Size=EXPANDED,
BackgroundTransparency=1,GroupTransparency=1,Visible=false,
},{Nw("UIPadding",{PaddingTop=UDim.new(0,14),PaddingLeft=UDim.new(0,16),PaddingRight=UDim.new(0,16),PaddingBottom=UDim.new(0,12)})})
local avatar=Nw("ImageLabel",{
Parent=full,Size=UDim2.fromOffset(40,40),BackgroundColor3=SOFTC,ScaleType="Crop",
},{
Nw("UICorner",{CornerRadius=UDim.new(1,0)}),
Nw("UIStroke",{Color=BLUE,Thickness=1.5,Transparency=0.3}),
})
task.spawn(function()
local ok,img=pcall(function()
return Players:GetUserThumbnailAsync(plr.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size100x100)
end)
if ok then avatar.Image=img end
end)
local nameL=Lbl(full,"",15,Enum.FontWeight.Bold,0,50,0,130,20)
local gameL=Lbl(full,"",12,Enum.FontWeight.Medium,0.45,50,21,130,16)
task.spawn(function()
local ok,info=pcall(function()return game:GetService"MarketplaceService":GetProductInfo(game.PlaceId)end)
local n=ok and info and info.Name
if gameL.Parent then gameL.Text=(n and n~="")and n or game.Name end
end)
local timeT=Lbl(full,"SESSION",9,Enum.FontWeight.SemiBold,0.5,188,0,64,12,"Right")
local timeL=Lbl(full,"0s",15,Enum.FontWeight.Bold,0,188,12,64,22,"Right")
timeL.TextColor3=BLUE
local function Names()
nameL.Text=ui.CensorText and ui:CensorText(plr.DisplayName)or plr.DisplayName
avatar.ImageTransparency=ui.CensorName and 1 or 0
end
Names()
ui.CensorListeners=ui.CensorListeners or{}
table.insert(ui.CensorListeners,Names)

local function Meter(y,label,color)
Lbl(full,label,10,Enum.FontWeight.SemiBold,0.5,0,y,34,14)
local track=Nw("Frame",{
Parent=full,Position=UDim2.fromOffset(38,y+5),Size=UDim2.fromOffset(150,4),
BackgroundColor3=Color3.new(1,1,1),BackgroundTransparency=0.88,BorderSizePixel=0,
},{Nw("UICorner",{CornerRadius=UDim.new(1,0)})})
local fill=Nw("Frame",{
Parent=track,Size=UDim2.fromScale(0,1),BackgroundColor3=color,BorderSizePixel=0,
},{Nw("UICorner",{CornerRadius=UDim.new(1,0)})})
local val=Lbl(full,"-",11,Enum.FontWeight.SemiBold,0,196,y,56,14,"Right")
return fill,val
end
local fpsFill,fpsVal=Meter(58,"FPS",BLUE)
local pingFill,pingVal=Meter(78,"PING",AMBER)

local function Chip(x,y,w,label)
local c=Nw("Frame",{
Parent=full,Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,26),
BackgroundColor3=Color3.new(1,1,1),BackgroundTransparency=0.92,
},{Nw("UICorner",{CornerRadius=UDim.new(0,10)})})
local t=Nw("TextLabel",{
Parent=c,Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text=label,TextSize=11,
TextColor3=Color3.new(1,1,1),TextTransparency=0.15,TextTruncate="AtEnd",
FontFace=Font_(Enum.FontWeight.Medium),
})
return t
end
local playersT=Chip(0,106,126,"")
local okE,exe=pcall(function()return(identifyexecutor())end)
Chip(134,106,118,okE and tostring(exe)or"Executor")
local hintL=Lbl(full,"Tap to open",10,Enum.FontWeight.Medium,0.55,0,134,252,12,"Center")
local TASKY=134
local taskHead=Lbl(full,"ACTIVE TASKS",9,Enum.FontWeight.SemiBold,0.5,0,TASKY,160,12)
local taskCnt=Lbl(full,"",9,Enum.FontWeight.SemiBold,0.5,152,TASKY,100,12,"Right")
local taskRows={}
for i=1,MAXR+1 do
local y=TASKY+16+(i-1)*ROWH
local r=Lbl(full,"",12,Enum.FontWeight.Medium,0.1,14,y,238,16)
local dot=Nw("Frame",{
Parent=full,Position=UDim2.fromOffset(2,y+5),Size=UDim2.fromOffset(6,6),
BackgroundColor3=Color3.fromRGB(80,220,120),BorderSizePixel=0,Visible=false,
},{Nw("UICorner",{CornerRadius=UDim.new(1,0)})})
r.Visible=false
taskRows[i]={r,dot}
end

local ring=Cr.NewRoundFrame(18,"SquircleOutline",{Size=UDim2.fromScale(1,1),ImageColor3=Color3.new(1,1,1),ImageTransparency=0.72},{
Nw("UIGradient",{Rotation=90,Transparency=NumberSequence.new{NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.5,0.7),NumberSequenceKeypoint.new(1,0.35)}}),
})
local shine=Cr.NewRoundFrame(18,"Squircle",{Size=UDim2.new(1,0,0.55,0),ImageColor3=Color3.new(1,1,1),ImageTransparency=0.9,ZIndex=2},{
Nw("UIGradient",{Rotation=90,Transparency=NumberSequence.new{NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(1,1)}}),
})
local root=Cr.NewRoundFrame(18,"Squircle",{
Name="WindowIsland",AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,-90),Size=COLLAPSED,
ImageColor3=BASEC,ImageTransparency=GlassOn()and 0.3 or 0.18,Visible=false,ZIndex=600,
ClipsDescendants=true,Parent=gui,
},{ring,shine,compact,full})
local hit=Nw("TextButton",{
Text="",BackgroundTransparency=1,Size=UDim2.fromScale(1,1),ZIndex=620,AutoButtonColor=false,Parent=root,
})

local expanded=false
local gen=0
local function TaskList()
local list={}
for _,e in ipairs(aw._TG or{})do
local el=e.El
local ok,on=pcall(function()return el.Value==true end)
if ok and on then
local fr=el.ElementFrame
if not fr or fr.Parent then
table.insert(list,tostring(el.Title or e.Cfg.Title or"Toggle"))
end
end
end
return list
end
local function RefreshTasks()
local list=TaskList()
local n=#list
local rows=math.max(1,math.min(n,MAXR)+(n>MAXR and 1 or 0))
taskCnt.Text=n>0 and tostring(n)or""
for i,pr in ipairs(taskRows)do
local lb,dot=pr[1],pr[2]
if n==0 then
lb.Visible=i==1
dot.Visible=false
lb.Text="No active toggles"
lb.TextTransparency=0.55
lb.Position=UDim2.fromOffset(0,TASKY+16)
elseif i<=MAXR then
lb.Visible=list[i]~=nil
dot.Visible=list[i]~=nil
lb.Text=list[i]or""
lb.TextTransparency=0.1
lb.Position=UDim2.fromOffset(14,TASKY+16+(i-1)*ROWH)
elseif n>MAXR and i==MAXR+1 then
lb.Visible=true
dot.Visible=false
lb.Text="+"..(n-MAXR).." more"
lb.TextTransparency=0.5
lb.Position=UDim2.fromOffset(14,TASKY+16+MAXR*ROWH)
else
lb.Visible=false
dot.Visible=false
end
end
local hy=TASKY+16+rows*ROWH+4
hintL.Position=UDim2.fromOffset(0,hy)
local h=hy+34
if EXPANDED.Y.Offset~=h then
EXPANDED=UDim2.fromOffset(300,h)
full.Size=EXPANDED
if expanded then Tw(root,0.25,{Size=EXPANDED},Q,O):Play()end
end
end
local function Expand(v)
if v==expanded then return end
expanded=v
gen=gen+1
local my=gen
if v then RefreshTasks()end
Tw(root,0.4,{Size=v and EXPANDED or COLLAPSED},Q,O):Play()
if v then
full.Visible=true
Tw(compact,0.12,{GroupTransparency=1}):Play()
task.delay(0.08,function()
if gen==my then Tw(full,0.22,{GroupTransparency=0}):Play()end
end)
else
Tw(full,0.1,{GroupTransparency=1}):Play()
task.delay(0.12,function()
if gen==my then
full.Visible=false
Tw(compact,0.2,{GroupTransparency=0}):Play()
end
end)
end
end
local function Reset()
expanded=false
gen=gen+1
root.Size=COLLAPSED
compact.GroupTransparency=0
full.GroupTransparency=1
full.Visible=false
end

local running=false
local function Update()
local fps,ping=60,0
local ok,v=pcall(function()return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()end)
if ok then ping=v end
fps=math.floor(1/math.max(RunService.RenderStepped:Wait(),0.001)+0.5)
cFps.Text=tostring(fps)
fpsVal.Text=tostring(fps)
pingVal.Text=math.floor(ping+0.5).."ms"
Tw(fpsFill,0.3,{Size=UDim2.fromScale(math.clamp(fps/144,0,1),1)}):Play()
Tw(pingFill,0.3,{Size=UDim2.fromScale(math.clamp(ping/300,0,1),1)}):Play()
if expanded then RefreshTasks()end
playersT.Text=#Players:GetPlayers().."/"..Players.MaxPlayers.." players"
local s=math.floor(os.clock()-started)
timeL.Text=s>=3600 and string.format("%dh %02dm",s//3600,s%3600//60)or s>=60 and string.format("%dm %02ds",s//60,s%60)or s.."s"
end
local function Start()
if running then return end
running=true
task.spawn(function()
while running and root.Parent do
Update()
task.wait(1)
end
end)
task.spawn(function()
while running and root.Parent do
if not expanded then
for _,b in ipairs(bars)do
Tw(b,0.22,{Size=UDim2.fromOffset(2,math.random(4,14))}):Play()
end
end
task.wait(0.26)
end
end)
end
local token=0
local function Show()
token=token+1
Reset()
root.Position=UDim2.new(0.5,0,0,-90)
root.Visible=true
Start()
Tw(root,0.5,{Position=UDim2.new(0.5,0,0,12)},Q,O):Play()
end
local function Hide()
token=token+1
local my=token
running=false
Tw(root,0.3,{Position=UDim2.new(0.5,0,0,-190)},Q,Enum.EasingDirection.In):Play()
task.delay(0.32,function()
if token==my then root.Visible=false end
end)
end

Cr.AddSignal(hit.MouseEnter,function()Expand(true)end)
Cr.AddSignal(hit.MouseLeave,function()Expand(false)end)
Cr.AddSignal(hit.MouseButton1Click,function()aw:Open()end)

local oOpen,oClose,oDestroy=aw.Open,aw.Close,aw.Destroy
aw.Open=function(self,...)
Hide()
return oOpen(self,...)
end
aw.Close=function(self,...)
local r=oClose(self,...)
if not aw._dying then Show()end
return r
end
aw.Destroy=function(self,...)
aw._dying=true
Hide()
return oDestroy(self,...)
end
if aw.Closed then Show()end
aw._Retint=function()
local n=AccNow()
local nb=GlassOn()and Color3.fromRGB(26,26,30)or Color3.fromRGB(16,24,36)
local ns=GlassOn()and Color3.fromRGB(44,44,50)or Color3.fromRGB(22,40,68)
local list={{ACCENT,n},{BASEC,nb},{SOFTC,ns}}
Swap(root,list)
pcall(function()root.ImageColor3=nb end)
pcall(function()root.ImageTransparency=GlassOn()and 0.3 or 0.18 end)
ACCENT=n
BLUE=n
BASEC=nb
SOFTC=ns
if aw._BrandRetint then aw._BrandRetint()end
end
end)
Try("dashboard",function()
if av.Dashboard~=false then
local dc=type(av.Dashboard)=="table"and av.Dashboard or{}
local dt=aw:Tab{
Title=dc.Title or"Dashboard",
Icon=dc.Icon or"layout-dashboard",
ShowTabTitle=true,
Desc=dc.Desc or"Overview, performance and usage",
}
local copy={}
for k,v in next,dc do copy[k]=v end
dt:Dashboard(copy)
dt:Select()
end
end)
end)
if not ok then warn("[ GaleUI ] window extras failed: "..tostring(err))end
end

return aw
end end end

local aa={
Window=nil,
Theme=nil,
Creator=a.load'd',
LocalizationModule=a.load'e',
NotificationModule=a.load'f',
Themes=nil,
Transparent=false,

TransparencyValue=0.15,

UIScale=1,

ConfigManager=nil,
Version="0.0.0",

Services=a.load'k',

OnThemeChangeFunction=nil,

cloneref=nil,
UIScaleObj=nil,

CreateWindow=nil,

CurrentInput=nil,
}

local af=(cloneref or clonereference or function(af)
return af
end)

aa.cloneref=af

local ai=af(game:GetService"HttpService")
local ak=af(game:GetService"Players")
local al=af(game:GetService"CoreGui")
local am=af(game:GetService"RunService")
local an=af(game:GetService"UserInputService")

function aa.GenerateGUID()
return ai:GenerateGUID(false)
end

local ao=aa.GenerateGUID()

an.InputBegan:Connect(function(ap,aq)




task.defer(function()
if
ap.UserInputType==Enum.UserInputType.MouseButton1
or ap.UserInputType==Enum.UserInputType.Touch
then
if aa.CurrentInput and aa.CurrentInput~=ao then
return
end

aa.CurrentInput=ao


end
end)
end)
an.InputEnded:Connect(function(ap,aq)
if ap.UserInputType==Enum.UserInputType.MouseButton1 or ap.UserInputType==Enum.UserInputType.Touch then
if aa.CurrentInput and aa.CurrentInput~=ao then
return
end

aa.CurrentInput=nil
end
end)

local ap=ak.LocalPlayer or nil

local aq=ai:JSONDecode(a.load'l')
if aq then
aa.Version=aq.version
end

local ar=a.load'p'

local as=aa.Creator

local at=as.New




local au=a.load't'

local av=protectgui or(syn and syn.protect_gui)or function()end

local aw=gethui and gethui()or(al or ap:WaitForChild"PlayerGui")

local ax=at("UIScale",{
Scale=aa.UIScale,
})

aa.UIScaleObj=ax

aa.ScreenGui=at("ScreenGui",{
Name="GaleUI",
Parent=aw,
IgnoreGuiInset=true,
ScreenInsets="None",
DisplayOrder=2147483000,
},{

at("Folder",{
Name="Window",
}),






at("Folder",{
Name="KeySystem",
}),
at("Folder",{
Name="Popups",
}),
at("Folder",{
Name="ToolTips",
}),
})

aa.NotificationGui=at("ScreenGui",{
Name="GaleUI/Notifications",
Parent=aw,
IgnoreGuiInset=true,
DisplayOrder=2147483300,
})
aa.DropdownGui=at("ScreenGui",{
Name="GaleUI/Dropdowns",
Parent=aw,
IgnoreGuiInset=true,
DisplayOrder=2147483100,
})
aa.TooltipGui=at("ScreenGui",{
Name="GaleUI/Tooltips",
Parent=aw,
IgnoreGuiInset=true,
DisplayOrder=2147483400,
})
av(aa.ScreenGui)
av(aa.NotificationGui)
av(aa.DropdownGui)
av(aa.TooltipGui)
for _,g in ipairs{aa.ScreenGui,aa.NotificationGui,aa.DropdownGui,aa.TooltipGui}do
pcall(function()g.OnTopOfCoreBlur=true g.ResetOnSpawn=false end)
end

as.Init(aa)

function aa.SetParent(ay,az)
if aa.ScreenGui then
aa.ScreenGui.Parent=az
end
if aa.NotificationGui then
aa.NotificationGui.Parent=az
end
if aa.DropdownGui then
aa.DropdownGui.Parent=az
end
if aa.TooltipGui then
aa.TooltipGui.Parent=az
end
end
math.clamp(aa.TransparencyValue,0,1)

local ay=aa.NotificationModule.Init(aa.NotificationGui)

function aa.Notify(az,aA)
aA.Holder=ay.Frame
aA.Window=aa.Window

do
local rec={Title=aA.Title,Content=aA.Content or aA.Desc,Icon=aA.Icon}
aa.NotifyHistory=aa.NotifyHistory or{}
table.insert(aa.NotifyHistory,1,rec)
if #aa.NotifyHistory>40 then table.remove(aa.NotifyHistory)end
local L=aa.NotifyListeners
if L then for i=#L,1,-1 do if not pcall(L[i],rec)then table.remove(L,i)end end end
end
return aa.NotificationModule.New(aA)
end

function aa.SetNotificationLower(az,aA)
ay.SetLower(aA)
end

function aa.SetFont(az,aA)
as.UpdateFont(aA)
end

function aa.OnThemeChange(az,aA)
aa.OnThemeChangeFunction=aA
end

function aa.AddTheme(az,aA)
aa.Themes[aA.Name]=aA
return aA
end

function aa.SetTheme(az,aA)
if aa.Themes[aA]then
aa.Theme=aa.Themes[aA]
as.SetTheme(aa.Themes[aA])

if aa.OnThemeChangeFunction then
aa.OnThemeChangeFunction(aA)
end

return aa.Themes[aA]
end
return nil
end

function aa.GetThemes(az)
return aa.Themes
end
function aa.GetCurrentTheme(az)
return aa.Theme.Name
end
function aa.GetTransparency(az)
return aa.Transparent or false
end
function aa.GetWindowSize(az)
return aa.Window.UIElements.Main.Size
end
function aa.Localization(az,aA)
return aa.LocalizationModule:New(aA,as)
end

function aa.SetLanguage(az,aA)
if as.Localization then
return as.SetLanguage(aA)
end
return false
end

function aa.ToggleAcrylic(az,aA)
if aa.Window and aa.Window.AcrylicPaint and aa.Window.AcrylicPaint.Model then
aa.Window.Acrylic=aA
aa.Window.AcrylicPaint.Model.Transparency=aA and 0.98 or 1
if aA then
au.Enable()
else
au.Disable()
end
end
end

function aa.Gradient(az,aA,aB)
local b={}
local d={}

for f,g in next,aA do
local h=tonumber(f)
if h then
h=math.clamp(h/100,0,1)

local i=g.Color
if typeof(i)=="string"and string.sub(i,1,1)=="#"then
i=Color3.fromHex(i)
end

local l=g.Transparency or 0

table.insert(b,ColorSequenceKeypoint.new(h,i))
table.insert(d,NumberSequenceKeypoint.new(h,l))
end
end

table.sort(b,function(f,g)
return f.Time<g.Time
end)
table.sort(d,function(f,g)
return f.Time<g.Time
end)

if#b<2 then
table.insert(b,ColorSequenceKeypoint.new(1,b[1].Value))
table.insert(d,NumberSequenceKeypoint.new(1,d[1].Value))
end

local f={
Color=ColorSequence.new(b),
Transparency=NumberSequence.new(d),
}

if aB then
for g,h in pairs(aB)do
f[g]=h
end
end

return f
end

function aa.Popup(az,aA)
aA.WindUI=aa
return a.load'u'.new(aA,aa.ScreenGui.Popups)
end

aa.Themes=a.load'v'(aa,as)

as.Themes=aa.Themes

aa:SetTheme"Liquid Glass"
aa:SetLanguage(as.Language)

function aa.CreateWindow(az,aA)
local aB=a.load'ae'

if not am:IsStudio()and writefile then
if not isfolder"GaleUI"then
makefolder"GaleUI"
end
if aA.Folder then
makefolder(aA.Folder)
else
makefolder(aA.Title)
end
end

aA.WindUI=aa
aA.Window=aa.Window
aA.Parent=aa.ScreenGui.Window

if aa.Window then
warn"You cannot create more than one window"
return
end

local b=true

local d=aa.Themes[aA.Theme or"Liquid Glass"]


as.SetTheme(d)

local f=gethwid or function()
return ak.LocalPlayer.UserId
end

local g=f()

if aA.KeySystem then
b=false

local function loadKeysystem()
local ks=aA.KeySystem
local lx=type(ks.Lexs)=="table"and a.load'lexs'.new(ks.Lexs)or nil
if lx then
local pre=lx.fromLoader()or lx.readSaved()
if pre then
local ok,msg,body=lx.check(pre)
if ok then
lx.save(pre)
aA.WindUI.KeyInfo=lx.info(body)
aA.WindUI.KeyWhen=lx.when
b=true
return
end
warn("[ GaleUI ] "..tostring(msg))
if body and body.status=="free"then lx.forget()end
end
local ks2={}
for k,v in next,ks do ks2[k]=v end
ks2.API={{Type="custom",CheckKey=function(key)
local ok,msg,body=lx.check(key)
if ok then
lx.save(key)
aA.WindUI.KeyInfo=lx.info(body)
aA.WindUI.KeyWhen=lx.when
end
return ok==true,msg
end}}
ks=ks2
end
local gui
local o={
Title=aA.Title,
Description=ks.Note or ks.Description,
Folder=(aA.Folder or"GaleUI").."-Key",
KeySystem=ks,
Logo=ks.Logo or aA.Icon,
Theme=ks.Theme or"Cyan",
Intro=false,
Callback=function(key)
task.spawn(function()
local t=os.clock()
while gui and gui.Parent and os.clock()-t<8 do task.wait(0.1)end
task.wait(0.1)
pcall(function()
for _,e in ipairs(game:GetService"Lighting":GetChildren())do
if e.Name=="OphynBlur"then e:Destroy()end
end
end)
b=true
end)
end,
}
if type(ks.Ophyn)=="table"then
for k,v in next,ks.Ophyn do o[k]=v end
end
local ok,err=pcall(function()gui=a.load'ak'.new(o).Gui end)
if not ok then
warn("[ GaleUI ] key system failed: "..tostring(err))
ar.new(aA,g,function(h)b=h end)
end
end

local h=(aA.Folder or"Temp").."/"..g..".key"

if aA.KeySystem.KeyValidator then
if aA.KeySystem.SaveKey and isfile(h)then
local i=readfile(h)
local l=aA.KeySystem.KeyValidator(i)

if l then
b=true
else
loadKeysystem()
end
else
loadKeysystem()
end
elseif not aA.KeySystem.API then
if aA.KeySystem.SaveKey and isfile(h)then
local i=readfile(h)
local l=(type(aA.KeySystem.Key)=="table")and table.find(aA.KeySystem.Key,i)
or tostring(aA.KeySystem.Key)==tostring(i)

if l then
b=true
else
loadKeysystem()
end
else
loadKeysystem()
end
else
if isfile(h)then
local i=readfile(h)
local l=false

for m,p in next,aA.KeySystem.API do
local r=aa.Services[p.Type]
if r then
local u={}
for v,x in next,r.Args do
table.insert(u,p[x])
end

local v=r.New(table.unpack(u))
local x=v.Verify(i)
if x then
l=true
break
end
end
end

b=l
if not l then
loadKeysystem()
end
else
loadKeysystem()
end
end

repeat
task.wait()
until b
end

local h=aB(aA)

aa.Transparent=aA.Transparent
aa.Window=h

if aA.Acrylic then
au.init()
end













return h
end

return aa
