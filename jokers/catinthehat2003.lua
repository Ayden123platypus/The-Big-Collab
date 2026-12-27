
SMODS.Joker{ --Cat in the Hat (2003)
    key = "catinthehat2003",
    config = {
        extra = {
            xchips0 = 1.1
        }
    },
    loc_txt = {
        ['name'] = 'Cat in the Hat (2003)',
        ['text'] = {
            [1] = ':3 (very good trust gng)'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 7,
        y = 0
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 4,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    pools = { ["tbc_tbc_jokers"] = true },
    
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play  then
            local created_joker = false
            if #G.jokers.cards + G.GAME.joker_buffer < G.jokers.config.card_limit then
                created_joker = true
                G.GAME.joker_buffer = G.GAME.joker_buffer + 1
                G.E_MANAGER:add_event(Event({
                    func = function()
                        local joker_card = SMODS.add_card({ set = 'Joker', key = 'j_tbc_catinthehat2003' })
                        if joker_card then
                            
                            
                        end
                        G.GAME.joker_buffer = 0
                        return true
                    end
                }))
            end
            return {
                x_chips = 1.1,
                extra = {
                    message = created_joker and localize('k_plus_joker') or nil,
                    colour = G.C.BLUE
                }
            }
        end
    end
}