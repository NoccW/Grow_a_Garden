-- BaseIncomeService
--
-- This service handles automatic income generation for each player.  It creates
-- a table to store uncollected income per player, increments it on a timer
-- and listens for a RemoteEvent that allows players to collect their income.
-- The service enforces that all income is awarded server‑side and never trusts
-- client input for reward amounts.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Folder to hold remote events under ReplicatedStorage
local remotesFolder = ReplicatedStorage:FindFirstChild("Remotes")
if not remotesFolder then
    remotesFolder = Instance.new("Folder")
    remotesFolder.Name = "Remotes"
    remotesFolder.Parent = ReplicatedStorage
end

-- RemoteEvent that clients use to request income collection
local collectIncomeEvent = remotesFolder:FindFirstChild("CollectIncome")
if not collectIncomeEvent then
    collectIncomeEvent = Instance.new("RemoteEvent")
    collectIncomeEvent.Name = "CollectIncome"
    collectIncomeEvent.Parent = remotesFolder
end

-- Table storing uncollected income amounts indexed by Player
local uncollectedIncome = {}

-- Amount of income to add every interval (can be adjusted later)
local INCOME_INCREMENT = 10

-- How often to add income (in seconds)
local INCOME_INTERVAL = 5

-- Sets up a new player's income data
local function onPlayerAdded(player)
    uncollectedIncome[player] = 0
    -- Clean up when the player leaves
    player.AncestryChanged:Connect(function(_, parent)
        if parent == nil then
            uncollectedIncome[player] = nil
        end
    end)
end

Players.PlayerAdded:Connect(onPlayerAdded)
-- Initialize for players already in game (e.g. server restart)
for _, player in pairs(Players:GetPlayers()) do
    onPlayerAdded(player)
end

-- Timer loop to add income periodically
task.spawn(function()
    while true do
        task.wait(INCOME_INTERVAL)
        for player, amount in pairs(uncollectedIncome) do
            uncollectedIncome[player] = amount + INCOME_INCREMENT
        end
    end
end)

-- RemoteEvent handler for collecting income
collectIncomeEvent.OnServerEvent:Connect(function(player)
    -- Safety: ensure the player exists and has uncollected income
    local amount = uncollectedIncome[player]
    if type(amount) ~= "number" or amount <= 0 then
        return
    end
    -- Transfer the income to the player's leaderstats or currency value
    -- For this MVP we will create a simple leaderstats Currency if one doesn't exist
    local leaderstats = player:FindFirstChild("leaderstats")
    if not leaderstats then
        leaderstats = Instance.new("Folder")
        leaderstats.Name = "leaderstats"
        leaderstats.Parent = player
    end
    local currency = leaderstats:FindFirstChild("Cash")
    if not currency then
        currency = Instance.new("IntValue")
        currency.Name = "Cash"
        currency.Value = 0
        currency.Parent = leaderstats
    end
    -- Add the uncollected income
    currency.Value = currency.Value + amount
    -- Reset the uncollected amount
    uncollectedIncome[player] = 0
end)

return {}