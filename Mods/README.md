# Campaign Lua mods

Place a UTF-8 .lua file directly in this directory. In title settings or F10, choose **Mods**, **Refresh**, then **Enable**. The bundled examples start disabled. Switches save immediately for this Windows user, including when you cancel display settings. In Campaign, **Reload Lua** rereads files and resets script variables. Reopen an existing shop or menu to refresh cached labels.

Scripts run only in Campaign. Returning to the title clears their state. Multiplayer blocks loading, reloading and all hooks. Changes already earned in Campaign, such as extra XP, remain in the local campaign save. Back up your save before trying new mods.

## Example

Save this as Half Price Serum.lua and enable it.

```lua
return {
    item_price = function(price, id)
        if id == "ItemSerum" then
            return math.floor(price / 2)
        end
    end,
    item_name = function(name, id)
        if id == "ItemSerum" then return "Discount Serum" end
    end
}
```

## Hooks

Each file returns a table of functions. Hooks run in alphabetical filename order. The first argument includes changes from earlier files. Return nil or omit a return to keep the current value. Keep hooks deterministic because the game can query a price or label several times.

| Function | Result |
| --- | --- |
| walk_speed(multiplier) | Campaign movement including NPCs and followers, 0.5 to 3. Starts at 1 and runs once on load. |
| battle_xp(amount, defeatedMortyId, level, wild, badges) | XP per participating Morty, 0 to 100000 |
| battle_coins(amount, id, level, wild, badges) | Coins per battle reward, 0 to 999999. The ID is the wild Morty ID or an empty string for trainers. |
| item_price(price, itemId) | Item cost, 0 to 999999. Also affects conversions based on item cost. |
| item_name(name, itemId) | Plain display name, 1 to 48 characters |
| morty_name(name, mortyId) | Plain species name, 1 to 48 characters |

Numeric rewards and prices round to integers. Names cannot include control characters, angle brackets or braces. IDs stay unchanged. For example, the starter Morty uses MortyDefault.

## More campaign hooks

Field Study.lua illustrates how to keep a private Lua table and react to a capture. An on_catch event records a species and later battle_xp calls award extra XP for defeating it. Returning to the title or reloading Lua clears that table.

### Numbers

The full callback signature is (value, id, level, flag, badges, detail). Omit unused trailing arguments. Missing IDs and details are empty strings, missing levels are zero, and the flag defaults to false. Badges is the current campaign badge count. Numeric changes are clamped after each script. Engine code rounds integer results.

| Hook | Context | Range |
| --- | --- | --- |
| hp_base, attack_base, defence_base, speed_base | Morty ID, base stats used during calculation | 1 to 999 |
| defeated_xp | Morty ID, underlying reward before level scaling | 0 to 10000 |
| morty_badges | Species badge requirement | -1 to 999 |
| evolution_tier | Morty ID, tier for selection filters | 1 to 10 |
| encounter_level | Balance category as ID, e.g. WILD_MORTY or GYM_LEADER | 1 to 100 |
| critical_multiplier | Attacker ID and level, flag true, defender ID in detail | 0.1 to 10 |
| damage | Attacker ID and level, critical flag, defender ID in detail | 1 to 99999 |
| poison_damage | Affected Morty ID and level | 0 to 99999 |
| stat_change | Affected Morty ID and level, stat in detail | -6 to 6 |
| type_multiplier | Attacking type as ID, defending type in detail | 0 to 10 |
| item_effect | Item ID, units depend on effect | -10000 to 10000 |
| item_rarity | Item ID | 0 to 100 |
| item_shop_badges, item_reward_badges | Item ID | -1 to 999 |
| world_item_split | World ID, item part split | 0 to 1 |
| bootcamp_time, bootcamp_xp | Index as a string, seconds or XP | 1 to 9999999 |
| bootcamp_level | Index as a string | 1 to 100 |
| investment_time, investment_cost, investment_return | Index as a string, seconds or coins | 1 to 9999999 |

### Text and selection

These callbacks receive (current, id). As with names, return plain text without control characters, angle brackets or braces. Description limits are 512 characters. Other strings have a 48 character limit.

| Hook | Expected result |
| --- | --- |
| morty_height, morty_weight, morty_trait, morty_description | Text for the species ID |
| item_description, trainer_name | Text for the item or trainer ID |
| element | Rock, Paper or Scissors for the species ID |
| recipe_result | Existing item ID for the recipe ID |
| dimension | A registered segmented portal world ID. Current is the chosen ID, second argument empty. |
| random_morty | Registered species ID for a successful random Morty roll. Current is the chosen ID, second argument empty. World roster generation has its own filters. |

### Events

Callbacks receive (id, amount, detail, badges). Return values are ignored. Unused strings are empty and unused numbers are zero.

| Event | Arguments used |
| --- | --- |
| on_load | Runs on Campaign load and Lua reload before walk_speed |
| on_state | State class name as ID after transition in |
| on_world | World ID and node set in detail |
| on_quest_start, on_quest_complete | Quest ID and, on completion, solution ID in detail |
| on_story | Newly recorded story ID |
| on_badge | Badge ID in amount |
| on_catch, on_level | Species ID and level, including granted Mortys |
| on_purchase | Item ID and price |
| on_coins | New balance in amount after an addition or removal |
| on_gacha | Pull counter in amount |
| on_hit | Attacker ID, actual HP change magnitude, defender ID in detail |
| on_craft | Result item ID, quantity 1 and recipe ID in detail |

## Managed plugins

See [the C# SDK](SDK/README.md) for custom content and the DLL checkbox. Lua and DLL plugins have different permissions and save behavior.

## Limits and troubleshooting

Only enable trusted scripts. Each has its own MoonSharp interpreter with Lua syntax, math and table iteration. There is no file, network, shell, debug, package loading or Unity API. There is no memory isolation. Up to 64 files are listed, with a 128 KiB limit per file. Each call has a 30000 instruction budget. Errors stop that script and appear in the Mods tab and Player.log. Fix the file and reload. If Campaign will not open, disable the script on the title screen.
