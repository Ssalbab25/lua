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

-- ---------------------------------------------------------------------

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

-- 연습 4-1: string.format 활용
-- 게임 로그 메시지를 format으로 구성하라.

-- 출력: "[Wave 03] Enemy spawned at (12.50, -8.30) — HP: 100"
local wave = 3
local x, y = 12.5, -8.3
local hp = 100
-- 여기에 string.format 작성
local msg = string.format("[wave %02d] Enemy spawned at (%.2f, %.2f) - HP: %d", wave, x, y, hp)

-- 연습 4-2: 패턴 매칭
-- 아래 문자열에서 모든 색상 코드(#RRGGBB 형식)를 추출하라.
local text = "Background: #FF0000, Text: #00FF00, Border: #0000FF"
-- 힌트: %x는 16진수 문자
print(text:gsub("#(%x%x%x%x%x%x)", "%1"))

-- 연습 4-3: 효율적 문자열 연결
-- 1부터 100까지의 숫자를 "1, 2, 3, ..., 100" 형태로 결합하라. table.concat을 사용하여 효율적으로 작성하라.
local parts = {}
for i = 1, 100 do
    parts[i] = tostring(i)
end
local result = table.concat(parts, ",")

-- 연습 4-4: 파싱
-- "Player[Lv.15] HP:80/100" 문자열에서 이름, 레벨, 현재HP, 최대HP를 추출하라.
local uesui = "Player[Lv.15] HP:80/100"
local name, level, currentHP, maxHP = string.match(uesui, "Player%[(.+)%] HP:(%d+)/(%d+)")
print(name, level, currentHP, maxHP)

-- 연습 5-1: 다중 반환
-- 플레이어 위치와 방향을 반환하는 함수를 작성하라.
-- getPlayerInfo() → x, y, angle
-- 호출 예: local x, y, angle = getPlayerInfo()
local function Playerposition()
    return 10, 15, 40
end
local posx, posy, ang = Playerposition()

-- 연습 5-2: 고차 함수
-- 숫자 테이블과 함수를 받아, 각 요소에 함수를 적용한 새 테이블을 반환하는 map 함수를 작성하라.
local numbers = {1, 2, 3, 4, 5}
local doubled = map(numbers, function(x) return x * 2 end)
-- doubled = {2, 4, 6, 8, 10}
local quad = map(numbers, function(x) return x * 4 end)

-- 연습 5-3: 클로저 활용
-- makeHealthBar(maxHp)를 호출하면 damage(amount), heal(amount), getPercent() 메서드를 가진 테이블을 반환하는 함수를 작성하라. HP는 0 미만 또는 maxHp 초과가 되지 않아야 한다.
local function makeHealthBar(maxHp)
    local hp = maxHp
    return {
        damage = function(amount)
            hp = math.max(0, hp - amount)
        end,
        heal = function(amount)
            hp = math.min(maxHp, hp + amount)
        end,
        getPercent = function()
            return hp / maxHp
        end
    }
end

-- 연습 5-4: 콜론 문법
-- 아래 코드의 버그를 찾아 수정하라.
local enemy = {hp = 100, name = "Goblin"}

function enemy:takeDamage(amount)
    self.hp = self.hp - amount
    if self.hp <= 0 then
        print(self.name .. " is dead!")
    end
end

enemy.takeDamage(30)   -- 여기서 에러 발생. 왜?
-- 함수 내부에서 생긴 결과값을 end 바깥으로 가져올 수 없기 때문에

-- 연습 6-1: 인벤토리 시스템
-- 문자열 배열로 인벤토리를 만들고, 아래 기능을 구현하라:
-- addItem(inventory, item): 끝에 아이템 추가
-- removeItem(inventory, index): 특정 위치 아이템 제거
-- findItem(inventory, item): 아이템 이름으로 인덱스 검색 (없으면 nil)
-- printInventory(inventory): 전체 목록 출력
local inventory = {"sword", "armor", "shield"}
local function addItem(inventory, item)
    table.insert(inventory, item)
end
local function removeItem(inventory, index)
    table.remove(inventory, index)
end
local function findItem(inventory, item)
    for i, v in ipairs(inventory) do
        if v == item then
            return i
        end
    end
    return nil
end
local function printInventory(inventory)
    for i, v in ipairs(inventory) do
        print(i, v)
    end
end

-- 연습 6-2: 점수 테이블 정렬
-- 플레이어 이름과 점수 쌍의 배열을 만들고, 점수 내림차순으로 정렬하라.
local leaderboard = {
    {name = "Alice", score = 1500},
    {name = "Bob", score = 2300},
    {name = "Charlie", score = 800},
}
-- 정렬 후: Bob(2300), Alice(1500), Charlie(800)
local function sortLeaderboard(leaderboard)
    table.sort(leaderboard, function(a, b)
        return a.score > b.score
    end)
end

-- 연습 6-3: # 함정 이해
-- 아래 코드의 출력을 예측하고, 왜 그런 결과가 나오는지 설명하라.
local a = {1, 2, 3}
local b = {1, nil, 3}
local c = {x = 1, y = 2, z = 3}
print(#a, #b, #c)
-- a는 정상적으로 3 출력, b는 중간의 nil 구멍에 의해 불확실하게 나온다. c도 정상적으로 나온다.

-- 연습 6-4: Swap-Remove 구현
-- swapRemove(t, i) 함수를 구현하고, 100개 요소 배열에서 50번 인덱스를 제거하는 데 table.remove와 swapRemove의 동작 차이를 설명하라.
local function swapRemove(t, i)
    local last = #t
    t[i] = t[last]
    t[last] = nil
end
-- table.remove와 swapRemove의 동작 차이는 t[i]를 t[last]로 바꿀 때, t[last]를 nil로 바꾼다.

-- 연습 7-1: 깊은 복사 + 순환 참조
-- deepCopy 함수를 순환 참조를 처리할 수 있도록 확장하라.
local function deepCopy(t)
    local result = {}
    for k, v in pairs(t) do
        if type(v) == "table" then
            result[k] = deepCopy(v)
        else
            result[k] = v
        end
    end
    return result
end
local a = {value = 1}
a.self = a   -- 순환 참조
local b = deepCopy(a)
print(b.self == b)   -- true (복사된 테이블 내에서도 자기 참조 유지)

-- 연습 7-2: 오브젝트 풀
-- 파티클 풀을 구현하라. 각 파티클은 {x, y, vx, vy, life, maxLife} 필드를 가진다. get(), release(p), updateAll(dt) (life가 0 이하면 자동 release) 함수를 만들어라.
local particles = {}
local function get()
    return table.remove(particles)
end
local function release(p)
    table.insert(particles, p)
end
local function updateAll(dt)
    for i = #particles, 1, -1 do
        local p = particles[i]
        p.x = p.x + p.vx * dt
        p.y = p.y + p.vy * dt
        p.life = p.life - dt
        if p.life <= 0 then
            table.remove(particles, i)
        end
    end
end

-- 연습 7-3: Set 연산
-- 문자열 Set 두 개의 합집합, 교집합, 차집합을 구현하고 테스트하라.
local a = toSet({"fire", "ice", "wind"})
local b = toSet({"ice", "earth", "wind"})
-- union: fire, ice, wind, earth
-- intersection: ice, wind
-- difference (a-b): fire
local function union(a, b)
    local result = {}
    for k in pairs(a) do
        result[k] = true
    end
    for k in pairs(b) do
        result[k] = true
    end
    return result
    end
local function intersection(a, b)
    local result = {}
    for k in pairs(a) do
        if b[k] then
            result[k] = true
        end
    end
    return result
end
local function difference(a, b)
    local result = {}
    for k in pairs(a) do
        if not b[k] then
            result[k] = true
        end
    end
    return result
end


-- 연습 7-4: 안전한 접근
-- safeSet(t, value, ...) 함수를 구현하라. 중간 경로의 테이블이 없으면 자동으로 생성해야 한다.
local function safeSet(t, value, ...)
    local keys = {...}
    local current = t
    local n = #keys

    -- 1. 마지막 키 전까지 루프를 돌며 중간 테이블을 생성/이동합니다.
    for i = 1, n - 1 do
        local key = keys[i]
        
        -- 현재 키 위치에 테이블이 없거나 테이블이 아닌 값이 있다면 생성합니다.
        if type(current[key]) ~= "table" then
            current[key] = {}
        end
        
        -- 다음 단계로 깊게 들어갑니다.
        current = current[key]
    end

    -- 2. 마지막 키 위치에 최종 값을 할당합니다.
    if n > 0 then
        current[keys[n]] = value
    end
end
local t = {}
safeSet(t, 100, "player", "stats", "hp")
print(t.player.stats.hp)   -- 100

















