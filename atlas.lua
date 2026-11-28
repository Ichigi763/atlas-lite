-- atlas lite 0.1.1 - Elerium + Lucide + интерфейс. Стоп: getgenv().atlasRun = false
local library = (function()
local ui_options = {
	main_color = Color3.fromRGB(41, 74, 122),
	min_size = Vector2.new(400, 300),
	toggle_key = Enum.KeyCode.RightShift,
	can_resize = true,
}

do
	local imgui = game:GetService("CoreGui"):FindFirstChild("imgui")
	if imgui then imgui:Destroy() end
end

local imgui = Instance.new("ScreenGui")
local prefabs = Instance.new("Frame")
local label = Instance.new("TextLabel")
local window = Instance.new("ImageLabel")
local resizer = Instance.new("Frame")
local bar = Instance.new("Frame")
local toggle = Instance.new("ImageButton")
local base = Instance.new("ImageLabel")
local top = Instance.new("ImageLabel")
local tabs = Instance.new("Frame")
local titleLabel = Instance.new("TextLabel")
local tabSelection = Instance.new("ImageLabel")
local tabButtons = Instance.new("Frame")
local uiListLayout = Instance.new("UIListLayout")
local frame = Instance.new("Frame")
local tab = Instance.new("Frame")
local uiListLayout2 = Instance.new("UIListLayout")
local textBox = Instance.new("TextBox")
local textBoxRoundify4px = Instance.new("ImageLabel")
local slider = Instance.new("ImageLabel")
local sliderTitle = Instance.new("TextLabel")
local indicator = Instance.new("ImageLabel")
local sliderValue = Instance.new("TextLabel")
local textLabel = Instance.new("TextLabel")
local textLabel2 = Instance.new("TextLabel")
local circle = Instance.new("ImageLabel")
local uiListLayout3 = Instance.new("UIListLayout")
local dropdown = Instance.new("TextButton")
local dropdownIndicator = Instance.new("ImageLabel")
local dropdownBox = Instance.new("ImageButton")
local dropdownObjects = Instance.new("ScrollingFrame")
local uiListLayout4 = Instance.new("UIListLayout")
local textButtonRoundify4px = Instance.new("ImageLabel")
local tabButton = Instance.new("TextButton")
local textButtonRoundify4px_2 = Instance.new("ImageLabel")
local folder = Instance.new("ImageLabel")
local button = Instance.new("TextButton")
local textButtonRoundify4px_3 = Instance.new("ImageLabel")
local toggle2 = Instance.new("ImageLabel")
local objects2 = Instance.new("Frame")
local uiListLayout5 = Instance.new("UIListLayout")
local horizontalAlignment = Instance.new("Frame")
local uiListLayout6 = Instance.new("UIListLayout")
local console = Instance.new("ImageLabel")
local scrollingFrame = Instance.new("ScrollingFrame")
local source = Instance.new("TextBox")
local commentsLabel = Instance.new("TextLabel")
local globalsLabel = Instance.new("TextLabel")
local keywordsLabel = Instance.new("TextLabel")
local remoteHighlight = Instance.new("TextLabel")
local stringsLabel = Instance.new("TextLabel")
local tokensLabel = Instance.new("TextLabel")
local numbersLabel = Instance.new("TextLabel")
local infoLabel = Instance.new("TextLabel")
local linesLabel = Instance.new("TextLabel")
local colorPicker = Instance.new("ImageLabel")
local palette = Instance.new("ImageLabel")
local indicator3 = Instance.new("ImageLabel")
local sample = Instance.new("ImageLabel")
local saturation = Instance.new("ImageLabel")
local indicator4 = Instance.new("Frame")
local switchButton = Instance.new("TextButton")
local textButtonRoundify4px_4 = Instance.new("ImageLabel")
local title3Label = Instance.new("TextLabel")
local button2 = Instance.new("TextButton")
local textButtonRoundify4px_5 = Instance.new("ImageLabel")
local dropdownButton = Instance.new("TextButton")
local keybind = Instance.new("ImageLabel")
local title4Label = Instance.new("TextLabel")
local inputButton = Instance.new("TextButton")
local inputRoundify4px = Instance.new("ImageLabel")
local windowsFrame = Instance.new("Frame")
local cloneref = cloneref and cloneref or function(...) return ... end
local CoreGui= cloneref(game:GetService("CoreGui"))


imgui.Name = "imgui"
imgui.Parent = gethui and gethui() or (CoreGui or game.Players.LocalPlayer:WaitForChild("PlayerGui"))
prefabs.Name = "Prefabs"
prefabs.Parent = imgui
prefabs.BackgroundColor3 = Color3.new(1, 1, 1)
prefabs.Size = UDim2.new(0, 100, 0, 100)
prefabs.Visible = false

label.Name = "Label"
label.Parent = prefabs
label.BackgroundColor3 = Color3.new(1, 1, 1)
label.BackgroundTransparency = 1
label.Size = UDim2.new(0, 200, 0, 20)
label.Font = Enum.Font.GothamSemibold
label.Text = "Hello, world 123"
label.TextColor3 = Color3.new(1, 1, 1)
label.TextSize = 14
label.TextXAlignment = Enum.TextXAlignment.Left

window.Name = "Window"
window.Parent = prefabs
window.Active = true
window.BackgroundColor3 = Color3.new(1, 1, 1)
window.BackgroundTransparency = 1
window.ClipsDescendants = true
window.Position = UDim2.new(0, 20, 0, 20)
window.Selectable = true
window.Size = UDim2.new(0, 200, 0, 200)
window.Image = "rbxassetid://2851926732"
window.ImageColor3 = Color3.new(0.0823529, 0.0862745, 0.0901961)
window.ScaleType = Enum.ScaleType.Slice
window.SliceCenter = Rect.new(12, 12, 12, 12)

resizer.Name = "Resizer"
resizer.Parent = window
resizer.Active = true
resizer.BackgroundColor3 = Color3.new(1, 1, 1)
resizer.BackgroundTransparency = 1
resizer.BorderSizePixel = 0
resizer.Position = UDim2.new(1, -20, 1, -20)
resizer.Size = UDim2.new(0, 20, 0, 20)

bar.Name = "Bar"
bar.Parent = window
bar.BackgroundColor3 = Color3.new(0.160784, 0.290196, 0.478431)
bar.BorderSizePixel = 0
bar.Position = UDim2.new(0, 0, 0, 5)
bar.Size = UDim2.new(1, 0, 0, 15)

toggle.Name = "Toggle"
toggle.Parent = bar
toggle.BackgroundColor3 = Color3.new(1, 1, 1)
toggle.BackgroundTransparency = 1
toggle.Position = UDim2.new(0, 5, 0, -2)
toggle.Rotation = 90
toggle.Size = UDim2.new(0, 20, 0, 20)
toggle.ZIndex = 2
toggle.Image = "https://www.roblox.com/Thumbs/Asset.ashx?width=420&height=420&assetId=4731371541"

base.Name = "Base"
base.Parent = bar
base.BackgroundColor3 = Color3.new(0.160784, 0.290196, 0.478431)
base.BorderSizePixel = 0
base.Position = UDim2.new(0, 0, 0.800000012, 0)
base.Size = UDim2.new(1, 0, 0, 10)
base.Image = "rbxassetid://2851926732"
base.ImageColor3 = Color3.new(0.160784, 0.290196, 0.478431)
base.ScaleType = Enum.ScaleType.Slice
base.SliceCenter = Rect.new(12, 12, 12, 12)

top.Name = "Top"
top.Parent = bar
top.BackgroundColor3 = Color3.new(1, 1, 1)
top.BackgroundTransparency = 1
top.Position = UDim2.new(0, 0, 0, -5)
top.Size = UDim2.new(1, 0, 0, 10)
top.Image = "rbxassetid://2851926732"
top.ImageColor3 = Color3.new(0.160784, 0.290196, 0.478431)
top.ScaleType = Enum.ScaleType.Slice
top.SliceCenter = Rect.new(12, 12, 12, 12)

tabs.Name = "Tabs"
tabs.Parent = window
tabs.BackgroundColor3 = Color3.new(1, 1, 1)
tabs.BackgroundTransparency = 1
tabs.Position = UDim2.new(0, 15, 0, 60)
tabs.Size = UDim2.new(1, -30, 1, -60)

titleLabel.Name = "Title"
titleLabel.Parent = window
titleLabel.BackgroundColor3 = Color3.new(1, 1, 1)
titleLabel.BackgroundTransparency = 1
titleLabel.Position = UDim2.new(0, 30, 0, 3)
titleLabel.Size = UDim2.new(0, 200, 0, 20)
titleLabel.Font = Enum.Font.GothamBold
titleLabel.Text = "Gamer Time"
titleLabel.TextColor3 = Color3.new(1, 1, 1)
titleLabel.TextSize = 14
titleLabel.TextXAlignment = Enum.TextXAlignment.Left

tabSelection.Name = "TabSelection"
tabSelection.Parent = window
tabSelection.BackgroundColor3 = Color3.new(1, 1, 1)
tabSelection.BackgroundTransparency = 1
tabSelection.Position = UDim2.new(0, 15, 0, 30)
tabSelection.Size = UDim2.new(1, -30, 0, 25)
tabSelection.Visible = false
tabSelection.Image = "rbxassetid://2851929490"
tabSelection.ImageColor3 = Color3.new(0.145098, 0.14902, 0.156863)
tabSelection.ScaleType = Enum.ScaleType.Slice
tabSelection.SliceCenter = Rect.new(4, 4, 4, 4)

tabButtons.Name = "TabButtons"
tabButtons.Parent = tabSelection
tabButtons.BackgroundColor3 = Color3.new(1, 1, 1)
tabButtons.BackgroundTransparency = 1
tabButtons.Size = UDim2.new(1, 0, 1, 0)

uiListLayout.Parent = tabButtons
uiListLayout.FillDirection = Enum.FillDirection.Horizontal
uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
uiListLayout.Padding = UDim.new(0, 2)

frame.Parent = tabSelection
frame.BackgroundColor3 = Color3.new(0.12549, 0.227451, 0.372549)
frame.BorderColor3 = Color3.new(0.105882, 0.164706, 0.207843)
frame.BorderSizePixel = 0
frame.Position = UDim2.new(0, 0, 1, 0)
frame.Size = UDim2.new(1, 0, 0, 2)

tab.Name = "Tab"
tab.Parent = prefabs
tab.BackgroundColor3 = Color3.new(1, 1, 1)
tab.BackgroundTransparency = 1
tab.Size = UDim2.new(1, 0, 1, 0)
tab.Visible = false

uiListLayout2.Parent = tab
uiListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
uiListLayout2.Padding = UDim.new(0, 5)

textBox.Parent = prefabs
textBox.BackgroundColor3 = Color3.new(1, 1, 1)
textBox.BackgroundTransparency = 1
textBox.BorderSizePixel = 0
textBox.Size = UDim2.new(1, 0, 0, 20)
textBox.ZIndex = 2
textBox.Font = Enum.Font.GothamSemibold
textBox.PlaceholderColor3 = Color3.new(0.698039, 0.698039, 0.698039)
textBox.PlaceholderText = "Input Text"
textBox.Text = ""
textBox.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
textBox.TextSize = 14

textBoxRoundify4px.Name = "TextBox_Roundify_4px"
textBoxRoundify4px.Parent = textBox
textBoxRoundify4px.BackgroundColor3 = Color3.new(1, 1, 1)
textBoxRoundify4px.BackgroundTransparency = 1
textBoxRoundify4px.Size = UDim2.new(1, 0, 1, 0)
textBoxRoundify4px.Image = "rbxassetid://2851929490"
textBoxRoundify4px.ImageColor3 = Color3.new(0.203922, 0.207843, 0.219608)
textBoxRoundify4px.ScaleType = Enum.ScaleType.Slice
textBoxRoundify4px.SliceCenter = Rect.new(4, 4, 4, 4)

slider.Name = "Slider"
slider.Parent = prefabs
slider.BackgroundColor3 = Color3.new(1, 1, 1)
slider.BackgroundTransparency = 1
slider.Position = UDim2.new(0, 0, 0.178571433, 0)
slider.Size = UDim2.new(1, 0, 0, 20)
slider.Image = "rbxassetid://2851929490"
slider.ImageColor3 = Color3.new(0.145098, 0.14902, 0.156863)
slider.ScaleType = Enum.ScaleType.Slice
slider.SliceCenter = Rect.new(4, 4, 4, 4)

sliderTitle.Name = "Title"
sliderTitle.Parent = slider
sliderTitle.BackgroundColor3 = Color3.new(1, 1, 1)
sliderTitle.BackgroundTransparency = 1
sliderTitle.Position = UDim2.new(0.5, 0, 0.5, -10)
sliderTitle.Size = UDim2.new(0, 0, 0, 20)
sliderTitle.ZIndex = 2
sliderTitle.Font = Enum.Font.GothamBold
sliderTitle.Text = "Slider"
sliderTitle.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
sliderTitle.TextSize = 14

indicator.Name = "Indicator"
indicator.Parent = slider
indicator.BackgroundColor3 = Color3.new(1, 1, 1)
indicator.BackgroundTransparency = 1
indicator.Size = UDim2.new(0, 0, 0, 20)
indicator.Image = "rbxassetid://2851929490"
indicator.ImageColor3 = Color3.new(0.254902, 0.262745, 0.278431)
indicator.ScaleType = Enum.ScaleType.Slice
indicator.SliceCenter = Rect.new(4, 4, 4, 4)

sliderValue.Name = "Value"
sliderValue.Parent = slider
sliderValue.BackgroundColor3 = Color3.new(1, 1, 1)
sliderValue.BackgroundTransparency = 1
sliderValue.Position = UDim2.new(1, -55, 0.5, -10)
sliderValue.Size = UDim2.new(0, 50, 0, 20)
sliderValue.Font = Enum.Font.GothamBold
sliderValue.Text = "0%"
sliderValue.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
sliderValue.TextSize = 14

textLabel.Parent = slider
textLabel.BackgroundColor3 = Color3.new(1, 1, 1)
textLabel.BackgroundTransparency = 1
textLabel.Position = UDim2.new(1, -20, -0.75, 0)
textLabel.Size = UDim2.new(0, 26, 0, 50)
textLabel.Font = Enum.Font.GothamBold
textLabel.Text = "]"
textLabel.TextColor3 = Color3.new(0.627451, 0.627451, 0.627451)
textLabel.TextSize = 14

textLabel2.Parent = slider
textLabel2.BackgroundColor3 = Color3.new(1, 1, 1)
textLabel2.BackgroundTransparency = 1
textLabel2.Position = UDim2.new(1, -65, -0.75, 0)
textLabel2.Size = UDim2.new(0, 26, 0, 50)
textLabel2.Font = Enum.Font.GothamBold
textLabel2.Text = "["
textLabel2.TextColor3 = Color3.new(0.627451, 0.627451, 0.627451)
textLabel2.TextSize = 14

circle.Name = "Circle"
circle.Parent = prefabs
circle.BackgroundColor3 = Color3.new(1, 1, 1)
circle.BackgroundTransparency = 1
circle.Image = "rbxassetid://266543268"
circle.ImageTransparency = 0.5

uiListLayout3.Parent = prefabs
uiListLayout3.FillDirection = Enum.FillDirection.Horizontal
uiListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
uiListLayout3.Padding = UDim.new(0, 20)

dropdown.Name = "Dropdown"
dropdown.Parent = prefabs
dropdown.BackgroundColor3 = Color3.new(1, 1, 1)
dropdown.BackgroundTransparency = 1
dropdown.BorderSizePixel = 0
dropdown.Position = UDim2.new(-0.055555556, 0, 0.0833333284, 0)
dropdown.Size = UDim2.new(0, 200, 0, 20)
dropdown.ZIndex = 2
dropdown.Font = Enum.Font.GothamBold
dropdown.Text = "      Dropdown"
dropdown.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
dropdown.TextSize = 14
dropdown.TextXAlignment = Enum.TextXAlignment.Left

dropdownIndicator.Name = "Indicator"
dropdownIndicator.Parent = dropdown
dropdownIndicator.BackgroundColor3 = Color3.new(1, 1, 1)
dropdownIndicator.BackgroundTransparency = 1
dropdownIndicator.Position = UDim2.new(0.899999976, -10, 0.100000001, 0)
dropdownIndicator.Rotation = -90
dropdownIndicator.Size = UDim2.new(0, 15, 0, 15)
dropdownIndicator.ZIndex = 2
dropdownIndicator.Image = "https://www.roblox.com/Thumbs/Asset.ashx?width=420&height=420&assetId=4744658743"

dropdownBox.Name = "Box"
dropdownBox.Parent = dropdown
dropdownBox.BackgroundColor3 = Color3.new(1, 1, 1)
dropdownBox.BackgroundTransparency = 1
dropdownBox.Position = UDim2.new(0, 0, 0, 25)
dropdownBox.Size = UDim2.new(1, 0, 0, 150)
dropdownBox.ZIndex = 3
dropdownBox.Image = "rbxassetid://2851929490"
dropdownBox.ImageColor3 = Color3.new(0.129412, 0.133333, 0.141176)
dropdownBox.ScaleType = Enum.ScaleType.Slice
dropdownBox.SliceCenter = Rect.new(4, 4, 4, 4)

dropdownObjects.Name = "Objects"
dropdownObjects.Parent = dropdownBox
dropdownObjects.BackgroundColor3 = Color3.new(1, 1, 1)
dropdownObjects.BackgroundTransparency = 1
dropdownObjects.BorderSizePixel = 0
dropdownObjects.Size = UDim2.new(1, 0, 1, 0)
dropdownObjects.ZIndex = 3
dropdownObjects.CanvasSize = UDim2.new(0, 0, 0, 0)
dropdownObjects.ScrollBarThickness = 8

uiListLayout4.Parent = dropdownObjects
uiListLayout4.SortOrder = Enum.SortOrder.LayoutOrder

textButtonRoundify4px.Name = "TextButton_Roundify_4px"
textButtonRoundify4px.Parent = dropdown
textButtonRoundify4px.BackgroundColor3 = Color3.new(1, 1, 1)
textButtonRoundify4px.BackgroundTransparency = 1
textButtonRoundify4px.Size = UDim2.new(1, 0, 1, 0)
textButtonRoundify4px.Image = "rbxassetid://2851929490"
textButtonRoundify4px.ImageColor3 = Color3.new(0.203922, 0.207843, 0.219608)
textButtonRoundify4px.ScaleType = Enum.ScaleType.Slice
textButtonRoundify4px.SliceCenter = Rect.new(4, 4, 4, 4)

tabButton.Name = "TabButton"
tabButton.Parent = prefabs
tabButton.BackgroundColor3 = Color3.new(0.160784, 0.290196, 0.478431)
tabButton.BackgroundTransparency = 1
tabButton.BorderSizePixel = 0
tabButton.Position = UDim2.new(0.185185179, 0, 0, 0)
tabButton.Size = UDim2.new(0, 71, 0, 20)
tabButton.ZIndex = 2
tabButton.Font = Enum.Font.GothamSemibold
tabButton.Text = "Test tab"
tabButton.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
tabButton.TextSize = 14

textButtonRoundify4px_2.Name = "TextButton_Roundify_4px"
textButtonRoundify4px_2.Parent = tabButton
textButtonRoundify4px_2.BackgroundColor3 = Color3.new(1, 1, 1)
textButtonRoundify4px_2.BackgroundTransparency = 1
textButtonRoundify4px_2.Size = UDim2.new(1, 0, 1, 0)
textButtonRoundify4px_2.Image = "rbxassetid://2851929490"
textButtonRoundify4px_2.ImageColor3 = Color3.new(0.203922, 0.207843, 0.219608)
textButtonRoundify4px_2.ScaleType = Enum.ScaleType.Slice
textButtonRoundify4px_2.SliceCenter = Rect.new(4, 4, 4, 4)

folder.Name = "Folder"
folder.Parent = prefabs
folder.BackgroundColor3 = Color3.new(1, 1, 1)
folder.BackgroundTransparency = 1
folder.Position = UDim2.new(0, 0, 0, 50)
folder.Size = UDim2.new(1, 0, 0, 20)
folder.Image = "rbxassetid://2851929490"
folder.ImageColor3 = Color3.new(0.0823529, 0.0862745, 0.0901961)
folder.ScaleType = Enum.ScaleType.Slice
folder.SliceCenter = Rect.new(4, 4, 4, 4)

button.Name = "Button"
button.Parent = folder
button.BackgroundColor3 = Color3.new(0.160784, 0.290196, 0.478431)
button.BackgroundTransparency = 1
button.BorderSizePixel = 0
button.Size = UDim2.new(1, 0, 0, 20)
button.ZIndex = 2
button.Font = Enum.Font.GothamSemibold
button.Text = "      Folder"
button.TextColor3 = Color3.new(1, 1, 1)
button.TextSize = 14
button.TextXAlignment = Enum.TextXAlignment.Left

textButtonRoundify4px_3.Name = "TextButton_Roundify_4px"
textButtonRoundify4px_3.Parent = button
textButtonRoundify4px_3.BackgroundColor3 = Color3.new(1, 1, 1)
textButtonRoundify4px_3.BackgroundTransparency = 1
textButtonRoundify4px_3.Size = UDim2.new(1, 0, 1, 0)
textButtonRoundify4px_3.Image = "rbxassetid://2851929490"
textButtonRoundify4px_3.ImageColor3 = Color3.new(0.160784, 0.290196, 0.478431)
textButtonRoundify4px_3.ScaleType = Enum.ScaleType.Slice
textButtonRoundify4px_3.SliceCenter = Rect.new(4, 4, 4, 4)

toggle2.Name = "Toggle"
toggle2.Parent = button
toggle2.BackgroundColor3 = Color3.new(1, 1, 1)
toggle2.BackgroundTransparency = 1
toggle2.Position = UDim2.new(0, 5, 0, 0)
toggle2.Size = UDim2.new(0, 20, 0, 20)
toggle2.Image = "https://www.roblox.com/Thumbs/Asset.ashx?width=420&height=420&assetId=4731371541"

objects2.Name = "Objects"
objects2.Parent = folder
objects2.BackgroundColor3 = Color3.new(1, 1, 1)
objects2.BackgroundTransparency = 1
objects2.Position = UDim2.new(0, 10, 0, 25)
objects2.Size = UDim2.new(1, -10, 1, -25)
objects2.Visible = false

uiListLayout5.Parent = objects2
uiListLayout5.SortOrder = Enum.SortOrder.LayoutOrder
uiListLayout5.Padding = UDim.new(0, 5)

horizontalAlignment.Name = "HorizontalAlignment"
horizontalAlignment.Parent = prefabs
horizontalAlignment.BackgroundColor3 = Color3.new(1, 1, 1)
horizontalAlignment.BackgroundTransparency = 1
horizontalAlignment.Size = UDim2.new(1, 0, 0, 20)

uiListLayout6.Parent = horizontalAlignment
uiListLayout6.FillDirection = Enum.FillDirection.Horizontal
uiListLayout6.SortOrder = Enum.SortOrder.LayoutOrder
uiListLayout6.Padding = UDim.new(0, 5)

console.Name = "Console"
console.Parent = prefabs
console.BackgroundColor3 = Color3.new(1, 1, 1)
console.BackgroundTransparency = 1
console.Size = UDim2.new(1, 0, 0, 200)
console.Image = "rbxassetid://2851928141"
console.ImageColor3 = Color3.new(0.129412, 0.133333, 0.141176)
console.ScaleType = Enum.ScaleType.Slice
console.SliceCenter = Rect.new(8, 8, 8, 8)

scrollingFrame.Parent = console
scrollingFrame.BackgroundColor3 = Color3.new(1, 1, 1)
scrollingFrame.BackgroundTransparency = 1
scrollingFrame.BorderSizePixel = 0
scrollingFrame.Size = UDim2.new(1, 0, 1, 1)
scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
scrollingFrame.ScrollBarThickness = 4

source.Name = "Source"
source.Parent = scrollingFrame
source.BackgroundColor3 = Color3.new(1, 1, 1)
source.BackgroundTransparency = 1
source.Position = UDim2.new(0, 40, 0, 0)
source.Size = UDim2.new(1, -40, 0, 10000)
source.ZIndex = 3
source.ClearTextOnFocus = false
source.Font = Enum.Font.Code
source.MultiLine = true
source.PlaceholderColor3 = Color3.new(0.8, 0.8, 0.8)
source.Text = ""
source.TextColor3 = Color3.new(1, 1, 1)
source.TextSize = 15
source.TextStrokeColor3 = Color3.new(1, 1, 1)
source.TextWrapped = true
source.TextXAlignment = Enum.TextXAlignment.Left
source.TextYAlignment = Enum.TextYAlignment.Top

commentsLabel.Name = "Comments"
commentsLabel.Parent = source
commentsLabel.BackgroundColor3 = Color3.new(1, 1, 1)
commentsLabel.BackgroundTransparency = 1
commentsLabel.Size = UDim2.new(1, 0, 1, 0)
commentsLabel.ZIndex = 5
commentsLabel.Font = Enum.Font.Code
commentsLabel.Text = ""
commentsLabel.TextColor3 = Color3.new(0.231373, 0.784314, 0.231373)
commentsLabel.TextSize = 15
commentsLabel.TextXAlignment = Enum.TextXAlignment.Left
commentsLabel.TextYAlignment = Enum.TextYAlignment.Top

globalsLabel.Name = "Globals"
globalsLabel.Parent = source
globalsLabel.BackgroundColor3 = Color3.new(1, 1, 1)
globalsLabel.BackgroundTransparency = 1
globalsLabel.Size = UDim2.new(1, 0, 1, 0)
globalsLabel.ZIndex = 5
globalsLabel.Font = Enum.Font.Code
globalsLabel.Text = ""
globalsLabel.TextColor3 = Color3.new(0.517647, 0.839216, 0.968628)
globalsLabel.TextSize = 15
globalsLabel.TextXAlignment = Enum.TextXAlignment.Left
globalsLabel.TextYAlignment = Enum.TextYAlignment.Top

keywordsLabel.Name = "Keywords"
keywordsLabel.Parent = source
keywordsLabel.BackgroundColor3 = Color3.new(1, 1, 1)
keywordsLabel.BackgroundTransparency = 1
keywordsLabel.Size = UDim2.new(1, 0, 1, 0)
keywordsLabel.ZIndex = 5
keywordsLabel.Font = Enum.Font.Code
keywordsLabel.Text = ""
keywordsLabel.TextColor3 = Color3.new(0.972549, 0.427451, 0.486275)
keywordsLabel.TextSize = 15
keywordsLabel.TextXAlignment = Enum.TextXAlignment.Left
keywordsLabel.TextYAlignment = Enum.TextYAlignment.Top

remoteHighlight.Name = "RemoteHighlight"
remoteHighlight.Parent = source
remoteHighlight.BackgroundColor3 = Color3.new(1, 1, 1)
remoteHighlight.BackgroundTransparency = 1
remoteHighlight.Size = UDim2.new(1, 0, 1, 0)
remoteHighlight.ZIndex = 5
remoteHighlight.Font = Enum.Font.Code
remoteHighlight.Text = ""
remoteHighlight.TextColor3 = Color3.new(0, 0.568627, 1)
remoteHighlight.TextSize = 15
remoteHighlight.TextXAlignment = Enum.TextXAlignment.Left
remoteHighlight.TextYAlignment = Enum.TextYAlignment.Top

stringsLabel.Name = "Strings"
stringsLabel.Parent = source
stringsLabel.BackgroundColor3 = Color3.new(1, 1, 1)
stringsLabel.BackgroundTransparency = 1
stringsLabel.Size = UDim2.new(1, 0, 1, 0)
stringsLabel.ZIndex = 5
stringsLabel.Font = Enum.Font.Code
stringsLabel.Text = ""
stringsLabel.TextColor3 = Color3.new(0.678431, 0.945098, 0.584314)
stringsLabel.TextSize = 15
stringsLabel.TextXAlignment = Enum.TextXAlignment.Left
stringsLabel.TextYAlignment = Enum.TextYAlignment.Top

tokensLabel.Name = "Tokens"
tokensLabel.Parent = source
tokensLabel.BackgroundColor3 = Color3.new(1, 1, 1)
tokensLabel.BackgroundTransparency = 1
tokensLabel.Size = UDim2.new(1, 0, 1, 0)
tokensLabel.ZIndex = 5
tokensLabel.Font = Enum.Font.Code
tokensLabel.Text = ""
tokensLabel.TextColor3 = Color3.new(1, 1, 1)
tokensLabel.TextSize = 15
tokensLabel.TextXAlignment = Enum.TextXAlignment.Left
tokensLabel.TextYAlignment = Enum.TextYAlignment.Top

numbersLabel.Name = "Numbers"
numbersLabel.Parent = source
numbersLabel.BackgroundColor3 = Color3.new(1, 1, 1)
numbersLabel.BackgroundTransparency = 1
numbersLabel.Size = UDim2.new(1, 0, 1, 0)
numbersLabel.ZIndex = 4
numbersLabel.Font = Enum.Font.Code
numbersLabel.Text = ""
numbersLabel.TextColor3 = Color3.new(1, 0.776471, 0)
numbersLabel.TextSize = 15
numbersLabel.TextXAlignment = Enum.TextXAlignment.Left
numbersLabel.TextYAlignment = Enum.TextYAlignment.Top

infoLabel.Name = "Info"
infoLabel.Parent = source
infoLabel.BackgroundColor3 = Color3.new(1, 1, 1)
infoLabel.BackgroundTransparency = 1
infoLabel.Size = UDim2.new(1, 0, 1, 0)
infoLabel.ZIndex = 5
infoLabel.Font = Enum.Font.Code
infoLabel.Text = ""
infoLabel.TextColor3 = Color3.new(0, 0.635294, 1)
infoLabel.TextSize = 15
infoLabel.TextXAlignment = Enum.TextXAlignment.Left
infoLabel.TextYAlignment = Enum.TextYAlignment.Top

linesLabel.Name = "Lines"
linesLabel.Parent = scrollingFrame
linesLabel.BackgroundColor3 = Color3.new(1, 1, 1)
linesLabel.BackgroundTransparency = 1
linesLabel.BorderSizePixel = 0
linesLabel.Size = UDim2.new(0, 40, 0, 10000)
linesLabel.ZIndex = 4
linesLabel.Font = Enum.Font.Code
linesLabel.Text = "1\n"
linesLabel.TextColor3 = Color3.new(1, 1, 1)
linesLabel.TextSize = 15
linesLabel.TextWrapped = true
linesLabel.TextYAlignment = Enum.TextYAlignment.Top

colorPicker.Name = "ColorPicker"
colorPicker.Parent = prefabs
colorPicker.BackgroundColor3 = Color3.new(1, 1, 1)
colorPicker.BackgroundTransparency = 1
colorPicker.Size = UDim2.new(0, 180, 0, 110)
colorPicker.Image = "rbxassetid://2851929490"
colorPicker.ImageColor3 = Color3.new(0.203922, 0.207843, 0.219608)
colorPicker.ScaleType = Enum.ScaleType.Slice
colorPicker.SliceCenter = Rect.new(4, 4, 4, 4)

palette.Name = "Palette"
palette.Parent = colorPicker
palette.BackgroundColor3 = Color3.new(1, 1, 1)
palette.BackgroundTransparency = 1
palette.Position = UDim2.new(0.0500000007, 0, 0.0500000007, 0)
palette.Size = UDim2.new(0, 100, 0, 100)
palette.Image = "rbxassetid://698052001"
palette.ScaleType = Enum.ScaleType.Slice
palette.SliceCenter = Rect.new(4, 4, 4, 4)

indicator3.Name = "Indicator"
indicator3.Parent = palette
indicator3.BackgroundColor3 = Color3.new(1, 1, 1)
indicator3.BackgroundTransparency = 1
indicator3.Size = UDim2.new(0, 5, 0, 5)
indicator3.ZIndex = 2
indicator3.Image = "rbxassetid://2851926732"
indicator3.ImageColor3 = Color3.new(0, 0, 0)
indicator3.ScaleType = Enum.ScaleType.Slice
indicator3.SliceCenter = Rect.new(12, 12, 12, 12)

sample.Name = "Sample"
sample.Parent = colorPicker
sample.BackgroundColor3 = Color3.new(1, 1, 1)
sample.BackgroundTransparency = 1
sample.Position = UDim2.new(0.800000012, 0, 0.0500000007, 0)
sample.Size = UDim2.new(0, 25, 0, 25)
sample.Image = "rbxassetid://2851929490"
sample.ScaleType = Enum.ScaleType.Slice
sample.SliceCenter = Rect.new(4, 4, 4, 4)

saturation.Name = "Saturation"
saturation.Parent = colorPicker
saturation.BackgroundColor3 = Color3.new(1, 1, 1)
saturation.Position = UDim2.new(0.649999976, 0, 0.0500000007, 0)
saturation.Size = UDim2.new(0, 15, 0, 100)
saturation.Image = "rbxassetid://3641079629"

indicator4.Name = "Indicator"
indicator4.Parent = saturation
indicator4.BackgroundColor3 = Color3.new(1, 1, 1)
indicator4.BorderSizePixel = 0
indicator4.Size = UDim2.new(0, 20, 0, 2)
indicator4.ZIndex = 2

switchButton.Name = "Switch"
switchButton.Parent = prefabs
switchButton.BackgroundColor3 = Color3.new(1, 1, 1)
switchButton.BackgroundTransparency = 1
switchButton.BorderSizePixel = 0
switchButton.Position = UDim2.new(0.229411766, 0, 0.20714286, 0)
switchButton.Size = UDim2.new(0, 20, 0, 20)
switchButton.ZIndex = 2
switchButton.Font = Enum.Font.SourceSans
switchButton.Text = ""
switchButton.TextColor3 = Color3.new(1, 1, 1)
switchButton.TextSize = 18

textButtonRoundify4px_4.Name = "TextButton_Roundify_4px"
textButtonRoundify4px_4.Parent = switchButton
textButtonRoundify4px_4.BackgroundColor3 = Color3.new(1, 1, 1)
textButtonRoundify4px_4.BackgroundTransparency = 1
textButtonRoundify4px_4.Size = UDim2.new(1, 0, 1, 0)
textButtonRoundify4px_4.Image = "rbxassetid://2851929490"
textButtonRoundify4px_4.ImageColor3 = Color3.new(0.160784, 0.290196, 0.478431)
textButtonRoundify4px_4.ImageTransparency = 0.5
textButtonRoundify4px_4.ScaleType = Enum.ScaleType.Slice
textButtonRoundify4px_4.SliceCenter = Rect.new(4, 4, 4, 4)

title3Label.Name = "Title"
title3Label.Parent = switchButton
title3Label.BackgroundColor3 = Color3.new(1, 1, 1)
title3Label.BackgroundTransparency = 1
title3Label.Position = UDim2.new(1.20000005, 0, 0, 0)
title3Label.Size = UDim2.new(0, 20, 0, 20)
title3Label.Font = Enum.Font.GothamSemibold
title3Label.Text = "Switch"
title3Label.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
title3Label.TextSize = 14
title3Label.TextXAlignment = Enum.TextXAlignment.Left

button2.Name = "Button"
button2.Parent = prefabs
button2.BackgroundColor3 = Color3.new(0.160784, 0.290196, 0.478431)
button2.BackgroundTransparency = 1
button2.BorderSizePixel = 0
button2.Size = UDim2.new(0, 91, 0, 20)
button2.ZIndex = 2
button2.Font = Enum.Font.GothamSemibold
button2.TextColor3 = Color3.new(1, 1, 1)
button2.TextSize = 14

textButtonRoundify4px_5.Name = "TextButton_Roundify_4px"
textButtonRoundify4px_5.Parent = button2
textButtonRoundify4px_5.BackgroundColor3 = Color3.new(1, 1, 1)
textButtonRoundify4px_5.BackgroundTransparency = 1
textButtonRoundify4px_5.Size = UDim2.new(1, 0, 1, 0)
textButtonRoundify4px_5.Image = "rbxassetid://2851929490"
textButtonRoundify4px_5.ImageColor3 = Color3.new(0.160784, 0.290196, 0.478431)
textButtonRoundify4px_5.ScaleType = Enum.ScaleType.Slice
textButtonRoundify4px_5.SliceCenter = Rect.new(4, 4, 4, 4)

dropdownButton.Name = "DropdownButton"
dropdownButton.Parent = prefabs
dropdownButton.BackgroundColor3 = Color3.new(0.129412, 0.133333, 0.141176)
dropdownButton.BorderSizePixel = 0
dropdownButton.Size = UDim2.new(1, 0, 0, 20)
dropdownButton.ZIndex = 3
dropdownButton.Font = Enum.Font.GothamBold
dropdownButton.Text = "      Button"
dropdownButton.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
dropdownButton.TextSize = 14
dropdownButton.TextXAlignment = Enum.TextXAlignment.Left

keybind.Name = "Keybind"
keybind.Parent = prefabs
keybind.BackgroundColor3 = Color3.new(1, 1, 1)
keybind.BackgroundTransparency = 1
keybind.Size = UDim2.new(0, 200, 0, 20)
keybind.Image = "rbxassetid://2851929490"
keybind.ImageColor3 = Color3.new(0.203922, 0.207843, 0.219608)
keybind.ScaleType = Enum.ScaleType.Slice
keybind.SliceCenter = Rect.new(4, 4, 4, 4)

title4Label.Name = "Title"
title4Label.Parent = keybind
title4Label.BackgroundColor3 = Color3.new(1, 1, 1)
title4Label.BackgroundTransparency = 1
title4Label.Size = UDim2.new(0, 0, 1, 0)
title4Label.Font = Enum.Font.GothamBold
title4Label.Text = "Keybind"
title4Label.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
title4Label.TextSize = 14
title4Label.TextXAlignment = Enum.TextXAlignment.Left

inputButton.Name = "Input"
inputButton.Parent = keybind
inputButton.BackgroundColor3 = Color3.new(1, 1, 1)
inputButton.BackgroundTransparency = 1
inputButton.BorderSizePixel = 0
inputButton.Position = UDim2.new(1, -85, 0, 2)
inputButton.Size = UDim2.new(0, 80, 1, -4)
inputButton.ZIndex = 2
inputButton.Font = Enum.Font.GothamSemibold
inputButton.Text = "RShift"
inputButton.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
inputButton.TextSize = 12
inputButton.TextWrapped = true

inputRoundify4px.Name = "Input_Roundify_4px"
inputRoundify4px.Parent = inputButton
inputRoundify4px.BackgroundColor3 = Color3.new(1, 1, 1)
inputRoundify4px.BackgroundTransparency = 1
inputRoundify4px.Size = UDim2.new(1, 0, 1, 0)
inputRoundify4px.Image = "rbxassetid://2851929490"
inputRoundify4px.ImageColor3 = Color3.new(0.290196, 0.294118, 0.313726)
inputRoundify4px.ScaleType = Enum.ScaleType.Slice
inputRoundify4px.SliceCenter = Rect.new(4, 4, 4, 4)

windowsFrame.Name = "Windows"
windowsFrame.Parent = imgui
windowsFrame.BackgroundColor3 = Color3.new(1, 1, 1)
windowsFrame.BackgroundTransparency = 1
windowsFrame.Position = UDim2.new(0, 20, 0, 20)
windowsFrame.Size = UDim2.new(1, 20, 1, -20)

--[[ Script ]]--
local root = imgui

local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RS = game:GetService("RunService")
local ps = game:GetService("Players")

local p = ps.LocalPlayer
local mouse = p:GetMouse()

local Prefabs = prefabs
local Windows = windowsFrame

local checks = {
	["binding"] = false,
}

UIS.InputBegan:Connect(function(input, gameProcessed)
	if input.KeyCode == ((typeof(ui_options.toggle_key) == "EnumItem") and ui_options.toggle_key or Enum.KeyCode.RightShift) then
		if root then
			if not checks.binding and root.Enabled ~= nil then
				root.Enabled = not root.Enabled
			end
		end
	end
end)

local function Resize(part, new, _delay)
	_delay = _delay or 0.5
	local tweenInfo = TweenInfo.new(_delay, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	local tween = TweenService:Create(part, tweenInfo, new)
	tween:Play()
end

local function rgbtohsv(r, g, b) -- idk who made this function, but thanks
	r, g, b = r / 255, g / 255, b / 255
	local max, min = math.max(r, g, b), math.min(r, g, b)
	local h, s, v
	v = max

	local d = max - min
	if max == 0 then
		s = 0
	else
		s = d / max
	end

	if max == min then
		h = 0
	else
		if max == r then
			h = (g - b) / d
			if g < b then
				h = h + 6
			end
		elseif max == g then
			h = (b - r) / d + 2
		elseif max == b then
			h = (r - g) / d + 4
		end
		h = h / 6
	end

	return h, s, v
end

local function hasprop(object, prop)
	local a, b = pcall(function()
		return object[tostring(prop)]
	end)
	if a then
		return b
	end
end

local function gNameLen(obj)
	return obj.TextBounds.X + 15
end

local function gMouse()
	return Vector2.new(UIS:GetMouseLocation().X + 1, UIS:GetMouseLocation().Y - 35)
end

local function ripple(button, x, y)
	spawn(function()
		button.ClipsDescendants = true

		local circle = prefabs:FindFirstChild("Circle"):Clone()

		circle.Parent = button
		circle.ZIndex = 1000

		local new_x = x - circle.AbsolutePosition.X
		local new_y = y - circle.AbsolutePosition.Y
		circle.Position = UDim2.new(0, new_x, 0, new_y)

		local size = 0
		if button.AbsoluteSize.X > button.AbsoluteSize.Y then
			size = button.AbsoluteSize.X * 1.5
		elseif button.AbsoluteSize.X < button.AbsoluteSize.Y then
			size = button.AbsoluteSize.Y * 1.5
		elseif button.AbsoluteSize.X == button.AbsoluteSize.Y then
			size = button.AbsoluteSize.X * 1.5
		end

		circle:TweenSizeAndPosition(UDim2.new(0, size, 0, size), UDim2.new(0.5, -size / 2, 0.5, -size / 2), "Out", "Quad", 0.5, false, nil)
		Resize(circle, {ImageTransparency = 1}, 0.5)

		wait(0.5)
		circle:Destroy()
	end)
end

local windows = 0
local library = {}

local function format_windows()
	local ull = prefabs:FindFirstChild("UIListLayout"):Clone()
	ull.Parent = windowsFrame
	local data = {}

	for i,v in pairs(windowsFrame:GetChildren()) do
		if not (v:IsA("UIListLayout")) then
			data[v] = v.AbsolutePosition
		end
	end

	ull:Destroy()

	for i,v in pairs(data) do
		i.Position = UDim2.new(0, v.X, 0, v.Y)
	end
end

function library:FormatWindows()
	format_windows()
end

function library:AddWindow(title, options)
	windows = windows + 1
	local dropdown_open = false
	title = tostring(title or "New Window")
	options = (typeof(options) == "table") and options or ui_options
	options.tween_time = 0.1

	local Window = prefabs:FindFirstChild("Window"):Clone()
	Window.Parent = windowsFrame
	Window:FindFirstChild("Title").Text = title
	Window.Size = UDim2.new(0, options.min_size.X, 0, options.min_size.Y)
	Window.ZIndex = Window.ZIndex + (windows * 10)

	do -- Altering Window Color
		local Title = Window:FindFirstChild("Title")
		local Bar = Window:FindFirstChild("Bar")
		local Base = Bar:FindFirstChild("Base")
		local Top = Bar:FindFirstChild("Top")
		local SplitFrame = Window:FindFirstChild("TabSelection"):FindFirstChild("Frame")
		local Toggle = Bar:FindFirstChild("Toggle")

		spawn(function()
			while true do
				Bar.BackgroundColor3 = options.main_color
				Base.BackgroundColor3 = options.main_color
				Base.ImageColor3 = options.main_color
				Top.ImageColor3 = options.main_color
				SplitFrame.BackgroundColor3 = options.main_color

				RS.Heartbeat:Wait()
			end
		end)

	end

	local Resizer = Window:WaitForChild("Resizer")

	local window_data = {}
	Window.Draggable = true

	do -- Resize Window
		local oldIcon = mouse.Icon
		local Entered = false
		Resizer.MouseEnter:Connect(function()
			Window.Draggable = false
			if options.can_resize then
				oldIcon = mouse.Icon
				-- mouse.Icon = "http://www.roblox.com/asset?id=4745131330"
			end
			Entered = true
		end)

		Resizer.MouseLeave:Connect(function()
			Entered = false
			if options.can_resize then
				mouse.Icon = oldIcon
			end
			Window.Draggable = true
		end)

		local Held = false
		UIS.InputBegan:Connect(function(inputObject)
			if inputObject.UserInputType == Enum.UserInputType.MouseButton1 then
				Held = true

				spawn(function() -- Loop check
					if Entered and Resizer.Active and options.can_resize then
						while Held and Resizer.Active do

							local mouse_location = gMouse()
							local x = mouse_location.X - Window.AbsolutePosition.X
							local y = mouse_location.Y - Window.AbsolutePosition.Y

							--
							if x >= options.min_size.X and y >= options.min_size.Y then
								Resize(Window, {Size = UDim2.new(0, x, 0, y)}, options.tween_time)
							elseif x >= options.min_size.X then
								Resize(Window, {Size = UDim2.new(0, x, 0, options.min_size.Y)}, options.tween_time)
							elseif y >= options.min_size.Y then
								Resize(Window, {Size = UDim2.new(0, options.min_size.X, 0, y)}, options.tween_time)
							else
								Resize(Window, {Size = UDim2.new(0, options.min_size.X, 0, options.min_size.Y)}, options.tween_time)
							end

							RS.Heartbeat:Wait()
						end
					end
				end)
			end
		end)
		UIS.InputEnded:Connect(function(inputObject)
			if inputObject.UserInputType == Enum.UserInputType.MouseButton1 then
				Held = false
			end
		end)
	end

	do -- [Open / Close] Window
		local open_close = Window:FindFirstChild("Bar"):FindFirstChild("Toggle")
		local open = true
		local canopen = true

		local oldwindowdata = {}
		local oldy = Window.AbsoluteSize.Y
		open_close.MouseButton1Click:Connect(function()
			if canopen then
				canopen = false

				if open then
					-- Close

					oldwindowdata = {}
					for i,v in pairs(Window:FindFirstChild("Tabs"):GetChildren()) do
						oldwindowdata[v] = v.Visible
						v.Visible = false
					end

					Resizer.Active = false

					oldy = Window.AbsoluteSize.Y
					Resize(open_close, {Rotation = 0}, options.tween_time)
					Resize(Window, {Size = UDim2.new(0, Window.AbsoluteSize.X, 0, 26)}, options.tween_time)
					open_close.Parent:FindFirstChild("Base").Transparency = 1

				else
					-- Open

					for i,v in pairs(oldwindowdata) do
						i.Visible = v
					end

					Resizer.Active = true

					Resize(open_close, {Rotation = 90}, options.tween_time)
					Resize(Window, {Size = UDim2.new(0, Window.AbsoluteSize.X, 0, oldy)}, options.tween_time)
					open_close.Parent:FindFirstChild("Base").Transparency = 0

				end

				open = not open
				wait(options.tween_time)
				canopen = true

			end
		end)
	end

	do -- UI Elements
		local tabs = Window:FindFirstChild("Tabs")
		local tab_selection = Window:FindFirstChild("TabSelection")
		local tab_buttons = tab_selection:FindFirstChild("TabButtons")

		do -- Add Tab
			function window_data:AddTab(tab_name)
				local tab_data = {}
				tab_name = tostring(tab_name or "New Tab")
				tab_selection.Visible = true

				local new_button = prefabs:FindFirstChild("TabButton"):Clone()
				new_button.Parent = tab_buttons
				new_button.Text = tab_name
				new_button.Size = UDim2.new(0, gNameLen(new_button), 0, 20)
				new_button.ZIndex = new_button.ZIndex + (windows * 10)
				new_button:GetChildren()[1].ZIndex = new_button:GetChildren()[1].ZIndex + (windows * 10)

				local new_tab = prefabs:FindFirstChild("Tab"):Clone()
				new_tab.Parent = tabs
				new_tab.ZIndex = new_tab.ZIndex + (windows * 10)

				local function show()
					if dropdown_open then return end
					for i, v in pairs(tab_buttons:GetChildren()) do
						if not (v:IsA("UIListLayout")) then
							v:GetChildren()[1].ImageColor3 = Color3.fromRGB(52, 53, 56)
							Resize(v, {Size = UDim2.new(0, v.AbsoluteSize.X, 0, 20)}, options.tween_time)
						end
					end
					for i, v in pairs(tabs:GetChildren()) do
						v.Visible = false
					end

					Resize(new_button, {Size = UDim2.new(0, new_button.AbsoluteSize.X, 0, 25)}, options.tween_time)
					new_button:GetChildren()[1].ImageColor3 = Color3.fromRGB(73, 75, 79)
					new_tab.Visible = true
				end

				new_button.MouseButton1Click:Connect(function()
					show()
				end)

				function tab_data:Show()
					show()
				end

				do -- Tab Elements

					function tab_data:AddLabel(label_text) -- [Label]
						label_text = tostring(label_text or "New Label")

						local label = prefabs:FindFirstChild("Label"):Clone()

						label.Parent = new_tab
						label.Text = label_text
						label.Size = UDim2.new(0, gNameLen(label), 0, 20)
						label.ZIndex = label.ZIndex + (windows * 10)

						return label
					end

					function tab_data:AddButton(button_text, callback) -- [Button]
						button_text = tostring(button_text or "New Button")
						callback = typeof(callback) == "function" and callback or function()end

						local button = prefabs:FindFirstChild("Button"):Clone()

						button.Parent = new_tab
						button.Text = button_text
						button.Size = UDim2.new(0, gNameLen(button), 0, 20)
						button.ZIndex = button.ZIndex + (windows * 10)
						button:GetChildren()[1].ZIndex = button:GetChildren()[1].ZIndex + (windows * 10)

						spawn(function()
							while true do
								if button and button:GetChildren()[1] then
									button:GetChildren()[1].ImageColor3 = options.main_color
								end
								RS.Heartbeat:Wait()
							end
						end)

						button.MouseButton1Click:Connect(function()
							ripple(button, mouse.X, mouse.Y)
							pcall(callback)
						end)

						return button
					end

					function tab_data:AddSwitch(switch_text, callback) -- [Switch]
						local switch_data = {}

						switch_text = tostring(switch_text or "New Switch")
						callback = typeof(callback) == "function" and callback or function()end

						local switch = prefabs:FindFirstChild("Switch"):Clone()

						switch.Parent = new_tab
						switch:FindFirstChild("Title").Text = switch_text

						switch:FindFirstChild("Title").ZIndex = switch:FindFirstChild("Title").ZIndex + (windows * 10)
						switch.ZIndex = switch.ZIndex + (windows * 10)
						switch:GetChildren()[1].ZIndex = switch:GetChildren()[1].ZIndex + (windows * 10)

						spawn(function()
							while true do
								if switch and switch:GetChildren()[1] then
									switch:GetChildren()[1].ImageColor3 = options.main_color
								end
								RS.Heartbeat:Wait()
							end
						end)

						local toggled = false
						switch.MouseButton1Click:Connect(function()
							toggled = not toggled
							switch.Text = toggled and utf8.char(10003) or ""
							pcall(callback, toggled)
						end)

						function switch_data:Set(bool)
							toggled = (typeof(bool) == "boolean") and bool or false
							switch.Text = toggled and utf8.char(10003) or ""
							pcall(callback,toggled)
						end

						return switch_data, switch
					end

					function tab_data:AddTextBox(textbox_text, callback, textbox_options)
						textbox_text = tostring(textbox_text or "New TextBox")
						callback = typeof(callback) == "function" and callback or function()end
						textbox_options = typeof(textbox_options) == "table" and textbox_options or {["clear"] = true}
						textbox_options = {
							["clear"] = ((textbox_options.clear) == true)
						}

						local textbox = prefabs:FindFirstChild("TextBox"):Clone()

						textbox.Parent = new_tab
						textbox.PlaceholderText = textbox_text
						textbox.ZIndex = textbox.ZIndex + (windows * 10)
						textbox:GetChildren()[1].ZIndex = textbox:GetChildren()[1].ZIndex + (windows * 10)

						textbox.FocusLost:Connect(function(ep)
							if ep then
								if #textbox.Text > 0 then
									pcall(callback, textbox.Text)
									if textbox_options.clear then
										textbox.Text = ""
									end
								end
							end
						end)

						return textbox
					end

					function tab_data:AddSlider(slider_text, callback, slider_options)
						local slider_data = {}

						slider_text = tostring(slider_text or "New Slider")
						callback = typeof(callback) == "function" and callback or function()end
						slider_options = typeof(slider_options) == "table" and slider_options or {}
						slider_options = {
							["min"] = slider_options.min or 0,
							["max"] = slider_options.max or 100,
							["readonly"] = slider_options.readonly or false,
						}

						local slider = prefabs:FindFirstChild("Slider"):Clone()

						slider.Parent = new_tab
						slider.ZIndex = slider.ZIndex + (windows * 10)

						local title = slider:FindFirstChild("Title")
						local indicator = slider:FindFirstChild("Indicator")
						local value = slider:FindFirstChild("Value")
						title.ZIndex = title.ZIndex + (windows * 10)
						indicator.ZIndex = indicator.ZIndex + (windows * 10)
						value.ZIndex = value.ZIndex + (windows * 10)

						title.Text = slider_text

						do -- Slider Math
							local Entered = false
							slider.MouseEnter:Connect(function()
								Entered = true
								Window.Draggable = false
							end)
							slider.MouseLeave:Connect(function()
								Entered = false
								Window.Draggable = true
							end)

							local Held = false
							UIS.InputBegan:Connect(function(inputObject)
								if inputObject.UserInputType == Enum.UserInputType.MouseButton1 then
									Held = true

									spawn(function() -- Loop check
										if Entered and not slider_options.readonly then
											while Held and (not dropdown_open) do
												local mouse_location = gMouse()
												local x = (slider.AbsoluteSize.X - (slider.AbsoluteSize.X - ((mouse_location.X - slider.AbsolutePosition.X)) + 1)) / slider.AbsoluteSize.X

												local min = 0
												local max = 1

												local size = min
												if x >= min and x <= max then
													size = x
												elseif x < min then
													size = min
												elseif x > max then
													size = max
												end

												Resize(indicator, {Size = UDim2.new(size or min, 0, 0, 20)}, options.tween_time)
												local p = math.floor((size or min) * 100)

												local maxv = slider_options.max
												local minv = slider_options.min
												local diff = maxv - minv

												local sel_value = math.floor(((diff / 100) * p) + minv)

												value.Text = tostring(sel_value)
												pcall(callback, sel_value)

												RS.Heartbeat:Wait()
											end
										end
									end)
								end
							end)
							UIS.InputEnded:Connect(function(inputObject)
								if inputObject.UserInputType == Enum.UserInputType.MouseButton1 then
									Held = false
								end
							end)

							function slider_data:Set(new_value)
								new_value = tonumber(new_value) or 0
								new_value = (((new_value >= 0 and new_value <= 100) and new_value) / 100)

								Resize(indicator, {Size = UDim2.new(new_value or 0, 0, 0, 20)}, options.tween_time)
								local p = math.floor((new_value or 0) * 100)

								local maxv = slider_options.max
								local minv = slider_options.min
								local diff = maxv - minv

								local sel_value = math.floor(((diff / 100) * p) + minv)

								value.Text = tostring(sel_value)
								pcall(callback, sel_value)
							end

							slider_data:Set(slider_options["min"])
						end

						return slider_data, slider
					end

					function tab_data:AddKeybind(keybind_name, callback, keybind_options)
						local keybind_data = {}

						keybind_name = tostring(keybind_name or "New Keybind")
						callback = typeof(callback) == "function" and callback or function()end
						keybind_options = typeof(keybind_options) == "table" and keybind_options or {}
						keybind_options = {
							["standard"] = keybind_options.standard or Enum.KeyCode.RightShift,
						}

						local keybind = prefabs:FindFirstChild("Keybind"):Clone()
						local input = keybind:FindFirstChild("Input")
						local title = keybind:FindFirstChild("Title")
						keybind.ZIndex = keybind.ZIndex + (windows * 10)
						input.ZIndex = input.ZIndex + (windows * 10)
						input:GetChildren()[1].ZIndex = input:GetChildren()[1].ZIndex + (windows * 10)
						title.ZIndex = title.ZIndex + (windows * 10)

						keybind.Parent = new_tab
						title.Text = "  " .. keybind_name
						keybind.Size = UDim2.new(0, gNameLen(title) + 80, 0, 20)

						local shortkeys = { -- thanks to stroketon for helping me out with this
							RightControl = 'RightCtrl',
							LeftControl = 'LeftCtrl',
							LeftShift = 'LShift',
							RightShift = 'RShift',
							MouseButton1 = "Mouse1",
							MouseButton2 = "Mouse2"
						}

						local keybind = keybind_options.standard

						function keybind_data:SetKeybind(Keybind)
							local key = shortkeys[Keybind.Name] or Keybind.Name
							input.Text = key
							keybind = Keybind
						end

						UIS.InputBegan:Connect(function(a, b)
							if checks.binding then
								spawn(function()
									wait()
									checks.binding = false
								end)
								return
							end
							if a.KeyCode == keybind and not b then
								pcall(callback, keybind)
							end
						end)

						keybind_data:SetKeybind(keybind_options.standard)

						input.MouseButton1Click:Connect(function()
							if checks.binding then return end
							input.Text = "..."
							checks.binding = true
							local a, b = UIS.InputBegan:Wait()
							keybind_data:SetKeybind(a.KeyCode)
						end)

						return keybind_data, keybind
					end

					function tab_data:AddDropdown(dropdown_name, callback)
						local dropdown_data = {}
						dropdown_name = tostring(dropdown_name or "New Dropdown")
						callback = typeof(callback) == "function" and callback or function()end

						local dropdown = prefabs:FindFirstChild("Dropdown"):Clone()
						local box = dropdown:FindFirstChild("Box")
						local objects = box:FindFirstChild("Objects")
						local indicator = dropdown:FindFirstChild("Indicator")
						dropdown.ZIndex = dropdown.ZIndex + (windows * 10)
						box.ZIndex = box.ZIndex + (windows * 10)
						objects.ZIndex = objects.ZIndex + (windows * 10)
						indicator.ZIndex = indicator.ZIndex + (windows * 10)
						dropdown:GetChildren()[3].ZIndex = dropdown:GetChildren()[3].ZIndex + (windows * 10)

						dropdown.Parent = new_tab
						dropdown.Text = "      " .. dropdown_name
						box.Size = UDim2.new(1, 0, 0, 0)

						local open = false
						dropdown.MouseButton1Click:Connect(function()
							open = not open

							local len = (#objects:GetChildren() - 1) * 20
							if #objects:GetChildren() - 1 >= 10 then
								len = 10 * 20
								objects.CanvasSize = UDim2.new(0, 0, (#objects:GetChildren() - 1) * 0.1, 0)
							end

							if open then -- Open
								if dropdown_open then return end
								dropdown_open = true
								Resize(box, {Size = UDim2.new(1, 0, 0, len)}, options.tween_time)
								Resize(indicator, {Rotation = 90}, options.tween_time)
							else -- Close
								dropdown_open = false
								Resize(box, {Size = UDim2.new(1, 0, 0, 0)}, options.tween_time)
								Resize(indicator, {Rotation = -90}, options.tween_time)
							end

						end)

						function dropdown_data:Add(n)
							local object_data = {}
							n = tostring(n or "New Object")

local object = prefabs:FindFirstChild("DropdownButton"):Clone()

							object.Parent = objects
							object.Text = n
							object.ZIndex = object.ZIndex + (windows * 10)

							object.MouseEnter:Connect(function()
								object.BackgroundColor3 = options.main_color
							end)
							object.MouseLeave:Connect(function()
								object.BackgroundColor3 = Color3.fromRGB(33, 34, 36)
							end)

							if open then
								local len = (#objects:GetChildren() - 1) * 20
								if #objects:GetChildren() - 1 >= 10 then
									len = 10 * 20
									objects.CanvasSize = UDim2.new(0, 0, (#objects:GetChildren() - 1) * 0.1, 0)
								end
								Resize(box, {Size = UDim2.new(1, 0, 0, len)}, options.tween_time)
							end

							object.MouseButton1Click:Connect(function()
								if dropdown_open then
									dropdown.Text = "      [ " .. n .. " ]"
									dropdown_open = false
									open = false
									Resize(box, {Size = UDim2.new(1, 0, 0, 0)}, options.tween_time)
									Resize(indicator, {Rotation = -90}, options.tween_time)
									pcall(callback, n)
								end
							end)

							function object_data:Remove()
								object:Destroy()
							end

							return object, object_data
						end

						return dropdown_data, dropdown
					end

					function tab_data:AddColorPicker(callback)
						local color_picker_data = {}
						callback = typeof(callback) == "function" and callback or function()end

						local color_picker = prefabs:FindFirstChild("ColorPicker"):Clone()

						color_picker.Parent = new_tab
						color_picker.ZIndex = color_picker.ZIndex + (windows * 10)

						local palette = color_picker:FindFirstChild("Palette")
						local sample = color_picker:FindFirstChild("Sample")
						local saturation = color_picker:FindFirstChild("Saturation")
						palette.ZIndex = palette.ZIndex + (windows * 10)
						sample.ZIndex = sample.ZIndex + (windows * 10)
						saturation.ZIndex = saturation.ZIndex + (windows * 10)

						do -- Color Picker Math
							local h = 0
							local s = 1
							local v = 1

							local function update()
								local color = Color3.fromHSV(h, s, v)
								sample.ImageColor3 = color
								saturation.ImageColor3 = Color3.fromHSV(h, 1, 1)
								pcall(callback, color)
							end

							do
								local color = Color3.fromHSV(h, s, v)
								sample.ImageColor3 = color
								saturation.ImageColor3 = Color3.fromHSV(h, 1, 1)
							end

							local Entered1, Entered2 = false, false
							palette.MouseEnter:Connect(function()
								Window.Draggable = false
								Entered1 = true
							end)
							palette.MouseLeave:Connect(function()
								Window.Draggable = true
								Entered1 = false
							end)
							saturation.MouseEnter:Connect(function()
								Window.Draggable = false
								Entered2 = true
							end)
							saturation.MouseLeave:Connect(function()
								Window.Draggable = true
								Entered2 = false
							end)

							local palette_indicator = palette:FindFirstChild("Indicator")
							local saturation_indicator = saturation:FindFirstChild("Indicator")
							palette_indicator.ZIndex = palette_indicator.ZIndex + (windows * 10)
							saturation_indicator.ZIndex = saturation_indicator.ZIndex + (windows * 10)

							local Held = false
							UIS.InputBegan:Connect(function(inputObject)
								if inputObject.UserInputType == Enum.UserInputType.MouseButton1 then
									Held = true

									spawn(function() -- Loop check
										while Held and Entered1 and (not dropdown_open) do -- Palette
											local mouse_location = gMouse()

											local x = ((palette.AbsoluteSize.X - (mouse_location.X - palette.AbsolutePosition.X)) + 1)
											local y = ((palette.AbsoluteSize.Y - (mouse_location.Y - palette.AbsolutePosition.Y)) + 1.5)

											local color = Color3.fromHSV(x / 100, y / 100, 0)
											h = x / 100
											s = y / 100

											Resize(palette_indicator, {Position = UDim2.new(0, math.abs(x - 100) - (palette_indicator.AbsoluteSize.X / 2), 0, math.abs(y - 100) - (palette_indicator.AbsoluteSize.Y / 2))}, options.tween_time)

											update()
											RS.Heartbeat:Wait()
										end

										while Held and Entered2 and (not dropdown_open) do -- Saturation
											local mouse_location = gMouse()
											local y = ((palette.AbsoluteSize.Y - (mouse_location.Y - palette.AbsolutePosition.Y)) + 1.5)
											v = y / 100

											Resize(saturation_indicator, {Position = UDim2.new(0, 0, 0, math.abs(y - 100))}, options.tween_time)

											update()
											RS.Heartbeat:Wait()
										end
									end)
								end
							end)
							UIS.InputEnded:Connect(function(inputObject)
								if inputObject.UserInputType == Enum.UserInputType.MouseButton1 then
									Held = false
								end
							end)

							function color_picker_data:Set(color)
								color = typeof(color) == "Color3" and color or Color3.new(1, 1, 1)
								local h2, s2, v2 = rgbtohsv(color.r * 255, color.g * 255, color.b * 255)
								sample.ImageColor3 = color
								saturation.ImageColor3 = Color3.fromHSV(h2, 1, 1)
								pcall(callback, color)
							end
						end

						return color_picker_data, color_picker
					end

					function tab_data:AddConsole(console_options)
						local console_data = {}

						console_options = typeof(console_options) == "table" and console_options or {["readonly"] = true,["full"] = false,}
						console_options = {
							["y"] = tonumber(console_options.y) or 200,
							["source"] = console_options.source or "Logs",
							["readonly"] = ((console_options.readonly) == true),
							["full"] = ((console_options.full) == true),
						}

						local console = prefabs:FindFirstChild("Console"):Clone()

						console.Parent = new_tab
						console.ZIndex = console.ZIndex + (windows * 10)
						console.Size = UDim2.new(1, 0, console_options.full and 1 or 0, console_options.y)

						local sf = console:GetChildren()[1]
						local Source = sf:FindFirstChild("Source")
						local Lines = sf:FindFirstChild("Lines")
						Source.ZIndex = Source.ZIndex + (windows * 10)
						Lines.ZIndex = Lines.ZIndex + (windows * 10)

						Source.TextEditable = not console_options.readonly

						do
							for i,v in pairs(Source:GetChildren()) do
								v.ZIndex = v.ZIndex + (windows * 10) + 1
							end
						end
						Source.Comments.ZIndex = Source.Comments.ZIndex + 1

						do
							local lua_keywords = {"and", "break", "do", "else", "elseif", "end", "false", "for", "function", "goto", "if", "in", "local", "nil", "not", "or", "repeat", "return", "then", "true", "until", "while"}
							local global_env = {"getrawmetatable", "newcclosure", "islclosure", "setclipboard", "game", "workspace", "script", "math", "string", "table", "print", "wait", "BrickColor", "Color3", "next", "pairs", "ipairs", "select", "unpack", "Instance", "Vector2", "Vector3", "CFrame", "Ray", "UDim2", "Enum", "assert", "error", "warn", "tick", "loadstring", "_G", "shared", "getfenv", "setfenv", "newproxy", "setmetatable", "getmetatable", "os", "debug", "pcall", "ypcall", "xpcall", "rawequal", "rawset", "rawget", "tonumber", "tostring", "type", "typeof", "_VERSION", "coroutine", "delay", "require", "spawn", "LoadLibrary", "settings", "stats", "time", "UserSettings", "version", "Axes", "ColorSequence", "Faces", "ColorSequenceKeypoint", "NumberRange", "NumberSequence", "NumberSequenceKeypoint", "gcinfo", "elapsedTime", "collectgarbage", "PhysicalProperties", "Rect", "Region3", "Region3int16", "UDim", "Vector2int16", "Vector3int16", "load", "fire", "Fire"}

							local Highlight = function(string, keywords)
								local K = {}
								local S = string
								local Token =
									{
									["="] = true,
									["."] = true,
									[","] = true,
									["("] = true,
									[")"] = true,
									["["] = true,
									["]"] = true,
									["{"] = true,
									["}"] = true,
									[":"] = true,
									["*"] = true,
									["/"] = true,
									["+"] = true,
									["-"] = true,
									["%"] = true,
									[";"] = true,
									["~"] = true
								}
								for i, v in pairs(keywords) do
									K[v] = true
								end
								S = S:gsub(".", function(c)
									if Token[c] ~= nil then
										return "\32"
									else
										return c
									end
								end)
								S = S:gsub("%S+", function(c)
									if K[c] ~= nil then
										return c
									else
										return (" "):rep(#c)
									end
								end)

								return S
							end

							local hTokens = function(string)
								local Token =
									{
									["="] = true,
									["."] = true,
									[","] = true,
									["("] = true,
									[")"] = true,
									["["] = true,
									["]"] = true,
									["{"] = true,
									["}"] = true,
									[":"] = true,
									["*"] = true,
									["/"] = true,
									["+"] = true,
									["-"] = true,
									["%"] = true,
									[";"] = true,
									["~"] = true
								}
								local A = ""
								string:gsub(".", function(c)
									if Token[c] ~= nil then
										A = A .. c
									elseif c == "\n" then
										A = A .. "\n"
									elseif c == "\t" then
										A = A .. "\t"
									else
										A = A .. "\32"
									end
								end)

								return A
							end

							local strings = function(string)
								local highlight = ""
								local quote = false
								string:gsub(".", function(c)
									if quote == false and c == "\34" then
										quote = true
									elseif quote == true and c == "\34" then
										quote = false
									end
									if quote == false and c == "\34" then
										highlight = highlight .. "\34"
									elseif c == "\n" then
										highlight = highlight .. "\n"
									elseif c == "\t" then
										highlight = highlight .. "\t"
									elseif quote == true then
										highlight = highlight .. c
									elseif quote == false then
										highlight = highlight .. "\32"
									end
								end)

								return highlight
							end

							local info = function(string)
								local highlight = ""
								local quote = false
								string:gsub(".", function(c)
									if quote == false and c == "[" then
										quote = true
									elseif quote == true and c == "]" then
										quote = false
									end
									if quote == false and c == "]" then
										highlight = highlight .. "]"
									elseif c == "\n" then
										highlight = highlight .. "\n"
									elseif c == "\t" then
										highlight = highlight .. "\t"
									elseif quote == true then
										highlight = highlight .. c
									elseif quote == false then
										highlight = highlight .. "\32"
									end
								end)

								return highlight
							end

							local comments = function(string)
								local ret = ""
								string:gsub("[^\r\n]+", function(c)
									local comm = false
									local i = 0
									c:gsub(".", function(n)
										i = i + 1
										if c:sub(i, i + 1) == "--" then
											comm = true
										end
										if comm == true then
											ret = ret .. n
										else
											ret = ret .. "\32"
										end
									end)
									ret = ret
								end)

								return ret
							end

							local numbers = function(string)
								local A = ""
								string:gsub(".", function(c)
									if tonumber(c) ~= nil then
										A = A .. c
									elseif c == "\n" then
										A = A .. "\n"
									elseif c == "\t" then
										A = A .. "\t"
									else
										A = A .. "\32"
									end
								end)

								return A
							end

                            local function highlight_logs(s)
                                local result = s
                                for _, name in ipairs({"print","warn","error","console.log"}) do
                                    local pat = name:gsub("%.", "%%.")
                                    result = result:gsub(pat .. "%s*%b()", '<font color="rgb(130,255,170)">%0</font>')
                                end
                                return result
                            end

							local highlight_lua = function(type)
								if type == "Text" then
									Source.Text = Source.Text:gsub("\13", "")
									Source.Text = Source.Text:gsub("\t", "      ")
									local s = Source.Text

									Source.Keywords.Text = Highlight(s, lua_keywords)
									Source.Globals.Text = Highlight(s, global_env)
									Source.RemoteHighlight.Text = Highlight(s, {"FireServer", "fireServer", "InvokeServer", "invokeServer"})
									Source.Tokens.Text = hTokens(s)
									Source.Numbers.Text = numbers(s)
									Source.Strings.Text = strings(s)
									Source.Comments.Text = comments(s)

									local lin = 1
									s:gsub("\n", function()
										lin = lin + 1
									end)

									Lines.Text = ""
									for i = 1, lin do
										Lines.Text = Lines.Text .. i .. "\n"
									end

									sf.CanvasSize = UDim2.new(0, 0, lin * 0.153846154, 0)
								end

								local highlight_logs = function(type)
                                    if type == "Text" then
                                        Source.Text = Source.Text:gsub("\13", "")
                                        Source.Text = Source.Text:gsub("\t", "      ")
                                        local s = Source.Text
                                        Source.Keywords.Text     = Highlight(s, lua_keywords)
                                        Source.Globals.Text      = Highlight(s, global_env)
                                        Source.RemoteHighlight.Text = Highlight(s, {"FireServer", "fireServer", "InvokeServer", "invokeServer"})
                                        Source.Tokens.Text       = hTokens(s)
                                        Source.Numbers.Text      = numbers(s)
                                        Source.Strings.Text      = strings(s)
                                        Source.Comments.Text     = comments(s)
                                        Source.Logs.Text = highlight_logs(s)
                                        local lin = 1
                                        s:gsub("\n", function() lin = lin + 1 end)
                                        Lines.Text = ""
                                        for i = 1, lin do
                                            Lines.Text = Lines.Text .. i .. "\n"
                                        end

                                        sf.CanvasSize = UDim2.new(0, 0, lin * 0.153846154, 0)
                                    end
								end
								if type == "Text" then
									Source.Text = Source.Text:gsub("\13", "")
									Source.Text = Source.Text:gsub("\t", "      ")
									local s = Source.Text

									Source.Info.Text = info(s)

									local lin = 1
									s:gsub("\n", function()
										lin = lin + 1
									end)

									sf.CanvasSize = UDim2.new(0, 0, lin * 0.153846154, 0)
								end
							end

							if console_options.source == "Lua" then
								highlight_lua("Text")
								Source.Changed:Connect(highlight_lua)
							elseif console_options.source == "Logs" then
								Lines.Visible = false

								highlight_logs("Text")
								Source.Changed:Connect(highlight_logs)
							end

							function console_data:Set(code)
								Source.Text = tostring(code)
							end

							function console_data:Get()
								return Source.Text
							end

							function console_data:Log(msg)
								Source.Text = Source.Text .. "[*] " .. tostring(msg) .. "\n"
							end

						end

						return console_data, console
					end

					function tab_data:AddHorizontalAlignment()
						local ha_data = {}

						local ha = prefabs:FindFirstChild("HorizontalAlignment"):Clone()
						ha.Parent = new_tab

						function ha_data:AddButton(...)
							local data, object
							local ret = {tab_data:AddButton(...)}
							if typeof(ret[1]) == "table" then
								data = ret[1]
								object = ret[2]
								object.Parent = ha
								return data, object
							else
								object = ret[1]
								object.Parent = ha
								return object
							end
						end

						return ha_data, ha
					end

					function tab_data:AddFolder(folder_name) -- [Folder]
						local folder_data = {}

						folder_name = tostring(folder_name or "New Folder")

						local folder = prefabs:FindFirstChild("Folder"):Clone()
						local button = folder:FindFirstChild("Button")
						local objects = folder:FindFirstChild("Objects")
						local toggle = button:FindFirstChild("Toggle")
						folder.ZIndex = folder.ZIndex + (windows * 10)
						button.ZIndex = button.ZIndex + (windows * 10)
						objects.ZIndex = objects.ZIndex + (windows * 10)
						toggle.ZIndex = toggle.ZIndex + (windows * 10)
						button:GetChildren()[1].ZIndex = button:GetChildren()[1].ZIndex + (windows * 10)

						folder.Parent = new_tab
						button.Text = "      " .. folder_name

						spawn(function()
							while true do
								if button and button:GetChildren()[1] then
									button:GetChildren()[1].ImageColor3 = options.main_color
								end
								RS.Heartbeat:Wait()
							end
						end)

						local function gFolderLen()
							local n = 25
							for i,v in pairs(objects:GetChildren()) do
								if not (v:IsA("UIListLayout")) then
									n = n + v.AbsoluteSize.Y + 5
								end
							end
							return n
						end

						local open = false
						button.MouseButton1Click:Connect(function()
							if open then -- Close
								Resize(toggle, {Rotation = 0}, options.tween_time)
								objects.Visible = false
							else -- Open
								Resize(toggle, {Rotation = 90}, options.tween_time)
								objects.Visible = true
							end

							open = not open
						end)

						spawn(function()
							while true do
								Resize(folder, {Size = UDim2.new(1, 0, 0, (open and gFolderLen() or 20))}, options.tween_time)
								wait()
							end
						end)

						for i,v in pairs(tab_data) do
							folder_data[i] = function(...)
								local data, object
								local ret = {v(...)}
								if typeof(ret[1]) == "table" then
									data = ret[1]
									object = ret[2]
									object.Parent = objects
									return data, object
								else
									object = ret[1]
									object.Parent = objects
									return object
								end
							end
						end

						return folder_data, folder
					end

				end

				return tab_data, new_tab
			end
		end
	end

	do
		for i, v in pairs(Window:GetDescendants()) do
			if hasprop(v, "ZIndex") then
				v.ZIndex = v.ZIndex + (windows * 10)
			end
		end
	end

	return window_data, Window
end

return library

end)()
local Lucide = (function()
--!nolint
--!nocheck
--!optimize 2
--!native

--[[
    lucide-roblox - Library to Use the Lucide Icon Set (https://lucide.dev) in Roblox
    MIT License | Copyright (c) 2023 Latte Softworks <https://latte.to>

    Package Version: 0.1.3
    Lucide Version: 0.363.0
]]

local a local b,c,d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u={function()local b,c,d=a(1)local e return(function(...)export type
Asset={IconName:string,Id:number,Url:string,ImageRectSize:Vector2,ImageRectOffset:Vector2}local f,g,h=d(c.Icons),d(c.
VersionInfo),typeof or type local function i(j:string,k:{any},l:{[number]:{string}})for m,n in l do local o,p,q=n[1],n[2
],k[m]local r=h(q)if r~=p then error(j..': Argument '..m..' ('..o..'): expected type `'..p..'`, got `'..r..'`',3)end end
end local function j(k:string):string return string.match(string.lower(k),'^%s*(.*)%s*$')::string end local function k(l
:Instance,m:{[string]:any}):Instance if m then for n,o in m do if n~='Parent'then l[n]=o end end if m.Parent then l.
Parent=m.Parent end end return l end local l={PackageVersion=g.PackageVersion,LucideVersion=g.LucideVersion}do local m:{
string},n,o={},next(f)o=o or{}for p in o do table.insert(m,p)end table.sort(m)table.freeze(m)l.IconNames=m end function
l.GetAsset(m:string,n:number?):Asset local o=if n==nil then 256 else n i('Lucide.GetAsset',{m,o},{[1]={'iconName',
'string'},[2]={'iconSize','number'}})local p=j(m)if o<0 then o=-o end local q=if o<=48 then'48px'else'256px'local r=f[q]
if not r then error[[Lucide.GetAsset: Internal error: Failed to find icon index for specified size]]end local s=r[p]if
not s then error('Lucide.GetAsset: Failed to find icon by the name of "'..p..'" (@'..q..'), perhaps a spelling mistake?'
,2)end local t,u,v=s[1],s[2],s[3]if type(t)~='number'or type(u)~='table'or type(v)~='table'then error
[[Lucide.GetAsset: Internal error: Invalid auto-generated asset entry]]end local w,x,y='rbxassetid://'..t,Vector2 .new(u
[1],u[2]),Vector2 .new(v[1],v[2])local z:Asset={IconName=p,Id=t,Url=w,ImageRectSize=x,ImageRectOffset=y}return z end
function l.GetAllAssets(m:number?):{Asset}local n=if m==nil then 256 else m i('Lucide.GetAllAssets',{n},{[1]={
'inputSize','number'}})local o={}for p,q in l.IconNames do local r=l.GetAsset(q,n)if r then table.insert(o,r)end end
return o end function l.ImageLabel(m:string,n:number?,o:{[string]:any}?):ImageLabel local p,q=if n==nil then 256 else n,
if o==nil then{}else o i('Lucide.ImageLabel',{m,n,o},{[1]={'iconName','string'},[2]={'imageSize','number'},[3]={
'propertyOverrides','table'}})local r=l.GetAsset(m,p)local s=k(Instance.new'ImageLabel',{Name=r.IconName,Size=UDim2 .
fromOffset(p,p),BackgroundColor3=Color3 .new(0,0,0),BackgroundTransparency=1,BorderSizePixel=0,Image=r.Url,ImageRectSize
=r.ImageRectSize,ImageRectOffset=r.ImageRectOffset,ImageColor3=Color3 .new(1,1,1),ScaleType=Enum.ScaleType.Fit})k(s,q)
return s end table.freeze(l)return l end)()end,function()local b,c,d=a(2)local e return(function(...)return{['48px']={
rewind={16898613699,{48,48},{563,967}},fuel={16898613353,{48,48},{196,967}},['square-arrow-out-up-right']={16898613777,{
48,48},{967,514}},['table-cells-split']={16898613777,{48,48},{771,955}},gavel={16898613353,{48,48},{967,808}},['dna-off'
]={16898613044,{48,48},{453,967}},['refresh-ccw-dot']={16898613699,{48,48},{869,404}},bean={16898612629,{48,48},{967,906
}},['arrow-up-right-from-circle']={16898612629,{48,48},{563,967}},['table-columns-split']={16898613777,{48,48},{967,808}
},bolt={16898612819,{48,48},{306,820}},['square-asterisk']={16898613777,{48,48},{710,771}},feather={16898613353,{48,48},
{771,98}},['align-horizontal-distribute-center']={16898612629,{48,48},{771,355}},['align-center']={16898612629,{48,48},{
0,869}},['grip-vertical']={16898613509,{48,48},{0,869}},['person-standing']={16898613699,{48,48},{563,771}},[
'badge-swiss-franc']={16898612629,{48,48},{771,857}},['between-horizontal-end']={16898612819,{48,48},{771,306}},[
'rotate-cw']={16898613699,{48,48},{869,453}},framer={16898613353,{48,48},{661,967}},['bus-front']={16898612819,{48,48},{
869,612}},['shield-ellipsis']={16898613777,{48,48},{771,306}},['file-lock-2']={16898613353,{48,48},{257,918}},[
'between-vertical-end']={16898612819,{48,48},{257,820}},['globe-lock']={16898613509,{48,48},{820,514}},['toggle-left']={
16898613869,{48,48},{869,49}},['concierge-bell']={16898613044,{48,48},{869,147}},video={16898613869,{48,48},{355,967}},[
'arrow-left-square']={16898612629,{48,48},{196,820}},['file-down']={16898613353,{48,48},{98,820}},['picture-in-picture']
={16898613699,{48,48},{257,869}},['messages-square']={16898613613,{48,48},{306,869}},grab={16898613509,{48,48},{514,820}
},['phone-call']={16898613699,{48,48},{514,820}},['chevron-up-circle']={16898612819,{48,48},{820,808}},['server-crash']=
{16898613699,{48,48},{918,955}},['heading-3']={16898613509,{48,48},{869,306}},squircle={16898613777,{48,48},{820,759}},[
'wifi-off']={16898613869,{48,48},{918,759}},['sun-medium']={16898613777,{48,48},{661,967}},ungroup={16898613869,{48,48},
{257,967}},['cloud-download']={16898613044,{48,48},{612,820}},['sigma-square']={16898613777,{48,48},{869,514}},[
'folder-plus']={16898613353,{48,48},{661,918}},['hard-drive-download']={16898613509,{48,48},{918,0}},['scatter-chart']={
16898613699,{48,48},{196,967}},pointer={16898613699,{48,48},{661,771}},ligature={16898613509,{48,48},{612,967}},[
'chevrons-up-down']={16898612819,{48,48},{918,759}},['iteration-cw']={16898613509,{48,48},{869,147}},['rail-symbol']={
16898613699,{48,48},{967,514}},['square-stack']={16898613777,{48,48},{453,869}},parentheses={16898613613,{48,48},{869,
906}},['book-up-2']={16898612819,{48,48},{306,869}},flame={16898613353,{48,48},{967,306}},['chevrons-up']={16898612819,{
48,48},{869,808}},['chevron-right-square']={16898612819,{48,48},{918,710}},['square-mouse-pointer']={16898613777,{48,48}
,{869,661}},superscript={16898613777,{48,48},{918,759}},signal={16898613777,{48,48},{918,0}},['file-warning']={
16898613353,{48,48},{967,514}},hexagon={16898613509,{48,48},{967,0}},['navigation-2-off']={16898613613,{48,48},{918,612}
},unlock={16898613869,{48,48},{771,710}},['arrows-up-from-line']={16898612629,{48,48},{918,404}},['square-gantt-chart']=
{16898613777,{48,48},{453,820}},['square-chevron-left']={16898613777,{48,48},{967,49}},scaling={16898613699,{48,48},{967
,661}},['inspection-panel']={16898613509,{48,48},{563,918}},['arrow-left-from-line']={16898612629,{48,48},{869,147}},
ship={16898613777,{48,48},{771,98}},['ticket-percent']={16898613869,{48,48},{257,869}},['arrow-right-square']={
16898612629,{48,48},{869,404}},['calendar-clock']={16898612819,{48,48},{918,98}},x={16898613869,{48,48},{869,906}},
voicemail={16898613869,{48,48},{869,710}},presentation={16898613699,{48,48},{771,196}},['tree-palm']={16898613869,{48,48
},{820,612}},popsicle={16898613699,{48,48},{563,869}},['captions-off']={16898612819,{48,48},{661,869}},[
'align-vertical-justify-center']={16898612629,{48,48},{49,869}},theater={16898613869,{48,48},{98,771}},tent={16898613869
,{48,48},{49,771}},['repeat-1']={16898613699,{48,48},{918,612}},stethoscope={16898613777,{48,48},{147,967}},[
'screen-share-off']={16898613699,{48,48},{771,906}},['arrow-big-up']={16898612629,{48,48},{918,306}},['volume-x']={
16898613869,{48,48},{710,869}},['mouse-pointer-click']={16898613613,{48,48},{771,710}},['square-m']={16898613777,{48,48}
,{306,967}},['hard-drive']={16898613509,{48,48},{820,98}},['package-minus']={16898613613,{48,48},{771,808}},cloud={
16898613044,{48,48},{918,306}},['mouse-pointer-square-dashed']={16898613613,{48,48},{710,771}},['flip-horizontal']={
16898613353,{48,48},{306,967}},['alert-circle']={16898612629,{48,48},{869,0}},unplug={16898613869,{48,48},{710,771}},[
'badge-cent']={16898612629,{48,48},{612,967}},['check-square-2']={16898612819,{48,48},{820,759}},['monitor-check']={
16898613613,{48,48},{196,771}},trello={16898613869,{48,48},{612,820}},['paintbrush-2']={16898613613,{48,48},{967,404}},[
'bar-chart-horizontal']={16898612629,{48,48},{710,967}},['book-plus']={16898612819,{48,48},{771,404}},torus={16898613869
,{48,48},{147,771}},['panel-right-close']={16898613613,{48,48},{453,967}},['heart-handshake']={16898613509,{48,48},{869,
563}},trees={16898613869,{48,48},{661,771}},ham={16898613509,{48,48},{355,771}},text={16898613869,{48,48},{771,98}},[
'nut-off']={16898613613,{48,48},{98,967}},['bean-off']={16898612629,{48,48},{869,955}},rat={16898613699,{48,48},{869,612
}},['separator-horizontal']={16898613699,{48,48},{918,906}},['square-arrow-up-right']={16898613777,{48,48},{820,661}},[
'signal-zero']={16898613777,{48,48},{514,869}},citrus={16898613044,{48,48},{306,820}},['phone-missed']={16898613699,{48,
48},{771,98}},['user-round-check']={16898613869,{48,48},{869,404}},['battery-medium']={16898612629,{48,48},{869,906}},[
'square-minus']={16898613777,{48,48},{918,612}},hotel={16898613509,{48,48},{98,869}},['folder-output']={16898613353,{48,
48},{771,808}},['ice-cream']={16898613509,{48,48},{869,355}},menu={16898613613,{48,48},{49,820}},['arrow-up-left-square'
]={16898612629,{48,48},{710,820}},lightbulb={16898613509,{48,48},{918,196}},['badge-help']={16898612629,{48,48},{147,967
}},angry={16898612629,{48,48},{257,918}},outdent={16898613613,{48,48},{918,661}},['circle-dot-dashed']={16898613044,{48,
48},{771,514}},speech={16898613777,{48,48},{820,147}},['cake-slice']={16898612819,{48,48},{661,820}},['git-graph']={
16898613509,{48,48},{0,771}},armchair={16898612629,{48,48},{820,147}},['qr-code']={16898613699,{48,48},{967,257}},copy={
16898613044,{48,48},{918,612}},goal={16898613509,{48,48},{563,771}},['trending-down']={16898613869,{48,48},{563,869}},
haze={16898613509,{48,48},{98,820}},nfc={16898613613,{48,48},{612,918}},['receipt-russian-ruble']={16898613699,{48,48},{
514,967}},disc={16898613044,{48,48},{661,967}},['notebook-tabs']={16898613613,{48,48},{967,98}},['panels-left-bottom']={
16898613613,{48,48},{820,906}},videotape={16898613869,{48,48},{967,612}},['sun-moon']={16898613777,{48,48},{967,196}},
calendar={16898612819,{48,48},{355,918}},['minus-circle']={16898613613,{48,48},{869,98}},sunset={16898613777,{48,48},{
967,710}},['navigation-2']={16898613613,{48,48},{869,661}},['message-square-heart']={16898613613,{48,48},{771,147}},[
'rectangle-ellipsis']={16898613699,{48,48},{820,196}},['badge-plus']={16898612629,{48,48},{918,710}},['indian-rupee']={
16898613509,{48,48},{710,771}},['monitor-dot']={16898613613,{48,48},{147,820}},delete={16898613044,{48,48},{661,918}},[
'clipboard-pen-line']={16898613044,{48,48},{918,0}},['folder-search']={16898613353,{48,48},{918,196}},[
'utensils-crossed']={16898613869,{48,48},{918,147}},dices={16898613044,{48,48},{918,710}},reply={16898613699,{48,48},{
612,918}},['flask-round']={16898613353,{48,48},{404,869}},pause={16898613699,{48,48},{0,771}},shrub={16898613777,{48,48}
,{306,820}},flag={16898613353,{48,48},{98,918}},underline={16898613869,{48,48},{820,404}},[
'align-horizontal-distribute-end']={16898612629,{48,48},{355,771}},newspaper={16898613613,{48,48},{661,869}},table={
16898613777,{48,48},{820,955}},['move-vertical']={16898613613,{48,48},{820,453}},['file-pen-line']={16898613353,{48,48},
{612,820}},['badge-russian-ruble']={16898612629,{48,48},{820,808}},radius={16898613699,{48,48},{257,967}},['loader-2']={
16898613509,{48,48},{820,857}},pilcrow={16898613699,{48,48},{612,771}},['scan-face']={16898613699,{48,48},{820,808}},
spade={16898613777,{48,48},{514,918}},['book-user']={16898612819,{48,48},{918,514}},['flip-vertical']={16898613353,{48,
48},{918,612}},['square-arrow-down']={16898613777,{48,48},{453,771}},['circle-plus']={16898613044,{48,48},{869,0}},view=
{16898613869,{48,48},{918,661}},cctv={16898612819,{48,48},{355,967}},['more-horizontal']={16898613613,{48,48},{257,967}}
,['file-key-2']={16898613353,{48,48},{404,771}},['pause-octagon']={16898613699,{48,48},{771,0}},[
'circle-arrow-out-down-left']={16898612819,{48,48},{771,955}},volume={16898613869,{48,48},{661,918}},facebook={
16898613353,{48,48},{563,771}},['octagon-alert']={16898613613,{48,48},{918,404}},['panel-bottom-dashed']={16898613613,{
48,48},{918,710}},['book-a']={16898612819,{48,48},{820,563}},['align-end-vertical']={16898612629,{48,48},{820,306}},[
'user-x-2']={16898613869,{48,48},{771,759}},chrome={16898612819,{48,48},{820,857}},['receipt-japanese-yen']={16898613699
,{48,48},{612,869}},rabbit={16898613699,{48,48},{869,355}},['scissors-square']={16898613699,{48,48},{869,808}},[
'check-square']={16898612819,{48,48},{771,808}},['train-front-tunnel']={16898613869,{48,48},{771,404}},[
'panel-left-dashed']={16898613613,{48,48},{661,967}},fish={16898613353,{48,48},{869,147}},slack={16898613777,{48,48},{0,
918}},sliders={16898613777,{48,48},{404,771}},['message-circle-warning']={16898613613,{48,48},{771,612}},map={
16898613613,{48,48},{306,771}},route={16898613699,{48,48},{404,918}},['arrow-up-left']={16898612629,{48,48},{661,869}},
award={16898612629,{48,48},{918,661}},['message-square-plus']={16898613613,{48,48},{49,869}},['unfold-horizontal']={
16898613869,{48,48},{355,869}},['area-chart']={16898612629,{48,48},{869,98}},['music-4']={16898613613,{48,48},{306,967}}
,['shield-x']={16898613777,{48,48},{514,820}},['plane-landing']={16898613699,{48,48},{771,147}},['disc-3']={16898613044,
{48,48},{771,857}},['columns-4']={16898613044,{48,48},{710,771}},['archive-x']={16898612629,{48,48},{967,0}},[
'square-dashed-kanban']={16898613777,{48,48},{98,918}},['users-2']={16898613869,{48,48},{612,918}},['shield-off']={
16898613777,{48,48},{820,514}},compass={16898613044,{48,48},{514,967}},vegan={16898613869,{48,48},{967,355}},[
'message-circle-plus']={16898613613,{48,48},{257,869}},['stop-circle']={16898613777,{48,48},{453,918}},nut={16898613613,
{48,48},{967,355}},search={16898613699,{48,48},{918,857}},files={16898613353,{48,48},{771,710}},['send-to-back']={
16898613699,{48,48},{820,955}},['alarm-clock']={16898612629,{48,48},{257,820}},['shopping-basket']={16898613777,{48,48},
{0,869}},send={16898613699,{48,48},{967,857}},['chevron-left-square']={16898612819,{48,48},{453,918}},['terminal-square'
]={16898613869,{48,48},{0,820}},wifi={16898613869,{48,48},{869,808}},['skip-back']={16898613777,{48,48},{147,771}},[
'wrap-text']={16898613869,{48,48},{869,857}},['file-scan']={16898613353,{48,48},{820,147}},['message-square-dashed']={
16898613613,{48,48},{918,0}},trophy={16898613869,{48,48},{820,147}},umbrella={16898613869,{48,48},{869,355}},touchpad={
16898613869,{48,48},{49,869}},['clipboard-copy']={16898613044,{48,48},{820,563}},pentagon={16898613699,{48,48},{771,306}
},['arrow-up-from-line']={16898612629,{48,48},{820,710}},['circle-chevron-up']={16898613044,{48,48},{771,0}},worm={
16898613869,{48,48},{918,808}},['lamp-desk']={16898613509,{48,48},{355,918}},['circle-arrow-up']={16898612819,{48,48},{
967,857}},zap={16898613869,{48,48},{918,906}},boxes={16898612819,{48,48},{196,771}},['swiss-franc']={16898613777,{48,48}
,{820,857}},['move-left']={16898613613,{48,48},{98,918}},['chevron-up']={16898612819,{48,48},{710,918}},instagram={
16898613509,{48,48},{514,967}},['pen-tool']={16898613699,{48,48},{820,0}},['pencil-ruler']={16898613699,{48,48},{0,820}}
,['grid-2x2']={16898613509,{48,48},{771,98}},['arrow-big-down-dash']={16898612629,{48,48},{771,196}},['clipboard-edit']=
{16898613044,{48,48},{771,612}},mic={16898613613,{48,48},{820,612}},['file-minus-2']={16898613353,{48,48},{869,563}},
gitlab={16898613509,{48,48},{820,257}},['rotate-3d']={16898613699,{48,48},{147,918}},['spell-check']={16898613777,{48,48
},{196,771}},popcorn={16898613699,{48,48},{612,820}},blocks={16898612819,{48,48},{49,820}},['washing-machine']={
16898613869,{48,48},{918,710}},siren={16898613777,{48,48},{771,147}},['cloud-sun']={16898613044,{48,48},{0,967}},circle=
{16898613044,{48,48},{771,355}},['shield-alert']={16898613777,{48,48},{49,771}},rainbow={16898613699,{48,48},{918,563}},
['separator-vertical']={16898613699,{48,48},{869,955}},ampersands={16898612629,{48,48},{355,820}},['user-search']={
16898613869,{48,48},{918,612}},fence={16898613353,{48,48},{98,771}},['square-user-round']={16898613777,{48,48},{355,967}
},sunrise={16898613777,{48,48},{453,967}},strikethrough={16898613777,{48,48},{869,759}},['calendar-days']={16898612819,{
48,48},{869,147}},['dollar-sign']={16898613044,{48,48},{820,857}},['message-square-quote']={16898613613,{48,48},{0,918}}
,['list-minus']={16898613509,{48,48},{820,808}},['cloud-hail']={16898613044,{48,48},{967,0}},upload={16898613869,{48,48}
,{612,869}},['app-window-mac']={16898612629,{48,48},{661,771}},ellipsis={16898613353,{48,48},{771,49}},['copy-check']={
16898613044,{48,48},{453,820}},history={16898613509,{48,48},{869,98}},satellite={16898613699,{48,48},{147,967}},[
'bookmark-plus']={16898612819,{48,48},{612,820}},['folder-key']={16898613353,{48,48},{355,967}},['lamp-ceiling']={
16898613509,{48,48},{404,869}},['circle-power']={16898613044,{48,48},{820,49}},hourglass={16898613509,{48,48},{49,918}},
keyboard={16898613509,{48,48},{453,820}},triangle={16898613869,{48,48},{869,98}},['layers-2']={16898613509,{48,48},{196,
869}},['battery-full']={16898612629,{48,48},{967,808}},['user-minus']={16898613869,{48,48},{49,967}},['x-octagon']={
16898613869,{48,48},{967,808}},['folder-tree']={16898613353,{48,48},{967,404}},command={16898613044,{48,48},{563,918}},[
'badge-dollar-sign']={16898612629,{48,48},{918,196}},['align-start-vertical']={16898612629,{48,48},{820,98}},[
'chevrons-down']={16898612819,{48,48},{967,196}},['bluetooth-off']={16898612819,{48,48},{869,257}},cannabis={16898612819
,{48,48},{710,820}},book={16898612819,{48,48},{820,612}},hammer={16898613509,{48,48},{306,820}},['circle-minus']={
16898613044,{48,48},{771,306}},['audio-waveform']={16898612629,{48,48},{967,612}},['moon-star']={16898613613,{48,48},{
355,869}},['arrow-right']={16898612629,{48,48},{453,820}},sparkle={16898613777,{48,48},{967,0}},wand={16898613869,{48,48
},{404,967}},['calendar-minus-2']={16898612819,{48,48},{147,869}},['copy-minus']={16898613044,{48,48},{404,869}},[
'folder-input']={16898613353,{48,48},{453,869}},['book-image']={16898612819,{48,48},{771,147}},shirt={16898613777,{48,48
},{98,771}},['server-off']={16898613699,{48,48},{967,955}},['move-up']={16898613613,{48,48},{869,404}},['plug-2']={
16898613699,{48,48},{869,306}},radio={16898613699,{48,48},{306,918}},brackets={16898612819,{48,48},{98,869}},[
'calendar-heart']={16898612819,{48,48},{196,820}},['list-ordered']={16898613509,{48,48},{710,918}},['mic-off']={
16898613613,{48,48},{918,514}},['arrow-big-left']={16898612629,{48,48},{98,869}},['square-split-horizontal']={
16898613777,{48,48},{918,404}},['tree-deciduous']={16898613869,{48,48},{869,563}},['sun-snow']={16898613777,{48,48},{196
,967}},['user-2']={16898613869,{48,48},{514,967}},['help-circle']={16898613509,{48,48},{563,869}},['clock-2']={
16898613044,{48,48},{771,404}},['calendar-fold']={16898612819,{48,48},{820,196}},['fish-off']={16898613353,{48,48},{967,
49}},baby={16898612629,{48,48},{771,808}},leaf={16898613509,{48,48},{918,661}},['fold-vertical']={16898613353,{48,48},{
661,869}},hop={16898613509,{48,48},{196,771}},paperclip={16898613613,{48,48},{918,857}},cigarette={16898612819,{48,48},{
967,759}},minus={16898613613,{48,48},{771,196}},['smile-plus']={16898613777,{48,48},{918,514}},['chevron-right-circle']=
{16898612819,{48,48},{967,661}},['star-off']={16898613777,{48,48},{612,967}},['git-pull-request-closed']={16898613509,{
48,48},{771,514}},['badge-check']={16898612629,{48,48},{967,147}},['test-tube-2']={16898613869,{48,48},{771,306}},[
'kanban-square']={16898613509,{48,48},{98,918}},['plug-zap']={16898613699,{48,48},{771,404}},['heading-4']={16898613509,
{48,48},{820,355}},['git-pull-request-create']={16898613509,{48,48},{820,0}},['replace-all']={16898613699,{48,48},{771,
759}},['receipt-swiss-franc']={16898613699,{48,48},{967,49}},['square-dashed-bottom-code']={16898613777,{48,48},{196,820
}},['clock-7']={16898613044,{48,48},{918,514}},['scan-text']={16898613699,{48,48},{661,967}},['shower-head']={
16898613777,{48,48},{771,355}},['equal-not']={16898613353,{48,48},{49,771}},['move-down']={16898613613,{48,48},{196,820}
},['ticket-slash']={16898613869,{48,48},{820,563}},ruler={16898613699,{48,48},{710,869}},['circle-user-round']={
16898613044,{48,48},{0,869}},subscript={16898613777,{48,48},{820,808}},['alarm-minus']={16898612629,{48,48},{820,514}},[
'layout-grid']={16898613509,{48,48},{918,404}},cog={16898613044,{48,48},{918,563}},dog={16898613044,{48,48},{869,808}},
swords={16898613777,{48,48},{967,759}},['panel-right-dashed']={16898613613,{48,48},{967,710}},['ship-wheel']={
16898613777,{48,48},{820,49}},bot={16898612819,{48,48},{869,98}},['trash-2']={16898613869,{48,48},{257,918}},[
'chevron-down-square']={16898612819,{48,48},{918,196}},dot={16898613044,{48,48},{918,808}},['file-symlink']={16898613353
,{48,48},{967,257}},['clipboard-paste']={16898613044,{48,48},{514,869}},plug={16898613699,{48,48},{404,771}},[
'book-heart']={16898612819,{48,48},{820,98}},['circle-parking']={16898613044,{48,48},{820,514}},['volume-1']={
16898613869,{48,48},{820,759}},['circle-chevron-right']={16898612819,{48,48},{967,955}},speaker={16898613777,{48,48},{
869,98}},timer={16898613869,{48,48},{918,0}},forward={16898613353,{48,48},{771,857}},['file-up']={16898613353,{48,48},{
453,771}},['between-vertical-start']={16898612819,{48,48},{820,514}},database={16898613044,{48,48},{710,869}},[
'panel-right']={16898613613,{48,48},{820,857}},['log-out']={16898613509,{48,48},{820,955}},['git-branch-plus']={
16898613353,{48,48},{967,857}},['clipboard-minus']={16898613044,{48,48},{563,820}},['file-text']={16898613353,{48,48},{
869,355}},['arrow-right-circle']={16898612629,{48,48},{49,967}},['table-rows-split']={16898613777,{48,48},{869,906}},
watch={16898613869,{48,48},{869,759}},['cloud-upload']={16898613044,{48,48},{967,257}},banknote={16898612629,{48,48},{
453,967}},['folder-up']={16898613353,{48,48},{918,453}},['list-checks']={16898613509,{48,48},{404,967}},bug={16898612819
,{48,48},{257,967}},['circle-chevron-left']={16898612819,{48,48},{918,955}},['arrow-down']={16898612629,{48,48},{967,49}
},['arrow-up-down']={16898612629,{48,48},{918,612}},['file-audio']={16898613353,{48,48},{771,355}},['whole-word']={
16898613869,{48,48},{967,710}},monitor={16898613613,{48,48},{404,820}},['flag-off']={16898613353,{48,48},{820,196}},[
'align-right']={16898612629,{48,48},{918,0}},['circle-stop']={16898613044,{48,48},{49,820}},infinity={16898613509,{48,48
},{661,820}},['arrow-big-down']={16898612629,{48,48},{196,771}},['circle-parking-off']={16898613044,{48,48},{257,820}},[
'calendar-x-2']={16898612819,{48,48},{453,820}},['user-plus']={16898613869,{48,48},{918,355}},['move-diagonal-2']={
16898613613,{48,48},{967,49}},['gallery-horizontal-end']={16898613353,{48,48},{967,710}},['panel-top-dashed']={
16898613613,{48,48},{710,967}},['tram-front']={16898613869,{48,48},{306,869}},podcast={16898613699,{48,48},{820,612}},[
'image-minus']={16898613509,{48,48},{771,453}},['flip-vertical-2']={16898613353,{48,48},{967,563}},github={16898613509,{
48,48},{0,820}},pocket={16898613699,{48,48},{869,563}},printer={16898613699,{48,48},{196,771}},['megaphone-off']={
16898613613,{48,48},{514,820}},['file-bar-chart-2']={16898613353,{48,48},{869,514}},['arrow-big-right']={16898612629,{48
,48},{0,967}},replace={16898613699,{48,48},{710,820}},['toy-brick']={16898613869,{48,48},{918,257}},[
'square-chevron-down']={16898613777,{48,48},{514,967}},['dice-1']={16898613044,{48,48},{147,967}},['scan-search']={
16898613699,{48,48},{710,918}},['sticky-note']={16898613777,{48,48},{918,453}},['shield-check']={16898613777,{48,48},{
820,257}},['hand-metal']={16898613509,{48,48},{771,612}},['x-circle']={16898613869,{48,48},{771,955}},['spell-check-2']=
{16898613777,{48,48},{771,196}},['minus-square']={16898613613,{48,48},{820,147}},['box-select']={16898612819,{48,48},{
820,147}},sprout={16898613777,{48,48},{918,306}},waypoints={16898613869,{48,48},{771,857}},['ice-cream-cone']={
16898613509,{48,48},{918,306}},['text-quote']={16898613869,{48,48},{514,820}},wind={16898613869,{48,48},{820,857}},[
'layout-panel-left']={16898613509,{48,48},{453,869}},['circle-percent']={16898613044,{48,48},{563,771}},[
'circle-arrow-out-down-right']={16898612819,{48,48},{967,808}},['square-x']={16898613777,{48,48},{918,661}},italic={
16898613509,{48,48},{967,49}},['step-forward']={16898613777,{48,48},{196,918}},['a-arrow-down']={16898612629,{48,48},{
771,0}},container={16898613044,{48,48},{967,306}},sticker={16898613777,{48,48},{967,404}},['parking-circle-off']={
16898613613,{48,48},{820,955}},import={16898613509,{48,48},{967,514}},vault={16898613869,{48,48},{98,967}},[
'square-terminal']={16898613777,{48,48},{404,918}},['file-music']={16898613353,{48,48},{771,661}},beef={16898612819,{48,
48},{0,771}},['route-off']={16898613699,{48,48},{453,869}},['timer-reset']={16898613869,{48,48},{514,869}},[
'monitor-stop']={16898613613,{48,48},{820,404}},smile={16898613777,{48,48},{869,563}},['signpost-big']={16898613777,{48,
48},{869,49}},['folder-lock']={16898613353,{48,48},{967,612}},['square-percent']={16898613777,{48,48},{661,869}},[
'navigation-off']={16898613613,{48,48},{820,710}},['arrow-left']={16898612629,{48,48},{98,918}},['car-taxi-front']={
16898612819,{48,48},{967,98}},laugh={16898613509,{48,48},{869,196}},['x-square']={16898613869,{48,48},{918,857}},[
'step-back']={16898613777,{48,48},{918,196}},equal={16898613353,{48,48},{0,820}},megaphone={16898613613,{48,48},{869,0}}
,['calendar-x']={16898612819,{48,48},{404,869}},egg={16898613353,{48,48},{514,771}},['video-off']={16898613869,{48,48},{
404,918}},['japanese-yen']={16898613509,{48,48},{820,196}},library={16898613509,{48,48},{710,869}},['file-terminal']={
16898613353,{48,48},{918,306}},quote={16898613699,{48,48},{918,306}},accessibility={16898612629,{48,48},{257,771}},[
'square-library']={16898613777,{48,48},{355,918}},salad={16898613699,{48,48},{967,147}},['tally-2']={16898613869,{48,48}
,{771,0}},sheet={16898613777,{48,48},{820,0}},['circle-check-big']={16898612819,{48,48},{918,906}},['map-pinned']={
16898613613,{48,48},{771,306}},['corner-down-left']={16898613044,{48,48},{771,759}},dribbble={16898613044,{48,48},{918,
857}},['pilcrow-square']={16898613699,{48,48},{771,612}},['lamp-wall-up']={16898613509,{48,48},{918,612}},['book-dashed'
]={16898612819,{48,48},{514,869}},['unfold-vertical']={16898613869,{48,48},{306,918}},['tree-pine']={16898613869,{48,48}
,{771,661}},['receipt-indian-rupee']={16898613699,{48,48},{661,820}},['check-circle-2']={16898612819,{48,48},{918,661}},
['flask-conical']={16898613353,{48,48},{453,820}},['package-search']={16898613613,{48,48},{612,967}},columns={
16898613044,{48,48},{661,820}},['folder-sync']={16898613353,{48,48},{147,967}},fingerprint={16898613353,{48,48},{563,918
}},['arrow-up-narrow-wide']={16898612629,{48,48},{612,918}},frame={16898613353,{48,48},{710,918}},['clock-12']={
16898613044,{48,48},{820,355}},images={16898613509,{48,48},{257,967}},lollipop={16898613509,{48,48},{967,857}},[
'folder-root']={16898613353,{48,48},{612,967}},['arrow-left-circle']={16898612629,{48,48},{918,98}},['lamp-floor']={
16898613509,{48,48},{306,967}},image={16898613509,{48,48},{306,918}},['baggage-claim']={16898612629,{48,48},{967,196}},
bike={16898612819,{48,48},{771,563}},option={16898613613,{48,48},{355,967}},['scroll-text']={16898613699,{48,48},{967,
759}},['toggle-right']={16898613869,{48,48},{820,98}},['ferris-wheel']={16898613353,{48,48},{49,820}},['camera-off']={
16898612819,{48,48},{306,967}},['function-square']={16898613353,{48,48},{453,967}},group={16898613509,{48,48},{820,306}}
,codesandbox={16898613044,{48,48},{257,967}},['message-circle-question']={16898613613,{48,48},{869,514}},['tent-tree']={
16898613869,{48,48},{771,49}},['rectangle-horizontal']={16898613699,{48,48},{196,820}},subtitles={16898613777,{48,48},{
771,857}},mail={16898613613,{48,48},{820,0}},['brain-cog']={16898612819,{48,48},{0,967}},['hand-platter']={16898613509,{
48,48},{612,771}},club={16898613044,{48,48},{771,453}},twitch={16898613869,{48,48},{49,918}},pipette={16898613699,{48,48
},{869,49}},user={16898613869,{48,48},{661,869}},['align-vertical-space-around']={16898612629,{48,48},{869,306}},[
'test-tubes']={16898613869,{48,48},{820,514}},wheat={16898613869,{48,48},{453,967}},['axis-3d']={16898612629,{48,48},{
820,759}},folders={16898613353,{48,48},{967,661}},diff={16898613044,{48,48},{869,759}},puzzle={16898613699,{48,48},{49,
918}},['package-2']={16898613613,{48,48},{869,710}},indent={16898613509,{48,48},{771,710}},tangent={16898613869,{48,48},
{771,514}},['power-circle']={16898613699,{48,48},{967,0}},['badge-pound-sterling']={16898612629,{48,48},{869,759}},[
'mail-minus']={16898613509,{48,48},{967,955}},['circle-slash']={16898613044,{48,48},{98,771}},['app-window']={
16898612629,{48,48},{612,820}},['move-down-right']={16898613613,{48,48},{820,196}},['parking-square-off']={16898613613,{
48,48},{869,955}},['clipboard-pen']={16898613044,{48,48},{869,49}},['notepad-text']={16898613613,{48,48},{147,918}},[
'signal-low']={16898613777,{48,48},{612,771}},home={16898613509,{48,48},{820,147}},list={16898613509,{48,48},{869,808}},
plus={16898613699,{48,48},{257,918}},['square-arrow-right']={16898613777,{48,48},{918,563}},[
'scissors-square-dashed-bottom']={16898613699,{48,48},{918,759}},['remove-formatting']={16898613699,{48,48},{967,563}},[
'bookmark-check']={16898612819,{48,48},{771,661}},['send-horizontal']={16898613699,{48,48},{869,906}},[
'chevrons-left-right']={16898612819,{48,48},{196,967}},['folder-kanban']={16898613353,{48,48},{404,918}},['a-arrow-up']=
{16898612629,{48,48},{0,771}},['list-restart']={16898613509,{48,48},{967,196}},['cloud-moon']={16898613044,{48,48},{820,
147}},['book-audio']={16898612819,{48,48},{771,612}},['vibrate-off']={16898613869,{48,48},{869,453}},['mail-check']={
16898613509,{48,48},{918,955}},['panel-top-inactive']={16898613613,{48,48},{967,759}},['file-type-2']={16898613353,{48,
48},{820,404}},['file-code']={16898613353,{48,48},{869,49}},donut={16898613044,{48,48},{771,906}},['list-todo']={
16898613509,{48,48},{967,453}},dna={16898613044,{48,48},{967,710}},['monitor-down']={16898613613,{48,48},{98,869}},[
'cassette-tape']={16898612819,{48,48},{918,404}},['battery-low']={16898612629,{48,48},{918,857}},flashlight={16898613353
,{48,48},{869,404}},wine={16898613869,{48,48},{710,967}},signpost={16898613777,{48,48},{820,98}},['creative-commons']={
16898613044,{48,48},{147,918}},['globe-2']={16898613509,{48,48},{257,820}},landmark={16898613509,{48,48},{771,759}},[
'map-pin']={16898613613,{48,48},{820,257}},['clipboard-x']={16898613044,{48,48},{98,820}},loader={16898613509,{48,48},{
710,967}},bold={16898612819,{48,48},{355,771}},['dice-2']={16898613044,{48,48},{967,404}},['file-type']={16898613353,{48
,48},{771,453}},utensils={16898613869,{48,48},{869,196}},beer={16898612819,{48,48},{257,771}},['file-video-2']={
16898613353,{48,48},{404,820}},['chef-hat']={16898612819,{48,48},{661,918}},rocket={16898613699,{48,48},{918,147}},bird=
{16898612819,{48,48},{869,0}},['file-x']={16898613353,{48,48},{869,612}},['move-diagonal']={16898613613,{48,48},{918,98}
},['folder-minus']={16898613353,{48,48},{918,661}},['door-closed']={16898613044,{48,48},{710,967}},[
'bluetooth-connected']={16898612819,{48,48},{0,869}},['layout-template']={16898613509,{48,48},{355,967}},['air-vent']={
16898612629,{48,48},{820,0}},['rows-2']={16898613699,{48,48},{967,612}},['pen-square']={16898613699,{48,48},{514,771}},[
'panel-bottom-close']={16898613613,{48,48},{967,661}},['hand-heart']={16898613509,{48,48},{869,514}},['file-code-2']={
16898613353,{48,48},{918,0}},['arrow-down-wide-narrow']={16898612629,{48,48},{563,918}},['clock-10']={16898613044,{48,48
},{918,257}},drumstick={16898613044,{48,48},{869,955}},['disc-2']={16898613044,{48,48},{820,808}},['skip-forward']={
16898613777,{48,48},{98,820}},skull={16898613777,{48,48},{49,869}},['chevron-left']={16898612819,{48,48},{404,967}},[
'split-square-vertical']={16898613777,{48,48},{49,918}},snowflake={16898613777,{48,48},{771,661}},key={16898613509,{48,
48},{869,404}},['clock-11']={16898613044,{48,48},{869,306}},['sliders-horizontal']={16898613777,{48,48},{820,355}},[
'ticket-plus']={16898613869,{48,48},{869,514}},['square-dashed-bottom']={16898613777,{48,48},{147,869}},['mic-vocal']={
16898613613,{48,48},{869,563}},['activity-square']={16898612629,{48,48},{771,514}},['monitor-pause']={16898613613,{48,48
},{0,967}},['book-open-check']={16898612819,{48,48},{918,257}},projector={16898613699,{48,48},{147,820}},['lasso-select'
]={16898613509,{48,48},{967,98}},['folder-open-dot']={16898613353,{48,48},{869,710}},['align-justify']={16898612629,{48,
48},{563,820}},['log-in']={16898613509,{48,48},{869,906}},tag={16898613777,{48,48},{967,906}},bus={16898612819,{48,48},{
820,661}},['locate-fixed']={16898613509,{48,48},{967,759}},['bed-single']={16898612629,{48,48},{967,955}},['dice-4']={
16898613044,{48,48},{453,918}},['file-spreadsheet']={16898613353,{48,48},{49,918}},['sun-dim']={16898613777,{48,48},{710
,918}},['clipboard-list']={16898613044,{48,48},{612,771}},gamepad={16898613353,{48,48},{967,759}},['contact-round']={
16898613044,{48,48},{98,918}},['align-horizontal-space-around']={16898612629,{48,48},{771,612}},['music-2']={16898613613
,{48,48},{404,869}},['hard-hat']={16898613509,{48,48},{771,147}},['file-badge']={16898613353,{48,48},{257,869}},[
'battery-warning']={16898612629,{48,48},{820,955}},rows={16898613699,{48,48},{820,759}},['arrow-down-from-line']={
16898612629,{48,48},{404,820}},['rows-4']={16898613699,{48,48},{869,710}},biohazard={16898612819,{48,48},{514,820}},[
'book-up']={16898612819,{48,48},{257,918}},['heading-6']={16898613509,{48,48},{404,771}},['scale-3d']={16898613699,{48,
48},{453,918}},['chevron-down-circle']={16898612819,{48,48},{967,147}},['mail-x']={16898613613,{48,48},{514,771}},[
'square-dashed-mouse-pointer']={16898613777,{48,48},{49,967}},['user-cog']={16898613869,{48,48},{147,869}},[
'satellite-dish']={16898613699,{48,48},{196,918}},['alarm-clock-minus']={16898612629,{48,48},{820,257}},pizza={
16898613699,{48,48},{820,98}},['pc-case']={16898613699,{48,48},{257,771}},['move-down-left']={16898613613,{48,48},{869,
147}},school={16898613699,{48,48},{453,967}},orbit={16898613613,{48,48},{967,612}},['file-minus']={16898613353,{48,48},{
820,612}},['rotate-ccw']={16898613699,{48,48},{967,355}},['align-horizontal-justify-center']={16898612629,{48,48},{257,
869}},['phone-incoming']={16898613699,{48,48},{820,49}},antenna={16898612629,{48,48},{869,563}},['memory-stick']={
16898613613,{48,48},{771,98}},['scan-eye']={16898613699,{48,48},{869,759}},['align-center-vertical']={16898612629,{48,48
},{49,820}},['square-check']={16898613777,{48,48},{563,918}},['align-end-horizontal']={16898612629,{48,48},{869,257}},[
'message-square-off']={16898613613,{48,48},{98,820}},['folder-open']={16898613353,{48,48},{820,759}},['contact-2']={
16898613044,{48,48},{147,869}},['parking-circle']={16898613613,{48,48},{967,857}},['menu-square']={16898613613,{48,48},{
98,771}},['hand-coins']={16898613509,{48,48},{257,869}},['message-circle-code']={16898613613,{48,48},{869,257}},[
'arrow-up-wide-narrow']={16898612629,{48,48},{147,918}},['copy-x']={16898613044,{48,48},{967,563}},clock={16898613044,{
48,48},{771,661}},['file-pen']={16898613353,{48,48},{563,869}},['git-compare-arrows']={16898613353,{48,48},{918,955}},[
'square-arrow-down-right']={16898613777,{48,48},{771,453}},joystick={16898613509,{48,48},{196,820}},[
'align-vertical-space-between']={16898612629,{48,48},{820,355}},['file-pie-chart']={16898613353,{48,48},{514,918}},gem={
16898613353,{48,48},{918,857}},['calendar-plus']={16898612819,{48,48},{918,355}},['bell-electric']={16898612819,{48,48},
{514,771}},['arrow-down-z-a']={16898612629,{48,48},{514,967}},bath={16898612629,{48,48},{820,906}},anvil={16898612629,{
48,48},{820,612}},['unlink-2']={16898613869,{48,48},{918,563}},['archive-restore']={16898612629,{48,48},{514,918}},
archive={16898612629,{48,48},{918,49}},['folder-check']={16898613353,{48,48},{563,967}},['arrow-big-left-dash']={
16898612629,{48,48},{147,820}},['book-key']={16898612819,{48,48},{147,771}},ribbon={16898613699,{48,48},{967,98}},[
'package-open']={16898613613,{48,48},{710,869}},['arrow-down-0-1']={16898612629,{48,48},{869,355}},['library-big']={
16898613509,{48,48},{820,759}},['file-json']={16898613353,{48,48},{771,404}},['arrow-down-a-z']={16898612629,{48,48},{
771,453}},['arrow-down-left']={16898612629,{48,48},{257,967}},['square-scissors']={16898613777,{48,48},{147,918}},[
'move-up-left']={16898613613,{48,48},{967,306}},['arrow-down-up']={16898612629,{48,48},{612,869}},['folder-heart']={
16898613353,{48,48},{869,453}},['gauge-circle']={16898613353,{48,48},{820,906}},percent={16898613699,{48,48},{771,563}},
['arrow-up-1-0']={16898612629,{48,48},{355,918}},['arrow-up-a-z']={16898612629,{48,48},{306,967}},['circle-arrow-right']
={16898612819,{48,48},{820,955}},['panel-bottom-inactive']={16898613613,{48,48},{869,759}},['arrow-up']={16898612629,{48
,48},{967,355}},asterisk={16898612629,{48,48},{869,453}},['gallery-vertical']={16898613353,{48,48},{771,906}},[
'swatch-book']={16898613777,{48,48},{869,808}},['receipt-cent']={16898613699,{48,48},{771,710}},['audio-lines']={
16898612629,{48,48},{355,967}},['folder-archive']={16898613353,{48,48},{612,918}},['folder-symlink']={16898613353,{48,48
},{196,918}},['columns-3']={16898613044,{48,48},{771,710}},ban={16898612629,{48,48},{196,967}},['message-square-x']={
16898613613,{48,48},{404,771}},['paint-roller']={16898613613,{48,48},{147,967}},['folder-search-2']={16898613353,{48,48}
,{967,147}},fan={16898613353,{48,48},{869,0}},['badge-euro']={16898612629,{48,48},{196,918}},['badge-info']={16898612629
,{48,48},{918,453}},['building-2']={16898612819,{48,48},{967,514}},square={16898613777,{48,48},{869,710}},medal={
16898613613,{48,48},{563,771}},cake={16898612819,{48,48},{612,869}},['cloud-rain']={16898613044,{48,48},{147,820}},[
'maximize-2']={16898613613,{48,48},{820,514}},shell={16898613777,{48,48},{771,49}},wrench={16898613869,{48,48},{820,906}
},badge={16898612629,{48,48},{661,967}},codepen={16898613044,{48,48},{306,918}},['corner-right-down']={16898613044,{48,
48},{563,967}},['flag-triangle-right']={16898613353,{48,48},{147,869}},network={16898613613,{48,48},{710,820}},[
'bar-chart-3']={16898612629,{48,48},{918,759}},bell={16898612819,{48,48},{820,257}},['bar-chart']={16898612629,{48,48},{
967,759}},ratio={16898613699,{48,48},{820,661}},['square-chevron-up']={16898613777,{48,48},{869,147}},['brick-wall']={
16898612819,{48,48},{918,306}},['user-check']={16898613869,{48,48},{918,98}},proportions={16898613699,{48,48},{98,869}},
['alert-octagon']={16898612629,{48,48},{820,49}},plane={16898613699,{48,48},{98,820}},['webhook-off']={16898613869,{48,
48},{661,967}},['thermometer-sun']={16898613869,{48,48},{0,869}},['square-arrow-left']={16898613777,{48,48},{404,820}},[
'mouse-pointer']={16898613613,{48,48},{612,869}},heart={16898613509,{48,48},{661,771}},['test-tube-diagonal']={
16898613869,{48,48},{306,771}},['briefcase-medical']={16898612819,{48,48},{820,404}},['align-vertical-distribute-start']
={16898612629,{48,48},{98,820}},mailbox={16898613613,{48,48},{771,49}},['bell-off']={16898612819,{48,48},{771,49}},
binary={16898612819,{48,48},{563,771}},['book-open-text']={16898612819,{48,48},{869,306}},split={16898613777,{48,48},{0,
967}},twitter={16898613869,{48,48},{0,967}},calculator={16898612819,{48,48},{563,918}},forklift={16898613353,{48,48},{
869,759}},bluetooth={16898612819,{48,48},{771,355}},folder={16898613353,{48,48},{404,967}},['square-kanban']={
16898613777,{48,48},{404,869}},['message-square-diff']={16898613613,{48,48},{869,49}},['square-sigma']={16898613777,{48,
48},{98,967}},['alarm-plus']={16898612629,{48,48},{771,563}},star={16898613777,{48,48},{967,147}},['rotate-ccw-square']=
{16898613699,{48,48},{98,967}},castle={16898612819,{48,48},{453,869}},['book-down']={16898612819,{48,48},{918,0}},[
'file-volume-2']={16898613353,{48,48},{306,918}},['book-headphones']={16898612819,{48,48},{869,49}},power={16898613699,{
48,48},{820,147}},album={16898612629,{48,48},{514,820}},['book-marked']={16898612819,{48,48},{49,869}},['book-open']={
16898612819,{48,48},{820,355}},['file-box']={16898613353,{48,48},{771,612}},['book-text']={16898612819,{48,48},{404,771}
},telescope={16898613869,{48,48},{820,0}},['glass-water']={16898613509,{48,48},{771,306}},filter={16898613353,{48,48},{
612,869}},glasses={16898613509,{48,48},{306,771}},['piggy-bank']={16898613699,{48,48},{820,563}},['book-type']={
16898612819,{48,48},{355,820}},cuboid={16898613044,{48,48},{355,967}},['cloud-off']={16898613044,{48,48},{771,196}},[
'check-check']={16898612819,{48,48},{967,612}},activity={16898612629,{48,48},{514,771}},axe={16898612629,{48,48},{869,
710}},['plane-takeoff']={16898613699,{48,48},{147,771}},['book-x']={16898612819,{48,48},{869,563}},['cloud-rain-wind']={
16898613044,{48,48},{196,771}},bookmark={16898612819,{48,48},{514,918}},['zoom-in']={16898613869,{48,48},{869,955}},[
'square-pilcrow']={16898613777,{48,48},{563,967}},['file-axis-3d']={16898613353,{48,48},{355,771}},['receipt-euro']={
16898613699,{48,48},{710,771}},['brain-circuit']={16898612819,{48,48},{49,918}},['briefcase-business']={16898612819,{48,
48},{869,355}},['bug-play']={16898612819,{48,48},{306,918}},['tally-3']={16898613869,{48,48},{0,771}},['clipboard-type']
={16898613044,{48,48},{147,771}},brush={16898612819,{48,48},{404,820}},['tally-5']={16898613869,{48,48},{257,771}},[
'cable-car']={16898612819,{48,48},{771,710}},cable={16898612819,{48,48},{710,771}},['calendar-check']={16898612819,{48,
48},{967,49}},['user-square-2']={16898613869,{48,48},{869,661}},['calendar-minus']={16898612819,{48,48},{98,918}},[
'calendar-plus-2']={16898612819,{48,48},{967,306}},linkedin={16898613509,{48,48},{453,918}},['life-buoy']={16898613509,{
48,48},{661,918}},['calendar-search']={16898612819,{48,48},{820,453}},['circle-chevron-down']={16898612819,{48,48},{967,
906}},['volume-2']={16898613869,{48,48},{771,808}},['battery-charging']={16898612629,{48,48},{771,955}},['russian-ruble'
]={16898613699,{48,48},{661,918}},['square-arrow-up-left']={16898613777,{48,48},{869,612}},['earth-lock']={16898613353,{
48,48},{771,0}},footprints={16898613353,{48,48},{918,710}},hash={16898613509,{48,48},{147,771}},building={16898612819,{
48,48},{918,563}},ear={16898613044,{48,48},{967,955}},caravan={16898612819,{48,48},{869,196}},carrot={16898612819,{48,48
},{196,869}},cherry={16898612819,{48,48},{612,967}},['user-check-2']={16898613869,{48,48},{967,49}},['shield-plus']={
16898613777,{48,48},{771,563}},moon={16898613613,{48,48},{306,918}},['bell-minus']={16898612819,{48,48},{820,0}},[
'image-up']={16898613509,{48,48},{355,869}},['case-sensitive']={16898612819,{48,48},{98,967}},drum={16898613044,{48,48},
{918,906}},['arrow-up-z-a']={16898612629,{48,48},{98,967}},sun={16898613777,{48,48},{967,453}},['gantt-chart-square']={
16898613353,{48,48},{918,808}},['align-horizontal-justify-start']={16898612629,{48,48},{820,563}},['file-key']={
16898613353,{48,48},{355,820}},['monitor-smartphone']={16898613613,{48,48},{918,306}},['move-3d']={16898613613,{48,48},{
514,967}},['scissors-line-dashed']={16898613699,{48,48},{967,710}},['text-select']={16898613869,{48,48},{820,49}},[
'case-lower']={16898612819,{48,48},{147,918}},['plus-circle']={16898613699,{48,48},{355,820}},['ticket-check']={
16898613869,{48,48},{355,771}},pyramid={16898613699,{48,48},{0,967}},['chevron-last']={16898612819,{48,48},{967,404}},[
'user-cog-2']={16898613869,{48,48},{196,820}},['refresh-cw-off']={16898613699,{48,48},{453,820}},piano={16898613699,{48,
48},{771,355}},['picture-in-picture-2']={16898613699,{48,48},{306,820}},['user-round']={16898613869,{48,48},{967,563}},[
'flower-2']={16898613353,{48,48},{869,661}},['chevron-up-square']={16898612819,{48,48},{771,857}},['chevrons-left']={
16898612819,{48,48},{967,453}},['chevrons-right-left']={16898612819,{48,48},{453,967}},car={16898612819,{48,48},{918,147
}},['keyboard-music']={16898613509,{48,48},{820,453}},['star-half']={16898613777,{48,48},{661,918}},mouse={16898613613,{
48,48},{563,918}},lock={16898613509,{48,48},{918,857}},['pencil-line']={16898613699,{48,48},{49,771}},mails={16898613613
,{48,48},{49,771}},film={16898613353,{48,48},{710,771}},tablet={16898613777,{48,48},{918,906}},['circle-arrow-left']={
16898612819,{48,48},{820,906}},pi={16898613699,{48,48},{820,306}},trash={16898613869,{48,48},{918,514}},dock={
16898613044,{48,48},{918,759}},['hdmi-port']={16898613509,{48,48},{49,869}},['circle-arrow-out-up-left']={16898612819,{
48,48},{918,857}},['case-upper']={16898612819,{48,48},{967,355}},['circle-arrow-out-up-right']={16898612819,{48,48},{869
,906}},tags={16898613777,{48,48},{918,955}},croissant={16898613044,{48,48},{967,355}},['circle-check']={16898612819,{48,
48},{869,955}},bomb={16898612819,{48,48},{257,869}},diameter={16898613044,{48,48},{967,147}},['circle-dashed']={
16898613044,{48,48},{0,771}},['bar-chart-big']={16898612629,{48,48},{820,857}},['upload-cloud']={16898613869,{48,48},{
661,820}},['code-xml']={16898613044,{48,48},{404,820}},divide={16898613044,{48,48},{967,453}},grape={16898613509,{48,48}
,{820,49}},['play-square']={16898613699,{48,48},{0,918}},['party-popper']={16898613613,{48,48},{918,955}},[
'circle-ellipsis']={16898613044,{48,48},{820,0}},file={16898613353,{48,48},{820,661}},['user-circle-2']={16898613869,{48
,48},{869,147}},truck={16898613869,{48,48},{771,196}},['cloud-sun-rain']={16898613044,{48,48},{49,918}},[
'calendar-range']={16898612819,{48,48},{869,404}},contact={16898613044,{48,48},{49,967}},['zap-off']={16898613869,{48,48
},{967,857}},['square-check-big']={16898613777,{48,48},{612,869}},['circle-user']={16898613044,{48,48},{869,257}},[
'layout-panel-top']={16898613509,{48,48},{404,918}},['roller-coaster']={16898613699,{48,48},{196,869}},['laptop-minimal'
]={16898613509,{48,48},{612,918}},['table-properties']={16898613777,{48,48},{918,857}},['clipboard-check']={16898613044,
{48,48},{869,514}},layout={16898613509,{48,48},{967,612}},['indent-decrease']={16898613509,{48,48},{869,612}},cookie={
16898613044,{48,48},{869,404}},['message-square-more']={16898613613,{48,48},{147,771}},clipboard={16898613044,{48,48},{
49,869}},euro={16898613353,{48,48},{771,306}},sparkles={16898613777,{48,48},{918,49}},['heart-off']={16898613509,{48,48}
,{820,612}},vibrate={16898613869,{48,48},{453,869}},['clock-3']={16898613044,{48,48},{404,771}},['move-horizontal']={
16898613613,{48,48},{147,869}},['file-sliders']={16898613353,{48,48},{98,869}},frown={16898613353,{48,48},{967,196}},[
'move-up-right']={16898613613,{48,48},{918,355}},['cup-soda']={16898613044,{48,48},{967,612}},['stretch-vertical']={
16898613777,{48,48},{918,710}},['refresh-cw']={16898613699,{48,48},{404,869}},sword={16898613777,{48,48},{710,967}},[
'cloud-drizzle']={16898613044,{48,48},{563,869}},['laptop-2']={16898613509,{48,48},{661,869}},earth={16898613353,{48,48}
,{0,771}},slice={16898613777,{48,48},{869,306}},['land-plot']={16898613509,{48,48},{820,710}},milk={16898613613,{48,48},
{514,918}},['git-pull-request-draft']={16898613509,{48,48},{771,49}},crown={16898613044,{48,48},{404,918}},['wallet-2']=
{16898613869,{48,48},{967,147}},settings={16898613777,{48,48},{771,257}},['rotate-cw-square']={16898613699,{48,48},{918,
404}},atom={16898612629,{48,48},{404,918}},['package-x']={16898613613,{48,48},{967,147}},['bed-double']={16898612629,{48
,48},{918,955}},['ice-cream-bowl']={16898613509,{48,48},{967,257}},['circle-dot']={16898613044,{48,48},{514,771}},[
'grip-horizontal']={16898613509,{48,48},{49,820}},cloudy={16898613044,{48,48},{869,355}},['text-cursor-input']={
16898613869,{48,48},{771,563}},['folder-git-2']={16898613353,{48,48},{967,355}},['message-square-code']={16898613613,{48
,48},{514,869}},clover={16898613044,{48,48},{820,404}},['arrow-down-narrow-wide']={16898612629,{48,48},{967,514}},code={
16898613044,{48,48},{355,869}},['user-x']={16898613869,{48,48},{710,820}},coins={16898613044,{48,48},{869,612}},dumbbell
={16898613044,{48,48},{967,906}},weight={16898613869,{48,48},{196,967}},['alert-triangle']={16898612629,{48,48},{771,98}
},expand={16898613353,{48,48},{306,771}},scale={16898613699,{48,48},{404,967}},component={16898613044,{48,48},{967,49}},
['flashlight-off']={16898613353,{48,48},{918,355}},['panel-top-open']={16898613613,{48,48},{918,808}},computer={
16898613044,{48,48},{918,98}},construction={16898613044,{48,48},{196,820}},notebook={16898613613,{48,48},{869,196}},[
'power-square']={16898613699,{48,48},{869,98}},['copy-slash']={16898613044,{48,48},{306,967}},['square-menu']={
16898613777,{48,48},{967,563}},['circle-play']={16898613044,{48,48},{514,820}},wallet={16898613869,{48,48},{147,967}},
laptop={16898613509,{48,48},{563,967}},['scan-line']={16898613699,{48,48},{771,857}},['clock-4']={16898613044,{48,48},{
355,820}},['square-arrow-up']={16898613777,{48,48},{771,710}},copyright={16898613044,{48,48},{820,710}},['chevron-down']
={16898612819,{48,48},{196,918}},['unlock-keyhole']={16898613869,{48,48},{820,661}},['clock-1']={16898613044,{48,48},{0,
918}},['align-horizontal-distribute-start']={16898612629,{48,48},{306,820}},['arrow-down-to-line']={16898612629,{48,48},
{661,820}},['mouse-pointer-2']={16898613613,{48,48},{820,661}},['refresh-ccw']={16898613699,{48,48},{820,453}},[
'venetian-mask']={16898613869,{48,48},{918,404}},['calendar-check-2']={16898612819,{48,48},{514,967}},[
'arrow-down-square']={16898612629,{48,48},{771,710}},spline={16898613777,{48,48},{147,820}},banana={16898612629,{48,48},
{967,453}},['git-pull-request-create-arrow']={16898613509,{48,48},{514,771}},crosshair={16898613044,{48,48},{453,869}},[
'list-video']={16898613509,{48,48},{967,710}},['arrow-right-left']={16898612629,{48,48},{918,355}},['bar-chart-4']={
16898612629,{48,48},{869,808}},['dice-3']={16898613044,{48,48},{918,453}},['dice-5']={16898613044,{48,48},{404,967}},[
'dice-6']={16898613044,{48,48},{967,661}},['square-plus']={16898613777,{48,48},{918,147}},['timer-off']={16898613869,{48
,48},{563,820}},['arrow-big-right-dash']={16898612629,{48,48},{49,918}},['radio-receiver']={16898613699,{48,48},{404,820
}},shield={16898613777,{48,48},{869,0}},['square-equal']={16898613777,{48,48},{869,404}},backpack={16898612629,{48,48},{
710,869}},download={16898613044,{48,48},{820,906}},['drafting-compass']={16898613044,{48,48},{771,955}},youtube={
16898613869,{48,48},{820,955}},['file-plus-2']={16898613353,{48,48},{967,0}},['message-circle-more']={16898613613,{48,48
},{355,771}},['arrow-down-right']={16898612629,{48,48},{820,661}},['loader-circle']={16898613509,{48,48},{771,906}},
receipt={16898613699,{48,48},{869,147}},['egg-off']={16898613353,{48,48},{771,514}},bitcoin={16898612819,{48,48},{820,49
}},['eye-off']={16898613353,{48,48},{820,514}},factory={16898613353,{48,48},{514,820}},['fast-forward']={16898613353,{48
,48},{820,49}},['image-off']={16898613509,{48,48},{453,771}},['file-audio-2']={16898613353,{48,48},{820,306}},braces={
16898612819,{48,48},{147,820}},cone={16898613044,{48,48},{820,196}},['wand-sparkles']={16898613869,{48,48},{453,918}},[
'square-chevron-right']={16898613777,{48,48},{918,98}},navigation={16898613613,{48,48},{771,759}},['file-check']={
16898613353,{48,48},{563,820}},['file-cog']={16898613353,{48,48},{820,98}},['file-diff']={16898613353,{48,48},{771,147}}
,['file-digit']={16898613353,{48,48},{147,771}},['power-off']={16898613699,{48,48},{918,49}},[
'align-vertical-distribute-center']={16898612629,{48,48},{771,147}},['tally-1']={16898613777,{48,48},{967,955}},
ampersand={16898612629,{48,48},{404,771}},['line-chart']={16898613509,{48,48},{196,918}},['shopping-cart']={16898613777,
{48,48},{869,257}},['align-vertical-justify-end']={16898612629,{48,48},{0,918}},eraser={16898613353,{48,48},{820,257}},[
'alarm-smoke']={16898612629,{48,48},{563,771}},['file-line-chart']={16898613353,{48,48},{306,869}},['file-input']={
16898613353,{48,48},{869,306}},['clock-8']={16898613044,{48,48},{869,563}},['server-cog']={16898613699,{48,48},{967,906}
},['cloud-cog']={16898613044,{48,48},{661,771}},blend={16898612819,{48,48},{771,98}},['search-x']={16898613699,{48,48},{
967,808}},['radio-tower']={16898613699,{48,48},{355,869}},['list-tree']={16898613509,{48,48},{453,967}},droplet={
16898613044,{48,48},{820,955}},heater={16898613509,{48,48},{612,820}},eye={16898613353,{48,48},{771,563}},battery={
16898612629,{48,48},{967,857}},lamp={16898613509,{48,48},{869,661}},['link-2-off']={16898613509,{48,48},{147,967}},[
'panel-top']={16898613613,{48,48},{869,857}},['file-volume']={16898613353,{48,48},{257,967}},['file-x-2']={16898613353,{
48,48},{918,563}},['circle-equal']={16898613044,{48,48},{771,49}},['flag-triangle-left']={16898613353,{48,48},{196,820}}
,flower={16898613353,{48,48},{820,710}},['fold-horizontal']={16898613353,{48,48},{710,820}},['folder-closed']={
16898613353,{48,48},{918,147}},['folder-dot']={16898613353,{48,48},{196,869}},['arrow-up-right']={16898612629,{48,48},{
918,147}},router={16898613699,{48,48},{355,967}},['leafy-green']={16898613509,{48,48},{869,710}},['message-square-dot']=
{16898613613,{48,48},{820,98}},focus={16898613353,{48,48},{771,759}},copyleft={16898613044,{48,48},{869,661}},[
'folder-x']={16898613353,{48,48},{453,918}},['form-input']={16898613353,{48,48},{820,808}},['minimize-2']={16898613613,{
48,48},{967,0}},regex={16898613699,{48,48},{306,967}},['gallery-horizontal']={16898613353,{48,48},{918,759}},university=
{16898613869,{48,48},{967,514}},['gallery-vertical-end']={16898613353,{48,48},{820,857}},['file-image']={16898613353,{48
,48},{918,257}},['at-sign']={16898612629,{48,48},{453,869}},palette={16898613613,{48,48},{453,918}},['user-plus-2']={
16898613869,{48,48},{967,306}},['gallery-thumbnails']={16898613353,{48,48},{869,808}},['arrow-down-right-from-circle']={
16898612629,{48,48},{918,563}},cpu={16898613044,{48,48},{196,869}},['split-square-horizontal']={16898613777,{48,48},{98,
869}},['thumbs-down']={16898613869,{48,48},{820,306}},merge={16898613613,{48,48},{0,869}},ghost={16898613353,{48,48},{
869,906}},['git-compare']={16898613353,{48,48},{967,955}},['git-fork']={16898613509,{48,48},{771,0}},hospital={
16898613509,{48,48},{147,820}},['git-merge']={16898613509,{48,48},{771,257}},['folder-edit']={16898613353,{48,48},{98,
967}},['thumbs-up']={16898613869,{48,48},{771,355}},globe={16898613509,{48,48},{771,563}},palmtree={16898613613,{48,48},
{404,967}},['bug-off']={16898612819,{48,48},{355,869}},kanban={16898613509,{48,48},{49,967}},['thermometer-snowflake']={
16898613869,{48,48},{49,820}},apple={16898612629,{48,48},{563,869}},['wine-off']={16898613869,{48,48},{771,906}},[
'graduation-cap']={16898613509,{48,48},{869,0}},['hand-helping']={16898613509,{48,48},{820,563}},hand={16898613509,{48,
48},{563,820}},['square-bottom-dashed-scissors']={16898613777,{48,48},{661,820}},stamp={16898613777,{48,48},{710,869}},[
'candy-off']={16898612819,{48,48},{820,710}},['plug-zap-2']={16898613699,{48,48},{820,355}},['heading-2']={16898613509,{
48,48},{918,257}},['square-activity']={16898613777,{48,48},{869,355}},['circle-gauge']={16898613044,{48,48},{0,820}},[
'cigarette-off']={16898612819,{48,48},{710,967}},['arrow-up-0-1']={16898612629,{48,48},{404,869}},['message-circle']={
16898613613,{48,48},{563,820}},['undo-2']={16898613869,{48,48},{771,453}},headset={16898613509,{48,48},{257,918}},[
'heart-crack']={16898613509,{48,48},{918,514}},['git-branch']={16898613353,{48,48},{918,906}},shovel={16898613777,{48,48
},{820,306}},share={16898613777,{48,48},{514,771}},['wallet-cards']={16898613869,{48,48},{918,196}},[
'square-arrow-out-down-right']={16898613777,{48,48},{306,918}},grip={16898613509,{48,48},{869,257}},['monitor-speaker']=
{16898613613,{48,48},{869,355}},save={16898613699,{48,48},{918,453}},['cloud-snow']={16898613044,{48,48},{98,869}},[
'file-question']={16898613353,{48,48},{869,98}},['arrow-big-up-dash']={16898612629,{48,48},{967,257}},coffee={
16898613044,{48,48},{967,514}},['image-down']={16898613509,{48,48},{820,404}},['beer-off']={16898612819,{48,48},{771,257
}},['file-bar-chart']={16898613353,{48,48},{820,563}},['bar-chart-2']={16898612629,{48,48},{967,710}},[
'lock-keyhole-open']={16898613509,{48,48},{820,906}},['chevrons-down-up']={16898612819,{48,48},{661,967}},[
'clipboard-plus']={16898613044,{48,48},{820,98}},['monitor-up']={16898613613,{48,48},{771,453}},['list-end']={
16898613509,{48,48},{918,710}},['square-radical']={16898613777,{48,48},{196,869}},play={16898613699,{48,48},{918,257}},[
'chevrons-right']={16898612819,{48,48},{967,710}},['file-badge-2']={16898613353,{48,48},{306,820}},[
'message-square-reply']={16898613613,{48,48},{918,257}},['corner-down-right']={16898613044,{48,48},{710,820}},phone={
16898613699,{48,48},{0,869}},['arrow-left-to-line']={16898612629,{48,48},{147,869}},['lamp-wall-down']={16898613509,{48,
48},{967,563}},['link-2']={16898613509,{48,48},{967,404}},['repeat']={16898613699,{48,48},{820,710}},[
'ellipsis-vertical']={16898613353,{48,48},{820,0}},snail={16898613777,{48,48},{820,612}},['paint-bucket']={16898613613,{
48,48},{196,918}},['square-parking']={16898613777,{48,48},{771,759}},['align-horizontal-justify-end']={16898612629,{48,
48},{869,514}},lasso={16898613509,{48,48},{918,147}},['align-vertical-distribute-end']={16898612629,{48,48},{147,771}},
soup={16898613777,{48,48},{612,820}},airplay={16898612629,{48,48},{771,49}},['layout-dashboard']={16898613509,{48,48},{
967,355}},['heading-1']={16898613509,{48,48},{0,918}},['circle-x']={16898613044,{48,48},{820,306}},['monitor-x']={
16898613613,{48,48},{453,771}},['octagon-pause']={16898613613,{48,48},{869,453}},['library-square']={16898613509,{48,48}
,{771,808}},['square-pen']={16898613777,{48,48},{710,820}},['heart-pulse']={16898613509,{48,48},{771,661}},[
'database-backup']={16898613044,{48,48},{820,759}},['gantt-chart']={16898613353,{48,48},{869,857}},octagon={16898613613,
{48,48},{404,918}},ticket={16898613869,{48,48},{612,771}},['message-square']={16898613613,{48,48},{355,820}},[
'list-filter']={16898613509,{48,48},{869,759}},['train-front']={16898613869,{48,48},{404,771}},['spray-can']={
16898613777,{48,48},{967,257}},['list-music']={16898613509,{48,48},{771,857}},['utility-pole']={16898613869,{48,48},{196
,869}},['list-plus']={16898613509,{48,48},{661,967}},['screen-share']={16898613699,{48,48},{710,967}},['file-clock']={
16898613353,{48,48},{514,869}},['list-collapse']={16898613509,{48,48},{967,661}},gauge={16898613353,{48,48},{771,955}},
store={16898613777,{48,48},{404,967}},['circle-arrow-down']={16898612819,{48,48},{869,857}},['notebook-pen']={
16898613613,{48,48},{563,967}},['egg-fried']={16898613353,{48,48},{257,771}},['calendar-off']={16898612819,{48,48},{49,
967}},['locate-off']={16898613509,{48,48},{918,808}},['corner-right-up']={16898613044,{48,48},{967,98}},locate={
16898613509,{48,48},{869,857}},['ticket-x']={16898613869,{48,48},{771,612}},['user-round-plus']={16898613869,{48,48},{
404,869}},['panel-left-close']={16898613613,{48,48},{710,918}},['lock-keyhole']={16898613509,{48,48},{771,955}},[
'lock-open']={16898613509,{48,48},{967,808}},['user-round-minus']={16898613869,{48,48},{453,820}},['m-square']={
16898613509,{48,48},{869,955}},magnet={16898613509,{48,48},{967,906}},['message-square-text']={16898613613,{48,48},{820,
355}},['mail-plus']={16898613613,{48,48},{0,771}},['mail-search']={16898613613,{48,48},{257,771}},move={16898613613,{48,
48},{453,820}},['play-circle']={16898613699,{48,48},{49,869}},['git-commit-vertical']={16898613353,{48,48},{967,906}},
slash={16898613777,{48,48},{918,257}},['map-pin-off']={16898613613,{48,48},{0,820}},aperture={16898612629,{48,48},{771,
661}},['image-plus']={16898613509,{48,48},{404,820}},['message-circle-heart']={16898613613,{48,48},{771,355}},syringe={
16898613777,{48,48},{918,808}},info={16898613509,{48,48},{612,869}},['rows-3']={16898613699,{48,48},{918,661}},check={
16898612819,{48,48},{710,869}},['text-search']={16898613869,{48,48},{869,0}},['square-slash']={16898613777,{48,48},{967,
355}},sandwich={16898613699,{48,48},{918,196}},['settings-2']={16898613777,{48,48},{0,771}},['file-stack']={16898613353,
{48,48},{0,967}},['external-link']={16898613353,{48,48},{257,820}},['ice-cream-2']={16898613509,{48,48},{0,967}},[
'file-archive']={16898613353,{48,48},{869,257}},['signal-high']={16898613777,{48,48},{771,612}},inbox={16898613509,{48,
48},{918,563}},['flip-horizontal-2']={16898613353,{48,48},{355,918}},['traffic-cone']={16898613869,{48,48},{820,355}},[
'file-signature']={16898613353,{48,48},{147,820}},['align-horizontal-space-between']={16898612629,{48,48},{612,771}},[
'message-circle-dashed']={16898613613,{48,48},{820,306}},maximize={16898613613,{48,48},{771,563}},['database-zap']={
16898613044,{48,48},{771,808}},droplets={16898613044,{48,48},{967,857}},['fish-symbol']={16898613353,{48,48},{918,98}},[
'message-circle-off']={16898613613,{48,48},{306,820}},['wheat-off']={16898613869,{48,48},{967,453}},['layout-list']={
16898613509,{48,48},{869,453}},['file-search']={16898613353,{48,48},{196,771}},['download-cloud']={16898613044,{48,48},{
869,857}},['alarm-clock-plus']={16898612629,{48,48},{306,771}},['circle-dollar-sign']={16898613044,{48,48},{257,771}},
usb={16898613869,{48,48},{563,918}},['arrow-up-square']={16898612629,{48,48},{869,196}},['receipt-pound-sterling']={
16898613699,{48,48},{563,918}},scan={16898613699,{48,48},{967,196}},['heading-5']={16898613509,{48,48},{771,404}},undo={
16898613869,{48,48},{404,820}},['file-search-2']={16898613353,{48,48},{771,196}},minimize={16898613613,{48,48},{918,49}}
,['redo-2']={16898613699,{48,48},{49,967}},thermometer={16898613869,{48,48},{869,257}},['filter-x']={16898613353,{48,48}
,{661,820}},['sliders-vertical']={16898613777,{48,48},{771,404}},['boom-box']={16898612819,{48,48},{967,0}},['table-2']=
{16898613777,{48,48},{869,857}},['touchpad-off']={16898613869,{48,48},{98,820}},['diamond-percent']={16898613044,{48,48}
,{918,196}},brain={16898612819,{48,48},{967,257}},microwave={16898613613,{48,48},{661,771}},['arrow-down-left-square']={
16898612629,{48,48},{306,918}},['user-round-cog']={16898613869,{48,48},{820,453}},['octagon-x']={16898613613,{48,48},{
453,869}},languages={16898613509,{48,48},{710,820}},['file-json-2']={16898613353,{48,48},{820,355}},['alarm-clock-check'
]={16898612629,{48,48},{0,820}},guitar={16898613509,{48,48},{771,355}},anchor={16898612629,{48,48},{306,869}},[
'text-cursor']={16898613869,{48,48},{563,771}},['search-code']={16898613699,{48,48},{820,906}},['square-parking-off']={
16898613777,{48,48},{820,710}},['notebook-text']={16898613613,{48,48},{918,147}},['arrow-right-to-line']={16898612629,{
48,48},{820,453}},['ticket-minus']={16898613869,{48,48},{306,820}},['tally-4']={16898613869,{48,48},{771,257}},heading={
16898613509,{48,48},{355,820}},wallpaper={16898613869,{48,48},{967,404}},['door-open']={16898613044,{48,48},{967,759}},[
'arrow-down-circle']={16898612629,{48,48},{453,771}},['monitor-play']={16898613613,{48,48},{967,257}},['key-square']={
16898613509,{48,48},{918,355}},['monitor-off']={16898613613,{48,48},{49,918}},['pocket-knife']={16898613699,{48,48},{918
,514}},['book-copy']={16898612819,{48,48},{563,820}},['panel-left-inactive']={16898613613,{48,48},{967,196}},[
'car-front']={16898612819,{48,48},{563,967}},['file-video']={16898613353,{48,48},{355,869}},['reply-all']={16898613699,{
48,48},{661,869}},['cloud-moon-rain']={16898613044,{48,48},{869,98}},['zoom-out']={16898613869,{48,48},{967,906}},[
'search-slash']={16898613699,{48,48},{771,955}},['notepad-text-dashed']={16898613613,{48,48},{196,869}},['circle-alert']
={16898612819,{48,48},{918,808}},briefcase={16898612819,{48,48},{771,453}},['list-start']={16898613509,{48,48},{196,967}
},['more-vertical']={16898613613,{48,48},{967,514}},['a-large-small']={16898612629,{48,48},{771,257}},tractor={
16898613869,{48,48},{869,306}},waves={16898613869,{48,48},{820,808}},['folder-cog']={16898613353,{48,48},{869,196}},[
'code-2']={16898613044,{48,48},{453,771}},['clock-5']={16898613044,{48,48},{306,869}},vote={16898613869,{48,48},{612,967
}},['shield-question']={16898613777,{48,48},{563,771}},['arrow-right-from-line']={16898612629,{48,48},{967,306}},[
'flame-kindling']={16898613353,{48,48},{49,967}},['square-power']={16898613777,{48,48},{869,196}},['circle-help']={
16898613044,{48,48},{820,257}},['bring-to-front']={16898612819,{48,48},{453,771}},['move-right']={16898613613,{48,48},{
49,967}},figma={16898613353,{48,48},{0,869}},['bell-plus']={16898612819,{48,48},{49,771}},sailboat={16898613699,{48,48},
{612,967}},['hard-drive-upload']={16898613509,{48,48},{869,49}},['pie-chart']={16898613699,{48,48},{869,514}},meh={
16898613613,{48,48},{820,49}},['mail-warning']={16898613613,{48,48},{771,514}},['music-3']={16898613613,{48,48},{355,918
}},['pause-circle']={16898613613,{48,48},{967,955}},['panels-right-bottom']={16898613613,{48,48},{771,955}},['file-edit'
]={16898613353,{48,48},{49,869}},redo={16898613699,{48,48},{918,355}},['file-lock']={16898613353,{48,48},{918,514}},[
'square-user']={16898613777,{48,48},{967,612}},['circle-fading-plus']={16898613044,{48,48},{49,771}},workflow={
16898613869,{48,48},{967,759}},['undo-dot']={16898613869,{48,48},{453,771}},target={16898613869,{48,48},{514,771}},
tablets={16898613777,{48,48},{869,955}},radar={16898613699,{48,48},{820,404}},drama={16898613044,{48,48},{967,808}},[
'signal-medium']={16898613777,{48,48},{563,820}},baseline={16898612629,{48,48},{869,857}},martini={16898613613,{48,48},{
257,820}},contrast={16898613044,{48,48},{918,355}},pickaxe={16898613699,{48,48},{355,771}},['square-divide']={
16898613777,{48,48},{967,306}},['chevron-left-circle']={16898612819,{48,48},{918,453}},['book-check']={16898612819,{48,
48},{612,771}},['scan-barcode']={16898613699,{48,48},{918,710}},['book-lock']={16898612819,{48,48},{98,820}},[
'panel-right-inactive']={16898613613,{48,48},{918,759}},refrigerator={16898613699,{48,48},{355,918}},['divide-circle']={
16898613044,{48,48},{967,196}},['package-plus']={16898613613,{48,48},{661,918}},['mic-2']={16898613613,{48,48},{257,918}
},['hop-off']={16898613509,{48,48},{771,196}},warehouse={16898613869,{48,48},{967,661}},['plus-square']={16898613699,{48
,48},{306,869}},['square-arrow-out-up-left']={16898613777,{48,48},{257,967}},['save-all']={16898613699,{48,48},{967,404}
},candy={16898612819,{48,48},{771,759}},['iteration-ccw']={16898613509,{48,48},{918,98}},['corner-left-down']={
16898613044,{48,48},{661,869}},paintbrush={16898613613,{48,48},{918,453}},['cloud-lightning']={16898613044,{48,48},{918,
49}},['circle-slash-2']={16898613044,{48,48},{771,98}},['layers-3']={16898613509,{48,48},{147,918}},['credit-card']={
16898613044,{48,48},{98,967}},['ear-off']={16898613044,{48,48},{918,955}},['git-commit-horizontal']={16898613353,{48,48}
,{869,955}},['panel-bottom']={16898613613,{48,48},{771,857}},['square-code']={16898613777,{48,48},{820,196}},[
'panel-bottom-open']={16898613613,{48,48},{820,808}},['kanban-square-dashed']={16898613509,{48,48},{147,869}},[
'circle-pause']={16898613044,{48,48},{771,563}},['panel-top-close']={16898613613,{48,48},{771,906}},ambulance={
16898612629,{48,48},{771,404}},['trending-up']={16898613869,{48,48},{514,918}},['bookmark-x']={16898612819,{48,48},{563,
869}},['clock-9']={16898613044,{48,48},{820,612}},pen={16898613699,{48,48},{771,49}},['smartphone-nfc']={16898613777,{48
,48},{306,869}},['candy-cane']={16898612819,{48,48},{869,661}},unlink={16898613869,{48,48},{869,612}},['parking-meter']=
{16898613613,{48,48},{918,906}},['gamepad-2']={16898613353,{48,48},{710,967}},['user-round-search']={16898613869,{48,48}
,{355,918}},['parking-square']={16898613613,{48,48},{967,906}},['paw-print']={16898613699,{48,48},{771,257}},[
'arrow-down-right-square']={16898612629,{48,48},{869,612}},['square-split-vertical']={16898613777,{48,48},{869,453}},[
'circle-off']={16898613044,{48,48},{306,771}},dessert={16898613044,{48,48},{612,967}},eclipse={16898613353,{48,48},{771,
257}},squirrel={16898613777,{48,48},{771,808}},['percent-circle']={16898613699,{48,48},{306,771}},cylinder={16898613044,
{48,48},{869,710}},['badge-japanese-yen']={16898612629,{48,48},{453,918}},['circle-divide']={16898613044,{48,48},{771,
257}},['receipt-text']={16898613699,{48,48},{918,98}},['square-pi']={16898613777,{48,48},{612,918}},[
'align-center-horizontal']={16898612629,{48,48},{98,771}},['phone-off']={16898613699,{48,48},{98,771}},['pi-square']={
16898613699,{48,48},{869,257}},['file-output']={16898613353,{48,48},{661,771}},['disc-album']={16898613044,{48,48},{710,
918}},['percent-square']={16898613699,{48,48},{820,514}},clapperboard={16898613044,{48,48},{257,869}},captions={
16898612819,{48,48},{612,918}},['wallet-minimal']={16898613869,{48,48},{196,918}},layers={16898613509,{48,48},{98,967}},
['umbrella-off']={16898613869,{48,48},{918,306}},['badge-alert']={16898612629,{48,48},{661,918}},[
'arrow-down-left-from-circle']={16898612629,{48,48},{355,869}},['folder-pen']={16898613353,{48,48},{710,869}},cross={
16898613044,{48,48},{869,453}},['alarm-check']={16898612629,{48,48},{49,771}},['chevron-right']={16898612819,{48,48},{
869,759}},pill={16898613699,{48,48},{563,820}},['square-arrow-down-left']={16898613777,{48,48},{820,404}},['share-2']={
16898613777,{48,48},{771,514}},['arrow-up-from-dot']={16898612629,{48,48},{869,661}},['pin-off']={16898613699,{48,48},{
514,869}},['align-vertical-justify-start']={16898612629,{48,48},{918,257}},combine={16898613044,{48,48},{612,869}},[
'tv-2']={16898613869,{48,48},{147,820}},mountain={16898613613,{48,48},{869,612}},cast={16898612819,{48,48},{869,453}},[
'indent-increase']={16898613509,{48,48},{820,661}},currency={16898613044,{48,48},{918,661}},['shield-ban']={16898613777,
{48,48},{0,820}},['message-circle-reply']={16898613613,{48,48},{820,563}},['corner-left-up']={16898613044,{48,48},{612,
918}},['triangle-right']={16898613869,{48,48},{918,49}},['folder-clock']={16898613353,{48,48},{967,98}},link={
16898613509,{48,48},{918,453}},['pound-sterling']={16898613699,{48,48},{514,918}},type={16898613869,{48,48},{967,257}},
webhook={16898613869,{48,48},{967,196}},barcode={16898612629,{48,48},{918,808}},['shopping-bag']={16898613777,{48,48},{
49,820}},bed={16898612819,{48,48},{771,0}},['panel-right-open']={16898613613,{48,48},{869,808}},['pointer-off']={
16898613699,{48,48},{771,661}},turtle={16898613869,{48,48},{196,771}},camera={16898612819,{48,48},{967,563}},scissors={
16898613699,{48,48},{820,857}},['user-minus-2']={16898613869,{48,48},{98,918}},['git-pull-request']={16898613509,{48,48}
,{49,771}},['bluetooth-searching']={16898612819,{48,48},{820,306}},['arrow-up-to-line']={16898612629,{48,48},{196,869}},
drill={16898613044,{48,48},{869,906}},['file-check-2']={16898613353,{48,48},{612,771}},['badge-percent']={16898612629,{
48,48},{967,661}},shuffle={16898613777,{48,48},{257,869}},radiation={16898613699,{48,48},{771,453}},radical={16898613699
,{48,48},{453,771}},microscope={16898613613,{48,48},{771,661}},['message-circle-x']={16898613613,{48,48},{612,771}},box=
{16898612819,{48,48},{771,196}},['align-left']={16898612629,{48,48},{514,869}},['switch-camera']={16898613777,{48,48},{
771,906}},['file-heart']={16898613353,{48,48},{0,918}},cat={16898612819,{48,48},{404,918}},space={16898613777,{48,48},{
563,869}},['rectangle-vertical']={16898613699,{48,48},{147,869}},['clipboard-signature']={16898613044,{48,48},{771,147}}
,['arrow-up-circle']={16898612629,{48,48},{967,563}},['corner-up-left']={16898613044,{48,48},{918,147}},['clock-6']={
16898613044,{48,48},{257,918}},['candlestick-chart']={16898612819,{48,48},{918,612}},['key-round']={16898613509,{48,48},
{967,306}},headphones={16898613509,{48,48},{306,869}},tv={16898613869,{48,48},{98,869}},['book-minus']={16898612819,{48,
48},{0,918}},['bar-chart-horizontal-big']={16898612629,{48,48},{771,906}},rss={16898613699,{48,48},{771,808}},[
'user-round-x']={16898613869,{48,48},{306,967}},highlighter={16898613509,{48,48},{918,49}},['rocking-chair']={
16898613699,{48,48},{869,196}},['square-arrow-out-down-left']={16898613777,{48,48},{355,869}},music={16898613613,{48,48}
,{967,563}},handshake={16898613509,{48,48},{514,869}},['check-circle']={16898612819,{48,48},{869,710}},tornado={
16898613869,{48,48},{771,147}},['copy-plus']={16898613044,{48,48},{355,918}},['folder-git']={16898613353,{48,48},{918,
404}},['triangle-alert']={16898613869,{48,48},{967,0}},shrink={16898613777,{48,48},{355,771}},sofa={16898613777,{48,48},
{661,771}},['school-2']={16898613699,{48,48},{967,453}},['search-check']={16898613699,{48,48},{869,857}},crop={
16898613044,{48,48},{918,404}},['columns-2']={16898613044,{48,48},{820,661}},['mouse-pointer-square']={16898613613,{48,
48},{661,820}},['flask-conical-off']={16898613353,{48,48},{820,453}},milestone={16898613613,{48,48},{612,820}},['wand-2'
]={16898613869,{48,48},{918,453}},['square-dot']={16898613777,{48,48},{918,355}},['badge-minus']={16898612629,{48,48},{
404,967}},['cloud-fog']={16898613044,{48,48},{514,918}},['milk-off']={16898613613,{48,48},{563,869}},bone={16898612819,{
48,48},{869,514}},['percent-diamond']={16898613699,{48,48},{257,820}},['package-check']={16898613613,{48,48},{820,759}},
['chevron-first']={16898612819,{48,48},{147,967}},pencil={16898613699,{48,48},{820,257}},['shield-minus']={16898613777,{
48,48},{257,820}},['list-x']={16898613509,{48,48},{918,759}},['stretch-horizontal']={16898613777,{48,48},{967,661}},[
'panel-left-open']={16898613613,{48,48},{196,967}},['corner-up-right']={16898613044,{48,48},{869,196}},['repeat-2']={
16898613699,{48,48},{869,661}},pin={16898613699,{48,48},{918,0}},['mail-question']={16898613613,{48,48},{771,257}},gift=
{16898613353,{48,48},{820,955}},['badge-indian-rupee']={16898612629,{48,48},{967,404}},smartphone={16898613777,{48,48},{
257,918}},['redo-dot']={16898613699,{48,48},{967,306}},['users-round']={16898613869,{48,48},{563,967}},[
'align-start-horizontal']={16898612629,{48,48},{869,49}},['message-square-warning']={16898613613,{48,48},{771,404}},[
'file-plus']={16898613353,{48,48},{918,49}},['git-pull-request-arrow']={16898613509,{48,48},{257,771}},webcam={
16898613869,{48,48},{710,918}},['arrow-down-to-dot']={16898612629,{48,48},{710,771}},['bell-dot']={16898612819,{48,48},{
771,514}},['folder-down']={16898613353,{48,48},{147,918}},church={16898612819,{48,48},{771,906}},['square-play']={
16898613777,{48,48},{967,98}},['badge-x']={16898612629,{48,48},{710,918}},server={16898613777,{48,48},{771,0}},[
'phone-forwarded']={16898613699,{48,48},{869,0}},diamond={16898613044,{48,48},{196,918}},blinds={16898612819,{48,48},{98
,771}},['user-square']={16898613869,{48,48},{820,710}},package={16898613613,{48,48},{918,196}},['alarm-clock-off']={
16898612629,{48,48},{771,306}},['table-cells-merge']={16898613777,{48,48},{820,906}},['helping-hand']={16898613509,{48,
48},{514,918}},recycle={16898613699,{48,48},{98,918}},['mountain-snow']={16898613613,{48,48},{918,563}},luggage={
16898613509,{48,48},{918,906}},['divide-square']={16898613044,{48,48},{196,967}},['bot-message-square']={16898612819,{48
,48},{918,49}},['phone-outgoing']={16898613699,{48,48},{49,820}},['smartphone-charging']={16898613777,{48,48},{355,820}}
,['panel-left']={16898613613,{48,48},{967,453}},['train-track']={16898613869,{48,48},{355,820}},['bookmark-minus']={
16898612819,{48,48},{661,771}},['tablet-smartphone']={16898613777,{48,48},{967,857}},['fire-extinguisher']={16898613353,
{48,48},{514,967}},sigma={16898613777,{48,48},{820,563}},['shield-half']={16898613777,{48,48},{306,771}},terminal={
16898613869,{48,48},{820,257}},shapes={16898613777,{48,48},{257,771}},['bell-ring']={16898612819,{48,48},{0,820}},[
'tower-control']={16898613869,{48,48},{0,918}},['arrow-down-1-0']={16898612629,{48,48},{820,404}},users={16898613869,{48
,48},{967,98}},scroll={16898613699,{48,48},{918,808}},['arrow-left-right']={16898612629,{48,48},{820,196}},[
'lightbulb-off']={16898613509,{48,48},{967,147}},['panels-top-left']={16898613613,{48,48},{967,808}},beaker={16898612629
,{48,48},{918,906}},['message-square-share']={16898613613,{48,48},{869,306}},annoyed={16898612629,{48,48},{918,514}},[
'test-tube']={16898613869,{48,48},{257,820}},['user-circle']={16898613869,{48,48},{820,196}},['cooking-pot']={
16898613044,{48,48},{820,453}},['between-horizontal-start']={16898612819,{48,48},{306,771}},fullscreen={16898613353,{48,
48},{967,453}},['circuit-board']={16898613044,{48,48},{355,771}},['grid-3x3']={16898613509,{48,48},{98,771}},[
'mail-open']={16898613613,{48,48},{771,0}},['square-function']={16898613777,{48,48},{820,453}},[
'arrow-up-left-from-circle']={16898612629,{48,48},{771,759}},variable={16898613869,{48,48},{147,918}},[
'arrow-up-right-square']={16898612629,{48,48},{967,98}},['pen-line']={16898613699,{48,48},{771,514}}},['256px']={[
'align-vertical-distribute-center']={16898613509,{256,256},{514,0}},['chevron-down']={16898617411,{256,256},{514,257}},[
'list-restart']={16898674572,{256,256},{257,257}},['table-cells-split']={16898787819,{256,256},{514,0}},gavel={
16898672166,{256,256},{514,257}},['dna-off']={16898669271,{256,256},{514,514}},['refresh-ccw-dot']={16898733036,{256,256
},{257,514}},bean={16898615374,{256,256},{257,0}},['arrow-up-right-from-circle']={16898614410,{256,256},{514,257}},[
'table-columns-split']={16898787819,{256,256},{257,257}},bolt={16898615799,{256,256},{0,514}},heater={16898673271,{256,
256},{257,0}},feather={16898669897,{256,256},{0,514}},['align-horizontal-distribute-center']={16898613044,{256,256},{514
,514}},['align-center']={16898613044,{256,256},{0,514}},['grip-vertical']={16898672700,{256,256},{514,0}},[
'person-standing']={16898731539,{256,256},{257,257}},['badge-swiss-franc']={16898615022,{256,256},{514,0}},[
'between-horizontal-end']={16898615428,{256,256},{514,257}},['rotate-cw']={16898733415,{256,256},{514,0}},framer={
16898671684,{256,256},{514,514}},['bus-front']={16898616879,{256,256},{0,514}},['shield-ellipsis']={16898734564,{256,256
},{514,0}},['file-lock-2']={16898670241,{256,256},{0,0}},['between-vertical-end']={16898615428,{256,256},{514,514}},[
'globe-lock']={16898672599,{256,256},{514,0}},tags={16898788033,{256,256},{514,0}},['concierge-bell']={16898619347,{256,
256},{257,0}},['user-square']={16898790047,{256,256},{514,257}},['arrow-left-square']={16898614166,{256,256},{257,257}},
['file-down']={16898670072,{256,256},{514,514}},['picture-in-picture']={16898731683,{256,256},{514,514}},[
'messages-square']={16898728402,{256,256},{257,514}},['touchpad-off']={16898788908,{256,256},{257,0}},['user-round-cog']
={16898789825,{256,256},{257,514}},['chevron-up-circle']={16898617509,{256,256},{514,257}},['server-crash']={16898734242
,{256,256},{514,514}},['heading-3']={16898672954,{256,256},{257,514}},squircle={16898736597,{256,256},{0,514}},[
'wifi-off']={16898790996,{256,256},{257,514}},['sun-medium']={16898736967,{256,256},{514,257}},['message-square']={
16898728402,{256,256},{514,257}},['cloud-download']={16898618763,{256,256},{0,257}},['sigma-square']={16898734792,{256,
256},{257,257}},['folder-plus']={16898671463,{256,256},{257,0}},['hard-drive-download']={16898672829,{256,256},{257,514}
},['scatter-chart']={16898733817,{256,256},{257,257}},pointer={16898732061,{256,256},{514,514}},['circle-alert']={
16898617705,{256,256},{514,0}},['chevrons-up-down']={16898617626,{256,256},{514,257}},['iteration-cw']={16898673616,{256
,256},{0,0}},['rail-symbol']={16898732665,{256,256},{0,514}},['message-circle-more']={16898675752,{256,256},{0,257}},
parentheses={16898731166,{256,256},{257,514}},['book-up-2']={16898616524,{256,256},{0,0}},flame={16898670919,{256,256},{
0,257}},['chevrons-up']={16898617626,{256,256},{257,514}},['chevron-right-square']={16898617509,{256,256},{257,257}},[
'square-mouse-pointer']={16898736237,{256,256},{257,0}},superscript={16898787671,{256,256},{514,0}},tag={16898788033,{
256,256},{0,257}},['file-warning']={16898670620,{256,256},{0,257}},hexagon={16898673271,{256,256},{257,257}},[
'navigation-2-off']={16898730065,{256,256},{257,0}},['eye-off']={16898669772,{256,256},{514,514}},['arrows-up-from-line'
]={16898614574,{256,256},{0,514}},['square-gantt-chart']={16898736072,{256,256},{257,257}},['square-chevron-left']={
16898735845,{256,256},{257,0}},scaling={16898733674,{256,256},{0,514}},['inspection-panel']={16898673523,{256,256},{0,
514}},['arrow-left-from-line']={16898614166,{256,256},{0,257}},['signal-medium']={16898734792,{256,256},{514,514}},[
'ticket-percent']={16898788660,{256,256},{257,514}},['arrow-right-square']={16898614275,{256,256},{257,0}},[
'calendar-clock']={16898616953,{256,256},{0,514}},x={16898791349,{256,256},{257,0}},voicemail={16898790439,{256,256},{
514,514}},presentation={16898732262,{256,256},{257,514}},['tree-palm']={16898789012,{256,256},{0,514}},badge={
16898615022,{256,256},{0,514}},['captions-off']={16898617146,{256,256},{514,514}},['align-vertical-justify-center']={
16898613509,{256,256},{514,257}},theater={16898788479,{256,256},{514,514}},tent={16898788248,{256,256},{257,257}},[
'repeat-1']={16898733146,{256,256},{0,514}},stethoscope={16898736776,{256,256},{257,257}},['screen-share-off']={
16898734065,{256,256},{0,257}},['arrow-big-up']={16898613777,{256,256},{514,514}},['volume-x']={16898790615,{256,256},{0
,257}},['mouse-pointer-click']={16898729337,{256,256},{0,514}},['square-m']={16898736072,{256,256},{257,514}},[
'hard-hat']={16898672954,{256,256},{257,0}},['package-minus']={16898730417,{256,256},{257,514}},['iteration-ccw']={
16898673523,{256,256},{514,514}},pipette={16898731819,{256,256},{257,514}},['flip-horizontal']={16898671019,{256,256},{0
,0}},['alert-circle']={16898613044,{256,256},{0,0}},unplug={16898789644,{256,256},{0,0}},['badge-cent']={16898614755,{
256,256},{514,514}},['check-square-2']={16898617325,{256,256},{514,514}},['monitor-check']={16898728878,{256,256},{257,
257}},trello={16898789012,{256,256},{514,514}},['paintbrush-2']={16898730641,{256,256},{514,257}},[
'bar-chart-horizontal']={16898615143,{256,256},{514,257}},['book-open-text']={16898616322,{256,256},{257,257}},[
'parking-meter']={16898731301,{256,256},{257,0}},cat={16898617325,{256,256},{514,0}},['heart-handshake']={16898673115,{
256,256},{514,257}},trees={16898789012,{256,256},{257,514}},ham={16898672700,{256,256},{257,514}},text={16898788479,{256
,256},{257,514}},['circle-pause']={16898617944,{256,256},{0,514}},['chevron-up-square']={16898617509,{256,256},{257,514}
},rat={16898732665,{256,256},{257,514}},['separator-horizontal']={16898734242,{256,256},{0,514}},ambulance={16898613613,
{256,256},{0,257}},['signal-zero']={16898734905,{256,256},{0,0}},citrus={16898618228,{256,256},{0,0}},['phone-missed']={
16898731539,{256,256},{514,514}},['calendar-off']={16898617053,{256,256},{0,257}},['battery-medium']={16898615240,{256,
256},{0,514}},['square-minus']={16898736237,{256,256},{0,0}},hotel={16898673358,{256,256},{0,257}},['folder-output']={
16898671263,{256,256},{514,514}},['ice-cream']={16898673358,{256,256},{257,514}},menu={16898675673,{256,256},{514,257}},
['arrow-up-left-square']={16898614410,{256,256},{514,0}},['image-down']={16898673358,{256,256},{514,514}},terminal={
16898788248,{256,256},{514,257}},angry={16898613613,{256,256},{514,257}},outdent={16898730417,{256,256},{257,257}},[
'circle-dot-dashed']={16898617884,{256,256},{514,0}},speech={16898735455,{256,256},{257,0}},['cake-slice']={16898616953,
{256,256},{0,0}},['git-graph']={16898672316,{256,256},{514,514}},armchair={16898613777,{256,256},{0,0}},['qr-code']={
16898732504,{256,256},{257,257}},copy={16898619423,{256,256},{257,514}},goal={16898672599,{256,256},{0,514}},[
'trending-down']={16898789153,{256,256},{0,0}},['creative-commons']={16898668482,{256,256},{257,0}},nfc={16898730065,{
256,256},{257,514}},pickaxe={16898731683,{256,256},{514,257}},car={16898617249,{256,256},{514,0}},['notebook-tabs']={
16898730298,{256,256},{0,0}},ear={16898669689,{256,256},{0,257}},videotape={16898790439,{256,256},{514,257}},['sun-moon'
]={16898736967,{256,256},{257,514}},calendar={16898617146,{256,256},{0,0}},['minus-circle']={16898728878,{256,256},{257,
0}},['arrow-down-left-from-circle']={16898613869,{256,256},{0,514}},gift={16898672316,{256,256},{0,0}},[
'message-square-heart']={16898675863,{256,256},{0,514}},['rectangle-ellipsis']={16898733036,{256,256},{0,0}},[
'badge-plus']={16898615022,{256,256},{0,0}},['indian-rupee']={16898673523,{256,256},{0,257}},['monitor-dot']={
16898728878,{256,256},{0,514}},delete={16898668755,{256,256},{514,257}},['clipboard-pen-line']={16898618228,{256,256},{
514,514}},['folder-search']={16898671463,{256,256},{257,257}},['utensils-crossed']={16898790259,{256,256},{257,257}},[
'arrow-up']={16898614574,{256,256},{257,257}},['arrow-up-from-dot']={16898614410,{256,256},{0,0}},['flask-round']={
16898670919,{256,256},{257,514}},pause={16898731301,{256,256},{257,514}},shrub={16898734792,{256,256},{0,257}},flag={
16898670919,{256,256},{0,0}},underline={16898789303,{256,256},{514,257}},['align-horizontal-distribute-end']={
16898613353,{256,256},{0,0}},newspaper={16898730065,{256,256},{514,257}},table={16898787819,{256,256},{257,514}},[
'move-vertical']={16898729752,{256,256},{257,257}},['file-pen-line']={16898670241,{256,256},{514,257}},[
'badge-russian-ruble']={16898615022,{256,256},{0,257}},radius={16898732665,{256,256},{257,257}},['loader-2']={
16898674684,{256,256},{0,257}},pilcrow={16898731819,{256,256},{514,0}},['corner-left-up']={16898668288,{256,256},{257,
257}},spade={16898735175,{256,256},{514,257}},['folder-cog']={16898671139,{256,256},{514,0}},['flip-vertical']={
16898671019,{256,256},{0,257}},['square-arrow-down']={16898735593,{256,256},{257,257}},['circle-plus']={16898617944,{256
,256},{514,514}},view={16898790439,{256,256},{257,514}},cctv={16898617325,{256,256},{257,257}},['more-horizontal']={
16898729337,{256,256},{0,0}},rows={16898733534,{256,256},{257,0}},['pause-octagon']={16898731301,{256,256},{514,257}},[
'circle-arrow-left']={16898617705,{256,256},{0,514}},volume={16898790615,{256,256},{514,0}},facebook={16898669897,{256,
256},{257,0}},['octagon-alert']={16898730298,{256,256},{257,514}},['panel-bottom-dashed']={16898730821,{256,256},{0,257}
},['book-a']={16898615799,{256,256},{514,514}},['align-end-vertical']={16898613044,{256,256},{257,514}},['user-x-2']={
16898790047,{256,256},{257,514}},chrome={16898617626,{256,256},{514,514}},['receipt-japanese-yen']={16898732855,{256,256
},{514,0}},rabbit={16898732504,{256,256},{514,257}},['scissors-square']={16898734065,{256,256},{0,0}},['check-square']={
16898617411,{256,256},{0,0}},['train-front-tunnel']={16898788908,{256,256},{257,514}},['panel-left-dashed']={16898730821
,{256,256},{257,514}},['dice-4']={16898669042,{256,256},{0,514}},['message-circle-x']={16898675752,{256,256},{514,514}},
['folder-x']={16898671684,{256,256},{0,0}},['message-circle-warning']={16898675752,{256,256},{257,514}},map={16898675359
,{256,256},{0,514}},move={16898729752,{256,256},{0,514}},['arrow-up-left']={16898614410,{256,256},{257,257}},award={
16898614755,{256,256},{0,257}},['arrow-down-wide-narrow']={16898614020,{256,256},{257,514}},['unfold-horizontal']={
16898789451,{256,256},{257,0}},['area-chart']={16898613699,{256,256},{514,514}},['music-4']={16898729752,{256,256},{514,
514}},['shield-x']={16898734664,{256,256},{0,0}},['plane-landing']={16898731919,{256,256},{0,0}},['disc-3']={16898669271
,{256,256},{0,257}},['columns-4']={16898619182,{256,256},{514,0}},['archive-x']={16898613699,{256,256},{514,257}},[
'square-dashed-kanban']={16898735845,{256,256},{257,514}},['mouse-pointer-2']={16898729337,{256,256},{257,257}},[
'shield-off']={16898734564,{256,256},{514,257}},compass={16898619182,{256,256},{257,514}},vegan={16898790439,{256,256},{
0,0}},['message-circle-plus']={16898675752,{256,256},{257,257}},['stop-circle']={16898736776,{256,256},{257,514}},nut={
16898730298,{256,256},{514,257}},search={16898734242,{256,256},{257,0}},files={16898670620,{256,256},{514,257}},[
'send-to-back']={16898734242,{256,256},{514,0}},['alarm-clock']={16898612819,{256,256},{257,257}},['shopping-basket']={
16898734664,{256,256},{514,257}},send={16898734242,{256,256},{257,257}},['chevron-left-square']={16898617509,{256,256},{
257,0}},['terminal-square']={16898788248,{256,256},{0,514}},['square-arrow-out-down-left']={16898735593,{256,256},{514,
257}},['skip-back']={16898734905,{256,256},{0,514}},['zoom-in']={16898791349,{256,256},{0,514}},['file-scan']={
16898670367,{256,256},{514,0}},['message-square-dashed']={16898675863,{256,256},{0,257}},trophy={16898789153,{256,256},{
0,514}},umbrella={16898789303,{256,256},{0,514}},touchpad={16898788908,{256,256},{0,257}},['clipboard-copy']={
16898618228,{256,256},{514,0}},['map-pin-off']={16898675359,{256,256},{0,257}},headset={16898673115,{256,256},{257,257}}
,['circle-chevron-up']={16898617803,{256,256},{514,514}},['align-vertical-space-between']={16898613613,{256,256},{257,0}
},['lamp-desk']={16898673794,{256,256},{514,0}},['circle-arrow-up']={16898617803,{256,256},{0,257}},zap={16898791349,{
256,256},{257,257}},['triangle-alert']={16898789153,{256,256},{0,257}},['swiss-franc']={16898787671,{256,256},{0,514}},[
'move-left']={16898729572,{256,256},{514,514}},['chevron-up']={16898617509,{256,256},{514,514}},instagram={16898673523,{
256,256},{514,257}},['pen-tool']={16898731419,{256,256},{514,0}},['pencil-ruler']={16898731419,{256,256},{514,257}},dna=
{16898669433,{256,256},{0,0}},['arrow-big-down-dash']={16898613777,{256,256},{257,0}},['clipboard-edit']={16898618228,{
256,256},{257,257}},mic={16898728659,{256,256},{0,257}},['folder-search-2']={16898671463,{256,256},{514,0}},gitlab={
16898672450,{256,256},{514,514}},['rotate-3d']={16898733317,{256,256},{514,514}},['spell-check']={16898735455,{256,256},
{514,0}},popcorn={16898732262,{256,256},{0,0}},blocks={16898615570,{256,256},{514,514}},['washing-machine']={16898790791
,{256,256},{0,514}},['badge-minus']={16898614945,{256,256},{257,514}},['cloud-sun']={16898618899,{256,256},{0,514}},
circle={16898618049,{256,256},{257,514}},['shield-alert']={16898734564,{256,256},{0,0}},rainbow={16898732665,{256,256},{
514,257}},['separator-vertical']={16898734242,{256,256},{514,257}},ampersands={16898613613,{256,256},{257,257}},[
'user-search']={16898790047,{256,256},{257,257}},fence={16898669897,{256,256},{514,257}},['square-user-round']={
16898736597,{256,256},{257,0}},sunrise={16898787671,{256,256},{257,0}},strikethrough={16898736967,{256,256},{0,257}},[
'calendar-days']={16898616953,{256,256},{514,257}},['dollar-sign']={16898669433,{256,256},{514,0}},puzzle={16898732504,{
256,256},{0,257}},['list-minus']={16898674572,{256,256},{0,0}},['sun-dim']={16898736967,{256,256},{0,514}},upload={
16898789644,{256,256},{0,257}},['app-window-mac']={16898613699,{256,256},{0,257}},ellipsis={16898669772,{256,256},{257,0
}},['copy-check']={16898619423,{256,256},{0,257}},history={16898673271,{256,256},{514,257}},satellite={16898733674,{256,
256},{0,0}},['bookmark-plus']={16898616524,{256,256},{257,514}},['folder-key']={16898671263,{256,256},{514,0}},[
'lamp-ceiling']={16898673794,{256,256},{0,257}},['circle-power']={16898618049,{256,256},{0,0}},hourglass={16898673358,{
256,256},{514,0}},['folder-git']={16898671139,{256,256},{514,514}},bomb={16898615799,{256,256},{514,257}},['layers-2']={
16898673999,{256,256},{514,514}},['battery-full']={16898615240,{256,256},{514,0}},['user-minus']={16898789825,{256,256},
{514,0}},['x-octagon']={16898791187,{256,256},{514,514}},['folder-tree']={16898671463,{256,256},{257,514}},command={
16898619182,{256,256},{514,257}},regex={16898733146,{256,256},{514,0}},hand={16898672829,{256,256},{0,514}},[
'chevrons-down']={16898617626,{256,256},{257,0}},['bluetooth-off']={16898615799,{256,256},{257,0}},['music-2']={
16898729752,{256,256},{514,257}},book={16898616524,{256,256},{257,257}},hammer={16898672700,{256,256},{514,514}},[
'circle-minus']={16898617944,{256,256},{257,0}},['audio-waveform']={16898614755,{256,256},{257,0}},['moon-star']={
16898729141,{256,256},{257,514}},['arrow-down-narrow-wide']={16898613869,{256,256},{514,514}},sparkle={16898735175,{256,
256},{257,514}},wand={16898790791,{256,256},{514,0}},['calendar-minus-2']={16898617053,{256,256},{0,0}},['copy-minus']={
16898619423,{256,256},{514,0}},['folder-input']={16898671263,{256,256},{257,0}},['book-image']={16898616080,{256,256},{
257,514}},shirt={16898734664,{256,256},{257,257}},['server-off']={16898734421,{256,256},{0,0}},['move-up']={16898729752,
{256,256},{514,0}},['plug-2']={16898731919,{256,256},{514,257}},radio={16898732665,{256,256},{514,0}},brackets={
16898616650,{256,256},{514,514}},['calendar-heart']={16898616953,{256,256},{514,514}},['list-ordered']={16898674572,{256
,256},{0,257}},['mic-off']={16898728659,{256,256},{0,0}},['arrow-big-left']={16898613777,{256,256},{257,257}},[
'square-split-horizontal']={16898736398,{256,256},{514,257}},clover={16898619015,{256,256},{0,0}},['sun-snow']={
16898736967,{256,256},{514,514}},['user-2']={16898789644,{256,256},{257,257}},['help-circle']={16898673271,{256,256},{0,
257}},['clock-2']={16898618583,{256,256},{257,0}},['calendar-fold']={16898616953,{256,256},{257,514}},['fish-off']={
16898670775,{256,256},{514,0}},baby={16898614755,{256,256},{0,514}},leaf={16898674337,{256,256},{0,0}},['fold-vertical']
={16898671019,{256,256},{257,514}},hop={16898673358,{256,256},{0,0}},['phone-incoming']={16898731539,{256,256},{257,514}
},cigarette={16898617705,{256,256},{0,257}},minus={16898728878,{256,256},{514,0}},['smile-plus']={16898735040,{256,256},
{514,514}},['folder-edit']={16898671139,{256,256},{514,257}},['star-off']={16898736776,{256,256},{0,0}},[
'git-pull-request-closed']={16898672450,{256,256},{0,257}},['badge-check']={16898614945,{256,256},{0,0}},['test-tube-2']
={16898788248,{256,256},{257,514}},['kanban-square']={16898673616,{256,256},{257,257}},['plug-zap']={16898731919,{256,
256},{514,514}},['heading-4']={16898672954,{256,256},{514,514}},['git-pull-request-create']={16898672450,{256,256},{257,
257}},['replace-all']={16898733146,{256,256},{514,514}},['receipt-swiss-franc']={16898732855,{256,256},{514,257}},[
'square-dashed-bottom-code']={16898735845,{256,256},{0,514}},['clock-7']={16898618583,{256,256},{514,257}},['scan-text']
={16898733817,{256,256},{0,257}},['shower-head']={16898734792,{256,256},{0,0}},['equal-not']={16898669772,{256,256},{0,
257}},['sliders-horizontal']={16898735040,{256,256},{0,257}},['ticket-slash']={16898788789,{256,256},{0,0}},ruler={
16898733534,{256,256},{514,0}},['circle-user-round']={16898618049,{256,256},{257,257}},['list-filter']={16898674482,{256
,256},{514,514}},['alarm-minus']={16898612819,{256,256},{0,514}},['egg-off']={16898669689,{256,256},{257,514}},cog={
16898619015,{256,256},{514,514}},dog={16898669433,{256,256},{0,257}},swords={16898787671,{256,256},{514,514}},[
'panel-right-dashed']={16898731024,{256,256},{514,0}},['ship-wheel']={16898734664,{256,256},{0,257}},bot={16898616650,{
256,256},{514,0}},['trash-2']={16898789012,{256,256},{0,257}},['chevron-down-square']={16898617411,{256,256},{0,514}},[
'panel-left-open']={16898731024,{256,256},{0,0}},['file-symlink']={16898670469,{256,256},{257,0}},['clipboard-paste']={
16898618228,{256,256},{257,514}},['chevron-last']={16898617411,{256,256},{514,514}},['book-heart']={16898616080,{256,256
},{514,257}},['circle-parking']={16898617944,{256,256},{257,257}},['panel-left']={16898731024,{256,256},{257,0}},[
'message-circle-off']={16898675752,{256,256},{514,0}},speaker={16898735455,{256,256},{0,0}},timer={16898788789,{256,256}
,{0,514}},forward={16898671684,{256,256},{514,257}},['file-up']={16898670469,{256,256},{514,257}},[
'between-vertical-start']={16898615570,{256,256},{0,0}},database={16898668755,{256,256},{0,514}},['panel-right']={
16898731024,{256,256},{514,257}},['log-out']={16898674825,{256,256},{257,257}},['git-branch-plus']={16898672316,{256,256
},{257,0}},['shield-half']={16898734564,{256,256},{257,257}},['square-dot']={16898736072,{256,256},{257,0}},[
'arrow-right-circle']={16898614166,{256,256},{257,514}},['table-rows-split']={16898787819,{256,256},{514,257}},watch={
16898790791,{256,256},{514,257}},['cloud-upload']={16898618899,{256,256},{514,257}},['screen-share']={16898734065,{256,
256},{514,0}},drumstick={16898669562,{256,256},{514,514}},['list-checks']={16898674482,{256,256},{0,514}},bug={
16898616879,{256,256},{0,257}},['circle-chevron-left']={16898617803,{256,256},{514,257}},['arrow-down']={16898614166,{
256,256},{0,0}},['arrow-up-down']={16898614275,{256,256},{514,514}},['folder-dot']={16898671139,{256,256},{257,257}},[
'whole-word']={16898790996,{256,256},{514,257}},monitor={16898729141,{256,256},{514,257}},['flag-off']={16898670775,{256
,256},{514,257}},['align-right']={16898613509,{256,256},{0,0}},['circle-stop']={16898618049,{256,256},{514,0}},infinity=
{16898673523,{256,256},{514,0}},['arrow-big-down']={16898613777,{256,256},{0,257}},['circle-parking-off']={16898617944,{
256,256},{514,0}},['calendar-x-2']={16898617053,{256,256},{257,514}},['user-plus']={16898789825,{256,256},{0,514}},[
'move-diagonal-2']={16898729572,{256,256},{0,257}},['gallery-horizontal-end']={16898672004,{256,256},{257,257}},[
'panel-top-dashed']={16898731024,{256,256},{514,514}},['tram-front']={16898789012,{256,256},{257,0}},podcast={
16898732061,{256,256},{514,257}},['audio-lines']={16898614755,{256,256},{0,0}},['flip-vertical-2']={16898671019,{256,256
},{257,0}},github={16898672450,{256,256},{257,514}},['rows-2']={16898733415,{256,256},{257,514}},printer={16898732262,{
256,256},{514,514}},['megaphone-off']={16898675673,{256,256},{257,0}},['file-bar-chart-2']={16898669984,{256,256},{514,
257}},['arrow-big-right']={16898613777,{256,256},{514,257}},['file-clock']={16898670072,{256,256},{0,257}},['toy-brick']
={16898788908,{256,256},{257,257}},['square-chevron-down']={16898735845,{256,256},{0,0}},smartphone={16898735040,{256,
256},{257,514}},drill={16898669562,{256,256},{257,257}},['app-window']={16898613699,{256,256},{514,0}},['shield-check']=
{16898734564,{256,256},{0,257}},['hand-metal']={16898672829,{256,256},{514,0}},['x-circle']={16898791187,{256,256},{257,
514}},['spell-check-2']={16898735455,{256,256},{0,257}},['minus-square']={16898728878,{256,256},{0,257}},['box-select']=
{16898616650,{256,256},{257,257}},['list-plus']={16898674572,{256,256},{514,0}},waypoints={16898790791,{256,256},{514,
514}},['ice-cream-cone']={16898673358,{256,256},{514,257}},['copy-slash']={16898619423,{256,256},{0,514}},wind={
16898791187,{256,256},{0,0}},['layout-panel-left']={16898674182,{256,256},{0,514}},pill={16898731819,{256,256},{257,257}
},grip={16898672700,{256,256},{257,257}},['square-x']={16898736597,{256,256},{514,0}},italic={16898673523,{256,256},{257
,514}},['step-forward']={16898736776,{256,256},{514,0}},['a-arrow-down']={16898612629,{256,256},{0,0}},container={
16898619347,{256,256},{257,514}},sticker={16898736776,{256,256},{0,514}},['parking-circle-off']={16898731166,{256,256},{
514,514}},import={16898673447,{256,256},{514,257}},bird={16898615570,{256,256},{257,257}},['square-terminal']={
16898736597,{256,256},{0,0}},gem={16898672166,{256,256},{257,514}},beef={16898615374,{256,256},{0,514}},['ticket-x']={
16898788789,{256,256},{257,0}},['timer-reset']={16898788789,{256,256},{257,257}},['monitor-stop']={16898729141,{256,256}
,{514,0}},smile={16898735175,{256,256},{0,0}},['signpost-big']={16898734905,{256,256},{0,257}},cloudy={16898618899,{256,
256},{514,514}},['square-percent']={16898736237,{256,256},{0,514}},['navigation-off']={16898730065,{256,256},{514,0}},[
'arrow-left']={16898614166,{256,256},{514,257}},['car-taxi-front']={16898617249,{256,256},{0,257}},laugh={16898673999,{
256,256},{257,514}},['x-square']={16898791349,{256,256},{0,0}},['step-back']={16898736776,{256,256},{0,257}},equal={
16898669772,{256,256},{514,0}},megaphone={16898675673,{256,256},{0,257}},['chevron-left']={16898617509,{256,256},{0,257}
},egg={16898669689,{256,256},{514,514}},['video-off']={16898790439,{256,256},{257,257}},['japanese-yen']={16898673616,{
256,256},{257,0}},library={16898674337,{256,256},{257,257}},['file-terminal']={16898670469,{256,256},{0,257}},[
'circle-chevron-down']={16898617803,{256,256},{0,514}},['bell-off']={16898615428,{256,256},{0,257}},['square-library']={
16898736072,{256,256},{514,257}},salad={16898733534,{256,256},{514,257}},['tally-2']={16898788033,{256,256},{0,514}},
sheet={16898734421,{256,256},{257,514}},['circle-check-big']={16898617803,{256,256},{514,0}},['map-pinned']={16898675359
,{256,256},{257,257}},['corner-down-left']={16898668288,{256,256},{257,0}},dribbble={16898669562,{256,256},{514,0}},[
'pilcrow-square']={16898731819,{256,256},{0,257}},['lamp-wall-up']={16898673794,{256,256},{514,257}},['book-dashed']={
16898616080,{256,256},{514,0}},bluetooth={16898615799,{256,256},{514,0}},['tree-pine']={16898789012,{256,256},{514,257}}
,['receipt-indian-rupee']={16898732855,{256,256},{0,257}},['check-circle-2']={16898617325,{256,256},{514,257}},[
'flask-conical']={16898670919,{256,256},{514,257}},['package-search']={16898730641,{256,256},{257,0}},columns={
16898619182,{256,256},{257,257}},['folder-sync']={16898671463,{256,256},{514,257}},fingerprint={16898670775,{256,256},{
257,0}},['arrow-up-narrow-wide']={16898614410,{256,256},{0,514}},frame={16898671684,{256,256},{257,514}},['clock-12']={
16898618583,{256,256},{0,0}},images={16898673447,{256,256},{0,514}},lollipop={16898674825,{256,256},{0,514}},[
'folder-root']={16898671463,{256,256},{0,257}},['arrow-left-circle']={16898614166,{256,256},{257,0}},['lamp-floor']={
16898673794,{256,256},{257,257}},image={16898673447,{256,256},{257,257}},['badge-euro']={16898614945,{256,256},{0,257}},
bike={16898615570,{256,256},{257,0}},option={16898730417,{256,256},{0,257}},['scroll-text']={16898734065,{256,256},{257,
257}},['toggle-right']={16898788789,{256,256},{257,514}},['ferris-wheel']={16898669897,{256,256},{257,514}},[
'camera-off']={16898617146,{256,256},{257,0}},['function-square']={16898672004,{256,256},{514,0}},group={16898672700,{
256,256},{0,514}},codesandbox={16898619015,{256,256},{514,257}},expand={16898669772,{256,256},{514,257}},['tent-tree']={
16898788248,{256,256},{514,0}},settings={16898734421,{256,256},{514,0}},bitcoin={16898615570,{256,256},{0,514}},[
'thumbs-up']={16898788660,{256,256},{257,257}},['calendar-search']={16898617053,{256,256},{514,257}},['hand-platter']={
16898672829,{256,256},{257,257}},['circle-x']={16898618049,{256,256},{514,257}},['file-diff']={16898670072,{256,256},{
514,257}},['archive-restore']={16898613699,{256,256},{0,514}},['clock-10']={16898618392,{256,256},{257,514}},['dice-1']=
{16898669042,{256,256},{0,257}},['copy-x']={16898619423,{256,256},{514,257}},['folder-open-dot']={16898671263,{256,256},
{514,257}},['axis-3d']={16898614755,{256,256},{257,257}},['arrow-down-1-0']={16898613869,{256,256},{257,0}},[
'clipboard-check']={16898618228,{256,256},{0,257}},['file-x']={16898670620,{256,256},{257,257}},diff={16898669271,{256,
256},{0,0}},dot={16898669433,{256,256},{257,514}},castle={16898617325,{256,256},{0,257}},['power-circle']={16898732262,{
256,256},{514,0}},['fast-forward']={16898669897,{256,256},{257,257}},['mail-minus']={16898675156,{256,256},{257,0}},[
'file-minus-2']={16898670241,{256,256},{0,257}},paintbrush={16898730641,{256,256},{257,514}},cast={16898617325,{256,256}
,{257,0}},['parking-square-off']={16898731301,{256,256},{0,257}},['clipboard-pen']={16898618392,{256,256},{0,0}},[
'settings-2']={16898734421,{256,256},{0,257}},['alarm-clock-off']={16898612819,{256,256},{0,257}},['ice-cream-2']={
16898673358,{256,256},{257,257}},list={16898674684,{256,256},{257,0}},['file-pie-chart']={16898670241,{256,256},{514,514
}},['square-arrow-right']={16898735664,{256,256},{257,0}},['scissors-square-dashed-bottom']={16898733817,{256,256},{514,
514}},['remove-formatting']={16898733146,{256,256},{257,257}},['bookmark-check']={16898616524,{256,256},{0,514}},
cannabis={16898617146,{256,256},{257,514}},['file-plus-2']={16898670367,{256,256},{0,0}},['bookmark-x']={16898616524,{
256,256},{514,514}},['a-arrow-up']={16898612629,{256,256},{257,0}},['chevron-right-circle']={16898617509,{256,256},{514,
0}},caravan={16898617249,{256,256},{257,257}},['file-text']={16898670469,{256,256},{514,0}},['vibrate-off']={16898790439
,{256,256},{0,257}},['mail-check']={16898675156,{256,256},{0,0}},['square-split-vertical']={16898736398,{256,256},{257,
514}},['file-type-2']={16898670469,{256,256},{257,257}},['file-code']={16898670072,{256,256},{257,257}},['file-volume']=
{16898670620,{256,256},{257,0}},['flag-triangle-left']={16898670775,{256,256},{257,514}},['square-equal']={16898736072,{
256,256},{0,257}},['scan-barcode']={16898733674,{256,256},{514,257}},['cassette-tape']={16898617325,{256,256},{0,0}},[
'battery-low']={16898615240,{256,256},{257,257}},['utility-pole']={16898790259,{256,256},{514,257}},folder={16898671684,
{256,256},{257,0}},signpost={16898734905,{256,256},{514,0}},['file-edit']={16898670171,{256,256},{0,0}},['globe-2']={
16898672599,{256,256},{0,257}},landmark={16898673999,{256,256},{0,0}},['fish-symbol']={16898670775,{256,256},{257,257}},
['form-input']={16898671684,{256,256},{0,514}},loader={16898674684,{256,256},{257,257}},bold={16898615799,{256,256},{257
,257}},['dice-2']={16898669042,{256,256},{514,0}},['file-type']={16898670469,{256,256},{0,514}},['book-user']={
16898616524,{256,256},{0,257}},beer={16898615374,{256,256},{257,514}},['gantt-chart-square']={16898672166,{256,256},{0,
257}},ghost={16898672166,{256,256},{514,514}},globe={16898672599,{256,256},{257,257}},['satellite-dish']={16898733534,{
256,256},{514,514}},binary={16898615570,{256,256},{0,257}},['move-diagonal']={16898729572,{256,256},{514,0}},[
'table-cells-merge']={16898787819,{256,256},{0,257}},['door-closed']={16898669433,{256,256},{0,514}},['image-minus']={
16898673447,{256,256},{0,0}},utensils={16898790259,{256,256},{0,514}},['paw-print']={16898731301,{256,256},{514,514}},[
'bar-chart-4']={16898615143,{256,256},{514,0}},['book-x']={16898616524,{256,256},{514,0}},['panel-bottom-close']={
16898730821,{256,256},{257,0}},['hand-heart']={16898672829,{256,256},{257,0}},['file-code-2']={16898670072,{256,256},{
514,0}},['move-down-left']={16898729572,{256,256},{257,257}},indent={16898673523,{256,256},{257,0}},joystick={
16898673616,{256,256},{0,257}},keyboard={16898673794,{256,256},{257,0}},['toggle-left']={16898788789,{256,256},{514,257}
},skull={16898734905,{256,256},{257,514}},['route-off']={16898733415,{256,256},{257,257}},['dice-6']={16898669042,{256,
256},{257,514}},lightbulb={16898674337,{256,256},{514,514}},key={16898673616,{256,256},{514,514}},['clock-11']={
16898618392,{256,256},{514,514}},['list-video']={16898674572,{256,256},{514,514}},['ticket-plus']={16898788660,{256,256}
,{514,514}},['square-dashed-bottom']={16898735845,{256,256},{514,257}},['layout-panel-top']={16898674182,{256,256},{514,
257}},['more-vertical']={16898729337,{256,256},{257,0}},['monitor-pause']={16898728878,{256,256},{514,514}},[
'book-open-check']={16898616322,{256,256},{514,0}},projector={16898732504,{256,256},{0,0}},['lasso-select']={16898673999
,{256,256},{0,514}},maximize={16898675359,{256,256},{514,514}},['text-quote']={16898788479,{256,256},{257,257}},[
'image-up']={16898673447,{256,256},{514,0}},['message-square-quote']={16898728402,{256,256},{0,0}},bus={16898616879,{256
,256},{514,257}},['square-arrow-down-right']={16898735593,{256,256},{514,0}},['bed-single']={16898615374,{256,256},{514,
0}},['list-music']={16898674572,{256,256},{257,0}},['file-spreadsheet']={16898670367,{256,256},{514,514}},['heart-pulse'
]={16898673115,{256,256},{514,514}},['clipboard-list']={16898618228,{256,256},{0,514}},video={16898790439,{256,256},{0,
514}},['contact-round']={16898619347,{256,256},{0,514}},battery={16898615240,{256,256},{257,514}},microscope={
16898728659,{256,256},{514,0}},['message-circle-question']={16898675752,{256,256},{0,514}},['file-badge']={16898669984,{
256,256},{0,514}},['battery-warning']={16898615240,{256,256},{514,257}},['git-pull-request']={16898672450,{256,256},{514
,257}},['arrow-down-from-line']={16898613869,{256,256},{257,257}},briefcase={16898616757,{256,256},{514,257}},biohazard=
{16898615570,{256,256},{514,0}},moon={16898729141,{256,256},{514,514}},['heading-6']={16898673115,{256,256},{257,0}},[
'scale-3d']={16898733674,{256,256},{514,0}},['chevron-down-circle']={16898617411,{256,256},{257,257}},['mail-x']={
16898675156,{256,256},{257,514}},['square-dashed-mouse-pointer']={16898735845,{256,256},{514,514}},['user-cog']={
16898789825,{256,256},{257,0}},['lock-open']={16898674825,{256,256},{257,0}},['mouse-pointer-square-dashed']={
16898729337,{256,256},{514,257}},pizza={16898731819,{256,256},{514,514}},['pc-case']={16898731419,{256,256},{0,0}},[
'arrow-up-wide-narrow']={16898614574,{256,256},{0,257}},['mouse-pointer']={16898729337,{256,256},{514,514}},['clock-5']=
{16898618583,{256,256},{257,257}},dices={16898669042,{256,256},{514,514}},['rotate-ccw']={16898733415,{256,256},{257,0}}
,['align-horizontal-justify-center']={16898613353,{256,256},{0,257}},mouse={16898729572,{256,256},{0,0}},antenna={
16898613613,{256,256},{514,514}},['memory-stick']={16898675673,{256,256},{257,257}},['scan-eye']={16898733674,{256,256},
{257,514}},['bean-off']={16898615374,{256,256},{0,0}},['square-check']={16898735664,{256,256},{514,514}},unlock={
16898789451,{256,256},{514,514}},highlighter={16898673271,{256,256},{0,514}},['loader-circle']={16898674684,{256,256},{
514,0}},['hard-drive-upload']={16898672829,{256,256},{514,514}},['gallery-vertical-end']={16898672004,{256,256},{257,514
}},['menu-square']={16898675673,{256,256},{0,514}},['hand-coins']={16898672829,{256,256},{0,0}},['notepad-text']={
16898730298,{256,256},{257,257}},orbit={16898730417,{256,256},{514,0}},['package-open']={16898730417,{256,256},{514,514}
},clock={16898618763,{256,256},{0,0}},['file-pen']={16898670241,{256,256},{257,514}},['git-compare-arrows']={16898672316
,{256,256},{0,514}},['cloud-sun-rain']={16898618899,{256,256},{257,257}},['align-horizontal-justify-start']={16898613353
,{256,256},{257,257}},['grid-2x2']={16898672700,{256,256},{0,0}},percent={16898731539,{256,256},{514,0}},vibrate={
16898790439,{256,256},{514,0}},['calendar-plus']={16898617053,{256,256},{257,257}},brain={16898616757,{256,256},{0,257}}
,['arrow-down-z-a']={16898614020,{256,256},{514,514}},bath={16898615240,{256,256},{257,0}},['panel-right-close']={
16898731024,{256,256},{0,257}},['unlink-2']={16898789451,{256,256},{0,514}},paperclip={16898731166,{256,256},{514,257}},
['parking-circle']={16898731301,{256,256},{0,0}},['folder-check']={16898671139,{256,256},{0,0}},['parking-square']={
16898731301,{256,256},{514,0}},['book-key']={16898616080,{256,256},{514,514}},ribbon={16898733317,{256,256},{257,257}},
microwave={16898728659,{256,256},{257,257}},['air-vent']={16898612629,{256,256},{514,257}},['library-big']={16898674337,
{256,256},{0,257}},['file-json']={16898670171,{256,256},{0,514}},['folder-open']={16898671263,{256,256},{257,514}},[
'monitor-off']={16898728878,{256,256},{257,514}},['square-scissors']={16898736398,{256,256},{514,0}},['move-up-left']={
16898729752,{256,256},{257,0}},brush={16898616757,{256,256},{514,514}},['folder-heart']={16898671263,{256,256},{0,0}},
hash={16898672954,{256,256},{0,257}},['arrow-up-1-0']={16898614275,{256,256},{0,514}},['arrow-right']={16898614275,{256,
256},{514,0}},['arrow-up-a-z']={16898614275,{256,256},{514,257}},['badge-x']={16898615022,{256,256},{257,257}},[
'panel-bottom-inactive']={16898730821,{256,256},{514,0}},['file-video-2']={16898670469,{256,256},{257,514}},[
'phone-call']={16898731539,{256,256},{0,514}},construction={16898619347,{256,256},{514,0}},['swatch-book']={16898787671,
{256,256},{257,257}},['receipt-cent']={16898732855,{256,256},{0,0}},['badge-pound-sterling']={16898615022,{256,256},{257
,0}},['folder-archive']={16898671019,{256,256},{514,514}},['folder-symlink']={16898671463,{256,256},{0,514}},[
'columns-3']={16898619182,{256,256},{0,257}},ban={16898615022,{256,256},{257,514}},['message-square-x']={16898728402,{
256,256},{0,514}},['paint-roller']={16898730641,{256,256},{0,514}},plug={16898732061,{256,256},{0,0}},gamepad={
16898672166,{256,256},{257,0}},['book-minus']={16898616322,{256,256},{0,257}},popsicle={16898732262,{256,256},{257,0}},[
'building-2']={16898616879,{256,256},{514,0}},['circle-slash-2']={16898618049,{256,256},{257,0}},['rectangle-horizontal'
]={16898733036,{256,256},{257,0}},cake={16898616953,{256,256},{257,0}},['cloud-rain']={16898618899,{256,256},{0,257}},[
'maximize-2']={16898675359,{256,256},{257,514}},['redo-2']={16898733036,{256,256},{257,257}},wrench={16898791187,{256,
256},{514,257}},['repeat-2']={16898733146,{256,256},{514,257}},codepen={16898619015,{256,256},{0,514}},reply={
16898733317,{256,256},{0,257}},['flag-triangle-right']={16898670775,{256,256},{514,514}},['rotate-ccw-square']={
16898733415,{256,256},{0,0}},['scan-search']={16898733817,{256,256},{257,0}},bell={16898615428,{256,256},{0,514}},[
'grid-3x3']={16898672700,{256,256},{257,0}},save={16898733674,{256,256},{0,257}},['music-3']={16898729752,{256,256},{257
,514}},focus={16898671019,{256,256},{0,514}},['user-check']={16898789644,{256,256},{514,257}},proportions={16898732504,{
256,256},{257,0}},['alert-octagon']={16898613044,{256,256},{257,0}},plane={16898731919,{256,256},{0,257}},['webhook-off'
]={16898790996,{256,256},{257,0}},carrot={16898617249,{256,256},{0,514}},['square-arrow-left']={16898735593,{256,256},{0
,514}},['file-cog']={16898670072,{256,256},{0,514}},heart={16898673271,{256,256},{0,0}},['scan-face']={16898733674,{256,
256},{514,514}},['folder-down']={16898671139,{256,256},{0,514}},['layout-template']={16898674182,{256,256},{257,514}},
mailbox={16898675359,{256,256},{0,0}},home={16898673271,{256,256},{257,514}},['traffic-cone']={16898788908,{256,256},{
514,257}},scissors={16898734065,{256,256},{257,0}},split={16898735455,{256,256},{257,514}},twitter={16898789303,{256,256
},{0,257}},['locate-off']={16898674684,{256,256},{514,257}},forklift={16898671684,{256,256},{257,257}},[
'square-arrow-out-up-left']={16898735593,{256,256},{514,514}},component={16898619182,{256,256},{514,514}},[
'panels-left-bottom']={16898731166,{256,256},{514,0}},['message-square-diff']={16898675863,{256,256},{514,0}},[
'book-marked']={16898616322,{256,256},{257,0}},['alarm-plus']={16898612819,{256,256},{514,257}},['bluetooth-connected']=
{16898615799,{256,256},{0,0}},unlink={16898789451,{256,256},{514,257}},signal={16898734905,{256,256},{257,0}},slack={
16898734905,{256,256},{514,514}},['file-volume-2']={16898670620,{256,256},{0,0}},['pound-sterling']={16898732262,{256,
256},{0,257}},power={16898732262,{256,256},{514,257}},['skip-forward']={16898734905,{256,256},{514,257}},['m-square']={
16898674825,{256,256},{257,514}},['git-merge']={16898672450,{256,256},{0,0}},['file-box']={16898669984,{256,256},{514,
514}},['align-justify']={16898613353,{256,256},{257,514}},['paint-bucket']={16898730641,{256,256},{257,257}},wallpaper={
16898790791,{256,256},{0,0}},filter={16898670775,{256,256},{0,0}},glasses={16898672599,{256,256},{257,0}},['piggy-bank']
={16898731819,{256,256},{257,0}},['square-play']={16898736237,{256,256},{514,514}},shell={16898734421,{256,256},{514,514
}},['cloud-off']={16898618899,{256,256},{0,0}},['check-check']={16898617325,{256,256},{0,514}},activity={16898612629,{
256,256},{0,514}},axe={16898614755,{256,256},{514,0}},['plane-takeoff']={16898731919,{256,256},{257,0}},snowflake={
16898735175,{256,256},{0,257}},['cloud-rain-wind']={16898618899,{256,256},{257,0}},['square-plus']={16898736398,{256,256
},{0,0}},['dice-5']={16898669042,{256,256},{514,257}},['search-slash']={16898734065,{256,256},{514,514}},['file-axis-3d'
]={16898669984,{256,256},{514,0}},['receipt-euro']={16898732855,{256,256},{257,0}},['square-radical']={16898736398,{256,
256},{0,257}},['cloud-drizzle']={16898618763,{256,256},{514,0}},['bug-play']={16898616879,{256,256},{257,0}},[
'align-vertical-distribute-start']={16898613509,{256,256},{0,514}},layout={16898674182,{256,256},{514,514}},[
'square-stack']={16898736398,{256,256},{514,514}},['tally-5']={16898788033,{256,256},{514,514}},squirrel={16898736597,{
256,256},{514,257}},['pen-square']={16898731419,{256,256},{0,257}},['folder-lock']={16898671263,{256,256},{257,257}},[
'circle-divide']={16898617884,{256,256},{257,0}},['case-sensitive']={16898617249,{256,256},{257,514}},sunset={
16898787671,{256,256},{0,257}},linkedin={16898674482,{256,256},{257,257}},['life-buoy']={16898674337,{256,256},{0,514}},
['circle-play']={16898617944,{256,256},{257,514}},['tally-4']={16898788033,{256,256},{257,514}},['volume-2']={
16898790615,{256,256},{257,0}},['battery-charging']={16898615240,{256,256},{0,257}},['russian-ruble']={16898733534,{256,
256},{257,257}},['wallet-minimal']={16898790615,{256,256},{257,514}},['earth-lock']={16898669689,{256,256},{514,0}},
footprints={16898671684,{256,256},{514,0}},['text-cursor-input']={16898788479,{256,256},{0,257}},building={16898616879,{
256,256},{257,257}},['lock-keyhole-open']={16898674684,{256,256},{514,514}},twitch={16898789303,{256,256},{257,0}},[
'thermometer-sun']={16898788660,{256,256},{257,0}},['switch-camera']={16898787671,{256,256},{514,257}},club={16898619015
,{256,256},{257,0}},['shield-plus']={16898734564,{256,256},{257,514}},['alarm-check']={16898612629,{256,256},{514,514}},
['bell-minus']={16898615428,{256,256},{257,0}},['log-in']={16898674825,{256,256},{514,0}},['bot-message-square']={
16898616650,{256,256},{0,257}},drum={16898669562,{256,256},{257,514}},['arrow-up-z-a']={16898614574,{256,256},{514,0}},
sun={16898787671,{256,256},{0,0}},['layers-3']={16898674182,{256,256},{0,0}},['zoom-out']={16898791349,{256,256},{514,
257}},['file-key']={16898670171,{256,256},{257,514}},tractor={16898788908,{256,256},{0,514}},['school-2']={16898733817,{
256,256},{0,514}},['scissors-line-dashed']={16898733817,{256,256},{257,514}},['text-select']={16898788479,{256,256},{514
,257}},['file-search']={16898670367,{256,256},{0,514}},['unfold-vertical']={16898789451,{256,256},{0,257}},[
'ticket-check']={16898788660,{256,256},{0,514}},pyramid={16898732504,{256,256},{514,0}},['hard-drive']={16898672954,{256
,256},{0,0}},['user-cog-2']={16898789825,{256,256},{0,0}},['refresh-cw-off']={16898733146,{256,256},{0,0}},[
'external-link']={16898669772,{256,256},{257,514}},['picture-in-picture-2']={16898731683,{256,256},{257,514}},[
'file-x-2']={16898670620,{256,256},{514,0}},['flower-2']={16898671019,{256,256},{514,0}},['calendar-x']={16898617053,{
256,256},{514,514}},['user-round-check']={16898789825,{256,256},{514,257}},['user-round']={16898790047,{256,256},{514,0}
},['link-2-off']={16898674482,{256,256},{257,0}},['keyboard-music']={16898673794,{256,256},{0,0}},['star-half']={
16898736597,{256,256},{514,514}},['user-x']={16898790047,{256,256},{514,514}},['code-xml']={16898619015,{256,256},{514,0
}},['trending-up']={16898789153,{256,256},{257,0}},mails={16898675359,{256,256},{257,0}},['brain-cog']={16898616757,{256
,256},{257,0}},tablet={16898788033,{256,256},{0,0}},['users-round']={16898790259,{256,256},{0,257}},pi={16898731683,{256
,256},{257,257}},trash={16898789012,{256,256},{514,0}},dock={16898669433,{256,256},{257,0}},['hdmi-port']={16898672954,{
256,256},{257,257}},braces={16898616650,{256,256},{257,514}},['case-upper']={16898617249,{256,256},{514,514}},['move-3d'
]={16898729572,{256,256},{257,0}},wallet={16898790615,{256,256},{514,514}},croissant={16898668482,{256,256},{514,0}},[
'monitor-speaker']={16898729141,{256,256},{0,257}},waves={16898790791,{256,256},{257,514}},barcode={16898615143,{256,256
},{514,514}},lock={16898674825,{256,256},{0,257}},['wheat-off']={16898790996,{256,256},{257,257}},bed={16898615374,{256,
256},{257,257}},quote={16898732504,{256,256},{0,514}},divide={16898669271,{256,256},{257,514}},grape={16898672599,{256,
256},{514,514}},['play-square']={16898731919,{256,256},{257,257}},['party-popper']={16898731301,{256,256},{257,257}},[
'file-video']={16898670469,{256,256},{514,514}},university={16898789451,{256,256},{257,257}},['user-circle-2']={
16898789644,{256,256},{257,514}},truck={16898789153,{256,256},{514,257}},box={16898616650,{256,256},{0,514}},[
'calendar-range']={16898617053,{256,256},{0,514}},subscript={16898736967,{256,256},{514,0}},['zap-off']={16898791349,{
256,256},{514,0}},['square-check-big']={16898735664,{256,256},{257,514}},['wand-sparkles']={16898790791,{256,256},{0,257
}},['square-chevron-up']={16898735845,{256,256},{514,0}},['circle-ellipsis']={16898617884,{256,256},{0,514}},[
'laptop-minimal']={16898673999,{256,256},{514,0}},['radio-receiver']={16898732665,{256,256},{257,0}},sofa={16898735175,{
256,256},{514,0}},['square-asterisk']={16898735664,{256,256},{0,514}},wine={16898791187,{256,256},{0,257}},cookie={
16898619423,{256,256},{0,0}},['message-square-more']={16898675863,{256,256},{514,257}},clapperboard={16898618228,{256,
256},{257,0}},euro={16898669772,{256,256},{0,514}},['dice-3']={16898669042,{256,256},{257,257}},['heart-off']={
16898673115,{256,256},{257,514}},['clipboard-minus']={16898618228,{256,256},{514,257}},info={16898673523,{256,256},{257,
257}},['move-horizontal']={16898729572,{256,256},{257,514}},['file-sliders']={16898670367,{256,256},{257,514}},frown={
16898672004,{256,256},{0,0}},['cloud-hail']={16898618763,{256,256},{0,514}},['cup-soda']={16898668755,{256,256},{0,0}},[
'cable-car']={16898616879,{256,256},{257,514}},['lock-keyhole']={16898674825,{256,256},{0,0}},sword={16898787671,{256,
256},{257,514}},play={16898731919,{256,256},{0,514}},['laptop-2']={16898673999,{256,256},{0,257}},earth={16898669689,{
256,256},{257,257}},slice={16898735040,{256,256},{257,0}},['land-plot']={16898673794,{256,256},{514,514}},milk={
16898728659,{256,256},{257,514}},['circle-user']={16898618049,{256,256},{0,514}},['align-left']={16898613353,{256,256},{
514,514}},['circle-slash']={16898618049,{256,256},{0,257}},contact={16898619347,{256,256},{514,257}},['rotate-cw-square'
]={16898733415,{256,256},{0,257}},atom={16898614574,{256,256},{514,514}},['package-x']={16898730641,{256,256},{0,257}},[
'bed-double']={16898615374,{256,256},{0,257}},anchor={16898613613,{256,256},{0,514}},['circle-dot']={16898617884,{256,
256},{257,257}},['git-commit-horizontal']={16898672316,{256,256},{514,0}},['git-commit-vertical']={16898672316,{256,256}
,{257,257}},['message-circle-code']={16898675673,{256,256},{514,514}},['folder-git-2']={16898671139,{256,256},{257,514}}
,['message-square-code']={16898675863,{256,256},{257,0}},['mail-plus']={16898675156,{256,256},{514,0}},[
'diamond-percent']={16898669042,{256,256},{0,0}},['message-circle-heart']={16898675752,{256,256},{257,0}},[
'arrow-big-left-dash']={16898613777,{256,256},{514,0}},['circle-arrow-out-down-left']={16898617705,{256,256},{514,257}},
dumbbell={16898669689,{256,256},{0,0}},['file-music']={16898670241,{256,256},{257,257}},['alert-triangle']={16898613044,
{256,256},{0,257}},['chevrons-right-left']={16898617626,{256,256},{257,257}},scale={16898733674,{256,256},{257,257}},
eraser={16898669772,{256,256},{257,257}},['flashlight-off']={16898670919,{256,256},{514,0}},['panel-top-open']={
16898731166,{256,256},{257,0}},['cloud-lightning']={16898618763,{256,256},{514,257}},ungroup={16898789451,{256,256},{514
,0}},notebook={16898730298,{256,256},{0,257}},['power-square']={16898732262,{256,256},{0,514}},sprout={16898735593,{256,
256},{0,0}},['square-menu']={16898736072,{256,256},{514,514}},['mic-vocal']={16898728659,{256,256},{257,0}},[
'monitor-smartphone']={16898729141,{256,256},{257,0}},laptop={16898673999,{256,256},{257,257}},['scan-line']={
16898733817,{256,256},{0,0}},['clock-4']={16898618583,{256,256},{514,0}},['square-arrow-up']={16898735664,{256,256},{257
,257}},copyright={16898668288,{256,256},{0,0}},['monitor-up']={16898729141,{256,256},{257,257}},['unlock-keyhole']={
16898789451,{256,256},{257,514}},usb={16898789644,{256,256},{514,0}},rocket={16898733317,{256,256},{0,514}},[
'arrow-down-to-line']={16898614020,{256,256},{0,514}},['book-plus']={16898616322,{256,256},{514,257}},['refresh-ccw']={
16898733036,{256,256},{514,514}},['venetian-mask']={16898790439,{256,256},{257,0}},['calendar-check-2']={16898616953,{
256,256},{514,0}},['arrow-down-square']={16898614020,{256,256},{514,0}},spline={16898735455,{256,256},{257,257}},mail={
16898675156,{256,256},{514,514}},['git-pull-request-create-arrow']={16898672450,{256,256},{514,0}},['library-square']={
16898674337,{256,256},{514,0}},['circle-check']={16898617803,{256,256},{257,257}},['square-arrow-up-right']={16898735664
,{256,256},{514,0}},['book-text']={16898616322,{256,256},{257,514}},user={16898790259,{256,256},{0,0}},['file-key-2']={
16898670171,{256,256},{514,257}},['gallery-horizontal']={16898672004,{256,256},{0,514}},['circle-chevron-right']={
16898617803,{256,256},{257,514}},['timer-off']={16898788789,{256,256},{514,0}},['arrow-big-right-dash']={16898613777,{
256,256},{0,514}},['wallet-2']={16898790615,{256,256},{0,514}},cloud={16898618899,{256,256},{257,514}},triangle={
16898789153,{256,256},{257,257}},backpack={16898614755,{256,256},{514,257}},lamp={16898673794,{256,256},{257,514}},
flower={16898671019,{256,256},{257,257}},youtube={16898791349,{256,256},{0,257}},['upload-cloud']={16898789644,{256,256}
,{257,0}},lasso={16898673999,{256,256},{514,257}},['arrow-down-right']={16898614020,{256,256},{0,257}},sailboat={
16898733534,{256,256},{0,514}},receipt={16898732855,{256,256},{514,514}},['bell-ring']={16898615428,{256,256},{257,257}}
,['heart-crack']={16898673115,{256,256},{0,514}},['tree-deciduous']={16898789012,{256,256},{257,257}},[
'fire-extinguisher']={16898670775,{256,256},{0,257}},['baggage-claim']={16898615022,{256,256},{514,257}},['image-off']={
16898673447,{256,256},{257,0}},['arrow-left-to-line']={16898614166,{256,256},{0,514}},['layout-grid']={16898674182,{256,
256},{514,0}},['pi-square']={16898731683,{256,256},{514,0}},['clock-3']={16898618583,{256,256},{0,257}},[
'square-chevron-right']={16898735845,{256,256},{0,257}},navigation={16898730065,{256,256},{257,257}},['filter-x']={
16898670620,{256,256},{514,514}},['bar-chart-3']={16898615143,{256,256},{0,257}},['map-pin']={16898675359,{256,256},{514
,0}},['arrow-down-right-from-circle']={16898614020,{256,256},{0,0}},['shopping-bag']={16898734664,{256,256},{0,514}},[
'chevron-right']={16898617509,{256,256},{0,514}},['tally-1']={16898788033,{256,256},{257,257}},ampersand={16898613613,{
256,256},{514,0}},['arrow-up-from-line']={16898614410,{256,256},{257,0}},['shopping-cart']={16898734664,{256,256},{257,
514}},['user-minus-2']={16898789825,{256,256},{0,257}},vote={16898790615,{256,256},{257,257}},['alarm-smoke']={
16898612819,{256,256},{257,514}},['file-line-chart']={16898670171,{256,256},{514,514}},['file-input']={16898670171,{256,
256},{514,0}},['clock-8']={16898618583,{256,256},{257,514}},['server-cog']={16898734242,{256,256},{257,514}},[
'cloud-cog']={16898618763,{256,256},{257,0}},blend={16898615570,{256,256},{514,257}},['search-x']={16898734242,{256,256}
,{0,0}},['radio-tower']={16898732665,{256,256},{0,257}},['list-tree']={16898674572,{256,256},{257,514}},droplet={
16898669562,{256,256},{0,514}},['panel-right-open']={16898731024,{256,256},{0,514}},eye={16898669897,{256,256},{0,0}},
siren={16898734905,{256,256},{257,257}},star={16898736776,{256,256},{257,0}},banana={16898615022,{256,256},{514,514}},[
'panel-top']={16898731166,{256,256},{0,257}},donut={16898669433,{256,256},{257,257}},telescope={16898788248,{256,256},{0
,257}},['circle-equal']={16898617884,{256,256},{514,257}},['arrow-up-right']={16898614410,{256,256},{514,514}},
calculator={16898616953,{256,256},{0,257}},magnet={16898674825,{256,256},{514,514}},crown={16898668482,{256,256},{257,
514}},subtitles={16898736967,{256,256},{257,257}},['brick-wall']={16898616757,{256,256},{514,0}},[
'message-circle-dashed']={16898675752,{256,256},{0,0}},['leafy-green']={16898674337,{256,256},{257,0}},[
'message-square-dot']={16898675863,{256,256},{257,257}},['arrow-down-a-z']={16898613869,{256,256},{0,257}},copyleft={
16898619423,{256,256},{514,514}},['monitor-play']={16898729141,{256,256},{0,0}},['text-cursor']={16898788479,{256,256},{
514,0}},['minimize-2']={16898728659,{256,256},{514,514}},disc={16898669271,{256,256},{257,257}},locate={16898674684,{256
,256},{257,514}},cone={16898619347,{256,256},{0,257}},['heading-1']={16898672954,{256,256},{0,514}},['file-image']={
16898670171,{256,256},{0,257}},sparkles={16898735175,{256,256},{514,514}},palette={16898730641,{256,256},{514,514}},[
'user-plus-2']={16898789825,{256,256},{257,257}},['gallery-thumbnails']={16898672004,{256,256},{514,257}},['book-up']={
16898616524,{256,256},{257,0}},cpu={16898668482,{256,256},{0,0}},['split-square-horizontal']={16898735455,{256,256},{0,
514}},['thumbs-down']={16898788660,{256,256},{514,0}},merge={16898675673,{256,256},{257,514}},['circle-dashed']={
16898617884,{256,256},{0,0}},['bar-chart-big']={16898615143,{256,256},{257,257}},['test-tubes']={16898788479,{256,256},{
257,0}},hospital={16898673358,{256,256},{257,0}},haze={16898672954,{256,256},{514,0}},plus={16898732061,{256,256},{514,0
}},['align-vertical-space-around']={16898613613,{256,256},{0,0}},['key-square']={16898673616,{256,256},{257,514}},
palmtree={16898730821,{256,256},{0,0}},['file-audio']={16898669984,{256,256},{0,257}},kanban={16898673616,{256,256},{0,
514}},['sliders-vertical']={16898735040,{256,256},{514,0}},apple={16898613699,{256,256},{257,257}},['wine-off']={
16898791187,{256,256},{257,0}},['check-circle']={16898617325,{256,256},{257,514}},cuboid={16898668482,{256,256},{514,514
}},['square-code']={16898735845,{256,256},{257,257}},['bug-off']={16898616879,{256,256},{0,0}},[
'circle-arrow-out-up-left']={16898617705,{256,256},{514,514}},['corner-right-down']={16898668288,{256,256},{0,514}},[
'plug-zap-2']={16898731919,{256,256},{257,514}},['heading-2']={16898672954,{256,256},{514,257}},['square-activity']={
16898735593,{256,256},{257,0}},['package-plus']={16898730641,{256,256},{0,0}},['cigarette-off']={16898617705,{256,256},{
257,0}},['align-vertical-justify-start']={16898613509,{256,256},{514,514}},['power-off']={16898732262,{256,256},{257,257
}},['undo-2']={16898789303,{256,256},{257,514}},router={16898733415,{256,256},{514,257}},['tower-control']={16898788908,
{256,256},{514,0}},['git-branch']={16898672316,{256,256},{0,257}},shovel={16898734664,{256,256},{514,514}},share={
16898734421,{256,256},{514,257}},['wallet-cards']={16898790615,{256,256},{514,257}},['square-arrow-out-down-right']={
16898735593,{256,256},{257,514}},['circuit-board']={16898618049,{256,256},{514,514}},shield={16898734664,{256,256},{257,
0}},['bar-chart-2']={16898615143,{256,256},{257,0}},['cloud-snow']={16898618899,{256,256},{514,0}},['file-question']={
16898670367,{256,256},{0,257}},['arrow-big-up-dash']={16898613777,{256,256},{257,514}},['folder-closed']={16898671139,{
256,256},{0,257}},['smartphone-nfc']={16898735040,{256,256},{514,257}},network={16898730065,{256,256},{0,514}},[
'file-bar-chart']={16898669984,{256,256},{257,514}},['user-round-x']={16898790047,{256,256},{0,257}},['signal-low']={
16898734792,{256,256},{257,514}},['mail-question']={16898675156,{256,256},{257,257}},['clipboard-plus']={16898618392,{
256,256},{257,0}},['file-minus']={16898670241,{256,256},{514,0}},['list-end']={16898674482,{256,256},{257,514}},torus={
16898788908,{256,256},{0,0}},['arrow-down-left']={16898613869,{256,256},{257,514}},['chevrons-right']={16898617626,{256,
256},{0,514}},['file-badge-2']={16898669984,{256,256},{257,257}},['message-square-reply']={16898728402,{256,256},{257,0}
},['corner-down-right']={16898668288,{256,256},{0,257}},['gauge-circle']={16898672166,{256,256},{257,257}},['users-2']={
16898790259,{256,256},{257,0}},['lamp-wall-down']={16898673794,{256,256},{0,514}},['square-bottom-dashed-scissors']={
16898735664,{256,256},{514,257}},['repeat']={16898733146,{256,256},{257,514}},['ellipsis-vertical']={16898669772,{256,
256},{0,0}},snail={16898735175,{256,256},{257,0}},check={16898617411,{256,256},{257,0}},['square-parking']={16898736237,
{256,256},{514,0}},['align-horizontal-justify-end']={16898613353,{256,256},{514,0}},['mail-search']={16898675156,{256,
256},{0,514}},['align-vertical-distribute-end']={16898613509,{256,256},{257,257}},soup={16898735175,{256,256},{257,257}}
,airplay={16898612629,{256,256},{257,514}},pentagon={16898731419,{256,256},{514,514}},['rocking-chair']={16898733317,{
256,256},{514,257}},['between-horizontal-start']={16898615428,{256,256},{257,514}},['monitor-x']={16898729141,{256,256},
{0,514}},['octagon-pause']={16898730298,{256,256},{514,514}},['square-kanban']={16898736072,{256,256},{0,514}},[
'square-pen']={16898736237,{256,256},{257,257}},['rectangle-vertical']={16898733036,{256,256},{0,257}},[
'panels-right-bottom']={16898731166,{256,256},{257,257}},['gantt-chart']={16898672166,{256,256},{514,0}},octagon={
16898730417,{256,256},{257,0}},ticket={16898788789,{256,256},{0,257}},pocket={16898732061,{256,256},{0,514}},['link-2']=
{16898674482,{256,256},{0,257}},['train-front']={16898788908,{256,256},{514,514}},['spray-can']={16898735455,{256,256},{
514,514}},['arrow-up-0-1']={16898614275,{256,256},{257,257}},album={16898612819,{256,256},{514,514}},replace={
16898733317,{256,256},{0,0}},['move-right']={16898729752,{256,256},{0,0}},['hand-helping']={16898672829,{256,256},{0,257
}},['list-collapse']={16898674482,{256,256},{514,257}},gauge={16898672166,{256,256},{0,514}},store={16898736776,{256,256
},{514,514}},['circle-arrow-down']={16898617705,{256,256},{257,257}},['notebook-pen']={16898730065,{256,256},{514,514}},
['egg-fried']={16898669689,{256,256},{514,257}},ligature={16898674337,{256,256},{514,257}},['sticky-note']={16898736776,
{256,256},{514,257}},['corner-right-up']={16898668288,{256,256},{514,257}},['badge-help']={16898614945,{256,256},{514,0}
},['panel-top-inactive']={16898731166,{256,256},{0,0}},['user-round-plus']={16898790047,{256,256},{0,0}},[
'panel-left-close']={16898730821,{256,256},{514,257}},rewind={16898733317,{256,256},{514,0}},fuel={16898672004,{256,256}
,{257,0}},['divide-circle']={16898669271,{256,256},{0,514}},['square-arrow-out-up-right']={16898735664,{256,256},{0,0}},
['chevrons-down-up']={16898617626,{256,256},{0,0}},['message-square-text']={16898728402,{256,256},{514,0}},[
'user-round-search']={16898790047,{256,256},{257,0}},scan={16898733817,{256,256},{514,0}},['monitor-down']={16898728878,
{256,256},{514,257}},['play-circle']={16898731919,{256,256},{514,0}},['file-digit']={16898670072,{256,256},{257,514}},
slash={16898735040,{256,256},{0,0}},['split-square-vertical']={16898735455,{256,256},{514,257}},aperture={16898613699,{
256,256},{257,0}},['arrow-right-left']={16898614275,{256,256},{0,0}},['helping-hand']={16898673271,{256,256},{514,0}},[
'flask-conical-off']={16898670919,{256,256},{0,514}},['circle-gauge']={16898617884,{256,256},{514,514}},crosshair={
16898668482,{256,256},{514,257}},['move-down-right']={16898729572,{256,256},{0,514}},['text-search']={16898788479,{256,
256},{0,514}},['square-slash']={16898736398,{256,256},{0,514}},sandwich={16898733534,{256,256},{257,514}},factory={
16898669897,{256,256},{0,257}},['chef-hat']={16898617411,{256,256},{0,257}},['arrow-down-to-dot']={16898614020,{256,256}
,{257,257}},['image-plus']={16898673447,{256,256},{0,257}},['file-archive']={16898669984,{256,256},{0,0}},['signal-high'
]={16898734792,{256,256},{514,257}},inbox={16898673447,{256,256},{257,514}},['flip-horizontal-2']={16898670919,{256,256}
,{514,514}},['book-type']={16898616322,{256,256},{514,514}},['file-signature']={16898670367,{256,256},{514,257}},[
'align-horizontal-space-between']={16898613353,{256,256},{514,257}},['bookmark-minus']={16898616524,{256,256},{514,257}}
,['calendar-check']={16898616953,{256,256},{257,257}},['database-zap']={16898668755,{256,256},{257,257}},droplets={
16898669562,{256,256},{514,257}},boxes={16898616650,{256,256},{514,257}},['bell-electric']={16898615428,{256,256},{0,0}}
,['bar-chart']={16898615143,{256,256},{257,514}},['layout-list']={16898674182,{256,256},{257,257}},link={16898674482,{
256,256},{514,0}},['download-cloud']={16898669433,{256,256},{514,514}},['alarm-clock-plus']={16898612819,{256,256},{514,
0}},['circle-dollar-sign']={16898617884,{256,256},{0,257}},['activity-square']={16898612629,{256,256},{257,257}},[
'arrow-up-square']={16898614574,{256,256},{0,0}},['receipt-pound-sterling']={16898732855,{256,256},{257,257}},grab={
16898672599,{256,256},{514,257}},['align-center-horizontal']={16898613044,{256,256},{514,0}},undo={16898789451,{256,256}
,{0,0}},ratio={16898732665,{256,256},{514,514}},minimize={16898728878,{256,256},{0,0}},['user-square-2']={16898790047,{
256,256},{0,514}},heading={16898673115,{256,256},{0,257}},['panel-top-close']={16898731024,{256,256},{257,514}},[
'grip-horizontal']={16898672700,{256,256},{0,257}},['boom-box']={16898616650,{256,256},{257,0}},package={16898730641,{
256,256},{514,0}},['user-round-minus']={16898789825,{256,256},{514,514}},['file-audio-2']={16898669984,{256,256},{257,0}
},['align-end-horizontal']={16898613044,{256,256},{514,257}},mountain={16898729337,{256,256},{514,0}},[
'arrow-down-left-square']={16898613869,{256,256},{514,257}},['folder-kanban']={16898671263,{256,256},{0,257}},[
'octagon-x']={16898730417,{256,256},{0,0}},languages={16898673999,{256,256},{257,0}},['file-json-2']={16898670171,{256,
256},{257,257}},['alarm-clock-check']={16898612819,{256,256},{0,0}},['refresh-cw']={16898733146,{256,256},{257,0}},medal
={16898675673,{256,256},{0,0}},['beer-off']={16898615374,{256,256},{514,257}},['search-code']={16898734065,{256,256},{
257,514}},['square-parking-off']={16898736237,{256,256},{0,257}},['notebook-text']={16898730298,{256,256},{257,0}},[
'arrow-right-to-line']={16898614275,{256,256},{0,257}},['ticket-minus']={16898788660,{256,256},{514,257}},[
'test-tube-diagonal']={16898788248,{256,256},{514,514}},['rows-4']={16898733534,{256,256},{0,0}},['pencil-line']={
16898731419,{256,256},{0,514}},['door-open']={16898669433,{256,256},{514,257}},['arrow-down-circle']={16898613869,{256,
256},{514,0}},['pen-line']={16898731419,{256,256},{257,0}},file={16898670620,{256,256},{0,514}},['git-compare']={
16898672316,{256,256},{514,257}},['pocket-knife']={16898732061,{256,256},{257,257}},['book-copy']={16898616080,{256,256}
,{0,257}},['panel-left-inactive']={16898730821,{256,256},{514,514}},['car-front']={16898617249,{256,256},{257,0}},[
'align-start-horizontal']={16898613509,{256,256},{257,0}},['reply-all']={16898733317,{256,256},{257,0}},[
'cloud-moon-rain']={16898618763,{256,256},{257,514}},['clipboard-type']={16898618392,{256,256},{514,0}},['contact-2']={
16898619347,{256,256},{257,257}},['list-todo']={16898674572,{256,256},{514,257}},tablets={16898788033,{256,256},{257,0}}
,['pie-chart']={16898731819,{256,256},{0,0}},['list-start']={16898674572,{256,256},{0,514}},milestone={16898728659,{256,
256},{0,514}},['a-large-small']={16898612629,{256,256},{0,257}},ship={16898734664,{256,256},{514,0}},['percent-circle']=
{16898731539,{256,256},{0,0}},radiation={16898732504,{256,256},{514,514}},['code-2']={16898619015,{256,256},{0,257}},[
'tablet-smartphone']={16898787819,{256,256},{514,514}},['phone-forwarded']={16898731539,{256,256},{514,257}},[
'gallery-vertical']={16898672004,{256,256},{514,514}},['arrow-right-from-line']={16898614166,{256,256},{514,514}},webcam
={16898790996,{256,256},{0,0}},['square-power']={16898736398,{256,256},{257,0}},['circle-help']={16898617944,{256,256},{
0,0}},['bring-to-front']={16898616757,{256,256},{257,514}},archive={16898613699,{256,256},{257,514}},figma={16898669897,
{256,256},{514,514}},school={16898733817,{256,256},{514,257}},download={16898669562,{256,256},{0,0}},piano={16898731683,
{256,256},{0,514}},['line-chart']={16898674482,{256,256},{0,0}},folders={16898671684,{256,256},{0,257}},['mail-warning']
={16898675156,{256,256},{514,257}},vault={16898790259,{256,256},{514,514}},['pause-circle']={16898731301,{256,256},{0,
514}},['mic-2']={16898728402,{256,256},{514,514}},['chevrons-left-right']={16898617626,{256,256},{0,257}},redo={
16898733036,{256,256},{514,257}},['file-lock']={16898670241,{256,256},{257,0}},radar={16898732504,{256,256},{257,514}},[
'circle-fading-plus']={16898617884,{256,256},{257,514}},workflow={16898791187,{256,256},{514,0}},['undo-dot']={
16898789303,{256,256},{514,514}},target={16898788248,{256,256},{257,0}},['corner-left-down']={16898668288,{256,256},{514
,0}},['indent-increase']={16898673523,{256,256},{0,0}},drama={16898669562,{256,256},{0,257}},['arrow-down-up']={
16898614020,{256,256},{514,257}},baseline={16898615240,{256,256},{0,0}},martini={16898675359,{256,256},{514,257}},
contrast={16898619347,{256,256},{514,514}},['shield-ban']={16898734564,{256,256},{257,0}},syringe={16898787819,{256,256}
,{0,0}},['chevron-left-circle']={16898617509,{256,256},{0,0}},['book-check']={16898616080,{256,256},{257,0}},['nut-off']
={16898730298,{256,256},{0,514}},['book-lock']={16898616322,{256,256},{0,0}},['panel-right-inactive']={16898731024,{256,
256},{257,257}},['briefcase-medical']={16898616757,{256,256},{0,514}},bookmark={16898616650,{256,256},{0,0}},[
'heading-5']={16898673115,{256,256},{0,0}},['align-vertical-justify-end']={16898613509,{256,256},{257,514}},['hop-off']=
{16898673271,{256,256},{514,514}},warehouse={16898790791,{256,256},{257,257}},['plus-square']={16898732061,{256,256},{0,
257}},['drafting-compass']={16898669562,{256,256},{257,0}},['save-all']={16898733674,{256,256},{257,0}},['plus-circle']=
{16898732061,{256,256},{257,0}},['square-sigma']={16898736398,{256,256},{257,257}},['clipboard-signature']={16898618392,
{256,256},{0,257}},['fold-horizontal']={16898671019,{256,256},{514,257}},['notepad-text-dashed']={16898730298,{256,256},
{514,0}},['glass-water']={16898672599,{256,256},{0,0}},['book-headphones']={16898616080,{256,256},{0,514}},[
'credit-card']={16898668482,{256,256},{0,257}},['message-circle']={16898675863,{256,256},{0,0}},['square-pilcrow']={
16898736237,{256,256},{257,514}},radical={16898732665,{256,256},{0,0}},['tally-3']={16898788033,{256,256},{514,257}},[
'panel-bottom-open']={16898730821,{256,256},{257,257}},['kanban-square-dashed']={16898673616,{256,256},{514,0}},[
'book-audio']={16898616080,{256,256},{0,0}},['file-search-2']={16898670367,{256,256},{257,257}},['receipt-russian-ruble'
]={16898732855,{256,256},{0,514}},['square-arrow-up-left']={16898735664,{256,256},{0,257}},['locate-fixed']={16898674684
,{256,256},{0,514}},['clock-9']={16898618583,{256,256},{514,514}},pen={16898731419,{256,256},{257,257}},['navigation-2']
={16898730065,{256,256},{0,257}},['candy-cane']={16898617146,{256,256},{257,257}},['book-open']={16898616322,{256,256},{
0,514}},['user-check-2']={16898789644,{256,256},{0,514}},['gamepad-2']={16898672166,{256,256},{0,0}},['badge-info']={
16898614945,{256,256},{0,514}},wheat={16898790996,{256,256},{0,514}},['roller-coaster']={16898733317,{256,256},{257,514}
},['arrow-down-right-square']={16898614020,{256,256},{257,0}},['shield-minus']={16898734564,{256,256},{0,514}},
thermometer={16898788660,{256,256},{0,257}},dessert={16898668755,{256,256},{257,514}},eclipse={16898669689,{256,256},{0,
514}},church={16898617705,{256,256},{0,0}},combine={16898619182,{256,256},{0,514}},cylinder={16898668755,{256,256},{0,
257}},['badge-japanese-yen']={16898614945,{256,256},{514,257}},['calendar-plus-2']={16898617053,{256,256},{514,0}},[
'receipt-text']={16898732855,{256,256},{257,514}},film={16898670620,{256,256},{257,514}},['book-down']={16898616080,{256
,256},{257,257}},asterisk={16898614574,{256,256},{514,257}},cable={16898616879,{256,256},{514,514}},['file-output']={
16898670241,{256,256},{0,514}},['disc-album']={16898669271,{256,256},{514,0}},['percent-square']={16898731539,{256,256},
{0,257}},['arrow-down-0-1']={16898613869,{256,256},{0,0}},captions={16898617249,{256,256},{0,0}},diameter={16898668755,{
256,256},{514,514}},bone={16898615799,{256,256},{257,514}},['umbrella-off']={16898789303,{256,256},{257,257}},[
'badge-alert']={16898614755,{256,256},{257,514}},flashlight={16898670919,{256,256},{257,257}},['folder-pen']={
16898671463,{256,256},{0,0}},cross={16898668482,{256,256},{0,514}},['badge-dollar-sign']={16898614945,{256,256},{257,0}}
,['ice-cream-bowl']={16898673358,{256,256},{0,514}},worm={16898791187,{256,256},{257,257}},['square-arrow-down-left']={
16898735593,{256,256},{0,257}},['share-2']={16898734421,{256,256},{0,514}},['circle-arrow-out-down-right']={16898617705,
{256,256},{257,514}},['ear-off']={16898669689,{256,256},{257,0}},wifi={16898790996,{256,256},{514,514}},[
'message-square-off']={16898675863,{256,256},{257,514}},['tv-2']={16898789153,{256,256},{514,514}},fish={16898670775,{
256,256},{0,514}},sliders={16898735040,{256,256},{257,257}},['stretch-horizontal']={16898736967,{256,256},{0,0}},
currency={16898668755,{256,256},{257,0}},coffee={16898619015,{256,256},{257,514}},['message-circle-reply']={16898675752,
{256,256},{514,257}},route={16898733415,{256,256},{0,514}},['triangle-right']={16898789153,{256,256},{514,0}},[
'folder-clock']={16898671139,{256,256},{257,0}},['circle-off']={16898617944,{256,256},{0,257}},['message-square-plus']={
16898675863,{256,256},{514,514}},type={16898789303,{256,256},{514,0}},webhook={16898790996,{256,256},{0,257}},[
'candlestick-chart']={16898617146,{256,256},{514,0}},phone={16898731683,{256,256},{0,257}},['package-2']={16898730417,{
256,256},{0,514}},['chevrons-left']={16898617626,{256,256},{514,0}},['pointer-off']={16898732061,{256,256},{257,514}},
turtle={16898789153,{256,256},{257,514}},camera={16898617146,{256,256},{0,257}},['thermometer-snowflake']={16898788660,{
256,256},{0,0}},clipboard={16898618392,{256,256},{0,514}},['send-horizontal']={16898734242,{256,256},{0,257}},[
'bluetooth-searching']={16898615799,{256,256},{0,257}},['arrow-up-to-line']={16898614574,{256,256},{257,0}},['wrap-text'
]={16898791187,{256,256},{0,514}},['file-check-2']={16898670072,{256,256},{0,0}},['badge-percent']={16898614945,{256,256
},{514,514}},shuffle={16898734792,{256,256},{514,0}},refrigerator={16898733146,{256,256},{0,257}},['rows-3']={
16898733415,{256,256},{514,514}},sigma={16898734792,{256,256},{0,514}},['milk-off']={16898728659,{256,256},{514,257}},[
'file-check']={16898670072,{256,256},{257,0}},['pin-off']={16898731819,{256,256},{0,514}},['clock-1']={16898618392,{256,
256},{514,257}},['file-heart']={16898670171,{256,256},{257,0}},beaker={16898615240,{256,256},{514,514}},space={
16898735175,{256,256},{0,514}},users={16898790259,{256,256},{514,0}},['shield-question']={16898734564,{256,256},{514,514
}},['arrow-up-circle']={16898614275,{256,256},{257,514}},['corner-up-left']={16898668288,{256,256},{257,514}},['clock-6'
]={16898618583,{256,256},{0,514}},['layout-dashboard']={16898674182,{256,256},{0,257}},['key-round']={16898673616,{256,
256},{514,257}},headphones={16898673115,{256,256},{514,0}},tv={16898789303,{256,256},{0,0}},['brain-circuit']={
16898616757,{256,256},{0,0}},['bar-chart-horizontal-big']={16898615143,{256,256},{0,514}},rss={16898733534,{256,256},{0,
257}},['file-stack']={16898670469,{256,256},{0,0}},['at-sign']={16898614574,{256,256},{257,514}},code={16898619015,{256,
256},{257,257}},['calendar-minus']={16898617053,{256,256},{257,0}},music={16898730065,{256,256},{0,0}},handshake={
16898672829,{256,256},{514,257}},['graduation-cap']={16898672599,{256,256},{257,514}},tornado={16898788789,{256,256},{
514,514}},['copy-plus']={16898619423,{256,256},{257,257}},stamp={16898736597,{256,256},{257,514}},cherry={16898617411,{
256,256},{514,0}},shrink={16898734792,{256,256},{257,0}},['circle-arrow-out-up-right']={16898617803,{256,256},{0,0}},meh
={16898675673,{256,256},{514,0}},['search-check']={16898734065,{256,256},{514,257}},crop={16898668482,{256,256},{257,257
}},['columns-2']={16898619182,{256,256},{257,0}},['mouse-pointer-square']={16898729337,{256,256},{257,514}},[
'indent-decrease']={16898673447,{256,256},{514,514}},['align-center-vertical']={16898613044,{256,256},{257,257}},[
'wand-2']={16898790791,{256,256},{257,0}},anvil={16898613699,{256,256},{0,0}},['align-start-vertical']={16898613509,{256
,256},{0,257}},['cloud-fog']={16898618763,{256,256},{257,257}},accessibility={16898612629,{256,256},{514,0}},layers={
16898674182,{256,256},{257,0}},['percent-diamond']={16898731539,{256,256},{257,0}},['package-check']={16898730417,{256,
256},{514,257}},['chevron-first']={16898617411,{256,256},{257,514}},pencil={16898731419,{256,256},{257,514}},[
'database-backup']={16898668755,{256,256},{514,0}},['list-x']={16898674684,{256,256},{0,0}},shapes={16898734421,{256,256
},{257,257}},['move-down']={16898729572,{256,256},{514,257}},['corner-up-right']={16898668288,{256,256},{514,514}},
computer={16898619347,{256,256},{0,0}},pin={16898731819,{256,256},{514,257}},['phone-off']={16898731683,{256,256},{0,0}}
,['clipboard-x']={16898618392,{256,256},{257,257}},fullscreen={16898672004,{256,256},{0,257}},[
'align-horizontal-distribute-start']={16898613353,{256,256},{257,0}},['redo-dot']={16898733036,{256,256},{0,514}},[
'cloud-moon']={16898618763,{256,256},{514,514}},['stretch-vertical']={16898736967,{256,256},{257,0}},[
'message-square-warning']={16898728402,{256,256},{257,257}},['file-plus']={16898670367,{256,256},{257,0}},[
'git-pull-request-arrow']={16898672450,{256,256},{257,0}},guitar={16898672700,{256,256},{514,257}},tangent={16898788248,
{256,256},{0,0}},['bell-dot']={16898615374,{256,256},{514,514}},['panel-bottom']={16898730821,{256,256},{0,514}},[
'flame-kindling']={16898670919,{256,256},{257,0}},['table-2']={16898787819,{256,256},{257,0}},[
'align-horizontal-space-around']={16898613353,{256,256},{0,514}},server={16898734421,{256,256},{257,0}},[
'briefcase-business']={16898616757,{256,256},{257,257}},diamond={16898669042,{256,256},{257,0}},blinds={16898615570,{256
,256},{257,514}},weight={16898790996,{256,256},{514,0}},candy={16898617146,{256,256},{514,257}},['volume-1']={
16898790615,{256,256},{0,0}},['table-properties']={16898787819,{256,256},{0,514}},['git-fork']={16898672316,{256,256},{
257,514}},recycle={16898733036,{256,256},{514,0}},['mountain-snow']={16898729337,{256,256},{0,257}},luggage={16898674825
,{256,256},{514,257}},['divide-square']={16898669271,{256,256},{514,257}},['folder-minus']={16898671263,{256,256},{0,514
}},['phone-outgoing']={16898731683,{256,256},{257,0}},['smartphone-charging']={16898735040,{256,256},{0,514}},banknote={
16898615143,{256,256},{0,0}},['train-track']={16898789012,{256,256},{0,0}},['folder-up']={16898671463,{256,256},{514,514
}},['circle-percent']={16898617944,{256,256},{514,257}},['bell-plus']={16898615428,{256,256},{514,0}},fan={16898669897,{
256,256},{514,0}},['disc-2']={16898669271,{256,256},{257,0}},['git-pull-request-draft']={16898672450,{256,256},{0,514}},
coins={16898619182,{256,256},{0,0}},['square-divide']={16898736072,{256,256},{0,0}},scroll={16898734065,{256,256},{0,514
}},['circle-arrow-right']={16898617803,{256,256},{257,0}},['candy-off']={16898617146,{256,256},{0,514}},['square-pi']={
16898736237,{256,256},{514,257}},['arrow-left-right']={16898614166,{256,256},{514,0}},['lightbulb-off']={16898674337,{
256,256},{257,514}},['panels-top-left']={16898731166,{256,256},{0,514}},['move-up-right']={16898729752,{256,256},{0,257}
},['message-square-share']={16898728402,{256,256},{0,257}},annoyed={16898613613,{256,256},{257,514}},['test-tube']={
16898788479,{256,256},{0,0}},['user-circle']={16898789644,{256,256},{514,514}},['cooking-pot']={16898619423,{256,256},{
257,0}},['case-lower']={16898617249,{256,256},{514,257}},['alarm-clock-minus']={16898612819,{256,256},{257,0}},[
'square-user']={16898736597,{256,256},{0,257}},square={16898736597,{256,256},{257,257}},['mail-open']={16898675156,{256,
256},{0,257}},['square-function']={16898736072,{256,256},{514,0}},['arrow-up-left-from-circle']={16898614410,{256,256},{
0,257}},variable={16898790259,{256,256},{257,514}},['arrow-up-right-square']={16898614410,{256,256},{257,514}},[
'badge-indian-rupee']={16898614945,{256,256},{257,257}}}}end)()end,function()local b,c,d=a(3)local e return(function(...
)return{PackageVersion='0.1.3',LucideVersion='0.363.0'}end)()end},{{1,2,{'Lucide'},{{2,2,{'Icons'}},{3,2,{'VersionInfo'}
}}}},'0.4.1','WaxRuntime',string,task,setmetatable,error,next,table,unpack,coroutine,script,type,require,pcall,tostring,
tonumber,_VERSION local v,w,x,y,z,A,B=k.insert,k.remove,k.freeze or function(v)return v end,m.wrap,f.sub,f.match,f.
gmatch if t and z(t,1,4)=='Lune'then local C,D=q(p,'@lune/task')if C and D then g=D end end local C=g and g.defer local
D,E,F,G,H,I,J,K,L=C or function(D,...)y(D)(...)end,{[1]='Folder',[2]='ModuleScript',[3]='Script',[4]='LocalScript',[5]=
'StringValue'},{},{},{},{},{},{},{}local M,N={GetFullName={{},function(M)local N,O=M.Name,M.Parent while O do N=O.Name..
'.'..N O=O.Parent end return N end},GetChildren={{},function(M)local N={}for O in j,L[M]do v(N,O)end return N end},
GetDescendants={{},function(M)local N={}for O in j,L[M]do v(N,O)for P,Q in j,O:GetDescendants()do v(N,Q)end end return N
end},FindFirstChild={{'string','boolean?'},function(M,N,O)local P=L[M]for Q in j,P do if Q.Name==N then return Q end end
if O then for R in j,P do return R:FindFirstChild(N,true)end end end},FindFirstAncestor={{'string'},function(M,N)local O
=M.Parent while O do if O.Name==N then return O end O=O.Parent end end},WaitForChild={{'string','number?'},function(M,N)
return M:FindFirstChild(N)end}},{}for O,P in j,M do local Q,R,S=P[1],P[2],{}for T,U in j,Q do local V,W=A(U,
'^([^%?]+)(%??)')S[T]={V,W}end N[O]=function(V,...)if not L[V]then i("Expected ':' not '.' calling member function "..O,
2)end local W={...}for X,Y in j,S do local Z=W[X]local _,aa,ab=o(Z),Y[1],Y[2]if Z==nil and not ab then i('Argument '..Z
..' missing or nil',3)end if aa~='any'and _~=aa and not(_=='nil'and ab)then i('Argument '..X..' expects type "'..aa..
'", got "'.._..'"',2)end end return R(V,...)end end local function aa(ab,Q,R)local S,T=(h({},{__mode='k'}))
local function U(V)i(V..' is not a valid (virtual) member of '..ab..' "'..Q..'"',3)end local function V(W)i(
'Unable to assign (virtual) property '..W..'. Property is read only',3)end local W,X={},{}X.__metatable=false X.__index=
function(Y,Z)if Z=='ClassName'then return ab elseif Z=='Name'then return Q elseif Z=='Parent'then return R elseif ab==
'StringValue'and Z=='Value'then return T else local _=N[Z]if _ then return _ end end for _ in j,S do if _.Name==Z then
return _ end end U(Z)end X.__newindex=function(Y,Z,_)if Z=='ClassName'then V(Z)elseif Z=='Name'then Q=_ elseif Z==
'Parent'then if _==W then return end if R~=nil then L[R][W]=nil end R=_ if _~=nil then L[_][W]=true end elseif ab==
'StringValue'and Z=='Value'then T=_ else U(Z)end end X.__tostring=function()return Q end h(W,X)L[W]=S if R~=nil then L[R
][W]=true end return W end local function ab(Q,R)local S,T,U,V=Q[1],Q[2],Q[3],Q[4]local W=E[T]local X=U and w(U,1)or W
local Y=aa(W,X,R)F[S]=Y if U then for Z,_ in j,U do Y[Z]=_ end end if V then for Z,_ in j,V do ab(_,Y)end end return Y
end local Q=aa('Folder','['..e..']')for R,S in j,c do ab(S,Q)end for T,U in j,b do local V=F[T]G[V]=U H[V]=T local W=V.
ClassName if W=='LocalScript'or W=='Script'then v(J,V)end end local function V(W)local X,Y=W.ClassName,I[W]if Y and X==
'ModuleScript'then return l(Y)end local Z=G[W]local function _(ac)ac=r(ac)local ad,ae,af=W:GetFullName(),A(ac,
'[^:]+:(%d+): (.+)')if not ae or not u then return ad..':*: '..(af or ac)end ae=s(ae)local ag=H[W]local ah=u[ag]local ai
=ae-ah+1 if ai<0 then ai='?'end return ad..':'..ai..': '..af end if X=='LocalScript'or X=='Script'then local ac,ad=q(Z)
if not ac then i(_(ad),0)end else local ac={q(Z)}local ad=w(ac,1)if not ad then local ae=w(ac,1)i(_(ae),0)end I[W]=ac
return l(ac)end end function a(ac)local ad=F[ac]local function ae(af,...)local ag={q(af,...)}local ah=w(ag,1)if not ah
then i(ag[1],3)end return l(ag)end local af=x(h({},{__index=K,__newindex=function(af,ag,ah)K[ag]=ah end,__len=function()
return#K end,__iter=function()return j,K end}))local ag,ah=x{version=d,envname=e,shared=af,script=n,require=p},ad
local function ai(W,...)local X,Y,Z=o(W),'Attempted to call require with a non-ModuleScript',
'Attempted to call require with self'if X=='table'and L[W]then if W.ClassName~='ModuleScript'then i(Y,2)elseif W==ad
then i(Z,2)end return V(W)elseif X=='string'and z(W,1,1)~='@'then if#W==0 then i(
'Attempted to call require with empty string',2)end local _=ad if z(W,1,1)=='/'then _=Q elseif z(W,1,2)=='./'then W=z(W,
3)end local aj for ak in B(W,'([^/]*)/?')do local al=ak if ak=='..'then al='Parent'end if al~=''then local am=_:
FindFirstChild(al)if not am then local an=_.Parent if an then am=an:FindFirstChild(al)end end if am then _=am elseif ak
~=aj and ak~='init'and ak~='init.server'and ak~='init.client'then i('Virtual script path "'..W..'" not found',2)end end
aj=ak end if _.ClassName~='ModuleScript'then i(Y,2)elseif _==ad then i(Z,2)end return V(_)end return ae(p,W,...)end
return ag,ah,ai end for ac,ad in j,J do D(V,ad)end return V(Q:GetChildren()[1])

end)()
-- ui_elerium.lua — интерфейс на библиотеке Elerium (та же, что в атласе).
-- Собирается в dist/atlas.lua: Elerium + Lucide + этот файл.

local VERSION = "0.1.1"

local Players = game:GetService("Players")
local LP = Players.LocalPlayer

local G = (getgenv and getgenv()) or _G
G.atlasRun = true

local S = { threads = {} }

local function loop(key, enabled, fn)
    if S.threads[key] then task.cancel(S.threads[key]) S.threads[key] = nil end
    if not enabled then return end
    S.threads[key] = task.spawn(fn)
end

-- ===== игровые помощники =====
local function getChar()
    local ch = LP.Character
    if not ch then return nil end
    local hum = ch:FindFirstChildOfClass("Humanoid")
    local hrp = ch:FindFirstChild("HumanoidRootPart")
    if hum and hum.Health > 0 and hrp then return ch, hum, hrp end
    return nil
end

local function teleport(cf)
    local _, _, hrp = getChar()
    if not hrp or not cf then return false end
    hrp.CFrame = cf
    pcall(function() hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0) end)
    return true
end

local function findHive()
    for _, fname in ipairs({ "Honeycombs", "Hives", "HiveModels" }) do
        local folder = workspace:FindFirstChild(fname)
        if folder then
            for _, hive in ipairs(folder:GetChildren()) do
                local owner = hive:FindFirstChild("Owner")
                if owner and owner.Value == LP then return hive end
                if hive.Name == tostring(LP.UserId) or hive.Name == LP.Name then return hive end
            end
        end
    end
    return nil
end

local function hiveSpot(hive)
    if not hive then return nil end
    local sp = hive:FindFirstChild("SpawnPos")
    if sp and sp:IsA("CFrameValue") then return sp.Value end
    if hive:IsA("BasePart") then return hive.CFrame end
    if hive.PrimaryPart then return hive.PrimaryPart.CFrame end
    return nil
end

local function fieldCenter(name)
    local zones = workspace:FindFirstChild("FlowerZones")
    local zone = zones and zones:FindFirstChild(name)
    if not zone then zone = workspace:FindFirstChild(name) end
    if not zone then return nil end
    local pos = zone.Position
    return CFrame.new(pos.X, pos.Y + 5, pos.Z)
end

local function stats()
    local cs = LP:FindFirstChild("CoreStats")
    local function val(n)
        local v = cs and cs:FindFirstChild(n)
        return v and v.Value or 0
    end
    return { honey = val("Honey"), pollen = val("Pollen"), capacity = val("Capacity") }
end

local function events()
    return game:GetService("ReplicatedStorage"):FindFirstChild("Events")
end

local function fireEvent(name, ...)
    local args = { ... }
    local ev = events()
    local node = ev and ev:FindFirstChild(name)
    if not node then return false end
    local ok = pcall(function() node:FireServer(table.unpack(args)) end)
    return ok
end

local function returnToHive()
    local hive = findHive()
    if not hive then print("[atlas] свой улей не найден") return false end
    local spot = hiveSpot(hive)
    if not spot then print("[atlas] у улья нет SpawnPos") return false end
    teleport(spot * CFrame.new(0, 3, 0))
    print("[atlas] вернулся к улью " .. hive.Name)
    return true
end

-- ===== окно =====
local Window, WindowGui = library:AddWindow("atlas lite " .. VERSION, {
    main_color = Color3.fromRGB(41, 74, 122),
    min_size = Vector2.new(700, 460),
    can_resize = true,
    toggle_key = Enum.KeyCode.RightShift,
})

-- ===== раскладка: разделы слева, кнопка свернуть справа =====
local sideBar = WindowGui:FindFirstChild("TabSelection")
local tabStrip = sideBar and sideBar:FindFirstChild("TabButtons")

do
    local bar = WindowGui:FindFirstChild("Bar")
    local toggle = bar and bar:FindFirstChild("Toggle")
    if toggle then
        toggle.Position = UDim2.new(1, -26, 0, -2)
        toggle.Size = UDim2.new(0, 20, 0, 20)
        toggle.ZIndex = 10
    end

    if sideBar then
        sideBar.Position = UDim2.new(0, 10, 0, 32)
        sideBar.Size = UDim2.new(0, 150, 1, -44)
        sideBar.ZIndex = 2
    end

    if tabStrip then
        -- свою копию UIListLayout: чужую Elerium пересоздаёт и ставит горизонтально
        for _, c in ipairs(tabStrip:GetChildren()) do
            if c:IsA("UIListLayout") then c:Destroy() end
        end

        local layout = Instance.new("UIListLayout")
        layout.FillDirection = Enum.FillDirection.Vertical
        layout.SortOrder = Enum.SortOrder.LayoutOrder
        layout.Padding = UDim.new(0, 2)
        layout.Parent = tabStrip

        tabStrip.Size = UDim2.new(1, -8, 1, 0)
        tabStrip.Position = UDim2.new(0, 4, 0, 4)
    end

    local content = WindowGui:FindFirstChild("Tabs")
    if content then
        content.Position = UDim2.new(0, 168, 0, 32)
        content.Size = UDim2.new(1, -178, 1, -42)
    end
end

-- ===== реестр функций для поиска =====
local FEATURES = {}

local function feature(tab, section, name, action)
    table.insert(FEATURES, { tab = tab, section = section, name = name, action = action })
end

-- ===== Search =====
local searchTab = Window:AddTab("Search")

-- ===== Home =====
local homeTab = Window:AddTab("Home")
homeTab:AddLabel("Игрок: " .. tostring(LP.Name))

local backButton = homeTab:AddButton("Вернуться к улью", function() returnToHive() end)
feature(homeTab, "Home", "Вернуться к улью", returnToHive)

local honeyText = homeTab:AddLabel("Honey: —")
local pollenText = homeTab:AddLabel("Pollen: — / —")
local hiveText = homeTab:AddLabel("Улей: —")

task.spawn(function()
    while G.atlasRun do
        local st = stats()
        local hive = findHive()
        pcall(function()
            honeyText.Text = "Honey: " .. string.format("%d", math.floor(tonumber(st.honey) or 0))
            pollenText.Text = string.format("Pollen: %d / %d",
                math.floor(tonumber(st.pollen) or 0), math.floor(tonumber(st.capacity) or 0))
            hiveText.Text = "Улей: " .. (hive and hive.Name or "не найден")
        end)
        task.wait(1)
    end
end)

-- ===== Farming =====
local farmTab = Window:AddTab("Farming")

local fieldDrop = farmTab:AddDropdown("Field", function(v) S.field = v end)
for _, f in ipairs({ "Pine Tree Forest", "Dandelion Field", "Mushroom Field", "Blue Flower Field",
                     "Sunflower Field", "Clover Field", "Cactus Field", "Pepper Patch" }) do
    fieldDrop:Add(f)
end
S.field = "Pine Tree Forest"

farmTab:AddSwitch("Autofarm", function(on)
    loop("autofarm", on, function()
        while G.atlasRun do
            local cf = fieldCenter(S.field)
            if cf then teleport(cf) end
            pcall(function() fireEvent("ToolCollect") end)
            task.wait(0.35)
        end
    end)
end)
feature(farmTab, "Farming", "Autofarm")

farmTab:AddSwitch("Auto Sprinkler", function(on)
    loop("sprinkler", on, function()
        while G.atlasRun do
            if not fireEvent("PlayerActivesCommand", { Name = "Sprinkler Builder" }) then
                print("[atlas] PlayerActivesCommand недоступен")
                break
            end
            task.wait(5)
        end
    end)
end)
feature(farmTab, "Farming", "Auto Sprinkler")

farmTab:AddSwitch("Auto Dig", function() end) -- FILL: механика Dig не подтверждена
feature(farmTab, "Farming", "Auto Dig")

local sproutFolder = farmTab:AddFolder("Sprout Settings")
sproutFolder:AddSwitch("Farm Sprouts", function(on)
    loop("sprouts", on, function()
        while G.atlasRun do
            local sprouts = workspace:FindFirstChild("Sprouts")
            local _, _, hrp = getChar()
            if sprouts and hrp then
                for _, s in ipairs(sprouts:GetChildren()) do
                    if not G.atlasRun then break end
                    if s.Name == "Sprout" then
                        pcall(function() teleport(s.CFrame) end)
                        task.wait(0.15)
                    end
                end
            end
            task.wait(0.4)
        end
    end)
end)
feature(farmTab, "Sprout Settings", "Farm Sprouts")

sproutFolder:AddSwitch("Auto Plant Sprouts", function() end)
feature(farmTab, "Sprout Settings", "Auto Plant Sprouts")
sproutFolder:AddSwitch("Plant During Day Only", function() end)
feature(farmTab, "Sprout Settings", "Plant During Day Only")
sproutFolder:AddSwitch("Plant During Night Only", function() end)
feature(farmTab, "Sprout Settings", "Plant During Night Only")

local convertFolder = farmTab:AddFolder("Convert Settings")
convertFolder:AddSwitch("Авто-конверт", function(on)
    loop("convert", on, function()
        while G.atlasRun do
            local st = stats()
            if st.capacity > 0 and st.pollen >= st.capacity * 0.95 then
                if returnToHive() then
                    if fireEvent("PlayerHiveCommand", "ToggleHoneyMaking") then
                        print("[atlas] конвертация запущена")
                        task.wait(3)
                    else
                        print("[atlas] PlayerHiveCommand недоступен")
                        break
                    end
                end
            end
            task.wait(2)
        end
    end)
end)
feature(farmTab, "Convert Settings", "Авто-конверт")

-- ===== пустые разделы =====
local EMPTY = { "Combat", "Quests", "Planters", "Toys", "Webhook", "Config", "Debug" }
for _, name in ipairs(EMPTY) do
    local t = Window:AddTab(name)
    t:AddLabel(name .. " — раздел пуст")
end

-- ===== поиск по функциям =====
local searchResults = {}

local function clearResults()
    for _, b in ipairs(searchResults) do
        if b then b:Destroy() end
    end
    searchResults = {}
end

local function runSearch(query)
    clearResults()
    query = string.lower(tostring(query or ""))

    local shown = 0
    for _, f in ipairs(FEATURES) do
        local name = string.lower(f.name)
        local section = string.lower(f.section)
        if query == "" or string.find(name, query, 1, true) or string.find(section, query, 1, true) then
            local label = f.section .. " · " .. f.name
            local button = searchTab:AddButton(label, function()
                f.tab:Show()
                if f.action then pcall(f.action) end
            end)
            table.insert(searchResults, button)
            shown = shown + 1
        end
    end

    if shown == 0 then
        local none = searchTab:AddLabel("Ничего не найдено: " .. tostring(query))
        table.insert(searchResults, none)
    end
end

searchTab:AddLabel("Поиск по функциям")
local searchBox = searchTab:AddTextBox("Название функции…", nil, { clear = false })
searchBox.Changed:Connect(function(prop)
    if prop == "Text" then runSearch(searchBox.Text) end
end)
runSearch("")

-- ===== вкладки: на всю ширину сайдбара, отступ под иконку =====
-- Elerium сам пересчитывает размер кнопки в show() на каждом клике:
-- UDim2.new(0, AbsoluteSize.X, 0, 20) — то есть фиксирует ширину в пикселях.
-- Поэтому свои размеры ставим после Show() и возвращаем после каждого клика.
local function styleTab(button)
    button.Size = UDim2.new(1, -8, 0, button.Size.Y.Offset)
    button.TextXAlignment = Enum.TextXAlignment.Left

    if not button:FindFirstChild("AtlasPad") then
        local padding = Instance.new("UIPadding")
        padding.Name = "AtlasPad"
        padding.PaddingLeft = UDim.new(0, 26)
        padding.Parent = button
    end
end

local function tabButtonsList()
    local out = {}
    if not tabStrip then return out end
    for _, b in ipairs(tabStrip:GetChildren()) do
        if b:IsA("TextButton") then table.insert(out, b) end
    end
    return out
end

local function restyleAll()
    for _, b in ipairs(tabButtonsList()) do styleTab(b) end
end

local function applyIcon(tabName, iconName)
    local asset = Lucide.GetAsset(iconName, 48)
    for _, button in ipairs(tabButtonsList()) do
        if button.Text == tabName then
            local icon = button:FindFirstChild("AtlasIcon")
            if icon then return icon end
            icon = Instance.new("ImageLabel")
            icon.Name = "AtlasIcon"
            icon.Image = asset.Url
            icon.ImageRectSize = asset.ImageRectSize
            icon.ImageRectOffset = asset.ImageRectOffset
            icon.Size = UDim2.new(0, 14, 0, 14)
            icon.Position = UDim2.new(0, 7, 0, 3)
            icon.BackgroundTransparency = 1
            icon.ImageColor3 = Color3.fromRGB(200, 203, 208)
            icon.ZIndex = button.ZIndex + 5
            icon.Parent = button
            return icon
        end
    end
end

local TAB_ICONS = {
    { "Search",   "search" },
    { "Home",     "home" },
    { "Farming",  "sprout" },
    { "Combat",   "swords" },
    { "Quests",   "scroll-text" },
    { "Planters", "flower-2" },
    { "Toys",     "puzzle" },
    { "Webhook",  "webhook" },
    { "Config",   "settings" },
    { "Debug",    "bug" },
}

-- Elerium не показывает ни одну вкладку до клика — окно открывается пустым.
homeTab:Show()

-- ждём кадр: до него AbsoluteSize ещё нулевой и show() затирает ширину
task.delay(0.2, function()
    if not tabStrip then return end
    restyleAll()
    for _, entry in ipairs(TAB_ICONS) do
        local ok, err = pcall(applyIcon, entry[1], entry[2])
        if not ok then warn("[atlas] иконка " .. entry[1] .. ": " .. tostring(err)) end
    end

    for _, button in ipairs(tabButtonsList()) do
        button.MouseButton1Click:Connect(function()
            task.delay(0.15, restyleAll)
        end)
    end
end)

print("[atlas] " .. VERSION .. " на Elerium запущен")
