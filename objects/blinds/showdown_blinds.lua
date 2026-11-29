--Clever Club - 2-9 Are Debuffed - Tested and Working
SMODS.Blind({
    key = 'finalclub',
    atlas = 'foolspara_showdown',
    pos = { y = 17 },
    boss = { showdown = true },
    boss_colour = HEX('97a955'),
    mult = 3,
    dollars = 10,
    order = 26,
    calculate = function(self, blind, context)
        if context.debuff_card and (context.debuff_card:get_id() == 2 or context.debuff_card:get_id() == 3 or context.debuff_card:get_id() == 4 or context.debuff_card:get_id() == 5 or context.debuff_card:get_id() == 6 or context.debuff_card:get_id() == 7 or context.debuff_card:get_id() == 8 or context.debuff_card:get_id() == 9) then return { debuff = true } end
    end
})

--Wicked Wand - Played Hand must contain a 3 of a kind - Tested and Working
SMODS.Blind({
    key = 'finalwand',
    atlas = 'foolspara_showdown',
    pos = { y = 18 },
    boss = { showdown = true },
    boss_colour = HEX('ff8134'),
    mult = 3,
    dollars = 10,
    order = 27,
    debuff_hand = function(self, cards, hand, handname, check)
        if next(hand["Three of a Kind"]) then
            return false
        end
        G.GAME.blind.triggered = true
        return true
    end,
})

--Shining Star - Large Blind, Large Payout - Tested and Working
SMODS.Blind({
    key = 'finalstar',
    atlas = 'foolspara_showdown',
    pos = { y = 19 },
    boss = { showdown = true },
    boss_colour = HEX('53cdcd'),
    mult = 8,
    dollars = 16,
    order = 28,
})

--Sapphire Spade - Large Blind, 1 in 2 scored cards are destroyed -- working
SMODS.Blind({
    key = 'finalspade',
    atlas = 'foolspara_showdown',
    pos = { y = 20 },
    boss = { showdown = true },
    boss_colour = HEX('4286ff'),
    mult = 3.2,
    dollars = 10,
    order = 29,
    calculate = function(self, blind, context)
        if
            context.destroy_card
            and (context.cardarea == G.play or context.cardarea == "unscored")
            and not G.GAME.blind.disabled
            and pseudorandom("sapphirespade") < 0.5
        then
            return { remove = true }
        end
    end,
})

-- Brilliant Diamond - Jokers Rare and Aboved are Debuffed -- working
SMODS.Blind({
    key = 'finaldiamond',
    atlas = 'foolspara_showdown',
    pos = { y = 21 },
    boss = { showdown = true },
    boss_colour = HEX('a95879'),
    mult = 3,
    dollars = 10,
    order = 30,
    recalc_debuff = function(self, card, from_blind)
        if (card.area == G.jokers) and not G.GAME.blind.disabled and not ((card.config.center.rarity == 1) or (card.config.center.rarity == 2)) then
            return true
        end
        return false
    end,
    in_pool = function(self)
        if not G.jokers then return false end
        for i, j in pairs(G.jokers.cards) do
            if not ((j.config.center.rarity == 1) or (j.config.center.rarity == 2)) then
                return true
            end
        end
        return false
    end
})
-- Emerald Eagle - All Standard 
SMODS.Blind({
    key = 'finaleagle',
    atlas = 'foolspara_showdown',
    pos = { y = 23 },
    boss = { showdown = true },
    boss_colour = HEX('620072'),
    mult = 3,
    dollars = 10,
    order = 46,
    calculate = function(self, blind, context)
        if context.debuff_card and (context.debuff_card:is_suit("Diamonds", true) or context.debuff_card:is_suit("Hearts", true) or context.debuff_card:is_suit("Clubs", true) or context.debuff_card:is_suit("Spades", true) ) then return { debuff = true } end
    end
})
-- Midnight Moon - All Dark are debuffed
SMODS.Blind({
    key = 'finalmoon',
    atlas = 'foolspara_showdown',
    pos = { y = 24 },
    boss = { showdown = true },
    boss_colour = HEX('620072'),
    mult = 3,
    dollars = 10,
    order = 47,
    calculate = function(self, blind, context)
        if context.debuff_card and (context.debuff_card:is_suit("Clubs", true) or context.debuff_card:is_suit("Spades", true) or context.debuff_card:is_suit("foolspara_Shields", true) or context.debuff_card:is_suit("foolspara_Acorns", true)) then return { debuff = true } end
    end
})
-- Shining Pearl - All Light suits are debuffed
SMODS.Blind({
    key = 'finalpearl',
    atlas = 'foolspara_showdown',
    pos = { y = 25 },
    boss = { showdown = true },
    boss_colour = HEX('620072'),
    mult = 3,
    dollars = 10,
    order = 48,
    calculate = function(self, blind, context)
          if context.debuff_card and (context.debuff_card:is_suit("Diamonds", true) or context.debuff_card:is_suit("Hearts", true) or context.debuff_card:is_suit("foolspara_Roses", true) or context.debuff_card:is_suit("foolspara_Bells", true)) then return { debuff = true } end
    end
})

--Hoarding Halberd -- Large Blind, convert all discards to hands
SMODS.Blind	{
    key = 'finalhalberd',
    boss = {showdown = true},
    boss_colour = HEX('746fa8'),
    atlas = "foolspara_showdown",
    pos = { y = 26},
    dollars = 10,
    mult = 5,
    order = 49,
    set_blind = function(self, reset, silent)
        if not reset then
            self.discards_sub = G.GAME.current_round.discards_left
            self.hands_sub = -G.GAME.current_round.discards_left
            ease_hands_played(-self.hands_sub)
            ease_discard(-self.discards_sub)
        end
    end,
    defeat = function(self)
        ease_hands_played(self.hands_sub)
        ease_discard(self.discards_sub)
    end,
    disable = function(self)
        if not G.GAME.blind.disabled then
            ease_hands_played(self.hands_sub)
            ease_discard(self.discards_sub)
        end
    end,
    discovered = true,
}
