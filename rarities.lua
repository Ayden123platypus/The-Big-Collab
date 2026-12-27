SMODS.Rarity {
    key = "despicable",
    pools = {
        ["Joker"] = true
    },
    default_weight = 0.1,
    badge_colour = HEX('6275b0'),
    loc_txt = {
        name = "despicable"
    },
    get_weight = function(self, weight, object_type)
        return weight
    end,
}