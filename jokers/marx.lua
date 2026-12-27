
SMODS.Joker{ --Marx
    key = "marx",
    config = {
        extra = {
            NextPlanetCard = 'Pluto',
            scale0 = 1,
            rotation0 = 1,
            scale = 1,
            rotation = 1,
            scale2 = 1,
            rotation2 = 1,
            scale3 = 1,
            rotation3 = 1,
            scale4 = 1,
            rotation4 = 1,
            scale5 = 1,
            rotation5 = 1,
            scale6 = 1,
            rotation6 = 1,
            scale7 = 1,
            rotation7 = 1,
            scale8 = 1,
            rotation8 = 1,
            scale9 = 1,
            rotation9 = 1,
            scale10 = 1,
            rotation10 = 1
        }
    },
    loc_txt = {
        ['name'] = 'Marx',
        ['text'] = {
            [1] = 'Buy one of each {C:planet}Planet{} card to create a {C:negative}Negative{} {C:spectral}The Soul{}, {C:red}self-destructs{}',
            [2] = '{C:inactive}{}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 3,
        y = 1
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 6,
    rarity = 3,
    blueprint_compat = false,
    eternal_compat = false,
    perishable_compat = false,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    pools = { ["tbc_tbc_jokers"] = true },
    
    loc_vars = function(self, info_queue, card)
        
        return {vars = {card.ability.extra.NextPlanetCard}}
    end,
    
    calculate = function(self, card, context)
        if context.buying_card  then
            if (context.card and context.card.ability.set == 'Planet' and context.card.config.center.key == 'c_pluto' and card.ability.extra.NextPlanetCard == 'Pluto') then
                card.ability.extra.NextPlanetCard = 'Mercury'
                local target_card = context.other_card
                local function juice_card_until_(card, eval_func, first, delay) -- balatro function doesn't allow for custom scale and rotation
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',delay = delay or 0.1, blocking = false, blockable = false, timer = 'REAL',
                    func = (function() if eval_func(card) then if not first or first then card:juice_up(1, 1) end;juice_card_until_(card, eval_func, nil, 0.8) end return true end)
                    }))
                end
                return {
                    func = function()
                        local target_cards = {}
                        for i, consumable in ipairs(G.consumeables.cards) do
                            if consumable.ability.set == "Planet" and consumable.config.center.key == "c_pluto" then
                                table.insert(target_cards, consumable)
                            end
                        end
                        if #target_cards > 0 then
                            local card_to_destroy = pseudorandom_element(target_cards, pseudoseed('destroy_consumable'))
                            G.E_MANAGER:add_event(Event({
                                func = function()
                                    card_to_destroy:start_dissolve()
                                    return true
                                end
                            }))
                            card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Destroyed Consumable!", colour = G.C.RED})
                        end
                        return true
                    end,
                    extra = {
                        func = function()
                        local eval = function() return not G.RESET_JIGGLES end
                            juice_card_until_(card, eval, true)
                            return true
                        end,
                        colour = G.C.WHITE
                    }
                }
            elseif (context.card and context.card.ability.set == 'Planet' and context.card.config.center.key == 'c_mercury' and card.ability.extra.NextPlanetCard == 'Mercury') then
                card.ability.extra.NextPlanetCard = 'Venus'
                local target_card = context.other_card
                local function juice_card_until_(card, eval_func, first, delay) -- balatro function doesn't allow for custom scale and rotation
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',delay = delay or 0.1, blocking = false, blockable = false, timer = 'REAL',
                    func = (function() if eval_func(card) then if not first or first then card:juice_up(1, 1) end;juice_card_until_(card, eval_func, nil, 0.8) end return true end)
                    }))
                end
                return {
                    func = function()
                        local target_cards = {}
                        for i, consumable in ipairs(G.consumeables.cards) do
                            if consumable.ability.set == "Planet" and consumable.config.center.key == "c_pluto" then
                                table.insert(target_cards, consumable)
                            end
                        end
                        if #target_cards > 0 then
                            local card_to_destroy = pseudorandom_element(target_cards, pseudoseed('destroy_consumable'))
                            G.E_MANAGER:add_event(Event({
                                func = function()
                                    card_to_destroy:start_dissolve()
                                    return true
                                end
                            }))
                            card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Destroyed Consumable!", colour = G.C.RED})
                        end
                        return true
                    end,
                    extra = {
                        func = function()
                        local eval = function() return not G.RESET_JIGGLES end
                            juice_card_until_(card, eval, true)
                            return true
                        end,
                        colour = G.C.WHITE
                    }
                }
            elseif (context.card and context.card.ability.set == 'Planet' and context.card.config.center.key == 'c_venus' and card.ability.extra.NextPlanetCard == 'Venus') then
                card.ability.extra.NextPlanetCard = 'Earth'
                local target_card = context.other_card
                local function juice_card_until_(card, eval_func, first, delay) -- balatro function doesn't allow for custom scale and rotation
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',delay = delay or 0.1, blocking = false, blockable = false, timer = 'REAL',
                    func = (function() if eval_func(card) then if not first or first then card:juice_up(1, 1) end;juice_card_until_(card, eval_func, nil, 0.8) end return true end)
                    }))
                end
                return {
                    func = function()
                        local target_cards = {}
                        for i, consumable in ipairs(G.consumeables.cards) do
                            if consumable.ability.set == "Planet" and consumable.config.center.key == "c_pluto" then
                                table.insert(target_cards, consumable)
                            end
                        end
                        if #target_cards > 0 then
                            local card_to_destroy = pseudorandom_element(target_cards, pseudoseed('destroy_consumable'))
                            G.E_MANAGER:add_event(Event({
                                func = function()
                                    card_to_destroy:start_dissolve()
                                    return true
                                end
                            }))
                            card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Destroyed Consumable!", colour = G.C.RED})
                        end
                        return true
                    end,
                    extra = {
                        func = function()
                        local eval = function() return not G.RESET_JIGGLES end
                            juice_card_until_(card, eval, true)
                            return true
                        end,
                        colour = G.C.WHITE
                    }
                }
            elseif (context.card and context.card.ability.set == 'Planet' and context.card.config.center.key == 'c_earth' and card.ability.extra.NextPlanetCard == 'Earth') then
                card.ability.extra.NextPlanetCard = 'Mars'
                local target_card = context.other_card
                local function juice_card_until_(card, eval_func, first, delay) -- balatro function doesn't allow for custom scale and rotation
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',delay = delay or 0.1, blocking = false, blockable = false, timer = 'REAL',
                    func = (function() if eval_func(card) then if not first or first then card:juice_up(1, 1) end;juice_card_until_(card, eval_func, nil, 0.8) end return true end)
                    }))
                end
                return {
                    func = function()
                        local target_cards = {}
                        for i, consumable in ipairs(G.consumeables.cards) do
                            if consumable.ability.set == "Planet" and consumable.config.center.key == "c_pluto" then
                                table.insert(target_cards, consumable)
                            end
                        end
                        if #target_cards > 0 then
                            local card_to_destroy = pseudorandom_element(target_cards, pseudoseed('destroy_consumable'))
                            G.E_MANAGER:add_event(Event({
                                func = function()
                                    card_to_destroy:start_dissolve()
                                    return true
                                end
                            }))
                            card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Destroyed Consumable!", colour = G.C.RED})
                        end
                        return true
                    end,
                    extra = {
                        func = function()
                        local eval = function() return not G.RESET_JIGGLES end
                            juice_card_until_(card, eval, true)
                            return true
                        end,
                        colour = G.C.WHITE
                    }
                }
            elseif (context.card and context.card.ability.set == 'Planet' and context.card.config.center.key == 'c_mars' and card.ability.extra.NextPlanetCard == 'Mars') then
                card.ability.extra.NextPlanetCard = 'Jupiter'
                local target_card = context.other_card
                local function juice_card_until_(card, eval_func, first, delay) -- balatro function doesn't allow for custom scale and rotation
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',delay = delay or 0.1, blocking = false, blockable = false, timer = 'REAL',
                    func = (function() if eval_func(card) then if not first or first then card:juice_up(1, 1) end;juice_card_until_(card, eval_func, nil, 0.8) end return true end)
                    }))
                end
                return {
                    func = function()
                        local target_cards = {}
                        for i, consumable in ipairs(G.consumeables.cards) do
                            if consumable.ability.set == "Planet" and consumable.config.center.key == "c_pluto" then
                                table.insert(target_cards, consumable)
                            end
                        end
                        if #target_cards > 0 then
                            local card_to_destroy = pseudorandom_element(target_cards, pseudoseed('destroy_consumable'))
                            G.E_MANAGER:add_event(Event({
                                func = function()
                                    card_to_destroy:start_dissolve()
                                    return true
                                end
                            }))
                            card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Destroyed Consumable!", colour = G.C.RED})
                        end
                        return true
                    end,
                    extra = {
                        func = function()
                        local eval = function() return not G.RESET_JIGGLES end
                            juice_card_until_(card, eval, true)
                            return true
                        end,
                        colour = G.C.WHITE
                    }
                }
            elseif (context.card and context.card.ability.set == 'Planet' and context.card.config.center.key == 'c_jupiter' and card.ability.extra.NextPlanetCard == 'Jupiter') then
                card.ability.extra.NextPlanetCard = 'Saturn'
                local target_card = context.other_card
                local function juice_card_until_(card, eval_func, first, delay) -- balatro function doesn't allow for custom scale and rotation
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',delay = delay or 0.1, blocking = false, blockable = false, timer = 'REAL',
                    func = (function() if eval_func(card) then if not first or first then card:juice_up(1, 1) end;juice_card_until_(card, eval_func, nil, 0.8) end return true end)
                    }))
                end
                return {
                    func = function()
                        local target_cards = {}
                        for i, consumable in ipairs(G.consumeables.cards) do
                            if consumable.ability.set == "Planet" and consumable.config.center.key == "c_pluto" then
                                table.insert(target_cards, consumable)
                            end
                        end
                        if #target_cards > 0 then
                            local card_to_destroy = pseudorandom_element(target_cards, pseudoseed('destroy_consumable'))
                            G.E_MANAGER:add_event(Event({
                                func = function()
                                    card_to_destroy:start_dissolve()
                                    return true
                                end
                            }))
                            card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Destroyed Consumable!", colour = G.C.RED})
                        end
                        return true
                    end,
                    extra = {
                        func = function()
                        local eval = function() return not G.RESET_JIGGLES end
                            juice_card_until_(card, eval, true)
                            return true
                        end,
                        colour = G.C.WHITE
                    }
                }
            elseif (context.card and context.card.ability.set == 'Planet' and context.card.config.center.key == 'c_saturn' and card.ability.extra.NextPlanetCard == 'Saturn') then
                card.ability.extra.NextPlanetCard = 'Uranus'
                local target_card = context.other_card
                local function juice_card_until_(card, eval_func, first, delay) -- balatro function doesn't allow for custom scale and rotation
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',delay = delay or 0.1, blocking = false, blockable = false, timer = 'REAL',
                    func = (function() if eval_func(card) then if not first or first then card:juice_up(1, 1) end;juice_card_until_(card, eval_func, nil, 0.8) end return true end)
                    }))
                end
                return {
                    func = function()
                        local target_cards = {}
                        for i, consumable in ipairs(G.consumeables.cards) do
                            if consumable.ability.set == "Planet" and consumable.config.center.key == "c_pluto" then
                                table.insert(target_cards, consumable)
                            end
                        end
                        if #target_cards > 0 then
                            local card_to_destroy = pseudorandom_element(target_cards, pseudoseed('destroy_consumable'))
                            G.E_MANAGER:add_event(Event({
                                func = function()
                                    card_to_destroy:start_dissolve()
                                    return true
                                end
                            }))
                            card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Destroyed Consumable!", colour = G.C.RED})
                        end
                        return true
                    end,
                    extra = {
                        func = function()
                        local eval = function() return not G.RESET_JIGGLES end
                            juice_card_until_(card, eval, true)
                            return true
                        end,
                        colour = G.C.WHITE
                    }
                }
            elseif (context.card and context.card.ability.set == 'Planet' and context.card.config.center.key == 'c_uranus' and card.ability.extra.NextPlanetCard == 'Uranus') then
                card.ability.extra.NextPlanetCard = 'Neptune'
                local target_card = context.other_card
                local function juice_card_until_(card, eval_func, first, delay) -- balatro function doesn't allow for custom scale and rotation
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',delay = delay or 0.1, blocking = false, blockable = false, timer = 'REAL',
                    func = (function() if eval_func(card) then if not first or first then card:juice_up(1, 1) end;juice_card_until_(card, eval_func, nil, 0.8) end return true end)
                    }))
                end
                return {
                    func = function()
                        local target_cards = {}
                        for i, consumable in ipairs(G.consumeables.cards) do
                            if consumable.ability.set == "Planet" and consumable.config.center.key == "c_pluto" then
                                table.insert(target_cards, consumable)
                            end
                        end
                        if #target_cards > 0 then
                            local card_to_destroy = pseudorandom_element(target_cards, pseudoseed('destroy_consumable'))
                            G.E_MANAGER:add_event(Event({
                                func = function()
                                    card_to_destroy:start_dissolve()
                                    return true
                                end
                            }))
                            card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Destroyed Consumable!", colour = G.C.RED})
                        end
                        return true
                    end,
                    extra = {
                        func = function()
                        local eval = function() return not G.RESET_JIGGLES end
                            juice_card_until_(card, eval, true)
                            return true
                        end,
                        colour = G.C.WHITE
                    }
                }
            elseif (context.card and context.card.ability.set == 'Planet' and context.card.config.center.key == 'c_neptune' and card.ability.extra.NextPlanetCard == 'Neptune') then
                card.ability.extra.NextPlanetCard = 'Planet X'
                local target_card = context.other_card
                local function juice_card_until_(card, eval_func, first, delay) -- balatro function doesn't allow for custom scale and rotation
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',delay = delay or 0.1, blocking = false, blockable = false, timer = 'REAL',
                    func = (function() if eval_func(card) then if not first or first then card:juice_up(1, 1) end;juice_card_until_(card, eval_func, nil, 0.8) end return true end)
                    }))
                end
                return {
                    func = function()
                        local target_cards = {}
                        for i, consumable in ipairs(G.consumeables.cards) do
                            if consumable.ability.set == "Planet" and consumable.config.center.key == "c_pluto" then
                                table.insert(target_cards, consumable)
                            end
                        end
                        if #target_cards > 0 then
                            local card_to_destroy = pseudorandom_element(target_cards, pseudoseed('destroy_consumable'))
                            G.E_MANAGER:add_event(Event({
                                func = function()
                                    card_to_destroy:start_dissolve()
                                    return true
                                end
                            }))
                            card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Destroyed Consumable!", colour = G.C.RED})
                        end
                        return true
                    end,
                    extra = {
                        func = function()
                        local eval = function() return not G.RESET_JIGGLES end
                            juice_card_until_(card, eval, true)
                            return true
                        end,
                        colour = G.C.WHITE
                    }
                }
            elseif (context.card and context.card.ability.set == 'Planet' and context.card.config.center.key == 'c_planet_x' and card.ability.extra.NextPlanetCard == 'Planet X') then
                card.ability.extra.NextPlanetCard = 'Ceres'
                local target_card = context.other_card
                local function juice_card_until_(card, eval_func, first, delay) -- balatro function doesn't allow for custom scale and rotation
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',delay = delay or 0.1, blocking = false, blockable = false, timer = 'REAL',
                    func = (function() if eval_func(card) then if not first or first then card:juice_up(1, 1) end;juice_card_until_(card, eval_func, nil, 0.8) end return true end)
                    }))
                end
                return {
                    func = function()
                        local target_cards = {}
                        for i, consumable in ipairs(G.consumeables.cards) do
                            if consumable.ability.set == "Planet" and consumable.config.center.key == "c_pluto" then
                                table.insert(target_cards, consumable)
                            end
                        end
                        if #target_cards > 0 then
                            local card_to_destroy = pseudorandom_element(target_cards, pseudoseed('destroy_consumable'))
                            G.E_MANAGER:add_event(Event({
                                func = function()
                                    card_to_destroy:start_dissolve()
                                    return true
                                end
                            }))
                            card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Destroyed Consumable!", colour = G.C.RED})
                        end
                        return true
                    end,
                    extra = {
                        func = function()
                        local eval = function() return not G.RESET_JIGGLES end
                            juice_card_until_(card, eval, true)
                            return true
                        end,
                        colour = G.C.WHITE
                    }
                }
            elseif (context.card and context.card.ability.set == 'Planet' and context.card.config.center.key == 'c_ceres' and card.ability.extra.NextPlanetCard == 'Ceres') then
                card.ability.extra.NextPlanetCard = 'Eris'
                local target_card = context.other_card
                local function juice_card_until_(card, eval_func, first, delay) -- balatro function doesn't allow for custom scale and rotation
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',delay = delay or 0.1, blocking = false, blockable = false, timer = 'REAL',
                    func = (function() if eval_func(card) then if not first or first then card:juice_up(1, 1) end;juice_card_until_(card, eval_func, nil, 0.8) end return true end)
                    }))
                end
                return {
                    func = function()
                        local target_cards = {}
                        for i, consumable in ipairs(G.consumeables.cards) do
                            if consumable.ability.set == "Planet" and consumable.config.center.key == "c_pluto" then
                                table.insert(target_cards, consumable)
                            end
                        end
                        if #target_cards > 0 then
                            local card_to_destroy = pseudorandom_element(target_cards, pseudoseed('destroy_consumable'))
                            G.E_MANAGER:add_event(Event({
                                func = function()
                                    card_to_destroy:start_dissolve()
                                    return true
                                end
                            }))
                            card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Destroyed Consumable!", colour = G.C.RED})
                        end
                        return true
                    end,
                    extra = {
                        func = function()
                        local eval = function() return not G.RESET_JIGGLES end
                            juice_card_until_(card, eval, true)
                            return true
                        end,
                        colour = G.C.WHITE
                    }
                }
            elseif (context.card and context.card.ability.set == 'Planet' and context.card.config.center.key == 'c_eris' and card.ability.extra.NextPlanetCard == 'Eris') then
                card.ability.extra.NextPlanetCard = 'Pluto'
                return {
                    func = function()
                        local target_cards = {}
                        for i, consumable in ipairs(G.consumeables.cards) do
                            if consumable.ability.set == "Planet" and consumable.config.center.key == "c_pluto" then
                                table.insert(target_cards, consumable)
                            end
                        end
                        if #target_cards > 0 then
                            local card_to_destroy = pseudorandom_element(target_cards, pseudoseed('destroy_consumable'))
                            G.E_MANAGER:add_event(Event({
                                func = function()
                                    card_to_destroy:start_dissolve()
                                    return true
                                end
                            }))
                            card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Destroyed Consumable!", colour = G.C.RED})
                        end
                        return true
                    end,
                    extra = {
                        func = function()
                            
                            for i = 1, 1 do
                                G.E_MANAGER:add_event(Event({
                                    trigger = 'after',
                                    delay = 0.4,
                                    func = function()
                                        if G.consumeables.config.card_limit > #G.consumeables.cards + G.GAME.consumeable_buffer then
                                            G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
                                        end
                                        
                                        play_sound('timpani')
                                        SMODS.add_card({ set = 'Spectral', edition = 'e_negative', key = 'c_soul'})                            
                                        card:juice_up(0.3, 0.5)
                                        return true
                                    end
                                }))
                            end
                            delay(0.6)
                            
                            if created_consumable then
                                card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = localize('k_plus_spectral'), colour = G.C.SECONDARY_SET.Spectral})
                            end
                            return true
                        end,
                        colour = G.C.SECONDARY_SET.Spectral,
                        extra = {
                            func = function()
                                local target_joker = card
                                
                                if target_joker then
                                    target_joker.getting_sliced = true
                                    G.E_MANAGER:add_event(Event({
                                        func = function()
                                            target_joker:explode({G.C.RED}, nil, 1.6)
                                            return true
                                        end
                                    }))
                                    card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Destroyed!", colour = G.C.RED})
                                end
                                return true
                            end,
                            colour = G.C.RED
                        }
                    }
                }
            end
        end
    end
}