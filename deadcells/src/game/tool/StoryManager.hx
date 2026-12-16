// This file has been completely decompiled.
package tool;

import libs.Rand;

class StoryManager implements hxbit.Serializable {
    public static var DEBUG_LORE: Bool = false;
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.StoryManager);

    public var counters: haxe.ds.StringMap<Int>;
    public var npcProgresses: haxe.ds.EnumValueMap<Dynamic,Int>;
    public var loreRoomRunIds: haxe.Constraints.IMap<Dynamic, Dynamic>;
    public var visitedLoreRooms: haxe.Constraints.IMap<String, Bool>;
    public var plannedLores: Array<Int>;
    public var storyDataVersion: Int;
    public var __uid: Int;

    public function new() {
        var var10: Int = hxbit.Serializer.SEQ << 24;
        var var13: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var13;
        this.__uid = var10 | var13;
        this.counters = new haxe.ds.StringMap<Int>();
        this.npcProgresses = new haxe.ds.EnumValueMap<Dynamic,Int>();
        this.loreRoomRunIds = new haxe.ds.StringMap<Dynamic>();
        this.visitedLoreRooms = new haxe.ds.StringMap<Bool>();
        this.plannedLores = cast hl.types.ArrayBase.allocI32(new hl.Bytes(0), 0);
        this.storyDataVersion = 0;
    }

    public function onReload(): Void {
        if (this.loreRoomRunIds == null) {
            this.loreRoomRunIds = new haxe.ds.StringMap<Dynamic>();
        }
        if (this.visitedLoreRooms == null) {
            this.visitedLoreRooms = new haxe.ds.StringMap<Bool>();
        }
        if (this.plannedLores == null) {
            this.plannedLores = cast hl.types.ArrayBase.allocI32(new hl.Bytes(0), 0);
        }
    }

    public function onNewGame(gameSeed: Int): Void {
        var var11: User;
        var var62: Null<Int>;
        var var75: Null<Int>;
        var var93: Null<Int>;
        var var103: Null<Int>;
        var var111: User;
        var var113: Int;
        var var119: User;
        var rseed: Rand = new Rand(gameSeed);
        this.plannedLores = [0, 1, 2, 4, 5, 7, 9];
        if (Main.ME != null) {
            var11 = Main.ME.user;
        } else {
            var11 = null;
        }
        if (var11.itemMeta.hasUnlockedItem("KingDefault")) {
            this.counters.set("kingKilled", 1);
            this.counters.set("collectorKilled", 0);
        } else {
            if (this.counters.exists("kickedBackByBerserk")) {
                var62 = this.counters.get("kickedBackByBerserk");
            } else {
                var62 = 0;
            }
            if (var62 == 1) {
                this.counters.set("kingKilled", 0);
                if (this.counters.exists("collectorKilled")) {
                    var75 = this.counters.get("collectorKilled");
                } else {
                    var75 = 0;
                }
                if (var75 == 1) {
                    this.counters.set("collectorKilled", 0);
                    this.counters.set("collectorMet", 0);
                }
            }
        }
        if (this.counters.exists("kingKilled")) {
            var93 = this.counters.get("kingKilled");
        } else {
            var93 = 0;
        }
        if (var93 != 1) {
            if (this.counters.exists("kickedBackByBerserk")) {
                var103 = this.counters.get("kickedBackByBerserk");
            } else {
                var103 = 0;
            }
            if (var103 == 1) {
                if (Main.ME != null) {
                    var111 = Main.ME.user;
                } else {
                    var111 = null;
                }
                var113 = cast(var111.story.getNpcProgress(NpcId.Knight), Int);
                if (var113 < 3) {
                    if (Main.ME != null) {
                        var119 = Main.ME.user;
                    } else {
                        var119 = null;
                    }
                    var119.story.setNpcProgress(NpcId.Knight, 3);
                }
            }
        } else {
            if (Main.ME != null) {
                var111 = Main.ME.user;
            } else {
                var111 = null;
            }
            var113 = cast(var111.story.getNpcProgress(NpcId.Knight), Int);
            if (var113 < 3) {
                if (Main.ME != null) {
                    var119 = Main.ME.user;
                } else {
                    var119 = null;
                }
                var119.story.setNpcProgress(NpcId.Knight, 3);
            }
        }
    }

    public function onLoadMainLevel(game: pr.Game, k: String): Void {
        var var4: Null<Int>;
        if (this.counters.exists("newGame")) {
            var4 = this.counters.get("newGame");
        } else {
            var4 = 0;
        }
        if (cast(var4, Int) >= 4 && cast(this.getNpcProgress(NpcId.Knight), Int) < 2) {
            this.setNpcProgress(NpcId.Knight, 2);
        }
        if (game.user.itemMeta.hasPermanentItem("TeleportKey") && this.getNpcProgress(NpcId.SewerCreature) == 0) {
            this.setNpcProgress(NpcId.SewerCreature, 3);
            this.counters.set("hasTeleportKeyBeforeNPC", 1);
        }
        if (k != "DookuCastleHard") {
            this.counters.set("richterDeath", 0);
            this.counters.set("richterCastleComplete", 0);
        }
    }

    public function getNpcProgress(id: NpcId): Null<Int> {
        if (this.npcProgresses.exists(id)) {
            return this.npcProgresses.get(id);
        }
        return 0;
    }

    public function incNpcProgress(id: NpcId): Void {
        if (this.npcProgresses.exists(id)) {
            this.npcProgresses.set(id, cast(this.npcProgresses.get(id), Int) + 1);
        } else {
            this.npcProgresses.set(id, 1);
        }
    }

    public function setNpcProgress(id: NpcId, v: Int): Void {
        this.npcProgresses.set(id, v);
    }

    public function setBitFlag(id: String, slot: Int, value: Bool): Void {
        var curValue: Null<Int>;
        if (this.counters.exists(id)) {
            curValue = this.counters.get(id);
        } else {
            curValue = 0;
        }
        var offsetValue: Int = (value ? 1 << slot : 0);
        var mask: Int = 16777215 - offsetValue;
        var newValue: Int = cast(curValue, Int) & mask | offsetValue;
        this.counters.set(id, newValue);
    }

    public function markLoreRoomAsVisited(k: String): Void {
        if (this.hasEverVisitedLoreRoom(k)) {
            return;
        }
        this.visitedLoreRooms.set(k, true);
    }

    public function hasEverVisitedLoreRoom(k: String): Bool {
        return this.visitedLoreRooms.get(k) == true;
    }

    public function markLoreRoomAsGenerated(l: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, k: String): Void {
        var var12: User;
        var var25: User;
        var var11: Int;
        var var17: Int;
        if (!tool.StoryManager.DEBUG_LORE) {
            var loreRoomRunIds2: haxe.Constraints.IMap<Dynamic, Dynamic> = this.loreRoomRunIds;
            var loreRoomRunIdsGet: Int = cast(this.loreRoomRunIds.get(k), Int);
            if (Main.ME != null) {
                var12 = Main.ME.user;
            } else {
                var12 = null;
            }
            if (var12 != null) {
                if (Main.ME != null) {
                    var25 = Main.ME.user;
                } else {
                    var25 = null;
                }
                if (var25.game == null) {
                    var11 = -1;
                } else {
                    var11 = Main.ME.user.game.data.curRunId;
                }
            } else {
                var11 = -1;
            }
            if (var11 < loreRoomRunIdsGet) {
                var17 = loreRoomRunIdsGet;
            } else {
                var17 = var11;
            }
            loreRoomRunIds2.set(k, var17);
            this.plannedLores.remove(l.worldDepth);
        }
    }

    public function wasLoreRoomGeneratedRecently(r: String): Bool {
        var var6: User;
        var var24: User;
        var var5: Int;
        var var38: User;
        var var43: User;
        var var45: Int;
        if (tool.StoryManager.DEBUG_LORE) {
            return false;
        }
        if (Main.ME != null) {
            var6 = Main.ME.user;
        } else {
            var6 = null;
        }
        if (var6 != null) {
            if (Main.ME != null) {
                var24 = Main.ME.user;
            } else {
                var24 = null;
            }
            if (var24.game == null) {
                var5 = -1;
            } else {
                var5 = Main.ME.user.game.data.curRunId;
            }
        } else {
            var5 = -1;
        }
        if (var5 < 0) {
            return false;
        }
        if (!this.loreRoomRunIds.exists(r)) {
            return false;
        }
        var loreRoomRunIdsGet: Float = cast(this.loreRoomRunIds.get(r), Int);
        if (Main.ME != null) {
            var38 = Main.ME.user;
        } else {
            var38 = null;
        }
        if (var38 != null) {
            if (Main.ME != null) {
                var43 = Main.ME.user;
            } else {
                var43 = null;
            }
            if (var43.game == null) {
                var45 = -1;
            } else {
                var45 = Main.ME.user.game.data.curRunId;
            }
        } else {
            var45 = -1;
        }
        return loreRoomRunIdsGet >= var45 - (cast 5);
    }

    public function levelRequiresLoreRoom(ldata: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }): Bool {
        if (ldata.group != 0) {
            return false;
        }
        if (tool.StoryManager.DEBUG_LORE) {
            return true;
        }
        for (d in this.plannedLores) {
            if (ldata.worldDepth == d) {
                return true;
            }
        }
        return false;
    }

    public function cleanStoryData(): Void {
        var var6: User;
        var var21: User;
        var var39: Null<Int>;
        if (this.storyDataVersion < 1) {
            if (Main.ME != null) {
                var6 = Main.ME.user;
            } else {
                var6 = null;
            }
            var hasSeenLevel2: Bool = var6.userStats.hasSeenLevel("Throne");
            if (!hasSeenLevel2) {
                if (Main.ME != null) {
                    var21 = Main.ME.user;
                } else {
                    var21 = null;
                }
                if (!var21.userStats.hasSeenLevel("QueenArena")) {
                    this.counters.set("BankUnlockPopUp", 0);
                    this.counters.set("BRUnlockPopUp", 0);
                }
            }
            this.storyDataVersion = 1;
        } else {
            if (this.storyDataVersion < 2) {
                if (this.counters.exists("killedDookuBeast")) {
                    var39 = this.counters.get("killedDookuBeast");
                } else {
                    var39 = 0;
                }
                if (var39 == 1 && cast(this.getNpcProgress(NpcId.AlucardNpc), Int) <= 2) {
                    this.counters.set("killedDookuBeast", 0);
                }
                this.storyDataVersion = 2;
            }
        }
    }

    public function getCLID(): Int {
        return tool.StoryManager.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var counters2 = this.counters;
        if (counters2 == null) {
            var out2 = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            @:privateAccess {
                out2.b[out2.pos++] = 0;
            }
        } else {
            var var9 = ([] : Array<String>);
            var keys2: { function hasNext(): Bool; function next(): String; } = counters2.keys();
            while (keys2.hasNext()) {
                var nextKey = keys2.next();
                var9.push(nextKey);
            }
            var var9Copy = var9;
            var var37 = var9.length + 1;
            if (var37 >= 0 && var37 < 128) {
                var out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                @:privateAccess {
                    out3.b[out3.pos++] = var37;
                }
            } else {
                var out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                @:privateAccess {
                    out4.b[out4.pos++] = 128;
                }
                var out5 = __ctx.out;
                if ((@:privateAccess out5.pos) + 4 > (@:privateAccess out5.size)) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var37);
                @:privateAccess out5.pos += 4;
            }
            for (var70 in var9Copy) {
                if (var70 == null) {
                    var out6 = __ctx.out;
                    if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                        (@:privateAccess out6.__expand(0));
                    }
                    @:privateAccess {
                        out6.b[out6.pos++] = 0;
                    }
                } else {
                    var ofString2 = haxe.io.Bytes.ofString(var70, null);
                    var var83 = ofString2.length + 1;
                    if (var83 >= 0 && var83 < 128) {
                        var out7 = __ctx.out;
                        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                            (@:privateAccess out7.__expand(0));
                        }
                        @:privateAccess {
                            out7.b[out7.pos++] = var83;
                        }
                    } else {
                        var out8 = __ctx.out;
                        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                            (@:privateAccess out8.__expand(0));
                        }
                        @:privateAccess {
                            out8.b[out8.pos++] = 128;
                        }
                        var out9 = __ctx.out;
                        if ((@:privateAccess out9.pos) + 4 > (@:privateAccess out9.size)) {
                            (@:privateAccess out9.__expand(0));
                        }
                        (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), var83);
                        @:privateAccess out9.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                }
                var get2 = cast(counters2.get(var70), Int);
                if (get2 >= 0 && get2 < 128) {
                    var out10 = __ctx.out;
                    if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                        (@:privateAccess out10.__expand(0));
                    }
                    @:privateAccess {
                        out10.b[out10.pos++] = get2;
                    }
                } else {
                    var out11 = __ctx.out;
                    if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                        (@:privateAccess out11.__expand(0));
                    }
                    @:privateAccess {
                        out11.b[out11.pos++] = 128;
                    }
                    var out12 = __ctx.out;
                    if ((@:privateAccess out12.pos) + 4 > (@:privateAccess out12.size)) {
                        (@:privateAccess out12.__expand(0));
                    }
                    (@:privateAccess out12.b).setI32((@:privateAccess out12.pos), get2);
                    @:privateAccess out12.pos += 4;
                }
            }
        }
        var npcProgresses2 = this.npcProgresses;
        if (npcProgresses2 == null) {
            var out13 = __ctx.out;
            if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                (@:privateAccess out13.__expand(0));
            }
            @:privateAccess {
                out13.b[out13.pos++] = 0;
            }
        } else {
            var var161 = ([] : Array<NpcId>);
            var keys3: { function hasNext(): Bool; function next(): NpcId; } = npcProgresses2.keys();
            while (keys3.hasNext()) {
                var nextKey = keys3.next();
                var161.push(nextKey);
            }
            var var161Copy = var161;
            var var167 = var161.length + 1;
            if (var167 >= 0 && var167 < 128) {
                var out14 = __ctx.out;
                if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                    (@:privateAccess out14.__expand(0));
                }
                @:privateAccess {
                    out14.b[out14.pos++] = var167;
                }
            } else {
                var out15 = __ctx.out;
                if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                    (@:privateAccess out15.__expand(0));
                }
                @:privateAccess {
                    out15.b[out15.pos++] = 128;
                }
                var out16 = __ctx.out;
                if ((@:privateAccess out16.pos) + 4 > (@:privateAccess out16.size)) {
                    (@:privateAccess out16.__expand(0));
                }
                (@:privateAccess out16.b).setI32((@:privateAccess out16.pos), var167);
                @:privateAccess out16.pos += 4;
            }
            for (var201 in var161Copy) {
                hxbit.enumSer.Macros.NpcId.doSerialize(__ctx, var201);
                var get3 = cast(npcProgresses2.get(var201), Int);
                if (get3 >= 0 && get3 < 128) {
                    var out17 = __ctx.out;
                    if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                        (@:privateAccess out17.__expand(0));
                    }
                    @:privateAccess {
                        out17.b[out17.pos++] = get3;
                    }
                } else {
                    var out18 = __ctx.out;
                    if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
                        (@:privateAccess out18.__expand(0));
                    }
                    @:privateAccess {
                        out18.b[out18.pos++] = 128;
                    }
                    var out19 = __ctx.out;
                    if ((@:privateAccess out19.pos) + 4 > (@:privateAccess out19.size)) {
                        (@:privateAccess out19.__expand(0));
                    }
                    (@:privateAccess out19.b).setI32((@:privateAccess out19.pos), get3);
                    @:privateAccess out19.pos += 4;
                }
            }
        }
        var loreRoomRunIds2 = this.loreRoomRunIds;
        if (loreRoomRunIds2 == null) {
            var out20 = __ctx.out;
            if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                (@:privateAccess out20.__expand(0));
            }
            @:privateAccess {
                out20.b[out20.pos++] = 0;
            }
        } else {
            var var249 = ([] : Array<String>);
            var keys4: { function hasNext(): Bool; function next(): String; } = loreRoomRunIds2.keys();
            while (keys4.hasNext()) {
                var nextKey = keys4.next();
                var249.push(nextKey);
            }
            var var249Copy = var249;
            var var258 = var249.length + 1;
            if (var258 >= 0 && var258 < 128) {
                var out21 = __ctx.out;
                if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                    (@:privateAccess out21.__expand(0));
                }
                @:privateAccess {
                    out21.b[out21.pos++] = var258;
                }
            } else {
                var out22 = __ctx.out;
                if ((@:privateAccess out22.pos) == (@:privateAccess out22.size)) {
                    (@:privateAccess out22.__expand(0));
                }
                @:privateAccess {
                    out22.b[out22.pos++] = 128;
                }
                var out23 = __ctx.out;
                if ((@:privateAccess out23.pos) + 4 > (@:privateAccess out23.size)) {
                    (@:privateAccess out23.__expand(0));
                }
                (@:privateAccess out23.b).setI32((@:privateAccess out23.pos), var258);
                @:privateAccess out23.pos += 4;
            }
            for (var292 in var249Copy) {
                if (var292 == null) {
                    var out24 = __ctx.out;
                    if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                        (@:privateAccess out24.__expand(0));
                    }
                    @:privateAccess {
                        out24.b[out24.pos++] = 0;
                    }
                } else {
                    var ofString3 = haxe.io.Bytes.ofString(var292, null);
                    var var308 = ofString3.length + 1;
                    if (var308 >= 0 && var308 < 128) {
                        var out25 = __ctx.out;
                        if ((@:privateAccess out25.pos) == (@:privateAccess out25.size)) {
                            (@:privateAccess out25.__expand(0));
                        }
                        @:privateAccess {
                            out25.b[out25.pos++] = var308;
                        }
                    } else {
                        var out26 = __ctx.out;
                        if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                            (@:privateAccess out26.__expand(0));
                        }
                        @:privateAccess {
                            out26.b[out26.pos++] = 128;
                        }
                        var out27 = __ctx.out;
                        if ((@:privateAccess out27.pos) + 4 > (@:privateAccess out27.size)) {
                            (@:privateAccess out27.__expand(0));
                        }
                        (@:privateAccess out27.b).setI32((@:privateAccess out27.pos), var308);
                        @:privateAccess out27.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
                }
                var get4: Int = loreRoomRunIds2.get(var292);
                var get4v = cast(get4, Int);
                if (get4v >= 0 && get4v < 128) {
                    var out28 = __ctx.out;
                    if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
                        (@:privateAccess out28.__expand(0));
                    }
                    @:privateAccess {
                        out28.b[out28.pos++] = get4v;
                    }
                } else {
                    var out29 = __ctx.out;
                    if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                        (@:privateAccess out29.__expand(0));
                    }
                    @:privateAccess {
                        out29.b[out29.pos++] = 128;
                    }
                    var out30 = __ctx.out;
                    if ((@:privateAccess out30.pos) + 4 > (@:privateAccess out30.size)) {
                        (@:privateAccess out30.__expand(0));
                    }
                    (@:privateAccess out30.b).setI32((@:privateAccess out30.pos), get4v);
                    @:privateAccess out30.pos += 4;
                }
            }
        }
        var visitedLoreRooms2 = this.visitedLoreRooms;
        if (visitedLoreRooms2 == null) {
            var out31 = __ctx.out;
            if ((@:privateAccess out31.pos) == (@:privateAccess out31.size)) {
                (@:privateAccess out31.__expand(0));
            }
            @:privateAccess {
                out31.b[out31.pos++] = 0;
            }
        } else {
            var var389 = ([] : Array<String>);
            var keys5: { function hasNext(): Bool; function next(): String; } = visitedLoreRooms2.keys();
            while (keys5.hasNext()) {
                var nextKey = keys5.next();
                var389.push(nextKey);
            }
            var var389Copy = var389;
            var var398 = var389.length + 1;
            if (var398 >= 0 && var398 < 128) {
                var out32 = __ctx.out;
                if ((@:privateAccess out32.pos) == (@:privateAccess out32.size)) {
                    (@:privateAccess out32.__expand(0));
                }
                @:privateAccess {
                    out32.b[out32.pos++] = var398;
                }
            } else {
                var out33 = __ctx.out;
                if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
                    (@:privateAccess out33.__expand(0));
                }
                @:privateAccess {
                    out33.b[out33.pos++] = 128;
                }
                var out34 = __ctx.out;
                if ((@:privateAccess out34.pos) + 4 > (@:privateAccess out34.size)) {
                    (@:privateAccess out34.__expand(0));
                }
                (@:privateAccess out34.b).setI32((@:privateAccess out34.pos), var398);
                @:privateAccess out34.pos += 4;
            }
            for (var432 in var389Copy) {
                if (var432 == null) {
                    var out35 = __ctx.out;
                    if ((@:privateAccess out35.pos) == (@:privateAccess out35.size)) {
                        (@:privateAccess out35.__expand(0));
                    }
                    @:privateAccess {
                        out35.b[out35.pos++] = 0;
                    }
                } else {
                    var ofString4 = haxe.io.Bytes.ofString(var432, null);
                    var var448 = ofString4.length + 1;
                    if (var448 >= 0 && var448 < 128) {
                        var out36 = __ctx.out;
                        if ((@:privateAccess out36.pos) == (@:privateAccess out36.size)) {
                            (@:privateAccess out36.__expand(0));
                        }
                        @:privateAccess {
                            out36.b[out36.pos++] = var448;
                        }
                    } else {
                        var out37 = __ctx.out;
                        if ((@:privateAccess out37.pos) == (@:privateAccess out37.size)) {
                            (@:privateAccess out37.__expand(0));
                        }
                        @:privateAccess {
                            out37.b[out37.pos++] = 128;
                        }
                        var out38 = __ctx.out;
                        if ((@:privateAccess out38.pos) + 4 > (@:privateAccess out38.size)) {
                            (@:privateAccess out38.__expand(0));
                        }
                        (@:privateAccess out38.b).setI32((@:privateAccess out38.pos), var448);
                        @:privateAccess out38.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString4.b), 0, ofString4.length));
                }
                var var485 = (cast(visitedLoreRooms2.get(var432), Bool) ? 1 : 0);
                var out39 = __ctx.out;
                if ((@:privateAccess out39.pos) == (@:privateAccess out39.size)) {
                    (@:privateAccess out39.__expand(0));
                }
                @:privateAccess {
                    out39.b[out39.pos++] = var485;
                }
            }
        }
        var plannedLores2 = this.plannedLores;
        if (plannedLores2 == null) {
            var out40 = __ctx.out;
            if ((@:privateAccess out40.pos) == (@:privateAccess out40.size)) {
                (@:privateAccess out40.__expand(0));
            }
            @:privateAccess {
                out40.b[out40.pos++] = 0;
            }
        } else {
            var var505 = plannedLores2.length + 1;
            if (var505 >= 0 && var505 < 128) {
                var out41 = __ctx.out;
                if ((@:privateAccess out41.pos) == (@:privateAccess out41.size)) {
                    (@:privateAccess out41.__expand(0));
                }
                @:privateAccess {
                    out41.b[out41.pos++] = var505;
                }
            } else {
                var out42 = __ctx.out;
                if ((@:privateAccess out42.pos) == (@:privateAccess out42.size)) {
                    (@:privateAccess out42.__expand(0));
                }
                @:privateAccess {
                    out42.b[out42.pos++] = 128;
                }
                var out43 = __ctx.out;
                if ((@:privateAccess out43.pos) + 4 > (@:privateAccess out43.size)) {
                    (@:privateAccess out43.__expand(0));
                }
                (@:privateAccess out43.b).setI32((@:privateAccess out43.pos), var505);
                @:privateAccess out43.pos += 4;
            }
            for (var539 in plannedLores2) {
                if (var539 >= 0 && var539 < 128) {
                    var out44 = __ctx.out;
                    if ((@:privateAccess out44.pos) == (@:privateAccess out44.size)) {
                        (@:privateAccess out44.__expand(0));
                    }
                    @:privateAccess {
                        out44.b[out44.pos++] = var539;
                    }
                } else {
                    var out45 = __ctx.out;
                    if ((@:privateAccess out45.pos) == (@:privateAccess out45.size)) {
                        (@:privateAccess out45.__expand(0));
                    }
                    @:privateAccess {
                        out45.b[out45.pos++] = 128;
                    }
                    var out46 = __ctx.out;
                    if ((@:privateAccess out46.pos) + 4 > (@:privateAccess out46.size)) {
                        (@:privateAccess out46.__expand(0));
                    }
                    (@:privateAccess out46.b).setI32((@:privateAccess out46.pos), var539);
                    @:privateAccess out46.pos += 4;
                }
            }
        }
        var storyDataVersion2 = this.storyDataVersion;
        if (storyDataVersion2 >= 0 && storyDataVersion2 < 128) {
            var out47 = __ctx.out;
            if ((@:privateAccess out47.pos) == (@:privateAccess out47.size)) {
                (@:privateAccess out47.__expand(0));
            }
            @:privateAccess {
                out47.b[out47.pos++] = storyDataVersion2;
            }
        } else {
            var out48 = __ctx.out;
            if ((@:privateAccess out48.pos) == (@:privateAccess out48.size)) {
                (@:privateAccess out48.__expand(0));
            }
            @:privateAccess {
                out48.b[out48.pos++] = 128;
            }
            var out49 = __ctx.out;
            if ((@:privateAccess out49.pos) + 4 > (@:privateAccess out49.size)) {
                (@:privateAccess out49.__expand(0));
            }
            (@:privateAccess out49.b).setI32((@:privateAccess out49.pos), storyDataVersion2);
            @:privateAccess out49.pos += 4;
        }
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("counters");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PMap((hxbit.PropTypeDesc.PString : Dynamic), (hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.fieldsNames.push("npcProgresses");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PMap((hxbit.PropTypeDesc.PEnum("NpcId") : Dynamic), (hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.fieldsNames.push("loreRoomRunIds");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PMap((hxbit.PropTypeDesc.PString : Dynamic), (hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.fieldsNames.push("visitedLoreRooms");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PMap((hxbit.PropTypeDesc.PString : Dynamic), (hxbit.PropTypeDesc.PBool : Dynamic)));
        schema.fieldsNames.push("plannedLores");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.fieldsNames.push("storyDataVersion");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.StoryManager.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var var9: haxe.ds.StringMap<Int>;
        var input3: haxe.io.Bytes;
        var inPos3: Int;
        var var37: Int;
        var var39: Int;
        var k0: String;
        var input4: haxe.io.Bytes;
        var inPos4: Int;
        var var54: Int;
        var v01: Int;
        var var17: haxe.ds.EnumValueMap<Dynamic,Int>;
        var k01: NpcId;
        var input6: haxe.io.Bytes;
        var inPos6: Int;
        var var79: Int;
        var var19: haxe.Constraints.IMap<Dynamic, Dynamic>;
        var input8: haxe.io.Bytes;
        var inPos8: Int;
        var var106: Int;
        var var108: Int;
        var input9: haxe.io.Bytes;
        var inPos9: Int;
        var var126: Int;
        var var150: haxe.Constraints.IMap<String, Bool>;
        var input11: haxe.io.Bytes;
        var inPos11: Int;
        var var155: Int;
        var var157: Int;
        var input12: haxe.io.Bytes;
        var inPos12: Int;
        var var175: Int;
        var get2: Int;
        var v0: Bool;
        var var22: Array<Int>;
        var input14: haxe.io.Bytes;
        var inPos14: Int;
        var var202: Int;
        var e0: Int;
                var var26: Int = __ctx.input.get(__ctx.inPos++);
        if (var26 == 128) {
            var26 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var33: Int = var26;
        if (var26 == 0) {
            var9 = null;
        } else {
            var9 = new haxe.ds.StringMap<Int>();
            while (true) {
                var33--;
                if (var33 <= 0) {
                    break;
                }
                                var39 = __ctx.input.get(__ctx.inPos++);
                if (var39 == 128) {
                    var39 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var39 == 0) {
                    k0 = null;
                } else {
                    k0 = __ctx.input.getString(__ctx.inPos, var39 - 1, null);
                    __ctx.inPos += var39 - 1;
                }
                                v01 = __ctx.input.get(__ctx.inPos++);
                if (v01 == 128) {
                    v01 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var9.set(k0, v01);
            }
        }
        this.counters = var9;
                var var66: Int = __ctx.input.get(__ctx.inPos++);
        if (var66 == 128) {
            var66 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var74: Int = var66;
        if (var66 == 0) {
            var17 = null;
        } else {
            var17 = new haxe.ds.EnumValueMap<Dynamic,Int>();
            while (true) {
                var74--;
                if (var74 <= 0) {
                    break;
                }
                k01 = hxbit.enumSer.Macros.NpcId.doUnserialize(__ctx);
                                v01 = __ctx.input.get(__ctx.inPos++);
                if (v01 == 128) {
                    v01 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var17.set(k01, v01);
            }
        }
        this.npcProgresses = var17;
                var var93: Int = __ctx.input.get(__ctx.inPos++);
        if (var93 == 128) {
            var93 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var101: Int = var93;
        if (var93 == 0) {
            var19 = null;
        } else {
            var19 = new haxe.ds.StringMap<Dynamic>();
            while (true) {
                var101--;
                if (var101 <= 0) {
                    break;
                }
                                var108 = __ctx.input.get(__ctx.inPos++);
                if (var108 == 128) {
                    var108 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var108 == 0) {
                    k0 = null;
                } else {
                    k0 = __ctx.input.getString(__ctx.inPos, var108 - 1, null);
                    __ctx.inPos += var108 - 1;
                }
                                v01 = __ctx.input.get(__ctx.inPos++);
                if (v01 == 128) {
                    v01 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var19.set(k0, v01);
            }
        }
        this.loreRoomRunIds = var19;
                var var140: Int = __ctx.input.get(__ctx.inPos++);
        if (var140 == 128) {
            var140 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var148: Int = var140;
        if (var140 == 0) {
            var150 = null;
        } else {
            var150 = new haxe.ds.StringMap<Bool>();
            while (true) {
                var148--;
                if (var148 <= 0) {
                    break;
                }
                                var157 = __ctx.input.get(__ctx.inPos++);
                if (var157 == 128) {
                    var157 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var157 == 0) {
                    k0 = null;
                } else {
                    k0 = __ctx.input.getString(__ctx.inPos, var157 - 1, null);
                    __ctx.inPos += var157 - 1;
                }
                                get2 = __ctx.input.get(__ctx.inPos++);
                v0 = get2 != 0;
                var150.set(k0, v0);
            }
        }
        this.visitedLoreRooms = var150;
                var var183: Int = __ctx.input.get(__ctx.inPos++);
        if (var183 == 128) {
            var183 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var183 == 0) {
            var22 = null;
        } else {
            var22 = ([] : Array<Int>);
            var var198: Int = var183 - 1;
            for (var199 in 0...var198) {
                                e0 = __ctx.input.get(__ctx.inPos++);
                if (e0 == 128) {
                    e0 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var22[var199] = e0;
            }
        }
        this.plannedLores = var22;
                var var217: Int = __ctx.input.get(__ctx.inPos++);
        if (var217 == 128) {
            var217 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.storyDataVersion = var217;
    }
}
