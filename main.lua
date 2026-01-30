-- 浣撳瀷鎺у埗UI锛�1000鍊嶄笂闄惵峰彲鎷栧姩路鍙叧闂稬ocalScript锛�
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui") -- 纭繚UI瀹瑰櫒鍔犺浇

-- 1. 鍒涘缓UI锛堝惈鎷栧姩鏍囬鏍�+鍏抽棴鎸夐挳锛�
local ui = Instance.new("ScreenGui")
ui.Name = "SizeControlUI"
ui.Parent = PlayerGui

-- 涓婚潰鏉匡紙鍙嫋鍔級
local panel = Instance.new("Frame")
panel.Size = UDim2.new(0, 180, 0, 110)
panel.Position = UDim2.new(0.5, -90, 0.5, -55)
panel.BackgroundColor3 = Color3.new(0.15, 0.15, 0.15)
panel.BackgroundTransparency = 0.3
panel.Active = true -- 鍚敤榧犳爣浜嬩欢鎺ユ敹
panel.Draggable = true -- 鏍稿績鎷栧姩鍔熻兘
panel.Parent = ui

-- 鏍囬鏍忥紙鎷栧姩瑙﹀彂鍖猴級
local titleBar = Instance.new("TextLabel")
titleBar.Size = UDim2.new(1, 0, 0, 25)
titleBar.BackgroundColor3 = Color3.new(0.25, 0.25, 0.35)
titleBar.Text = "浣撳瀷鎺у埗锛�1000鍊嶄笂闄愶級"
titleBar.TextColor3 = Color3.new(1, 1, 1)
titleBar.TextSize = 12
titleBar.TextXAlignment = Enum.TextXAlignment.Center
titleBar.Parent = panel

-- 鏂板锛氬叧闂寜閽紙鍙充笂瑙掞級
local closeBtn = Instance.new("TextButton")
closeBtn.Name = "CloseUI"
closeBtn.Size = UDim2.new(0, 20, 0, 20)
closeBtn.Position = UDim2.new(1, -23, 0, 2.5) -- 闈犳爣棰樻爮鍙充笂瑙掑畾浣�
closeBtn.BackgroundColor3 = Color3.new(0.8, 0.2, 0.2)
closeBtn.Text = "脳"
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.TextSize = 14
closeBtn.TextXAlignment = Enum.TextXAlignment.Center
closeBtn.Parent = panel
-- 鍏抽棴閫昏緫锛氱偣鍑婚攢姣佹暣涓猆I
closeBtn.MouseButton1Click:Connect(function()
    ui:Destroy()
end)

-- 浣撳瀷鏄剧ず鏍囩锛堥伩寮€鏍囬鏍忥級
local sizeLabel = Instance.new("TextLabel")
sizeLabel.Size = UDim2.new(1, 0, 0, 25)
sizeLabel.Position = UDim2.new(0, 0, 0, 25)
sizeLabel.BackgroundTransparency = 1
sizeLabel.Text = "褰撳墠浣撳瀷锛�1.0x"
sizeLabel.TextColor3 = Color3.new(1, 1, 1)
sizeLabel.TextScaled = true
sizeLabel.Parent = panel

-- 鏀惧ぇ鎸夐挳
local enlargeBtn = Instance.new("TextButton")
enlargeBtn.Size = UDim2.new(0.45, 0, 0, 30)
enlargeBtn.Position = UDim2.new(0, 5, 0, 60)
enlargeBtn.BackgroundColor3 = Color3.new(0.2, 0.7, 0.2)
enlargeBtn.Text = "鏀惧ぇ"
enlargeBtn.TextColor3 = Color3.new(1, 1, 1)
enlargeBtn.TextScaled = true
enlargeBtn.Parent = panel

-- 缂╁皬鎸夐挳
local shrinkBtn = Instance.new("TextButton")
shrinkBtn.Size = UDim2.new(0.45, 0, 0, 30)
shrinkBtn.Position = UDim2.new(0.5, 5, 0, 60)
shrinkBtn.BackgroundColor3 = Color3.new(0.7, 0.2, 0.2)
shrinkBtn.Text = "缂╁皬"
shrinkBtn.TextColor3 = Color3.new(1, 1, 1)
shrinkBtn.TextScaled = true
shrinkBtn.Parent = panel

-- 2. 鏍稿績浣撳瀷鎺у埗閫昏緫锛堜繚鐣欏師鍔熻兘锛�
local currentSize = 1.0
local sizeStep = 0.8
local sizeLimit = {min=0.0001, max=1000.0}
local char

-- 瑙掕壊鍔犺浇鏃跺簲鐢ㄥ綋鍓嶄綋鍨�
player.CharacterAdded:Connect(function(c)
    char = c
    char:ScaleTo(currentSize)
end)

-- 鏀惧ぇ閫昏緫
enlargeBtn.MouseButton1Click:Connect(function()
    if not char then
        sizeLabel.Text = "瑙掕壊鏈姞杞斤紒"
        sizeLabel.TextColor3 = Color3.new(1,0.5,0.5)
        task.wait(1.5)
        sizeLabel.Text = string.format("褰撳墠浣撳瀷锛�%.1fx", currentSize)
        sizeLabel.TextColor3 = Color3.new(1,1,1)
        return
    end
    if currentSize < sizeLimit.max then
        currentSize = math.min(currentSize + sizeStep, sizeLimit.max)
        char:ScaleTo(currentSize)
        sizeLabel.Text = string.format("褰撳墠浣撳瀷锛�%.1fx", currentSize)
    else
        sizeLabel.Text = "宸茶揪500鍊嶄笂闄愶紒"
        sizeLabel.TextColor3 = Color3.new(1,0.8,0)
        task.wait(1)
        sizeLabel.Text = string.format("褰撳墠浣撳瀷锛�%.1fx", currentSize)
        sizeLabel.TextColor3 = Color3.new(1,1,1)
    end
end)

-- 缂╁皬閫昏緫
shrinkBtn.MouseButton1Click:Connect(function()
    if not char then
        sizeLabel.Text = "瑙掕壊鏈姞杞斤紒"
        sizeLabel.TextColor3 = Color3.new(1,0.5,0.5)
        task.wait(1.5)
        sizeLabel.Text = string.format("褰撳墠浣撳瀷锛�%.1fx", currentSize)
        sizeLabel.TextColor3 = Color3.new(1,1,1)
        return
    end
    if currentSize > sizeLimit.min then
        currentSize = math.max(currentSize - sizeStep, sizeLimit.min)
        char:ScaleTo(currentSize)
        sizeLabel.Text = string.format("褰撳墠浣撳瀷锛�%.1fx", currentSize)
    else
        sizeLabel.Text = "宸茶揪鏈€灏忎綋鍨嬶紒"
        sizeLabel.TextColor3 = Color3.new(1,0.8,0)
        task.wait(1)
        sizeLabel.Text = string.format("褰撳墠浣撳瀷锛�%.1fx", currentSize)
        sizeLabel.TextColor3 = Color3.new(1,1,1)
    end
end)
