--  연습 2-1: 타입 확인 아래 각 값의 type()을 예측한 뒤 실행해서 확인하라.

print(type(42)) -- num
print(type(42.0)) -- num
print(type("42")) -- string
print(type(nil)) -- nil
print(type(true)) -- boolean
print(type(print)) -- function
print(type({})) -- table
print(type(type)) -- function

-- 연습 2-2: 전역 오염 찾기 아래 코드에서 의도치 않은 전역 변수를 찾아 local로 수정하라.

local function createBullet(x, y)
    local speed = 500
    local dx = 0
    local dy = -1
    local bullet = {x = x, y = y, speed = speed, dx = dx, dy = dy}
    return bullet
end

-- 연습 2-3: 다중 할당
-- a, b, c에 10, 20, 30을 다중 할당하고, a와 c의 값을 temp 변수 없이 교환하라.
local a, b, c = 10, 20, 30
a, c = c, a

-- 연습 2-4: 진위 판별
-- 아래 각 조건이 true인지 false인지 예측하라 (C 개발자는 틀리기 쉬움).

if 0 then print("A") end -- true
if "" then print("B") end -- true
if nil then print("C") end -- false
if false then print("D") end -- false
if 0.0 then print("E") end -- true
if "false" then print("F") end -- true