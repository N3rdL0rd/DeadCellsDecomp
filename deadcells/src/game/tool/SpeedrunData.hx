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
            var isMatch: Bool = l != null && pr.Game.ME.user.br_numActivated() == l.bc;
            if (isMatch) {
                lT = l.t;
                if (pr.Game.ME.data.gameTimeS < lT) {
                    l.t = pr.Game.ME.data.gameTimeS;
                }
                return;
            }
        }
        this.bestRunTime.push({ bc: pr.Game.ME.user.br_numActivated(), t: pr.Game.ME.data.gameTimeS });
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
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var out6: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var var71: Int;
        var var75: Int;
        var out7: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out8: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out9: haxe.io.BytesBuffer;
        var pos8: Int;
        var b8: hl.Bytes;
        var pos9: Int;
        var pos10: Int;
        var id2: String;
        var out10: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos11: Int;
        var ofString2: haxe.io.Bytes;
        var length2: Int;
        var var119: Int;
        var out11: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos12: Int;
        var out12: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos13: Int;
        var out13: haxe.io.BytesBuffer;
        var pos14: Int;
        var b12: hl.Bytes;
        var pos15: Int;
        var pos16: Int;
        var t2: Float;
        var out14: haxe.io.BytesBuffer;
        var pos17: Int;
        var pos18: Int;
        var bytesAlignBuffer: hl.Bytes;
        var pos19: Int;
        var out16: haxe.io.BytesBuffer;
        var b14: hl.Bytes;
        var pos21: Int;
        var out17: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos22: Int;
        var out18: haxe.io.BytesBuffer;
        var out19: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos23: Int;
        var var235: Int;
        var var240: Int;
        var out20: haxe.io.BytesBuffer;
        var b17: hl.Bytes;
        var pos24: Int;
        var out21: haxe.io.BytesBuffer;
        var b18: hl.Bytes;
        var pos25: Int;
        var out22: haxe.io.BytesBuffer;
        var pos26: Int;
        var b19: hl.Bytes;
        var pos27: Int;
        var pos28: Int;
        var id3: String;
        var out23: haxe.io.BytesBuffer;
        var b20: hl.Bytes;
        var pos29: Int;
        var ofString3: haxe.io.Bytes;
        var length3: Int;
        var var288: Int;
        var out24: haxe.io.BytesBuffer;
        var b21: hl.Bytes;
        var pos30: Int;
        var out25: haxe.io.BytesBuffer;
        var b22: hl.Bytes;
        var pos31: Int;
        var out26: haxe.io.BytesBuffer;
        var pos32: Int;
        var b23: hl.Bytes;
        var pos33: Int;
        var pos34: Int;
        var t3: Float;
        var out27: haxe.io.BytesBuffer;
        var pos35: Int;
        var pos36: Int;
        var bytesAlignBuffer2: hl.Bytes;
        var pos37: Int;
        var out29: haxe.io.BytesBuffer;
        var b25: hl.Bytes;
        var pos39: Int;
        var out30: haxe.io.BytesBuffer;
        var b26: hl.Bytes;
        var pos40: Int;
        var out31: haxe.io.BytesBuffer;
        var out32: haxe.io.BytesBuffer;
        var b27: hl.Bytes;
        var pos41: Int;
        var var408: Int;
        var var413: Int;
        var out33: haxe.io.BytesBuffer;
        var b28: hl.Bytes;
        var pos42: Int;
        var out34: haxe.io.BytesBuffer;
        var b29: hl.Bytes;
        var pos43: Int;
        var out35: haxe.io.BytesBuffer;
        var pos44: Int;
        var b30: hl.Bytes;
        var pos45: Int;
        var pos46: Int;
        var id4: String;
        var out36: haxe.io.BytesBuffer;
        var b31: hl.Bytes;
        var pos47: Int;
        var ofString4: haxe.io.Bytes;
        var length4: Int;
        var var461: Int;
        var out37: haxe.io.BytesBuffer;
        var b32: hl.Bytes;
        var pos48: Int;
        var out38: haxe.io.BytesBuffer;
        var b33: hl.Bytes;
        var pos49: Int;
        var out39: haxe.io.BytesBuffer;
        var pos50: Int;
        var b34: hl.Bytes;
        var pos51: Int;
        var pos52: Int;
        var t4: Float;
        var out40: haxe.io.BytesBuffer;
        var pos53: Int;
        var pos54: Int;
        var bytesAlignBuffer3: hl.Bytes;
        var pos55: Int;
        var out42: haxe.io.BytesBuffer;
        var b36: hl.Bytes;
        var pos57: Int;
        var out43: haxe.io.BytesBuffer;
        var b37: hl.Bytes;
        var pos58: Int;
        var out44: haxe.io.BytesBuffer;
        var out45: haxe.io.BytesBuffer;
        var b38: hl.Bytes;
        var pos59: Int;
        var var581: Int;
        var var586: Int;
        var out46: haxe.io.BytesBuffer;
        var b39: hl.Bytes;
        var pos60: Int;
        var out47: haxe.io.BytesBuffer;
        var b40: hl.Bytes;
        var pos61: Int;
        var out48: haxe.io.BytesBuffer;
        var pos62: Int;
        var b41: hl.Bytes;
        var pos63: Int;
        var pos64: Int;
        var id5: String;
        var out49: haxe.io.BytesBuffer;
        var b42: hl.Bytes;
        var pos65: Int;
        var ofString5: haxe.io.Bytes;
        var length5: Int;
        var var634: Int;
        var out50: haxe.io.BytesBuffer;
        var b43: hl.Bytes;
        var pos66: Int;
        var out51: haxe.io.BytesBuffer;
        var b44: hl.Bytes;
        var pos67: Int;
        var out52: haxe.io.BytesBuffer;
        var pos68: Int;
        var b45: hl.Bytes;
        var pos69: Int;
        var pos70: Int;
        var t5: Float;
        var out53: haxe.io.BytesBuffer;
        var pos71: Int;
        var pos72: Int;
        var bytesAlignBuffer4: hl.Bytes;
        var pos73: Int;
        var out55: haxe.io.BytesBuffer;
        var b47: hl.Bytes;
        var pos75: Int;
        var out56: haxe.io.BytesBuffer;
        var b48: hl.Bytes;
        var pos76: Int;
        var out57: haxe.io.BytesBuffer;
        var out58: haxe.io.BytesBuffer;
        var b49: hl.Bytes;
        var pos77: Int;
        var var754: Int;
        var var759: Int;
        var out59: haxe.io.BytesBuffer;
        var b50: hl.Bytes;
        var pos78: Int;
        var out60: haxe.io.BytesBuffer;
        var b51: hl.Bytes;
        var pos79: Int;
        var out61: haxe.io.BytesBuffer;
        var pos80: Int;
        var b52: hl.Bytes;
        var pos81: Int;
        var pos82: Int;
        var id6: String;
        var out62: haxe.io.BytesBuffer;
        var b53: hl.Bytes;
        var pos83: Int;
        var ofString6: haxe.io.Bytes;
        var length6: Int;
        var var807: Int;
        var out63: haxe.io.BytesBuffer;
        var b54: hl.Bytes;
        var pos84: Int;
        var out64: haxe.io.BytesBuffer;
        var b55: hl.Bytes;
        var pos85: Int;
        var out65: haxe.io.BytesBuffer;
        var pos86: Int;
        var b56: hl.Bytes;
        var pos87: Int;
        var pos88: Int;
        var t6: Float;
        var out66: haxe.io.BytesBuffer;
        var pos89: Int;
        var pos90: Int;
        var bytesAlignBuffer5: hl.Bytes;
        var pos91: Int;
        var out68: haxe.io.BytesBuffer;
        var b58: hl.Bytes;
        var pos93: Int;
        var out69: haxe.io.BytesBuffer;
        var b59: hl.Bytes;
        var pos94: Int;
        var out70: haxe.io.BytesBuffer;
        var out71: haxe.io.BytesBuffer;
        var b60: hl.Bytes;
        var pos95: Int;
        var var928: Int;
        var out72: haxe.io.BytesBuffer;
        var b61: hl.Bytes;
        var pos96: Int;
        var out73: haxe.io.BytesBuffer;
        var b62: hl.Bytes;
        var pos97: Int;
        var out74: haxe.io.BytesBuffer;
        var pos98: Int;
        var b63: hl.Bytes;
        var pos99: Int;
        var pos100: Int;
        var bc2: Int;
        var out75: haxe.io.BytesBuffer;
        var b64: hl.Bytes;
        var pos101: Int;
        var out76: haxe.io.BytesBuffer;
        var b65: hl.Bytes;
        var pos102: Int;
        var out77: haxe.io.BytesBuffer;
        var pos103: Int;
        var b66: hl.Bytes;
        var pos104: Int;
        var pos105: Int;
        var t7: Float;
        var out78: haxe.io.BytesBuffer;
        var pos106: Int;
        var pos107: Int;
        var bytesAlignBuffer6: hl.Bytes;
        var pos108: Int;
        var bestAnchoredTimePerLevel2: Array<{ var id: String; var t: Float; }> = cast this.bestAnchoredTimePerLevel;
        if (bestAnchoredTimePerLevel2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var29: Int = bestAnchoredTimePerLevel2.length + 1;
            if (var29 >= 0 && var29 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var29;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var29);
                @:privateAccess out5.pos += 4;
            }
            for (var11 in bestAnchoredTimePerLevel2) {
                if (var11 == null) {
                    out6 = __ctx.out;
                    if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                        (@:privateAccess out6.__expand(0));
                    }
                    b5 = (@:privateAccess out6.b);
                    pos5 = (@:privateAccess out6.pos);
                    @:privateAccess out6.pos = pos5 + 1;
                    b5[pos5] = 0;
                } else {
                    var71 = 0;
                    if (var11.id != null) {
                        var71 = var71 | 1;
                    }
                    var75 = var71 + 1;
                    if (var71 + 1 >= 0 && var71 + 1 < 128) {
                        out7 = __ctx.out;
                        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                            (@:privateAccess out7.__expand(0));
                        }
                        b6 = (@:privateAccess out7.b);
                        pos6 = (@:privateAccess out7.pos);
                        @:privateAccess out7.pos = pos6 + 1;
                        b6[pos6] = var75;
                    } else {
                        out8 = __ctx.out;
                        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                            (@:privateAccess out8.__expand(0));
                        }
                        b7 = (@:privateAccess out8.b);
                        pos7 = (@:privateAccess out8.pos);
                        @:privateAccess out8.pos = pos7 + 1;
                        b7[pos7] = 128;
                        out9 = __ctx.out;
                        pos8 = (@:privateAccess out9.pos);
                        if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                            (@:privateAccess out9.__expand(0));
                        }
                        b8 = (@:privateAccess out9.b);
                        pos9 = (@:privateAccess out9.pos);
                        b8.setI32((@:privateAccess out9.pos), var75);
                        pos10 = (@:privateAccess out9.pos);
                        @:privateAccess out9.pos += 4;
                    }
                    if (var71 & 1 != 0) {
                        id2 = var11.id;
                        if (id2 == null) {
                            out10 = __ctx.out;
                            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                                (@:privateAccess out10.__expand(0));
                            }
                            b9 = (@:privateAccess out10.b);
                            pos11 = (@:privateAccess out10.pos);
                            @:privateAccess out10.pos = pos11 + 1;
                            b9[pos11] = 0;
                        } else {
                            ofString2 = haxe.io.Bytes.ofString(id2, null);
                            length2 = ofString2.length;
                            var119 = ofString2.length + 1;
                            if (var119 >= 0 && var119 < 128) {
                                out11 = __ctx.out;
                                if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                                    (@:privateAccess out11.__expand(0));
                                }
                                b10 = (@:privateAccess out11.b);
                                pos12 = (@:privateAccess out11.pos);
                                @:privateAccess out11.pos = pos12 + 1;
                                b10[pos12] = var119;
                            } else {
                                out12 = __ctx.out;
                                if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                                    (@:privateAccess out12.__expand(0));
                                }
                                b11 = (@:privateAccess out12.b);
                                pos13 = (@:privateAccess out12.pos);
                                @:privateAccess out12.pos = pos13 + 1;
                                b11[pos13] = 128;
                                out13 = __ctx.out;
                                pos14 = (@:privateAccess out13.pos);
                                if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                                    (@:privateAccess out13.__expand(0));
                                }
                                b12 = (@:privateAccess out13.b);
                                pos15 = (@:privateAccess out13.pos);
                                b12.setI32((@:privateAccess out13.pos), var119);
                                pos16 = (@:privateAccess out13.pos);
                                @:privateAccess out13.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                        }
                    }
                    t2 = var11.t;
                    out14 = __ctx.out;
                    pos17 = (@:privateAccess out14.pos);
                    if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
                        (@:privateAccess out14.__expand(0));
                    }
                    pos18 = (@:privateAccess out14.pos);
                    if ((@:privateAccess out14.pos) & 3 == 0) {
                        (@:privateAccess out14.b).setF32((@:privateAccess out14.pos), t2);
                    } else {
                        bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer.setF32(0, t2);
                        ((@:privateAccess out14.b)).blit((@:privateAccess out14.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    pos19 = (@:privateAccess out14.pos);
                    @:privateAccess out14.pos += 4;
                }
            }
        }
        var bestTimePerLevel2: Array<{ var id: String; var t: Float; }> = cast this.bestTimePerLevel;
        if (bestTimePerLevel2 == null) {
            var out15: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                (@:privateAccess out15.__expand(0));
            }
            var b13: hl.Bytes = (@:privateAccess out15.b);
            var pos20: Int = (@:privateAccess out15.pos);
            @:privateAccess out15.pos = pos20 + 1;
            b13[pos20] = 0;
        } else {
            var var189: Int = bestTimePerLevel2.length + 1;
            if (var189 >= 0 && var189 < 128) {
                out16 = __ctx.out;
                if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                    (@:privateAccess out16.__expand(0));
                }
                b14 = (@:privateAccess out16.b);
                pos21 = (@:privateAccess out16.pos);
                @:privateAccess out16.pos = pos21 + 1;
                b14[pos21] = var189;
            } else {
                out17 = __ctx.out;
                if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                    (@:privateAccess out17.__expand(0));
                }
                b15 = (@:privateAccess out17.b);
                pos22 = (@:privateAccess out17.pos);
                @:privateAccess out17.pos = pos22 + 1;
                b15[pos22] = 128;
                out18 = __ctx.out;
                if ((@:privateAccess out18.size) < (@:privateAccess out18.pos) + 4) {
                    (@:privateAccess out18.__expand(0));
                }
                (@:privateAccess out18.b).setI32((@:privateAccess out18.pos), var189);
                @:privateAccess out18.pos += 4;
            }
            for (var223 in bestTimePerLevel2) {
                if (var223 == null) {
                    out19 = __ctx.out;
                    if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                        (@:privateAccess out19.__expand(0));
                    }
                    b16 = (@:privateAccess out19.b);
                    pos23 = (@:privateAccess out19.pos);
                    @:privateAccess out19.pos = pos23 + 1;
                    b16[pos23] = 0;
                } else {
                    var235 = 0;
                    if (var223.id != null) {
                        var235 = var235 | 1;
                    }
                    var240 = var235 + 1;
                    if (var235 + 1 >= 0 && var235 + 1 < 128) {
                        out20 = __ctx.out;
                        if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                            (@:privateAccess out20.__expand(0));
                        }
                        b17 = (@:privateAccess out20.b);
                        pos24 = (@:privateAccess out20.pos);
                        @:privateAccess out20.pos = pos24 + 1;
                        b17[pos24] = var240;
                    } else {
                        out21 = __ctx.out;
                        if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                            (@:privateAccess out21.__expand(0));
                        }
                        b18 = (@:privateAccess out21.b);
                        pos25 = (@:privateAccess out21.pos);
                        @:privateAccess out21.pos = pos25 + 1;
                        b18[pos25] = 128;
                        out22 = __ctx.out;
                        pos26 = (@:privateAccess out22.pos);
                        if ((@:privateAccess out22.size) < (@:privateAccess out22.pos) + 4) {
                            (@:privateAccess out22.__expand(0));
                        }
                        b19 = (@:privateAccess out22.b);
                        pos27 = (@:privateAccess out22.pos);
                        b19.setI32((@:privateAccess out22.pos), var240);
                        pos28 = (@:privateAccess out22.pos);
                        @:privateAccess out22.pos += 4;
                    }
                    if (var235 & 1 != 0) {
                        id3 = var223.id;
                        if (id3 == null) {
                            out23 = __ctx.out;
                            if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                                (@:privateAccess out23.__expand(0));
                            }
                            b20 = (@:privateAccess out23.b);
                            pos29 = (@:privateAccess out23.pos);
                            @:privateAccess out23.pos = pos29 + 1;
                            b20[pos29] = 0;
                        } else {
                            ofString3 = haxe.io.Bytes.ofString(id3, null);
                            length3 = ofString3.length;
                            var288 = ofString3.length + 1;
                            if (var288 >= 0 && var288 < 128) {
                                out24 = __ctx.out;
                                if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                                    (@:privateAccess out24.__expand(0));
                                }
                                b21 = (@:privateAccess out24.b);
                                pos30 = (@:privateAccess out24.pos);
                                @:privateAccess out24.pos = pos30 + 1;
                                b21[pos30] = var288;
                            } else {
                                out25 = __ctx.out;
                                if ((@:privateAccess out25.pos) == (@:privateAccess out25.size)) {
                                    (@:privateAccess out25.__expand(0));
                                }
                                b22 = (@:privateAccess out25.b);
                                pos31 = (@:privateAccess out25.pos);
                                @:privateAccess out25.pos = pos31 + 1;
                                b22[pos31] = 128;
                                out26 = __ctx.out;
                                pos32 = (@:privateAccess out26.pos);
                                if ((@:privateAccess out26.size) < (@:privateAccess out26.pos) + 4) {
                                    (@:privateAccess out26.__expand(0));
                                }
                                b23 = (@:privateAccess out26.b);
                                pos33 = (@:privateAccess out26.pos);
                                b23.setI32((@:privateAccess out26.pos), var288);
                                pos34 = (@:privateAccess out26.pos);
                                @:privateAccess out26.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
                        }
                    }
                    t3 = var223.t;
                    out27 = __ctx.out;
                    pos35 = (@:privateAccess out27.pos);
                    if ((@:privateAccess out27.size) < (@:privateAccess out27.pos) + 4) {
                        (@:privateAccess out27.__expand(0));
                    }
                    pos36 = (@:privateAccess out27.pos);
                    if ((@:privateAccess out27.pos) & 3 == 0) {
                        (@:privateAccess out27.b).setF32((@:privateAccess out27.pos), t3);
                    } else {
                        bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer2.setF32(0, t3);
                        ((@:privateAccess out27.b)).blit((@:privateAccess out27.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    pos37 = (@:privateAccess out27.pos);
                    @:privateAccess out27.pos += 4;
                }
            }
        }
        var runTimePerLevel2: Array<{ var id: String; var t: Float; }> = cast this.runTimePerLevel;
        if (runTimePerLevel2 == null) {
            var out28: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
                (@:privateAccess out28.__expand(0));
            }
            var b24: hl.Bytes = (@:privateAccess out28.b);
            var pos38: Int = (@:privateAccess out28.pos);
            @:privateAccess out28.pos = pos38 + 1;
            b24[pos38] = 0;
        } else {
            var var362: Int = runTimePerLevel2.length + 1;
            if (var362 >= 0 && var362 < 128) {
                out29 = __ctx.out;
                if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                    (@:privateAccess out29.__expand(0));
                }
                b25 = (@:privateAccess out29.b);
                pos39 = (@:privateAccess out29.pos);
                @:privateAccess out29.pos = pos39 + 1;
                b25[pos39] = var362;
            } else {
                out30 = __ctx.out;
                if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                    (@:privateAccess out30.__expand(0));
                }
                b26 = (@:privateAccess out30.b);
                pos40 = (@:privateAccess out30.pos);
                @:privateAccess out30.pos = pos40 + 1;
                b26[pos40] = 128;
                out31 = __ctx.out;
                if ((@:privateAccess out31.size) < (@:privateAccess out31.pos) + 4) {
                    (@:privateAccess out31.__expand(0));
                }
                (@:privateAccess out31.b).setI32((@:privateAccess out31.pos), var362);
                @:privateAccess out31.pos += 4;
            }
            for (var396 in runTimePerLevel2) {
                if (var396 == null) {
                    out32 = __ctx.out;
                    if ((@:privateAccess out32.pos) == (@:privateAccess out32.size)) {
                        (@:privateAccess out32.__expand(0));
                    }
                    b27 = (@:privateAccess out32.b);
                    pos41 = (@:privateAccess out32.pos);
                    @:privateAccess out32.pos = pos41 + 1;
                    b27[pos41] = 0;
                } else {
                    var408 = 0;
                    if (var396.id != null) {
                        var408 = var408 | 1;
                    }
                    var413 = var408 + 1;
                    if (var408 + 1 >= 0 && var408 + 1 < 128) {
                        out33 = __ctx.out;
                        if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
                            (@:privateAccess out33.__expand(0));
                        }
                        b28 = (@:privateAccess out33.b);
                        pos42 = (@:privateAccess out33.pos);
                        @:privateAccess out33.pos = pos42 + 1;
                        b28[pos42] = var413;
                    } else {
                        out34 = __ctx.out;
                        if ((@:privateAccess out34.pos) == (@:privateAccess out34.size)) {
                            (@:privateAccess out34.__expand(0));
                        }
                        b29 = (@:privateAccess out34.b);
                        pos43 = (@:privateAccess out34.pos);
                        @:privateAccess out34.pos = pos43 + 1;
                        b29[pos43] = 128;
                        out35 = __ctx.out;
                        pos44 = (@:privateAccess out35.pos);
                        if ((@:privateAccess out35.size) < (@:privateAccess out35.pos) + 4) {
                            (@:privateAccess out35.__expand(0));
                        }
                        b30 = (@:privateAccess out35.b);
                        pos45 = (@:privateAccess out35.pos);
                        b30.setI32((@:privateAccess out35.pos), var413);
                        pos46 = (@:privateAccess out35.pos);
                        @:privateAccess out35.pos += 4;
                    }
                    if (var408 & 1 != 0) {
                        id4 = var396.id;
                        if (id4 == null) {
                            out36 = __ctx.out;
                            if ((@:privateAccess out36.pos) == (@:privateAccess out36.size)) {
                                (@:privateAccess out36.__expand(0));
                            }
                            b31 = (@:privateAccess out36.b);
                            pos47 = (@:privateAccess out36.pos);
                            @:privateAccess out36.pos = pos47 + 1;
                            b31[pos47] = 0;
                        } else {
                            ofString4 = haxe.io.Bytes.ofString(id4, null);
                            length4 = ofString4.length;
                            var461 = ofString4.length + 1;
                            if (var461 >= 0 && var461 < 128) {
                                out37 = __ctx.out;
                                if ((@:privateAccess out37.pos) == (@:privateAccess out37.size)) {
                                    (@:privateAccess out37.__expand(0));
                                }
                                b32 = (@:privateAccess out37.b);
                                pos48 = (@:privateAccess out37.pos);
                                @:privateAccess out37.pos = pos48 + 1;
                                b32[pos48] = var461;
                            } else {
                                out38 = __ctx.out;
                                if ((@:privateAccess out38.pos) == (@:privateAccess out38.size)) {
                                    (@:privateAccess out38.__expand(0));
                                }
                                b33 = (@:privateAccess out38.b);
                                pos49 = (@:privateAccess out38.pos);
                                @:privateAccess out38.pos = pos49 + 1;
                                b33[pos49] = 128;
                                out39 = __ctx.out;
                                pos50 = (@:privateAccess out39.pos);
                                if ((@:privateAccess out39.size) < (@:privateAccess out39.pos) + 4) {
                                    (@:privateAccess out39.__expand(0));
                                }
                                b34 = (@:privateAccess out39.b);
                                pos51 = (@:privateAccess out39.pos);
                                b34.setI32((@:privateAccess out39.pos), var461);
                                pos52 = (@:privateAccess out39.pos);
                                @:privateAccess out39.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString4.b), 0, ofString4.length));
                        }
                    }
                    t4 = var396.t;
                    out40 = __ctx.out;
                    pos53 = (@:privateAccess out40.pos);
                    if ((@:privateAccess out40.size) < (@:privateAccess out40.pos) + 4) {
                        (@:privateAccess out40.__expand(0));
                    }
                    pos54 = (@:privateAccess out40.pos);
                    if ((@:privateAccess out40.pos) & 3 == 0) {
                        (@:privateAccess out40.b).setF32((@:privateAccess out40.pos), t4);
                    } else {
                        bytesAlignBuffer3 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer3.setF32(0, t4);
                        ((@:privateAccess out40.b)).blit((@:privateAccess out40.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    pos55 = (@:privateAccess out40.pos);
                    @:privateAccess out40.pos += 4;
                }
            }
        }
        var anchoredRunLevelDelta2: Array<{ var id: String; var t: Float; }> = cast this.anchoredRunLevelDelta;
        if (anchoredRunLevelDelta2 == null) {
            var out41: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out41.pos) == (@:privateAccess out41.size)) {
                (@:privateAccess out41.__expand(0));
            }
            var b35: hl.Bytes = (@:privateAccess out41.b);
            var pos56: Int = (@:privateAccess out41.pos);
            @:privateAccess out41.pos = pos56 + 1;
            b35[pos56] = 0;
        } else {
            var var535: Int = anchoredRunLevelDelta2.length + 1;
            if (var535 >= 0 && var535 < 128) {
                out42 = __ctx.out;
                if ((@:privateAccess out42.pos) == (@:privateAccess out42.size)) {
                    (@:privateAccess out42.__expand(0));
                }
                b36 = (@:privateAccess out42.b);
                pos57 = (@:privateAccess out42.pos);
                @:privateAccess out42.pos = pos57 + 1;
                b36[pos57] = var535;
            } else {
                out43 = __ctx.out;
                if ((@:privateAccess out43.pos) == (@:privateAccess out43.size)) {
                    (@:privateAccess out43.__expand(0));
                }
                b37 = (@:privateAccess out43.b);
                pos58 = (@:privateAccess out43.pos);
                @:privateAccess out43.pos = pos58 + 1;
                b37[pos58] = 128;
                out44 = __ctx.out;
                if ((@:privateAccess out44.size) < (@:privateAccess out44.pos) + 4) {
                    (@:privateAccess out44.__expand(0));
                }
                (@:privateAccess out44.b).setI32((@:privateAccess out44.pos), var535);
                @:privateAccess out44.pos += 4;
            }
            for (var569 in anchoredRunLevelDelta2) {
                if (var569 == null) {
                    out45 = __ctx.out;
                    if ((@:privateAccess out45.pos) == (@:privateAccess out45.size)) {
                        (@:privateAccess out45.__expand(0));
                    }
                    b38 = (@:privateAccess out45.b);
                    pos59 = (@:privateAccess out45.pos);
                    @:privateAccess out45.pos = pos59 + 1;
                    b38[pos59] = 0;
                } else {
                    var581 = 0;
                    if (var569.id != null) {
                        var581 = var581 | 1;
                    }
                    var586 = var581 + 1;
                    if (var581 + 1 >= 0 && var581 + 1 < 128) {
                        out46 = __ctx.out;
                        if ((@:privateAccess out46.pos) == (@:privateAccess out46.size)) {
                            (@:privateAccess out46.__expand(0));
                        }
                        b39 = (@:privateAccess out46.b);
                        pos60 = (@:privateAccess out46.pos);
                        @:privateAccess out46.pos = pos60 + 1;
                        b39[pos60] = var586;
                    } else {
                        out47 = __ctx.out;
                        if ((@:privateAccess out47.pos) == (@:privateAccess out47.size)) {
                            (@:privateAccess out47.__expand(0));
                        }
                        b40 = (@:privateAccess out47.b);
                        pos61 = (@:privateAccess out47.pos);
                        @:privateAccess out47.pos = pos61 + 1;
                        b40[pos61] = 128;
                        out48 = __ctx.out;
                        pos62 = (@:privateAccess out48.pos);
                        if ((@:privateAccess out48.size) < (@:privateAccess out48.pos) + 4) {
                            (@:privateAccess out48.__expand(0));
                        }
                        b41 = (@:privateAccess out48.b);
                        pos63 = (@:privateAccess out48.pos);
                        b41.setI32((@:privateAccess out48.pos), var586);
                        pos64 = (@:privateAccess out48.pos);
                        @:privateAccess out48.pos += 4;
                    }
                    if (var581 & 1 != 0) {
                        id5 = var569.id;
                        if (id5 == null) {
                            out49 = __ctx.out;
                            if ((@:privateAccess out49.pos) == (@:privateAccess out49.size)) {
                                (@:privateAccess out49.__expand(0));
                            }
                            b42 = (@:privateAccess out49.b);
                            pos65 = (@:privateAccess out49.pos);
                            @:privateAccess out49.pos = pos65 + 1;
                            b42[pos65] = 0;
                        } else {
                            ofString5 = haxe.io.Bytes.ofString(id5, null);
                            length5 = ofString5.length;
                            var634 = ofString5.length + 1;
                            if (var634 >= 0 && var634 < 128) {
                                out50 = __ctx.out;
                                if ((@:privateAccess out50.pos) == (@:privateAccess out50.size)) {
                                    (@:privateAccess out50.__expand(0));
                                }
                                b43 = (@:privateAccess out50.b);
                                pos66 = (@:privateAccess out50.pos);
                                @:privateAccess out50.pos = pos66 + 1;
                                b43[pos66] = var634;
                            } else {
                                out51 = __ctx.out;
                                if ((@:privateAccess out51.pos) == (@:privateAccess out51.size)) {
                                    (@:privateAccess out51.__expand(0));
                                }
                                b44 = (@:privateAccess out51.b);
                                pos67 = (@:privateAccess out51.pos);
                                @:privateAccess out51.pos = pos67 + 1;
                                b44[pos67] = 128;
                                out52 = __ctx.out;
                                pos68 = (@:privateAccess out52.pos);
                                if ((@:privateAccess out52.size) < (@:privateAccess out52.pos) + 4) {
                                    (@:privateAccess out52.__expand(0));
                                }
                                b45 = (@:privateAccess out52.b);
                                pos69 = (@:privateAccess out52.pos);
                                b45.setI32((@:privateAccess out52.pos), var634);
                                pos70 = (@:privateAccess out52.pos);
                                @:privateAccess out52.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString5.b), 0, ofString5.length));
                        }
                    }
                    t5 = var569.t;
                    out53 = __ctx.out;
                    pos71 = (@:privateAccess out53.pos);
                    if ((@:privateAccess out53.size) < (@:privateAccess out53.pos) + 4) {
                        (@:privateAccess out53.__expand(0));
                    }
                    pos72 = (@:privateAccess out53.pos);
                    if ((@:privateAccess out53.pos) & 3 == 0) {
                        (@:privateAccess out53.b).setF32((@:privateAccess out53.pos), t5);
                    } else {
                        bytesAlignBuffer4 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer4.setF32(0, t5);
                        ((@:privateAccess out53.b)).blit((@:privateAccess out53.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    pos73 = (@:privateAccess out53.pos);
                    @:privateAccess out53.pos += 4;
                }
            }
        }
        var runLevelDelta2: Array<{ var id: String; var t: Float; }> = cast this.runLevelDelta;
        if (runLevelDelta2 == null) {
            var out54: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out54.pos) == (@:privateAccess out54.size)) {
                (@:privateAccess out54.__expand(0));
            }
            var b46: hl.Bytes = (@:privateAccess out54.b);
            var pos74: Int = (@:privateAccess out54.pos);
            @:privateAccess out54.pos = pos74 + 1;
            b46[pos74] = 0;
        } else {
            var var708: Int = runLevelDelta2.length + 1;
            if (var708 >= 0 && var708 < 128) {
                out55 = __ctx.out;
                if ((@:privateAccess out55.pos) == (@:privateAccess out55.size)) {
                    (@:privateAccess out55.__expand(0));
                }
                b47 = (@:privateAccess out55.b);
                pos75 = (@:privateAccess out55.pos);
                @:privateAccess out55.pos = pos75 + 1;
                b47[pos75] = var708;
            } else {
                out56 = __ctx.out;
                if ((@:privateAccess out56.pos) == (@:privateAccess out56.size)) {
                    (@:privateAccess out56.__expand(0));
                }
                b48 = (@:privateAccess out56.b);
                pos76 = (@:privateAccess out56.pos);
                @:privateAccess out56.pos = pos76 + 1;
                b48[pos76] = 128;
                out57 = __ctx.out;
                if ((@:privateAccess out57.size) < (@:privateAccess out57.pos) + 4) {
                    (@:privateAccess out57.__expand(0));
                }
                (@:privateAccess out57.b).setI32((@:privateAccess out57.pos), var708);
                @:privateAccess out57.pos += 4;
            }
            for (var742 in runLevelDelta2) {
                if (var742 == null) {
                    out58 = __ctx.out;
                    if ((@:privateAccess out58.pos) == (@:privateAccess out58.size)) {
                        (@:privateAccess out58.__expand(0));
                    }
                    b49 = (@:privateAccess out58.b);
                    pos77 = (@:privateAccess out58.pos);
                    @:privateAccess out58.pos = pos77 + 1;
                    b49[pos77] = 0;
                } else {
                    var754 = 0;
                    if (var742.id != null) {
                        var754 = var754 | 1;
                    }
                    var759 = var754 + 1;
                    if (var754 + 1 >= 0 && var754 + 1 < 128) {
                        out59 = __ctx.out;
                        if ((@:privateAccess out59.pos) == (@:privateAccess out59.size)) {
                            (@:privateAccess out59.__expand(0));
                        }
                        b50 = (@:privateAccess out59.b);
                        pos78 = (@:privateAccess out59.pos);
                        @:privateAccess out59.pos = pos78 + 1;
                        b50[pos78] = var759;
                    } else {
                        out60 = __ctx.out;
                        if ((@:privateAccess out60.pos) == (@:privateAccess out60.size)) {
                            (@:privateAccess out60.__expand(0));
                        }
                        b51 = (@:privateAccess out60.b);
                        pos79 = (@:privateAccess out60.pos);
                        @:privateAccess out60.pos = pos79 + 1;
                        b51[pos79] = 128;
                        out61 = __ctx.out;
                        pos80 = (@:privateAccess out61.pos);
                        if ((@:privateAccess out61.size) < (@:privateAccess out61.pos) + 4) {
                            (@:privateAccess out61.__expand(0));
                        }
                        b52 = (@:privateAccess out61.b);
                        pos81 = (@:privateAccess out61.pos);
                        b52.setI32((@:privateAccess out61.pos), var759);
                        pos82 = (@:privateAccess out61.pos);
                        @:privateAccess out61.pos += 4;
                    }
                    if (var754 & 1 != 0) {
                        id6 = var742.id;
                        if (id6 == null) {
                            out62 = __ctx.out;
                            if ((@:privateAccess out62.pos) == (@:privateAccess out62.size)) {
                                (@:privateAccess out62.__expand(0));
                            }
                            b53 = (@:privateAccess out62.b);
                            pos83 = (@:privateAccess out62.pos);
                            @:privateAccess out62.pos = pos83 + 1;
                            b53[pos83] = 0;
                        } else {
                            ofString6 = haxe.io.Bytes.ofString(id6, null);
                            length6 = ofString6.length;
                            var807 = ofString6.length + 1;
                            if (var807 >= 0 && var807 < 128) {
                                out63 = __ctx.out;
                                if ((@:privateAccess out63.pos) == (@:privateAccess out63.size)) {
                                    (@:privateAccess out63.__expand(0));
                                }
                                b54 = (@:privateAccess out63.b);
                                pos84 = (@:privateAccess out63.pos);
                                @:privateAccess out63.pos = pos84 + 1;
                                b54[pos84] = var807;
                            } else {
                                out64 = __ctx.out;
                                if ((@:privateAccess out64.pos) == (@:privateAccess out64.size)) {
                                    (@:privateAccess out64.__expand(0));
                                }
                                b55 = (@:privateAccess out64.b);
                                pos85 = (@:privateAccess out64.pos);
                                @:privateAccess out64.pos = pos85 + 1;
                                b55[pos85] = 128;
                                out65 = __ctx.out;
                                pos86 = (@:privateAccess out65.pos);
                                if ((@:privateAccess out65.size) < (@:privateAccess out65.pos) + 4) {
                                    (@:privateAccess out65.__expand(0));
                                }
                                b56 = (@:privateAccess out65.b);
                                pos87 = (@:privateAccess out65.pos);
                                b56.setI32((@:privateAccess out65.pos), var807);
                                pos88 = (@:privateAccess out65.pos);
                                @:privateAccess out65.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString6.b), 0, ofString6.length));
                        }
                    }
                    t6 = var742.t;
                    out66 = __ctx.out;
                    pos89 = (@:privateAccess out66.pos);
                    if ((@:privateAccess out66.size) < (@:privateAccess out66.pos) + 4) {
                        (@:privateAccess out66.__expand(0));
                    }
                    pos90 = (@:privateAccess out66.pos);
                    if ((@:privateAccess out66.pos) & 3 == 0) {
                        (@:privateAccess out66.b).setF32((@:privateAccess out66.pos), t6);
                    } else {
                        bytesAlignBuffer5 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer5.setF32(0, t6);
                        ((@:privateAccess out66.b)).blit((@:privateAccess out66.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    pos91 = (@:privateAccess out66.pos);
                    @:privateAccess out66.pos += 4;
                }
            }
        }
        var bestRunTime2: Array<{ var bc: Int; var t: Float; }> = cast this.bestRunTime;
        if (bestRunTime2 == null) {
            var out67: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out67.pos) == (@:privateAccess out67.size)) {
                (@:privateAccess out67.__expand(0));
            }
            var b57: hl.Bytes = (@:privateAccess out67.b);
            var pos92: Int = (@:privateAccess out67.pos);
            @:privateAccess out67.pos = pos92 + 1;
            b57[pos92] = 0;
        } else {
            var var881: Int = bestRunTime2.length + 1;
            if (var881 >= 0 && var881 < 128) {
                out68 = __ctx.out;
                if ((@:privateAccess out68.pos) == (@:privateAccess out68.size)) {
                    (@:privateAccess out68.__expand(0));
                }
                b58 = (@:privateAccess out68.b);
                pos93 = (@:privateAccess out68.pos);
                @:privateAccess out68.pos = pos93 + 1;
                b58[pos93] = var881;
            } else {
                out69 = __ctx.out;
                if ((@:privateAccess out69.pos) == (@:privateAccess out69.size)) {
                    (@:privateAccess out69.__expand(0));
                }
                b59 = (@:privateAccess out69.b);
                pos94 = (@:privateAccess out69.pos);
                @:privateAccess out69.pos = pos94 + 1;
                b59[pos94] = 128;
                out70 = __ctx.out;
                if ((@:privateAccess out70.size) < (@:privateAccess out70.pos) + 4) {
                    (@:privateAccess out70.__expand(0));
                }
                (@:privateAccess out70.b).setI32((@:privateAccess out70.pos), var881);
                @:privateAccess out70.pos += 4;
            }
            for (var22 in bestRunTime2) {
                if (var22 == null) {
                    out71 = __ctx.out;
                    if ((@:privateAccess out71.pos) == (@:privateAccess out71.size)) {
                        (@:privateAccess out71.__expand(0));
                    }
                    b60 = (@:privateAccess out71.b);
                    pos95 = (@:privateAccess out71.pos);
                    @:privateAccess out71.pos = pos95 + 1;
                    b60[pos95] = 0;
                } else {
                    var928 = 0 + 1;
                    if (0 + 1 >= 0 && 0 + 1 < 128) {
                        out72 = __ctx.out;
                        if ((@:privateAccess out72.pos) == (@:privateAccess out72.size)) {
                            (@:privateAccess out72.__expand(0));
                        }
                        b61 = (@:privateAccess out72.b);
                        pos96 = (@:privateAccess out72.pos);
                        @:privateAccess out72.pos = pos96 + 1;
                        b61[pos96] = var928;
                    } else {
                        out73 = __ctx.out;
                        if ((@:privateAccess out73.pos) == (@:privateAccess out73.size)) {
                            (@:privateAccess out73.__expand(0));
                        }
                        b62 = (@:privateAccess out73.b);
                        pos97 = (@:privateAccess out73.pos);
                        @:privateAccess out73.pos = pos97 + 1;
                        b62[pos97] = 128;
                        out74 = __ctx.out;
                        pos98 = (@:privateAccess out74.pos);
                        if ((@:privateAccess out74.size) < (@:privateAccess out74.pos) + 4) {
                            (@:privateAccess out74.__expand(0));
                        }
                        b63 = (@:privateAccess out74.b);
                        pos99 = (@:privateAccess out74.pos);
                        b63.setI32((@:privateAccess out74.pos), var928);
                        pos100 = (@:privateAccess out74.pos);
                        @:privateAccess out74.pos += 4;
                    }
                    bc2 = var22.bc;
                    if (bc2 >= 0 && bc2 < 128) {
                        out75 = __ctx.out;
                        if ((@:privateAccess out75.pos) == (@:privateAccess out75.size)) {
                            (@:privateAccess out75.__expand(0));
                        }
                        b64 = (@:privateAccess out75.b);
                        pos101 = (@:privateAccess out75.pos);
                        @:privateAccess out75.pos = pos101 + 1;
                        b64[pos101] = bc2;
                    } else {
                        out76 = __ctx.out;
                        if ((@:privateAccess out76.pos) == (@:privateAccess out76.size)) {
                            (@:privateAccess out76.__expand(0));
                        }
                        b65 = (@:privateAccess out76.b);
                        pos102 = (@:privateAccess out76.pos);
                        @:privateAccess out76.pos = pos102 + 1;
                        b65[pos102] = 128;
                        out77 = __ctx.out;
                        pos103 = (@:privateAccess out77.pos);
                        if ((@:privateAccess out77.size) < (@:privateAccess out77.pos) + 4) {
                            (@:privateAccess out77.__expand(0));
                        }
                        b66 = (@:privateAccess out77.b);
                        pos104 = (@:privateAccess out77.pos);
                        b66.setI32((@:privateAccess out77.pos), bc2);
                        pos105 = (@:privateAccess out77.pos);
                        @:privateAccess out77.pos += 4;
                    }
                    t7 = var22.t;
                    out78 = __ctx.out;
                    pos106 = (@:privateAccess out78.pos);
                    if ((@:privateAccess out78.size) < (@:privateAccess out78.pos) + 4) {
                        (@:privateAccess out78.__expand(0));
                    }
                    pos107 = (@:privateAccess out78.pos);
                    if ((@:privateAccess out78.pos) & 3 == 0) {
                        (@:privateAccess out78.b).setF32((@:privateAccess out78.pos), t7);
                    } else {
                        bytesAlignBuffer6 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer6.setF32(0, t7);
                        ((@:privateAccess out78.b)).blit((@:privateAccess out78.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    pos108 = (@:privateAccess out78.pos);
                    @:privateAccess out78.pos += 4;
                }
            }
        }
        var previousLevelTime2: Float = this.previousLevelTime;
        var out79: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out79.size) < (@:privateAccess out79.pos) + 4) {
            (@:privateAccess out79.__expand(0));
        }
        if ((@:privateAccess out79.pos) & 3 == 0) {
            (@:privateAccess out79.b).setF32((@:privateAccess out79.pos), previousLevelTime2);
        } else {
            var bytesAlignBuffer7: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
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
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var25: Int = input2.get(inPos2);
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
                input3 = __ctx.input;
                inPos3 = __ctx.inPos;
                var13 = inPos3;
                __ctx.inPos = inPos3 + 1;
                var39 = input3.get(inPos3);
                if (var39 == 128) {
                    var39 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var39 == 0) {
                    e0 = null;
                } else {
                    var17 = null;
                    if (var39 - 1 & 1 != 0) {
                        input4 = __ctx.input;
                        inPos4 = __ctx.inPos;
                        var53 = inPos4;
                        __ctx.inPos = inPos4 + 1;
                        var55 = input4.get(inPos4);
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
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var77: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var79: Int = input5.get(inPos5);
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
                input6 = __ctx.input;
                inPos6 = __ctx.inPos;
                var99 = inPos6;
                __ctx.inPos = inPos6 + 1;
                var101 = input6.get(inPos6);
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
                        input7 = __ctx.input;
                        inPos7 = __ctx.inPos;
                        var118 = inPos7;
                        __ctx.inPos = inPos7 + 1;
                        var120 = input7.get(inPos7);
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
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos;
        var var147: Int = inPos8;
        __ctx.inPos = inPos8 + 1;
        var var149: Int = input8.get(inPos8);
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
                input9 = __ctx.input;
                inPos9 = __ctx.inPos;
                var169 = inPos9;
                __ctx.inPos = inPos9 + 1;
                var171 = input9.get(inPos9);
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
                        input10 = __ctx.input;
                        inPos10 = __ctx.inPos;
                        var188 = inPos10;
                        __ctx.inPos = inPos10 + 1;
                        var190 = input10.get(inPos10);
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
        var input11: haxe.io.Bytes = __ctx.input;
        var inPos11: Int = __ctx.inPos;
        var var217: Int = inPos11;
        __ctx.inPos = inPos11 + 1;
        var var219: Int = input11.get(inPos11);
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
                input12 = __ctx.input;
                inPos12 = __ctx.inPos;
                var239 = inPos12;
                __ctx.inPos = inPos12 + 1;
                var241 = input12.get(inPos12);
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
                        input13 = __ctx.input;
                        inPos13 = __ctx.inPos;
                        var258 = inPos13;
                        __ctx.inPos = inPos13 + 1;
                        var260 = input13.get(inPos13);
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
        var input14: haxe.io.Bytes = __ctx.input;
        var inPos14: Int = __ctx.inPos;
        var var287: Int = inPos14;
        __ctx.inPos = inPos14 + 1;
        var var289: Int = input14.get(inPos14);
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
                input15 = __ctx.input;
                inPos15 = __ctx.inPos;
                var309 = inPos15;
                __ctx.inPos = inPos15 + 1;
                var311 = input15.get(inPos15);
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
                        input16 = __ctx.input;
                        inPos16 = __ctx.inPos;
                        var328 = inPos16;
                        __ctx.inPos = inPos16 + 1;
                        var330 = input16.get(inPos16);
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
        var input17: haxe.io.Bytes = __ctx.input;
        var inPos17: Int = __ctx.inPos;
        var var357: Int = inPos17;
        __ctx.inPos = inPos17 + 1;
        var var359: Int = input17.get(inPos17);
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
                input18 = __ctx.input;
                inPos18 = __ctx.inPos;
                var379 = inPos18;
                __ctx.inPos = inPos18 + 1;
                var381 = input18.get(inPos18);
                if (var381 == 128) {
                    var381 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var381 == 0) {
                    e01 = null;
                } else {
                    input19 = __ctx.input;
                    inPos19 = __ctx.inPos;
                    var394 = inPos19;
                    __ctx.inPos = inPos19 + 1;
                    var396 = input19.get(inPos19);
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
