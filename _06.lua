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