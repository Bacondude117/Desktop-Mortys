-- Double XP and battle coins. Other rewards stay unchanged.
local function twice(amount) return amount * 2 end
return { battle_xp = twice, battle_coins = twice }
