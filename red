local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")

local player = Players.LocalPlayer


local speed = 200
local threshold = 1
local staying = false
local currentTween
local targetCFrame


RunService.Stepped:Connect(function()
    local character = player.Character

    if character then
        for _, part in ipairs(character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

local function waitForCharacter()
    return player.Character or player.CharacterAdded:Wait()
end

local function tweenToPosition(cf)
    local char = waitForCharacter()
    local hrp = char:WaitForChild("HumanoidRootPart")

    local distance = (hrp.Position - cf.Position).Magnitude

    if distance <= threshold then
        return
    end

    local duration = distance / speed

    currentTween = TweenService:Create(
        hrp,
        TweenInfo.new(
            duration,
            Enum.EasingStyle.Linear
        ),
        {CFrame = cf}
    )

    currentTween:Play()
end

local function stopTween()
    staying = false

    if currentTween then
        currentTween:Cancel()
        currentTween = nil
    end
end

local function startTween(cf)
    stopTween()

    targetCFrame = cf
    staying = true

    local closeSince = nil

    while staying do
        local char = waitForCharacter()
        local hrp = char:WaitForChild("HumanoidRootPart")

        local distance = (hrp.Position - targetCFrame.Position).Magnitude

        if distance <= threshold then
            if currentTween then
                currentTween:Cancel()
                currentTween = nil
            end

            closeSince = closeSince or os.clock()

            if os.clock() - closeSince >= 3 then
                return true
            end
        else
            closeSince = nil

            if currentTween then
                currentTween:Cancel()
                currentTween = nil
            end

            tweenToPosition(targetCFrame)
        end

        RunService.Heartbeat:Wait()
    end

    return false
end


local hideString = game:GetService("Players").LocalPlayer.Backpack.ServerTraits.HideString
local function hasQuest(name)
    return string.find(hideString.Value, '"' .. name .. '"', 1, true) ~= nil
end

while true do
if not hasQuest("GoToSpace") then
        startTween(CFrame.new(-1245.94385, 22.587532, -2960.13159))
            local char = waitForCharacter()
            local hrp = char:WaitForChild("HumanoidRootPart")
            local distance = (hrp.Position - targetCFrame.Position).Magnitude
            if distance <= threshold then
            game:GetService("Players").LocalPlayer.Backpack.ServerTraits.ChatStart:FireServer(workspace.FriendlyNPCs.Bulma)
            task.wait(0.5)
            local Event = game:GetService("Players").LocalPlayer.Backpack.ServerTraits.ChatAdvance
            Event:FireServer({"k"})
            task.wait(0.5)
            Event:FireServer({"Yes"})
            task.wait(0.5)
            Event:FireServer({"k"})
            task.wait(0.5)
            stopTween()
        task.wait(2)
        startTween(CFrame.new(-1176.86438, 23.1875324, -2928.70703))
            local char = waitForCharacter()
            local hrp = char:WaitForChild("HumanoidRootPart")
            local distance = (hrp.Position - targetCFrame.Position).Magnitude
            if distance <= threshold then
                game:GetService("Players").LocalPlayer.Backpack.ServerTraits.ChatStart:FireServer(workspace.FriendlyNPCs.SpaceShip)
                task.wait(0.5)
                game:GetService("Players").LocalPlayer.Backpack.ServerTraits.ChatAdvance:FireServer({"Yes"})
                task.wait(0.2)
                game:GetService("Players").LocalPlayer.Backpack.ServerTraits.ChatAdvance:FireServer({"k"})
                stopTween()
            end
            task.wait(0.1)
        end
    task.wait(0.1)
end

if not hasQuest("NamekQuest") then
        startTween(CFrame.new(-1290.12805, 23.1875324, -2968.03955))
            local char = waitForCharacter()
            local hrp = char:WaitForChild("HumanoidRootPart")
            local distance = (hrp.Position - targetCFrame.Position).Magnitude
            if distance <= threshold then
                        local function findNamekian()
                        local targetPosition = Vector3.new(-1289.41284,22.5742493,-2972.73535)
                        for _, npc in ipairs(workspace.FriendlyNPCs:GetChildren()) do
                            if npc.Name == "Namekian" then
                                local hrp = npc:FindFirstChild("HumanoidRootPart")
                                if hrp and (hrp.Position - targetPosition).Magnitude < 3 then
                                    return npc
                                end
                            end
                        end
                        return nil
                    end
                    local namekian = findNamekian()
            game:GetService("Players").LocalPlayer.Backpack.ServerTraits.ChatStart:FireServer(namekian)
            task.wait(0.5)
            local Event = game:GetService("Players").LocalPlayer.Backpack.ServerTraits.ChatAdvance
            Event:FireServer({"k"})
            task.wait(0.5)
            Event:FireServer({"Sure"})
            task.wait(0.5)
            Event:FireServer({"k"})
            task.wait(0.5)
            stopTween()
        task.wait(2)
        startTween(CFrame.new(-2526.29956, 21.5874996, -3829.48877))
            local char = waitForCharacter()
            local hrp = char:WaitForChild("HumanoidRootPart")
            local distance = (hrp.Position - targetCFrame.Position).Magnitude
            if distance <= threshold then
                game:GetService("Players").LocalPlayer.Backpack.ServerTraits.ChatStart:FireServer(workspace.FriendlyNPCs["Lost Namekian"])
                task.wait(0.5)
                game:GetService("Players").LocalPlayer.Backpack.ServerTraits.ChatAdvance:FireServer({"k"})
                stopTween()
            end
            task.wait(0.1)
        end
    task.wait(0.1)
end

if not hasQuest("GoToFuture") then
        startTween(CFrame.new(784.132507, 23.6874962, -1797.78455))
            local char = waitForCharacter()
            local hrp = char:WaitForChild("HumanoidRootPart")
            local distance = (hrp.Position - targetCFrame.Position).Magnitude
            if distance <= threshold then
            game:GetService("Players").LocalPlayer.Backpack.ServerTraits.ChatStart:FireServer(workspace.FriendlyNPCs["Trunks [Future]"])
            task.wait(0.5)
            local Event = game:GetService("Players").LocalPlayer.Backpack.ServerTraits.ChatAdvance
            Event:FireServer({"k"})
            task.wait(0.5)
            Event:FireServer({"Yes"})
            task.wait(0.5)
            Event:FireServer({"k"})
            task.wait(0.5)
            stopTween()
        task.wait(2)
        startTween(CFrame.new(784.132507, 23.6874962, -1797.78455))
            local char = waitForCharacter()
            local hrp = char:WaitForChild("HumanoidRootPart")
            local distance = (hrp.Position - targetCFrame.Position).Magnitude
            if distance <= threshold then
                game:GetService("Players").LocalPlayer.Backpack.ServerTraits.ChatStart:FireServer(workspace.FriendlyNPCs.TimeMachine)
                task.wait(0.5)
                game:GetService("Players").LocalPlayer.Backpack.ServerTraits.ChatAdvance:FireServer({"Yes"})
                task.wait(0.2)
                game:GetService("Players").LocalPlayer.Backpack.ServerTraits.ChatAdvance:FireServer({"k"})
                stopTween()
            end
            task.wait(0.1)
        end
    task.wait(0.1)
end

if not hasQuest("GoToNamek") then
        startTween(CFrame.new(-3181.39868, 23.5875607, -1681.68921))
            local char = waitForCharacter()
            local hrp = char:WaitForChild("HumanoidRootPart")
            local distance = (hrp.Position - targetCFrame.Position).Magnitude
            if distance <= threshold then
                        local function findnpc()
                        local targetPosition = Vector3.new(-3183.57617, 23.4570007, -1679.57239)
                        for _, npc in ipairs(workspace.FriendlyNPCs:GetChildren()) do
                            if npc.Name == "Quest Giver" then
                                local hrp = npc:FindFirstChild("HumanoidRootPart")
                                if hrp and (hrp.Position - targetPosition).Magnitude < 3 then
                                    return npc
                                end
                            end
                        end
                        return nil
                    end
                    local npc = findnpc()
            game:GetService("Players").LocalPlayer.Backpack.ServerTraits.ChatStart:FireServer(npc)
            task.wait(0.5)
            local Event = game:GetService("Players").LocalPlayer.Backpack.ServerTraits.ChatAdvance
            Event:FireServer({"k"})
            task.wait(0.5)
            Event:FireServer({"Yes"})
            task.wait(0.5)
            Event:FireServer({"k"})
            task.wait(0.5)
            stopTween()
        task.wait(2)
        startTween(CFrame.new(1427.66223, 94.2263184, 3220.91357))
            local char = waitForCharacter()
            local hrp = char:WaitForChild("HumanoidRootPart")
            local distance = (hrp.Position - targetCFrame.Position).Magnitude
            if distance <= threshold then
                game:GetService("Players").LocalPlayer.Backpack.ServerTraits.ChatStart:FireServer(workspace.FriendlyNPCs.NamekianShip)
                task.wait(0.5)
                game:GetService("Players").LocalPlayer.Backpack.ServerTraits.ChatAdvance:FireServer({"Yes"})
                task.wait(0.2)
                game:GetService("Players").LocalPlayer.Backpack.ServerTraits.ChatAdvance:FireServer({"k"})
                stopTween()
            end
            task.wait(0.1)
        end
    task.wait(0.1)
end

task.wait(5)
end
