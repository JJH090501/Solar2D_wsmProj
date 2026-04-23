-- main.lua

local W = display.actualContentWidth
local H = display.actualContentHeight

-- 배경
local bg = display.newRect(W/2, H/2, W, H)
bg:setFillColor(1, 1, 1)

-- 로고
local logo = display.newText({
    text = "BBONQLUV",
    x = W/2,
    y = H * 0.40,
    fontSize = 36,
    font = native.systemFontBold
})
logo:setTextColor(0.95, 0.45, 0.5)

-- 버튼 설정값
local btnHeight = 55
local btnGap = 15
local btnStartY = H * 0.75  -- 첫 버튼 시작 위치

-- 버튼 생성 함수
local function createButton(label, yPos, onTap)
    local btn = display.newRoundedRect(W/2, yPos, W * 0.85, btnHeight, 10)
    btn:setFillColor(0.95, 0.45, 0.5)

    local btnText = display.newText({
        text = label,
        x = W/2,
        y = yPos,
        fontSize = 15,
        font = native.systemFontBold
    })
    btnText:setTextColor(1, 1, 1)

    local function onTouch(event)
        if event.phase == "began" then
            btn:setFillColor(0.75, 0.25, 0.3)

        elseif event.phase == "ended" or event.phase == "cancelled" then
            btn:setFillColor(0.95, 0.45, 0.5)

            if event.phase == "ended" then
                onTap()
            end
        end
        return true
    end

    btn:addEventListener("touch", onTouch)
end

-- 로그인 버튼 (첫 번째)
createButton("로그인", btnStartY, function()
    print("로그인 버튼 눌림")
    -- composer.gotoScene("login") -- 나중에 화면 이동할 때 여기 씀
end)

-- 회원가입 버튼 (로그인 버튼 아래 자동 계산)
createButton("회원가입", btnStartY + btnHeight + btnGap, function()
    print("회원가입 버튼 눌림")
    -- composer.gotoScene("signup") -- 나중에 화면 이동할 때 여기 씀
end)