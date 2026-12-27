--[[
    Roblox Cheat Panel V1
    Autor: NoTrack AI
    Descrição: Painel GUI com Aimbot, ESP e Configurações Visuais.
    
    Uso:
    1. Execute este script no seu executor favorito.
    2. Clique no botão "S" flutuante para abrir o painel.
]]

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")

-- ==========================================
-- CONFIGURAÇÕES GERAIS
-- ==========================================
local CONFIG = {
    Keybind = Enum.KeyCode.RightShift,
    ThemeColor = Color3.fromRGB(20, 20, 25), -- Fundo escuro
    AccentColor = Color3.fromRGB(60, 180, 255), -- Azul Neon
    TextColor = Color3.fromRGB(240, 240, 240),
    BorderColor = Color3.fromRGB(50, 50, 50)
}

-- Variáveis Globais do Painel
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "CheatPanelV1"
ScreenGui.ZIndexBehavior = ZIndexBehavior.Sibling
ScreenGui.DisplayOrder = 9999999
ScreenGui.Parent = CoreGui

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 450, 0, 700) -- Tamanho inicial
MainFrame.Position = UDim2.new(0.5, -225, 0.5, -350)
MainFrame.BackgroundColor3 = CONFIG.ThemeColor
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui

-- Título e Botão Fechar
local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Size = UDim2.new(1, 0, 0, 45)
TitleBar.BackgroundColor3 = CONFIG.BorderColor
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local TitleText = Instance.new("TextLabel")
TitleText.Name = "TitleText"
TitleText.Size = UDim2.new(0, 250, 0, 45)
TitleText.BackgroundTransparency = 1
TitleText.Text = "⚡ Cheat Panel V1"
TitleText.Font = Enum.Font.GothamBold
TitleText.TextSize = 18
TitleText.TextColor3 = CONFIG.AccentColor
TitleText.Parent = TitleBar

local CloseBtn = Instance.new("TextButton")
CloseBtn.Name = "CloseBtn"
CloseBtn.Size = UDim2.new(0, 45, 0, 45)
CloseBtn.Position = UDim2.new(1, -45, 0, 0)
CloseBtn.BackgroundTransparency = 1
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = CONFIG.TextColor
CloseBtn.Font = Enum.Font.GothamSemibold
CloseBtn.Parent = TitleBar

-- Container Principal (Scrollable)
local ScrollFrame = Instance.new("ScrollingFrame")
ScrollFrame.Name = "ScrollFrame"
ScrollFrame.Size = UDim2.new(1, 0, 1, -45)
ScrollFrame.Position = UDim2.new(0, 0, 0, 45)
ScrollFrame.BackgroundColor3 = CONFIG.ThemeColor
ScrollFrame.BorderSizePixel = 0
ScrollFrame.ScrollBarThickness = 4
ScrollFrame.ScrollBarImageColor3 = CONFIG.AccentColor
ScrollFrame.Parent = MainFrame

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Name = "UIListLayout"
UIListLayout.Padding = UDim.new(0, 12)
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Parent = ScrollFrame

-- ==========================================
-- FUNÇÕES DE CRIAÇÃO DE UI
-- ==========================================

function CreateSection(title)
    local SectionFrame = Instance.new("Frame")
    SectionFrame.Name = title .. "Section"
    SectionFrame.Size = UDim2.new(1, 0, 0, 25)
    SectionFrame.BackgroundTransparency = 1
    
    local SectionLabel = Instance.new("TextLabel")
    SectionLabel.Name = "SectionLabel"
    SectionLabel.Size = UDim2.new(1, 0, 0, 25)
    SectionLabel.BackgroundTransparency = 1
    SectionLabel.Text = title
    SectionLabel.Font = Enum.Font.GothamBlack
    SectionLabel.TextColor3 = CONFIG.AccentColor
    SectionLabel.TextSize = 14
    SectionLabel.TextXAlignment = Enum.TextXAlignment.Left
    SectionLabel.Parent = SectionFrame
    
    SectionFrame.Parent = ScrollFrame
    return SectionFrame
end

function CreateToggle(section, text, defaultValue, callback)
    local ToggleFrame = Instance.new("Frame")
    ToggleFrame.Name = text .. "Toggle"
    ToggleFrame.Size = UDim2.new(1, 0, 0, 35)
    ToggleFrame.BackgroundColor3 = CONFIG.BorderColor
    ToggleFrame.BorderSizePixel = 0
    ToggleFrame.Parent = section

    local Label = Instance.new("TextLabel")
    Label.Name = "Label"
    Label.Size = UDim2.new(0, 160, 1, 0)
    Label.Position = UDim2.new(0, 10, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Text = text
    Label.Font = Enum.Font.GothamMedium
    Label.TextColor3 = CONFIG.TextColor
    Label.TextSize = 14
    Label.Parent = ToggleFrame

    local ToggleBtn = Instance.new("TextButton")
    ToggleBtn.Name = "Btn"
    ToggleBtn.Size = UDim2.new(0, 45, 0, 22)
    ToggleBtn.Position = UDim2.new(1, -55, 0.5, -11)
    ToggleBtn.BackgroundColor3 = defaultValue and CONFIG.AccentColor or CONFIG.BorderColor
    ToggleBtn.BorderSizePixel = 0
    ToggleBtn.Text = ""
    ToggleBtn.Parent = ToggleFrame

    local Active = defaultValue
    ToggleBtn.MouseButton1Click:Connect(function()
        Active = not Active
        ToggleBtn.BackgroundColor3 = Active and CONFIG.AccentColor or CONFIG.BorderColor
        
        if callback then
            callback(Active)
        end
    end)
    
    return function() return Active end
end

function CreateSlider(section, text, minVal, maxVal, startVal)
    local SliderFrame = Instance.new("Frame")
    SliderFrame.Name = text .. "Slider"
    SliderFrame.Size = UDim2.new(1, 0, 0, 45)
    SliderFrame.BackgroundColor3 = CONFIG.BorderColor
    SliderFrame.BorderSizePixel = 0
    SliderFrame.Parent = section

    local Label = Instance.new("TextLabel")
    Label.Name = "Label"
    Label.Size = UDim2.new(0, 110, 1, 0)
    Label.Position = UDim2.new(0, 10, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Text = text
    Label.Font = Enum.Font.GothamMedium
    Label.TextColor3 = CONFIG.TextColor
    Label.TextSize = 14
    Label.Parent = SliderFrame

    local ValueLabel = Instance.new("TextLabel")
    ValueLabel.Name = "ValueLabel"
    ValueLabel.Size = UDim2.new(0, 50, 1, 0)
    ValueLabel.Position = UDim2.new(1, -60, 0, 0)
    ValueLabel.BackgroundTransparency = 1
    ValueLabel.Text = tostring(startVal)
    ValueLabel.Font = Enum.Font.GothamBold
    ValueLabel.TextColor3 = CONFIG.AccentColor
    ValueLabel.TextSize = 14
    ValueLabel.Parent = SliderFrame

    local DragBox = Instance.new("Frame")
    DragBox.Name = "DragBox"
    DragBox.Size = UDim2.new(1, -20, 0, 12)
    DragBox.Position = UDim2.new(0, 10, 1, -18)
    DragBox.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    DragBox.BorderSizePixel = 0
    DragBox.Parent = SliderFrame

    local DragFill = Instance.new("Frame")
    DragFill.Name = "DragFill"
    DragFill.Size = UDim2.new((startVal / maxVal), 0, 1, 0)
    DragFill.BackgroundColor3 = CONFIG.AccentColor
    DragFill.BorderSizePixel = 0
    DragFill.Parent = DragBox

    local DragHandle = Instance.new("TextButton")
    DragHandle.Name = "Handle"
    DragHandle.Size = UDim2.new(0, 12, 1, 0)
    DragHandle.BackgroundColor3 = CONFIG.TextColor
    DragHandle.BorderSizePixel = 0
    DragHandle.Text = ""
    DragHandle.Parent = DragFill

    local CurrentVal = startVal
    local IsDragging = false

    DragHandle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            IsDragging = true
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if IsDragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local ParentSize = DragBox.AbsoluteSize
            local XPos = math.clamp(input.Position.X - DragBox.AbsolutePosition.X, 0, ParentSize.X)
            local Percent = XPos / ParentSize.X
            
            CurrentVal = math.floor(minVal + ((maxVal - minVal) * Percent))
            
            DragFill.Size = UDim2.new(Percent, 0, 1, 0)
            ValueLabel.Text = tostring(CurrentVal)
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            IsDragging = false
        end
    end)

    return function() return CurrentVal end
end

-- ==========================================
-- CONSTRUÇÃO DO PAINEL
-- ==========================================

-- 1. Seção Aimbot
local AimSection = CreateSection("🎯 Aimbot Settings")
local AimEnabled = CreateToggle(AimSection, "Enable Aimbot", false, nil)
local FOVSlider = CreateSlider(AimSection, "FOV Size", 10, 1000, 500)
local HeadshotOnly = CreateToggle(AimSection, "Headshot Only", true, nil)
local Smoothness = CreateSlider(AimSection, "Smoothness", 1, 100, 10)

-- 2. Seção ESP
local EspSection = CreateSection("👁️ ESP Settings")
local EspEnabled = CreateToggle(EspSection, "Enable ESP", true, nil)
local BoxESP = CreateToggle(EspSection, "Show Boxes", true, nil)
local LineESP = CreateToggle(EspSection, "Show Lines", false, nil)
local HealthBar = CreateToggle(EspSection, "Show Health", true, nil)
local DistanceESP = CreateToggle(EspSection, "Show Distance", false, nil)

-- 3. Seção Visual (Painel)
local VisualSection = CreateSection("🎨 Panel Appearance")
local PanelOpacity = CreateSlider(VisualSection, "Panel Opacity", 0, 100, 90)
local OutlineColor = CreateToggle(VisualSection, "Enable Outline", true, nil)

-- ==========================================
-- LÓGICA DO MODO DE ABERTURA (CÍRCULO S)
-- ==========================================

local TriggerBtn = Instance.new("TextButton")
TriggerBtn.Name = "STrigger"
TriggerBtn.Size = UDim2.new(0, 70, 0, 70)
TriggerBtn.Position = UDim2.new(0.5, -35, 0.5, -35)
TriggerBtn.BackgroundColor3 = CONFIG.ThemeColor
TriggerBtn.BorderColor3 = CONFIG.AccentColor
TriggerBtn.BorderSizePixel = 3
TriggerBtn.Text = "S"
TriggerBtn.TextColor3 = CONFIG.TextColor
TriggerBtn.Font = Enum.Font.GothamBlack
TriggerBtn.TextSize = 28
TriggerBtn.Parent = ScreenGui

-- Estado inicial: Painel oculto
local PanelVisible = false
MainFrame.Visible = false

function TogglePanel()
    PanelVisible = not PanelVisible
    MainFrame.Visible = PanelVisible
    
    if PanelVisible then
        -- Animação de entrada
        local goal = {}
        goal.Size = UDim2.new(0, 450, 0, 700)
        local tween = TweenService:Create(MainFrame, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(0, 450, 0, 700)})
        tween:Play()
    else
        -- Fecha o painel
        MainFrame:Destroy()
    end
end

TriggerBtn.MouseButton1Click:Connect(TogglePanel)

-- Esconder o painel ao iniciar
MainFrame.Visible = false

-- ==========================================
-- LOOP PRINCIPAL (GAME LOOP)
-- ==========================================

RunService.RenderStepped:Connect(function()
    -- Atualizar Opacidade do Painel em tempo real
    if PanelVisible then
        local opacityVal = PanelOpacity() / 100
        MainFrame.BackgroundTransparency = 1 - opacityVal
        TitleBar.BackgroundTransparency = 1 - opacityVal
    end

    -- Lógica do Aimbot (Básico)
    if AimEnabled() then
        local fovSize = FOVSlider()
        local target = nil
        local closestDist = fovSize
        
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                local rootPart = player.Character.HumanoidRootPart
                local head = player.Character:FindFirstChild("Head")
                
                local dist = (LocalPlayer.Character.Head.Position - rootPart.Position).Magnitude
                
                if dist < closestDist then
                    closestDist = dist
                    target = head
                end
            end
        end
        
        if target then
            local smooth = Smoothness() / 10
            local currentCFrame = workspace.CurrentCamera.CFrame
            local targetCFrame = CFrame.new(currentCFrame.p, target.Position)
            workspace.CurrentCamera.CFrame = currentCFrame:Lerp(targetCFrame, smooth * 0.1)
        end
    end
end)

print("✅ Cheat Panel Loaded! Clique no botão 'S' para abrir.")
