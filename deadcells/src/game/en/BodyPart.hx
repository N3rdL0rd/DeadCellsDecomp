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
            var value: Float = from.hei / 24.0;
            var value2: Float = 4.0 * (value < 1.0 ? 1.0 : value);
            if (value2 > 0.0) {
                var n2: Int = Std.int(value2 + 0.5);
                var up: Int = (n2 < value2 ? n2 + 1 : n2);
                n = up;
            } else {
                if (value2 < 0.0) {
                    var n3: Int = Std.int(value2 - 0.5);
                    var down: Int = (n3 < value2 ? n3 + 1 : n3);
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
                    var level2: pr.Level = from._level;
                    var value3: Float = (from.cx + from.xr) * 24.0 + rnd(0.0, 72.0, false) * from.dir;
                    var value4: Float = (from.cy + from.yr) * 24.0 - 5.0 - rnd(0.0, 12.0);
                    var front2: Null<Bool> = front;
                    var haveBlood2: Null<Bool> = haveBlood;
                    if (haveBlood == null) {
                        haveBlood2 = true;
                    }
                    if (front == null) {
                        front2 = false;
                    }
                    e = new en.BodyPart(level2, value3, value4, from.receivedAffixes, colors[cidx], 7278867, front2, haveBlood2, customBodyPart, customBloodBodyPart);
                    e.init();
                } else {
                    var level3: pr.Level = from._level;
                    var value5: Float = (from.cx + from.xr) * 24.0 + rnd(0.0, 6.0, true);
                    var value6: Float = (from.cy + from.yr) * 24.0 - 5.0 - rnd(0.0, from.hei);
                    var front3: Null<Bool> = front;
                    var haveBlood3: Null<Bool> = haveBlood;
                    if (haveBlood == null) {
                        haveBlood3 = true;
                    }
                    if (front == null) {
                        front3 = false;
                    }
                    e = new en.BodyPart(level3, value5, value6, from.receivedAffixes, colors[cidx], 7278867, front3, haveBlood3, customBodyPart, customBloodBodyPart);
                    e.init();
                }
                var n4: Int = Std.int((from.brutalityTier + from.survivalTier + from.tacticTier) / 3.0);
                e.setBrutalityTier(n4);
                e.setSurvivalTier(n4);
                e.setTacticTier(n4);
                var value7: Float = e.sprScaleX + e.sprScaleY;
                e.sprScaleX = e.sprScaleY = value7 * 0.5 * scale;
                var value8: Float = cast(movePower, Float) * dir * rnd(-0.07, 0.15);
                e.dx = value8 * ((e.__uid : Int) % 3 == 0 ? 2 : 1);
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
        var dir: Int = (Std.random(2) * 2 - 1 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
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
        var sbBodyPartFront: HSpriteBatch = (this.isFront ? this._level.sbBodyPartFront : this._level.sbBodyPart);
        var customBodyPart: String = (this.customBodyPart != null ? this.customBodyPart : "bodyPart");
        var rndFn_var60: Int -> Int = null;
        var frame_var60: Int = 0;
        if (customBodyPart == null || frame_var60 < 0 || !assetsGameElements.groups.exists(customBodyPart) || (assetsGameElements.groups.get(customBodyPart) : LibGroup).frames.length <= frame_var60) {
            throw "Unknown group " + customBodyPart;
        }
        var currentGroup: LibGroup = (customBodyPart == null ? assetsGameElements.currentGroup : assetsGameElements.groups.get(customBodyPart));
        var n: Null<Int> = (rndFn_var60 == null ? Std.random : rndFn_var60)(currentGroup.frames.length);
        if (n == null) {
            n = 0;
        }
        if (sbBodyPartFront.tile.isDisposed() && assetsGameElements.pages.length == 1) {
            sbBodyPartFront.tile.setTexture(assetsGameElements.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(sbBodyPartFront, assetsGameElements, customBodyPart, n);
        var pivot2: SpritePivot = hSpriteBE.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        hSpriteBE.updateTile();
        this.be = hSpriteBE;
        var be2: HSpriteBE = this.be;
        var col: Int = this.col;
        var rtChannelWeight27: Float = 1.0;
        var value: Float = (((16777215 : UInt) >>> 16) : UInt);
        be2.r = libs.MLib.round(value + (((col >>> 16) : UInt) - value) * rtChannelWeight27) / 255.0;
        var value2: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        be2.g = libs.MLib.round(value2 + (((col >>> 8 & 255) : UInt) - value2) * rtChannelWeight27) / 255.0;
        var value3: Float = (((16777215 : UInt) & 255) : UInt);
        be2.b = libs.MLib.round(value3 + (((col & 255) : UInt) - value3) * rtChannelWeight27) / 255.0;
        var rotation: Float = Math.random() * 6.28;
        this.be.rotation = rotation;
        if (this.haveBlood) {
            var assetsGameElements2: SpriteLib = Assets.gameElements;
            var sbBodyPartFront2: HSpriteBatch = (this.isFront ? this._level.sbBodyPartFront : this._level.sbBodyPart);
            var customBloodBodyPart: String = (this.customBloodBodyPart != null ? this.customBloodBodyPart : "bodyPartBlood");
            var rndFn_var147: Int -> Int = null;
        var frame_var147: Int = 0;
        if (customBloodBodyPart == null || frame_var147 < 0 || !assetsGameElements2.groups.exists(customBloodBodyPart) || (assetsGameElements2.groups.get(customBloodBodyPart) : LibGroup).frames.length <= frame_var147) {
                throw "Unknown group " + customBloodBodyPart;
            }
            var currentGroup2: LibGroup = (customBloodBodyPart == null ? assetsGameElements2.currentGroup : assetsGameElements2.groups.get(customBloodBodyPart));
            var n2: Null<Int> = (rndFn_var147 == null ? Std.random : rndFn_var147)(currentGroup2.frames.length);
            if (n2 == null) {
                n2 = 0;
            }
            if (sbBodyPartFront2.tile.isDisposed() && assetsGameElements2.pages.length == 1) {
                sbBodyPartFront2.tile.setTexture(assetsGameElements2.pages[0].innerTex);
            }
            var hSpriteBE2: HSpriteBE = new HSpriteBE(sbBodyPartFront2, assetsGameElements2, customBloodBodyPart, n2);
            var pivot3: SpritePivot = hSpriteBE2.pivot;
            pivot3.centerFactorX = 0.0;
            pivot3.centerFactorY = 0.0;
            pivot3.usingFactor = true;
            pivot3.isUndefined = false;
            hSpriteBE2.updateTile();
            this.blood = hSpriteBE2;
            var blood2: HSpriteBE = this.blood;
            var bloodCol: Int = this.bloodCol;
            var value4: Float = Math.random() * 0.3;
            var value5: Float = ((bloodCol >>> 16) : UInt);
            var value6: Float = value5 + ((((0 : UInt) >>> 16) : UInt) - value5) * value4;
            var value7: Float = ((bloodCol >>> 8 & 255) : UInt);
            var value8: Float = value7 + ((((0 : UInt) >>> 8 & 255) : UInt) - value7) * value4;
            var value9: Float = ((bloodCol & 255) : UInt);
            var value10: Float = value9 + ((((0 : UInt) & 255) : UInt) - value9) * value4;
            var n3: Int = Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0))) << 16 | Std.int((value8 > 0.0 ? value8 + 0.5 : (value8 < 0.0 ? value8 - 0.5 : 0.0))) << 8 | Std.int((value10 > 0.0 ? value10 + 0.5 : (value10 < 0.0 ? value10 - 0.5 : 0.0)));
            var rtChannelWeight71: Float = 1.0;
            var value11: Float = (((16777215 : UInt) >>> 16) : UInt);
            blood2.r = libs.MLib.round(value11 + (((n3 >>> 16) : UInt) - value11) * rtChannelWeight71) / 255.0;
            var value12: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            blood2.g = libs.MLib.round(value12 + (((n3 >>> 8 & 255) : UInt) - value12) * rtChannelWeight71) / 255.0;
            var value13: Float = (((16777215 : UInt) & 255) : UInt);
            blood2.b = libs.MLib.round(value13 + (((n3 & 255) : UInt) - value13) * rtChannelWeight71) / 255.0;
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
        var pickFlag: Bool = false;
        var pickLimit: Null<Int> = null;
        super.onCooldownEnd(k, idx);
        if (k == en.BodyPart.cadaverExp) {
            var inf: Rows.AffixRow = Data.affix.byId.get("DeathExplosion");
            this._level.fx.cadaverExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(inf.props.radius, Float) * 24.0, 5846119);
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEventAt((cast loader.loadCache("sfx/env/death_impact1.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.25, null, null);
            for (e in this._level.teamMob.members) {
                var flag: Bool;
                if (e.life > 0 && !e.destroyed && e.canBeHitBy(this)) {
                    var value: Float;
                    if (e == null) {
                        value = 99999.0;
                    } else {
                        var value2: Float;
                        if (e == null) {
                            value2 = 99999.0;
                        } else {
                            var value3: Float;
                            var k: Float = 0.020833333333333332;
                            value3 = this.cx + this.xr;
                            var eCx2: Float;
                            eCx2 = e.cx;
                            var value4: Float;
                            value4 = value3 - (eCx2 + e.xr);
                            var value5: Float;
                            value5 = this.cy + this.yr;
                            var value6: Float;
                            value6 = value5 - k * this.hei;
                            var eCy2: Float;
                            eCy2 = e.cy;
                            var value7: Float;
                            value7 = eCy2 + e.yr;
                            var value8: Float;
                            value8 = value7 - k * e.hei;
                            value2 = value4 * value4 + (value6 - value8) * (value6 - value8);
                        }
                        value = Math.sqrt(value2);
                    }
                    flag = value <= cast(inf.props.radius, Float);
                } else {
                    flag = false;
                }
                var flag2: Bool;
                if (flag) {
                    var flag3: Bool;
                    if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                        flag3 = false;
                    } else {
                        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                        var eCx3: Int;
                        eCx3 = e.cx;
                        var eCy3: Int;
                        eCy3 = e.cy;
                        if (eCx3 >= 0 && eCx3 < levelMap.wid && eCy3 >= 0 && eCy3 < levelMap.hei) {
                            var wid2: Int;
                            flag3 = levelMap.collisions[eCx3 + eCy3 * levelMap.wid] & 1 != 0;
                        } else {
                            flag3 = true;
                        }
                    }
                    if (flag3) {
                        var n: Int;
                        n = (e.cx : Int) - 1;
                        flag2 = super.sightCheckCase(n, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                    } else {
                        var n2: Int;
                        n2 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                        var value9: Float;
                        value9 = (this.cy + this.yr) * 24.0;
                        var n3: Int;
                        n3 = Std.int((value9 - this.hei * 0.5) / 24.0);
                        var eCx6: Float;
                        eCx6 = e.cx;
                        var n4: Int;
                        n4 = Std.int((eCx6 + e.xr) * 24.0 / 24.0);
                        var eCy6: Float;
                        eCy6 = e.cy;
                        var value10: Float;
                        value10 = (eCy6 + e.yr) * 24.0;
                        var n5: Int;
                        n5 = Std.int((value10 - e.hei * 0.5) / 24.0);
                        if (pickLimit != null) {
                            var n6: Int;
                            n6 = n2;
                            var n7: Int;
                            n7 = n3;
                            var n8: Int;
                            n8 = n4;
                            var n9: Int;
                            n9 = n5;
                            var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                            var levelMap3: LevelMap;
                            var flag4: Bool;
                            flag4 = (n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) && (!(levelMap2.hasColl(n2, n3) && levelMap2.collisions[n2 + n3 * levelMap2.wid] & 4 == 0)) || (pickFlag && ({ var owMap: LevelMap = (this._level == null ? null : this._level.map); n2 >= 0 && n2 < owMap.wid && n3 >= 0 && n3 < owMap.hei && (owMap.collisions[n2 + n3 * owMap.wid] & 8 != 0 && (!(owMap.hasColl(n2, n3 + 1)) || ({ var probeY: Int = n3 - 1; n2 >= 0 && n2 < owMap.wid && probeY >= 0 && probeY < owMap.hei && owMap.collisions[n2 + probeY * owMap.wid] & 512 != 0; }))); }));
                            var flag5: Bool;
                            if (!flag4) {
                                var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                                var pickLimit2: Int;
                                pickLimit2 = cast(pickLimit, Int);
                                var wid6: Int;
                                var n10: Int;
                                n10 = n2 + n3 * levelMap4.wid;
                                if (n10 >= levelMap4.fastSpots.length) {
                                    flag5 = false;
                                } else {
                                    var fastSpots2: Array<SpotFlags>;
                                    var fastSpot: SpotFlags;
                                    fastSpot = levelMap4.fastSpots[n10];
                                    if (fastSpot != null && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0) { flag5 = true; } else { flag5 = false; }
                                }
                            } else {
                                flag5 = true;
                            }
                            var flag6: Bool;
                            if (flag5) {
                                var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
                                var levelMap6: LevelMap;
                                var flag7: Bool;
                                flag7 = (n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) && (!(levelMap5.hasColl(n4, n5) && levelMap5.collisions[n4 + n5 * levelMap5.wid] & 4 == 0)) || (pickFlag && ({ var owMap: LevelMap = (this._level == null ? null : this._level.map); n4 >= 0 && n4 < owMap.wid && n5 >= 0 && n5 < owMap.hei && (owMap.collisions[n4 + n5 * owMap.wid] & 8 != 0 && (!(owMap.hasColl(n4, n5 + 1)) || ({ var probeY: Int = n5 - 1; n4 >= 0 && n4 < owMap.wid && probeY >= 0 && probeY < owMap.hei && owMap.collisions[n4 + probeY * owMap.wid] & 512 != 0; }))); }));
                                var flag8: Bool;
                                if (!flag7) {
                                    var levelMap7: LevelMap = (this._level == null ? null : this._level.map);
                                    var pickLimit3: Int;
                                    pickLimit3 = cast(pickLimit, Int);
                                    var wid9: Int;
                                    var n11: Int;
                                    n11 = n4 + n5 * levelMap7.wid;
                                    if (n11 >= levelMap7.fastSpots.length) {
                                        flag8 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        var fastSpot2: SpotFlags;
                                        fastSpot2 = levelMap7.fastSpots[n11];
                                        if (fastSpot2 != null && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0) { flag8 = true; } else { flag8 = false; }
                                    }
                                } else {
                                    flag8 = true;
                                }
                                flag6 = !flag8;
                            } else {
                                flag6 = true;
                            }
                            if (flag6) {
                                flag2 = false;
                            } else {
                                var n12: Int;
                                n12 = n5 - n3;
                                var n13: Int;
                                n13 = n4 - n2;
                                var n14: Int;
                                n14 = (n12 < 0 ? -n12 : n12);
                                var n15: Int;
                                n15 = (n13 < 0 ? -n13 : n13);
                                var flag9: Bool;
                                flag9 = n14 > n15;
                                if (flag9) {
                                    n6 = n3;
                                    n7 = n2;
                                    n8 = n5;
                                    n9 = n4;
                                }
                                if (n8 < n6) {
                                    var n16: Int;
                                    n16 = n6;
                                    n6 = n8;
                                    n8 = n16;
                                    var n17: Int;
                                    n17 = n7;
                                    n7 = n9;
                                    n9 = n17;
                                }
                                var n18: Int;
                                n18 = n8 - n6;
                                var n19: Int;
                                n19 = n9 - n7;
                                var n20: Int;
                                var n21: Int = (n19 < 0 ? -n19 : n19);
                                n20 = Math.floor(n21);
                                var n22: Int;
                                n22 = Math.floor(n18 / 2.0);
                                var n23: Int;
                                n23 = n7;
                                var n24: Int;
                                n24 = (n7 < n9 ? 1 : -1);
                                var flag10: Bool;
                                flag10 = true;
                                if (flag9) {
                                    for (i in n6...n8 + 1) {
                                        var levelMap8: LevelMap = (this._level == null ? null : this._level.map);
                                        var levelMap9: LevelMap;
                                        var flag11: Bool;
                                        flag11 = (n23 >= 0 && n23 < levelMap8.wid && i >= 0 && i < levelMap8.hei) && (!(levelMap8.hasColl(n23, i) && levelMap8.collisions[n23 + i * levelMap8.wid] & 4 == 0)) || (pickFlag && ({ var owMap: LevelMap = (this._level == null ? null : this._level.map); n23 >= 0 && n23 < owMap.wid && i >= 0 && i < owMap.hei && (owMap.collisions[n23 + i * owMap.wid] & 8 != 0 && (!(owMap.hasColl(n23, i + 1)) || ({ var probeY: Int = i - 1; n23 >= 0 && n23 < owMap.wid && probeY >= 0 && probeY < owMap.hei && owMap.collisions[n23 + probeY * owMap.wid] & 512 != 0; }))); }));
                                        var flag12: Bool;
                                        if (!flag11) {
                                            var levelMap10: LevelMap = (this._level == null ? null : this._level.map);
                                            var pickLimit4: Int;
                                            pickLimit4 = cast(pickLimit, Int);
                                            var wid11: Int;
                                            var n25: Int;
                                            n25 = n23 + i * levelMap10.wid;
                                            if (n25 >= levelMap10.fastSpots.length) {
                                                flag12 = false;
                                            } else {
                                                var fastSpots4: Array<SpotFlags>;
                                                var fastSpot3: SpotFlags;
                                                fastSpot3 = levelMap10.fastSpots[n25];
                                                if (fastSpot3 != null && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0) { flag12 = true; } else { flag12 = false; }
                                            }
                                        } else {
                                            flag12 = true;
                                        }
                                        if (!flag12) {
                                            flag10 = false;
                                            break;
                                        }
                                        var n26: Int;
                                        n26 = n22 - n20;
                                        n22 = n26;
                                        if (n26 < 0) {
                                            n23 += n24;
                                            n22 += n18;
                                        }
                                    }
                                } else {
                                    for (i2 in n6...n8 + 1) {
                                        var levelMap11: LevelMap = (this._level == null ? null : this._level.map);
                                        var levelMap12: LevelMap;
                                        var flag13: Bool;
                                        flag13 = (i2 >= 0 && i2 < levelMap11.wid && n23 >= 0 && n23 < levelMap11.hei) && (!(levelMap11.hasColl(i2, n23) && levelMap11.collisions[i2 + n23 * levelMap11.wid] & 4 == 0)) || (pickFlag && ({ var owMap: LevelMap = (this._level == null ? null : this._level.map); i2 >= 0 && i2 < owMap.wid && n23 >= 0 && n23 < owMap.hei && (owMap.collisions[i2 + n23 * owMap.wid] & 8 != 0 && (!(owMap.hasColl(i2, n23 + 1)) || ({ var probeY: Int = n23 - 1; i2 >= 0 && i2 < owMap.wid && probeY >= 0 && probeY < owMap.hei && owMap.collisions[i2 + probeY * owMap.wid] & 512 != 0; }))); }));
                                        var flag14: Bool;
                                        if (!flag13) {
                                            var levelMap13: LevelMap = (this._level == null ? null : this._level.map);
                                            var pickLimit5: Int;
                                            pickLimit5 = cast(pickLimit, Int);
                                            var wid14: Int;
                                            var n27: Int;
                                            n27 = i2 + n23 * levelMap13.wid;
                                            if (n27 >= levelMap13.fastSpots.length) {
                                                flag14 = false;
                                            } else {
                                                var fastSpots5: Array<SpotFlags>;
                                                var fastSpot4: SpotFlags;
                                                fastSpot4 = levelMap13.fastSpots[n27];
                                                if (fastSpot4 != null && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0) { flag14 = true; } else { flag14 = false; }
                                            }
                                        } else {
                                            flag14 = true;
                                        }
                                        if (!flag14) {
                                            flag10 = false;
                                            break;
                                        }
                                        var n28: Int;
                                        n28 = n22 - n20;
                                        n22 = n28;
                                        if (n28 < 0) {
                                            n23 += n24;
                                            n22 += n18;
                                        }
                                    }
                                }
                                flag2 = flag10;
                            }
                        } else {
                            var n29: Int;
                            n29 = n2;
                            var n30: Int;
                            n30 = n3;
                            var n31: Int;
                            n31 = n4;
                            var n32: Int;
                            n32 = n5;
                            var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (!(isPositionEmptyWithoutOneWay(n2, n3) && isPositionEmptyWithoutOneWay(n4, n5))) {
                                flag2 = false;
                            } else {
                                var n33: Int;
                                n33 = n5 - n3;
                                var n34: Int;
                                n34 = n4 - n2;
                                var n35: Int;
                                n35 = (n33 < 0 ? -n33 : n33);
                                var n36: Int;
                                n36 = (n34 < 0 ? -n34 : n34);
                                var flag15: Bool;
                                flag15 = n35 > n36;
                                if (flag15) {
                                    n29 = n3;
                                    n30 = n2;
                                    n31 = n5;
                                    n32 = n4;
                                }
                                if (n31 < n29) {
                                    var n37: Int;
                                    n37 = n29;
                                    n29 = n31;
                                    n31 = n37;
                                    var n38: Int;
                                    n38 = n30;
                                    n30 = n32;
                                    n32 = n38;
                                }
                                var n39: Int;
                                n39 = n31 - n29;
                                var n40: Int;
                                n40 = n32 - n30;
                                var n41: Int;
                                var n42: Int = (n40 < 0 ? -n40 : n40);
                                n41 = Math.floor(n42);
                                var n43: Int;
                                n43 = Math.floor(n39 / 2.0);
                                var n44: Int;
                                n44 = n30;
                                var n45: Int;
                                n45 = (n30 < n32 ? 1 : -1);
                                var flag16: Bool;
                                flag16 = true;
                                if (flag15) {
                                    for (i3 in n29...n31 + 1) {
                                        if (!isPositionEmptyWithoutOneWay(n44, i3)) {
                                            flag16 = false;
                                            break;
                                        }
                                        var n46: Int;
                                        n46 = n43 - n41;
                                        n43 = n46;
                                        if (n46 < 0) {
                                            n44 += n45;
                                            n43 += n39;
                                        }
                                    }
                                } else {
                                    for (i4 in n29...n31 + 1) {
                                        if (!isPositionEmptyWithoutOneWay(i4, n44)) {
                                            flag16 = false;
                                            break;
                                        }
                                        var n47: Int;
                                        n47 = n43 - n41;
                                        n43 = n47;
                                        if (n47 < 0) {
                                            n44 += n45;
                                            n43 += n39;
                                        }
                                    }
                                }
                                flag2 = flag16;
                            }
                        }
                    }
                } else {
                    flag2 = false;
                }
                if (flag2) {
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
                    var n48: Int;
                    n48 = this.brutalityTier + this.survivalTier;
                    var atk: tool.atk.AttackData;
                    atk = tool.atk.AttackUtils.createFromHero(this, dmg, Std.int((n48 + this.tacticTier) / 3.0));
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
            var rotation: Float = be2.rotation;
            var beRotation: Float = this.be.rotation;
            var value: Float = 0.0;
            while (value < -3.141592653589793) {
                value += 6.283185307179586;
            }
            while (value > 3.141592653589793) {
                value -= 6.283185307179586;
            }
            var beRotation2: Float = beRotation;
            while (beRotation2 < -3.141592653589793) {
                beRotation2 += 6.283185307179586;
            }
            while (beRotation2 > 3.141592653589793) {
                beRotation2 -= 6.283185307179586;
            }
            var value2: Float = value - beRotation2;
            while (value2 < -3.141592653589793) {
                value2 += 6.283185307179586;
            }
            while (value2 > 3.141592653589793) {
                value2 -= 6.283185307179586;
            }
            be2.rotation = rotation + value2 * 0.7;
            var be3: HSpriteBE = this.be;
            var pivot: SpritePivot = be3.pivot;
            pivot.centerFactorX = 0.5;
            pivot.centerFactorY = 1.1;
            pivot.usingFactor = true;
            pivot.isUndefined = false;
            be3.updateTile();
        }
        if (this.bounces < this.maxBounces) {
            this.dx *= 0.8;
            this.dx += (0.01 + Math.random() * 0.04) * (Std.random(2) * 2 - 1);
            var dy2: Float = this.dy;
            var value3: Float = 0.3 + Math.random() * 0.35000000000000003;
            this.dy = -(dy2 < 0.0 ? -dy2 : dy2) * value3;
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
        var value: Float = (this.sprAlpha * this.invisibilityAlpha - this.be.a) * 0.16;
        be2.a = a2 + value;
        this.be.visible = this.visible && this.be.a > 0.03;
        var flag: Bool;
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            var n: Int = this.cy + 1;
            if (!(levelMap.hasColl(cx2, n) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var cx: Int = this.cx;
                    var cy: Int = this.cy;
                    flag = cx >= 0 && cx < levelMap2.wid && cy >= 0 && cy < levelMap2.hei && levelMap2.collisions[cx + cy * levelMap2.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (flag) {
            var rotationOwner = this;
            var dr2: Float = rotationOwner.dr;
            var initialAngle: Float = 0.0;
            var beRotation: Float = this.be.rotation;
            var initialAngle2: Float = initialAngle;
            while (initialAngle2 < -3.141592653589793) {
                initialAngle2 += 6.283185307179586;
            }
            while (initialAngle2 > 3.141592653589793) {
                initialAngle2 -= 6.283185307179586;
            }
            initialAngle = initialAngle2;
            var beRotation2: Float = beRotation;
            while (beRotation2 < -3.141592653589793) {
                beRotation2 += 6.283185307179586;
            }
            while (beRotation2 > 3.141592653589793) {
                beRotation2 -= 6.283185307179586;
            }
            var value2: Float = initialAngle - beRotation2;
            while (value2 < -3.141592653589793) {
                value2 += 6.283185307179586;
            }
            while (value2 > 3.141592653589793) {
                value2 -= 6.283185307179586;
            }
            rotationOwner.dr = dr2 + value2 * 0.08 * super.get_tmod();
            this.dr *= Math.pow(0.85, super.get_tmod());
            var be3: HSpriteBE = this.be;
            be3.rotation += this.dr * super.get_tmod();
        } else {
            var be4: HSpriteBE = this.be;
            be4.rotation += this.dx * 0.8 * super.get_tmod();
        }
        var rotation: Float = this.be.rotation;
        while (rotation < -3.141592653589793) {
            rotation += 6.283185307179586;
        }
        while (rotation > 3.141592653589793) {
            rotation -= 6.283185307179586;
        }
        this.be.rotation = rotation;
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
        var flag: Bool;
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            var groundMap: LevelMap = (this._level == null ? null : this._level.map);
            var groundX: Int = this.cx;
            var groundY: Int = this.cy + 1;
            if (!(groundMap.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                    var slopeX: Int = this.cx;
                    var slopeY: Int = this.cy;
                    flag = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (flag) {
            this.dx *= 0.7;
        } else {
            if (this.cd.fastCheck.exists(377487360) && !this.cd._hasSetF(-1684013056, 0.1 * this.cd.baseFps, false) && this.haveBlood) {
                this._level.fx.tailBloodBodyPart(this);
            }
        }
        if (!this.cd.fastCheck.exists(677380096)) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                var value: Float;
                value = (this.cx + this.xr) * 24.0;
                var value2: Float;
                value2 = (this.cy + this.yr) * 24.0;
                var value3: Float;
                value3 = (e.cx + e.xr) * 24.0;
                var value4: Float;
                value4 = (e.cy + e.yr) * 24.0;
                var canBounce: Bool;
                if (Math.sqrt((value - value3) * (value - value3) + (value2 - value4) * (value2 - value4)) <= 16.0) {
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
