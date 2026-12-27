SMODS.Atlas({
    key = "modicon", 
    path = "ModIcon.png", 
    px = 34,
    py = 34,
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "balatro", 
    path = "balatro.png", 
    px = 333,
    py = 216,
    prefix_config = { key = false },
    atlas_table = "ASSET_ATLAS"
})


SMODS.Atlas({
    key = "CustomJokers", 
    path = "CustomJokers.png", 
    px = 71,
    py = 95, 
    atlas_table = "ASSET_ATLAS"
})

local NFS = require("nativefs")
to_big = to_big or function(a) return a end
lenient_bignum = lenient_bignum or function(a) return a end
-- this function is used to load everything within a folder.-- Jokerforge doesnt use it because it doesnt make loading order easy
local function load_folder(path)
    local files = NFS.getDirectoryItemsInfo(mod_path .. "/" .. path)
    for i = 1, #files do
        local file_name = files[i].name
        if file_name:sub(-4) == ".lua" then
            assert(SMODS.load_file(path .. file_name))()
        end
    end
end
-- load the jokers
if true then
    assert(SMODS.load_file("jokers/thayoutubepoopside.lua"))()
    assert(SMODS.load_file("jokers/thevoreside.lua"))()
    assert(SMODS.load_file("jokers/cyan.lua"))()
    assert(SMODS.load_file("jokers/green.lua"))()
    assert(SMODS.load_file("jokers/red.lua"))()
    assert(SMODS.load_file("jokers/aliveassthegargoyleprism.lua"))()
    assert(SMODS.load_file("jokers/thisprankisgoingtobecrazy.lua"))()
    assert(SMODS.load_file("jokers/catinthehat2003.lua"))()
    assert(SMODS.load_file("jokers/suicide.lua"))()
    assert(SMODS.load_file("jokers/jokest.lua"))()
    assert(SMODS.load_file("jokers/minosprime.lua"))()
    assert(SMODS.load_file("jokers/stupidkid.lua"))()
    assert(SMODS.load_file("jokers/mysteriouswind.lua"))()
    assert(SMODS.load_file("jokers/marx.lua"))()
end


assert(SMODS.load_file("rarities.lua"))()

--load sounds
assert(SMODS.load_file("sounds.lua"))()
SMODS.ObjectType({
    key = "tbc_food",
    cards = {
        ["j_gros_michel"] = true,
        ["j_egg"] = true,
        ["j_ice_cream"] = true,
        ["j_cavendish"] = true,
        ["j_turtle_bean"] = true,
        ["j_diet_cola"] = true,
        ["j_popcorn"] = true,
        ["j_ramen"] = true,
        ["j_selzer"] = true
    },
})

SMODS.ObjectType({
    key = "tbc_tbc_jokers",
    cards = {
        ["j_tbc_thayoutubepoopside"] = true,
        ["j_tbc_thevoreside"] = true,
        ["j_tbc_cyan"] = true,
        ["j_tbc_green"] = true,
        ["j_tbc_red"] = true,
        ["j_tbc_aliveassthegargoyleprism"] = true,
        ["j_tbc_thisprankisgoingtobecrazy"] = true,
        ["j_tbc_catinthehat2003"] = true,
        ["j_tbc_suicide"] = true,
        ["j_tbc_jokest"] = true,
        ["j_tbc_minosprime"] = true,
        ["j_tbc_stupidkid"] = true,
        ["j_tbc_mysteriouswind"] = true,
        ["j_tbc_marx"] = true
    },
})


SMODS.current_mod.optional_features = function()
    return {
        cardareas = {} 
    }
end