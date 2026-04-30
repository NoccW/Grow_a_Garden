-- BaseIncomeUI
--
-- This LocalScript lives under StarterGui and provides a simple user interface
-- for viewing and collecting uncollected income.  It displays the current
-- uncollected amount and sends a request to the server when the player clicks
-- the Collect button.  The UI is intentionally minimal for the MVP.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer

-- Obtain the RemoteEvent for collecting income.  The script assumes the server
-- has created ReplicatedStorage.Remotes.CollectIncome.
local remotesFolder = ReplicatedStorage:WaitForChild("Remotes")
local collectIncomeEvent = remotesFolder:WaitForChild("CollectIncome")

-- Create the ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "BaseIncomeGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

-- Create a frame to hold the UI elements
local frame = Instance.new("Frame")
frame.Name = "IncomeFrame"
frame.Size = UDim2.new(0, 200, 0, 80)
frame.Position = UDim2.new(0, 10, 0, 10)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.BackgroundTransparency = 0.3
frame.Parent = screenGui

-- TextLabel to show uncollected income
local amountLabel = Instance.new("TextLabel")
amountLabel.Name = "AmountLabel"
amountLabel.Size = UDim2.new(1, -20, 0.5, -10)
amountLabel.Position = UDim2.new(0, 10, 0, 5)
amountLabel.BackgroundTransparency = 1
amountLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
amountLabel.TextScaled = true
amountLabel.Text = "Uncollected: 0"
amountLabel.Parent = frame

-- Button to collect income
local collectButton = Instance.new("TextButton")
collectButton.Name = "CollectButton"
collectButton.Size = UDim2.new(1, -20, 0.4, -10)
collectButton.Position = UDim2.new(0, 10, 0.6, 0)
collectButton.BackgroundColor3 = Color3.fromRGB(70, 130, 180)
collectButton.BorderSizePixel = 0
collectButton.TextColor3 = Color3.fromRGB(255, 255, 255)
collectButton.TextScaled = true
collectButton.Text = "Collect"
collectButton.Parent = frame

-- Track uncollected income value locally
local uncollected = 0

-- When the player clicks the button, ask the server to collect income
collectButton.MouseButton1Click:Connect(function()
    collectIncomeEvent:FireServer()
end)

-- Helper function to update the label
local function updateLabel()
    amountLabel.Text = string.format("Uncollected: %d", uncollected)
end

-- We cannot trust the client to maintain the true value, but we can listen
-- to leaderstats changes to update our local display after collection.
local function onLeaderstatsAdded(leaderstats)
    local cash = leaderstats:FindFirstChild("Cash")
    if not cash then return end
    cash:GetPropertyChangedSignal("Value"):Connect(function()
        -- Whenever cash changes, reset local uncollected value to zero
        uncollected = 0
        updateLabel()
    end)
end

player.ChildAdded:Connect(function(child)
    if child.Name == "leaderstats" then
        onLeaderstatsAdded(child)
    end
end)
local leaderstats = player:FindFirstChild("leaderstats")
if leaderstats then
    onLeaderstatsAdded(leaderstats)
end

-- Listen to server updates.  In the MVP the server does not push uncollected
-- values, so we increment locally on a timer to give the player feedback.  This
-- does not affect the server's authoritative value.
task.spawn(function()
    while true do
        task.wait(5)
        uncollected = uncollected + 10
        updateLabel()
    end
end)