
SMODS.Joker{ --the vore side
    key = "thevoreside",
    config = {
        extra = {
            chips0 = 1
        }
    },
    loc_txt = {
        ['name'] = 'the vore side',
        ['text'] = {
            [1] = '1 chip'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 1,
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
    
    calculate = function(self, card, context)
        if context.cardarea == G.jokers and context.joker_main  then
            return {
                chips = 1
            }
        end
    end
}