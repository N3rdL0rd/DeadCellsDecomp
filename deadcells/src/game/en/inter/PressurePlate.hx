// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

class PressurePlate extends en.Interactive {
    public static var __eclids: Array<Int> = [35861, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.PressurePlate);

    public var active: Bool;
    public var multiUse: Bool;
    public var lastTriggerer: Entity;
    public var cogs: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.multiUse = false;
        this.active = true;
        super.setAffectS(31, 99999.0);
        super.disableAllPhysics();
    }

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object<Dynamic>> = null;
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        var var3: Null<Int> = 0;
        var var5: Null<Float> = 0.5;
        var var6: Null<Float> = cast 0;
        if (var6 == null) {
            var6 = 0.0;
        }
        if (var5 == null) {
            var5 = 0.0;
        }
        if (var3 == null) {
            var3 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "pressurePlateBottom", var3);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var5, Float);
        pivot2.centerFactorY = cast(var6, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.cogs = hSprite;
        this._level.scroller.addChildAt(this.cogs, Const.DP_FOREGROUND);
        this.cogs.alpha = 0.7;
        super.initSprite(Assets.gameElements, "pressurePlateTop", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
        if (this.active) {
            super.createConfLight("TouchPlate");
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.cogs != null) {
            this.cogs.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var cogs2: HSprite = this.cogs;
        if (cogs2 != null && cogs2.parent != null) {
            cogs2.parent.removeChild(cogs2);
        }
        this.lastTriggerer = null;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var cogs2: HSprite = this.cogs;
        cogs2.posChanged = true;
        cogs2.x = (this.cx + this.xr) * 24.0;
        cogs2.posChanged = true;
        cogs2.y = (this.cy + this.yr) * 24.0 - 1.0;
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.y += (this.active ? -1 : 4);
        if (this.active && this.spr.get_colorMatrix() != null) {
            this.spr.set_colorMatrix(null);
        }
        if (!this.active && this.spr.get_colorMatrix() == null) {
            var var8: Null<Float> = 0.6;
            var var9: Null<Float> = null;
            if (var8 == null) {
                var8 = 1.0;
            }
            if (null == null) {
                var9 = 1.0 - cast(var8, Float);
            }
            var var68: Float = cast(var8, Float) * (cast 0) / 255.0;
            var var72: Float = cast(var8, Float) * (cast 0) / 255.0;
            var var76: Float = cast(var8, Float) * (cast 0) / 255.0;
            var var16: Array<Float> = [cast(var9, Float) + var68, var72, var76, 0.0, var68, cast(var9, Float) + var72, var76, 0.0, var68, var72, cast(var9, Float) + var76, 0.0, 0.0, 0.0, 0.0, 1.0];
            this.spr.set_colorMatrix(h3d.Matrix.L(var16));
        }
        if (this.active && !this.cd._hasSetF(423624704, 0.06 * this.cd.baseFps, false) && !this.multiUse) {
            this._level.fx.pressurePlate((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 16762368);
        }
    }

    public function trigger(by: Entity): Void {
        this.active = false;
        this.lastTriggerer = by;
        if (!this.multiUse) {
            super.removeAllLights(false);
        }
        if (this.multiUse) {
            this._level.fx.pressurePlateTriggered(this);
            this.execute(by);
            this.cd._setF(1069547520, 0.2 * this.cd.baseFps, false);
        } else {
            this.cd._setF(1071644672, 0.17 * this.cd.baseFps, false);
            this.cd._setF(1073741824, 0.15 * this.cd.baseFps, false);
            this.cd._setF(1069547520, 0.3 * this.cd.baseFps, false);
        }
        super.colorBlink(16777215, cast 1, 0.3);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEvent((cast loader.loadCache("sfx/inter/mechanism1.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
}

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "fxTrigger") {
            this._level.fx.pressurePlateTriggered(this);
        }
        if (k == "delayedTrigger" && this.lastTriggerer != null) {
            this.execute(this.lastTriggerer);
        }
    }

    public function execute(by: Entity): Void {
        var self = this;
        var var4: Array<Entity> = ([] : Array<Entity>);
        for (var15 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 38538) : Array<Entity>)) {
            var var52: Int;
            if (var15._level == null) {
                var52 = -1;
            } else {
                var var16: LevelMap = (var15._level == null ? null : var15._level.map);
                var cx2: Int = var15.cx;
                var cy2: Int = var15.cy;
                var var61: Int = (cx2 >= 0 && cx2 < var16.wid && cy2 >= 0 && cy2 < var16.hei ? var16.cellToRoom[cx2 + cy2 * var16.wid] : -1);
                var52 = var61;
            }
            var var66: Int;
            if (self._level == null) {
                var66 = -1;
            } else {
                var var68: LevelMap = (self._level == null ? null : self._level.map);
                var cx3: Int = self.cx;
                var cy3: Int = self.cy;
                var var80: Int = (cx3 >= 0 && cx3 < var68.wid && cy3 >= 0 && cy3 < var68.hei ? var68.cellToRoom[cx3 + cy3 * var68.wid] : -1);
                var66 = var80;
            }
            if (var52 == var66 && (Std.is(var15, en.Interactive) && (cast var15 : en.Interactive).triggerability != Triggerability.Never || Std.is(var15, en.ltrap.TriggeredPF) || Std.is(var15, en.ltrap.TriggeredSpikes))) {
                var4.push(var15);
            }
        }
        var targets: Array<Entity> = var4;
        var triggeredSomething: Bool = false;
        if (this.triggerId == null) {
            var dh: tool.DecisionHelper<Entity> = new tool.DecisionHelper<Entity>((cast var4 : Array<Entity>));
            dh.score(function(element1) {
                var var36: Float = self.cx - element1.cx;
                return -(var36 < 0.0 ? -var36 : var36);
            });
            dh.score(function(element2) {
                var var128: Float = self.cy - element2.cy;
                return -(var128 < 0.0 ? -var128 : var128) * 0.05;
            });
            dh.remove(function(element3) {
                return Std.is(element3, en.ltrap.TriggeredSpikes);
            });
            var best: Entity = dh.getBest();
            triggeredSomething = this.executeOn(best, by) || triggeredSomething;
        } else {
            for (e in targets) {
                if (Std.is(e, en.Interactive) && (cast e : en.Interactive).triggerId == this.triggerId) {
                    triggeredSomething = this.executeOn(e, by, true) || triggeredSomething;
                } else if (Std.is(e, en.ltrap.TriggeredPF) && (cast e : en.ltrap.TriggeredPF).triggerId == this.triggerId) {
                    triggeredSomething = this.executeOn(e, by, true) || triggeredSomething;
                } else if (Std.is(e, en.ltrap.TriggeredSpikes) && (cast e : en.ltrap.TriggeredSpikes).triggerId == this.triggerId) {
                    triggeredSomething = this.executeOn(e, by, true) || triggeredSomething;
                }
            }
        }
    }


    public function executeOn(e: Entity, by: Entity, noLoop: Bool = false): Bool {
        if (e == null) {
            return false;
        }
        if (Std.is(e, en.Interactive)) {
            var var9: en.Interactive = (cast e : en.Interactive);
            var var10: Int = Type.enumIndex(var9.triggerability);
            switch (var10) {
                case 0:
                case 1:
                    var9.triggerability = Triggerability.Never;
                    var9.onDistantTrigger(this, by);
                case 2:
                    var9.onDistantTrigger(this, by);
            }
            return true;
        }
        var toggleAt: ((Int) -> Bool);
        var x: Int;
        var x1: Int;
        if (Std.is(e, en.ltrap.TriggeredPF)) {
            var pe: en.ltrap.TriggeredPF = (cast e : en.ltrap.TriggeredPF);
            pe.toggle();
            if (noLoop) {
                return true;
            }
            var all: Array<en.ltrap.TriggeredPF> = ([] : Array<en.ltrap.TriggeredPF>);
            for (var14 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 4391) : Array<en.ltrap.TriggeredPF>)) {
                var var48: Int;
                if (var14._level == null) {
                    var48 = -1;
                } else {
                    var var23: LevelMap = (var14._level == null ? null : var14._level.map);
                    var cx2: Int;
                    cx2 = var14.cx;
                    var cy2: Int;
                    cy2 = var14.cy;
                    var var57: Int = (cx2 >= 0 && cx2 < var23.wid && cy2 >= 0 && cy2 < var23.hei ? var23.cellToRoom[cx2 + cy2 * var23.wid] : -1);
                    var48 = var57;
                }
                var var62: Int;
                if (pe._level == null) {
                    var62 = -1;
                } else {
                    var var64: LevelMap = (pe._level == null ? null : pe._level.map);
                    var peCx: Int;
                    peCx = pe.cx;
                    var peCy: Int;
                    peCy = pe.cy;
                    var var76: Int = (peCx >= 0 && peCx < var64.wid && peCy >= 0 && peCy < var64.hei ? var64.cellToRoom[peCx + peCy * var64.wid] : -1);
                    var62 = var76;
                }
                if (var48 == var62 && var14.cy == pe.cy) {
                    all.push(var14);
                }
            }
            toggleAt = function(x: Int): Bool {
                for (e in all) {
                    if (e.cx == x) {
                        e.toggle();
                        return true;
                    }
                }
                return false;
            };
            x = pe.cx + 1;
            while (toggleAt(x)) {
                x++;
            }
            x1 = pe.cx - 1;
            while (toggleAt(x1)) {
                x1--;
            }
            return true;
        }
        if (Std.is(e, en.ltrap.TriggeredSpikes)) {
            var pe1: en.ltrap.TriggeredSpikes = (cast e : en.ltrap.TriggeredSpikes);
            pe1.toggle(false);
            if (noLoop) {
                return true;
            }
            var all1: Array<en.ltrap.TriggeredSpikes> = ([] : Array<en.ltrap.TriggeredSpikes>);
            for (var34 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 38199) : Array<en.ltrap.TriggeredSpikes>)) {
                var var109: Int;
                if (var34._level == null) {
                    var109 = -1;
                } else {
                    var var111: LevelMap = (var34._level == null ? null : var34._level.map);
                    var cx3: Int;
                    cx3 = var34.cx;
                    var cy3: Int;
                    cy3 = var34.cy;
                    var var124: Int = (cx3 >= 0 && cx3 < var111.wid && cy3 >= 0 && cy3 < var111.hei ? var111.cellToRoom[cx3 + cy3 * var111.wid] : -1);
                    var109 = var124;
                }
                var var130: Int;
                if (pe1._level == null) {
                    var130 = -1;
                } else {
                    var var132: LevelMap = (pe1._level == null ? null : pe1._level.map);
                    var pe1Cx: Int;
                    pe1Cx = pe1.cx;
                    var pe1Cy: Int;
                    pe1Cy = pe1.cy;
                    var var145: Int = (pe1Cx >= 0 && pe1Cx < var132.wid && pe1Cy >= 0 && pe1Cy < var132.hei ? var132.cellToRoom[pe1Cx + pe1Cy * var132.wid] : -1);
                    var130 = var145;
                }
                if (var109 == var130 && var34.cy == pe1.cy) {
                    all1.push(var34);
                }
            }
            toggleAt = function(x: Int): Bool {
                for (e in all1) {
                    if (e.cx == x) {
                        e.toggle(false);
                        return true;
                    }
                }
                return false;
            };
            x = pe1.cx + 1;
            while (toggleAt(x)) {
                x++;
            }
            x1 = pe1.cx - 1;
            while (toggleAt(x1)) {
                x1--;
            }
            return true;
        }
        return false;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(1069547520)) {
            var onIt: Entity = null;
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                var var28 = e._level != null && (e._level == null ? null : e._level.map) != null && ((e._level == null ? null : e._level.map).hasColl(e.cx, e.cy + 1) && e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = (e._level == null ? null : e._level.map); var slopeX: Int = e.cx; var slopeY: Int = e.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                var var33: Bool;
                if (var28) {
                    var delta = (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0;
                    var33 = (delta < 0.0 ? -delta : delta) <= 18.0;
                } else var33 = false;
                var var178: Bool;
                if (var33 && e.cy == this.cy) {
                    var is2: Bool;
                    var tr0_rtFlag0:Bool = false;
                    var tr0_rtLimit0:Null<Int> = null;
                    var tr0_rtOwner0:Entity = this;
                    var tr0_var13: Bool;
                    if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                        var tr0_var9: level.LevelMap;
                        if (this._level == null) {
                            tr0_var9 = null;
                        } else {
                            tr0_var9 = this._level.map;
                        }
                        var tr0_eCx: Int = e.cx;
                        var tr0_eCy: Int = e.cy;
                        tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                    } else {
                        tr0_var13 = false;
                    }
                    if (tr0_var13) {
                        var178 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                    } else {
                        var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                        var tr0_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                        var tr0_var115: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                        var tr0_var126: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                        if (tr0_rtLimit0 != null) {
                            var tr0_var127: Int = tr0_var95;
                            var tr0_var29: Int = tr0_var106;
                            var tr0_var30: Int = tr0_var115;
                            var tr0_var31: Int = tr0_var126;
                            var tr0_var129: level.LevelMap;
                            if ((this : Entity)._level == null) {
                                tr0_var129 = null;
                            } else {
                                tr0_var129 = (this : Entity)._level.map;
                            }
                            var tr0_var37: Bool;
                            if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    var tr0_var16: level.LevelMap;
                                    if ((this : Entity)._level == null) {
                                        tr0_var16 = null;
                                    } else {
                                        tr0_var16 = (this : Entity)._level.map;
                                    }
                                    if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                        if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                            if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                                var tr0_rtIndex = tr0_var106 - 1;
                                                tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                            } else {
                                                tr0_var37 = true;
                                            }
                                        } else {
                                            tr0_var37 = false;
                                        }
                                    } else {
                                        tr0_var37 = false;
                                    }
                                } else {
                                    tr0_var37 = false;
                                }
                            } else {
                                tr0_var37 = true;
                            }
                            var tr0_var40: Bool;
                            if (!tr0_var37) {
                                var tr0_var215: level.LevelMap;
                                if ((this : Entity)._level == null) {
                                    tr0_var215 = null;
                                } else {
                                    tr0_var215 = (this : Entity)._level.map;
                                }
                                var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                                var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                                if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                    tr0_var40 = false;
                                } else {
                                    var tr0_var41: level.LevelTypes.SpotFlags = tr0_var215.fastSpots[tr0_var220];
                                    if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                                }
                            } else {
                                tr0_var40 = true;
                            }
                            var tr0_var341: Bool;
                            if (tr0_var40) {
                                var tr0_var231: level.LevelMap;
                                if ((this : Entity)._level == null) {
                                    tr0_var231 = null;
                                } else {
                                    tr0_var231 = (this : Entity)._level.map;
                                }
                                var tr0_var44: Bool;
                                if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        var tr0_var35: level.LevelMap;
                                        if ((this : Entity)._level == null) {
                                            tr0_var35 = null;
                                        } else {
                                            tr0_var35 = (this : Entity)._level.map;
                                        }
                                        if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                            if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                                if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                    var tr0_rtIndex = tr0_var126 - 1;
                                                    tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                                } else {
                                                    tr0_var44 = true;
                                                }
                                            } else {
                                                tr0_var44 = false;
                                            }
                                        } else {
                                            tr0_var44 = false;
                                        }
                                    } else {
                                        tr0_var44 = false;
                                    }
                                } else {
                                    tr0_var44 = true;
                                }
                                var tr0_var45: Bool;
                                if (!tr0_var44) {
                                    var tr0_var322: level.LevelMap;
                                    if ((this : Entity)._level == null) {
                                        tr0_var322 = null;
                                    } else {
                                        tr0_var322 = (this : Entity)._level.map;
                                    }
                                    var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                    if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                        tr0_var45 = false;
                                    } else {
                                        var tr0_var332: level.LevelTypes.SpotFlags = tr0_var322.fastSpots[tr0_var327];
                                        if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                    }
                                } else {
                                    tr0_var45 = true;
                                }
                                tr0_var341 = !tr0_var45;
                            } else {
                                tr0_var341 = true;
                            }
                            if (tr0_var341) {
                                var178 = false;
                            } else {
                                var tr0_var344: Int = tr0_var126 - tr0_var106;
                                var tr0_var345: Int = tr0_var115 - tr0_var95;
                                var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                                var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                                var tr0_var350: Bool = tr0_var347 > tr0_var349;
                                if (tr0_var350) {
                                    tr0_var127 = tr0_var106;
                                    tr0_var29 = tr0_var95;
                                    tr0_var30 = tr0_var126;
                                    tr0_var31 = tr0_var115;
                                }
                                if (tr0_var30 < tr0_var127) {
                                    var tr0_var351: Int = tr0_var127;
                                    tr0_var127 = tr0_var30;
                                    tr0_var30 = tr0_var351;
                                    var tr0_var352: Int = tr0_var29;
                                    tr0_var29 = tr0_var31;
                                    tr0_var31 = tr0_var352;
                                }
                                var tr0_var353: Int = tr0_var30 - tr0_var127;
                                var tr0_var354: Int;
                                var tr0_var354: Int = tr0_var31 - tr0_var29;
                                var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                                var tr0_var356: Int = Math.floor(tr0_var356T);
                                var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                                var tr0_var49: Int = tr0_var29;
                                var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                                var tr0_var361: Bool = true;
                                if (tr0_var350) {
                                    for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                        var tr0_var364: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var364 = null;
                                        } else {
                                            tr0_var364 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var58: Bool;
                                        if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                            if (tr0_rtFlag0) {
                                                var tr0_var397: level.LevelMap;
                                                if (tr0_rtOwner0._level == null) {
                                                    tr0_var397 = null;
                                                } else {
                                                    tr0_var397 = tr0_rtOwner0._level.map;
                                                }
                                                if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                    if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                        if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                            var tr0_rtIndex = tr0_var362 - 1;
                                                            tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                        } else {
                                                            tr0_var58 = true;
                                                        }
                                                    } else {
                                                        tr0_var58 = false;
                                                    }
                                                } else {
                                                    tr0_var58 = false;
                                                }
                                            } else {
                                                tr0_var58 = false;
                                            }
                                        } else {
                                            tr0_var58 = true;
                                        }
                                        var tr0_var60: Bool;
                                        if (!tr0_var58) {
                                            var tr0_var451: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var451 = null;
                                            } else {
                                                tr0_var451 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                            var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                            if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                                tr0_var60 = false;
                                            } else {
                                                var tr0_var461: level.LevelTypes.SpotFlags = tr0_var451.fastSpots[tr0_var456];
                                                if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                            }
                                        } else {
                                            tr0_var60 = true;
                                        }
                                        if (!tr0_var60) {
                                            tr0_var361 = false;
                                            break;
                                        }
                                        var tr0_var471: Int = tr0_var360 - tr0_var356;
                                        tr0_var360 = tr0_var471;
                                        if (tr0_var471 < 0) {
                                            tr0_var49 += tr0_var50;
                                            tr0_var360 += tr0_var353;
                                        }
                                    }
                                } else {
                                    for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                        var tr0_var480: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var480 = null;
                                        } else {
                                            tr0_var480 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var571: Bool;
                                        if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                            if (tr0_rtFlag0) {
                                                var tr0_var516: level.LevelMap;
                                                if (tr0_rtOwner0._level == null) {
                                                    tr0_var516 = null;
                                                } else {
                                                    tr0_var516 = tr0_rtOwner0._level.map;
                                                }
                                                if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                    if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                        if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                            var tr0_rtIndex = tr0_var49 - 1;
                                                            tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                        } else {
                                                            tr0_var571 = true;
                                                        }
                                                    } else {
                                                        tr0_var571 = false;
                                                    }
                                                } else {
                                                    tr0_var571 = false;
                                                }
                                            } else {
                                                tr0_var571 = false;
                                            }
                                        } else {
                                            tr0_var571 = true;
                                        }
                                        var tr0_var581: Bool;
                                        if (!tr0_var571) {
                                            var tr0_var573: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var573 = null;
                                            } else {
                                                tr0_var573 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                            var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                            if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                                tr0_var581 = false;
                                            } else {
                                                var tr0_var584: level.LevelTypes.SpotFlags = tr0_var573.fastSpots[tr0_var578];
                                                if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                            }
                                        } else {
                                            tr0_var581 = true;
                                        }
                                        if (!tr0_var581) {
                                            tr0_var361 = false;
                                            break;
                                        }
                                        var tr0_var594: Int = tr0_var360 - tr0_var356;
                                        tr0_var360 = tr0_var594;
                                        if (tr0_var594 < 0) {
                                            tr0_var49 += tr0_var50;
                                            tr0_var360 += tr0_var353;
                                        }
                                    }
                                }
                                var178 = tr0_var361;
                            }
                        } else {
                            var tr0_var598: Int = tr0_var95;
                            var tr0_var599: Int = tr0_var106;
                            var tr0_var600: Int = tr0_var115;
                            var tr0_var601: Int = tr0_var126;
                            var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                                var178 = false;
                            } else {
                                var tr0_var605: Int = tr0_var126 - tr0_var106;
                                var tr0_var606: Int = tr0_var115 - tr0_var95;
                                var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                                var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                                var tr0_var611: Bool = tr0_var608 > tr0_var610;
                                if (tr0_var611) {
                                    tr0_var598 = tr0_var106;
                                    tr0_var599 = tr0_var95;
                                    tr0_var600 = tr0_var126;
                                    tr0_var601 = tr0_var115;
                                }
                                if (tr0_var600 < tr0_var598) {
                                    var tr0_var612: Int = tr0_var598;
                                    tr0_var598 = tr0_var600;
                                    tr0_var600 = tr0_var612;
                                    var tr0_var613: Int = tr0_var599;
                                    tr0_var599 = tr0_var601;
                                    tr0_var601 = tr0_var613;
                                }
                                var tr0_var614: Int = tr0_var600 - tr0_var598;
                                var tr0_var615: Int;
                                var tr0_var615: Int = tr0_var601 - tr0_var599;
                                var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                                var tr0_var619: Int = Math.floor(tr0_var619T);
                                var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                                var tr0_var624: Int = tr0_var599;
                                var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                                var tr0_var626: Bool = true;
                                if (tr0_var611) {
                                    for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                        if (!tr0_var61(tr0_var624, tr0_var630)) {
                                            tr0_var626 = false;
                                            break;
                                        }
                                        var tr0_var633: Int = tr0_var623 - tr0_var619;
                                        tr0_var623 = tr0_var633;
                                        if (tr0_var633 < 0) {
                                            tr0_var624 += tr0_var625;
                                            tr0_var623 += tr0_var614;
                                        }
                                    }
                                } else {
                                    for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                        if (!tr0_var61(tr0_var640, tr0_var624)) {
                                            tr0_var626 = false;
                                            break;
                                        }
                                        var tr0_var643: Int = tr0_var623 - tr0_var619;
                                        tr0_var623 = tr0_var643;
                                        if (tr0_var643 < 0) {
                                            tr0_var624 += tr0_var625;
                                            tr0_var623 += tr0_var614;
                                        }
                                    }
                                }
                                var178 = tr0_var626;
                            }
                        }
                    }
                } else {
                    var178 = false;
                }
                if (var178) {
                    onIt = e;
                    break;
                }
            }
            for (e1 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 17969) : Array<en.Homunculus>)) {
                var var802 = e1._level != null && (e1._level == null ? null : e1._level.map) != null && ((e1._level == null ? null : e1._level.map).hasColl(e1.cx, e1.cy + 1) && e1.yr >= (e1._level == null ? null : e1._level.map).getGroundYr(e1.cx, e1.cy, e1.xr, e1.yr) && e1.dy == 0.0 || !e1.ignoreSlopes && Math.abs(e1.dy) < 0.1 && ({ var slopeMap: LevelMap = (e1._level == null ? null : e1._level.map); var slopeX: Int = e1.cx; var slopeY: Int = e1.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                var var813: Bool;
                if (var802) {
                    var delta = (e1.cx + e1.xr) * 24.0 - (this.cx + this.xr) * 24.0;
                    var813 = (delta < 0.0 ? -delta : delta) <= 18.0;
                } else var813 = false;
                var var860: Bool;
                if (var813 && e1.cy == this.cy) {
                    var is3: Bool;
                    var tr1_rtFlag0:Bool = false;
                    var tr1_rtLimit0:Null<Int> = null;
                    var tr1_rtOwner0:Entity = this;
                    var tr1_var13: Bool;
                    if (Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) {
                        var tr1_var9: level.LevelMap;
                        if (this._level == null) {
                            tr1_var9 = null;
                        } else {
                            tr1_var9 = this._level.map;
                        }
                        var tr1_eCx: Int = e1.cx;
                        var tr1_eCy: Int = e1.cy;
                        tr1_var13 = tr1_var9.hasColl(tr1_eCx, tr1_eCy);
                    } else {
                        tr1_var13 = false;
                    }
                    if (tr1_var13) {
                        var860 = super.sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || super.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                    } else {
                        var tr1_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                        var tr1_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                        var tr1_var115: Int = Std.int((e1.cx + e1.xr) * 24.0 / 24.0);
                        var tr1_var126: Int = Std.int(((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) / 24.0);
                        if (tr1_rtLimit0 != null) {
                            var tr1_var127: Int = tr1_var95;
                            var tr1_var29: Int = tr1_var106;
                            var tr1_var30: Int = tr1_var115;
                            var tr1_var31: Int = tr1_var126;
                            var tr1_var129: level.LevelMap;
                            if ((this : Entity)._level == null) {
                                tr1_var129 = null;
                            } else {
                                tr1_var129 = (this : Entity)._level.map;
                            }
                            var tr1_var37: Bool;
                            if (!(tr1_var95 >= 0 && tr1_var95 < tr1_var129.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var129.hei) || tr1_var129.hasColl(tr1_var95, tr1_var106) && tr1_var129.collisions[tr1_var95 + tr1_var106 * tr1_var129.wid] & 4 == 0) {
                                if (tr1_rtFlag0) {
                                    var tr1_var16: level.LevelMap;
                                    if ((this : Entity)._level == null) {
                                        tr1_var16 = null;
                                    } else {
                                        tr1_var16 = (this : Entity)._level.map;
                                    }
                                    if (tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var16.hei) {
                                        if (tr1_var16.collisions[tr1_var95 + tr1_var106 * tr1_var16.wid] & 8 != 0) {
                                            if (tr1_var16.hasColl(tr1_var95, tr1_var106 + 1)) {
                                                var tr1_rtIndex = tr1_var106 - 1;
                                                tr1_var37 = tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var16.hei && tr1_var16.collisions[tr1_var95 + (tr1_rtIndex) * tr1_var16.wid] & 512 != 0;
                                            } else {
                                                tr1_var37 = true;
                                            }
                                        } else {
                                            tr1_var37 = false;
                                        }
                                    } else {
                                        tr1_var37 = false;
                                    }
                                } else {
                                    tr1_var37 = false;
                                }
                            } else {
                                tr1_var37 = true;
                            }
                            var tr1_var40: Bool;
                            if (!tr1_var37) {
                                var tr1_var215: level.LevelMap;
                                if ((this : Entity)._level == null) {
                                    tr1_var215 = null;
                                } else {
                                    tr1_var215 = (this : Entity)._level.map;
                                }
                                var tr1_var217: Int = cast(tr1_rtLimit0, Int);
                                var tr1_var220: Int = tr1_var95 + tr1_var106 * tr1_var215.wid;
                                if (tr1_var220 >= tr1_var215.fastSpots.length) {
                                    tr1_var40 = false;
                                } else {
                                    var tr1_var41: level.LevelTypes.SpotFlags = tr1_var215.fastSpots[tr1_var220];
                                    if (tr1_var41 != null && (tr1_var217 > 31 ? tr1_var41.high : tr1_var41.low) & 1 << tr1_var217 != 0) { tr1_var40 = true; } else { tr1_var40 = false; }
                                }
                            } else {
                                tr1_var40 = true;
                            }
                            var tr1_var341: Bool;
                            if (tr1_var40) {
                                var tr1_var231: level.LevelMap;
                                if ((this : Entity)._level == null) {
                                    tr1_var231 = null;
                                } else {
                                    tr1_var231 = (this : Entity)._level.map;
                                }
                                var tr1_var44: Bool;
                                if (!(tr1_var115 >= 0 && tr1_var115 < tr1_var231.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var231.hei) || tr1_var231.hasColl(tr1_var115, tr1_var126) && tr1_var231.collisions[tr1_var115 + tr1_var126 * tr1_var231.wid] & 4 == 0) {
                                    if (tr1_rtFlag0) {
                                        var tr1_var35: level.LevelMap;
                                        if ((this : Entity)._level == null) {
                                            tr1_var35 = null;
                                        } else {
                                            tr1_var35 = (this : Entity)._level.map;
                                        }
                                        if (tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var35.hei) {
                                            if (tr1_var35.collisions[tr1_var115 + tr1_var126 * tr1_var35.wid] & 8 != 0) {
                                                if (tr1_var35.hasColl(tr1_var115, tr1_var126 + 1)) {
                                                    var tr1_rtIndex = tr1_var126 - 1;
                                                    tr1_var44 = tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var35.hei && tr1_var35.collisions[tr1_var115 + (tr1_rtIndex) * tr1_var35.wid] & 512 != 0;
                                                } else {
                                                    tr1_var44 = true;
                                                }
                                            } else {
                                                tr1_var44 = false;
                                            }
                                        } else {
                                            tr1_var44 = false;
                                        }
                                    } else {
                                        tr1_var44 = false;
                                    }
                                } else {
                                    tr1_var44 = true;
                                }
                                var tr1_var45: Bool;
                                if (!tr1_var44) {
                                    var tr1_var322: level.LevelMap;
                                    if ((this : Entity)._level == null) {
                                        tr1_var322 = null;
                                    } else {
                                        tr1_var322 = (this : Entity)._level.map;
                                    }
                                    var tr1_var324: Int = cast(tr1_rtLimit0, Int);
                                    var tr1_var327: Int = tr1_var115 + tr1_var126 * tr1_var322.wid;
                                    if (tr1_var327 >= tr1_var322.fastSpots.length) {
                                        tr1_var45 = false;
                                    } else {
                                        var tr1_var332: level.LevelTypes.SpotFlags = tr1_var322.fastSpots[tr1_var327];
                                        if (tr1_var332 != null && (tr1_var324 > 31 ? tr1_var332.high : tr1_var332.low) & 1 << tr1_var324 != 0) { tr1_var45 = true; } else { tr1_var45 = false; }
                                    }
                                } else {
                                    tr1_var45 = true;
                                }
                                tr1_var341 = !tr1_var45;
                            } else {
                                tr1_var341 = true;
                            }
                            if (tr1_var341) {
                                var860 = false;
                            } else {
                                var tr1_var344: Int = tr1_var126 - tr1_var106;
                                var tr1_var345: Int = tr1_var115 - tr1_var95;
                                var tr1_var347: Int = (tr1_var344 < 0 ? -tr1_var344 : tr1_var344);
                                var tr1_var349: Int = (tr1_var345 < 0 ? -tr1_var345 : tr1_var345);
                                var tr1_var350: Bool = tr1_var347 > tr1_var349;
                                if (tr1_var350) {
                                    tr1_var127 = tr1_var106;
                                    tr1_var29 = tr1_var95;
                                    tr1_var30 = tr1_var126;
                                    tr1_var31 = tr1_var115;
                                }
                                if (tr1_var30 < tr1_var127) {
                                    var tr1_var351: Int = tr1_var127;
                                    tr1_var127 = tr1_var30;
                                    tr1_var30 = tr1_var351;
                                    var tr1_var352: Int = tr1_var29;
                                    tr1_var29 = tr1_var31;
                                    tr1_var31 = tr1_var352;
                                }
                                var tr1_var353: Int = tr1_var30 - tr1_var127;
                                var tr1_var354: Int;
                                var tr1_var354: Int = tr1_var31 - tr1_var29;
                                var tr1_var356T: Int = (tr1_var354 < 0 ? -tr1_var354 : tr1_var354);
                                var tr1_var356: Int = Math.floor(tr1_var356T);
                                var tr1_var360: Int = Math.floor(tr1_var353 / 2.0);
                                var tr1_var49: Int = tr1_var29;
                                var tr1_var50: Int = (tr1_var29 < tr1_var31 ? 1 : -1);
                                var tr1_var361: Bool = true;
                                if (tr1_var350) {
                                    for (tr1_var362 in tr1_var127...(tr1_var30 + 1)) {
                                        var tr1_var364: level.LevelMap;
                                        if (tr1_rtOwner0._level == null) {
                                            tr1_var364 = null;
                                        } else {
                                            tr1_var364 = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var58: Bool;
                                        if (!(tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei) || (tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei ? tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 1 != 0 : true) && tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 4 == 0) {
                                            if (tr1_rtFlag0) {
                                                var tr1_var397: level.LevelMap;
                                                if (tr1_rtOwner0._level == null) {
                                                    tr1_var397 = null;
                                                } else {
                                                    tr1_var397 = tr1_rtOwner0._level.map;
                                                }
                                                if (tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var397.hei) {
                                                    if (tr1_var397.collisions[tr1_var49 + tr1_var362 * tr1_var397.wid] & 8 != 0) {
                                                        if (tr1_var397.hasColl(tr1_var49, tr1_var362 + 1)) {
                                                            var tr1_rtIndex = tr1_var362 - 1;
                                                            tr1_var58 = tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var397.hei && tr1_var397.collisions[tr1_var49 + (tr1_rtIndex) * tr1_var397.wid] & 512 != 0;
                                                        } else {
                                                            tr1_var58 = true;
                                                        }
                                                    } else {
                                                        tr1_var58 = false;
                                                    }
                                                } else {
                                                    tr1_var58 = false;
                                                }
                                            } else {
                                                tr1_var58 = false;
                                            }
                                        } else {
                                            tr1_var58 = true;
                                        }
                                        var tr1_var60: Bool;
                                        if (!tr1_var58) {
                                            var tr1_var451: level.LevelMap;
                                            if (tr1_rtOwner0._level == null) {
                                                tr1_var451 = null;
                                            } else {
                                                tr1_var451 = tr1_rtOwner0._level.map;
                                            }
                                            var tr1_var453: Int = cast(tr1_rtLimit0, Int);
                                            var tr1_var456: Int = tr1_var49 + tr1_var362 * tr1_var451.wid;
                                            if (tr1_var456 >= tr1_var451.fastSpots.length) {
                                                tr1_var60 = false;
                                            } else {
                                                var tr1_var461: level.LevelTypes.SpotFlags = tr1_var451.fastSpots[tr1_var456];
                                                if (tr1_var461 != null && (tr1_var453 > 31 ? tr1_var461.high : tr1_var461.low) & 1 << tr1_var453 != 0) { tr1_var60 = true; } else { tr1_var60 = false; }
                                            }
                                        } else {
                                            tr1_var60 = true;
                                        }
                                        if (!tr1_var60) {
                                            tr1_var361 = false;
                                            break;
                                        }
                                        var tr1_var471: Int = tr1_var360 - tr1_var356;
                                        tr1_var360 = tr1_var471;
                                        if (tr1_var471 < 0) {
                                            tr1_var49 += tr1_var50;
                                            tr1_var360 += tr1_var353;
                                        }
                                    }
                                } else {
                                    for (tr1_var478 in tr1_var127...(tr1_var30 + 1)) {
                                        var tr1_var480: level.LevelMap;
                                        if (tr1_rtOwner0._level == null) {
                                            tr1_var480 = null;
                                        } else {
                                            tr1_var480 = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var571: Bool;
                                        if (!(tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei) || (tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei ? tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 1 != 0 : true) && tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 4 == 0) {
                                            if (tr1_rtFlag0) {
                                                var tr1_var516: level.LevelMap;
                                                if (tr1_rtOwner0._level == null) {
                                                    tr1_var516 = null;
                                                } else {
                                                    tr1_var516 = tr1_rtOwner0._level.map;
                                                }
                                                if (tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var516.hei) {
                                                    if (tr1_var516.collisions[tr1_var478 + tr1_var49 * tr1_var516.wid] & 8 != 0) {
                                                        if (tr1_var516.hasColl(tr1_var478, tr1_var49 + 1)) {
                                                            var tr1_rtIndex = tr1_var49 - 1;
                                                            tr1_var571 = tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var516.hei && tr1_var516.collisions[tr1_var478 + (tr1_rtIndex) * tr1_var516.wid] & 512 != 0;
                                                        } else {
                                                            tr1_var571 = true;
                                                        }
                                                    } else {
                                                        tr1_var571 = false;
                                                    }
                                                } else {
                                                    tr1_var571 = false;
                                                }
                                            } else {
                                                tr1_var571 = false;
                                            }
                                        } else {
                                            tr1_var571 = true;
                                        }
                                        var tr1_var581: Bool;
                                        if (!tr1_var571) {
                                            var tr1_var573: level.LevelMap;
                                            if (tr1_rtOwner0._level == null) {
                                                tr1_var573 = null;
                                            } else {
                                                tr1_var573 = tr1_rtOwner0._level.map;
                                            }
                                            var tr1_var575: Int = cast(tr1_rtLimit0, Int);
                                            var tr1_var578: Int = tr1_var478 + tr1_var49 * tr1_var573.wid;
                                            if (tr1_var578 >= tr1_var573.fastSpots.length) {
                                                tr1_var581 = false;
                                            } else {
                                                var tr1_var584: level.LevelTypes.SpotFlags = tr1_var573.fastSpots[tr1_var578];
                                                if (tr1_var584 != null && (tr1_var575 > 31 ? tr1_var584.high : tr1_var584.low) & 1 << tr1_var575 != 0) { tr1_var581 = true; } else { tr1_var581 = false; }
                                            }
                                        } else {
                                            tr1_var581 = true;
                                        }
                                        if (!tr1_var581) {
                                            tr1_var361 = false;
                                            break;
                                        }
                                        var tr1_var594: Int = tr1_var360 - tr1_var356;
                                        tr1_var360 = tr1_var594;
                                        if (tr1_var594 < 0) {
                                            tr1_var49 += tr1_var50;
                                            tr1_var360 += tr1_var353;
                                        }
                                    }
                                }
                                var860 = tr1_var361;
                            }
                        } else {
                            var tr1_var598: Int = tr1_var95;
                            var tr1_var599: Int = tr1_var106;
                            var tr1_var600: Int = tr1_var115;
                            var tr1_var601: Int = tr1_var126;
                            var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (!(tr1_var61(tr1_var95, tr1_var106) && tr1_var61(tr1_var115, tr1_var126))) {
                                var860 = false;
                            } else {
                                var tr1_var605: Int = tr1_var126 - tr1_var106;
                                var tr1_var606: Int = tr1_var115 - tr1_var95;
                                var tr1_var608: Int = (tr1_var605 < 0 ? -tr1_var605 : tr1_var605);
                                var tr1_var610: Int = (tr1_var606 < 0 ? -tr1_var606 : tr1_var606);
                                var tr1_var611: Bool = tr1_var608 > tr1_var610;
                                if (tr1_var611) {
                                    tr1_var598 = tr1_var106;
                                    tr1_var599 = tr1_var95;
                                    tr1_var600 = tr1_var126;
                                    tr1_var601 = tr1_var115;
                                }
                                if (tr1_var600 < tr1_var598) {
                                    var tr1_var612: Int = tr1_var598;
                                    tr1_var598 = tr1_var600;
                                    tr1_var600 = tr1_var612;
                                    var tr1_var613: Int = tr1_var599;
                                    tr1_var599 = tr1_var601;
                                    tr1_var601 = tr1_var613;
                                }
                                var tr1_var614: Int = tr1_var600 - tr1_var598;
                                var tr1_var615: Int;
                                var tr1_var615: Int = tr1_var601 - tr1_var599;
                                var tr1_var619T: Int = (tr1_var615 < 0 ? -tr1_var615 : tr1_var615);
                                var tr1_var619: Int = Math.floor(tr1_var619T);
                                var tr1_var623: Int = Math.floor(tr1_var614 / 2.0);
                                var tr1_var624: Int = tr1_var599;
                                var tr1_var625: Int = (tr1_var599 < tr1_var601 ? 1 : -1);
                                var tr1_var626: Bool = true;
                                if (tr1_var611) {
                                    for (tr1_var630 in tr1_var598...(tr1_var600 + 1)) {
                                        if (!tr1_var61(tr1_var624, tr1_var630)) {
                                            tr1_var626 = false;
                                            break;
                                        }
                                        var tr1_var633: Int = tr1_var623 - tr1_var619;
                                        tr1_var623 = tr1_var633;
                                        if (tr1_var633 < 0) {
                                            tr1_var624 += tr1_var625;
                                            tr1_var623 += tr1_var614;
                                        }
                                    }
                                } else {
                                    for (tr1_var640 in tr1_var598...(tr1_var600 + 1)) {
                                        if (!tr1_var61(tr1_var640, tr1_var624)) {
                                            tr1_var626 = false;
                                            break;
                                        }
                                        var tr1_var643: Int = tr1_var623 - tr1_var619;
                                        tr1_var623 = tr1_var643;
                                        if (tr1_var643 < 0) {
                                            tr1_var624 += tr1_var625;
                                            tr1_var623 += tr1_var614;
                                        }
                                    }
                                }
                                var860 = tr1_var626;
                            }
                        }
                    }
                } else {
                    var860 = false;
                }
                if (var860) {
                    onIt = e1;
                    break;
                }
            }
            for (e2 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 40423) : Array<pow.PolloPower>)) {
                var var1524 = e2._level != null && (e2._level == null ? null : e2._level.map) != null && ((e2._level == null ? null : e2._level.map).hasColl(e2.cx, e2.cy + 1) && e2.yr >= (e2._level == null ? null : e2._level.map).getGroundYr(e2.cx, e2.cy, e2.xr, e2.yr) && e2.dy == 0.0 || !e2.ignoreSlopes && Math.abs(e2.dy) < 0.1 && ({ var slopeMap: LevelMap = (e2._level == null ? null : e2._level.map); var slopeX: Int = e2.cx; var slopeY: Int = e2.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                var var1541: Bool;
                if (var1524) {
                    var delta = (e2.cx + e2.xr) * 24.0 - (this.cx + this.xr) * 24.0;
                    var1541 = (delta < 0.0 ? -delta : delta) <= 18.0;
                } else var1541 = false;
                var var1588: Bool;
                if (var1541 && e2.cy == this.cy) {
                    var is4: Bool;
                    var tr2_rtFlag0:Bool = false;
                    var tr2_rtLimit0:Null<Int> = null;
                    var tr2_rtOwner0:Entity = this;
                    var tr2_var13: Bool;
                    if (Std.is(e2, en.inter.Door) || Std.is(e2, en.active.EtheralDoorSocle)) {
                        var tr2_var9: level.LevelMap;
                        if (this._level == null) {
                            tr2_var9 = null;
                        } else {
                            tr2_var9 = this._level.map;
                        }
                        var tr2_eCx: Int = e2.cx;
                        var tr2_eCy: Int = e2.cy;
                        tr2_var13 = tr2_var9.hasColl(tr2_eCx, tr2_eCy);
                    } else {
                        tr2_var13 = false;
                    }
                    if (tr2_var13) {
                        var1588 = super.sightCheckCase(e2.cx - 1, e2.cy, (null : Null<Int>)) || super.sightCheckCase(e2.cx + 1, e2.cy, (null : Null<Int>));
                    } else {
                        var tr2_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                        var tr2_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                        var tr2_var115: Int = Std.int((e2.cx + e2.xr) * 24.0 / 24.0);
                        var tr2_var126: Int = Std.int(((e2.cy + e2.yr) * 24.0 - e2.hei * 0.5) / 24.0);
                        if (tr2_rtLimit0 != null) {
                            var tr2_var127: Int = tr2_var95;
                            var tr2_var29: Int = tr2_var106;
                            var tr2_var30: Int = tr2_var115;
                            var tr2_var31: Int = tr2_var126;
                            var tr2_var129: level.LevelMap;
                            if ((this : Entity)._level == null) {
                                tr2_var129 = null;
                            } else {
                                tr2_var129 = (this : Entity)._level.map;
                            }
                            var tr2_var37: Bool;
                            if (!(tr2_var95 >= 0 && tr2_var95 < tr2_var129.wid && tr2_var106 >= 0 && tr2_var106 < tr2_var129.hei) || tr2_var129.hasColl(tr2_var95, tr2_var106) && tr2_var129.collisions[tr2_var95 + tr2_var106 * tr2_var129.wid] & 4 == 0) {
                                if (tr2_rtFlag0) {
                                    var tr2_var16: level.LevelMap;
                                    if ((this : Entity)._level == null) {
                                        tr2_var16 = null;
                                    } else {
                                        tr2_var16 = (this : Entity)._level.map;
                                    }
                                    if (tr2_var95 >= 0 && tr2_var95 < tr2_var16.wid && tr2_var106 >= 0 && tr2_var106 < tr2_var16.hei) {
                                        if (tr2_var16.collisions[tr2_var95 + tr2_var106 * tr2_var16.wid] & 8 != 0) {
                                            if (tr2_var16.hasColl(tr2_var95, tr2_var106 + 1)) {
                                                var tr2_rtIndex = tr2_var106 - 1;
                                                tr2_var37 = tr2_var95 >= 0 && tr2_var95 < tr2_var16.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var16.hei && tr2_var16.collisions[tr2_var95 + (tr2_rtIndex) * tr2_var16.wid] & 512 != 0;
                                            } else {
                                                tr2_var37 = true;
                                            }
                                        } else {
                                            tr2_var37 = false;
                                        }
                                    } else {
                                        tr2_var37 = false;
                                    }
                                } else {
                                    tr2_var37 = false;
                                }
                            } else {
                                tr2_var37 = true;
                            }
                            var tr2_var40: Bool;
                            if (!tr2_var37) {
                                var tr2_var215: level.LevelMap;
                                if ((this : Entity)._level == null) {
                                    tr2_var215 = null;
                                } else {
                                    tr2_var215 = (this : Entity)._level.map;
                                }
                                var tr2_var217: Int = cast(tr2_rtLimit0, Int);
                                var tr2_var220: Int = tr2_var95 + tr2_var106 * tr2_var215.wid;
                                if (tr2_var220 >= tr2_var215.fastSpots.length) {
                                    tr2_var40 = false;
                                } else {
                                    var tr2_var41: level.LevelTypes.SpotFlags = tr2_var215.fastSpots[tr2_var220];
                                    if (tr2_var41 != null && (tr2_var217 > 31 ? tr2_var41.high : tr2_var41.low) & 1 << tr2_var217 != 0) { tr2_var40 = true; } else { tr2_var40 = false; }
                                }
                            } else {
                                tr2_var40 = true;
                            }
                            var tr2_var341: Bool;
                            if (tr2_var40) {
                                var tr2_var231: level.LevelMap;
                                if ((this : Entity)._level == null) {
                                    tr2_var231 = null;
                                } else {
                                    tr2_var231 = (this : Entity)._level.map;
                                }
                                var tr2_var44: Bool;
                                if (!(tr2_var115 >= 0 && tr2_var115 < tr2_var231.wid && tr2_var126 >= 0 && tr2_var126 < tr2_var231.hei) || tr2_var231.hasColl(tr2_var115, tr2_var126) && tr2_var231.collisions[tr2_var115 + tr2_var126 * tr2_var231.wid] & 4 == 0) {
                                    if (tr2_rtFlag0) {
                                        var tr2_var35: level.LevelMap;
                                        if ((this : Entity)._level == null) {
                                            tr2_var35 = null;
                                        } else {
                                            tr2_var35 = (this : Entity)._level.map;
                                        }
                                        if (tr2_var115 >= 0 && tr2_var115 < tr2_var35.wid && tr2_var126 >= 0 && tr2_var126 < tr2_var35.hei) {
                                            if (tr2_var35.collisions[tr2_var115 + tr2_var126 * tr2_var35.wid] & 8 != 0) {
                                                if (tr2_var35.hasColl(tr2_var115, tr2_var126 + 1)) {
                                                    var tr2_rtIndex = tr2_var126 - 1;
                                                    tr2_var44 = tr2_var115 >= 0 && tr2_var115 < tr2_var35.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var35.hei && tr2_var35.collisions[tr2_var115 + (tr2_rtIndex) * tr2_var35.wid] & 512 != 0;
                                                } else {
                                                    tr2_var44 = true;
                                                }
                                            } else {
                                                tr2_var44 = false;
                                            }
                                        } else {
                                            tr2_var44 = false;
                                        }
                                    } else {
                                        tr2_var44 = false;
                                    }
                                } else {
                                    tr2_var44 = true;
                                }
                                var tr2_var45: Bool;
                                if (!tr2_var44) {
                                    var tr2_var322: level.LevelMap;
                                    if ((this : Entity)._level == null) {
                                        tr2_var322 = null;
                                    } else {
                                        tr2_var322 = (this : Entity)._level.map;
                                    }
                                    var tr2_var324: Int = cast(tr2_rtLimit0, Int);
                                    var tr2_var327: Int = tr2_var115 + tr2_var126 * tr2_var322.wid;
                                    if (tr2_var327 >= tr2_var322.fastSpots.length) {
                                        tr2_var45 = false;
                                    } else {
                                        var tr2_var332: level.LevelTypes.SpotFlags = tr2_var322.fastSpots[tr2_var327];
                                        if (tr2_var332 != null && (tr2_var324 > 31 ? tr2_var332.high : tr2_var332.low) & 1 << tr2_var324 != 0) { tr2_var45 = true; } else { tr2_var45 = false; }
                                    }
                                } else {
                                    tr2_var45 = true;
                                }
                                tr2_var341 = !tr2_var45;
                            } else {
                                tr2_var341 = true;
                            }
                            if (tr2_var341) {
                                var1588 = false;
                            } else {
                                var tr2_var344: Int = tr2_var126 - tr2_var106;
                                var tr2_var345: Int = tr2_var115 - tr2_var95;
                                var tr2_var347: Int = (tr2_var344 < 0 ? -tr2_var344 : tr2_var344);
                                var tr2_var349: Int = (tr2_var345 < 0 ? -tr2_var345 : tr2_var345);
                                var tr2_var350: Bool = tr2_var347 > tr2_var349;
                                if (tr2_var350) {
                                    tr2_var127 = tr2_var106;
                                    tr2_var29 = tr2_var95;
                                    tr2_var30 = tr2_var126;
                                    tr2_var31 = tr2_var115;
                                }
                                if (tr2_var30 < tr2_var127) {
                                    var tr2_var351: Int = tr2_var127;
                                    tr2_var127 = tr2_var30;
                                    tr2_var30 = tr2_var351;
                                    var tr2_var352: Int = tr2_var29;
                                    tr2_var29 = tr2_var31;
                                    tr2_var31 = tr2_var352;
                                }
                                var tr2_var353: Int = tr2_var30 - tr2_var127;
                                var tr2_var354: Int;
                                var tr2_var354: Int = tr2_var31 - tr2_var29;
                                var tr2_var356T: Int = (tr2_var354 < 0 ? -tr2_var354 : tr2_var354);
                                var tr2_var356: Int = Math.floor(tr2_var356T);
                                var tr2_var360: Int = Math.floor(tr2_var353 / 2.0);
                                var tr2_var49: Int = tr2_var29;
                                var tr2_var50: Int = (tr2_var29 < tr2_var31 ? 1 : -1);
                                var tr2_var361: Bool = true;
                                if (tr2_var350) {
                                    for (tr2_var362 in tr2_var127...(tr2_var30 + 1)) {
                                        var tr2_var364: level.LevelMap;
                                        if (tr2_rtOwner0._level == null) {
                                            tr2_var364 = null;
                                        } else {
                                            tr2_var364 = tr2_rtOwner0._level.map;
                                        }
                                        var tr2_var58: Bool;
                                        if (!(tr2_var49 >= 0 && tr2_var49 < tr2_var364.wid && tr2_var362 >= 0 && tr2_var362 < tr2_var364.hei) || (tr2_var49 >= 0 && tr2_var49 < tr2_var364.wid && tr2_var362 >= 0 && tr2_var362 < tr2_var364.hei ? tr2_var364.collisions[tr2_var49 + tr2_var362 * tr2_var364.wid] & 1 != 0 : true) && tr2_var364.collisions[tr2_var49 + tr2_var362 * tr2_var364.wid] & 4 == 0) {
                                            if (tr2_rtFlag0) {
                                                var tr2_var397: level.LevelMap;
                                                if (tr2_rtOwner0._level == null) {
                                                    tr2_var397 = null;
                                                } else {
                                                    tr2_var397 = tr2_rtOwner0._level.map;
                                                }
                                                if (tr2_var49 >= 0 && tr2_var49 < tr2_var397.wid && tr2_var362 >= 0 && tr2_var362 < tr2_var397.hei) {
                                                    if (tr2_var397.collisions[tr2_var49 + tr2_var362 * tr2_var397.wid] & 8 != 0) {
                                                        if (tr2_var397.hasColl(tr2_var49, tr2_var362 + 1)) {
                                                            var tr2_rtIndex = tr2_var362 - 1;
                                                            tr2_var58 = tr2_var49 >= 0 && tr2_var49 < tr2_var397.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var397.hei && tr2_var397.collisions[tr2_var49 + (tr2_rtIndex) * tr2_var397.wid] & 512 != 0;
                                                        } else {
                                                            tr2_var58 = true;
                                                        }
                                                    } else {
                                                        tr2_var58 = false;
                                                    }
                                                } else {
                                                    tr2_var58 = false;
                                                }
                                            } else {
                                                tr2_var58 = false;
                                            }
                                        } else {
                                            tr2_var58 = true;
                                        }
                                        var tr2_var60: Bool;
                                        if (!tr2_var58) {
                                            var tr2_var451: level.LevelMap;
                                            if (tr2_rtOwner0._level == null) {
                                                tr2_var451 = null;
                                            } else {
                                                tr2_var451 = tr2_rtOwner0._level.map;
                                            }
                                            var tr2_var453: Int = cast(tr2_rtLimit0, Int);
                                            var tr2_var456: Int = tr2_var49 + tr2_var362 * tr2_var451.wid;
                                            if (tr2_var456 >= tr2_var451.fastSpots.length) {
                                                tr2_var60 = false;
                                            } else {
                                                var tr2_var461: level.LevelTypes.SpotFlags = tr2_var451.fastSpots[tr2_var456];
                                                if (tr2_var461 != null && (tr2_var453 > 31 ? tr2_var461.high : tr2_var461.low) & 1 << tr2_var453 != 0) { tr2_var60 = true; } else { tr2_var60 = false; }
                                            }
                                        } else {
                                            tr2_var60 = true;
                                        }
                                        if (!tr2_var60) {
                                            tr2_var361 = false;
                                            break;
                                        }
                                        var tr2_var471: Int = tr2_var360 - tr2_var356;
                                        tr2_var360 = tr2_var471;
                                        if (tr2_var471 < 0) {
                                            tr2_var49 += tr2_var50;
                                            tr2_var360 += tr2_var353;
                                        }
                                    }
                                } else {
                                    for (tr2_var478 in tr2_var127...(tr2_var30 + 1)) {
                                        var tr2_var480: level.LevelMap;
                                        if (tr2_rtOwner0._level == null) {
                                            tr2_var480 = null;
                                        } else {
                                            tr2_var480 = tr2_rtOwner0._level.map;
                                        }
                                        var tr2_var571: Bool;
                                        if (!(tr2_var478 >= 0 && tr2_var478 < tr2_var480.wid && tr2_var49 >= 0 && tr2_var49 < tr2_var480.hei) || (tr2_var478 >= 0 && tr2_var478 < tr2_var480.wid && tr2_var49 >= 0 && tr2_var49 < tr2_var480.hei ? tr2_var480.collisions[tr2_var478 + tr2_var49 * tr2_var480.wid] & 1 != 0 : true) && tr2_var480.collisions[tr2_var478 + tr2_var49 * tr2_var480.wid] & 4 == 0) {
                                            if (tr2_rtFlag0) {
                                                var tr2_var516: level.LevelMap;
                                                if (tr2_rtOwner0._level == null) {
                                                    tr2_var516 = null;
                                                } else {
                                                    tr2_var516 = tr2_rtOwner0._level.map;
                                                }
                                                if (tr2_var478 >= 0 && tr2_var478 < tr2_var516.wid && tr2_var49 >= 0 && tr2_var49 < tr2_var516.hei) {
                                                    if (tr2_var516.collisions[tr2_var478 + tr2_var49 * tr2_var516.wid] & 8 != 0) {
                                                        if (tr2_var516.hasColl(tr2_var478, tr2_var49 + 1)) {
                                                            var tr2_rtIndex = tr2_var49 - 1;
                                                            tr2_var571 = tr2_var478 >= 0 && tr2_var478 < tr2_var516.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var516.hei && tr2_var516.collisions[tr2_var478 + (tr2_rtIndex) * tr2_var516.wid] & 512 != 0;
                                                        } else {
                                                            tr2_var571 = true;
                                                        }
                                                    } else {
                                                        tr2_var571 = false;
                                                    }
                                                } else {
                                                    tr2_var571 = false;
                                                }
                                            } else {
                                                tr2_var571 = false;
                                            }
                                        } else {
                                            tr2_var571 = true;
                                        }
                                        var tr2_var581: Bool;
                                        if (!tr2_var571) {
                                            var tr2_var573: level.LevelMap;
                                            if (tr2_rtOwner0._level == null) {
                                                tr2_var573 = null;
                                            } else {
                                                tr2_var573 = tr2_rtOwner0._level.map;
                                            }
                                            var tr2_var575: Int = cast(tr2_rtLimit0, Int);
                                            var tr2_var578: Int = tr2_var478 + tr2_var49 * tr2_var573.wid;
                                            if (tr2_var578 >= tr2_var573.fastSpots.length) {
                                                tr2_var581 = false;
                                            } else {
                                                var tr2_var584: level.LevelTypes.SpotFlags = tr2_var573.fastSpots[tr2_var578];
                                                if (tr2_var584 != null && (tr2_var575 > 31 ? tr2_var584.high : tr2_var584.low) & 1 << tr2_var575 != 0) { tr2_var581 = true; } else { tr2_var581 = false; }
                                            }
                                        } else {
                                            tr2_var581 = true;
                                        }
                                        if (!tr2_var581) {
                                            tr2_var361 = false;
                                            break;
                                        }
                                        var tr2_var594: Int = tr2_var360 - tr2_var356;
                                        tr2_var360 = tr2_var594;
                                        if (tr2_var594 < 0) {
                                            tr2_var49 += tr2_var50;
                                            tr2_var360 += tr2_var353;
                                        }
                                    }
                                }
                                var1588 = tr2_var361;
                            }
                        } else {
                            var tr2_var598: Int = tr2_var95;
                            var tr2_var599: Int = tr2_var106;
                            var tr2_var600: Int = tr2_var115;
                            var tr2_var601: Int = tr2_var126;
                            var tr2_var61: ((Int, Int) -> Bool) = (tr2_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (!(tr2_var61(tr2_var95, tr2_var106) && tr2_var61(tr2_var115, tr2_var126))) {
                                var1588 = false;
                            } else {
                                var tr2_var605: Int = tr2_var126 - tr2_var106;
                                var tr2_var606: Int = tr2_var115 - tr2_var95;
                                var tr2_var608: Int = (tr2_var605 < 0 ? -tr2_var605 : tr2_var605);
                                var tr2_var610: Int = (tr2_var606 < 0 ? -tr2_var606 : tr2_var606);
                                var tr2_var611: Bool = tr2_var608 > tr2_var610;
                                if (tr2_var611) {
                                    tr2_var598 = tr2_var106;
                                    tr2_var599 = tr2_var95;
                                    tr2_var600 = tr2_var126;
                                    tr2_var601 = tr2_var115;
                                }
                                if (tr2_var600 < tr2_var598) {
                                    var tr2_var612: Int = tr2_var598;
                                    tr2_var598 = tr2_var600;
                                    tr2_var600 = tr2_var612;
                                    var tr2_var613: Int = tr2_var599;
                                    tr2_var599 = tr2_var601;
                                    tr2_var601 = tr2_var613;
                                }
                                var tr2_var614: Int = tr2_var600 - tr2_var598;
                                var tr2_var615: Int;
                                var tr2_var615: Int = tr2_var601 - tr2_var599;
                                var tr2_var619T: Int = (tr2_var615 < 0 ? -tr2_var615 : tr2_var615);
                                var tr2_var619: Int = Math.floor(tr2_var619T);
                                var tr2_var623: Int = Math.floor(tr2_var614 / 2.0);
                                var tr2_var624: Int = tr2_var599;
                                var tr2_var625: Int = (tr2_var599 < tr2_var601 ? 1 : -1);
                                var tr2_var626: Bool = true;
                                if (tr2_var611) {
                                    for (tr2_var630 in tr2_var598...(tr2_var600 + 1)) {
                                        if (!tr2_var61(tr2_var624, tr2_var630)) {
                                            tr2_var626 = false;
                                            break;
                                        }
                                        var tr2_var633: Int = tr2_var623 - tr2_var619;
                                        tr2_var623 = tr2_var633;
                                        if (tr2_var633 < 0) {
                                            tr2_var624 += tr2_var625;
                                            tr2_var623 += tr2_var614;
                                        }
                                    }
                                } else {
                                    for (tr2_var640 in tr2_var598...(tr2_var600 + 1)) {
                                        if (!tr2_var61(tr2_var640, tr2_var624)) {
                                            tr2_var626 = false;
                                            break;
                                        }
                                        var tr2_var643: Int = tr2_var623 - tr2_var619;
                                        tr2_var623 = tr2_var643;
                                        if (tr2_var643 < 0) {
                                            tr2_var624 += tr2_var625;
                                            tr2_var623 += tr2_var614;
                                        }
                                    }
                                }
                                var1588 = tr2_var626;
                            }
                        }
                    }
                } else {
                    var1588 = false;
                }
                if (var1588) {
                    onIt = e2;
                    break;
                }
            }
            if (this.active && onIt != null) {
                this.trigger(onIt);
            }
            if (!this.active && this.multiUse && onIt == null) {
                this.lastTriggerer = null;
                this.active = true;
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.PressurePlate.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.PressurePlate.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.active ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var var16: Int = (this.multiUse ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out3.b);
        var pos3: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos3 + 1;
        b3[pos3] = var16;
        __ctx.addKnownRef(this.lastTriggerer);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("active");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("multiUse");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("lastTriggerer");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("Entity"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.PressurePlate.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.active = __ctx.input.get(__ctx.inPos++) != 0;
        this.multiUse = __ctx.input.get(__ctx.inPos++) != 0;
        this.lastTriggerer = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
    }

    public static function __anon_24341(all: Array<Dynamic>, x: Int): Bool {
        for (e in (cast all : Array<en.ltrap.TriggeredSpikes>)) {
            if (e.cx == x) {
                e.toggle(false);
                return true;
            }
        }
        return false;
    }
}
