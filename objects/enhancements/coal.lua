-- Coal
SMODS.Enhancement {
    key = 'coal',
    atlas = 'Enhancers',
    pos = { x = 5, y = 0 },
    config = { bonus = -15, mult = 5 },
    replace_base_card = true,
    no_rank = true,
    no_suit = true,
    foolspara_rock = true,
    always_scores = true,
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.bonus } }
    end,
}