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
    mult = 10,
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
    mult = 8,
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
function getRandomFinalWildBlindReqs(blind_amt)
	if next(SMODS.find_card("j_aij_fall_of_count_chaligny")) then
		return { number_format(blind_amt) }
	else
		local blind_amts = {}
		local finalwild_mult = (G.P_BLINDS["bl_foolspara_finalwild"] or { mult = 3 }).mult

		local base_amt = blind_amt / finalwild_mult

		for m = 3.05, 10, 0.14 do
			table.insert(blind_amts, number_format(base_amt * m))
		end

		-- if blind_amt < 1e99 then
		--     table.insert(blind_amts, number_format(9.9e99))
		-- end
		table.insert(blind_amts, number_format(1 / 0)) -- gives naneinf

		return blind_amts
	end
end
--Wily Wild - Randomly Large Blind, Large Payout - Tested and Working
SMODS.Blind({
    key = 'finalwild',
    atlas = 'foolspara_showdown',
    pos = { y = 27 },
    boss = { showdown = true },
    boss_colour = HEX('53cdcd'),
    mult = 3,
    dollars = 12,
    order = 28,
    set_blind = function(self)
		if not next(SMODS.find_card("j_aij_fall_of_count_chaligny")) then
			local add_mult = pseudorandom("finalwild", 3, 10) + math.floor(100 * pseudorandom("finalwild")) / 100 -- Randomises an integer part (0-2) and a decimal part (0.00 to 0.99) before adding both together
			add_mult = add_mult + 0.01 -- Do this so people dont think Wily Wild is bugged
            FOOLSPARA.ease_blind_requirement(add_mult, 0, true)
		end
	end,

	disable = function()
		G.GAME.blind.chips = G.GAME.blind.foolspara_original_chips
		G.GAME.blind.chip_text = number_format(G.GAME.blind.chips)
	end,

	defeat = function(self)
		local temp = G.GAME.blind and G.GAME.blind.disabled
		if temp then
			return
		end
	end,
})
-- Heralding Horn
SMODS.Blind {
	key = "finaltrumpet",
	atlas = 'foolspara_showdown',
	pos = {y = 22},
	hidden = true,
	dollars = 8,
	mult = 2,
	boss = {showdown = true},
	boss_colour = HEX("b9b16b"),
	set_blind = function(self, blind, context)
		if not G.GAME.blind.disabled then
			card_eval_status_text(blind, 'extra', nil, nil, nil, {
				message = localize('k_foolspara_sfx_magic'),
				colour = G.GAME.blind.config.blind.boss_colour
			})
			
			G.GAME.FOOLSPARA_blinds_to_reveal = G.GAME.FOOLSPARA_blinds_to_reveal or {}
			G.GAME.FOOLSPARA_blinds_to_reveal[#G.GAME.FOOLSPARA_blinds_to_reveal + 1] = G.GAME.blind.config.blind.key
			G.GAME.blind:set_blind(G.P_BLINDS[get_new_boss()])
		end
	end,
}
