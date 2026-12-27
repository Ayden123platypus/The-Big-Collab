
SMODS.Joker{ --Minos Prime
    key = "minosprime",
    config = {
        extra = {
            random = 0,
            odds = 2,
            discards0 = 1
        }
    },
    loc_txt = {
        ['name'] = 'Minos Prime',
        ['text'] = {
            [1] = 'And thy punishment…is DEATH!'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 0,
        y = 1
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
    
    loc_vars = function(self, info_queue, card)
        
        local new_numerator, new_denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'j_tbc_minosprime') 
        return {vars = {card.ability.extra.random, new_numerator, new_denominator}}
    end,
    
    calculate = function(self, card, context)
        if context.setting_blind  then
            if true then
                if SMODS.pseudorandom_probability(card, 'group_0_0c8245be', 1, card.ability.extra.odds, 'j_tbc_minosprime', false) then
                    SMODS.calculate_effect({func = function()
                        card.ability.extra.random = 1
                        return true
                    end}, card)
                end
            end
        end
        if context.first_hand_drawn  then
            if to_big((card.ability.extra.random or 0)) == to_big(0) then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        play_sound("tbc_judgement")
                        
                        return true
                    end,
                }))
            elseif to_big((card.ability.extra.random or 0)) == to_big(1) then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        play_sound("tbc_thy_end_is_now")
                        
                        return true
                    end,
                }))
            else
                return {
                    
                    func = function()
                        card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "+"..tostring(1).." Discards", colour = G.C.GREEN})
                        
                        G.GAME.current_round.discards_left = G.GAME.current_round.discards_left + 1
                        return true
                    end
                }
            end
        end
    end
}