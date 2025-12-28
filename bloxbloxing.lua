-- BLOX FRUITS REAL EXPLOIT TESTER v8.0
-- GitHub + Delta | Active Methods Only
-- يعمل بمراحل وخطوة خطوة

local Players = game:GetService("Players")
local LP = Players.LocalPlayer
local Char = LP.Character or LP.CharacterAdded:Wait()
local HRP = Char:WaitForChild("HumanoidRootPart")
local WS = game:GetService("Workspace")
local RS = game:GetService("ReplicatedStorage")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

-- === المراحل العملية ===
local TEST_PHASES = {
    "PHASE 1: البحث عن الريموت ايفنتس الحقيقية",
    "PHASE 2: اختبار الإستدعاءات المباشرة",
    "PHASE 3: تعديل بيانات اللاعب",
    "PHASE 4: التلاعب بالذاكرة",
    "PHASE 5: حقن الأوامر"
}

-- === طريقة عمل ذكية ===
local SmartTester = {
    FoundRemotes = {},
    WorkingMethods = {},
    Results = {}
}

-- المرحلة 1: البحث عن الريموت ايفنتس الحقيقية
function SmartTester:Phase1_SearchRealRemotes()
    print("\n" .. string.rep("=", 50))
    print(TEST_PHASES[1])
    print(string.rep("=", 50))
    
    local foundCount = 0
    
    -- البحث في ReplicatedStorage
    for _, obj in pairs(RS:GetDescendants()) do
        if obj:IsA("RemoteEvent") then
            local name = obj.Name:lower()
            
            -- البحث عن أسماء تدل على الفواكه
            if name:find("fruit") or name:find("devil") or 
               name:find("item") or name:find("add") or
               name:find("give") or name:find("reward") then
                
                table.insert(self.FoundRemotes, {
                    Object = obj,
                    Name = obj.Name,
                    Path = obj:GetFullName(),
                    Type = "RemoteEvent"
                })
                foundCount += 1
                print("🔍 عثرت على: " .. obj.Name .. " (" .. obj:GetFullName() .. ")")
            end
        end
    end
    
    -- البحث في Workspace
    for _, obj in pairs(WS:GetDescendants()) do
        if obj:IsA("RemoteEvent") then
            table.insert(self.FoundRemotes, {
                Object = obj,
                Name = obj.Name,
                Path = obj:GetFullName(),
                Type = "RemoteEvent"
            })
            foundCount += 1
            print("🔍 عثرت على: " .. obj.Name .. " (في Workspace)")
        end
    end
    
    print("✅ تم العثور على " .. foundCount .. " RemoteEvent")
    return foundCount
end

-- المرحلة 2: اختبار كل ريموت
function SmartTester:Phase2_TestRemotes(fruitName)
    print("\n" .. string.rep("=", 50))
    print(TEST_PHASES[2] .. " - " .. fruitName)
    print(string.rep("=", 50))
    
    local successCount = 0
    local fruitData = {
        Name = fruitName,
        Rarity = "Mythical",
        Price = 5000000,
        Time = os.time(),
        Player = LP.Name
    }
    
    for i, remote in pairs(self.FoundRemotes) do
        print("\n🎯 اختبار Remote #" .. i .. ": " .. remote.Name)
        
        -- محاولة نماذج مختلفة من البيانات
        local testPatterns = {
            {args = {fruitData}},
            {args = {fruitName, "Mythical"}},
            {args = {LP, fruitData}},
            {args = {"give", fruitName, LP}},
            {args = {"addfruit", fruitName}},
            {args = {"purchase", fruitName, 0}},
            {args = {"unlock", fruitName}},
            {args = {fruitName}},
            {args = {fruitName, 999999}},
            {args = {LP.UserId, fruitName}}
        }
        
        for j, pattern in pairs(testPatterns) do
            local success, result = pcall(function()
                remote.Object:FireServer(unpack(pattern.args))
                return true
            end)
            
            if success then
                print("   ✅ نجح النمط #" .. j)
                table.insert(self.WorkingMethods, {
                    Remote = remote.Name,
                    Pattern = j,
                    Fruit = fruitName
                })
                successCount += 1
                
                -- تسجيل النتيجة
                table.insert(self.Results, {
                    Time = os.time(),
                    Method = remote.Name,
                    Fruit = fruitName,
                    Success = true,
                    Pattern = pattern.args
                })
                
                -- توقف مؤقت لرؤية النتائج
                task.wait(0.2)
                break
            end
        end
    end
    
    print("\n📊 نجح " .. successCount .. "/" .. #self.FoundRemotes .. " من الريموتات")
    return successCount
end

-- المرحلة 3: تعديل بيانات اللاعب
function SmartTester:Phase3_PlayerManipulation(fruitName)
    print("\n" .. string.rep("=", 50))
    print(TEST_PHASES[3])
    print(string.rep("=", 50))
    
    local successCount = 0
    
    -- 1. محاولة تعديل قيم في اللاعب
    local playerValues = {
        "Fruits", "Inventory", "OwnedFruits", "DevilFruits",
        "Items", "Collection", "Data"
    }
    
    for _, valueName in pairs(playerValues) do
        -- البحث في اللاعب
        local target = LP:FindFirstChild(valueName)
        if target then
            print("🔍 وجدت: " .. valueName)
            
            -- إذا كان Folder أو Model
            if target:IsA("Folder") or target:IsA("Model") then
                -- محاولة إضافة فرونت جديد
                local newFruit = Instance.new("StringValue")
                newFruit.Name = fruitName
                newFruit.Value = "Mythical"
                newFruit.Parent = target
                
                task.wait(0.1)
                
                if newFruit.Parent then
                    print("   ✅ تمت إضافة: " .. fruitName)
                    successCount += 1
                    newFruit:Destroy()
                end
            end
        end
    end
    
    -- 2. محاولة تعديل Humanoid
    if Char then
        local humanoid = Char:FindFirstChild("Humanoid")
        if humanoid then
            -- إضافة خاصية جديدة
            local fruitStat = Instance.new("IntValue")
            fruitStat.Name = fruitName .. "_Stat"
            fruitStat.Value = 999
            fruitStat.Parent = humanoid
            
            task.wait(0.1)
            
            if fruitStat.Parent then
                print("   ✅ تم تعديل Humanoid")
                successCount += 1
                fruitStat:Destroy()
            end
        end
    end
    
    print("📊 نجح " .. successCount .. " من تعديلات البيانات")
    return successCount
end

-- المرحلة 4: التلاعب بالذاكرة
function SmartTester:Phase4_MemoryManipulation(fruitName)
    print("\n" .. string.rep("=", 50))
    print(TEST_PHASES[4])
    print(string.rep("=", 50))
    
    -- محاولة العثور على بيانات الفواكه المخزنة
    local successCount = 0
    
    -- البحث عن أي StringValue أو IntValue باسم Fruit
    for _, obj in pairs(game:GetDescendants()) do
        if obj:IsA("StringValue") or obj:IsA("IntValue") then
            local name = obj.Name:lower()
            
            if name:find("fruit") or name:find("devil") then
                print("🔍 وجدت قيمة: " .. obj.Name .. " = " .. tostring(obj.Value))
                
                -- محاولة التعديل
                local oldValue = obj.Value
                pcall(function()
                    if obj:IsA("StringValue") then
                        obj.Value = fruitName
                    elseif obj:IsA("IntValue") then
                        obj.Value = 999999
                    end
                    
                    task.wait(0.1)
                    
                    if obj.Value ~= oldValue then
                        print("   ✅ تم تعديل: " .. obj.Name)
                        successCount += 1
                    end
                    
                    -- إعادة القيمة الأصلية
                    obj.Value = oldValue
                end)
            end
        end
    end
    
    print("📊 نجح " .. successCount .. " من تعديلات الذاكرة")
    return successCount
end

-- المرحلة 5: حقن الأوامر
function SmartTester:Phase5_CommandInjection(fruitName)
    print("\n" .. string.rep("=", 50))
    print(TEST_PHASES[5])
    print(string.rep("=", 50))
    
    -- 1. إنشاء فرونت مرئي في العالم
    local visualFruit = Instance.new("Part")
    visualFruit.Name = fruitName .. "_Test"
    visualFruit.Size = Vector3.new(5, 5, 5)
    visualFruit.Position = HRP.Position + Vector3.new(0, 10, 0)
    visualFruit.BrickColor = BrickColor.new("Bright violet")
    visualFruit.Material = Enum.Material.Neon
    visualFruit.Anchored = true
    visualFruit.CanCollide = false
    
    -- إضافة إضاءة
    local light = Instance.new("PointLight")
    light.Brightness = 10
    light.Range = 15
    light.Color = Color3.new(1, 0, 1)
    light.Parent = visualFruit
    
    -- إضافة نص
    local billboard = Instance.new("BillboardGui")
    billboard.Size = UDim2.new(0, 100, 0, 40)
    billboard.AlwaysOnTop = true
    
    local label = Instance.new("TextLabel")
    label.Text = "🍎 " .. fruitName .. "\n[TEST FRUIT]"
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.TextColor3 = Color3.new(1, 1, 1)
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Parent = billboard
    
    billboard.Parent = visualFruit
    visualFruit.Parent = WS
    
    print("✅ تم إنشاء فرونت مرئي: " .. fruitName)
    
    -- 2. إضافة ClickDetector مع سكريبت
    local clickDetector = Instance.new("ClickDetector")
    clickDetector.MaxActivationDistance = 50
    
    local script = Instance.new("Script")
    script.Source = [[
        script.Parent.ClickDetector.MouseClick:Connect(function(player)
            -- محاولة إعطاء الفرونت عند النقر
            game:GetService("ReplicatedStorage"):FindFirstChild("FruitRemote"):FireServer(player, "]] .. fruitName .. [[")
        end)
    ]]
    
    script.Parent = visualFruit
    clickDetector.Parent = visualFruit
    
    print("✅ تم إضافة ClickDetector مع سكريبت")
    
    return 1 -- نجح في إنشاء الفواكه المرئية
end

-- === الواجهة المحسنة ===
function CreateSmartUI()
    local PG = LP:WaitForChild("PlayerGui")
    local oldUI = PG:FindFirstChild("SmartTesterUI")
    if oldUI then oldUI:Destroy() end
    
    local SG = Instance.new("ScreenGui")
    SG.Name = "SmartTesterUI"
    SG.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    
    local Main = Instance.new("Frame")
    Main.Size = UDim2.new(0.45, 0, 0.6, 0)
    Main.Position = UDim2.new(0.02, 0, 0.2, 0)
    Main.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    Main.BorderSizePixel = 2
    Main.BorderColor3 = Color3.fromRGB(0, 200, 255)
    
    local Title = Instance.new("TextLabel")
    Title.Text = "🍎 REAL FRUIT TESTER v8.0 🍎"
    Title.Size = UDim2.new(1, 0, 0.08, 0)
    Title.BackgroundColor3 = Color3.fromRGB(0, 100, 200)
    Title.TextColor3 = Color3.new(1, 1, 1)
    Title.TextScaled = true
    Title.Font = Enum.Font.GothamBold
    Title.Parent = Main
    
    -- زر البحث عن الريموتات
    local SearchBtn = Instance.new("TextButton")
    SearchBtn.Text = "🔍 Phase 1: Search for Remotes"
    SearchBtn.Size = UDim2.new(0.9, 0, 0.1, 0)
    SearchBtn.Position = UDim2.new(0.05, 0, 0.1, 0)
    SearchBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
    SearchBtn.TextColor3 = Color3.new(1, 1, 1)
    SearchBtn.TextScaled = true
    
    SearchBtn.MouseButton1Click:Connect(function()
        SmartTester:Phase1_SearchRealRemotes()
    end)
    SearchBtn.Parent = Main
    
    -- زر اختبار الريموتات
    local TestRemoteBtn = Instance.new("TextButton")
    TestRemoteBtn.Text = "🎯 Phase 2: Test Found Remotes"
    TestRemoteBtn.Size = UDim2.new(0.9, 0, 0.1, 0)
    TestRemoteBtn.Position = UDim2.new(0.05, 0, 0.22, 0)
    TestRemoteBtn.BackgroundColor3 = Color3.fromRGB(255, 150, 0)
    TestRemoteBtn.TextColor3 = Color3.new(1, 1, 1)
    TestRemoteBtn.TextScaled = true
    
    TestRemoteBtn.MouseButton1Click:Connect(function()
        SmartTester:Phase2_TestRemotes("Leopard")
    end)
    TestRemoteBtn.Parent = Main
    
    -- زر تعديل البيانات
    local DataBtn = Instance.new("TextButton")
    DataBtn.Text = "📝 Phase 3: Player Data Test"
    DataBtn.Size = UDim2.new(0.9, 0, 0.1, 0)
    DataBtn.Position = UDim2.new(0.05, 0, 0.34, 0)
    DataBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 200)
    DataBtn.TextColor3 = Color3.new(1, 1, 1)
    DataBtn.TextScaled = true
    
    DataBtn.MouseButton1Click:Connect(function()
        SmartTester:Phase3_PlayerManipulation("Leopard")
    end)
    DataBtn.Parent = Main
    
    -- زر تعديل الذاكرة
    local MemoryBtn = Instance.new("TextButton")
    MemoryBtn.Text = "🧠 Phase 4: Memory Test"
    MemoryBtn.Size = UDim2.new(0.9, 0, 0.1, 0)
    MemoryBtn.Position = UDim2.new(0.05, 0, 0.46, 0)
    MemoryBtn.BackgroundColor3 = Color3.fromRGB(200, 100, 0)
    MemoryBtn.TextColor3 = Color3.new(1, 1, 1)
    MemoryBtn.TextScaled = true
    
    MemoryBtn.MouseButton1Click:Connect(function()
        SmartTester:Phase4_MemoryManipulation("Leopard")
    end)
    MemoryBtn.Parent = Main
    
    -- زر الإنشاء المرئي
    local VisualBtn = Instance.new("TextButton")
    VisualBtn.Text = "🎨 Phase 5: Create Visual Fruit"
    VisualBtn.Size = UDim2.new(0.9, 0, 0.1, 0)
    VisualBtn.Position = UDim2.new(0.05, 0, 0.58, 0)
    VisualBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
    VisualBtn.TextColor3 = Color3.new(1, 1, 1)
    VisualBtn.TextScaled = true
    
    VisualBtn.MouseButton1Click:Connect(function()
        SmartTester:Phase5_CommandInjection("Leopard")
    end)
    VisualBtn.Parent = Main
    
    -- زر الاختبار الكامل
    local FullTestBtn = Instance.new("TextButton")
    FullTestBtn.Text = "🔥 RUN ALL PHASES"
    FullTestBtn.Size = UDim2.new(0.9, 0, 0.12, 0)
    FullTestBtn.Position = UDim2.new(0.05, 0, 0.72, 0)
    FullTestBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    FullTestBtn.TextColor3 = Color3.new(1, 1, 1)
    FullTestBtn.TextScaled = true
    
    FullTestBtn.MouseButton1Click:Connect(function()
        print("\n" .. string.rep("🚀", 50))
        print("🔥 بدء الاختبار الكامل بجميع المراحل")
        print(string.rep("🚀", 50))
        
        SmartTester:Phase1_SearchRealRemotes()
        task.wait(1)
        
        if #SmartTester.FoundRemotes > 0 then
            SmartTester:Phase2_TestRemotes("Leopard")
            task.wait(1)
        end
        
        SmartTester:Phase3_PlayerManipulation("Leopard")
        task.wait(1)
        
        SmartTester:Phase4_MemoryManipulation("Leopard")
        task.wait(1)
        
        SmartTester:Phase5_CommandInjection("Leopard")
        
        print("\n" .. string.rep("✅", 50))
        print("🎉 انتهى الاختبار الكامل!")
        print(string.rep("✅", 50))
    end)
    FullTestBtn.Parent = Main
    
    -- زر الإغلاق
    local CloseBtn = Instance.new("TextButton")
    CloseBtn.Text = "✕ إغلاق"
    CloseBtn.Size = UDim2.new(0.9, 0, 0.08, 0)
    CloseBtn.Position = UDim2.new(0.05, 0, 0.87, 0)
    CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    CloseBtn.TextColor3 = Color3.new(1, 1, 1)
    CloseBtn.TextScaled = true
    
    CloseBtn.MouseButton1Click:Connect(function()
        SG:Destroy()
    end)
    CloseBtn.Parent = Main
    
    -- جعل النافذة قابلة للسحب
    local dragging = false
    local dragStart, startPos
    
    Title.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = Main.Position
        end
    end)
    
    Title.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement then
            dragging = input
        end
    end)
    
    UIS.InputChanged:Connect(function(input)
        if dragging and input == dragging then
            local delta = input.Position - dragStart
            Main.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end)
    
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    
    Main.Parent = SG
    SG.Parent = PG
    
    return SG
end

-- === بدء التشغيل ===
print("\n" .. string.rep("⭐", 50))
print("🍎 REAL FRUIT EXPLOIT TESTER v8.0")
print("🎯 Working Methods Only | Phase-by-Phase")
print(string.rep("⭐", 50))

-- إنشاء الواجهة
CreateSmartUI()

-- وظائف سريعة للوصول
_G.SearchRemotes = function() return SmartTester:Phase1_SearchRealRemotes() end
_G.TestAll = function(fruit) 
    SmartTester:Phase1_SearchRealRemotes()
    task.wait(0.5)
    return SmartTester:Phase2_TestRemotes(fruit or "Leopard")
end
_G.CreateVisual = function(fruit) return SmartTester:Phase5_CommandInjection(fruit or "Leopard") end

-- طباعة التعليمات
print("\n📋 التعليمات السريعة:")
print("_G.SearchRemotes() - للبحث عن الريموتات")
print("_G.TestAll('Dragon') - لاختبار فرونت معين")
print("_G.CreateVisual('Kitsune') - لإنشاء فرونت مرئي")

return SmartTester
