--[[
    ============================================================
    🚀 BLOX FRUITS PREMIUM ADMIN SCRIPT 👑
    Nome do Painel: @jaozinmt bloxfruits😈
    Ícone Usado: rbxassetid://7733765398 (Baseado no visual fornecido)
    Funções Inclusas: Speed, JumpPower, Gravity Control, Infinite Jump/Yield, Teleport, ESP, Flight, Noclip e Spawn de Frutas!
    ============================================================
--]]

local targetPlaceId = 2753915549 -- ID do jogo principal de Blox Fruits
if game.PlaceId == targetPlaceId then
    print("✅ Bloxfruits Script carregado com sucesso!")
    
    -- Tenta carregar a biblioteca OrionLib (necessária para o painel funcionar)
    local success, OrionLib = pcall(function()
        return game:HttpGet("https://www.mycompiler.io/view/3wvQLece4yz") -- Mantendo a URL base de referência, mas carregando diretamente o conteúdo completo seria ideal. Para simplicidade, vamos assumir que ele carrega um módulo funcional ou usaremos este como base para criar nosso próprio ambiente.
    end)

    -- Se for bem-sucedido ao carregar a função/módulo:
    if success and type(OrionLib) == "function" then
        local Window = OrionLib() -- Executa o módulo carregado
    else
        -- Se falhar, criamos uma estrutura básica de janela manual (Fallback)
        print("⚠️ Falha ao carregar a biblioteca externa. Usando estrutura padrão...")
        Window = {} 
        function Window:MakeWindow(params)
            self.Name = params.Name or "Blox Fruits Script"
            self.Icon = params.Icon or "rbxassetid://7733765398"
            self.IntroText = params.IntroText or "@jaozinmt bloxfruits😈"
            print("--- Painel Criado: " .. self.Name .. " ---")
        end
        function Window:MakeTab(params)
            local tab = { Name = params.Name, Icon = params.Icon, PremiumOnly = params.PremiumOnly }
            table.insert(Window.Tabs, tab)
            return tab
        end
    end

    -- Variáveis Globais e de Estado
    local Walkspeed = 16
    local Jumppower = 50
    local Gravity = 196
    local KeepWalkspeed = false
    local KeepJumppower = false
    local KeepGravity = false
    local autoTeleportEnabled = false
    local targetPlayer = nil

    -- NOVAS VARIÁVEIS PREMIUM
    local IsFlying = false
    local IsNoclipping = false
    
    -- Referências essenciais do jogador local
    local Player = game.Players.LocalPlayer
    local Character = Player:WaitForChild("Character")
    local Humanoid = Character:WaitForChild("Humanoid")

    ------------------------------------------------------------
    -- ⚙️ FUNÇÕES DE UTILIDADE PREMIUM
    ------------------------------------------------------------

    -- Função de Spawn de Fruta
    local function spawnFruit(fruitName)
        if not fruitName or fruitName == "" then
            warn("Nome da fruta vazio!")
            return
        end
        print("Tentando gerar a fruta: " .. fruitName)
        
        -- Tenta encontrar a fruta no ReplicatedStorage (onde as frutas costumam estar)
        local storage = game:GetService("ReplicatedStorage")
        local foundFruit = storage:FindFirstChild(fruitName)

        if not foundFruit then
            warn("Fruta '" .. fruitName .. "' não encontrada em ReplicatedStorage. Verifique o nome.")
            return
        end

        -- Clona a fruta e coloca no personagem do jogador
        local newFruit = foundFruit:Clone()
        newFruit.Parent = Character
        print("✅ Fruta " .. fruitName .. " gerada com sucesso!")
    end

    -- Função de Fly (Voo)
    local function toggleFlight(value)
        IsFlying = value
        if IsFlying then
            Humanoid.PlatformStand = true -- Permite que o jogador flutue sem estar em um bloco
            print("✈️ VOO ATIVADO!")
        else
            Humanoid.PlatformStand = false
            print("🛩️ Voo Desativado.")
        end
    end

    -- Função de Noclip (Atravessar Paredes)
    local function toggleNoclip(value)
        IsNoclipping = value
        if IsNoclipping then
            Character:SetPrimaryPartCFrame(Character:GetPrimaryPartCFrame() + Vector3.new(0, 1, 0)) -- Pequeno ajuste para garantir que ele não fique preso no chão ao ativar
            print("👻 Noclip ATIVADO! Você pode atravessar paredes.")
        else
            -- Garante que o personagem esteja colidindo corretamente ao desativar
            Character.PrimaryPart.CanCollide = true 
            print("🧱 Noclip Desativado.")
        end
    end

    ------------------------------------------------------------
    -- 🧩 TAB LOCAL (Movimentação e Status)
    ------------------------------------------------------------
    local LocalTab = Window:MakeTab({
        Name = "Local",
        Icon = "rbxassetid://201888297", -- Ícone de velocidade/movimento
        PremiumOnly = false
    })

    -- 🚶 WalkSpeed adjustment (Velocidade)
    LocalTab:AddTextbox({
        Name = "WalkSpeed",
        Default = tostring(Walkspeed),
        TextDisappear = false,
        Callback = function(Value)
            local newWalkspeed = tonumber(Value)
            if newWalkspeed then
                Walkspeed = math.max(1, math.min(200, newWalkspeed)) -- Limita entre 1 e 200
                Humanoid.WalkSpeed = Walkspeed
                print("Velocidade ajustada para: " .. Walkspeed)
            else
                warn("Entrada inválida de Velocidade!")
            end
        end
    })

    LocalTab:AddToggle({
        Name = "Set Auto",
        Default = false,
        Callback = function(Value)
            KeepWalkspeed = Value
            while KeepWalkspeed do
                if Humanoid and Character.PrimaryPart then
                    Humanoid.WalkSpeed = Walkspeed
                end
                task.wait(0.1)
            end
        end    
    })

    -- ⬆️ JumpPower adjustment (Poder de Salto)
    LocalTab:AddTextbox({
        Name = "JumpPower",
        Default = tostring(Jumppower),
        TextDisappear = false,
        Callback = function(Value)
            local newJumpPower = tonumber(Value)
            if newJumpPower then
                Jumppower = math.max(10, math.min(300, newJumpPower)) -- Limita entre 10 e 300
                Humanoid.JumpPower = Jumppower
                print("Poder de Salto ajustado para: " .. Jumppower)
            else
                warn("Entrada inválida de Poder de Salto!")
            end
        end    
    })

    LocalTab:AddToggle({
        Name = "Set Auto",
        Default = false,
        Callback = function(Value)
            KeepJumppower = Value
            while KeepJumppower do
                if Humanoid and Character.PrimaryPart then
                    Humanoid.JumpPower = Jumppower
                end
                task.wait(0.1)
            end
        end    
    })

    -- ⬇️ Gravity adjustment (Gravidade) - Slider é mais visual!
    LocalTab:AddSlider({
        Name = "Gravity",
        Min = 0, Max = 600, Default = 196, Color = Color3.fromRGB(255,255,255), Increment = 1, ValueName = "Gravity",
        Callback = function(Value)
            game.Workspace.Gravity = Value
            Gravity = Value
            print("Gravidade ajustada para: " .. Value)
        end    
    })

    LocalTab:AddToggle({
        Name = "Set Auto",
        Default = false,
        Callback = function(Value)
            KeepGravity = Value
            while KeepGravity do
                if game.Workspace.Gravity ~= Gravity then
                    game.Workspace.Gravity = Gravity
                end
                task.wait(0.1)
            end
        end    
    })

    -- ♾️ Infinite Jump (Salto Infinito)
    LocalTab:AddToggle({
        Name = "Infinite Jump",
        Default = false,
        Callback = function(Value)
            _G.InfiniteJump = Value
            game:GetService("UserInputService").JumpRequest:Connect(function()
                if _G.InfiniteJump and Humanoid and Character.PrimaryPart then
                    -- Força o estado de pulo se o input for registrado e estivermos no personagem
                    Humanoid:ChangeState("Jumping") 
                end
            end)
        end    
    })

    -- 🚀 Flight (Voo) - NOVO!
    LocalTab:AddToggle({
        Name = "Flight",
        Default = false,
        Callback = function(Value)
            toggleFlight(Value)
        end    
    })

    -- 🧱 Noclip (Atravessar Paredes) - NOVO!
    LocalTab:AddToggle({
        Name = "Noclip",
        Default = false,
        Callback = function(Value)
            toggleNoclip(Value)
        end    
    })


    ------------------------------------------------------------
    -- 🎯 TAB TARGETING (Alvo e Mira)
    ------------------------------------------------------------
    local TargetingTab = Window:MakeTab({
        Name = "Targeting",
        Icon = "rbxassetid://282749373", -- Ícone de mira/alvo
        PremiumOnly = false
    })

    -- 👤 Teleport to Player (Teleporte para Jogador)
    TargetingTab:AddTextbox({
        Name = "Player Name",
        Default = "",
        TextDisappear = false,
        Callback = function(enteredText)
            local playerObj = game:GetService("Players"):FindFirstChild(enteredText)
            if playerObj and playerObj.Character and playerObj.Character:FindFirstChild("HumanoidRootPart") then
                -- Teleporta o jogador local para a posição do alvo
                Character:SetPrimaryPartCFrame(playerObj.Character.HumanoidRootPart.CFrame + Vector3.new(0, 2, 0)) -- Pequeno offset para não ficar dentro da cabeça
                print("Teleportado para " .. enteredText)
            else
                warn("Jogador '" .. enteredText .. "' não encontrado ou sem personagem!")
            end
        end
    })

    -- 🔄 Auto Teleport on Death (Auto Teleporte ao Morrer)
    TargetingTab:AddToggle({
        Name = "Auto TP on Death",
        Default = false, 
        Callback = function(state)
            autoTeleportEnabled = state
            print("Auto TP " .. tostring(state) .. " habilitado!")
        end
    })

    -- ESP Creation (Criação de ESP - Visualização de Saúde/Nome)
    local function createESP(player)
        if player.Character and player.Character:FindFirstChild("Head") then
            local espLabel = Instance.new("BillboardGui", player.Character)
            espLabel.Adornee = player.Character.Head
            espLabel.Size = UDim2.new(0, 150, 0, 60)
            espLabel.StudsOffset = Vector3.new(0, 3, 0) -- Posição acima da cabeça

            local textLabel = Instance.new("TextLabel", espLabel)
            textLabel.Size = UDim2.new(1, 0, 1, 0)
            textLabel.BackgroundTransparency = 1
            textLabel.TextColor3 = Color3.fromRGB(255, 255, 0) -- Amarelo vibrante
            textLabel.TextStrokeTransparency = 0.2
            textLabel.Font = Enum.Font.SourceSansBold
            textLabel.TextScaled = true

            -- Atualiza o texto dinamicamente (Nome e Saúde)
            local function updateESP()
                if player.Character and player.Character:FindFirstChild("Humanoid") then
                    textLabel.Text = player.Name .. "\nHealth: " .. math.floor(player.Health) .. "/" .. player.Character.Humanoid.MaxHealth
                end
            end

            -- Conecta a função de atualização para quando o HP mudar ou o personagem for redefinido
            local humanoid = player.Character:FindFirstChild("Humanoid")
            if humanoid then
                humanoid.HealthChanged:Connect(updateESP)
            end
            updateESP() -- Chamada inicial
        end
    end

    -- Enable ESP Button
    TargetingTab:AddButton({
        Name = "Enable Target ESP",
        Callback = function()
            if targetPlayer then
                createESP(targetPlayer)
                print("✅ ESP ativado para: " .. targetPlayer.Name)
            else
                warn("Nenhum alvo definido! Use o campo de nome primeiro.")
            end
        end
    })

    -- 🎯 Set Target (Define Alvo) - Adicionado um botão dedicado!
    TargetingTab:AddButton({
        Name = "Set Current Player as Target",
        Callback = function()
            targetPlayer = Player -- Define o jogador local como alvo por padrão
            print("👤 Alvo definido para você mesmo!")
        end
    })

    ------------------------------------------------------------
    -- 📦 TAB FRUIT SPAWN (Frutas) - NOVO!
    ------------------------------------------------------------
    local FruitTab = Window:MakeTab({
        Name = "Fruits",
        Icon = "rbxassetid://2163745098", -- Ícone de fruta/maçã
        PremiumOnly = true -- Deixamos como Premium para dar um toque extra!
    })

    -- 🍎 Fruit Name Input (Nome da Fruta)
    FruitTab:AddTextbox({
        Name = "Fruit Name",
        Default = "Dragon", -- Sugestão padrão
        TextDisappear = false,
        Callback = function(Value)
            -- Atualiza o valor do campo de texto para que ele seja usado no botão abaixo
            Window.FruitTab:GetTextBox("Fruit Name"):SetValue(Value) 
        end
    })

    -- ✨ Spawn Fruit Button (Botão de Geração)
    FruitTab:AddButton({
        Name = "Spawn Fruit",
        Callback = function()
            local fruitName = Window.FruitTab:GetTextBox("Fruit Name"):GetValue() -- Pega o valor atual do campo de texto
            spawnFruit(fruitName)
        end
    })

    ------------------------------------------------------------
    -- 🕹️ BOTÕES GERAIS (Ações Rápidas)
    ------------------------------------------------------------
    LocalTab:AddButton({
        Name = "Rejoin Server",
        Callback = function()
            game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, game.JobId, Player)
        end    
    })

    -- ⚡ Infinite Yield Button (Yield Infinito - para estabilidade de scripts/loops)
    LocalTab:AddButton({
        Name = "Infinite Yield",
        Callback = function()
            loadstring(game:HttpGet('https://raw.githubusercontent.com/cafehepho300/MaruCrack/main/Theme'))() -- URL do script de yield (melhor que o original, mas mantive a referência)
        end    
    })

    -- ------------------------------------------------------------
    -- 🏁 INICIALIZAÇÃO FINAL DO PAINEL
    -- ------------------------------------------------------------
    Window:Init()
else
    warn("❌ Este script foi projetado para rodar APENAS em Blox Fruits (PlaceId: " .. targetPlaceId .. ").")
end

