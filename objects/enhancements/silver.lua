-- Silver - +1$ per card held in hand
SMODS.Enhancement({
    key = "silver",
    atlas = 'Enhancers',
    pos = {x = 6, y = 1},
    foolspara_metal = true,
    config = {extra = {hand_money = 1}},
    loc_vars = function(self, info_queue, card)
        return {
            vars = { card and card.ability.extra.hand_money or self.config.extra.hand_money }
        }
    end,
    calculate = function(self, card, context, effect)
        if context.cardarea == G.play and context.main_scoring then
            local money_return = 0
            for i, held_card in pairs(G.hand.cards) do
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 0.3,
                        func = function()
                            held_card:juice_up()
                            play_sound('chips1', 0.8+ (0.9 + 0.2*math.random())*0.2, 1)
                            card:juice_up(0.6, 0.1)
                            G.ROOM.jiggle = G.ROOM.jiggle + 0.7    
                            return true
                        end
                    }))
                end
                money_return = money_return + card.ability.extra.hand_money
                if i ~= #G.hand.cards then card_eval_status_text(card, 'extra', nil, nil, nil, {message = localize{type='variable',key='a_money',vars={dollars_return}}, colour = G.C.RED, delay = 0, money_mod = true}) end
            end
            return {
                dollars = money_return
            }
    end
})