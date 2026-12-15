local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local TextChatService = game:GetService("TextChatService")
local HttpService = game:GetService("HttpService")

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
if padreGui:FindFirstChild("LardylanSistemaGui") then
	padreGui.LardylanSistemaGui:Destroy()
end

local apiKeyValida = "traductor_test_9f8a7b6c5d4e3f2a1b0c9d8e7f6a5b4c"
local linkGetKey = "https://larwe.netlify.app/bwyoek4/API/key/Free.com"

local idiomas = {
	"Abjasio", "Afrikáans", "Aimara", "Akan", "Albanés", "Alemán", "Amhárico", "Árabe", "Aragonés", "Aramés",
	"Armenio", "Asamés", "Asturiano", "Avar", "Azerbaiyano", "Bambara", "Baskir", "Bengalí", "Bielorruso", "Birmano",
	"Bislama", "Bodo", "Bosnio", "Bretón", "Búlgaro", "Cachemir", "Canarés", "Cantonés", "Catalán", "Cebuano",
	"Checheno", "Checo", "Cheroqui", "Chichewa / Nyanja", "Chino mandarín", "Cingalés", "Coreano", "Córnico", "Corso", "Cree",
	"Criollo haitiano", "Criollo jamaiquino", "Croata", "Danés", "Dari", "Dhivehi / Maldivo", "Dogri", "Dzongkha", "Eslovaco", "Esloveno",
	"Español / Castellano", "Esperanto", "Estonio", "Euskera / Vasco", "Ewé", "Feroés", "Fiyiano", "Finés / Finlandés", "Francés", "Frisón",
	"Fula / Fulani", "Gaélico escocés", "Galés", "Gallego", "Georgiano", "Griego", "Guaraní", "Guyaratí", "Hausa", "Hawái / Hawaiano",
	"Hebreo", "Hindi", "Hiri motu", "Hmong", "Húngaro", "Igbo", "Ilocano", "Indonesio", "Inglés", "Inuktitut",
	"Irlandés", "Islandés", "Italiano", "Japonés", "Javanés", "Kabyle / Cabilio", "Kalaallisut / Groenlandés", "Kazajo", "Jemer / Camboyano", "Kikuyu",
	"Kiñaruanda", "Kirguís", "Kirundi", "Konkani", "Kurdo", "Lao", "Latín", "Letón", "Lingala", "Lituano",
	"Luganda", "Luxemburgués", "Macedonio", "Maithili", "Malayo", "Malayalam / Malabar", "Maltés", "Manipurí / Meitei", "Maorí", "Mapudungun",
	"Maratí", "Marshallés", "Maya yucateco", "Min nan / Hokkien", "Mongol", "Montenegrino", "Náhuatl", "Nauruano", "Navajo", "Ndebele",
	"Nepalí", "Noruego", "Occitano", "Odia / Oriya", "Ojibwa", "Oromo", "Osetio", "Pampango / Kapampangan", "Pangasinense", "Papiamento",
	"Pastún", "Persa / Farsi", "Polaco", "Portugués", "Punyabí", "Qom / Toba", "Quechua", "Rapa nui", "Romaní", "Rumano",
	"Ruso", "Samoano", "Sango", "Sánscrito", "Santali", "Sardo", "Serbio", "Sesoto", "Setsuana / Tswana", "Shona",
	"Sindhi", "Somali", "Sranan tongo", "Suajili / Swahili", "Suazi / Swati", "Sueco", "Sundanés", "Tagalo / Filipino", "Tahitiano", "Tailandés",
	"Tamil", "Tártaro", "Tayiko", "Telugu", "Tetun", "Tibetano", "Tigriña", "Tok pisin", "Tongano", "Tsonga",
	"Turco", "Turcomano", "Twi", "Ucraniano", "Uigur", "Urdu", "Uzbeko", "Venda", "Vietnamita", "Volapük",
	"Wayuunaiki", "Wichí", "Wolof", "Wu / Shanghainés", "Xhosa", "Yakuto / Sajá", "Yídish", "Yoruba", "Zapoteco", "Zhuang",
	"Zulú"
}

local codigosApi = {
	["Español / Castellano"] = "es",
	["Inglés"] = "en",
	["Portugués"] = "pt",
	["Francés"] = "fr",
	["Alemán"] = "de",
	["Italiano"] = "it",
	["Chino mandarín"] = "zh-CN",
	["Cantonés"] = "zh-TW",
	["Japonés"] = "ja",
	["Coreano"] = "ko",
	["Ruso"] = "ru",
	["Árabe"] = "ar",
	["Hindi"] = "hi",
	["Turco"] = "tr",
	["Ucraniano"] = "uk",
	["Polaco"] = "pl",
	["Neerlandés"] = "nl",
	["Sueco"] = "sv",
	["Noruego"] = "no",
	["Danés"] = "da",
	["Finés / Finlandés"] = "fi",
	["Griego"] = "el",
	["Hebreo"] = "he",
	["Indonesio"] = "id",
	["Malayo"] = "ms",
	["Tagalo / Filipino"] = "tl",
	["Tailandés"] = "th",
	["Vietnamita"] = "vi",
	["Rumano"] = "ro",
	["Húngaro"] = "hu",
	["Checo"] = "cs",
	["Eslovaco"] = "sk",
	["Búlgaro"] = "bg",
	["Croata"] = "hr",
	["Serbio"] = "sr",
	["Esloveno"] = "sl",
	["Estonio"] = "et",
	["Letón"] = "lv",
	["Lituano"] = "lt",
	["Catalán"] = "ca",
	["Gallego"] = "gl",
	["Euskera / Vasco"] = "eu",
	["Irlandés"] = "ga",
	["Galés"] = "cy",
	["Gaélico escocés"] = "gd",
	["Islandés"] = "is",
	["Maltés"] = "mt",
	["Albanés"] = "sq",
	["Macedonio"] = "mk",
	["Bosnio"] = "bs",
	["Esperanto"] = "eo",
	["Latín"] = "la",
	["Guaraní"] = "gn",
	["Quechua"] = "qu",
	["Aimara"] = "ay",
	["Criollo haitiano"] = "ht",
	["Suajili / Swahili"] = "sw",
	["Afrikáans"] = "af",
	["Amhárico"] = "am",
	["Armenio"] = "hy",
	["Azerbaiyano"] = "az",
	["Bengalí"] = "bn",
	["Birmano"] = "my",
	["Cebuano"] = "ceb",
	["Chichewa / Nyanja"] = "ny",
	["Cingalés"] = "si",
	["Corso"] = "co",
	["Frisón"] = "fy",
	["Georgiano"] = "ka",
	["Guyaratí"] = "gu",
	["Hausa"] = "ha",
	["Hawái / Hawaiano"] = "haw",
	["Hmong"] = "hmn",
	["Igbo"] = "ig",
	["Javanés"] = "jw",
	["Canarés"] = "kn",
	["Kazajo"] = "kk",
	["Jemer / Camboyano"] = "km",
	["Kiñaruanda"] = "rw",
	["Kurdo"] = "ku",
	["Kirguís"] = "ky",
	["Lao"] = "lo",
	["Luxemburgués"] = "lb",
	["Malayalam / Malabar"] = "ml",
	["Maorí"] = "mi",
	["Maratí"] = "mr",
	["Mongol"] = "mn",
	["Nepalí"] = "ne",
	["Odia / Oriya"] = "or",
	["Pastún"] = "ps",
	["Persa / Farsi"] = "fa",
	["Punyabí"] = "pa",
	["Samoano"] = "sm",
	["Sesoto"] = "st",
	["Shona"] = "sn",
	["Sindhi"] = "sd",
	["Somali"] = "so",
	["Sundanés"] = "su",
	["Tayiko"] = "tg",
	["Tamil"] = "ta",
	["Tártaro"] = "tt",
	["Telugu"] = "te",
	["Turcomano"] = "tk",
	["Uigur"] = "ug",
	["Urdu"] = "ur",
	["Uzbeko"] = "uz",
	["Xhosa"] = "xh",
	["Yídish"] = "yi",
	["Yoruba"] = "yo",
	["Zulú"] = "zu"
}

local function copiarPortapapeles(texto)
	local fnCopy = setclipboard or toclipboard or (Clipboard and Clipboard.set)
	if fnCopy then
		pcall(function()
			fnCopy(texto)
		end)
	end
end

local function peticionHttp(url)
	local reqFn = (syn and syn.request) or (http and http.request) or request
	if reqFn then
		local ok, resp = pcall(function()
			return reqFn({ Url = url, Method = "GET" })
		end)
		if ok and resp and resp.Body then
			return resp.Body
		end
	end
	local okGet, bodyGet = pcall(function()
		return game:HttpGet(url)
	end)
	if okGet and bodyGet then
		return bodyGet
	end
	return nil
end

local function obtenerCodigo(nombreIdioma)
	return codigosApi[nombreIdioma] or "auto"
end

local function detectarIdiomaLocal(texto)
	local bajo = string.lower(texto)
	if string.find(bajo, "[áéíóúñ¿¡]") or string.find(bajo, "%f[%a](hola|que|como|esta|estas|gracias|por|para|buenos|dias|noches|amigo|bro)%f[%A]") then
		return "Español / Castellano"
	elseif string.find(bajo, "[àâçéèêëîïôùûüÿœ]") or string.find(bajo, "%f[%a](bonjour|salut|merci|comment|avec|pour|tu|je|ça)%f[%A]") then
		return "Francés"
	elseif string.find(bajo, "[äöüß]") or string.find(bajo, "%f[%a](hallo|danke|bitte|wie|ist|ich|und|du|gut)%f[%A]") then
		return "Alemán"
	elseif string.find(bajo, "%f[%a](ciao|grazie|come|stai|bene|perche|sono|io)%f[%A]") then
		return "Italiano"
	elseif string.find(bajo, "[ãõ]") or string.find(bajo, "%f[%a](ola|obrigado|tudo|bem|como|voce|eu|nao)%f[%A]") then
		return "Portugués"
	elseif string.find(bajo, "[\227\130\128-\227\131\191]") then
		return "Japonés"
	elseif string.find(bajo, "[\235\176\128-\237\158\179]") then
		return "Coreano"
	elseif string.find(bajo, "[\208\144-\210\191]") then
		return "Ruso"
	elseif string.find(bajo, "[\216\128-\219\191]") then
		return "Árabe"
	else
		return "Inglés"
	end
end

local function traducirTexto(texto, origenNombre, destinoNombre)
	if texto == "" then
		return ""
	end
	local codOrigen = obtenerCodigo(origenNombre)
	local codDestino = obtenerCodigo(destinoNombre)
	local url = "https://translate.googleapis.com/translate_a/single?client=gtx&sl="
		.. HttpService:UrlEncode(codOrigen)
		.. "&tl="
		.. HttpService:UrlEncode(codDestino)
		.. "&dt=t&q="
		.. HttpService:UrlEncode(texto)

	local res = peticionHttp(url)
	if res then
		local decOk, data = pcall(function()
			return HttpService:JSONDecode(res)
		end)
		if decOk and type(data) == "table" and type(data[1]) == "table" then
			local armado = ""
			for _, segmento in ipairs(data[1]) do
				if type(segmento) == "table" and type(segmento[1]) == "string" then
					armado = armado .. segmento[1]
				end
			end
			if armado ~= "" then
				return armado
			end
		end
	end

	return "[" .. destinoNombre .. "] " .. texto
end

local function habilitarArrastreLento(frameObj, handleObj)
	local arrastrando = false
	local inicioInput = nil
	local inicioPos = nil
	local objetivoPos = frameObj.Position

	handleObj.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			arrastrando = true
			inicioInput = input.Position
			inicioPos = frameObj.Position
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if arrastrando and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local delta = input.Position - inicioInput
			objetivoPos = UDim2.new(
				inicioPos.X.Scale,
				inicioPos.X.Offset + delta.X,
				inicioPos.Y.Scale,
				inicioPos.Y.Offset + delta.Y
			)
			local tw = TweenService:Create(frameObj, TweenInfo.new(0.28, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
				Position = objetivoPos
			})
			tw:Play()
		end
	end)

	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			arrastrando = false
		end
	end)
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "LardylanSistemaGui"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = padreGui
local idiomaIzq = "Español / Castellano"
local idiomaDer = "Inglés"
local minimizado = false
local animando = false
local tokenTraduccion = 0

local tamanoAbierto = UDim2.new(0.76, 0, 0.78, 0)
local tamanoMinimizado = UDim2.new(0.42, 0, 0, 38)
local posicionInicial = UDim2.new(0.12, 0, 0.11, 0)

local mainFrame = Instance.new("Frame")
mainFrame.Name = "TraductorMainFrame"
mainFrame.Size = tamanoAbierto
mainFrame.Position = posicionInicial
mainFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
mainFrame.BorderSizePixel = 0
mainFrame.ClipsDescendants = true
mainFrame.Visible = false
mainFrame.Parent = screenGui

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(0, 0, 0)
mainStroke.Thickness = 4
mainStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
mainStroke.Parent = mainFrame

local topBar = Instance.new("Frame")
topBar.Name = "TopBar"
topBar.Size = UDim2.new(1, 0, 0, 38)
topBar.Position = UDim2.new(0, 0, 0, 0)
topBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
topBar.BorderSizePixel = 0
topBar.ZIndex = 6
topBar.Parent = mainFrame

local topBarLine = Instance.new("Frame")
topBarLine.Size = UDim2.new(1, 0, 0, 3)
topBarLine.Position = UDim2.new(0, 0, 1, -3)
topBarLine.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
topBarLine.BorderSizePixel = 0
topBarLine.ZIndex = 7
topBarLine.Parent = topBar

local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "TitleLabel"
titleLabel.Size = UDim2.new(1, -46, 1, 0)
titleLabel.Position = UDim2.new(0, 10, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "Traductor De Lardylan"
titleLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextSize = 15
titleLabel.ZIndex = 7
titleLabel.Parent = topBar

local minButton = Instance.new("TextButton")
minButton.Name = "MinButton"
minButton.Size = UDim2.new(0, 36, 1, 0)
minButton.Position = UDim2.new(1, -36, 0, 0)
minButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
minButton.BorderSizePixel = 0
minButton.Text = "-"
minButton.TextColor3 = Color3.fromRGB(0, 0, 0)
minButton.Font = Enum.Font.GothamBold
minButton.TextSize = 22
minButton.ZIndex = 7
minButton.Parent = topBar

local minLineLeft = Instance.new("Frame")
minLineLeft.Size = UDim2.new(0, 3, 1, 0)
minLineLeft.Position = UDim2.new(0, 0, 0, 0)
minLineLeft.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
minLineLeft.BorderSizePixel = 0
minLineLeft.ZIndex = 8
minLineLeft.Parent = minButton

local contentArea = Instance.new("Frame")
contentArea.Name = "ContentArea"
contentArea.Size = UDim2.new(1, 0, 1, -38)
contentArea.Position = UDim2.new(0, 0, 0, 38)
contentArea.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
contentArea.BorderSizePixel = 0
contentArea.ZIndex = 2
contentArea.Parent = mainFrame

local centerBlackBar = Instance.new("Frame")
centerBlackBar.Name = "CenterBlackBar"
centerBlackBar.Size = UDim2.new(0, 12, 1, 0)
centerBlackBar.Position = UDim2.new(0.5, -6, 0, 0)
centerBlackBar.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
centerBlackBar.BorderSizePixel = 0
centerBlackBar.ZIndex = 5
centerBlackBar.Parent = contentArea

local swapLeftBtn = Instance.new("TextButton")
swapLeftBtn.Name = "SwapLeftBtn"
swapLeftBtn.Size = UDim2.new(0, 30, 0, 26)
swapLeftBtn.Position = UDim2.new(0.5, -34, 0, 6)
swapLeftBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
swapLeftBtn.BorderSizePixel = 0
swapLeftBtn.Text = "←"
swapLeftBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
swapLeftBtn.Font = Enum.Font.GothamBold
swapLeftBtn.TextSize = 18
swapLeftBtn.ZIndex = 8
swapLeftBtn.Parent = contentArea

local swapLeftStroke = Instance.new("UIStroke")
swapLeftStroke.Color = Color3.fromRGB(0, 0, 0)
swapLeftStroke.Thickness = 2
swapLeftStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
swapLeftStroke.Parent = swapLeftBtn

local swapRightBtn = Instance.new("TextButton")
swapRightBtn.Name = "SwapRightBtn"
swapRightBtn.Size = UDim2.new(0, 30, 0, 26)
swapRightBtn.Position = UDim2.new(0.5, 4, 0, 6)
swapRightBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
swapRightBtn.BorderSizePixel = 0
swapRightBtn.Text = "→"
swapRightBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
swapRightBtn.Font = Enum.Font.GothamBold
swapRightBtn.TextSize = 18
swapRightBtn.ZIndex = 8
swapRightBtn.Parent = contentArea

local swapRightStroke = Instance.new("UIStroke")
swapRightStroke.Color = Color3.fromRGB(0, 0, 0)
swapRightStroke.Thickness = 2
swapRightStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
swapRightStroke.Parent = swapRightBtn

local langLeftBtn = Instance.new("TextButton")
langLeftBtn.Name = "LangLeftBtn"
langLeftBtn.Size = UDim2.new(0.5, -44, 0, 26)
langLeftBtn.Position = UDim2.new(0, 8, 0, 6)
langLeftBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
langLeftBtn.BorderSizePixel = 0
langLeftBtn.Text = "⇄ " .. idiomaIzq
langLeftBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
langLeftBtn.Font = Enum.Font.GothamBold
langLeftBtn.TextSize = 12
langLeftBtn.TextTruncate = Enum.TextTruncate.AtEnd
langLeftBtn.ZIndex = 6
langLeftBtn.Parent = contentArea

local langLeftStroke = Instance.new("UIStroke")
langLeftStroke.Color = Color3.fromRGB(0, 0, 0)
langLeftStroke.Thickness = 2
langLeftStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
langLeftStroke.Parent = langLeftBtn

local langRightBtn = Instance.new("TextButton")
langRightBtn.Name = "LangRightBtn"
langRightBtn.Size = UDim2.new(0.5, -44, 0, 26)
langRightBtn.Position = UDim2.new(0.5, 36, 0, 6)
langRightBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
langRightBtn.BorderSizePixel = 0
langRightBtn.Text = "⇄ " .. idiomaDer
langRightBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
langRightBtn.Font = Enum.Font.GothamBold
langRightBtn.TextSize = 12
langRightBtn.TextTruncate = Enum.TextTruncate.AtEnd
langRightBtn.ZIndex = 6
langRightBtn.Parent = contentArea

local langRightStroke = Instance.new("UIStroke")
langRightStroke.Color = Color3.fromRGB(0, 0, 0)
langRightStroke.Thickness = 2
langRightStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
langRightStroke.Parent = langRightBtn

local inputBox = Instance.new("TextBox")
inputBox.Name = "InputBox"
inputBox.Size = UDim2.new(0.5, -18, 1, -86)
inputBox.Position = UDim2.new(0, 8, 0, 38)
inputBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
inputBox.BorderSizePixel = 0
inputBox.Text = ""
inputBox.PlaceholderText = "Escribí acá para traducir..."
inputBox.PlaceholderColor3 = Color3.fromRGB(110, 110, 110)
inputBox.TextColor3 = Color3.fromRGB(0, 0, 0)
inputBox.TextXAlignment = Enum.TextXAlignment.Left
inputBox.TextYAlignment = Enum.TextYAlignment.Top
inputBox.MultiLine = true
inputBox.ClearTextOnFocus = false
inputBox.Font = Enum.Font.Gotham
inputBox.TextSize = 14
inputBox.ZIndex = 4
inputBox.Parent = contentArea

local inputStroke = Instance.new("UIStroke")
inputStroke.Color = Color3.fromRGB(0, 0, 0)
inputStroke.Thickness = 2.5
inputStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
inputStroke.Parent = inputBox

local outputBox = Instance.new("TextBox")
outputBox.Name = "OutputBox"
outputBox.Size = UDim2.new(0.5, -18, 1, -86)
outputBox.Position = UDim2.new(0.5, 10, 0, 38)
outputBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
outputBox.BorderSizePixel = 0
outputBox.Text = ""
outputBox.PlaceholderText = "Traducción..."
outputBox.PlaceholderColor3 = Color3.fromRGB(110, 110, 110)
outputBox.TextColor3 = Color3.fromRGB(0, 0, 0)
outputBox.TextXAlignment = Enum.TextXAlignment.Left
outputBox.TextYAlignment = Enum.TextYAlignment.Top
outputBox.MultiLine = true
outputBox.TextEditable = false
outputBox.ClearTextOnFocus = false
outputBox.Font = Enum.Font.Gotham
outputBox.TextSize = 14
outputBox.ZIndex = 4
outputBox.Parent = contentArea

local outputStroke = Instance.new("UIStroke")
outputStroke.Color = Color3.fromRGB(0, 0, 0)
outputStroke.Thickness = 2.5
outputStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
outputStroke.Parent = outputBox

local statusLabel = Instance.new("TextLabel")
statusLabel.Name = "StatusLabel"
statusLabel.Size = UDim2.new(0.5, -18, 0, 34)
statusLabel.Position = UDim2.new(0, 8, 1, -40)
statusLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
statusLabel.BorderSizePixel = 0
statusLabel.Text = "Traduciendo -> " .. idiomaDer
statusLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.Font = Enum.Font.GothamBold
statusLabel.TextSize = 12
statusLabel.TextTruncate = Enum.TextTruncate.AtEnd
statusLabel.ZIndex = 6
statusLabel.Parent = contentArea

local statusPad = Instance.new("UIPadding")
statusPad.PaddingLeft = UDim.new(0, 8)
statusPad.Parent = statusLabel

local statusStroke = Instance.new("UIStroke")
statusStroke.Color = Color3.fromRGB(0, 0, 0)
statusStroke.Thickness = 2
statusStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
statusStroke.Parent = statusLabel

local chatButton = Instance.new("TextButton")
chatButton.Name = "ChatButton"
chatButton.Size = UDim2.new(0.5, -18, 0, 34)
chatButton.Position = UDim2.new(0.5, 10, 1, -40)
chatButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
chatButton.BorderSizePixel = 0
chatButton.Text = "Chat"
chatButton.TextColor3 = Color3.fromRGB(0, 0, 0)
chatButton.Font = Enum.Font.GothamBold
chatButton.TextSize = 14
chatButton.ZIndex = 6
chatButton.Parent = contentArea

local chatBtnStroke = Instance.new("UIStroke")
chatBtnStroke.Color = Color3.fromRGB(0, 0, 0)
chatBtnStroke.Thickness = 2
chatBtnStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
chatBtnStroke.Parent = chatButton

local langPickerFrame = Instance.new("Frame")
langPickerFrame.Name = "LangPickerFrame"
langPickerFrame.Size = UDim2.new(0.7, 0, 0.82, 0)
langPickerFrame.Position = UDim2.new(0.15, 0, 0.09, 0)
langPickerFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
langPickerFrame.BorderSizePixel = 0
langPickerFrame.Visible = false
langPickerFrame.ZIndex = 20
langPickerFrame.Parent = screenGui

local pickerStroke = Instance.new("UIStroke")
pickerStroke.Color = Color3.fromRGB(0, 0, 0)
pickerStroke.Thickness = 3
pickerStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
pickerStroke.Parent = langPickerFrame

local pickerHeader = Instance.new("Frame")
pickerHeader.Size = UDim2.new(1, 0, 0, 34)
pickerHeader.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
pickerHeader.BorderSizePixel = 0
pickerHeader.ZIndex = 21
pickerHeader.Parent = langPickerFrame

local pickerTitle = Instance.new("TextLabel")
pickerTitle.Size = UDim2.new(1, -40, 1, 0)
pickerTitle.Position = UDim2.new(0, 10, 0, 0)
pickerTitle.BackgroundTransparency = 1
pickerTitle.Text = "Elegir idioma"
pickerTitle.TextColor3 = Color3.fromRGB(0, 0, 0)
pickerTitle.TextXAlignment = Enum.TextXAlignment.Left
pickerTitle.Font = Enum.Font.GothamBold
pickerTitle.TextSize = 14
pickerTitle.ZIndex = 22
pickerTitle.Parent = pickerHeader

local pickerClose = Instance.new("TextButton")
pickerClose.Size = UDim2.new(0, 34, 1, 0)
pickerClose.Position = UDim2.new(1, -34, 0, 0)
pickerClose.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
pickerClose.BorderSizePixel = 0
pickerClose.Text = "X"
pickerClose.TextColor3 = Color3.fromRGB(0, 0, 0)
pickerClose.Font = Enum.Font.GothamBold
pickerClose.TextSize = 15
pickerClose.ZIndex = 22
pickerClose.Parent = pickerHeader

local pickerScroll = Instance.new("ScrollingFrame")
pickerScroll.Size = UDim2.new(1, -12, 1, -44)
pickerScroll.Position = UDim2.new(0, 6, 0, 38)
pickerScroll.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
pickerScroll.BorderSizePixel = 0
pickerScroll.ScrollBarThickness = 6
pickerScroll.ZIndex = 21
pickerScroll.Parent = langPickerFrame

local pickerList = Instance.new("UIListLayout")
pickerList.Padding = UDim.new(0, 4)
pickerList.Parent = pickerScroll

local ladoSeleccionando = "izq"

for idx, nombreIdioma in ipairs(idiomas) do
	local itemBtn = Instance.new("TextButton")
	itemBtn.Size = UDim2.new(1, -6, 0, 28)
	itemBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	itemBtn.BorderSizePixel = 0
	itemBtn.Text = tostring(idx) .. ". " .. nombreIdioma
	itemBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
	itemBtn.TextXAlignment = Enum.TextXAlignment.Left
	itemBtn.Font = Enum.Font.Gotham
	itemBtn.TextSize = 12
	itemBtn.ZIndex = 22
	itemBtn.Parent = pickerScroll

	local itemPad = Instance.new("UIPadding")
	itemPad.PaddingLeft = UDim.new(0, 8)
	itemPad.Parent = itemBtn

	local itemStroke = Instance.new("UIStroke")
	itemStroke.Color = Color3.fromRGB(0, 0, 0)
	itemStroke.Thickness = 1.5
	itemStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	itemStroke.Parent = itemBtn

	itemBtn.MouseButton1Click:Connect(function()
		if ladoSeleccionando == "izq" then
			idiomaIzq = nombreIdioma
			langLeftBtn.Text = "⇄ " .. idiomaIzq
		else
			idiomaDer = nombreIdioma
			langRightBtn.Text = "⇄ " .. idiomaDer
		end
		langPickerFrame.Visible = false
		tokenTraduccion = tokenTraduccion + 1
		local tk = tokenTraduccion
		local txt = inputBox.Text
		statusLabel.Text = "Traduciendo -> " .. idiomaDer
		task.spawn(function()
			local res = traducirTexto(txt, idiomaIzq, idiomaDer)
			if tk == tokenTraduccion then
				outputBox.Text = res
			end
		end)
	end)
end

pickerScroll.CanvasSize = UDim2.new(0, 0, 0, #idiomas * 32)

langLeftBtn.MouseButton1Click:Connect(function()
	ladoSeleccionando = "izq"
	pickerTitle.Text = "Idioma izquierdo (191)"
	langPickerFrame.Visible = true
end)

langRightBtn.MouseButton1Click:Connect(function()
	ladoSeleccionando = "der"
	pickerTitle.Text = "Idioma derecho (191)"
	langPickerFrame.Visible = true
end)

pickerClose.MouseButton1Click:Connect(function()
	langPickerFrame.Visible = false
end)

local function intercambiarAUnLado(haciaDerecha)
	if haciaDerecha then
		idiomaDer = "Español / Castellano"
		if idiomaIzq == "Español / Castellano" then
			idiomaIzq = "Inglés"
		end
	else
		idiomaIzq = "Español / Castellano"
		if idiomaDer == "Español / Castellano" then
			idiomaDer = "Inglés"
		end
	end
	langLeftBtn.Text = "⇄ " .. idiomaIzq
	langRightBtn.Text = "⇄ " .. idiomaDer
	statusLabel.Text = "Traduciendo -> " .. idiomaDer
	tokenTraduccion = tokenTraduccion + 1
	local tk = tokenTraduccion
	local txt = inputBox.Text
	task.spawn(function()
		local res = traducirTexto(txt, idiomaIzq, idiomaDer)
		if tk == tokenTraduccion then
			outputBox.Text = res
		end
	end)
end

swapLeftBtn.MouseButton1Click:Connect(function()
	intercambiarAUnLado(false)
end)

swapRightBtn.MouseButton1Click:Connect(function()
	intercambiarAUnLado(true)
end)

inputBox:GetPropertyChangedSignal("Text"):Connect(function()
	tokenTraduccion = tokenTraduccion + 1
	local tk = tokenTraduccion
	local textoActual = inputBox.Text
	statusLabel.Text = "Traduciendo -> " .. idiomaDer
	if textoActual == "" then
		outputBox.Text = ""
		return
	end
	task.spawn(function()
		task.wait(0.25)
		if tk ~= tokenTraduccion then
			return
		end
		local traducido = traducirTexto(textoActual, idiomaIzq, idiomaDer)
		if tk == tokenTraduccion then
			outputBox.Text = traducido
		end
	end)
end)

minButton.MouseButton1Click:Connect(function()
	if animando then
		return
	end
	animando = true
	minimizado = not minimizado
	if minimizado then
		contentArea.Visible = false
		local tw = TweenService:Create(mainFrame, TweenInfo.new(0.65, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
			Size = tamanoMinimizado
		})
		tw:Play()
		tw.Completed:Connect(function()
			animando = false
		end)
	else
		local tw = TweenService:Create(mainFrame, TweenInfo.new(0.65, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
			Size = tamanoAbierto
		})
		tw:Play()
		tw.Completed:Connect(function()
			contentArea.Visible = true
			animando = false
		end)
	end
end)

local chatGui = Instance.new("Frame")
chatGui.Name = "ChatDetectorGui"
chatGui.Size = UDim2.new(0.42, 0, 0.62, 0)
chatGui.Position = UDim2.new(0.02, 0, 0.18, 0)
chatGui.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
chatGui.BorderSizePixel = 0
chatGui.Visible = false
chatGui.ZIndex = 12
chatGui.Parent = screenGui

local chatStroke = Instance.new("UIStroke")
chatStroke.Color = Color3.fromRGB(0, 0, 0)
chatStroke.Thickness = 3
chatStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
chatStroke.Parent = chatGui

local chatTop = Instance.new("Frame")
chatTop.Size = UDim2.new(1, 0, 0, 32)
chatTop.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
chatTop.BorderSizePixel = 0
chatTop.ZIndex = 13
chatTop.Parent = chatGui

local chatTopLine = Instance.new("Frame")
chatTopLine.Size = UDim2.new(1, 0, 0, 2.5)
chatTopLine.Position = UDim2.new(0, 0, 1, -2.5)
chatTopLine.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
chatTopLine.BorderSizePixel = 0
chatTopLine.ZIndex = 14
chatTopLine.Parent = chatTop

local chatTitle = Instance.new("TextLabel")
chatTitle.Size = UDim2.new(1, -36, 1, 0)
chatTitle.Position = UDim2.new(0, 8, 0, 0)
chatTitle.BackgroundTransparency = 1
chatTitle.Text = "Chat Detector"
chatTitle.TextColor3 = Color3.fromRGB(0, 0, 0)
chatTitle.TextXAlignment = Enum.TextXAlignment.Left
chatTitle.Font = Enum.Font.GothamBold
chatTitle.TextSize = 13
chatTitle.ZIndex = 14
chatTitle.Parent = chatTop

local chatCloseBtn = Instance.new("TextButton")
chatCloseBtn.Size = UDim2.new(0, 32, 1, 0)
chatCloseBtn.Position = UDim2.new(1, -32, 0, 0)
chatCloseBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
chatCloseBtn.BorderSizePixel = 0
chatCloseBtn.Text = "X"
chatCloseBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
chatCloseBtn.Font = Enum.Font.GothamBold
chatCloseBtn.TextSize = 15
chatCloseBtn.ZIndex = 14
chatCloseBtn.Parent = chatTop

local chatScroll = Instance.new("ScrollingFrame")
chatScroll.Size = UDim2.new(1, -10, 1, -40)
chatScroll.Position = UDim2.new(0, 5, 0, 36)
chatScroll.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
chatScroll.BorderSizePixel = 0
chatScroll.ScrollBarThickness = 5
chatScroll.ZIndex = 13
chatScroll.Parent = chatGui

local chatLayout = Instance.new("UIListLayout")
chatLayout.Padding = UDim.new(0, 6)
chatLayout.Parent = chatScroll

local chatCount = 0

local function agregarMensajeDetectado(autor, mensaje)
	if not mensaje or mensaje == "" then
		return
	end
	chatCount = chatCount + 1
	local idiomaDet = detectarIdiomaLocal(mensaje)

	local card = Instance.new("Frame")
	card.Size = UDim2.new(1, -6, 0, 74)
	card.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	card.BorderSizePixel = 0
	card.ZIndex = 14
	card.Parent = chatScroll

	local cardStroke = Instance.new("UIStroke")
	cardStroke.Color = Color3.fromRGB(0, 0, 0)
	cardStroke.Thickness = 2
	cardStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	cardStroke.Parent = card

	local infoLbl = Instance.new("TextLabel")
	infoLbl.Size = UDim2.new(1, -10, 0, 18)
	infoLbl.Position = UDim2.new(0, 5, 0, 2)
	infoLbl.BackgroundTransparency = 1
	infoLbl.Text = idiomaDet .. " | " .. autor
	infoLbl.TextColor3 = Color3.fromRGB(0, 0, 0)
	infoLbl.TextXAlignment = Enum.TextXAlignment.Left
	infoLbl.Font = Enum.Font.GothamBold
	infoLbl.TextSize = 11
	infoLbl.TextTruncate = Enum.TextTruncate.AtEnd
	infoLbl.ZIndex = 15
	infoLbl.Parent = card

	local msgLbl = Instance.new("TextLabel")
	msgLbl.Size = UDim2.new(1, -10, 0, 24)
	msgLbl.Position = UDim2.new(0, 5, 0, 20)
	msgLbl.BackgroundTransparency = 1
	msgLbl.Text = mensaje
	msgLbl.TextColor3 = Color3.fromRGB(0, 0, 0)
	msgLbl.TextXAlignment = Enum.TextXAlignment.Left
	msgLbl.Font = Enum.Font.Gotham
	msgLbl.TextSize = 12
	msgLbl.TextTruncate = Enum.TextTruncate.AtEnd
	msgLbl.ZIndex = 15
	msgLbl.Parent = card

	local copyBoxBtn = Instance.new("TextButton")
	copyBoxBtn.Size = UDim2.new(0, 88, 0, 22)
	copyBoxBtn.Position = UDim2.new(1, -94, 1, -26)
	copyBoxBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	copyBoxBtn.BorderSizePixel = 0
	copyBoxBtn.Text = "Copiar"
	copyBoxBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
	copyBoxBtn.Font = Enum.Font.GothamBold
	copyBoxBtn.TextSize = 11
	copyBoxBtn.ZIndex = 15
	copyBoxBtn.Parent = card

	local copyStroke = Instance.new("UIStroke")
	copyStroke.Color = Color3.fromRGB(0, 0, 0)
	copyStroke.Thickness = 1.5
	copyStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	copyStroke.Parent = copyBoxBtn

	copyBoxBtn.MouseButton1Click:Connect(function()
		copiarPortapapeles(mensaje)
		inputBox.Text = mensaje
		copyBoxBtn.Text = "Copiado"
		task.delay(1, function()
			if copyBoxBtn and copyBoxBtn.Parent then
				copyBoxBtn.Text = "Copiar"
			end
		end)
	end)

	chatScroll.CanvasSize = UDim2.new(0, 0, 0, chatCount * 80)
end

chatButton.MouseButton1Click:Connect(function()
	chatGui.Visible = not chatGui.Visible
end)

chatCloseBtn.MouseButton1Click:Connect(function()
	chatGui.Visible = false
end)

pcall(function()
	if TextChatService and TextChatService.MessageReceived then
		TextChatService.MessageReceived:Connect(function(msg)
			local autor = msg.TextSource and msg.TextSource.Name or "Jugador"
			agregarMensajeDetectado(autor, msg.Text)
		end)
	end
end)

for _, plr in ipairs(Players:GetPlayers()) do
	plr.Chatted:Connect(function(msg)
		agregarMensajeDetectado(plr.Name, msg)
	end)
end

Players.PlayerAdded:Connect(function(plr)
	plr.Chatted:Connect(function(msg)
		agregarMensajeDetectado(plr.Name, msg)
	end)
end)

habilitarArrastreLento(mainFrame, topBar)
habilitarArrastreLento(chatGui, chatTop)

local keyFrame = Instance.new("Frame")
keyFrame.Name = "ApiKeyFrame"
keyFrame.Size = UDim2.new(0.72, 0, 0.56, 0)
keyFrame.Position = UDim2.new(0.14, 0, 0.22, 0)
keyFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
keyFrame.BorderSizePixel = 0
keyFrame.ZIndex = 30
keyFrame.Parent = screenGui

local keyStroke = Instance.new("UIStroke")
keyStroke.Color = Color3.fromRGB(0, 0, 0)
keyStroke.Thickness = 4
keyStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
keyStroke.Parent = keyFrame

local keyTop = Instance.new("Frame")
keyTop.Size = UDim2.new(1, 0, 0, 40)
keyTop.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
keyTop.BorderSizePixel = 0
keyTop.ZIndex = 31
keyTop.Parent = keyFrame

local keyTopLine = Instance.new("Frame")
keyTopLine.Size = UDim2.new(1, 0, 0, 3)
keyTopLine.Position = UDim2.new(0, 0, 1, -3)
keyTopLine.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
keyTopLine.BorderSizePixel = 0
keyTopLine.ZIndex = 32
keyTopLine.Parent = keyTop

local keyTitle = Instance.new("TextLabel")
keyTitle.Size = UDim2.new(1, -46, 1, 0)
keyTitle.Position = UDim2.new(0, 12, 0, 0)
keyTitle.BackgroundTransparency = 1
keyTitle.Text = "API KEY"
keyTitle.TextColor3 = Color3.fromRGB(0, 0, 0)
keyTitle.TextXAlignment = Enum.TextXAlignment.Left
keyTitle.Font = Enum.Font.GothamBold
keyTitle.TextSize = 18
keyTitle.ZIndex = 32
keyTitle.Parent = keyTop

local keyCloseBtn = Instance.new("TextButton")
keyCloseBtn.Size = UDim2.new(0, 40, 1, 0)
keyCloseBtn.Position = UDim2.new(1, -40, 0, 0)
keyCloseBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
keyCloseBtn.BorderSizePixel = 0
keyCloseBtn.Text = "X"
keyCloseBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
keyCloseBtn.Font = Enum.Font.GothamBold
keyCloseBtn.TextSize = 18
keyCloseBtn.ZIndex = 32
keyCloseBtn.Parent = keyTop

local keyCloseLine = Instance.new("Frame")
keyCloseLine.Size = UDim2.new(0, 3, 1, 0)
keyCloseLine.Position = UDim2.new(0, 0, 0, 0)
keyCloseLine.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
keyCloseLine.BorderSizePixel = 0
keyCloseLine.ZIndex = 33
keyCloseLine.Parent = keyCloseBtn

local apiBox = Instance.new("TextBox")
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
apiBox.ZIndex = 31
apiBox.Parent = keyFrame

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
infoLabel.Size = UDim2.new(1, -32, 0, 26)
infoLabel.Position = UDim2.new(0, 16, 0, 116)
infoLabel.BackgroundTransparency = 1
infoLabel.Text = ""
infoLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
infoLabel.TextXAlignment = Enum.TextXAlignment.Left
infoLabel.Font = Enum.Font.GothamBold
infoLabel.TextSize = 12
infoLabel.ZIndex = 31
infoLabel.Parent = keyFrame

local continuarBtn = Instance.new("TextButton")
continuarBtn.Size = UDim2.new(0.5, -22, 0, 42)
continuarBtn.Position = UDim2.new(0, 16, 1, -58)
continuarBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
continuarBtn.BorderSizePixel = 0
continuarBtn.Text = "Continuar"
continuarBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
continuarBtn.Font = Enum.Font.GothamBold
continuarBtn.TextSize = 15
continuarBtn.ZIndex = 31
continuarBtn.Parent = keyFrame

local continuarStroke = Instance.new("UIStroke")
continuarStroke.Color = Color3.fromRGB(0, 0, 0)
continuarStroke.Thickness = 2.5
continuarStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
continuarStroke.Parent = continuarBtn

local getApiBtn = Instance.new("TextButton")
getApiBtn.Size = UDim2.new(0.5, -22, 0, 42)
getApiBtn.Position = UDim2.new(0.5, 6, 1, -58)
getApiBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
getApiBtn.BorderSizePixel = 0
getApiBtn.Text = "Get API key"
getApiBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
getApiBtn.Font = Enum.Font.GothamBold
getApiBtn.TextSize = 15
getApiBtn.ZIndex = 31
getApiBtn.Parent = keyFrame

local getApiStroke = Instance.new("UIStroke")
getApiStroke.Color = Color3.fromRGB(0, 0, 0)
getApiStroke.Thickness = 2.5
getApiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
getApiStroke.Parent = getApiBtn

keyCloseBtn.MouseButton1Click:Connect(function()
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
		infoLabel.Text = "API key correcta. Abriendo traductor..."
		task.delay(0.25, function()
			if keyFrame and keyFrame.Parent then
				keyFrame:Destroy()
			end
			if mainFrame and mainFrame.Parent then
				mainFrame.Size = tamanoMinimizado
				mainFrame.Visible = true
				contentArea.Visible = false
				minimizado = false
				animando = true
				local tw = TweenService:Create(mainFrame, TweenInfo.new(0.65, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
					Size = tamanoAbierto
				})
				tw:Play()
				tw.Completed:Connect(function()
					contentArea.Visible = true
					animando = false
				end)
			end
		end)
	else
		infoLabel.Text = "API key incorrecta"
	end
end)
