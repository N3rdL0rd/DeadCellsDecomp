// This file has been completely decompiled.

import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.Cooldown;
import libs.Cooldown.CdInst;

class Splatter {
    public static var GRID: haxe.ds.IntMap<Splatter> = new haxe.ds.IntMap();

    public static function create(lvl: pr.Level, k: String = "bloodSplatter", x: Float, y: Float, col: Null<Int> = 11730948): Splatter {
        var gridId: Int = Std.int(x / 4.0) + Std.int(y / 4.0) * lvl.map.wid;
        if (Splatter.GRID.get(gridId) != null) {
            return null;
        }
        var splat: Splatter = new Splatter(lvl, k, x, y, col);
        splat.gridId = gridId;
        Splatter.GRID.set(gridId, splat);
        return splat;
    }

    public static function directionalLarge(lvl: pr.Level, x: Float, y: Float, ang: Float, dist: Float): Void {
        if (Main.ME == null || Main.ME.options.noBlood != false) {
            return;
        }
        var t: Float = 0.23;
        var freq: Int = 6;
        Splatter.create(lvl, "bloodDots", x + Math.random() * 5.0 * (Std.random(2) * 2 - 1), y + Math.random() * 5.0 * (Std.random(2) * 2 - 1), null);
        var value: Float = dist / freq;
        var n: Int;
        if (value > 0.0) {
            var n2: Int = Std.int(value + 0.5);
            n = (n2 < value ? n2 + 1 : n2);
        } else {
            if (value < 0.0) {
                var n3: Int;
                n3 = Std.int(value - 0.5);
                n = (n3 < value ? n3 + 1 : n3);
            } else {
                n = 0;
            }
        }
        for (i in 0...n) {
            var a: Float;
            a = ang + Math.random() * 0.3 * (Std.random(2) * 2 - 1);
            var d: Float;
            d = dist * i / n + Math.random() * 10.0;
            var e: Splatter;
            e = Splatter.create(lvl, "bloodDirectional", x + Math.cos(a) * d + Math.random() * 5.0 * (Std.random(2) * 2 - 1), y + Math.sin(a) * d + Math.random() * 5.0 * (Std.random(2) * 2 - 1), null);
            if (e != null) {
                e.spr.scaleX *= (0.9 + Math.random() * 0.09999999999999998) * (0.9 + 0.1 * (1.0 - i / n));
                e.spr.scaleY *= (0.6 + Math.random() * 0.30000000000000004) * (0.8 + 0.2 * (1.0 - i / n));
                e.spr.a *= 0.7 + 0.3 * (1.0 - i / n);
                var value2: Float;
                value2 = Math.random() * 0.05 * (Std.random(2) * 2 - 1);
                e.spr.rotation = a + value2;
                var value3: Float;
                value3 = t * i / n + Math.random() * 0.01 * (Std.random(2) * 2 - 1);
                if (!(value3 < 0.0)) {
                    var eCd: Cooldown;
                    eCd = e.cd;
                    var value4: Float;
                    value4 = value3 * e.cd.baseFps;
                    eCd.setF("delay", value4, true, function(): Void {
                        e.spr.visible = true;
                    });
                    e.spr.visible = false;
                }
            }
        }
    }

    public static function directionalThin(lvl: pr.Level, x: Float, y: Float, ang: Float, dist: Float): Void {
        if (Main.ME == null || Main.ME.options.noBlood != false) {
            return;
        }
        var t: Float = 0.23;
        var freq: Int = 8;
        Splatter.create(lvl, "bloodDots", x + Math.random() * 5.0 * (Std.random(2) * 2 - 1), y + Math.random() * 5.0 * (Std.random(2) * 2 - 1), null);
        var value: Float = dist / freq;
        var n: Int;
        if (value > 0.0) {
            var n2: Int = Std.int(value + 0.5);
            n = (n2 < value ? n2 + 1 : n2);
        } else {
            if (value < 0.0) {
                var n3: Int;
                n3 = Std.int(value - 0.5);
                n = (n3 < value ? n3 + 1 : n3);
            } else {
                n = 0;
            }
        }
        for (i in 0...n) {
            var a: Float;
            a = ang + (0.1 + Math.random() * 0.1) * (Std.random(2) * 2 - 1);
            var d: Float;
            d = dist * i / n + Math.random() * 10.0;
            var e: Splatter;
            e = Splatter.create(lvl, "bloodDirectional", x + Math.cos(a) * d + Math.random() * 5.0 * (Std.random(2) * 2 - 1), y + Math.sin(a) * d + Math.random() * 5.0 * (Std.random(2) * 2 - 1), null);
            if (e != null) {
                e.spr.scaleX *= (0.6 + Math.random() * 0.20000000000000007) * (0.5 + 0.5 * (1.0 - i / n));
                e.spr.scaleY *= (0.3 + Math.random() * 0.2) * (0.5 + 0.5 * (1.0 - i / n));
                e.spr.a *= 0.7 + 0.3 * (1.0 - i / n);
                var value2: Float;
                value2 = Math.random() * 0.05 * (Std.random(2) * 2 - 1);
                e.spr.rotation = a + value2;
                var value3: Float;
                value3 = t * i / n + Math.random() * 0.01 * (Std.random(2) * 2 - 1);
                if (!(value3 < 0.0)) {
                    var eCd: Cooldown;
                    eCd = e.cd;
                    var value4: Float;
                    value4 = value3 * e.cd.baseFps;
                    var cb = function(): Void {
                        e.spr.visible = true;
                    };
                    var frames: Float;
                    frames = Math.ffloor(value4 * 1000.0) / 1000.0;
                    var getCdObject: CdInst;
                    getCdObject = eCd._getCdObject(8388608);
                    if (getCdObject != null && frames < getCdObject.frames && false) {
                    } else {
                        if (frames <= 0.0) {
                            if (getCdObject != null) {
                                eCd.cdList.remove(getCdObject);
                                getCdObject.frames = 0.0;
                                getCdObject.cb = null;
                                eCd.fastCheck.remove(getCdObject.k);
                            }
                        } else {
                            eCd.fastCheck.set(libs.Cooldown.getKey("delay"), true);
                            if (getCdObject != null) {
                                getCdObject.frames = frames;
                            } else {
                                eCd.cdList.push(new CdInst(8388608, frames));
                            }
                        }
                        if (cb != null) {
                            if (frames <= 0.0) {
                                e.spr.visible = true;
                            } else {
                                var getCdObject2: CdInst;
                                getCdObject2 = eCd._getCdObject(8388608);
                                if (getCdObject2 == null) {
                                    throw 'cannot bind onComplete(${8388608}): cooldown ${8388608} isn\'t running';
                                }
                                getCdObject2.cb = cb;
                            }
                        }
                    }
                    e.spr.visible = false;
                }
            }
        }
    }

    public static function explosion(e: Entity): Void {
        if (Main.ME == null || Main.ME.options.noBlood != false) {
            return;
        }
        var freq: Int = 6;
        var value: Float = (3.0 + Math.random()) * e.hei / 24.0;
        var n: Int = Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
        var a: Float;
        var d: Float;
        for (i in 0...n) {
            a = 6.28 * i / n;
            d = 7.0 + Math.random() * 5.0;
            var level2: pr.Level;
            level2 = e._level;
            var value2: Float;
            value2 = (e.cx + e.xr) * 24.0 + Math.cos(a) * d;
            var value3: Float;
            value3 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
            var value4: Float;
            value4 = Math.sin(a);
            var value5: Float;
            value5 = e.hei * 0.5;
            var e: Splatter;
            e = Splatter.create(level2, "bloodSplatter", value2, value3 + value4 * (d + Math.random() * value5), null);
            if (e != null) {
                e.spr.rotation = (Math.random() * 6.28 : Float);
                var e1Spr: HSpriteBE;
                e1Spr = e.spr;
                e1Spr.scaleX = e1Spr.scaleY = 1.0 + (Math.random() * 0.5 : Float);
                var value6: Float;
                value6 = Math.random() * 0.05;
                if (!(value6 < 0.0)) {
                    var e1Cd: Cooldown;
                    e1Cd = e.cd;
                    var value7: Float;
                    value7 = value6 * e.cd.baseFps;
                    var cb: (Void -> Void);
                    cb = function(): Void { e.spr.visible = true; };
                    var frames: Float;
                    frames = Math.ffloor(value7 * 1000.0) / 1000.0;
                    var getCdObject: CdInst;
                    getCdObject = e1Cd._getCdObject(8388608);
                    if (getCdObject != null && frames < getCdObject.frames && false) {
                    } else {
                        if (frames <= 0.0) {
                            if (getCdObject != null) {
                                e1Cd.cdList.remove(getCdObject);
                                getCdObject.frames = 0.0;
                                getCdObject.cb = null;
                                e1Cd.fastCheck.remove(getCdObject.k);
                            }
                        } else {
                            e1Cd.fastCheck.set(libs.Cooldown.getKey("delay"), true);
                            if (getCdObject != null) {
                                getCdObject.frames = frames;
                            } else {
                                e1Cd.cdList.push(new CdInst(8388608, frames));
                            }
                        }
                        if (cb != null) {
                            if (frames <= 0.0) {
                                e.spr.visible = true;
                            } else {
                                var getCdObject2: CdInst;
                                getCdObject2 = e1Cd._getCdObject(8388608);
                                if (getCdObject2 == null) {
                                    throw 'cannot bind onComplete(${8388608}): cooldown ${8388608} isn\'t running';
                                }
                                getCdObject2.cb = cb;
                            }
                        }
                    }
                    e.spr.visible = false;
                }
            }
        }
        n = 9 + Std.random(4);
        for (i in 0...n) {
            a = 6.28 * i / n;
            d = 20.0 + Math.random() * 30.0;
            var e2: Splatter;
            e2 = Splatter.create(e._level, "bloodDots", (e.cx + e.xr) * 24.0 + Math.cos(a) * d, (e.cy + e.yr) * 24.0 - e.hei * 0.5 + Math.sin(a) * d, null);
            if (e2 != null) {
                e2.spr.rotation = a + (Math.random() * 0.3 * (Std.random(2) * 2 - 1) : Float);
                var e2Spr: HSpriteBE;
                e2Spr = e2.spr;
                e2Spr.scaleX = e2Spr.scaleY = 0.6 + (Math.random() * 0.4 : Float);
                var value8: Float;
                value8 = Math.random() * 0.25;
                if (!(value8 < 0.0)) {
                    var e2Cd: Cooldown;
                    e2Cd = e2.cd;
                    var value9: Float;
                    value9 = value8 * e2.cd.baseFps;
                    var cb2: (Void -> Void);
                    cb2 = function(): Void { e2.spr.visible = true; };
                    var frames2: Float;
                    frames2 = Math.ffloor(value9 * 1000.0) / 1000.0;
                    var getCdObject3: CdInst;
                    getCdObject3 = e2Cd._getCdObject(8388608);
                    if (getCdObject3 != null && frames2 < getCdObject3.frames && false) {
                    } else {
                        if (frames2 <= 0.0) {
                            if (getCdObject3 != null) {
                                e2Cd.cdList.remove(getCdObject3);
                                getCdObject3.frames = 0.0;
                                getCdObject3.cb = null;
                                e2Cd.fastCheck.remove(getCdObject3.k);
                            }
                        } else {
                            e2Cd.fastCheck.set(libs.Cooldown.getKey("delay"), true);
                            if (getCdObject3 != null) {
                                getCdObject3.frames = frames2;
                            } else {
                                e2Cd.cdList.push(new CdInst(8388608, frames2));
                            }
                        }
                        if (cb2 != null) {
                            if (frames2 <= 0.0) {
                                e2.spr.visible = true;
                            } else {
                                var getCdObject4: CdInst;
                                getCdObject4 = e2Cd._getCdObject(8388608);
                                if (getCdObject4 == null) {
                                    throw 'cannot bind onComplete(${8388608}): cooldown ${8388608} isn\'t running';
                                }
                                getCdObject4.cb = cb2;
                            }
                        }
                    }
                    e2.spr.visible = false;
                }
            }
        }
    }

    public static function singleLight(e: Entity): Void {
        if (Main.ME == null || Main.ME.options.noBlood != false) {
            return;
        }
        var x: Float = (e.cx + e.xr) * 24.0 + Math.random() * 10.0 * (Std.random(2) * 2 - 1);
        var y: Float = (e.cy + e.yr) * 24.0 - e.hei * (0.4 + Math.random() * 0.44999999999999996);
        if (e.lastAtkData != null) {
            x -= e.lastAtkData.dirSourceToTarget() * 25;
        }
        var s: Splatter = Splatter.create(e._level, "bloodSplatter", x, y, null);
        if (s != null) {
            var rotation: Float = Math.random() * 6.28;
            s.spr.rotation = rotation;
            var sSpr: HSpriteBE = s.spr;
            sSpr.scaleX = sSpr.scaleY = 0.5 + Math.random() * 0.19999999999999996;
        }
        s = Splatter.create(e._level, "bloodDots", x, y, null);
        if (s != null) {
            var rotation2: Float = Math.random() * 6.28;
            s.spr.rotation = rotation2;
            var sSpr2: HSpriteBE = s.spr;
            sSpr2.scaleX = sSpr2.scaleY = 0.7 + Math.random() * 0.30000000000000004;
            var value: Float = 0.2 + Math.random() * 0.09999999999999998;
            if (!(value < 0.0)) {
                var sCd: Cooldown;
                sCd = s.cd;
                var value2: Float;
                value2 = value * s.cd.baseFps;
                var cb: (Void -> Void);
                cb = function(): Void {
                    s.spr.visible = true;
                };
                var frames: Float;
                frames = Math.ffloor(value2 * 1000.0) / 1000.0;
                var getCdObject: CdInst;
                getCdObject = sCd._getCdObject(8388608);
                if (getCdObject != null && frames < getCdObject.frames && false) {
                } else {
                    if (frames <= 0.0) {
                        if (getCdObject != null) {
                            sCd.cdList.remove(getCdObject);
                            getCdObject.frames = 0.0;
                            getCdObject.cb = null;
                            sCd.fastCheck.remove(getCdObject.k);
                        }
                    } else {
                        sCd.fastCheck.set(libs.Cooldown.getKey("delay"), true);
                        if (getCdObject != null) {
                            getCdObject.frames = frames;
                        } else {
                            sCd.cdList.push(new CdInst(8388608, frames));
                        }
                    }
                    if (cb != null) {
                        if (frames <= 0.0) {
                            s.spr.visible = true;
                        } else {
                            var getCdObject2: CdInst;
                            getCdObject2 = sCd._getCdObject(8388608);
                            if (getCdObject2 == null) {
                                throw 'cannot bind onComplete(${8388608}): cooldown ${8388608} isn\'t running';
                            }
                            getCdObject2.cb = cb;
                        }
                    }
                }
                s.spr.visible = false;
            }
        }
    }

    public static function singleHeavy(e: Entity): Void {
        if (Main.ME == null || Main.ME.options.noBlood != false) {
            return;
        }
        var x: Float = (e.cx + e.xr) * 24.0 + Math.random() * 10.0 * (Std.random(2) * 2 - 1);
        var y: Float = (e.cy + e.yr) * 24.0 - e.hei * (0.4 + Math.random() * 0.44999999999999996);
        if (e.lastAtkData != null) {
            x -= e.lastAtkData.dirSourceToTarget() * 25;
        }
        var s: Splatter = Splatter.create(e._level, "bloodSplatter", x, y, null);
        if (s != null) {
            s.spr.rotation = Math.random() * 6.28;
            var sSpr: HSpriteBE = s.spr;
            sSpr.scaleX = sSpr.scaleY = 0.8 + Math.random() * 0.19999999999999996;
        }
        s = Splatter.create(e._level, "bloodDots", x, y, null);
        if (s != null) {
            s.spr.rotation = Math.random() * 6.28;
            var sSpr2: HSpriteBE = s.spr;
            sSpr2.scaleX = sSpr2.scaleY = 0.8 + Math.random() * 0.3999999999999999;
            var value: Float = 0.2 + Math.random() * 0.09999999999999998;
            if (!(value < 0.0)) {
                var sCd: Cooldown;
                sCd = s.cd;
                var value2: Float;
                value2 = value * s.cd.baseFps;
                var cb: (Void -> Void);
                cb = function(): Void {
                    s.spr.visible = true;
                };
                var frames: Float;
                frames = Math.ffloor(value2 * 1000.0) / 1000.0;
                var getCdObject: CdInst;
                getCdObject = sCd._getCdObject(8388608);
                if (getCdObject != null && frames < getCdObject.frames && false) {
                } else {
                    if (frames <= 0.0) {
                        if (getCdObject != null) {
                            sCd.cdList.remove(getCdObject);
                            getCdObject.frames = 0.0;
                            getCdObject.cb = null;
                            sCd.fastCheck.remove(getCdObject.k);
                        }
                    } else {
                        sCd.fastCheck.set(libs.Cooldown.getKey("delay"), true);
                        if (getCdObject != null) {
                            getCdObject.frames = frames;
                        } else {
                            sCd.cdList.push(new CdInst(8388608, frames));
                        }
                    }
                    if (cb != null) {
                        if (frames <= 0.0) {
                            s.spr.visible = true;
                        } else {
                            var getCdObject2: CdInst;
                            getCdObject2 = sCd._getCdObject(8388608);
                            if (getCdObject2 == null) {
                                throw 'cannot bind onComplete(${8388608}): cooldown ${8388608} isn\'t running';
                            }
                            getCdObject2.cb = cb;
                        }
                    }
                }
                s.spr.visible = false;
            }
        }
    }

    public var gridId: Int;
    public var level: pr.Level;
    public var cd: Cooldown;
    public var spr: HSpriteBE;
    public var quickKill: Bool;
    public var dsX: Float;
    public var dsY: Float;
    public var dy: Float;

    public function new(lvl: pr.Level, k: String = "bloodSplatter", x: Float, y: Float, col: Null<Int> = 11730948) {
        this.quickKill = false;
        this.level = lvl;
        this.level.splatters.push(this);
        this.cd = new Cooldown(30.0);
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var zero: Int = 0;
        if (k == null || zero < 0 || !assetsGameElements.groups.exists(k) || (assetsGameElements.groups.get(k) : LibGroup).frames.length <= zero) {
            throw "Unknown group " + k;
        }
        var currentGroup: LibGroup = (k == null ? assetsGameElements.currentGroup : assetsGameElements.groups.get(k));
        var rndFunc: (Int -> Int) = cast null;
        var tFrame: Int = (rndFunc == null ? Std.random : rndFunc)(currentGroup.frames.length);
        this.spr = null;
        var flag: Bool;
        if (!(Main.ME != null && Main.ME.options.noBlood == false)) {
            var assetsGameElements2: SpriteLib = Assets.gameElements;
            var str: String = k + "_noblood";
            if (!(str != null && tFrame >= 0 && assetsGameElements2.groups.exists(str))) {
                flag = false;
            } else {
                var get2: LibGroup;
                get2 = assetsGameElements2.groups.get(str);
                flag = tFrame < get2.frames.length && get2.frames[tFrame] != null;
            }
        } else {
            flag = false;
        }
        if (flag) {
            var assetsGameElements3: SpriteLib = Assets.gameElements;
            var curLevelSbSplatters: HSpriteBatch = pr.Game.ME.curLevel.sbSplatters;
            var tFrame2: Null<Int> = tFrame;
            if (tFrame2 == null) {
                tFrame2 = 0;
            }
            if (curLevelSbSplatters.tile.isDisposed() && assetsGameElements3.pages.length == 1) {
                curLevelSbSplatters.tile.setTexture(assetsGameElements3.pages[0].innerTex);
            }
            var hSpriteBE: HSpriteBE = new HSpriteBE(curLevelSbSplatters, assetsGameElements3, k + "_noblood", tFrame2);
            var pivot2: SpritePivot = hSpriteBE.pivot;
            pivot2.centerFactorX = 0.0;
            pivot2.centerFactorY = 0.0;
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            hSpriteBE.updateTile();
            this.spr = hSpriteBE;
        } else {
            var assetsGameElements4: SpriteLib = Assets.gameElements;
            var curLevelSbSplatters2: HSpriteBatch = pr.Game.ME.curLevel.sbSplatters;
            var tFrame3: Null<Int> = tFrame;
            if (tFrame3 == null) {
                tFrame3 = 0;
            }
            if (curLevelSbSplatters2.tile.isDisposed() && assetsGameElements4.pages.length == 1) {
                curLevelSbSplatters2.tile.setTexture(assetsGameElements4.pages[0].innerTex);
            }
            var hSpriteBE2: HSpriteBE = new HSpriteBE(curLevelSbSplatters2, assetsGameElements4, k, tFrame3);
            var pivot3: SpritePivot = hSpriteBE2.pivot;
            pivot3.centerFactorX = 0.0;
            pivot3.centerFactorY = 0.0;
            pivot3.usingFactor = true;
            pivot3.isUndefined = false;
            hSpriteBE2.updateTile();
            this.spr = hSpriteBE2;
        }
        var spr2: HSpriteBE = this.spr;
        var pivot4: SpritePivot = spr2.pivot;
        pivot4.centerFactorX = 0.5;
        pivot4.centerFactorY = 0.5;
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        spr2.updateTile();
        var spr3: HSpriteBE = this.spr;
        var col2: Int = cast(col, Int);
        var rtChannelWeight: Float = 1.0;
        var value: Float = (((16777215 : UInt) >>> 16) : UInt);
        spr3.r = libs.MLib.round(value + (((col2 >>> 16) : UInt) - value) * rtChannelWeight) / 255.0;
        var value2: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        spr3.g = libs.MLib.round(value2 + (((col2 >>> 8 & 255) : UInt) - value2) * rtChannelWeight) / 255.0;
        var value3: Float = (((16777215 : UInt) & 255) : UInt);
        spr3.b = libs.MLib.round(value3 + (((col2 & 255) : UInt) - value3) * rtChannelWeight) / 255.0;
        this.spr.scaleX = 0.8 + Math.random() * 0.3999999999999999;
        this.spr.scaleY = 0.8 + Math.random() * 0.3999999999999999;
        var spr4: HSpriteBE = this.spr;
        spr4.x = x;
        spr4.y = y;
        this.dy = Math.random() * 0.04;
        this.dsX = 0.9985 + Math.random() * 0.0014999999999999458;
        this.dsY = 0.9985 + Math.random() * 0.0014999999999999458;
        var cd2: Cooldown = this.cd;
        cd2.setF("alive", (2.0 + Math.random() * 2.0) * cd2.baseFps, true, null);
    }

    public function dispose(): Void {
        if (Splatter.GRID.get(this.gridId) == this) {
            Splatter.GRID.remove(this.gridId);
        }
        this.level.splatters.remove(this);
        this.spr.remove();
        this.level = null;
        this.spr = null;
    }

    public function fixedUpdate(): Void {
        this.cd.update(1.0);
        if (this.cd.has("delay")) {
            return;
        }
        var spr2: HSpriteBE = this.spr;
        spr2.y += this.dy;
        var spr3: HSpriteBE = this.spr;
        spr3.scaleX *= this.dsX;
        var spr4: HSpriteBE = this.spr;
        spr4.scaleY *= this.dsY;
        if (!this.cd.has("alive")) {
            var spr5: HSpriteBE = this.spr;
            spr5.a -= (this.quickKill ? 0.02 : 0.002);
            var flag: Bool;
            if (!(0.0 >= this.spr.a)) {
                var sprScaleX: Float;
                sprScaleX = this.spr.scaleX;
                flag = (sprScaleX < 0.0 ? -sprScaleX : sprScaleX) <= 0.03;
            } else {
                flag = true;
            }
            var flag2: Bool;
            if (!flag) {
                var sprScaleY: Float;
                sprScaleY = this.spr.scaleY;
                flag2 = (sprScaleY < 0.0 ? -sprScaleY : sprScaleY) <= 0.03;
            } else {
                flag2 = true;
            }
            if (flag2) {
                this.dispose();
            }
        }
    }
}
