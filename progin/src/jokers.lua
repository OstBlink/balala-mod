--Atlas 
SMODS.Atlas({
    key = "artist_vision",
    px = 71,
    py = 95,
    path = "Artist_Vision.png",

    atlas_table = "ASSET_ATLAS",
    disable_mipmap = true
})

--Artist Vision
SMODS.Joker {
    key = "artist_vision",

    unlocked = true,
    discovered = true,

    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = false,

    rarity = 4,
    cost = 20,

    
    atlas = "artist_vision",
    pos = {x = 0, y = 0},
    soul_pos = {x = 1, y = 0},

    config = {
        extra = {
            hand = 1,
            discard = 2,
            hand_size = 3,
        }
    },

    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.hand,
                card.ability.extra.discard,
                card.ability.extra.hand_size
            }
        }
    end,

    add_to_deck = function(self, card, from_debuff)
        G.GAME.round_resets.hands = G.GAME.round_resets.hands + card.ability.extra.hand
        ease_hands_played(card.ability.extra.hand)
        G.GAME.round_resets.discards = G.GAME.round_resets.discards + card.ability.extra.discard
        ease_discard(card.ability.extra.discard)
		G.hand:change_size(card.ability.extra.hand_size)
    end,

    remove_from_deck = function(self, card, from_debuff)
		G.GAME.round_resets.hands = G.GAME.round_resets.hands - card.ability.extra.hand
        ease_hands_played(-card.ability.extra.hand)
        G.GAME.round_resets.discards = G.GAME.round_resets.discards - card.ability.extra.discard
        ease_discard(-card.ability.extra.discard)
		G.hand:change_size(-card.ability.extra.hand_size)
	end
}