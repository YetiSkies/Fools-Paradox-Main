-- Increases blind requirement while making the score tick up with an animation
-- mod_mult increases the mult of the blind (so mod_mult = 1 makes a blind go from x2 to x3)
-- mod_add increases the blind requirement directly. This occurs after mod_add
-- "Ticking up" animate code copied + modified from Bunco
--[[
Hooks `end_round()` from Balatro's `functions/state_events.lua`.
--]]
local FOOLSPARA_HOOKS_end_round = end_round
end_round = function()
	-- This is utilized by The Golem.
	G.GAME.FOOLSPARA_excess_score_for_this_ante = (G.GAME.FOOLSPARA_excess_score_for_this_ante or 0) + (math.max(G.GAME.chips - G.GAME.blind.chips, 0) or 0)
	
	-- This is utilized by Hole in One, Home Run Deck and Smash and Grab.
	if (G.GAME.current_round.hands_played == 1) then
		G.GAME.current_round.FOOLSPARA_blinds_defeated_in_one_hand = (G.GAME.current_round.FOOLSPARA_blinds_defeated_in_one_hand or 0) + 1
		G.E_MANAGER:add_event(Event({
			trigger = 'immediate',
			func = function()
				SMODS.calculate_context({
					FOOLSPARA_blind_was_defeated_in_one_hand = true,
				})
				return true
			end
		}))
	else
		G.E_MANAGER:add_event(Event({
			trigger = 'immediate',
			func = function()
				SMODS.calculate_context({
					FOOLSPARA_blind_was_not_defeated_in_one_hand = true,
				})
				return true
			end
		}))
	end
	
	if G.GAME.blind:get_type() == 'Boss' then
		--[[
		This is utilized by The Mask and Chromatic Cloak, which immediately turn into a random Blind upon
		selection. This bit of code ensures that they're still revealed in the collection screen upon
		defeat.
		--]]
		if G.GAME.FOOLSPARA_blinds_to_reveal then
			for _, blind_name in pairs(G.GAME.FOOLSPARA_blinds_to_reveal) do
				G.P_BLINDS[blind_name].discovered = true
			end
		end
		G.GAME.FOOLSPARA_blinds_to_reveal = {}
	end
	
	FOOLSPARA_HOOKS_end_round()
end




function FOOLSPARA.get_current_blind_mult()
	if G.GAME.blind.in_blind then
		local original_chips = G.GAME.blind.foolspara_original_chips > 0 and G.GAME.blind.foolspara_original_chips
			or G.GAME.blind.chips
		return (G.GAME.blind.chips - G.GAME.blind.foolspara_added_chips) / (original_chips / G.GAME.blind.foolspara_original_mult)
	else
		return G.GAME.blind.mult
	end
end
function FOOLSPARA.ease_blind_requirement(mod_mult, mod_add, skip_animation)
	if not G.GAME.blind.in_blind then
		return
	end

	local original_chips = G.GAME.blind.foolspara_original_chips > 0 and G.GAME.blind.foolspara_original_chips or G.GAME.blind.chips
	if mod_mult == nil then
		mod_mult = 0
	end
	if mod_add == nil then
		mod_add = 0
	end

	local original_mult = G.GAME.blind.foolspara_original_mult
	local previously_added = G.GAME.blind.foolspara_added_chips -- Only accounts chips added via mod_add
	local current_mult = FOOLSPARA.get_current_blind_mult() -- Takes into account previous ease_blind_requirement calls
	local desired_chip_amount = (original_chips / original_mult) * (current_mult + mod_mult)
		+ mod_add
		+ previously_added
	if desired_chip_amount > original_chips and (#SMODS.find_card("j_aij_fall_of_count_chaligny") > 0) then
		local card = SMODS.find_card("j_aij_fall_of_count_chaligny")[1]
		card:juice_up()
		play_sound("tarot2", 0.76, 0.4)
		return
	end

	local chip_mod -- Calculate how much the chips count changes each "tick", set to iterate over ~120 ticks
	if type(G.GAME.blind.chips) ~= "table" then
		chip_mod = math.ceil(math.abs(desired_chip_amount - G.GAME.blind.chips) / 120)
	else
		chip_mod = ((desired_chip_amount - G.GAME.blind.chips):abs() / 120):ceil()
	end
	local step = 0

	local chips_text_integer = G.GAME.blind.chips -- Used to track animation
	if not skip_animation then
		G.BLIND_SIZE_DISPLAY_QUEUE = G.BLIND_SIZE_DISPLAY_QUEUE or {}

		if chips_text_integer < desired_chip_amount then
			while chips_text_integer < desired_chip_amount do
				table.insert(G.BLIND_SIZE_DISPLAY_QUEUE, chips_text_integer)
				chips_text_integer = chips_text_integer + G.SETTINGS.GAMESPEED * chip_mod
			end
		else
			while chips_text_integer < desired_chip_amount do
				table.insert(G.BLIND_SIZE_DISPLAY_QUEUE, chips_text_integer)
				chips_text_integer = chips_text_integer - G.SETTINGS.GAMESPEED * chip_mod
			end
		end

		G.E_MANAGER:add_event(Event({
			trigger = "after",
			blocking = true,
			func = function()
				if #G.BLIND_SIZE_DISPLAY_QUEUE > 0 then
					table.remove(G.BLIND_SIZE_DISPLAY_QUEUE, 1)
					if step % 5 == 0 then
						play_sound("chips1", 0.8 + (step * 0.005))
					end
					step = step + 1
				else
					G.GAME.blind:wiggle()
					return true
				end
			end,
		}))
	end

	G.GAME.blind.chips = desired_chip_amount -- Immediately set in case this function is called successively
	G.GAME.blind.foolspara_added_chips = G.GAME.blind.foolspara_added_chips + mod_add
end

-- Redisplays the blind info on the blind select screen
-- Used to update dynamic score requirements
function FOOLSPARA.foolspara_refresh_boss_blind()
	if G.GAME.blind.boss then
		return
	end

	if G.blind_select_opts then
		local par = G.blind_select_opts.boss.parent
		if par and par.config.object then
			G.blind_select_opts.boss:remove()
			G.blind_select_opts.boss = UIBox({
				T = { par.T.x, 0, 0, 0 },
				definition = {
					n = G.UIT.ROOT,
					config = { align = "cm", colour = G.C.CLEAR },
					nodes = {
						UIBox_dyn_container(
							{ create_UIBox_blind_choice("Boss") },
							false,
							get_blind_main_colour("Boss"),
							mix_colours(G.C.BLACK, get_blind_main_colour("Boss"), 0.8)
						),
					},
				},
				config = {
					align = "bmi",
					offset = {
						x = 0,
						y = G.blind_select_opts.boss.alignment.offset.y,
					},
					major = par,
					xy_bond = "Weak",
				},
			})
			par.config.object = G.blind_select_opts.boss
			par.config.object:recalculate()
			G.blind_select_opts.boss.parent = par
			-- G.blind_select_opts.boss.alignment.offset.y = -0.2
		end
	end

	if G.SHOP_SIGN and next(SMODS.find_mod("unBlindShopGUI")) then
		G.SHOP_SIGN:remove()
		G.SHOP_SIGN = UIBox({
			definition = {
				n = G.UIT.ROOT,
				config = { colour = G.C.CLEAR, align = "bm" },
				nodes = {
					G.UIDEF.UnBlind_current_blinds(),
				},
			},
			config = {
				align = "cm",
				offset = { x = 0, y = 0 },
				major = G.HUD:get_UIE_by_ID("row_blind"),
				bond = "Weak",
			},
		})
	end
end

-- Automatically saves G.GAME.blind.foolspara_original_chips when blind is loaded
local foolspara_blind_set_blind_ref = Blind.set_blind
function Blind:set_blind(blind, reset, silent)
	if blind and not reset then
		self.foolspara_original_chips = get_blind_amount(G.GAME.round_resets.ante)
			* blind.mult
			* G.GAME.starting_params.ante_scaling
		self.foolspara_original_mult = blind.mult
		self.foolspara_added_chips = 0
	end
	local ret = foolspara_blind_set_blind_ref(self, blind, reset, silent)
	return ret
end

-- Handle original chips when game is saved and reloaded
local foolspara_blind_save_ref = Blind.save
function Blind:save()
	local blindTable = foolspara_blind_save_ref(self)
	blindTable.foolspara_original_chips = self.foolspara_original_chips
	blindTable.foolspara_original_mult = self.foolspara_original_mult
	blindTable.foolspara_added_chips = self.foolspara_added_chips
	return blindTable
end
local foolspara_blind_load_ref = Blind.load
function Blind:load(blindTable)
	local ret = foolspara_blind_load_ref(self, blindTable)
	self.foolspara_original_chips = blindTable.foolspara_original_chips
	self.foolspara_original_mult = blindTable.foolspara_original_mult
	self.foolspara_added_chips = blindTable.foolspara_added_chips
	ease_background_colour_blind(G.STATE, self.name or "Small Blind") -- For The Journey blind
	return ret
end