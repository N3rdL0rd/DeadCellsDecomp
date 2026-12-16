// This file has been completely decompiled.
package tool;

class SpeedrunData implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.SpeedrunData);

    public var bestAnchoredTimePerLevel: Array<{ var id: String; var t: Float; }>;
    public var bestTimePerLevel: Array<{ var id: String; var t: Float; }>;
    public var runTimePerLevel: Array<{ var id: String; var t: Float; }>;
    public var anchoredRunLevelDelta: Array<{ var id: String; var t: Float; }>;
    public var runLevelDelta: Array<{ var id: String; var t: Float; }>;
    public var bestRunTime: Array<{ var bc: Int; var t: Float; }>;
    public var previousLevelTime: Float;
    public var __uid: Int;

    public function new() {
        var var5: Int = hxbit.Serializer.SEQ << 24;
        var var8: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var8;
        this.__uid = var5 | var8;
        this.reset();
    }

    public function newGame(newSubModeGame: Bool = false): Void {
        if (!newSubModeGame) {
            this.saveBestRunTime();
        }
        this.anchoredRunLevelDelta = null;
        this.anchoredRunLevelDelta = ([] : Array<{ var id: String; var t: Float; }>);
        this.runLevelDelta = null;
        this.runLevelDelta = ([] : Array<{ var id: String; var t: Float; }>);
        this.runTimePerLevel = null;
        this.runTimePerLevel = ([] : Array<{ var id: String; var t: Float; }>);
        this.previousLevelTime = 0.0;
    }

    public function reset(): Void {
        this.bestAnchoredTimePerLevel = ([] : Array<{ var id: String; var t: Float; }>);
        this.bestTimePerLevel = ([] : Array<{ var id: String; var t: Float; }>);
        this.anchoredRunLevelDelta = ([] : Array<{ var id: String; var t: Float; }>);
        this.runLevelDelta = ([] : Array<{ var id: String; var t: Float; }>);
        this.bestRunTime = ([] : Array<{ var bc: Int; var t: Float; }>);
        this.runTimePerLevel = ([] : Array<{ var id: String; var t: Float; }>);
        this.previousLevelTime = 0.0;
    }

    public function saveBestRunTime(): Void {
        var lT: Float;
        if (pr.Game.ME.user == null) {
            return;
        }
        for (l in this.bestRunTime) {
            if (l != null && pr.Game.ME.user.br_numActivated() == l.bc) {
                lT = l.t;
                if (pr.Game.ME.data.gameTimeS < lT) {
                    l.t = pr.Game.ME.data.gameTimeS;
                }
                return;
            }
        }
        this.bestRunTime.push(cast { bc: pr.Game.ME.user.br_numActivated(), t: pr.Game.ME.data.gameTimeS });
    }

    public function onLevelSaveGameTime(id: String): Void {
        if (pr.Game.ME != null && pr.Game.ME.data != null) {
            this.saveBestTimePerLevel(id);
            this.saveAnchoredLevelGameTime(id);
            return;
        }
    }

    public function saveBestTimePerLevel(id: String): Void {
        var lT: Float;
        this.saveTimePerLevel(id);
        for (l in this.bestTimePerLevel) {
            if (id == l.id) {
                this.saveLevelDelta(id, pr.Game.ME.data.gameTimeS - this.previousLevelTime - l.t);
                lT = l.t;
                if (pr.Game.ME.data.gameTimeS < lT) {
                    l.t = pr.Game.ME.data.gameTimeS - this.previousLevelTime;
                }
                this.previousLevelTime = pr.Game.ME.data.gameTimeS;
                return;
            }
        }
        this.saveLevelDelta(id, 0.0);
        this.bestTimePerLevel.push(cast { id: id, t: pr.Game.ME.data.gameTimeS - this.previousLevelTime });
        this.previousLevelTime = pr.Game.ME.data.gameTimeS;
    }

    public function saveTimePerLevel(id: String): Void {
        var lT: Float;
        for (l in this.runTimePerLevel) {
            if (id == l.id) {
                lT = l.t;
                if (pr.Game.ME.data.gameTimeS < lT) {
                    l.t = pr.Game.ME.data.gameTimeS - this.previousLevelTime;
                }
                return;
            }
        }
        this.runTimePerLevel.push(cast { id: id, t: pr.Game.ME.data.gameTimeS - this.previousLevelTime });
    }

    public function saveAnchoredLevelGameTime(id: String): Void {
        var lT: Float;
        for (l in this.bestAnchoredTimePerLevel) {
            if (id == l.id) {
                this.saveAnchoredDelta(id, pr.Game.ME.data.gameTimeS - l.t);
                lT = l.t;
                if (pr.Game.ME.data.gameTimeS < lT) {
                    l.t = pr.Game.ME.data.gameTimeS;
                }
                return;
            }
        }
        this.saveAnchoredDelta(id, 0.0);
        this.bestAnchoredTimePerLevel.push(cast { id: id, t: pr.Game.ME.data.gameTimeS });
    }

    public function saveAnchoredDelta(id: String, delta: Float): Void {
        for (l in this.anchoredRunLevelDelta) {
            if (id == l.id) {
                l.t = delta;
                return;
            }
        }
        this.anchoredRunLevelDelta.push(cast { id: id, t: delta });
    }

    public function saveLevelDelta(id: String, delta: Float): Void {
        for (l in this.runLevelDelta) {
            if (id == l.id) {
                l.t = delta;
                return;
            }
        }
        this.runLevelDelta.push(cast { id: id, t: delta });
    }

    public function getLevelBestTime(id: String): Null<Float> {
        for (l in this.bestTimePerLevel) {
            if (id == l.id) {
                return l.t;
            }
        }
        return null;
    }

    public function getAnchoredLevelBestTime(id: String): Null<Float> {
        for (l in this.bestAnchoredTimePerLevel) {
            if (id == l.id) {
                return l.t;
            }
        }
        return null;
    }

    public function getAnchoredLevelDelta(id: String): Null<Float> {
        for (l in this.anchoredRunLevelDelta) {
            if (id == l.id) {
                return l.t;
            }
        }
        return null;
    }

    public function getLevelDelta(id: String): Null<Float> {
        for (l in this.runLevelDelta) {
            if (id == l.id) {
                return l.t;
            }
        }
        return null;
    }

    public function getBestRunTime(bc: Int): Null<Float> {
        for (l in this.bestRunTime) {
            if (bc == l.bc) {
                return l.t;
            }
        }
        return null;
    }

    public function getRunSumOfBest(): Float {
        var dataLevel: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var v: Null<Float>;
        var sum: Float = 0.0;
        if (pr.Game.ME != null && pr.Game.ME.data != null) {
            var var6: Array<{ var id: String; var t: Float; }> = ([] : Array<{ var id: String; var t: Float; }>);
            for (var13 in pr.Game.ME.data.gameTimePerLevel) {
                dataLevel = Data.level;
                byId2 = dataLevel.byId;
                if ((cast dataLevel.byId.get(var13.id) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).group == 0) {
                    var6.push(var13);
                }
            }
            for (l in var6) {
                v = this.getLevelBestTime(l.id);
                if (v != null) {
                    sum += cast(v, Float);
                }
            }
        }
        return sum;
    }

    public function getLevelTime(id: String): Null<Float> {
        for (l in this.runTimePerLevel) {
            if (id == l.id) {
                return l.t;
            }
        }
        return null;
    }

    public function getCLID(): Int {
        return tool.SpeedrunData.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var var71: Int;
        var var75: Int;
        var var235: Int;
        var var240: Int;
        var var408: Int;
        var var413: Int;
        var var581: Int;
        var var586: Int;
        var var754: Int;
        var var759: Int;
        var var928: Int;
        var bestAnchoredTimePerLevel2: Array<{ var id: String; var t: Float; }> = cast this.bestAnchoredTimePerLevel;
        if (bestAnchoredTimePerLevel2 == null) {
            var out2 = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            @:privateAccess {
                out2.b[out2.pos++] = 0;
            }
        } else {
            var var29 = bestAnchoredTimePerLevel2.length + 1;
            if (var29 >= 0 && var29 < 128) {
                var out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                @:privateAccess {
                    out3.b[out3.pos++] = var29;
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
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var29);
                @:privateAccess out5.pos += 4;
            }
            for (var11 in bestAnchoredTimePerLevel2) {
                if (var11 == null) {
                    var out6 = __ctx.out;
                    if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                        (@:privateAccess out6.__expand(0));
                    }
                    @:privateAccess {
                        out6.b[out6.pos++] = 0;
                    }
                } else {
                    var var71 = 0;
                    if (var11.id != null) {
                        var71 = var71 | 1;
                    }
                    var var75 = var71 + 1;
                    if (var75 >= 0 && var75 < 128) {
                        var out7 = __ctx.out;
                        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                            (@:privateAccess out7.__expand(0));
                        }
                        @:privateAccess {
                            out7.b[out7.pos++] = var75;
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
                        (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), var75);
                        @:privateAccess out9.pos += 4;
                    }
                    if (var71 & 1 != 0) {
                        var id2 = var11.id;
                        if (id2 == null) {
                            var out10 = __ctx.out;
                            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                                (@:privateAccess out10.__expand(0));
                            }
                            @:privateAccess {
                                out10.b[out10.pos++] = 0;
                            }
                        } else {
                            var ofString2 = haxe.io.Bytes.ofString(id2, null);
                            var length2 = ofString2.length;
                            var var119 = ofString2.length + 1;
                            if (var119 >= 0 && var119 < 128) {
                                var out11 = __ctx.out;
                                if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                                    (@:privateAccess out11.__expand(0));
                                }
                                @:privateAccess {
                                    out11.b[out11.pos++] = var119;
                                }
                            } else {
                                var out12 = __ctx.out;
                                if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                                    (@:privateAccess out12.__expand(0));
                                }
                                @:privateAccess {
                                    out12.b[out12.pos++] = 128;
                                }
                                var out13 = __ctx.out;
                                if ((@:privateAccess out13.pos) + 4 > (@:privateAccess out13.size)) {
                                    (@:privateAccess out13.__expand(0));
                                }
                                (@:privateAccess out13.b).setI32((@:privateAccess out13.pos), var119);
                                @:privateAccess out13.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                        }
                    }
                    var t2 = var11.t;
                    var out14 = __ctx.out;
                    if ((@:privateAccess out14.pos) + 4 > (@:privateAccess out14.size)) {
                        (@:privateAccess out14.__expand(0));
                    }
                    if ((@:privateAccess out14.pos) & 3 == 0) {
                        (@:privateAccess out14.b).setF32((@:privateAccess out14.pos), t2);
                    } else {
                        var bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer.setF32(0, t2);
                        ((@:privateAccess out14.b)).blit((@:privateAccess out14.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    @:privateAccess out14.pos += 4;
                }
            }
        }
        var bestTimePerLevel2: Array<{ var id: String; var t: Float; }> = cast this.bestTimePerLevel;
        if (bestTimePerLevel2 == null) {
            var out15 = __ctx.out;
            if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                (@:privateAccess out15.__expand(0));
            }
            @:privateAccess {
                out15.b[out15.pos++] = 0;
            }
        } else {
            var var189 = bestTimePerLevel2.length + 1;
            if (var189 >= 0 && var189 < 128) {
                var out16 = __ctx.out;
                if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                    (@:privateAccess out16.__expand(0));
                }
                @:privateAccess {
                    out16.b[out16.pos++] = var189;
                }
            } else {
                var out17 = __ctx.out;
                if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                    (@:privateAccess out17.__expand(0));
                }
                @:privateAccess {
                    out17.b[out17.pos++] = 128;
                }
                var out18 = __ctx.out;
                if ((@:privateAccess out18.pos) + 4 > (@:privateAccess out18.size)) {
                    (@:privateAccess out18.__expand(0));
                }
                (@:privateAccess out18.b).setI32((@:privateAccess out18.pos), var189);
                @:privateAccess out18.pos += 4;
            }
            for (var223 in bestTimePerLevel2) {
                if (var223 == null) {
                    var out19 = __ctx.out;
                    if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                        (@:privateAccess out19.__expand(0));
                    }
                    @:privateAccess {
                        out19.b[out19.pos++] = 0;
                    }
                } else {
                    var var235 = 0;
                    if (var223.id != null) {
                        var235 = var235 | 1;
                    }
                    var var240 = var235 + 1;
                    if (var240 >= 0 && var240 < 128) {
                        var out20 = __ctx.out;
                        if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                            (@:privateAccess out20.__expand(0));
                        }
                        @:privateAccess {
                            out20.b[out20.pos++] = var240;
                        }
                    } else {
                        var out21 = __ctx.out;
                        if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                            (@:privateAccess out21.__expand(0));
                        }
                        @:privateAccess {
                            out21.b[out21.pos++] = 128;
                        }
                        var out22 = __ctx.out;
                        if ((@:privateAccess out22.pos) + 4 > (@:privateAccess out22.size)) {
                            (@:privateAccess out22.__expand(0));
                        }
                        (@:privateAccess out22.b).setI32((@:privateAccess out22.pos), var240);
                        @:privateAccess out22.pos += 4;
                    }
                    if (var235 & 1 != 0) {
                        var id3 = var223.id;
                        if (id3 == null) {
                            var out23 = __ctx.out;
                            if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                                (@:privateAccess out23.__expand(0));
                            }
                            @:privateAccess {
                                out23.b[out23.pos++] = 0;
                            }
                        } else {
                            var ofString3 = haxe.io.Bytes.ofString(id3, null);
                            var length3 = ofString3.length;
                            var var288 = ofString3.length + 1;
                            if (var288 >= 0 && var288 < 128) {
                                var out24 = __ctx.out;
                                if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                                    (@:privateAccess out24.__expand(0));
                                }
                                @:privateAccess {
                                    out24.b[out24.pos++] = var288;
                                }
                            } else {
                                var out25 = __ctx.out;
                                if ((@:privateAccess out25.pos) == (@:privateAccess out25.size)) {
                                    (@:privateAccess out25.__expand(0));
                                }
                                @:privateAccess {
                                    out25.b[out25.pos++] = 128;
                                }
                                var out26 = __ctx.out;
                                if ((@:privateAccess out26.pos) + 4 > (@:privateAccess out26.size)) {
                                    (@:privateAccess out26.__expand(0));
                                }
                                (@:privateAccess out26.b).setI32((@:privateAccess out26.pos), var288);
                                @:privateAccess out26.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
                        }
                    }
                    var t3 = var223.t;
                    var out27 = __ctx.out;
                    if ((@:privateAccess out27.pos) + 4 > (@:privateAccess out27.size)) {
                        (@:privateAccess out27.__expand(0));
                    }
                    if ((@:privateAccess out27.pos) & 3 == 0) {
                        (@:privateAccess out27.b).setF32((@:privateAccess out27.pos), t3);
                    } else {
                        var bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer2.setF32(0, t3);
                        ((@:privateAccess out27.b)).blit((@:privateAccess out27.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    @:privateAccess out27.pos += 4;
                }
            }
        }
        var runTimePerLevel2: Array<{ var id: String; var t: Float; }> = cast this.runTimePerLevel;
        if (runTimePerLevel2 == null) {
            var out28 = __ctx.out;
            if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
                (@:privateAccess out28.__expand(0));
            }
            @:privateAccess {
                out28.b[out28.pos++] = 0;
            }
        } else {
            var var362 = runTimePerLevel2.length + 1;
            if (var362 >= 0 && var362 < 128) {
                var out29 = __ctx.out;
                if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                    (@:privateAccess out29.__expand(0));
                }
                @:privateAccess {
                    out29.b[out29.pos++] = var362;
                }
            } else {
                var out30 = __ctx.out;
                if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                    (@:privateAccess out30.__expand(0));
                }
                @:privateAccess {
                    out30.b[out30.pos++] = 128;
                }
                var out31 = __ctx.out;
                if ((@:privateAccess out31.pos) + 4 > (@:privateAccess out31.size)) {
                    (@:privateAccess out31.__expand(0));
                }
                (@:privateAccess out31.b).setI32((@:privateAccess out31.pos), var362);
                @:privateAccess out31.pos += 4;
            }
            for (var396 in runTimePerLevel2) {
                if (var396 == null) {
                    var out32 = __ctx.out;
                    if ((@:privateAccess out32.pos) == (@:privateAccess out32.size)) {
                        (@:privateAccess out32.__expand(0));
                    }
                    @:privateAccess {
                        out32.b[out32.pos++] = 0;
                    }
                } else {
                    var var408 = 0;
                    if (var396.id != null) {
                        var408 = var408 | 1;
                    }
                    var var413 = var408 + 1;
                    if (var413 >= 0 && var413 < 128) {
                        var out33 = __ctx.out;
                        if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
                            (@:privateAccess out33.__expand(0));
                        }
                        @:privateAccess {
                            out33.b[out33.pos++] = var413;
                        }
                    } else {
                        var out34 = __ctx.out;
                        if ((@:privateAccess out34.pos) == (@:privateAccess out34.size)) {
                            (@:privateAccess out34.__expand(0));
                        }
                        @:privateAccess {
                            out34.b[out34.pos++] = 128;
                        }
                        var out35 = __ctx.out;
                        if ((@:privateAccess out35.pos) + 4 > (@:privateAccess out35.size)) {
                            (@:privateAccess out35.__expand(0));
                        }
                        (@:privateAccess out35.b).setI32((@:privateAccess out35.pos), var413);
                        @:privateAccess out35.pos += 4;
                    }
                    if (var408 & 1 != 0) {
                        var id4 = var396.id;
                        if (id4 == null) {
                            var out36 = __ctx.out;
                            if ((@:privateAccess out36.pos) == (@:privateAccess out36.size)) {
                                (@:privateAccess out36.__expand(0));
                            }
                            @:privateAccess {
                                out36.b[out36.pos++] = 0;
                            }
                        } else {
                            var ofString4 = haxe.io.Bytes.ofString(id4, null);
                            var length4 = ofString4.length;
                            var var461 = ofString4.length + 1;
                            if (var461 >= 0 && var461 < 128) {
                                var out37 = __ctx.out;
                                if ((@:privateAccess out37.pos) == (@:privateAccess out37.size)) {
                                    (@:privateAccess out37.__expand(0));
                                }
                                @:privateAccess {
                                    out37.b[out37.pos++] = var461;
                                }
                            } else {
                                var out38 = __ctx.out;
                                if ((@:privateAccess out38.pos) == (@:privateAccess out38.size)) {
                                    (@:privateAccess out38.__expand(0));
                                }
                                @:privateAccess {
                                    out38.b[out38.pos++] = 128;
                                }
                                var out39 = __ctx.out;
                                if ((@:privateAccess out39.pos) + 4 > (@:privateAccess out39.size)) {
                                    (@:privateAccess out39.__expand(0));
                                }
                                (@:privateAccess out39.b).setI32((@:privateAccess out39.pos), var461);
                                @:privateAccess out39.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString4.b), 0, ofString4.length));
                        }
                    }
                    var t4 = var396.t;
                    var out40 = __ctx.out;
                    if ((@:privateAccess out40.pos) + 4 > (@:privateAccess out40.size)) {
                        (@:privateAccess out40.__expand(0));
                    }
                    if ((@:privateAccess out40.pos) & 3 == 0) {
                        (@:privateAccess out40.b).setF32((@:privateAccess out40.pos), t4);
                    } else {
                        var bytesAlignBuffer3 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer3.setF32(0, t4);
                        ((@:privateAccess out40.b)).blit((@:privateAccess out40.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    @:privateAccess out40.pos += 4;
                }
            }
        }
        var anchoredRunLevelDelta2: Array<{ var id: String; var t: Float; }> = cast this.anchoredRunLevelDelta;
        if (anchoredRunLevelDelta2 == null) {
            var out41 = __ctx.out;
            if ((@:privateAccess out41.pos) == (@:privateAccess out41.size)) {
                (@:privateAccess out41.__expand(0));
            }
            @:privateAccess {
                out41.b[out41.pos++] = 0;
            }
        } else {
            var var535 = anchoredRunLevelDelta2.length + 1;
            if (var535 >= 0 && var535 < 128) {
                var out42 = __ctx.out;
                if ((@:privateAccess out42.pos) == (@:privateAccess out42.size)) {
                    (@:privateAccess out42.__expand(0));
                }
                @:privateAccess {
                    out42.b[out42.pos++] = var535;
                }
            } else {
                var out43 = __ctx.out;
                if ((@:privateAccess out43.pos) == (@:privateAccess out43.size)) {
                    (@:privateAccess out43.__expand(0));
                }
                @:privateAccess {
                    out43.b[out43.pos++] = 128;
                }
                var out44 = __ctx.out;
                if ((@:privateAccess out44.pos) + 4 > (@:privateAccess out44.size)) {
                    (@:privateAccess out44.__expand(0));
                }
                (@:privateAccess out44.b).setI32((@:privateAccess out44.pos), var535);
                @:privateAccess out44.pos += 4;
            }
            for (var569 in anchoredRunLevelDelta2) {
                if (var569 == null) {
                    var out45 = __ctx.out;
                    if ((@:privateAccess out45.pos) == (@:privateAccess out45.size)) {
                        (@:privateAccess out45.__expand(0));
                    }
                    @:privateAccess {
                        out45.b[out45.pos++] = 0;
                    }
                } else {
                    var var581 = 0;
                    if (var569.id != null) {
                        var581 = var581 | 1;
                    }
                    var var586 = var581 + 1;
                    if (var586 >= 0 && var586 < 128) {
                        var out46 = __ctx.out;
                        if ((@:privateAccess out46.pos) == (@:privateAccess out46.size)) {
                            (@:privateAccess out46.__expand(0));
                        }
                        @:privateAccess {
                            out46.b[out46.pos++] = var586;
                        }
                    } else {
                        var out47 = __ctx.out;
                        if ((@:privateAccess out47.pos) == (@:privateAccess out47.size)) {
                            (@:privateAccess out47.__expand(0));
                        }
                        @:privateAccess {
                            out47.b[out47.pos++] = 128;
                        }
                        var out48 = __ctx.out;
                        if ((@:privateAccess out48.pos) + 4 > (@:privateAccess out48.size)) {
                            (@:privateAccess out48.__expand(0));
                        }
                        (@:privateAccess out48.b).setI32((@:privateAccess out48.pos), var586);
                        @:privateAccess out48.pos += 4;
                    }
                    if (var581 & 1 != 0) {
                        var id5 = var569.id;
                        if (id5 == null) {
                            var out49 = __ctx.out;
                            if ((@:privateAccess out49.pos) == (@:privateAccess out49.size)) {
                                (@:privateAccess out49.__expand(0));
                            }
                            @:privateAccess {
                                out49.b[out49.pos++] = 0;
                            }
                        } else {
                            var ofString5 = haxe.io.Bytes.ofString(id5, null);
                            var length5 = ofString5.length;
                            var var634 = ofString5.length + 1;
                            if (var634 >= 0 && var634 < 128) {
                                var out50 = __ctx.out;
                                if ((@:privateAccess out50.pos) == (@:privateAccess out50.size)) {
                                    (@:privateAccess out50.__expand(0));
                                }
                                @:privateAccess {
                                    out50.b[out50.pos++] = var634;
                                }
                            } else {
                                var out51 = __ctx.out;
                                if ((@:privateAccess out51.pos) == (@:privateAccess out51.size)) {
                                    (@:privateAccess out51.__expand(0));
                                }
                                @:privateAccess {
                                    out51.b[out51.pos++] = 128;
                                }
                                var out52 = __ctx.out;
                                if ((@:privateAccess out52.pos) + 4 > (@:privateAccess out52.size)) {
                                    (@:privateAccess out52.__expand(0));
                                }
                                (@:privateAccess out52.b).setI32((@:privateAccess out52.pos), var634);
                                @:privateAccess out52.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString5.b), 0, ofString5.length));
                        }
                    }
                    var t5 = var569.t;
                    var out53 = __ctx.out;
                    if ((@:privateAccess out53.pos) + 4 > (@:privateAccess out53.size)) {
                        (@:privateAccess out53.__expand(0));
                    }
                    if ((@:privateAccess out53.pos) & 3 == 0) {
                        (@:privateAccess out53.b).setF32((@:privateAccess out53.pos), t5);
                    } else {
                        var bytesAlignBuffer4 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer4.setF32(0, t5);
                        ((@:privateAccess out53.b)).blit((@:privateAccess out53.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    @:privateAccess out53.pos += 4;
                }
            }
        }
        var runLevelDelta2: Array<{ var id: String; var t: Float; }> = cast this.runLevelDelta;
        if (runLevelDelta2 == null) {
            var out54 = __ctx.out;
            if ((@:privateAccess out54.pos) == (@:privateAccess out54.size)) {
                (@:privateAccess out54.__expand(0));
            }
            @:privateAccess {
                out54.b[out54.pos++] = 0;
            }
        } else {
            var var708 = runLevelDelta2.length + 1;
            if (var708 >= 0 && var708 < 128) {
                var out55 = __ctx.out;
                if ((@:privateAccess out55.pos) == (@:privateAccess out55.size)) {
                    (@:privateAccess out55.__expand(0));
                }
                @:privateAccess {
                    out55.b[out55.pos++] = var708;
                }
            } else {
                var out56 = __ctx.out;
                if ((@:privateAccess out56.pos) == (@:privateAccess out56.size)) {
                    (@:privateAccess out56.__expand(0));
                }
                @:privateAccess {
                    out56.b[out56.pos++] = 128;
                }
                var out57 = __ctx.out;
                if ((@:privateAccess out57.pos) + 4 > (@:privateAccess out57.size)) {
                    (@:privateAccess out57.__expand(0));
                }
                (@:privateAccess out57.b).setI32((@:privateAccess out57.pos), var708);
                @:privateAccess out57.pos += 4;
            }
            for (var742 in runLevelDelta2) {
                if (var742 == null) {
                    var out58 = __ctx.out;
                    if ((@:privateAccess out58.pos) == (@:privateAccess out58.size)) {
                        (@:privateAccess out58.__expand(0));
                    }
                    @:privateAccess {
                        out58.b[out58.pos++] = 0;
                    }
                } else {
                    var var754 = 0;
                    if (var742.id != null) {
                        var754 = var754 | 1;
                    }
                    var var759 = var754 + 1;
                    if (var759 >= 0 && var759 < 128) {
                        var out59 = __ctx.out;
                        if ((@:privateAccess out59.pos) == (@:privateAccess out59.size)) {
                            (@:privateAccess out59.__expand(0));
                        }
                        @:privateAccess {
                            out59.b[out59.pos++] = var759;
                        }
                    } else {
                        var out60 = __ctx.out;
                        if ((@:privateAccess out60.pos) == (@:privateAccess out60.size)) {
                            (@:privateAccess out60.__expand(0));
                        }
                        @:privateAccess {
                            out60.b[out60.pos++] = 128;
                        }
                        var out61 = __ctx.out;
                        if ((@:privateAccess out61.pos) + 4 > (@:privateAccess out61.size)) {
                            (@:privateAccess out61.__expand(0));
                        }
                        (@:privateAccess out61.b).setI32((@:privateAccess out61.pos), var759);
                        @:privateAccess out61.pos += 4;
                    }
                    if (var754 & 1 != 0) {
                        var id6 = var742.id;
                        if (id6 == null) {
                            var out62 = __ctx.out;
                            if ((@:privateAccess out62.pos) == (@:privateAccess out62.size)) {
                                (@:privateAccess out62.__expand(0));
                            }
                            @:privateAccess {
                                out62.b[out62.pos++] = 0;
                            }
                        } else {
                            var ofString6 = haxe.io.Bytes.ofString(id6, null);
                            var length6 = ofString6.length;
                            var var807 = ofString6.length + 1;
                            if (var807 >= 0 && var807 < 128) {
                                var out63 = __ctx.out;
                                if ((@:privateAccess out63.pos) == (@:privateAccess out63.size)) {
                                    (@:privateAccess out63.__expand(0));
                                }
                                @:privateAccess {
                                    out63.b[out63.pos++] = var807;
                                }
                            } else {
                                var out64 = __ctx.out;
                                if ((@:privateAccess out64.pos) == (@:privateAccess out64.size)) {
                                    (@:privateAccess out64.__expand(0));
                                }
                                @:privateAccess {
                                    out64.b[out64.pos++] = 128;
                                }
                                var out65 = __ctx.out;
                                if ((@:privateAccess out65.pos) + 4 > (@:privateAccess out65.size)) {
                                    (@:privateAccess out65.__expand(0));
                                }
                                (@:privateAccess out65.b).setI32((@:privateAccess out65.pos), var807);
                                @:privateAccess out65.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString6.b), 0, ofString6.length));
                        }
                    }
                    var t6 = var742.t;
                    var out66 = __ctx.out;
                    if ((@:privateAccess out66.pos) + 4 > (@:privateAccess out66.size)) {
                        (@:privateAccess out66.__expand(0));
                    }
                    if ((@:privateAccess out66.pos) & 3 == 0) {
                        (@:privateAccess out66.b).setF32((@:privateAccess out66.pos), t6);
                    } else {
                        var bytesAlignBuffer5 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer5.setF32(0, t6);
                        ((@:privateAccess out66.b)).blit((@:privateAccess out66.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    @:privateAccess out66.pos += 4;
                }
            }
        }
        var bestRunTime2: Array<{ var bc: Int; var t: Float; }> = cast this.bestRunTime;
        if (bestRunTime2 == null) {
            var out67 = __ctx.out;
            if ((@:privateAccess out67.pos) == (@:privateAccess out67.size)) {
                (@:privateAccess out67.__expand(0));
            }
            @:privateAccess {
                out67.b[out67.pos++] = 0;
            }
        } else {
            var var881 = bestRunTime2.length + 1;
            if (var881 >= 0 && var881 < 128) {
                var out68 = __ctx.out;
                if ((@:privateAccess out68.pos) == (@:privateAccess out68.size)) {
                    (@:privateAccess out68.__expand(0));
                }
                @:privateAccess {
                    out68.b[out68.pos++] = var881;
                }
            } else {
                var out69 = __ctx.out;
                if ((@:privateAccess out69.pos) == (@:privateAccess out69.size)) {
                    (@:privateAccess out69.__expand(0));
                }
                @:privateAccess {
                    out69.b[out69.pos++] = 128;
                }
                var out70 = __ctx.out;
                if ((@:privateAccess out70.pos) + 4 > (@:privateAccess out70.size)) {
                    (@:privateAccess out70.__expand(0));
                }
                (@:privateAccess out70.b).setI32((@:privateAccess out70.pos), var881);
                @:privateAccess out70.pos += 4;
            }
            for (var22 in bestRunTime2) {
                if (var22 == null) {
                    var out71 = __ctx.out;
                    if ((@:privateAccess out71.pos) == (@:privateAccess out71.size)) {
                        (@:privateAccess out71.__expand(0));
                    }
                    @:privateAccess {
                        out71.b[out71.pos++] = 0;
                    }
                } else {
                    var fbits = 0;
                    var var928 = fbits + 1;
                    if (var928 >= 0 && var928 < 128) {
                        var out72 = __ctx.out;
                        if ((@:privateAccess out72.pos) == (@:privateAccess out72.size)) {
                            (@:privateAccess out72.__expand(0));
                        }
                        @:privateAccess {
                            out72.b[out72.pos++] = var928;
                        }
                    } else {
                        var out73 = __ctx.out;
                        if ((@:privateAccess out73.pos) == (@:privateAccess out73.size)) {
                            (@:privateAccess out73.__expand(0));
                        }
                        @:privateAccess {
                            out73.b[out73.pos++] = 128;
                        }
                        var out74 = __ctx.out;
                        if ((@:privateAccess out74.pos) + 4 > (@:privateAccess out74.size)) {
                            (@:privateAccess out74.__expand(0));
                        }
                        (@:privateAccess out74.b).setI32((@:privateAccess out74.pos), var928);
                        @:privateAccess out74.pos += 4;
                    }
                    var bc2 = var22.bc;
                    if (bc2 >= 0 && bc2 < 128) {
                        var out75 = __ctx.out;
                        if ((@:privateAccess out75.pos) == (@:privateAccess out75.size)) {
                            (@:privateAccess out75.__expand(0));
                        }
                        @:privateAccess {
                            out75.b[out75.pos++] = bc2;
                        }
                    } else {
                        var out76 = __ctx.out;
                        if ((@:privateAccess out76.pos) == (@:privateAccess out76.size)) {
                            (@:privateAccess out76.__expand(0));
                        }
                        @:privateAccess {
                            out76.b[out76.pos++] = 128;
                        }
                        var out77 = __ctx.out;
                        if ((@:privateAccess out77.pos) + 4 > (@:privateAccess out77.size)) {
                            (@:privateAccess out77.__expand(0));
                        }
                        (@:privateAccess out77.b).setI32((@:privateAccess out77.pos), bc2);
                        @:privateAccess out77.pos += 4;
                    }
                    var t7 = var22.t;
                    var out78 = __ctx.out;
                    if ((@:privateAccess out78.pos) + 4 > (@:privateAccess out78.size)) {
                        (@:privateAccess out78.__expand(0));
                    }
                    if ((@:privateAccess out78.pos) & 3 == 0) {
                        (@:privateAccess out78.b).setF32((@:privateAccess out78.pos), t7);
                    } else {
                        var bytesAlignBuffer6 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer6.setF32(0, t7);
                        ((@:privateAccess out78.b)).blit((@:privateAccess out78.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    @:privateAccess out78.pos += 4;
                }
            }
        }
        var previousLevelTime2 = this.previousLevelTime;
        var out79 = __ctx.out;
        if ((@:privateAccess out79.pos) + 4 > (@:privateAccess out79.size)) {
            (@:privateAccess out79.__expand(0));
        }
        if ((@:privateAccess out79.pos) & 3 == 0) {
            (@:privateAccess out79.b).setF32((@:privateAccess out79.pos), previousLevelTime2);
        } else {
            var bytesAlignBuffer7 = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer7.setF32(0, previousLevelTime2);
            ((@:privateAccess out79.b)).blit((@:privateAccess out79.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out79.pos += 4;
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("bestAnchoredTimePerLevel");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var8: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(2);
        var8[0] = cast { name: "id", opt: false, type: hxbit.PropTypeDesc.PString };
        var8[1] = cast { name: "t", opt: false, type: hxbit.PropTypeDesc.PFloat };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var8)) : Dynamic)));
        schema.fieldsNames.push("bestTimePerLevel");
        var schemaFieldsTypes2: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var31: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(2);
        var31[0] = cast { name: "id", opt: false, type: hxbit.PropTypeDesc.PString };
        var31[1] = cast { name: "t", opt: false, type: hxbit.PropTypeDesc.PFloat };
        schemaFieldsTypes2.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var31)) : Dynamic)));
        schema.fieldsNames.push("runTimePerLevel");
        var schemaFieldsTypes3: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var52: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(2);
        var52[0] = cast { name: "id", opt: false, type: hxbit.PropTypeDesc.PString };
        var52[1] = cast { name: "t", opt: false, type: hxbit.PropTypeDesc.PFloat };
        schemaFieldsTypes3.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var52)) : Dynamic)));
        schema.fieldsNames.push("anchoredRunLevelDelta");
        var schemaFieldsTypes4: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var73: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(2);
        var73[0] = cast { name: "id", opt: false, type: hxbit.PropTypeDesc.PString };
        var73[1] = cast { name: "t", opt: false, type: hxbit.PropTypeDesc.PFloat };
        schemaFieldsTypes4.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var73)) : Dynamic)));
        schema.fieldsNames.push("runLevelDelta");
        var schemaFieldsTypes5: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var94: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(2);
        var94[0] = cast { name: "id", opt: false, type: hxbit.PropTypeDesc.PString };
        var94[1] = cast { name: "t", opt: false, type: hxbit.PropTypeDesc.PFloat };
        schemaFieldsTypes5.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var94)) : Dynamic)));
        schema.fieldsNames.push("bestRunTime");
        var schemaFieldsTypes6: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var115: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(2);
        var115[0] = cast { name: "bc", opt: false, type: hxbit.PropTypeDesc.PInt };
        var115[1] = cast { name: "t", opt: false, type: hxbit.PropTypeDesc.PFloat };
        schemaFieldsTypes6.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var115)) : Dynamic)));
        schema.fieldsNames.push("previousLevelTime");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.SpeedrunData.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var var8: Array<{ var id: String; var t: Float; }>;
        var input3: haxe.io.Bytes;
        var inPos3: Int;
        var var13: Int;
        var var39: Int;
        var e0: { var id: String; var t: Float; };
        var var17: String;
        var input4: haxe.io.Bytes;
        var inPos4: Int;
        var var53: Int;
        var var55: Int;
        var var20: String;
        var float: Float;
        var var89: Array<{ var id: String; var t: Float; }>;
        var input6: haxe.io.Bytes;
        var inPos6: Int;
        var var99: Int;
        var var101: Int;
        var var16: { var id: String; var t: Float; };
        var var112: String;
        var input7: haxe.io.Bytes;
        var inPos7: Int;
        var var118: Int;
        var var120: Int;
        var var130: String;
        var float2: Float;
        var e02: { var id: String; var t: Float; };
        var var159: Array<{ var id: String; var t: Float; }>;
        var input9: haxe.io.Bytes;
        var inPos9: Int;
        var var169: Int;
        var var171: Int;
        var var1610: { var id: String; var t: Float; };
        var var182: String;
        var input10: haxe.io.Bytes;
        var inPos10: Int;
        var var188: Int;
        var var190: Int;
        var var200: String;
        var float3: Float;
        var var229: Array<{ var id: String; var t: Float; }>;
        var input12: haxe.io.Bytes;
        var inPos12: Int;
        var var239: Int;
        var var241: Int;
        var var1611: { var id: String; var t: Float; };
        var var252: String;
        var input13: haxe.io.Bytes;
        var inPos13: Int;
        var var258: Int;
        var var260: Int;
        var var270: String;
        var float4: Float;
        var var299: Array<{ var id: String; var t: Float; }>;
        var input15: haxe.io.Bytes;
        var inPos15: Int;
        var var309: Int;
        var var311: Int;
        var var1612: { var id: String; var t: Float; };
        var var322: String;
        var input16: haxe.io.Bytes;
        var inPos16: Int;
        var var328: Int;
        var var330: Int;
        var var340: String;
        var float5: Float;
        var var369: Array<{ var bc: Int; var t: Float; }>;
        var input18: haxe.io.Bytes;
        var inPos18: Int;
        var var379: Int;
        var var381: Int;
        var e01: { var bc: Int; var t: Float; };
        var input19: haxe.io.Bytes;
        var inPos19: Int;
        var var394: Int;
        var var396: Int;
        var float6: Float;
                var var25: Int = __ctx.input.get(__ctx.inPos++);
        if (var25 == 128) {
            var25 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var25 == 0) {
            var8 = null;
        } else {
            var8 = ([] : Array<{ var id: String; var t: Float; }>);
            var var36: Int = var25 - 1;
            for (var11 in 0...var36) {
                                var39 = __ctx.input.get(__ctx.inPos++);
                if (var39 == 128) {
                    var39 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var39 == 0) {
                    e0 = null;
                } else {
                    var17 = null;
                    if (var39 - 1 & 1 != 0) {
                                                var55 = __ctx.input.get(__ctx.inPos++);
                        if (var55 == 128) {
                            var55 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        if (var55 == 0) {
                            var20 = null;
                        } else {
                            var20 = __ctx.input.getString(__ctx.inPos, var55 - 1, null);
                            __ctx.inPos += var55 - 1;
                        }
                        var17 = var20;
                    }
                    float = __ctx.input.getFloat(__ctx.inPos);
                    __ctx.inPos += 4;
                    e0 = { id: var17, t: float };
                }
                var8[var11] = e0;
            }
        }
        this.bestAnchoredTimePerLevel = var8;
                var var79: Int = __ctx.input.get(__ctx.inPos++);
        if (var79 == 128) {
            var79 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var79 == 0) {
            var89 = null;
        } else {
            var89 = ([] : Array<{ var id: String; var t: Float; }>);
            var var95: Int = var79 - 1;
            for (var96 in 0...var95) {
                                var101 = __ctx.input.get(__ctx.inPos++);
                if (var101 == 128) {
                    var101 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var101 == 0) {
                    e0 = null;
                    var16 = e0;
                } else {
                    var112 = null;
                    if (var101 - 1 & 1 != 0) {
                                                var120 = __ctx.input.get(__ctx.inPos++);
                        if (var120 == 128) {
                            var120 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        if (var120 == 0) {
                            var130 = null;
                        } else {
                            var130 = __ctx.input.getString(__ctx.inPos, var120 - 1, null);
                            __ctx.inPos += var120 - 1;
                        }
                        var112 = var130;
                    }
                    float2 = __ctx.input.getFloat(__ctx.inPos);
                    __ctx.inPos += 4;
                    e02 = { id: var112, t: float2 };
                    var16 = e02;
                }
                var89[var96] = var16;
            }
        }
        this.bestTimePerLevel = var89;
                var var149: Int = __ctx.input.get(__ctx.inPos++);
        if (var149 == 128) {
            var149 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var149 == 0) {
            var159 = null;
        } else {
            var159 = ([] : Array<{ var id: String; var t: Float; }>);
            var var165: Int = var149 - 1;
            for (var166 in 0...var165) {
                                var171 = __ctx.input.get(__ctx.inPos++);
                if (var171 == 128) {
                    var171 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var171 == 0) {
                    e0 = null;
                    var1610 = e0;
                } else {
                    var182 = null;
                    if (var171 - 1 & 1 != 0) {
                                                var190 = __ctx.input.get(__ctx.inPos++);
                        if (var190 == 128) {
                            var190 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        if (var190 == 0) {
                            var200 = null;
                        } else {
                            var200 = __ctx.input.getString(__ctx.inPos, var190 - 1, null);
                            __ctx.inPos += var190 - 1;
                        }
                        var182 = var200;
                    }
                    float3 = __ctx.input.getFloat(__ctx.inPos);
                    __ctx.inPos += 4;
                    e02 = { id: var182, t: float3 };
                    var1610 = e02;
                }
                var159[var166] = var1610;
            }
        }
        this.runTimePerLevel = var159;
                var var219: Int = __ctx.input.get(__ctx.inPos++);
        if (var219 == 128) {
            var219 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var219 == 0) {
            var229 = null;
        } else {
            var229 = ([] : Array<{ var id: String; var t: Float; }>);
            var var235: Int = var219 - 1;
            for (var236 in 0...var235) {
                                var241 = __ctx.input.get(__ctx.inPos++);
                if (var241 == 128) {
                    var241 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var241 == 0) {
                    e0 = null;
                    var1611 = e0;
                } else {
                    var252 = null;
                    if (var241 - 1 & 1 != 0) {
                                                var260 = __ctx.input.get(__ctx.inPos++);
                        if (var260 == 128) {
                            var260 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        if (var260 == 0) {
                            var270 = null;
                        } else {
                            var270 = __ctx.input.getString(__ctx.inPos, var260 - 1, null);
                            __ctx.inPos += var260 - 1;
                        }
                        var252 = var270;
                    }
                    float4 = __ctx.input.getFloat(__ctx.inPos);
                    __ctx.inPos += 4;
                    e02 = { id: var252, t: float4 };
                    var1611 = e02;
                }
                var229[var236] = var1611;
            }
        }
        this.anchoredRunLevelDelta = var229;
                var var289: Int = __ctx.input.get(__ctx.inPos++);
        if (var289 == 128) {
            var289 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var289 == 0) {
            var299 = null;
        } else {
            var299 = ([] : Array<{ var id: String; var t: Float; }>);
            var var305: Int = var289 - 1;
            for (var306 in 0...var305) {
                                var311 = __ctx.input.get(__ctx.inPos++);
                if (var311 == 128) {
                    var311 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var311 == 0) {
                    e0 = null;
                    var1612 = e0;
                } else {
                    var322 = null;
                    if (var311 - 1 & 1 != 0) {
                                                var330 = __ctx.input.get(__ctx.inPos++);
                        if (var330 == 128) {
                            var330 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        if (var330 == 0) {
                            var340 = null;
                        } else {
                            var340 = __ctx.input.getString(__ctx.inPos, var330 - 1, null);
                            __ctx.inPos += var330 - 1;
                        }
                        var322 = var340;
                    }
                    float5 = __ctx.input.getFloat(__ctx.inPos);
                    __ctx.inPos += 4;
                    e02 = { id: var322, t: float5 };
                    var1612 = e02;
                }
                var299[var306] = var1612;
            }
        }
        this.runLevelDelta = var299;
                var var359: Int = __ctx.input.get(__ctx.inPos++);
        if (var359 == 128) {
            var359 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var359 == 0) {
            var369 = null;
        } else {
            var369 = ([] : Array<{ var bc: Int; var t: Float; }>);
            var var375: Int = var359 - 1;
            for (var376 in 0...var375) {
                                var381 = __ctx.input.get(__ctx.inPos++);
                if (var381 == 128) {
                    var381 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var381 == 0) {
                    e01 = null;
                } else {
                                        var396 = __ctx.input.get(__ctx.inPos++);
                    if (var396 == 128) {
                        var396 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    float6 = __ctx.input.getFloat(__ctx.inPos);
                    __ctx.inPos += 4;
                    e01 = { bc: var396, t: float6 };
                }
                var369[var376] = e01;
            }
        }
        this.bestRunTime = var369;
        var float7: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.previousLevelTime = float7;
    }
}
