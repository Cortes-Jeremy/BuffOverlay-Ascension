local BuffOverlay = LibStub("AceAddon-3.0"):GetAddon("BuffOverlay")
local L = BuffOverlay.L

--[[------------------------------------------------

 If you are editing this file, you should be aware
 that everything can now be done from the in-game
 interface, including adding custom buffs.

 Use the /buffoverlay or /bo command.

------------------------------------------------]]
-- Lower prio = shown above other buffs
BuffOverlay.defaultSpells = {
    -- Death Knight
    [1148707] = { class = "DEATHKNIGHT", prio = 50 }, --Anti-Magic Shell
    [47484]   = { class = "DEATHKNIGHT", prio = 50 }, --Huddle (Ghoul)
    [1148792] = { class = "DEATHKNIGHT", prio = 50 }, --Icebound Fortitude
    [1150461] = { class = "DEATHKNIGHT", prio = 50 }, --Anti-Magic Zone

    -- Druid
    [1122812] = { class = "DRUID", prio = 50 }, --Barkskin
    [1122842] = { class = "DRUID", prio = 50 }, --Frenzied Regeneration
    [1161336] = { class = "DRUID", prio = 50 }, --Survival Instincts
    [1105215] = { class = "DRUID", prio = 70 }, --Prowl
    -- Ascension
    [1576573] = { class = "DRUID", prio = 50 }, --Carnage Incarnate
    [2110100] = { class = "DRUID", prio = 50 }, --Ironfur

    -- Hunter
    --[34471] = {class = "HUNTER"}, --The Beast Within
    [1119263] = { class = "HUNTER", prio = 10 }, --Deterrence
    [1101742] = { class = "HUNTER", prio = 50 }, --Cower (Pet)
    [1126064] = { class = "HUNTER", prio = 50 }, --Shell Shield (Pet)
    [1153476] = { class = "HUNTER", prio = 50 }, --Intervene (Pet)
    [1153480] = { class = "HUNTER", prio = 50 }, --Roar of Sacrifice (Pet)
    -- Ascension
    [1143165] = { class = "HUNTER", prio = 50 }, --Defense of the Turtle

    -- Mage
    [1145438] = { class = "MAGE", prio = 10 }, --Ice Block
    [1141425] = { class = "MAGE", prio = 20 }, --Hypothermia
    [1100066] = { class = "MAGE", prio = 50 }, --Invisibility
        [1132612] = { parent = 1100066 },
    [1100543] = { class = "MAGE", prio = 50 }, --Fire Ward
        [1108457] = { parent = 1100543 },
        [1108458] = { parent = 1100543 },
        [1110223] = { parent = 1100543 },
        [1110225] = { parent = 1100543 },
    [1106143] = { class = "MAGE", prio = 50 }, --Frost Ward
        [1108461] = { parent = 1106143 },
        [1108462] = { parent = 1106143 },
        [1110177] = { parent = 1106143 },
        [1128609] = { parent = 1106143 },
    -- Ascension
    [1191234] = { class = "MAGE", prio = 50 }, --Brilliance Aura
    [1192171] = { class = "MAGE", prio = 50 }, -- Arcane Ward
        [1192172] = { parent = 1192171, },
        [1192173] = { parent = 1192171, },
        [1192174] = { parent = 1192171, },
        [1192175] = { parent = 1192171, },
        [1192176] = { parent = 1192171, },
        [1192177] = { parent = 1192171, },
    [1436401] = { class = "MAGE", prio = 50 }, -- Alter Time
    [2110052] = { class = "MAGE", prio = 50 }, -- Mass Invisibility

    -- Paladin
    [1100642] = { class = "PALADIN", prio = 10 }, --Divine Shield
    [1101022] = { class = "PALADIN", prio = 10 }, --Blessing of Protection
        [1105599] = { parent = 1101022 },
        [1110278] = { parent = 1101022 },
    [1119753] = { class = "PALADIN", prio = 10 }, --Divine Intervention
    [1125771] = { class = "PALADIN", prio = 20 }, --Forbearance
    [1100498] = { class = "PALADIN", prio = 50 }, --Divine Protection
    [1131821] = { class = "PALADIN", prio = 50 }, --Aura Mastery
    [1131852] = { class = "PALADIN", prio = 50 }, --Ardent Defender
    [1164205] = { class = "PALADIN", prio = 50 }, --Divine Sacrifice
    -- Ascension
    [1590658] = { class = "PALADIN", prio = 50 }, --Light of the Guardian
    [991021]  = { class = "PALADIN", prio = 50 }, --Divine Steed

    -- Priest
    [1147788] = { class = "PRIEST", prio = 10 }, --Guardian Spirit
    [1127827] = { class = "PRIEST", prio = 10 }, --Spirit of Redemption
    [1147585] = { class = "PRIEST", prio = 50 }, --Dispersion
    [1133206] = { class = "PRIEST", prio = 50 }, --Pain Suppression
    -- Ascension
    [1180523] = { class = "PRIEST", prio = 50 }, --Power word: Barrier
    [1110060] = { class = "PRIEST", prio = 70 }, --Power Infusion

    -- Rogue
    [1131224] = { class = "ROGUE", prio = 10 }, --Cloak of Shadows
    [1145182] = { class = "ROGUE", prio = 50 }, --Cheating Death
    [1105277] = { class = "ROGUE", prio = 50 }, --Evasion
        [1126669] = { parent = 1105277 },
    [1114278] = { class = "ROGUE", prio = 50 }, --Ghostly Strike
    [1101784] = { class = "ROGUE", prio = 70 }, --Stealth
    -- Ascension
    [1436378] = { class = "ROGUE", prio = 50 }, --Combat Readiness
    [2304501] = { class = "ROGUE", prio = 70 }, --Smoke Bomb
    [2315425] = { class = "ROGUE", prio = 50 }, --Recuperate

    -- Shaman
    [1130823] = { class = "SHAMAN", prio = 50 }, --Shamanistic Rage
    [1108178] = { class = "SHAMAN", prio = 50 }, --Grounding Totem
    -- Ascension
    [1182042] = { class = "SHAMAN", prio = 50 }, --Totemic Bond
    [1182050] = { class = "SHAMAN", prio = 50 }, --Astral Plane

    -- Warlock
    [1106229] = { class = "WARLOCK", prio = 50 }, --Shadow Ward
        [1111739] = { parent = 1106229 },
        [1111740] = { parent = 1106229 },
        [1128610] = { parent = 1106229 },
    [1107812] = { class = "WARLOCK", prio = 50 }, --Voidwalker Sac
        [1119438] = { parent = 1107812 },
        [1119440] = { parent = 1107812 },
        [1119441] = { parent = 1107812 },
        [1119442] = { parent = 1107812 },
        [1119443] = { parent = 1107812 },
    -- Ascension
    [1159672] = { class = "WARLOCK", prio = 50 }, --Metamorphosis
    [2304512] = { class = "WARLOCK", prio = 50 }, -- Unending Resolve

    -- Warrior
    [1146924] = { class = "WARRIOR", prio = 10 }, --Bladestorm
    [1102565] = { class = "WARRIOR", prio = 50 }, --Shield Block
    [1103411] = { class = "WARRIOR", prio = 50 }, --Intervene
    [1112975] = { class = "WARRIOR", prio = 50 }, --Last Stand
        [1112976] = { parent = 1112975 },
    [1120230] = { class = "WARRIOR", prio = 50 }, --Retaliation
    [1100871] = { class = "WARRIOR", prio = 50 }, --Shield Wall
    [1123920] = { class = "WARRIOR", prio = 50 }, --Spell Reflection
    -- Ascension
    [1186380] = { class = "WARRIOR", prio = 50 }, --Avatar
        [1436380] = { parent = 1186380 },
    [1574754] = { class = "WARRIOR", prio = 50 }, --Bulwark

    -- Racials
    [1158984] = { class = "MISC", prio = 70 }, --Shadowmeld

    -- PVP
    [23333] = { class = "MISC", prio = 50 }, -- Horde Flag
    [23335] = { class = "MISC", prio = 50 }, -- Alliance Flag

    -- Misc
    [L["Eating/Drinking"]] = { class = "MISC", prio = 90 },      --Food umbrella
        [L["Food & Drink"]] = { parent = L["Eating/Drinking"] }, --Food & Drink
        [L["Food"]] = { parent = L["Eating/Drinking"] },         --Food
        [L["Drink"]] = { parent = L["Eating/Drinking"] },        --Drink
        [L["Refreshment"]] = { parent = L["Eating/Drinking"] },  --Refreshment
    [30456] = { class = "MISC", prio = 10 },                     --Nigh-Invulnerability

}
