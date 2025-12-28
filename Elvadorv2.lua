-- Script Lua para Roblox (colócalo como LocalScript dentro de StarterPlayer > StarterPlayerScripts o StarterGui)

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local rootPart = character:WaitForChild("HumanoidRootPart")

-- Crear ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ElevadorGui"
screenGui.Parent = player:WaitForChild("PlayerGui")

-- Botón "Elevar"
local elevarButton = Instance.new("TextButton")
elevarButton.Name = "ElevarButton"
elevarButton.Text = "Elevar"
elevarButton.Size = UDim2.new(0, 200, 0, 60)
elevarButton.Position = UDim2.new(0.5, -100, 0.7, -30)  -- Centrado abajo
elevarButton.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
elevarButton.TextColor3 = Color3.new(1, 1, 1)
elevarButton.Font = Enum.Font.GothamBold
elevarButton.TextSize = 28
elevarButton.Parent = screenGui

-- Botón "by alex"
local creditButton = Instance.new("TextButton")
creditButton.Name = "CreditButton"
creditButton.Text = "by alex"
creditButton.Size = UDim2.new(0, 200, 0, 40)
creditButton.Position = UDim2.new(0.5, -100, 0.85, -20)
creditButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
creditButton.TextColor3 = Color3.new(1, 1, 1)
creditButton.Font = Enum.Font.Gotham
creditButton.TextSize = 20
creditButton.Parent = screenGui

-- Variables para controlar la elevación
local elevando = false
local elevationForce = Instance.new("BodyVelocity")
elevationForce.MaxForce = Vector3.new(0, math.huge, 0)
elevationForce.Velocity = Vector3.new(0, 50, 0)  -- Velocidad de subida (ajusta si quieres)
elevationForce.Parent = nil

-- Función para elevar
local function elevarPersonaje()
	if elevando then
		-- Si ya está elevando, bajar
		elevationForce.Velocity = Vector3.new(0, -50, 0)
		elevarButton.Text = "Bajar"
	else
		-- Subir
		elevationForce.Velocity = Vector3.new(0, 50, 0)
		elevarButton.Text = "Elevar"
	end
	
	elevando = not elevando
	
	if elevationForce.Parent then
		elevationForce.Parent = nil
	else
		elevationForce.Parent = rootPart
	end
end

-- Conectar el botón
elevarButton.MouseButton1Click:Connect(elevarPersonaje)

-- Actualizar rootPart si el personaje respawnea
player.CharacterAdded:Connect(function(newChar)
	character = newChar
	humanoid = character:WaitForChild("Humanoid")
	rootPart = character:WaitForChild("HumanoidRootPart")
	elevando = false
	elevarButton.Text = "Elevar"
	if elevationForce.Parent then
		elevationForce.Parent = nil
	end
end)
