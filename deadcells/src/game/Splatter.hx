// This file has been completely decompiled.

import libs.heaps.slib.AnimManager.SpriteLib;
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
        var var66: Float = dist / freq;
        var n: Int;
        if (var66 > 0.0) {
            var var70: Int = Std.int(var66 + 0.5);
            n = (var70 < var66 ? var70 + 1 : var70);
        } else {
            if (var66 < 0.0) {
                var var75: Int;
                var75 = Std.int(var66 - 0.5);
                n = (var75 < var66 ? var75 + 1 : var75);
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
                var eSpr: HSpriteBE;
                eSpr = e.spr;
                eSpr.scaleX *= (0.9 + Math.random() * 0.09999999999999998) * (0.9 + 0.1 * (1.0 - i / n));
                var eSpr2: HSpriteBE;
                eSpr2 = e.spr;
                eSpr2.scaleY *= (0.6 + Math.random() * 0.30000000000000004) * (0.8 + 0.2 * (1.0 - i / n));
                var eSpr3: HSpriteBE;
                eSpr3 = e.spr;
                eSpr3.a *= 0.7 + 0.3 * (1.0 - i / n);
                var var181: Float;
                var181 = Math.random() * 0.05 * (Std.random(2) * 2 - 1);
                e.spr.rotation = a + var181;
                var var199: Float;
                var199 = t * i / n + Math.random() * 0.01 * (Std.random(2) * 2 - 1);
                if (!(var199 < 0.0)) {
                    var eCd: Cooldown;
                    eCd = e.cd;
                    var var202: Float;
                    var202 = var199 * e.cd.baseFps;
                    var var36: (Void -> Void);
                    var36 = () -> e.spr.visible = true;
                    var var207: Float;
                    var207 = Math.ffloor(var202 * 1000.0) / 1000.0;
                    var var37: CdInst;
                    var37 = eCd._getCdObject(8388608);
                    if (var37 != null && var207 < var37.frames && false) {
                    } else {
                        if (var207 <= 0.0) {
                            if (var37 != null) {
                                eCd.cdList.remove(var37);
                                var37.frames = 0.0;
                                var37.cb = null;
                                eCd.fastCheck.remove(var37.k);
                            }
                        } else {
                            eCd.fastCheck.set(8388608, true);
                            if (var37 != null) {
                                var37.frames = var207;
                            } else {
                                eCd.cdList.push(new CdInst(8388608, var207));
                            }
                        }
                        if (var36 != null) {
                            if (var207 <= 0.0) {
                                e.spr.visible = true;
                            } else {
                                var var227: CdInst;
                                var227 = eCd._getCdObject(8388608);
                                if (var227 == null) {
                                    throw 'cannot bind onComplete(${8388608}): cooldown ${8388608} isn\'t running';
                                }
                                var227.cb = var36;
                            }
                        }
                    }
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
        var var66: Float = dist / freq;
        var n: Int;
        if (var66 > 0.0) {
            var var70: Int = Std.int(var66 + 0.5);
            n = (var70 < var66 ? var70 + 1 : var70);
        } else {
            if (var66 < 0.0) {
                var var75: Int;
                var75 = Std.int(var66 - 0.5);
                n = (var75 < var66 ? var75 + 1 : var75);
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
                var eSpr: HSpriteBE;
                eSpr = e.spr;
                eSpr.scaleX *= (0.6 + Math.random() * 0.20000000000000007) * (0.5 + 0.5 * (1.0 - i / n));
                var eSpr2: HSpriteBE;
                eSpr2 = e.spr;
                eSpr2.scaleY *= (0.3 + Math.random() * 0.2) * (0.5 + 0.5 * (1.0 - i / n));
                var eSpr3: HSpriteBE;
                eSpr3 = e.spr;
                eSpr3.a *= 0.7 + 0.3 * (1.0 - i / n);
                var var183: Float;
                var183 = Math.random() * 0.05 * (Std.random(2) * 2 - 1);
                e.spr.rotation = a + var183;
                var var201: Float;
                var201 = t * i / n + Math.random() * 0.01 * (Std.random(2) * 2 - 1);
                if (!(var201 < 0.0)) {
                    var eCd: Cooldown;
                    eCd = e.cd;
                    var var204: Float;
                    var204 = var201 * e.cd.baseFps;
                    var var36: (Void -> Void);
                    var36 = () -> e.spr.visible = true;
                    var var209: Float;
                    var209 = Math.ffloor(var204 * 1000.0) / 1000.0;
                    var var37: CdInst;
                    var37 = eCd._getCdObject(8388608);
                    if (var37 != null && var209 < var37.frames && false) {
                    } else {
                        if (var209 <= 0.0) {
                            if (var37 != null) {
                                eCd.cdList.remove(var37);
                                var37.frames = 0.0;
                                var37.cb = null;
                                eCd.fastCheck.remove(var37.k);
                            }
                        } else {
                            eCd.fastCheck.set(8388608, true);
                            if (var37 != null) {
                                var37.frames = var209;
                            } else {
                                eCd.cdList.push(new CdInst(8388608, var209));
                            }
                        }
                        if (var36 != null) {
                            if (var209 <= 0.0) {
                                e.spr.visible = true;
                            } else {
                                var var229: CdInst;
                                var229 = eCd._getCdObject(8388608);
                                if (var229 == null) {
                                    throw 'cannot bind onComplete(${8388608}): cooldown ${8388608} isn\'t running';
                                }
                                var229.cb = var36;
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
        var var50: Float = (3.0 + Math.random()) * e.hei / 24.0;
        var n: Int = Std.int((var50 > 0.0 ? var50 + 0.5 : (var50 < 0.0 ? var50 - 0.5 : 0.0)));
        var a: Float;
        var d: Float;
        for (i in 0...n) {
            a = 6.28 * i / n;
            d = 7.0 + Math.random() * 5.0;
            var var19: pr.Level;
            var19 = e._level;
            var var68: Float;
            var68 = (e.cx + e.xr) * 24.0 + Math.cos(a) * d;
            var var76: Float;
            var76 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
            var var77: Float;
            var77 = Math.sin(a);
            var var79: Float;
            var79 = e.hei * 0.5;
            var e1: Splatter;
            e1 = Splatter.create(var19, "bloodSplatter", var68, var76 + var77 * (d + Math.random() * var79), null);
            if (e1 != null) {
                var var83: Float;
                var83 = Math.random() * 6.28;
                e1.spr.rotation = var83;
                var e1Spr: HSpriteBE;
                e1Spr = e1.spr;
                var var88: Float;
                var88 = Math.random() * 0.5;
                e1Spr.scaleX = e1Spr.scaleY = 1.0 + var88;
                var var92: Float;
                var92 = Math.random() * 0.05;
                if (!(var92 < 0.0)) {
                    var e1Cd: Cooldown;
                    e1Cd = e1.cd;
                    var var95: Float;
                    var95 = var92 * e1.cd.baseFps;
                    var var33: (Void -> Void);
                    var33 = () -> e1.spr.visible = true;
                    var var100: Float;
                    var100 = Math.ffloor(var95 * 1000.0) / 1000.0;
                    var var34: CdInst;
                    var34 = e1Cd._getCdObject(8388608);
                    if (var34 != null && var100 < var34.frames && false) {
                    } else {
                        if (var100 <= 0.0) {
                            if (var34 != null) {
                                e1Cd.cdList.remove(var34);
                                var34.frames = 0.0;
                                var34.cb = null;
                                e1Cd.fastCheck.remove(var34.k);
                            }
                        } else {
                            e1Cd.fastCheck.set(8388608, true);
                            if (var34 != null) {
                                var34.frames = var100;
                            } else {
                                e1Cd.cdList.push(new CdInst(8388608, var100));
                            }
                        }
                        if (var33 != null) {
                            if (var100 <= 0.0) {
                                e1.spr.visible = true;
                            } else {
                                var var120: CdInst;
                                var120 = e1Cd._getCdObject(8388608);
                                if (var120 == null) {
                                    throw 'cannot bind onComplete(${8388608}): cooldown ${8388608} isn\'t running';
                                }
                                var120.cb = var33;
                            }
                        }
                    }
                    e1.spr.visible = false;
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
                var var180: Float;
                var180 = Math.random() * 0.3 * (Std.random(2) * 2 - 1);
                e2.spr.rotation = a + var180;
                var e2Spr: HSpriteBE;
                e2Spr = e2.spr;
                var var187: Float;
                var187 = Math.random() * 0.4;
                e2Spr.scaleX = e2Spr.scaleY = 0.6 + var187;
                var var191: Float;
                var191 = Math.random() * 0.25;
                if (!(var191 < 0.0)) {
                    var e2Cd: Cooldown;
                    e2Cd = e2.cd;
                    var var196: Float;
                    var196 = var191 * e2.cd.baseFps;
                    var var197: (Void -> Void);
                    var197 = () -> e2.spr.visible = true;
                    var var202: Float;
                    var202 = Math.ffloor(var196 * 1000.0) / 1000.0;
                    var var205: CdInst;
                    var205 = e2Cd._getCdObject(8388608);
                    if (var205 != null && var202 < var205.frames && false) {
                    } else {
                        if (var202 <= 0.0) {
                            if (var205 != null) {
                                e2Cd.cdList.remove(var205);
                                var205.frames = 0.0;
                                var205.cb = null;
                                e2Cd.fastCheck.remove(var205.k);
                            }
                        } else {
                            e2Cd.fastCheck.set(8388608, true);
                            if (var205 != null) {
                                var205.frames = var202;
                            } else {
                                e2Cd.cdList.push(new CdInst(8388608, var202));
                            }
                        }
                        if (var197 != null) {
                            if (var202 <= 0.0) {
                                e2.spr.visible = true;
                            } else {
                                var var228: CdInst;
                                var228 = e2Cd._getCdObject(8388608);
                                if (var228 == null) {
                                    throw 'cannot bind onComplete(${8388608}): cooldown ${8388608} isn\'t running';
                                }
                                var228.cb = var197;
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
            var var67: Float = Math.random() * 6.28;
            s.spr.rotation = var67;
            var sSpr: HSpriteBE = s.spr;
            var var72: Float = Math.random() * 0.19999999999999996;
            sSpr.scaleX = sSpr.scaleY = 0.5 + var72;
        }
        s = Splatter.create(e._level, "bloodDots", x, y, null);
        if (s != null) {
            var var79: Float = Math.random() * 6.28;
            s.spr.rotation = var79;
            var sSpr2: HSpriteBE = s.spr;
            var var85: Float = Math.random() * 0.30000000000000004;
            sSpr2.scaleX = sSpr2.scaleY = 0.7 + var85;
            var var91: Float = 0.2 + Math.random() * 0.09999999999999998;
            if (!(var91 < 0.0)) {
                var sCd: Cooldown;
                sCd = s.cd;
                var var94: Float;
                var94 = var91 * s.cd.baseFps;
                var var25: (Void -> Void);
                var25 = () -> s.spr.visible = true;
                var var98: Float;
                var98 = Math.ffloor(var94 * 1000.0) / 1000.0;
                var var27: CdInst;
                var27 = sCd._getCdObject(8388608);
                if (var27 != null && var98 < var27.frames && false) {
                } else {
                    if (var98 <= 0.0) {
                        if (var27 != null) {
                            sCd.cdList.remove(var27);
                            var27.frames = 0.0;
                            var27.cb = null;
                            sCd.fastCheck.remove(var27.k);
                        }
                    } else {
                        sCd.fastCheck.set(8388608, true);
                        if (var27 != null) {
                            var27.frames = var98;
                        } else {
                            sCd.cdList.push(new CdInst(8388608, var98));
                        }
                    }
                    if (var25 != null) {
                        if (var98 <= 0.0) {
                            s.spr.visible = true;
                        } else {
                            var var118: CdInst;
                            var118 = sCd._getCdObject(8388608);
                            if (var118 == null) {
                                throw 'cannot bind onComplete(${8388608}): cooldown ${8388608} isn\'t running';
                            }
                            var118.cb = var25;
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
            var var67: Float = Math.random() * 6.28;
            s.spr.rotation = var67;
            var sSpr: HSpriteBE = s.spr;
            var var72: Float = Math.random() * 0.19999999999999996;
            sSpr.scaleX = sSpr.scaleY = 0.8 + var72;
        }
        s = Splatter.create(e._level, "bloodDots", x, y, null);
        if (s != null) {
            var var79: Float = Math.random() * 6.28;
            s.spr.rotation = var79;
            var sSpr2: HSpriteBE = s.spr;
            var var85: Float = Math.random() * 0.3999999999999999;
            sSpr2.scaleX = sSpr2.scaleY = 0.8 + var85;
            var var91: Float = 0.2 + Math.random() * 0.09999999999999998;
            if (!(var91 < 0.0)) {
                var sCd: Cooldown;
                sCd = s.cd;
                var var94: Float;
                var94 = var91 * s.cd.baseFps;
                var var25: (Void -> Void);
                var25 = () -> s.spr.visible = true;
                var var98: Float;
                var98 = Math.ffloor(var94 * 1000.0) / 1000.0;
                var var27: CdInst;
                var27 = sCd._getCdObject(8388608);
                if (var27 != null && var98 < var27.frames && false) {
                } else {
                    if (var98 <= 0.0) {
                        if (var27 != null) {
                            sCd.cdList.remove(var27);
                            var27.frames = 0.0;
                            var27.cb = null;
                            sCd.fastCheck.remove(var27.k);
                        }
                    } else {
                        sCd.fastCheck.set(8388608, true);
                        if (var27 != null) {
                            var27.frames = var98;
                        } else {
                            sCd.cdList.push(new CdInst(8388608, var98));
                        }
                    }
                    if (var25 != null) {
                        if (var98 <= 0.0) {
                            s.spr.visible = true;
                        } else {
                            var var118: CdInst;
                            var118 = sCd._getCdObject(8388608);
                            if (var118 == null) {
                                throw 'cannot bind onComplete(${8388608}): cooldown ${8388608} isn\'t running';
                            }
                            var118.cb = var25;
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
        if (k == null || 0 < 0 || !assetsGameElements.groups.exists(k) || (assetsGameElements.groups.get(k) : LibGroup).frames.length <= 0) {
            throw "Unknown group " + k;
        }
        var var69: LibGroup;
        if (k == null) {
            var69 = assetsGameElements.currentGroup;
        } else {
            var69 = assetsGameElements.groups.get(k);
        }
        var tFrame: Int = (null == null ? Std.random : null)(var69.frames.length);
        this.spr = null;
        var var81: Bool;
        if (Main.ME != null && Main.ME.options.noBlood == false) {
            var81 = false;
        } else {
            var assetsGameElements2: SpriteLib = Assets.gameElements;
            var var78: String = k + "_noblood";
            if (var78 != null && tFrame >= 0 && assetsGameElements2.groups.exists(var78)) {
                var get2: LibGroup;
                get2 = assetsGameElements2.groups.get(var78);
                var81 = tFrame < get2.frames.length && get2.frames[tFrame] != null;
            } else {
                var81 = false;
            }
        }
        if (var81) {
            var assetsGameElements3: SpriteLib = Assets.gameElements;
            var curLevelSbSplatters: HSpriteBatch = pr.Game.ME.curLevel.sbSplatters;
            var var37: Null<Int> = tFrame;
            if (var37 == null) {
                var37 = 0;
            }
            if (curLevelSbSplatters.tile.isDisposed() && assetsGameElements3.pages.length == 1) {
                curLevelSbSplatters.tile.setTexture(assetsGameElements3.pages[0].innerTex);
            }
            var hSpriteBE: HSpriteBE = new HSpriteBE(curLevelSbSplatters, assetsGameElements3, k + "_noblood", var37);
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
            var var117: Null<Int> = tFrame;
            if (var117 == null) {
                var117 = 0;
            }
            if (curLevelSbSplatters2.tile.isDisposed() && assetsGameElements4.pages.length == 1) {
                curLevelSbSplatters2.tile.setTexture(assetsGameElements4.pages[0].innerTex);
            }
            var hSpriteBE2: HSpriteBE = new HSpriteBE(curLevelSbSplatters2, assetsGameElements4, k, var117);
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
        var var147: Int = cast(col, Int);
        var var47: Float = 16777215 >>> 16;
        var var48: Float = var47 + ((var147 >>> 16) - var47) * 1.0;
        spr3.r = Std.int((var48 > 0.0 ? var48 + 0.5 : (var48 < 0.0 ? var48 - 0.5 : 0.0))) / 255.0;
        var var167: Float = 16777215 >>> 8 & 255;
        var var174: Float = var167 + ((var147 >>> 8 & 255) - var167) * 1.0;
        spr3.g = Std.int((var174 > 0.0 ? var174 + 0.5 : (var174 < 0.0 ? var174 - 0.5 : 0.0))) / 255.0;
        var var186: Float = 16777215 & 255;
        var var191: Float = var186 + ((var147 & 255) - var186) * 1.0;
        spr3.b = Std.int((var191 > 0.0 ? var191 + 0.5 : (var191 < 0.0 ? var191 - 0.5 : 0.0))) / 255.0;
        var var204: Float = 0.8 + Math.random() * 0.3999999999999999;
        this.spr.scaleX = var204;
        var var210: Float = 0.8 + Math.random() * 0.3999999999999999;
        this.spr.scaleY = var210;
        var spr4: HSpriteBE = this.spr;
        spr4.x = x;
        spr4.y = y;
        this.dy = Math.random() * 0.04;
        this.dsX = 0.9985 + Math.random() * 0.0014999999999999458;
        this.dsY = 0.9985 + Math.random() * 0.0014999999999999458;
        var cd2: Cooldown = this.cd;
        var var238: Float = Math.ffloor((2.0 + Math.random() * 2.0) * this.cd.baseFps * 1000.0) / 1000.0;
        var var57: CdInst = cd2._getCdObject(4194304);
        if (var57 != null && var238 < var57.frames && false) {
        } else {
            if (var238 <= 0.0) {
                if (var57 != null) {
                    cd2.cdList.remove(var57);
                    var57.frames = 0.0;
                    var57.cb = null;
                    cd2.fastCheck.remove(var57.k);
                }
            } else {
                cd2.fastCheck.set(4194304, true);
                if (var57 != null) {
                    var57.frames = var238;
                } else {
                    cd2.cdList.push(new CdInst(4194304, var238));
                }
            }
            if (null != null) {
                if (var238 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var var258: CdInst;
                    var258 = cd2._getCdObject(4194304);
                    if (var258 == null) {
                        throw 'cannot bind onComplete(${4194304}): cooldown ${4194304} isn\'t running';
                    }
                    var258.cb = null;
                }
            }
        }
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
        if (this.cd.fastCheck.exists(8388608)) {
            return;
        }
        var spr2: HSpriteBE = this.spr;
        spr2.y += this.dy;
        var spr3: HSpriteBE = this.spr;
        spr3.scaleX *= this.dsX;
        var spr4: HSpriteBE = this.spr;
        spr4.scaleY *= this.dsY;
        if (!this.cd.fastCheck.exists(4194304)) {
            var spr5: HSpriteBE = this.spr;
            spr5.a -= (this.quickKill ? 0.02 : 0.002);
            var var9: Bool;
            if (!(0.0 >= this.spr.a)) {
                var sprScaleX: Float;
                sprScaleX = this.spr.scaleX;
                var9 = (sprScaleX < 0.0 ? -sprScaleX : sprScaleX) <= 0.03;
            } else {
                var9 = true;
            }
            var var11: Bool;
            if (!var9) {
                var sprScaleY: Float;
                sprScaleY = this.spr.scaleY;
                var11 = (sprScaleY < 0.0 ? -sprScaleY : sprScaleY) <= 0.03;
            } else {
                var11 = true;
            }
            if (var11) {
                this.dispose();
            }
        }
    }
}
