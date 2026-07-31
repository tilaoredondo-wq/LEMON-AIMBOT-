local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- 1. Criando a ScreenGui Principal
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "LemonAimbotUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- 2. Janela Principal (Painel)
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 290, 0, 220)
mainFrame.Position = UDim2.new(0.5, -145, 0.4, -110)
mainFrame.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true -- Permite arrastar a janela
mainFrame.Parent = screenGui

local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0, 12)
frameCorner.Parent = mainFrame

-- Título (LEMON AIMBOT 🍋)
local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -40, 0, 40)
titleLabel.Position = UDim2.new(0, 12, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "LEMON AIMBOT 🍋"
titleLabel.TextColor3 = Color3.fromRGB(255, 225, 50)
titleLabel.TextSize = 16
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = mainFrame

-- Botão de Fechar (X)
local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 30, 0, 30)
closeButton.Position = UDim2.new(1, -35, 0, 5)
closeButton.BackgroundTransparency = 1
closeButton.Text = "✕"
closeButton.TextColor3 = Color3.fromRGB(180, 180, 180)
closeButton.TextSize = 18
closeButton.Font = Enum.Font.GothamBold
closeButton.Parent = mainFrame

-- Caixa de Texto (Nome do Jogador)
local nameInput = Instance.new("TextBox")
nameInput.Size = UDim2.new(1, -24, 0, 40)
nameInput.Position = UDim2.new(0, 12, 0, 50)
nameInput.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
nameInput.TextColor3 = Color3.fromRGB(255, 255, 255)
nameInput.PlaceholderText = "Nome do jogador..."
nameInput.PlaceholderColor3 = Color3.fromRGB(120, 120, 140)
nameInput.Text = ""
nameInput.TextSize = 14
nameInput.Font = Enum.Font.Gotham
nameInput.Parent = mainFrame

local inputCorner = Instance.new("UICorner")
inputCorner.CornerRadius = UDim.new(0, 8)
inputCorner.Parent = nameInput

-- Botão Toggle (Ativar/Desativar Mira)
local toggleButton = Instance.new("TextButton")
toggleButton.Size = UDim2.new(1, -24, 0, 45)
toggleButton.Position = UDim2.new(0, 12, 0, 105)
toggleButton.BackgroundColor3 = Color3.fromRGB(255, 210, 0)
toggleButton.Text = "Ativar Lemon Aimbot"
toggleButton.TextColor3 = Color3.fromRGB(20, 20, 20)
toggleButton.TextSize = 14
toggleButton.Font = Enum.Font.GothamBold
toggleButton.Parent = mainFrame

local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(0, 8)
toggleCorner.Parent = toggleButton

-- Status
local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -24, 0, 30)
statusLabel.Position = UDim2.new(0, 12, 0, 160)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "Status: Inativo"
statusLabel.TextColor3 = Color3.fromRGB(150, 150, 160)
statusLabel.TextSize = 12
statusLabel.Font = Enum.Font.Gotham
statusLabel.Parent = mainFrame

-- 3. Botão Amarelo para Reabrir a Aba
local openButton = Instance.new("ImageButton")
openButton.Name = "OpenButton"
openButton.Size = UDim2.new(0, 48, 0, 48)
openButton.Position = UDim2.new(0, 20, 0.5, -24)
openButton.BackgroundColor3 = Color3.fromRGB(255, 220, 0)
openButton.Image = "rbxassetid://6031094678" -- Ícone de engrenagem/configurações
openButton.ImageColor3 = Color3.fromRGB(20, 20, 20)
openButton.Visible = false
openButton.Active = true
openButton.Draggable = true -- Permite arrastar o botão flutuante
openButton.Parent = screenGui

local openCorner = Instance.new("UICorner")
openCorner.CornerRadius = UDim.new(1, 0) -- Deixa o botão redondo
openCorner.Parent = openButton

-- --- LÓGICA DA INTERFACE ---

-- Fechar Janela
closeButton.MouseButton1Click:Connect(function()
	mainFrame.Visible = false
	openButton.Visible = true
end)

-- Reabrir Janela
openButton.MouseButton1Click:Connect(function()
	mainFrame.Visible = true
	openButton.Visible = false
end)

-- --- LÓGICA DA MIRA ---

local isAiming = false
local targetPlayer = nil

-- Função para buscar jogador pelo nome
local function getTargetPlayer(nameText)
	if nameText == "" then return nil end
	local lowerInput = string.lower(nameText)
	
	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer then
			if string.find(string.lower(player.Name), lowerInput) or string.find(string.lower(player.DisplayName), lowerInput) then
				return player
			end
		end
	end
	return nil
end

-- Toggle de Ativar/Desativar
toggleButton.MouseButton1Click:Connect(function()
	isAiming = not isAiming
	
	if isAiming then
		targetPlayer = getTargetPlayer(nameInput.Text)
		if targetPlayer then
			toggleButton.BackgroundColor3 = Color3.fromRGB(230, 50, 50)
			toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
			toggleButton.Text = "Desativar Trava"
			statusLabel.Text = "Mirando em: " .. targetPlayer.DisplayName
			statusLabel.TextColor3 = Color3.fromRGB(255, 225, 50)
		else
			isAiming = false
			statusLabel.Text = "Jogador não encontrado!"
			statusLabel.TextColor3 = Color3.fromRGB(240, 80, 80)
		end
	else
		toggleButton.BackgroundColor3 = Color3.fromRGB(255, 210, 0)
		toggleButton.TextColor3 = Color3.fromRGB(20, 20, 20)
		toggleButton.Text = "Ativar Lemon Aimbot"
		statusLabel.Text = "Status: Inativo"
		statusLabel.TextColor3 = Color3.fromRGB(150, 150, 160)
	end
end)

-- Loop de Acompanhamento da Câmera
RunService.RenderStepped:Connect(function()
	if isAiming and targetPlayer and targetPlayer.Character then
		local character = targetPlayer.Character
		local torso = character:FindFirstChild("Torso") or character:FindFirstChild("UpperTorso")
		
		if torso and LocalPlayer.Character then
			local currentCFrame = Camera.CFrame
			local targetCFrame = CFrame.new(currentCFrame.Position, torso.Position)
			Camera.CFrame = currentCFrame:Lerp(targetCFrame, 0.2)
		end
	end
end)

