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
        this.fleeDist2 *= this.fleeDist2;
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
        var var135_src = ["critterRatRun"];
        var var26: Array<String> = ["critterRatSit", "critterRatSitBack"];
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
        var rtChannelWeight127: Float = 1.0;
        var var195: Float = (((16777215 : UInt) >>> 16) : UInt);
        spr11.r = libs.MLib.round(var195 + ((((0 : UInt) >>> 16) : UInt) - var195) * rtChannelWeight127) / 255.0;
        var var215: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        spr11.g = libs.MLib.round(var215 + ((((0 : UInt) >>> 8 & 255) : UInt) - var215) * rtChannelWeight127) / 255.0;
        var var235: Float = (((16777215 : UInt) & 255) : UInt);
        spr11.b = libs.MLib.round(var235 + ((((0 : UInt) & 255) : UInt) - var235) * rtChannelWeight127) / 255.0;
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
        if (levelMap.hasColl(cx2, cy2)) {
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
            var9 = levelMap.hasColl(cx2, var45);
        } else {
            var9 = false;
        }
        if (!var9 || this.dy != 0.0) {
            var y: Int = this.cy + 1;
            while (true) {
                var level2: pr.Level = this.level;
                var levelMap3: LevelMap = level2.map;
                var cx3: Int = this.cx;
                var var67: Int = y + 1;
                var var83: Bool;
                if (cx3 >= 0 && cx3 < levelMap3.wid && var67 >= 0 && var67 < levelMap3.hei) {
                    var83 = levelMap3.collisions[cx3 + var67 * levelMap3.wid] & 1 != 0;
                } else {
                    var83 = true;
                }
                var var91: Bool;
                if (!var83) {
                    var level3: pr.Level = this.level;
                    var levelMap2: LevelMap = level3.map;
                    var cx4: Int = this.cx;
                    var91 = !!(cx4 >= 0 && cx4 < levelMap2.wid && y >= 0 && y < levelMap2.hei);
                } else {
                    var91 = false;
                }
                if (!var91) {
                    break;
                }
                y++;
            }
            var levelMap4: LevelMap = this.level.map;
            var rpX = this.cx;
            if (!(rpX >= 0 && rpX < levelMap4.wid && y >= 0 && y < levelMap4.hei)) {
                super.dispose();
                return;
            }
            super.relocate(this.cx, y);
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
                var var155 = this.cx + this.xr;
                var var163 = this.cy + this.yr - this.radius / 24.0;
                var var167 = e.cx + e.xr;
                var var175 = e.cy + e.yr - 0.5 * e.hei / 24.0;
                if ((var155 - var167) * (var155 - var167) + (var163 - var175) * (var163 - var175) <= this.fleeDist2 && e.canBeDetected()) {
                    var d: Float = 0.5 + Math.random() * 0.6000000000000001;
                    this.foe = e;
                    var cd3: Cooldown = this.cd;
                    var cd4: Cooldown = cd3;
                    var var196: Float;
                    cd3._setCd(373293056, d * this.cd.baseFps, false, null);
                    var cd5: Cooldown = this.cd;
                    var cd6: Cooldown = cd5;
                    cd5._setCd(381681664, d * this.cd.baseFps, true, null);
                    {
                    var foe2: Entity = this.foe;
                    var var296 = -(((foe2.cx + foe2.xr) * 24.0 > (this.cx + this.xr) * 24.0) ? 1 : -1);
                    @:bypassAccessor this.dir = var296 > 0 ? 1 : (var296 < 0 ? -1 : this.dir);
                    }
                    this.spd = 1.0 + Math.random() * 0.19999999999999996;
                    var var318: Bool;
                    if (this.pf != null) {
                        var pf2: Platform = this.pf;
                        var cx11: Int = this.cx;
                        var var310: Int;
                        if (this.dir == -1) {
                            var310 = cx11 - pf2.left;
                        } else {
                            var310 = pf2.left + pf2.wid - 1 - cx11;
                        }
                        var318 = var310 <= 2.5;
                    } else {
                        var318 = false;
                    }
                    if (var318) {
                    {
                        var dir2: Int = (this : Critter).dir;
                    @:bypassAccessor (this : Critter).dir = dir2 > 0 ? 1 : (dir2 < 0 ? -1 : (this : Critter).dir);
                    }
                        var cd7: Cooldown = this.cd;
                        var cd8: Cooldown = cd7;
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
                var pf3: Platform = this.pf;
                var cx12: Int = this.cx;
                var var401: Int = (this.dir == -1 ? cx12 - pf3.left : pf3.left + pf3.wid - 1 - cx12);
                var408 = var401 <= 1;
            } else {
                var408 = false;
            }
            if (var408) {
                var var411: Int = (this : Critter).dir * -1;
                    @:bypassAccessor (this : Critter).dir = var411 > 0 ? 1 : (var411 < 0 ? -1 : (this : Critter).dir);
            } else {
                var var43: Bool;
                if (this.pf != null) {
                    var pf4: Platform = this.pf;
                    var cx13: Int = this.cx;
                    var var421: Int = (this.dir == -1 ? cx13 - pf4.left : pf4.left + pf4.wid - 1 - cx13);
                    var43 = var421 == 0;
                } else {
                    var43 = false;
                }
                if (var43) {
                    {
                    var var430: Int = (this : Critter).dir * -1;
                    @:bypassAccessor (this : Critter).dir = var430 > 0 ? 1 : (var430 < 0 ? -1 : (this : Critter).dir);
                    }
                    var cd9: Cooldown = this.cd;
                    for (var439 in cd9.cdList) {
                        if (var439.k == 373293056) {
                            var cdList5: Array<CdInst> = cast cd9.cdList;
                            cdList5.remove(var439);
                            var439.frames = 0.0;
                            var439.cb = null;
                            cd9.fastCheck.remove(var439.k);
                            break;
                        }
                    }
                } else {
                    if (!this.cd.fastCheck.exists(335544320)) {
                    {
                        var var457: Int = (this : Critter).dir * -1;
                    @:bypassAccessor (this : Critter).dir = var457 > 0 ? 1 : (var457 < 0 ? -1 : (this : Critter).dir);
                    }
                        var cd10: Cooldown = this.cd;
                    var rpCd = this.cd;
                        cd10._setCd(335544320, (2.0 + Math.random() * 4.0) * rpCd.baseFps, false, null);
                    }
                }
            }
        } else {
            if (!this.cd.fastCheck.exists(360710144)) {
                var cd11: Cooldown = this.cd;
                    var rpCd = this.cd;
                cd11._setCd(348127232, (0.3 + Math.random() * 0.3) * rpCd.baseFps, false, null);
                var cd12: Cooldown = this.cd;
                var cd13: Cooldown = this.cd;
                var var576: CdInst = this.cd._getCdObject(348127232);
                var var577: Float = (var576 == null ? 0.0 : var576.frames);
                var var594: Float;
                cd12._setCd(360710144, (var577 / this.cd.baseFps + (0.5 + Math.random() * 2.0)) * cd13.baseFps, false, null);
            }
            if (!this.cd.fastCheck.exists(390070272)) {
                var cd14: Cooldown = this.cd;
                    var rpCd = this.cd;
                cd14._setCd(377487360, (0.5 + Math.random() * 1.5) * rpCd.baseFps, false, null);
                var cd15: Cooldown = this.cd;
                var cd16: Cooldown = this.cd;
                var var695: CdInst = this.cd._getCdObject(377487360);
                var var696: Float = (var695 == null ? 0.0 : var695.frames);
                var var711: Float;
                cd15._setCd(390070272, (var696 / this.cd.baseFps + Math.random() * 0.6) * cd16.baseFps, false, null);
            }
            if (!this.cd.fastCheck.exists(54525952)) {
                this.spd = 0.6 + Math.random() * 0.7000000000000001;
                var cd17: Cooldown = this.cd;
                    var rpCd = this.cd;
                cd17._setCd(373293056, (0.1 + Math.random() * 1.0999999999999999) * rpCd.baseFps, false, null);
                var cd18: Cooldown = this.cd;
                var cd19: Cooldown = this.cd;
                var var818: CdInst = this.cd._getCdObject(373293056);
                var var819: Float = (var818 == null ? 0.0 : var818.frames);
                var var836: Float;
                cd18._setCd(54525952, (var819 / this.cd.baseFps + (0.4 + Math.random() * 5.1)) * cd19.baseFps, false, null);
                var cd20: Cooldown = this.cd;
                var cd21: Cooldown = this.cd;
                var var880: CdInst = this.cd._getCdObject(373293056);
                var var881: Float = (var880 == null ? 0.0 : var880.frames);
                var var896: Float;
                cd20._setCd(390070272, (var881 / this.cd.baseFps + Math.random() * 0.5) * cd21.baseFps, false, null);
            }
        }
    }
}
