
SMODS.Joker{ --Aliveass the Gargoyle-Prism
    key = "aliveassthegargoyleprism",
    config = {
        extra = {
            emult0 = 1.00001
        }
    },
    loc_txt = {
        ['name'] = 'Aliveass the Gargoyle-Prism',
        ['text'] = {
            [1] = 'can\'t die (lmao)',
            [2] = '',
            [3] = '',
            [4] = 'also mult^1.00001 because fuck it ig'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 5,
        y = 0
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 5,
    rarity = "tbc_despicable",
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    pools = { ["tbc_tbc_jokers"] = true },
    
    set_ability = function(self, card, initial)
        card:set_eternal(true)
    end,
    
    calculate = function(self, card, context)
        if context.cardarea == G.jokers and context.joker_main  then
            return {
                e_mult = 1.00001
            }
        end
    end
}