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