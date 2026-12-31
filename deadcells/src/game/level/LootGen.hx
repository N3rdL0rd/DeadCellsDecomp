// This file has been completely decompiled.
package level;

import level.ItemGen;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.LevelTypes.MerchantData;
import level.LevelTypes.Mob;
import level.LevelTypes.SpotFlags;
import level.MerchantType;
import level.Platform;
import level.Room;
import level.RoomLoot;
import level.ZDoorType;
import libs.Rand;
import libs.RandList;
import libs.StdUtils.ArrayStd;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.misc.Lib;
import steam.Api;
import tool.DecisionHelper.__ClosureCtx_18028;
import tool.DecisionHelper.__ClosureCtx_18033;
import tool.DecisionHelper.__ClosureCtx_18048;
import tool.DecisionHelper.__ClosureCtx_18053;
import tool.DecisionHelper.__ClosureCtx_18056;
import tool.DecisionHelper.__ClosureCtx_18058;
import tool.DecisionHelper.__ClosureCtx_18103;
import tool.DecisionHelper.__ClosureCtx_18106;

class LootGen {
    public static var LAST_LOG: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }> = [];
    public static var trueFoodKinds: Array<FoodKind> = [FoodKind.Carnivorous, FoodKind.Vegetarian, FoodKind.Monstrous, FoodKind.Frugivore, FoodKind.Castlevanious, FoodKind.Baguette, FoodKind.HalfLife, FoodKind.Cheese];

    public var user: User;
    public var maps: Array<LevelMap>;
    public var rooms: Array<Room>;
    public var platforms: Array<Platform>;
    public var lInfos: Rows.LevelRow2;
    public var baseSeed: Int;
    public var rseed: Rand;
    public var tierDistrib: tool.TierDistribution;
    public var hero: en.Hero;
    public var itemGen: ItemGen;
    public var hasExplorationBonusIncentive: Bool;
    public var brutalityPool: tool.ItemPool;
    public var finessePool: tool.ItemPool;
    public var survivalPool: tool.ItemPool;
    public var activePool: tool.ItemPool;
    public var activeGroups: Array<Int>;
    public var weaponPool: tool.ItemPool;
    public var weaponGroups: Array<Int>;
    public var talismanPool: tool.ItemPool;
    public var allGems: RandList;
    public var allCells: Array<{ var n: Null<Int>; var source: String; }>;
    public var regLoots: Array<{ var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; }>;
    public var occupiedCells: haxe.ds.ObjectMap<Dynamic,haxe.ds.IntMap<Dynamic>>;
    public var occupiedRooms: haxe.ds.ObjectMap<Dynamic,Int>;
    public var hiddenBlockSpots: Array<{ var pf: Platform; var pt: tool.CPoint; }>;
    public var lootLevel: Int;
    public var mobTier: Int;
    public var shops: Array<{ var m: MerchantData; var r: Room; }>;
    public var mobs: Array<{ var m: Mob; var r: Room; }>;
    public var armory: Bool;
    public var lFlags: Int;
    public var isBank: Bool;
    public var isBankTransition: Bool;
    public var legendItems: RandList;

    public function new(user: User, maps: Array<LevelMap>, seed: Int, tierDistrib: tool.TierDistribution, hero: en.Hero, _hasExplorationBonusIncentive: Bool = false, forceNoGenerate: Bool = false) {
        this.isBankTransition = false;
        this.isBank = false;
        this.armory = false;
        this.hiddenBlockSpots = ([] : Array<{ var pf: Platform; var pt: tool.CPoint; }>);
        this.occupiedRooms = new haxe.ds.ObjectMap<Dynamic,Int>();
        this.occupiedCells = new haxe.ds.ObjectMap<Dynamic,haxe.ds.IntMap<Dynamic>>();
        this.tierDistrib = tierDistrib;
        this.maps = maps;
        this.user = user;
        this.hero = hero;
        this.hasExplorationBonusIncentive = _hasExplorationBonusIncentive;
        this.baseSeed = seed;
        this.lInfos = (cast maps[0].infos);
        this.mobTier = maps[0].mobDmgTier;
        this.lootLevel = maps[0].lootLevel;
        level.LootGen.LAST_LOG = ([] : Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>);
        this.rooms = ([] : Array<Room>);
        this.platforms = ([] : Array<Platform>);
        for (map in maps) {
            for (pf in map.platforms) {
                this.platforms.push(pf);
            }
            for (r in map.rooms) {
                this.rooms.push(r);
            }
            this.occupiedCells.set(map, new haxe.ds.IntMap<Dynamic>());
        }
        var owner = this.lInfos;
        if (owner.id == "Bank") {
            this.prepareLootGenForBank();
        } else {
            this.isBank = false;
        }
        this.isBankTransition = this.lInfos.id == "T_Bank";
        this.armory = (this.lInfos.id == "PrisonStart" && user.itemMeta.hasUnlockedItem("ArmoryUnlock") && (pr.Game.ME == null || pr.Game.ME.data.cgData == null || !((pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null) : CustomGameData).itemIsLocked("ArmoryUnlock"))) || this.lInfos.id == "TrainingDojo";
        this.itemGen = new ItemGen(this.baseSeed, this.lInfos.group == 4);
        this.shops = ([] : Array<{ var m: MerchantData; var r: Room; }>);
        this.allCells = cast ([] : Array<{ var n: Int; var source: String; }>);
        this.regLoots = ([] : Array<{ var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; }>);
        this.rseed = new Rand(this.baseSeed);
        if (!forceNoGenerate) {
            this.generate();
        }
    }

    public static function getLargeHealingKind(): String {
        if (Main.ME == null) {
            return "LargeVeggie";
        }
        var kind: FoodKind = Main.ME.options.get_foodKindEnum() == FoodKind.Random ? level.LootGen.trueFoodKinds[Std.random(level.LootGen.trueFoodKinds.length)] : Main.ME.options.get_foodKindEnum();
        switch (kind) {
            case Random:
                throw "Random is not a true kind of food.";
            case Carnivorous:
                return "LargeMeat";
            case Vegetarian:
                return "LargeVeggie";
            case Monstrous:
                return "LargeMonster";
            case Frugivore:
                return "LargeFruit";
            case Castlevanious:
                return "LargeCastlevania";
            case Baguette:
                return "LargeBaguette";
            case HalfLife:
                return "LargeHalfLife";
            case Cheese:
                return "LargeCheese";
        }
        return null;
    }

    public static function isDualWeapon(item: Rows.ItemRow2): Bool {
        var tags: Array<{ var tag: String; }> = untyped item.tags;
        var i = 0;
        while (i < tags.length) {
            var tag: { var tag: String; } = tags[i++];
            if (tag.tag == "DualWeaponBase" || tag.tag == "DualWeaponOffhand") {
                return true;
            }
        }
        return false;
    }

    public static function getSmallHealingKind(): String {
        if (Main.ME == null) {
            return "SmallVeggie";
        }
        var kind: FoodKind = Main.ME.options.get_foodKindEnum() == FoodKind.Random ? level.LootGen.trueFoodKinds[Std.random(level.LootGen.trueFoodKinds.length)] : Main.ME.options.get_foodKindEnum();
        switch (kind) {
            case Random:
                throw "Random is not a true kind of food.";
            case Carnivorous:
                return "SmallMeat";
            case Vegetarian:
                return "SmallVeggie";
            case Monstrous:
                return "SmallMonster";
            case Frugivore:
                return "SmallFruit";
            case Castlevanious:
                return "SmallCastlevania";
            case Baguette:
                return "SmallBaguette";
            case HalfLife:
                return "SmallHalfLife";
            case Cheese:
                return "SmallCheese";
        }
        return null;
    }

    public function getLevelInfos(): Rows.LevelRow2 {
        return this.lInfos;
    }

    public function isUnique(i: tool.InventItem): Bool {
        for (l in this.regLoots) {
            if (l.i.isSame(i)) {
                return false;
            }
        }
        if (this.hero != null) {
            for (ii in this.hero.inventory.items) {
                if (ii.isSame(i)) {
                    return false;
                }
            }
        }
        return true;
    }

    public function dropInScore(e: Rows.ItemRow2): Bool {
        if (this.lInfos.group != 4) {
            return false;
        }
        var tags: Array<{ var tag: String; }> = e.tags;
        var i: Int = 0;
        while (i < tags.length) {
            var t: { var tag: String; } = tags[i++];
            if (t.tag == "DontDropInDailies") {
                return false;
            }
        }
        if (tool.DLC.itemIsPressHidden(e.id)) {
            return false;
        }
        return true;
    }

    public function prepareLootGenForBank(): Void {
        if (this.user.game.data.bankReplacedLevel != null) {
            this.lInfos = Data.level.byId.get(this.user.game.data.bankReplacedLevel);
            this.isBank = true;
        }
    }

    public function initItemPool(cond: ((Rows.ItemRow2) -> Bool), checkCustom: Bool = true): tool.ItemPool {
        var filter: ((Rows.ItemRow2) -> Bool) = (e) -> {
            if (!e.droppable) {
                return false;
            }
            if (checkCustom && pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                var cgData: CustomGameData = (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null);
                if (cgData.itemIsLocked(e.id)) {
                    return false;
                }
            }
            if (this.user != null && !this.user.itemMeta.hasUnlockedItem(e.id) && !this.dropInScore(e)) {
                return false;
            }
            return cond(e);
        };
        var items: Array<Rows.ItemRow2> = ([] : Array<Rows.ItemRow2>);
        for (item in (cast (cast (Data.item.all)) : Array<Rows.ItemRow2>)) {
            if (filter(item)) {
                items.push(item);
            }
        }
        return new tool.ItemPool((cast items), this.rseed);
    }

    public function initPools(): Void {
        var tier = "Brutality";
        this.brutalityPool = this.initItemPool(item -> item.tier1 == tier || item.tier2 == tier);
        var tier1 = "Tactic";
        this.finessePool = this.initItemPool(item -> item.tier1 == tier1 || item.tier2 == tier1);
        var tier2 = "Survival";
        this.survivalPool = this.initItemPool(item -> item.tier1 == tier2 || item.tier2 == tier2);
        this.activeGroups = [0, 1, 3];
        var activeGroups = this.activeGroups;
        this.activePool = this.initItemPool(item -> activeGroups.indexOf(item.group) > -1);
        this.weaponGroups = [4, 5, 6];
        var weaponGroups = this.weaponGroups;
        this.weaponPool = this.initItemPool(item -> weaponGroups.indexOf(item.group) > -1);
        this.talismanPool = this.initItemPool((e) -> e.group == 7, false);
    }

    public function canPlaceHiddenWallBlock(pf: Platform, dir: Int): Bool {
        var hasColl: Bool;
        if (dir == -1) {
            var pfLMap: LevelMap = pf.lMap;
            var n: Int = pf.left - 1;
            var pfWalkY: Int = pf.walkY;
            hasColl = (pfLMap.hasColl(n, pfWalkY));
            hasColl = !hasColl;
        } else {
            var pfLMap2: LevelMap = pf.lMap;
            var n2: Int = pf.left + pf.wid - 1 + 1;
            var pfWalkY2: Int = pf.walkY;
            hasColl = (pfLMap2.hasColl(n2, pfWalkY2));
            hasColl = !hasColl;
        }
        if (hasColl) {
            return false;
        }
        var map: LevelMap = pf.lMap;
        var cx: Int = dir == -1 ? pf.left : pf.left + pf.wid - 1;
        if (!map.checkCollRect(cx + dir, pf.walkY - 1, 1, 2, true)) {
            return false;
        }
        if (map.getRoomAt(cx, pf.walkY) != null && !this.isTrapRoom(map, cx, pf.walkY)) {
            var hasSpot: ((Int, Int) -> Bool) = (__a0, __a1) -> {
                var high: Int;
                var n3: Int = cx + __a1 * map.wid;
                var fastSpots = map.fastSpots;
                if (n3 >= fastSpots.length) {
                    return false;
                }
                var fastSpot: SpotFlags = map.fastSpots[n3];
                if (fastSpot != null) {
                    if (__a0 > 31) {
                        high = fastSpot.high;
                    } else {
                        high = fastSpot.low;
                    }
                } else {
                    return false;
                }
                return high & 1 << __a0 != 0;
            };
            if (!hasSpot(17, pf.walkY) && !hasSpot(22, pf.collY) && !hasSpot(25, pf.walkY)) {
                return !hasSpot(27, pf.walkY);
            }
            return false;
        }
        return false;
    }

    public function initHiddenBlocks(): Void {
        for (pf in this.platforms) {
            var pfLMap: LevelMap;
            pfLMap = pf.lMap;
            var n: Int;
            n = (pf.left : Int) - 1;
            var pfWalkY: Int;
            pfWalkY = pf.walkY;
            var flag: Bool;
            if (!(pfLMap.hasColl(n, pfWalkY))) {
                var pfLMap2: LevelMap;
                pfLMap2 = pf.lMap;
                var n2: Int;
                n2 = pf.left + pf.wid - 1 + 1;
                var pfWalkY2: Int;
                pfWalkY2 = pf.walkY;
                var flag2: Bool;
                if (n2 >= 0 && n2 < pfLMap2.wid && pfWalkY2 >= 0 && pfWalkY2 < pfLMap2.hei) {
                    flag2 = pfLMap2.collisions[n2 + pfWalkY2 * pfLMap2.wid] & 1 != 0;
                } else {
                    flag2 = true;
                }
                flag = !flag2;
            } else {
                flag = false;
            }
            if (flag || !pf.hasRoomType("Combat") && !pf.hasRoomType("Corridor")) {
                continue;
            }
            var pfLMap6: LevelMap;
            pfLMap6 = pf.lMap;
            var wid: Int;
            wid = pfLMap6.wid;
            var n3: Int;
            n3 = pf.left + (pf.walkY : Int) * pfLMap6.wid;
            var flag3: Bool;
            if (n3 >= pfLMap6.fastSpots.length) {
                flag3 = false;
            } else {
                var fastSpot: SpotFlags;
                fastSpot = pfLMap6.fastSpots[n3];
                var spotK: Int = 5;
                if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag3 = true; } else { flag3 = false; }
            }
            var flag4: Bool;
            if (!flag3) {
                var pfLMap3: LevelMap;
                pfLMap3 = pf.lMap;
                var n4: Int;
                n4 = (pf.left : Int) - 2 + (pf.walkY : Int) * pfLMap3.wid;
                if (n4 >= pfLMap3.fastSpots.length) {
                    flag4 = false;
                } else {
                    var fastSpot2: SpotFlags;
                    fastSpot2 = pfLMap3.fastSpots[n4];
                    var spotK2: Int = 5;
                    if (fastSpot2 != null && (spotK2 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK2 != 0) { flag4 = true; } else { flag4 = false; }
                }
            } else {
                flag4 = true;
            }
            var flag5: Bool;
            if (!flag4) {
                var pfLMap7: LevelMap;
                pfLMap7 = pf.lMap;
                var n5: Int;
                n5 = pf.left + pf.wid - 1 + (pf.walkY : Int) * pfLMap7.wid;
                if (n5 >= pfLMap7.fastSpots.length) {
                    flag5 = false;
                } else {
                    var fastSpot3: SpotFlags;
                    fastSpot3 = pfLMap7.fastSpots[n5];
                    var spotK3: Int = 5;
                    if (fastSpot3 != null && (spotK3 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << spotK3 != 0) { flag5 = true; } else { flag5 = false; }
                }
            } else {
                flag5 = true;
            }
            var flag6: Bool;
            if (!flag5) {
                var pfLMap8: LevelMap;
                pfLMap8 = pf.lMap;
                var n6: Int;
                n6 = pf.left + pf.wid - 1 + 2 + (pf.walkY : Int) * pfLMap8.wid;
                if (n6 >= pfLMap8.fastSpots.length) {
                    flag6 = false;
                } else {
                    var fastSpot4: SpotFlags;
                    fastSpot4 = pfLMap8.fastSpots[n6];
                    var spotK4: Int = 5;
                    if (fastSpot4 != null && (spotK4 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << spotK4 != 0) { flag6 = true; } else { flag6 = false; }
                }
            } else {
                flag6 = true;
            }
            if (flag6) {
                continue;
            }
            if (this.canPlaceHiddenWallBlock(pf, -1)) {
                this.hiddenBlockSpots.push({ pf: pf, pt: new tool.CPoint((pf.left : Int) - 1, pf.walkY) });
            }
            if (this.canPlaceHiddenWallBlock(pf, 1)) {
                this.hiddenBlockSpots.push({ pf: pf, pt: new tool.CPoint(pf.left + pf.wid - 1 + 1, pf.walkY) });
            }
            var cx: { function hasNext(): Bool; function next(): Int; };
            cx = new IntIterator(pf.left, pf.left + pf.wid - 1 + 1);
            while (cx.hasNext()) {
                var cx1: Int;
                cx1 = cx.next();
                var flag7: Bool;
                if (pf.lMap.checkCollRect(cx1 - 1, pf.collY, 3, 2, true)) {
                    var rseed: Rand;
                    rseed = this.rseed;
                    var seed: Float;
                    seed = (rseed.seed * 16807.0) % 2147483647.0;
                    rseed.seed = seed;
                    flag7 = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < 0.33;
                } else {
                    flag7 = false;
                }
                if (flag7) {
                    var ceilY: Int;
                    ceilY = pf.lMap.getCeilY(cx1, pf.walkY, null, null);
                    if ((pf.collY : Int) - ceilY >= 4 && (pf.collY : Int) - ceilY <= 6) {
                        var pfLMap9: LevelMap;
                        pfLMap9 = pf.lMap;
                        var n7: Int;
                        n7 = cx1 + (pf.walkY : Int) * pfLMap9.wid;
                        var flag8: Bool;
                        if (n7 >= pfLMap9.fastSpots.length) {
                            flag8 = false;
                        } else {
                            var fastSpot5: SpotFlags;
                            fastSpot5 = pfLMap9.fastSpots[n7];
                            var spotK5: Int = 25;
                            if (fastSpot5 != null && (spotK5 > 31 ? fastSpot5.high : fastSpot5.low) & 1 << spotK5 != 0) { flag8 = true; } else { flag8 = false; }
                        }
                        var flag9: Bool;
                        if (!flag8) {
                            var pfLMap4: LevelMap;
                            pfLMap4 = pf.lMap;
                            var n8: Int;
                            n8 = cx1 + (pf.walkY : Int) * pfLMap4.wid;
                            if (n8 >= pfLMap4.fastSpots.length) {
                                flag9 = false;
                            } else {
                                var fastSpot6: SpotFlags;
                                fastSpot6 = pfLMap4.fastSpots[n8];
                                var spotK6: Int = 17;
                                if (fastSpot6 != null && (spotK6 > 31 ? fastSpot6.high : fastSpot6.low) & 1 << spotK6 != 0) { flag9 = true; } else { flag9 = false; }
                            }
                        } else {
                            flag9 = true;
                        }
                        var flag10: Bool;
                        if (!flag9) {
                            var pfLMap10: LevelMap;
                            pfLMap10 = pf.lMap;
                            var n9: Int;
                            n9 = cx1 + (pf.walkY : Int) * pfLMap10.wid;
                            if (n9 >= pfLMap10.fastSpots.length) {
                                flag10 = false;
                            } else {
                                var fastSpot7: SpotFlags;
                                fastSpot7 = pfLMap10.fastSpots[n9];
                                var spotK7: Int = 27;
                                if (fastSpot7 != null && (spotK7 > 31 ? fastSpot7.high : fastSpot7.low) & 1 << spotK7 != 0) { flag10 = true; } else { flag10 = false; }
                            }
                        } else {
                            flag10 = true;
                        }
                        if (flag10) {
                            continue;
                        }
                        var pfLMap11: LevelMap;
                        pfLMap11 = pf.lMap;
                        var n10: Int;
                        n10 = ceilY - 1;
                        var flag11: Bool;
                        if ((cx1 >= 0 && cx1 < pfLMap11.wid && ceilY - 1 >= 0 && ceilY - 1 < pfLMap11.hei) && (pfLMap11.collisions[cx1 + n10 * pfLMap11.wid] & 8 != 0)) {
                            if (pfLMap11.hasColl(cx1, n10 + 1)) {
                                flag11 = ({ var probeY: Int = n10 - 1; cx1 >= 0 && cx1 < pfLMap11.wid && probeY >= 0 && probeY < pfLMap11.hei && pfLMap11.collisions[cx1 + probeY * pfLMap11.wid] & 512 != 0; });
                            } else {
                                flag11 = true;
                            }
                        } else {
                            flag11 = false;
                        }
                        var flag12: Bool;
                        if (!flag11) {
                            var pfLMap5: LevelMap;
                            pfLMap5 = pf.lMap;
                            var n11: Int;
                            n11 = cx1 - 1;
                            var n12: Int;
                            n12 = ceilY - 1;
                            if ((n11 >= 0 && n11 < pfLMap5.wid && ceilY - 1 >= 0 && ceilY - 1 < pfLMap5.hei) && (pfLMap5.collisions[n11 + n12 * pfLMap5.wid] & 8 != 0)) {
                                if (pfLMap5.hasColl(n11, n12 + 1)) {
                                    flag12 = ({ var probeY: Int = n12 - 1; n11 >= 0 && n11 < pfLMap5.wid && probeY >= 0 && probeY < pfLMap5.hei && pfLMap5.collisions[n11 + probeY * pfLMap5.wid] & 512 != 0; });
                                } else {
                                    flag12 = true;
                                }
                            } else {
                                flag12 = false;
                            }
                        } else {
                            flag12 = true;
                        }
                        var flag13: Bool;
                        if (!flag12) {
                            var pfLMap12: LevelMap;
                            pfLMap12 = pf.lMap;
                            var n13: Int;
                            n13 = cx1 + 1;
                            var n14: Int;
                            n14 = ceilY - 1;
                            if ((n13 >= 0 && n13 < pfLMap12.wid && ceilY - 1 >= 0 && ceilY - 1 < pfLMap12.hei) && (pfLMap12.collisions[n13 + n14 * pfLMap12.wid] & 8 != 0)) {
                                if (pfLMap12.hasColl(n13, n14 + 1)) {
                                    flag13 = ({ var probeY: Int = n14 - 1; n13 >= 0 && n13 < pfLMap12.wid && probeY >= 0 && probeY < pfLMap12.hei && pfLMap12.collisions[n13 + probeY * pfLMap12.wid] & 512 != 0; });
                                } else {
                                    flag13 = true;
                                }
                            } else {
                                flag13 = false;
                            }
                        } else {
                            flag13 = true;
                        }
                        if (flag13) {
                            continue;
                        }
                        var pfLMap13: LevelMap;
                        pfLMap13 = pf.lMap;
                        var pfWalkY3: Int;
                        pfWalkY3 = pf.walkY;
                        var lMap: LevelMap;
                        var n15: Int;
                        var walkY: Int;
                        var flag14: Bool;
                        if ((cx1 >= 0 && cx1 < pfLMap13.wid && pfWalkY3 >= 0 && pfWalkY3 < pfLMap13.hei) && (pfLMap13.collisions[cx1 + pfWalkY3 * pfLMap13.wid] & 16 != 0)) {
                            flag14 = true;
                        } else {
                            lMap = pf.lMap;
                            n15 = cx1 - 1;
                            walkY = pf.walkY;
                            flag14 = n15 >= 0 && n15 < lMap.wid && walkY >= 0 && walkY < lMap.hei && lMap.collisions[n15 + walkY * lMap.wid] & 16 != 0;
                        }
                        var flag15: Bool;
                        if (!flag14) {
                            var pfLMap14: LevelMap;
                            pfLMap14 = pf.lMap;
                            var n16: Int;
                            n16 = cx1 + 1;
                            var pfWalkY4: Int;
                            pfWalkY4 = pf.walkY;
                            flag15 = n16 >= 0 && n16 < pfLMap14.wid && pfWalkY4 >= 0 && pfWalkY4 < pfLMap14.hei && pfLMap14.collisions[n16 + pfWalkY4 * pfLMap14.wid] & 16 != 0;
                        } else {
                            flag15 = true;
                        }
                        if (flag15) {
                            continue;
                        }
                        this.hiddenBlockSpots.push({ pf: pf, pt: new tool.CPoint(cx1, pf.collY) });
                    }
                }
            }
        }
    }

    public function initDoubleUps(): Array<tool.InventItem> {
        var BT: String = (pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll ? "TwitchBTUp" : "BTUp");
        var BS: String = (pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll ? "TwitchBSUp" : "BSUp");
        var TS: String = (pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll ? "TwitchTSUp" : "TSUp");
        var goodUps: Array<String> = [BT, BS, TS];
        var badUps: Array<String> = ([] : Array<String>);
        if (this.hero != null) {
            var hero2: en.Hero = this.hero;
            var brutalityTier2: Int = hero2.brutalityTier;
            var survivalTier2: Int = hero2.survivalTier;
            var tacticTier2: Int = hero2.tacticTier;
            var survivalTier: Int = (tacticTier2 < survivalTier2 ? survivalTier2 : tacticTier2);
            var brutalityTier: Int = (survivalTier < brutalityTier2 ? brutalityTier2 : survivalTier);
            if (brutalityTier == this.hero.brutalityTier) {
                badUps.push(TS);
            }
            var hero3: en.Hero = this.hero;
            var brutalityTier3: Int = hero3.brutalityTier;
            var survivalTier3: Int = hero3.survivalTier;
            var tacticTier3: Int = hero3.tacticTier;
            var survivalTier5: Int = (tacticTier3 < survivalTier3 ? survivalTier3 : tacticTier3);
            var brutalityTier5: Int = (survivalTier5 < brutalityTier3 ? brutalityTier3 : survivalTier5);
            if (brutalityTier5 == this.hero.tacticTier) {
                badUps.push(BS);
            }
            var hero4: en.Hero = this.hero;
            var brutalityTier4: Int = hero4.brutalityTier;
            var survivalTier4: Int = hero4.survivalTier;
            var tacticTier4: Int = hero4.tacticTier;
            var survivalTier6: Int = (tacticTier4 < survivalTier4 ? survivalTier4 : tacticTier4);
            var brutalityTier6: Int = (survivalTier6 < brutalityTier4 ? brutalityTier4 : survivalTier6);
            if (brutalityTier6 == this.hero.survivalTier) {
                badUps.push(BT);
            }
            for (s in badUps) {
                goodUps.remove(s);
            }
        }
        var goodChance: Int = 10;
        var badChance: Int = 100;
        var add: Int = 40;
        var mul: Int = 3;
        var ups: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
        var i: Int = 0;
        var lInfosDoubleUps: Int = this.lInfos.doubleUps;
        while (i < lInfosDoubleUps) {
            i++;
            var scroll: String;
            if (goodUps.length == 0) {
                scroll = this.rseed.arrayPick((cast badUps : Array<Dynamic>));
            } else {
                if (badUps.length == 0) {
                    scroll = this.rseed.arrayPick((cast goodUps : Array<Dynamic>));
                } else {
                    var rseed: Rand;
                    rseed = this.rseed;
                    var seed: Float;
                    seed = (rseed.seed * 16807.0) % 2147483647.0;
                    rseed.seed = seed;
                    var pickGood: Bool;
                    pickGood = ((Std.int(seed) & 1073741823) : Int) % ((goodChance + badChance) : Int) < goodChance;
                    if (pickGood) {
                        scroll = this.rseed.arrayPick((cast goodUps : Array<Dynamic>));
                        badChance *= mul;
                    } else {
                        scroll = this.rseed.arrayPick((cast badUps : Array<Dynamic>));
                        goodChance += add;
                    }
                }
            }
            ups.push(tool.InventItem.fromItem(scroll, null));
        }
        return ups;
    }

    public function initUps(): Array<tool.InventItem> {
        var tripleUpsCnt: Int;
        var flag: Bool;
        var flag2: Bool;
        var ups: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
        if (this.isBank) {
            var n: Int = this.lInfos.tripleUps - 1;
            tripleUpsCnt = (n < 0 ? 0 : (n > 99999 ? 99999 : n));
        } else {
            tripleUpsCnt = this.lInfos.tripleUps;
        }
        for (i in 0...tripleUpsCnt) {
            ups.push(tool.InventItem.fromItem((pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll ? "TwitchAnyUp" : (this.lInfos.group == 4 ? "AllUp" : "AnyUp")), null));
        }
        if ((cast this.lInfos : Data.Level).bonusTripleScrollAfterBC != null && this.user != null && this.user.br_numActivated() >= (cast this.lInfos : Data.Level).bonusTripleScrollAfterBC.difficultyLevel) {
            ups.push(tool.InventItem.fromItem((pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll ? "TwitchAnyUp" : (this.lInfos.group == 4 ? "AllUp" : "AnyUp")), null));
        }
        var concat: Array<tool.InventItem> = cast ups.concat(this.initDoubleUps());
        ups = concat;
        var n2: Null<Int> = 13;
        var lootFlag: Null<Int> = null;
        var gameplayFlag: Null<Int> = null;
        var metaFlag: Null<Int> = null;
        var visualFlag: Null<Int> = null;
        var lInfosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.lInfos.flagsProps;
        if (n2 != null) {
            flag = lInfosFlagsProps.genFlags & 1 << cast(n2, Int) != 0;
        } else {
            if (lootFlag != null) {
                flag = lInfosFlagsProps.lootFlags & 1 << cast(lootFlag, Int) != 0;
            } else {
                if (gameplayFlag != null) {
                    flag = lInfosFlagsProps.gameplayFlags & 1 << cast(gameplayFlag, Int) != 0;
                } else {
                    if (metaFlag != null) {
                        flag = lInfosFlagsProps.metaFlags & 1 << cast(metaFlag, Int) != 0;
                    } else {
                        flag = visualFlag == null || lInfosFlagsProps.visualFlags & 1 << cast(visualFlag, Int) != 0;
                    }
                }
            }
        }
        if (flag) {
            return concat;
        }
        var n3: Int = this.lInfos.quarterUpsBC3 + this.lInfos.quarterUpsBC4;
        if (pr.Game.ME != null) {
            var me: pr.Game = pr.Game.ME;
            flag2 = me.bonusQuarterScrollLevels != null && cast((cast me.bonusQuarterScrollLevels : haxe.Constraints.IMap<Dynamic, Null<Bool>>).get(this.lInfos.id), Bool);
        } else {
            flag2 = false;
        }
        if (flag2) {
            n3++;
        }
        for (i in 0...n3) {
            ups.push(tool.InventItem.fromItem("QuarterUp", null));
        }
        return ups;
    }

    public function generateEliteLoot(elites: Array<{ var m: Mob; var r: Room; }>): Void {
        this.rseed = new Rand(this.baseSeed + 1);
        if (elites.length == 0) {
            return;
        }
        var item: tool.InventItem;
        for (elite in elites) {
            var mLoots: Array<LootType>;
            mLoots = cast elite.m.loots;
            var length: Int;
            length = mLoots.length;
            var hasLoot: Bool;
            hasLoot = mLoots.length > 0;
            var flag: Bool;
            if (this.lInfos.group != 4) {
                var n: Null<Int>;
                n = 3;
                var lInfosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                lInfosFlagsProps = this.lInfos.flagsProps;
                var flag2: Bool;
                if (null != null) {
                    flag2 = lInfosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (n != null) {
                        flag2 = lInfosFlagsProps.lootFlags & 1 << cast(n, Int) != 0;
                    } else {
                        if (null != null) {
                            flag2 = lInfosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                flag2 = lInfosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                            } else {
                                flag2 = null == null || lInfosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                            }
                        }
                    }
                }
                flag = !flag2;
            } else {
                flag = false;
            }
            if (flag) {
                var count: Null<Int>;
                count = (cast Data.mob.byId.get("GenericEliteInfos") : Rows.MobRow).props.cellLoot;
                var i: Int;
                i = 0;
                while (i < cast(count, Int)) {
                    i++;
                    elite.m.loots.push(LootType.GenericCell);
                }
                this._registerCells(count, "elite");
            }
            if (!hasLoot) {
                if (pr.Game.ME != null && pr.Game.ME.data._twitchMode && Std.int(cast 0) > 0 && pr.Game.ME != null && pr.Game.ME.data.twitchTalismanAffix) {
                    item = this.pickAny(1, 0, 0);
                } else {
                    item = this.pickAny(1, 0, 10);
                }
                if (item == null) {
                    item = this.pickAny(0, 0, 1);
                }
                this.finalizeItem(item, 2, elite.r, ["mob", "elite"]);
                elite.m.loots.push(LootType.InvItem(item));
            }
        }
        var flag3: Bool;
        if (this.lFlags & 1 << 0 == 0 && (pr.Game.ME == null || pr.Game.ME.data.cgData == null || !pr.Game.ME.data.cgData.legendariesDisabled)) {
            var rseed: Rand = this.rseed;
            var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
            rseed.seed = seed;
            flag3 = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < 0.06;
        } else {
            flag3 = false;
        }
        if (flag3) {
            var mob: { var m: Mob; var r: Room; } = this.rseed.arrayPick((cast elites : Array<Dynamic>));
            item = this.createLegendaryItem(null);
            mob.m.loots.push(LootType.InvItem(item));
        }
    }

    public function generateBossLoot(boss: { var m: Mob; var r: Room; }): Void {
        if (this.lInfos.group == 4) {
            if (this.user != null) {
                for (reward in this.user.getDailyRewards()) {
                    boss.m.loots.push(LootType.Blueprint(reward));
                }
            }
            return;
        }
        if (pr.Game.ME != null && pr.Game.ME.isBossRush()) {
            var spawnCond: ((tool.InventItem) -> Bool) = function(item: tool.InventItem): Bool {
                var itemKind: tool.InventItemKind = item.kind;
                var enumParam: String;
                switch (itemKind) {
                    case Weapon(enumParam22): enumParam = enumParam22;
                    case Active(enumParam23): enumParam = enumParam23;
                    case Talisman(enumParam24): enumParam = enumParam24;
                    case BagItem(enumParam25): enumParam = enumParam25;
                    case __D_Passive: enumParam = null;
                    case Consumable(enumParam26): enumParam = enumParam26;
                    case PreciousLoot(enumParam27): enumParam = enumParam27;
                    case Meta(enumParam28): enumParam = enumParam28;
                    case Perk(enumParam29): enumParam = enumParam29;
                    case Skin(enumParam30): enumParam = enumParam30;
                    case Head(enumParam31): enumParam = enumParam31;
                    case Aspect(enumParam32): enumParam = enumParam32;
                    case BossRushStatueUnlock(enumParam33): enumParam = enumParam33;
                    default: enumParam = "";
                }
                return !pr.Game.ME.bossRush.isItemDisabled(enumParam);
            };
            var pool: tool.ItemPool = null;
            pool = switch (pr.Game.ME.bossRush.mainTier) {
                case "Survival": this.survivalPool;
                case "Tactic": this.finessePool;
                default: this.brutalityPool;
            }
            var weaponLoot: tool.InventItem = pool.drawCond(function(i: tool.InventItem): Bool {
        var flag: Bool;
        var iKind: tool.InventItemKind = i.kind;
        switch (iKind) {
            case Weapon(_):
                flag = true;
            default:
                flag = false;
        }
        if (flag) {
            return spawnCond(i);
        }
        return false;
    });
            var activeLoot: tool.InventItem = pool.drawCond(function(i: tool.InventItem): Bool {
        var flag: Bool;
        var iKind: tool.InventItemKind = i.kind;
        switch (iKind) {
            case Active(_):
                flag = true;
            default:
                flag = false;
        }
        if (flag) {
            return spawnCond(i);
        }
        return false;
    });
            if (weaponLoot != null) {
                this.finalizeItem(weaponLoot, Std.int(cast 1), boss.r, ["boss"]);
                boss.m.loots.push(LootType.InvItem(weaponLoot));
            }
            if (activeLoot != null) {
                this.finalizeItem(activeLoot, Std.int(cast 1), boss.r, ["boss"]);
                boss.m.loots.push(LootType.InvItem(activeLoot));
            }
            return;
        }
        if (this.lInfos.id == "Observatory" || this.lInfos.id == "QueenArena") {
            return;
        }
        if (this.user.br_getDifficulty() >= 3) {
                var nbScrolls: Int = this.lInfos.quarterUpsBC3;
                if (this.user.br_getDifficulty() >= 4) {
                    nbScrolls += this.lInfos.quarterUpsBC4;
                }
                for (i in 0...nbScrolls) {
                    boss.m.loots.push(LootType.InvItem(tool.InventItem.fromItem("QuarterUp", null)));
                }
            }
        if (this.lInfos.id == "Throne") {
            return;
        }
        var loots: Array<tool.InventItem> = [this.pickAny(1, 0, 0), this.pickAny(0, 1, 0)];
        for (item in loots) {
            if (item == null) {
                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "No item available on boss rewards", c: 16711680 });
                var varSep: String = null;
                if (varSep == null) {
                    level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
                } else {
                    level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                    level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + varSep + " ============================================================", c: 16777215 });
                    level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                }
                continue;
            }
            this.finalizeItem(item, Std.int(cast 1), boss.r, ["boss"]);
            boss.m.loots.push(LootType.InvItem(item));
        }
    }

    public function generateLootOnMobs(): Void {
        this.mobs = ([] : Array<{ var m: Mob; var r: Room; }>);
        var elites: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
        var normies: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
        var mobByKind: haxe.Constraints.IMap<Dynamic, Dynamic> = new haxe.ds.StringMap<Dynamic>();
        var bosses: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
        for (room in this.rooms) {
            for (mob1001 in (cast room.mobs : Array<Mob>)) {
                var mobEntry = { m: mob1001, r: room };
                var mobs: Array<{ var m: Mob; var r: Room; }>;
                mobs = cast this.mobs;
                mobs.push(mobEntry);
                if (mob1001.kind == "BlackBoilerRoom") {
                    continue;
                }
                if (mob1001.boss) {
                    bosses.push(mobEntry);
                } else {
                    if (mob1001.elite) {
                        elites.push(mobEntry);
                    } else {
                        normies.push(mobEntry);
                    }
                }
                if (!room.isInZBranch() && ((cast Data.mob.byId.get(mob1001.kind) : Rows.MobRow).metaItems.length > 0 || (cast Data.mob.byId.get(mob1001.kind) : Rows.MobRow).blueprints.length > 0 || mob1001.kind == "Earthquaker")) {
                    if (!mobByKind.exists(mob1001.kind)) {
                        var list: Array<{ var m: Mob; var r: Room; }>;
                        list = ([] : Array<{ var m: Mob; var r: Room; }>);
                        mobByKind.set(mob1001.kind, list);
                    }
                    var mob1001Kind2: String = mob1001.kind;
                    (mobByKind.get(mob1001Kind2) : Array<{var m:Mob;var r:Room;}>).push(mobEntry);
                }
            }
        }
        this.generateEliteLoot(elites);
        if (this.lInfos.group == 4 && bosses.length == 0) {
            throw "there is no boss in this Daily Run!";
        }
        for (boss in bosses) {
            this.generateBossLoot(boss);
        }
        var flag: Bool;
        if (this.lInfos.group != 4) {
            var gen:Null<Int> = null;var loot:Null<Int> = 3;var gameplay:Null<Int> = null;var meta:Null<Int> = null;var visual:Null<Int> = null;var flags=this.lInfos.flagsProps;flag = !(gen!=null ? flags.genFlags & 1 << cast(gen,Int) != 0 : (loot!=null ? flags.lootFlags & 1 << cast(loot,Int) != 0 : (gameplay!=null ? flags.gameplayFlags & 1 << cast(gameplay,Int) != 0 : (meta!=null ? flags.metaFlags & 1 << cast(meta,Int) != 0 : (visual!=null ? flags.visualFlags & 1 << cast(visual,Int) != 0 : true)))));
        } else {
            flag = false;
        }
        if (flag) {
            this.rseed = new Rand(this.baseSeed);
            for(i in 0...this.user.br_getCellMultiplier()){
                var mobPool: Array<{ var m: Mob; var r: Room; }>;
                mobPool = cast normies.copy();
                var total: Float = 0.0;
                for(mob1 in mobPool) {
                    var mobById: haxe.ds.StringMap<Dynamic> = Data.mob.byId;
                    var get2: Rows.MobRow;
                    get2 = mobById.get(mob1.m.kind);
                    var props2: Rows.MobRowProps;
                    props2 = get2.props;
                    var cellCount: Null<Float> = props2.cellRatioCount;
                    var cellCount2:Null<Float> = cellCount == null ? cast 1 : cellCount;
                    total += cast(cellCount2, Float);
                }
                var total11 = {            var rseed2: Rand = this.rseed;
                    var flag2: Null<Bool> = true;
                    if (flag2 == null) {
                        flag2 = false;
                    }
                    var seed: Float = (rseed2.seed * 16807.0) % 2147483647.0;
                    rseed2.seed = seed;
                    var value: Float = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.2;
                    var value2 = if (cast(flag2,Bool)) {
                        var seed2: Float = (rseed2.seed * 16807.0) % 2147483647.0;
                        rseed2.seed = seed2;
                        ((Std.int(seed2) & 1073741823) : Int) % 2 * 2 - 1;
                    } else {
                        1;
                    };
                    total * (1.0 + value * value2);};
                total11 *= 1.0 + this.lInfos.cellBonus;
                total11 *= 0.25;
                total = Std.int((total11 > 0.0 ? total11 + 0.5 : (total11 < 0.0 ? total11 - 0.5 : 0.0)));
                while(total>0.0 && mobPool.length>0) {
                    var mob1:{var m:Mob;var r:Room;} = this.rseed.arraySplice((cast mobPool:Array<Dynamic>));
                    this._registerCells(null, "mobs");
                    var mob1M2: Mob = mob1.m;
                    mob1M2.loots.push(LootType.GenericCell);
                    total--;
                }
                if (total > 0.0) {
                    level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + Std.string("Couldn't place " + total + " cells"), c: 16711680 });
                    var separator:String = null; if(separator == null){
                        level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
                    } else {
                        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                        level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + separator + " ============================================================", c: 16777215 });
                        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                    }
                }
            }
        }
        var data: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: Rows.ItemRowIcon; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems:Array<{var item:String;var minDifficulty:Int;}>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<Rows.MobRowNewSkill>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: Rows.MobRowProps; var score: Int; @:optional var skill: Array<Rows.MobRowSkill>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
        if (this.user != null && this.lInfos.group != 4 && (pr.Game.ME == null || !pr.Game.ME.isBossRush())) {
            var kind: { function hasNext(): Bool; function next(): String; } = mobByKind.keys();
            while (kind.hasNext()) {
                var kind1: String = kind.next();
                var dataMob: cdb.Types.IndexId<Dynamic, Dynamic> = Data.mob;
                var byId: haxe.ds.StringMap<Dynamic> = dataMob.byId;
                data = byId.get(kind1);
                var metaItems = data.metaItems;var idx=0;while(idx<metaItems.length) {var metaItem=metaItems[idx++];
                    var user: User = this.user;
                    var userItemMeta: tool.ItemMetaManager = user.itemMeta;
                    if (!userItemMeta.hasPermanentItem(metaItem.item) && this.user.br_getDifficulty() >= metaItem.minDifficulty) {
                        var metaItemItem: String = metaItem.item;
                        var item = tool.InventItem.fromItem(metaItemItem, null);
                        var mob1001 = (cast this.rseed.arrayPick((cast ((cast mobByKind:haxe.Constraints.IMap<String,Array<{var m:Mob;var r:Room;}>>).get(kind1)) : Array<Dynamic>)) : {var m:Mob;var r:Room;}).m;
                        mob1001.loots.push(LootType.InvItem(item));
                    }
                }
            }
        }
        var flag3: Bool;
        if (this.user != null && this.lInfos.group != 4 && (pr.Game.ME == null || !pr.Game.ME.isBossRush())) {
            var gen:Null<Int> = null;var loot:Null<Int> = 7;var gameplay:Null<Int> = null;var meta:Null<Int> = null;var visual:Null<Int> = null;var flags=this.lInfos.flagsProps;flag3 = !(gen!=null ? flags.genFlags & 1 << cast(gen,Int) != 0 : (loot!=null ? flags.lootFlags & 1 << cast(loot,Int) != 0 : (gameplay!=null ? flags.gameplayFlags & 1 << cast(gameplay,Int) != 0 : (meta!=null ? flags.metaFlags & 1 << cast(meta,Int) != 0 : (visual!=null ? flags.visualFlags & 1 << cast(visual,Int) != 0 : true)))));
        } else {
            flag3 = false;
        }
        if (flag3) {
            this.addBlueprintOnBoss(bosses);
            this.addBlueprintOnMobs(mobByKind, (itemKind) -> (cast Data.item.byId.get(itemKind) : Rows.ItemRow2).group == 13);
            this.addBlueprintOnMobs(mobByKind, (itemKind) -> (cast Data.item.byId.get(itemKind) : Rows.ItemRow2).group != 13);
        }
        var flag4: Bool;
        if (this.lInfos.group != 4) {
            var gen:Null<Int> = null;var loot:Null<Int> = 3;var gameplay:Null<Int> = null;var meta:Null<Int> = null;var visual:Null<Int> = null;var flags=this.lInfos.flagsProps;flag4 = !(gen!=null ? flags.genFlags & 1 << cast(gen,Int) != 0 : (loot!=null ? flags.lootFlags & 1 << cast(loot,Int) != 0 : (gameplay!=null ? flags.gameplayFlags & 1 << cast(gameplay,Int) != 0 : (meta!=null ? flags.metaFlags & 1 << cast(meta,Int) != 0 : (visual!=null ? flags.visualFlags & 1 << cast(visual,Int) != 0 : true)))));
        } else {
            flag4 = false;
        }
        if (flag4) {
            this.rseed = new Rand(this.baseSeed + 6);
            for (mob1 in this.mobs) {
                var mobById2: haxe.ds.StringMap<Dynamic> = Data.mob.byId;
                var inf: Rows.MobRow;
                inf = mobById2.get(mob1.m.kind);
                if (inf.props.cellLoot != null) {
                    var infProps: Rows.MobRowProps;
                    infProps = inf.props;
                    var total1: Int = cast(infProps.cellLoot, Int);
                    if (pr.Game.ME != null && pr.Game.ME.isBossRush()) {
                        var total2: Float = total1;
                        total1 += Std.int(total2 * (1.0 + this.user.br_numActivated() / 10.0));
                    }
                    for(i in 0...total1){
                        var mob1M4: Mob = mob1.m;
                        mob1M4.loots.push(LootType.GenericCell);
                    }
                    this._registerCells(total1, "specificMobs");
                }
            }
        }
        if (mobByKind.exists("Earthquaker")) {
            for (mob1 in (cast mobByKind.get("Earthquaker") : Array<{ var m: Mob; var r: Room; }>)) {
                var mob1M5: Mob = mob1.m;
                var mLoots: Array<LootType> = cast mob1M5.loots;
                mLoots.push(LootType.HealDrop(cast((Data.mob.byId.get(mob1.m.kind):Rows.MobRow).props.prct,Float)));
            }
        }
        if (this.lFlags & 1 << (1 : Int) == 0) {
            this.rseed = new Rand(this.baseSeed + 7);
            var count: Int = 1;
            var rseed3: Rand = this.rseed;
            var seed3: Float = (rseed3.seed * 16807.0) % 2147483647.0;
            rseed3.seed = seed3;
            var flag5: Bool;
            if (((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 < 0.05) {
                var rooms: Array<Room> = ([] : Array<Room>);
                for (room2 in this.rooms) {
                    if (room2.rTemplate == "SwampPantry") {
                        rooms.push(room2);
                    }
                }
                flag5 = rooms.length == 0;
            } else {
                flag5 = false;
            }
            if (flag5) {
                count++;
            }
            for (i in 0...count) {
                var rseed4: Rand = this.rseed;
                var list2: Array<{ var m: Mob; var r: Room; }>;
                list2 = ([] : Array<{ var m: Mob; var r: Room; }>);
                for (item2 in (cast normies:Array<{var m:Mob;var r:Room;}>)) {
                    if (!item2.m.inShrine && item2.m.loots.length == 0 && !item2.r.isInZBranch()) {
                        list2.push(item2);
                    }
                }
                var mob:{var m:Mob;var r:Room;} = rseed4.arrayPick((cast list2 : Array<Dynamic>));
                if (mob != null) {
                    var item = this.pickHealing(100, 30, i > 0);
                    this.finalizeItem(item, null, mob.r, ["mob"]);
                    var mobM: Mob = mob.m;
                    mobM.loots.push(LootType.InvItem(item));
                } else {
                    level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "No mob for healing", c: 16711680 });
                    var separator:String = null; if(separator == null){
                        level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
                    } else {
                        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                        level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + separator + " ============================================================", c: 16777215 });
                        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                    }
                }
            }
        }
        if (this.lFlags & 1 << (0 : Int) == 0) {
            var extra: RandList = new RandList(this.rseed.random, cast null);
            extra.add(0, 200);
            extra.add(1, 15);
            extra.add(2, 3);
            for(i in 0...(extra.draw(null):Null<Int>)) {
                var rseed5: Rand = this.rseed;
                var list3: Array<{ var m: Mob; var r: Room; }>;
                list3 = ([] : Array<{ var m: Mob; var r: Room; }>);
                for (item3 in (cast normies:Array<{var m:Mob;var r:Room;}>)) {
                    if (!item3.m.inShrine && item3.m.loots.length == 0) {
                        list3.push(item3);
                    }
                }
                var arrayPick: Dynamic = rseed5.arrayPick((cast list3 : Array<Dynamic>));
                var mob:{var m:Mob;var r:Room;} = arrayPick;
                if (mob == null) {
                    level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "No mob for random item", c: 16711680 });
                    var separator:String = null; if(separator == null){
                        level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
                    } else {
                        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                        level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + separator + " ============================================================", c: 16777215 });
                        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                    }
                    break;
                }
                var item = this.pickAny(20, 20, (pr.Game.ME != null && pr.Game.ME.data._twitchMode && Std.int(cast 0) > 0 && pr.Game.ME != null && pr.Game.ME.data.twitchTalismanAffix ? 0 : 1));
                if (item != null) {
                    this.finalizeItem(item, null, mob.r, ["mob"]);
                    var mobM2: Mob = mob.m;
                    mobM2.loots.push(LootType.InvItem(item));
                } else {
                    level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "No item available on random mob", c: 16711680 });
                    var separator:String = null; if(separator == null){
                        level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
                    } else {
                        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                        level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + separator + " ============================================================", c: 16777215 });
                        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                    }
                }
            }
        }
        var flag6: Bool;
        if (this.lFlags & 1 << (0 : Int) == 0) {
            var rseed6: Rand = this.rseed;
            var seed6: Float = (rseed6.seed * 16807.0) % 2147483647.0;
            rseed6.seed = seed6;
            flag6 = ((Std.int(seed6) & 1073741823) : Int) % 10007 / 10007.0 <= 0.03;
        } else {
            flag6 = false;
        }
        if (flag6 && this.lInfos.group != 4) {
            var rseed7: Rand = this.rseed;
            var list4: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
            for (item4 in (cast normies:Array<{var m:Mob;var r:Room;}>)) {
                if (!item4.m.inShrine && item4.m.loots.length == 0 && item4.r.spawnDistance <= 4) {
                    list4.push(item4);
                }
            }
            var mob:{var m:Mob;var r:Room;} = rseed7.arrayPick((cast list4 : Array<Dynamic>));
            if (mob != null) {
                var item = tool.InventItem.fromItem("CellBonus", null);
                this.finalizeItem(item, null, mob.r, ["mob"]);
                mob.m.loots.push(LootType.InvItem(item));
            } else {
                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "No mob for random item", c: 16711680 });
                var varSep: String = null;
                if (varSep == null) {
                    level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
                } else {
                    level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                    level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + varSep + " ============================================================", c: 16777215 });
                    level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                }
            }
        }
        if (!this.isBank) {
            this.addLevelDesignedLootOnMobs();
        }
        if (this.hasExplorationBonusIncentive) {
            var gems: RandList = new RandList(this.rseed.random, cast null);
            gems.add("BigGem", 1);
            gems.add("MediumGem", 10);
            gems.add("SmallGem", 4);
            for (mobEntry in this.mobs) {
                var rseed8: Rand = this.rseed;
                var seed4: Float = rseed8.seed;
                var seed7: Float = (seed4 * 16807.0) % 2147483647.0;
                rseed8.seed = seed7;
                if (((Std.int(seed7) & 1073741823) : Int) % 10007 / 10007.0 < 0.25) {
                    var mobEntryM: Mob = mobEntry.m;
                    mobEntryM.loots.push(LootType.GenericCellBonus);
                }
                var rseed9: Rand = this.rseed;
                var seed5: Float = rseed9.seed;
                var seed8: Float = (seed5 * 16807.0) % 2147483647.0;
                rseed9.seed = seed8;
                if (((Std.int(seed8) & 1073741823) : Int) % 10007 / 10007.0 < 0.1) {
                    this.addGemToMob(mobEntry, gems.draw(null));
                }
            }
        }
    }

    public function addBlueprintOnBoss(bosses: Array<{ var m: Mob; var r: Room; }>): Void {
        for (boss in bosses) {
            var dataMob: cdb.Types.IndexId<Dynamic, Dynamic>;
            dataMob = Data.mob;
            var id2: String;
            id2 = (cast Data.mob.byId.get(boss.m.kind) : Rows.MobRow).id;
            var data: Rows.MobRow;
            data = dataMob.byId.get(id2);
            if (data.genTags & 1 << (2 : Int) == 0) {
                continue;
            }
            var blueprintAddedCount: Int;
            blueprintAddedCount = 0;
            for (blueprint in data.blueprints) {
                var dlc: String;
                dlc = (cast blueprint : Data.Mob_blueprints).item.dlc;
                var hasDlc: Bool;
                if (dlc != null) {
                    var enumFromCdbId: tool.DLCId;
                    enumFromCdbId = tool.DLC.getEnumFromCdbId(dlc);
                    if (tool.DLC.installMaskCacheDirty) {
                        var installMask: Int;
                        installMask = 0;
                        var n: Int;
                        n = 1;
                        for (allEnum in Type.allEnums(tool.DLCId)) {
                            if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum))) {
                                installMask = installMask | n;
                            }
                            n = n << 1;
                        }
                        tool.DLC.installMask = installMask;
                        tool.DLC.installMaskCacheDirty = false;
                    }
                    switch (enumFromCdbId) {
                        case RiseOfTheGiant:
                            hasDlc = tool.DLC.installMask & 1 != 0;
                        case BadSeed:
                            hasDlc = tool.DLC.installMask & 2 != 0;
                        case FatalFalls:
                            hasDlc = tool.DLC.installMask & 4 != 0;
                        case TheQueenAndTheSea:
                            hasDlc = tool.DLC.installMask & 8 != 0;
                        case Purple:
                            hasDlc = tool.DLC.installMask & 16 != 0;
                    }
                } else {
                    hasDlc = true;
                }
                if (hasDlc && !this.user.itemMeta.hasRevealedItem(blueprint.item) && this.user.br_getDifficulty() >= blueprint.minDifficulty) {
                    var id3: String;
                    id3 = (cast blueprint : Data.Mob_blueprints).rarity.id;
                    if (id3 == "OverrideLimit") {
                        this.pushBlueprintInLists(boss, blueprint.item);
                    } else {
                        if (blueprintAddedCount == 0) {
                            this.pushBlueprintInLists(boss, blueprint.item);
                            blueprintAddedCount++;
                        }
                    }
                }
            }
        }
    }

    public function addBlueprintOnMobs(mobByKind: haxe.Constraints.IMap<Dynamic, Dynamic>, canDrop: ((String) -> Bool)): Void {
        var bpRandList: RandList = new RandList(this.rseed.random, cast null);
        var chanceOfNothing: Float = 1.0;
        var hasAlways: Bool = false;
        var kind: { function hasNext(): Bool; function next(): String; } = mobByKind.keys();
        var mobEntry: { var m: Mob; var r: Room; };
        while (kind.hasNext()) {
            var kind1: String = kind.next();
            var data: Rows.MobRow;
            data = Data.mob.byId.get(kind1);
            if (data.genTags & 1 << (2 : Int) != 0) {
                continue;
            }
            for (blueprint in data.blueprints) {
                var dlc: String = (cast blueprint : Data.Mob_blueprints).item.dlc;
                var hasDlc: Bool;
                if (dlc != null) {
                    var enumFromCdbId: tool.DLCId = tool.DLC.getEnumFromCdbId(dlc);
                    if (tool.DLC.installMaskCacheDirty) {
                        var installMask: Int = 0;
                        var n: Int = 1;
                        for (allEnum in Type.allEnums(tool.DLCId)) {
                            if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum))) {
                                installMask = installMask | n;
                            }
                            n = n << 1;
                        }
                        tool.DLC.installMask = installMask;
                        tool.DLC.installMaskCacheDirty = false;
                    }
                    switch (enumFromCdbId) {
                        case RiseOfTheGiant:
                            hasDlc = tool.DLC.installMask & 1 != 0;
                        case BadSeed:
                            hasDlc = tool.DLC.installMask & 2 != 0;
                        case FatalFalls:
                            hasDlc = tool.DLC.installMask & 4 != 0;
                        case TheQueenAndTheSea:
                            hasDlc = tool.DLC.installMask & 8 != 0;
                        case Purple:
                            hasDlc = tool.DLC.installMask & 16 != 0;
                    }
                } else {
                    hasDlc = true;
                }
                if (hasDlc && !this.user.itemMeta.hasRevealedItem(blueprint.item) && this.user.br_getDifficulty() >= blueprint.minDifficulty && canDrop(blueprint.item)) {
                    if (hasDlc && !this.user.itemMeta.hasRevealedItem(blueprint.item) && this.user.br_getDifficulty() >= blueprint.minDifficulty && (cast blueprint : Data.Mob_blueprints).rarity.id == "OverrideLimit") {
                        for (mobEntry in (cast mobByKind.get(kind1) : Array<{ var m: Mob; var r: Room; }>)) {
                            this.pushBlueprintInLists(mobEntry, blueprint.item);
                        }
                    }
                    var chance2: Float = (cast blueprint : Data.Mob_blueprints).rarity.chance;
                    if (chance2 >= 1.0) {
                        if (!hasAlways) {
                            bpRandList.clear();
                        }
                        hasAlways = true;
                        bpRandList.add({ mobKind: kind1, itemKind: blueprint.item }, 1);
                    } else {
                        if (!hasAlways) {
                            var chance: Float = 1.0 - Math.pow(1.0 - (cast blueprint : Data.Mob_blueprints).rarity.chance, (mobByKind.get(kind1) : Array<{ var m: Mob; var r: Room; }>).length);
                            chanceOfNothing -= chance;
                            bpRandList.add({ mobKind: kind1, itemKind: blueprint.item }, Math.round(chance * 100.0));
                        }
                    }
                }
            }
        }
        if (!hasAlways && chanceOfNothing > 0.0) {
            bpRandList.add(null, Math.ceil(chanceOfNothing * 100.0));
        }
        var pickedBp: { var itemKind: String; var mobKind: String; } = bpRandList.draw(null);
        if (pickedBp != null) {
            mobEntry = this.rseed.arraySplice((cast mobByKind.get(pickedBp.mobKind) : Array<{ var m: Mob; var r: Room; }>));
            if (mobEntry != null) {
                this.pushBlueprintInLists(mobEntry, pickedBp.itemKind);
            }
        }
    }

    public function pushBlueprintInLists(mobEntry: { var m: Mob; var r: Room; }, blueprintKind: String): Void {
        if (Cdb.itemHasTag(Data.item.byId.get(blueprintKind), "FlawlessBlueprint")) {
            mobEntry.m.flawlessLoots.push(LootType.Blueprint(blueprintKind));
        } else {
            mobEntry.m.loots.push(LootType.Blueprint(blueprintKind));
        }
    }

    public function addLevelDesignedLootOnMobs(): Void {
        var self = this;
        var dh: tool.DecisionHelper<{ var m: Mob; var r: Room; }>;
        var mob: { var m: Mob; var r: Room; };
        var item: tool.InventItem;
        var dh1: tool.DecisionHelper<{ var m: Mob; var r: Room; }>;
        var selectedMob: { var m: Mob; var r: Room; };
        if (this.lInfos.id == "PrisonDepths" || this.lInfos.id == "PrisonCorrupt") {
            this.rseed = new Rand(this.baseSeed + 7);
            dh = new tool.DecisionHelper(this.mobs);
            dh.remove(function(e: { var m: Mob; var r: Room; }) return e.r.isInZBranch() || e.m.kind == "BatKamikaze");
            dh.score(function(element1: { var m: Mob; var r: Room; }) {
                var rseed2: Rand = this.rseed;
                var seed: Float = (rseed2.seed * 16807.0) % 2147483647.0;
                rseed2.seed = seed;
                return ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0;
            });
            dh.score(function(element2: { var m: Mob; var r: Room; }) return element2.r.spawnDistance >= 2 ? 10.0 : 0.0);
            mob = dh.getBest();
            if (mob != null) {
                item = tool.InventItem.fromItem("PrisonDepthsKey1", null);
                mob.m.loots.push(LootType.InvItem(item));
            }
        }
        if (this.lInfos.id == "SewerDepths") {
            this.rseed = new Rand(this.baseSeed + 7);
            dh1 = new tool.DecisionHelper(this.mobs);
            dh1.remove(function(e: { var m: Mob; var r: Room; }) return e.r.isInZBranch() || e.m.kind == "BatKamikaze");
            dh1.score(function(element1: { var m: Mob; var r: Room; }) {
                var rseed3: Rand = this.rseed;
                var seed2: Float = (rseed3.seed * 16807.0) % 2147483647.0;
                rseed3.seed = seed2;
                return ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0;
            });
            dh1.score(function(element2: { var m: Mob; var r: Room; }) return element2.r.spawnDistance >= 2 ? 10.0 : 0.0);
            mob = dh1.getBest();
            if (mob != null) {
                item = tool.InventItem.fromItem("SewerDepthsKey", null);
                mob.m.loots.push(LootType.InvItem(item));
                dh1.remove(function(element3) return element3 == mob);
            }
            var dh11: tool.DecisionHelper<{ var m: Mob; var r: Room; }> = new tool.DecisionHelper(this.mobs);
            dh11.remove(function(e: { var m: Mob; var r: Room; }) return e.r.isInZBranch() || e.m.kind == "BatKamikaze");
            dh11.score(function(element1: { var m: Mob; var r: Room; }) {
                var rseed4: Rand = this.rseed;
                var seed3: Float = (rseed4.seed * 16807.0) % 2147483647.0;
                rseed4.seed = seed3;
                return ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0;
            });
            dh11.score(function(element2: { var m: Mob; var r: Room; }) return element2.r.spawnDistance >= 2 ? 10.0 : 0.0);
            mob = dh11.getBest();
            if (mob != null) {
                item = tool.InventItem.fromItem("SewerDepthsKey", null);
                mob.m.loots.push(LootType.InvItem(item));
                dh11.remove(function(element3) return element3 == mob);
            }
            dh = new tool.DecisionHelper(this.mobs);
            dh.remove(function(e: { var m: Mob; var r: Room; }) return e.r.isInZBranch() || e.m.kind == "BatKamikaze");
            dh.score(function(element3: { var m: Mob; var r: Room; }) {
                var rseed5: Rand = this.rseed;
                var seed4: Float = (rseed5.seed * 16807.0) % 2147483647.0;
                rseed5.seed = seed4;
                return ((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0;
            });
            dh.score(function(element4: { var m: Mob; var r: Room; }) return element4.r.spawnDistance >= 2 ? 10.0 : 0.0);
            mob = dh.getBest();
            if (mob != null) {
                item = tool.InventItem.fromItem("SewerDepthsKey", null);
                mob.m.loots.push(LootType.InvItem(item));
                dh.remove(function(element5) return element5 == mob);
            }
        }
        if (this.lInfos.id == "Shipwreck" && !this.user.itemMeta.hasUnlockedItem("Trident")) {
            this.rseed = new Rand(this.baseSeed + 7);
            dh1 = new tool.DecisionHelper(this.mobs);
            dh1.remove(function(e: { var m: Mob; var r: Room; }) return e.m.kind == "BatKamikaze" || e.m.kind == "Rat" || e.m.kind == "BoilerRoom" || e.m.kind == "BlackBoilerRoom");
            dh1.score(function(element4: { var m: Mob; var r: Room; }) {
                var rseed6: Rand = this.rseed;
                var seed5: Float = (rseed6.seed * 16807.0) % 2147483647.0;
                rseed6.seed = seed5;
                return ((Std.int(seed5) & 1073741823) : Int) % 10007 / 10007.0;
            });
            dh1.score(function(element5: { var m: Mob; var r: Room; }) return element5.r.spawnDistance >= 2 ? 10.0 : 0.0);
            var i: Int = 0;
            var propsCount: Null<Int> = (cast Data.item.byId.get("TridentMap") : Rows.ItemRow2).props.count;
            var propsBonus: Float = cast((cast Data.item.byId.get("TridentMap") : Rows.ItemRow2).props.bonus, Float);
            var n: Int = cast(propsCount, Int) + Std.int(propsBonus);
            while (i < n) {
                i++;
                selectedMob = dh1.getBest();
                if (selectedMob != null) {
                    item = tool.InventItem.fromItem("TridentMapQuarter", null);
                    selectedMob.m.loots.push(LootType.InvItem(item));
                }
                dh1.remove(function(element6) return element6 == selectedMob);
            }
        }
    }

    public function generate(): Void {
        var owner=this;
        var item: tool.InventItem;
        var gems: { var gems: Array<tool.InventItem>; var realVal: Int; };
        var inventItem: tool.InventItem;
        var genData: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var info: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var level2: Rows.LevelRow2;
        var levelRowProps: Rows.LevelRowProps;
        var level3: Rows.LevelRow2;
        var levelRowProps2: Rows.LevelRowProps;
        var lInfos: Rows.LevelRow2;
        var props: Rows.LevelRowProps;
        var genData2: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var info2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var level4: Rows.LevelRow2;
        var levelRowProps3: Rows.LevelRowProps;
        var lInfos10: Rows.LevelRow2;
        var props2: Rows.LevelRowProps;
        var lInfos11: Rows.LevelRow2;
        var props3: Rows.LevelRowProps;
        var info3: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var info4: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var info5: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var genData3: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var iLeft: tool.InventItem;
        var list: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var list2: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info6: { var c: Int; var icon: h2d.Tile; var str: String; };
        var list3: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var list4: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var list5: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info7: { var c: Int; var icon: h2d.Tile; var str: String; };
        var lInfos2: Rows.LevelRow2;
        var pack: { var gems: Array<tool.InventItem>; var realVal: Int; };
        var lInfos3: Rows.LevelRow2;
        var lInfos4: Rows.LevelRow2;
        var lInfos5: Rows.LevelRow2;
        var lInfosProps: Rows.LevelRowProps;
        var lInfos6: Rows.LevelRow2;
        var lInfosProps2: Rows.LevelRowProps;
        var lInfos7: Rows.LevelRow2;
        var room: Room;
        var data: Rows.LoreRoomRow;
        var getInfectedFood: ((Bool) -> tool.InventItem);
        var list6: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info8: { var c: Int; var icon: h2d.Tile; var str: String; };
        var list7: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info9: { var c: Int; var icon: h2d.Tile; var str: String; };
        var roomGenData: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var roomGenData2: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var roomGenData3: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var roomGenData4: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var roomGenData5: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var roomGenData6: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var roomGenData7: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var rseedRandom: ((Int) -> Int);
        var fn: (Void -> Void);
        var r1GenData: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var i: tool.InventItem;
        var lastLog: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var item7: h2d.Tile;
        var isSpotValid: (({ var pf: Platform; var pt: tool.CPoint; }) -> Bool);
        var list8: Array<{ var pf: Platform; var pt: tool.CPoint; }>;
        var filteredSpots: Array<{ var pf: Platform; var pt: tool.CPoint; }>;
        var shopItems: Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>;
        var roomGenData8: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var roomGenData9: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var roomGenData10: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var inventItem2: tool.InventItem;
        var list9: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info10: { var c: Int; var icon: h2d.Tile; var str: String; };
        var lastLog2: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var lInfos8: Rows.LevelRow2;
        var lInfos9: Rows.LevelRow2;
        var lastLog3: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var list10: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info11: { var c: Int; var icon: h2d.Tile; var str: String; };
        var list11: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info12: { var c: Int; var icon: h2d.Tile; var str: String; };
        var list12: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info13: { var c: Int; var icon: h2d.Tile; var str: String; };
        var lastLog4: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var lastLog5: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var m: { var m: Mob; var r: Room; };
        var lastLog6: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var rseedRandom2: ((Int) -> Int);
        var fn2: (Void -> Bool);
        var fn3: (Void -> Bool);
        var all2: Array<Rows.AffixRow>;
        var a: Rows.AffixRow;
        var items2: hl.NativeArray<Rows.ItemRow2>;
        var all: Array<Rows.ItemRow2>;
        var item9: Rows.ItemRow2;
        var allItems: Array<tool.InventItem>;
        var item10: Rows.ItemRow2;
        var list13: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info14: { var c: Int; var icon: h2d.Tile; var str: String; };
        var list14: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info15: { var c: Int; var icon: h2d.Tile; var str: String; };
        var item2: tool.InventItem;
        var list15: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info16: { var c: Int; var icon: h2d.Tile; var str: String; };
        var list16: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info17: { var c: Int; var icon: h2d.Tile; var str: String; };
        var list17: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info18: { var c: Int; var icon: h2d.Tile; var str: String; };
        var list18: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info19: { var c: Int; var icon: h2d.Tile; var str: String; };
        var list19: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info20: { var c: Int; var icon: h2d.Tile; var str: String; };
        var list20: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info21: { var c: Int; var icon: h2d.Tile; var str: String; };
        var list21: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info22: { var c: Int; var icon: h2d.Tile; var str: String; };
        var list22: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info23: { var c: Int; var icon: h2d.Tile; var str: String; };
        var list23: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info24: { var c: Int; var icon: h2d.Tile; var str: String; };
        var items3: hl.NativeArray<Rows.ItemRow2>;
        var item11: Rows.ItemRow2;
        var item12: Rows.ItemRow2;
        var list24: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info25: { var c: Int; var icon: h2d.Tile; var str: String; };
        var list25: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info26: { var c: Int; var icon: h2d.Tile; var str: String; };
        var items4: hl.NativeArray<Rows.ItemRow2>;
        var item13: Rows.ItemRow2;
        var item14: Rows.ItemRow2;
        var list26: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info27: { var c: Int; var icon: h2d.Tile; var str: String; };
        var list27: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info28: { var c: Int; var icon: h2d.Tile; var str: String; };
        var items5: hl.NativeArray<Rows.ItemRow2>;
        var item16: Rows.ItemRow2;
        var item17: Rows.ItemRow2;
        var list28: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info29: { var c: Int; var icon: h2d.Tile; var str: String; };
        var list29: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info30: { var c: Int; var icon: h2d.Tile; var str: String; };
        var level5: Rows.LevelRow2;
        var items6: hl.NativeArray<Rows.ItemRow2>;
        var item18: Rows.ItemRow2;
        var item19: Rows.ItemRow2;
        var list30: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info31: { var c: Int; var icon: h2d.Tile; var str: String; };
        var list31: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info32: { var c: Int; var icon: h2d.Tile; var str: String; };
        var r: Float;
        var list32: hl.NativeArray<{ var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; }>;
        var list33: Array<{ var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; }>;
        var list34: Array<{ var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; }>;
        var info33: { var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; };
        var upLoots: Array<{ var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; }>;
        var list35: Array<{ var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; }>;
        var fn4: ((Int) -> Int);
        var lastLog7: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var list36: Array<{ var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; }>;
        var l1: { var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; };
        var list37: Array<{ var m: MerchantData; var r: Room; }>;
        var s: { var m: MerchantData; var r: Room; };
        this.rseed = new Rand(this.baseSeed);
        this.lFlags = this.lInfos.flagsProps.lootFlags;
        var upgrades: Int = 0;
        var alreadyPlacedGold: Float = 0.0;
        this.initPools();
        this.initLegendayPool();
        this.initAllGems();
        var rooms: Array<Room> = ([] : Array<Room>);
        var enumParam2: String;
        for (room2 in this.rooms) {
            if(room2.rType=="Combat"||room2.rType=="Corridor")rooms.push(room2);
        }
        var lootRooms: Array<Room> = rooms;
        lootRooms.sort((a:Room,b:Room)->Reflect.compare(a.spawnDistance,b.spawnDistance));
        this.initHiddenBlocks();
        var ups: Array<tool.InventItem> = this.initUps();
        this.generateLootOnMobs();
        this.rseed = new Rand(this.baseSeed + 12);
        var flag:Bool;if(this.lFlags & (1 << ((0:Int)))==0)flag=this.rseed.rand()<0.2;else flag=false;
        if (flag && this.lInfos.group != 3 && this.lInfos.group != 4 && (pr.Game.ME == null || !pr.Game.ME.isBossRush())) {
            var dh=new tool.DecisionHelper<Room>(this.rooms);dh.remove(function(r)return r.spawnDistance<=1);dh.keepOnly(function(r)return r.rType=="Combat"||r.rType=="Corridor");dh.score(function(r)return this.rseed.rand()*3.0);var room=dh.getBest();
            if (room != null) {
                var item:tool.InventItem;            if (pr.Game.ME != null && pr.Game.ME.data._twitchMode && Std.int((0:Float)) > 0 && pr.Game.ME != null && pr.Game.ME.data.twitchTalismanAffix) {
                    item = this.pickAny(1, 0, 0);
                } else {
                    item = null;
                }
                if (item == null) {
                    item = this.pickAny(0, 0, 1);
                }
                this.finalizeItem(item, 2, room, ["portal"]);
                room.secretLevels.push(item);
            }
        }
        this.rseed = new Rand(this.baseSeed + 2);
        var items: Array<tool.InventItem>;
        var marker: Marker;
        var cx: Null<Int>;
        for(room in this.rooms){
            var rect: tool.CRect;
            var wid: Float;
            if (room.rTemplate == "BaseZChallengeTreasure") {
                var rect=room.getMarkerRect("SpecialEquipment",null);var gems=this.createGemPack(Std.int((1000:Float)),5);var xOff=-2;for(gem in gems.gems){var item=this.finalizeItem(gem,null,room,["zChallenge"]);this.addFreeItemAt(room,Std.int(rect.cx+rect.wid*0.5)+xOff++,rect.cy+rect.hei-1,item,null);}}
            switch(room.rType){
                case "CursedTreasure":
                    if(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).freeObjectDisabled)this.fillRoomLootsWithCursedChestContent(room);
                case "Lore":
                    if(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).freeObjectDisabled)this.fillSpecificLoreRoomTemplateWithLoots(room);
                    this.fillMandatoryLootsInLoreRooms(room);
                case "MultiTreasure":
                    var timedMultiTreasure2: Null<Bool>;
                    var rawBonuses: Array<Float>;
                    var user: User;
                    var rawBonuse: Float;
                    var n2: Null<Int>;
                    var n3: Null<Int>;
                    var str2: String;
                    var value5: Float;
                    var value6: Float;
                    var value7: Float;
                    var value8: Float;
                    var value9: Float;
                    var value10: Float;
                    var levelMap: LevelMap;
                    var killsMultiTreasure2: Null<Bool>;
                    var user2: User;
                    var rawBonuse2: Float;
                    var n4: Null<Int>;
                    var perfectKillsBetterReward: Null<Bool>;
                    var value11: Float;
                    var perfectKillsBetterReward2: Null<Bool>;
                    var value12: Float;
                    var n5: Null<Int>;
                    var value13: Float;
                    var value15: Float;
                    var n6: Null<Int>;
                    var list38: hl.NativeArray<String>;
                    var value16: Float;
                    var n7: Null<Int>;
                    var list39: hl.NativeArray<String>;
                    var value17: Float;
                    var value18: Float;
                    var value19: Float;
                    var value20: Float;
                    var value21: Float;
                    var value2: Float;
                    var value: Float;
                    var value22: Float;
                    var value23: Float;
                    var cRects: Array<tool.CRect>;
                    var flag2: Null<Bool>;
                    var flag3: Null<Bool>;
                    var flag4: Null<Bool>;
                    var value24: Float;
                    var brLegendaryMultiTreasure2: Null<Bool>;
                    var value25: Float;
                    var value26: Float;
                    var value27: Float;
                    var value28: Float;
                    var value29: Float;
                    var value30: Float;
                    var value31: Float;
                    var value32: Float;
                    var cRects2: Array<tool.CRect>;
                    var iRight: tool.InventItem;
                    var list40: Array<String>;
                    var value33: Float;
                    var value34: Float;
                    var list41: Array<String>;
                    if(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).freeObjectDisabled){
                        genData = room.genData;
                        timedMultiTreasure2 = genData.timedMultiTreasure;
                        if (timedMultiTreasure2 == true) {
                            if (Data.truelle == null) {
                                info = null;
                            } else {
                                info = Data.truelle.byId.get("TimedDoorItemUpgradeBonus");
                            }
                            if (info == null) {
                                rawBonuses = null;
                            } else {
                                rawBonuses = info.value0;
                            }
                            if(this.user.br_getDifficulty()>=rawBonuses.length){
                                rawBonuse = rawBonuses[rawBonuses.length - 1];
                            } else {
                                rawBonuse = rawBonuses[this.user.br_getDifficulty()];
                            }
                            var itemUpgradeBonus = Std.int(rawBonuse);
                            var hasScroll=cast(this.lInfos.props.timedScrolls,Int)>0;
                            var items = ([] : Array<tool.InventItem>);
                            items.push(this.pickAny(1, 0, 0));
                            if(cast(this.lInfos.props.timedScrolls,Int)>0){
                                items.push(tool.InventItem.fromItem(((pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll)?"TwitchAnyUp":(this.lInfos.group==4?"AllUp":"AnyUp")), null));
                            } else {
                                items.push(this.pickAny(0, 0, 1));
                            }
                            lInfos = this.lInfos;
                            props = lInfos.props;
                            var hasBlueprint = props.timedBlueprint != null && !this.user.itemMeta.hasRevealedItem(this.lInfos.props.timedBlueprint);
                            if (!hasBlueprint) {
                                items.push(this.pickAny(0, 1, 0));
                            }
                            var rect = room.getMarkerRect("SpecialEquipment", null);
                            var ox = -4;
                            for(item in items){
                                if (item == null) {
                                    continue;
                                }
                                value5 = cast 0;
                                if (value5 != 0.0) {
                                    this.finalizeItem(item, Std.int(cast 2), room, ["multiTreas", "timed", "colorless"]);
                                } else {
                                    this.finalizeItem(item, Std.int(cast 2), room, ["multiTreas", "timed"]);
                                }
                                if(itemUpgradeBonus>0&&item.canBeForged()){
                                    this.upgradeAndRerollItem(item, itemUpgradeBonus);
                                }
                                value6 = cast 0;
                                if (value6 != 0.0 && item.canReceiveAffix("Colorless")) {
                                    item.addAffix("Colorless");
                                }
                                this.addFreeItemAt(room,Std.int(rect.cx+rect.wid*0.5)+ox,rect.cy+rect.hei-1,item,null);ox+=4;
                            }
                            if (hasBlueprint) {
                                var midX=rect.cx+rect.wid*0.5;this.addBlueprintAt(room.map,Std.int(midX)+ox,rect.cy+rect.hei-1,this.lInfos.props.timedBlueprint,false,false);
                            }
                        } else {
                            genData2 = room.genData;
                            killsMultiTreasure2 = genData2.killsMultiTreasure;
                            if (killsMultiTreasure2 == true) {
                                if (Data.truelle == null) {
                                    info2 = null;
                                } else {
                                    info2 = Data.truelle.byId.get("TimedDoorItemUpgradeBonus");
                                }
                                if (info2 == null) {
                                    rawBonuses = null;
                                } else {
                                    rawBonuses = info2.value0;
                                }
                                if(this.user.br_getDifficulty()>=rawBonuses.length){
                                    rawBonuse2 = rawBonuses[rawBonuses.length - 1];
                                } else {
                                    rawBonuse2 = rawBonuses[this.user.br_getDifficulty()];
                                }
                                var itemUpgradeBonus = Std.int(rawBonuse2);
                                var hasScroll=cast(this.lInfos.props.timedScrolls,Int)>0;
                                var items = ([] : Array<tool.InventItem>);
                                lInfos10 = this.lInfos;
                                props2 = lInfos10.props;
                                perfectKillsBetterReward = props2.perfectKillsBetterReward;
                                if(cast(perfectKillsBetterReward,Bool)){
                                    items.push(this.pickAny(4, 5, 0));
                                } else {
                                    items.push(this.pickAny(1, 0, 0));
                                    items.push(this.pickAny(1, 1, 1));
                                    items.push(this.pickAny(0, 1, 0));
                                }
                                var rect = room.getMarkerRect("SpecialEquipment", null);
                                var totalWidth:Float=6*(items.length-1);var wid=totalWidth<12.0?totalWidth:12.0;
                                var j = 0;
                                for(item in items){
                                    if (item == null) {
                                        continue;
                                    }
                                    var bonusItemLevelBank=if (this.isBankTransition && this.user.game.data.bankReplacedLevel != null) {
                                        (cast Data.level.byId.get(this.user.game.data.bankReplacedLevel) : Rows.LevelRow2).baseLootLevel;
                                    } else {
                                        0;
                                    };
                                    lInfos11 = this.lInfos;
                                    props3 = lInfos11.props;
                                    perfectKillsBetterReward2 = props3.perfectKillsBetterReward;
                                    if(cast(perfectKillsBetterReward2,Bool)){
                                        this.finalizeLegendaryItem(item,Std.int((2:Float)),(null:Room),null);
                                    } else {
                                        if((0:Float)!=0.0){this.finalizeItem(item,Std.int((2:Float))+bonusItemLevelBank,room,["multiTreas","kills","colorless"]);}else{this.finalizeItem(item,Std.int((2:Float))+bonusItemLevelBank,room,["multiTreas","kills"]);
                                        }
                                        if(itemUpgradeBonus>0&&item.canBeForged()){
                                            this.upgradeAndRerollItem(item, itemUpgradeBonus);
                                        }
                                        var value17:Float=cast 0;
                                        if (value17 != 0.0 && item.canReceiveAffix("Colorless")) {
                                            item.addAffix("Colorless");
                                        }
                                    }
                                    var from:Float=Std.int(rect.cx+rect.wid*0.5)-wid*0.5;var delta:Float=items.length-1;this.addFreeItemAt(room,Std.int(from+wid*j/(delta<1.0?1.0:delta)),rect.cy+rect.hei-1,item,null);
                                    j++;
                                }
                            } else {
                                if (pr.Game.ME != null && pr.Game.ME.isBossRush() && this.user.game.bossRush.currentStage == 0 || room.genData.brLegendaryMultiTreasure == true) {
                                    room.getMarkerRect("SpecialEquipment",null);for(rect in room.getMarkerRects("SpecialEquipment",null)){
                                        var items = ([] : Array<tool.InventItem>);
                                        items.push(this.pickAny(1, 0, 0, room.genData.brLegendaryMultiTreasure));
                                        items.push(this.pickAny(1, 1, 0, room.genData.brLegendaryMultiTreasure));
                                        items.push(this.pickAny(0, 1, 0, room.genData.brLegendaryMultiTreasure));
                                        var j = 0;
                                        var totalWidth:Float=6*(items.length-1);var wid=totalWidth<12.0?totalWidth:12.0;
                                        for(item in items){
                                            if (item == null) {
                                                continue;
                                            }
                                            genData3 = room.genData;
                                            brLegendaryMultiTreasure2 = genData3.brLegendaryMultiTreasure;
                                            var brLegendaryMultiTreasure3 = cast(brLegendaryMultiTreasure2, Bool);
                                            if (brLegendaryMultiTreasure3) {
                                                this.finalizeLegendaryItem(item, 1, room, ["multiTreas", "kills", "colorless"]);
                                            } else {
                                                this.finalizeItem(item, 1, room, ["multiTreas", "kills", "colorless"]);
                                            }
                                            var canReceiveAffix = item.canReceiveAffix("Colorless");
                                            if (canReceiveAffix) {
                                                item.addAffix("Colorless");
                                            }
                                            var from:Float=Std.int(rect.cx+rect.wid*0.5)-wid*0.5;var delta:Float=items.length-1;this.addFreeItemAt(room,Std.int(from+wid*j/(delta<1.0?1.0:delta)),rect.cy+rect.hei-1,item,null);
                                            j++;
                                        }
                                    }
                                } else {
                                    var hasMarker = room.hasMarker("FixedLoot", null);
                                    if (!hasMarker) {
                                        for(rect in room.getMarkerRects("SpecialEquipment",null)){
                                            var iLeft = this.pickAny(1, 0, 0);
                                            var iRight = null;
                                            if (this.user.game != null && this.user.game.canSpawnEvents() && !this.user.itemMeta.hasRevealedItem("SlayTheSpire") && !this.user.game.hero.hasBlueprint("SlayTheSpire") && this.user.game.hero.inventory.countItemKind("STSAltarKey") <= 0) {
                                                iRight = tool.InventItem.fromItem("STSAltarKey", null);
                                            } else {
                                                iRight = this.pickAny(0, 1, 0);
                                            }
                                            if (iLeft != null && iRight != null) {
                                                this.finalizeItem(iLeft,null,room,["multiTreas"]);this.addFreeItemAt(room,Std.int(rect.cx+rect.wid*0.5)-3,rect.cy+rect.hei-1,iLeft,null);this.finalizeItem(iRight,null,room,["multiTreas"]);this.addFreeItemAt(room,Std.int(rect.cx+rect.wid*0.5)+3,rect.cy+rect.hei-1,iRight,null);
                                            } else {
                                                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "No Weapon or tool.skill.OldSkill available for this MultiTreasure chest", c: 16711680 });
                                                var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
                                            }
                                        }
                                    } else {
                                    }
                                }
                            }
                        }
                    }
                case "SubLevelTreasure":
                case "TimedTreasure":
                    var lo=1100.0;var hi=1400.0;var rseed4=this.rseed;var value35=rseed4==null?lo+Math.random()*(hi-lo):lo+rseed4.rand()*(hi-lo);
                    var total: Int = Std.int(value35);
                    var marker=room.getMarker("SpecialEquipment",null);var value36=room.y+marker.cy+marker.height-1;var xMin=room.x+marker.cx;var xMax=room.x+marker.cx+marker.width-1;var pack=this.createGemPack(total,Std.int((xMax-xMin+1)*0.5));var xs:Array<Int>=[];for(item in pack.gems){if(xs.length==0){xs=[for(cx in xMin...xMax+1)cx];}this.finalizeItem(item,null,room,["timed"]);var choice:Null<Int>=this.rseed.arraySplice(xs);this.addFreeItemAt(room,choice,value36,item,null);}
                    if(this.lInfos.props.timedBlueprint!=null){var map=room.map;var choice:Null<Int>=this.rseed.arraySplice(xs);this.addBlueprintAt(map,choice,value36,this.lInfos.props.timedBlueprint,false,false);} if(cast(this.lInfos.props.timedScrolls,Int)>1){for(scroll in 0...cast(this.lInfos.props.timedScrolls,Int)-1){
                            var str3: String;
                            var item=tool.InventItem.fromItem(((pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll)?"TwitchAnyUp":(this.lInfos.group==4?"AllUp":"AnyUp")),null);var cx:Null<Int>=this.rseed.arraySplice(xs);xs.remove(cast(cx,Int)-1);xs.remove(cast(cx,Int)+1);this.finalizeItem(item,null,room,["timed"]);this.addFreeItemAt(room,cast(cx,Int),value36,item,null);
                        }
                    }
                case "Treasure":
                    if(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).freeObjectDisabled)this.fillRoomLootsWithTreasureChestContent(room,null);
            }
            data = Cdb.getLoreRoomData(room.rTemplate);
            if(data!=null&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).freeObjectDisabled)){
                var exams=data.examinables;var idx=0;while(idx<exams.length){var e=exams[idx++];
                    if ((cast e : Data.LoreRoom_examinables).customItemDrop != null) {
                        var item=tool.InventItem.fromItem(e.customItemDrop,null);this.finalizeItem(item,null,room,["lore"]);
                        room.loots.push(RoomLoot.LoreEventExaminableDrop(item, e.id));
                    }
                }
                if (data.roomLoot != null) {
                    var getInfectedFood=function(big: Bool): tool.InventItem {
                        var food: tool.InventItem = (big ? tool.InventItem.fromItem(level.LootGen.getLargeHealingKind(), 1) : tool.InventItem.fromItem(level.LootGen.getSmallHealingKind(), 1));
                        food.addAffix("InfectedFood", true);
                        return food;
                    };
                    switch(cast(data.roomLoot,Int)){
                        case 0:
                            item = this.weaponPool.draw();
                        case 1:
                            item = this.activePool.draw();
                        case 2:
                            item = this.pickAny(1, 1, 0);
                        case 3:
                            var pickAny: tool.InventItem;
                            if (pr.Game.ME != null && pr.Game.ME.data._twitchMode && Std.int(cast 0) > 0 && pr.Game.ME != null && pr.Game.ME.data.twitchTalismanAffix) {
                                pickAny = this.pickAny(1, 1, 0);
                            } else {
                                pickAny = this.talismanPool.draw();
                            }
                            item = pickAny;
                        case 4:
                            item = this.pickHealing(0, 1, true);
                        case 5:
                            item = this.weaponPool.drawGroup(4);
                        case 6:
                            item = this.weaponPool.drawGroup(5);
                        case 7:
                            item = getInfectedFood(false);
                        case 8:
                            item = getInfectedFood(true);
                    }
                    if (item != null) {
                        this.finalizeItem(item,null,room,["lore"]);
                        room.loots.push(RoomLoot.LoreEventGlobalDrop(item));
                    } else {
                        var obj:Dynamic="Cannot draw "+data.roomLoot+" as loreEvent item in "+Std.string(room);
                        level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + Std.string(obj), c: 16711680 });
                        var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
                    }
                }
            }
        }
        this.rseed = new Rand(this.baseSeed + 65);
        for(room in this.rooms){
            if(room.rType=="ScoringTreasure"||room.rType=="Entrance"&&this.lInfos.group==4){
                var markers = room.getMarkersOfType("ScoringTreasure");
                var items = ([] : Array<tool.InventItem>);
                if(room.genData.altarItemGroup!=null){if(room.genData.altarItemGroup==4){for(j in 0...markers.length)items.push(item=this.weaponPool.drawGroup(4));}if(room.genData.altarItemGroup==5){for(j in 0...markers.length)items.push(item=this.weaponPool.drawGroup(5));}if(room.genData.altarItemGroup==6){for(j in 0...markers.length)items.push(item=this.weaponPool.drawGroup(6));}if(room.genData.altarItemGroup==3){for(j in 0...markers.length)items.push(item=this.activePool.drawGroup(3));}if(room.genData.altarItemGroup==1){for(j in 0...markers.length)items.push(item=this.activePool.drawGroup(1));}if(room.genData.altarItemGroup==0){for(j in 0...markers.length)items.push(item=this.activePool.drawGroup(0));}if(room.genData.altarItemGroup==7){for(j in 0...markers.length)items.push(item=this.talismanPool.draw());}}else{
                    var rlist=new RandList(this.rseed.random,cast (null:Array<Void->Void>));
                    fn = function(): Void {
                        var draw2: tool.InventItem = owner.weaponPool.draw();
                        items.push(draw2);
                        var draw3: tool.InventItem = owner.weaponPool.draw();
                        items.push(draw3);
                    };
                    rlist.add(fn, 1);
                    if (room.rType != "Entrance") {
                        rlist.add(function():Void {var act1=owner.activePool.draw();items.push(act1);var act2=owner.activePool.draw();items.push(act2);},1);
                    }
                    rlist.draw(null)();
                }
                for(drawn in items){item=drawn;
                    this.finalizeItem(item,null,(null:Room),null);var marker:Marker=this.rseed.arraySplice(markers);this.addFreeItemAt(room,room.x+marker.cx,room.y+marker.cy,item,null);
                }
            }}
        var r1: Room;
        var r1: Room;
        for (r1_it in this.rooms) {
            r1 = r1_it;
            if(r1.genData==null)continue;if(r1.genData.itemInWall!=null){item=tool.InventItem.fromItem(r1.genData.itemInWall,null);this.finalizeItem(item,null,(null:Room),null);var obj2:Dynamic="GenData: ItemInWall: "+Std.string(item);var noIcon:h2d.Tile=null; var item7:h2d.Tile;
                var n8: Null<Int> = 12308703;
                if (n8 == null) {
                    n8 = 16777215;
                }
                lastLog = cast level.LootGen.LAST_LOG;
                if (item != null) {
                    var iKind: tool.InventItemKind = item.kind;
                    switch (iKind) {
                        case Weapon(var1351):
                            item7 = Assets.getItem(var1351);
                        case Active(var1352):
                            item7 = Assets.getItem(var1352);
                        case Talisman(var1354):
                            item7 = Assets.getItem(var1354);
                        case BagItem(var1356):
                            item7 = Assets.getItem(var1356);
                        case __D_Passive:
                            item7 = null;
                        case Consumable(var1359):
                            item7 = Assets.getItem(var1359);
                        case PreciousLoot(var1361):
                            item7 = Assets.getItem(var1361);
                        case Meta(var1363):
                            item7 = Assets.getItem(var1363);
                        case Perk(var1365):
                            item7 = Assets.getItem(var1365);
                        case Skin(var1367):
                            item7 = Assets.getItem(var1367);
                        case Head(var1369):
                            item7 = Assets.getItem(var1369);
                        case Aspect(var1371):
                            item7 = Assets.getItem(var1371);
                        case BossRushStatueUnlock(var1373):
                            item7 = Assets.getItem(var1373);
                    }
                } else {
                    item7=noIcon;
                }
                lastLog.push({ icon: item7, str: Std.string(obj2), c: cast(n8, Int) });
                this.addItemInHiddenBlockInRoom(item, r1);
            }}
        var rlist1: RandList;
        var type: MerchantType;
        var inventItem3: tool.InventItem;
        if(this.lFlags & (1 << ((0:Int)))==0){
            if(this.lFlags & (1 << ((1:Int)))==0){
                isSpotValid = function(spot: { var pf: Platform; var pt: tool.CPoint; }): Bool {
                    if (spot.pf != null && spot.pf.lMap != null) {
                        var room: Room = spot.pf.lMap.getRoomAt(spot.pt.cx, spot.pt.cy);
                        if (room != null) {
                            return !room.isInZBranch();
                        }
                        return false;
                    }
                    return false;
                };
                list8 = ([] : Array<{ var pf: Platform; var pt: tool.CPoint; }>);
                for (hiddenBlockSpot in this.hiddenBlockSpots) {
                    if (isSpotValid(hiddenBlockSpot)) {
                        list8.push(hiddenBlockSpot);
                    }
                }
                filteredSpots = list8;
                this.rseed = new Rand(this.baseSeed + 9);
                rlist1 = new RandList(this.rseed.random, cast (null:Array<Int>));
                rlist1.add(1, 200);
                rlist1.add(2, 20);
                rlist1.add(3, 1);
                var j=0;var draw2:Null<Int>=rlist1.draw(null);while(j<cast(draw2,Int)){j++;
                    item = this.pickHealing(100, 8, true);
                    r1 = this.addItemInHiddenBlock(item, filteredSpots);
                    if (r1 != null) {
                        this.finalizeItem(item, null, r1, ["hidden"]);
                    }
                }
            }
            this.rseed = new Rand(this.baseSeed + 4);
            level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
            level.LootGen.LAST_LOG.push({icon:null,str:"====== "+"SHOPS"+" ============================================================",c:16777215});
            level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
            var shopMimicPickedShop: Room = null;
            if (this.user != null && this.user.userStats.hasSeenMob("ShopMimic") && this.user.game.spawnMimicInNextLevel && !this.user.game.get_isInSubMode() && !Main.ME.options.assistMode.lockMimicSpawn && !this.isBank) {
                var shopCount: Array<Room> = ([] : Array<Room>);
                for (room3 in this.rooms) {
                    if((room3.rType=="Shop"||room3.rType=="ShopMimic")&&!room3.isInZBranch())shopCount.push(room3);
                }
                if (shopCount.length > 0) {
                    var mixed:Array<Room>=cast ArrayStd.shuffle(cast shopCount,null); shopMimicPickedShop=mixed.pop();
                    this.user.game.spawnMimicInNextLevel = false;
                }
            }
            var stsKeyMake: Bool = false;
            for (room in this.rooms) {
                if (room.rType != "Shop" && room.rType != "ShopMimic") {
                    continue;
                }
                type = null;
                shopItems = ([] : Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>);
                var rerolls=this.user!=null&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).itemIsLocked("ShopRerolls"))&&this.user.itemMeta.hasUnlockedItem("ShopRerolls")?Std.int((4:Float)):0;var hasCats=this.user!=null&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).itemIsLocked("ShopCategories"))&&this.user.itemMeta.hasUnlockedItem("ShopCategories")&&(pr.Game.ME==null||!pr.Game.ME.isBossRush());
                var isActiveType: Bool = false;
                if (room.genData != null && room.genData.forcedMerchantType != null) {
                    var genDataForcedMerchantType: MerchantType = room.genData.forcedMerchantType;
                    if (genDataForcedMerchantType == null) {
                        var obj3:Dynamic="Invalid forced shop: "+Std.string(room.genData.forcedMerchantType);
                        level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + Std.string(obj3), c: 16711680 });
                        var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
                        var weapons: MerchantType = MerchantType.Weapons;
                        type = weapons;
                        this.makeGearShop(this.weaponPool, hasCats, rerolls, shopItems, this.weaponGroups);
                    } else {
                        switch (genDataForcedMerchantType) {
                            case Actives:
                                var actives: MerchantType = MerchantType.Actives;
                                type = actives;
                                this.makeGearShop(this.activePool, hasCats, rerolls, shopItems, this.activeGroups);
                                isActiveType = true;
                            case Heals:
                                var heals: MerchantType = MerchantType.Heals;
                                type = heals;
                                this.makeKitchenShop(shopItems);
                            case Weapons:
                                var weapons2: MerchantType = MerchantType.Weapons;
                                type = weapons2;
                                this.makeGearShop(this.weaponPool, hasCats, rerolls, shopItems, this.weaponGroups);
                            default:
                                var obj4:Dynamic="Invalid forced shop: "+Std.string(room.genData.forcedMerchantType);
                                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + Std.string(obj4), c: 16711680 });
                                var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
                                var weapons3: MerchantType = MerchantType.Weapons;
                                type = weapons3;
                                this.makeGearShop(this.weaponPool, hasCats, rerolls, shopItems, this.weaponGroups);
                        }
                    }
                } else {
                    var rseed6: Rand = this.rseed;
                    var seed: Float = (rseed6.seed * 16807.0) % 2147483647.0;
                    rseed6.seed = seed;
                    var value37: Float = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0;
                    if(value37<0.5+pr.Game.ME.shopTypeChance*0.25){
                        var weapons4: MerchantType = MerchantType.Weapons;
                        type = weapons4;
                        this.makeGearShop(this.weaponPool, hasCats, rerolls, shopItems, this.weaponGroups);
                        var me: pr.Game = pr.Game.ME;
                        me.shopTypeChance--;
                    } else {
                        var actives2: MerchantType = MerchantType.Actives;
                        type = actives2;
                        this.makeGearShop(this.activePool, hasCats, rerolls, shopItems, this.activeGroups);
                        isActiveType = true;
                        var me2: pr.Game = pr.Game.ME;
                        me2.shopTypeChance++;
                    }
                }
                if (!stsKeyMake && this.user != null && this.user.game != null && this.user.game.canSpawnEvents() && room.rType != "ShopMimic" && !this.user.itemMeta.hasRevealedItem("SlayTheSpire") && !this.user.game.hero.hasBlueprint("SlayTheSpire") && this.user.game.hero.inventory.countItemKind("STSMerchantKey") <= 0) {
                    var merchantKey: tool.InventItem = tool.InventItem.fromItem("STSMerchantKey", null);
                    if (hasCats) {
                        var categorie: String;
                        if((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)&&((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).oldShopCategories){
                            for(group in (isActiveType?this.activeGroups:this.weaponGroups)){
                                this._addToShop(shopItems, merchantKey, null, group);
                            }
                        } else {
                            categorie = "Brutality";
                            this._addToShop(shopItems, merchantKey, categorie, null);
                            categorie = "Tactic";
                            this._addToShop(shopItems, merchantKey, categorie, null);
                            categorie = "Survival";
                            this._addToShop(shopItems, merchantKey, categorie, null);
                        }
                    } else {
                        this._addToShop(shopItems, merchantKey, null, null);
                    }
                    var shuffle: Array<Dynamic> = ArrayStd.shuffle((cast shopItems : Array<Dynamic>), null);
                    var shuffled:Array<{var i:tool.InventItem;}>=cast shuffle;
                    stsKeyMake = true;
                    item=merchantKey;}
                this.finalizeShop(type, shopItems, room, shopMimicPickedShop != null && shopMimicPickedShop == room);
                var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
            }
        }
        this.rseed = new Rand(this.baseSeed + 18);
        var specifics=this.lInfos.specificLoots;var li=0;while(li<specifics.length){var l=specifics[li++];
            var chooser=new tool.DecisionHelper<Room>(lootRooms);chooser.remove(function(r)return r.spawnDistance<l.minDistToSpawn||(l.maxDistToSpawn!=null&&r.spawnDistance>cast(l.maxDistToSpawn,Int))||r.flags.toInt()&2048!=0);for(k in 0...chooser.elementsCount){if(!chooser.all[k].out){var r=chooser.all[k].item;var row=chooser.all[k];var score=row.score;var n:Null<Int>=owner.occupiedRooms.exists(r)?owner.occupiedRooms.get(r):0;row.score=score+ -cast(n,Int)*2;}}chooser.score(function(r)return owner.rseed.rand());var r1=chooser.getBest();
            if (r1 == null) {
                var obj5:Dynamic="No room for specific loot "+l.kind;
                item=null;var noIcon:h2d.Tile=null;var item7:h2d.Tile;var lastLog2=level.LootGen.LAST_LOG;
                if(item!=null){
                    var kind2: tool.InventItemKind = item.kind;
                    switch (kind2) {
                        case Weapon(var1917):
                            item7 = Assets.getItem(var1917);
                        case Active(var1919):
                            item7 = Assets.getItem(var1919);
                        case Talisman(var1921):
                            item7 = Assets.getItem(var1921);
                        case BagItem(var1923):
                            item7 = Assets.getItem(var1923);
                        case __D_Passive:
                            item7 = null;
                        case Consumable(var1926):
                            item7 = Assets.getItem(var1926);
                        case PreciousLoot(var1928):
                            item7 = Assets.getItem(var1928);
                        case Meta(var1930):
                            item7 = Assets.getItem(var1930);
                        case Perk(var1932):
                            item7 = Assets.getItem(var1932);
                        case Skin(var1934):
                            item7 = Assets.getItem(var1934);
                        case Head(var1936):
                            item7 = Assets.getItem(var1936);
                        case Aspect(var1938):
                            item7 = Assets.getItem(var1938);
                        case BossRushStatueUnlock(var1940):
                            item7 = Assets.getItem(var1940);
                    }
                } else {
                    item7 = noIcon;
                }
                lastLog2.push({ icon: item7, str: Std.string(obj5), c: 16777215 });
                continue;}
            switch(cast(l.kind,Int)){
                case 0:
                    item=this.weaponPool.draw();
                case 1:
                    item=this.activePool.draw();
                case 2:
                    var rand: Rand;
                    var value38: Float;
                    var value39: Float;
                    var value40: Float;
                    var n9: Int;
                    var n10: Int;
                    var n11: Int;
                    var inventItem4: tool.InventItem;
                    item=if((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)&&((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).freeObjectDisabled) null else this.rseed.random(2)==0?this.weaponPool.draw():this.activePool.draw();
                case 3:
                    item=
                    if (pr.Game.ME != null && pr.Game.ME.data._twitchMode && Std.int(cast 0) > 0 && pr.Game.ME != null && pr.Game.ME.data.twitchTalismanAffix) {
                        this.pickAny(1, 1, 0);
                    } else {
                        this.talismanPool.draw();
                    };
                case 4:
                    var enumParam2:String;                    var n12: Int = 0;
                    while (true) {
                        if (n12 >= ups.length) {
                            break;
                        }
                        item = ups[n12];
                        n12++;
                        var iKind2: tool.InventItemKind = item.kind;
                        switch (iKind2) {
                            case Weapon(enumParam4313):
                                enumParam2 = enumParam4313;
                            case Active(enumParam4314):
                                enumParam2 = enumParam4314;
                            case Talisman(enumParam4315):
                                enumParam2 = enumParam4315;
                            case BagItem(enumParam4316):
                                enumParam2 = enumParam4316;
                            case __D_Passive:
                                enumParam2 = null;
                            case Consumable(enumParam4317):
                                enumParam2 = enumParam4317;
                            case PreciousLoot(enumParam4318):
                                enumParam2 = enumParam4318;
                            case Meta(enumParam4319):
                                enumParam2 = enumParam4319;
                            case Perk(enumParam4320):
                                enumParam2 = enumParam4320;
                            case Skin(enumParam4321):
                                enumParam2 = enumParam4321;
                            case Head(enumParam4322):
                                enumParam2 = enumParam4322;
                            case Aspect(enumParam4323):
                                enumParam2 = enumParam4323;
                            case BossRushStatueUnlock(enumParam4324):
                                enumParam2 = enumParam4324;
                        }
                        var value41=(pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll)?"TwitchAnyUp":(this.lInfos.group==4?"AllUp":"AnyUp");
                        if (enumParam2 == value41) {
                            ups.remove(item);
                            break;
                        }
                    }
                    var value42=(pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll)?"TwitchAnyUp":(this.lInfos.group==4?"AllUp":"AnyUp");
                    item=tool.InventItem.fromItem(value42,null);
            }
            if (item != null) {
                this.finalizeItem(item, null, (null:Room), null);
                var obj6:Dynamic="Level forced ["+Data.Level_specificLoots_kind.NAMES[cast(l.kind,Int)]+"] added in "+Std.string(r1);
                var noIcon:h2d.Tile=null;var item7:h2d.Tile;var n13: Null<Int> = 65535;
                if (n13 == null) {
                    n13 = 16777215;
                }
                lastLog3 = cast level.LootGen.LAST_LOG;
                if (item != null) {
                    var kind3: tool.InventItemKind = item.kind;
                    switch (kind3) {
                        case Weapon(var2089):
                            item7 = Assets.getItem(var2089);
                        case Active(var2091):
                            item7 = Assets.getItem(var2091);
                        case Talisman(var2093):
                            item7 = Assets.getItem(var2093);
                        case BagItem(var2095):
                            item7 = Assets.getItem(var2095);
                        case __D_Passive:
                            item7 = null;
                        case Consumable(var2098):
                            item7 = Assets.getItem(var2098);
                        case PreciousLoot(var2100):
                            item7 = Assets.getItem(var2100);
                        case Meta(var2102):
                            item7 = Assets.getItem(var2102);
                        case Perk(var2104):
                            item7 = Assets.getItem(var2104);
                        case Skin(var2106):
                            item7 = Assets.getItem(var2106);
                        case Head(var2108):
                            item7 = Assets.getItem(var2108);
                        case Aspect(var2110):
                            item7 = Assets.getItem(var2110);
                        case BossRushStatueUnlock(var2112):
                            item7 = Assets.getItem(var2112);
                    }
                } else {
                    item7=noIcon;
                }
                lastLog3.push({ icon: item7, str: Std.string(obj6), c: cast(n13, Int) });
                this.addFreeItemIn(r1, item);
            } else {
                level.LootGen.LAST_LOG.push({icon:null,str:" >>> ERROR: "+Std.string("Cannot force item "+l.kind),c:16711680});
                var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
            }
        }
        var dh11: tool.DecisionHelper<Dynamic>;
        if (this.lInfos.group == 4) {
            var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
            {var noItem:tool.InventItem=null;var noIcon:h2d.Tile=null;var item7:h2d.Tile;var n14: Null<Int> = 35583;
                if (n14 == null) {
                    n14 = 16777215;
                }
                var lastLog8=level.LootGen.LAST_LOG;
                if(noItem!=null){
                    var kind4: tool.InventItemKind = noItem.kind;
                    switch (kind4) {
                        case Weapon(enumParam4325):
                            item7 = Assets.getItem(enumParam4325);
                        case Active(enumParam4326):
                            item7 = Assets.getItem(enumParam4326);
                        case Talisman(enumParam4327):
                            item7 = Assets.getItem(enumParam4327);
                        case BagItem(enumParam4328):
                            item7 = Assets.getItem(enumParam4328);
                        case __D_Passive:
                            item7 = null;
                        case Consumable(enumParam4329):
                            item7 = Assets.getItem(enumParam4329);
                        case PreciousLoot(enumParam4330):
                            item7 = Assets.getItem(enumParam4330);
                        case Meta(enumParam4331):
                            item7 = Assets.getItem(enumParam4331);
                        case Perk(enumParam4332):
                            item7 = Assets.getItem(enumParam4332);
                        case Skin(enumParam4333):
                            item7 = Assets.getItem(enumParam4333);
                        case Head(enumParam4334):
                            item7 = Assets.getItem(enumParam4334);
                        case Aspect(enumParam4335):
                            item7 = Assets.getItem(enumParam4335);
                        case BossRushStatueUnlock(enumParam4336):
                            item7 = Assets.getItem(enumParam4336);
                    }
                } else {
                    item7 = noIcon;
                }
                lastLog8.push({ icon: item7, str: "ScoreMultiplier DROPPED:", c: cast(n14, Int) });}
            var i1001 = 0;
            while (i1001 < 8) {
                i1001++;
                var chooser=new tool.DecisionHelper<Room>(lootRooms);chooser.keepOnly(function(r)return r.rType=="Combat");for(k in 0...chooser.elementsCount){if(!chooser.all[k].out){var r=chooser.all[k].item;var row=chooser.all[k];var score=row.score;var n:Null<Int>=owner.occupiedRooms.exists(r)?owner.occupiedRooms.get(r):0;row.score=score+ -cast(n,Int)*2;}}chooser.score(function(r)return owner.rseed.rand());var r1=chooser.getBest();
                if (r1 == null) {
                    var noItem:tool.InventItem=null;var noIcon:h2d.Tile=null;var item7:h2d.Tile;var lastLog4=level.LootGen.LAST_LOG;
                    if(noItem!=null){
                        var kind5: tool.InventItemKind = noItem.kind;
                        switch (kind5) {
                            case Weapon(enumParam4337):
                                item7 = Assets.getItem(enumParam4337);
                            case Active(enumParam4338):
                                item7 = Assets.getItem(enumParam4338);
                            case Talisman(enumParam4339):
                                item7 = Assets.getItem(enumParam4339);
                            case BagItem(enumParam4340):
                                item7 = Assets.getItem(enumParam4340);
                            case __D_Passive:
                                item7 = null;
                            case Consumable(enumParam4341):
                                item7 = Assets.getItem(enumParam4341);
                            case PreciousLoot(enumParam4342):
                                item7 = Assets.getItem(enumParam4342);
                            case Meta(enumParam4343):
                                item7 = Assets.getItem(enumParam4343);
                            case Perk(enumParam4344):
                                item7 = Assets.getItem(enumParam4344);
                            case Skin(enumParam4345):
                                item7 = Assets.getItem(enumParam4345);
                            case Head(enumParam4346):
                                item7 = Assets.getItem(enumParam4346);
                            case Aspect(enumParam4347):
                                item7 = Assets.getItem(enumParam4347);
                            case BossRushStatueUnlock(enumParam4348):
                                item7 = Assets.getItem(enumParam4348);
                        }
                    } else {
                        item7 = noIcon;
                    }
                    lastLog4.push({ icon: item7, str: "No room for specific loot ComboMultDrop", c: 16777215 });
                    continue;}
                var i1: tool.InventItem = tool.InventItem.fromItem("ComboMultDrop", null);
                this.finalizeItem(i1,null,(null:Room),null);var obj7:Dynamic="Specific loot "+Std.string(i1)+" forced in "+Std.string(r1);var noIcon:h2d.Tile=null; var item7:h2d.Tile;
                var n15: Null<Int> = 65535;
                if (n15 == null) {
                    n15 = 16777215;
                }
                lastLog5 = cast level.LootGen.LAST_LOG;
                if (i1 != null) {
                    var i1Kind: tool.InventItemKind = i1.kind;
                    switch (i1Kind) {
                        case Weapon(enumParam4349):
                            item7 = Assets.getItem(enumParam4349);
                        case Active(enumParam4350):
                            item7 = Assets.getItem(enumParam4350);
                        case Talisman(enumParam4351):
                            item7 = Assets.getItem(enumParam4351);
                        case BagItem(enumParam4352):
                            item7 = Assets.getItem(enumParam4352);
                        case __D_Passive:
                            item7 = null;
                        case Consumable(enumParam4353):
                            item7 = Assets.getItem(enumParam4353);
                        case PreciousLoot(enumParam4354):
                            item7 = Assets.getItem(enumParam4354);
                        case Meta(enumParam4355):
                            item7 = Assets.getItem(enumParam4355);
                        case Perk(enumParam4356):
                            item7 = Assets.getItem(enumParam4356);
                        case Skin(enumParam4357):
                            item7 = Assets.getItem(enumParam4357);
                        case Head(enumParam4358):
                            item7 = Assets.getItem(enumParam4358);
                        case Aspect(enumParam4359):
                            item7 = Assets.getItem(enumParam4359);
                        case BossRushStatueUnlock(enumParam4360):
                            item7 = Assets.getItem(enumParam4360);
                    }
                } else {
                    item7=noIcon;
                }
                lastLog5.push({ icon: item7, str: Std.string(obj7), c: cast(n15, Int) });
                this.addFreeItemIn(r1, i1);
            }
        }
        this.rseed = new Rand(this.baseSeed + 42);
        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
        level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + "SCROLLS" + " ============================================================", c: 16777215 });
        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
        var existingScrollRooms:Array<Room>=new Array();
        var canHostScroll: ((Room) -> Bool) = function(r: Room): Bool {
            if (r.spawnDistance >= 2 && r.rGroup != 6 && r.rGroup != 7 && r.rGroup != 9 && r.rGroup != 10 && r.rGroup != 8 && r.rGroup != 11 && (this.lInfos.id == "PrisonCourtyard" || !r.hasParents("LadderGate", true)) && (this.lInfos.id == "Crypt" || !r.hasParents("TeleportGate", true)) && !r.hasParents("WallJumpGate", true) && (this.lInfos.id == "SewerDepths" || !r.hasParents("BreakableGroundGate", true)) && !r.hasParents("TimedDoor", true) && (this.isBank && !r.hasParents("NoScrollsParent", true) && r.rGroup != 111 || !this.isBank)) {
                return !r.isInZBranch();
            }
            return false;
        };
        var scrollMobs: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
        var list42: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
        for (mob in this.mobs) {
            var mobById: haxe.ds.StringMap<Dynamic> = Data.mob.byId;
            if ((cast mobById.get(mob.m.kind) : Rows.MobRow).canBeElite && !mob.m.inShrine && !mob.m.inEgg && !mob.m.inStone && !mob.m.boss && canHostScroll(mob.r)) {
                list42.push(mob);
            }
        }
        scrollMobs = list42;
        var scrollMobsCount=0;
        for (i in ups) {
            var tries: Int = 100;
            while (true) {
                if(this.lFlags & (1 << ((5:Int)))!=0&&scrollMobs.length>0){var m:{var m:Mob;var r:Room;}=this.rseed.arraySplice(scrollMobs);m.m.loots.push(LootType.InvItem(i));
                    var obj8:Dynamic="Added scroll "+Std.string(i)+" on mob "+Std.string(m);
                    var noItem:tool.InventItem=null;var noIcon:h2d.Tile=null;var item7:h2d.Tile;var lastLog6=level.LootGen.LAST_LOG;
                    if(noItem!=null){
                        var kind6: tool.InventItemKind = noItem.kind;
                        switch (kind6) {
                            case Weapon(enumParam4361):
                                item7 = Assets.getItem(enumParam4361);
                            case Active(enumParam4362):
                                item7 = Assets.getItem(enumParam4362);
                            case Talisman(enumParam4363):
                                item7 = Assets.getItem(enumParam4363);
                            case BagItem(enumParam4364):
                                item7 = Assets.getItem(enumParam4364);
                            case __D_Passive:
                                item7 = null;
                            case Consumable(enumParam4365):
                                item7 = Assets.getItem(enumParam4365);
                            case PreciousLoot(enumParam4366):
                                item7 = Assets.getItem(enumParam4366);
                            case Meta(enumParam4367):
                                item7 = Assets.getItem(enumParam4367);
                            case Perk(enumParam4368):
                                item7 = Assets.getItem(enumParam4368);
                            case Skin(enumParam4369):
                                item7 = Assets.getItem(enumParam4369);
                            case Head(enumParam4370):
                                item7 = Assets.getItem(enumParam4370);
                            case Aspect(enumParam4371):
                                item7 = Assets.getItem(enumParam4371);
                            case BossRushStatueUnlock(enumParam4372):
                                item7 = Assets.getItem(enumParam4372);
                        }
                    } else {
                        item7 = noIcon;
                    }
                    lastLog6.push({ icon: item7, str: Std.string(obj8), c: 16777215 });
                    break;
                }
                var rlist1=new RandList(this.rseed.random,cast (null:Array<Void->Bool>));
                fn2 = function(): Bool {
                    var item15:h2d.Tile;var dh=new tool.DecisionHelper<Room>(lootRooms); dh.keepOnly(canHostScroll);dh.remove(function(r)return r.spawnDistance<=2||r.isInZBranch()); for(sr in existingScrollRooms){dh.score(function(r){var d=r.calcDistanceCond((v1)->v1==sr);return d<=1?-10.0:d>2?3.0:0.0;});} for(k in 0...dh.elementsCount){if(!dh.all[k].out){var r=dh.all[k].item; var row=dh.all[k];var score=row.score;var a:Null<Int>=this.occupiedRooms.exists(r)?this.occupiedRooms.get(r):0;row.score=score+ -cast(a,Int)*10;}} dh.score(function(r)return r.spawnDistance<=4?-5.0:0.0); dh.score(function(r)return this.rseed.rand());
                    var r: Room = dh.getBest();
                    if (r == null) {
                        var noItem:tool.InventItem=null;var noIcon:h2d.Tile=null;var n16: Null<Int> = 16711680;
                        if (n16 == null) {
                            n16 = 16777215;
                        }
                        var lastLog9=level.LootGen.LAST_LOG;
                        if(noItem!=null){
                            var kind2: tool.InventItemKind;
                            kind2=noItem.kind;
                            switch (kind2) {
                                case Weapon(enumParam248):
                                    item15 = Assets.getItem(enumParam248);
                                case Active(enumParam249):
                                    item15 = Assets.getItem(enumParam249);
                                case Talisman(enumParam250):
                                    item15 = Assets.getItem(enumParam250);
                                case BagItem(enumParam251):
                                    item15 = Assets.getItem(enumParam251);
                                case __D_Passive:
                                    item15 = null;
                                case Consumable(enumParam252):
                                    item15 = Assets.getItem(enumParam252);
                                case PreciousLoot(enumParam253):
                                    item15 = Assets.getItem(enumParam253);
                                case Meta(enumParam254):
                                    item15 = Assets.getItem(enumParam254);
                                case Perk(enumParam255):
                                    item15 = Assets.getItem(enumParam255);
                                case Skin(enumParam256):
                                    item15 = Assets.getItem(enumParam256);
                                case Head(enumParam257):
                                    item15 = Assets.getItem(enumParam257);
                                case Aspect(enumParam258):
                                    item15 = Assets.getItem(enumParam258);
                                case BossRushStatueUnlock(enumParam259):
                                    item15 = Assets.getItem(enumParam259);
                            }
                        } else {
                            item15=noIcon;
                        }
                        lastLog9.push({ icon: item15, str: "No valid room for upgrade", c: cast(n16, Int) });
                        return false;
                    }
                    if (this.addFreeItemIn(r, i)) {
                        existingScrollRooms.push(r);
                        this.finalizeItem(i,null,r,null);
                        return true;
                    }
                    return false;
                };
                rlist1.add(fn2, 60);
                if (scrollMobs.length > 0) {
                    fn3 = function(): Bool {
                        var enumParam: String;
                        var item8:h2d.Tile;
                        var kind2: tool.InventItemKind = i.kind;
                        switch (kind2) {
                            case Weapon(enumParam101):
                                enumParam = enumParam101;
                            case Active(enumParam102):
                                enumParam = enumParam102;
                            case Talisman(enumParam103):
                                enumParam = enumParam103;
                            case BagItem(enumParam104):
                                enumParam = enumParam104;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam105):
                                enumParam = enumParam105;
                            case PreciousLoot(enumParam106):
                                enumParam = enumParam106;
                            case Meta(enumParam107):
                                enumParam = enumParam107;
                            case Perk(enumParam108):
                                enumParam = enumParam108;
                            case Skin(enumParam109):
                                enumParam = enumParam109;
                            case Head(enumParam110):
                                enumParam = enumParam110;
                            case Aspect(enumParam111):
                                enumParam = enumParam111;
                            case BossRushStatueUnlock(enumParam112):
                                enumParam = enumParam112;
                        }
                        if (enumParam == "QuarterUp") {
                            return false;
                        }
                        var m: { var m: Mob; var r: Room; } = this.rseed.arraySplice((cast scrollMobs : Array<Dynamic>));
                        m.m.loots.push(LootType.InvItem(i));
                        existingScrollRooms.push(m.r);
                        var obj9: Dynamic = 'Added scroll ${Std.string(i)} on mob ${Std.string(m.m)} in ${Std.string(m.r)}';
                        var noIcon:h2d.Tile=null;var enumParam2: Null<Int> = 16755370;
                        if (enumParam2 == null) {
                            enumParam2 = 16777215;
                        }
                        var lastLog10=level.LootGen.LAST_LOG;
                        if (i != null) {
                            var kind3: tool.InventItemKind = i.kind;
                            switch (kind3) {
                                case Weapon(enumParam113):
                                    item8 = Assets.getItem(enumParam113);
                                case Active(enumParam114):
                                    item8 = Assets.getItem(enumParam114);
                                case Talisman(enumParam115):
                                    item8 = Assets.getItem(enumParam115);
                                case BagItem(enumParam116):
                                    item8 = Assets.getItem(enumParam116);
                                case __D_Passive:
                                    item8 = null;
                                case Consumable(enumParam117):
                                    item8 = Assets.getItem(enumParam117);
                                case PreciousLoot(enumParam118):
                                    item8 = Assets.getItem(enumParam118);
                                case Meta(enumParam119):
                                    item8 = Assets.getItem(enumParam119);
                                case Perk(enumParam120):
                                    item8 = Assets.getItem(enumParam120);
                                case Skin(enumParam121):
                                    item8 = Assets.getItem(enumParam121);
                                case Head(enumParam122):
                                    item8 = Assets.getItem(enumParam122);
                                case Aspect(enumParam123):
                                    item8 = Assets.getItem(enumParam123);
                                case BossRushStatueUnlock(enumParam124):
                                    item8 = Assets.getItem(enumParam124);
                            }
                        } else {
                            item8=noIcon;
                        }
                        lastLog10.push({ icon: item8, str: Std.string(obj9), c: cast(enumParam2, Int) });
                        scrollMobsCount++;
                        return true;
                    };
                    var n17: Null<Int>;
                    if (scrollMobsCount == 0) {
                        n17 = 5;
                    } else {
                        if (scrollMobsCount == 1) {
                            n17 = 1;
                        } else {
                            n17 = 0;
                        }
                    }
                    rlist1.add(fn3, n17);
                }
                if (rlist1.draw(null)()) {
                    break;
                }
                if (tries-- <= 0) {
                    break;
                }
            }
            upgrades++;
        }
        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
        level.LootGen.LAST_LOG.push({icon:null,str:"====== "+"MARKER RELATED LOOTS"+" ============================================================",c:16777215});
        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
        for (room in this.rooms) {
            var armoryCheck=!this.armory||room.rTemplate=="PrisonArmory"||room.rTemplate=="TrainingArmory";
            for (marker in (cast room.markers : Array<Marker>)) {
                var n18: Int = room.x + marker.cx;
                var cy=room.y+marker.cy;
                switch(marker.kind){
                    case "CellShrine":
                        var ncells=
                        if (room.rType == "TimedTreasure") {
                            var rseed10: Rand = this.rseed;
                            var value43=Std.int((5:Float));var value14=Std.int((7:Float));
                            var seed2: Float = (rseed10.seed * 16807.0) % 2147483647.0;
                            rseed10.seed = seed2;
                            (value43 + (Std.int(seed2) & 1073741823) % ((value14-value43+1):Int)) * this.lootLevel;
                        } else {
                            if(room.rGroup==49){
                                var rseed11: Rand = this.rseed;
                                var value43=Std.int((5:Float));var value14=Std.int((7:Float));
                                var seed3: Float = (rseed11.seed * 16807.0) % 2147483647.0;
                                rseed11.seed = seed3;
                                (value43 + (Std.int(seed3) & 1073741823) % ((value14-value43+1):Int));
                            } else {
                                var rseed12: Rand = this.rseed;
                                var value43=Std.int((5:Float));var value14=Std.int((7:Float));
                                var seed4: Float = (rseed12.seed * 16807.0) % 2147483647.0;
                                rseed12.seed = seed4;
                                var value44=(value43 + (Std.int(seed4) & 1073741823) % ((value14-value43+1):Int));
                                var value45: Float = this.lootLevel * 0.5;
                                var n19: Int;
                                if (value45 > 0.0) {
                                    var n20: Int = Std.int(value45 + 0.5);
                                    n19 = (n20 < value45 ? n20 + 1 : n20);
                                } else {
                                    if (value45 < 0.0) {
                                        var n21: Int = Std.int(value45 - 0.5);
                                        n19 = (n21 < value45 ? n21 + 1 : n21);
                                    } else {
                                        n19 = 0;
                                    }
                                }
                                value44 * n19;
                            }
                        };
                        if (room.rTemplate == "BaseZChallengeTreasure") {
                            ncells=Std.int((20:Float));
                        }
                        if (marker.customId != null && marker.customId != "") {
                            var parseInt: Null<Int> = Std.parseInt(marker.customId);
                            ncells=cast(parseInt,Int);
                        }
                        var ncells2: Null<Int> = ncells;
                        this._registerCells(ncells2, room.rType);
                        room.loots.push(RoomLoot.Cells(ncells));
                    case "FixedBlueprint":
                        if (marker.itemId == null) {
                            throw "Missing FixedBlueprint itemId in room " + Std.string(room);
                        }
                        var roomMap: LevelMap = room.map;
                        this.addBlueprintAt(roomMap, n18, cy, marker.itemId, (marker.customId == null || marker.customId.toLowerCase() != "noitem"), (marker.customId!=null&&marker.customId.toLowerCase()=="noreplacement"));
                    case "FixedLoot":
                        if (marker.itemId == null) {
                            throw "Missing FreeLoot itemId in room " + Std.string(room);
                        }
                        var i2: tool.InventItem = tool.InventItem.fromItem(marker.itemId, null);
                        this.finalizeItem(i2, null, (null:Room), null);
                        if (marker.customId != null) {
                            var affixes: Array<String> = marker.customId.split(",");
                            for(affixName in affixes){var wasFound=false;var aff=(cast Data.affix.all:Array<Rows.AffixRow>);var idx=0;while(idx<aff.length){var a=aff[idx++];
                                    if (a.id == affixName) {
                                        if(i2.canReceiveAffix(a.id)){
                                            i2.addAffix(a.id);
                                        }
                                        wasFound = true;
                                        break;
                                    }
                                }
                                if (!wasFound) {
                                    throw 'Unknown affix $affixName in FixedLoot marker in room ${Std.string(room)}';
                                }
                            }
                        }
                        this.addFreeItemAt(room, n18, cy, i2, null);
                    case "FixedWallLoot":
                        if (marker.itemId == null) {
                            throw "Missing FreeLoot itemId in room " + Std.string(room);
                        }
                        {                    var markerItemId: String = marker.itemId;
                            if (markerItemId != null) {
                                switch (markerItemId) {
                                    case "StartBow":
                                        if((this.user!=null&&!this.user.itemMeta.hasUnlockedItem("RandomBow"))||((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)&&((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).itemIsLocked("RandomBow")))continue;
                                    case "StartShield":
                                        if((this.user!=null&&!this.user.itemMeta.hasUnlockedItem("RandomShield"))||((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)&&((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).itemIsLocked("RandomShield")))continue;
                                    case "StartSword":
                                        if((this.user!=null&&!this.user.itemMeta.hasUnlockedItem("RandomCC"))||((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)&&((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).itemIsLocked("RandomCC")))continue;
                                }
                            }}
                        var i3: tool.InventItem = tool.InventItem.fromItem(marker.itemId, null);
                        this.finalizeItem(i3, null, (null:Room), null);
                        this.addItemInHiddenBlockAt(room.map, i3, n18, cy);
                    case "RandomActivable":
                        if((!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).getPreset()!=CGPreset.GlassNinja)){
                            var item1: tool.InventItem = null;
                            if (this.user != null) {
                                var all:Array<Rows.ItemRow2>=[];for(item9 in (cast Data.item.all:Array<Rows.ItemRow2>)){var flag5:Bool;if(item9.droppable&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).itemIsLocked(item9.id))&&owner.user.itemMeta.hasUnlockedItem(item9.id)&&(item9.group==1||item9.group==3||item9.group==0)){var roomLoots:Array<RoomLoot>=[];for(loot2 in room.loots){var flag6:Bool;switch(loot2){
                                                case FreeItem(enumParam4375,enumParam4374,var2899,check):var enumParam4:String;switch(var2899.kind){
                                                    case Weapon(enumParam4376):
                                                        enumParam4 = enumParam4376;
                                                    case Active(enumParam4377):
                                                        enumParam4 = enumParam4377;
                                                    case Talisman(enumParam4378):
                                                        enumParam4 = enumParam4378;
                                                    case BagItem(enumParam4379):
                                                        enumParam4 = enumParam4379;
                                                    case __D_Passive:
                                                        enumParam4 = null;
                                                    case Consumable(enumParam4380):
                                                        enumParam4 = enumParam4380;
                                                    case PreciousLoot(enumParam4381):
                                                        enumParam4 = enumParam4381;
                                                    case Meta(enumParam4382):
                                                        enumParam4 = enumParam4382;
                                                    case Perk(enumParam4383):
                                                        enumParam4 = enumParam4383;
                                                    case Skin(enumParam4384):
                                                        enumParam4 = enumParam4384;
                                                    case Head(enumParam4385):
                                                        enumParam4 = enumParam4385;
                                                    case Aspect(enumParam4386):
                                                        enumParam4 = enumParam4386;
                                                    case BossRushStatueUnlock(enumParam4387):
                                                        enumParam4 = enumParam4387;
                                                }
                                                flag6 = enumParam4 == item9.id && n18 == enumParam4375;
                                                default:
                                                    flag6 = false;
                                            }
                                            if(flag6)roomLoots.push(loot2);} flag5=roomLoots.length==0;}else flag5=false;if(flag5)all.push(item9);}var allItems:Array<tool.InventItem>=[];for(ent in all)allItems.push(tool.InventItem.fromItem(ent.id,null));var chooser=new tool.DecisionHelper<tool.InventItem>(allItems);chooser.score(function(candidate)return !owner.isUnique(candidate)?-10.0:0.0);chooser.score(function(candidate)return owner.rseed.rand());item1=chooser.getBest();
                            }
                            if (item1 != null) {
                                this.finalizeItem(item1, null, (null:Room), null);
                                item1.addAffix("StartItem");
                                this.addFreeItemAt(room, n18, cy, item1, null);
                            } else {
                                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "Cannot add the start random shield", c: 16711680 });
                                var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
                            }}
                    case "RandomHeal":
                        var i4=this.pickHealing(100,15,true);
                        this.finalizeItem(i4, null, (null:Room), null);
                        this.addFreeItemAt(room, n18, cy, i4, null);
                    case "RandomLoot":
                        if(!this.hasItemAt(room,n18,cy)){
                            var item2=this.pickAny(2,3,0);
                            if (item2 != null) {
                                var iLevelBonus: Null<Int>;
                                if (room.genData.itemLevelBonus != null) {
                                    iLevelBonus = room.genData.itemLevelBonus;
                                } else {
                                    iLevelBonus=0;
                                }
                                if (room.rType == "BuyableTreasure") {
                                    if(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).chargedObjectDisabled){this.finalizeItem(item2,iLevelBonus,room,["moneyDoor"]);this.addFreeItemAt(room,n18,cy,item2,null);}else{level.LootGen.LAST_LOG.push({icon:null,str:" >>> ERROR: "+Std.string("Cannot add buyable loot at "+n18+" - "+cy),c:16711680});var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}}}else{if(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).freeObjectDisabled){if(room.rGroup==6)this.finalizeItem(item2,iLevelBonus,room,["needLadder"]);else if(room.rGroup==7)this.finalizeItem(item2,iLevelBonus,room,["needTeleport"]);else this.finalizeItem(item2,iLevelBonus,room,null);this.addFreeItemAt(room,n18,cy,item2,null);}
                                }
                            } else {
                                level.LootGen.LAST_LOG.push({icon:null,str:" >>> ERROR: "+Std.string("Cannot add random loot at "+n18+" - "+cy),c:16711680});var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
                            }}
                    case "RandomMinorGem":
                        if(!this.hasItemAt(room,n18,cy)){
                            var gem1: tool.InventItem = tool.InventItem.fromItem((this.rseed.rand() < 0.5 ? "SmallGem" : "MinorGem"), null);this.finalizeItem(gem1,null,room,["LdMinor"]);
                            this.addFreeItemAt(room, n18, cy, gem1, null);}
                    case "RandomMinorLoot":
                        if(!this.hasItemAt(room,n18,cy)){
                            if(this.rseed.rand()<0.3){var item3=this.pickAny(2,2,0);
                                if (item3 != null) {
                                    this.finalizeItem(item3, null, room, null);
                                    this.addFreeItemAt(room, n18, cy, item3, null);
                                } else {
                                    level.LootGen.LAST_LOG.push({icon:null,str:" >>> ERROR: "+Std.string("Cannot add random minor loot at "+n18+" - "+cy),c:16711680});var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
                                }
                            } else {
                                var gem2: tool.InventItem = tool.InventItem.fromItem((this.rseed.rand() < 0.1 ? "BigGem" : "MediumGem"), null);this.finalizeItem(gem2,null,room,["LdMinor"]);
                                this.addFreeItemAt(room, n18, cy, gem2, null);
                            }}
                    case "StartAmulet":
                        if(this.user.br_numActivated()>0&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).getPreset()!=CGPreset.GlassNinja)){
                            var item4: tool.InventItem = null;
                            if (this.user != null) {
                                var all:Array<Rows.ItemRow2>=[];for(item11 in (cast Data.item.all:Array<Rows.ItemRow2>)){if (item11.droppable && item11.group == 7 && (owner.user.itemMeta.hasUnlockedItem(item11.id) || owner.lInfos.group == 4)) {all.push(item11);}}var allItems:Array<tool.InventItem>=[];for(ent in all)allItems.push(tool.InventItem.fromItem(ent.id,null));var chooser=new tool.DecisionHelper<tool.InventItem>(allItems);chooser.score(function(candidate)return !owner.isUnique(candidate)?-10.0:0.0);chooser.score(function(candidate)return owner.rseed.rand());item4=chooser.getBest();
                            }
                            if (item4 != null) {
                                this.finalizeItem(item4, null, (null:Room), null);
                                item4.addAffix("StartItem");
                                this.addFreeItemAt(room, n18, cy, item4, this.armory);
                            } else {
                                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "Cannot add the start random amulet", c: 16711680 });
                                var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
                            }}
                    case "StartBow":
                        if((!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).getPreset()!=CGPreset.GlassNinja)){
                            var item5: tool.InventItem = null;
                            var indexId: cdb.Types.IndexId<Dynamic, Dynamic>;
                            var list43: Array<Dynamic>;
                            var list44: Array<Dynamic>;
                            var list45: hl.NativeArray<Dynamic>;
                            var obj10: Dynamic;
                            var customGameData: CustomGameData;
                            var inventItems: hl.NativeArray<tool.InventItem>;
                            var list46: hl.NativeArray<Dynamic>;
                            var obj11: Dynamic;
                            var inventItems2: Array<tool.InventItem>;
                            var decisionElements2: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                            var decisionElement: tool.DecisionHelper.DecisionElement<Dynamic>;
                            var decisionElements3: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                            var decisionElement2: tool.DecisionHelper.DecisionElement<Dynamic>;
                            var value46: Float;
                            var decisionElements4: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                            var decisionElement3: tool.DecisionHelper.DecisionElement<Dynamic>;
                            var obj12: Dynamic;
                            var inventItem5: tool.InventItem;
                            var decisionElements5: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                            var decisionElement4: tool.DecisionHelper.DecisionElement<Dynamic>;
                            var decisionElements6: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                            var decisionElement5: tool.DecisionHelper.DecisionElement<Dynamic>;
                            var decisionElements7: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                            var decisionElement6: tool.DecisionHelper.DecisionElement<Dynamic>;
                            var obj13: Dynamic;
                            var rand2: Rand;
                            var value47: Float;
                            var value48: Float;
                            var value49: Float;
                            if(this.user!=null&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).itemIsLocked("RandomBow"))&&this.user.itemMeta.hasUnlockedItem("RandomBow")&&armoryCheck){
                                var all:Array<Rows.ItemRow2>=[];for(item13 in (cast Data.item.all:Array<Rows.ItemRow2>)){if(item13.droppable&&item13.group==5&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).itemIsLocked(item13.id))&&(owner.armory||!level.LootGen.isDualWeapon(item13)||(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null))&&(owner.user==null||owner.user.itemMeta.hasUnlockedItem(item13.id)||owner.lInfos.group==4)){{all.push(item13);}}}var allItems:Array<tool.InventItem>=[];for(ent in all)allItems.push(tool.InventItem.fromItem(ent.id,null));var chooser=new tool.DecisionHelper<tool.InventItem>(allItems);chooser.score(function(candidate)return !owner.isUnique(candidate)?-10.0:0.0);chooser.score(function(candidate)return owner.rseed.rand());item5=chooser.getBest();
                            }else if(armoryCheck)item5=tool.InventItem.fromItem("StartBow",null);
                            if (item5 != null) {
                                this.finalizeItem(item5, null, (null:Room), null);
                                item5.addAffix("StartItem");
                                this.addFreeItemAt(room, n18, cy, item5, null);
                            } else {
                                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "Cannot add the start random bow", c: 16711680 });
                                var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
                            }}
                    case "StartCC":
                        if(this.user!=null&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).itemIsLocked("RandomCC"))&&(this.user.itemMeta.hasUnlockedItem("RandomCC")||this.lInfos.group==4)&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).getPreset()!=CGPreset.GlassNinja)&&armoryCheck){
                            var all:Array<Rows.ItemRow2>=[];for(item16 in (cast Data.item.all:Array<Rows.ItemRow2>)){if(item16.droppable&&item16.group==4&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).itemIsLocked(item16.id))&&(owner.armory||!level.LootGen.isDualWeapon(item16)||(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null))&&(owner.user==null||owner.user.itemMeta.hasUnlockedItem(item16.id)||owner.lInfos.group==4)){var canDrop=function():Bool{ var enumParam3: String; var lInfosGroup: Int = owner.lInfos.group; if (lInfosGroup != 4) { return true; } for (regLoot in owner.regLoots) { var iKind: tool.InventItemKind; iKind = regLoot.i.kind; switch (iKind) { case Weapon(enumParam35): enumParam3 = enumParam35; case Active(enumParam36): enumParam3 = enumParam36; case Talisman(enumParam37): enumParam3 = enumParam37; case BagItem(enumParam38): enumParam3 = enumParam38; case __D_Passive: enumParam3 = null; case Consumable(enumParam39): enumParam3 = enumParam39; case PreciousLoot(enumParam40): enumParam3 = enumParam40; case Meta(enumParam41): enumParam3 = enumParam41; case Perk(enumParam42): enumParam3 = enumParam42; case Skin(enumParam43): enumParam3 = enumParam43; case Head(enumParam44): enumParam3 = enumParam44; case Aspect(enumParam45): enumParam3 = enumParam45; case BossRushStatueUnlock(enumParam46): enumParam3 = enumParam46; } if (enumParam3 == item16.id) { return false; } } return true;};if(canDrop()){all.push(item16);}}}var allItems:Array<tool.InventItem>=[];for(ent in all)allItems.push(tool.InventItem.fromItem(ent.id,null));var chooser=new tool.DecisionHelper<tool.InventItem>(allItems);chooser.score(function(candidate)return !owner.isUnique(candidate)?-10.0:0.0);chooser.score(function(candidate)return owner.rseed.rand());item=chooser.getBest();
                            if (item != null) {
                                this.finalizeItem(item, null, (null:Room), null);
                                item.addAffix("StartItem");
                                this.addFreeItemAt(room, n18, cy, item, null);
                            } else {
                                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "Cannot add the start random sword", c: 16711680 });
                                var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
                            }
                        }
                    case "StartShield":
                        if((!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).getPreset()!=CGPreset.GlassNinja)){
                            var item6: tool.InventItem = null;
                            var customGameData2: CustomGameData;
                            var cgPreset: CGPreset;
                            var indexId2: cdb.Types.IndexId<Dynamic, Dynamic>;
                            var list47: Array<Dynamic>;
                            var list48: Array<Dynamic>;
                            var list49: hl.NativeArray<Dynamic>;
                            var obj14: Dynamic;
                            var customGameData3: CustomGameData;
                            var inventItems3: hl.NativeArray<tool.InventItem>;
                            var list50: hl.NativeArray<Dynamic>;
                            var obj15: Dynamic;
                            var inventItems4: Array<tool.InventItem>;
                            var decisionElements8: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                            var decisionElement7: tool.DecisionHelper.DecisionElement<Dynamic>;
                            var decisionElements9: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                            var decisionElement8: tool.DecisionHelper.DecisionElement<Dynamic>;
                            var value4: Float;
                            var decisionElements: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                            var decisionElement9: tool.DecisionHelper.DecisionElement<Dynamic>;
                            var obj16: Dynamic;
                            var inventItem6: tool.InventItem;
                            var decisionElements10: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                            var decisionElement10: tool.DecisionHelper.DecisionElement<Dynamic>;
                            var decisionElements11: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                            var decisionElement11: tool.DecisionHelper.DecisionElement<Dynamic>;
                            var decisionElements12: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                            var decisionElement12: tool.DecisionHelper.DecisionElement<Dynamic>;
                            var obj17: Dynamic;
                            var rand3: Rand;
                            var value50: Float;
                            var value51: Float;
                            var value52: Float;
                            if(this.user!=null&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).itemIsLocked("RandomShield"))&&this.user.itemMeta.hasUnlockedItem("RandomShield")&&(this.lInfos.group!=4||((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).getPreset()!=CGPreset.GlassNinja)&&armoryCheck){
                                var all:Array<Rows.ItemRow2>=[];for(item18 in (cast Data.item.all:Array<Rows.ItemRow2>)){if(item18.droppable&&item18.group==6&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).itemIsLocked(item18.id))&&(owner.armory||!level.LootGen.isDualWeapon(item18)||(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null))&&(owner.user==null||owner.user.itemMeta.hasUnlockedItem(item18.id)||owner.lInfos.group==4)){{all.push(item18);}}}var allItems:Array<tool.InventItem>=[];for(ent in all)allItems.push(tool.InventItem.fromItem(ent.id,null));var chooser=new tool.DecisionHelper<tool.InventItem>(allItems);chooser.score(function(candidate)return !owner.isUnique(candidate)?-10.0:0.0);chooser.score(function(candidate)return owner.rseed.rand());item6=chooser.getBest();
                            }else if(armoryCheck)item6=tool.InventItem.fromItem("StartShield",null);
                            if (item6 != null) {
                                this.finalizeItem(item6, null, (null:Room), null);
                                item6.addAffix("StartItem");
                                this.addFreeItemAt(room, n18, cy, item6, null);
                            } else {
                                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "Cannot add the start random shield", c: 16711680 });
                                var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
                            }}
                }
            }
        }
        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
        level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + "FORGE UPGRADES & LEGENDARIES" + " ============================================================", c: 16777215 });
        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
        if (this.user != null) {
            var n22: Int;
            var customGameData4: CustomGameData;
            var obj9: Array<Float>;
            var value53: Float;
            var customGameData5: CustomGameData;
            var values: Array<Float>;
            var list51: hl.NativeArray<Dynamic>;
            var obj18: Dynamic;
            var rand4: Rand;
            var value54: Float;
            var n: Int;
            var ref: hl.Ref<Int>;
            var bytes: hl.Bytes;
            var str4: String;
            var str5: String;
            var str6: String;
            var str7: String;
            var str8: String;
            var ref2: hl.Ref<Int>;
            var bytes2: hl.Bytes;
            var str9: String;
            var str10: String;
            var ref3: hl.Ref<Int>;
            var bytes3: hl.Bytes;
            var str11: String;
            var value55: String;
            var value56: Float;
            var n23: Null<Int>;
            var n24: Null<Int>;
            var value57: Float;
            var value58: Float;
            var value59: Float;
            var value60: Float;
            var value61: Float;
            var value62: Float;
            var value63: Float;
            var value64: Float;
            var ref4: hl.Ref<Int>;
            var bytes4: hl.Bytes;
            var str12: String;
            var str13: String;
            var obj19: Dynamic;
            var lib: SpriteLib;
            var tile2: h2d.Tile;
            var n25: Null<Int>;
            var kind: tool.InventItemKind;
            var rand5: Rand;
            var obj20: Dynamic;
            var merchantData: MerchantData;
            var old: Int;
            if(this.user.itemMeta.f_getIngameLootRatio(1)>0.0||((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)&&((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).hasCustomForgePrct())){
                var maxUpLevelOnStartItems=this.user==null?1:this.user.br_getMaxUpLevelForStartItems();
                for(up in 1...this.user.itemMeta.f_getMaxUpgradeLevel()+1){
                    var r:Float;if((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)&&((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).prctForge[up-1]>=0.0)r=((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).prctForge[up-1];else r=this.user!=null?this.user.itemMeta.f_getIngameLootRatio(up):0.0;
                    if (r <= 0.0) {
                        continue;
                    }
                    var upLoots:Array<{var i:tool.InventItem;var r:Room;var tags:haxe.ds.StringMap<Dynamic>;}> = [];for(info33 in this.regLoots){if (info33.i.getUpgradeLevel() <= up && info33.i.canReceiveAffix("QualityUp") && !info33.i.hasAffix("Legendary") && !info33.i.hasAffix("Cursed") && !info33.i.hasTag("RustyItem") && !info33.i.hasTag("DualWeaponOffhand") && (maxUpLevelOnStartItems >= up || !info33.i.hasAffix("StartItem"))) {upLoots.push(info33);}}Lib.shuffleArray(upLoots,this.rseed.random);var n=Std.int(r*upLoots.length);
                    {var value55="Applying upgrade "+up+" ("+Lang.getRawItemUpgradeSuffix(up,false)+") to "+n+"/"+upLoots.length+" items (";
                        value56 = r * 100.0;
                        var digits:Null<Int>=1;if(digits==null)digits=2;var value14=cast(digits,Int);
                        if (value14 <= 0) {
                            value57 = (value56 > 0.0 ? value56 + 0.5 : (value56 < 0.0 ? value56 - 0.5 : 0.0));
                            var value3 = Std.int(value57);
                            value58 = value3;
                            value59 = value58;
                        } else {
                            var value61=Math.pow(10.0,value14);
                            value62 = value56 * value61;
                            value63 = (value62 > 0.0 ? value62 + 0.5 : (value62 < 0.0 ? value62 - 0.5 : 0.0));
                            var value3 = Std.int(value63);
                            value64 = value3;
                            value59 = value64 / value61;
                        }
                        var obj19:Dynamic=value55+value59+"%)";var noItem:tool.InventItem=null;var item7:h2d.Tile;var tile2=Assets.gameElements.getTile("itemUpgrade",up-1);var n25:Null<Int>=16773905;
                        if (n25 == null) {
                            n25 = 16777215;
                        }
                        var lastLog7=level.LootGen.LAST_LOG;
                        if(noItem!=null){
                            kind = noItem.kind;
                            switch (kind) {
                                case Weapon(enumParam4415):
                                    item7 = Assets.getItem(enumParam4415);
                                case Active(enumParam4416):
                                    item7 = Assets.getItem(enumParam4416);
                                case Talisman(enumParam4417):
                                    item7 = Assets.getItem(enumParam4417);
                                case BagItem(enumParam4418):
                                    item7 = Assets.getItem(enumParam4418);
                                case __D_Passive:
                                    item7 = null;
                                case Consumable(enumParam4419):
                                    item7 = Assets.getItem(enumParam4419);
                                case PreciousLoot(enumParam4420):
                                    item7 = Assets.getItem(enumParam4420);
                                case Meta(enumParam4421):
                                    item7 = Assets.getItem(enumParam4421);
                                case Perk(enumParam4422):
                                    item7 = Assets.getItem(enumParam4422);
                                case Skin(enumParam4423):
                                    item7 = Assets.getItem(enumParam4423);
                                case Head(enumParam4424):
                                    item7 = Assets.getItem(enumParam4424);
                                case Aspect(enumParam4425):
                                    item7 = Assets.getItem(enumParam4425);
                                case BossRushStatueUnlock(enumParam4426):
                                    item7 = Assets.getItem(enumParam4426);
                            }
                        } else {
                            item7 = tile2;
                        }
                        lastLog7.push({ icon: item7, str: Std.string(obj19), c: cast(n25, Int) });}
                    while(n>0&&upLoots.length>0){var l1:{var i:tool.InventItem;var r:Room;var tags:haxe.ds.StringMap<Dynamic>;}=this.rseed.arraySplice(upLoots);this.upgradeAndRerollItem(l1.i,up);for(s in this.shops)for(mi in s.m.items)if(mi.i==l1.i){var old=mi.p;mi.p=mi.i.getDefaultPriceWithAffixes();}
                        n--;
                    }
                }
            }
        }
        if(this.lFlags & (1 << (0:Int)) == 0 && (pr.Game.ME == null || pr.Game.ME.data.cgData == null || !pr.Game.ME.data.cgData.legendariesDisabled)) {
            this.generateLegendaries();
        }
        if(this.lFlags & (1 << (4:Int)) == 0){
            var gen:Null<Int>=null;var loot:Null<Int>=null;var game:Null<Int>=null;var n26:Null<Int>=0;var visual:Null<Int>=null;
            var lInfosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.lInfos.flagsProps;
            var flag7: Bool;
            if (gen != null) {
                flag7 = lInfosFlagsProps.genFlags & 1 << cast(gen, Int) != 0;
            } else {
                if (loot != null) {
                    flag7 = lInfosFlagsProps.lootFlags & 1 << cast(loot, Int) != 0;
                } else {
                    if (game != null) {
                        flag7 = lInfosFlagsProps.gameplayFlags & 1 << cast(game, Int) != 0;
                    } else {
                        if (n26 != null) {
                            flag7 = lInfosFlagsProps.metaFlags & 1 << cast(n26, Int) != 0;
                        } else {
                            if(visual!=null)flag7=lInfosFlagsProps.visualFlags & 1 << cast(visual,Int) != 0;else flag7=true;
                        }
                    }
                }
            }
            if (flag7) {
                this.initBossLevelGold();
            } else {
                this.initGold(lootRooms);
            }
        }
    }

    public function fillRoomLootsWithCursedChestContent(room: Room): Void {
        var content: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
        var item: tool.InventItem = this.pickAny(3, 2, 0);
        if (item != null) {
            this.finalizeItem(item, Std.int(cast 1), room, ["cursed", "colorless"]);
            if (item.canReceiveAffix("Colorless")) {
                item.addAffix("Colorless");
            }
            if (item.canReceiveAffix("Cursed")) {
                item.addAffix("Cursed");
            }
            if (item.canReceiveAffix("QualityUp")) {
                var n: Int = (this.user.br_hasDifficultyBonus() ? Std.int(cast 3) : Std.int(cast 2));
                this.upgradeAndRerollItem(item, n);
            }
            content.push(item);
        } else {
            level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "No item available for this cursed chest", c: 16711680 });
            if (null == null) {
                level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
            } else {
                level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
            }
        }
        var str2: String = (pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll ? "TwitchAnyUp" : (this.lInfos.group == 4 ? "AllUp" : "AnyUp"));
        var scroll: tool.InventItem = tool.InventItem.fromItem(str2, null);
        this.finalizeItem(scroll, null, room, ["cursed"]);
        content.push(scroll);
        if (this.lInfos.group != 4) {
            var rseed: Rand = this.rseed;
            var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
            rseed.seed = seed;
            if (((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < 0.25) {
                item = tool.InventItem.fromItem((this.lInfos.group == 4 ? "BigGemScore" : "HugeGem"), this.lootLevel);
                content.push(item);
                this.finalizeItem(item, null, room, ["cursed"]);
            } else {
                item = tool.InventItem.fromItem((this.lInfos.group == 4 ? "MediumGemScore" : "BigGem"), this.lootLevel);
                content.push(item);
                this.finalizeItem(item, null, room, ["cursed"]);
            }
        }
        room.loots.push(RoomLoot.Chest(content, false));
    }

    public function fillSpecificLoreRoomTemplateWithLoots(room: Room): Void {
        var item: tool.InventItem;
        var value: Float;
        var value2: Float;
        var roomRTemplate: String = room.rTemplate;
        switch (roomRTemplate) {
            case "TumulusSalleTresor":
                this.fillRoomLootsWithTreasureChestContent(room, null);
            case "TumulusSalleTresorLoot":
                var items: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
                items.push(this.pickAny(1, 0, 0));
                items.push(this.pickAny(1, 1, 0));
                items.push(this.pickAny(0, 1, 0));
                var rect: tool.CRect = room.getMarkerRect("SpecialEquipment", null);
                var value3: Float = 6 * (items.length - 1);
                var wid: Float = (value3 < 12.0 ? value3 : 12.0);
                var j: Int = 0;
                var n: Int = 0;
                while (true) {
                    if (n >= items.length) {
                        break;
                    }
                    item = items[n];
                    n++;
                    if (item == null) {
                        continue;
                    }
                    this.finalizeLegendaryItem(item, Std.int(cast 2), (null : level.Room), null);
                    value = Std.int(rect.cx + rect.wid * 0.5);
                    value2 = items.length - 1;
                    this.addFreeItemAt(room, Std.int(value - wid * 0.5 + wid * j / (value2 < 1.0 ? 1.0 : value2)), rect.cy + rect.hei - 1, item, true);
                    j++;
                }
        }
    }

    public function fillMandatoryLootsInLoreRooms(room: Room): Void {
        if (room.rTemplate == "DookuCastleMedusaTreasure") {
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                var cgData: CustomGameData = (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null);
                if (cgData.freeObjectDisabled) {
                    room.loots.push(RoomLoot.Chest([tool.InventItem.fromItem("PetrifiedKey", null)], false));
                } else {
                    this.fillRoomLootsWithTreasureChestContent(room, [tool.InventItem.fromItem("PetrifiedKey", null)]);
                }
            } else {
                this.fillRoomLootsWithTreasureChestContent(room, [tool.InventItem.fromItem("PetrifiedKey", null)]);
            }
        }
    }

    public function fillRoomLootsWithTreasureChestContent(room: Room, bonusItems: Array<tool.InventItem>): Void {
        if (pr.Game.ME != null && pr.Game.ME.isBossRush()) {
            var loots: Array<tool.InventItem> = pr.Game.ME.bossRush.getRewardLoots();
            room.loots.push(RoomLoot.Chest(loots, false));
        } else {
            var rseed2: Rand = this.rseed;
            var seed: Float = (rseed2.seed * 16807.0) % 2147483647.0;
            rseed2.seed = seed;
            var items: Array<tool.InventItem>;
            var n: Int;
            var i: Int;
            if (((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < 0.04 && this.lInfos.group != 4 && !this.isBank) {
                items = ([] : Array<tool.InventItem>);
                n = Std.int(cast 8);
                i = 0;
                while (i < n) {
                    i++;
                    items.push(tool.InventItem.fromItem("Cell", null));
                }
                if (bonusItems != null) {
                    items = cast items.concat(bonusItems);
                }
                room.loots.push(RoomLoot.Chest(items, true));
            } else {
                items = ([] : Array<tool.InventItem>);
                var item: tool.InventItem;
                item = this.pickAny(1, 1, 0);
                var c: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
                if (item == null && bonusItems == null) {
                    level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "No item available for this chest", c: 16711680 });
                    if (null == null) {
                        level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
                    } else {
                        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                        level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                    }
                    return;
                }
                if (this.isBank) {
                    items.push(tool.InventItem.fromItem("SpawnerGem", null));
                    items.push(tool.InventItem.fromItem("SpawnerGem", null));
                    items.push(tool.InventItem.fromItem("SpawnerGem", null));
                    items.push(tool.InventItem.fromItem("SpawnerGem", null));
                    items.push(tool.InventItem.fromItem("SpawnerGem", null));
                    items.push(tool.InventItem.fromItem("SpawnerGem", null));
                    items.push(tool.InventItem.fromItem("SpawnerGem", null));
                    items.push(tool.InventItem.fromItem("SpawnerGem", null));
                    items.push(tool.InventItem.fromItem("SpawnerGem", null));
                    items.push(tool.InventItem.fromItem("SpawnerGem", null));
                    items.push(tool.InventItem.fromItem("SpawnerGem", null));
                    items.push(tool.InventItem.fromItem("SpawnerGem", null));
                    items.push(tool.InventItem.fromItem("SpawnerGem", null));
                    items.push(tool.InventItem.fromItem("SpawnerGem", null));
                    items.push(tool.InventItem.fromItem("SpawnerGem", null));
                    items.push(tool.InventItem.fromItem("HugeGem", null));
                    if (item != null) {
                        this.finalizeItem(item, 2, room, ["treasure"]);
                        if (item.canReceiveAffix("Colorless")) {
                            item.addAffix("Colorless");
                        }
                    }
                } else {
                    if (item != null) {
                        this.finalizeItem(item, 1, room, ["treasure"]);
                    }
                }
                if (item != null) {
                    items.push(item);
                }
                if (bonusItems != null) {
                    items = cast items.concat(bonusItems);
                }
                var rseed3: Rand;
                rseed3 = this.rseed;
                var seed2: Float;
                seed2 = (rseed3.seed * 16807.0) % 2147483647.0;
                rseed3.seed = seed2;
                if (((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 < 0.15 && this.lInfos.group != 4 || this.isBank) {
                    if (this.isBank) {
                        if (Data.truelle == null) {
                            c = null;
                        } else {
                            c = Data.truelle.byId.get("U28_BankTreasureChest");
                        }
                        var cValue2: Float;
                        if (c == null) {
                            cValue2 = 0.0;
                        } else {
                            var cValue: Dynamic;
                            cValue = c.value1;
                            if (cValue == null) {
                                cValue2 = 0.0;
                            } else {
                                var typeof: Type.ValueType;
                                typeof = Type.typeof(cValue);
                                switch (typeof) {
                                    case TInt, TFloat:
                                        cValue2 = cast(cValue, Float);
                                    case TBool:
                                        cValue2 = (cast(cValue, Bool) == true ? 1.0 : 0.0);
                                    case TClass(var44):
                                        if (var44 != hl.types.ArrayBase) {
                                            if (var44 != String) {
                                                cValue2 = 0.0;
                                            } else {
                                                var cValue3: String = (cValue == null ? null : Std.string(cValue));
                                                cValue2 = cast(Std.parseInt("0x" + cValue3.substr(1, 999)), Int);
                                            }
                                        } else {
                                            var cValue4: Array<Float>;
                                            cValue4 = cValue;
                                            var rangeRng: libs.Rand = null;
                                            if (cValue4.length == 1) {
                                                if (Cdb.NO_RANDOM) {
                                                    cValue2 = cValue4[0];
                                                } else {
                                                    var cValue5: Float;
                                                    cValue5 = cValue4[0];
                                                    var value: Float;
                                                    if (rangeRng == null) {
                                                        value = 0.9 + Math.random() * 0.20000000000000007;
                                                    } else {
                                                        var seed3: Float;
                                                        seed3 = (rangeRng.seed * 16807.0) % 2147483647.0;
                                                        rangeRng.seed = seed3;
                                                        value = 0.9 + ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                                    }
                                                    var value2: Float;
                                                    value2 = cValue5 * value;
                                                    var value3: Float = (Type.typeof(cValue4[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                                                    cValue2 = value3;
                                                }
                                            } else {
                                                if (rangeRng == null) {
                                                    var cValue6: Float;
                                                    cValue6 = cValue4[0];
                                                    var rangeUpper: Float = cValue4[1];
                                                    cValue2 = cValue6 + Math.random() * (rangeUpper - cValue6);
                                                } else {
                                                    var cValue7: Float;
                                                    cValue7 = cValue4[0];
                                                    var seed4: Float;
                                                    seed4 = (rangeRng.seed * 16807.0) % 2147483647.0;
                                                    rangeRng.seed = seed4;
                                                    cValue2 = cValue7 + ((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0 * (cValue4[1] - cValue7);
                                                }
                                            }
                                        }
                                    default:
                                        cValue2 = 0.0;
                                }
                            }
                        }
                        n = Std.int(cValue2);
                    } else {
                        n = Std.int(cast 5);
                    }
                    i = 0;
                    while (i < n) {
                        i++;
                        items.push(tool.InventItem.fromItem("Cell", null));
                    }
                }
                room.loots.push(RoomLoot.Chest(items, false));
            }
        }
    }

    public function upgradeAndRerollItem(i: tool.InventItem, upLevel: Int, upgradePaired: Bool = true): Void {
        if (upLevel <= 0 || i.hasAffix("Legendary")) {
            return;
        }
        var keptAffixes: Array<String> = ([] : Array<String>);
        for (k in (cast i.affixes : Array<String>)) {
            var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic>;
            dataAffix = Data.affix;
            var byId: haxe.ds.StringMap<Dynamic>;
            byId = dataAffix.byId;
            if ((cast byId.get(k) : Rows.AffixRow).keepOnReroll) {
                keptAffixes.push(k);
            }
        }
        this.itemGen.generateStats(i, this.user, upLevel, false, i.hasAffix("Colorless"), keptAffixes);
        for (a in keptAffixes) {
            if (a == "CantPutInBackpack") {
                i.addAffix(a, true);
            } else {
                i.addAffix(a);
            }
        }
        if (upgradePaired && i.get_pairedItem() != null) {
            this.upgradeAndRerollItem(i.get_pairedItem(), upLevel, false);
        }
        for (s in this.shops) {
            for (mi in (cast s.m.items : Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>)) {
                if (mi.i == i) {
                    var old: Int;
                    old = mi.p;
                    mi.p = mi.i.getDefaultPriceWithAffixes();
                }
            }
        }
    }

    public function initMoneyDoor(r: Room, i: tool.InventItem, gold: Float, curse: Int, compensate: Null<Float> = 0.0): Float {
        var p: Int = Const.prettifyPrice(gold);
        r.genData.doorCost = p;
        r.genData.doorCurse = curse;
        var compensate2: Float = cast(compensate, Float);
        var clamped: Float = compensate2 < 0.0 ? 0.0 : (compensate2 > 1.0 ? 1.0 : compensate2);
        compensate = clamped;
        return p * cast(compensate, Float);
    }

    public function getFirstFreeItemDataIn(r: Room): tool.InventItem {
        for (l in r.loots) {
            var y: Int;
            var x: Int;
            switch ((l : RoomLoot)) {
                case FreeItem(enumParam20, enumParam19, i, _):
                    y = enumParam19;
                    x = enumParam20;
                    return i;
                case FreeBlueprint(enumParam22, enumParam21, k, _):
                    y = enumParam21;
                    x = enumParam22;
                    return tool.InventItem.fromItem(k, null);
                default:
            }
        }
        return null;
    }

    public function pickHealing(chanceSmall: Int, chanceLarge: Int, canBeInfected: Bool): tool.InventItem {
        var rlist: RandList = new RandList(this.rseed.random, cast null);
        rlist.add(tool.InventItem.fromItem(level.LootGen.getSmallHealingKind(), 1), chanceSmall);
        rlist.add(tool.InventItem.fromItem(level.LootGen.getLargeHealingKind(), 1), chanceLarge);
        var i: tool.InventItem = rlist.draw(null);
        if (this.user.br_hasInfection()) {
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null).prctOfInfectedFood >= 0.0) {
            var flag: Bool;
            if (canBeInfected) {
                var rseed: Rand;
                rseed = this.rseed;
                var seed: Float;
                seed = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = seed;
                var value: Float;
                value = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0;
                var cgData: CustomGameData;
                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                    cgData = pr.Game.ME.data.cgData;
                } else {
                    cgData = null;
                }
                flag = value < cgData.prctOfInfectedFood;
            } else {
                flag = false;
            }
            if (flag) {
                i.addAffix("InfectedFood", true);
            } else {
                var propsPrct: Float;
                propsPrct = cast((cast Data.affix.byId.get("CleanFood") : Rows.AffixRow).props.prct, Float);
                if (propsPrct > 0.0) {
                    i.addAffix("CleanFood", true);
                }
            }
            } else {
                var rseed3: Rand = this.rseed;
                var seed2: Float = (rseed3.seed * 16807.0) % 2147483647.0;
                rseed3.seed = seed2;
                var r: Float = ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0;
                if (canBeInfected && r < cast((cast Data.truelle.byId.get("InfectedFoodChance") : { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; }).value0, Float)) {
                    i.addAffix("InfectedFood", true);
                } else {
                    var prct: Float = cast((cast Data.affix.byId.get("CleanFood") : Rows.AffixRow).props.prct, Float);
                    if (prct > 0.0) {
                        i.addAffix("CleanFood", true);
                    }
                }
            }
        }
        return i;
    }

    public function isTrapRoom(map: LevelMap, cx: Int, cy: Int): Bool {
        var r: Room = map.getRoomAt(cx, cy);
        if (r == null) {
            throw 'No room at $cx,$cy';
        }
        return r.rType == "Trap_1" || r.rType == "Trap_2" || r.rType == "Trap_3";
    }

    public function getNewRandItemInGroup(prevIi: tool.InventItem, mainTier: String): tool.InventItem {
        var self = this;
        var all: Array<Rows.ItemRow2> = ([] : Array<Rows.ItemRow2>);
        for (item2 in (cast (cast (Data.item.all)) : Array<Rows.ItemRow2>)) {
            var flag: Bool;
            if (item2.droppable) {
                var group: Int = item2.group;
                if (prevIi._itemData == null) {
                    var enumParam:String;                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var prevIiKind: tool.InventItemKind = prevIi.kind;
                    switch (prevIiKind) {
                        case Weapon(enumParam259):
                            enumParam = enumParam259;
                        case Active(enumParam260):
                            enumParam = enumParam260;
                        case Talisman(enumParam261):
                            enumParam = enumParam261;
                        case BagItem(enumParam262):
                            enumParam = enumParam262;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam263):
                            enumParam = enumParam263;
                        case PreciousLoot(enumParam264):
                            enumParam = enumParam264;
                        case Meta(enumParam265):
                            enumParam = enumParam265;
                        case Perk(enumParam266):
                            enumParam = enumParam266;
                        case Skin(enumParam267):
                            enumParam = enumParam267;
                        case Head(enumParam268):
                            enumParam = enumParam268;
                        case Aspect(enumParam269):
                            enumParam = enumParam269;
                        case BossRushStatueUnlock(enumParam270):
                            enumParam = enumParam270;
                    }
                    prevIi._itemData = dataItem.byId.get(enumParam);
                }
                flag = group == prevIi._itemData.group;
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                var enumParam:String;            var prevIiKind2: tool.InventItemKind = prevIi.kind;
                switch (prevIiKind2) {
                    case Weapon(enumParam271):
                        enumParam = enumParam271;
                    case Active(enumParam272):
                        enumParam = enumParam272;
                    case Talisman(enumParam273):
                        enumParam = enumParam273;
                    case BagItem(enumParam274):
                        enumParam = enumParam274;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam275):
                        enumParam = enumParam275;
                    case PreciousLoot(enumParam276):
                        enumParam = enumParam276;
                    case Meta(enumParam277):
                        enumParam = enumParam277;
                    case Perk(enumParam278):
                        enumParam = enumParam278;
                    case Skin(enumParam279):
                        enumParam = enumParam279;
                    case Head(enumParam280):
                        enumParam = enumParam280;
                    case Aspect(enumParam281):
                        enumParam = enumParam281;
                    case BossRushStatueUnlock(enumParam282):
                        enumParam = enumParam282;
                }
                flag2 = item2.id != enumParam;
            } else {
                flag2 = false;
            }
            if (flag2 && !(pr.Game.ME != null && pr.Game.ME.data.cgData != null && (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null).itemIsLocked(item2.id)) && (item2.tier1 == mainTier || item2.tier2 == mainTier) && (self.user.itemMeta.hasUnlockedItem(item2.id) || self.lInfos.group == 4)) all.push(item2);
        }
        var allItems: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
        for (item3 in (cast all : Array<Rows.ItemRow2>)) {
            allItems.push(tool.InventItem.fromItem(item3.id, null));
        }
        var dh: tool.DecisionHelper<tool.InventItem> = new tool.DecisionHelper<tool.InventItem>((cast allItems : Array<tool.InventItem>));
        for (i in 0...dh.elementsCount) {
            if (!dh.all[i].out) {
                var all2: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i];
                all2.score += (!self.isUnique(dh.all[i].item) ? -10.0 : 0.0);
            }
        }
        for (i2 in 0...dh.elementsCount) {
            if (!dh.all[i2].out) {
                var all3: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i2];
                var unusedItem:tool.InventItem = dh.all[i2].item;
                var rseed: Rand = self.rseed;
                var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = seed;
                all3.score += ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0;
            }
        }
        var item: tool.InventItem = dh.getBest();
        if (item != null) {
            this.finalizeItem(item, (null:Null<Int>), (null:Room), (null:Array<String>));
            if (this.user != null) {
                var maxUpLevelOnStartItems: Int;
                var customGameData: CustomGameData;
                var value: Float;
                var cgData: CustomGameData;
                var r: Float;
                if (this.user.itemMeta.f_getIngameLootRatio(1) > 0.0 || (pr.Game.ME != null && pr.Game.ME.data.cgData != null && (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null).hasCustomForgePrct())) {
                    if (this.user == null) {
                        maxUpLevelOnStartItems = 1;
                    } else {
                        maxUpLevelOnStartItems = this.user.br_getMaxUpLevelForStartItems();
                    }
                    for (up in (1:Int)...4) {
                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null).prctForge[up - 1] >= 0.0) {
                            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                cgData = pr.Game.ME.data.cgData;
                            } else {
                                cgData = null;
                            }
                            r = cgData.prctForge[up - 1];
                        } else {
                            if (this.user != null) {
                                r = this.user.itemMeta.f_getIngameLootRatio(up);
                            } else {
                                r = 0.0;
                            }
                        }
                        if (r < Math.random()) {
                            this.upgradeAndRerollItem(item, up);
                            break;
                        }
                    }
                }
            }
            item.addAffix("StartItem");
            return item;
        } else { return null; }
    }

    public function updateGlassNinjaItem(prevIi: tool.InventItem, mainTier: String): tool.InventItem {
        var id: String;
        switch (prevIi.kind) {
            case Weapon(v):
                id = v;
            case Active(v):
                id = v;
            case Talisman(v):
                id = v;
            case BagItem(v):
                id = v;
            case __D_Passive:
                id = null;
            case Consumable(v):
                id = v;
            case PreciousLoot(v):
                id = v;
            case Meta(v):
                id = v;
            case Perk(v):
                id = v;
            case Skin(v):
                id = v;
            case Head(v):
                id = v;
            case Aspect(v):
                id = v;
            case BossRushStatueUnlock(v):
                id = v;
        }
        var item: tool.InventItem = tool.InventItem.fromItem(id, null);
        if (item != null) {
            this.finalizeItem(item, null, (null : Null<Bool>), null, null);
            if (this.user != null) {
                if (this.user.itemMeta.f_getIngameLootRatio(1) > 0.0 || (pr.Game.ME != null && pr.Game.ME.data.cgData != null && (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null).hasCustomForgePrct())) {
                    var maxUpLevelOnStartItems: Int = this.user == null ? 1 : this.user.br_getMaxUpLevelForStartItems();
                    for (up in 1...4) {
                        var r: Float;
                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null).prctForge[up - 1] >= 0.0) {
                            r = (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null).prctForge[up - 1];
                        } else {
                            r = this.user != null ? this.user.itemMeta.f_getIngameLootRatio(up) : 0.0;
                        }
                        if (r < Math.random()) {
                            this.upgradeAndRerollItem(item, up);
                            break;
                        }
                    }
                }
            }
        } else {
            return null;
        }
        item.addAffix("StartItem");
        return item;
    }

    public function customStartEquipment(id: String, upLevel: Int, dualWeaponBase: tool.InventItem): tool.InventItem {
        var enumParam: String;
        var item: tool.InventItem = tool.InventItem.fromItem(id, null);
        item.setItemLevel(this.lootLevel);
        if (item.hasTag("DualWeaponBase")) {
            if (item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var itemKind: tool.InventItemKind;
                itemKind = item.kind;
                switch (itemKind) {
                    case Weapon(enumParam48):
                        enumParam = enumParam48;
                    case Active(enumParam49):
                        enumParam = enumParam49;
                    case Talisman(enumParam50):
                        enumParam = enumParam50;
                    case BagItem(enumParam51):
                        enumParam = enumParam51;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam52):
                        enumParam = enumParam52;
                    case PreciousLoot(enumParam53):
                        enumParam = enumParam53;
                    case Meta(enumParam54):
                        enumParam = enumParam54;
                    case Perk(enumParam55):
                        enumParam = enumParam55;
                    case Skin(enumParam56):
                        enumParam = enumParam56;
                    case Head(enumParam57):
                        enumParam = enumParam57;
                    case Aspect(enumParam58):
                        enumParam = enumParam58;
                    case BossRushStatueUnlock(enumParam59):
                        enumParam = enumParam59;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            var otherItem: tool.InventItem = this.customStartEquipment(item._itemData.commonProps.item, upLevel, item);
            item.setPairedItem(otherItem);
        } else {
            if (dualWeaponBase != null) {
                item.setPairedItem(dualWeaponBase);
            }
        }
        this.itemGen.generateStats(item, this.user, upLevel, (null : Array<String>));
        item.addAffix("StartItem");
        return item;
    }

    public function addGoldChestIn(r: Room, gold: Int): Bool {
        if (r != null && gold > 0) {
            var pt: tool.CPoint = this.pickLootPointIn(r);
            if (pt == null) {
                var obj: Dynamic;
                obj = "Failed to add gold nugget in " + Std.string(r);
                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + Std.string(obj), c: 16711680 });
                if (null == null) {
                    level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
                } else {
                    level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                    level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                    level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                }
                return false;
            }
            r.loots.push(RoomLoot.GoldNugget(pt.cx, pt.cy, gold));
            if (!this.occupiedRooms.exists(r)) {
                this.occupiedRooms.set(r, 1);
            } else {
                this.occupiedRooms.set(r, cast(this.occupiedRooms.get(r), Int) + 1);
            }
            return true;
        }
        level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "Tried to add gold nugget in null room", c: 16711680 });
        if (null == null) {
            level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
        } else {
            level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
            level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
            level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
        }
        return false;
    }

    public function addItemInHiddenBlockInRoom(i: tool.InventItem, r: Room): Bool {
        var rBlockSpots: Array<{ var pf: Platform; var pt: tool.CPoint; }> = ([] : Array<{ var pf: Platform; var pt: tool.CPoint; }>);
        for (hiddenBlockSpot in this.hiddenBlockSpots) {
            var pfLMap: LevelMap;
            pfLMap = hiddenBlockSpot.pf.lMap;
            var ptCx: Int;
            ptCx = hiddenBlockSpot.pt.cx;
            var ptCy: Int;
            ptCy = hiddenBlockSpot.pt.cy;
            var cellToRoom: Int = (ptCx >= 0 && ptCx < pfLMap.wid && ptCy >= 0 && ptCy < pfLMap.hei ? pfLMap.cellToRoom[ptCx + ptCy * pfLMap.wid] : -1);
            if (cellToRoom == r.id) {
                rBlockSpots.push(hiddenBlockSpot);
            }
        }
        return this.addItemInHiddenBlock(i, rBlockSpots) != null;
    }

    public function addItemInHiddenBlock(i: tool.InventItem, filteredSpots: Array<{ var pf: Platform; var pt: tool.CPoint; }>): Room {
        var hasForcedSubset: Bool = filteredSpots != null;
        if (filteredSpots == null) {
            filteredSpots = cast this.hiddenBlockSpots;
        }
        while (filteredSpots.length > 0) {
            var s: { var pf: Platform; var pt: tool.CPoint; } = this.rseed.arraySplice((cast filteredSpots : Array<Dynamic>));
            var lMap: LevelMap = s.pf.lMap;
            var sPf2: Platform = s.pf;
            var ptCx2: Int = s.pt.cx;
            var sPf: Platform = s.pf;
            var n: Int = (s.pt.cx < Std.int(sPf.left + sPf.wid * 0.5) ? 1 : -1);
            if (sPf2.occupations != null && sPf2.occupations.exists(ptCx2 + n - sPf2.left)) {
                continue;
            }
            var r: Room;
            r = lMap.getRoomAt(s.pt.cx, s.pt.cy);
            if (r == null) {
                var obj: Dynamic = 'invalid hiddenBlock spot ${s.pt.cx},${s.pt.cy} for ${Std.string(i)}';
                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> WARNING: " + Std.string(obj), c: 12658701 });
            } else {
                var pfLMap: LevelMap = s.pf.lMap;
                var n2: Int = s.pt.cx - 1;
                var ptCy: Int = s.pt.cy;
                var flag: Bool = (n2 >= 0 && n2 < pfLMap.wid && ptCy >= 0 && ptCy < pfLMap.hei ? pfLMap.collisions[n2 + ptCy * pfLMap.wid] & 1 != 0 : true);
                var inGround: Bool;
                if (flag) {
                    var pfLMap2: LevelMap;
                    pfLMap2 = s.pf.lMap;
                    var n3: Int;
                    n3 = s.pt.cx + 1;
                    var ptCy2: Int;
                    ptCy2 = s.pt.cy;
                    inGround = pfLMap2.hasColl(n3, ptCy2);
                } else {
                    inGround = false;
                }
                var dir: Int;
                if (inGround) {
                    dir = 0;
                } else {
                    var sPf3: Platform;
                    sPf3 = s.pf;
                    dir = (s.pt.cx < Std.int(sPf3.left + sPf3.wid * 0.5) ? 1 : -1);
                }
                var x: Int = s.pt.cx;
                var y: Int = s.pt.cy;
                var occupCells: haxe.ds.IntMap<Bool> = cast this.occupiedCells.get(lMap);
                var flag2: Bool;
                if (!inGround) {
                    if (!occupCells.exists(x + y * lMap.wid)) {
                        var rseed: Rand;
                        rseed = this.rseed;
                        var seed: Float;
                        seed = (rseed.seed * 16807.0) % 2147483647.0;
                        rseed.seed = seed;
                        flag2 = ((Std.int(seed) & 1073741823) : Int) % 2 == 0 && !occupCells.exists(x + (y - 1) * lMap.wid);
                    } else {
                        flag2 = true;
                    }
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    y--;
                }
                occupCells.set(x + y * lMap.wid, true);
                s.pf.addOccupation(s.pt.cx + dir, null);
                r.loots.push(RoomLoot.HiddenBlock(s.pt.cx, y, dir, i));
                var tmp: Array<{ var pf: Platform; var pt: tool.CPoint; }> = ([] : Array<{ var pf: Platform; var pt: tool.CPoint; }>);
                for (spot in this.hiddenBlockSpots) {
                    var flag3: Bool;
                    if (spot != s) {
                        var pt2: tool.CPoint = spot.pt;
                        var otherPt: tool.CPoint = null;
                        var ptCx: Null<Float> = (s.pt.cx : Float);
                        var value: Float;
                        if (otherPt != null) {
                            var cx2: Float;
                            cx2 = pt2.cx;
                            var cy3: Float;
                            cy3 = pt2.cy;
                            var cx3: Float;
                            cx3 = otherPt.cx;
                            var cy2: Float;
                            cy2 = otherPt.cy;
                            value = Math.sqrt((cx2 - cx3) * (cx2 - cx3) + (cy3 - cy2) * (cy3 - cy2));
                        } else {
                            var cx4: Float;
                            cx4 = pt2.cx;
                            var cy4: Float;
                            cy4 = pt2.cy;
                            var ptCx4: Float;
                            ptCx4 = cast(ptCx, Float);
                            var value2: Float;
                            value2 = y;
                            value = Math.sqrt((cx4 - ptCx4) * (cx4 - ptCx4) + (cy4 - value2) * (cy4 - value2));
                        }
                        flag3 = value > 7.0;
                    } else {
                        flag3 = false;
                    }
                    if (flag3) {
                        tmp.push(spot);
                    }
                }
                if (tmp.length >= 10) {
                    this.hiddenBlockSpots = tmp;
                } else {
                    var tmp2: Array<{ var pf: Platform; var pt: tool.CPoint; }> = ([] : Array<{ var pf: Platform; var pt: tool.CPoint; }>);
                    for (spot2 in this.hiddenBlockSpots) {
                        var flag4: Bool;
                        if (spot2 != s) {
                            var pt3: tool.CPoint = spot2.pt;
                            var otherPt2: tool.CPoint = null;
                            var ptCx3: Null<Float> = (s.pt.cx : Float);
                            var value3: Float;
                            if (otherPt2 != null) {
                                var cx5: Float;
                                cx5 = pt3.cx;
                                var cy5: Float;
                                cy5 = pt3.cy;
                                var cx6: Float;
                                cx6 = otherPt2.cx;
                                var cy6: Float;
                                cy6 = otherPt2.cy;
                                value3 = Math.sqrt((cx5 - cx6) * (cx5 - cx6) + (cy5 - cy6) * (cy5 - cy6));
                            } else {
                                var cx7: Float;
                                cx7 = pt3.cx;
                                var cy7: Float;
                                cy7 = pt3.cy;
                                var ptCx5: Float;
                                ptCx5 = cast(ptCx3, Float);
                                var value4: Float;
                                value4 = y;
                                value3 = Math.sqrt((cx7 - ptCx5) * (cx7 - ptCx5) + (cy7 - value4) * (cy7 - value4));
                            }
                            flag4 = value3 > 3.0;
                        } else {
                            flag4 = false;
                        }
                        if (flag4) {
                            tmp2.push(spot2);
                        }
                    }
                    if (tmp2.length >= 10) {
                        this.hiddenBlockSpots = tmp2;
                    }
                }
                return r;
            }
        }
        level.LootGen.LAST_LOG.push({ icon: null, str: " >>> WARNING: " + Std.string("no more hiddenBlockSpot available" + (hasForcedSubset ? " (using forced spot subset)" : "")), c: 12658701 });
        level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "ERROR: no room for it anywhere :(", c: 16711680 });
        if (null == null) {
            level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
        } else {
            level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
            level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + null + " ============================================================" , c: 16777215 });
            level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
        }
        return null;
    }

    public function addItemInHiddenBlockAt(map: LevelMap, i: tool.InventItem, cx: Int, cy: Int): Void {
        var r: Room = map.getRoomAt(cx, cy);
        var dir: Int = (map.hasColl(cx + 1, cy) ? -1 : 1);
        var n: Int = cx - 1;
        var hasColl: Bool;
        if (!(map.hasColl(n, cy + 1))) {
            var n2: Int = cx - 1;
            hasColl = map.hasColl(n2, cy + 2);
        } else {
            hasColl = true;
        }
        if (hasColl) {
            dir = -1;
        }
        r.loots.push(RoomLoot.HiddenBlock(cx, cy, dir, i));
    }

    public function addBlueprintAt(map: LevelMap, cx: Int, cy: Int, k: String, freeItemAsAlt: Bool, noAlt: Bool): Void {
        var r: Room = map.getRoomAt(cx, cy);
        var alt: tool.InventItem = null;
        if (!noAlt) {
            var pickAny: tool.InventItem;
            if (freeItemAsAlt) {
                pickAny = this.pickAny(3, 4, 0);
                alt = pickAny;
            } else {
                var gems: RandList;
                gems = new RandList(this.rseed.random, cast null);
                gems.add("SmallGem", 5);
                gems.add("MediumGem", 10);
                pickAny = tool.InventItem.fromItem(gems.draw(null), null);
                alt = pickAny;
            }
            if (alt == null) {
                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + Std.string("No alt item for blueprint " + k), c: 16711680 });
                var section: String = null;
                if (section == null) {
                    level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
                } else {
                    level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                    level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + section + " ============================================================", c: 16777215 });
                    level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                }
                return;
            }
            this.finalizeItem(pickAny, null, r, ["LdMinor"]);
        }
        map.addPlatformOccupation(cx, cy, null);
        var obj: Dynamic = 'Free blueprint: $k (altItem=${Std.string(freeItemAsAlt && !noAlt)}) alt=${Std.string(alt)}';
        var noIcon: h2d.Tile = null;
        var n: Null<Int> = 5329407;
        if (n == null) {
            n = 16777215;
        }
        var lastLog: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }> = cast level.LootGen.LAST_LOG;
        var item: h2d.Tile;
        if (alt != null) {
            var altKind: tool.InventItemKind = alt.kind;
            switch (altKind) {
                case Weapon(enumParam143):
                    item = Assets.getItem(enumParam143);
                case Active(enumParam144):
                    item = Assets.getItem(enumParam144);
                case Talisman(enumParam145):
                    item = Assets.getItem(enumParam145);
                case BagItem(enumParam146):
                    item = Assets.getItem(enumParam146);
                case __D_Passive:
                    item = null;
                case Consumable(enumParam147):
                    item = Assets.getItem(enumParam147);
                case PreciousLoot(enumParam148):
                    item = Assets.getItem(enumParam148);
                case Meta(enumParam149):
                    item = Assets.getItem(enumParam149);
                case Perk(enumParam150):
                    item = Assets.getItem(enumParam150);
                case Skin(enumParam151):
                    item = Assets.getItem(enumParam151);
                case Head(enumParam152):
                    item = Assets.getItem(enumParam152);
                case Aspect(enumParam153):
                    item = Assets.getItem(enumParam153);
                case BossRushStatueUnlock(enumParam154):
                    item = Assets.getItem(enumParam154);
            }
        } else {
            item = noIcon;
        }
        lastLog.push({ icon: item, str: Std.string(obj), c: cast(n, Int) });
        map.addPlatformOccupation(cx, cy, 1);
        r.loots.push(RoomLoot.FreeBlueprint(cx, cy, k, alt));
    }

    public function hasItemAt(r: Room, ccx: Int, ccy: Int): Bool {
        for (e in r.loots) {
            var cy: Int;
            var cx: Int;
            switch ((e : RoomLoot)) {
                case GoldNugget(enumParam36, enumParam35, _):
                    cy = enumParam35;
                    cx = enumParam36;
                    if (enumParam36 == ccx && enumParam35 == ccy) {
                        return true;
                    }
                    continue;
                case FreeItem(enumParam38, enumParam37, _, _):
                    cy = enumParam37;
                    cx = enumParam38;
                    if (enumParam38 == ccx && enumParam37 == ccy) {
                        return true;
                    }
                    continue;
                case FreeBlueprint(enumParam40, enumParam39, _, _):
                    cy = enumParam39;
                    cx = enumParam40;
                    if (enumParam40 == ccx && enumParam39 == ccy) {
                        return true;
                    }
                    continue;
                case Chest(_, _):
                case LoreEventGlobalDrop(_):
                case LoreEventExaminableDrop(_, _):
                case HiddenBlock(enumParam42, enumParam41, _, _):
                    cy = enumParam41;
                    cx = enumParam42;
                    if (enumParam42 == ccx && enumParam41 == ccy) {
                        return true;
                    }
                    continue;
                case Cells(_):
                case LegendaryAltar(_, _, _):
            }
        }
        return false;
    }

    public function addFreeItemAt(r: Room, cx: Int, cy: Int, i: tool.InventItem, onAltar: Null<Bool> = false): Void {
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind2: tool.InventItemKind;
        var flag: Bool;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind3: tool.InventItemKind;
        var tierColor: Int;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind4: tool.InventItemKind;
        var tier: { var color: Int; var icon: Rows.ItemRowIcon; var id: String; };
        var options: Options;
        var options2: Options;
        var tierColor2: Null<Int>;
        if (r == null) {
            var obj: Dynamic = 'Null room at $cx,$cy for ${Std.string(i)}';
            level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + Std.string(obj), c: 16711680 });
            var section: String = null;
            if (section == null) {
                level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
            } else {
                level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + section + " ============================================================", c: 16777215 });
                level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
            }
            return;
        }
        r.map.addPlatformOccupation(cx, cy, 2);
        if (this.hasItemAt(r, cx, cy)) {
            var obj2: Dynamic = 'Already have an item in ${Std.string(r)} (tried adding ${Std.string(i)})';
            level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + Std.string(obj2), c: 16711680 });
            var section: String = null;
            if (section == null) {
                level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
            } else {
                level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + section + " ============================================================", c: 16777215 });
                level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
            }
        }
        r.map.addPlatformOccupation(cx, cy, 1);
        var obj3: Dynamic = i.toString();
        var noIcon: h2d.Tile = null;
        if (i._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind: tool.InventItemKind = i.kind;
            var enumParam: String;
            switch (iKind) {
                case Weapon(enumParam275):
                    enumParam = enumParam275;
                case Active(enumParam276):
                    enumParam = enumParam276;
                case Talisman(enumParam277):
                    enumParam = enumParam277;
                case BagItem(enumParam278):
                    enumParam = enumParam278;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam279):
                    enumParam = enumParam279;
                case PreciousLoot(enumParam280):
                    enumParam = enumParam280;
                case Meta(enumParam281):
                    enumParam = enumParam281;
                case Perk(enumParam282):
                    enumParam = enumParam282;
                case Skin(enumParam283):
                    enumParam = enumParam283;
                case Head(enumParam284):
                    enumParam = enumParam284;
                case Aspect(enumParam285):
                    enumParam = enumParam285;
                case BossRushStatueUnlock(enumParam286):
                    enumParam = enumParam286;
            }
            i._itemData = dataItem.byId.get(enumParam);
        }
        if (i._itemData.tier1 == null) {
            if (i._itemData == null) {
                dataItem2 = Data.item;
                iKind2 = i.kind;
                var enumParam: String;
                switch (iKind2) {
                    case Weapon(enumParam287):
                        enumParam = enumParam287;
                    case Active(enumParam288):
                        enumParam = enumParam288;
                    case Talisman(enumParam289):
                        enumParam = enumParam289;
                    case BagItem(enumParam290):
                        enumParam = enumParam290;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam291):
                        enumParam = enumParam291;
                    case PreciousLoot(enumParam292):
                        enumParam = enumParam292;
                    case Meta(enumParam293):
                        enumParam = enumParam293;
                    case Perk(enumParam294):
                        enumParam = enumParam294;
                    case Skin(enumParam295):
                        enumParam = enumParam295;
                    case Head(enumParam296):
                        enumParam = enumParam296;
                    case Aspect(enumParam297):
                        enumParam = enumParam297;
                    case BossRushStatueUnlock(enumParam298):
                        enumParam = enumParam298;
                }
                i._itemData = dataItem2.byId.get(enumParam);
            }
            flag = i._itemData.tier2 != null;
        } else {
            flag = true;
        }
        if (flag) {
            if (i._itemData == null) {
                dataItem3 = Data.item;
                iKind3 = i.kind;
                var enumParam: String;
                switch (iKind3) {
                    case Weapon(enumParam299):
                        enumParam = enumParam299;
                    case Active(enumParam300):
                        enumParam = enumParam300;
                    case Talisman(enumParam301):
                        enumParam = enumParam301;
                    case BagItem(enumParam302):
                        enumParam = enumParam302;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam303):
                        enumParam = enumParam303;
                    case PreciousLoot(enumParam304):
                        enumParam = enumParam304;
                    case Meta(enumParam305):
                        enumParam = enumParam305;
                    case Perk(enumParam306):
                        enumParam = enumParam306;
                    case Skin(enumParam307):
                        enumParam = enumParam307;
                    case Head(enumParam308):
                        enumParam = enumParam308;
                    case Aspect(enumParam309):
                        enumParam = enumParam309;
                    case BossRushStatueUnlock(enumParam310):
                        enumParam = enumParam310;
                }
                i._itemData = dataItem3.byId.get(enumParam);
            }
            if (i._itemData.tier1 == null) {
                tierColor = 11648214;
            } else {
                if (i._itemData == null) {
                    dataItem4 = Data.item;
                    iKind4 = i.kind;
                    var enumParam: String;
                    switch (iKind4) {
                        case Weapon(enumParam311):
                            enumParam = enumParam311;
                        case Active(enumParam312):
                            enumParam = enumParam312;
                        case Talisman(enumParam313):
                            enumParam = enumParam313;
                        case BagItem(enumParam314):
                            enumParam = enumParam314;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam315):
                            enumParam = enumParam315;
                        case PreciousLoot(enumParam316):
                            enumParam = enumParam316;
                        case Meta(enumParam317):
                            enumParam = enumParam317;
                        case Perk(enumParam318):
                            enumParam = enumParam318;
                        case Skin(enumParam319):
                            enumParam = enumParam319;
                        case Head(enumParam320):
                            enumParam = enumParam320;
                        case Aspect(enumParam321):
                            enumParam = enumParam321;
                        case BossRushStatueUnlock(enumParam322):
                            enumParam = enumParam322;
                    }
                    i._itemData = dataItem4.byId.get(enumParam);
                }
                tier = (i._itemData : Data.Item).tier1;
                if (Main.ME == null) {
                    options = null;
                } else {
                    options = Main.ME.options;
                }
                if (options != null) {
                    if (Main.ME == null) {
                        options2 = null;
                    } else {
                        options2 = Main.ME.options;
                    }
                    tierColor = options2.getTierColor(tier.id);
                } else {
                    tierColor = tier.color;
                }
            }
            tierColor2 = tierColor;
        } else {
            tierColor2 = 16777215;
        }
        if (tierColor2 == null) {
            tierColor2 = 16777215;
        }
        var lastLog: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }> = cast level.LootGen.LAST_LOG;
        var item: h2d.Tile;
        if (i != null) {
            var iKind5: tool.InventItemKind = i.kind;
            switch (iKind5) {
                case Weapon(enumParam323):
                    item = Assets.getItem(enumParam323);
                case Active(enumParam324):
                    item = Assets.getItem(enumParam324);
                case Talisman(enumParam325):
                    item = Assets.getItem(enumParam325);
                case BagItem(enumParam326):
                    item = Assets.getItem(enumParam326);
                case __D_Passive:
                    item = null;
                case Consumable(enumParam327):
                    item = Assets.getItem(enumParam327);
                case PreciousLoot(enumParam328):
                    item = Assets.getItem(enumParam328);
                case Meta(enumParam329):
                    item = Assets.getItem(enumParam329);
                case Perk(enumParam330):
                    item = Assets.getItem(enumParam330);
                case Skin(enumParam331):
                    item = Assets.getItem(enumParam331);
                case Head(enumParam332):
                    item = Assets.getItem(enumParam332);
                case Aspect(enumParam333):
                    item = Assets.getItem(enumParam333);
                case BossRushStatueUnlock(enumParam334):
                    item = Assets.getItem(enumParam334);
            }
        } else {
            item = noIcon;
        }
        lastLog.push({ icon: item, str: Std.string(obj3), c: cast(tierColor2, Int) });
        r.loots.push(RoomLoot.FreeItem(cx, cy, i, cast(onAltar, Bool)));
    }

    public function addFreeItemIn(r: Room, i: tool.InventItem): Bool {
        if (i == null) {
            return false;
        }
        var pt: tool.CPoint = this.pickLootPointIn(r);
        if (pt == null) {
            var obj: Dynamic = 'Failed to add ${Std.string(i)} in ${Std.string(r)}';
            level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + Std.string(obj), c: 16711680 });
            if (null == null) {
                level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
            } else {
                level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
            }
            return false;
        }
        this.addFreeItemAt(r, pt.cx, pt.cy, i, null);
        if (!this.occupiedRooms.exists(r)) {
            this.occupiedRooms.set(r, 1);
        } else {
            this.occupiedRooms.set(r, cast(this.occupiedRooms.get(r), Int) + 1);
        }
        return true;
    }

    public function pickLootPointIn(r: Room): tool.CPoint {
        var pfs: Array<Platform> = r.map.getRoomPlatforms(r.id, false);
        var pts: Array<{ var pf: Platform; var pt: tool.CPoint; }> = ([] : Array<{ var pf: Platform; var pt: tool.CPoint; }>);
        for (pf in pfs) {
            var flag: Bool;
            if (pf.wid >= 2) {
                var n: Int;
                n = pf.wid - pf.occupiedCount;
                flag = (n < 0 ? 0 : n) < 2;
            } else {
                flag = true;
            }
            if (flag) {
                continue;
            }
            var xs: Array<Int>;
            xs = pf.listFreeXs(1, null, null);
            if (xs.length == 0) {
                continue;
            }
            for (cx in xs) {
                var rMap6: LevelMap;
                rMap6 = r.map;
                var wid2: Int;
                wid2 = rMap6.wid;
                var n2: Int;
                n2 = cx + pf.walkY * rMap6.wid;
                var flag2: Bool;
                if (n2 >= rMap6.fastSpots.length) {
                    flag2 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = rMap6.fastSpots[n2];
                    var spotK8: Int = 17;
                    if (fastSpot != null && (spotK8 > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK8 != 0) { flag2 = true; } else { flag2 = false; }
                }
                if (flag2) {
                    continue;
                }
                var rMap: LevelMap;
                rMap = r.map;
                var wid3: Int;
                wid3 = rMap.wid;
                var n3: Int;
                n3 = cx + pf.walkY * rMap.wid;
                var flag3: Bool;
                if (n3 >= rMap.fastSpots.length) {
                    flag3 = false;
                } else {
                    var fastSpot2: SpotFlags;
                    fastSpot2 = rMap.fastSpots[n3];
                    var spotK9: Int = 23;
                    if (fastSpot2 != null && (spotK9 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK9 != 0) { flag3 = true; } else { flag3 = false; }
                }
                var flag4: Bool;
                if (!flag3) {
                    var rMap2: LevelMap;
                    rMap2 = r.map;
                    var n4: Int;
                    n4 = cx + pf.collY * rMap2.wid;
                    if (n4 >= rMap2.fastSpots.length) {
                        flag4 = false;
                    } else {
                        var fastSpot3: SpotFlags;
                        fastSpot3 = rMap2.fastSpots[n4];
                        var spotK10: Int = 23;
                        if (fastSpot3 != null && (spotK10 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << spotK10 != 0) { flag4 = true; } else { flag4 = false; }
                    }
                } else {
                    flag4 = true;
                }
                if (flag4) {
                    continue;
                }
                var rMap7: LevelMap;
                rMap7 = r.map;
                var n5: Int;
                n5 = cx + pf.collY * rMap7.wid;
                var flag5: Bool;
                if (n5 >= rMap7.fastSpots.length) {
                    flag5 = false;
                } else {
                    var fastSpot4: SpotFlags;
                    fastSpot4 = rMap7.fastSpots[n5];
                    var spotK11: Int = 22;
                    if (fastSpot4 != null && (spotK11 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << spotK11 != 0) { flag5 = true; } else { flag5 = false; }
                }
                if (flag5) {
                    continue;
                }
                var rMap3: LevelMap;
                rMap3 = r.map;
                var n6: Int;
                n6 = cx + pf.walkY * rMap3.wid;
                var flag6: Bool;
                if (n6 >= rMap3.fastSpots.length) {
                    flag6 = false;
                } else {
                    var fastSpot5: SpotFlags;
                    fastSpot5 = rMap3.fastSpots[n6];
                    var spotK12: Int = 25;
                    if (fastSpot5 != null && (spotK12 > 31 ? fastSpot5.high : fastSpot5.low) & 1 << spotK12 != 0) { flag6 = true; } else { flag6 = false; }
                }
                var flag7: Bool;
                if (!flag6) {
                    var rMap4: LevelMap;
                    rMap4 = r.map;
                    var n7: Int;
                    n7 = cx + pf.collY * rMap4.wid;
                    if (n7 >= rMap4.fastSpots.length) {
                        flag7 = false;
                    } else {
                        var fastSpot6: SpotFlags;
                        fastSpot6 = rMap4.fastSpots[n7];
                        var spotK13: Int = 25;
                        if (fastSpot6 != null && (spotK13 > 31 ? fastSpot6.high : fastSpot6.low) & 1 << spotK13 != 0) { flag7 = true; } else { flag7 = false; }
                    }
                } else {
                    flag7 = true;
                }
                if (flag7) {
                    continue;
                }
                var rMap8: LevelMap;
                rMap8 = r.map;
                var n8: Int;
                n8 = cx + pf.walkY * rMap8.wid;
                var flag8: Bool;
                if (n8 >= rMap8.fastSpots.length) {
                    flag8 = false;
                } else {
                    var fastSpot7: SpotFlags;
                    fastSpot7 = rMap8.fastSpots[n8];
                    var spotK14: Int = 2;
                    if (fastSpot7 != null && (spotK14 > 31 ? fastSpot7.high : fastSpot7.low) & 1 << spotK14 != 0) { flag8 = true; } else { flag8 = false; }
                }
                var flag9: Bool;
                if (!flag8) {
                    var rMap5: LevelMap;
                    rMap5 = r.map;
                    var n9: Int;
                    n9 = cx + pf.walkY * rMap5.wid;
                    if (n9 >= rMap5.fastSpots.length) {
                        flag9 = false;
                    } else {
                        var fastSpot8: SpotFlags;
                        fastSpot8 = rMap5.fastSpots[n9];
                        var spotK15: Int = 1;
                        if (fastSpot8 != null && (spotK15 > 31 ? fastSpot8.high : fastSpot8.low) & 1 << spotK15 != 0) { flag9 = true; } else { flag9 = false; }
                    }
                } else {
                    flag9 = true;
                }
                if (flag9) {
                    continue;
                }
                pts.push({ pf: pf, pt: new tool.CPoint(cx, pf.walkY) });
            }
        }
        var dh: tool.DecisionHelper<Dynamic> = new tool.DecisionHelper((cast pts : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (i in 0...dhElementsCount) {
            if (!dh.all[i].out) {
                var item: { var pf: Platform; var pt: tool.CPoint; };
                item = dh.all[i].item;
                var rMap9: LevelMap;
                rMap9 = r.map;
                var ptCx: Int;
                ptCx = item.pt.cx;
                var ptCy: Int;
                ptCy = item.pt.cy;
                var all: tool.DecisionHelper.DecisionElement<Dynamic>;
                all = dh.all[i];
                var score: Float;
                score = all.score;
                var cellToRoom: Int = (ptCx >= 0 && ptCx < rMap9.wid && ptCy >= 0 && ptCy < rMap9.hei ? rMap9.cellToRoom[ptCx + ptCy * rMap9.wid] : -1);
                all.score = score + (cellToRoom == r.id ? 100.0 : 0.0);
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (i2 in 0...dhElementsCount2) {
            if (!dh.all[i2].out) {
                var all2: tool.DecisionHelper.DecisionElement<Dynamic>;
                all2 = dh.all[i2];
                all2.score += -(cast dh.all[i2].item : { var pf: Platform; var pt: tool.CPoint; }).pf.occupiedCount * 10;
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (i3 in 0...dhElementsCount3) {
            if (!dh.all[i3].out) {
                var all3: tool.DecisionHelper.DecisionElement<Dynamic>;
                all3 = dh.all[i3];
                all3.score += ((cast dh.all[i3].item : { var pf: Platform; var pt: tool.CPoint; }).pf.wid <= 3 ? 1.0 : 0.0);
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (i4 in 0...dhElementsCount4) {
            if (!dh.all[i4].out) {
                var all4: tool.DecisionHelper.DecisionElement<Dynamic>;
                all4 = dh.all[i4];
                all4.score += ((cast dh.all[i4].item : { var pf: Platform; var pt: tool.CPoint; }).pf.wid <= 4 ? 1.0 : 0.0);
            }
        }
        var dhElementsCount5: Int = dh.elementsCount;
        for (i5 in 0...dhElementsCount5) {
            if (!dh.all[i5].out) {
                var all5: tool.DecisionHelper.DecisionElement<Dynamic>;
                all5 = dh.all[i5];
                all5.score += ((cast dh.all[i5].item : { var pf: Platform; var pt: tool.CPoint; }).pf.wid <= 6 ? 1.0 : 0.0);
            }
        }
        var pt: { var pf: Platform; var pt: tool.CPoint; } = dh.getBest();
        if (pt == null) {
            return null;
        }
        pt.pf.addOccupation(pt.pt.cx, null);
        return pt.pt;
    }

    public function _registerCells(n: Null<Int> = 1, source: String = "unknown"): Void {
        this.allCells.push({ n: n, source: source });
    }

    public function finalizeLegendaryItem(i: tool.InventItem, iLevelBonus: Null<Int> = 0, overrideBaseLevel: Bool = false, r: Room, tags: Array<String>): tool.InventItem {
        var curLootLevel: Int = (overrideBaseLevel ? 1 : this.lootLevel);
        var itemLevel: Int = curLootLevel + cast(iLevelBonus, Int);

        if (this.user != null) {
            if (this.user.game != null && this.user.game.isBossRush()) {
                itemLevel = this.user.game.bossRush.getItemLevel() + cast(iLevelBonus, Int);
            }
            if (i._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var iKind: tool.InventItemKind;
                iKind = i.kind;
                var enumParam: String;
                switch (iKind) {
                    case Weapon(enumParam149):
                        enumParam = enumParam149;
                    case Active(enumParam150):
                        enumParam = enumParam150;
                    case Talisman(enumParam151):
                        enumParam = enumParam151;
                    case BagItem(enumParam152):
                        enumParam = enumParam152;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam153):
                        enumParam = enumParam153;
                    case PreciousLoot(enumParam154):
                        enumParam = enumParam154;
                    case Meta(enumParam155):
                        enumParam = enumParam155;
                    case Perk(enumParam156):
                        enumParam = enumParam156;
                    case Skin(enumParam157):
                        enumParam = enumParam157;
                    case Head(enumParam158):
                        enumParam = enumParam158;
                    case Aspect(enumParam159):
                        enumParam = enumParam159;
                    case BossRushStatueUnlock(enumParam160):
                        enumParam = enumParam160;
                }
                i._itemData = dataItem.byId.get(enumParam);
            }
            if (i._itemData.group == 7 && this.user.br_minAmuletLevel() != null) {
                var br_minAmuletLevel: Int;
                br_minAmuletLevel = cast(this.user.br_minAmuletLevel(), Int);
                var itemLevel2: Int = (br_minAmuletLevel < itemLevel ? itemLevel : br_minAmuletLevel);
                itemLevel = itemLevel2;
            }
        }
        i.setItemLevel(itemLevel);
        var tries: Int = 50;
        while (true) {
            if (!this.itemGen.generateStats(i, this.user, true, (null : Array<String>))) {
                var obj: Dynamic = "Failed to generate affixes for legendary " + Std.string(i) + "!";
                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + Std.string(obj), c: 16711680 });
                var varSep: String = null;
                if (varSep == null) {
                    level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
                } else {
                    level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                    level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + varSep + " ============================================================", c: 16777215 });
                    level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                }
            }
            var tries2: Int;
            tries2 = tries;
            tries--;
            if (tries2 > 0 && !this.isUnique(i)) {
                continue;
            }
            break;
        }
        this.itemGen.finalizeLegendary(i);
        if (!this.isUnique(i)) {
            var obj2: Dynamic = "failed to make legendary " + Std.string(i) + " unique!";
            level.LootGen.LAST_LOG.push({ icon: null, str: " >>> WARNING: " + Std.string(obj2), c: 12658701 });
        }
        var tMap: haxe.ds.StringMap<Bool> = new haxe.ds.StringMap<Bool>();
        if (tags != null) {
            for (k in tags) {
                tMap.set(k, true);
            }
        }
        this.regLoots.push({ i: i, r: r, tags: tMap });
        if (i.hasTag("DualWeaponBase")) {
            var otherItem: tool.InventItem = i.createPairedItem();
            this.finalizeLegendaryItem(otherItem, iLevelBonus, r, tags);
        }
        return i;
    }

    public function finalizeItem(i: tool.InventItem, iLevelBonus: Null<Int> = 0, overrideBaseLevel: Bool = false, r: Room, tags: Array<String>): tool.InventItem {
        var itemData: Rows.ItemRow2;
        var itemData2: Rows.ItemRow2;
        var itemData3: Rows.ItemRow2;
        var itemData4: Rows.ItemRow2;
        var itemData5: Rows.ItemRow2;
        var itemData6: Rows.ItemRow2;
        var enumParam: String;
        {
        var curLootLevel: Int = (overrideBaseLevel ? 1 : this.lootLevel);
        var itemLevel: Int = curLootLevel + cast(iLevelBonus, Int);
        if (this.user != null && this.user.game != null && this.user.game.isBossRush()) {
            itemLevel = this.user.game.bossRush.getItemLevel() + cast(iLevelBonus, Int);
        }
        if (i._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam501):
                    enumParam = enumParam501;
                case Active(enumParam502):
                    enumParam = enumParam502;
                case Talisman(enumParam503):
                    enumParam = enumParam503;
                case BagItem(enumParam504):
                    enumParam = enumParam504;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam505):
                    enumParam = enumParam505;
                case PreciousLoot(enumParam506):
                    enumParam = enumParam506;
                case Meta(enumParam507):
                    enumParam = enumParam507;
                case Perk(enumParam508):
                    enumParam = enumParam508;
                case Skin(enumParam509):
                    enumParam = enumParam509;
                case Head(enumParam510):
                    enumParam = enumParam510;
                case Aspect(enumParam511):
                    enumParam = enumParam511;
                case BossRushStatueUnlock(enumParam512):
                    enumParam = enumParam512;
            }
            i._itemData = dataItem.byId.get(enumParam);
        }
        if (i._itemData.group == 7 && this.user.br_minAmuletLevel() != null) {
            var br_minAmuletLevel: Int = cast(this.user.br_minAmuletLevel(), Int);
            var itemLevel2: Int;
            if (br_minAmuletLevel < itemLevel) {
                itemLevel2 = itemLevel;
            } else {
                itemLevel2 = br_minAmuletLevel;
            }
            itemLevel = itemLevel2;
        }
        i.setItemLevel(itemLevel);
        }
        var iKind3: tool.InventItemKind = i.kind;
        switch (iKind3) {
            case Weapon(enumParam489):
                enumParam = enumParam489;
            case Active(enumParam490):
                enumParam = enumParam490;
            case Talisman(enumParam491):
                enumParam = enumParam491;
            case BagItem(enumParam492):
                enumParam = enumParam492;
            case __D_Passive:
                enumParam = null;
            case Consumable(enumParam493):
                enumParam = enumParam493;
            case PreciousLoot(enumParam494):
                enumParam = enumParam494;
            case Meta(enumParam495):
                enumParam = enumParam495;
            case Perk(enumParam496):
                enumParam = enumParam496;
            case Skin(enumParam497):
                enumParam = enumParam497;
            case Head(enumParam498):
                enumParam = enumParam498;
            case Aspect(enumParam499):
                enumParam = enumParam499;
            case BossRushStatueUnlock(enumParam500):
                enumParam = enumParam500;
        }
        if (enumParam == "Pokebomb") {
            i.addAffix("QualityUp", true);
            i.addAffix("QualityUp", true);
            i.addAffix("QualityUp", true);
            i.addAffix("Legendary", true);
        }
        var hasTag: ((String) -> Bool) = (tag) -> tags != null && tags.indexOf(tag, null) >= 0;
        var colorless: Bool;
        if (i.canReceiveAffixes()) {
            var tries: Int = 50;
            var forceAdvanced: Bool;
            if (hasTag("elite")) {
                if (i._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var iKind2: tool.InventItemKind = i.kind;
                    var enumParam2: String;
                    switch (iKind2) {
                        case Weapon(enumParam513):
                            enumParam2 = enumParam513;
                        case Active(enumParam514):
                            enumParam2 = enumParam514;
                        case Talisman(enumParam515):
                            enumParam2 = enumParam515;
                        case BagItem(enumParam516):
                            enumParam2 = enumParam516;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam517):
                            enumParam2 = enumParam517;
                        case PreciousLoot(enumParam518):
                            enumParam2 = enumParam518;
                        case Meta(enumParam519):
                            enumParam2 = enumParam519;
                        case Perk(enumParam520):
                            enumParam2 = enumParam520;
                        case Skin(enumParam521):
                            enumParam2 = enumParam521;
                        case Head(enumParam522):
                            enumParam2 = enumParam522;
                        case Aspect(enumParam523):
                            enumParam2 = enumParam523;
                        case BossRushStatueUnlock(enumParam524):
                            enumParam2 = enumParam524;
                    }
                    i._itemData = dataItem2.byId.get(enumParam2);
                }
                itemData = (cast i._itemData);
                if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6) {
                    if (i._itemData == null) {
                        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var iKind4: tool.InventItemKind = i.kind;
                        var enumParam2: String;
                        switch (iKind4) {
                            case Weapon(enumParam525):
                                enumParam2 = enumParam525;
                            case Active(enumParam526):
                                enumParam2 = enumParam526;
                            case Talisman(enumParam527):
                                enumParam2 = enumParam527;
                            case BagItem(enumParam528):
                                enumParam2 = enumParam528;
                            case __D_Passive:
                                enumParam2 = null;
                            case Consumable(enumParam529):
                                enumParam2 = enumParam529;
                            case PreciousLoot(enumParam530):
                                enumParam2 = enumParam530;
                            case Meta(enumParam531):
                                enumParam2 = enumParam531;
                            case Perk(enumParam532):
                                enumParam2 = enumParam532;
                            case Skin(enumParam533):
                                enumParam2 = enumParam533;
                            case Head(enumParam534):
                                enumParam2 = enumParam534;
                            case Aspect(enumParam535):
                                enumParam2 = enumParam535;
                            case BossRushStatueUnlock(enumParam536):
                                enumParam2 = enumParam536;
                        }
                        i._itemData = dataItem3.byId.get(enumParam2);
                    }
                    itemData2 = (cast i._itemData);
                    forceAdvanced = itemData2.group == 0 || itemData2.group == 1 || itemData2.group == 2 || itemData2.group == 3;
                } else {
                    forceAdvanced = true;
                }
            } else {
                forceAdvanced = false;
            }
            if (hasTag("colorless")) {
                if (i._itemData == null) {
                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var iKind5: tool.InventItemKind = i.kind;
                    var enumParam2: String;
                    switch (iKind5) {
                        case Weapon(enumParam537):
                            enumParam2 = enumParam537;
                        case Active(enumParam538):
                            enumParam2 = enumParam538;
                        case Talisman(enumParam539):
                            enumParam2 = enumParam539;
                        case BagItem(enumParam540):
                            enumParam2 = enumParam540;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam541):
                            enumParam2 = enumParam541;
                        case PreciousLoot(enumParam542):
                            enumParam2 = enumParam542;
                        case Meta(enumParam543):
                            enumParam2 = enumParam543;
                        case Perk(enumParam544):
                            enumParam2 = enumParam544;
                        case Skin(enumParam545):
                            enumParam2 = enumParam545;
                        case Head(enumParam546):
                            enumParam2 = enumParam546;
                        case Aspect(enumParam547):
                            enumParam2 = enumParam547;
                        case BossRushStatueUnlock(enumParam548):
                            enumParam2 = enumParam548;
                    }
                    i._itemData = dataItem4.byId.get(enumParam2);
                }
                itemData3 = (cast i._itemData);
                if (itemData3.group != 4 && itemData3.group != 5 && itemData3.group != 6) {
                    if (i._itemData == null) {
                        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var iKind6: tool.InventItemKind = i.kind;
                        var enumParam2: String;
                        switch (iKind6) {
                            case Weapon(enumParam549):
                                enumParam2 = enumParam549;
                            case Active(enumParam550):
                                enumParam2 = enumParam550;
                            case Talisman(enumParam551):
                                enumParam2 = enumParam551;
                            case BagItem(enumParam552):
                                enumParam2 = enumParam552;
                            case __D_Passive:
                                enumParam2 = null;
                            case Consumable(enumParam553):
                                enumParam2 = enumParam553;
                            case PreciousLoot(enumParam554):
                                enumParam2 = enumParam554;
                            case Meta(enumParam555):
                                enumParam2 = enumParam555;
                            case Perk(enumParam556):
                                enumParam2 = enumParam556;
                            case Skin(enumParam557):
                                enumParam2 = enumParam557;
                            case Head(enumParam558):
                                enumParam2 = enumParam558;
                            case Aspect(enumParam559):
                                enumParam2 = enumParam559;
                            case BossRushStatueUnlock(enumParam560):
                                enumParam2 = enumParam560;
                        }
                        i._itemData = dataItem5.byId.get(enumParam2);
                    }
                    itemData4 = (cast i._itemData);
                    colorless = itemData4.group == 0 || itemData4.group == 1 || itemData4.group == 2 || itemData4.group == 3;
                } else {
                    colorless = true;
                }
            } else {
                colorless = false;
            }
            while (true) {
                var generateStats = this.itemGen.generateStats(i, this.user, 0, pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.legendary && i.canReceiveAffix("Legendary"), colorless, forceAdvanced, (null : Array<String>));
                if (!generateStats) {
                    var obj: Dynamic = "Failed to generate affixes for " + Std.string(i) + "!";
                    level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + Std.string(obj), c: 16711680 });
                    var rpLabel: String = null;
                    if (rpLabel == null) {
                        level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
                    } else {
                        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                        level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + rpLabel + " ============================================================", c: 16777215 });
                        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                    }
                }
                if (!(tries-- > 0 && !this.isUnique(i))) { break; }
            }
            if (!this.isUnique(i)) {
                var obj2: Dynamic = "failed to make " + Std.string(i) + " unique!";
                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> WARNING: " + Std.string(obj2), c: 12658701 });
            }
        }
        var tMap: haxe.ds.StringMap<Bool> = new haxe.ds.StringMap<Bool>();
        if (tags != null) {
            for (k in tags) {
                tMap.set(k, true);
            }
        }
        this.regLoots.push({ i: i, r: r, tags: tMap });
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && (pr.Game.ME.data.cgData.colorless || pr.Game.ME.data.cgData.legendary) && i.canReceiveAffix("Colorless")) {
            i.addAffix("Colorless");
        }
        if (i._itemData == null) {
            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind7: tool.InventItemKind = i.kind;
            var enumParam2: String;
            switch (iKind7) {
                case Weapon(enumParam561):
                    enumParam2 = enumParam561;
                case Active(enumParam562):
                    enumParam2 = enumParam562;
                case Talisman(enumParam563):
                    enumParam2 = enumParam563;
                case BagItem(enumParam564):
                    enumParam2 = enumParam564;
                case __D_Passive:
                    enumParam2 = null;
                case Consumable(enumParam565):
                    enumParam2 = enumParam565;
                case PreciousLoot(enumParam566):
                    enumParam2 = enumParam566;
                case Meta(enumParam567):
                    enumParam2 = enumParam567;
                case Perk(enumParam568):
                    enumParam2 = enumParam568;
                case Skin(enumParam569):
                    enumParam2 = enumParam569;
                case Head(enumParam570):
                    enumParam2 = enumParam570;
                case Aspect(enumParam571):
                    enumParam2 = enumParam571;
                case BossRushStatueUnlock(enumParam572):
                    enumParam2 = enumParam572;
            }
            i._itemData = dataItem6.byId.get(enumParam2);
        }
        var flag: Bool;
        if (i._itemData.tier1 == null) {
            if (i._itemData == null) {
                var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var iKind8: tool.InventItemKind = i.kind;
                var enumParam2: String;
                switch (iKind8) {
                    case Weapon(enumParam573):
                        enumParam2 = enumParam573;
                    case Active(enumParam574):
                        enumParam2 = enumParam574;
                    case Talisman(enumParam575):
                        enumParam2 = enumParam575;
                    case BagItem(enumParam576):
                        enumParam2 = enumParam576;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(enumParam577):
                        enumParam2 = enumParam577;
                    case PreciousLoot(enumParam578):
                        enumParam2 = enumParam578;
                    case Meta(enumParam579):
                        enumParam2 = enumParam579;
                    case Perk(enumParam580):
                        enumParam2 = enumParam580;
                    case Skin(enumParam581):
                        enumParam2 = enumParam581;
                    case Head(enumParam582):
                        enumParam2 = enumParam582;
                    case Aspect(enumParam583):
                        enumParam2 = enumParam583;
                    case BossRushStatueUnlock(enumParam584):
                        enumParam2 = enumParam584;
                }
                i._itemData = dataItem7.byId.get(enumParam2);
            }
            flag = i._itemData.tier2 != null;
        } else {
            flag = true;
        }
        var flag2: Bool;
        if (!flag) {
            if (i._itemData == null) {
                var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var iKind9: tool.InventItemKind = i.kind;
                var enumParam2: String;
                switch (iKind9) {
                    case Weapon(enumParam585):
                        enumParam2 = enumParam585;
                    case Active(enumParam586):
                        enumParam2 = enumParam586;
                    case Talisman(enumParam587):
                        enumParam2 = enumParam587;
                    case BagItem(enumParam588):
                        enumParam2 = enumParam588;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(enumParam589):
                        enumParam2 = enumParam589;
                    case PreciousLoot(enumParam590):
                        enumParam2 = enumParam590;
                    case Meta(enumParam591):
                        enumParam2 = enumParam591;
                    case Perk(enumParam592):
                        enumParam2 = enumParam592;
                    case Skin(enumParam593):
                        enumParam2 = enumParam593;
                    case Head(enumParam594):
                        enumParam2 = enumParam594;
                    case Aspect(enumParam595):
                        enumParam2 = enumParam595;
                    case BossRushStatueUnlock(enumParam596):
                        enumParam2 = enumParam596;
                }
                i._itemData = dataItem8.byId.get(enumParam2);
            }
            var itemData7: Rows.ItemRow2 = (cast i._itemData);
            if (itemData7.group != 0 && itemData7.group != 1 && itemData7.group != 2 && itemData7.group != 3) {
                if (i._itemData == null) {
                    var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var iKind10: tool.InventItemKind = i.kind;
                    var enumParam2: String;
                    switch (iKind10) {
                        case Weapon(enumParam597):
                            enumParam2 = enumParam597;
                        case Active(enumParam598):
                            enumParam2 = enumParam598;
                        case Talisman(enumParam599):
                            enumParam2 = enumParam599;
                        case BagItem(enumParam600):
                            enumParam2 = enumParam600;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam601):
                            enumParam2 = enumParam601;
                        case PreciousLoot(enumParam602):
                            enumParam2 = enumParam602;
                        case Meta(enumParam603):
                            enumParam2 = enumParam603;
                        case Perk(enumParam604):
                            enumParam2 = enumParam604;
                        case Skin(enumParam605):
                            enumParam2 = enumParam605;
                        case Head(enumParam606):
                            enumParam2 = enumParam606;
                        case Aspect(enumParam607):
                            enumParam2 = enumParam607;
                        case BossRushStatueUnlock(enumParam608):
                            enumParam2 = enumParam608;
                    }
                    i._itemData = dataItem9.byId.get(enumParam2);
                }
                itemData5 = (cast i._itemData);
                flag2 = itemData5.group == 4 || itemData5.group == 5 || itemData5.group == 6;
            } else {
                flag2 = true;
            }
        } else {
            flag2 = false;
        }
        if (flag2 && i.canReceiveAffix("Colorless")) {
            i.addAffix("Colorless");
        }
        var flag3: Bool;
        if (i.hasTag("Unique")) {
            if (i._itemData == null) {
                var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var iKind11: tool.InventItemKind = i.kind;
                var enumParam2: String;
                switch (iKind11) {
                    case Weapon(enumParam609):
                        enumParam2 = enumParam609;
                    case Active(enumParam610):
                        enumParam2 = enumParam610;
                    case Talisman(enumParam611):
                        enumParam2 = enumParam611;
                    case BagItem(enumParam612):
                        enumParam2 = enumParam612;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(enumParam613):
                        enumParam2 = enumParam613;
                    case PreciousLoot(enumParam614):
                        enumParam2 = enumParam614;
                    case Meta(enumParam615):
                        enumParam2 = enumParam615;
                    case Perk(enumParam616):
                        enumParam2 = enumParam616;
                    case Skin(enumParam617):
                        enumParam2 = enumParam617;
                    case Head(enumParam618):
                        enumParam2 = enumParam618;
                    case Aspect(enumParam619):
                        enumParam2 = enumParam619;
                    case BossRushStatueUnlock(enumParam620):
                        enumParam2 = enumParam620;
                }
                i._itemData = dataItem10.byId.get(enumParam2);
            }
            var itemData8: Rows.ItemRow2 = (cast i._itemData);
            if (itemData8.group != 0 && itemData8.group != 1 && itemData8.group != 2 && itemData8.group != 3) {
                if (i._itemData == null) {
                    var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var iKind12: tool.InventItemKind = i.kind;
                    var enumParam2: String;
                    switch (iKind12) {
                        case Weapon(enumParam621):
                            enumParam2 = enumParam621;
                        case Active(enumParam622):
                            enumParam2 = enumParam622;
                        case Talisman(enumParam623):
                            enumParam2 = enumParam623;
                        case BagItem(enumParam624):
                            enumParam2 = enumParam624;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam625):
                            enumParam2 = enumParam625;
                        case PreciousLoot(enumParam626):
                            enumParam2 = enumParam626;
                        case Meta(enumParam627):
                            enumParam2 = enumParam627;
                        case Perk(enumParam628):
                            enumParam2 = enumParam628;
                        case Skin(enumParam629):
                            enumParam2 = enumParam629;
                        case Head(enumParam630):
                            enumParam2 = enumParam630;
                        case Aspect(enumParam631):
                            enumParam2 = enumParam631;
                        case BossRushStatueUnlock(enumParam632):
                            enumParam2 = enumParam632;
                    }
                    i._itemData = dataItem11.byId.get(enumParam2);
                }
                itemData6 = (cast i._itemData);
                flag3 = itemData6.group == 4 || itemData6.group == 5 || itemData6.group == 6;
            } else {
                flag3 = true;
            }
        } else {
            flag3 = false;
        }
        if (flag3 && i.canReceiveAffix("Unique")) {
            i.addAffix("Unique");
        }
        if (i.hasTag("DualWeaponBase")) {
            var otherItem: tool.InventItem = i.createPairedItem();
            this.finalizeItem(otherItem, iLevelBonus, overrideBaseLevel, r, tags);
        }
        return i;
    }

    public function pickAny(weaponWeight: Int, activeWeight: Int, armorWeight: Int, noFilterFunc: Bool = false): tool.InventItem {
        var rlist: RandList = new RandList(this.rseed.random, cast null);
        var currentFilterFunction: ((tool.InventItem) -> Bool) = (i) -> true;
        if (pr.Game.ME != null && pr.Game.ME.isBossRush()) {
            currentFilterFunction = (i) -> {
        var bossRushMainTier: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind: tool.InventItemKind;
        var enumParam: String;
        var tier: String;
        var bossRushMainTier2: String;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind2: tool.InventItemKind;
        var flag: Bool;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind3: tool.InventItemKind;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind4: tool.InventItemKind;
        var flag2: Bool;
        var stay: Bool = true;
        if (!noFilterFunc && pr.Game.ME.bossRush.mainTier != null) {
            if (stay) {
                bossRushMainTier = pr.Game.ME.bossRush.mainTier;
                if (i._itemData == null) {
                    dataItem = Data.item;
                    iKind = i.kind;
                    switch (iKind) {
                        case Weapon(enumParam128):
                            enumParam = enumParam128;
                        case Active(enumParam129):
                            enumParam = enumParam129;
                        case Talisman(enumParam130):
                            enumParam = enumParam130;
                        case BagItem(enumParam131):
                            enumParam = enumParam131;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam132):
                            enumParam = enumParam132;
                        case PreciousLoot(enumParam133):
                            enumParam = enumParam133;
                        case Meta(enumParam134):
                            enumParam = enumParam134;
                        case Perk(enumParam135):
                            enumParam = enumParam135;
                        case Skin(enumParam136):
                            enumParam = enumParam136;
                        case Head(enumParam137):
                            enumParam = enumParam137;
                        case Aspect(enumParam138):
                            enumParam = enumParam138;
                        case BossRushStatueUnlock(enumParam139):
                            enumParam = enumParam139;
                    }
                    i._itemData = dataItem.byId.get(enumParam);
                }
                tier = i._itemData.tier1;
                bossRushMainTier2 = bossRushMainTier;
                if (tier != bossRushMainTier) {
                    if (i._itemData == null) {
                        dataItem2 = Data.item;
                        iKind2 = i.kind;
                        switch (iKind2) {
                            case Weapon(enumParam140):
                                bossRushMainTier2 = enumParam140;
                            case Active(enumParam141):
                                bossRushMainTier2 = enumParam141;
                            case Talisman(enumParam142):
                                bossRushMainTier2 = enumParam142;
                            case BagItem(enumParam143):
                                bossRushMainTier2 = enumParam143;
                            case __D_Passive:
                                bossRushMainTier2 = null;
                            case Consumable(enumParam144):
                                bossRushMainTier2 = enumParam144;
                            case PreciousLoot(enumParam145):
                                bossRushMainTier2 = enumParam145;
                            case Meta(enumParam146):
                                bossRushMainTier2 = enumParam146;
                            case Perk(enumParam147):
                                bossRushMainTier2 = enumParam147;
                            case Skin(enumParam148):
                                bossRushMainTier2 = enumParam148;
                            case Head(enumParam149):
                                bossRushMainTier2 = enumParam149;
                            case Aspect(enumParam150):
                                bossRushMainTier2 = enumParam150;
                            case BossRushStatueUnlock(enumParam151):
                                bossRushMainTier2 = enumParam151;
                        }
                        i._itemData = dataItem2.byId.get(bossRushMainTier2);
                    }
                    tier = i._itemData.tier2;
                    bossRushMainTier2 = bossRushMainTier;
                    flag = tier == bossRushMainTier;
                } else {
                    flag = true;
                }
                if (!flag) {
                    if (i._itemData == null) {
                        dataItem3 = Data.item;
                        iKind3 = i.kind;
                        switch (iKind3) {
                            case Weapon(enumParam152):
                                bossRushMainTier2 = enumParam152;
                            case Active(enumParam153):
                                bossRushMainTier2 = enumParam153;
                            case Talisman(enumParam154):
                                bossRushMainTier2 = enumParam154;
                            case BagItem(enumParam155):
                                bossRushMainTier2 = enumParam155;
                            case __D_Passive:
                                bossRushMainTier2 = null;
                            case Consumable(enumParam156):
                                bossRushMainTier2 = enumParam156;
                            case PreciousLoot(enumParam157):
                                bossRushMainTier2 = enumParam157;
                            case Meta(enumParam158):
                                bossRushMainTier2 = enumParam158;
                            case Perk(enumParam159):
                                bossRushMainTier2 = enumParam159;
                            case Skin(enumParam160):
                                bossRushMainTier2 = enumParam160;
                            case Head(enumParam161):
                                bossRushMainTier2 = enumParam161;
                            case Aspect(enumParam162):
                                bossRushMainTier2 = enumParam162;
                            case BossRushStatueUnlock(enumParam163):
                                bossRushMainTier2 = enumParam163;
                        }
                        i._itemData = dataItem3.byId.get(bossRushMainTier2);
                    }
                    tier = i._itemData.tier1;
                    if (tier == null) {
                        if (i._itemData == null) {
                            dataItem4 = Data.item;
                            iKind4 = i.kind;
                            switch (iKind4) {
                                case Weapon(enumParam164):
                                    bossRushMainTier2 = enumParam164;
                                case Active(enumParam165):
                                    bossRushMainTier2 = enumParam165;
                                case Talisman(enumParam166):
                                    bossRushMainTier2 = enumParam166;
                                case BagItem(enumParam167):
                                    bossRushMainTier2 = enumParam167;
                                case __D_Passive:
                                    bossRushMainTier2 = null;
                                case Consumable(enumParam168):
                                    bossRushMainTier2 = enumParam168;
                                case PreciousLoot(enumParam169):
                                    bossRushMainTier2 = enumParam169;
                                case Meta(enumParam170):
                                    bossRushMainTier2 = enumParam170;
                                case Perk(enumParam171):
                                    bossRushMainTier2 = enumParam171;
                                case Skin(enumParam172):
                                    bossRushMainTier2 = enumParam172;
                                case Head(enumParam173):
                                    bossRushMainTier2 = enumParam173;
                                case Aspect(enumParam174):
                                    bossRushMainTier2 = enumParam174;
                                case BossRushStatueUnlock(enumParam175):
                                    bossRushMainTier2 = enumParam175;
                            }
                            i._itemData = dataItem4.byId.get(bossRushMainTier2);
                        }
                        tier = i._itemData.tier2;
                        flag2 = tier != null;
                    } else {
                        flag2 = true;
                    }
                    stay = !flag2;
                } else {
                    stay = true;
                }
            } else {
                stay = false;
            }
        }
        if (stay) {
            var iKind5: tool.InventItemKind = i.kind;
            switch (iKind5) {
                case Weapon(enumParam176):
                    tier = enumParam176;
                case Active(enumParam177):
                    tier = enumParam177;
                case Talisman(enumParam178):
                    tier = enumParam178;
                case BagItem(enumParam179):
                    tier = enumParam179;
                case __D_Passive:
                    tier = null;
                case Consumable(enumParam180):
                    tier = enumParam180;
                case PreciousLoot(enumParam181):
                    tier = enumParam181;
                case Meta(enumParam182):
                    tier = enumParam182;
                case Perk(enumParam183):
                    tier = enumParam183;
                case Skin(enumParam184):
                    tier = enumParam184;
                case Head(enumParam185):
                    tier = enumParam185;
                case Aspect(enumParam186):
                    tier = enumParam186;
                case BossRushStatueUnlock(enumParam187):
                    tier = enumParam187;
            }
            stay = !pr.Game.ME.bossRush.isItemDisabled(tier);
        } else {
            stay = false;
        }
        return stay;
    };
        }
        if (this.activePool.all.length > 0) {
            rlist.add(() -> this.activePool.drawCond(currentFilterFunction), activeWeight);
        }
        if (this.weaponPool.all.length > 0) {
            rlist.add(() -> this.weaponPool.drawCond(currentFilterFunction), weaponWeight);
        }
        if (this.talismanPool.all.length > 0) {
            rlist.add(() -> this.talismanPool.drawCond(currentFilterFunction), armorWeight);
        }
        if (rlist.drawList.length == 0) {
            return null;
        }
        return rlist.draw(null)();
    }

    public function createGemPack(maxValue: Int, maxSlots: Int): { var gems: Array<tool.InventItem>; var realVal: Int; } {
        var v: Int;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind2: tool.InventItemKind;
        var enumParam: String;
        var pack: { var gems: Array<tool.InventItem>; var realVal: Int; } = { realVal: 0, gems: ([] : Array<tool.InventItem>) };
        var remain: Int = maxValue;
        var remainSlots: Int = maxSlots;
        while (remain > 0) {
            var i: tool.InventItem = this._pickGemForPack(remain);
            if (i == null) {
                break;
            }
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case PreciousLoot(_):
                    if (i._itemData == null) {
                        dataItem = Data.item;
                        iKind2 = i.kind;
                        switch (iKind2) {
                            case Weapon(enumParam52):
                                enumParam = enumParam52;
                            case Active(enumParam53):
                                enumParam = enumParam53;
                            case Talisman(enumParam54):
                                enumParam = enumParam54;
                            case BagItem(enumParam55):
                                enumParam = enumParam55;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam56):
                                enumParam = enumParam56;
                            case PreciousLoot(enumParam57):
                                enumParam = enumParam57;
                            case Meta(enumParam58):
                                enumParam = enumParam58;
                            case Perk(enumParam59):
                                enumParam = enumParam59;
                            case Skin(enumParam60):
                                enumParam = enumParam60;
                            case Head(enumParam61):
                                enumParam = enumParam61;
                            case Aspect(enumParam62):
                                enumParam = enumParam62;
                            case BossRushStatueUnlock(enumParam63):
                                enumParam = enumParam63;
                        }
                        i._itemData = dataItem.byId.get(enumParam);
                    }
                    v = Const.prettifyPrice(cast(i._itemData.props.power, Float));
                default:
                    v = 0;
            }
            pack.realVal += v;
            pack.gems.push(i);
            remain -= v;
            remainSlots--;
            if (remainSlots == 0) {
                break;
            }
        }
        return pack;
    }

    public function _pickGemForPack(maxValue: Int): tool.InventItem {
        var enumParam: String;
        var iKind6: tool.InventItemKind;
        var prettifyPrice: Int;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind3: tool.InventItemKind;
        var iKind7: tool.InventItemKind;
        var prettifyPrice2: Int;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind4: tool.InventItemKind;
        var iKind8: tool.InventItemKind;
        var prettifyPrice3: Int;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind5: tool.InventItemKind;
        var inventItems: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
        for (item in (cast this.allGems.drawList : Array<{ var proba: Int; var value: tool.InventItem; }>)) {
            inventItems.push(item.value);
        }
        var gems: Array<tool.InventItem> = inventItems;
        for (i in gems) {
            var iKind: tool.InventItemKind;
            iKind = i.kind;
            var prettifyPrice4: Int;
            switch (iKind) {
                case PreciousLoot(_):
                    if (i._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem = Data.item;
                        var iKind2: tool.InventItemKind;
                        iKind2 = i.kind;
                        switch (iKind2) {
                            case Weapon(enumParam172):
                                enumParam = enumParam172;
                            case Active(enumParam173):
                                enumParam = enumParam173;
                            case Talisman(enumParam174):
                                enumParam = enumParam174;
                            case BagItem(enumParam175):
                                enumParam = enumParam175;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam176):
                                enumParam = enumParam176;
                            case PreciousLoot(enumParam177):
                                enumParam = enumParam177;
                            case Meta(enumParam178):
                                enumParam = enumParam178;
                            case Perk(enumParam179):
                                enumParam = enumParam179;
                            case Skin(enumParam180):
                                enumParam = enumParam180;
                            case Head(enumParam181):
                                enumParam = enumParam181;
                            case Aspect(enumParam182):
                                enumParam = enumParam182;
                            case BossRushStatueUnlock(enumParam183):
                                enumParam = enumParam183;
                        }
                        i._itemData = dataItem.byId.get(enumParam);
                    }
                    prettifyPrice4 = Const.prettifyPrice(cast(i._itemData.props.power, Float));
                default:
                    prettifyPrice4 = 0;
            }
            if (prettifyPrice4 >= maxValue) {
                this.allGems.setProba(i, 0);
            } else {
                iKind6 = i.kind;
                switch (iKind6) {
                    case PreciousLoot(_):
                        if (i._itemData == null) {
                            dataItem2 = Data.item;
                            iKind3 = i.kind;
                            switch (iKind3) {
                                case Weapon(enumParam184):
                                    enumParam = enumParam184;
                                case Active(enumParam185):
                                    enumParam = enumParam185;
                                case Talisman(enumParam186):
                                    enumParam = enumParam186;
                                case BagItem(enumParam187):
                                    enumParam = enumParam187;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam188):
                                    enumParam = enumParam188;
                                case PreciousLoot(enumParam189):
                                    enumParam = enumParam189;
                                case Meta(enumParam190):
                                    enumParam = enumParam190;
                                case Perk(enumParam191):
                                    enumParam = enumParam191;
                                case Skin(enumParam192):
                                    enumParam = enumParam192;
                                case Head(enumParam193):
                                    enumParam = enumParam193;
                                case Aspect(enumParam194):
                                    enumParam = enumParam194;
                                case BossRushStatueUnlock(enumParam195):
                                    enumParam = enumParam195;
                            }
                            i._itemData = dataItem2.byId.get(enumParam);
                        }
                        prettifyPrice = Const.prettifyPrice(cast(i._itemData.props.power, Float));
                    default:
                        prettifyPrice = 0;
                }
                if (prettifyPrice >= maxValue * 0.5) {
                    this.allGems.setProba(i, 2);
                } else {
                    iKind7 = i.kind;
                    switch (iKind7) {
                        case PreciousLoot(_):
                            if (i._itemData == null) {
                                dataItem3 = Data.item;
                                iKind4 = i.kind;
                                switch (iKind4) {
                                    case Weapon(enumParam196):
                                        enumParam = enumParam196;
                                    case Active(enumParam197):
                                        enumParam = enumParam197;
                                    case Talisman(enumParam198):
                                        enumParam = enumParam198;
                                    case BagItem(enumParam199):
                                        enumParam = enumParam199;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam200):
                                        enumParam = enumParam200;
                                    case PreciousLoot(enumParam201):
                                        enumParam = enumParam201;
                                    case Meta(enumParam202):
                                        enumParam = enumParam202;
                                    case Perk(enumParam203):
                                        enumParam = enumParam203;
                                    case Skin(enumParam204):
                                        enumParam = enumParam204;
                                    case Head(enumParam205):
                                        enumParam = enumParam205;
                                    case Aspect(enumParam206):
                                        enumParam = enumParam206;
                                    case BossRushStatueUnlock(enumParam207):
                                        enumParam = enumParam207;
                                }
                                i._itemData = dataItem3.byId.get(enumParam);
                            }
                            prettifyPrice2 = Const.prettifyPrice(cast(i._itemData.props.power, Float));
                        default:
                            prettifyPrice2 = 0;
                    }
                    if (prettifyPrice2 >= maxValue * 0.33) {
                        this.allGems.setProba(i, 8);
                    } else {
                        iKind8 = i.kind;
                        switch (iKind8) {
                            case PreciousLoot(_):
                                if (i._itemData == null) {
                                    dataItem4 = Data.item;
                                    iKind5 = i.kind;
                                    switch (iKind5) {
                                        case Weapon(enumParam208):
                                            enumParam = enumParam208;
                                        case Active(enumParam209):
                                            enumParam = enumParam209;
                                        case Talisman(enumParam210):
                                            enumParam = enumParam210;
                                        case BagItem(enumParam211):
                                            enumParam = enumParam211;
                                        case __D_Passive:
                                            enumParam = null;
                                        case Consumable(enumParam212):
                                            enumParam = enumParam212;
                                        case PreciousLoot(enumParam213):
                                            enumParam = enumParam213;
                                        case Meta(enumParam214):
                                            enumParam = enumParam214;
                                        case Perk(enumParam215):
                                            enumParam = enumParam215;
                                        case Skin(enumParam216):
                                            enumParam = enumParam216;
                                        case Head(enumParam217):
                                            enumParam = enumParam217;
                                        case Aspect(enumParam218):
                                            enumParam = enumParam218;
                                        case BossRushStatueUnlock(enumParam219):
                                            enumParam = enumParam219;
                                    }
                                    i._itemData = dataItem4.byId.get(enumParam);
                                }
                                prettifyPrice3 = Const.prettifyPrice(cast(i._itemData.props.power, Float));
                            default:
                                prettifyPrice3 = 0;
                        }
                        if (prettifyPrice3 >= maxValue * 0.15) {
                            this.allGems.setProba(i, 30);
                        } else {
                            this.allGems.setProba(i, 4);
                        }
                    }
                }
            }
        }
        return this.allGems.draw(null);
    }

    public function randomSpread(total: Int, nbStacks: Int, rseed: Rand): Array<Int> {
	var item: tool.InventItem = null;
	var tile: h2d.Tile = null;
	var n2: Null<Int> = 12632256;
	if (n2 == null) {
		n2 = 16777215;
	}
	var lastLog: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }> = cast level.LootGen.LAST_LOG;
	var icon: h2d.Tile;
	if (item != null) {
		icon = switch (item.kind) {
			case Weapon(id): Assets.getItem(id);
			case Active(id): Assets.getItem(id);
			case Talisman(id): Assets.getItem(id);
			case BagItem(id): Assets.getItem(id);
			case __D_Passive: null;
			case Consumable(id): Assets.getItem(id);
			case PreciousLoot(id): Assets.getItem(id);
			case Meta(id): Assets.getItem(id);
			case Perk(id): Assets.getItem(id);
			case Skin(id): Assets.getItem(id);
			case Head(id): Assets.getItem(id);
			case Aspect(id): Assets.getItem(id);
			case BossRushStatueUnlock(id): Assets.getItem(id);
		};
	} else {
		icon = tile;
	}
	lastLog.push({ icon: icon, str: Std.string(' -> Random spread: total=$total stacks=$nbStacks'), c: cast(n2, Int) });
	var list: Array<Int> = ([] : Array<Int>);
	if (nbStacks > 0) {
		list[nbStacks - 1] = cast(null, Int);
	}
	var stacks: Array<Int> = list;
	for (i in 0...nbStacks) {
		stacks[i] = 0;
	}
	if (total <= 0 || nbStacks <= 0) {
		return stacks;
	}
	if (total < stacks.length) {
		var i1: Int = 0;
		while (total > 0) {
			stacks[i1] = 1;
			total--;
		}
		Lib.shuffleVector((cast stacks : Array<Dynamic>), rseed.random);
		return stacks;
	}
	var value: Float = total / stacks.length;
	var avg: Int;
	if (value > 0.0) {
		var n3: Int = Std.int(value + 0.5);
		avg = (n3 < value ? n3 + 1 : n3);
	} else {
		if (value < 0.0) {
			var n4: Int = Std.int(value - 0.5);
			avg = (n4 < value ? n4 + 1 : n4);
		} else {
			avg = 0;
		}
	}
	for (i in 0...stacks.length) {
		stacks[i] = avg < total ? avg : total;
		total -= avg < total ? avg : total;
	}
	while (total > 0) {
		var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
		rseed.seed = seed;
		var n5: Int = 1 + ((Std.int(seed) & 1073741823) : Int) % ((avg - 1 + 1) : Int);
		var n: Int;
		if (total < n5) {
			n = total;
		} else {
			n = n5;
		}
		var stacksLength2: Int = stacks.length;
		var seed2: Float = (rseed.seed * 16807.0) % 2147483647.0;
		rseed.seed = seed2;
		var n6: Int = ((Std.int(seed2) & 1073741823) : Int) % stacksLength2;
		var varrmw: Int;
		varrmw = stacks[n6];
		stacks[n6] = varrmw + n;
		total -= n;
	}
	for (i in 0...stacks.length) {
		if (stacks[i] <= 1) {
			continue;
		}
		var n7: Int = Std.int(avg * 0.2);
		var n8: Int = Std.int(avg * 0.6);
		var seed3: Float = (rseed.seed * 16807.0) % 2147483647.0;
		rseed.seed = seed3;
		var n: Int = n7 + ((Std.int(seed3) & 1073741823) : Int) % ((n8 - n7 + 1) : Int);
		var varrmw: Int;
		varrmw = stacks[i];
		stacks[i] = varrmw - n;
		var stacksLength4: Int = stacks.length;
		var seed4: Float = (rseed.seed * 16807.0) % 2147483647.0;
		rseed.seed = seed4;
		var n9: Int = ((Std.int(seed4) & 1073741823) : Int) % stacksLength4;
		var varrmw: Int;
		varrmw = stacks[n9];
		stacks[n9] = varrmw + n;
	}
	return stacks;
}

    public function initAllGems(): Void {
        this.allGems = new RandList(this.rseed.random, cast null);
        this.allGems.add(tool.InventItem.fromItem("HugeGem", this.lootLevel), 1);
        this.allGems.add(tool.InventItem.fromItem("BigGem", this.lootLevel), 1);
        this.allGems.add(tool.InventItem.fromItem("MediumGem", this.lootLevel), 1);
        this.allGems.add(tool.InventItem.fromItem("SmallGem", this.lootLevel), 1);
        this.allGems.add(tool.InventItem.fromItem("MinorGem", this.lootLevel), 1);
    }

    public function addGemToMob(mob: { var m: Mob; var r: Room; }, kind: String): tool.InventItem {
        var item: tool.InventItem = tool.InventItem.fromItem(kind, null);
        this.finalizeItem(item, null, mob.r, ["mob"]);
        mob.m.loots.push(LootType.InvItem(item));
        return item;
    }

    public function specificGemOnMobs(): Int {
        var enumParam: String;
        var totalValue: Int = 0;
        for (e in this.mobs) {
            var inf: Rows.MobRow;
            inf = Data.mob.byId.get(e.m.kind);
            if (inf.props.gemDropSize != null) {
                var gemKind: String;
                if (this.lInfos.group == 4) {
                    var propsGemDropSize: Null<Int>;
                    propsGemDropSize = inf.props.gemDropSize;
                    if (propsGemDropSize == null) {
                        gemKind = "SmallGemScore";
                    } else {
                        var propsGemDropSize3: Int;
                        propsGemDropSize3 = cast(propsGemDropSize, Int);
                        gemKind = switch (propsGemDropSize3) {
                            case 1: "MediumGemScore";
                            case 2: "BigGemScore";
                            default: "SmallGemScore";
                        }
                    }
                } else {
                    var propsGemDropSize2: Null<Int>;
                    propsGemDropSize2 = inf.props.gemDropSize;
                    if (propsGemDropSize2 == null) {
                        gemKind = "SmallGem";
                    } else {
                        var propsGemDropSize4: Int;
                        propsGemDropSize4 = cast(propsGemDropSize2, Int);
                        gemKind = switch (propsGemDropSize4) {
                            case 1: "MediumGem";
                            case 2: "BigGem";
                            default: "SmallGem";
                        }
                    }
                }
                var i: tool.InventItem;
                i = this.addGemToMob(e, gemKind);
                var iKind: tool.InventItemKind;
                iKind = i.kind;
                var prettifyPrice: Int;
                switch (iKind) {
                    case PreciousLoot(_):
                        if (i._itemData == null) {
                            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem = Data.item;
                            var iKind2: tool.InventItemKind;
                            iKind2 = i.kind;
                            switch (iKind2) {
                                case Weapon(enumParam63):
                                    enumParam = enumParam63;
                                case Active(enumParam64):
                                    enumParam = enumParam64;
                                case Talisman(enumParam65):
                                    enumParam = enumParam65;
                                case BagItem(enumParam66):
                                    enumParam = enumParam66;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam67):
                                    enumParam = enumParam67;
                                case PreciousLoot(enumParam68):
                                    enumParam = enumParam68;
                                case Meta(enumParam69):
                                    enumParam = enumParam69;
                                case Perk(enumParam70):
                                    enumParam = enumParam70;
                                case Skin(enumParam71):
                                    enumParam = enumParam71;
                                case Head(enumParam72):
                                    enumParam = enumParam72;
                                case Aspect(enumParam73):
                                    enumParam = enumParam73;
                                case BossRushStatueUnlock(enumParam74):
                                    enumParam = enumParam74;
                            }
                            i._itemData = dataItem.byId.get(enumParam);
                        }
                        prettifyPrice = Const.prettifyPrice(cast(i._itemData.props.power, Float));
                    default:
                        prettifyPrice = 0;
                }
                totalValue += prettifyPrice;
            }
        }
        return totalValue;
    }

    public function randomGemOnMobs(): Int {
        var enumParam: String;
        this.rseed = new Rand(this.baseSeed + 1);
        var rlist: RandList = new RandList(this.rseed.random, cast null);
        rlist.add(1, 200);
        rlist.add(2, 100);
        rlist.add(3, 20);
        rlist.add(4, 4);
        rlist.add(5, 1);
        var totalValue: Int = 0;
        var n: Null<Int> = rlist.draw(null);
        var i1: Int = 0;
        while (i1 < cast(n, Int)) {
            i1++;
            var rseed: Rand = this.rseed;
            var list: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
            for (mob in this.mobs) {
                if (!mob.m.inShrine && mob.m.loots.length == 0) {
                    list.push(mob);
                }
            }
            var arrayPick: Dynamic = rseed.arrayPick((cast list : Array<Dynamic>));
            var e: { var m: Mob; var r: Room; } = arrayPick;
            if (e != null) {
                var gems: RandList = new RandList(this.rseed.random, cast null);
                if (this.lInfos.group == 4) {
                    gems.add("BigGemScore", 1);
                    gems.add("MediumGemScore", 10);
                    gems.add("SmallGemScore", 4);
                } else {
                    gems.add("BigGem", 1);
                    gems.add("MediumGem", 10);
                    gems.add("SmallGem", 4);
                }
                var i: tool.InventItem = this.addGemToMob(e, gems.draw(null));
                var iKind: tool.InventItemKind = i.kind;
                var prettifyPrice: Int;
                switch (iKind) {
                    case PreciousLoot(_):
                        if (i._itemData == null) {
                            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var iKind2: tool.InventItemKind = i.kind;
                            switch (iKind2) {
                                case Weapon(enumParam176): enumParam = enumParam176;
                                case Active(enumParam177): enumParam = enumParam177;
                                case Talisman(enumParam178): enumParam = enumParam178;
                                case BagItem(enumParam179): enumParam = enumParam179;
                                case __D_Passive: enumParam = null;
                                case Consumable(enumParam180): enumParam = enumParam180;
                                case PreciousLoot(enumParam181): enumParam = enumParam181;
                                case Meta(enumParam182): enumParam = enumParam182;
                                case Perk(enumParam183): enumParam = enumParam183;
                                case Skin(enumParam184): enumParam = enumParam184;
                                case Head(enumParam185): enumParam = enumParam185;
                                case Aspect(enumParam186): enumParam = enumParam186;
                                case BossRushStatueUnlock(enumParam187): enumParam = enumParam187;
                            }
                            i._itemData = dataItem.byId.get(enumParam);
                        }
                        prettifyPrice = Const.prettifyPrice(cast(i._itemData.props.power, Float));
                    default:
                        prettifyPrice = 0;
                }
                totalValue += prettifyPrice;
            } else {
                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "No mob for random gem", c: 16711680 });
                if (null == null) {
                    level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
                } else {
                    level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                    level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                    level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                }
            }
        }
        return totalValue;
    }

    public function rareCursedGemOnMobs(): Void {
        this.rseed = new Rand(this.baseSeed + 666);
        var rseed3: Rand = this.rseed;
        var seed: Float = (rseed3.seed * 16807.0) % 2147483647.0;
        rseed3.seed = seed;
        if (((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 <= 0.01) {
            var rseed2: Rand = this.rseed;
            var list: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
            for (mob in this.mobs) {
                if (!mob.m.elite && !mob.m.boss && !mob.m.inShrine && mob.m.loots.length == 0) {
                    list.push(mob);
                }
            }
            var e: { var m: Mob; var r: Room; } = rseed2.arrayPick((cast list : Array<Dynamic>));
            if (e != null) {
                this.addGemToMob(e, "CursedGem");
            } else {
                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "No mob for cursed gem", c: 16711680 });
                if (null == null) {
                    level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
                } else {
                    level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                    level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                    level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                }
            }
        }
    }

    public function addLegendaryGems(): Void {
        var rseed: Rand = this.rseed;
        var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = seed;
        if (((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 >= 0.002) {
            return;
        }
        var legendMobs: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
        for (mob2 in this.mobs) {
            if (mob2.m.loots.length == 0 && !mob2.m.boss && !mob2.m.inEgg && !mob2.m.inStone) {
                legendMobs.push(mob2);
            }
        }
        var mob: { var m: Mob; var r: Room; } = this.rseed.arrayPick((cast legendMobs : Array<Dynamic>));
        if (mob != null) {
            var i: tool.InventItem = tool.InventItem.fromItem("LegendGem", null);
            i.addAffix("Legendary", true);
            mob.m.loots.push(LootType.InvItem(i));
        }
    }

    public function generateMoneyDoor(): Float {
        var moneyDoorCosts: Float = 0.0;
        for (room in this.rooms) {
            var roomRType: String = room.rType;
            var enumParam: String;
            var compensate: Float;
            var i: tool.InventItem;
            switch (roomRType) {
                case "BuyableCellBonus":
                    moneyDoorCosts += this.initMoneyDoor(room, null, Std.int(cast 2500), Std.int(cast 25), null);
                case "BuyableTreasure":
                    var neverCompensateCost: Bool;
                    var value: Float;
                    var item: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var kind: tool.InventItemKind;
                    if (!(pr.Game.ME != null && pr.Game.ME.data.cgData != null && (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null).chargedObjectDisabled)) {
                        i = this.getFirstFreeItemDataIn(room);
                        if (i != null) {
                            if (i._itemData == null) {
                                item = Data.item;
                                kind = i.kind;
                                switch (kind) {
                                    case Weapon(enumParam218):
                                        enumParam = enumParam218;
                                    case Active(enumParam219):
                                        enumParam = enumParam219;
                                    case Talisman(enumParam220):
                                        enumParam = enumParam220;
                                    case BagItem(enumParam221):
                                        enumParam = enumParam221;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam222):
                                        enumParam = enumParam222;
                                    case PreciousLoot(enumParam223):
                                        enumParam = enumParam223;
                                    case Meta(enumParam224):
                                        enumParam = enumParam224;
                                    case Perk(enumParam225):
                                        enumParam = enumParam225;
                                    case Skin(enumParam226):
                                        enumParam = enumParam226;
                                    case Head(enumParam227):
                                        enumParam = enumParam227;
                                    case Aspect(enumParam228):
                                        enumParam = enumParam228;
                                    case BossRushStatueUnlock(enumParam229):
                                        enumParam = enumParam229;
                                }
                                i._itemData = item.byId.get(enumParam);
                            }
                            neverCompensateCost = cast(i._itemData.commonProps.neverCompensateCost, Bool);
                        } else {
                            neverCompensateCost = true;
                        }
                        compensate = (neverCompensateCost ? 0.0 : 0.66);
                        moneyDoorCosts += this.initMoneyDoor(room, i, (i == null ? 0.0 : i.getDefaultPriceWithAffixes() * 0.66), Std.int(cast 10), compensate);
                    }
                case "ImmortalityShrine":
                    moneyDoorCosts += this.initMoneyDoor(room, null, Std.int(cast 3000), Std.int(cast 40), null);
            }
            var roomRTemplate: String = room.rTemplate;
            switch (roomRTemplate) {
                case "BankMoneyDoor_Floor4":
                    var value2: Float = Std.int(cast 2000) + (cast(100,Int):Float) * (this.lootLevel - 1);
                    var rounded:Int = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0)));                moneyDoorCosts += this.initMoneyDoor(room, null, rounded, Std.int(cast 15), null);
                case "BankSpecial4":
                    var value3: Float = Std.int(cast 500) + (cast(100,Int):Float) * (this.lootLevel - 1);
                    var rounded:Int = Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0)));                moneyDoorCosts += this.initMoneyDoor(room, null, rounded, Std.int(cast 5), null);
                case "CryptEntrance":
                    if (!(pr.Game.ME != null && pr.Game.ME.data.cgData != null && (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null).chargedObjectDisabled)) {
                        i = this.getFirstFreeItemDataIn(room);
                        moneyDoorCosts += this.initMoneyDoor(room, i, i.getDefaultPriceWithAffixes(), Std.int(cast 30), null);}
                case "SpecializedShopMap", "SpecializedShopPoke", "SpecializedShopSkin":
                    if (!(pr.Game.ME != null && pr.Game.ME.data.cgData != null && (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null).chargedObjectDisabled)) {
                        i = this.getFirstFreeItemDataIn(room);
                        if (i != null) {
                            if (i._itemData == null) {
                                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var iKind: tool.InventItemKind = i.kind;
                                switch (iKind) {
                                    case Weapon(enumParam242):
                                        enumParam = enumParam242;
                                    case Active(enumParam243):
                                        enumParam = enumParam243;
                                    case Talisman(enumParam244):
                                        enumParam = enumParam244;
                                    case BagItem(enumParam245):
                                        enumParam = enumParam245;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam246):
                                        enumParam = enumParam246;
                                    case PreciousLoot(enumParam247):
                                        enumParam = enumParam247;
                                    case Meta(enumParam248):
                                        enumParam = enumParam248;
                                    case Perk(enumParam249):
                                        enumParam = enumParam249;
                                    case Skin(enumParam250):
                                        enumParam = enumParam250;
                                    case Head(enumParam251):
                                        enumParam = enumParam251;
                                    case Aspect(enumParam252):
                                        enumParam = enumParam252;
                                    case BossRushStatueUnlock(enumParam253):
                                        enumParam = enumParam253;
                                }
                                i._itemData = dataItem.byId.get(enumParam);
                            }
                            compensate = (cast(i._itemData.commonProps.neverCompensateCost, Bool) ? 0.0 : 0.66);
                            var value4: Float;
                            moneyDoorCosts += this.initMoneyDoor(room, i, (i == null ? 0.0 : i.getDefaultPriceWithoutAffixes()), Std.int(cast 50), compensate);}}
                default:
                    continue;
            }
        }
        return moneyDoorCosts;
    }

    public function getMinimumGoldAmount(): Int {
        var difficultyRatio: Float = 1.0;
        if (this.user != null) {
            difficultyRatio = this.user.br_getGoldRatio();
        }
        if (this.isBank) {
            return Math.ceil((cast Data.level.byId.get("Bank") : Rows.LevelRow2).minGold * difficultyRatio);
        }
        return Math.ceil(this.lInfos.minGold * difficultyRatio);
    }

    public function getLDPlacedGemsValue(): Int {
        var lootI: tool.InventItem;
        var kind2: tool.InventItemKind;
        var prettifyPrice: Int;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var enumParam: String;
        var total: Int = 0;
        for (loot in this.regLoots) {
            if (loot.tags.exists("LdMinor")) {
                lootI = loot.i;
                kind2 = lootI.kind;
                switch (kind2) {
                    case PreciousLoot(_):
                        if (lootI._itemData == null) {
                            dataItem = Data.item;
                            kind3 = lootI.kind;
                            switch (kind3) {
                                case Weapon(enumParam47):
                                    enumParam = enumParam47;
                                case Active(enumParam48):
                                    enumParam = enumParam48;
                                case Talisman(enumParam49):
                                    enumParam = enumParam49;
                                case BagItem(enumParam50):
                                    enumParam = enumParam50;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam51):
                                    enumParam = enumParam51;
                                case PreciousLoot(enumParam52):
                                    enumParam = enumParam52;
                                case Meta(enumParam53):
                                    enumParam = enumParam53;
                                case Perk(enumParam54):
                                    enumParam = enumParam54;
                                case Skin(enumParam55):
                                    enumParam = enumParam55;
                                case Head(enumParam56):
                                    enumParam = enumParam56;
                                case Aspect(enumParam57):
                                    enumParam = enumParam57;
                                case BossRushStatueUnlock(enumParam58):
                                    enumParam = enumParam58;
                            }
                            lootI._itemData = dataItem.byId.get(enumParam);
                        }
                        prettifyPrice = Const.prettifyPrice(cast(lootI._itemData.props.power, Float));
                    default:
                        prettifyPrice = 0;
                }
                total += prettifyPrice;
            }
        }
        return total;
    }

    public function generateHiddenGems(gemType: String): Void {
        var gem: tool.InventItem = tool.InventItem.fromItem(gemType, this.lootLevel);
        var room: Room = this.addItemInHiddenBlock(gem, null);
        if (room != null) {
            this.finalizeItem(gem, null, room, ["hidden"]);
        } else {
            var obj: Dynamic = "not enough hidden block spot for " + Std.string(gem);
            level.LootGen.LAST_LOG.push({ icon: null, str: " >>> WARNING: " + Std.string(obj), c: 12658701 });
        }
    }

    public function initBossLevelGold(): Void {
        var fromItem: tool.InventItem;
        var kind2: tool.InventItemKind;
        var value: Int;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var enumParam: String;
        var maxCount: Int;
        if (this.lInfos.group == 4) {
            return;
        }
        var gems: Array<String> = ["BigGem", "MediumGem", "SmallGem", "GreedGem"];
        var totalGold: Int = this.getMinimumGoldAmount();
        var list: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
        for (mob in this.mobs) {
            if (mob.m.boss) {
                list.push(mob);
            }
        }
        var boss: { var m: Mob; var r: Room; } = list[0];
        for (gemKind in gems) {
            fromItem = tool.InventItem.fromItem(gemKind, this.lootLevel);
            kind2 = fromItem.kind;
            switch (kind2) {
                case PreciousLoot(_):
                    if (fromItem._itemData == null) {
                        dataItem = Data.item;
                        kind3 = fromItem.kind;
                        switch (kind3) {
                            case Weapon(enumParam94):
                                enumParam = enumParam94;
                            case Active(enumParam95):
                                enumParam = enumParam95;
                            case Talisman(enumParam96):
                                enumParam = enumParam96;
                            case BagItem(enumParam97):
                                enumParam = enumParam97;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam98):
                                enumParam = enumParam98;
                            case PreciousLoot(enumParam99):
                                enumParam = enumParam99;
                            case Meta(enumParam100):
                                enumParam = enumParam100;
                            case Perk(enumParam101):
                                enumParam = enumParam101;
                            case Skin(enumParam102):
                                enumParam = enumParam102;
                            case Head(enumParam103):
                                enumParam = enumParam103;
                            case Aspect(enumParam104):
                                enumParam = enumParam104;
                            case BossRushStatueUnlock(enumParam105):
                                enumParam = enumParam105;
                        }
                        fromItem._itemData = dataItem.byId.get(enumParam);
                    }
                    value = Const.prettifyPrice(cast(fromItem._itemData.props.power, Float));
                default:
                    value = 0;
            }
            maxCount = Math.floor(totalGold / (3 * value));
            while (totalGold >= value) {
                if (maxCount <= 0 && gemKind != "GreedGem") {
                    break;
                }
                this.addGemToMob(boss, gemKind);
                totalGold -= value;
                maxCount--;
            }
        }
        if (totalGold > 0) {
            boss.m.loots.push(LootType.MoneyGem(totalGold));
        }
    }

    public function initGold(lootRooms: Array<Room>): Void {
        this.generateMoneyDoor();
        var minimumGold: Int = this.getMinimumGoldAmount();
        this.generateHiddenGems("SmallGem");
        var rseed2: Rand = this.rseed;
        this.generateHiddenGems((rseed2.rand() < 0.3 ? "MediumGem" : "SmallGem"));
        minimumGold -= this.specificGemOnMobs();
        minimumGold -= this.randomGemOnMobs();
        this.rareCursedGemOnMobs();
        minimumGold -= this.getLDPlacedGemsValue();
        var addMoneyToMob: ((Mob, Int) -> Void) = function(mob: Mob, value: Int) {
        mob.loots.push(LootType.MoneyGem(value));
        minimumGold = minimumGold - value;
    };
        this.rseed = new Rand(this.baseSeed + 6);
        var mob: { var m: Mob; var r: Room; };
        for (mob_it in this.mobs) {
            mob = mob_it;
            if (mob.m.elite && (cast Data.mob.byId.get(mob.m.kind) : Rows.MobRow).genTags & 1 << (11 : Int) == 0) {
                var mobM: Mob;
                mobM = mob.m;
                var values: Array<Float>;
                values = [500.0];
                var rseed4: Rand;
                rseed4 = this.rseed;
                var value2: Float;
                if (values.length == 1) {
                    if (Cdb.NO_RANDOM) {
                        value2 = values[0];
                    } else {
                        var value3: Float;
                        value3 = values[0];
                        var value4: Float;
                        if (rseed4 == null) {
                            value4 = 0.9 + Math.random() * 0.20000000000000007;
                        } else {
                            value4 = 0.9 + rseed4.rand() * 0.20000000000000007;
                        }
                        var value5: Float;
                        value5 = value3 * value4;
                        var value6: Float = (Type.typeof(values[0]) == Type.ValueType.TInt ? Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) : value5);
                        value2 = value6;
                    }
                } else {
                    if (rseed4 == null) {
                        var value7: Float;
                        value7 = values[0];
                        var value8: Float;
                        value8 = values[1];
                        value2 = value7 + Math.random() * (value8 - value7);
                    } else {
                        var value9: Float;
                        value9 = values[0];
                        value2 = value9 + rseed4.rand() * (values[1] - value9);
                    }
                }
                addMoneyToMob(mobM, Std.int(value2));
            }
        }
        this.rseed = new Rand(this.baseSeed + 7);
        var rseed5: Rand = this.rseed;
        var avg: Int = libs.MLib.round((0.5 + rseed5.rand() * 0.09999999999999998) * minimumGold / this.mobs.length);
        var minAvg: Int = Std.int(cast 20);
        var avg2: Int = (minAvg < avg ? avg : minAvg);
        avg = avg2;
        for (mob in this.mobs) {
            if (!mob.m.elite && (cast Data.mob.byId.get(mob.m.kind) : Rows.MobRow).genTags & 1 << (11 : Int) == 0) {
                var mobM2: Mob;
                mobM2 = mob.m;
                var rseed3: Rand;
                rseed3 = this.rseed;
                addMoneyToMob(mobM2, libs.MLib.round(avg * (0.95 + rseed3.rand() * 0.10000000000000009)));
            }
        }
        this.rseed = new Rand(this.baseSeed + 8);
        var values2: Array<Float> = [350.0];
        var rseed6: Rand = this.rseed;
        var value10: Float;
        if (values2.length == 1) {
            if (Cdb.NO_RANDOM) {
                value10 = values2[0];
            } else {
                var value11: Float;
                value11 = values2[0];
                var value12: Float;
                if (rseed6 == null) {
                    value12 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    value12 = 0.9 + rseed6.rand() * 0.20000000000000007;
                }
                var value13: Float;
                value13 = value11 * value12;
                var value14: Float = (Type.typeof(values2[0]) == Type.ValueType.TInt ? Std.int((value13 > 0.0 ? value13 + 0.5 : (value13 < 0.0 ? value13 - 0.5 : 0.0))) : value13);
                value10 = value14;
            }
        } else {
            if (rseed6 == null) {
                var value15: Float;
                value15 = values2[0];
                var value16: Float;
                value16 = values2[1];
                value10 = value15 + Math.random() * (value16 - value15);
            } else {
                var value17: Float;
                value17 = values2[0];
                value10 = value17 + rseed6.rand() * (values2[1] - value17);
            }
        }
        avg = Std.int(value10);
        var nbStacks: Int = Const.getIdealMobTier(libs.MLib.round(minimumGold / avg));
        if (minimumGold > 0) {
            var stacks: Array<Int> = this.randomSpread(minimumGold, nbStacks, this.rseed);
            var crooms: Array<Room> = cast lootRooms.copy();
            for (value in stacks) {
                var room: Room;
                room = this.rseed.arraySplice((cast crooms : Array<Dynamic>));
                if (this.addGoldChestIn(room, value)) {
                    minimumGold = minimumGold - value;
                }
                if (crooms.length == 0) {
                    crooms = cast lootRooms.copy();
                }
            }
        }
    }

    public function initLegendayPool(): Void {
        this.legendItems = new RandList(this.rseed.random, cast null);
        var item: tool.InventItem;
        var rtIterator153Rows = (cast (cast (Data.item.all)) : Array<Rows.ItemRow2>);
        for (kind in rtIterator153Rows) {
            if (!kind.droppable) {
                continue;
            }
            var proba: Int;
            switch (kind.group) {
                case 0, 1, 2, 3:
                    if (this.user != null && this.user.itemMeta.hasUnlockedItem(kind.id)) {
                        proba = Std.int(cast 15);
                    } else {
                        proba = Std.int(cast 2);
                    }
                case 4, 5, 6:
                    if (this.user != null && this.user.itemMeta.hasUnlockedItem(kind.id)) {
                        proba = Std.int(cast 40);
                    } else {
                        proba = Std.int(cast 3);
                    }
                default:
                    proba = 0;
            }
            if (proba == 0) {
                continue;
            }
            item = tool.InventItem.fromItem(kind.id, null);
            if (!item.canReceiveAffix("Legendary") || item.hasTag("NeedUnlockToDropAsLegendary") && (this.user == null || !this.user.itemMeta.hasUnlockedItem(kind.id)) || tool.DLC.itemIsPressHidden(kind.id)) {
                continue;
            }
            this.legendItems.add(item, proba);
        }
    }

    public function createLegendaryItem(levelBonus: Null<Int> = 0): tool.InventItem {
        var item: tool.InventItem = this.legendItems.draw(null);
        this.legendItems.remove(item);
        var overrideBaseLevel: Null<Bool> = null;
        this.finalizeLegendaryItem(item, levelBonus, overrideBaseLevel, null, null);
        return item;
    }

    public function generateLegendaries(): Void {
        var rpSelf = this;
        var legendaryAltarBonus: Float = (pr.Game.ME == null ? 0.0 : pr.Game.ME.data.legendaryAltarBonus);
        var bonus: Float = legendaryAltarBonus * 0.15;
        var chance: Float = 0.02 + bonus;
        var rseed2: Rand = this.rseed;
        var seed: Float = (rseed2.seed * 16807.0) % 2147483647.0;
        rseed2.seed = seed;
        if (((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < chance) {
            var altarRooms: Array<Room> = ([] : Array<Room>);
            for (room2 in this.rooms) {
                if (room2.rType == "Combat" && room2.map.countRoomPlatforms(room2.id, true) > 0) {
                    altarRooms.push(room2);
                }
            }
            var dh: tool.DecisionHelper<Room> = new tool.DecisionHelper<Room>((cast altarRooms : Array<Room>));
            for (i in 0...dh.elementsCount) {
                if (!dh.all[i].out) {
                    var item2: Room = dh.all[i].item;
                    var all: tool.DecisionHelper.DecisionElement<Room> = dh.all[i];
                    all.score += (item2.spawnDistance <= 3 ? -5.0 : (item2.spawnDistance <= 4 ? -1.0 : 0.0));
                }
            }
            for (i2 in 0...dh.elementsCount) {
                if (!dh.all[i2].out) {
                    var item3: Room = dh.all[i2].item;
                    var all2: tool.DecisionHelper.DecisionElement<Room> = dh.all[i2];
                    var score2: Float = all2.score;
                    var occupiedRoom: Null<Int> = (rpSelf.occupiedRooms.exists(item3) ? rpSelf.occupiedRooms.get(item3) : 0);
                    all2.score = score2 + -cast(occupiedRoom, Int) * 2;
                }
            }
            for (i3 in 0...dh.elementsCount) {
                if (!dh.all[i3].out) {
                    var all3: tool.DecisionHelper.DecisionElement<Room> = dh.all[i3];
                    var rpRoom = dh.all[i3].item;
                    var rseed3: Rand = rpSelf.rseed;
                    var seed2: Float = (rseed3.seed * 16807.0) % 2147483647.0;
                    rseed3.seed = seed2;
                    all3.score += ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0;
                }
            }
            var altarPlaced: Bool = false;
            while (true) {
                var flag: Bool;
                if (!altarPlaced) {
                    var n: Int = 0;
                    for (i4 in 0...dh.elementsCount) {
                        if (!dh.all[i4].out) {
                            n++;
                        }
                    }
                    flag = n != 0;
                } else {
                    flag = false;
                }
                if (!flag) {
                    break;
                }
                var room: Room = dh.getBest();
                var bonus1: Int = Math.round(cast 1);
                var item = this.createLegendaryItem(bonus1);
                var pfs: Array<Platform> = room.map.getRoomPlatforms(room.id, true);
                var pts: Array<{ var pf: Platform; var x: Int; }>;

                pts = ([] : Array<{ var pf: Platform; var x: Int; }>);
                for (pf in pfs) {
                    if (pf.wid < 3) {
                        continue;
                    }
                    var x: Iterator<Int> = new IntIterator(pf.left, pf.left + pf.wid - 1 + 1);
                    while (x.hasNext()) {
                        var x1: Int = x.next();
                        var n2: Int = x1 - pf.left;
                        var n3: Int = pf.left + pf.wid - 1 - x1;
                        var n4: Int = (n2 < n3 ? n2 : n3);
                        if (n4 <= 1) continue;
                        if (pf.occupations != null && pf.occupations.exists(x1 - 1 - pf.left) || pf.occupations != null && pf.occupations.exists(x1 - pf.left) || pf.occupations != null && pf.occupations.exists(x1 + 1 - pf.left)) {
                            continue;
                        }
                        var flag2: Bool;
                        if (!room.hasMarkerAt("SubTeleport", x1, pf.walkY) && !room.hasMarkerAt("RedTeleporter", x1, pf.walkY) && !room.hasMarkerAt("ZDoor", x1, pf.walkY)) {
                            var pfLMap: LevelMap = pf.lMap;
                            var spotK16: Int = 25;
                            var n5: Int = x1 + pf.walkY * pfLMap.wid;
                            if (n5 >= pfLMap.fastSpots.length) {
                                flag2 = false;
                            } else {
                                var fastSpot: SpotFlags = pfLMap.fastSpots[n5];
                                        if (fastSpot != null && (spotK16 > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK16 != 0) { flag2 = true; } else { flag2 = false; }
                            }
                        } else {
                            flag2 = true;
                        }
                        if (flag2) {
                            continue;
                        }
                        pts.push({ x: x1, pf: pf });
                    }
                }
                if (pts.length > 0) {
                    var dh1: tool.DecisionHelper<{ var pf: Platform; var x: Int; }> = new tool.DecisionHelper<{ var pf: Platform; var x: Int; }>((cast pts : Array<{ var pf: Platform; var x: Int; }>));
                    for (i5 in 0...dh1.elementsCount) {
                        if (!dh1.all[i5].out) {
                            var item4: { var pf: Platform; var x: Int; };
                            item4 = dh1.all[i5].item;
                            var all4: tool.DecisionHelper.DecisionElement<{ var pf: Platform; var x: Int; }> = dh1.all[i5];
                            all4.score += (item4.pf.wid >= 6 && item4.pf.wid <= 15 ? 5.0 : 0.0);
                        }
                    }
                    for (i6 in 0...dh1.elementsCount) {
                        if (!dh1.all[i6].out) {
                            var item5: { var pf: Platform; var x: Int; };
                            item5 = dh1.all[i6].item;
                            var pf2: Platform = item5.pf;
                            var x2: Int = item5.x;
                            var n6: Int = x2 - pf2.left;
                            var n7: Int = pf2.left + pf2.wid - 1 - x2;
                            var all5: tool.DecisionHelper.DecisionElement<{ var pf: Platform; var x: Int; }> = dh1.all[i6];
                            var score3: Float = all5.score;
                            var n8: Int = (n6 < n7 ? n6 : n7);
                            all5.score = score3 + (n8 >= 3 ? 1.0 : 0.0);
                        }
                    }
                    for (i7 in 0...dh1.elementsCount) {
                        if (!dh1.all[i7].out) {
                            var all6: tool.DecisionHelper.DecisionElement<{ var pf: Platform; var x: Int; }> = dh1.all[i7];
                            var rpPoint = dh1.all[i7].item;
                            var rseed4: Rand = rpSelf.rseed;
                            var seed3: Float = (rseed4.seed * 16807.0) % 2147483647.0;
                            rseed4.seed = seed3;
                            all6.score += ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0;
                        }
                    }
                    var pt: { var pf: Platform; var x: Int; };
                    pt = dh1.getBest();
                    room.loots.push(RoomLoot.LegendaryAltar(item, pt.x, pt.pf.walkY));
                    altarPlaced = true;
                    if (pr.Game.ME != null) {
                        pr.Game.ME.data.legendaryAltarBonus = -999.0;
                    }
                } else {
                    for (i8 in 0...dh.elementsCount) {
                        if (!dh.all[i8].out) {
                            if (dh.all[i8].item == room) {
                                dh.all[i8].out = true;
                            }
                        }
                    }
                }
            }
        } else {
            if (pr.Game.ME != null) {
                var data2: tool.GameData = pr.Game.ME.data;
                data2.legendaryAltarBonus += 1.0;
            }
        }
        var legendaryMobBonus: Float = (pr.Game.ME == null ? 0.0 : pr.Game.ME.data.legendaryMobBonus);
        var bonus = legendaryMobBonus * 0.02;
        var chance = 0.01 + bonus;
        var rseed5: Rand = this.rseed;
        var seed4: Float = (rseed5.seed * 16807.0) % 2147483647.0;
        rseed5.seed = seed4;
        if (((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0 < chance) {
            var legendMobs: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
            for (mob2 in this.mobs) {
                if (mob2.m.loots.length == 0 && !mob2.m.boss && !mob2.m.inEgg && !mob2.m.inStone) {
                    legendMobs.push(mob2);
                }
            }
            if (legendMobs.length > 0) {
                var mob: { var m: Mob; var r: Room; };
                mob = this.rseed.arraySplice((cast legendMobs : Array<Dynamic>));
                var n9: Null<Int> = (mob.m.elite ? 2 : 0);
                var item = this.createLegendaryItem(n9);
                mob.m.loots.push(LootType.InvItem(item));
                if (pr.Game.ME != null) {
                    pr.Game.ME.data.legendaryMobBonus = -1.0;
                }
            }
        } else {
            if (pr.Game.ME != null) {
                var data3: tool.GameData = pr.Game.ME.data;
                data3.legendaryMobBonus += 1.0;
            }
        }
        if (this.lFlags & (cast(1,Int) << 4) == 0) {
            this.addLegendaryGems();
        }
    }

    public function _addToShop(shopItems: Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>, item: tool.InventItem, cat: String, oldCat: Null<Int>): Void {
        if (item != null) {
            shopItems.push({ i: item, p: 0, cat: cat, oldCat: oldCat });
        }
    }

    public function makeGearShop(pool: tool.ItemPool, hasCats: Bool, rerolls: Int, shopItems: Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>, itemGroups: Array<Int>): Void {
        if(!((pr.Game.ME!=null && pr.Game.ME.data.cgData!=null) && ((pr.Game.ME!=null && pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).chargedObjectDisabled)){
            var itemCounts=(rerolls+1)*Std.int(cast 3);
            if(hasCats){ if(!((pr.Game.ME!=null && pr.Game.ME.data.cgData!=null) && ((pr.Game.ME!=null && pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).oldShopCategories)){
                    {var t="Brutality";for(r in 0...rerolls+1)for(j in 0...Std.int(cast 3)){
                            var item:tool.InventItem;
                            if(itemGroups!=null){
                                var selected=[for(el in shopItems)if(el.cat==t)el];
                                item=this.getRandomItemFromGroups(pool,itemGroups,itemCounts,selected,t);
                            }else{
                                item = pool.drawCond(function(i: tool.InventItem): Bool {
                                    var enumParam:String;
                                    if (i._itemData == null) {
                                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                        var iKind: tool.InventItemKind = i.kind;
                                        switch (iKind) {
                                            case Weapon(enumParam101):
                                                enumParam = enumParam101;
                                            case Active(enumParam102):
                                                enumParam = enumParam102;
                                            case Talisman(enumParam103):
                                                enumParam = enumParam103;
                                            case BagItem(enumParam104):
                                                enumParam = enumParam104;
                                            case __D_Passive:
                                                enumParam = null;
                                            case Consumable(enumParam105):
                                                enumParam = enumParam105;
                                            case PreciousLoot(enumParam106):
                                                enumParam = enumParam106;
                                            case Meta(enumParam107):
                                                enumParam = enumParam107;
                                            case Perk(enumParam108):
                                                enumParam = enumParam108;
                                            case Skin(enumParam109):
                                                enumParam = enumParam109;
                                            case Head(enumParam110):
                                                enumParam = enumParam110;
                                            case Aspect(enumParam111):
                                                enumParam = enumParam111;
                                            case BossRushStatueUnlock(enumParam112):
                                                enumParam = enumParam112;
                                        }
                                        i._itemData = dataItem.byId.get(enumParam);
                                    }
                                    var tier12: String = i._itemData.tier1;
                                    var str: String = t;
                                    var flag: Bool;
                                    if (tier12 != t) {
                                        if (i._itemData == null) {
                                            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var iKind2: tool.InventItemKind = i.kind;
                                            switch (iKind2) {
                                                case Weapon(enumParam113):
                                                    str = enumParam113;
                                                case Active(enumParam114):
                                                    str = enumParam114;
                                                case Talisman(enumParam115):
                                                    str = enumParam115;
                                                case BagItem(enumParam116):
                                                    str = enumParam116;
                                                case __D_Passive:
                                                    str = null;
                                                case Consumable(enumParam117):
                                                    str = enumParam117;
                                                case PreciousLoot(enumParam118):
                                                    str = enumParam118;
                                                case Meta(enumParam119):
                                                    str = enumParam119;
                                                case Perk(enumParam120):
                                                    str = enumParam120;
                                                case Skin(enumParam121):
                                                    str = enumParam121;
                                                case Head(enumParam122):
                                                    str = enumParam122;
                                                case Aspect(enumParam123):
                                                    str = enumParam123;
                                                case BossRushStatueUnlock(enumParam124):
                                                    str = enumParam124;
                                            }
                                            i._itemData = dataItem2.byId.get(str);
                                        }
                                        var tier22: String = i._itemData.tier2;
                                        str = t;
                                        flag = tier22 == t;
                                    } else {
                                        flag = true;
                                    }
                                    if (!flag) {
                                        if (i._itemData == null) {
                                            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var iKind3: tool.InventItemKind = i.kind;
                                            switch (iKind3) {
                                                case Weapon(enumParam125):
                                                    str = enumParam125;
                                                case Active(enumParam126):
                                                    str = enumParam126;
                                                case Talisman(enumParam127):
                                                    str = enumParam127;
                                                case BagItem(enumParam128):
                                                    str = enumParam128;
                                                case __D_Passive:
                                                    str = null;
                                                case Consumable(enumParam129):
                                                    str = enumParam129;
                                                case PreciousLoot(enumParam130):
                                                    str = enumParam130;
                                                case Meta(enumParam131):
                                                    str = enumParam131;
                                                case Perk(enumParam132):
                                                    str = enumParam132;
                                                case Skin(enumParam133):
                                                    str = enumParam133;
                                                case Head(enumParam134):
                                                    str = enumParam134;
                                                case Aspect(enumParam135):
                                                    str = enumParam135;
                                                case BossRushStatueUnlock(enumParam136):
                                                    str = enumParam136;
                                            }
                                            i._itemData = dataItem3.byId.get(str);
                                        }
                                        var flag2: Bool;
                                        if (i._itemData.tier1 == null) {
                                            if (i._itemData == null) {
                                                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                                var iKind4: tool.InventItemKind = i.kind;
                                                switch (iKind4) {
                                                    case Weapon(enumParam137):
                                                        str = enumParam137;
                                                    case Active(enumParam138):
                                                        str = enumParam138;
                                                    case Talisman(enumParam139):
                                                        str = enumParam139;
                                                    case BagItem(enumParam140):
                                                        str = enumParam140;
                                                    case __D_Passive:
                                                        str = null;
                                                    case Consumable(enumParam141):
                                                        str = enumParam141;
                                                    case PreciousLoot(enumParam142):
                                                        str = enumParam142;
                                                    case Meta(enumParam143):
                                                        str = enumParam143;
                                                    case Perk(enumParam144):
                                                        str = enumParam144;
                                                    case Skin(enumParam145):
                                                        str = enumParam145;
                                                    case Head(enumParam146):
                                                        str = enumParam146;
                                                    case Aspect(enumParam147):
                                                        str = enumParam147;
                                                    case BossRushStatueUnlock(enumParam148):
                                                        str = enumParam148;
                                                }
                                                i._itemData = dataItem4.byId.get(str);
                                            }
                                            flag2 = i._itemData.tier2 != null;
                                        } else {
                                            flag2 = true;
                                        }
                                        return !flag2;
                                    }else return true;});
                            }
                            this._addToShop(shopItems,item,t,null);
                        }}
                    {var t="Tactic";for(r in 0...rerolls+1)for(j in 0...Std.int(cast 3)){
                            var item:tool.InventItem;
                            if(itemGroups!=null){
                                var selected=[for(el in shopItems)if(el.cat==t)el];
                                item=this.getRandomItemFromGroups(pool,itemGroups,itemCounts,selected,t);
                            }else{
                                item = pool.drawCond(function(i: tool.InventItem): Bool {
                                    var enumParam:String;
                                    if (i._itemData == null) {
                                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                        var iKind: tool.InventItemKind = i.kind;
                                        switch (iKind) {
                                            case Weapon(enumParam101):
                                                enumParam = enumParam101;
                                            case Active(enumParam102):
                                                enumParam = enumParam102;
                                            case Talisman(enumParam103):
                                                enumParam = enumParam103;
                                            case BagItem(enumParam104):
                                                enumParam = enumParam104;
                                            case __D_Passive:
                                                enumParam = null;
                                            case Consumable(enumParam105):
                                                enumParam = enumParam105;
                                            case PreciousLoot(enumParam106):
                                                enumParam = enumParam106;
                                            case Meta(enumParam107):
                                                enumParam = enumParam107;
                                            case Perk(enumParam108):
                                                enumParam = enumParam108;
                                            case Skin(enumParam109):
                                                enumParam = enumParam109;
                                            case Head(enumParam110):
                                                enumParam = enumParam110;
                                            case Aspect(enumParam111):
                                                enumParam = enumParam111;
                                            case BossRushStatueUnlock(enumParam112):
                                                enumParam = enumParam112;
                                        }
                                        i._itemData = dataItem.byId.get(enumParam);
                                    }
                                    var tier12: String = i._itemData.tier1;
                                    var str: String = t;
                                    var flag: Bool;
                                    if (tier12 != t) {
                                        if (i._itemData == null) {
                                            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var iKind2: tool.InventItemKind = i.kind;
                                            switch (iKind2) {
                                                case Weapon(enumParam113):
                                                    str = enumParam113;
                                                case Active(enumParam114):
                                                    str = enumParam114;
                                                case Talisman(enumParam115):
                                                    str = enumParam115;
                                                case BagItem(enumParam116):
                                                    str = enumParam116;
                                                case __D_Passive:
                                                    str = null;
                                                case Consumable(enumParam117):
                                                    str = enumParam117;
                                                case PreciousLoot(enumParam118):
                                                    str = enumParam118;
                                                case Meta(enumParam119):
                                                    str = enumParam119;
                                                case Perk(enumParam120):
                                                    str = enumParam120;
                                                case Skin(enumParam121):
                                                    str = enumParam121;
                                                case Head(enumParam122):
                                                    str = enumParam122;
                                                case Aspect(enumParam123):
                                                    str = enumParam123;
                                                case BossRushStatueUnlock(enumParam124):
                                                    str = enumParam124;
                                            }
                                            i._itemData = dataItem2.byId.get(str);
                                        }
                                        var tier22: String = i._itemData.tier2;
                                        str = t;
                                        flag = tier22 == t;
                                    } else {
                                        flag = true;
                                    }
                                    if (!flag) {
                                        if (i._itemData == null) {
                                            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var iKind3: tool.InventItemKind = i.kind;
                                            switch (iKind3) {
                                                case Weapon(enumParam125):
                                                    str = enumParam125;
                                                case Active(enumParam126):
                                                    str = enumParam126;
                                                case Talisman(enumParam127):
                                                    str = enumParam127;
                                                case BagItem(enumParam128):
                                                    str = enumParam128;
                                                case __D_Passive:
                                                    str = null;
                                                case Consumable(enumParam129):
                                                    str = enumParam129;
                                                case PreciousLoot(enumParam130):
                                                    str = enumParam130;
                                                case Meta(enumParam131):
                                                    str = enumParam131;
                                                case Perk(enumParam132):
                                                    str = enumParam132;
                                                case Skin(enumParam133):
                                                    str = enumParam133;
                                                case Head(enumParam134):
                                                    str = enumParam134;
                                                case Aspect(enumParam135):
                                                    str = enumParam135;
                                                case BossRushStatueUnlock(enumParam136):
                                                    str = enumParam136;
                                            }
                                            i._itemData = dataItem3.byId.get(str);
                                        }
                                        var flag2: Bool;
                                        if (i._itemData.tier1 == null) {
                                            if (i._itemData == null) {
                                                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                                var iKind4: tool.InventItemKind = i.kind;
                                                switch (iKind4) {
                                                    case Weapon(enumParam137):
                                                        str = enumParam137;
                                                    case Active(enumParam138):
                                                        str = enumParam138;
                                                    case Talisman(enumParam139):
                                                        str = enumParam139;
                                                    case BagItem(enumParam140):
                                                        str = enumParam140;
                                                    case __D_Passive:
                                                        str = null;
                                                    case Consumable(enumParam141):
                                                        str = enumParam141;
                                                    case PreciousLoot(enumParam142):
                                                        str = enumParam142;
                                                    case Meta(enumParam143):
                                                        str = enumParam143;
                                                    case Perk(enumParam144):
                                                        str = enumParam144;
                                                    case Skin(enumParam145):
                                                        str = enumParam145;
                                                    case Head(enumParam146):
                                                        str = enumParam146;
                                                    case Aspect(enumParam147):
                                                        str = enumParam147;
                                                    case BossRushStatueUnlock(enumParam148):
                                                        str = enumParam148;
                                                }
                                                i._itemData = dataItem4.byId.get(str);
                                            }
                                            flag2 = i._itemData.tier2 != null;
                                        } else {
                                            flag2 = true;
                                        }
                                        return !flag2;
                                    }else return true;});
                            }
                            this._addToShop(shopItems,item,t,null);
                        }}
                    {var t="Survival";for(r in 0...rerolls+1)for(j in 0...Std.int(cast 3)){
                            var item:tool.InventItem;
                            if(itemGroups!=null){
                                var selected=[for(el in shopItems)if(el.cat==t)el];
                                item=this.getRandomItemFromGroups(pool,itemGroups,itemCounts,selected,t);
                            }else{
                                item = pool.drawCond(function(i: tool.InventItem): Bool {
                                    var enumParam:String;
                                    if (i._itemData == null) {
                                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                        var iKind: tool.InventItemKind = i.kind;
                                        switch (iKind) {
                                            case Weapon(enumParam101):
                                                enumParam = enumParam101;
                                            case Active(enumParam102):
                                                enumParam = enumParam102;
                                            case Talisman(enumParam103):
                                                enumParam = enumParam103;
                                            case BagItem(enumParam104):
                                                enumParam = enumParam104;
                                            case __D_Passive:
                                                enumParam = null;
                                            case Consumable(enumParam105):
                                                enumParam = enumParam105;
                                            case PreciousLoot(enumParam106):
                                                enumParam = enumParam106;
                                            case Meta(enumParam107):
                                                enumParam = enumParam107;
                                            case Perk(enumParam108):
                                                enumParam = enumParam108;
                                            case Skin(enumParam109):
                                                enumParam = enumParam109;
                                            case Head(enumParam110):
                                                enumParam = enumParam110;
                                            case Aspect(enumParam111):
                                                enumParam = enumParam111;
                                            case BossRushStatueUnlock(enumParam112):
                                                enumParam = enumParam112;
                                        }
                                        i._itemData = dataItem.byId.get(enumParam);
                                    }
                                    var tier12: String = i._itemData.tier1;
                                    var str: String = t;
                                    var flag: Bool;
                                    if (tier12 != t) {
                                        if (i._itemData == null) {
                                            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var iKind2: tool.InventItemKind = i.kind;
                                            switch (iKind2) {
                                                case Weapon(enumParam113):
                                                    str = enumParam113;
                                                case Active(enumParam114):
                                                    str = enumParam114;
                                                case Talisman(enumParam115):
                                                    str = enumParam115;
                                                case BagItem(enumParam116):
                                                    str = enumParam116;
                                                case __D_Passive:
                                                    str = null;
                                                case Consumable(enumParam117):
                                                    str = enumParam117;
                                                case PreciousLoot(enumParam118):
                                                    str = enumParam118;
                                                case Meta(enumParam119):
                                                    str = enumParam119;
                                                case Perk(enumParam120):
                                                    str = enumParam120;
                                                case Skin(enumParam121):
                                                    str = enumParam121;
                                                case Head(enumParam122):
                                                    str = enumParam122;
                                                case Aspect(enumParam123):
                                                    str = enumParam123;
                                                case BossRushStatueUnlock(enumParam124):
                                                    str = enumParam124;
                                            }
                                            i._itemData = dataItem2.byId.get(str);
                                        }
                                        var tier22: String = i._itemData.tier2;
                                        str = t;
                                        flag = tier22 == t;
                                    } else {
                                        flag = true;
                                    }
                                    if (!flag) {
                                        if (i._itemData == null) {
                                            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var iKind3: tool.InventItemKind = i.kind;
                                            switch (iKind3) {
                                                case Weapon(enumParam125):
                                                    str = enumParam125;
                                                case Active(enumParam126):
                                                    str = enumParam126;
                                                case Talisman(enumParam127):
                                                    str = enumParam127;
                                                case BagItem(enumParam128):
                                                    str = enumParam128;
                                                case __D_Passive:
                                                    str = null;
                                                case Consumable(enumParam129):
                                                    str = enumParam129;
                                                case PreciousLoot(enumParam130):
                                                    str = enumParam130;
                                                case Meta(enumParam131):
                                                    str = enumParam131;
                                                case Perk(enumParam132):
                                                    str = enumParam132;
                                                case Skin(enumParam133):
                                                    str = enumParam133;
                                                case Head(enumParam134):
                                                    str = enumParam134;
                                                case Aspect(enumParam135):
                                                    str = enumParam135;
                                                case BossRushStatueUnlock(enumParam136):
                                                    str = enumParam136;
                                            }
                                            i._itemData = dataItem3.byId.get(str);
                                        }
                                        var flag2: Bool;
                                        if (i._itemData.tier1 == null) {
                                            if (i._itemData == null) {
                                                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                                var iKind4: tool.InventItemKind = i.kind;
                                                switch (iKind4) {
                                                    case Weapon(enumParam137):
                                                        str = enumParam137;
                                                    case Active(enumParam138):
                                                        str = enumParam138;
                                                    case Talisman(enumParam139):
                                                        str = enumParam139;
                                                    case BagItem(enumParam140):
                                                        str = enumParam140;
                                                    case __D_Passive:
                                                        str = null;
                                                    case Consumable(enumParam141):
                                                        str = enumParam141;
                                                    case PreciousLoot(enumParam142):
                                                        str = enumParam142;
                                                    case Meta(enumParam143):
                                                        str = enumParam143;
                                                    case Perk(enumParam144):
                                                        str = enumParam144;
                                                    case Skin(enumParam145):
                                                        str = enumParam145;
                                                    case Head(enumParam146):
                                                        str = enumParam146;
                                                    case Aspect(enumParam147):
                                                        str = enumParam147;
                                                    case BossRushStatueUnlock(enumParam148):
                                                        str = enumParam148;
                                                }
                                                i._itemData = dataItem4.byId.get(str);
                                            }
                                            flag2 = i._itemData.tier2 != null;
                                        } else {
                                            flag2 = true;
                                        }
                                        return !flag2;
                                    }else return true;});
                            }
                            this._addToShop(shopItems,item,t,null);
                        }}
                }else{
                    for(group in itemGroups)for(r in 0...rerolls+1)for(j in 0...Std.int(cast 3)){
                        var item=pool.drawCond(i->i.isGroup(group));
                        this._addToShop(shopItems,item,null,group);
                    }
                }
            }else{
                for(r in 0...rerolls+1)for(j in 0...Std.int(cast 3)){
                    var item=itemGroups!=null?this.getRandomItemFromGroups(pool,itemGroups,itemCounts,shopItems,null):pool.draw();
                    this._addToShop(shopItems,item,null,null);
                }
            }
            var tooFew=shopItems.length<rerolls*Std.int(cast 3)*(hasCats?3:1);
        }
    }

    public function getRandomItemFromGroups(pool: tool.ItemPool, groups: Array<Int>, maxItemsCount: Int, drawnItems: Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>, tier: String): tool.InventItem {
        var rlist: RandList = new RandList(this.rseed.random, cast (null : Array<Int>));
        var getCond: ((Int) -> (({ var getItemKind(default, never): (Void -> String); var hasTierScaling(default, never): (Void -> Bool); var isGroup(default, never): ((Int) -> Bool); var isTierCategory(default, never): ((String) -> Bool); }) -> Bool)) = (function(n: Int): (({ var getItemKind(default, never): (Void -> String); var hasTierScaling(default, never): (Void -> Bool); var isGroup(default, never): ((Int) -> Bool); var isTierCategory(default, never): ((String) -> Bool); }) -> Bool) { return function(item) {
            if (item.isGroup(n) && (tier == null || item.isTierCategory(tier) || !item.hasTierScaling())) {
                if (pr.Game.ME != null && pr.Game.ME.isBossRush()) {
                    var valid = if (pr.Game.ME != null && pr.Game.ME.isBossRush()) {
                        var mainTier = this.hero.inventory.getMainTier(true);
                        item.isTierCategory(mainTier) || !item.hasTierScaling();
                    } else false;
                    if (valid) return !pr.Game.ME.bossRush.isItemDisabled(item.getItemKind());
                    return false;
                }
                return true;
            }
            return false;
        }; });
        var getProportion: ((tool.ItemPool, Int) -> Float) = (pool, group) -> pool.countCond((i) -> i.isGroup(group)) / pool.all.length;
        for (group in groups) {
            if (pool.countCond(getCond(group)) > 0) {
                var expected = maxItemsCount * getProportion(pool, group);
                var matches = drawnItems.filter(item -> item.i.isGroup(group));
                var missing = expected - matches.length;
                var weight = missing * 10.0;
                rlist.add(group, Std.int(weight > 0.0 ? weight + 0.5 : weight < 0.0 ? weight - 0.5 : 0.0));
            }
        }
        if (rlist.drawList.length <= 0) {
            return null;
        }
        var cond: (({ var getItemKind(default, never): (Void -> String); var hasTierScaling(default, never): (Void -> Bool); var isGroup(default, never): ((Int) -> Bool); var isTierCategory(default, never): ((String) -> Bool); }) -> Bool) = getCond(cast((rlist.draw(null) : Null<Int>), Int));
        var i: tool.InventItem = null;
        while (i == null && pool.countCond(cond) > 0) {
            i = pool.drawCond(cond);
        }
        return i;
    }

    public function makeKitchenShop(shopItems: Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>): Void {
        var i: Int;
        var n: Int;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
            var cgData: CustomGameData = (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null);
            if (cgData.chargedObjectDisabled) {
                return;
            }
        }
        this._addToShop(shopItems, tool.InventItem.fromItem("FlaskRefill", null), null, null);
        if (this.user != null && this.user.br_hasInfection()) {
            this._addToShop(shopItems, tool.InventItem.fromItem("InfectionRemedy", null), null, null);
        }
        this._addToShop(shopItems, this.pickHealing(0, 1, false), null, null);
        i = 0;
        n = Std.int(cast 3) - shopItems.length;
        while (i < n) {
            i++;
            this._addToShop(shopItems, this.pickHealing(1, 0, false), null, null);
        }
    }

    public function finalizeShop(type: MerchantType, mItems: Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>, room: Room, isMimic: Bool = false): Void {
        if (mItems.length > 0) {
            var n: Int = Std.int(cast 2);
            var itemLevelBonus: Null<Int> = (room.genData.itemLevelBonus != null ? room.genData.itemLevelBonus : 0);
            var iLevelBonus: Int = n + cast(itemLevelBonus, Int);
            var goldImpactRatio: Float = 1.0 / mItems.length;
            Lib.shuffleArray((cast mItems : Array<Dynamic>), this.rseed.random);
            var i: Int = mItems.length - 1;
            while (i >= 0) {
                var n2: Int;
                n2 = i;
                i--;
                var item: { @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; };
                item = mItems[n2];
                if (item != null && item.i != null) {
                    this.finalizeItem(item.i, iLevelBonus, room, ["shop"]);
                    item.p = item.i.getDefaultPriceWithAffixes();
                } else {
                    var obj: Dynamic;
                    obj = "Null item in shop " + Std.string(room);
                    level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + Std.string(obj), c: 16711680 });
                    if (null == null) {
                        level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
                    } else {
                        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                        level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                    }
                    mItems.splice(i, 1);
                }
            }
        } else {
            var obj2: Dynamic = "Empty shop " + Std.string(type);
            level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + Std.string(obj2), c: 16711680 });
            if (null == null) {
                level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
            } else {
                level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
            }
        }
        var merchantData: MerchantData = new MerchantData(type, mItems, room.rType == "ShopMimic" || isMimic);
        room.merchant = merchantData;
        this.shops.push({ r: room, m: merchantData });
    }
}
