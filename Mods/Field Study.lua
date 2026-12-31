-- Catch a Morty to earn a 25% XP bonus against that species this session.
-- The journal resets when scripts reload. Only Lua-local data is changed.
local studied = {}
return {
    on_catch = function(id, level)
        studied[id] = level
    end,
    battle_xp = function(xp, defeatedId)
        if studied[defeatedId] then return xp * 1.25 end
    end,
    morty_trait = function(trait, id)
        if studied[id] then return "Studied at level " .. studied[id] end
    end
}
