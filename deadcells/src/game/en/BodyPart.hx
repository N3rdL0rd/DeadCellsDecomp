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
    public static function fromEntity(from: Entity, colors: Array<Int>, scale: Float, movePower: Null<Float> = 1.0, front: Null<Bool> = false, num: Null<Int> = -1, haveBlood: Null<Bool> = true, customBodyPart: String, customBloodBodyPart: String): Array<en.BodyPart> {
        var dir: Int = (from.lastAtkData == null ? -from.dir : from.lastAtkData.dirSourceToTarget());
        var rnd = Lib.rnd;
        var n: Null<Int>;
        if (cast(num, Int) > 0) {
            n = num;
        } else {
            var var45: Float = from.hei / 24.0;
            var var48: Float = 4.0 * (var45 < 1.0 ? 1.0 : var45);
            if (var48 > 0.0) {
                var var51: Int = Std.int(var48 + 0.5);
                var up: Int = (var51 < var48 ? var51 + 1 : var51);
                n = up;
            } else {
                if (var48 < 0.0) {
                    var var57: Int = Std.int(var48 - 0.5);
                    var down: Int = (var57 < var48 ? var57 + 1 : var57);
                    n = down;
                } else {
                    n = 0;
                }
            }
        }
        var cidx: Int = 0;
        var bodyPartArray: Array<en.BodyPart> = ([] : Array<en.BodyPart>);
        var i: Int = 0;
        var max: Null<Int> = n;
        while (i < cast(max, Int)) {
            i++;
            for (j in 0...2) {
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
                var var146: Float = e.sprScaleX + e.sprScaleY;
                e.sprScaleX = e.sprScaleY = var146 * 0.5 * scale;
                var var157: Float = cast(movePower, Float) * dir * rnd(-0.07, 0.15);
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

    public static var cadaverExp: String = "cadaverExp";

    @:s public var dr: Float;
    @:s public var bounces: Int = 0;
    @:s public var maxBounces: Int;
    @:s public var col: Int;
    @:s public var bloodCol: Int;
    @:s public var isFront: Bool;
    @:s public var customBodyPart: String;
    @:s public var customBloodBodyPart: String;
    @:s public var haveBlood: Bool = true;
    public var be: HSpriteBE;
    public var blood: HSpriteBE;

    public function new(lvl: pr.Level, xf: Float, yf: Float, affixes, col: Int, bloodCol: Null<Int> = 7278867, front: Null<Bool> = false, haveBlood: Null<Bool> = true, customBodyPart: String, customBloodBodyPart: String) {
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
        this.receivedAffixes = affixes;
        this.hasEntityTouchChecks = false;
        this.detectsWater = false;
        super.setPosPixel(xf, yf);
        this.baseWeight = 0.0;
        this.dr = 0.0;
        this.sprScaleX = this.sprScaleY = 0.7 + Math.random() * 0.6000000000000001;
        this.frict = 0.96;
        var var57: Int = (Std.random(2) * 2 - 1 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var57) {
            this.onDirChange(var57);
        }
        @:bypassAccessor this.dir = var57;
        this.radius = 3.5999999999999996;
        this.hei = this.radius * 2.0;
        this.maxBounces = 1 + Std.random(2);
        var aliveDuration: Float = 10.0 + Math.random() * 5.0;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(132120576, aliveDuration * this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        var checkedCooldown = this.cd;
        cd3._setF(677380096, (0.5 + Math.random() * 0.5) * checkedCooldown.baseFps, false);
        var cd4: tool.Cooldown = this.cd;
        var checkedCooldown2 = this.cd;
        cd4._setF(377487360, (0.2 + Math.random() * 0.8) * checkedCooldown2.baseFps, false);
        if (super.hasReceivedAffix("DeathExplosion")) {
            var cd5: tool.Cooldown = this.cd;
            var checkedCooldown3 = this.cd;
            cd5._setF(679477248, (1.0 + Math.random() * 1.5) * checkedCooldown3.baseFps, false);
        }
    }

    @:generated public static var __eclids: Array<Int> = [9747, 38538];

    public override function initGfx(): Void {
        super.initGfx();
        super.set_easeSpritePos(true);
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var var5: HSpriteBatch = (this.isFront ? this._level.sbBodyPartFront : this._level.sbBodyPart);
        var var60: String = (this.customBodyPart != null ? this.customBodyPart : "bodyPart");
        var rndFn_var60: Int -> Int = null;
        var frame_var60: Int = 0;
        if (var60 == null || frame_var60 < 0 || !assetsGameElements.groups.exists(var60) || (assetsGameElements.groups.get(var60) : LibGroup).frames.length <= frame_var60) {
            throw "Unknown group " + var60;
        }
        var var64: LibGroup = (var60 == null ? assetsGameElements.currentGroup : assetsGameElements.groups.get(var60));
        var var21: Null<Int> = (rndFn_var60 == null ? Std.random : rndFn_var60)(var64.frames.length);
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
        var rtChannelWeight27: Float = 1.0;
        var var35: Float = (((16777215 : UInt) >>> 16) : UInt);
        be2.r = libs.MLib.round(var35 + (((col2 >>> 16) : UInt) - var35) * rtChannelWeight27) / 255.0;
        var var104: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        be2.g = libs.MLib.round(var104 + (((col2 >>> 8 & 255) : UInt) - var104) * rtChannelWeight27) / 255.0;
        var var123: Float = (((16777215 : UInt) & 255) : UInt);
        be2.b = libs.MLib.round(var123 + (((col2 & 255) : UInt) - var123) * rtChannelWeight27) / 255.0;
        var var139: Float = Math.random() * 6.28;
        this.be.rotation = var139;
        if (this.haveBlood) {
            var assetsGameElements2: SpriteLib = Assets.gameElements;
            var var24: HSpriteBatch = (this.isFront ? this._level.sbBodyPartFront : this._level.sbBodyPart);
            var var147: String = (this.customBloodBodyPart != null ? this.customBloodBodyPart : "bodyPartBlood");
            var rndFn_var147: Int -> Int = null;
        var frame_var147: Int = 0;
        if (var147 == null || frame_var147 < 0 || !assetsGameElements2.groups.exists(var147) || (assetsGameElements2.groups.get(var147) : LibGroup).frames.length <= frame_var147) {
                throw "Unknown group " + var147;
            }
            var var158: LibGroup = (var147 == null ? assetsGameElements2.currentGroup : assetsGameElements2.groups.get(var147));
            var var164: Null<Int> = (rndFn_var147 == null ? Std.random : rndFn_var147)(var158.frames.length);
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
            var var191: Float = ((bloodCol2 >>> 16) : UInt);
            var var198: Float = var191 + ((((0 : UInt) >>> 16) : UInt) - var191) * var190;
            var var203: Float = ((bloodCol2 >>> 8 & 255) : UInt);
            var var212: Float = var203 + ((((0 : UInt) >>> 8 & 255) : UInt) - var203) * var190;
            var var215: Float = ((bloodCol2 & 255) : UInt);
            var var222: Float = var215 + ((((0 : UInt) & 255) : UInt) - var215) * var190;
            var var244: Int = Std.int((var198 > 0.0 ? var198 + 0.5 : (var198 < 0.0 ? var198 - 0.5 : 0.0))) << 16 | Std.int((var212 > 0.0 ? var212 + 0.5 : (var212 < 0.0 ? var212 - 0.5 : 0.0))) << 8 | Std.int((var222 > 0.0 ? var222 + 0.5 : (var222 < 0.0 ? var222 - 0.5 : 0.0)));
            var rtChannelWeight71: Float = 1.0;
            var var249: Float = (((16777215 : UInt) >>> 16) : UInt);
            blood2.r = libs.MLib.round(var249 + (((var244 >>> 16) : UInt) - var249) * rtChannelWeight71) / 255.0;
            var var267: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            blood2.g = libs.MLib.round(var267 + (((var244 >>> 8 & 255) : UInt) - var267) * rtChannelWeight71) / 255.0;
            var var286: Float = (((16777215 : UInt) & 255) : UInt);
            blood2.b = libs.MLib.round(var286 + (((var244 & 255) : UInt) - var286) * rtChannelWeight71) / 255.0;
            var blood4: HSpriteBE = this.blood;
            blood4.a = 0.5 + Math.random() * 0.30000000000000004;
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
        var pickFlag0: Bool = false;
        var pickLimit: Null<Int> = null;
        super.onCooldownEnd(k, idx);
        if (k == en.BodyPart.cadaverExp) {
            var inf: Rows.AffixRow = Data.affix.byId.get("DeathExplosion");
            this._level.fx.cadaverExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(inf.props.radius, Float) * 24.0, 5846119);
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEventAt((cast loader.loadCache("sfx/env/death_impact1.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.25, null, null);
            for (e in this._level.teamMob.members) {
                var var41: Bool;
                if (e.life > 0 && !e.destroyed && e.canBeHitBy(this)) {
                    var var141: Float;
                    if (e == null) {
                        var141 = 99999.0;
                    } else {
                        var var143: Float;
                        if (e == null) {
                            var143 = 99999.0;
                        } else {
                            var var147: Float;
                            var k: Float = 0.020833333333333332;
                            var147 = this.cx + this.xr;
                            var eCx2: Float;
                            eCx2 = e.cx;
                            var var151: Float;
                            var151 = var147 - (eCx2 + e.xr);
                            var var155: Float;
                            var155 = this.cy + this.yr;
                            var var157: Float;
                            var157 = var155 - k * this.hei;
                            var eCy2: Float;
                            eCy2 = e.cy;
                            var var161: Float;
                            var161 = eCy2 + e.yr;
                            var var163: Float;
                            var163 = var161 - k * e.hei;
                            var143 = var151 * var151 + (var157 - var163) * (var157 - var163);
                        }
                        var141 = Math.sqrt(var143);
                    }
                    var41 = var141 <= cast(inf.props.radius, Float);
                } else {
                    var41 = false;
                }
                var var201: Bool;
                if (var41) {
                    var var47: Bool;
                    if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                        var47 = false;
                    } else {
                        var var46: LevelMap = (this._level == null ? null : this._level.map);
                        var eCx3: Int;
                        eCx3 = e.cx;
                        var eCy3: Int;
                        eCy3 = e.cy;
                        if (eCx3 >= 0 && eCx3 < var46.wid && eCy3 >= 0 && eCy3 < var46.hei) {
                            var wid2: Int;
                            var47 = var46.collisions[eCx3 + eCy3 * var46.wid] & 1 != 0;
                        } else {
                            var47 = true;
                        }
                    }
                    if (var47) {
                        var var191: Int;
                        var191 = (e.cx : Int) - 1;
                        var201 = super.sightCheckCase(var191, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                    } else {
                        var var210: Int;
                        var210 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                        var var216: Float;
                        var216 = (this.cy + this.yr) * 24.0;
                        var var223: Int;
                        var223 = Std.int((var216 - this.hei * 0.5) / 24.0);
                        var eCx6: Float;
                        eCx6 = e.cx;
                        var var232: Int;
                        var232 = Std.int((eCx6 + e.xr) * 24.0 / 24.0);
                        var eCy6: Float;
                        eCy6 = e.cy;
                        var var238: Float;
                        var238 = (eCy6 + e.yr) * 24.0;
                        var var245: Int;
                        var245 = Std.int((var238 - e.hei * 0.5) / 24.0);
                        if (pickLimit != null) {
                            var var246: Int;
                            var246 = var210;
                            var var57: Int;
                            var57 = var223;
                            var var58: Int;
                            var58 = var232;
                            var var59: Int;
                            var59 = var245;
                            var var248: LevelMap = (this._level == null ? null : this._level.map);
                            var var50: LevelMap;
                            var var65: Bool;
                            var65 = (var210 >= 0 && var210 < var248.wid && var223 >= 0 && var223 < var248.hei) && (!(var248.hasColl(var210, var223) && var248.collisions[var210 + var223 * var248.wid] & 4 == 0)) || (pickFlag0 && ({ var owMap: LevelMap = (this._level == null ? null : this._level.map); var210 >= 0 && var210 < owMap.wid && var223 >= 0 && var223 < owMap.hei && (owMap.collisions[var210 + var223 * owMap.wid] & 8 != 0 && (!(owMap.hasColl(var210, var223 + 1)) || ({ var probeY: Int = var223 - 1; var210 >= 0 && var210 < owMap.wid && probeY >= 0 && probeY < owMap.hei && owMap.collisions[var210 + probeY * owMap.wid] & 512 != 0; }))); }));
                            var var67: Bool;
                            if (!var65) {
                                var var334: LevelMap = (this._level == null ? null : this._level.map);
                                var var336: Int;
                                var336 = cast(pickLimit, Int);
                                var wid6: Int;
                                var var339: Int;
                                var339 = var210 + var223 * var334.wid;
                                if (var339 >= var334.fastSpots.length) {
                                    var67 = false;
                                } else {
                                    var fastSpots2: Array<SpotFlags>;
                                    var var68: SpotFlags;
                                    var68 = var334.fastSpots[var339];
                                    if (var68 != null && (var336 > 31 ? var68.high : var68.low) & 1 << var336 != 0) { var67 = true; } else { var67 = false; }
                                }
                            } else {
                                var67 = true;
                            }
                            var var462: Bool;
                            if (var67) {
                                var var352: LevelMap = (this._level == null ? null : this._level.map);
                                var var63: LevelMap;
                                var var69: Bool;
                                var69 = (var232 >= 0 && var232 < var352.wid && var245 >= 0 && var245 < var352.hei) && (!(var352.hasColl(var232, var245) && var352.collisions[var232 + var245 * var352.wid] & 4 == 0)) || (pickFlag0 && ({ var owMap: LevelMap = (this._level == null ? null : this._level.map); var232 >= 0 && var232 < owMap.wid && var245 >= 0 && var245 < owMap.hei && (owMap.collisions[var232 + var245 * owMap.wid] & 8 != 0 && (!(owMap.hasColl(var232, var245 + 1)) || ({ var probeY: Int = var245 - 1; var232 >= 0 && var232 < owMap.wid && probeY >= 0 && probeY < owMap.hei && owMap.collisions[var232 + probeY * owMap.wid] & 512 != 0; }))); }));
                                var var70: Bool;
                                if (!var69) {
                                    var var443: LevelMap = (this._level == null ? null : this._level.map);
                                    var var445: Int;
                                    var445 = cast(pickLimit, Int);
                                    var wid9: Int;
                                    var var448: Int;
                                    var448 = var232 + var245 * var443.wid;
                                    if (var448 >= var443.fastSpots.length) {
                                        var70 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        var var453: SpotFlags;
                                        var453 = var443.fastSpots[var448];
                                        if (var453 != null && (var445 > 31 ? var453.high : var453.low) & 1 << var445 != 0) { var70 = true; } else { var70 = false; }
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
                                var var465: Int;
                                var465 = var245 - var223;
                                var var466: Int;
                                var466 = var232 - var210;
                                var var468: Int;
                                var468 = (var465 < 0 ? -var465 : var465);
                                var var470: Int;
                                var470 = (var466 < 0 ? -var466 : var466);
                                var var471: Bool;
                                var471 = var468 > var470;
                                if (var471) {
                                    var246 = var223;
                                    var57 = var210;
                                    var58 = var245;
                                    var59 = var232;
                                }
                                if (var58 < var246) {
                                    var var472: Int;
                                    var472 = var246;
                                    var246 = var58;
                                    var58 = var472;
                                    var var473: Int;
                                    var473 = var57;
                                    var57 = var59;
                                    var59 = var473;
                                }
                                var var474: Int;
                                var474 = var58 - var246;
                                var var475: Int;
                                var475 = var59 - var57;
                                var var477: Int;
                                var var477T: Int = (var475 < 0 ? -var475 : var475);
                                var477 = Math.floor(var477T);
                                var var481: Int;
                                var481 = Math.floor(var474 / 2.0);
                                var var74: Int;
                                var74 = var57;
                                var var75: Int;
                                var75 = (var57 < var59 ? 1 : -1);
                                var var482: Bool;
                                var482 = true;
                                if (var471) {
                                    for (var483 in var246...var58 + 1) {
                                        var var485: LevelMap = (this._level == null ? null : this._level.map);
                                        var var518: LevelMap;
                                        var var83: Bool;
                                        var83 = (var74 >= 0 && var74 < var485.wid && var483 >= 0 && var483 < var485.hei) && (!(var485.hasColl(var74, var483) && var485.collisions[var74 + var483 * var485.wid] & 4 == 0)) || (pickFlag0 && ({ var owMap: LevelMap = (this._level == null ? null : this._level.map); var74 >= 0 && var74 < owMap.wid && var483 >= 0 && var483 < owMap.hei && (owMap.collisions[var74 + var483 * owMap.wid] & 8 != 0 && (!(owMap.hasColl(var74, var483 + 1)) || ({ var probeY: Int = var483 - 1; var74 >= 0 && var74 < owMap.wid && probeY >= 0 && probeY < owMap.hei && owMap.collisions[var74 + probeY * owMap.wid] & 512 != 0; }))); }));
                                        var var85: Bool;
                                        if (!var83) {
                                            var var572: LevelMap = (this._level == null ? null : this._level.map);
                                            var var574: Int;
                                            var574 = cast(pickLimit, Int);
                                            var wid11: Int;
                                            var var577: Int;
                                            var577 = var74 + var483 * var572.wid;
                                            if (var577 >= var572.fastSpots.length) {
                                                var85 = false;
                                            } else {
                                                var fastSpots4: Array<SpotFlags>;
                                                var var582: SpotFlags;
                                                var582 = var572.fastSpots[var577];
                                                if (var582 != null && (var574 > 31 ? var582.high : var582.low) & 1 << var574 != 0) { var85 = true; } else { var85 = false; }
                                            }
                                        } else {
                                            var85 = true;
                                        }
                                        if (!var85) {
                                            var482 = false;
                                            break;
                                        }
                                        var var592: Int;
                                        var592 = var481 - var477;
                                        var481 = var592;
                                        if (var592 < 0) {
                                            var74 += var75;
                                            var481 += var474;
                                        }
                                    }
                                } else {
                                    for (var599 in var246...var58 + 1) {
                                        var var601: LevelMap = (this._level == null ? null : this._level.map);
                                        var var637: LevelMap;
                                        var var692: Bool;
                                        var692 = (var599 >= 0 && var599 < var601.wid && var74 >= 0 && var74 < var601.hei) && (!(var601.hasColl(var599, var74) && var601.collisions[var599 + var74 * var601.wid] & 4 == 0)) || (pickFlag0 && ({ var owMap: LevelMap = (this._level == null ? null : this._level.map); var599 >= 0 && var599 < owMap.wid && var74 >= 0 && var74 < owMap.hei && (owMap.collisions[var599 + var74 * owMap.wid] & 8 != 0 && (!(owMap.hasColl(var599, var74 + 1)) || ({ var probeY: Int = var74 - 1; var599 >= 0 && var599 < owMap.wid && probeY >= 0 && probeY < owMap.hei && owMap.collisions[var599 + probeY * owMap.wid] & 512 != 0; }))); }));
                                        var var702: Bool;
                                        if (!var692) {
                                            var var694: LevelMap = (this._level == null ? null : this._level.map);
                                            var var696: Int;
                                            var696 = cast(pickLimit, Int);
                                            var wid14: Int;
                                            var var699: Int;
                                            var699 = var599 + var74 * var694.wid;
                                            if (var699 >= var694.fastSpots.length) {
                                                var702 = false;
                                            } else {
                                                var fastSpots5: Array<SpotFlags>;
                                                var var705: SpotFlags;
                                                var705 = var694.fastSpots[var699];
                                                if (var705 != null && (var696 > 31 ? var705.high : var705.low) & 1 << var696 != 0) { var702 = true; } else { var702 = false; }
                                            }
                                        } else {
                                            var702 = true;
                                        }
                                        if (!var702) {
                                            var482 = false;
                                            break;
                                        }
                                        var var715: Int;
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
                            var var719: Int;
                            var719 = var210;
                            var var720: Int;
                            var720 = var223;
                            var var721: Int;
                            var721 = var232;
                            var var722: Int;
                            var722 = var245;
                            var var86: ((Int, Int) -> Bool) = (pickFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (!(var86(var210, var223) && var86(var232, var245))) {
                                var201 = false;
                            } else {
                                var var726: Int;
                                var726 = var245 - var223;
                                var var727: Int;
                                var727 = var232 - var210;
                                var var729: Int;
                                var729 = (var726 < 0 ? -var726 : var726);
                                var var731: Int;
                                var731 = (var727 < 0 ? -var727 : var727);
                                var var732: Bool;
                                var732 = var729 > var731;
                                if (var732) {
                                    var719 = var223;
                                    var720 = var210;
                                    var721 = var245;
                                    var722 = var232;
                                }
                                if (var721 < var719) {
                                    var var733: Int;
                                    var733 = var719;
                                    var719 = var721;
                                    var721 = var733;
                                    var var734: Int;
                                    var734 = var720;
                                    var720 = var722;
                                    var722 = var734;
                                }
                                var var735: Int;
                                var735 = var721 - var719;
                                var var736: Int;
                                var736 = var722 - var720;
                                var var740: Int;
                                var var740T: Int = (var736 < 0 ? -var736 : var736);
                                var740 = Math.floor(var740T);
                                var var744: Int;
                                var744 = Math.floor(var735 / 2.0);
                                var var745: Int;
                                var745 = var720;
                                var var746: Int;
                                var746 = (var720 < var722 ? 1 : -1);
                                var var747: Bool;
                                var747 = true;
                                if (var732) {
                                    for (var751 in var719...var721 + 1) {
                                        if (!var86(var745, var751)) {
                                            var747 = false;
                                            break;
                                        }
                                        var var754: Int;
                                        var754 = var744 - var740;
                                        var744 = var754;
                                        if (var754 < 0) {
                                            var745 += var746;
                                            var744 += var735;
                                        }
                                    }
                                } else {
                                    for (var761 in var719...var721 + 1) {
                                        if (!var86(var761, var745)) {
                                            var747 = false;
                                            break;
                                        }
                                        var var764: Int;
                                        var764 = var744 - var740;
                                        var744 = var764;
                                        if (var764 < 0) {
                                            var745 += var746;
                                            var744 += var735;
                                        }
                                    }
                                }
                                var201 = var747;
                            }
                        }
                    }
                } else {
                    var201 = false;
                }
                if (var201) {
                    var propsPower: Dynamic;
                    propsPower = inf.props.power;
                    var dmg: Float;
                    var rng: libs.Rand = null;
        var avg: Bool = false;
        if (propsPower == null) {
            dmg = 0.0;
        } else {
            switch (Type.typeof(propsPower)) {
                case TInt, TFloat:
                    dmg = cast(propsPower, Float);
                case TBool:
                    dmg = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var values: Array<Float> = propsPower;
                    if (values.length == 1) {
                        if (avg || Cdb.NO_RANDOM) {
                            dmg = values[0];
                        } else {
                            var base: Float = values[0];
                            var rolled: Float = base * ((rng == null ? 0.9 + Math.random() * 0.20000000000000007 : 0.9 + rng.rand() * 0.20000000000000007) : Float);
                            dmg = ((Type.typeof(values[0]) == Type.ValueType.TInt ? Std.int((rolled > 0.0 ? rolled + 0.5 : (rolled < 0.0 ? rolled - 0.5 : 0.0))) : rolled) : Float);
                        }
                    } else {
                        if (avg) {
                            dmg = (values[0] + values[1]) * 0.5;
                        } else {
                            if (rng == null) {
                                var low: Float = values[0];
                                var high: Float = values[1];
                                dmg = low + Math.random() * (high - low);
                            } else {
                                var low: Float = values[0];
                                dmg = low + rng.rand() * (values[1] - low);
                            }
                        }
                    }
                case TClass(String):
                    dmg = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                default:
                    dmg = 0.0;
            }
        }
                    var var903: Int;
                    var903 = this.brutalityTier + this.survivalTier;
                    var atk: tool.atk.AttackData;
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
        if (!this.cd._hasSetF(-1686110208, 99999.0 * this.cd.baseFps, false)) {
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
        var var24: Bool;
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            var var73: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            var var76: Int = this.cy + 1;
            if (!(var73.hasColl(cx2, var76) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var var103: LevelMap = (this._level == null ? null : this._level.map);
                    var var105: Int = this.cx;
                    var var106: Int = this.cy;
                    var24 = var105 >= 0 && var105 < var103.wid && var106 >= 0 && var106 < var103.hei && var103.collisions[var105 + var106 * var103.wid] & 512 != 0;
                } else {
                    var24 = false;
                }
            } else {
                var24 = true;
            }
        } else {
            var24 = false;
        }
        if (var24) {
            var rotationOwner = this;
            var dr2: Float = rotationOwner.dr;
            var initialAngle: Float = 0.0;
            var beRotation: Float = this.be.rotation;
            var var29: Float = initialAngle;
            while (var29 < -3.141592653589793) {
                var29 += 6.283185307179586;
            }
            while (var29 > 3.141592653589793) {
                var29 -= 6.283185307179586;
            }
            initialAngle = var29;
            var var129: Float = beRotation;
            while (var129 < -3.141592653589793) {
                var129 += 6.283185307179586;
            }
            while (var129 > 3.141592653589793) {
                var129 -= 6.283185307179586;
            }
            var var135: Float = initialAngle - var129;
            while (var135 < -3.141592653589793) {
                var135 += 6.283185307179586;
            }
            while (var135 > 3.141592653589793) {
                var135 -= 6.283185307179586;
            }
            rotationOwner.dr = dr2 + var135 * 0.08 * super.get_tmod();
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
        super.fixedUpdate();
        if (this._level.map.id == "DookuArena") {
            this.dy -= 0.07 + Math.random() * 0.13;
        }
        var var21: Bool;
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            var groundMap: LevelMap = (this._level == null ? null : this._level.map);
            var groundX: Int = this.cx;
            var groundY: Int = this.cy + 1;
            if (!(groundMap.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                    var slopeX: Int = this.cx;
                    var slopeY: Int = this.cy;
                    var21 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                } else {
                    var21 = false;
                }
            } else {
                var21 = true;
            }
        } else {
            var21 = false;
        }
        if (var21) {
            this.dx *= 0.7;
        } else {
            if (this.cd.fastCheck.exists(377487360) && !this.cd._hasSetF(-1684013056, 0.1 * this.cd.baseFps, false) && this.haveBlood) {
                this._level.fx.tailBloodBodyPart(this);
            }
        }
        if (!this.cd.fastCheck.exists(677380096)) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                var var150: Float;
                var150 = (this.cx + this.xr) * 24.0;
                var var156: Float;
                var156 = (this.cy + this.yr) * 24.0;
                var var162: Float;
                var162 = (e.cx + e.xr) * 24.0;
                var var167: Float;
                var167 = (e.cy + e.yr) * 24.0;
                var canBounce: Bool;
                if (Math.sqrt((var150 - var162) * (var150 - var162) + (var156 - var167) * (var156 - var167)) <= 16.0) {
                    var knockCooldown = this.cd;
                    var activeCooldown = this.cd;
                    canBounce = !knockCooldown._hasSetF(677380096, (0.4 + Math.random() * 1.1) * activeCooldown.baseFps, false);
                } else {
                    canBounce = false;
                }
                if (canBounce) {
                    var r: Float;
                    r = 0.2 + Math.random() * 0.45;
                    this.dx += (e.dx + e.bdx) * r;
                    this.dy -= (0.1 + Math.random() * 0.19999999999999998) * r;
                    var be2: HSpriteBE;
                    be2 = this.be;
                    be2.rotation += this.dx * 2.0 * r;
                }
            }
        }
        if (!this.cd.fastCheck.exists(132120576)) {
            var part = this;
            var scale = (part.sprScaleX + part.sprScaleY) * 0.5;
            scale *= 0.993;
            part.sprScaleX = part.sprScaleY = scale;
            if ((this.sprScaleX + this.sprScaleY) * 0.5 <= 0.2) {
                super.destroy();
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.BodyPart.__eclids;
    }
}
