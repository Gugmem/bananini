-- Ключ, который должен ввести пользователь
local validKey = "jfhn-djnl-ifud-jfma" -- поменяй на свой

-- UI
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
local Frame = Instance.new("Frame", ScreenGui)
local TextBox = Instance.new("TextBox", Frame)
local Button = Instance.new("TextButton", Frame)
local Status = Instance.new("TextLabel", Frame)

Frame.Size = UDim2.new(0, 250, 0, 150)
Frame.Position = UDim2.new(0.5, -125, 0.5, -75)
Frame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)

TextBox.Size = UDim2.new(0.8, 0, 0, 30)
TextBox.Position = UDim2.new(0.1, 0, 0.2, 0)
TextBox.PlaceholderText = "Enter Key"
TextBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)

Button.Size = UDim2.new(0.8, 0, 0, 30)
Button.Position = UDim2.new(0.1, 0, 0.5, 0)
Button.Text = "Submit"
Button.BackgroundColor3 = Color3.fromRGB(0, 170, 0)

Status.Size = UDim2.new(1, 0, 0, 20)
Status.Position = UDim2.new(0, 0, 0.8, 0)
Status.TextColor3 = Color3.fromRGB(255, 0, 0)
Status.BackgroundTransparency = 1

-- Проверка ключа
Button.MouseButton1Click:Connect(function()
    if TextBox.Text == validKey then
        Status.Text = "✅ Access Granted"
        wait(1)
        ScreenGui:Destroy()
        -- Загружаем основной скрипт
        loadstring(game:HttpGet("https://raw.githubusercontent.com/tienkhanh1/spicy/main/Chilli.lua"))()
    else
        Status.Text = "❌ Invalid Key"
    end
end)
