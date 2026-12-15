local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer

local config = {
	autoFarm = false,
	autoBoss = false,
	autoObjetos = false,
	autoTransformar = false,
	autoHabilidades = false,
	alturaSegura = 8.5,
	saltoInfinito = false,
	velocidadExtra = false
}

local function obtenerPadreGui()
	if type(gethui) == "function" then
		local ok, hui = pcall(gethui)
		if ok and hui then return hui end
	end
	local okCore = pcall(function() local _ = CoreGui.Name end)
	if okCore then return CoreGui end
	return player:WaitForChild("PlayerGui")
end

local padreGui = obtenerPadreGui()
if padreGui:FindFirstChild("OminiX_DeltaHub") then
	padreGui.OminiX_DeltaHub:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "OminiX_DeltaHub"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.DisplayOrder = 2147483647
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = padreGui

local function hacerArrastrableMovil(objetoGui, alHacerClic)
	local arrastrando = false
	local seMovio = false
	local inicioToque
	local posicionInicial

	objetoGui.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
			arrastrando = true
			seMovio = false
			inicioToque = input.Position
			posicionInicial = objetoGui.Position
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if arrastrando and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
			local delta = input.Position - inicioToque
			if delta.Magnitude > 8 then
				seMovio = true
			end
			objetoGui.Position = UDim2.new(
				posicionInicial.X.Scale,
				posicionInicial.X.Offset + delta.X,
				posicionInicial.Y.Scale,
				posicionInicial.Y.Offset + delta.Y
			)
		end
	end)

	UserInputService.InputEnded:Connect(function(input)
		if arrastrando and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1) then
			arrastrando = false
			if not seMovio and alHacerClic then
				alHacerClic()
			end
		end
	end)
end

-- Panel Principal
local panelPrincipal = Instance.new("Frame")
panelPrincipal.Name = "PanelOminiX"
panelPrincipal.Size = UDim2.new(0, 340, 0, 235)
panelPrincipal.Position = UDim2.new(0.5, -170, 0.5, -117)
panelPrincipal.BackgroundColor3 = Color3.fromRGB(14, 18, 16)
panelPrincipal.BorderSizePixel = 0
panelPrincipal.Active = true
panelPrincipal.ZIndex = 999999
panelPrincipal.Parent = screenGui

local esquinaPanel = Instance.new("UICorner")
esquinaPanel.CornerRadius = UDim.new(0, 12)
esquinaPanel.Parent = panelPrincipal

local bordePanel = Instance.new("UIStroke")
bordePanel.Color = Color3.fromRGB(57, 255, 20)
bordePanel.Thickness = 2
bordePanel.Parent = panelPrincipal

local barraSuperior = Instance.new("Frame")
barraSuperior.Size = UDim2.new(1, 0, 0, 36)
barraSuperior.BackgroundColor3 = Color3.fromRGB(20, 28, 22)
barraSuperior.BorderSizePixel = 0
barraSuperior.ZIndex = 1000000
barraSuperior.Parent = panelPrincipal

local esquinaBarra = Instance.new("UICorner")
esquinaBarra.CornerRadius = UDim.new(0, 12)
esquinaBarra.Parent = barraSuperior

local titulo = Instance.new("TextLabel")
titulo.Size = UDim2.new(1, -48, 1, 0)
titulo.Position = UDim2.new(0, 12, 0, 0)
titulo.BackgroundTransparency = 1
titulo.Text = "OMINI-X 9.6 | DELTA"
titulo.TextColor3 = Color3.fromRGB(57, 255, 20)
titulo.TextSize = 13
titulo.Font = Enum.Font.GothamBlack
titulo.TextXAlignment = Enum.TextXAlignment.Left
titulo.ZIndex = 1000001
titulo.Parent = barraSuperior

local botonCerrar = Instance.new("TextButton")
botonCerrar.Name = "BotonCerrar"
botonCerrar.Size = UDim2.new(0, 30, 0, 28)
botonCerrar.Position = UDim2.new(1, -35, 0, 4)
botonCerrar.BackgroundColor3 = Color3.fromRGB(190, 40, 40)
botonCerrar.Text = "X"
botonCerrar.TextColor3 = Color3.fromRGB(255, 255, 255)
botonCerrar.TextSize = 14
botonCerrar.Font = Enum.Font.GothamBold
botonCerrar.ZIndex = 1000002
botonCerrar.Parent = barraSuperior

local esquinaCerrar = Instance.new("UICorner")
esquinaCerrar.CornerRadius = UDim.new(0, 6)
esquinaCerrar.Parent = botonCerrar

local barraTabs = Instance.new("Frame")
barraTabs.Size = UDim2.new(0, 92, 1, -44)
barraTabs.Position = UDim2.new(0, 6, 0, 40)
barraTabs.BackgroundColor3 = Color3.fromRGB(18, 24, 20)
barraTabs.BorderSizePixel = 0
barraTabs.ZIndex = 1000000
barraTabs.Parent = panelPrincipal

local esquinaTabs = Instance.new("UICorner")
esquinaTabs.CornerRadius = UDim.new(0, 8)
esquinaTabs.Parent = barraTabs

local layoutTabs = Instance.new("UIListLayout")
layoutTabs.Padding = UDim.new(0, 4)
layoutTabs.HorizontalAlignment = Enum.HorizontalAlignment.Center
layoutTabs.Parent = barraTabs

local contenedorOpciones = Instance.new("Frame")
contenedorOpciones.Size = UDim2.new(1, -108, 1, -44)
contenedorOpciones.Position = UDim2.new(0, 102, 0, 40)
contenedorOpciones.BackgroundColor3 = Color3.fromRGB(20, 26, 22)
contenedorOpciones.BorderSizePixel = 0
contenedorOpciones.ZIndex = 1000000
contenedorOpciones.Parent = panelPrincipal

local esquinaContenedor = Instance.new("UICorner")
esquinaContenedor.CornerRadius = UDim.new(0, 8)
esquinaContenedor.Parent = contenedorOpciones

-- Círculo Flotante
local circuloFlotante = Instance.new("TextButton")
circuloFlotante.Name = "NucleoFlotante"
circuloFlotante.Size = UDim2.new(0, 52, 0, 52)
circuloFlotante.Position = UDim2.new(0.05, 0, 0.45, -26)
circuloFlotante.BackgroundColor3 = Color3.fromRGB(14, 20, 15)
circuloFlotante.Text = "X"
circuloFlotante.TextColor3 = Color3.fromRGB(57, 255, 
