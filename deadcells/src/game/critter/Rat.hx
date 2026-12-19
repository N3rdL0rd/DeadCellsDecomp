// This file has been completely decompiled.
package critter;

import level.LevelMap;
import level.Platform;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.SpritePivot;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import Critter;
class Rat extends Critter {
    public var spd: Float;
    public var foe: Entity;
    public var fleeDist2: Float;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
    }

    public override function init(): Void {
        super.init();
        this.spd = 1.0;
        this.frict = 0.65;
        this.scale = 0.75 + Math.random() * 0.25;
        this.xr = 0.1 + Math.random() * 0.8;
        this.fleeDist2 = 2.0 + Math.random() * 2.0;
        var fleeDist22: Float = this.fleeDist2;
        var fleeDist23: Float = this.fleeDist2;
        this.fleeDist2 = fleeDist22 * fleeDist23;
        var spr2: HSpriteBE = this.spr;
        if (spr2._animManager == null) {
            spr2._animManager = new AnimManager(spr2);
            if (spr2.batch != null) {
                spr2.batch.hasUpdate = true;
            }
            if (spr2.onAnimManAlloc != null) {
                spr2.onAnimManAlloc(spr2._animManager);
            }
        }
        spr2._animManager.registerStateAnim("critterRatRun", 3, null, function(): Bool {
        var spr5: Int;
        if (!this.cd.fastCheck.exists(373293056)) {
            var levelMap: LevelMap = this.level.map;
            var arg0Cx: Int = this.cx;
            var arg0Cy: Int = this.cy;
            if (arg0Cx >= 0 && arg0Cx < levelMap.wid && arg0Cy >= 0 && arg0Cy < levelMap.hei) {
                spr5 = levelMap.collisions[arg0Cx + arg0Cy * levelMap.wid];
            } else {
                return true;
            }
            return spr5 & 1 != 0;
        }
        return true;
    });
        var spr3: HSpriteBE = this.spr;
        if (spr3._animManager == null) {
            spr3._animManager = new AnimManager(spr3);
            if (spr3.batch != null) {
                spr3.batch.hasUpdate = true;
            }
            if (spr3.onAnimManAlloc != null) {
                spr3.onAnimManAlloc(spr3._animManager);
            }
        }
        spr3._animManager.registerStateAnim("critterRatSitBack", 2, null, () -> this.cd.fastCheck.exists(348127232));
        var spr4: HSpriteBE = this.spr;
        if (spr4._animManager == null) {
            spr4._animManager = new AnimManager(spr4);
            if (spr4.batch != null) {
                spr4.batch.hasUpdate = true;
            }
            if (spr4.onAnimManAlloc != null) {
                spr4.onAnimManAlloc(spr4._animManager);
            }
        }
        spr4._animManager.registerStateAnim("critterRatSit", 1, null, () -> this.cd.fastCheck.exists(377487360));
        var spr5: HSpriteBE = this.spr;
        if (spr5._animManager == null) {
            spr5._animManager = new AnimManager(spr5);
            if (spr5.batch != null) {
                spr5.batch.hasUpdate = true;
            }
            if (spr5.onAnimManAlloc != null) {
                spr5.onAnimManAlloc(spr5._animManager);
            }
        }
        spr5._animManager.registerStateAnim("critterRatRun", 0, null, null);
        var spr6: HSpriteBE = this.spr;
        if (spr6._animManager == null) {
            spr6._animManager = new AnimManager(spr6);
            if (spr6.batch != null) {
                spr6.batch.hasUpdate = true;
            }
            if (spr6.onAnimManAlloc != null) {
                spr6.onAnimManAlloc(spr6._animManager);
            }
        }
        var var122: AnimManager = spr6._animManager;
        var var26: Array<String> = ["critterRatSit", "critterRatSitBack"];
        var var135_src = ["critterRatRun"];
        for (var135 in var135_src) {
            for (var31 in var26) {
                var122.registerTransition(var135, var31, "critterRatTransition", 1.0, false, null);
            }
        }
        var spr10: HSpriteBE = this.spr;
        if (spr10._animManager == null) {
            spr10._animManager = new AnimManager(spr10);
            if (spr10.batch != null) {
                spr10.batch.hasUpdate = true;
            }
            if (spr10.onAnimManAlloc != null) {
                spr10.onAnimManAlloc(spr10._animManager);
            }
        }
        spr10._animManager.registerTransition("critterRatSit", "critterRatRun", "critterRatTransition", null, null, null);
        var spr7: HSpriteBE = this.spr;
        if (spr7._animManager == null) {
            spr7._animManager = new AnimManager(spr7);
            if (spr7.batch != null) {
                spr7.batch.hasUpdate = true;
            }
            if (spr7.onAnimManAlloc != null) {
                spr7.onAnimManAlloc(spr7._animManager);
            }
        }
        spr7._animManager.registerTransition("critterRatSitBack", "critterRatRun", "critterRatTransition", null, null, null);
        var spr8: HSpriteBE = this.spr;
        if (spr8._animManager == null) {
            spr8._animManager = new AnimManager(spr8);
            if (spr8.batch != null) {
                spr8.batch.hasUpdate = true;
            }
            if (spr8.onAnimManAlloc != null) {
                spr8.onAnimManAlloc(spr8._animManager);
            }
        }
        spr8._animManager.stopWithStateAnims();
        var spr9: HSpriteBE = this.spr;
        var pivot2: SpritePivot = spr9.pivot;
        pivot2.centerFactorX = 0.5;
        pivot2.centerFactorY = 1.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        spr9.updateTile();
        var spr11: HSpriteBE = this.spr;
        var var195: Float = 16777215 >>> 16;
        var var201: Float = var195 + ((0 >>> 16) - var195) * 1.0;
        spr11.r = Std.int((var201 > 0.0 ? var201 + 0.5 : (var201 < 0.0 ? var201 - 0.5 : 0.0))) / 255.0;
        var var215: Float = 16777215 >>> 8 & 255;
        var var223: Float = var215 + ((0 >>> 8 & 255) - var215) * 1.0;
        spr11.g = Std.int((var223 > 0.0 ? var223 + 0.5 : (var223 < 0.0 ? var223 - 0.5 : 0.0))) / 255.0;
        var var235: Float = 16777215 & 255;
        var var241: Float = var235 + ((0 & 255) - var235) * 1.0;
        spr11.b = Std.int((var241 > 0.0 ? var241 + 0.5 : (var241 < 0.0 ? var241 - 0.5 : 0.0))) / 255.0;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.dx != 0.0) {
            var spr2: HSpriteBE = this.spr;
            spr2.y -= 1.0 + Math.random();
        }
        var levelMap: LevelMap = this.level.map;
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        if (cx2 < 0 || cx2 >= levelMap.wid || cy2 < 0 || cy2 >= levelMap.hei || levelMap.collisions[cx2 + cy2 * levelMap.wid] & 1 != 0) {
            var spr3: HSpriteBE = this.spr;
            spr3.y += 1.0;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var var9: Bool;
        if (this.yr == 1.0) {
            var levelMap: LevelMap = this.level.map;
            var cx2: Int = this.cx;
            var var45: Int = this.cy + 1;
            var9 = cx2 < 0 || cx2 >= levelMap.wid || var45 < 0 || var45 >= levelMap.hei || levelMap.collisions[cx2 + var45 * levelMap.wid] & 1 != 0;
        } else {
            var9 = false;
        }
        if (!var9 || this.dy != 0.0) {
            var y: Int = this.cy + 1;
            while (true) {
                var level2: pr.Level;
                level2 = this.level;
                var levelMap3: LevelMap;
                levelMap3 = this.level.map;
                var cx3: Int;
                cx3 = this.cx;
                var var67: Int;
                var67 = y + 1;
                var var83: Bool;
                if (cx3 >= 0 && cx3 < levelMap3.wid && y + 1 >= 0 && y + 1 < levelMap3.hei) {
                    var wid2: Int;
                    wid2 = levelMap3.wid;
                    var83 = levelMap3.collisions[cx3 + var67 * levelMap3.wid] & 1 != 0;
                } else {
                    var83 = true;
                }
                var var91: Bool;
                if (!var83) {
                    var level3: pr.Level;
                    level3 = this.level;
                    var levelMap2: LevelMap;
                    levelMap2 = this.level.map;
                    var cx4: Int;
                    cx4 = this.cx;
                    var91 = cx4 >= 0 && cx4 < levelMap2.wid && y >= 0 && y < levelMap2.hei;
                } else {
                    var91 = false;
                }
                if (!var91) {
                    break;
                }
                y++;
            }
            var levelMap4: LevelMap = this.level.map;
            if (this.cx >= 0 && this.cx < levelMap4.wid && y >= 0 && y < levelMap4.hei) {
                super.relocate(this.cx, y);
            } else {
                super.dispose();
                return;
            }
        }
        var var144: Bool;
        if (!this.cd.fastCheck.exists(381681664)) {
            var cd2: Cooldown = this.cd;
            var var105: Float = 0.1 * this.cd.baseFps;
            var var109: Bool;
            if (cd2.fastCheck.exists(385875968)) {
                var109 = true;
            } else {
                var var112: Float;
                cd2._setCd(385875968, var105, false, null);
                var109 = false;
            }
            var144 = !var109;
        } else {
            var144 = false;
        }
        if (var144) {
            for (e in this.level.teamHero.members) {
                var cx5: Int;
                cx5 = this.cx;
                var cx6: Float;
                cx6 = this.cx;
                var xr2: Float;
                xr2 = this.xr;
                var var155: Float;
                var155 = cx6 + this.xr;
                var cy2: Int;
                cy2 = this.cy;
                var cy3: Float;
                cy3 = this.cy;
                var yr2: Float;
                yr2 = this.yr;
                var var159: Float;
                var159 = cy3 + this.yr;
                var radius2: Float;
                radius2 = this.radius;
                var var163: Float;
                var163 = var159 - this.radius / 24.0;
                var eCx: Int;
                eCx = e.cx;
                var eCx2: Float;
                eCx2 = e.cx;
                var eXr: Float;
                eXr = e.xr;
                var var167: Float;
                var167 = eCx2 + e.xr;
                var eCy: Int;
                eCy = e.cy;
                var eCy2: Float;
                eCy2 = e.cy;
                var eYr: Float;
                eYr = e.yr;
                var var170: Float;
                var170 = eCy2 + e.yr;
                var eHei: Float;
                eHei = e.hei;
                var var175: Float;
                var175 = var170 - 0.5 * e.hei / 24.0;
                if (this.fleeDist2 >= (var155 - var167) * (var155 - var167) + (var163 - var175) * (var163 - var175) && e.canBeDetected()) {
                    var d: Float;
                    d = 0.5 + Math.random() * 0.6000000000000001;
                    this.foe = e;
                    var cd3: Cooldown;
                    cd3 = this.cd;
                    var cd4: Cooldown;
                    cd4 = this.cd;
                    var var196: Float;
                    cd3._setCd(373293056, d * this.cd.baseFps, false, null);
                    var cd5: Cooldown;
                    cd5 = this.cd;
                    var cd6: Cooldown;
                    cd6 = this.cd;
                    var var244: Float;
                    var244 = Math.ffloor(d * this.cd.baseFps * 1000.0) / 1000.0;
                    var var247: CdInst;
                    var247 = cd5._getCdObject(381681664);
                    if (var247 == null || var244 >= var247.frames) {
                        if (var244 <= 0.0) {
                            if (var247 != null) {
                                var cdList3: Array<CdInst>;
                                cdList3 = cast cd5.cdList;
                                cd5.cdList.remove(var247);
                                var247.frames = 0.0;
                                var247.cb = null;
                                cd5.fastCheck.remove(var247.k);
                            }
                        } else {
                            cd5.fastCheck.set(381681664, true);
                            if (var247 != null) {
                                var247.frames = var244;
                            } else {
                                cd5.cdList.push(new CdInst(381681664, var244));
                            }
                        }
                        if (null != null) {
                            if (var244 <= 0.0) {
                                (null : () -> Dynamic)();
                            } else {
                                var var267: CdInst;
                                var267 = cd5._getCdObject(381681664);
                                if (var267 == null) {
                                    throw 'cannot bind onComplete(${381681664}): cooldown ${381681664} isn\'t running';
                                }
                                var267.cb = null;
                            }
                        }
                    }
                    var foe2: Entity;
                    foe2 = this.foe;
                    var cx7: Int;
                    cx7 = foe2.cx;
                    var cx8: Float;
                    cx8 = foe2.cx;
                    var xr3: Float;
                    xr3 = foe2.xr;
                    var var286: Float;
                    var286 = cx8 + foe2.xr;
                    var cx9: Int;
                    cx9 = this.cx;
                    var cx10: Float;
                    cx10 = this.cx;
                    var xr4: Float;
                    xr4 = this.xr;
                    var var296: Int;
                    var296 = -((cx10 + this.xr) * 24.0 < var286 * 24.0 ? 1 : -1);
                    var var298: Int;
                    if (var296 > 0) {
                        var298 = 1;
                    } else {
                        if (var296 < 0) {
                            var298 = -1;
                        } else {
                            var298 = this.dir;
                        }
                    }
                    this.dir = var298;
                    this.spd = 1.0 + Math.random() * 0.19999999999999996;
                    var var318: Bool;
                    if (this.pf != null) {
                        var pf2: Platform;
                        pf2 = this.pf;
                        var cx11: Int;
                        cx11 = this.cx;
                        var var310: Int;
                        if (this.dir == -1) {
                            var310 = cx11 - pf2.left;
                        } else {
                            var wid3: Int;
                            wid3 = pf2.wid;
                            var310 = pf2.left + pf2.wid - 1 - cx11;
                        }
                        var318 = var310 <= 2.5;
                    } else {
                        var318 = false;
                    }
                    if (var318) {
                        var dir2: Int;
                        dir2 = this.dir;
                        var var321: Int;
                        if (dir2 > 0) {
                            var321 = 1;
                        } else {
                            if (dir2 < 0) {
                                var321 = -1;
                            } else {
                                var321 = this.dir;
                            }
                        }
                        this.dir = var321;
                        var cd7: Cooldown;
                        cd7 = this.cd;
                        var cd8: Cooldown;
                        cd8 = this.cd;
                        var var333: Float;
                        cd7._setCd(381681664, 1.5 * this.cd.baseFps, false, null);
                    }
                    break;
                }
            }
        }
        if (this.cd.fastCheck.exists(373293056)) {
            this.dx += 0.04 * this.dir * this.spd * (this.cd.fastCheck.exists(381681664) ? 1.6 : 1.0);
            var var408: Bool;
            if (this.cd.fastCheck.exists(381681664) && this.pf != null) {
                var pf3: Platform;
                pf3 = this.pf;
                var cx12: Int;
                cx12 = this.cx;
                var var401: Int = (this.dir == -1 ? cx12 - pf3.left : pf3.left + pf3.wid - 1 - cx12);
                var408 = var401 <= 1;
            } else {
                var408 = false;
            }
            if (var408) {
                var var411: Int;
                var411 = this.dir * -1;
                var var413: Int;
                if (var411 > 0) {
                    var413 = 1;
                } else {
                    if (var411 < 0) {
                        var413 = -1;
                    } else {
                        var413 = this.dir;
                    }
                }
                this.dir = var413;
            } else {
                var var43: Bool;
                if (this.pf != null) {
                    var pf4: Platform;
                    pf4 = this.pf;
                    var cx13: Int;
                    cx13 = this.cx;
                    var var421: Int = (this.dir == -1 ? cx13 - pf4.left : pf4.left + pf4.wid - 1 - cx13);
                    var43 = var421 == 0;
                } else {
                    var43 = false;
                }
                if (var43) {
                    var var430: Int;
                    var430 = this.dir * -1;
                    var var432: Int;
                    if (var430 > 0) {
                        var432 = 1;
                    } else {
                        if (var430 < 0) {
                            var432 = -1;
                        } else {
                            var432 = this.dir;
                        }
                    }
                    this.dir = var432;
                    var cd9: Cooldown;
                    cd9 = this.cd;
                    for (var439 in cd9.cdList) {
                        if (var439.k == 373293056) {
                            var cdList5: Array<CdInst>;
                            cdList5 = cast cd9.cdList;
                            cd9.cdList.remove(var439);
                            var439.frames = 0.0;
                            var439.cb = null;
                            var k2: Int;
                            k2 = var439.k;
                            cd9.fastCheck.remove(var439.k);
                            break;
                        }
                    }
                } else {
                    if (!this.cd.fastCheck.exists(335544320)) {
                        var var457: Int;
                        var457 = this.dir * -1;
                        var var459: Int;
                        if (var457 > 0) {
                            var459 = 1;
                        } else {
                            if (var457 < 0) {
                                var459 = -1;
                            } else {
                                var459 = this.dir;
                            }
                        }
                        this.dir = var459;
                        var cd10: Cooldown;
                        cd10 = this.cd;
                        var var475: Float;
                        cd10._setCd(335544320, (2.0 + Math.random() * 4.0) * this.cd.baseFps, false, null);
                    }
                }
            }
        } else {
            if (!this.cd.fastCheck.exists(360710144)) {
                var cd11: Cooldown;
                cd11 = this.cd;
                var var533: Float;
                cd11._setCd(348127232, (0.3 + Math.random() * 0.3) * this.cd.baseFps, false, null);
                var cd12: Cooldown;
                cd12 = this.cd;
                var cd13: Cooldown;
                cd13 = this.cd;
                var var576: CdInst;
                var576 = this.cd._getCdObject(348127232);
                var var577: Float = (var576 == null ? 0.0 : var576.frames);
                var var594: Float;
                cd12._setCd(360710144, (var577 / this.cd.baseFps + (0.5 + Math.random() * 2.0)) * cd13.baseFps, false, null);
            }
            if (!this.cd.fastCheck.exists(390070272)) {
                var cd14: Cooldown;
                cd14 = this.cd;
                var var651: Float;
                cd14._setCd(377487360, (0.5 + Math.random() * 1.5) * this.cd.baseFps, false, null);
                var cd15: Cooldown;
                cd15 = this.cd;
                var cd16: Cooldown;
                cd16 = this.cd;
                var var695: CdInst;
                var695 = this.cd._getCdObject(377487360);
                var var696: Float = (var695 == null ? 0.0 : var695.frames);
                var var711: Float;
                cd15._setCd(390070272, (var696 / this.cd.baseFps + Math.random() * 0.6) * cd16.baseFps, false, null);
            }
            if (!this.cd.fastCheck.exists(54525952)) {
                this.spd = 0.6 + Math.random() * 0.7000000000000001;
                var cd17: Cooldown;
                cd17 = this.cd;
                var var774: Float;
                cd17._setCd(373293056, (0.1 + Math.random() * 1.0999999999999999) * this.cd.baseFps, false, null);
                var cd18: Cooldown;
                cd18 = this.cd;
                var cd19: Cooldown;
                cd19 = this.cd;
                var var818: CdInst;
                var818 = this.cd._getCdObject(373293056);
                var var819: Float = (var818 == null ? 0.0 : var818.frames);
                var var836: Float;
                cd18._setCd(54525952, (var819 / this.cd.baseFps + (0.4 + Math.random() * 5.1)) * cd19.baseFps, false, null);
                var cd20: Cooldown;
                cd20 = this.cd;
                var cd21: Cooldown;
                cd21 = this.cd;
                var var880: CdInst;
                var880 = this.cd._getCdObject(373293056);
                var var881: Float = (var880 == null ? 0.0 : var880.frames);
                var var896: Float;
                cd20._setCd(390070272, (var881 / this.cd.baseFps + Math.random() * 0.5) * cd21.baseFps, false, null);
            }
        }
    }
}
