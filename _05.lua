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