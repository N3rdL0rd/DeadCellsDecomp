// This file has been completely decompiled.
package en;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Lib;
class BodyPart extends Entity {
    public static var cadaverExp: String = "cadaverExp";
    public static var __clid: Int = hxbit.Serializer.registerClass(en.BodyPart);
    public static var __eclids: Array<Int> = [9747, 38538];

    public var dr: Float;
    public var bounces: Int;
    public var maxBounces: Int;
    public var col: Int;
    public var bloodCol: Int;
    public var isFront: Bool;
    public var customBodyPart: String;
    public var customBloodBodyPart: String;
    public var haveBlood: Bool;
    public var be: HSpriteBE;
    public var blood: HSpriteBE;

    public function new(lvl: pr.Level, xf: Float, yf: Float, affixes: Array<Dynamic>, col: Int, bloodCol: Null<Int> = 7278867, front: Null<Bool> = false, haveBlood: Null<Bool> = true, customBodyPart: String, customBloodBodyPart: String) {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        this.haveBlood = true;
        this.bounces = 0;
        this.col = col;
        this.bloodCol = cast(bloodCol, Int);
        if (Main.ME == null || Main.ME.options.noBlood != false) {
            this.bloodCol = 7500402;
        }
        this.isFront = cast(front, Bool);
        this.customBodyPart = customBodyPart;
        this.customBloodBodyPart = customBloodBodyPart;
        this.haveBlood = cast(haveBlood, Bool);
        super(lvl, 0, 0);
        this.receivedAffixes = cast affixes;
        this.hasEntityTouchChecks = false;
        this.detectsWater = false;
        super.setPosPixel(xf, yf);
        this.baseWeight = 0.0;
        this.dr = 0.0;
        var var47: Float = Math.random() * 0.6000000000000001;
        this.sprScaleX = this.sprScaleY = 0.7 + var47;
        this.frict = 0.96;
        var var57: Int = (Std.random(2) * 2 - 1 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var57) {
            this.onDirChange(var57);
        }
        this.dir = var57;
        this.radius = 3.5999999999999996;
        this.hei = this.radius * 2.0;
        this.maxBounces = 1 + Std.random(2);
        var aliveDuration: Float = 10.0 + Math.random() * 5.0;
        var cd2: tool.Cooldown = this.cd;
        var var77: Float = Math.ffloor(aliveDuration * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(132120576);
        if (get2 == null || var77 >= get2.frames || !false) {
            if (var77 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var77;
                } else {
                    cdInst = new tool.Cooldown.CdInst(132120576, var77);
                    cd2.fastCheck.set(132120576, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var105: Float = Math.ffloor((0.5 + Math.random() * 0.5) * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(677380096);
        if (get3 == null || var105 >= get3.frames || !false) {
            if (var105 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var105;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(677380096, var105);
                    cd3.fastCheck.set(677380096, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
        var cd4: tool.Cooldown = this.cd;
        var var138: Float = Math.ffloor((0.2 + Math.random() * 0.8) * this.cd.baseFps * 1000.0) / 1000.0;
        var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(377487360);
        if (get4 == null || var138 >= get4.frames || !false) {
            if (var138 <= 0.0 && get4 != null) {
                if (get4 != null) {
                    cd4.cdList.remove(get4);
                    get4.frames = 0.0;
                    cd4.fastCheck.remove(get4.k);
                }
            } else {
                if (get4 != null) {
                    get4.frames = var138;
                } else {
                    cdInst3 = new tool.Cooldown.CdInst(377487360, var138);
                    cd4.fastCheck.set(377487360, cdInst3);
                    cd4.cdList.push(cdInst3);
                }
            }
        }
        if (super.hasReceivedAffix("DeathExplosion")) {
            var cd5: tool.Cooldown = this.cd;
            var var172: Float = Math.ffloor((1.0 + Math.random() * 1.5) * this.cd.baseFps * 1000.0) / 1000.0;
            var get5: tool.Cooldown.CdInst = cd5.fastCheck.get(679477248);
            if (get5 == null || var172 >= get5.frames || !false) {
                if (var172 <= 0.0 && get5 != null) {
                    if (get5 != null) {
                        cd5.cdList.remove(get5);
                        get5.frames = 0.0;
                        cd5.fastCheck.remove(get5.k);
                    }
                } else {
                    if (get5 != null) {
                        get5.frames = var172;
                    } else {
                        cdInst4 = new tool.Cooldown.CdInst(679477248, var172);
                        cd5.fastCheck.set(679477248, cdInst4);
                        cd5.cdList.push(cdInst4);
                    }
                }
            }
        }
    }

    public static function fromEntity(from: Entity, colors: Array<Int>, scale: Float, movePower: Null<Float> = 1.0, front: Null<Bool> = false, num: Null<Int> = -1, haveBlood: Null<Bool> = true, customBodyPart: String, customBloodBodyPart: String): Array<en.BodyPart> {
        var dir: Int;
        var n: Null<Int>;
        var var51: Int;
        var var57: Int;
        if (from.lastAtkData == null) {
            dir = -from.dir;
        } else {
            dir = from.lastAtkData.dirSourceToTarget();
        }
        var rnd: ((Float, Float, ?Null<Bool>) -> Float) = Lib.rnd;
        if (cast(num, Int) > 0) {
            n = num;
        } else {
            var var45: Float = from.hei / 24.0;
            var var47: Float = (var45 < 1.0 ? 1.0 : var45);
            var var48: Float = 4.0 * var47;
            if (4.0 * var47 > 0.0) {
                var51 = Std.int(var48 + 0.5);
                n = (var51 < var48 ? var51 + 1 : var51);
            } else {
                if (var48 < 0.0) {
                    var57 = Std.int(var48 - 0.5);
                    n = (var57 < var48 ? var57 + 1 : var57);
                } else {
                    n = 0;
                }
            }
        }
        var cidx: Int = 0;
        var bodyPartArray: Array<en.BodyPart> = ([] : Array<en.BodyPart>);
        var i: Int = 0;
        while (i < cast(n, Int)) {
            i++;
            var j: Int = 0;
            while (j < 2) {
                j++;
                var e: en.BodyPart = null;
                if (Std.is(from, en.mob.boss.Behemoth)) {
                    var var31: pr.Level = from._level;
                    var var78: Float = (from.cx + from.xr) * 24.0 + rnd(0.0, 72.0, false) * from.dir;
                    var var91: Float = (from.cy + from.yr) * 24.0 - 5.0 - rnd(0.0, 12.0);
                    var var33: Null<Bool> = front;
                    var var34: Null<Bool> = haveBlood;
                    if (haveBlood == null) {
                        var34 = true;
                    }
                    if (front == null) {
                        var33 = false;
                    }
                    e = new en.BodyPart(var31, var78, var91, from.receivedAffixes, colors[cidx], 7278867, var33, var34, customBodyPart, customBloodBodyPart);
                    e.init();
                } else {
                    var var97: pr.Level = from._level;
                    var var108: Float = (from.cx + from.xr) * 24.0 + rnd(0.0, 6.0, true);
                    var var121: Float = (from.cy + from.yr) * 24.0 - 5.0 - rnd(0.0, from.hei);
                    var var122: Null<Bool> = front;
                    var var123: Null<Bool> = haveBlood;
                    if (haveBlood == null) {
                        var123 = true;
                    }
                    if (front == null) {
                        var122 = false;
                    }
                    e = new en.BodyPart(var97, var108, var121, from.receivedAffixes, colors[cidx], 7278867, var122, var123, customBodyPart, customBloodBodyPart);
                    e.init();
                }
                var var143: Int = Std.int((from.brutalityTier + from.survivalTier + from.tacticTier) / 3.0);
                e.setBrutalityTier(var143);
                e.setSurvivalTier(var143);
                e.setTacticTier(var143);
                var eSprScaleY: Float = e.sprScaleY;
                var var146: Float = e.sprScaleX + e.sprScaleY;
                e.sprScaleX = e.sprScaleY = var146 * 0.5 * scale;
                var var157: Float = cast(movePower, Float) * dir * rnd(-0.07, 0.15);
                var var158: Int = e.__uid;
                e.dx = var157 * ((e.__uid : Int) % 3 == 0 ? 2 : 1);
                e.dy = cast(movePower, Float) * (-0.5 + Math.random() * 0.3);
                cidx++;
                if (cidx >= colors.length) {
                    cidx = 0;
                }
                bodyPartArray.push(e);
            }
        }
        return bodyPartArray;
    }

    public override function initGfx(): Void {
        var var5: HSpriteBatch;
        var var60: String;
        var var64: LibGroup;
        var var24: HSpriteBatch;
        var var147: String;
        var var158: LibGroup;
        super.initGfx();
        super.set_easeSpritePos(true);
        var assetsGameElements: SpriteLib = Assets.gameElements;
        if (this.isFront) {
            var5 = this._level.sbBodyPartFront;
        } else {
            var5 = this._level.sbBodyPart;
        }
        if (this.customBodyPart != null) {
            var60 = this.customBodyPart;
        } else {
            var60 = "bodyPart";
        }
        if (var60 == null || 0 < 0 || !assetsGameElements.groups.exists(var60) || (assetsGameElements.groups.get(var60) : LibGroup).frames.length <= 0) {
            throw "Unknown group " + var60;
        }
        if (var60 == null) {
            var64 = assetsGameElements.currentGroup;
        } else {
            var64 = assetsGameElements.groups.get(var60);
        }
        var var21: Null<Int> = (null == null ? Std.random : null)(var64.frames.length);
        if (var21 == null) {
            var21 = 0;
        }
        if (var5.tile.isDisposed() && assetsGameElements.pages.length == 1) {
            var5.tile.setTexture(assetsGameElements.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(var5, assetsGameElements, var60, var21);
        var pivot2: SpritePivot = hSpriteBE.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        hSpriteBE.updateTile();
        this.be = hSpriteBE;
        var be2: HSpriteBE = this.be;
        var col2: Int = this.col;
        var var35: Float = 16777215 >>> 16;
        var var36: Float = var35 + ((col2 >>> 16) - var35) * 1.0;
        be2.r = Std.int((var36 > 0.0 ? var36 + 0.5 : (var36 < 0.0 ? var36 - 0.5 : 0.0))) / 255.0;
        var var104: Float = 16777215 >>> 8 & 255;
        var var111: Float = var104 + ((col2 >>> 8 & 255) - var104) * 1.0;
        be2.g = Std.int((var111 > 0.0 ? var111 + 0.5 : (var111 < 0.0 ? var111 - 0.5 : 0.0))) / 255.0;
        var var123: Float = 16777215 & 255;
        var var128: Float = var123 + ((col2 & 255) - var123) * 1.0;
        be2.b = Std.int((var128 > 0.0 ? var128 + 0.5 : (var128 < 0.0 ? var128 - 0.5 : 0.0))) / 255.0;
        var var139: Float = Math.random() * 6.28;
        this.be.rotation = var139;
        if (this.haveBlood) {
            var assetsGameElements2: SpriteLib = Assets.gameElements;
            if (this.isFront) {
                var24 = this._level.sbBodyPartFront;
            } else {
                var24 = this._level.sbBodyPart;
            }
            if (this.customBloodBodyPart != null) {
                var147 = this.customBloodBodyPart;
            } else {
                var147 = "bodyPartBlood";
            }
            if (var147 == null || 0 < 0 || !assetsGameElements2.groups.exists(var147) || (assetsGameElements2.groups.get(var147) : LibGroup).frames.length <= 0) {
                throw "Unknown group " + var147;
            }
            if (var147 == null) {
                var158 = assetsGameElements2.currentGroup;
            } else {
                var158 = assetsGameElements2.groups.get(var147);
            }
            var var164: Null<Int> = (null == null ? Std.random : null)(var158.frames.length);
            if (var164 == null) {
                var164 = 0;
            }
            if (var24.tile.isDisposed() && assetsGameElements2.pages.length == 1) {
                var24.tile.setTexture(assetsGameElements2.pages[0].innerTex);
            }
            var hSpriteBE2: HSpriteBE = new HSpriteBE(var24, assetsGameElements2, var147, var164);
            var pivot3: SpritePivot = hSpriteBE2.pivot;
            pivot3.centerFactorX = 0.0;
            pivot3.centerFactorY = 0.0;
            pivot3.usingFactor = true;
            pivot3.isUndefined = false;
            hSpriteBE2.updateTile();
            this.blood = hSpriteBE2;
            var blood2: HSpriteBE = this.blood;
            var bloodCol2: Int = this.bloodCol;
            var var190: Float = Math.random() * 0.3;
            var var191: Float = bloodCol2 >>> 16;
            var var198: Float = var191 + ((0 >>> 16) - var191) * var190;
            var var203: Float = bloodCol2 >>> 8 & 255;
            var var212: Float = var203 + ((0 >>> 8 & 255) - var203) * var190;
            var var215: Float = bloodCol2 & 255;
            var var222: Float = var215 + ((0 & 255) - var215) * var190;
            var var244: Int = Std.int((var198 > 0.0 ? var198 + 0.5 : (var198 < 0.0 ? var198 - 0.5 : 0.0))) << 16 | Std.int((var212 > 0.0 ? var212 + 0.5 : (var212 < 0.0 ? var212 - 0.5 : 0.0))) << 8 | Std.int((var222 > 0.0 ? var222 + 0.5 : (var222 < 0.0 ? var222 - 0.5 : 0.0)));
            var var249: Float = 16777215 >>> 16;
            var var50: Float = var249 + ((var244 >>> 16) - var249) * 1.0;
            blood2.r = Std.int((var50 > 0.0 ? var50 + 0.5 : (var50 < 0.0 ? var50 - 0.5 : 0.0))) / 255.0;
            var var267: Float = 16777215 >>> 8 & 255;
            var var274: Float = var267 + ((var244 >>> 8 & 255) - var267) * 1.0;
            blood2.g = Std.int((var274 > 0.0 ? var274 + 0.5 : (var274 < 0.0 ? var274 - 0.5 : 0.0))) / 255.0;
            var var286: Float = 16777215 & 255;
            var var291: Float = var286 + ((var244 & 255) - var286) * 1.0;
            blood2.b = Std.int((var291 > 0.0 ? var291 + 0.5 : (var291 < 0.0 ? var291 - 0.5 : 0.0))) / 255.0;
            this.blood.a = 0.5 + Math.random() * 0.30000000000000004;
        }
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.haveBlood) {
            this.blood.remove();
        }
        this.be.remove();
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        var var141: Float;
        var var143: Float;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var147: Float;
        var eCx: Int;
        var eCx2: Float;
        var eXr: Float;
        var var151: Float;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var155: Float;
        var hei2: Float;
        var var157: Float;
        var eCy: Int;
        var eCy2: Float;
        var eYr: Float;
        var var161: Float;
        var eHei: Float;
        var var163: Float;
        var infProps: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var var41: Bool;
        var var47: Bool;
        var var46: LevelMap;
        var eCx3: Int;
        var eCy3: Int;
        var wid2: Int;
        var eCx4: Int;
        var var191: Int;
        var eCy4: Int;
        var var201: Bool;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var210: Int;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var216: Float;
        var hei3: Float;
        var var223: Int;
        var eCx5: Int;
        var eCx6: Float;
        var eXr2: Float;
        var var232: Int;
        var eCy5: Int;
        var eCy6: Float;
        var eYr2: Float;
        var var238: Float;
        var eHei2: Float;
        var var245: Int;
        var var246: Int;
        var var57: Int;
        var var58: Int;
        var var59: Int;
        var var248: LevelMap;
        var wid3: Int;
        var var267: Bool;
        var wid5: Int;
        var var50: LevelMap;
        var var65: Bool;
        var var334: LevelMap;
        var var336: Int;
        var wid6: Int;
        var var339: Int;
        var var67: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var68: SpotFlags;
        var var346: Int;
        var var352: LevelMap;
        var wid7: Int;
        var var374: Bool;
        var wid8: Int;
        var var63: LevelMap;
        var var69: Bool;
        var var443: LevelMap;
        var var445: Int;
        var wid9: Int;
        var var448: Int;
        var var70: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var453: SpotFlags;
        var var457: Int;
        var var462: Bool;
        var var465: Int;
        var var466: Int;
        var var468: Int;
        var var470: Int;
        var var471: Bool;
        var var472: Int;
        var var473: Int;
        var var474: Int;
        var var475: Int;
        var var477: Int;
        var var481: Int;
        var var74: Int;
        var var75: Int;
        var var482: Bool;
        var var77: Int;
        var var485: LevelMap;
        var wid4: Int;
        var var504: Bool;
        var wid10: Int;
        var var518: LevelMap;
        var var83: Bool;
        var var572: LevelMap;
        var var574: Int;
        var wid11: Int;
        var var577: Int;
        var var85: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var582: SpotFlags;
        var var586: Int;
        var var592: Int;
        var var598: Int;
        var var601: LevelMap;
        var wid12: Int;
        var var623: Bool;
        var wid13: Int;
        var var637: LevelMap;
        var var692: Bool;
        var var694: LevelMap;
        var var696: Int;
        var wid14: Int;
        var var699: Int;
        var var702: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var705: SpotFlags;
        var var709: Int;
        var var715: Int;
        var var719: Int;
        var var720: Int;
        var var721: Int;
        var var722: Int;
        var var86: ((Int, Int) -> Bool);
        var var726: Int;
        var var727: Int;
        var var729: Int;
        var var731: Int;
        var var732: Bool;
        var var733: Int;
        var var734: Int;
        var var735: Int;
        var var736: Int;
        var var740: Int;
        var var744: Int;
        var var745: Int;
        var var746: Int;
        var var747: Bool;
        var var750: Int;
        var var754: Int;
        var var760: Int;
        var var764: Int;
        var infProps2: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var propsPower: Dynamic;
        var dmg: Float;
        var typeof2: Type.ValueType;
        var var892: String;
        var var94: Array<Float>;
        var var791: Float;
        var var800: Float;
        var seed2: Float;
        var var805: Float;
        var var818: Float;
        var var831: Float;
        var var849: Float;
        var var865: Float;
        var seed3: Float;
        var var873: Float;
        var survivalTier2: Int;
        var var903: Int;
        var tacticTier2: Int;
        var atk: tool.atk.AttackData;
        super.onCooldownEnd(k, idx);
        if (k == en.BodyPart.cadaverExp) {
            var inf: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; } = Data.affix.byId.get("DeathExplosion");
            this._level.fx.cadaverExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(inf.props.radius, Float) * 24.0, 5846119);
            this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/env/death_impact1.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.25, null, null);
            for (e in this._level.teamMob.members) {
                if (e.life > 0 && !e.destroyed && e.canBeHitBy(this)) {
                    if (e == null) {
                        var141 = 99999.0;
                    } else {
                        if (e == null) {
                            var143 = 99999.0;
                        } else {
                            cx2 = this.cx;
                            cx3 = this.cx;
                            xr2 = this.xr;
                            var147 = cx3 + this.xr;
                            eCx = e.cx;
                            eCx2 = e.cx;
                            eXr = e.xr;
                            var151 = var147 - (eCx2 + e.xr);
                            cy2 = this.cy;
                            cy3 = this.cy;
                            yr2 = this.yr;
                            var155 = cy3 + this.yr;
                            hei2 = this.hei;
                            var157 = var155 - 0.020833333333333332 * this.hei;
                            eCy = e.cy;
                            eCy2 = e.cy;
                            eYr = e.yr;
                            var161 = eCy2 + e.yr;
                            eHei = e.hei;
                            var163 = var161 - 0.020833333333333332 * e.hei;
                            var143 = var151 * var151 + (var157 - var163) * (var157 - var163);
                        }
                        var141 = Math.sqrt(var143);
                    }
                    infProps = inf.props;
                    var41 = var141 <= cast(inf.props.radius, Float);
                } else {
                    var41 = false;
                }
                if (var41) {
                    if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                        var47 = false;
                    } else {
                        if (this._level == null) {
                            var46 = null;
                        } else {
                            var46 = this._level.map;
                        }
                        eCx3 = e.cx;
                        eCy3 = e.cy;
                        if (eCx3 >= 0 && eCx3 < var46.wid && eCy3 >= 0 && eCy3 < var46.hei) {
                            wid2 = var46.wid;
                            var47 = var46.collisions[eCx3 + eCy3 * var46.wid] & 1 != 0;
                        } else {
                            var47 = true;
                        }
                    }
                    if (var47) {
                        eCx4 = e.cx;
                        var191 = (e.cx : Int) - 1;
                        eCy4 = e.cy;
                        var201 = super.sightCheckCase(var191, e.cy, false, null) || super.sightCheckCase(e.cx + 1, e.cy, false, null);
                    } else {
                        cx4 = this.cx;
                        cx5 = this.cx;
                        xr3 = this.xr;
                        var210 = Std.int((cx5 + this.xr) * 24.0 / 24.0);
                        cy4 = this.cy;
                        cy5 = this.cy;
                        yr3 = this.yr;
                        var216 = (cy5 + this.yr) * 24.0;
                        hei3 = this.hei;
                        var223 = Std.int((var216 - this.hei * 0.5) / 24.0);
                        eCx5 = e.cx;
                        eCx6 = e.cx;
                        eXr2 = e.xr;
                        var232 = Std.int((eCx6 + e.xr) * 24.0 / 24.0);
                        eCy5 = e.cy;
                        eCy6 = e.cy;
                        eYr2 = e.yr;
                        var238 = (eCy6 + e.yr) * 24.0;
                        eHei2 = e.hei;
                        var245 = Std.int((var238 - e.hei * 0.5) / 24.0);
                        if (null != null) {
                            var246 = var210;
                            var57 = var223;
                            var58 = var232;
                            var59 = var245;
                            if (this._level == null) {
                                var248 = null;
                            } else {
                                var248 = this._level.map;
                            }
                            if (var210 >= 0 && var210 < var248.wid && var223 >= 0 && var223 < var248.hei) {
                                if (var210 >= 0 && var210 < var248.wid && var223 >= 0 && var223 < var248.hei) {
                                    wid3 = var248.wid;
                                    var267 = var248.collisions[var210 + var223 * var248.wid] & 1 != 0;
                                } else {
                                    var267 = true;
                                }
                                if (var267) {
                                    wid5 = var248.wid;
                                    if (var248.collisions[var210 + var223 * var248.wid] & 4 == 0) {
                                        if (false) {
                                            if (this._level == null) {
                                                var50 = null;
                                            } else {
                                                var50 = this._level.map;
                                            }
                                            if (var210 >= 0 && var210 < var50.wid && var223 >= 0 && var223 < var50.hei) {
                                                if (var50.collisions[var210 + var223 * var50.wid] & 8 != 0) {
                                                    if (var210 < 0 || var210 >= var50.wid || var223 + 1 < 0 || var223 + 1 >= var50.hei || var50.collisions[var210 + (var223 + 1) * var50.wid] & 1 != 0) {
                                                        var65 = var210 >= 0 && var210 < var50.wid && var223 - 1 >= 0 && var223 - 1 < var50.hei && var50.collisions[var210 + (var223 - 1) * var50.wid] & 512 != 0;
                                                    } else {
                                                        var65 = true;
                                                    }
                                                } else {
                                                    var65 = false;
                                                }
                                            } else {
                                                var65 = false;
                                            }
                                        } else {
                                            var65 = false;
                                        }
                                    } else {
                                        var65 = true;
                                    }
                                } else {
                                    var65 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var50 = null;
                                    } else {
                                        var50 = this._level.map;
                                    }
                                    if (var210 >= 0 && var210 < var50.wid && var223 >= 0 && var223 < var50.hei) {
                                        if (var50.collisions[var210 + var223 * var50.wid] & 8 != 0) {
                                            if (var210 < 0 || var210 >= var50.wid || var223 + 1 < 0 || var223 + 1 >= var50.hei || var50.collisions[var210 + (var223 + 1) * var50.wid] & 1 != 0) {
                                                var65 = var210 >= 0 && var210 < var50.wid && var223 - 1 >= 0 && var223 - 1 < var50.hei && var50.collisions[var210 + (var223 - 1) * var50.wid] & 512 != 0;
                                            } else {
                                                var65 = true;
                                            }
                                        } else {
                                            var65 = false;
                                        }
                                    } else {
                                        var65 = false;
                                    }
                                } else {
                                    var65 = false;
                                }
                            }
                            if (!var65) {
                                if (this._level == null) {
                                    var334 = null;
                                } else {
                                    var334 = this._level.map;
                                }
                                var336 = cast(null, Int);
                                wid6 = var334.wid;
                                var339 = var210 + var223 * var334.wid;
                                if (var339 >= var334.fastSpots.length) {
                                    var67 = false;
                                } else {
                                    fastSpots2 = cast var334.fastSpots;
                                    var68 = var334.fastSpots[var339];
                                    if (var68 != null) {
                                        if (var336 > 31) {
                                            var346 = var68.high;
                                        } else {
                                            var346 = var68.low;
                                        }
                                        var67 = var346 & 1 << var336 != 0;
                                    } else {
                                        var67 = false;
                                    }
                                }
                            } else {
                                var67 = true;
                            }
                            if (var67) {
                                if (this._level == null) {
                                    var352 = null;
                                } else {
                                    var352 = this._level.map;
                                }
                                if (var232 >= 0 && var232 < var352.wid && var245 >= 0 && var245 < var352.hei) {
                                    if (var232 >= 0 && var232 < var352.wid && var245 >= 0 && var245 < var352.hei) {
                                        wid7 = var352.wid;
                                        var374 = var352.collisions[var232 + var245 * var352.wid] & 1 != 0;
                                    } else {
                                        var374 = true;
                                    }
                                    if (var374) {
                                        wid8 = var352.wid;
                                        if (var352.collisions[var232 + var245 * var352.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var63 = null;
                                                } else {
                                                    var63 = this._level.map;
                                                }
                                                if (var232 >= 0 && var232 < var63.wid && var245 >= 0 && var245 < var63.hei) {
                                                    if (var63.collisions[var232 + var245 * var63.wid] & 8 != 0) {
                                                        if (var232 < 0 || var232 >= var63.wid || var245 + 1 < 0 || var245 + 1 >= var63.hei || var63.collisions[var232 + (var245 + 1) * var63.wid] & 1 != 0) {
                                                            var69 = var232 >= 0 && var232 < var63.wid && var245 - 1 >= 0 && var245 - 1 < var63.hei && var63.collisions[var232 + (var245 - 1) * var63.wid] & 512 != 0;
                                                        } else {
                                                            var69 = true;
                                                        }
                                                    } else {
                                                        var69 = false;
                                                    }
                                                } else {
                                                    var69 = false;
                                                }
                                            } else {
                                                var69 = false;
                                            }
                                        } else {
                                            var69 = true;
                                        }
                                    } else {
                                        var69 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var63 = null;
                                        } else {
                                            var63 = this._level.map;
                                        }
                                        if (var232 >= 0 && var232 < var63.wid && var245 >= 0 && var245 < var63.hei) {
                                            if (var63.collisions[var232 + var245 * var63.wid] & 8 != 0) {
                                                if (var232 < 0 || var232 >= var63.wid || var245 + 1 < 0 || var245 + 1 >= var63.hei || var63.collisions[var232 + (var245 + 1) * var63.wid] & 1 != 0) {
                                                    var69 = var232 >= 0 && var232 < var63.wid && var245 - 1 >= 0 && var245 - 1 < var63.hei && var63.collisions[var232 + (var245 - 1) * var63.wid] & 512 != 0;
                                                } else {
                                                    var69 = true;
                                                }
                                            } else {
                                                var69 = false;
                                            }
                                        } else {
                                            var69 = false;
                                        }
                                    } else {
                                        var69 = false;
                                    }
                                }
                                if (!var69) {
                                    if (this._level == null) {
                                        var443 = null;
                                    } else {
                                        var443 = this._level.map;
                                    }
                                    var445 = cast(null, Int);
                                    wid9 = var443.wid;
                                    var448 = var232 + var245 * var443.wid;
                                    if (var448 >= var443.fastSpots.length) {
                                        var70 = false;
                                    } else {
                                        fastSpots3 = cast var443.fastSpots;
                                        var453 = var443.fastSpots[var448];
                                        if (var453 != null) {
                                            if (var445 > 31) {
                                                var457 = var453.high;
                                            } else {
                                                var457 = var453.low;
                                            }
                                            var70 = var457 & 1 << var445 != 0;
                                        } else {
                                            var70 = false;
                                        }
                                    }
                                } else {
                                    var70 = true;
                                }
                                var462 = !var70;
                            } else {
                                var462 = true;
                            }
                            if (var462) {
                                var201 = false;
                            } else {
                                var465 = var245 - var223;
                                var466 = var232 - var210;
                                var468 = (var465 < 0 ? -var465 : var465);
                                var470 = (var466 < 0 ? -var466 : var466);
                                var471 = var468 > var470;
                                if (var468 > var470) {
                                    var246 = var223;
                                    var57 = var210;
                                    var58 = var245;
                                    var59 = var232;
                                }
                                if (var58 < var246) {
                                    var472 = var246;
                                    var246 = var58;
                                    var58 = var472;
                                    var473 = var57;
                                    var57 = var59;
                                    var59 = var473;
                                }
                                var474 = var58 - var246;
                                var475 = var59 - var57;
                                var477 = Math.floor((var59 - var57 < 0 ? -var475 : var475));
                                var481 = Math.floor(var474 / 2.0);
                                var74 = var57;
                                var75 = (var57 < var59 ? 1 : -1);
                                var482 = true;
                                if (var471) {
                                    var77 = var58 + 1;
                                    for (var483 in var246...var77) {
                                        if (this._level == null) {
                                            var485 = null;
                                        } else {
                                            var485 = this._level.map;
                                        }
                                        if (var74 >= 0 && var74 < var485.wid && var483 >= 0 && var483 < var485.hei) {
                                            if (var74 >= 0 && var74 < var485.wid && var483 >= 0 && var483 < var485.hei) {
                                                wid4 = var485.wid;
                                                var504 = var485.collisions[var74 + var483 * var485.wid] & 1 != 0;
                                            } else {
                                                var504 = true;
                                            }
                                            if (var504) {
                                                wid10 = var485.wid;
                                                if (var485.collisions[var74 + var483 * var485.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (this._level == null) {
                                                            var518 = null;
                                                        } else {
                                                            var518 = this._level.map;
                                                        }
                                                        if (var74 >= 0 && var74 < var518.wid && var483 >= 0 && var483 < var518.hei) {
                                                            if (var518.collisions[var74 + var483 * var518.wid] & 8 != 0) {
                                                                if (var74 < 0 || var74 >= var518.wid || var483 + 1 < 0 || var483 + 1 >= var518.hei || var518.collisions[var74 + (var483 + 1) * var518.wid] & 1 != 0) {
                                                                    var83 = var74 >= 0 && var74 < var518.wid && var483 - 1 >= 0 && var483 - 1 < var518.hei && var518.collisions[var74 + (var483 - 1) * var518.wid] & 512 != 0;
                                                                } else {
                                                                    var83 = true;
                                                                }
                                                            } else {
                                                                var83 = false;
                                                            }
                                                        } else {
                                                            var83 = false;
                                                        }
                                                    } else {
                                                        var83 = false;
                                                    }
                                                } else {
                                                    var83 = true;
                                                }
                                            } else {
                                                var83 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (this._level == null) {
                                                    var518 = null;
                                                } else {
                                                    var518 = this._level.map;
                                                }
                                                if (var74 >= 0 && var74 < var518.wid && var483 >= 0 && var483 < var518.hei) {
                                                    if (var518.collisions[var74 + var483 * var518.wid] & 8 != 0) {
                                                        if (var74 < 0 || var74 >= var518.wid || var483 + 1 < 0 || var483 + 1 >= var518.hei || var518.collisions[var74 + (var483 + 1) * var518.wid] & 1 != 0) {
                                                            var83 = var74 >= 0 && var74 < var518.wid && var483 - 1 >= 0 && var483 - 1 < var518.hei && var518.collisions[var74 + (var483 - 1) * var518.wid] & 512 != 0;
                                                        } else {
                                                            var83 = true;
                                                        }
                                                    } else {
                                                        var83 = false;
                                                    }
                                                } else {
                                                    var83 = false;
                                                }
                                            } else {
                                                var83 = false;
                                            }
                                        }
                                        if (!var83) {
                                            if (this._level == null) {
                                                var572 = null;
                                            } else {
                                                var572 = this._level.map;
                                            }
                                            var574 = cast(null, Int);
                                            wid11 = var572.wid;
                                            var577 = var74 + var483 * var572.wid;
                                            if (var577 >= var572.fastSpots.length) {
                                                var85 = false;
                                            } else {
                                                fastSpots4 = cast var572.fastSpots;
                                                var582 = var572.fastSpots[var577];
                                                if (var582 != null) {
                                                    if (var574 > 31) {
                                                        var586 = var582.high;
                                                    } else {
                                                        var586 = var582.low;
                                                    }
                                                    var85 = var586 & 1 << var574 != 0;
                                                } else {
                                                    var85 = false;
                                                }
                                            }
                                        } else {
                                            var85 = true;
                                        }
                                        if (!var85) {
                                            var482 = false;
                                            break;
                                        }
                                        var592 = var481 - var477;
                                        var481 = var592;
                                        if (var592 < 0) {
                                            var74 += var75;
                                            var481 += var474;
                                        }
                                    }
                                } else {
                                    var598 = var58 + 1;
                                    for (var599 in var246...var598) {
                                        if (this._level == null) {
                                            var601 = null;
                                        } else {
                                            var601 = this._level.map;
                                        }
                                        if (var599 >= 0 && var599 < var601.wid && var74 >= 0 && var74 < var601.hei) {
                                            if (var599 >= 0 && var599 < var601.wid && var74 >= 0 && var74 < var601.hei) {
                                                wid12 = var601.wid;
                                                var623 = var601.collisions[var599 + var74 * var601.wid] & 1 != 0;
                                            } else {
                                                var623 = true;
                                            }
                                            if (var623) {
                                                wid13 = var601.wid;
                                                if (var601.collisions[var599 + var74 * var601.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (this._level == null) {
                                                            var637 = null;
                                                        } else {
                                                            var637 = this._level.map;
                                                        }
                                                        if (var599 >= 0 && var599 < var637.wid && var74 >= 0 && var74 < var637.hei) {
                                                            if (var637.collisions[var599 + var74 * var637.wid] & 8 != 0) {
                                                                if (var599 < 0 || var599 >= var637.wid || var74 + 1 < 0 || var74 + 1 >= var637.hei || var637.collisions[var599 + (var74 + 1) * var637.wid] & 1 != 0) {
                                                                    var692 = var599 >= 0 && var599 < var637.wid && var74 - 1 >= 0 && var74 - 1 < var637.hei && var637.collisions[var599 + (var74 - 1) * var637.wid] & 512 != 0;
                                                                } else {
                                                                    var692 = true;
                                                                }
                                                            } else {
                                                                var692 = false;
                                                            }
                                                        } else {
                                                            var692 = false;
                                                        }
                                                    } else {
                                                        var692 = false;
                                                    }
                                                } else {
                                                    var692 = true;
                                                }
                                            } else {
                                                var692 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (this._level == null) {
                                                    var637 = null;
                                                } else {
                                                    var637 = this._level.map;
                                                }
                                                if (var599 >= 0 && var599 < var637.wid && var74 >= 0 && var74 < var637.hei) {
                                                    if (var637.collisions[var599 + var74 * var637.wid] & 8 != 0) {
                                                        if (var599 < 0 || var599 >= var637.wid || var74 + 1 < 0 || var74 + 1 >= var637.hei || var637.collisions[var599 + (var74 + 1) * var637.wid] & 1 != 0) {
                                                            var692 = var599 >= 0 && var599 < var637.wid && var74 - 1 >= 0 && var74 - 1 < var637.hei && var637.collisions[var599 + (var74 - 1) * var637.wid] & 512 != 0;
                                                        } else {
                                                            var692 = true;
                                                        }
                                                    } else {
                                                        var692 = false;
                                                    }
                                                } else {
                                                    var692 = false;
                                                }
                                            } else {
                                                var692 = false;
                                            }
                                        }
                                        if (!var692) {
                                            if (this._level == null) {
                                                var694 = null;
                                            } else {
                                                var694 = this._level.map;
                                            }
                                            var696 = cast(null, Int);
                                            wid14 = var694.wid;
                                            var699 = var599 + var74 * var694.wid;
                                            if (var699 >= var694.fastSpots.length) {
                                                var702 = false;
                                            } else {
                                                fastSpots5 = cast var694.fastSpots;
                                                var705 = var694.fastSpots[var699];
                                                if (var705 != null) {
                                                    if (var696 > 31) {
                                                        var709 = var705.high;
                                                    } else {
                                                        var709 = var705.low;
                                                    }
                                                    var702 = var709 & 1 << var696 != 0;
                                                } else {
                                                    var702 = false;
                                                }
                                            }
                                        } else {
                                            var702 = true;
                                        }
                                        if (!var702) {
                                            var482 = false;
                                            break;
                                        }
                                        var715 = var481 - var477;
                                        var481 = var715;
                                        if (var715 < 0) {
                                            var74 += var75;
                                            var481 += var474;
                                        }
                                    }
                                }
                                var201 = var482;
                            }
                        } else {
                            var719 = var210;
                            var720 = var223;
                            var721 = var232;
                            var722 = var245;
                            if (false) {
                                var86 = this.isPositionEmptyWithoutOneWay;
                            } else {
                                var86 = this.isPositionEmpty;
                            }
                            if (var86(var210, var223) && var86(var232, var245)) {
                                var726 = var245 - var223;
                                var727 = var232 - var210;
                                var729 = (var726 < 0 ? -var726 : var726);
                                var731 = (var727 < 0 ? -var727 : var727);
                                var732 = var729 > var731;
                                if (var729 > var731) {
                                    var719 = var223;
                                    var720 = var210;
                                    var721 = var245;
                                    var722 = var232;
                                }
                                if (var721 < var719) {
                                    var733 = var719;
                                    var719 = var721;
                                    var721 = var733;
                                    var734 = var720;
                                    var720 = var722;
                                    var722 = var734;
                                }
                                var735 = var721 - var719;
                                var736 = var722 - var720;
                                var740 = Math.floor((var722 - var720 < 0 ? -var736 : var736));
                                var744 = Math.floor(var735 / 2.0);
                                var745 = var720;
                                var746 = (var720 < var722 ? 1 : -1);
                                var747 = true;
                                if (var732) {
                                    var750 = var721 + 1;
                                    for (var751 in var719...var750) {
                                        if (!var86(var745, var751)) {
                                            var747 = false;
                                            break;
                                        }
                                        var754 = var744 - var740;
                                        var744 = var754;
                                        if (var754 < 0) {
                                            var745 += var746;
                                            var744 += var735;
                                        }
                                    }
                                } else {
                                    var760 = var721 + 1;
                                    for (var761 in var719...var760) {
                                        if (!var86(var761, var745)) {
                                            var747 = false;
                                            break;
                                        }
                                        var764 = var744 - var740;
                                        var744 = var764;
                                        if (var764 < 0) {
                                            var745 += var746;
                                            var744 += var735;
                                        }
                                    }
                                }
                                var201 = var747;
                            } else {
                                var201 = false;
                            }
                        }
                    }
                } else {
                    var201 = false;
                }
                if (var201) {
                    infProps2 = inf.props;
                    propsPower = inf.props.power;
                    if (propsPower == null) {
                        dmg = 0.0;
                    } else {
                        typeof2 = Type.typeof(propsPower);
                        switch (typeof2) {
                            case TInt, TFloat:
                                dmg = cast(propsPower, Float);
                            case TBool:
                                dmg = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                            case TClass(var91):
                                if (var91 != hl.types.ArrayBase) {
                                    if (var91 != String) {
                                        dmg = 0.0;
                                    } else {
                                        if (propsPower == null) {
                                            var892 = null;
                                        } else {
                                            var892 = Std.string(propsPower);
                                        }
                                        dmg = cast(Std.parseInt("0x" + var892.substr(1, 999)), Int);
                                    }
                                } else {
                                    var94 = propsPower;
                                    if (var94.length == 1) {
                                        if (!false && !Cdb.NO_RANDOM) {
                                            var791 = var94[0];
                                            if (null == null) {
                                                var800 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                seed2 = null.seed;
                                                var805 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var805;
                                                var800 = 0.9 + ((Std.int(var805) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var818 = var791 * var800;
                                            if (Type.typeof(var94[0]) == Type.ValueType.TInt) {
                                                var831 = Std.int((var818 > 0.0 ? var818 + 0.5 : (var818 < 0.0 ? var818 - 0.5 : 0.0)));
                                            } else {
                                                var831 = var818;
                                            }
                                            dmg = var831;
                                        } else {
                                            dmg = var94[0];
                                        }
                                    } else {
                                        if (false) {
                                            dmg = (var94[0] + var94[1]) * 0.5;
                                        } else {
                                            if (null == null) {
                                                var849 = var94[0];
                                                dmg = var849 + Math.random() * (var94[1] - var849);
                                            } else {
                                                var865 = var94[0];
                                                seed3 = null.seed;
                                                var873 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var873;
                                                dmg = var865 + ((Std.int(var873) & 1073741823) : Int) % 10007 / 10007.0 * (var94[1] - var865);
                                            }
                                        }
                                    }
                                }
                            default:
                                dmg = 0.0;
                        }
                    }
                    survivalTier2 = this.survivalTier;
                    var903 = this.brutalityTier + this.survivalTier;
                    tacticTier2 = this.tacticTier;
                    atk = tool.atk.AttackUtils.createFromHero(this, dmg, Std.int((var903 + this.tacticTier) / 3.0));
                    atk.addTag(5);
                    atk.breachBonus = -1.0;
                    tool.atk.AttackUtils.hit(atk, e);
                }
            }
            super.destroy();
        }
    }

    public override function onTouchGround(): Void {
        var var9: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var26: Float = 99999.0 * this.cd.baseFps;
        if (cd2.fastCheck.exists(-1686110208)) {
            var9 = true;
        } else {
            var var29: Float = Math.ffloor(var26 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1686110208);
            if (get2 == null || var29 >= get2.frames || !false) {
                if (var29 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var29;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-1686110208, var29);
                        cd2.fastCheck.set(-1686110208, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (!var9) {
            var be2: HSpriteBE = this.be;
            var rotation2: Float = be2.rotation;
            var beRotation: Float = this.be.rotation;
            var var18: Float = 0.0;
            while (var18 < -3.141592653589793) {
                var18 += 6.283185307179586;
            }
            while (var18 > 3.141592653589793) {
                var18 -= 6.283185307179586;
            }
            var var53: Float = beRotation;
            while (var53 < -3.141592653589793) {
                var53 += 6.283185307179586;
            }
            while (var53 > 3.141592653589793) {
                var53 -= 6.283185307179586;
            }
            var var59: Float = var18 - var53;
            while (var59 < -3.141592653589793) {
                var59 += 6.283185307179586;
            }
            while (var59 > 3.141592653589793) {
                var59 -= 6.283185307179586;
            }
            be2.rotation = rotation2 + var59 * 0.7;
            var be3: HSpriteBE = this.be;
            var pivot2: SpritePivot = be3.pivot;
            pivot2.centerFactorX = 0.5;
            pivot2.centerFactorY = 1.1;
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            be3.updateTile();
        }
        if (this.bounces < this.maxBounces) {
            this.dx *= 0.8;
            this.dx += (0.01 + Math.random() * 0.04) * (Std.random(2) * 2 - 1);
            var dy2: Float = this.dy;
            var var96: Float = 0.3 + Math.random() * 0.35000000000000003;
            this.dy = -(dy2 < 0.0 ? -dy2 : dy2) * var96;
            this.bounces++;
        } else {
            this.dy = 0.0;
            this.dr = 0.0;
        }
    }

    public override function postUpdate(): Void {
        var var14: LevelMap;
        var var73: LevelMap;
        var cx2: Int;
        var var76: Int;
        var yr2: Float;
        var var18: LevelMap;
        var var24: Bool;
        var var103: LevelMap;
        var var105: Int;
        var var106: Int;
        super.postUpdate();
        var r: Float = this._level.accu * 0.5;
        var lastSprX2: Float = this.lastSprX;
        this.be.x = Math.round(lastSprX2 + r * ((this.cx + this.xr) * 24.0 - lastSprX2));
        var lastSprY2: Float = this.lastSprY;
        this.be.y = Math.round(lastSprY2 + r * ((this.cy + this.yr) * 24.0 - lastSprY2));
        this.be.scaleX = this.sprScaleX * this.dir;
        this.be.scaleY = this.sprScaleY;
        var be2: HSpriteBE = this.be;
        var a2: Float = be2.a;
        var var9: Float = (this.sprAlpha * this.invisibilityAlpha - this.be.a) * 0.16;
        be2.a = a2 + var9;
        this.be.visible = this.visible && this.be.a > 0.03;
        if (this._level != null) {
            if (this._level == null) {
                var14 = null;
            } else {
                var14 = this._level.map;
            }
            if (var14 != null) {
                if (this._level == null) {
                    var73 = null;
                } else {
                    var73 = this._level.map;
                }
                cx2 = this.cx;
                var76 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var73.wid || var76 < 0 || var76 >= var73.hei || var73.collisions[cx2 + var76 * var73.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var18 = null;
                    } else {
                        var18 = this._level.map;
                    }
                    var9 = var18.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= var9 && this.dy == 0.0) {
                        var24 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var103 = null;
                            } else {
                                var103 = this._level.map;
                            }
                            var105 = this.cx;
                            var106 = this.cy;
                            var24 = var105 >= 0 && var105 < var103.wid && var106 >= 0 && var106 < var103.hei && var103.collisions[var105 + var106 * var103.wid] & 512 != 0;
                        } else {
                            var24 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var103 = null;
                        } else {
                            var103 = this._level.map;
                        }
                        var105 = this.cx;
                        var106 = this.cy;
                        var24 = var105 >= 0 && var105 < var103.wid && var106 >= 0 && var106 < var103.hei && var103.collisions[var105 + var106 * var103.wid] & 512 != 0;
                    } else {
                        var24 = false;
                    }
                }
            } else {
                var24 = false;
            }
        } else {
            var24 = false;
        }
        if (var24) {
            var dr2: Float = this.dr;
            var beRotation: Float = this.be.rotation;
            var var29: Float = 0.0;
            while (var29 < -3.141592653589793) {
                var29 += 6.283185307179586;
            }
            while (var29 > 3.141592653589793) {
                var29 -= 6.283185307179586;
            }
            var var129: Float = beRotation;
            while (var129 < -3.141592653589793) {
                var129 += 6.283185307179586;
            }
            while (var129 > 3.141592653589793) {
                var129 -= 6.283185307179586;
            }
            var var135: Float = var29 - var129;
            while (var135 < -3.141592653589793) {
                var135 += 6.283185307179586;
            }
            while (var135 > 3.141592653589793) {
                var135 -= 6.283185307179586;
            }
            this.dr = dr2 + var135 * 0.08 * super.get_tmod();
            this.dr *= Math.pow(0.85, super.get_tmod());
            var be3: HSpriteBE = this.be;
            be3.rotation += this.dr * super.get_tmod();
        } else {
            var be4: HSpriteBE = this.be;
            be4.rotation += this.dx * 0.8 * super.get_tmod();
        }
        var var165: Float = this.be.rotation;
        while (var165 < -3.141592653589793) {
            var165 += 6.283185307179586;
        }
        while (var165 > 3.141592653589793) {
            var165 -= 6.283185307179586;
        }
        this.be.rotation = var165;
        var pivot: SpritePivot = this.be.pivot;
        if (this.haveBlood) {
            var blood2: HSpriteBE = this.blood;
            var pivot2: SpritePivot = blood2.pivot;
            pivot2.centerFactorX = pivot.centerFactorX;
            pivot2.centerFactorY = pivot.centerFactorY;
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            blood2.updateTile();
            var blood3: HSpriteBE = this.blood;
            blood3.x = this.be.x;
            blood3.y = this.be.y;
            this.blood.rotation = this.be.rotation;
            this.blood.scaleX = this.be.scaleX;
            this.blood.scaleY = this.be.scaleY;
        }
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
        super.onFatalFallStart(delay);
        super.destroy();
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (!this.isOnScreen) {
            super.destroy();
        }
    }

    public override function fixedUpdate(): Void {
        var var49: LevelMap;
        var var52: LevelMap;
        var cx2: Int;
        var var54: Int;
        var yr2: Float;
        var var15: LevelMap;
        var groundYr: Float;
        var var21: Bool;
        var var80: LevelMap;
        var var82: Int;
        var var83: Int;
        var cd2: tool.Cooldown;
        var var106: Float;
        var var27: Bool;
        var var112: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var128: Bool;
        var var150: Float;
        var var156: Float;
        var var162: Float;
        var var167: Float;
        var cd3: tool.Cooldown;
        var var183: Float;
        var var187: Bool;
        var var191: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var211: Bool;
        var r: Float;
        var dx2: Float;
        var var221: Float;
        var be2: HSpriteBE;
        super.fixedUpdate();
        if (this._level.map.id == "DookuArena") {
            this.dy -= 0.07 + Math.random() * 0.13;
        }
        if (this._level != null) {
            if (this._level == null) {
                var49 = null;
            } else {
                var49 = this._level.map;
            }
            if (var49 != null) {
                if (this._level == null) {
                    var52 = null;
                } else {
                    var52 = this._level.map;
                }
                cx2 = this.cx;
                var54 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var52.wid || var54 < 0 || var54 >= var52.hei || var52.collisions[cx2 + var54 * var52.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var15 = null;
                    } else {
                        var15 = this._level.map;
                    }
                    groundYr = var15.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var21 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var80 = null;
                            } else {
                                var80 = this._level.map;
                            }
                            var82 = this.cx;
                            var83 = this.cy;
                            var21 = var82 >= 0 && var82 < var80.wid && var83 >= 0 && var83 < var80.hei && var80.collisions[var82 + var83 * var80.wid] & 512 != 0;
                        } else {
                            var21 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var80 = null;
                        } else {
                            var80 = this._level.map;
                        }
                        var82 = this.cx;
                        var83 = this.cy;
                        var21 = var82 >= 0 && var82 < var80.wid && var83 >= 0 && var83 < var80.hei && var80.collisions[var82 + var83 * var80.wid] & 512 != 0;
                    } else {
                        var21 = false;
                    }
                }
            } else {
                var21 = false;
            }
        } else {
            var21 = false;
        }
        if (var21) {
            this.dx *= 0.7;
        } else {
            if (this.cd.fastCheck.exists(377487360)) {
                cd2 = this.cd;
                var106 = 0.1 * this.cd.baseFps;
                if (cd2.fastCheck.exists(-1684013056)) {
                    var27 = true;
                } else {
                    var112 = Math.ffloor(var106 * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(-1684013056);
                    if (get2 == null || var112 >= get2.frames || !false) {
                        if (var112 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var112;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(-1684013056, var112);
                                cd2.fastCheck.set(-1684013056, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var27 = false;
                }
                var128 = !var27;
            } else {
                var128 = false;
            }
            if (var128 && this.haveBlood) {
                this._level.fx.tailBloodBodyPart(this);
            }
        }
        if (!this.cd.fastCheck.exists(677380096)) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                var150 = (this.cx + this.xr) * 24.0;
                var156 = (this.cy + this.yr) * 24.0;
                var162 = (e.cx + e.xr) * 24.0;
                var167 = (e.cy + e.yr) * 24.0;
                if (Math.sqrt((var150 - var162) * (var150 - var162) + (var156 - var167) * (var156 - var167)) <= 16.0) {
                    cd3 = this.cd;
                    var183 = (0.4 + Math.random() * 1.1) * this.cd.baseFps;
                    if (cd3.fastCheck.exists(677380096)) {
                        var187 = true;
                    } else {
                        var191 = Math.ffloor(var183 * 1000.0) / 1000.0;
                        get3 = cd3.fastCheck.get(677380096);
                        if (get3 == null || var191 >= get3.frames || !false) {
                            if (var191 <= 0.0 && get3 != null) {
                                if (get3 != null) {
                                    cd3.cdList.remove(get3);
                                    get3.frames = 0.0;
                                    cd3.fastCheck.remove(get3.k);
                                }
                            } else {
                                if (get3 != null) {
                                    get3.frames = var191;
                                } else {
                                    cdInst2 = new tool.Cooldown.CdInst(677380096, var191);
                                    cd3.fastCheck.set(677380096, cdInst2);
                                    cd3.cdList.push(cdInst2);
                                }
                            }
                        }
                        var187 = false;
                    }
                    var211 = !var187;
                } else {
                    var211 = false;
                }
                if (var211) {
                    r = 0.2 + Math.random() * 0.45;
                    dx2 = this.dx;
                    var221 = (e.dx + e.bdx) * r;
                    this.dx = dx2 + var221;
                    this.dy -= (0.1 + Math.random() * 0.19999999999999998) * r;
                    be2 = this.be;
                    be2.rotation += this.dx * 2.0 * r;
                }
            }
        }
        if (!this.cd.fastCheck.exists(132120576)) {
            var var244: Float = (this.sprScaleX + this.sprScaleY) * 0.5;
            this.sprScaleX = this.sprScaleY = var244 * 0.993;
            if ((this.sprScaleX + this.sprScaleY) * 0.5 <= 0.2) {
                super.destroy();
            }
        }
    }

    public override function getCLID(): Int {
        return en.BodyPart.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out17: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var out18: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var out19: haxe.io.BytesBuffer;
        var out21: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos15: Int;
        var out22: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos16: Int;
        var out23: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var dr2: Float = this.dr;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), dr2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, dr2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var bounces2: Int = this.bounces;
        if (bounces2 >= 0 && bounces2 < 128) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out3.b);
            var pos2: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos2 + 1;
            b2[pos2] = bounces2;
        } else {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out4.b);
            var pos3: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos3 + 1;
            b3[pos3] = 128;
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                (@:privateAccess out5.__expand(0));
            }
            (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), bounces2);
            @:privateAccess out5.pos += 4;
        }
        var maxBounces2: Int = this.maxBounces;
        if (maxBounces2 >= 0 && maxBounces2 < 128) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out6.b);
            var pos4: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos4 + 1;
            b4[pos4] = maxBounces2;
        } else {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out7.b);
            var pos5: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos5 + 1;
            b5[pos5] = 128;
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                (@:privateAccess out8.__expand(0));
            }
            (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), maxBounces2);
            @:privateAccess out8.pos += 4;
        }
        var col2: Int = this.col;
        if (col2 >= 0 && col2 < 128) {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out9.b);
            var pos6: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos6 + 1;
            b6[pos6] = col2;
        } else {
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out10.b);
            var pos7: Int = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos7 + 1;
            b7[pos7] = 128;
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.size) < (@:privateAccess out11.pos) + 4) {
                (@:privateAccess out11.__expand(0));
            }
            (@:privateAccess out11.b).setI32((@:privateAccess out11.pos), col2);
            @:privateAccess out11.pos += 4;
        }
        var bloodCol2: Int = this.bloodCol;
        if (bloodCol2 >= 0 && bloodCol2 < 128) {
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                (@:privateAccess out12.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out12.b);
            var pos8: Int = (@:privateAccess out12.pos);
            @:privateAccess out12.pos = pos8 + 1;
            b8[pos8] = bloodCol2;
        } else {
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                (@:privateAccess out13.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out13.b);
            var pos9: Int = (@:privateAccess out13.pos);
            @:privateAccess out13.pos = pos9 + 1;
            b9[pos9] = 128;
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
                (@:privateAccess out14.__expand(0));
            }
            (@:privateAccess out14.b).setI32((@:privateAccess out14.pos), bloodCol2);
            @:privateAccess out14.pos += 4;
        }
        var var158: Int = (this.isFront ? 1 : 0);
        var out15: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
            (@:privateAccess out15.__expand(0));
        }
        var b10: hl.Bytes = (@:privateAccess out15.b);
        var pos10: Int = (@:privateAccess out15.pos);
        @:privateAccess out15.pos = pos10 + 1;
        b10[pos10] = var158;
        var customBodyPart2: String = this.customBodyPart;
        if (customBodyPart2 == null) {
            var out16: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                (@:privateAccess out16.__expand(0));
            }
            var b11: hl.Bytes = (@:privateAccess out16.b);
            var pos11: Int = (@:privateAccess out16.pos);
            @:privateAccess out16.pos = pos11 + 1;
            b11[pos11] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(customBodyPart2, null);
            var var178: Int = ofString2.length + 1;
            if (var178 >= 0 && var178 < 128) {
                out17 = __ctx.out;
                if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                    (@:privateAccess out17.__expand(0));
                }
                b12 = (@:privateAccess out17.b);
                pos12 = (@:privateAccess out17.pos);
                @:privateAccess out17.pos = pos12 + 1;
                b12[pos12] = var178;
            } else {
                out18 = __ctx.out;
                if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
                    (@:privateAccess out18.__expand(0));
                }
                b13 = (@:privateAccess out18.b);
                pos13 = (@:privateAccess out18.pos);
                @:privateAccess out18.pos = pos13 + 1;
                b13[pos13] = 128;
                out19 = __ctx.out;
                if ((@:privateAccess out19.size) < (@:privateAccess out19.pos) + 4) {
                    (@:privateAccess out19.__expand(0));
                }
                (@:privateAccess out19.b).setI32((@:privateAccess out19.pos), var178);
                @:privateAccess out19.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var customBloodBodyPart2: String = this.customBloodBodyPart;
        if (customBloodBodyPart2 == null) {
            var out20: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                (@:privateAccess out20.__expand(0));
            }
            var b14: hl.Bytes = (@:privateAccess out20.b);
            var pos14: Int = (@:privateAccess out20.pos);
            @:privateAccess out20.pos = pos14 + 1;
            b14[pos14] = 0;
        } else {
            var ofString3: haxe.io.Bytes = haxe.io.Bytes.ofString(customBloodBodyPart2, null);
            var var227: Int = ofString3.length + 1;
            if (var227 >= 0 && var227 < 128) {
                out21 = __ctx.out;
                if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                    (@:privateAccess out21.__expand(0));
                }
                b15 = (@:privateAccess out21.b);
                pos15 = (@:privateAccess out21.pos);
                @:privateAccess out21.pos = pos15 + 1;
                b15[pos15] = var227;
            } else {
                out22 = __ctx.out;
                if ((@:privateAccess out22.pos) == (@:privateAccess out22.size)) {
                    (@:privateAccess out22.__expand(0));
                }
                b16 = (@:privateAccess out22.b);
                pos16 = (@:privateAccess out22.pos);
                @:privateAccess out22.pos = pos16 + 1;
                b16[pos16] = 128;
                out23 = __ctx.out;
                if ((@:privateAccess out23.size) < (@:privateAccess out23.pos) + 4) {
                    (@:privateAccess out23.__expand(0));
                }
                (@:privateAccess out23.b).setI32((@:privateAccess out23.pos), var227);
                @:privateAccess out23.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
        }
        var var263: Int = (this.haveBlood ? 1 : 0);
        var out24: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
            (@:privateAccess out24.__expand(0));
        }
        var b17: hl.Bytes = (@:privateAccess out24.b);
        var pos17: Int = (@:privateAccess out24.pos);
        @:privateAccess out24.pos = pos17 + 1;
        b17[pos17] = var263;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("dr");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("bounces");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("maxBounces");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("col");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("bloodCol");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("isFront");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("customBodyPart");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("customBloodBodyPart");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("haveBlood");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.BodyPart.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.bounces = 0;
        this.haveBlood = true;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var14: String;
        var var16: String;
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.dr = float;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var23: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var25: Int = input2.get(inPos2);
        if (var25 == 128) {
            var25 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.bounces = var25;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var34: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var36: Int = input3.get(inPos3);
        if (var36 == 128) {
            var36 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.maxBounces = var36;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var45: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var47: Int = input4.get(inPos4);
        if (var47 == 128) {
            var47 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.col = var47;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var56: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var58: Int = input5.get(inPos5);
        if (var58 == 128) {
            var58 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.bloodCol = var58;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        __ctx.inPos = inPos6 + 1;
        this.isFront = input6.get(inPos6) != 0;
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        var var73: Int = inPos7;
        __ctx.inPos = inPos7 + 1;
        var var75: Int = input7.get(inPos7);
        if (var75 == 128) {
            var75 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var75 == 0) {
            var14 = null;
        } else {
            var14 = __ctx.input.getString(__ctx.inPos, var75 - 1, null);
            __ctx.inPos += var75 - 1;
        }
        this.customBodyPart = var14;
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos;
        var var90: Int = inPos8;
        __ctx.inPos = inPos8 + 1;
        var var92: Int = input8.get(inPos8);
        if (var92 == 128) {
            var92 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var92 == 0) {
            var16 = null;
        } else {
            var16 = __ctx.input.getString(__ctx.inPos, var92 - 1, null);
            __ctx.inPos += var92 - 1;
        }
        this.customBloodBodyPart = var16;
        var input9: haxe.io.Bytes = __ctx.input;
        var inPos9: Int = __ctx.inPos;
        __ctx.inPos = inPos9 + 1;
        this.haveBlood = input9.get(inPos9) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.BodyPart.__eclids;
    }
}
