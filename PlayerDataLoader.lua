local DataStoreService = tf:GetService("DataStoreService")
local MyDataStore = DataStoreService:GetDataStore("GameData_V2")

-- Example player added logic
game.Players.PlayerAdded:Connect(function(player)
    local playerKey = "Player_" .. player.UserId
    
    local success, currentData = pcall(function()
        return MyDataStore:GetAsync(playerKey)
    end)
    
    if success then
        if currentData then
            -- Load player's V2 data here
            print("Data loaded for " .. player.Name)
        else
            -- New player initialization
            print("New player joined.")
        end
    else
        warn("Failed to load data for " .. player.Name)
        -- Handle error (e.g., kick player or set a "Data failed to load" flag)
    end
end)
