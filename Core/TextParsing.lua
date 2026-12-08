local L = AtlasLoot.L

local TextMap = {
    -- Armor types
    ["#a1#"] = L["Cloth"],
    ["#a2#"] = L["Leather"],
    ["#a3#"] = L["Mail"],
    ["#a4#"] = L["Plate"],
    -- Equipment slots
    ["#s1#"] = L["Head"],
    ["#s2#"] = L["Neck"],
    ["#s3#"] = L["Shoulder"],
    ["#s4#"] = L["Back"],
    ["#s5#"] = L["Chest"],
    ["#s6#"] = L["Shirt"],
    ["#s7#"] = L["Tabard"],
    ["#s8#"] = L["Wrist"],
    ["#s9#"] = L["Hands"],
    ["#s10#"] = L["Waist"],
    ["#s11#"] = L["Legs"],
    ["#s12#"] = L["Feet"],
    ["#s13#"] = L["Ring"],
    ["#s14#"] = L["Trinket"],
    ["#s15#"] = L["Held In Off-hand"],
    ["#s16#"] = L["Relic"],
    -- Weapon Weilding
    ["#h1#"] = L["One-Hand"],
    ["#h2#"] = L["Two-Hand"],
    ["#h3#"] = L["Main Hand"],
    ["#h4#"] = L["Off Hand"],
    -- Weapon type
    ["#w1#"] = L["Axe"],
    ["#w2#"] = L["Bow"],
    ["#w3#"] = L["Crossbow"],
    ["#w4#"] = L["Dagger"],
    ["#w5#"] = L["Gun"],
    ["#w6#"] = L["Mace"],
    ["#w7#"] = L["Polearm"],
    ["#w8#"] = L["Shield"],
    ["#w9#"] = L["Staff"],
    ["#w10#"] = L["Sword"],
    ["#w11#"] = L["Thrown"],
    ["#w12#"] = L["Wand"],
    ["#w13#"] = L["Fist Weapon"],
    ["#w14#"] = L["Fishing Pole"],
    ["#w15#"] = L["Spear"],
    -- Misc. Equipment
    ["#e1#"] = L["Potion"],
    ["#e2#"] = L["Food"],
    ["#e3#"] = L["Drink"],
    ["#e4#"] = L["Bandage"],
    ["#e5#"] = L["Arrow"],
    ["#e6#"] = L["Bullet"],
    ["#e7#"] = L["Mount"],
    ["#e8#"] = L["Ammo Pouch"],
    ["#e9#"] = L["Quiver"],
    ["#e10#"] = L["Bag"],
    ["#e11#"] = L["Enchant"],
    ["#e12#"] = L["Trade Goods"],
    ["#e13#"] = L["Scope"],
    ["#e14#"] = L["Key"],
    ["#e15#"] = L["Pet"],
    ["#e16#"] = L["Idol"],
    ["#e17#"] = L["Totem"],
    ["#e18#"] = L["Libram"],
    ["#e19#"] = L["Darkmoon Faire Card"],
    ["#e20#"] = L["Book"],
    ["#e21#"] = L["Banner"],
    ["#e22#"] = L["Needed to purchase rewards"],
    ["#e23#"] = L["Gem"],
    ["#e24#"] = L["Use to purchase rewards"],
    ["#e25#"] = L["Use to purchase rewards (Horde)"],
    ["#e26#"] = L["Use to purchase rewards (Alliance)"],
    ["#e27#"] = L["Token"],
    ["#e28#"] = L["Crafting Reagent"],
    ["#e31#"] = L["random stats"],
    ["#e32#"] = L["random resistance"],
    ["#e33#"] = L["random colour"],
    ["#e34#"] = L["Toy"],
    -- Classes
    ["#c1#"] = L["Druid"],   -- =q13=#c1#
    ["#c2#"] = L["Hunter"],  -- =q14=#c2#
    ["#c3#"] = L["Mage"],    -- =q10=#c3#
    ["#c4#"] = L["Paladin"], -- =q16=#c4#
    ["#c5#"] = L["Priest"],  -- =q9=#c5#
    ["#c6#"] = L["Rogue"],   -- =q12=#c6#
    ["#c7#"] = L["Shaman"],  -- =q15=#c7#
    ["#c8#"] = L["Warlock"], -- =q11=#c8#
    ["#c9#"] = L["Warrior"], -- =q17=#c9#
    -- Skill
    ["#sk1#"] = L["Apprentice"],
    ["#sk2#"] = L["Journeyman"],
    ["#sk3#"] = L["Expert"],
    ["#sk4#"] = L["Artisan"],
    -- Professions
    ["#p1#"] = L["Alchemy"],
    ["#p2#"] = L["Blacksmithing"],
    ["#p3#"] = L["Cooking"],
    ["#p4#"] = L["Enchanting"],
    ["#p5#"] = L["Engineering"],
    ["#p6#"] = L["First Aid"],
    ["#p7#"] = L["Leatherworking"],
    ["#p8#"] = L["Tailoring"],
    ["#p9#"] = L["Dragonscale"],
    ["#p10#"] = L["Tribal"],
    ["#p11#"] = L["Elemental"],
    ["#p13#"] = L["Lockpicking"],
    ["#p14#"] = L["Gnomish Engineering"],
    ["#p15#"] = L["Goblin Engineering"],
    ["#p16#"] = L["Survival"],
    ["#p17#"] = L["Gardening"],
    ["#p18#"] = L["Jewelcrafting"],
    ["#p19#"] = L["Skinning"],
    -- Reputation
    ["#r1#"] = L["Neutral"],
    ["#r2#"] = L["Friendly"],
    ["#r3#"] = L["Honored"],
    ["#r4#"] = L["Revered"],
    ["#r5#"] = L["Exalted"],
    -- Battleground Factions
    ["#b1#"] = L["Stormpike Guard"],
    ["#b2#"] = L["Frostwolf Clan"],
    ["#b3#"] = L["Silverwing Sentinels"],
    ["#b4#"] = L["Warsong Outriders"],
    ["#b5#"] = L["The League of Arathor"],
    ["#b6#"] = L["The Defilers"],
    -- BRDArena
    ["#brd1#"] = L["Anub'shiah"],
    ["#brd2#"] = L["Eviscerator"],
    ["#brd3#"] = L["Gorosh the Dervish"],
    ["#brd4#"] = L["Grizzle"],
    ["#brd5#"] = L["Hedrum the Creeper"],
    ["#brd6#"] = L["Ok'thor the Breaker"],
    -- Sunken Temple Mini Bosses
    ["#st1#"] = L["Gasher"],
    ["#st2#"] = L["Hukku"],
    ["#st3#"] = L["Loro"],
    ["#st4#"] = L["Mijan"],
    ["#st5#"] = L["Zolo"],
    ["#st6#"] = L["Zul'Lor"],
    -- Misc phrases and mod specific stuff
    ["#m1#"] = L["Classes"],
    ["#m2#"] = L["This Item Begins a Quest"],
    ["#m3#"] = L["Quest Item"],
    ["#m4#"] = L["Quest Reward"],
    ["#m5#"] = L["Shared"],
    ["#m6#"] = L["Horde"], -- =q6=#m
    ["#m7#"] = L["Alliance"], -- =q8=#m
    ["#m8#"] = L["Unique"],
    ["#m9#"] = L["Right Half"],
    ["#m10#"] = L["Left Half"],
    ["#m19#"] = L["Set"],
    ["#m22#"] = L["Schematic: Field Repair Bot 74A"],
    ["#m23#"] = L["Container"],
    ["#m24#"] = L["Blacksmithing Plans"],
    ["#m25#"] = L["Consumable"],
    ["#m31#"] = L["Reagent"],
    ["#m32#"] = L["Binds when picked up"],
    ["#m33#"] = L["Misc"],
    ["#m34#"] = L["Use to purchase rewards"],
    ["#m35#"] = L["Fireworks"],
    ["#m36#"] = L["Used to summon boss"],
    ["#m38#"] = L["Coin"],
    ["#m39#"] = L["Bijou"],
    ["#m40#"] = L["Doll"],
    -- Random names
    ["#x1#"] = L["Lord Cobrahn"],
    ["#x2#"] = L["Lady Anacondra"],
    ["#x3#"] = L["Lord Serpentis"],
    ["#x4#"] = L["Druid of the Fang"],
    ["#x5#"] = L["Lord Pythas"],
    ["#x6#"] = L["Edwin VanCleef"],
    ["#x7#"] = L["Captain Greenskin"],
    ["#x8#"] = L["Defias Strip Miner"],
    ["#x9#"] = L["Overseer/Taskmaster"],
    ["#x10#"] = L["Primal Hakkari Kossack"],
    ["#x11#"] = L["Primal Hakkari Shawl"],
    ["#x12#"] = L["Primal Hakkari Bindings"],
    ["#x13#"] = L["Primal Hakkari Sash"],
    ["#x14#"] = L["Primal Hakkari Stanchion"],
    ["#x15#"] = L["Primal Hakkari Aegis"],
    ["#x16#"] = L["Primal Hakkari Girdle"],
    ["#x17#"] = L["Primal Hakkari Armsplint"],
    ["#x18#"] = L["Primal Hakkari Tabard"],
    ["#x19#"] = L["Qiraji Ornate Hilt"],
    ["#x20#"] = L["Qiraji Martial Drape"],
    ["#x21#"] = L["Qiraji Magisterial Ring"],
    ["#x22#"] = L["Qiraji Ceremonial Ring"],
    ["#x23#"] = L["Qiraji Regal Drape"],
    ["#x24#"] = L["Qiraji Spiked Hilt"],
    ["#x25#"] = L["Qiraji Bindings of Dominance"],
    ["#x26#"] = L["Vek'nilash's Circlet"],
    ["#x27#"] = L["Ouro's Intact Hide"],
    ["#x28#"] = L["Husk of the Old God"],
    ["#x29#"] = L["Qiraji Bindings of Command"],
    ["#x30#"] = L["Vek'lor's Diadem"],
    ["#x31#"] = L["Skin of the Great Sandworm"],
    ["#x32#"] = L["Carapace of the Old God"],
    ["#x33#"] = L["Defender"],
    ["#x34#"] = L["Trash Mobs"],
    ["#x35#"] = L["Champion"],
    ["#x36#"] = L["Centurion"],
    ["#x37#"] = L["Herod"],
    ["#x38#"] = L["Protector"],
    ["#x39#"] = L["Myrmidon"],
    ["#x40#"] = L["Defias Pirate"],
    ["#x41#"] = L["Prisoner/Insurgent/Convict"],
    ["#x42#"] = L["Black Guard Swordsmith"],
    ["#x43#"] = L["Crimson Hammersmith"],
    ["#x44#"] = L["Shadowforge Flame Keeper"],
    ["#x45#"] = L["Anvilrage Marshal"],
    ["#x46#"] = L["Anvilrage Captain"],
    ["#x47#"] = L["Weapon Technician"],
    ["#x48#"] = L["Doomforge Craftsman"],
    ["#x49#"] = L["Doomforge Arcanasmith"],
    ["#x50#"] = L["Hammered Patron"],
    ["#x51#"] = L["Scarshield Warlock"],
    ["#x52#"] = L["Firebrand Pyromancer"],
    ["#x53#"] = L["Firebrand Grunt"],
    ["#x54#"] = L["Firebrand Invoker"],
    ["#x55#"] = L["Firebrand Legionnaire"],
    ["#x56#"] = L["Spirestone Mystic"],
    ["#x57#"] = L["Spirestone Warlord"],
    ["#x58#"] = L["Spire Spider/Spiderling"],
    ["#x59#"] = L["Blackhand Elite"],
    ["#x60#"] = L["Blackhand Assassin"],
    ["#x61#"] = L["Death Talon Wyrmguard"],
    ["#x62#"] = L["Dark Iron Agent"],
    ["#x63#"] = L["Molten Destroyer"],
    ["#x64#"] = L["Scarlet Trainee"],
    ["#x65#"] = L["Scarlet Commander Mograine"],
    ["#x66#"] = L["Guardsman"],
    ["#x67#"] = L["Plagued Hatchling"],
    ["#x68#"] = L["Scholomance Adept"],
    ["#x69#"] = L["Scholomance Dark Summoner"],
    ["#x70#"] = L["Spectral Researcher"],
    ["#x71#"] = L["Twilight Corrupter"],
    ["#x72#"] = L["Thuzadin Shadowcaster"],
    ["#x73#"] = L["Crimson Sorcerer"],
    ["#x74#"] = L["Crimson Battle Mage"],
    ["#x75#"] = L["Spectral Citizen"],
    ["#x76#"] = L["Ghoul Ravener"],
    ["#x77#"] = L["Crimson Inquisitor"],
    ["#x78#"] = L["Atal'ai Witch Doctor"],
    ["#x79#"] = L["Murk Worm"],
    ["#x80#"] = L["Crimson Templar"],
    ["#x81#"] = L["Azure Templar"],
    ["#x82#"] = L["Earthen Templar"],
    ["#x83#"] = L["Hoary Templar"],
    ["#x84#"] = L["The Duke of Zephyrs"],
    ["#x85#"] = L["The Duke of Shards"],
    ["#x86#"] = L["The Duke of Cynders"],
    ["#x87#"] = L["The Duke of Fathoms"],
    ["#x88#"] = L["High Marshal Whirlaxis"],
    ["#x89#"] = L["Baron Kazum"],
    ["#x90#"] = L["Prince Skaldrenox"],
    ["#x91#"] = L["Lord Skwol"],
    ["#x92#"] = L["Baron Charr"],
    ["#x93#"] = L["Avalanchion"],
    ["#x94#"] = L["Princess Tempestria"],
    ["#x95#"] = L["The Windreaver"],
    ["#x96#"] = L["Mr. Smite"],
    -- Misc
    ["#j1#"] = L["Dungeon 1 Set"],
    ["#j2#"] = L["Dungeon 2 Set"],
    ["#j3#"] = L["Summonable"],
    ["#j4#"] = L["Token Hand-Ins"],
    ["#j5#"] = L["Level 60"],
    ["#j6#"] = L["Fire Resistance Gear"],
    ["#j7#"] = L["Arcane Resistance Gear"],
    ["#j8#"] = L["Nature Resistance Gear"],
    ["#j9#"] = L["Frost Resistance Gear"],
    ["#j10#"] = L["Shadow Resistance Gear"],
    ["#j11#"] = L["Master Angler"],
    ["#j12#"] = L["First Prize"],
    ["#j13#"] = L["Rare Fish Rewards"],
    ["#j14#"] = L["Rare Fish"],
    ["#j15#"] = L["Fire"],
    ["#j16#"] = L["Water"],
    ["#j17#"] = L["Earth"],
    ["#j18#"] = L["Air"],
    -- Blacksmithing Crafted Sets
    ["#craftbp1#"] = L["Imperial Plate"],
    ["#craftbp2#"] = L["The Darksoul"],
    ["#craftbp3#"] = L["Steel Plate"],
    ["#craftbm1#"] = L["Bloodsoul Embrace"],
    -- Tailoring Crafted Sets
    ["#craftt1#"] = L["Augerer's Attire"],
    ["#craftt2#"] = L["Shadoweave"],
    ["#craftt3#"] = L["Diviner's Garments"],
    ["#craftt4#"] = L["Pillager's Garb"],
    ["#craftt5#"] = L["Bloodvine Garb"],
    ["#craftt6#"] = L["Mooncloth Regalia"],
    -- Leatherworking Crafted Sets
    ["#craftlwl7#"] = L["Grifter's Armor"],
    ["#craftlwl8#"] = L["Primalist's Trappings"],
    ["#craftlwl1#"] = L["Volcanic Armor"],
    ["#craftlwl2#"] = L["Ironfeather Armor"],
    ["#craftlwl3#"] = L["Stormshroud Armor"],
    ["#craftlwl4#"] = L["Devilsaur Armor"],
    ["#craftlwl5#"] = L["Blood Tiger Harness"],
    ["#craftlwl6#"] = L["Primal Batskin"],
    ["#craftlwm1#"] = L["Green Dragon Mail"],
    ["#craftlwm2#"] = L["Blue Dragon Mail"],
    ["#craftlwm3#"] = L["Black Dragon Mail"],
    ["#craftlwm4#"] = L["Red Dragon Mail"],
    -- Chests, boxes
    ["#cb1#"] = L["Doan's Strongbox"],
    ["#cb7#"] = L["Fengus's Chest"],
    ["#cb9#"] = L["Felvine Shard"],
    ["#cb10#"] = L["Unforged Rune Covered Breastplate"],
    ["#cb13#"] = L["Malor's Strongbox"],
    ["#cb16#"] = L["Gift of Adoration"],
    ["#cb17#"] = L["Box of Chocolates"],
    ["#cb18#"] = L["Treat Bag"],
    ["#cb25#"] = L["Brightly Colored Egg"],
    ["#cb26#"] = L["Small Rocket Recipes"],
    ["#cb27#"] = L["Large Rocket Recipes"],
    ["#cb28#"] = L["Cluster Rocket Recipes"],
    ["#cb29#"] = L["Large Cluster Rocket Recipes"],
    ["#cb30#"] = L["Warpwood Pod"],
    ["#cb31#"] = L["Scarab Coffer"],
    ["#cb32#"] = L["Greater Scarab Coffer"],
    -- Pre60 Sets
    ["#pre60s1#"] = L["Defias Leather"],
    ["#pre60s2#"] = L["Embrace of the Viper"],
    ["#pre60s3#"] = L["Chain of the Scarlet Crusade"],
    ["#pre60s4#"] = L["The Gladiator"],
    ["#pre60s5#"] = L["Ironweave Battlesuit"],
    ["#pre60s6#"] = L["Necropile Raiment"],
    ["#pre60s7#"] = L["Cadaverous Garb"],
    ["#pre60s8#"] = L["Bloodmail Regalia"],
    ["#pre60s9#"] = L["Deathbone Guardian"],
    ["#pre60s10#"] = L["The Postmaster"],
    ["#pre60s11#"] = L["Regalia of Undead Cleansing"],
    ["#pre60s12#"] = L["Undead Slayer's Armor"],
    ["#pre60s13#"] = L["Garb of the Undead Slayer"],
    ["#pre60s14#"] = L["Battlegear of Undead Slaying"],
    ["#pre60s15#"] = L["Shard of the Gods"],
    ["#pre60s16#"] = L["Major Mojo Infusion"],
    ["#pre60s17#"] = L["Overlord's Resolution"],
    ["#pre60s18#"] = L["Prayer of the Primal"],
    ["#pre60s19#"] = L["Zanzil's Concentration"],
    ["#pre60s20#"] = L["Spirit of Eskhandar"],
    ["#pre60s21#"] = L["The Twin Blades of Hakkari"],
    ["#pre60s22#"] = L["Primal Blessing"],
    ["#pre60s23#"] = L["Dal'Rend's Arms"],
    ["#pre60s24#"] = L["Spider's Kiss"],
    -- ZG Sets
    ["#zgs1#"] = L["Haruspex's Garb"],
    ["#zgs2#"] = L["Predator's Armor"],
    ["#zgs3#"] = L["Illusionist's Attire"],
    ["#zgs4#"] = L["Freethinker's Armor"],
    ["#zgs5#"] = L["Confessor's Raiment"],
    ["#zgs6#"] = L["Madcap's Outfit"],
    ["#zgs7#"] = L["Augur's Regalia"],
    ["#zgs8#"] = L["Demoniac's Threads"],
    ["#zgs9#"] = L["Vindicator's Battlegear"],
    -- AQ20 Sets
    ["#aq20s1#"] = L["Symbols of Unending Life"],
    ["#aq20s2#"] = L["Trappings of the Unseen Path"],
    ["#aq20s3#"] = L["Trappings of Vaulted Secrets"],
    ["#aq20s4#"] = L["Battlegear of Eternal Justice"],
    ["#aq20s5#"] = L["Finery of Infinite Wisdom"],
    ["#aq20s6#"] = L["Emblems of Veiled Shadows"],
    ["#aq20s7#"] = L["Gift of the Gathering Storm"],
    ["#aq20s8#"] = L["Implements of Unspoken Names"],
    ["#aq20s9#"] = L["Battlegear of Unyielding Strength"],
    -- AQ40 Sets
    ["#aq40s1#"] = L["Genesis Raiment"],
    ["#aq40s2#"] = L["Striker's Garb"],
    ["#aq40s3#"] = L["Enigma Vestments"],
    ["#aq40s4#"] = L["Avenger's Battlegear"],
    ["#aq40s5#"] = L["Garments of the Oracle"],
    ["#aq40s6#"] = L["Deathdealer's Embrace"],
    ["#aq40s7#"] = L["Stormcaller's Garb"],
    ["#aq40s8#"] = L["Doomcaller's Attire"],
    ["#aq40s9#"] = L["Conqueror's Battlegear"],
    -- T0 Sets
    ["#t0s1#"] = L["Wildheart Raiment"],
    ["#t0s2#"] = L["Beaststalker Armor"],
    ["#t0s3#"] = L["Magister's Regalia"],
    ["#t0s4#"] = L["Lightforge Armor"],
    ["#t0s5#"] = L["Vestments of the Devout"],
    ["#t0s6#"] = L["Shadowcraft Armor"],
    ["#t0s7#"] = L["The Elements"],
    ["#t0s8#"] = L["Dreadmist Raiment"],
    ["#t0s9#"] = L["Battlegear of Valor"],
    -- T0.5 Sets
    ["#t05s1#"] = L["Feralheart Raiment"],
    ["#t05s2#"] = L["Beastmaster Armor"],
    ["#t05s3#"] = L["Sorcerer's Regalia"],
    ["#t05s4#"] = L["Soulforge Armor"],
    ["#t05s5#"] = L["Vestments of the Virtuous"],
    ["#t05s6#"] = L["Darkmantle Armor"],
    ["#t05s7#"] = L["The Five Thunders"],
    ["#t05s8#"] = L["Deathmist Raiment"],
    ["#t05s9#"] = L["Battlegear of Heroism"],
    -- T1 Sets
    ["#t1s1#"] = L["Cenarion Raiment"],
    ["#t1s2#"] = L["Giantstalker Armor"],
    ["#t1s3#"] = L["Arcanist Regalia"],
    ["#t1s4#"] = L["Lawbringer Armor"],
    ["#t1s5#"] = L["Vestments of Prophecy"],
    ["#t1s6#"] = L["Nightslayer Armor"],
    ["#t1s7#"] = L["The Earthfury"],
    ["#t1s8#"] = L["Felheart Raiment"],
    ["#t1s9#"] = L["Battlegear of Might"],
    -- T2 Sets
    ["#t2s1#"] = L["Stormrage Raiment"],
    ["#t2s2#"] = L["Dragonstalker Armor"],
    ["#t2s3#"] = L["Netherwind Regalia"],
    ["#t2s4#"] = L["Judgement Armor"],
    ["#t2s5#"] = L["Vestments of Transcendence"],
    ["#t2s6#"] = L["Bloodfang Armor"],
    ["#t2s7#"] = L["The Ten Storms"],
    ["#t2s8#"] = L["Nemesis Raiment"],
    ["#t2s9#"] = L["Battlegear of Wrath"],
    -- T3 Sets
    ["#t3s1#"] = L["Dreamwalker Raiment"],
    ["#t3s2#"] = L["Cryptstalker Armor"],
    ["#t3s3#"] = L["Frostfire Regalia"],
    ["#t3s4#"] = L["Redemption Armor"],
    ["#t3s5#"] = L["Vestments of Faith"],
    ["#t3s6#"] = L["Bonescythe Armor"],
    ["#t3s7#"] = L["The Earthshatterer"],
    ["#t3s8#"] = L["Plagueheart Raiment"],
    ["#t3s9#"] = L["Dreadnaught's Battlegear"],
    -- Brood of Nozdormu
    ["#pob1#"] = L["Path of the Conqueror"],
    ["#pob2#"] = L["Path of the Invoker"],
    ["#pob3#"] = L["Path of the Protector"],
    -- PvP Epic Horde Sets
    ["#pvpeh1#"] = L["Warlord's Sanctuary"],
    ["#pvpeh2#"] = L["Warlord's Pursuit"],
    ["#pvpeh3#"] = L["Warlord's Regalia"],
    ["#pvpeh4#"] = L["Warlord's Raiment"],
    ["#pvpeh5#"] = L["Warlord's Vestments"],
    ["#pvpeh6#"] = L["Warlord's Earthshaker"],
    ["#pvpeh7#"] = L["Warlord's Threads"],
    ["#pvpeh8#"] = L["Warlord's Battlegear"],
    ["#pvpeh9#"] = L["Warlord's Aegis"],
    -- PvP Epic Alliance Sets
    ["#pvpea1#"] = L["Field Marshal's Sanctuary"],
    ["#pvpea2#"] = L["Field Marshal's Pursuit"],
    ["#pvpea3#"] = L["Field Marshal's Regalia"],
    ["#pvpea4#"] = L["Field Marshal's Aegis"],
    ["#pvpea5#"] = L["Field Marshal's Raiment"],
    ["#pvpea6#"] = L["Field Marshal's Vestments"],
    ["#pvpea7#"] = L["Field Marshal's Threads"],
    ["#pvpea8#"] = L["Field Marshal's Battlegear"],
    ["#pvpea9#"] = L["Field Marshal's Earthshaker"],
    -- PvP Rare Horde Sets
    ["#pvprh1#"] = L["Champion's Refuge"],
    ["#pvprh2#"] = L["Champion's Pursuance"],
    ["#pvprh3#"] = L["Champion's Arcanum"],
    ["#pvprh4#"] = L["Champion's Investiture"],
    ["#pvprh5#"] = L["Champion's Guard"],
    ["#pvprh6#"] = L["Champion's Stormcaller"],
    ["#pvprh7#"] = L["Champion's Dreadgear"],
    ["#pvprh8#"] = L["Champion's Battlearmor"],
    ["#pvprh9#"] = L["Champion's Redoubt"],
    -- PvP Rare Alliance Sets
    ["#pvpra1#"] = L["Lieutenant Commander's Refuge"],
    ["#pvpra2#"] = L["Lieutenant Commander's Pursuance"],
    ["#pvpra3#"] = L["Lieutenant Commander's Arcanum"],
    ["#pvpra4#"] = L["Lieutenant Commander's Redoubt"],
    ["#pvpra5#"] = L["Lieutenant Commander's Investiture"],
    ["#pvpra6#"] = L["Lieutenant Commander's Guard"],
    ["#pvpra7#"] = L["Lieutenant Commander's Dreadgear"],
    ["#pvpra8#"] = L["Lieutenant Commander's Battlearmor"],
    ["#pvpra9#"] = L["Lieutenant Commander's Stormcaller"],
    -- Rogue
    ["#rp1#"] = L["Poisons"],
    ["#rp2#"] = L["Reagent"],
    -- Crafting
    ["#sr#"] = L["Skill:"],
    ["#lr#"] = L["Level:"],
    ["=so1="] = "|cffff7f3f", -- orange skill
    ["=so2="] = "|cffffff00", -- yellow skill
    ["=so3="] = "|cff3fbf3f", -- green skill
    ["=so4="] = "|cff7f7f7f", -- gray skill
    -- Misc PvP Set Text
    ["#pvps1#"] = L["Epic Set"],
    ["#pvps2#"] = L["Rare Set"],
    -- Text colouring
    ["=q0="] = ITEM_QUALITY_COLORS[0].hex, -- poor
    ["=q1="] = ITEM_QUALITY_COLORS[1].hex, -- common
    ["=q2="] = ITEM_QUALITY_COLORS[2].hex, -- uncommon
    ["=q3="] = ITEM_QUALITY_COLORS[3].hex, -- rare
    ["=q4="] = ITEM_QUALITY_COLORS[4].hex, -- epic
    ["=q5="] = ITEM_QUALITY_COLORS[5].hex, -- legendary
    ["=q19="] = ITEM_QUALITY_COLORS[6].hex, -- artifact
    ["=q6="] = RED_FONT_COLOR_CODE, -- red
    ["=q7="] = "|cff03c0f6", -- alliance rank color | "dropped by" colour
    ["=q8="] = "|cff2773ff", -- blue
    ["=q9="] = format("|cff%2x%2x%2x", RAID_CLASS_COLORS.PRIEST.r * 255, RAID_CLASS_COLORS.PRIEST.g * 255, RAID_CLASS_COLORS.PRIEST.b * 255),
    ["=q10="] = format("|cff%2x%2x%2x", RAID_CLASS_COLORS.MAGE.r * 255, RAID_CLASS_COLORS.MAGE.g * 255, RAID_CLASS_COLORS.MAGE.b * 255),
    ["=q11="] = format("|cff%2x%2x%2x", RAID_CLASS_COLORS.WARLOCK.r * 255, RAID_CLASS_COLORS.WARLOCK.g * 255, RAID_CLASS_COLORS.WARLOCK.b * 255),
    ["=q12="] = format("|cff%2x%2x%2x", RAID_CLASS_COLORS.ROGUE.r * 255, RAID_CLASS_COLORS.ROGUE.g * 255, RAID_CLASS_COLORS.ROGUE.b * 255),
    ["=q13="] = format("|cff%2x%2x%2x", RAID_CLASS_COLORS.DRUID.r * 255, RAID_CLASS_COLORS.DRUID.g * 255, RAID_CLASS_COLORS.DRUID.b * 255),
    ["=q14="] = format("|cff%2x%2x%2x", RAID_CLASS_COLORS.HUNTER.r * 255, RAID_CLASS_COLORS.HUNTER.g * 255, RAID_CLASS_COLORS.HUNTER.b * 255),
    ["=q15="] = format("|cff%2x%2x%2x", RAID_CLASS_COLORS.SHAMAN.r * 255, RAID_CLASS_COLORS.SHAMAN.g * 255, RAID_CLASS_COLORS.SHAMAN.b * 255),
    ["=q16="] = format("|cff%2x%2x%2x", RAID_CLASS_COLORS.PALADIN.r * 255, RAID_CLASS_COLORS.PALADIN.g * 255, RAID_CLASS_COLORS.PALADIN.b * 255),
    ["=q17="] = format("|cff%2x%2x%2x", RAID_CLASS_COLORS.WARRIOR.r * 255, RAID_CLASS_COLORS.WARRIOR.g * 255, RAID_CLASS_COLORS.WARRIOR.b * 255),
    ["=q18="] = "|cffFF6060", -- horde rank colour
    ["=ec1="] = "|cffFF8400",
    ["=ds="] = NORMAL_FONT_COLOR_CODE, -- default gold color
    -- Dropped by names
    ["#db1#"] = L["Patchwerk"],
    ["#db2#"] = L["Grobbulus"],
    ["#db3#"] = L["Gluth"],
    ["#db4#"] = L["Thaddius"],
    ["#db5#"] = L["Anub'Rekhan"],
    ["#db6#"] = L["Faerlina"],
    ["#db7#"] = L["Maexxna"],
    ["#db8#"] = L["Noth"],
    ["#db9#"] = L["Heigan"],
    ["#db10#"] = L["Loatheb"],
    ["#db11#"] = L["Razuvious"],
    ["#db12#"] = L["Gothik"],
    ["#db13#"] = L["The Four Horsemen"],
    ["#db14#"] = L["Kel'Thuzad"],
    ["#db15#"] = L["Onyxia"],
    ["#db16#"] = L["Ragnaros"],
    ["#db17#"] = L["Razorgore the Untamed"],
    ["#db18#"] = L["Vaelastrasz the Corrupt"],
    ["#db19#"] = L["Broodlord Lashlayer"],
    ["#db20#"] = L["Firemaw"],
    ["#db21#"] = L["Ebonroc"],
    ["#db22#"] = L["Flamegor"],
    ["#db23#"] = L["Chromaggus"],
    ["#db24#"] = L["Nefarian"],
    ["#db25#"] = L["Lucifron"],
    ["#db26#"] = L["Magmadar"],
    ["#db27#"] = L["Gehennas"],
    ["#db28#"] = L["Garr"],
    ["#db29#"] = L["Baron Geddon"],
    ["#db30#"] = L["Shazzrah"],
    ["#db31#"] = L["Sulfuron Harbinger"],
    ["#db32#"] = L["Golemagg the Incinerator"],
    ["#db33#"] = L["Darkmaster Gandling"],
    ["#db34#"] = L["Baron Rivendare"],
    ["#db35#"] = L["General Drakkisath"],
    ["#db36#"] = L["Ras Frostwhisper"],
    ["#db37#"] = L["Doctor Theolen Krastinov"],
    ["#db38#"] = L["Hearthsinger Forresten"],
    ["#db39#"] = L["Solakar Flamewreath"],
    ["#db40#"] = L["Archivist Galford"],
    ["#db41#"] = L["Maleki the Pallid"],
    ["#db42#"] = L["Jandice Barov"],
    ["#db43#"] = L["Lorekeeper Polkelt"],
    ["#db44#"] = L["Baroness Anastari"],
    ["#db45#"] = L["Cannon Master Willey"],
    ["#db46#"] = L["Instructor Malicia"],
    ["#db47#"] = L["Shadow Hunter Vosh'gajin"],
    ["#db48#"] = L["Rattlegore"],
    ["#db49#"] = L["Gizrul the Slavener"],
    ["#db50#"] = L["Mother Smolderweb"],
    ["#db51#"] = L["The Unforgiven"],
    ["#db52#"] = L["The Ravenian"],
    ["#db53#"] = L["Overlord Wyrmthalak"],
    ["#db54#"] = L["War Master Voone"],
    ["#db55#"] = L["Nerub'enkan"],
    ["#db56#"] = L["Gyth"],
    ["#db57#"] = L["Pyroguard Emberseer"],
    ["#db58#"] = L["Highlord Omokk"],
    ["#db59#"] = L["Warchief Rend Blackhand"],
    ["#db60#"] = L["Ramstein the Gorger"],
    ["#db61#"] = L["Kirtonos the Herald"],
    ["#db62#"] = L["The Beast"],
    ["#db63#"] = L["Lord Alexei Barov"],
    ["#db64#"] = L["Timmy the Cruel"],
    ["#db65#"] = L["Balnazzar"],
    -- Zones abbreviations
    ["#z1#"] = L["MC"],
    ["#z2#"] = L["Scholo"],
    ["#z3#"] = L["Strat"],
    ["#z4#"] = L["LBRS"],
    ["#z5#"] = L["UBRS"],
    -- Currency
    ["#darkmoon#"] = "Interface\\Icons\\INV_Misc_Ticket_Darkmoon_01",
    ["#ccombat#"] = "Interface\\Icons\\INV_Jewelry_Talisman_06",
    ["#ctactical#"] = "Interface\\Icons\\INV_Jewelry_Amulet_02",
    ["#clogistics#"] = "Interface\\Icons\\INV_Jewelry_Necklace_16",
    ["#cremulos#"] = "Interface\\Icons\\INV_Jewelry_Necklace_14",
    ["#ccenarius#"] = "Interface\\Icons\\INV_Jewelry_Necklace_12",
    ["#zandalar#"] = "Interface\\Icons\\INV_Misc_Coin_08",
    -- Challenges
    ["#lvl1#"] = L["Level One Lunatic Challenge"],

    ["#rnk#"] = L["Rank"]
}

local gsub = string.gsub
local SortedTextMap = {}
for k, v in pairs(TextMap) do
    tinsert(SortedTextMap, { key = k, value = v })
end
table.sort(SortedTextMap, function(a, b) return strlen(a.value) > strlen(b.value) end)

do
    local mem = {}
    function AtlasLoot.DecompressText(text)
        if not text then return nil end
        if mem[text] then return mem[text] end
        local input = text
        for k, v in ipairs(SortedTextMap) do
            text = gsub(text, v.key, v.value)
        end
        mem[input] = text
        return text
    end
end

do
    local mem = {}
    function AtlasLoot.CompressText(text)
        if not text then return nil end
        if mem[text] then return mem[text] end
        local result = text
        for k, v in ipairs(SortedTextMap) do
            local _v = gsub(v.value, "([%(%)%-%+%*%%%?%.%$%^])", "%%%1")
            result = gsub(result, _v, v.key)
        end
        mem[text] = result
        return result
    end
end

do
    local Gear = {
        [L["One-Handed Axes"]] = L["Axe"],
        [L["Two-Handed Axes"]] = L["Axe"],
        [L["Bows"]] = L["Bow"],
        [L["Guns"]] = L["Gun"],
        [L["One-Handed Maces"]] = L["Mace"],
        [L["Two-Handed Maces"]] = L["Mace"],
        [L["Polearms"]] = L["Polearm"],
        [L["One-Handed Swords"]] = L["Sword"],
        [L["Two-Handed Swords"]] = L["Sword"],
        [L["Staves"]] = L["Staff"],
        [L["Fist Weapons"]] = L["Fist Weapon"],
        [L["Daggers"]] = L["Dagger"],
        [L["Thrown"]] = L["Thrown"],
        [L["Crossbows"]] = L["Crossbow"],
        [L["Wands"]] = L["Wand"],
        [L["Cloth"]] = L["Cloth"],
        [L["Leather"]] = L["Leather"],
        [L["Mail"]] = L["Mail"],
        [L["Plate"]] = L["Plate"],
        [L["Shields"]] = L["Shield"],
        [L["Librams"]] = L["Libram"],
        [L["Idols"]] = L["Idol"],
        [L["Totems"]] = L["Totem"],
    }
    local mem = {}
    function AtlasLoot.GetItemSubtext(itemID)
        if not itemID then return "" end
        if mem[itemID] then return mem[itemID] end
        local itemName, itemLink, itemQuality, itemLevel, itemType, itemSubType, itemCount, itemEquipLoc, itemTexture = GetItemInfo(itemID)
        if not itemName then return "" end
        local text = ""
        if itemEquipLoc ~= "" and _G[itemEquipLoc] and itemEquipLoc ~= "INVTYPE_BAG" and itemEquipLoc ~= "INVTYPE_RANGED" then
            if Gear[itemSubType] and itemEquipLoc ~= "INVTYPE_CLOAK" and itemEquipLoc ~= "INVTYPE_BODY" then
                text = _G[itemEquipLoc]..", "..Gear[itemSubType]
            else
                text = _G[itemEquipLoc]
            end
            mem[itemID] = text
            return text
        end
        if Gear[itemSubType] then
            text = Gear[itemSubType]
        elseif itemSubType then
            text = itemSubType
        end
        mem[itemID] = text
        return text
    end
end
