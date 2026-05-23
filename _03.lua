-- 연습 3-1: switch 대체
-- 아래 C# 코드를 Lua 테이블 디스패치로 변환하라.

--[[ switch (enemyType) {
    case "slime": speed = 50; break;
    case "bat": speed = 150; break;
    case "boss": speed = 30; break;
    default: speed = 100; break;
} --]]

local enemyType = "slime"
local speed = 0
if enemyType == "slime" then
    speed = 50
elseif enemyType == "bat" then
    speed = 150
elseif enemyType == "boss" then
    speed = 30
else
    speed = 100
end

-- 연습 3-2: continue 대체
-- 1부터 20까지의 숫자 중, 3의 배수만 출력하는 코드를 작성하라. (Lua 5.1에는 continue가 없음을 기억하라)

local i = 1
while i <= 20 do
    if i % 3 == 0 then
        print(i)
    end
    i = i + 1
end

-- 연습 3-3: and/or 함정
-- 아래 코드의 출력을 예측하라. 왜 그런 결과가 나오는지 설명하라.

local a = true and false or "fallback"
local b = true and 0 or "fallback"
local c = nil and "yes" or "no"
print(a, b, c)
-- a = 참이고 거짓이거나 참일때, b = 참이고 참이거나 참일때, c = 거짓이고 참이거나 참일때
-- b만 출력된다

-- 연습 3-4: 숫자 for 차이
-- C의 for (int i = 0; i < 10; i++)를 Lua로 변환하라. 시작값과 끝값에 주의할 것.

for i = 0, 9 do
    print(i)
end