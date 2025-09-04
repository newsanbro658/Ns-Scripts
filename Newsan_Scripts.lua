local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/liebertsx/Tora-Library/main/src/library", true))()

-- Main Window
local window = library:CreateWindow("🔥 Newsan Scripts 🔥")

-- ========================
-- 💸 Money Giver Folder
-- ========================
local moneyFolder = window:AddFolder("💸 Money Giver")

moneyFolder:AddBox({
    text = "Enter Cash Amount",
    callback = function(value)
        _G.cashAmount = tonumber(value) or 1000
    end
})

moneyFolder:AddBox({
    text = "It's Nothing",
    callback = function(value)
        _G.multiplier = tonumber(value) or 100
    end
})

moneyFolder:AddButton({
    text = "💰 Get Money",
    callback = function()
        local cash = _G.cashAmount or 1000
        local multi = _G.multiplier or 100
        local args = {cash, multi}
        local sellRemote = game:GetService("ReplicatedStorage"):WaitForChild("Event"):WaitForChild("SellWeapon")
        pcall(function() sellRemote:FireServer(unpack(args)) end)
    end
})

moneyFolder:AddToggle({
    text = "⚡ Auto Money",
    callback = function(state)
        _G.autoMoney = state
        if state then
            spawn(function()
                while _G.autoMoney do
                    local cash = _G.cashAmount or 1000
                    local multi = _G.multiplier or 100
                    local args = {cash, multi}
                    local sellRemote = game:GetService("ReplicatedStorage"):WaitForChild("Event"):WaitForChild("SellWeapon")
                    pcall(function() sellRemote:FireServer(unpack(args)) end)
                    task.wait(0.2)
                end
            end)
        end
    end
})

-- ========================
-- 📦 Materials Giver Folder
-- ========================
local matFolder = window:AddFolder("📦 Materials Giver")

matFolder:AddBox({
    text = "Enter Material Amount",
    callback = function(value)
        _G.materialAmount = tonumber(value) or 1
    end
})

matFolder:AddButton({
    text = "📦 Get Materials",
    callback = function()
        local amount = _G.materialAmount or 1
        local args = {amount}
        local matRemote = game:GetService("ReplicatedStorage"):WaitForChild("Event"):WaitForChild("Train")
        pcall(function() matRemote:FireServer(unpack(args)) end)
    end
})

-- ========================
-- ⚡ Free Rebirth Folder
-- ========================
local rebirthFolder = window:AddFolder("⚡ Free Rebirth")

rebirthFolder:AddBox({
    text = "Enter Rebirth Amount",
    callback = function(value)
        _G.rebirthAmount = tonumber(value) or 1
    end
})

rebirthFolder:AddButton({
    text = "⚡ Do Free Rebirth",
    callback = function()
        local amount = _G.rebirthAmount or 1
        local args = {amount}
        local rebirthRemote = game:GetService("ReplicatedStorage"):WaitForChild("Event"):WaitForChild("HealthAdd")
        pcall(function() rebirthRemote:FireServer(unpack(args)) end)
    end
})

-- ========================
-- 🚀 Auto Fast Rebirth Feature
-- ========================
rebirthFolder:AddToggle({
    text = "🚀 Auto Fast Rebirth",
    callback = function(state)
        _G.autoFastRebirth = state
        if state then
            spawn(function()
                while _G.autoFastRebirth do
                    local amount = _G.rebirthAmount or 1
                    local args = {amount}
                    local rebirthRemote = game:GetService("ReplicatedStorage"):WaitForChild("Event"):WaitForChild("HealthAdd")
                    pcall(function() rebirthRemote:FireServer(unpack(args)) end)
                    task.wait(0.1) -- very fast rebirth
                end
            end)
        end
    end
})

-- ========================
-- Initialize GUI
-- ========================
library:Close()
library:Init()
