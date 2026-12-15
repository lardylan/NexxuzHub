local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local function obtenerPadreGui()
	if gethui then
		local ok, res = pcall(gethui)
		if ok and res then
			return res
		end
	end
	local plr = Players.LocalPlayer or Players.PlayerAdded:Wait()
	return plr:WaitForChild("PlayerGui")
end

local padreGui = obtenerPadreGui()
if padreGui:FindFirstChild("ApiKeyLardylanGui") then
	padreGui.ApiKeyLardylanGui:Destroy()
end

local apiKeyValida = "traductor_test_9f8a7b6c5d4e3f2a1b0c9d8e7f6a5b4c"
local linkGetKey = "https://larwe.netlify.app/bwyoek4/API/key/Free.com"

local function copiarPortapapeles(texto)
	local fnCopy = setclipboard or toclipboard or (Clipboard and Clipboard.set)
	if fnCopy then
		pcall(function()
			fnCopy(texto)
		end)
	end
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ApiKeyLardylanGui"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = padreGui

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0.72, 0, 0.56, 0)
mainFrame.Position = UDim2.new(0.14, 0, 0.22, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(0, 0, 0)
mainStroke.Thickness = 4
mainStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
mainStroke.Parent = mainFrame
local topBar = Instance.new("Frame")
topBar.Name = "TopBar"
topBar.Size = UDim2.new(1, 0, 0, 40)
topBar.Position = UDim2.new(0, 0, 0, 0)
topBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
topBar.BorderSizePixel = 0
topBar.ZIndex = 3
topBar.Parent = mainFrame

local topLine = Instance.new("Frame")
topLine.Size = UDim2.new(1, 0, 0, 3)
topLine.Position = UDim2.new(0, 0, 1, -3)
topLine.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
topLine.BorderSizePixel = 0
topLine.ZIndex = 4
topLine.Parent = topBar

local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "TitleLabel"
titleLabel.Size = UDim2.new(1, -46, 1, 0)
titleLabel.Position = UDim2.new(0, 12, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "API KEY"
titleLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextSize = 18
titleLabel.ZIndex = 4
titleLabel.Parent = topBar

local closeBtn = Instance.new("TextButton")
closeBtn.Name = "CloseBtn"
closeBtn.Size = UDim2.new(0, 40, 1, 0)
closeBtn.Position = UDim2.new(1, -40, 0, 0)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.BorderSizePixel = 0
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 18
closeBtn.ZIndex = 4
closeBtn.Parent = topBar

local closeLeftLine = Instance.new("Frame")
closeLeftLine.Size = UDim2.new(0, 3, 1, 0)
closeLeftLine.Position = UDim2.new(0, 0, 0, 0)
closeLeftLine.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
closeLeftLine.BorderSizePixel = 0
closeLeftLine.ZIndex = 5
closeLeftLine.Parent = closeBtn

local apiBox = Instance.new("TextBox")
apiBox.Name = "ApiBox"
apiBox.Size = UDim2.new(1, -32, 0, 46)
apiBox.Position = UDim2.new(0, 16, 0, 62)
apiBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
apiBox.BorderSizePixel = 0
apiBox.Text = ""
apiBox.PlaceholderText = "Introduce la API key, por favor"
apiBox.PlaceholderColor3 = Color3.fromRGB(115, 115, 115)
apiBox.TextColor3 = Color3.fromRGB(0, 0, 0)
apiBox.TextXAlignment = Enum.TextXAlignment.Left
apiBox.ClearTextOnFocus = false
apiBox.Font = Enum.Font.Gotham
apiBox.TextSize = 14
apiBox.ZIndex = 3
apiBox.Parent = mainFrame

local apiBoxPad = Instance.new("UIPadding")
apiBoxPad.PaddingLeft = UDim.new(0, 10)
apiBoxPad.PaddingRight = UDim.new(0, 10)
apiBoxPad.Parent = apiBox

local apiBoxStroke = Instance.new("UIStroke")
apiBoxStroke.Color = Color3.fromRGB(0, 0, 0)
apiBoxStroke.Thickness = 2.5
apiBoxStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
apiBoxStroke.Parent = apiBox

local infoLabel = Instance.new("TextLabel")
infoLabel.Name = "InfoLabel"
infoLabel.Size = UDim2.new(1, -32, 0, 26)
infoLabel.Position = UDim2.new(0, 16, 0, 116)
infoLabel.BackgroundTransparency = 1
infoLabel.Text = ""
infoLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
infoLabel.TextXAlignment = Enum.TextXAlignment.Left
infoLabel.Font = Enum.Font.GothamBold
infoLabel.TextSize = 12
infoLabel.ZIndex = 3
infoLabel.Parent = mainFrame

local continuarBtn = Instance.new("TextButton")
continuarBtn.Name = "ContinuarBtn"
continuarBtn.Size = UDim2.new(0.5, -22, 0, 42)
continuarBtn.Position = UDim2.new(0, 16, 1, -58)
continuarBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
continuarBtn.BorderSizePixel = 0
continuarBtn.Text = "Continuar"
continuarBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
continuarBtn.Font = Enum.Font.GothamBold
continuarBtn.TextSize = 15
continuarBtn.ZIndex = 3
continuarBtn.Parent = mainFrame

local continuarStroke = Instance.new("UIStroke")
continuarStroke.Color = Color3.fromRGB(0, 0, 0)
continuarStroke.Thickness = 2.5
continuarStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
continuarStroke.Parent = continuarBtn

local getApiBtn = Instance.new("TextButton")
getApiBtn.Name = "GetApiBtn"
getApiBtn.Size = UDim2.new(0.5, -22, 0, 42)
getApiBtn.Position = UDim2.new(0.5, 6, 1, -58)
getApiBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
getApiBtn.BorderSizePixel = 0
getApiBtn.Text = "Get API key"
getApiBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
getApiBtn.Font = Enum.Font.GothamBold
getApiBtn.TextSize = 15
getApiBtn.ZIndex = 3
getApiBtn.Parent = mainFrame

local getApiStroke = Instance.new("UIStroke")
getApiStroke.Color = Color3.fromRGB(0, 0, 0)
getApiStroke.Thickness = 2.5
getApiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
getApiStroke.Parent = getApiBtn

closeBtn.MouseButton1Click:Connect(function()
	screenGui:Destroy()
end)

getApiBtn.MouseButton1Click:Connect(function()
	copiarPortapapeles(linkGetKey)
	infoLabel.Text = "Link copiado: " .. linkGetKey
	getApiBtn.Text = "Copiado"
	task.delay(1.2, function()
		if getApiBtn and getApiBtn.Parent then
			getApiBtn.Text = "Get API key"
		end
	end)
end)

continuarBtn.MouseButton1Click:Connect(function()
	local escrita = string.gsub(apiBox.Text, "^%s*(.-)%s*$", "%1")
	if escrita == apiKeyValida then
		infoLabel.Text = "API key correcta"
		task.delay(0.35, function()
			if screenGui and screenGui.Parent then
				screenGui:Destroy()
			end
		end)
	else
		infoLabel.Text = "API key incorrecta"
	end
end)
