
-- Deal - Small Blind
SMODS.Blind({
    key = 'deal',
    atlas = 'foolspara_showdown',
    pos = { y = 0 },
    boss_colour = HEX('8095F7'),
    mult = 1.2,
    dollars = 4,
    order = 31,
    small = { min = 1 }
})
-- Play - Small Blind
SMODS.Blind({
    key = 'play',
    atlas = 'foolspara_showdown',
    pos = { y = 2 },
    boss_colour = HEX('46d500'),
    mult = 1.3,
    dollars = 4,
    order = 32,
    small = { min = 1 }
})
-- Bluff - Small Blind
SMODS.Blind({
    key = 'bluff',
    atlas = 'foolspara_showdown',
    pos = { y = 1 },
    boss_colour = HEX('8f6d7b'),
    mult = 1.4,
    dollars = 3,
    order = 33,
    small = { min = 1 }
})
-- Slam - Small Blind
SMODS.Blind({
    key = 'slam',
    atlas = 'foolspara_showdown',
    pos = { y = 3 },
    boss_colour = HEX('ff4660'),
    mult = 1.5,
    dollars = 5,
    order = 34,
    small = { min = 2 }
})-- Bust - Small Blind
SMODS.Blind({
    key = 'bust',
    atlas = 'foolspara_showdown',
    pos = { y = 4 },
    boss_colour = HEX('a82414'),
    mult = 1.1,
    dollars = 0,
    order = 35,
    small = { min = 1 }
})
-- Bridge - Big Blind - slightly higher mult than usual
SMODS.Blind({
    key = 'bridge',
    atlas = 'foolspara_showdown',
    pos = { y = 5 },
    boss_colour = HEX('46b5ff'),
    mult = 1.55,
    dollars = 4,
    order = 36,
    big = { min = 1 }
})
-- Hold'um - Big Blind - slightly higher mult than usual
SMODS.Blind({
    key = 'hold_em',
    atlas = 'foolspara_showdown',
    pos = { y = 7 },
    boss_colour = HEX('79305a'),
    mult = 1.65,
    dollars = 4,
    order = 37,
    big = { min = 1 }
})
-- Rummy - Big Blind - Higher Mult and Money than usual
SMODS.Blind({
    key = 'rummy',
    atlas = 'foolspara_showdown',
    pos = { y = 6 },
    boss_colour = HEX('a163de'),
    mult = 1.8,
    dollars = 5,
    order = 38,
    big = { min = 1 }
})
-- Blackjack - Big Blind - Mini-boss Blind
SMODS.Blind({
    key = 'blackjack',
    atlas = 'foolspara_showdown',
    pos = { y = 8 },
    boss_colour = HEX('310139'),
    mult = 2.1,
    dollars = 6,
    order = 39,
    big = { min = 2 }
})
-- Euchre - Big Blind - Mini-boss Blind
SMODS.Blind({
    key = 'euchre',
    atlas = 'foolspara_showdown',
    pos = { y = 9 },
    boss_colour = HEX('8a59a5'),
    mult = 2.25,
    dollars = 7,
    order = 40,
    big = { min = 3 }
})
-- Spades - Big Blind - Mini-boss Blind
SMODS.Blind({
    key = 'bspades',
    atlas = 'foolspara_showdown',
    pos = { y = 11 },
    boss_colour = HEX('433b8f'),
    mult = 2,
    dollars = 6,
    order = 41,
    big = { min = 2 }
})
-- Hearts - Big Blind - Mini-boss Blind
SMODS.Blind({
    key = 'bhearts',
    atlas = 'foolspara_showdown',
    pos = { y = 13 },
    boss_colour = HEX('ff4660'),
    mult = 2,
    dollars = 6,
    order = 42,
    big = { min = 2 }
})
-- Tiles - Big Blind - Mini-boss Blind
SMODS.Blind({
    key = 'tiles',
    atlas = 'foolspara_showdown',
    pos = { y = 12 },
    boss_colour = HEX('e18f00'),
    mult = 2,
    dollars = 6,
    order = 43,
    big = { min = 2 }
})
-- Clubs - Big Blind - Mini-boss Blind
SMODS.Blind({
    key = 'bclubs',
    atlas = 'foolspara_showdown',
    pos = { y = 14 },
    boss_colour = HEX('197f77'),
    mult = 2,
    dollars = 6,
    order = 44,
    big = { min = 2 }
})
-- Wild - Big Blind - Mini-boss Blind
SMODS.Blind({
    key = 'wild',
    atlas = 'foolspara_showdown',
    pos = { y = 10 },
    boss_colour = HEX('fff5f5'),
    mult = 2,
    dollars = 6,
    order = 45,
    big = { min = 2 }
})



local blind_get_type = Blind.get_type
function Blind:get_type()
    if self.small then
        return 'Small'
    elseif self.big then
        return 'Big'
    else
        return blind_get_type(self)
    end
end