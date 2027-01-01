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
import libs.heaps.slib.SpriteLib;
import libs.misc.Lib;
import steam.Api;

class LootGen {
    public static var LAST_LOG: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }> = [];
    public static var trueFoodKinds: Array<FoodKind> = [FoodKind.Carnivorous, FoodKind.Vegetarian, FoodKind.Monstrous, FoodKind.Frugivore, FoodKind.Castlevanious, FoodKind.Baguette, FoodKind.HalfLife, FoodKind.Cheese];

    public var user: User;
    public var maps: Array<LevelMap>;
    public var rooms: Array<Room>;
    public var platforms: Array<Platform>;
    public var lInfos: Data.Level;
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
    public var allGems: RandList<tool.InventItem>;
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
    public var legendItems: RandList<tool.InventItem>;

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
        this.lInfos = (maps[0].infos);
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
        if (owner.id == Data.LevelKind.Bank) {
            this.prepareLootGenForBank();
        } else {
            this.isBank = false;
        }
        this.isBankTransition = this.lInfos.id == Data.LevelKind.T_Bank;
        this.armory = (this.lInfos.id == Data.LevelKind.PrisonStart && user.itemMeta.hasUnlockedItem("ArmoryUnlock") && (pr.Game.ME == null || pr.Game.ME.data.cgData == null || !((pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null) : CustomGameData).itemIsLocked("ArmoryUnlock"))) || this.lInfos.id == Data.LevelKind.TrainingDojo;
        this.itemGen = new ItemGen(this.baseSeed, this.lInfos.group == Data.Level_group.Scoring);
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

    public static function isDualWeapon(item: Data.Item): Bool {
        var tags: Array<Data.Item_tags> = untyped item.tags;
        var i = 0;
        while (i < tags.length) {
            var tag: Data.Item_tags = tags[i++];
            if (tag.tagId == Data.ItemTagKind.DualWeaponBase || tag.tagId == Data.ItemTagKind.DualWeaponOffhand) {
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

    public function getLevelInfos(): Data.Level {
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

    public function dropInScore(e: Data.Item): Bool {
        if (this.lInfos.group != Data.Level_group.Scoring) {
            return false;
        }
        var tags: Array<Data.Item_tags> = e.tags;
        var i: Int = 0;
        while (i < tags.length) {
            var t: Data.Item_tags = tags[i++];
            if (t.tagId == Data.ItemTagKind.DontDropInDailies) {
                return false;
            }
        }
        if (tool.DLC.itemIsPressHidden(e.id.toString())) {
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

    public function initItemPool(cond: ((Data.Item) -> Bool), checkCustom: Bool = true): tool.ItemPool {
        var filter: ((Data.Item) -> Bool) = (e) -> {
            if (!e.droppable) {
                return false;
            }
            if (checkCustom && pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                var cgData: CustomGameData = (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null);
                if (cgData.itemIsLocked(e.id.toString())) {
                    return false;
                }
            }
            if (this.user != null && !this.user.itemMeta.hasUnlockedItem(e.id.toString()) && !this.dropInScore(e)) {
                return false;
            }
            return cond(e);
        };
        var items: Array<Data.Item> = ([] : Array<Data.Item>);
        for (item in Data.item.all.castArray()) {
            if (filter(item)) {
                items.push(item);
            }
        }
        return new tool.ItemPool((items), this.rseed);
    }

    public function initPools(): Void {
        var tier = "Brutality";
        this.brutalityPool = this.initItemPool(item -> item.tier1Id.toString() == tier || item.tier2Id.toString() == tier);
        var tier3 = "Tactic";
        this.finessePool = this.initItemPool(item -> item.tier1Id.toString() == tier3 || item.tier2Id.toString() == tier3);
        var tier2 = "Survival";
        this.survivalPool = this.initItemPool(item -> item.tier1Id.toString() == tier2 || item.tier2Id.toString() == tier2);
        this.activeGroups = [0, 1, 3];
        var groups = this.activeGroups;
        this.activePool = this.initItemPool(item -> groups.indexOf(item.group.toInt()) > -1);
        this.weaponGroups = [4, 5, 6];
        var groups2 = this.weaponGroups;
        this.weaponPool = this.initItemPool(item -> groups2.indexOf(item.group.toInt()) > -1);
        this.talismanPool = this.initItemPool((e) -> e.group == Data.Item_group.Talisman, false);
    }

    public function canPlaceHiddenWallBlock(pf: Platform, dir: Int): Bool {
        var hasColl: Bool;
        if (dir == -1) {
            var pfLMap: LevelMap = pf.lMap;
            var prevLeft: Int = pf.left - 1;
            var pfWalkY: Int = pf.walkY;
            hasColl = (pfLMap.hasColl(prevLeft, pfWalkY));
            hasColl = !hasColl;
        } else {
            var pfLMap2: LevelMap = pf.lMap;
            var cx: Int = pf.left + pf.wid - 1 + 1;
            var pfWalkY2: Int = pf.walkY;
            hasColl = (pfLMap2.hasColl(cx, pfWalkY2));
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
            var hasSpot: ((Int, Int) -> Bool) = (spot, cy) -> {
                var high: Int;
                var cellIdx: Int = cx + cy * map.wid;
                var fastSpots = map.fastSpots;
                if (cellIdx >= fastSpots.length) {
                    return false;
                }
                var fastSpot: SpotFlags = map.fastSpots[cellIdx];
                if (fastSpot != null) {
                    if (spot > 31) {
                        high = fastSpot.high;
                    } else {
                        high = fastSpot.low;
                    }
                } else {
                    return false;
                }
                return high & 1 << spot != 0;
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
            var prevLeft: Int;
            prevLeft = (pf.left : Int) - 1;
            var pfWalkY: Int;
            pfWalkY = pf.walkY;
            var flag: Bool;
            if (!(pfLMap.hasColl(prevLeft, pfWalkY))) {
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
            var cellIdx: Int;
            cellIdx = pf.left + (pf.walkY : Int) * pfLMap6.wid;
            var flag3: Bool;
            if (cellIdx >= pfLMap6.fastSpots.length) {
                flag3 = false;
            } else {
                var fastSpot: SpotFlags;
                fastSpot = pfLMap6.fastSpots[cellIdx];
                var spotK: Int = 5;
                if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag3 = true; } else { flag3 = false; }
            }
            var flag4: Bool;
            if (!flag3) {
                var pfLMap3: LevelMap;
                pfLMap3 = pf.lMap;
                var idx: Int;
                idx = (pf.left : Int) - 2 + (pf.walkY : Int) * pfLMap3.wid;
                if (idx >= pfLMap3.fastSpots.length) {
                    flag4 = false;
                } else {
                    var fastSpot2: SpotFlags;
                    fastSpot2 = pfLMap3.fastSpots[idx];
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
                var idx: Int;
                idx = pf.left + pf.wid - 1 + (pf.walkY : Int) * pfLMap7.wid;
                if (idx >= pfLMap7.fastSpots.length) {
                    flag5 = false;
                } else {
                    var fastSpot3: SpotFlags;
                    fastSpot3 = pfLMap7.fastSpots[idx];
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
                var idx: Int;
                idx = pf.left + pf.wid - 1 + 2 + (pf.walkY : Int) * pfLMap8.wid;
                if (idx >= pfLMap8.fastSpots.length) {
                    flag6 = false;
                } else {
                    var fastSpot4: SpotFlags;
                    fastSpot4 = pfLMap8.fastSpots[idx];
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
                var cx2: Int;
                cx2 = cx.next();
                var flag7: Bool;
                if (pf.lMap.checkCollRect(cx2 - 1, pf.collY, 3, 2, true)) {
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
                    ceilY = pf.lMap.getCeilY(cx2, pf.walkY, null, null);
                    if ((pf.collY : Int) - ceilY >= 4 && (pf.collY : Int) - ceilY <= 6) {
                        var pfLMap9: LevelMap;
                        pfLMap9 = pf.lMap;
                        var cellIdx: Int;
                        cellIdx = cx2 + (pf.walkY : Int) * pfLMap9.wid;
                        var flag8: Bool;
                        if (cellIdx >= pfLMap9.fastSpots.length) {
                            flag8 = false;
                        } else {
                            var fastSpot5: SpotFlags;
                            fastSpot5 = pfLMap9.fastSpots[cellIdx];
                            var spotK5: Int = 25;
                            if (fastSpot5 != null && (spotK5 > 31 ? fastSpot5.high : fastSpot5.low) & 1 << spotK5 != 0) { flag8 = true; } else { flag8 = false; }
                        }
                        var flag9: Bool;
                        if (!flag8) {
                            var pfLMap4: LevelMap;
                            pfLMap4 = pf.lMap;
                            var cellIdx: Int;
                            cellIdx = cx2 + (pf.walkY : Int) * pfLMap4.wid;
                            if (cellIdx >= pfLMap4.fastSpots.length) {
                                flag9 = false;
                            } else {
                                var fastSpot6: SpotFlags;
                                fastSpot6 = pfLMap4.fastSpots[cellIdx];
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
                            var cellIdx: Int;
                            cellIdx = cx2 + (pf.walkY : Int) * pfLMap10.wid;
                            if (cellIdx >= pfLMap10.fastSpots.length) {
                                flag10 = false;
                            } else {
                                var fastSpot7: SpotFlags;
                                fastSpot7 = pfLMap10.fastSpots[cellIdx];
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
                        var aboveCeilY: Int;
                        aboveCeilY = ceilY - 1;
                        var flag11: Bool;
                        if ((cx2 >= 0 && cx2 < pfLMap11.wid && ceilY - 1 >= 0 && ceilY - 1 < pfLMap11.hei) && (pfLMap11.collisions[cx2 + aboveCeilY * pfLMap11.wid] & 8 != 0)) {
                            if (pfLMap11.hasColl(cx2, aboveCeilY + 1)) {
                                flag11 = ({ var probeY: Int = aboveCeilY - 1; cx2 >= 0 && cx2 < pfLMap11.wid && probeY >= 0 && probeY < pfLMap11.hei && pfLMap11.collisions[cx2 + probeY * pfLMap11.wid] & 512 != 0; });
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
                            var leftCx: Int;
                            leftCx = cx2 - 1;
                            var aboveCeilY: Int;
                            aboveCeilY = ceilY - 1;
                            if ((leftCx >= 0 && leftCx < pfLMap5.wid && ceilY - 1 >= 0 && ceilY - 1 < pfLMap5.hei) && (pfLMap5.collisions[leftCx + aboveCeilY * pfLMap5.wid] & 8 != 0)) {
                                if (pfLMap5.hasColl(leftCx, aboveCeilY + 1)) {
                                    flag12 = ({ var probeY: Int = aboveCeilY - 1; leftCx >= 0 && leftCx < pfLMap5.wid && probeY >= 0 && probeY < pfLMap5.hei && pfLMap5.collisions[leftCx + probeY * pfLMap5.wid] & 512 != 0; });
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
                            var rightCx: Int;
                            rightCx = cx2 + 1;
                            var aboveCeilY: Int;
                            aboveCeilY = ceilY - 1;
                            if ((rightCx >= 0 && rightCx < pfLMap12.wid && ceilY - 1 >= 0 && ceilY - 1 < pfLMap12.hei) && (pfLMap12.collisions[rightCx + aboveCeilY * pfLMap12.wid] & 8 != 0)) {
                                if (pfLMap12.hasColl(rightCx, aboveCeilY + 1)) {
                                    flag13 = ({ var probeY: Int = aboveCeilY - 1; rightCx >= 0 && rightCx < pfLMap12.wid && probeY >= 0 && probeY < pfLMap12.hei && pfLMap12.collisions[rightCx + probeY * pfLMap12.wid] & 512 != 0; });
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
                        var leftCx: Int;
                        var walkY: Int;
                        var tileTest: Bool;
                        if ((cx2 >= 0 && cx2 < pfLMap13.wid && pfWalkY3 >= 0 && pfWalkY3 < pfLMap13.hei) && (pfLMap13.collisions[cx2 + pfWalkY3 * pfLMap13.wid] & 16 != 0)) {
                            tileTest = true;
                        } else {
                            lMap = pf.lMap;
                            leftCx = cx2 - 1;
                            walkY = pf.walkY;
                            tileTest = leftCx >= 0 && leftCx < lMap.wid && walkY >= 0 && walkY < lMap.hei && lMap.collisions[leftCx + walkY * lMap.wid] & 16 != 0;
                        }
                        var flag15: Bool;
                        if (!tileTest) {
                            var pfLMap14: LevelMap;
                            pfLMap14 = pf.lMap;
                            var rightCx: Int;
                            rightCx = cx2 + 1;
                            var pfWalkY4: Int;
                            pfWalkY4 = pf.walkY;
                            flag15 = rightCx >= 0 && rightCx < pfLMap14.wid && pfWalkY4 >= 0 && pfWalkY4 < pfLMap14.hei && pfLMap14.collisions[rightCx + pfWalkY4 * pfLMap14.wid] & 16 != 0;
                        } else {
                            flag15 = true;
                        }
                        if (flag15) {
                            continue;
                        }
                        this.hiddenBlockSpots.push({ pf: pf, pt: new tool.CPoint(cx2, pf.collY) });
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
                scroll = this.rseed.arrayPick(cast badUps);
            } else {
                if (badUps.length == 0) {
                    scroll = this.rseed.arrayPick(cast goodUps);
                } else {
                    var rseed: Rand;
                    rseed = this.rseed;
                    var seed: Float;
                    seed = (rseed.seed * 16807.0) % 2147483647.0;
                    rseed.seed = seed;
                    var pickGood: Bool;
                    pickGood = ((Std.int(seed) & 1073741823) : Int) % ((goodChance + badChance) : Int) < goodChance;
                    if (pickGood) {
                        scroll = this.rseed.arrayPick(cast goodUps);
                        badChance *= mul;
                    } else {
                        scroll = this.rseed.arrayPick(cast badUps);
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
        var hasFlag: Bool;
        var flag2: Bool;
        var ups: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
        if (this.isBank) {
            var prevTripleUps: Int = this.lInfos.tripleUps - 1;
            tripleUpsCnt = (prevTripleUps < 0 ? 0 : (prevTripleUps > 99999 ? 99999 : prevTripleUps));
        } else {
            tripleUpsCnt = this.lInfos.tripleUps;
        }
        for (i in 0...tripleUpsCnt) {
            ups.push(tool.InventItem.fromItem((pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll ? "TwitchAnyUp" : (this.lInfos.group == Data.Level_group.Scoring ? "AllUp" : "AnyUp")), null));
        }
        if (this.lInfos.bonusTripleScrollAfterBC != null && this.user != null && this.user.br_numActivated() >= this.lInfos.bonusTripleScrollAfterBC.difficultyLevel) {
            ups.push(tool.InventItem.fromItem((pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll ? "TwitchAnyUp" : (this.lInfos.group == Data.Level_group.Scoring ? "AllUp" : "AnyUp")), null));
        }
        var concat: Array<tool.InventItem> = cast ups.concat(this.initDoubleUps());
        ups = concat;
        var n2: Null<Int> = 13;
        var lootFlag: Null<Int> = null;
        var gameplayFlag: Null<Int> = null;
        var metaFlag: Null<Int> = null;
        var visualFlag: Null<Int> = null;
        var lInfosFlagsProps: Data.Level_flagsProps = this.lInfos.flagsProps;
        if (n2 != null) {
            hasFlag = lInfosFlagsProps.genFlags.toInt() & 1 << cast(n2, Int) != 0;
        } else {
            if (lootFlag != null) {
                hasFlag = lInfosFlagsProps.lootFlags.toInt() & 1 << cast(lootFlag, Int) != 0;
            } else {
                if (gameplayFlag != null) {
                    hasFlag = lInfosFlagsProps.gameplayFlags.toInt() & 1 << cast(gameplayFlag, Int) != 0;
                } else {
                    if (metaFlag != null) {
                        hasFlag = lInfosFlagsProps.metaFlags.toInt() & 1 << cast(metaFlag, Int) != 0;
                    } else {
                        hasFlag = visualFlag == null || lInfosFlagsProps.visualFlags.toInt() & 1 << cast(visualFlag, Int) != 0;
                    }
                }
            }
        }
        if (hasFlag) {
            return concat;
        }
        var quarterUpsCount: Int = this.lInfos.quarterUpsBC3 + this.lInfos.quarterUpsBC4;
        if (pr.Game.ME != null) {
            var me: pr.Game = pr.Game.ME;
            flag2 = me.bonusQuarterScrollLevels != null && cast((cast me.bonusQuarterScrollLevels : haxe.Constraints.IMap<Dynamic, Null<Bool>>).get(this.lInfos.id.toString()), Bool);
        } else {
            flag2 = false;
        }
        if (flag2) {
            quarterUpsCount++;
        }
        for (i in 0...quarterUpsCount) {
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
            var noFlag: Bool;
            if (this.lInfos.group != Data.Level_group.Scoring) {
                var n: Null<Int>;
                n = 3;
                var lInfosFlagsProps: Data.Level_flagsProps;
                lInfosFlagsProps = this.lInfos.flagsProps;
                var hasFlag: Bool;
                if (null != null) {
                    hasFlag = lInfosFlagsProps.genFlags.toInt() & 1 << cast(null, Int) != 0;
                } else {
                    if (n != null) {
                        hasFlag = lInfosFlagsProps.lootFlags.toInt() & 1 << cast(n, Int) != 0;
                    } else {
                        if (null != null) {
                            hasFlag = lInfosFlagsProps.gameplayFlags.toInt() & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                hasFlag = lInfosFlagsProps.metaFlags.toInt() & 1 << cast(null, Int) != 0;
                            } else {
                                hasFlag = null == null || lInfosFlagsProps.visualFlags.toInt() & 1 << cast(null, Int) != 0;
                            }
                        }
                    }
                }
                noFlag = !hasFlag;
            } else {
                noFlag = false;
            }
            if (noFlag) {
                var count: Null<Int>;
                count = Data.mob.byId.get("GenericEliteInfos").props.cellLoot;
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
            var mob: { var m: Mob; var r: Room; } = this.rseed.arrayPick(cast elites);
            item = this.createLegendaryItem(null);
            mob.m.loots.push(LootType.InvItem(item));
        }
    }

    public function generateBossLoot(boss: { var m: Mob; var r: Room; }): Void {
        if (this.lInfos.group == Data.Level_group.Scoring) {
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
                    case Weapon(id): enumParam = id;
                    case Active(id): enumParam = id;
                    case Talisman(id): enumParam = id;
                    case BagItem(id): enumParam = id;
                    case __D_Passive: enumParam = null;
                    case Consumable(id): enumParam = id;
                    case PreciousLoot(id): enumParam = id;
                    case Meta(id): enumParam = id;
                    case Perk(id): enumParam = id;
                    case Skin(id): enumParam = id;
                    case Head(id): enumParam = id;
                    case Aspect(id): enumParam = id;
                    case BossRushStatueUnlock(id): enumParam = id;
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
        if (this.lInfos.id == Data.LevelKind.Observatory || this.lInfos.id == Data.LevelKind.QueenArena) {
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
        if (this.lInfos.id == Data.LevelKind.Throne) {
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
            for (mob in (cast room.mobs : Array<Mob>)) {
                var mobEntry = { m: mob, r: room };
                var mobs: Array<{ var m: Mob; var r: Room; }>;
                mobs = cast this.mobs;
                mobs.push(mobEntry);
                if (mob.kind == "BlackBoilerRoom") {
                    continue;
                }
                if (mob.boss) {
                    bosses.push(mobEntry);
                } else {
                    if (mob.elite) {
                        elites.push(mobEntry);
                    } else {
                        normies.push(mobEntry);
                    }
                }
                if (!room.isInZBranch() && (Data.mob.byId.get(mob.kind).metaItems.length > 0 || Data.mob.byId.get(mob.kind).blueprints.length > 0 || mob.kind == "Earthquaker")) {
                    if (!mobByKind.exists(mob.kind)) {
                        var list: Array<{ var m: Mob; var r: Room; }>;
                        list = ([] : Array<{ var m: Mob; var r: Room; }>);
                        mobByKind.set(mob.kind, list);
                    }
                    var mob1001Kind2: String = mob.kind;
                    (mobByKind.get(mob1001Kind2) : Array<{var m:Mob;var r:Room;}>).push(mobEntry);
                }
            }
        }
        this.generateEliteLoot(elites);
        if (this.lInfos.group == Data.Level_group.Scoring && bosses.length == 0) {
            throw "there is no boss in this Daily Run!";
        }
        for (boss in bosses) {
            this.generateBossLoot(boss);
        }
        var flag: Bool;
        if (this.lInfos.group != Data.Level_group.Scoring) {
            var gen:Null<Int> = null;var loot:Null<Int> = 3;var gameplay:Null<Int> = null;var meta:Null<Int> = null;var visual:Null<Int> = null;var flags=this.lInfos.flagsProps;flag = !(gen!=null ? flags.genFlags.toInt() & 1 << cast(gen,Int) != 0 : (loot!=null ? flags.lootFlags.toInt() & 1 << cast(loot,Int) != 0 : (gameplay!=null ? flags.gameplayFlags.toInt() & 1 << cast(gameplay,Int) != 0 : (meta!=null ? flags.metaFlags.toInt() & 1 << cast(meta,Int) != 0 : (visual!=null ? flags.visualFlags.toInt() & 1 << cast(visual,Int) != 0 : true)))));
        } else {
            flag = false;
        }
        if (flag) {
            this.rseed = new Rand(this.baseSeed);
            for(i in 0...this.user.br_getCellMultiplier()){
                var mobPool: Array<{ var m: Mob; var r: Room; }>;
                mobPool = cast normies.copy();
                var total: Float = 0.0;
                for(mob in mobPool) {
                    var mobById: haxe.ds.StringMap<Dynamic> = Data.mob.byId;
                    var mob2: Data.Mob;
                    mob2 = mobById.get(mob.m.kind);
                    var props2: Data.Mob_props;
                    props2 = mob2.props;
                    var cellCount: Null<Float> = props2.cellRatioCount;
                    var cellCount2:Null<Float> = cellCount == null ? cast 1 : cellCount;
                    total += cast(cellCount2, Float);
                }
                var total2 = {            var rseed2: Rand = this.rseed;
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
                total2 *= 1.0 + this.lInfos.cellBonus;
                total2 *= 0.25;
                total = Std.int((total2 > 0.0 ? total2 + 0.5 : (total2 < 0.0 ? total2 - 0.5 : 0.0)));
                while(total>0.0 && mobPool.length>0) {
                    var mob:{var m:Mob;var r:Room;} = this.rseed.arraySplice((cast mobPool:Array<Dynamic>));
                    this._registerCells(null, "mobs");
                    var mob1M2: Mob = mob.m;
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
        var data: Data.Mob;
        if (this.user != null && this.lInfos.group != Data.Level_group.Scoring && (pr.Game.ME == null || !pr.Game.ME.isBossRush())) {
            var kind: { function hasNext(): Bool; function next(): String; } = mobByKind.keys();
            while (kind.hasNext()) {
                var kind: String = kind.next();
                var dataMob: cdb.Types.IndexId<Dynamic, Dynamic> = Data.mob;
                var byId: haxe.ds.StringMap<Dynamic> = dataMob.byId;
                data = byId.get(kind);
                var metaItems = data.metaItems;var idx=0;while(idx<metaItems.length) {var metaItem=metaItems[idx++];
                    var user: User = this.user;
                    var userItemMeta: tool.ItemMetaManager = user.itemMeta;
                    if (!userItemMeta.hasPermanentItem(metaItem.itemId.toString()) && this.user.br_getDifficulty() >= metaItem.minDifficulty) {
                        var metaItemItem: String = metaItem.itemId.toString();
                        var item = tool.InventItem.fromItem(metaItemItem, null);
                        var mob = (cast this.rseed.arrayPick(cast ((cast mobByKind:haxe.Constraints.IMap<String,Array<{var m:Mob;var r:Room;}>>).get(kind))) : {var m:Mob;var r:Room;}).m;
                        mob.loots.push(LootType.InvItem(item));
                    }
                }
            }
        }
        var flag3: Bool;
        if (this.user != null && this.lInfos.group != Data.Level_group.Scoring && (pr.Game.ME == null || !pr.Game.ME.isBossRush())) {
            var gen:Null<Int> = null;var loot:Null<Int> = 7;var gameplay:Null<Int> = null;var meta:Null<Int> = null;var visual:Null<Int> = null;var flags=this.lInfos.flagsProps;flag3 = !(gen!=null ? flags.genFlags.toInt() & 1 << cast(gen,Int) != 0 : (loot!=null ? flags.lootFlags.toInt() & 1 << cast(loot,Int) != 0 : (gameplay!=null ? flags.gameplayFlags.toInt() & 1 << cast(gameplay,Int) != 0 : (meta!=null ? flags.metaFlags.toInt() & 1 << cast(meta,Int) != 0 : (visual!=null ? flags.visualFlags.toInt() & 1 << cast(visual,Int) != 0 : true)))));
        } else {
            flag3 = false;
        }
        if (flag3) {
            this.addBlueprintOnBoss(bosses);
            this.addBlueprintOnMobs(mobByKind, (itemKind) -> Data.item.byId.get(itemKind).group == Data.Item_group.Skin);
            this.addBlueprintOnMobs(mobByKind, (itemKind) -> Data.item.byId.get(itemKind).group != Data.Item_group.Skin);
        }
        var flag4: Bool;
        if (this.lInfos.group != Data.Level_group.Scoring) {
            var gen:Null<Int> = null;var loot:Null<Int> = 3;var gameplay:Null<Int> = null;var meta:Null<Int> = null;var visual:Null<Int> = null;var flags=this.lInfos.flagsProps;flag4 = !(gen!=null ? flags.genFlags.toInt() & 1 << cast(gen,Int) != 0 : (loot!=null ? flags.lootFlags.toInt() & 1 << cast(loot,Int) != 0 : (gameplay!=null ? flags.gameplayFlags.toInt() & 1 << cast(gameplay,Int) != 0 : (meta!=null ? flags.metaFlags.toInt() & 1 << cast(meta,Int) != 0 : (visual!=null ? flags.visualFlags.toInt() & 1 << cast(visual,Int) != 0 : true)))));
        } else {
            flag4 = false;
        }
        if (flag4) {
            this.rseed = new Rand(this.baseSeed + 6);
            for (mob in this.mobs) {
                var mobById2: haxe.ds.StringMap<Dynamic> = Data.mob.byId;
                var inf: Data.Mob;
                inf = mobById2.get(mob.m.kind);
                if (inf.props.cellLoot != null) {
                    var infProps: Data.Mob_props;
                    infProps = inf.props;
                    var total: Int = cast(infProps.cellLoot, Int);
                    if (pr.Game.ME != null && pr.Game.ME.isBossRush()) {
                        var total2: Float = total;
                        total += Std.int(total2 * (1.0 + this.user.br_numActivated() / 10.0));
                    }
                    for(i in 0...total){
                        var mob1M4: Mob = mob.m;
                        mob1M4.loots.push(LootType.GenericCell);
                    }
                    this._registerCells(total, "specificMobs");
                }
            }
        }
        if (mobByKind.exists("Earthquaker")) {
            for (mob in (cast mobByKind.get("Earthquaker") : Array<{ var m: Mob; var r: Room; }>)) {
                var mob1M5: Mob = mob.m;
                var mLoots: Array<LootType> = cast mob1M5.loots;
                mLoots.push(LootType.HealDrop(cast((Data.mob.byId.get(mob.m.kind):Data.Mob).props.prct,Float)));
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
                var mob:{var m:Mob;var r:Room;} = rseed4.arrayPick(cast list2);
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
            var extra: RandList<Int> = new RandList(this.rseed.random, cast null);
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
                var arrayPick: Dynamic = rseed5.arrayPick(cast list3);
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
        if (flag6 && this.lInfos.group != Data.Level_group.Scoring) {
            var rseed7: Rand = this.rseed;
            var list4: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
            for (item4 in (cast normies:Array<{var m:Mob;var r:Room;}>)) {
                if (!item4.m.inShrine && item4.m.loots.length == 0 && item4.r.spawnDistance <= 4) {
                    list4.push(item4);
                }
            }
            var mob:{var m:Mob;var r:Room;} = rseed7.arrayPick(cast list4);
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
            var gems: RandList<String> = new RandList(this.rseed.random, cast null);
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
            id2 = Data.mob.byId.get(boss.m.kind).id.toString();
            var data: Data.Mob;
            data = dataMob.byId.get(id2);
            if (!data.genTags.has(Data.Mob_genTags.WorldBoss)) {
                continue;
            }
            var blueprintAddedCount: Int;
            blueprintAddedCount = 0;
            for (blueprint in data.blueprints.castArray()) {
                var dlc: String;
                dlc = blueprint.item.dlcId.toString();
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
                if (hasDlc && !this.user.itemMeta.hasRevealedItem(blueprint.itemId.toString()) && this.user.br_getDifficulty() >= blueprint.minDifficulty) {
                    var id3: String;
                    id3 = blueprint.rarity.id.toString();
                    if (id3 == "OverrideLimit") {
                        this.pushBlueprintInLists(boss, blueprint.itemId.toString());
                    } else {
                        if (blueprintAddedCount == 0) {
                            this.pushBlueprintInLists(boss, blueprint.itemId.toString());
                            blueprintAddedCount++;
                        }
                    }
                }
            }
        }
    }

    public function addBlueprintOnMobs(mobByKind: haxe.Constraints.IMap<Dynamic, Dynamic>, canDrop: ((String) -> Bool)): Void {
        var bpRandList: RandList<{ var itemKind: String; var mobKind: String; }> = new RandList(this.rseed.random, cast null);
        var chanceOfNothing: Float = 1.0;
        var hasAlways: Bool = false;
        var kind: { function hasNext(): Bool; function next(): String; } = mobByKind.keys();
        var mobEntry: { var m: Mob; var r: Room; };
        while (kind.hasNext()) {
            var kind: String = kind.next();
            var data: Data.Mob;
            data = Data.mob.byId.get(kind);
            if (data.genTags.has(Data.Mob_genTags.WorldBoss)) {
                continue;
            }
            for (blueprint in data.blueprints.castArray()) {
                var dlc: String = blueprint.item.dlcId.toString();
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
                if (hasDlc && !this.user.itemMeta.hasRevealedItem(blueprint.itemId.toString()) && this.user.br_getDifficulty() >= blueprint.minDifficulty && canDrop(blueprint.itemId.toString())) {
                    if (hasDlc && !this.user.itemMeta.hasRevealedItem(blueprint.itemId.toString()) && this.user.br_getDifficulty() >= blueprint.minDifficulty && blueprint.rarity.id == Data.BlueprintDropKind.OverrideLimit) {
                        for (mobEntry in (cast mobByKind.get(kind) : Array<{ var m: Mob; var r: Room; }>)) {
                            this.pushBlueprintInLists(mobEntry, blueprint.itemId.toString());
                        }
                    }
                    var chance2: Float = blueprint.rarity.chance;
                    if (chance2 >= 1.0) {
                        if (!hasAlways) {
                            bpRandList.clear();
                        }
                        hasAlways = true;
                        bpRandList.add({ mobKind: kind, itemKind: blueprint.itemId.toString() }, 1);
                    } else {
                        if (!hasAlways) {
                            var chance: Float = 1.0 - Math.pow(1.0 - blueprint.rarity.chance, (mobByKind.get(kind) : Array<{ var m: Mob; var r: Room; }>).length);
                            chanceOfNothing -= chance;
                            bpRandList.add({ mobKind: kind, itemKind: blueprint.itemId.toString() }, Math.round(chance * 100.0));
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
        if (this.lInfos.id == Data.LevelKind.PrisonDepths || this.lInfos.id == Data.LevelKind.PrisonCorrupt) {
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
        if (this.lInfos.id == Data.LevelKind.SewerDepths) {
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
            var dh2: tool.DecisionHelper<{ var m: Mob; var r: Room; }> = new tool.DecisionHelper(this.mobs);
            dh2.remove(function(e: { var m: Mob; var r: Room; }) return e.r.isInZBranch() || e.m.kind == "BatKamikaze");
            dh2.score(function(element1: { var m: Mob; var r: Room; }) {
                var rseed4: Rand = this.rseed;
                var seed3: Float = (rseed4.seed * 16807.0) % 2147483647.0;
                rseed4.seed = seed3;
                return ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0;
            });
            dh2.score(function(element2: { var m: Mob; var r: Room; }) return element2.r.spawnDistance >= 2 ? 10.0 : 0.0);
            mob = dh2.getBest();
            if (mob != null) {
                item = tool.InventItem.fromItem("SewerDepthsKey", null);
                mob.m.loots.push(LootType.InvItem(item));
                dh2.remove(function(element3) return element3 == mob);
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
        if (this.lInfos.id == Data.LevelKind.Shipwreck && !this.user.itemMeta.hasUnlockedItem("Trident")) {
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
            var propsCount: Null<Int> = Data.item.byId.get("TridentMap").props.count;
            var propsBonus: Float = cast(Data.item.byId.get("TridentMap").props.bonus, Float);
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
        var genData: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var truelleData: Data.Truelle;
        var lInfos: Data.Level;
        var props: Data.Level_props;
        var genData2: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var truelleData2: Data.Truelle;
        var lInfos10: Data.Level;
        var props2: Data.Level_props;
        var lInfos11: Data.Level;
        var props3: Data.Level_props;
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
        var pack: { var gems: Array<tool.InventItem>; var realVal: Int; };
        var room: Room;
        var data: Data.LoreRoom;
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
        var fn: (Void -> Void);
        var r1GenData: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var i: tool.InventItem;
        var lastLog: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var item7: h2d.Tile;
        var isSpotValid: (({ var pf: Platform; var pt: tool.CPoint; }) -> Bool);
        var filteredSpots2: Array<{ var pf: Platform; var pt: tool.CPoint; }>;
        var filteredSpots: Array<{ var pf: Platform; var pt: tool.CPoint; }>;
        var shopItems: Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>;
        var roomGenData8: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var roomGenData9: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var roomGenData10: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var list9: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info10: { var c: Int; var icon: h2d.Tile; var str: String; };
        var lastLog2: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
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
        var fn2: (Void -> Bool);
        var fn3: (Void -> Bool);
        var a: Data.Affix;
        var all: Array<Data.Item>;
        var item9: Data.Item;
        var allItems: Array<tool.InventItem>;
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
        var item11: Data.Item;
        var list24: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info25: { var c: Int; var icon: h2d.Tile; var str: String; };
        var list25: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info26: { var c: Int; var icon: h2d.Tile; var str: String; };
        var item13: Data.Item;
        var list26: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info27: { var c: Int; var icon: h2d.Tile; var str: String; };
        var list27: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info28: { var c: Int; var icon: h2d.Tile; var str: String; };
        var e: Data.Item;
        var list28: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info29: { var c: Int; var icon: h2d.Tile; var str: String; };
        var list29: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var info30: { var c: Int; var icon: h2d.Tile; var str: String; };
        var item18: Data.Item;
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
        var lastLog7: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var list36: Array<{ var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; }>;
        var l: { var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; };
        var list37: Array<{ var m: MerchantData; var r: Room; }>;
        var s: { var m: MerchantData; var r: Room; };
        this.rseed = new Rand(this.baseSeed);
        this.lFlags = this.lInfos.flagsProps.lootFlags.toInt();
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
        if (flag && this.lInfos.group != Data.Level_group.Challenge && this.lInfos.group != Data.Level_group.Scoring && (pr.Game.ME == null || !pr.Game.ME.isBossRush())) {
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
                    var rawBonuse: Float;
                    var value5: Float;
                    var value6: Float;
                    var killsMultiTreasure2: Null<Bool>;
                    var rawBonuse2: Float;
                    var perfectKillsBetterReward: Null<Bool>;
                    var perfectKillsBetterReward2: Null<Bool>;
                    var value17: Float;
                    var brLegendaryMultiTreasure2: Null<Bool>;
                    var iRight: tool.InventItem;
                    if(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).freeObjectDisabled){
                        genData = room.genData;
                        timedMultiTreasure2 = genData.timedMultiTreasure;
                        if (timedMultiTreasure2 == true) {
                            if (Data.truelle == null) {
                                truelleData = null;
                            } else {
                                truelleData = Data.truelle.byId.get("TimedDoorItemUpgradeBonus");
                            }
                            if (truelleData == null) {
                                rawBonuses = null;
                            } else {
                                rawBonuses = truelleData.value0;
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
                                items.push(tool.InventItem.fromItem(((pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll)?"TwitchAnyUp":(this.lInfos.group==Data.Level_group.Scoring?"AllUp":"AnyUp")), null));
                            } else {
                                items.push(this.pickAny(0, 0, 1));
                            }
                            lInfos = this.lInfos;
                            props = lInfos.props;
                            var hasBlueprint = props.timedBlueprintId != null && !this.user.itemMeta.hasRevealedItem(this.lInfos.props.timedBlueprintId.toString());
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
                                var midX=rect.cx+rect.wid*0.5;this.addBlueprintAt(room.map,Std.int(midX)+ox,rect.cy+rect.hei-1,this.lInfos.props.timedBlueprintId.toString(),false,false);
                            }
                        } else {
                            genData2 = room.genData;
                            killsMultiTreasure2 = genData2.killsMultiTreasure;
                            if (killsMultiTreasure2 == true) {
                                if (Data.truelle == null) {
                                    truelleData2 = null;
                                } else {
                                    truelleData2 = Data.truelle.byId.get("TimedDoorItemUpgradeBonus");
                                }
                                if (truelleData2 == null) {
                                    rawBonuses = null;
                                } else {
                                    rawBonuses = truelleData2.value0;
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
                                var i = 0;
                                for(item in items){
                                    if (item == null) {
                                        continue;
                                    }
                                    var bonusItemLevelBank=if (this.isBankTransition && this.user.game.data.bankReplacedLevel != null) {
                                        Data.level.byId.get(this.user.game.data.bankReplacedLevel).baseLootLevel;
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
                                    var from:Float=Std.int(rect.cx+rect.wid*0.5)-wid*0.5;var delta:Float=items.length-1;this.addFreeItemAt(room,Std.int(from+wid*i/(delta<1.0?1.0:delta)),rect.cy+rect.hei-1,item,null);
                                    i++;
                                }
                            } else {
                                if (pr.Game.ME != null && pr.Game.ME.isBossRush() && this.user.game.bossRush.currentStage == 0 || room.genData.brLegendaryMultiTreasure == true) {
                                    room.getMarkerRect("SpecialEquipment",null);for(rect in room.getMarkerRects("SpecialEquipment",null)){
                                        var items = ([] : Array<tool.InventItem>);
                                        items.push(this.pickAny(1, 0, 0, room.genData.brLegendaryMultiTreasure));
                                        items.push(this.pickAny(1, 1, 0, room.genData.brLegendaryMultiTreasure));
                                        items.push(this.pickAny(0, 1, 0, room.genData.brLegendaryMultiTreasure));
                                        var i = 0;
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
                                            var from:Float=Std.int(rect.cx+rect.wid*0.5)-wid*0.5;var delta:Float=items.length-1;this.addFreeItemAt(room,Std.int(from+wid*i/(delta<1.0?1.0:delta)),rect.cy+rect.hei-1,item,null);
                                            i++;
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
                    var marker=room.getMarker("SpecialEquipment",null);var cy=room.y+marker.cy+marker.height-1;var xMin=room.x+marker.cx;var xMax=room.x+marker.cx+marker.width-1;var pack=this.createGemPack(total,Std.int((xMax-xMin+1)*0.5));var xs:Array<Int>=[];for(item in pack.gems){if(xs.length==0){xs=[for(cx in xMin...xMax+1)cx];}this.finalizeItem(item,null,room,["timed"]);var choice:Null<Int>=this.rseed.arraySplice(xs);this.addFreeItemAt(room,choice,cy,item,null);}
                    if(this.lInfos.props.timedBlueprintId!=null){var map=room.map;var choice:Null<Int>=this.rseed.arraySplice(xs);this.addBlueprintAt(map,choice,cy,this.lInfos.props.timedBlueprintId.toString(),false,false);} if(cast(this.lInfos.props.timedScrolls,Int)>1){for(i in 0...cast(this.lInfos.props.timedScrolls,Int)-1){
                            var item=tool.InventItem.fromItem(((pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll)?"TwitchAnyUp":(this.lInfos.group==Data.Level_group.Scoring?"AllUp":"AnyUp")),null);var cx:Null<Int>=this.rseed.arraySplice(xs);xs.remove(cast(cx,Int)-1);xs.remove(cast(cx,Int)+1);this.finalizeItem(item,null,room,["timed"]);this.addFreeItemAt(room,cast(cx,Int),cy,item,null);
                        }
                    }
                case "Treasure":
                    if(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).freeObjectDisabled)this.fillRoomLootsWithTreasureChestContent(room,null);
            }
            data = Cdb.getLoreRoomData(room.rTemplate);
            if(data!=null&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).freeObjectDisabled)){
                var exams=data.examinables;var idx=0;while(idx<exams.length){var e=exams[idx++];
                    if ((cast e : Data.LoreRoom_examinables).customItemDrop != null) {
                        var item=tool.InventItem.fromItem(e.customItemDropId.toString(),null);this.finalizeItem(item,null,room,["lore"]);
                        room.loots.push(RoomLoot.LoreEventExaminableDrop(item, e.id));
                    }
                }
                if (data.roomLoot != null) {
                    var getInfectedFood=function(big: Bool): tool.InventItem {
                        var food: tool.InventItem = (big ? tool.InventItem.fromItem(level.LootGen.getLargeHealingKind(), 1) : tool.InventItem.fromItem(level.LootGen.getSmallHealingKind(), 1));
                        food.addAffix("InfectedFood", true);
                        return food;
                    };
                    switch(cast(data.roomLoot.toInt(),Int)){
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
            if(room.rType=="ScoringTreasure"||room.rType=="Entrance"&&this.lInfos.group==Data.Level_group.Scoring){
                var markers = room.getMarkersOfType("ScoringTreasure");
                var items = ([] : Array<tool.InventItem>);
                if(room.genData.altarItemGroup!=null){if(room.genData.altarItemGroup==4){for(i in 0...markers.length)items.push(item=this.weaponPool.drawGroup(4));}if(room.genData.altarItemGroup==5){for(i in 0...markers.length)items.push(item=this.weaponPool.drawGroup(5));}if(room.genData.altarItemGroup==6){for(i in 0...markers.length)items.push(item=this.weaponPool.drawGroup(6));}if(room.genData.altarItemGroup==3){for(i in 0...markers.length)items.push(item=this.activePool.drawGroup(3));}if(room.genData.altarItemGroup==1){for(i in 0...markers.length)items.push(item=this.activePool.drawGroup(1));}if(room.genData.altarItemGroup==0){for(i in 0...markers.length)items.push(item=this.activePool.drawGroup(0));}if(room.genData.altarItemGroup==7){for(i in 0...markers.length)items.push(item=this.talismanPool.draw());}}else{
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
                for(item2 in items){item=item2;
                    this.finalizeItem(item,null,(null:Room),null);var marker:Marker=this.rseed.arraySplice(markers);this.addFreeItemAt(room,room.x+marker.cx,room.y+marker.cy,item,null);
                }
            }}
        var r2: Room;
        var r2: Room;
        for (r in this.rooms) {
            r2 = r;
            if(r2.genData==null)continue;if(r2.genData.itemInWall!=null){item=tool.InventItem.fromItem(r2.genData.itemInWall,null);this.finalizeItem(item,null,(null:Room),null);var obj2:Dynamic="GenData: ItemInWall: "+Std.string(item);var noIcon:h2d.Tile=null; var item7:h2d.Tile;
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
                this.addItemInHiddenBlockInRoom(item, r2);
            }}
        var rlist: RandList<Int>;
        var type: MerchantType;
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
                filteredSpots2 = ([] : Array<{ var pf: Platform; var pt: tool.CPoint; }>);
                for (hiddenBlockSpot in this.hiddenBlockSpots) {
                    if (isSpotValid(hiddenBlockSpot)) {
                        filteredSpots2.push(hiddenBlockSpot);
                    }
                }
                filteredSpots = filteredSpots2;
                this.rseed = new Rand(this.baseSeed + 9);
                rlist = new RandList(this.rseed.random, cast (null:Array<Int>));
                rlist.add(1, 200);
                rlist.add(2, 20);
                rlist.add(3, 1);
                var i=0;var draw2:Null<Int>=rlist.draw(null);while(i<cast(draw2,Int)){i++;
                    item = this.pickHealing(100, 8, true);
                    r2 = this.addItemInHiddenBlock(item, filteredSpots);
                    if (r2 != null) {
                        this.finalizeItem(item, null, r2, ["hidden"]);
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
            var dh=new tool.DecisionHelper<Room>(lootRooms);dh.remove(function(r)return r.spawnDistance<l.minDistToSpawn||(l.maxDistToSpawn!=null&&r.spawnDistance>cast(l.maxDistToSpawn,Int))||r.flags.toInt()&2048!=0);for(k in 0...dh.elementsCount){if(!dh.all[k].out){var r=dh.all[k].item;var row=dh.all[k];var score=row.score;var n:Null<Int>=owner.occupiedRooms.exists(r)?owner.occupiedRooms.get(r):0;row.score=score+ -cast(n,Int)*2;}}dh.score(function(r)return owner.rseed.rand());var r2=dh.getBest();
            if (r2 == null) {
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
            switch(cast(l.kind.toInt(),Int)){
                case 0:
                    item=this.weaponPool.draw();
                case 1:
                    item=this.activePool.draw();
                case 2:
                    item=if((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)&&((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).freeObjectDisabled) null else this.rseed.random(2)==0?this.weaponPool.draw():this.activePool.draw();
                case 3:
                    item=
                    if (pr.Game.ME != null && pr.Game.ME.data._twitchMode && Std.int(cast 0) > 0 && pr.Game.ME != null && pr.Game.ME.data.twitchTalismanAffix) {
                        this.pickAny(1, 1, 0);
                    } else {
                        this.talismanPool.draw();
                    };
                case 4:
                    var kindId:String;                    var n12: Int = 0;
                    while (true) {
                        if (n12 >= ups.length) {
                            break;
                        }
                        item = ups[n12];
                        n12++;
                        kindId = item.getKindId();
                        var value41=(pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll)?"TwitchAnyUp":(this.lInfos.group==Data.Level_group.Scoring?"AllUp":"AnyUp");
                        if (kindId == value41) {
                            ups.remove(item);
                            break;
                        }
                    }
                    var value42=(pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll)?"TwitchAnyUp":(this.lInfos.group==Data.Level_group.Scoring?"AllUp":"AnyUp");
                    item=tool.InventItem.fromItem(value42,null);
            }
            if (item != null) {
                this.finalizeItem(item, null, (null:Room), null);
                var obj6:Dynamic="Level forced ["+Data.Level_specificLoots_kind.NAMES[cast(l.kind.toInt(),Int)]+"] added in "+Std.string(r2);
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
                this.addFreeItemIn(r2, item);
            } else {
                level.LootGen.LAST_LOG.push({icon:null,str:" >>> ERROR: "+Std.string("Cannot force item "+l.kind),c:16711680});
                var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
            }
        }
        if (this.lInfos.group == Data.Level_group.Scoring) {
            var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
            {var noItem:tool.InventItem=null;var noIcon:h2d.Tile=null;var item7:h2d.Tile;var n14: Null<Int> = 35583;
                if (n14 == null) {
                    n14 = 16777215;
                }
                var lastLog8=level.LootGen.LAST_LOG;
                if(noItem!=null){
                    var kind4: tool.InventItemKind = noItem.kind;
                    switch (kind4) {
                        case Weapon(id):
                            item7 = Assets.getItem(id);
                        case Active(id):
                            item7 = Assets.getItem(id);
                        case Talisman(id):
                            item7 = Assets.getItem(id);
                        case BagItem(id):
                            item7 = Assets.getItem(id);
                        case __D_Passive:
                            item7 = null;
                        case Consumable(id):
                            item7 = Assets.getItem(id);
                        case PreciousLoot(id):
                            item7 = Assets.getItem(id);
                        case Meta(id):
                            item7 = Assets.getItem(id);
                        case Perk(id):
                            item7 = Assets.getItem(id);
                        case Skin(id):
                            item7 = Assets.getItem(id);
                        case Head(id):
                            item7 = Assets.getItem(id);
                        case Aspect(id):
                            item7 = Assets.getItem(id);
                        case BossRushStatueUnlock(id):
                            item7 = Assets.getItem(id);
                    }
                } else {
                    item7 = noIcon;
                }
                lastLog8.push({ icon: item7, str: "ScoreMultiplier DROPPED:", c: cast(n14, Int) });}
            var i = 0;
            while (i < 8) {
                i++;
                var dh=new tool.DecisionHelper<Room>(lootRooms);dh.keepOnly(function(r)return r.rType=="Combat");for(k in 0...dh.elementsCount){if(!dh.all[k].out){var r=dh.all[k].item;var row=dh.all[k];var score=row.score;var n:Null<Int>=owner.occupiedRooms.exists(r)?owner.occupiedRooms.get(r):0;row.score=score+ -cast(n,Int)*2;}}dh.score(function(r)return owner.rseed.rand());var r2=dh.getBest();
                if (r2 == null) {
                    var noItem:tool.InventItem=null;var noIcon:h2d.Tile=null;var item7:h2d.Tile;var lastLog4=level.LootGen.LAST_LOG;
                    if(noItem!=null){
                        var kind5: tool.InventItemKind = noItem.kind;
                        switch (kind5) {
                            case Weapon(id):
                                item7 = Assets.getItem(id);
                            case Active(id):
                                item7 = Assets.getItem(id);
                            case Talisman(id):
                                item7 = Assets.getItem(id);
                            case BagItem(id):
                                item7 = Assets.getItem(id);
                            case __D_Passive:
                                item7 = null;
                            case Consumable(id):
                                item7 = Assets.getItem(id);
                            case PreciousLoot(id):
                                item7 = Assets.getItem(id);
                            case Meta(id):
                                item7 = Assets.getItem(id);
                            case Perk(id):
                                item7 = Assets.getItem(id);
                            case Skin(id):
                                item7 = Assets.getItem(id);
                            case Head(id):
                                item7 = Assets.getItem(id);
                            case Aspect(id):
                                item7 = Assets.getItem(id);
                            case BossRushStatueUnlock(id):
                                item7 = Assets.getItem(id);
                        }
                    } else {
                        item7 = noIcon;
                    }
                    lastLog4.push({ icon: item7, str: "No room for specific loot ComboMultDrop", c: 16777215 });
                    continue;}
                var i: tool.InventItem = tool.InventItem.fromItem("ComboMultDrop", null);
                this.finalizeItem(i,null,(null:Room),null);var obj7:Dynamic="Specific loot "+Std.string(i)+" forced in "+Std.string(r2);var noIcon:h2d.Tile=null; var item7:h2d.Tile;
                var n15: Null<Int> = 65535;
                if (n15 == null) {
                    n15 = 16777215;
                }
                lastLog5 = cast level.LootGen.LAST_LOG;
                if (i != null) {
                    var i1Kind: tool.InventItemKind = i.kind;
                    switch (i1Kind) {
                        case Weapon(id):
                            item7 = Assets.getItem(id);
                        case Active(id):
                            item7 = Assets.getItem(id);
                        case Talisman(id):
                            item7 = Assets.getItem(id);
                        case BagItem(id):
                            item7 = Assets.getItem(id);
                        case __D_Passive:
                            item7 = null;
                        case Consumable(id):
                            item7 = Assets.getItem(id);
                        case PreciousLoot(id):
                            item7 = Assets.getItem(id);
                        case Meta(id):
                            item7 = Assets.getItem(id);
                        case Perk(id):
                            item7 = Assets.getItem(id);
                        case Skin(id):
                            item7 = Assets.getItem(id);
                        case Head(id):
                            item7 = Assets.getItem(id);
                        case Aspect(id):
                            item7 = Assets.getItem(id);
                        case BossRushStatueUnlock(id):
                            item7 = Assets.getItem(id);
                    }
                } else {
                    item7=noIcon;
                }
                lastLog5.push({ icon: item7, str: Std.string(obj7), c: cast(n15, Int) });
                this.addFreeItemIn(r2, i);
            }
        }
        this.rseed = new Rand(this.baseSeed + 42);
        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
        level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + "SCROLLS" + " ============================================================", c: 16777215 });
        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
        var existingScrollRooms:Array<Room>=new Array();
        var canHostScroll: ((Room) -> Bool) = function(r: Room): Bool {
            if (r.spawnDistance >= 2 && r.rGroup != 6 && r.rGroup != 7 && r.rGroup != 9 && r.rGroup != 10 && r.rGroup != 8 && r.rGroup != 11 && (this.lInfos.id == Data.LevelKind.PrisonCourtyard || !r.hasParents("LadderGate", true)) && (this.lInfos.id == Data.LevelKind.Crypt || !r.hasParents("TeleportGate", true)) && !r.hasParents("WallJumpGate", true) && (this.lInfos.id == Data.LevelKind.SewerDepths || !r.hasParents("BreakableGroundGate", true)) && !r.hasParents("TimedDoor", true) && (this.isBank && !r.hasParents("NoScrollsParent", true) && r.rGroup != 111 || !this.isBank)) {
                return !r.isInZBranch();
            }
            return false;
        };
        var scrollMobs: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
        var scrollMobs2: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
        for (mob in this.mobs) {
            var mobById: haxe.ds.StringMap<Dynamic> = Data.mob.byId;
            if ((cast mobById.get(mob.m.kind) : Data.Mob).canBeElite && !mob.m.inShrine && !mob.m.inEgg && !mob.m.inStone && !mob.m.boss && canHostScroll(mob.r)) {
                scrollMobs2.push(mob);
            }
        }
        scrollMobs = scrollMobs2;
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
                            case Weapon(id):
                                item7 = Assets.getItem(id);
                            case Active(id):
                                item7 = Assets.getItem(id);
                            case Talisman(id):
                                item7 = Assets.getItem(id);
                            case BagItem(id):
                                item7 = Assets.getItem(id);
                            case __D_Passive:
                                item7 = null;
                            case Consumable(id):
                                item7 = Assets.getItem(id);
                            case PreciousLoot(id):
                                item7 = Assets.getItem(id);
                            case Meta(id):
                                item7 = Assets.getItem(id);
                            case Perk(id):
                                item7 = Assets.getItem(id);
                            case Skin(id):
                                item7 = Assets.getItem(id);
                            case Head(id):
                                item7 = Assets.getItem(id);
                            case Aspect(id):
                                item7 = Assets.getItem(id);
                            case BossRushStatueUnlock(id):
                                item7 = Assets.getItem(id);
                        }
                    } else {
                        item7 = noIcon;
                    }
                    lastLog6.push({ icon: item7, str: Std.string(obj8), c: 16777215 });
                    break;
                }
                var rlist=new RandList(this.rseed.random,cast (null:Array<Void->Bool>));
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
                                case Weapon(id):
                                    item15 = Assets.getItem(id);
                                case Active(id):
                                    item15 = Assets.getItem(id);
                                case Talisman(id):
                                    item15 = Assets.getItem(id);
                                case BagItem(id):
                                    item15 = Assets.getItem(id);
                                case __D_Passive:
                                    item15 = null;
                                case Consumable(id):
                                    item15 = Assets.getItem(id);
                                case PreciousLoot(id):
                                    item15 = Assets.getItem(id);
                                case Meta(id):
                                    item15 = Assets.getItem(id);
                                case Perk(id):
                                    item15 = Assets.getItem(id);
                                case Skin(id):
                                    item15 = Assets.getItem(id);
                                case Head(id):
                                    item15 = Assets.getItem(id);
                                case Aspect(id):
                                    item15 = Assets.getItem(id);
                                case BossRushStatueUnlock(id):
                                    item15 = Assets.getItem(id);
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
                rlist.add(fn2, 60);
                if (scrollMobs.length > 0) {
                    fn3 = function(): Bool {
                        var item8:h2d.Tile;
                        if (i.getKindId() == "QuarterUp") {
                            return false;
                        }
                        var m: { var m: Mob; var r: Room; } = this.rseed.arraySplice(cast scrollMobs);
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
                                case Weapon(id):
                                    item8 = Assets.getItem(id);
                                case Active(id):
                                    item8 = Assets.getItem(id);
                                case Talisman(id):
                                    item8 = Assets.getItem(id);
                                case BagItem(id):
                                    item8 = Assets.getItem(id);
                                case __D_Passive:
                                    item8 = null;
                                case Consumable(id):
                                    item8 = Assets.getItem(id);
                                case PreciousLoot(id):
                                    item8 = Assets.getItem(id);
                                case Meta(id):
                                    item8 = Assets.getItem(id);
                                case Perk(id):
                                    item8 = Assets.getItem(id);
                                case Skin(id):
                                    item8 = Assets.getItem(id);
                                case Head(id):
                                    item8 = Assets.getItem(id);
                                case Aspect(id):
                                    item8 = Assets.getItem(id);
                                case BossRushStatueUnlock(id):
                                    item8 = Assets.getItem(id);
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
                    rlist.add(fn3, n17);
                }
                if (rlist.draw(null)()) {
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
                var cx: Int = room.x + marker.cx;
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
                        this.addBlueprintAt(roomMap, cx, cy, marker.itemId, (marker.customId == null || marker.customId.toLowerCase() != "noitem"), (marker.customId!=null&&marker.customId.toLowerCase()=="noreplacement"));
                    case "FixedLoot":
                        if (marker.itemId == null) {
                            throw "Missing FreeLoot itemId in room " + Std.string(room);
                        }
                        var i: tool.InventItem = tool.InventItem.fromItem(marker.itemId, null);
                        this.finalizeItem(i, null, (null:Room), null);
                        if (marker.customId != null) {
                            var affixes: Array<String> = marker.customId.split(",");
                            for(affixName in affixes){var wasFound=false;var aff=Data.affix.all;var idx=0;while(idx<aff.length){var a=aff[idx++];
                                    if (a.id.toString() == affixName) {
                                        if(i.canReceiveAffix(a.id.toString())){
                                            i.addAffix(a.id.toString());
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
                        this.addFreeItemAt(room, cx, cy, i, null);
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
                        var i2: tool.InventItem = tool.InventItem.fromItem(marker.itemId, null);
                        this.finalizeItem(i2, null, (null:Room), null);
                        this.addItemInHiddenBlockAt(room.map, i2, cx, cy);
                    case "RandomActivable":
                        if((!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).getPreset()!=CGPreset.GlassNinja)){
                            var item: tool.InventItem = null;
                            if (this.user != null) {
                                var all:Array<Data.Item>=[];for(item9 in Data.item.all.castArray()){var flag5:Bool;if(item9.droppable&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).itemIsLocked(item9.id.toString()))&&owner.user.itemMeta.hasUnlockedItem(item9.id.toString())&&(item9.group==Data.Item_group.Grenade||item9.group==Data.Item_group.Power||item9.group==Data.Item_group.DeployedTrap)){var roomLoots:Array<RoomLoot>=[];for(loot2 in room.loots){var flag6:Bool;switch(loot2){
                                                case FreeItem(enumParam4375,enumParam4374,var2899,check):var kindId:String;switch(var2899.kind){
                                                    case Weapon(id):
                                                        kindId = id;
                                                    case Active(id):
                                                        kindId = id;
                                                    case Talisman(id):
                                                        kindId = id;
                                                    case BagItem(id):
                                                        kindId = id;
                                                    case __D_Passive:
                                                        kindId = null;
                                                    case Consumable(id):
                                                        kindId = id;
                                                    case PreciousLoot(id):
                                                        kindId = id;
                                                    case Meta(id):
                                                        kindId = id;
                                                    case Perk(id):
                                                        kindId = id;
                                                    case Skin(id):
                                                        kindId = id;
                                                    case Head(id):
                                                        kindId = id;
                                                    case Aspect(id):
                                                        kindId = id;
                                                    case BossRushStatueUnlock(id):
                                                        kindId = id;
                                                }
                                                flag6 = kindId == item9.id.toString() && cx == enumParam4375;
                                                default:
                                                    flag6 = false;
                                            }
                                            if(flag6)roomLoots.push(loot2);} flag5=roomLoots.length==0;}else flag5=false;if(flag5)all.push(item9);}var allItems:Array<tool.InventItem>=[];for(ent in all)allItems.push(tool.InventItem.fromItem(ent.id.toString(),null));var dh=new tool.DecisionHelper<tool.InventItem>(allItems);dh.score(function(candidate)return !owner.isUnique(candidate)?-10.0:0.0);dh.score(function(candidate)return owner.rseed.rand());item=dh.getBest();
                            }
                            if (item != null) {
                                this.finalizeItem(item, null, (null:Room), null);
                                item.addAffix("StartItem");
                                this.addFreeItemAt(room, cx, cy, item, null);
                            } else {
                                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "Cannot add the start random shield", c: 16711680 });
                                var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
                            }}
                    case "RandomHeal":
                        var i3=this.pickHealing(100,15,true);
                        this.finalizeItem(i3, null, (null:Room), null);
                        this.addFreeItemAt(room, cx, cy, i3, null);
                    case "RandomLoot":
                        if(!this.hasItemAt(room,cx,cy)){
                            var item2=this.pickAny(2,3,0);
                            if (item2 != null) {
                                var iLevelBonus: Null<Int>;
                                if (room.genData.itemLevelBonus != null) {
                                    iLevelBonus = room.genData.itemLevelBonus;
                                } else {
                                    iLevelBonus=0;
                                }
                                if (room.rType == "BuyableTreasure") {
                                    if(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).chargedObjectDisabled){this.finalizeItem(item2,iLevelBonus,room,["moneyDoor"]);this.addFreeItemAt(room,cx,cy,item2,null);}else{level.LootGen.LAST_LOG.push({icon:null,str:" >>> ERROR: "+Std.string("Cannot add buyable loot at "+cx+" - "+cy),c:16711680});var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}}}else{if(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).freeObjectDisabled){if(room.rGroup==6)this.finalizeItem(item2,iLevelBonus,room,["needLadder"]);else if(room.rGroup==7)this.finalizeItem(item2,iLevelBonus,room,["needTeleport"]);else this.finalizeItem(item2,iLevelBonus,room,null);this.addFreeItemAt(room,cx,cy,item2,null);}
                                }
                            } else {
                                level.LootGen.LAST_LOG.push({icon:null,str:" >>> ERROR: "+Std.string("Cannot add random loot at "+cx+" - "+cy),c:16711680});var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
                            }}
                    case "RandomMinorGem":
                        if(!this.hasItemAt(room,cx,cy)){
                            var gem: tool.InventItem = tool.InventItem.fromItem((this.rseed.rand() < 0.5 ? "SmallGem" : "MinorGem"), null);this.finalizeItem(gem,null,room,["LdMinor"]);
                            this.addFreeItemAt(room, cx, cy, gem, null);}
                    case "RandomMinorLoot":
                        if(!this.hasItemAt(room,cx,cy)){
                            if(this.rseed.rand()<0.3){var item=this.pickAny(2,2,0);
                                if (item != null) {
                                    this.finalizeItem(item, null, room, null);
                                    this.addFreeItemAt(room, cx, cy, item, null);
                                } else {
                                    level.LootGen.LAST_LOG.push({icon:null,str:" >>> ERROR: "+Std.string("Cannot add random minor loot at "+cx+" - "+cy),c:16711680});var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
                                }
                            } else {
                                var gem: tool.InventItem = tool.InventItem.fromItem((this.rseed.rand() < 0.1 ? "BigGem" : "MediumGem"), null);this.finalizeItem(gem,null,room,["LdMinor"]);
                                this.addFreeItemAt(room, cx, cy, gem, null);
                            }}
                    case "StartAmulet":
                        if(this.user.br_numActivated()>0&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).getPreset()!=CGPreset.GlassNinja)){
                            var item: tool.InventItem = null;
                            if (this.user != null) {
                                var all:Array<Data.Item>=[];for(item11 in Data.item.all.castArray()){if (item11.droppable && item11.group == Data.Item_group.Talisman && (owner.user.itemMeta.hasUnlockedItem(item11.id.toString()) || owner.lInfos.group == Data.Level_group.Scoring)) {all.push(item11);}}var allItems:Array<tool.InventItem>=[];for(ent in all)allItems.push(tool.InventItem.fromItem(ent.id.toString(),null));var dh=new tool.DecisionHelper<tool.InventItem>(allItems);dh.score(function(candidate)return !owner.isUnique(candidate)?-10.0:0.0);dh.score(function(candidate)return owner.rseed.rand());item=dh.getBest();
                            }
                            if (item != null) {
                                this.finalizeItem(item, null, (null:Room), null);
                                item.addAffix("StartItem");
                                this.addFreeItemAt(room, cx, cy, item, this.armory);
                            } else {
                                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "Cannot add the start random amulet", c: 16711680 });
                                var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
                            }}
                    case "StartBow":
                        if((!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).getPreset()!=CGPreset.GlassNinja)){
                            var item: tool.InventItem = null;
                            if(this.user!=null&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).itemIsLocked("RandomBow"))&&this.user.itemMeta.hasUnlockedItem("RandomBow")&&armoryCheck){
                                var all:Array<Data.Item>=[];for(item13 in Data.item.all.castArray()){if(item13.droppable&&item13.group==Data.Item_group.Ranged&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).itemIsLocked(item13.id.toString()))&&(owner.armory||!level.LootGen.isDualWeapon(item13)||(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null))&&(owner.user==null||owner.user.itemMeta.hasUnlockedItem(item13.id.toString())||owner.lInfos.group==Data.Level_group.Scoring)){{all.push(item13);}}}var allItems:Array<tool.InventItem>=[];for(ent in all)allItems.push(tool.InventItem.fromItem(ent.id.toString(),null));var dh=new tool.DecisionHelper<tool.InventItem>(allItems);dh.score(function(candidate)return !owner.isUnique(candidate)?-10.0:0.0);dh.score(function(candidate)return owner.rseed.rand());item=dh.getBest();
                            }else if(armoryCheck)item=tool.InventItem.fromItem("StartBow",null);
                            if (item != null) {
                                this.finalizeItem(item, null, (null:Room), null);
                                item.addAffix("StartItem");
                                this.addFreeItemAt(room, cx, cy, item, null);
                            } else {
                                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "Cannot add the start random bow", c: 16711680 });
                                var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
                            }}
                    case "StartCC":
                        if(this.user!=null&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).itemIsLocked("RandomCC"))&&(this.user.itemMeta.hasUnlockedItem("RandomCC")||this.lInfos.group==Data.Level_group.Scoring)&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).getPreset()!=CGPreset.GlassNinja)&&armoryCheck){
                            var all:Array<Data.Item>=[];for(e in Data.item.all.castArray()){if(e.droppable&&e.group==Data.Item_group.Melee&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).itemIsLocked(e.id.toString()))&&(owner.armory||!level.LootGen.isDualWeapon(e)||(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null))&&(owner.user==null||owner.user.itemMeta.hasUnlockedItem(e.id.toString())||owner.lInfos.group==Data.Level_group.Scoring)){var canDrop=function():Bool{ var kindId: String; var lInfosGroup: Int = owner.lInfos.group.toInt(); if (lInfosGroup != 4) { return true; } for (regLoot in owner.regLoots) { var iKind: tool.InventItemKind; iKind = regLoot.i.kind; switch (iKind) { case Weapon(id): kindId = id; case Active(id): kindId = id; case Talisman(id): kindId = id; case BagItem(id): kindId = id; case __D_Passive: kindId = null; case Consumable(id): kindId = id; case PreciousLoot(id): kindId = id; case Meta(id): kindId = id; case Perk(id): kindId = id; case Skin(id): kindId = id; case Head(id): kindId = id; case Aspect(id): kindId = id; case BossRushStatueUnlock(id): kindId = id; } if (kindId == e.id.toString()) { return false; } } return true;};if(canDrop()){all.push(e);}}}var allItems:Array<tool.InventItem>=[];for(ent in all)allItems.push(tool.InventItem.fromItem(ent.id.toString(),null));var dh=new tool.DecisionHelper<tool.InventItem>(allItems);dh.score(function(candidate)return !owner.isUnique(candidate)?-10.0:0.0);dh.score(function(candidate)return owner.rseed.rand());item=dh.getBest();
                            if (item != null) {
                                this.finalizeItem(item, null, (null:Room), null);
                                item.addAffix("StartItem");
                                this.addFreeItemAt(room, cx, cy, item, null);
                            } else {
                                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "Cannot add the start random sword", c: 16711680 });
                                var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
                            }
                        }
                    case "StartShield":
                        if((!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).getPreset()!=CGPreset.GlassNinja)){
                            var item: tool.InventItem = null;
                            if(this.user!=null&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).itemIsLocked("RandomShield"))&&this.user.itemMeta.hasUnlockedItem("RandomShield")&&(this.lInfos.group!=Data.Level_group.Scoring||((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).getPreset()!=CGPreset.GlassNinja)&&armoryCheck){
                                var all:Array<Data.Item>=[];for(item18 in Data.item.all.castArray()){if(item18.droppable&&item18.group==Data.Item_group.Shield&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).itemIsLocked(item18.id.toString()))&&(owner.armory||!level.LootGen.isDualWeapon(item18)||(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null))&&(owner.user==null||owner.user.itemMeta.hasUnlockedItem(item18.id.toString())||owner.lInfos.group==Data.Level_group.Scoring)){{all.push(item18);}}}var allItems:Array<tool.InventItem>=[];for(ent in all)allItems.push(tool.InventItem.fromItem(ent.id.toString(),null));var dh=new tool.DecisionHelper<tool.InventItem>(allItems);dh.score(function(candidate)return !owner.isUnique(candidate)?-10.0:0.0);dh.score(function(candidate)return owner.rseed.rand());item=dh.getBest();
                            }else if(armoryCheck)item=tool.InventItem.fromItem("StartShield",null);
                            if (item != null) {
                                this.finalizeItem(item, null, (null:Room), null);
                                item.addAffix("StartItem");
                                this.addFreeItemAt(room, cx, cy, item, null);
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
            var obj9: Array<Float>;
            var n: Int;
            var value55: String;
            var value56: Float;
            var value57: Float;
            var value58: Float;
            var value59: Float;
            var value61: Float;
            var value62: Float;
            var value63: Float;
            var value64: Float;
            var obj19: Dynamic;
            var tile2: h2d.Tile;
            var n25: Null<Int>;
            var kind: tool.InventItemKind;
            var old: Int;
            if(this.user.itemMeta.f_getIngameLootRatio(1)>0.0||((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)&&((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).hasCustomForgePrct())){
                var maxUpLevelOnStartItems=this.user==null?1:this.user.br_getMaxUpLevelForStartItems();
                for(up in 1...this.user.itemMeta.f_getMaxUpgradeLevel()+1){
                    var r:Float;if((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)&&((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).prctForge[up-1]>=0.0)r=((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).prctForge[up-1];else r=this.user!=null?this.user.itemMeta.f_getIngameLootRatio(up):0.0;
                    if (r <= 0.0) {
                        continue;
                    }
                    var upLoots:Array<{var i:tool.InventItem;var r:Room;var tags:haxe.ds.StringMap<Dynamic>;}> = [];for(regLoot in this.regLoots){if (regLoot.i.getUpgradeLevel() <= up && regLoot.i.canReceiveAffix("QualityUp") && !regLoot.i.hasAffix("Legendary") && !regLoot.i.hasAffix("Cursed") && !regLoot.i.hasTag("RustyItem") && !regLoot.i.hasTag("DualWeaponOffhand") && (maxUpLevelOnStartItems >= up || !regLoot.i.hasAffix("StartItem"))) {upLoots.push(regLoot);}}Lib.shuffleArray(upLoots,this.rseed.random);var n=Std.int(r*upLoots.length);
                    {var value55="Applying upgrade "+up+" ("+Lang.getRawItemUpgradeSuffix(up,false)+") to "+n+"/"+upLoots.length+" items (";
                        value56 = r * 100.0;
                        var digits:Null<Int>=1;if(digits==null)digits=2;var digits2=cast(digits,Int);
                        if (digits2 <= 0) {
                            value57 = (value56 > 0.0 ? value56 + 0.5 : (value56 < 0.0 ? value56 - 0.5 : 0.0));
                            var value3 = Std.int(value57);
                            value58 = value3;
                            value59 = value58;
                        } else {
                            var value61=Math.pow(10.0,digits2);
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
                                case Weapon(id):
                                    item7 = Assets.getItem(id);
                                case Active(id):
                                    item7 = Assets.getItem(id);
                                case Talisman(id):
                                    item7 = Assets.getItem(id);
                                case BagItem(id):
                                    item7 = Assets.getItem(id);
                                case __D_Passive:
                                    item7 = null;
                                case Consumable(id):
                                    item7 = Assets.getItem(id);
                                case PreciousLoot(id):
                                    item7 = Assets.getItem(id);
                                case Meta(id):
                                    item7 = Assets.getItem(id);
                                case Perk(id):
                                    item7 = Assets.getItem(id);
                                case Skin(id):
                                    item7 = Assets.getItem(id);
                                case Head(id):
                                    item7 = Assets.getItem(id);
                                case Aspect(id):
                                    item7 = Assets.getItem(id);
                                case BossRushStatueUnlock(id):
                                    item7 = Assets.getItem(id);
                            }
                        } else {
                            item7 = tile2;
                        }
                        lastLog7.push({ icon: item7, str: Std.string(obj19), c: cast(n25, Int) });}
                    while(n>0&&upLoots.length>0){var l:{var i:tool.InventItem;var r:Room;var tags:haxe.ds.StringMap<Dynamic>;}=this.rseed.arraySplice(upLoots);this.upgradeAndRerollItem(l.i,up);for(s in this.shops)for(mi in s.m.items)if(mi.i==l.i){var old=mi.p;mi.p=mi.i.getDefaultPriceWithAffixes();}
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
            var lInfosFlagsProps: Data.Level_flagsProps = this.lInfos.flagsProps;
            var flag7: Bool;
            if (gen != null) {
                flag7 = lInfosFlagsProps.genFlags.toInt() & 1 << cast(gen, Int) != 0;
            } else {
                if (loot != null) {
                    flag7 = lInfosFlagsProps.lootFlags.toInt() & 1 << cast(loot, Int) != 0;
                } else {
                    if (game != null) {
                        flag7 = lInfosFlagsProps.gameplayFlags.toInt() & 1 << cast(game, Int) != 0;
                    } else {
                        if (n26 != null) {
                            flag7 = lInfosFlagsProps.metaFlags.toInt() & 1 << cast(n26, Int) != 0;
                        } else {
                            if(visual!=null)flag7=lInfosFlagsProps.visualFlags.toInt() & 1 << cast(visual,Int) != 0;else flag7=true;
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
                var upLevel: Int = (this.user.br_hasDifficultyBonus() ? Std.int(cast 3) : Std.int(cast 2));
                this.upgradeAndRerollItem(item, upLevel);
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
        var str2: String = (pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll ? "TwitchAnyUp" : (this.lInfos.group == Data.Level_group.Scoring ? "AllUp" : "AnyUp"));
        var scroll: tool.InventItem = tool.InventItem.fromItem(str2, null);
        this.finalizeItem(scroll, null, room, ["cursed"]);
        content.push(scroll);
        if (this.lInfos.group != Data.Level_group.Scoring) {
            var rseed: Rand = this.rseed;
            var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
            rseed.seed = seed;
            if (((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < 0.25) {
                item = tool.InventItem.fromItem((this.lInfos.group == Data.Level_group.Scoring ? "BigGemScore" : "HugeGem"), this.lootLevel);
                content.push(item);
                this.finalizeItem(item, null, room, ["cursed"]);
            } else {
                item = tool.InventItem.fromItem((this.lInfos.group == Data.Level_group.Scoring ? "MediumGemScore" : "BigGem"), this.lootLevel);
                content.push(item);
                this.finalizeItem(item, null, room, ["cursed"]);
            }
        }
        room.loots.push(RoomLoot.Chest(content, false));
    }

    public function fillSpecificLoreRoomTemplateWithLoots(room: Room): Void {
        var item: tool.InventItem;
        var cellIdx: Float;
        var prevItemCount: Float;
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
                    cellIdx = Std.int(rect.cx + rect.wid * 0.5);
                    prevItemCount = items.length - 1;
                    this.addFreeItemAt(room, Std.int(cellIdx - wid * 0.5 + wid * j / (prevItemCount < 1.0 ? 1.0 : prevItemCount)), rect.cy + rect.hei - 1, item, true);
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
            if (((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < 0.04 && this.lInfos.group != Data.Level_group.Scoring && !this.isBank) {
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
                var c: Data.Truelle;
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
                if (((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 < 0.15 && this.lInfos.group != Data.Level_group.Scoring || this.isBank) {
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
                                                    var cValue: Float = (Type.typeof(cValue4[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                                                    cValue2 = cValue;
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
            if ((cast byId.get(k) : Data.Affix).keepOnReroll) {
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
                case FreeItem(x2, y2, i, _):
                    y = y2;
                    x = x2;
                    return i;
                case FreeBlueprint(x2, y2, k, _):
                    y = y2;
                    x = x2;
                    return tool.InventItem.fromItem(k, null);
                default:
            }
        }
        return null;
    }

    public function pickHealing(chanceSmall: Int, chanceLarge: Int, canBeInfected: Bool): tool.InventItem {
        var rlist: RandList<tool.InventItem> = new RandList(this.rseed.random, cast null);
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
                propsPrct = cast(Data.affix.byId.get("CleanFood").props.prct, Float);
                if (propsPrct > 0.0) {
                    i.addAffix("CleanFood", true);
                }
            }
            } else {
                var rseed3: Rand = this.rseed;
                var seed2: Float = (rseed3.seed * 16807.0) % 2147483647.0;
                rseed3.seed = seed2;
                var r: Float = ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0;
                if (canBeInfected && r < cast(Data.truelle.byId.get("InfectedFoodChance").value0, Float)) {
                    i.addAffix("InfectedFood", true);
                } else {
                    var prct: Float = cast(Data.affix.byId.get("CleanFood").props.prct, Float);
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
        var all: Array<Data.Item> = ([] : Array<Data.Item>);
        for (item2 in Data.item.all.castArray()) {
            var flag: Bool;
            if (item2.droppable) {
                var group: Int = item2.group.toInt();
                if (prevIi._itemData == null) {
                    var kindId:String;                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    kindId = prevIi.getKindId();
                    prevIi._itemData = dataItem.byId.get(kindId);
                }
                flag = group == prevIi._itemData.group.toInt();
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                var kindId:String;            var prevIiKind2: tool.InventItemKind = prevIi.kind;
                switch (prevIiKind2) {
                    case Weapon(id):
                        kindId = id;
                    case Active(id):
                        kindId = id;
                    case Talisman(id):
                        kindId = id;
                    case BagItem(id):
                        kindId = id;
                    case __D_Passive:
                        kindId = null;
                    case Consumable(id):
                        kindId = id;
                    case PreciousLoot(id):
                        kindId = id;
                    case Meta(id):
                        kindId = id;
                    case Perk(id):
                        kindId = id;
                    case Skin(id):
                        kindId = id;
                    case Head(id):
                        kindId = id;
                    case Aspect(id):
                        kindId = id;
                    case BossRushStatueUnlock(id):
                        kindId = id;
                }
                flag2 = item2.id.toString() != kindId;
            } else {
                flag2 = false;
            }
            if (flag2 && !(pr.Game.ME != null && pr.Game.ME.data.cgData != null && (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null).itemIsLocked(item2.id.toString())) && (item2.tier1Id.toString() == mainTier || item2.tier2Id.toString() == mainTier) && (self.user.itemMeta.hasUnlockedItem(item2.id.toString()) || self.lInfos.group == Data.Level_group.Scoring)) all.push(item2);
        }
        var allItems: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
        for (item3 in all) {
            allItems.push(tool.InventItem.fromItem(item3.id.toString(), null));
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
        var item: tool.InventItem = tool.InventItem.fromItem(prevIi.getKindId(), null);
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
        var item: tool.InventItem = tool.InventItem.fromItem(id, null);
        item.setItemLevel(this.lootLevel);
        if (item.hasTag("DualWeaponBase")) {
            var otherItem: tool.InventItem = this.customStartEquipment(item.getItemData().commonProps.itemId.toString(), upLevel, item);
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
            var s: { var pf: Platform; var pt: tool.CPoint; } = this.rseed.arraySplice(cast filteredSpots);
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
                var leftPtCx: Int = s.pt.cx - 1;
                var ptCy: Int = s.pt.cy;
                var hasCollBit: Bool = (leftPtCx >= 0 && leftPtCx < pfLMap.wid && ptCy >= 0 && ptCy < pfLMap.hei ? pfLMap.collisions[leftPtCx + ptCy * pfLMap.wid] & 1 != 0 : true);
                var inGround: Bool;
                if (hasCollBit) {
                    var pfLMap2: LevelMap;
                    pfLMap2 = s.pf.lMap;
                    var rightPtCx: Int;
                    rightPtCx = s.pt.cx + 1;
                    var ptCy2: Int;
                    ptCy2 = s.pt.cy;
                    inGround = pfLMap2.hasColl(rightPtCx, ptCy2);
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
                    var tooFar: Bool;
                    if (spot != s) {
                        var pt2: tool.CPoint = spot.pt;
                        var otherPt: tool.CPoint = null;
                        var ptCx: Null<Float> = (s.pt.cx : Float);
                        var dist: Float;
                        if (otherPt != null) {
                            var cx2: Float;
                            cx2 = pt2.cx;
                            var cy3: Float;
                            cy3 = pt2.cy;
                            var cx3: Float;
                            cx3 = otherPt.cx;
                            var cy2: Float;
                            cy2 = otherPt.cy;
                            dist = Math.sqrt((cx2 - cx3) * (cx2 - cx3) + (cy3 - cy2) * (cy3 - cy2));
                        } else {
                            var cx4: Float;
                            cx4 = pt2.cx;
                            var cy4: Float;
                            cy4 = pt2.cy;
                            var ptCx4: Float;
                            ptCx4 = cast(ptCx, Float);
                            var value2: Float;
                            value2 = y;
                            dist = Math.sqrt((cx4 - ptCx4) * (cx4 - ptCx4) + (cy4 - value2) * (cy4 - value2));
                        }
                        tooFar = dist > 7.0;
                    } else {
                        tooFar = false;
                    }
                    if (tooFar) {
                        tmp.push(spot);
                    }
                }
                if (tmp.length >= 10) {
                    this.hiddenBlockSpots = tmp;
                } else {
                    var tmp: Array<{ var pf: Platform; var pt: tool.CPoint; }> = ([] : Array<{ var pf: Platform; var pt: tool.CPoint; }>);
                    for (spot2 in this.hiddenBlockSpots) {
                        var tooFar: Bool;
                        if (spot2 != s) {
                            var pt3: tool.CPoint = spot2.pt;
                            var otherPt2: tool.CPoint = null;
                            var ptCx3: Null<Float> = (s.pt.cx : Float);
                            var dist: Float;
                            if (otherPt2 != null) {
                                var cx5: Float;
                                cx5 = pt3.cx;
                                var cy5: Float;
                                cy5 = pt3.cy;
                                var cx6: Float;
                                cx6 = otherPt2.cx;
                                var cy6: Float;
                                cy6 = otherPt2.cy;
                                dist = Math.sqrt((cx5 - cx6) * (cx5 - cx6) + (cy5 - cy6) * (cy5 - cy6));
                            } else {
                                var cx7: Float;
                                cx7 = pt3.cx;
                                var cy7: Float;
                                cy7 = pt3.cy;
                                var ptCx5: Float;
                                ptCx5 = cast(ptCx3, Float);
                                var value4: Float;
                                value4 = y;
                                dist = Math.sqrt((cx7 - ptCx5) * (cx7 - ptCx5) + (cy7 - value4) * (cy7 - value4));
                            }
                            tooFar = dist > 3.0;
                        } else {
                            tooFar = false;
                        }
                        if (tooFar) {
                            tmp.push(spot2);
                        }
                    }
                    if (tmp.length >= 10) {
                        this.hiddenBlockSpots = tmp;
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
        var leftCx: Int = cx - 1;
        var hasColl: Bool;
        if (!(map.hasColl(leftCx, cy + 1))) {
            var leftCx: Int = cx - 1;
            hasColl = map.hasColl(leftCx, cy + 2);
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
                var gems: RandList<String>;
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
                case Weapon(id):
                    item = Assets.getItem(id);
                case Active(id):
                    item = Assets.getItem(id);
                case Talisman(id):
                    item = Assets.getItem(id);
                case BagItem(id):
                    item = Assets.getItem(id);
                case __D_Passive:
                    item = null;
                case Consumable(id):
                    item = Assets.getItem(id);
                case PreciousLoot(id):
                    item = Assets.getItem(id);
                case Meta(id):
                    item = Assets.getItem(id);
                case Perk(id):
                    item = Assets.getItem(id);
                case Skin(id):
                    item = Assets.getItem(id);
                case Head(id):
                    item = Assets.getItem(id);
                case Aspect(id):
                    item = Assets.getItem(id);
                case BossRushStatueUnlock(id):
                    item = Assets.getItem(id);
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
                case GoldNugget(cx2, cy2, _):
                    cy = cy2;
                    cx = cx2;
                    if (cx2 == ccx && cy2 == ccy) {
                        return true;
                    }
                    continue;
                case FreeItem(cx2, cy2, _, _):
                    cy = cy2;
                    cx = cx2;
                    if (cx2 == ccx && cy2 == ccy) {
                        return true;
                    }
                    continue;
                case FreeBlueprint(cx2, cy2, _, _):
                    cy = cy2;
                    cx = cx2;
                    if (cx2 == ccx && cy2 == ccy) {
                        return true;
                    }
                    continue;
                case Chest(_, _):
                case LoreEventGlobalDrop(_):
                case LoreEventExaminableDrop(_, _):
                case HiddenBlock(cx2, cy2, _, _):
                    cy = cy2;
                    cx = cx2;
                    if (cx2 == ccx && cy2 == ccy) {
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
        var hasTier: Bool;
        var tierColor: Int;
        var tier: Data.Tier;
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
        if (i.getItemData().tier1Id == null) {
            hasTier = i.getItemData().tier2Id != null;
        } else {
            hasTier = true;
        }
        if (hasTier) {
            if (i.getItemData().tier1Id == null) {
                tierColor = 11648214;
            } else {
                tier = (i.getItemData() : Data.Item).tier1;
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
                    tierColor = options2.getTierColor(tier.id.toString());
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
                case Weapon(id):
                    item = Assets.getItem(id);
                case Active(id):
                    item = Assets.getItem(id);
                case Talisman(id):
                    item = Assets.getItem(id);
                case BagItem(id):
                    item = Assets.getItem(id);
                case __D_Passive:
                    item = null;
                case Consumable(id):
                    item = Assets.getItem(id);
                case PreciousLoot(id):
                    item = Assets.getItem(id);
                case Meta(id):
                    item = Assets.getItem(id);
                case Perk(id):
                    item = Assets.getItem(id);
                case Skin(id):
                    item = Assets.getItem(id);
                case Head(id):
                    item = Assets.getItem(id);
                case Aspect(id):
                    item = Assets.getItem(id);
                case BossRushStatueUnlock(id):
                    item = Assets.getItem(id);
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
                var diff: Int;
                diff = pf.wid - pf.occupiedCount;
                flag = (diff < 0 ? 0 : diff) < 2;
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
                var cellIdx: Int;
                cellIdx = cx + pf.walkY * rMap6.wid;
                var flag2: Bool;
                if (cellIdx >= rMap6.fastSpots.length) {
                    flag2 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = rMap6.fastSpots[cellIdx];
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
                var cellIdx2: Int;
                cellIdx2 = cx + pf.walkY * rMap.wid;
                var flag3: Bool;
                if (cellIdx2 >= rMap.fastSpots.length) {
                    flag3 = false;
                } else {
                    var fastSpot2: SpotFlags;
                    fastSpot2 = rMap.fastSpots[cellIdx2];
                    var spotK9: Int = 23;
                    if (fastSpot2 != null && (spotK9 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK9 != 0) { flag3 = true; } else { flag3 = false; }
                }
                var flag4: Bool;
                if (!flag3) {
                    var rMap2: LevelMap;
                    rMap2 = r.map;
                    var cellIdx: Int;
                    cellIdx = cx + pf.collY * rMap2.wid;
                    if (cellIdx >= rMap2.fastSpots.length) {
                        flag4 = false;
                    } else {
                        var fastSpot3: SpotFlags;
                        fastSpot3 = rMap2.fastSpots[cellIdx];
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
                var cellIdx3: Int;
                cellIdx3 = cx + pf.collY * rMap7.wid;
                var flag5: Bool;
                if (cellIdx3 >= rMap7.fastSpots.length) {
                    flag5 = false;
                } else {
                    var fastSpot4: SpotFlags;
                    fastSpot4 = rMap7.fastSpots[cellIdx3];
                    var spotK11: Int = 22;
                    if (fastSpot4 != null && (spotK11 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << spotK11 != 0) { flag5 = true; } else { flag5 = false; }
                }
                if (flag5) {
                    continue;
                }
                var rMap3: LevelMap;
                rMap3 = r.map;
                var cellIdx4: Int;
                cellIdx4 = cx + pf.walkY * rMap3.wid;
                var flag6: Bool;
                if (cellIdx4 >= rMap3.fastSpots.length) {
                    flag6 = false;
                } else {
                    var fastSpot5: SpotFlags;
                    fastSpot5 = rMap3.fastSpots[cellIdx4];
                    var spotK12: Int = 25;
                    if (fastSpot5 != null && (spotK12 > 31 ? fastSpot5.high : fastSpot5.low) & 1 << spotK12 != 0) { flag6 = true; } else { flag6 = false; }
                }
                var flag7: Bool;
                if (!flag6) {
                    var rMap4: LevelMap;
                    rMap4 = r.map;
                    var cellIdx: Int;
                    cellIdx = cx + pf.collY * rMap4.wid;
                    if (cellIdx >= rMap4.fastSpots.length) {
                        flag7 = false;
                    } else {
                        var fastSpot6: SpotFlags;
                        fastSpot6 = rMap4.fastSpots[cellIdx];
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
                var cellIdx5: Int;
                cellIdx5 = cx + pf.walkY * rMap8.wid;
                var flag8: Bool;
                if (cellIdx5 >= rMap8.fastSpots.length) {
                    flag8 = false;
                } else {
                    var fastSpot7: SpotFlags;
                    fastSpot7 = rMap8.fastSpots[cellIdx5];
                    var spotK14: Int = 2;
                    if (fastSpot7 != null && (spotK14 > 31 ? fastSpot7.high : fastSpot7.low) & 1 << spotK14 != 0) { flag8 = true; } else { flag8 = false; }
                }
                var flag9: Bool;
                if (!flag8) {
                    var rMap5: LevelMap;
                    rMap5 = r.map;
                    var cellIdx: Int;
                    cellIdx = cx + pf.walkY * rMap5.wid;
                    if (cellIdx >= rMap5.fastSpots.length) {
                        flag9 = false;
                    } else {
                        var fastSpot8: SpotFlags;
                        fastSpot8 = rMap5.fastSpots[cellIdx];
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
            if (i.getItemData().group == Data.Item_group.Talisman && this.user.br_minAmuletLevel() != null) {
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
        var itemData: Data.Item;
        var itemData2: Data.Item;
        var itemData3: Data.Item;
        var itemData4: Data.Item;
        var itemData5: Data.Item;
        var itemData6: Data.Item;
        {
        var curLootLevel: Int = (overrideBaseLevel ? 1 : this.lootLevel);
        var itemLevel: Int = curLootLevel + cast(iLevelBonus, Int);
        if (this.user != null && this.user.game != null && this.user.game.isBossRush()) {
            itemLevel = this.user.game.bossRush.getItemLevel() + cast(iLevelBonus, Int);
        }
        if (i.getItemData().group == Data.Item_group.Talisman && this.user.br_minAmuletLevel() != null) {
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
        if (i.getKindId() == "Pokebomb") {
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
                itemData = (i.getItemData());
                if (itemData.group != Data.Item_group.Melee && itemData.group != Data.Item_group.Ranged && itemData.group != Data.Item_group.Shield) {
                    itemData2 = (i.getItemData());
                    forceAdvanced = itemData2.group == Data.Item_group.DeployedTrap || itemData2.group == Data.Item_group.Grenade || itemData2.group == Data.Item_group.SideKick || itemData2.group == Data.Item_group.Power;
                } else {
                    forceAdvanced = true;
                }
            } else {
                forceAdvanced = false;
            }
            if (hasTag("colorless")) {
                itemData3 = (i.getItemData());
                if (itemData3.group != Data.Item_group.Melee && itemData3.group != Data.Item_group.Ranged && itemData3.group != Data.Item_group.Shield) {
                    itemData4 = (i.getItemData());
                    colorless = itemData4.group == Data.Item_group.DeployedTrap || itemData4.group == Data.Item_group.Grenade || itemData4.group == Data.Item_group.SideKick || itemData4.group == Data.Item_group.Power;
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
        i.getItemData();
        var hasTier: Bool;
        if (i._itemData.tier1Id == null) {
            hasTier = i.getItemData().tier2Id != null;
        } else {
            hasTier = true;
        }
        var flag2: Bool;
        if (!hasTier) {
            var itemData7: Data.Item = (i.getItemData());
            if (itemData7.group != Data.Item_group.DeployedTrap && itemData7.group != Data.Item_group.Grenade && itemData7.group != Data.Item_group.SideKick && itemData7.group != Data.Item_group.Power) {
                itemData5 = (i.getItemData());
                flag2 = itemData5.group == Data.Item_group.Melee || itemData5.group == Data.Item_group.Ranged || itemData5.group == Data.Item_group.Shield;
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
            var itemData8: Data.Item = (i.getItemData());
            if (itemData8.group != Data.Item_group.DeployedTrap && itemData8.group != Data.Item_group.Grenade && itemData8.group != Data.Item_group.SideKick && itemData8.group != Data.Item_group.Power) {
                itemData6 = (i.getItemData());
                flag3 = itemData6.group == Data.Item_group.Melee || itemData6.group == Data.Item_group.Ranged || itemData6.group == Data.Item_group.Shield;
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
        var rlist: RandList<Void -> tool.InventItem> = new RandList(this.rseed.random, cast null);
        var currentFilterFunction: ((tool.InventItem) -> Bool) = (i) -> true;
        if (pr.Game.ME != null && pr.Game.ME.isBossRush()) {
            currentFilterFunction = (i) -> {
        var bossRushMainTier: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind: tool.InventItemKind;
        var kindId: String;
        var tier: String;
        var bossRushMainTier2: String;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind2: tool.InventItemKind;
        var flag: Bool;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind3: tool.InventItemKind;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind4: tool.InventItemKind;
        var hasTier: Bool;
        var stay: Bool = true;
        if (!noFilterFunc && pr.Game.ME.bossRush.mainTier != null) {
            if (stay) {
                bossRushMainTier = pr.Game.ME.bossRush.mainTier;
                if (i._itemData == null) {
                    dataItem = Data.item;
                    iKind = i.kind;
                    switch (iKind) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    i._itemData = dataItem.byId.get(kindId);
                }
                tier = i._itemData.tier1Id.toString();
                bossRushMainTier2 = bossRushMainTier;
                if (tier != bossRushMainTier) {
                    if (i._itemData == null) {
                        dataItem2 = Data.item;
                        iKind2 = i.kind;
                        switch (iKind2) {
                            case Weapon(id):
                                bossRushMainTier2 = id;
                            case Active(id):
                                bossRushMainTier2 = id;
                            case Talisman(id):
                                bossRushMainTier2 = id;
                            case BagItem(id):
                                bossRushMainTier2 = id;
                            case __D_Passive:
                                bossRushMainTier2 = null;
                            case Consumable(id):
                                bossRushMainTier2 = id;
                            case PreciousLoot(id):
                                bossRushMainTier2 = id;
                            case Meta(id):
                                bossRushMainTier2 = id;
                            case Perk(id):
                                bossRushMainTier2 = id;
                            case Skin(id):
                                bossRushMainTier2 = id;
                            case Head(id):
                                bossRushMainTier2 = id;
                            case Aspect(id):
                                bossRushMainTier2 = id;
                            case BossRushStatueUnlock(id):
                                bossRushMainTier2 = id;
                        }
                        i._itemData = dataItem2.byId.get(bossRushMainTier2);
                    }
                    tier = i._itemData.tier2Id.toString();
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
                            case Weapon(id):
                                bossRushMainTier2 = id;
                            case Active(id):
                                bossRushMainTier2 = id;
                            case Talisman(id):
                                bossRushMainTier2 = id;
                            case BagItem(id):
                                bossRushMainTier2 = id;
                            case __D_Passive:
                                bossRushMainTier2 = null;
                            case Consumable(id):
                                bossRushMainTier2 = id;
                            case PreciousLoot(id):
                                bossRushMainTier2 = id;
                            case Meta(id):
                                bossRushMainTier2 = id;
                            case Perk(id):
                                bossRushMainTier2 = id;
                            case Skin(id):
                                bossRushMainTier2 = id;
                            case Head(id):
                                bossRushMainTier2 = id;
                            case Aspect(id):
                                bossRushMainTier2 = id;
                            case BossRushStatueUnlock(id):
                                bossRushMainTier2 = id;
                        }
                        i._itemData = dataItem3.byId.get(bossRushMainTier2);
                    }
                    tier = i._itemData.tier1Id.toString();
                    if (tier == null) {
                        if (i._itemData == null) {
                            dataItem4 = Data.item;
                            iKind4 = i.kind;
                            switch (iKind4) {
                                case Weapon(id):
                                    bossRushMainTier2 = id;
                                case Active(id):
                                    bossRushMainTier2 = id;
                                case Talisman(id):
                                    bossRushMainTier2 = id;
                                case BagItem(id):
                                    bossRushMainTier2 = id;
                                case __D_Passive:
                                    bossRushMainTier2 = null;
                                case Consumable(id):
                                    bossRushMainTier2 = id;
                                case PreciousLoot(id):
                                    bossRushMainTier2 = id;
                                case Meta(id):
                                    bossRushMainTier2 = id;
                                case Perk(id):
                                    bossRushMainTier2 = id;
                                case Skin(id):
                                    bossRushMainTier2 = id;
                                case Head(id):
                                    bossRushMainTier2 = id;
                                case Aspect(id):
                                    bossRushMainTier2 = id;
                                case BossRushStatueUnlock(id):
                                    bossRushMainTier2 = id;
                            }
                            i._itemData = dataItem4.byId.get(bossRushMainTier2);
                        }
                        tier = i._itemData.tier2Id.toString();
                        hasTier = tier != null;
                    } else {
                        hasTier = true;
                    }
                    stay = !hasTier;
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
                case Weapon(id):
                    tier = id;
                case Active(id):
                    tier = id;
                case Talisman(id):
                    tier = id;
                case BagItem(id):
                    tier = id;
                case __D_Passive:
                    tier = null;
                case Consumable(id):
                    tier = id;
                case PreciousLoot(id):
                    tier = id;
                case Meta(id):
                    tier = id;
                case Perk(id):
                    tier = id;
                case Skin(id):
                    tier = id;
                case Head(id):
                    tier = id;
                case Aspect(id):
                    tier = id;
                case BossRushStatueUnlock(id):
                    tier = id;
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
                    v = Const.prettifyPrice(cast(i.getItemData().props.power, Float));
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
        var iKind6: tool.InventItemKind;
        var prettifyPrice: Int;
        var iKind7: tool.InventItemKind;
        var prettifyPrice2: Int;
        var iKind8: tool.InventItemKind;
        var prettifyPrice3: Int;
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
                    prettifyPrice4 = Const.prettifyPrice(cast(i.getItemData().props.power, Float));
                default:
                    prettifyPrice4 = 0;
            }
            if (prettifyPrice4 >= maxValue) {
                this.allGems.setProba(i, 0);
            } else {
                iKind6 = i.kind;
                switch (iKind6) {
                    case PreciousLoot(_):
                        prettifyPrice = Const.prettifyPrice(cast(i.getItemData().props.power, Float));
                    default:
                        prettifyPrice = 0;
                }
                if (prettifyPrice >= maxValue * 0.5) {
                    this.allGems.setProba(i, 2);
                } else {
                    iKind7 = i.kind;
                    switch (iKind7) {
                        case PreciousLoot(_):
                            prettifyPrice2 = Const.prettifyPrice(cast(i.getItemData().props.power, Float));
                        default:
                            prettifyPrice2 = 0;
                    }
                    if (prettifyPrice2 >= maxValue * 0.33) {
                        this.allGems.setProba(i, 8);
                    } else {
                        iKind8 = i.kind;
                        switch (iKind8) {
                            case PreciousLoot(_):
                                prettifyPrice3 = Const.prettifyPrice(cast(i.getItemData().props.power, Float));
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
	var stacks2: Array<Int> = ([] : Array<Int>);
	if (nbStacks > 0) {
		stacks2[nbStacks - 1] = cast(null, Int);
	}
	var stacks: Array<Int> = stacks2;
	for (i in 0...nbStacks) {
		stacks[i] = 0;
	}
	if (total <= 0 || nbStacks <= 0) {
		return stacks;
	}
	if (total < stacks.length) {
		var i: Int = 0;
		while (total > 0) {
			stacks[i] = 1;
			total--;
		}
		Lib.shuffleVector(cast stacks, rseed.random);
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
        var totalValue: Int = 0;
        for (e in this.mobs) {
            var inf: Data.Mob;
            inf = Data.mob.byId.get(e.m.kind);
            if (inf.props.gemDropSize != null) {
                var gemKind: String;
                if (this.lInfos.group == Data.Level_group.Scoring) {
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
                        prettifyPrice = Const.prettifyPrice(cast(i.getItemData().props.power, Float));
                    default:
                        prettifyPrice = 0;
                }
                totalValue += prettifyPrice;
            }
        }
        return totalValue;
    }

    public function randomGemOnMobs(): Int {
        this.rseed = new Rand(this.baseSeed + 1);
        var rlist: RandList<Int> = new RandList(this.rseed.random, cast null);
        rlist.add(1, 200);
        rlist.add(2, 100);
        rlist.add(3, 20);
        rlist.add(4, 4);
        rlist.add(5, 1);
        var totalValue: Int = 0;
        var n: Null<Int> = rlist.draw(null);
        var i: Int = 0;
        while (i < cast(n, Int)) {
            i++;
            var rseed: Rand = this.rseed;
            var list: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
            for (mob in this.mobs) {
                if (!mob.m.inShrine && mob.m.loots.length == 0) {
                    list.push(mob);
                }
            }
            var arrayPick: Dynamic = rseed.arrayPick(cast list);
            var e: { var m: Mob; var r: Room; } = arrayPick;
            if (e != null) {
                var gems: RandList<String> = new RandList(this.rseed.random, cast null);
                if (this.lInfos.group == Data.Level_group.Scoring) {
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
                        prettifyPrice = Const.prettifyPrice(cast(i.getItemData().props.power, Float));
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
            var e: { var m: Mob; var r: Room; } = rseed2.arrayPick(cast list);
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
        if (((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 >= Const.value0("LegendaryGemDrop")) {
            return;
        }
        var legendMobs: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
        for (mob2 in this.mobs) {
            if (mob2.m.loots.length == 0 && !mob2.m.boss && !mob2.m.inEgg && !mob2.m.inStone) {
                legendMobs.push(mob2);
            }
        }
        var mob: { var m: Mob; var r: Room; } = this.rseed.arrayPick(cast legendMobs);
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
            var kindId: String;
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
                                    case Weapon(id):
                                        kindId = id;
                                    case Active(id):
                                        kindId = id;
                                    case Talisman(id):
                                        kindId = id;
                                    case BagItem(id):
                                        kindId = id;
                                    case __D_Passive:
                                        kindId = null;
                                    case Consumable(id):
                                        kindId = id;
                                    case PreciousLoot(id):
                                        kindId = id;
                                    case Meta(id):
                                        kindId = id;
                                    case Perk(id):
                                        kindId = id;
                                    case Skin(id):
                                        kindId = id;
                                    case Head(id):
                                        kindId = id;
                                    case Aspect(id):
                                        kindId = id;
                                    case BossRushStatueUnlock(id):
                                        kindId = id;
                                }
                                i._itemData = item.byId.get(kindId);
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
                                    case Weapon(id):
                                        kindId = id;
                                    case Active(id):
                                        kindId = id;
                                    case Talisman(id):
                                        kindId = id;
                                    case BagItem(id):
                                        kindId = id;
                                    case __D_Passive:
                                        kindId = null;
                                    case Consumable(id):
                                        kindId = id;
                                    case PreciousLoot(id):
                                        kindId = id;
                                    case Meta(id):
                                        kindId = id;
                                    case Perk(id):
                                        kindId = id;
                                    case Skin(id):
                                        kindId = id;
                                    case Head(id):
                                        kindId = id;
                                    case Aspect(id):
                                        kindId = id;
                                    case BossRushStatueUnlock(id):
                                        kindId = id;
                                }
                                i._itemData = dataItem.byId.get(kindId);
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
            return Math.ceil(Data.level.byId.get("Bank").minGold * difficultyRatio);
        }
        return Math.ceil(this.lInfos.minGold * difficultyRatio);
    }

    public function getLDPlacedGemsValue(): Int {
        var lootI: tool.InventItem;
        var kind2: tool.InventItemKind;
        var prettifyPrice: Int;
        var total: Int = 0;
        for (loot in this.regLoots) {
            if (loot.tags.exists("LdMinor")) {
                lootI = loot.i;
                kind2 = lootI.kind;
                switch (kind2) {
                    case PreciousLoot(_):
                        prettifyPrice = Const.prettifyPrice(cast(lootI.getItemData().props.power, Float));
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
        var maxCount: Int;
        if (this.lInfos.group == Data.Level_group.Scoring) {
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
                    value = Const.prettifyPrice(cast(fromItem.getItemData().props.power, Float));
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
        for (mob2 in this.mobs) {
            mob = mob2;
            if (mob.m.elite && !Data.mob.byId.get(mob.m.kind).genTags.has(Data.Mob_genTags.NoGold)) {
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
            if (!mob.m.elite && !Data.mob.byId.get(mob.m.kind).genTags.has(Data.Mob_genTags.NoGold)) {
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
                room = this.rseed.arraySplice(cast crooms);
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
        var rtIterator153Rows = Data.item.all;
        for (kind in rtIterator153Rows.castArray()) {
            if (!kind.droppable) {
                continue;
            }
            var proba: Int;
            switch (kind.group.toInt()) {
                case 0, 1, 2, 3:
                    if (this.user != null && this.user.itemMeta.hasUnlockedItem(kind.id.toString())) {
                        proba = Std.int(cast 15);
                    } else {
                        proba = Std.int(cast 2);
                    }
                case 4, 5, 6:
                    if (this.user != null && this.user.itemMeta.hasUnlockedItem(kind.id.toString())) {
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
            item = tool.InventItem.fromItem(kind.id.toString(), null);
            if (!item.canReceiveAffix("Legendary") || item.hasTag("NeedUnlockToDropAsLegendary") && (this.user == null || !this.user.itemMeta.hasUnlockedItem(kind.id.toString())) || tool.DLC.itemIsPressHidden(kind.id.toString())) {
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
                var bonus: Int = Math.round(cast 1);
                var item = this.createLegendaryItem(bonus);
                var pfs: Array<Platform> = room.map.getRoomPlatforms(room.id, true);
                var pts: Array<{ var pf: Platform; var x: Int; }>;

                pts = ([] : Array<{ var pf: Platform; var x: Int; }>);
                for (pf in pfs) {
                    if (pf.wid < 3) {
                        continue;
                    }
                    var x: Iterator<Int> = new IntIterator(pf.left, pf.left + pf.wid - 1 + 1);
                    while (x.hasNext()) {
                        var x: Int = x.next();
                        var diff: Int = x - pf.left;
                        var n3: Int = pf.left + pf.wid - 1 - x;
                        var n4: Int = (diff < n3 ? diff : n3);
                        if (n4 <= 1) continue;
                        if (pf.occupations != null && pf.occupations.exists(x - 1 - pf.left) || pf.occupations != null && pf.occupations.exists(x - pf.left) || pf.occupations != null && pf.occupations.exists(x + 1 - pf.left)) {
                            continue;
                        }
                        var flag2: Bool;
                        if (!room.hasMarkerAt("SubTeleport", x, pf.walkY) && !room.hasMarkerAt("RedTeleporter", x, pf.walkY) && !room.hasMarkerAt("ZDoor", x, pf.walkY)) {
                            var pfLMap: LevelMap = pf.lMap;
                            var spotK16: Int = 25;
                            var cellIdx: Int = x + pf.walkY * pfLMap.wid;
                            if (cellIdx >= pfLMap.fastSpots.length) {
                                flag2 = false;
                            } else {
                                var fastSpot: SpotFlags = pfLMap.fastSpots[cellIdx];
                                        if (fastSpot != null && (spotK16 > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK16 != 0) { flag2 = true; } else { flag2 = false; }
                            }
                        } else {
                            flag2 = true;
                        }
                        if (flag2) {
                            continue;
                        }
                        pts.push({ x: x, pf: pf });
                    }
                }
                if (pts.length > 0) {
                    var dh: tool.DecisionHelper<{ var pf: Platform; var x: Int; }> = new tool.DecisionHelper<{ var pf: Platform; var x: Int; }>((cast pts : Array<{ var pf: Platform; var x: Int; }>));
                    for (i5 in 0...dh.elementsCount) {
                        if (!dh.all[i5].out) {
                            var item4: { var pf: Platform; var x: Int; };
                            item4 = dh.all[i5].item;
                            var all4: tool.DecisionHelper.DecisionElement<{ var pf: Platform; var x: Int; }> = dh.all[i5];
                            all4.score += (item4.pf.wid >= 6 && item4.pf.wid <= 15 ? 5.0 : 0.0);
                        }
                    }
                    for (i6 in 0...dh.elementsCount) {
                        if (!dh.all[i6].out) {
                            var item5: { var pf: Platform; var x: Int; };
                            item5 = dh.all[i6].item;
                            var pf2: Platform = item5.pf;
                            var x2: Int = item5.x;
                            var diff: Int = x2 - pf2.left;
                            var n7: Int = pf2.left + pf2.wid - 1 - x2;
                            var all5: tool.DecisionHelper.DecisionElement<{ var pf: Platform; var x: Int; }> = dh.all[i6];
                            var score3: Float = all5.score;
                            var n8: Int = (diff < n7 ? diff : n7);
                            all5.score = score3 + (n8 >= 3 ? 1.0 : 0.0);
                        }
                    }
                    for (i7 in 0...dh.elementsCount) {
                        if (!dh.all[i7].out) {
                            var all6: tool.DecisionHelper.DecisionElement<{ var pf: Platform; var x: Int; }> = dh.all[i7];
                            var rpPoint = dh.all[i7].item;
                            var rseed4: Rand = rpSelf.rseed;
                            var seed3: Float = (rseed4.seed * 16807.0) % 2147483647.0;
                            rseed4.seed = seed3;
                            all6.score += ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0;
                        }
                    }
                    var pt: { var pf: Platform; var x: Int; };
                    pt = dh.getBest();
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
                mob = this.rseed.arraySplice(cast legendMobs);
                var levelBonus: Null<Int> = (mob.m.elite ? 2 : 0);
                var item = this.createLegendaryItem(levelBonus);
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
                    {var t="Brutality";for(r in 0...rerolls+1)for(i in 0...Std.int(cast 3)){
                            var item:tool.InventItem;
                            if(itemGroups!=null){
                                var selected=[for(el in shopItems)if(el.cat==t)el];
                                item=this.getRandomItemFromGroups(pool,itemGroups,itemCounts,selected,t);
                            }else{
                                item = pool.drawCond(function(i: tool.InventItem): Bool {
                                    var kindId:String;
                                    if (i._itemData == null) {
                                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                        var iKind: tool.InventItemKind = i.kind;
                                        switch (iKind) {
                                            case Weapon(id):
                                                kindId = id;
                                            case Active(id):
                                                kindId = id;
                                            case Talisman(id):
                                                kindId = id;
                                            case BagItem(id):
                                                kindId = id;
                                            case __D_Passive:
                                                kindId = null;
                                            case Consumable(id):
                                                kindId = id;
                                            case PreciousLoot(id):
                                                kindId = id;
                                            case Meta(id):
                                                kindId = id;
                                            case Perk(id):
                                                kindId = id;
                                            case Skin(id):
                                                kindId = id;
                                            case Head(id):
                                                kindId = id;
                                            case Aspect(id):
                                                kindId = id;
                                            case BossRushStatueUnlock(id):
                                                kindId = id;
                                        }
                                        i._itemData = dataItem.byId.get(kindId);
                                    }
                                    var tier12: String = i._itemData.tier1Id.toString();
                                    var str: String = t;
                                    var flag: Bool;
                                    if (tier12 != t) {
                                        if (i._itemData == null) {
                                            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var iKind2: tool.InventItemKind = i.kind;
                                            switch (iKind2) {
                                                case Weapon(id):
                                                    str = id;
                                                case Active(id):
                                                    str = id;
                                                case Talisman(id):
                                                    str = id;
                                                case BagItem(id):
                                                    str = id;
                                                case __D_Passive:
                                                    str = null;
                                                case Consumable(id):
                                                    str = id;
                                                case PreciousLoot(id):
                                                    str = id;
                                                case Meta(id):
                                                    str = id;
                                                case Perk(id):
                                                    str = id;
                                                case Skin(id):
                                                    str = id;
                                                case Head(id):
                                                    str = id;
                                                case Aspect(id):
                                                    str = id;
                                                case BossRushStatueUnlock(id):
                                                    str = id;
                                            }
                                            i._itemData = dataItem2.byId.get(str);
                                        }
                                        var tier22: String = i._itemData.tier2Id.toString();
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
                                                case Weapon(id):
                                                    str = id;
                                                case Active(id):
                                                    str = id;
                                                case Talisman(id):
                                                    str = id;
                                                case BagItem(id):
                                                    str = id;
                                                case __D_Passive:
                                                    str = null;
                                                case Consumable(id):
                                                    str = id;
                                                case PreciousLoot(id):
                                                    str = id;
                                                case Meta(id):
                                                    str = id;
                                                case Perk(id):
                                                    str = id;
                                                case Skin(id):
                                                    str = id;
                                                case Head(id):
                                                    str = id;
                                                case Aspect(id):
                                                    str = id;
                                                case BossRushStatueUnlock(id):
                                                    str = id;
                                            }
                                            i._itemData = dataItem3.byId.get(str);
                                        }
                                        var hasTier: Bool;
                                        if (i._itemData.tier1Id == null) {
                                            if (i._itemData == null) {
                                                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                                var iKind4: tool.InventItemKind = i.kind;
                                                switch (iKind4) {
                                                    case Weapon(id):
                                                        str = id;
                                                    case Active(id):
                                                        str = id;
                                                    case Talisman(id):
                                                        str = id;
                                                    case BagItem(id):
                                                        str = id;
                                                    case __D_Passive:
                                                        str = null;
                                                    case Consumable(id):
                                                        str = id;
                                                    case PreciousLoot(id):
                                                        str = id;
                                                    case Meta(id):
                                                        str = id;
                                                    case Perk(id):
                                                        str = id;
                                                    case Skin(id):
                                                        str = id;
                                                    case Head(id):
                                                        str = id;
                                                    case Aspect(id):
                                                        str = id;
                                                    case BossRushStatueUnlock(id):
                                                        str = id;
                                                }
                                                i._itemData = dataItem4.byId.get(str);
                                            }
                                            hasTier = i._itemData.tier2Id != null;
                                        } else {
                                            hasTier = true;
                                        }
                                        return !hasTier;
                                    }else return true;});
                            }
                            this._addToShop(shopItems,item,t,null);
                        }}
                    {var t="Tactic";for(r in 0...rerolls+1)for(i in 0...Std.int(cast 3)){
                            var item:tool.InventItem;
                            if(itemGroups!=null){
                                var selected=[for(el in shopItems)if(el.cat==t)el];
                                item=this.getRandomItemFromGroups(pool,itemGroups,itemCounts,selected,t);
                            }else{
                                item = pool.drawCond(function(i: tool.InventItem): Bool {
                                    var kindId:String;
                                    if (i._itemData == null) {
                                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                        var iKind: tool.InventItemKind = i.kind;
                                        switch (iKind) {
                                            case Weapon(id):
                                                kindId = id;
                                            case Active(id):
                                                kindId = id;
                                            case Talisman(id):
                                                kindId = id;
                                            case BagItem(id):
                                                kindId = id;
                                            case __D_Passive:
                                                kindId = null;
                                            case Consumable(id):
                                                kindId = id;
                                            case PreciousLoot(id):
                                                kindId = id;
                                            case Meta(id):
                                                kindId = id;
                                            case Perk(id):
                                                kindId = id;
                                            case Skin(id):
                                                kindId = id;
                                            case Head(id):
                                                kindId = id;
                                            case Aspect(id):
                                                kindId = id;
                                            case BossRushStatueUnlock(id):
                                                kindId = id;
                                        }
                                        i._itemData = dataItem.byId.get(kindId);
                                    }
                                    var tier12: String = i._itemData.tier1Id.toString();
                                    var str: String = t;
                                    var flag: Bool;
                                    if (tier12 != t) {
                                        if (i._itemData == null) {
                                            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var iKind2: tool.InventItemKind = i.kind;
                                            switch (iKind2) {
                                                case Weapon(id):
                                                    str = id;
                                                case Active(id):
                                                    str = id;
                                                case Talisman(id):
                                                    str = id;
                                                case BagItem(id):
                                                    str = id;
                                                case __D_Passive:
                                                    str = null;
                                                case Consumable(id):
                                                    str = id;
                                                case PreciousLoot(id):
                                                    str = id;
                                                case Meta(id):
                                                    str = id;
                                                case Perk(id):
                                                    str = id;
                                                case Skin(id):
                                                    str = id;
                                                case Head(id):
                                                    str = id;
                                                case Aspect(id):
                                                    str = id;
                                                case BossRushStatueUnlock(id):
                                                    str = id;
                                            }
                                            i._itemData = dataItem2.byId.get(str);
                                        }
                                        var tier22: String = i._itemData.tier2Id.toString();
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
                                                case Weapon(id):
                                                    str = id;
                                                case Active(id):
                                                    str = id;
                                                case Talisman(id):
                                                    str = id;
                                                case BagItem(id):
                                                    str = id;
                                                case __D_Passive:
                                                    str = null;
                                                case Consumable(id):
                                                    str = id;
                                                case PreciousLoot(id):
                                                    str = id;
                                                case Meta(id):
                                                    str = id;
                                                case Perk(id):
                                                    str = id;
                                                case Skin(id):
                                                    str = id;
                                                case Head(id):
                                                    str = id;
                                                case Aspect(id):
                                                    str = id;
                                                case BossRushStatueUnlock(id):
                                                    str = id;
                                            }
                                            i._itemData = dataItem3.byId.get(str);
                                        }
                                        var hasTier: Bool;
                                        if (i._itemData.tier1Id == null) {
                                            if (i._itemData == null) {
                                                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                                var iKind4: tool.InventItemKind = i.kind;
                                                switch (iKind4) {
                                                    case Weapon(id):
                                                        str = id;
                                                    case Active(id):
                                                        str = id;
                                                    case Talisman(id):
                                                        str = id;
                                                    case BagItem(id):
                                                        str = id;
                                                    case __D_Passive:
                                                        str = null;
                                                    case Consumable(id):
                                                        str = id;
                                                    case PreciousLoot(id):
                                                        str = id;
                                                    case Meta(id):
                                                        str = id;
                                                    case Perk(id):
                                                        str = id;
                                                    case Skin(id):
                                                        str = id;
                                                    case Head(id):
                                                        str = id;
                                                    case Aspect(id):
                                                        str = id;
                                                    case BossRushStatueUnlock(id):
                                                        str = id;
                                                }
                                                i._itemData = dataItem4.byId.get(str);
                                            }
                                            hasTier = i._itemData.tier2Id != null;
                                        } else {
                                            hasTier = true;
                                        }
                                        return !hasTier;
                                    }else return true;});
                            }
                            this._addToShop(shopItems,item,t,null);
                        }}
                    {var t="Survival";for(r in 0...rerolls+1)for(i in 0...Std.int(cast 3)){
                            var item:tool.InventItem;
                            if(itemGroups!=null){
                                var selected=[for(el in shopItems)if(el.cat==t)el];
                                item=this.getRandomItemFromGroups(pool,itemGroups,itemCounts,selected,t);
                            }else{
                                item = pool.drawCond(function(i: tool.InventItem): Bool {
                                    var kindId:String;
                                    if (i._itemData == null) {
                                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                        var iKind: tool.InventItemKind = i.kind;
                                        switch (iKind) {
                                            case Weapon(id):
                                                kindId = id;
                                            case Active(id):
                                                kindId = id;
                                            case Talisman(id):
                                                kindId = id;
                                            case BagItem(id):
                                                kindId = id;
                                            case __D_Passive:
                                                kindId = null;
                                            case Consumable(id):
                                                kindId = id;
                                            case PreciousLoot(id):
                                                kindId = id;
                                            case Meta(id):
                                                kindId = id;
                                            case Perk(id):
                                                kindId = id;
                                            case Skin(id):
                                                kindId = id;
                                            case Head(id):
                                                kindId = id;
                                            case Aspect(id):
                                                kindId = id;
                                            case BossRushStatueUnlock(id):
                                                kindId = id;
                                        }
                                        i._itemData = dataItem.byId.get(kindId);
                                    }
                                    var tier12: String = i._itemData.tier1Id.toString();
                                    var str: String = t;
                                    var flag: Bool;
                                    if (tier12 != t) {
                                        if (i._itemData == null) {
                                            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var iKind2: tool.InventItemKind = i.kind;
                                            switch (iKind2) {
                                                case Weapon(id):
                                                    str = id;
                                                case Active(id):
                                                    str = id;
                                                case Talisman(id):
                                                    str = id;
                                                case BagItem(id):
                                                    str = id;
                                                case __D_Passive:
                                                    str = null;
                                                case Consumable(id):
                                                    str = id;
                                                case PreciousLoot(id):
                                                    str = id;
                                                case Meta(id):
                                                    str = id;
                                                case Perk(id):
                                                    str = id;
                                                case Skin(id):
                                                    str = id;
                                                case Head(id):
                                                    str = id;
                                                case Aspect(id):
                                                    str = id;
                                                case BossRushStatueUnlock(id):
                                                    str = id;
                                            }
                                            i._itemData = dataItem2.byId.get(str);
                                        }
                                        var tier22: String = i._itemData.tier2Id.toString();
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
                                                case Weapon(id):
                                                    str = id;
                                                case Active(id):
                                                    str = id;
                                                case Talisman(id):
                                                    str = id;
                                                case BagItem(id):
                                                    str = id;
                                                case __D_Passive:
                                                    str = null;
                                                case Consumable(id):
                                                    str = id;
                                                case PreciousLoot(id):
                                                    str = id;
                                                case Meta(id):
                                                    str = id;
                                                case Perk(id):
                                                    str = id;
                                                case Skin(id):
                                                    str = id;
                                                case Head(id):
                                                    str = id;
                                                case Aspect(id):
                                                    str = id;
                                                case BossRushStatueUnlock(id):
                                                    str = id;
                                            }
                                            i._itemData = dataItem3.byId.get(str);
                                        }
                                        var hasTier: Bool;
                                        if (i._itemData.tier1Id == null) {
                                            if (i._itemData == null) {
                                                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                                var iKind4: tool.InventItemKind = i.kind;
                                                switch (iKind4) {
                                                    case Weapon(id):
                                                        str = id;
                                                    case Active(id):
                                                        str = id;
                                                    case Talisman(id):
                                                        str = id;
                                                    case BagItem(id):
                                                        str = id;
                                                    case __D_Passive:
                                                        str = null;
                                                    case Consumable(id):
                                                        str = id;
                                                    case PreciousLoot(id):
                                                        str = id;
                                                    case Meta(id):
                                                        str = id;
                                                    case Perk(id):
                                                        str = id;
                                                    case Skin(id):
                                                        str = id;
                                                    case Head(id):
                                                        str = id;
                                                    case Aspect(id):
                                                        str = id;
                                                    case BossRushStatueUnlock(id):
                                                        str = id;
                                                }
                                                i._itemData = dataItem4.byId.get(str);
                                            }
                                            hasTier = i._itemData.tier2Id != null;
                                        } else {
                                            hasTier = true;
                                        }
                                        return !hasTier;
                                    }else return true;});
                            }
                            this._addToShop(shopItems,item,t,null);
                        }}
                }else{
                    for(group in itemGroups)for(r in 0...rerolls+1)for(i in 0...Std.int(cast 3)){
                        var item=pool.drawCond(i->i.isGroup(group));
                        this._addToShop(shopItems,item,null,group);
                    }
                }
            }else{
                for(r in 0...rerolls+1)for(i in 0...Std.int(cast 3)){
                    var item=itemGroups!=null?this.getRandomItemFromGroups(pool,itemGroups,itemCounts,shopItems,null):pool.draw();
                    this._addToShop(shopItems,item,null,null);
                }
            }
            var tooFew=shopItems.length<rerolls*Std.int(cast 3)*(hasCats?3:1);
        }
    }

    public function getRandomItemFromGroups(pool: tool.ItemPool, groups: Array<Int>, maxItemsCount: Int, drawnItems: Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>, tier: String): tool.InventItem {
        var rlist: RandList<Int> = new RandList(this.rseed.random, cast (null : Array<Int>));
        var getCond: ((Int) -> (({ var getItemKind(default, never): (Void -> String); var hasTierScaling(default, never): (Void -> Bool); var isGroup(default, never): ((Int) -> Bool); var isTierCategory(default, never): ((String) -> Bool); }) -> Bool)) = (function(selectedGroup: Int): (({ var getItemKind(default, never): (Void -> String); var hasTierScaling(default, never): (Void -> Bool); var isGroup(default, never): ((Int) -> Bool); var isTierCategory(default, never): ((String) -> Bool); }) -> Bool) { return function(item) {
            if (item.isGroup(selectedGroup) && (tier == null || item.isTierCategory(tier) || !item.hasTierScaling())) {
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
                var weight2 = expected - matches.length;
                var weight = weight2 * 10.0;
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
                var idx: Int;
                idx = i;
                i--;
                var item: { @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; };
                item = mItems[idx];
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
        var m: MerchantData = new MerchantData(type, mItems, room.rType == "ShopMimic" || isMimic);
        room.merchant = m;
        this.shops.push({ r: room, m: m });
    }
}
