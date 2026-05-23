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