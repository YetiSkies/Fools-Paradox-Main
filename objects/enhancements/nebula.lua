SMODS.Enhancement {
    key = 'nebula',
    atlas = "Enhancers",
    pos = { x = 3, y = 0 },
    config = { extra = { levels = 1 } },

    -- Return localization
    loc_vars = function (self, info_queue, card)
        local levels = card.ability.extra.levels
        local present = ""
        if math.abs(levels) ~= 1 then
            present = "s"
        end
        return { vars = { levels, present } }
    end,

    -- Calculations
    calculate = function(self, card, context)
        if context.cardarea == G.play then
            if context.before then
                return { level_up = card.ability.extra.levels }
            end
            if context.after then
                return { level_up = -(card.ability.extra.levels) }
            end
        end
    end,
}