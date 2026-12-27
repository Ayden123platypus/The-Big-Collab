
SMODS.Joker{ --Mysterious Wind
    key = "mysteriouswind",
    config = {
        extra = {
            source_rank_type = 'all',
            source_ranks = '{}',
            target_rank = '"A"',
            source_rank_type = 'all',
            source_ranks = '{}',
            target_rank = '"K"',
            source_rank_type = 'all',
            source_ranks = '{}',
            target_rank = '"Q"',
            source_rank_type = 'all',
            source_ranks = '{}',
            target_rank = '"J"',
            source_rank_type = 'all',
            source_ranks = '{}',
            target_rank = '"10"',
            source_rank_type = 'all',
            source_ranks = '{}',
            target_rank = '"9"',
            source_rank_type = 'all',
            source_ranks = '{}',
            target_rank = '"8"',
            source_rank_type = 'all',
            source_ranks = '{}',
            target_rank = '"7"',
            source_rank_type = 'all',
            source_ranks = '{}',
            target_rank = '"6"',
            source_rank_type = 'all',
            source_ranks = '{}',
            target_rank = '"5"',
            source_rank_type = 'all',
            source_ranks = '{}',
            target_rank = '"4"',
            source_rank_type = 'all',
            source_ranks = '{}',
            target_rank = '"3"',
            source_rank_type = 'all',
            source_ranks = '{}',
            target_rank = '"2"'
        }
    },
    loc_txt = {
        ['name'] = 'Mysterious Wind',
        ['text'] = {
            [1] = 'All ranks are considered the same and all suits are considered the same'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 2,
        y = 1
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 20,
    rarity = 4,
    blueprint_compat = false,
    eternal_compat = false,
    perishable_compat = false,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    pools = { ["tbc_tbc_jokers"] = true },
    in_pool = function(self, args)
        return (
            not args 
            or args.source ~= 'sho' 
            or args.source == 'buf' or args.source == 'jud' or args.source == 'rif' or args.source == 'rta' or args.source == 'sou' or args.source == 'uta' or args.source == 'wra'
        )
        and true
    end,
    
    calculate = function(self, card, context)
    end,
    
    add_to_deck = function(self, card, from_debuff)
        -- Combine ranks effect enabled
        -- Combine ranks effect enabled
        -- Combine ranks effect enabled
        -- Combine ranks effect enabled
        -- Combine ranks effect enabled
        -- Combine ranks effect enabled
        -- Combine ranks effect enabled
        -- Combine ranks effect enabled
        -- Combine ranks effect enabled
        -- Combine ranks effect enabled
        -- Combine ranks effect enabled
        -- Combine ranks effect enabled
        -- Combine ranks effect enabled
        -- Combine suits effect enabled
        -- Combine suits effect enabled
        -- Combine suits effect enabled
        -- Combine suits effect enabled
        -- Combine suits effect enabled
        -- Combine suits effect enabled
    end,
    
    remove_from_deck = function(self, card, from_debuff)
        -- Combine ranks effect disabled
        -- Combine ranks effect disabled
        -- Combine ranks effect disabled
        -- Combine ranks effect disabled
        -- Combine ranks effect disabled
        -- Combine ranks effect disabled
        -- Combine ranks effect disabled
        -- Combine ranks effect disabled
        -- Combine ranks effect disabled
        -- Combine ranks effect disabled
        -- Combine ranks effect disabled
        -- Combine ranks effect disabled
        -- Combine ranks effect disabled
        -- Combine suits effect disabled
        -- Combine suits effect disabled
        -- Combine suits effect disabled
        -- Combine suits effect disabled
        -- Combine suits effect disabled
        -- Combine suits effect disabled
    end
}


local card_get_id_ref = Card.get_id
function Card:get_id()
    local original_id = card_get_id_ref(self)
    if not original_id then return original_id end

    if next(SMODS.find_card("j_tbc_mysteriouswind")) then
        return 14
    end
    if next(SMODS.find_card("j_tbc_mysteriouswind")) then
        return 14
    end
    if next(SMODS.find_card("j_tbc_mysteriouswind")) then
        return 14
    end
    if next(SMODS.find_card("j_tbc_mysteriouswind")) then
        return 14
    end
    if next(SMODS.find_card("j_tbc_mysteriouswind")) then
        return 14
    end
    if next(SMODS.find_card("j_tbc_mysteriouswind")) then
        return 14
    end
    if next(SMODS.find_card("j_tbc_mysteriouswind")) then
        return 14
    end
    if next(SMODS.find_card("j_tbc_mysteriouswind")) then
        return 14
    end
    if next(SMODS.find_card("j_tbc_mysteriouswind")) then
        return 14
    end
    if next(SMODS.find_card("j_tbc_mysteriouswind")) then
        return 14
    end
    if next(SMODS.find_card("j_tbc_mysteriouswind")) then
        return 14
    end
    if next(SMODS.find_card("j_tbc_mysteriouswind")) then
        return 14
    end
    if next(SMODS.find_card("j_tbc_mysteriouswind")) then
        return 14
    end
    return original_id
end

local card_is_suit_ref = Card.is_suit
function Card:is_suit(suit, bypass_debuff, flush_calc)
    local ret = card_is_suit_ref(self, suit, bypass_debuff, flush_calc)
    if not ret and not SMODS.has_no_suit(self) then
        if next(SMODS.find_card("j_tbc_mysteriouswind")) then
            -- If checking for Spades and card is Hearts, return true
            if suit == "Spades" and self.base.suit == "Hearts" then
                ret = true
            end
            -- If checking for Hearts and card is Spades, return true
            if suit == "Hearts" and self.base.suit == "Spades" then
                ret = true
            end
            -- If checking for Spades and card is Diamonds, return true
            if suit == "Spades" and self.base.suit == "Diamonds" then
                ret = true
            end
            -- If checking for Diamonds and card is Spades, return true
            if suit == "Diamonds" and self.base.suit == "Spades" then
                ret = true
            end
            -- If checking for Spades and card is Clubs, return true
            if suit == "Spades" and self.base.suit == "Clubs" then
                ret = true
            end
            -- If checking for Clubs and card is Spades, return true
            if suit == "Clubs" and self.base.suit == "Spades" then
                ret = true
            end
            -- If checking for Hearts and card is Diamonds, return true
            if suit == "Hearts" and self.base.suit == "Diamonds" then
                ret = true
            end
            -- If checking for Diamonds and card is Hearts, return true
            if suit == "Diamonds" and self.base.suit == "Hearts" then
                ret = true
            end
            -- If checking for Hearts and card is Clubs, return true
            if suit == "Hearts" and self.base.suit == "Clubs" then
                ret = true
            end
            -- If checking for Clubs and card is Hearts, return true
            if suit == "Clubs" and self.base.suit == "Hearts" then
                ret = true
            end
            -- If checking for Diamonds and card is Clubs, return true
            if suit == "Diamonds" and self.base.suit == "Clubs" then
                ret = true
            end
            -- If checking for Clubs and card is Diamonds, return true
            if suit == "Clubs" and self.base.suit == "Diamonds" then
                ret = true
            end
        end
    end
    return ret
end