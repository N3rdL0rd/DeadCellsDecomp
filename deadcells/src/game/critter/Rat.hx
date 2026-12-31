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
        var animManager: AnimManager = spr6._animManager;
        var value = ["critterRatRun"];
        var list: Array<String> = ["critterRatSit", "critterRatSitBack"];
        for (item in value) {
            for (item2 in list) {
                animManager.registerTransition(item, item2, "critterRatTransition", 1.0, false, null);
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
        var pivot: SpritePivot = spr9.pivot;
        pivot.centerFactorX = 0.5;
        pivot.centerFactorY = 1.0;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        spr9.updateTile();
        var spr11: HSpriteBE = this.spr;
        var rtChannelWeight: Float = 1.0;
        var value2: Float = (((16777215 : UInt) >>> 16) : UInt);
        spr11.r = libs.MLib.round(value2 + ((((0 : UInt) >>> 16) : UInt) - value2) * rtChannelWeight) / 255.0;
        var value3: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        spr11.g = libs.MLib.round(value3 + ((((0 : UInt) >>> 8 & 255) : UInt) - value3) * rtChannelWeight) / 255.0;
        var value4: Float = (((16777215 : UInt) & 255) : UInt);
        spr11.b = libs.MLib.round(value4 + ((((0 : UInt) & 255) : UInt) - value4) * rtChannelWeight) / 255.0;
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
        var hasColl: Bool;
        if (this.yr == 1.0) {
            var levelMap: LevelMap = this.level.map;
            var cx2: Int = this.cx;
            var n: Int = this.cy + 1;
            hasColl = levelMap.hasColl(cx2, n);
        } else {
            hasColl = false;
        }
        if (!hasColl || this.dy != 0.0) {
            var y: Int = this.cy + 1;
            while (true) {
                var level2: pr.Level = this.level;
                var levelMap3: LevelMap = level2.map;
                var cx3: Int = this.cx;
                var n2: Int = y + 1;
                var flag: Bool;
                if (cx3 >= 0 && cx3 < levelMap3.wid && n2 >= 0 && n2 < levelMap3.hei) {
                    flag = levelMap3.collisions[cx3 + n2 * levelMap3.wid] & 1 != 0;
                } else {
                    flag = true;
                }
                var flag2: Bool;
                if (!flag) {
                    var level3: pr.Level = this.level;
                    var levelMap2: LevelMap = level3.map;
                    var cx4: Int = this.cx;
                    flag2 = !!(cx4 >= 0 && cx4 < levelMap2.wid && y >= 0 && y < levelMap2.hei);
                } else {
                    flag2 = false;
                }
                if (!flag2) {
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
        var flag3: Bool;
        if (!this.cd.fastCheck.exists(381681664)) {
            var cd2: Cooldown = this.cd;
            var value: Float = 0.1 * this.cd.baseFps;
            var flag4: Bool;
            if (cd2.fastCheck.exists(385875968)) {
                flag4 = true;
            } else {
                var value2: Float;
                cd2._setCd(385875968, value, false, null);
                flag4 = false;
            }
            flag3 = !flag4;
        } else {
            flag3 = false;
        }
        if (flag3) {
            for (e in this.level.teamHero.members) {
                var value3 = this.cx + this.xr;
                var value4 = this.cy + this.yr - this.radius / 24.0;
                var value5 = e.cx + e.xr;
                var value6 = e.cy + e.yr - 0.5 * e.hei / 24.0;
                if ((value3 - value5) * (value3 - value5) + (value4 - value6) * (value4 - value6) <= this.fleeDist2 && e.canBeDetected()) {
                    var d: Float = 0.5 + Math.random() * 0.6000000000000001;
                    this.foe = e;
                    var cd3: Cooldown = this.cd;
                    var cd4: Cooldown = cd3;
                    var value7: Float;
                    cd3._setCd(373293056, d * this.cd.baseFps, false, null);
                    var cd5: Cooldown = this.cd;
                    var cd6: Cooldown = cd5;
                    cd5._setCd(381681664, d * this.cd.baseFps, true, null);
                    {
                    var foe: Entity = this.foe;
                    var value8 = -(((foe.cx + foe.xr) * 24.0 > (this.cx + this.xr) * 24.0) ? 1 : -1);
                    @:bypassAccessor this.dir = value8 > 0 ? 1 : (value8 < 0 ? -1 : this.dir);
                    }
                    this.spd = 1.0 + Math.random() * 0.19999999999999996;
                    var flag5: Bool;
                    if (this.pf != null) {
                        var pf2: Platform = this.pf;
                        var cx11: Int = this.cx;
                        var n3: Int;
                        if (this.dir == -1) {
                            n3 = cx11 - pf2.left;
                        } else {
                            n3 = pf2.left + pf2.wid - 1 - cx11;
                        }
                        flag5 = n3 <= 2.5;
                    } else {
                        flag5 = false;
                    }
                    if (flag5) {
                    {
                        var dir: Int = (this : Critter).dir;
                    @:bypassAccessor (this : Critter).dir = dir > 0 ? 1 : (dir < 0 ? -1 : (this : Critter).dir);
                    }
                        var cd7: Cooldown = this.cd;
                        var cd8: Cooldown = cd7;
                        var value9: Float;
                        cd7._setCd(381681664, 1.5 * this.cd.baseFps, false, null);
                    }
                    break;
                }
            }
        }
        if (this.cd.fastCheck.exists(373293056)) {
            this.dx += 0.04 * this.dir * this.spd * (this.cd.fastCheck.exists(381681664) ? 1.6 : 1.0);
            var flag6: Bool;
            if (this.cd.fastCheck.exists(381681664) && this.pf != null) {
                var pf3: Platform = this.pf;
                var cx12: Int = this.cx;
                var n4: Int = (this.dir == -1 ? cx12 - pf3.left : pf3.left + pf3.wid - 1 - cx12);
                flag6 = n4 <= 1;
            } else {
                flag6 = false;
            }
            if (flag6) {
                var n5: Int = (this : Critter).dir * -1;
                    @:bypassAccessor (this : Critter).dir = n5 > 0 ? 1 : (n5 < 0 ? -1 : (this : Critter).dir);
            } else {
                var flag7: Bool;
                if (this.pf != null) {
                    var pf4: Platform = this.pf;
                    var cx13: Int = this.cx;
                    var n6: Int = (this.dir == -1 ? cx13 - pf4.left : pf4.left + pf4.wid - 1 - cx13);
                    flag7 = n6 == 0;
                } else {
                    flag7 = false;
                }
                if (flag7) {
                    {
                    var n7: Int = (this : Critter).dir * -1;
                    @:bypassAccessor (this : Critter).dir = n7 > 0 ? 1 : (n7 < 0 ? -1 : (this : Critter).dir);
                    }
                    var cd9: Cooldown = this.cd;
                    for (item in cd9.cdList) {
                        if (item.k == 373293056) {
                            var cdList: Array<CdInst> = cast cd9.cdList;
                            cdList.remove(item);
                            item.frames = 0.0;
                            item.cb = null;
                            cd9.fastCheck.remove(item.k);
                            break;
                        }
                    }
                } else {
                    if (!this.cd.fastCheck.exists(335544320)) {
                    {
                        var n8: Int = (this : Critter).dir * -1;
                    @:bypassAccessor (this : Critter).dir = n8 > 0 ? 1 : (n8 < 0 ? -1 : (this : Critter).dir);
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
                var getCdObject: CdInst = this.cd._getCdObject(348127232);
                var frames: Float = (getCdObject == null ? 0.0 : getCdObject.frames);
                var value10: Float;
                cd12._setCd(360710144, (frames / this.cd.baseFps + (0.5 + Math.random() * 2.0)) * cd13.baseFps, false, null);
            }
            if (!this.cd.fastCheck.exists(390070272)) {
                var cd14: Cooldown = this.cd;
                    var rpCd = this.cd;
                cd14._setCd(377487360, (0.5 + Math.random() * 1.5) * rpCd.baseFps, false, null);
                var cd15: Cooldown = this.cd;
                var cd16: Cooldown = this.cd;
                var getCdObject2: CdInst = this.cd._getCdObject(377487360);
                var frames2: Float = (getCdObject2 == null ? 0.0 : getCdObject2.frames);
                var value11: Float;
                cd15._setCd(390070272, (frames2 / this.cd.baseFps + Math.random() * 0.6) * cd16.baseFps, false, null);
            }
            if (!this.cd.fastCheck.exists(54525952)) {
                this.spd = 0.6 + Math.random() * 0.7000000000000001;
                var cd17: Cooldown = this.cd;
                    var rpCd = this.cd;
                cd17._setCd(373293056, (0.1 + Math.random() * 1.0999999999999999) * rpCd.baseFps, false, null);
                var cd18: Cooldown = this.cd;
                var cd19: Cooldown = this.cd;
                var getCdObject3: CdInst = this.cd._getCdObject(373293056);
                var frames3: Float = (getCdObject3 == null ? 0.0 : getCdObject3.frames);
                var value12: Float;
                cd18._setCd(54525952, (frames3 / this.cd.baseFps + (0.4 + Math.random() * 5.1)) * cd19.baseFps, false, null);
                var cd20: Cooldown = this.cd;
                var cd21: Cooldown = this.cd;
                var getCdObject4: CdInst = this.cd._getCdObject(373293056);
                var frames4: Float = (getCdObject4 == null ? 0.0 : getCdObject4.frames);
                var value13: Float;
                cd20._setCd(390070272, (frames4 / this.cd.baseFps + Math.random() * 0.5) * cd21.baseFps, false, null);
            }
        }
    }
}
