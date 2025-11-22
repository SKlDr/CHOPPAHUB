local Globals = {}
Globals.Services = {}
local Cache = {}

Globals.Services = setmetatable({}, {
	__index = function(_, Service)
		if not Cache[Service] then
			Cache[Service] = cloneref(game:GetService(Service))
		end
		return Cache[Service]
	end,
})

local Players = Globals.Services.Players
local RunService = Globals.Services.RunService
local UserInputService = Globals.Services.UserInputService
local TextService = Globals.Services.TextService

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = PlayerGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local background = Instance.new("Frame")
background.Name = "background"
background.Parent = ScreenGui
background.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
background.Position = UDim2.new(0.39, 0, 0.33, 0)
background.Size = UDim2.new(0.30, 0, 0.42, 0)
background.BorderSizePixel = 0

local UICorner = Instance.new("UICorner", background)
UICorner.CornerRadius = UDim.new(0, 6)

local glow = Instance.new("ImageLabel")
glow.Name = "glow"
glow.Parent = background
glow.BackgroundTransparency = 1
glow.Position = UDim2.new(-0.05, 0, -0.05, 0)
glow.Size = UDim2.new(1.1, 0, 1.1, 0)
glow.ZIndex = -1
glow.Image = "rbxassetid://18245826428"
glow.ImageColor3 = Color3.fromRGB(236, 23, 255)
glow.ImageTransparency = 0.59

local choppa = Instance.new("ImageLabel")
choppa.Name = "choppa"
choppa.Parent = background
choppa.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
choppa.BorderSizePixel = 0
choppa.Position = UDim2.new(0.015, 0, 0.13, 0)
choppa.Size = UDim2.new(0.97, 0, 0.85, 0)
choppa.Image = "rbxassetid://6801402225"
choppa.ImageTransparency = 0

local choppaCorner = Instance.new("UICorner", choppa)
choppaCorner.CornerRadius = UDim.new(0, 4)

local Main_Holder = Instance.new("Frame")
Main_Holder.Name = "Main_Holder"
Main_Holder.Parent = background
Main_Holder.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
Main_Holder.BorderSizePixel = 0
Main_Holder.Position = UDim2.new(0.015, 0, 0.017, 0)
Main_Holder.Size = UDim2.new(0.97, 0, 0.098, 0)

local mainCorner = Instance.new("UICorner", Main_Holder)
mainCorner.CornerRadius = UDim.new(0, 4)

local TextLabel = Instance.new("TextLabel")
TextLabel.Parent = Main_Holder
TextLabel.BackgroundTransparency = 1
TextLabel.Size = UDim2.new(0.44, 0, 0.41, 0)
TextLabel.Font = Enum.Font.Ubuntu
TextLabel.Text = "CHOPPAHOOK PRIVATE V5"
TextLabel.TextColor3 = Color3.fromRGB(217, 0, 255)
TextLabel.TextSize = 19

local TextLabel2 = Instance.new("TextLabel")
TextLabel2.Parent = Main_Holder
TextLabel2.BackgroundTransparency = 1
TextLabel2.Position = UDim2.new(0, 0, 0.59, 0)
TextLabel2.Size = UDim2.new(0.28, 0, 0.22, 0)
TextLabel2.Font = Enum.Font.Ubuntu
TextLabel2.Text = "CHOPPABOT ON TOP"
TextLabel2.TextColor3 = Color3.fromRGB(217, 0, 255)
TextLabel2.TextSize = 15

local Holder = Instance.new("Frame")
Holder.Name = "Holder"
Holder.Parent = Main_Holder
Holder.BackgroundTransparency = 1
Holder.Position = UDim2.new(0.5, 0, 0, 0)
Holder.Size = UDim2.new(0.5, 0, 1, 0)

local UIListLayout = Instance.new("UIListLayout", Holder)
UIListLayout.FillDirection = Enum.FillDirection.Horizontal
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
UIListLayout.Padding = UDim.new(0, 15)

local selections = {}

local function CreateTab(name, s_color, o_color)
	local element = Instance.new("TextButton")
	element.Name = name
	element.Parent = Holder
	element.BackgroundColor3 = o_color
	element.BorderSizePixel = 0
	element.Font = Enum.Font.SourceSans
	element.TextSize = 14
	element.TextColor3 = Color3.fromRGB(218, 0, 255)
	element.Text = tostring(name)
	element.TextWrapped = true

	local size = TextService:GetTextSize(element.Text, element.TextSize, element.Font, Vector2.new(1000, 1000))
	element.Size = UDim2.new(0, size.X + 10, 0, size.Y + 10)

	local uiCorner = Instance.new("UICorner", element)
	uiCorner.CornerRadius = UDim.new(0, 2)

	local uiStroke = Instance.new("UIStroke", element)
	uiStroke.Color = Color3.fromRGB(214, 4, 255)
	uiStroke.Thickness = 2
	uiStroke.Transparency = 0.64

	local toggled = false
	selections[element.Name] = element

	element.Activated:Connect(function()
		toggled = not toggled
		if toggled then
			for _, btn in pairs(selections) do
				if btn ~= element then
					btn.BackgroundColor3 = o_color
				end
			end
			element.BackgroundColor3 = s_color
		else
			element.BackgroundColor3 = o_color
		end
	end)
end

local function CreateChild(name, parent)
	local _1 = Instance.new("Frame")
	local UIGridLayout = Instance.new("UIGridLayout")
	local Frame = Instance.new("Frame")
	local UICorner = Instance.new("UICorner")
	local UIPadding = Instance.new("UIPadding")
	local UIListLayout = Instance.new("UIListLayout")

	_1.Name = name
	_1.Parent = choppa
	_1.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	_1.BackgroundTransparency = 1.000
	_1.BorderColor3 = Color3.fromRGB(0, 0, 0)
	_1.BorderSizePixel = 0
	_1.Position = UDim2.new(0.0114069832, 0, 0.0201815721, 0)
	_1.Size = UDim2.new(0.988593042, 0, 0.962519348, 0)

	UIGridLayout.Parent = _1
	UIGridLayout.FillDirection = Enum.FillDirection.Vertical
	UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIGridLayout.CellSize = UDim2.new(0, 255, 0, 333)
	UIGridLayout.FillDirectionMaxCells = 1

	Frame.Parent = _1
	Frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
	Frame.BackgroundTransparency = 0.050
	Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Frame.BorderSizePixel = 0
	Frame.Position = UDim2.new(0.0104600228, 0, 0, 0)
	Frame.Size = UDim2.new(0.484787166, 0, 0.371428192, 0)

	UICorner.CornerRadius = UDim.new(0, 4)
	UICorner.Parent = Frame

	UIPadding.Parent = Frame
	UIPadding.PaddingBottom = UDim.new(0, 1)
	UIPadding.PaddingLeft = UDim.new(0.0399999991, 0)
	UIPadding.PaddingRight = UDim.new(-0.200000003, 0)
	UIPadding.PaddingTop = UDim.new(0.0199999996, 1)

	UIListLayout.Parent = Frame
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.Padding = UDim.new(0.0250000004, 0)

	table.insert(selections, tostring(name))
end

local function load()
	for i = 1, 0, -0.05 do
		background.BackgroundTransparency = i
		choppa.ImageTransparency = i
		Main_Holder.BackgroundTransparency = i
		if i <= 0.5 then
			glow.ImageTransparency = i
		end
		RunService.RenderStepped:Wait()
	end
end
load()

local dragging = false
local dragOffset = Vector2.zero

background.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		local mousePos = UserInputService:GetMouseLocation()
		local bgPos = background.AbsolutePosition
		dragOffset = mousePos - Vector2.new(bgPos.X, bgPos.Y)
	end
end)

background.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
	end
end)

RunService.RenderStepped:Connect(function()
	if dragging then
		local mousePos = UserInputService:GetMouseLocation()
		local newPos = Vector2.new(mousePos.X - dragOffset.X, mousePos.Y - dragOffset.Y)
		background.Position = UDim2.new(0, newPos.X, 0, newPos.Y)
	end
end)
