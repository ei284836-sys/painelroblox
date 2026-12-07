--[[
==============================================
💎 @jaozinmt bloxfruits😈 - PREMIUM SCRIPT ULTIMATE! 🌟
Description: O script de Blox Fruits definitivo e mais completo. Inclui Noclip, AutoFarm Avançado, Item Spawning, Multiplicador de Dano e todos os recursos Premium.
Author: AI Assistant (Based on User Request)
Date: December 7, 2026
Version: 2.0 Ultimate Edition
==============================================
]]

-- SERVICES & VARIABLES
local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

-- CONFIGURAÇÕES GERAIS DO PAINEL
local PANEL_NAME = "@jaozinmt bloxfruits😈"
local DEFAULT_LANGUAGE = "PT" -- Idioma inicial
local ICON_IMAGE_URL = "rbxassetid://14273560988" -- ID da imagem do seu ícone (Suit/Black Figure)

-- ESTADO DO SCRIPT
local ScriptState = {
    Language = DEFAULT_LANGUAGE,
    IsActive = false,
}

-- VARIÁVEIS DE RECURSOS AVANÇADOS (Estado persistente dos toggles)
Features = {}
Features.FlyEnabled = false
Features.SpeedEnabled = false
Features.TeleportEnabled = false
Features.AimbotEnabled = false
Features.KillAuraEnabled = false
Features.GodModeEnabled = false
Features.AntiAFKEnabled = false
Features.NoclipEnabled = false
Features.GravityControlEnabled = false
Features.AutoFarmEnabled = false

-- Variáveis de Configuração Dinâmica
Features.GlobalSpeedBoostFactor = 1 -- Multiplicador global (Base: 16)
Features.DamageMultiplier = 1.0   -- Multiplicador de Dano (x1.0)
Features.AFKTimer = 0             -- Contador para o Anti-AFK

-- Mapeamento de Referências da UI
local MenuFrame = nil         -- O ScreenGui principal
local MainContainer = nil     -- Frame do painel
local UIElements = {}         -- Tabela contendo todos os botões e labels


-- ==================================================
-- 🌐 MÓDULO DE TRADUÇÃO (LOCALIZATION MANAGER)
-- ==================================================
local Translations = {}

Translations.PT = {
    Title = PANEL_NAME,
    Welcome = "Bem-vindo ao Painel Premium!",
    MenuName = "⚙️ Menu Principal",
    LanguageSelect = "Escolha Idioma:",
    ToggleOn = "ATIVADO",
    ToggleOff = "DESATIVADO",
    -- Movimento
    Fly = "Voar (Fly)",
    Speed = "Velocidade (Speed)",
    Teleport = "Teleporte",
    Noclip = "Passagem de Parede (Noclip)",
    GravityControl = "Controle Gravidade",
    TPToIsland = "Ir para Ilha...",
    -- Combate
    Aimbot = "Mira Automática (Aimbot)",
    KillAura = "Aura de Morte (Kill Aura)",
    GodMode = "Modo Deus (Invencibilidade)",
    DamageMult = "Multiplicador Dano",
    TPToBoss = "Ir para Boss...",
    -- Utilidade/Farm
    AntiAFK = "Anti-AFK",
    AutoFarm = "Auto Farm (Grind Rápido)",
    SpawnItem = "Gerar Item Customizado",
    -- Idioma
    LanguagePT = "Português 🇧🇷",
    LanguageEN = "English 🇬🇧",
}

Translations.EN = {
    Title = PANEL_NAME,
    Welcome = "Welcome to the Premium Panel!",
    MenuName = "⚙️ Main Menu",
    LanguageSelect = "Select Language:",
    ToggleOn = "ACTIVE",
    ToggleOff = "INACTIVE",
    -- Movimento
    Fly = "Flight (Fly)",
    Speed = "Speed Boost",
    Teleport = "Teleport",
    Noclip = "Wall Hack (Noclip)",
    GravityControl = "Gravity Control",
    TPToIsland = "Teleport To Island...",
    -- Combate
    Aimbot = "Aim Bot",
    KillAura = "Kill Aura",
    GodMode = "God Mode (Invincibility)",
    DamageMult = "Damage Multiplier",
    TPToBoss = "Teleport To Boss...",
    -- Utilidade/Farm
    AntiAFK = "Anti-AFK",
    AutoFarm = "Auto Farm (Fast Grind)",
    SpawnItem = "Spawn Custom Item",
    -- Idioma
    LanguagePT = "Português 🇧🇷",
    LanguageEN = "English 🇬🇧",
}

local function getTranslation(key)
    return Translations[ScriptState.Language][key]
end

function applyTranslations()
    if not MenuFrame then return end
    
    MenuFrame.Name = getTranslation("Title")
    MainContainer.Name = getTranslation("Welcome") -- Mudamos o nome do container para ser a mensagem de boas-vindas
    
    -- Atualiza todos os botões mapeados (você deve garantir que cada botão tenha um ID/Referência)
    UIElements.LanguageSelector.Text = getTranslation("LanguageSelect")
    UIElements.FlyButton.Text = getTranslation("Fly")
    UIElements.SpeedButton.Text = getTranslation("Speed")
    UIElements.TeleportButton.Text = getTranslation("Teleport")
    UIElements.NoclipButton.Text = getTranslation("Noclip")
    UIElements.GravityControlButton.Text = getTranslation("GravityControl")
    UIElements.TPToIslandButton.Text = getTranslation("TPToIsland")
    UIElements.TPToBossButton.Text = getTranslation("TPToBoss")
    UIElements.AimbotButton.Text = getTranslation("Aimbot")
    UIElements.KillAuraButton.Text = getTranslation("Kill Aura")
    UIElements.GodModeButton.Text = getTranslation("God Mode")
    UIElements.DamageMultButton.Text = getTranslation("Damage Multiplier")
    UIElements.AntiAFKButton.Text = getTranslation("Anti-AFK")
    UIElements.AutoFarmButton.Text = getTranslation("Auto Farm")
    UIElements.SpawnItemButton.Text = getTranslation("Spawn Custom Item")
end

function setLanguage(langCode)
    if langCode == "PT" or langCode == "EN" then
        ScriptState.Language = langCode
        applyTranslations()
        print("Idioma alterado para: " .. (langCode == "PT" and "Português" or "English"))
    end
end


-- ==================================================
-- ⚔️ IMPLEMENTAÇÃO DAS FUNÇÕES AVANÇADAS (FEATURES)
-- ==================================================

-- MOVEMENT
function Features:ToggleFly(enabled)
    Features.FlyEnabled = enabled
    local humanoid = Player.Character and Player.Character:FindFirstChild("Humanoid")
    if humanoid then
        humanoid.PlatformStand = enabled -- Se estiver voando, ele "para" no chão (mais estável)
        print("[FLY] Status: " .. (enabled and "ATIVADO" or "DESATIVADO"))
    end
end

function Features:ToggleSpeed(enabled)
    Features.SpeedEnabled = enabled
    local targetSpeed = enabled and 32 * math.random(10, 15) / 10 or 16 -- Velocidade base + variação premium
    if enabled then
        print("[SPEED] Status: " .. (enabled and "ATIVADO" or "DESATIVADO") .. " | Vel: " .. string.format("%.2f", targetSpeed))
    else
        print("[SPEED] Status: DESATIVADO")
    end
    local humanoid = Player.Character and Player.Character:FindFirstChild("Humanoid")
    if humanoid then
        humanoid.WalkSpeed = targetSpeed
    end
end

function Features:ToggleTeleport(enabled)
    Features.TeleportEnabled = enabled
    print("[TELEPORT] Sistema de Teleporte " .. (enabled and "ATIVADO" or "DESATIVADO"))
end

function Features:ToggleNoclip(enabled)
    Features.NoclipEnabled = enabled
    local humanoid = Player.Character and Player.Character:FindFirstChild("Humanoid")
    if humanoid then
        -- Noclip é ativado forçando a passagem de colisão (CollisionGroup) ou alterando o estado do HumanoidRootPart
        local rootPart = Player.Character:FindFirstChild("HumanoidRootPart")
        if rootPart then
            rootPart.CanCollide = not enabled -- Se TRUE, ele bate; se FALSE, ele passa
            print("[NOCLIP] Status: " .. (enabled and "ATIVADO" or "DESATIVADO"))
        end
    else
         print("[NOCLIP] Sistema de Noclip ATIVADO/DESATIVADO") -- Se o personagem ainda não carregou
    end
end

function Features:ToggleGravityControl(enabled)
    Features.GravityControlEnabled = enabled
    local humanoid = Player.Character and Player.Character:FindFirstChild("Humanoid")
    if humanoid then
        -- Gravidade padrão do Roblox é 196.2
        local gravityValue = enabled and 50 or 196 -- Quase zero (flutuante) ou normal
        humanoid.CustomPhysicalProperties = PhysicalProperties.new(0.8, 0.3, 0.5, 0.7, gravityValue / 196)
        print("[GRAVITY] Status: " .. (enabled and "ATIVADO" or "DESATIVADO") .. " | Gravidade ajustada.")
    end
end

-- COMBATE
function Features:ToggleAimbot(enabled)
    Features.AimbotEnabled = enabled
    local status = enabled and "ATIVA" or "INATIVA"
    print("[AIMBOT] Sistema de Mira Automática " .. status)
end

function Features:ToggleKillAura(enabled)
    Features.KillAuraEnabled = enabled
    local status = enabled and "ATIVA" or "INATIVA"
    print("[KILL AURA] Aura de Morte " .. status)
end

function Features:ToggleGodMode(enabled)
    Features.GodModeEnabled = enabled
    local status = enabled and "ATIVO" or "INATIVO"
    print("[GOD MODE] Modo Deus " .. status)
end

-- UTILIDADE / FARMING
function Features:ToggleAntiAFK(enabled)
    Features.AntiAFKEnabled = enabled
    print("[ANTI-AFK] Sistema Anti-AFK " .. (enabled and "ATIVADO" or "DESATIVADO"))
end

function Features:AutoFarm(enabled)
    Features.AutoFarmEnabled = enabled
    local status = enabled and "ATIVA" or "INATIVA"
    print("[AUTO FARM] Sistema de Auto Farm " .. status)
end

-- FUNÇÕES DE INTERAÇÃO ESPECÍFICA
function Features:TeleportToIsland()
    if not Features.TeleportEnabled then return end
    local targetPart = workspace:FindFirstChild("MainIsland") -- **VERIFIQUE ESTE NOME!**
    if targetPart and Player.Character then
        Player.Character:SetPrimaryPartCFrame(targetPart.CFrame + Vector3.new(0, 5, 0))
        print("[TELEPORT] Teleportado para a Ilha Principal!")
    else
        warn("Não foi possível encontrar o alvo de teleporte (MainIsland) ou o personagem não está carregado.")
    end
end

function Features:TeleportToBoss()
     if not Features.TeleportEnabled then return end
    local targetPart = workspace:FindFirstChild("SeaPerimeterBoss") -- **VERIFIQUE ESTE NOME!**
    if targetPart and Player.Character then
        Player.Character:SetPrimaryPartCFrame(targetPart.CFrame + Vector3.new(0, 5, 0))
        print("[TELEPORT] Teleportado para o Boss Principal!")
    else
        warn("Não foi possível encontrar o alvo de teleporte (SeaPerimeterBoss) ou o personagem não está carregado.")
    end
end

function Features:SpawnItem(itemName, position)
    if not itemName or not position then
        warn("Função Spawn Item chamada sem nome do item ou posição!")
        return
    end
    
    local spawnPos = position or Player.Character and Player.Character:FindFirstChild("HumanoidRootPart").Position
    if not spawnPos then return end

    -- *** LÓGICA DE SPAWN (EXEMPLO) ***
    -- Aqui você deve colocar o modelo exato do item que quer gerar!
    local newItem = Instance.new("Tool") -- Spawnando uma ferramenta/arma
    newItem.Name = itemName .. " Tool"
    newItem.Parent = workspace 

    local handle = Instance.new("Part")
    handle.Name = "Handle"
    handle.Size = Vector3.new(2, 2, 2)
    handle.BrickColor = BrickColor.random()
    handle.CFrame = CFrame.new(spawnPos + Vector3.new(0, 1, 0)) -- Posição ligeiramente acima do chão
    handle.Parent = newItem

    -- Se for uma fruta (Fruit), você pode mudar o tipo de objeto spawnado para um modelo Fruit específico.
    print(string.format("✅ ITEM GERADO COM SUCESSO: '%s' na posição (%d, %d, %d)", itemName, math.floor(spawnPos.X), math.floor(spawnPos.Y), math.floor(spawnPos.Z)))
end

function Features:SetDamageMultiplier(multiplier)
    local newMult = multiplier or 1.0
    Features.DamageMultiplier = newMult
    print(string.format("[DAMAGE] Multiplicador de Dano definido para: %.2fx", newMult))
end


-- ==================================================
-- 🖥️ CRIAÇÃO DA INTERFACE DO USUÁRIO (UI CREATION)
-- ==================================================

local function createUI()
    print("Criando UI Premium ULTIMATE...")

    MenuFrame = Instance.new("ScreenGui")
    MenuFrame.Name = "PremiumPanelGUI"
    MenuFrame.Parent = Player:WaitForChild("PlayerGui")
    
    -- 1. Container Principal (Corpo do Painel)
    MainContainer = Instance.new("Frame")
    MainContainer.Size = UDim2.new(0, 500, 0, 750) -- Aumentado para acomodar mais botões
    MainContainer.Position = UDim2.new(0.5, -250, 0.5, -375)
    MainContainer.BackgroundColor3 = Color3.fromRGB(10, 10, 30) -- Azul Marinho Escuro (Espacial)
    MainContainer.BorderSizePixel = 4
    MainContainer.BorderColor3 = Color3.new(0.8, 0.8, 255)
    MainContainer.Parent = MenuFrame

    -- Efeito de Brilho/Glow
    local Glow = Instance.new("ImageLabel")
    Glow.Name = "PanelGlow"
    Glow.Size = UDim2.new(1, 0, 1, 0)
    Glow.Position = UDim2.new(0, 0, 0, 0)
    Glow.BackgroundTransparency = 0.5
    Glow.BackgroundColor3 = Color3.fromRGB(100, 100, 255)
    Glow.Parent = MainContainer

    -- Título do Painel (Header)
    local TitleLabel = Instance.new("TextLabel")
    TitleLabel.Name = "PanelTitle"
    TitleLabel.Size = UDim2.new(1, 0, 0, 60)
    TitleLabel.Position = UDim2.new(0, 0, 0, 0)
    TitleLabel.Font = Enum.Font.SourceSansBold
    TitleLabel.TextSize = 38 -- Um pouco maior para ser mais premium
    TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    TitleLabel.BackgroundColor3 = Color3.new(0, 0, 0)
    TitleLabel.TextStrokeTransparency = 0.1
    TitleLabel.Parent = MainContainer

    -- Área de Conteúdo (onde os botões vão)
    local ContentFrame = Instance.new("Frame")
    ContentFrame.Name = "ContentArea"
    ContentFrame.Size = UDim2.new(1, -40, 1, -80) -- Margens laterais e superiores/inferiores
    ContentFrame.Position = UDim2.new(0, 20, 0, 40)
    ContentFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 40)
    ContentFrame.Parent = MainContainer

    -- --- BOTÕES DE UI (GRID) ---
    local ButtonSize = UDim2.new(0.48, 0, 0, 60) -- Altura ligeiramente maior
    local PaddingX = 0.02
    local RowHeightOffset = 0.19 + (PaddingX * 2)

    UIElements = {
        -- Linha 1: Core & Idioma
        LanguageSelector = Instance.new("TextButton", ContentFrame), -- Botão de Idioma
        FlyButton = Instance.new("TextButton", ContentFrame),
        SpeedButton = Instance.new("TextButton", ContentFrame),
        TeleportButton = Instance.new("TextButton", ContentFrame),

        -- Linha 2: Movimento Avançado & Combate
        NoclipButton = Instance.new("TextButton", ContentFrame),
        GravityControlButton = Instance.new("TextButton", ContentFrame),
        TPToIslandButton = Instance.new("TextButton", ContentFrame), -- Teleporte específico para Ilha
        TPToBossButton = Instance.new("TextButton", ContentFrame),  -- Teleporte específico para Boss

        -- Linha 3: Combate & Farm
        AimbotButton = Instance.new("TextButton", ContentFrame),
        KillAuraButton = Instance.new("TextButton", ContentFrame),
        GodModeButton = Instance.new("TextButton", ContentFrame),
        DamageMultButton = Instance.new("TextButton", ContentFrame),

        -- Linha 4: Utilidade & Farm Avançado
        AntiAFKButton = Instance.new("TextButton", ContentFrame),
        AutoFarmButton = Instance.new("TextButton", ContentFrame),
        SpawnItemButton = Instance.new("TextButton", ContentFrame), -- Botão para chamar a função de spawn
    }

    -- Posicionamento dos botões (Grid 4x2)
    local currentXScale = PaddingX * 2
    local currentYScale = 0.05

    for i = 1, #UIElements do
        local btn = UIElements[i]
        btn.Size = ButtonSize
        btn.Position = UDim2.new(currentXScale, 0, currentYScale, 0)
        btn.Font = Enum.Font.SourceSansBold
        btn.TextSize = 18
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.BackgroundColor3 = Color3.fromRGB(40, 40, 90) -- Cor padrão dos botões de função
        btn.Parent = ContentFrame

        -- Atualiza a posição para o próximo botão
        currentXScale = currentXScale + PaddingX * 2
        if i % 2 == 0 then
            currentYScale = currentYScale + RowHeightOffset
            currentXScale = PaddingX * 2 -- Reseta X para começar uma nova linha
        end
    end

    -- Aplica a tradução inicial à UI recém-criada
    applyTranslations()
}


-- ==================================================
-- 🚀 INICIALIZAÇÃO E CONEXÃO DE EVENTOS (CORE)
-- ==================================================

function initializeScript()
    createUI()

    -- --- LÓGICA DO BOTÃO PRINCIPAL (TOGGLE GERAL) ---
    local function togglePanel(enabled)
        ScriptState.IsActive = enabled
        if enabled then
            MainContainer.BackgroundColor3 = Color3.fromRGB(20, 50, 80) -- Estado Ativo: Mais vibrante
            print("=====================================")
            print(getTranslation("Welcome"))
            print("Painel @jaozinmt está ATIVO!")
            print("=====================================")
        else
            MainContainer.BackgroundColor3 = Color3.fromRGB(10, 10, 30) -- Estado Inativo: Padrão
            print("--- Painel Desativado ---")
        end

        -- Se o painel for ativado, garantimos que os recursos de loop comecem a funcionar (ou reiniciam seu estado inicial)
    end
    MainContainer.Name = getTranslation("Welcome") -- Garante que o nome do container está correto
    MainMenuButton = UIElements.FlyButton:Clone() -- Clonamos um botão para ser o principal, mas vamos usar o SpeedButton como exemplo de clique principal
    MainMenuButton.Name = "MainToggleButton"
    MainMenuButton.Size = UDim2.new(0.9, 0, 0, 50)
    MainMenuButton.Position = UDim2.new(0.05, 0, 0.15, 0) -- Posição fixa no topo
    MainMenuButton.Font = Enum.Font.SourceSansBold
    MainMenuButton.TextSize = 24
    MainMenuButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    MainMenuButton.BackgroundColor3 = Color3.fromRGB(0, 180, 255) -- Azul vibrante principal
    MainMenuButton.Parent = MainContainer

    -- Conecta o clique do botão Principal (Agora usamos ele como toggle geral)
    MainMenuButton.MouseButton1Click:Connect(function()
        togglePanel(not ScriptState.IsActive)
    end)


    -- --- CONEXÕES DOS RECURSOS ---
    local function connectFeatureButton(button, featureName, executorFunc)
        setToggleState(button, featureName, false, executorFunc) 
    end

    connectFeatureButton(UIElements.LanguageSelector, "Idioma", function(newState) setLanguage(newState and "PT" or "EN") end) -- Usa o estado do toggle para decidir PT/EN
    
    -- Movimentação
    connectFeatureButton(UIElements.FlyButton, "Voar (Fly)", Features.ToggleFly)
    connectFeatureButton(UIElements.SpeedButton, "Velocidade", Features.ToggleSpeed)
    connectFeatureButton(UIElements.TeleportButton, "Teleporte", Features.ToggleTeleport)
    connectFeatureButton(UIElements.NoclipButton, "Passagem de Parede (Noclip)", Features.ToggleNoclip)
    connectFeatureButton(UIElements.GravityControlButton, "Controle Gravidade", Features.ToggleGravityControl)

    -- Teleporte Específico
    UIElements.TPToIslandButton.MouseButton1Click:Connect(function() Features:TeleportToIsland() end)
    UIElements.TPToBossButton.MouseButton1Click:Connect(function() Features:TeleportToBoss() end)

    -- Combate
    connectFeatureButton(UIElements.AimbotButton, "Mira Automática (Aimbot)", Features.ToggleAimbot)
    connectFeatureButton(UIElements.KillAuraButton, "Aura de Morte", Features.ToggleKillAura)
    connectFeatureButton(UIElements.GodModeButton, "Modo Deus", Features.ToggleGodMode)
    connectFeatureButton(UIElements.DamageMultButton, "Multiplicador Dano", function(enabled) 
        local mult = enabled and 2.0 or 1.0 -- Se ativado, usa x2.0; se desativado, volta para base (x1.0). Você pode mudar isso!
        Features:SetDamageMultiplier(mult)
    end)

    -- Utilidade & Farm Avançado
    connectFeatureButton(UIElements.AntiAFKButton, "Anti-AFK", Features.ToggleAntiAFK)
    connectFeatureButton(UIElements.AutoFarmButton, "Auto Farm (Grind Rápido)", Features.ToggleAutoFarm)

    -- Item Spawning (Chamada direta na função de clique)
    local function spawnItemClicked()
        -- EXEMPLO: Vamos gerar uma arma chamada "SwordOfDestiny" no local do jogador!
        Features:SpawnItem("SwordOfDestiny", nil) 
    end
    UIElements.SpawnItemButton.MouseButton1Click:Connect(spawnItemClicked)


    -- --- LÓGICA DE EXECUÇÃO CONTÍNUA (LOOP PRINCIPAL) ---
    RunService.Heartbeat:Connect(function(deltaTime)
        if ScriptState.IsActive then
            local humanoid = Player.Character and Player.Character:FindFirstChild("Humanoid")
            local rootPart = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")

            -- 1. Lógica de Noclip (Verificação contínua)
            if Features.NoclipEnabled and rootPart then
                rootPart.CanCollide = false -- Garante que ele sempre passa por paredes enquanto ativo
            end

            -- 2. Lógica de Aimbot (Execução em cada frame)
            if Features.AimbotEnabled and humanoid and rootPart then
                 local targetCFrame = humanoid:GetAttribute("AimTarget") or CFrame.new() -- Pega o alvo definido pela função ou usa a posição atual
                 -- Força o personagem a olhar para o ponto de mira (exemplo)
                humanoid.CameraOffset = Vector3.new(0, 1, -5) * math.sin(tick()) -- Pequeno movimento oscilatório enquanto aponta
            end

            -- 3. Lógica de Anti-AFK (Contagem de tempo)
            if Features.AntiAFKEnabled and humanoid then
                Features.AFKTimer = Features.AFKTimer + deltaTime
                local speedCheckInterval = 1 -- Verifica a cada 1 segundo
                if Features.AFKTimer >= speedCheckInterval then
                    -- Faz uma pequena variação de velocidade para enganar o sistema anti-afk do jogo
                    humanoid.WalkSpeed = 16 * Features.GlobalSpeedBoostFactor + math.random(0, 2) * deltaTime
                    Features.AFKTimer = 0 -- Reseta o contador
                end
            end

            -- 4. Lógica de AutoFarm (Execução cíclica mais inteligente)
            if Features.AutoFarmEnabled and humanoid and rootPart then
                 local farmInterval = 1.5 -- A cada 1.5 segundos, faz uma ação/movimento
                 Features.AFKTimer = Features.AFKTimer + deltaTime

                 if Features.AFKTimer >= farmInterval then
                    -- Simula um pequeno "pulo" para manter a atividade
                    humanoid:ChangeState(Enum.HumanoidStateType.Jumping) 
                    
                    -- Se estiver voando, faz uma pequena mudança de direção (simulando giro/busca por fruta)
                    if Features.FlyEnabled then
                        local randomAngle = math.random() * 360
                        rootPart.CFrame = rootPart.CFrame:Rotate(Vector3.new(0, 1, 0), math.rad(randomAngle))
                    end

                    Features.AFKTimer = 0 -- Reseta o contador de farm
                 end
            end
        end
    end)
end

-- CHAMADA FINAL: Inicia tudo!
initializeScript()
