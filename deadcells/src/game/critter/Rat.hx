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
                var112 = Math.ffloor(var105 * 1000.0) / 1000.0;
                var var24: CdInst;
                var24 = cd2._getCdObject(385875968);
                if (var24 != null && var112 < var24.frames && false) {
                } else {
                    if (var112 <= 0.0) {
                        if (var24 != null) {
                            cd2.cdList.remove(var24);
                            var24.frames = 0.0;
                            var24.cb = null;
                            cd2.fastCheck.remove(var24.k);
                        }
                    } else {
                        cd2.fastCheck.set(385875968, true);
                        if (var24 != null) {
                            var24.frames = var112;
                        } else {
                            cd2.cdList.push(new CdInst(385875968, var112));
                        }
                    }
                    if (null != null) {
                        if (var112 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var var131: CdInst;
                            var131 = cd2._getCdObject(385875968);
                            if (var131 == null) {
                                throw 'cannot bind onComplete(${385875968}): cooldown ${385875968} isn\'t running';
                            }
                            var131.cb = null;
                        }
                    }
                }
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
                    var196 = Math.ffloor(d * this.cd.baseFps * 1000.0) / 1000.0;
                    var var199: CdInst;
                    var199 = cd3._getCdObject(373293056);
                    if (var199 != null && var196 < var199.frames && false) {
                    } else {
                        if (var196 <= 0.0) {
                            if (var199 != null) {
                                var cdList2: Array<CdInst>;
                                cdList2 = cast cd3.cdList;
                                cd3.cdList.remove(var199);
                                var199.frames = 0.0;
                                var199.cb = null;
                                cd3.fastCheck.remove(var199.k);
                            }
                        } else {
                            cd3.fastCheck.set(373293056, true);
                            if (var199 != null) {
                                var199.frames = var196;
                            } else {
                                cd3.cdList.push(new CdInst(373293056, var196));
                            }
                        }
                        if (null != null) {
                            if (var196 <= 0.0) {
                                (null : () -> Dynamic)();
                            } else {
                                var var219: CdInst;
                                var219 = cd3._getCdObject(373293056);
                                if (var219 == null) {
                                    throw 'cannot bind onComplete(${373293056}): cooldown ${373293056} isn\'t running';
                                }
                                var219.cb = null;
                            }
                        }
                    }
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
                        var333 = Math.ffloor(1.5 * this.cd.baseFps * 1000.0) / 1000.0;
                        var var336: CdInst;
                        var336 = cd7._getCdObject(381681664);
                        if (var336 != null && var333 < var336.frames && false) {
                        } else {
                            if (var333 <= 0.0) {
                                if (var336 != null) {
                                    var cdList4: Array<CdInst>;
                                    cdList4 = cast cd7.cdList;
                                    cd7.cdList.remove(var336);
                                    var336.frames = 0.0;
                                    var336.cb = null;
                                    cd7.fastCheck.remove(var336.k);
                                }
                            } else {
                                cd7.fastCheck.set(381681664, true);
                                if (var336 != null) {
                                    var336.frames = var333;
                                } else {
                                    cd7.cdList.push(new CdInst(381681664, var333));
                                }
                            }
                            if (null != null) {
                                if (var333 <= 0.0) {
                                    (null : () -> Dynamic)();
                                } else {
                                    var var357: CdInst;
                                    var357 = cd7._getCdObject(381681664);
                                    if (var357 == null) {
                                        throw 'cannot bind onComplete(${381681664}): cooldown ${381681664} isn\'t running';
                                    }
                                    var357.cb = null;
                                }
                            }
                        }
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
                var var401: Int;
                if (this.dir == -1) {
                    var401 = cx12 - pf3.left;
                } else {
                    var401 = pf3.left + pf3.wid - 1 - cx12;
                }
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
                    var var421: Int;
                    if (this.dir == -1) {
                        var421 = cx13 - pf4.left;
                    } else {
                        var421 = pf4.left + pf4.wid - 1 - cx13;
                    }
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
                        var475 = Math.ffloor((2.0 + Math.random() * 4.0) * this.cd.baseFps * 1000.0) / 1000.0;
                        var var478: CdInst;
                        var478 = cd10._getCdObject(335544320);
                        if (var478 != null && var475 < var478.frames && false) {
                        } else {
                            if (var475 <= 0.0) {
                                if (var478 != null) {
                                    cd10.cdList.remove(var478);
                                    var478.frames = 0.0;
                                    var478.cb = null;
                                    cd10.fastCheck.remove(var478.k);
                                }
                            } else {
                                cd10.fastCheck.set(335544320, true);
                                if (var478 != null) {
                                    var478.frames = var475;
                                } else {
                                    cd10.cdList.push(new CdInst(335544320, var475));
                                }
                            }
                            if (null != null) {
                                if (var475 <= 0.0) {
                                    (null : () -> Dynamic)();
                                } else {
                                    var var499: CdInst;
                                    var499 = cd10._getCdObject(335544320);
                                    if (var499 == null) {
                                        throw 'cannot bind onComplete(${335544320}): cooldown ${335544320} isn\'t running';
                                    }
                                    var499.cb = null;
                                }
                            }
                        }
                    }
                }
            }
        } else {
            if (!this.cd.fastCheck.exists(360710144)) {
                var cd11: Cooldown;
                cd11 = this.cd;
                var var533: Float;
                var533 = Math.ffloor((0.3 + Math.random() * 0.3) * this.cd.baseFps * 1000.0) / 1000.0;
                var var536: CdInst;
                var536 = cd11._getCdObject(348127232);
                if (var536 != null && var533 < var536.frames && false) {
                } else {
                    if (var533 <= 0.0) {
                        if (var536 != null) {
                            cd11.cdList.remove(var536);
                            var536.frames = 0.0;
                            var536.cb = null;
                            cd11.fastCheck.remove(var536.k);
                        }
                    } else {
                        cd11.fastCheck.set(348127232, true);
                        if (var536 != null) {
                            var536.frames = var533;
                        } else {
                            cd11.cdList.push(new CdInst(348127232, var533));
                        }
                    }
                    if (null != null) {
                        if (var533 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var var557: CdInst;
                            var557 = cd11._getCdObject(348127232);
                            if (var557 == null) {
                                throw 'cannot bind onComplete(${348127232}): cooldown ${348127232} isn\'t running';
                            }
                            var557.cb = null;
                        }
                    }
                }
                var cd12: Cooldown;
                cd12 = this.cd;
                var cd13: Cooldown;
                cd13 = this.cd;
                var var576: CdInst;
                var576 = this.cd._getCdObject(348127232);
                var var577: Float;
                if (var576 == null) {
                    var577 = 0.0;
                } else {
                    var577 = var576.frames;
                }
                var var594: Float;
                var594 = Math.ffloor((var577 / this.cd.baseFps + (0.5 + Math.random() * 2.0)) * cd13.baseFps * 1000.0) / 1000.0;
                var var597: CdInst;
                var597 = cd12._getCdObject(360710144);
                if (var597 != null && var594 < var597.frames && false) {
                } else {
                    if (var594 <= 0.0) {
                        if (var597 != null) {
                            cd12.cdList.remove(var597);
                            var597.frames = 0.0;
                            var597.cb = null;
                            cd12.fastCheck.remove(var597.k);
                        }
                    } else {
                        cd12.fastCheck.set(360710144, true);
                        if (var597 != null) {
                            var597.frames = var594;
                        } else {
                            cd12.cdList.push(new CdInst(360710144, var594));
                        }
                    }
                    if (null != null) {
                        if (var594 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var var617: CdInst;
                            var617 = cd12._getCdObject(360710144);
                            if (var617 == null) {
                                throw 'cannot bind onComplete(${360710144}): cooldown ${360710144} isn\'t running';
                            }
                            var617.cb = null;
                        }
                    }
                }
            }
            if (!this.cd.fastCheck.exists(390070272)) {
                var cd14: Cooldown;
                cd14 = this.cd;
                var var651: Float;
                var651 = Math.ffloor((0.5 + Math.random() * 1.5) * this.cd.baseFps * 1000.0) / 1000.0;
                var var654: CdInst;
                var654 = cd14._getCdObject(377487360);
                if (var654 != null && var651 < var654.frames && false) {
                } else {
                    if (var651 <= 0.0) {
                        if (var654 != null) {
                            cd14.cdList.remove(var654);
                            var654.frames = 0.0;
                            var654.cb = null;
                            cd14.fastCheck.remove(var654.k);
                        }
                    } else {
                        cd14.fastCheck.set(377487360, true);
                        if (var654 != null) {
                            var654.frames = var651;
                        } else {
                            cd14.cdList.push(new CdInst(377487360, var651));
                        }
                    }
                    if (null != null) {
                        if (var651 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var var675: CdInst;
                            var675 = cd14._getCdObject(377487360);
                            if (var675 == null) {
                                throw 'cannot bind onComplete(${377487360}): cooldown ${377487360} isn\'t running';
                            }
                            var675.cb = null;
                        }
                    }
                }
                var cd15: Cooldown;
                cd15 = this.cd;
                var cd16: Cooldown;
                cd16 = this.cd;
                var var695: CdInst;
                var695 = this.cd._getCdObject(377487360);
                var var696: Float;
                if (var695 == null) {
                    var696 = 0.0;
                } else {
                    var696 = var695.frames;
                }
                var var711: Float;
                var711 = Math.ffloor((var696 / this.cd.baseFps + Math.random() * 0.6) * cd16.baseFps * 1000.0) / 1000.0;
                var var714: CdInst;
                var714 = cd15._getCdObject(390070272);
                if (var714 != null && var711 < var714.frames && false) {
                } else {
                    if (var711 <= 0.0) {
                        if (var714 != null) {
                            cd15.cdList.remove(var714);
                            var714.frames = 0.0;
                            var714.cb = null;
                            cd15.fastCheck.remove(var714.k);
                        }
                    } else {
                        cd15.fastCheck.set(390070272, true);
                        if (var714 != null) {
                            var714.frames = var711;
                        } else {
                            cd15.cdList.push(new CdInst(390070272, var711));
                        }
                    }
                    if (null != null) {
                        if (var711 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var var735: CdInst;
                            var735 = cd15._getCdObject(390070272);
                            if (var735 == null) {
                                throw 'cannot bind onComplete(${390070272}): cooldown ${390070272} isn\'t running';
                            }
                            var735.cb = null;
                        }
                    }
                }
            }
            if (!this.cd.fastCheck.exists(54525952)) {
                this.spd = 0.6 + Math.random() * 0.7000000000000001;
                var cd17: Cooldown;
                cd17 = this.cd;
                var var774: Float;
                var774 = Math.ffloor((0.1 + Math.random() * 1.0999999999999999) * this.cd.baseFps * 1000.0) / 1000.0;
                var var777: CdInst;
                var777 = cd17._getCdObject(373293056);
                if (var777 != null && var774 < var777.frames && false) {
                } else {
                    if (var774 <= 0.0) {
                        if (var777 != null) {
                            cd17.cdList.remove(var777);
                            var777.frames = 0.0;
                            var777.cb = null;
                            cd17.fastCheck.remove(var777.k);
                        }
                    } else {
                        cd17.fastCheck.set(373293056, true);
                        if (var777 != null) {
                            var777.frames = var774;
                        } else {
                            cd17.cdList.push(new CdInst(373293056, var774));
                        }
                    }
                    if (null != null) {
                        if (var774 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var var798: CdInst;
                            var798 = cd17._getCdObject(373293056);
                            if (var798 == null) {
                                throw 'cannot bind onComplete(${373293056}): cooldown ${373293056} isn\'t running';
                            }
                            var798.cb = null;
                        }
                    }
                }
                var cd18: Cooldown;
                cd18 = this.cd;
                var cd19: Cooldown;
                cd19 = this.cd;
                var var818: CdInst;
                var818 = this.cd._getCdObject(373293056);
                var var819: Float;
                if (var818 == null) {
                    var819 = 0.0;
                } else {
                    var819 = var818.frames;
                }
                var var836: Float;
                var836 = Math.ffloor((var819 / this.cd.baseFps + (0.4 + Math.random() * 5.1)) * cd19.baseFps * 1000.0) / 1000.0;
                var var839: CdInst;
                var839 = cd18._getCdObject(54525952);
                if (var839 != null && var836 < var839.frames && false) {
                } else {
                    if (var836 <= 0.0) {
                        if (var839 != null) {
                            cd18.cdList.remove(var839);
                            var839.frames = 0.0;
                            var839.cb = null;
                            cd18.fastCheck.remove(var839.k);
                        }
                    } else {
                        cd18.fastCheck.set(54525952, true);
                        if (var839 != null) {
                            var839.frames = var836;
                        } else {
                            cd18.cdList.push(new CdInst(54525952, var836));
                        }
                    }
                    if (null != null) {
                        if (var836 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var var860: CdInst;
                            var860 = cd18._getCdObject(54525952);
                            if (var860 == null) {
                                throw 'cannot bind onComplete(${54525952}): cooldown ${54525952} isn\'t running';
                            }
                            var860.cb = null;
                        }
                    }
                }
                var cd20: Cooldown;
                cd20 = this.cd;
                var cd21: Cooldown;
                cd21 = this.cd;
                var var880: CdInst;
                var880 = this.cd._getCdObject(373293056);
                var var881: Float;
                if (var880 == null) {
                    var881 = 0.0;
                } else {
                    var881 = var880.frames;
                }
                var var896: Float;
                var896 = Math.ffloor((var881 / this.cd.baseFps + Math.random() * 0.5) * cd21.baseFps * 1000.0) / 1000.0;
                var var899: CdInst;
                var899 = cd20._getCdObject(390070272);
                if (var899 != null && var896 < var899.frames && false) {
                } else {
                    if (var896 <= 0.0) {
                        if (var899 != null) {
                            cd20.cdList.remove(var899);
                            var899.frames = 0.0;
                            var899.cb = null;
                            cd20.fastCheck.remove(var899.k);
                        }
                    } else {
                        cd20.fastCheck.set(390070272, true);
                        if (var899 != null) {
                            var899.frames = var896;
                        } else {
                            cd20.cdList.push(new CdInst(390070272, var896));
                        }
                    }
                    if (null != null) {
                        if (var896 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var var920: CdInst;
                            var920 = cd20._getCdObject(390070272);
                            if (var920 == null) {
                                throw 'cannot bind onComplete(${390070272}): cooldown ${390070272} isn\'t running';
                            }
                            var920.cb = null;
                        }
                    }
                }
            }
        }
    }
}
