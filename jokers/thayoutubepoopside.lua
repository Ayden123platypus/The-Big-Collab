
SMODS.Joker{ --tha you tube poop side
    key = "thayoutubepoopside",
    config = {
        extra = {
            mult0 = 1
        }
    },
    loc_txt = {
        ['name'] = 'tha you tube poop side',
        ['text'] = {
            [1] = '1 mult'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 0,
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
                mult = 1
            }
        end
    end
}