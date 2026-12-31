// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

class PressurePlate extends en.Interactive {
    public static var __eclids: Array<Int> = [35861, 47977, 38538];

    @:s public var active: Bool;
    @:s public var multiUse: Bool;
    @:s public var lastTriggerer: Entity;
    public var cogs: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.multiUse = false;
        this.active = true;
        super.setAffectS(31, 99999.0);
        super.disableAllPhysics();
    }

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = cast 0;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "pressurePlateBottom", n);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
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
        var cogs: HSprite = this.cogs;
        if (cogs != null && cogs.parent != null) {
            cogs.parent.removeChild(cogs);
        }
        this.lastTriggerer = null;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var cogs: HSprite = this.cogs;
        cogs.x = (this.cx + this.xr) * 24.0;
        cogs.y = (this.cy + this.yr) * 24.0 - 1.0;
        var spr: HSprite = this.spr;
        spr.y += (this.active ? -1 : 4);
        if (this.active && this.spr.get_colorMatrix() != null) {
            this.spr.set_colorMatrix(null);
        }
        if (!this.active && this.spr.get_colorMatrix() == null) {
            var value: Null<Float> = 0.6;
            var value2: Null<Float> = null;
            if (value == null) {
                value = 1.0;
            }
            if (null == null) {
                value2 = 1.0 - cast(value, Float);
            }
            var value3: Float = cast(value, Float) * (cast 0) / 255.0;
            var value4: Float = cast(value, Float) * (cast 0) / 255.0;
            var value5: Float = cast(value, Float) * (cast 0) / 255.0;
            var values: Array<Float> = [cast(value2, Float) + value3, value4, value5, 0.0, value3, cast(value2, Float) + value4, value5, 0.0, value3, value4, cast(value2, Float) + value5, 0.0, 0.0, 0.0, 0.0, 1.0];
            this.spr.set_colorMatrix(h3d.Matrix.L(values));
        }
        if (this.active && !this.cd.hasSetS("fx", 0.06, false) && !this.multiUse) {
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
            this.cd.setF("lock", 0.2 * this.cd.baseFps, false);
        } else {
            this.cd.setF("delayedTrigger", 0.17 * this.cd.baseFps, false);
            this.cd.setF("fxTrigger", 0.15 * this.cd.baseFps, false);
            this.cd.setF("lock", 0.3 * this.cd.baseFps, false);
        }
        super.colorBlink(16777215, cast 1, 0.3);
        this._level.lAudio.playEvent(hxd.Res.sfx.inter.mechanism1, null, null, null);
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
        var entitys: Array<Entity> = ([] : Array<Entity>);
        for (item in (cast this._level.entitiesByClass.get(38538) : Array<Entity>)) {
            var cellToRoom2: Int;
            if (item._level == null) {
                cellToRoom2 = -1;
            } else {
                var levelMap: LevelMap = (item._level == null ? null : item._level.map);
                var cx2: Int = item.cx;
                var cy2: Int = item.cy;
                var cellToRoom: Int = (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei ? levelMap.cellToRoom[cx2 + cy2 * levelMap.wid] : -1);
                cellToRoom2 = cellToRoom;
            }
            var cellToRoom: Int;
            if (self._level == null) {
                cellToRoom = -1;
            } else {
                var levelMap2: LevelMap = (self._level == null ? null : self._level.map);
                var cx3: Int = self.cx;
                var cy3: Int = self.cy;
                var cellToRoom2: Int = (cx3 >= 0 && cx3 < levelMap2.wid && cy3 >= 0 && cy3 < levelMap2.hei ? levelMap2.cellToRoom[cx3 + cy3 * levelMap2.wid] : -1);
                cellToRoom = cellToRoom2;
            }
            if (cellToRoom2 == cellToRoom && (Std.is(item, en.Interactive) && (cast item : en.Interactive).triggerability != Triggerability.Never || Std.is(item, en.ltrap.TriggeredPF) || Std.is(item, en.ltrap.TriggeredSpikes))) {
                entitys.push(item);
            }
        }
        var targets: Array<Entity> = entitys;
        var triggeredSomething: Bool = false;
        if (this.triggerId == null) {
            var dh: tool.DecisionHelper<Entity> = new tool.DecisionHelper<Entity>((cast entitys : Array<Entity>));
            dh.score(function(element1) {
                var dx: Float = self.cx - element1.cx;
                return -(dx < 0.0 ? -dx : dx);
            });
            dh.score(function(element2) {
                var dy: Float = self.cy - element2.cy;
                return -(dy < 0.0 ? -dy : dy) * 0.05;
            });
            dh.remove(function(element3) {
                return Std.is(element3, en.ltrap.TriggeredSpikes);
            });
            var e: Entity = dh.getBest();
            triggeredSomething = this.executeOn(e, by) || triggeredSomething;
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
            var interactive: en.Interactive = (cast e : en.Interactive);
            var enumIndex: Int = Type.enumIndex(interactive.triggerability);
            switch (enumIndex) {
                case 0:
                case 1:
                    interactive.triggerability = Triggerability.Never;
                    interactive.onDistantTrigger(this, by);
                case 2:
                    interactive.onDistantTrigger(this, by);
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
            for (item in (cast this._level.entitiesByClass.get(4391) : Array<en.ltrap.TriggeredPF>)) {
                var cellToRoom2: Int;
                if (item._level == null) {
                    cellToRoom2 = -1;
                } else {
                    var levelMap: LevelMap = (item._level == null ? null : item._level.map);
                    var cx2: Int;
                    cx2 = item.cx;
                    var cy2: Int;
                    cy2 = item.cy;
                    var cellToRoom: Int = (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei ? levelMap.cellToRoom[cx2 + cy2 * levelMap.wid] : -1);
                    cellToRoom2 = cellToRoom;
                }
                var cellToRoom: Int;
                if (pe._level == null) {
                    cellToRoom = -1;
                } else {
                    var levelMap2: LevelMap = (pe._level == null ? null : pe._level.map);
                    var peCx: Int;
                    peCx = pe.cx;
                    var peCy: Int;
                    peCy = pe.cy;
                    var cellToRoom2: Int = (peCx >= 0 && peCx < levelMap2.wid && peCy >= 0 && peCy < levelMap2.hei ? levelMap2.cellToRoom[peCx + peCy * levelMap2.wid] : -1);
                    cellToRoom = cellToRoom2;
                }
                if (cellToRoom2 == cellToRoom && item.cy == pe.cy) {
                    all.push(item);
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
            var pe: en.ltrap.TriggeredSpikes = (cast e : en.ltrap.TriggeredSpikes);
            pe.toggle(false);
            if (noLoop) {
                return true;
            }
            var all: Array<en.ltrap.TriggeredSpikes> = ([] : Array<en.ltrap.TriggeredSpikes>);
            for (item2 in (cast this._level.entitiesByClass.get(38199) : Array<en.ltrap.TriggeredSpikes>)) {
                var cellToRoom: Int;
                if (item2._level == null) {
                    cellToRoom = -1;
                } else {
                    var levelMap3: LevelMap = (item2._level == null ? null : item2._level.map);
                    var cx3: Int;
                    cx3 = item2.cx;
                    var cy3: Int;
                    cy3 = item2.cy;
                    var cellToRoom3: Int = (cx3 >= 0 && cx3 < levelMap3.wid && cy3 >= 0 && cy3 < levelMap3.hei ? levelMap3.cellToRoom[cx3 + cy3 * levelMap3.wid] : -1);
                    cellToRoom = cellToRoom3;
                }
                var cellToRoom2: Int;
                if (pe._level == null) {
                    cellToRoom2 = -1;
                } else {
                    var levelMap4: LevelMap = (pe._level == null ? null : pe._level.map);
                    var pe1Cx: Int;
                    pe1Cx = pe.cx;
                    var pe1Cy: Int;
                    pe1Cy = pe.cy;
                    var cellToRoom4: Int = (pe1Cx >= 0 && pe1Cx < levelMap4.wid && pe1Cy >= 0 && pe1Cy < levelMap4.hei ? levelMap4.cellToRoom[pe1Cx + pe1Cy * levelMap4.wid] : -1);
                    cellToRoom2 = cellToRoom4;
                }
                if (cellToRoom == cellToRoom2 && item2.cy == pe.cy) {
                    all.push(item2);
                }
            }
            toggleAt = function(x: Int): Bool {
                for (e in all) {
                    if (e.cx == x) {
                        e.toggle(false);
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
        return false;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.cd.has("lock")) {
            var onIt: Entity = null;
            for (e in (cast this._level.entitiesByClass.get(60929) : Array<en.Hero>)) {
                var value = e._level != null && (e._level == null ? null : e._level.map) != null && ((e._level == null ? null : e._level.map).hasColl(e.cx, e.cy + 1) && e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = (e._level == null ? null : e._level.map); var slopeX: Int = e.cx; var slopeY: Int = e.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                var inRange: Bool;
                if (value) {
                    var delta = (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0;
                    inRange = (delta < 0.0 ? -delta : delta) <= 18.0;
                } else inRange = false;
                var tr0_var361_2: Bool;
                if (inRange && e.cy == this.cy) {
                    var is2: Bool;
                    var tr0_rtFlag0:Bool = false;
                    var tr0_rtLimit0:Null<Int> = null;
                    var tr0_rtOwner0:Entity = this;
                    var hasColl: Bool;
                    if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                        var levelMap: level.LevelMap;
                        if (this._level == null) {
                            levelMap = null;
                        } else {
                            levelMap = this._level.map;
                        }
                        var tr0_eCx: Int = e.cx;
                        var tr0_eCy: Int = e.cy;
                        hasColl = levelMap.hasColl(tr0_eCx, tr0_eCy);
                    } else {
                        hasColl = false;
                    }
                    if (hasColl) {
                        tr0_var361_2 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                    } else {
                        var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                        var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                        var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                        var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                        if (tr0_rtLimit0 != null) {
                            var tr0_var127: Int = cx;
                            var tr0_var29: Int = centerCy;
                            var tr0_var30: Int = eCx;
                            var tr0_var31: Int = eCenterCy;
                            var levelMap: level.LevelMap;
                            if ((this : Entity)._level == null) {
                                levelMap = null;
                            } else {
                                levelMap = (this : Entity)._level.map;
                            }
                            var tr0_var37: Bool;
                            if (!(cx >= 0 && cx < levelMap.wid && centerCy >= 0 && centerCy < levelMap.hei) || levelMap.hasColl(cx, centerCy) && levelMap.collisions[cx + centerCy * levelMap.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    var levelMap: level.LevelMap;
                                    if ((this : Entity)._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = (this : Entity)._level.map;
                                    }
                                    if (cx >= 0 && cx < levelMap.wid && centerCy >= 0 && centerCy < levelMap.hei) {
                                        if (levelMap.collisions[cx + centerCy * levelMap.wid] & 8 != 0) {
                                            if (levelMap.hasColl(cx, centerCy + 1)) {
                                                var tr0_rtIndex = centerCy - 1;
                                                tr0_var37 = cx >= 0 && cx < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[cx + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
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
                                var levelMap: level.LevelMap;
                                if ((this : Entity)._level == null) {
                                    levelMap = null;
                                } else {
                                    levelMap = (this : Entity)._level.map;
                                }
                                var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                                var cellIdx: Int = cx + centerCy * levelMap.wid;
                                if (cellIdx >= levelMap.fastSpots.length) {
                                    tr0_var40 = false;
                                } else {
                                    var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                    if (fastSpot != null && (tr0_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                                }
                            } else {
                                tr0_var40 = true;
                            }
                            var tr0_var341: Bool;
                            if (tr0_var40) {
                                var levelMap: level.LevelMap;
                                if ((this : Entity)._level == null) {
                                    levelMap = null;
                                } else {
                                    levelMap = (this : Entity)._level.map;
                                }
                                var tr0_var44: Bool;
                                if (!(eCx >= 0 && eCx < levelMap.wid && eCenterCy >= 0 && eCenterCy < levelMap.hei) || levelMap.hasColl(eCx, eCenterCy) && levelMap.collisions[eCx + eCenterCy * levelMap.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        var levelMap: level.LevelMap;
                                        if ((this : Entity)._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = (this : Entity)._level.map;
                                        }
                                        if (eCx >= 0 && eCx < levelMap.wid && eCenterCy >= 0 && eCenterCy < levelMap.hei) {
                                            if (levelMap.collisions[eCx + eCenterCy * levelMap.wid] & 8 != 0) {
                                                if (levelMap.hasColl(eCx, eCenterCy + 1)) {
                                                    var tr0_rtIndex = eCenterCy - 1;
                                                    tr0_var44 = eCx >= 0 && eCx < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[eCx + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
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
                                    var levelMap: level.LevelMap;
                                    if ((this : Entity)._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = (this : Entity)._level.map;
                                    }
                                    var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                    var cellIdx: Int = eCx + eCenterCy * levelMap.wid;
                                    if (cellIdx >= levelMap.fastSpots.length) {
                                        tr0_var45 = false;
                                    } else {
                                        var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                        if (fastSpot != null && (tr0_var324 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                    }
                                } else {
                                    tr0_var45 = true;
                                }
                                tr0_var341 = !tr0_var45;
                            } else {
                                tr0_var341 = true;
                            }
                            if (tr0_var341) {
                                tr0_var361_2 = false;
                            } else {
                                var diff: Int = eCenterCy - centerCy;
                                var diff2: Int = eCx - cx;
                                var absDiff: Int = (diff < 0 ? -diff : diff);
                                var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                                var tr0_var350: Bool = absDiff > absDiff2;
                                if (tr0_var350) {
                                    tr0_var127 = centerCy;
                                    tr0_var29 = cx;
                                    tr0_var30 = eCenterCy;
                                    tr0_var31 = eCx;
                                }
                                if (tr0_var30 < tr0_var127) {
                                    var tr0_var351: Int = tr0_var127;
                                    tr0_var127 = tr0_var30;
                                    tr0_var30 = tr0_var351;
                                    var tr0_var352: Int = tr0_var29;
                                    tr0_var29 = tr0_var31;
                                    tr0_var31 = tr0_var352;
                                }
                                var diff3: Int = tr0_var30 - tr0_var127;
                                var tr0_var354: Int;
                                var diff4: Int = tr0_var31 - tr0_var29;
                                var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                                var absDiff4: Int = Math.floor(absDiff3);
                                var tr0_var360: Int = Math.floor(diff3 / 2.0);
                                var tr0_var49: Int = tr0_var29;
                                var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                                var tr0_var361: Bool = true;
                                if (tr0_var350) {
                                    for (i in tr0_var127...(tr0_var30 + 1)) {
                                        var levelMap: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var58: Bool;
                                        if (!(tr0_var49 >= 0 && tr0_var49 < levelMap.wid && i >= 0 && i < levelMap.hei) || (tr0_var49 >= 0 && tr0_var49 < levelMap.wid && i >= 0 && i < levelMap.hei ? levelMap.collisions[tr0_var49 + i * levelMap.wid] & 1 != 0 : true) && levelMap.collisions[tr0_var49 + i * levelMap.wid] & 4 == 0) {
                                            if (tr0_rtFlag0) {
                                                var levelMap: level.LevelMap;
                                                if (tr0_rtOwner0._level == null) {
                                                    levelMap = null;
                                                } else {
                                                    levelMap = tr0_rtOwner0._level.map;
                                                }
                                                if (tr0_var49 >= 0 && tr0_var49 < levelMap.wid && i >= 0 && i < levelMap.hei) {
                                                    if (levelMap.collisions[tr0_var49 + i * levelMap.wid] & 8 != 0) {
                                                        if (levelMap.hasColl(tr0_var49, i + 1)) {
                                                            var tr0_rtIndex = i - 1;
                                                            tr0_var58 = tr0_var49 >= 0 && tr0_var49 < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[tr0_var49 + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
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
                                            var levelMap: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                levelMap = null;
                                            } else {
                                                levelMap = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                            var cellIdx: Int = tr0_var49 + i * levelMap.wid;
                                            if (cellIdx >= levelMap.fastSpots.length) {
                                                tr0_var60 = false;
                                            } else {
                                                var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                                if (fastSpot != null && (tr0_var453 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                            }
                                        } else {
                                            tr0_var60 = true;
                                        }
                                        if (!tr0_var60) {
                                            tr0_var361 = false;
                                            break;
                                        }
                                        var diff: Int = tr0_var360 - absDiff4;
                                        tr0_var360 = diff;
                                        if (diff < 0) {
                                            tr0_var49 += tr0_var50;
                                            tr0_var360 += diff3;
                                        }
                                    }
                                } else {
                                    for (i in tr0_var127...(tr0_var30 + 1)) {
                                        var levelMap: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var571: Bool;
                                        if (!(i >= 0 && i < levelMap.wid && tr0_var49 >= 0 && tr0_var49 < levelMap.hei) || (i >= 0 && i < levelMap.wid && tr0_var49 >= 0 && tr0_var49 < levelMap.hei ? levelMap.collisions[i + tr0_var49 * levelMap.wid] & 1 != 0 : true) && levelMap.collisions[i + tr0_var49 * levelMap.wid] & 4 == 0) {
                                            if (tr0_rtFlag0) {
                                                var levelMap: level.LevelMap;
                                                if (tr0_rtOwner0._level == null) {
                                                    levelMap = null;
                                                } else {
                                                    levelMap = tr0_rtOwner0._level.map;
                                                }
                                                if (i >= 0 && i < levelMap.wid && tr0_var49 >= 0 && tr0_var49 < levelMap.hei) {
                                                    if (levelMap.collisions[i + tr0_var49 * levelMap.wid] & 8 != 0) {
                                                        if (levelMap.hasColl(i, tr0_var49 + 1)) {
                                                            var tr0_rtIndex = tr0_var49 - 1;
                                                            tr0_var571 = i >= 0 && i < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[i + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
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
                                            var levelMap: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                levelMap = null;
                                            } else {
                                                levelMap = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                            var cellIdx: Int = i + tr0_var49 * levelMap.wid;
                                            if (cellIdx >= levelMap.fastSpots.length) {
                                                tr0_var581 = false;
                                            } else {
                                                var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                                if (fastSpot != null && (tr0_var575 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                            }
                                        } else {
                                            tr0_var581 = true;
                                        }
                                        if (!tr0_var581) {
                                            tr0_var361 = false;
                                            break;
                                        }
                                        var diff: Int = tr0_var360 - absDiff4;
                                        tr0_var360 = diff;
                                        if (diff < 0) {
                                            tr0_var49 += tr0_var50;
                                            tr0_var360 += diff3;
                                        }
                                    }
                                }
                                tr0_var361_2 = tr0_var361;
                            }
                        } else {
                            var tr0_var598: Int = cx;
                            var tr0_var599: Int = centerCy;
                            var tr0_var600: Int = eCx;
                            var tr0_var601: Int = eCenterCy;
                            var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (!(tr0_var61(cx, centerCy) && tr0_var61(eCx, eCenterCy))) {
                                tr0_var361_2 = false;
                            } else {
                                var diff: Int = eCenterCy - centerCy;
                                var diff2: Int = eCx - cx;
                                var absDiff: Int = (diff < 0 ? -diff : diff);
                                var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                                var tr0_var611: Bool = absDiff > absDiff2;
                                if (tr0_var611) {
                                    tr0_var598 = centerCy;
                                    tr0_var599 = cx;
                                    tr0_var600 = eCenterCy;
                                    tr0_var601 = eCx;
                                }
                                if (tr0_var600 < tr0_var598) {
                                    var tr0_var612: Int = tr0_var598;
                                    tr0_var598 = tr0_var600;
                                    tr0_var600 = tr0_var612;
                                    var tr0_var613: Int = tr0_var599;
                                    tr0_var599 = tr0_var601;
                                    tr0_var601 = tr0_var613;
                                }
                                var diff3: Int = tr0_var600 - tr0_var598;
                                var tr0_var615: Int;
                                var diff4: Int = tr0_var601 - tr0_var599;
                                var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                                var absDiff4: Int = Math.floor(absDiff3);
                                var tr0_var623: Int = Math.floor(diff3 / 2.0);
                                var tr0_var624: Int = tr0_var599;
                                var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                                var tr0_var626: Bool = true;
                                if (tr0_var611) {
                                    for (i in tr0_var598...(tr0_var600 + 1)) {
                                        if (!tr0_var61(tr0_var624, i)) {
                                            tr0_var626 = false;
                                            break;
                                        }
                                        var diff: Int = tr0_var623 - absDiff4;
                                        tr0_var623 = diff;
                                        if (diff < 0) {
                                            tr0_var624 += tr0_var625;
                                            tr0_var623 += diff3;
                                        }
                                    }
                                } else {
                                    for (i in tr0_var598...(tr0_var600 + 1)) {
                                        if (!tr0_var61(i, tr0_var624)) {
                                            tr0_var626 = false;
                                            break;
                                        }
                                        var diff: Int = tr0_var623 - absDiff4;
                                        tr0_var623 = diff;
                                        if (diff < 0) {
                                            tr0_var624 += tr0_var625;
                                            tr0_var623 += diff3;
                                        }
                                    }
                                }
                                tr0_var361_2 = tr0_var626;
                            }
                        }
                    }
                } else {
                    tr0_var361_2 = false;
                }
                if (tr0_var361_2) {
                    onIt = e;
                    break;
                }
            }
            for (e in (cast this._level.entitiesByClass.get(17969) : Array<en.Homunculus>)) {
                var value2 = e._level != null && (e._level == null ? null : e._level.map) != null && ((e._level == null ? null : e._level.map).hasColl(e.cx, e.cy + 1) && e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = (e._level == null ? null : e._level.map); var slopeX: Int = e.cx; var slopeY: Int = e.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                var inRange: Bool;
                if (value2) {
                    var delta = (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0;
                    inRange = (delta < 0.0 ? -delta : delta) <= 18.0;
                } else inRange = false;
                var tr1_var361_2: Bool;
                if (inRange && e.cy == this.cy) {
                    var is3: Bool;
                    var tr1_rtFlag0:Bool = false;
                    var tr1_rtLimit0:Null<Int> = null;
                    var tr1_rtOwner0:Entity = this;
                    var hasColl: Bool;
                    if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                        var levelMap: level.LevelMap;
                        if (this._level == null) {
                            levelMap = null;
                        } else {
                            levelMap = this._level.map;
                        }
                        var tr1_eCx: Int = e.cx;
                        var tr1_eCy: Int = e.cy;
                        hasColl = levelMap.hasColl(tr1_eCx, tr1_eCy);
                    } else {
                        hasColl = false;
                    }
                    if (hasColl) {
                        tr1_var361_2 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                    } else {
                        var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                        var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                        var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                        var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                        if (tr1_rtLimit0 != null) {
                            var tr1_var127: Int = cx;
                            var tr1_var29: Int = centerCy;
                            var tr1_var30: Int = eCx;
                            var tr1_var31: Int = eCenterCy;
                            var levelMap: level.LevelMap;
                            if ((this : Entity)._level == null) {
                                levelMap = null;
                            } else {
                                levelMap = (this : Entity)._level.map;
                            }
                            var tr1_var37: Bool;
                            if (!(cx >= 0 && cx < levelMap.wid && centerCy >= 0 && centerCy < levelMap.hei) || levelMap.hasColl(cx, centerCy) && levelMap.collisions[cx + centerCy * levelMap.wid] & 4 == 0) {
                                if (tr1_rtFlag0) {
                                    var levelMap: level.LevelMap;
                                    if ((this : Entity)._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = (this : Entity)._level.map;
                                    }
                                    if (cx >= 0 && cx < levelMap.wid && centerCy >= 0 && centerCy < levelMap.hei) {
                                        if (levelMap.collisions[cx + centerCy * levelMap.wid] & 8 != 0) {
                                            if (levelMap.hasColl(cx, centerCy + 1)) {
                                                var tr1_rtIndex = centerCy - 1;
                                                tr1_var37 = cx >= 0 && cx < levelMap.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap.hei && levelMap.collisions[cx + (tr1_rtIndex) * levelMap.wid] & 512 != 0;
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
                                var levelMap: level.LevelMap;
                                if ((this : Entity)._level == null) {
                                    levelMap = null;
                                } else {
                                    levelMap = (this : Entity)._level.map;
                                }
                                var tr1_var217: Int = cast(tr1_rtLimit0, Int);
                                var cellIdx: Int = cx + centerCy * levelMap.wid;
                                if (cellIdx >= levelMap.fastSpots.length) {
                                    tr1_var40 = false;
                                } else {
                                    var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                    if (fastSpot != null && (tr1_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr1_var217 != 0) { tr1_var40 = true; } else { tr1_var40 = false; }
                                }
                            } else {
                                tr1_var40 = true;
                            }
                            var tr1_var341: Bool;
                            if (tr1_var40) {
                                var levelMap: level.LevelMap;
                                if ((this : Entity)._level == null) {
                                    levelMap = null;
                                } else {
                                    levelMap = (this : Entity)._level.map;
                                }
                                var tr1_var44: Bool;
                                if (!(eCx >= 0 && eCx < levelMap.wid && eCenterCy >= 0 && eCenterCy < levelMap.hei) || levelMap.hasColl(eCx, eCenterCy) && levelMap.collisions[eCx + eCenterCy * levelMap.wid] & 4 == 0) {
                                    if (tr1_rtFlag0) {
                                        var levelMap: level.LevelMap;
                                        if ((this : Entity)._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = (this : Entity)._level.map;
                                        }
                                        if (eCx >= 0 && eCx < levelMap.wid && eCenterCy >= 0 && eCenterCy < levelMap.hei) {
                                            if (levelMap.collisions[eCx + eCenterCy * levelMap.wid] & 8 != 0) {
                                                if (levelMap.hasColl(eCx, eCenterCy + 1)) {
                                                    var tr1_rtIndex = eCenterCy - 1;
                                                    tr1_var44 = eCx >= 0 && eCx < levelMap.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap.hei && levelMap.collisions[eCx + (tr1_rtIndex) * levelMap.wid] & 512 != 0;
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
                                    var levelMap: level.LevelMap;
                                    if ((this : Entity)._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = (this : Entity)._level.map;
                                    }
                                    var tr1_var324: Int = cast(tr1_rtLimit0, Int);
                                    var cellIdx: Int = eCx + eCenterCy * levelMap.wid;
                                    if (cellIdx >= levelMap.fastSpots.length) {
                                        tr1_var45 = false;
                                    } else {
                                        var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                        if (fastSpot != null && (tr1_var324 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr1_var324 != 0) { tr1_var45 = true; } else { tr1_var45 = false; }
                                    }
                                } else {
                                    tr1_var45 = true;
                                }
                                tr1_var341 = !tr1_var45;
                            } else {
                                tr1_var341 = true;
                            }
                            if (tr1_var341) {
                                tr1_var361_2 = false;
                            } else {
                                var diff: Int = eCenterCy - centerCy;
                                var diff2: Int = eCx - cx;
                                var absDiff: Int = (diff < 0 ? -diff : diff);
                                var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                                var tr1_var350: Bool = absDiff > absDiff2;
                                if (tr1_var350) {
                                    tr1_var127 = centerCy;
                                    tr1_var29 = cx;
                                    tr1_var30 = eCenterCy;
                                    tr1_var31 = eCx;
                                }
                                if (tr1_var30 < tr1_var127) {
                                    var tr1_var351: Int = tr1_var127;
                                    tr1_var127 = tr1_var30;
                                    tr1_var30 = tr1_var351;
                                    var tr1_var352: Int = tr1_var29;
                                    tr1_var29 = tr1_var31;
                                    tr1_var31 = tr1_var352;
                                }
                                var diff3: Int = tr1_var30 - tr1_var127;
                                var tr1_var354: Int;
                                var diff4: Int = tr1_var31 - tr1_var29;
                                var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                                var absDiff4: Int = Math.floor(absDiff3);
                                var tr1_var360: Int = Math.floor(diff3 / 2.0);
                                var tr1_var49: Int = tr1_var29;
                                var tr1_var50: Int = (tr1_var29 < tr1_var31 ? 1 : -1);
                                var tr1_var361: Bool = true;
                                if (tr1_var350) {
                                    for (i in tr1_var127...(tr1_var30 + 1)) {
                                        var levelMap: level.LevelMap;
                                        if (tr1_rtOwner0._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var58: Bool;
                                        if (!(tr1_var49 >= 0 && tr1_var49 < levelMap.wid && i >= 0 && i < levelMap.hei) || (tr1_var49 >= 0 && tr1_var49 < levelMap.wid && i >= 0 && i < levelMap.hei ? levelMap.collisions[tr1_var49 + i * levelMap.wid] & 1 != 0 : true) && levelMap.collisions[tr1_var49 + i * levelMap.wid] & 4 == 0) {
                                            if (tr1_rtFlag0) {
                                                var levelMap: level.LevelMap;
                                                if (tr1_rtOwner0._level == null) {
                                                    levelMap = null;
                                                } else {
                                                    levelMap = tr1_rtOwner0._level.map;
                                                }
                                                if (tr1_var49 >= 0 && tr1_var49 < levelMap.wid && i >= 0 && i < levelMap.hei) {
                                                    if (levelMap.collisions[tr1_var49 + i * levelMap.wid] & 8 != 0) {
                                                        if (levelMap.hasColl(tr1_var49, i + 1)) {
                                                            var tr1_rtIndex = i - 1;
                                                            tr1_var58 = tr1_var49 >= 0 && tr1_var49 < levelMap.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap.hei && levelMap.collisions[tr1_var49 + (tr1_rtIndex) * levelMap.wid] & 512 != 0;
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
                                            var levelMap: level.LevelMap;
                                            if (tr1_rtOwner0._level == null) {
                                                levelMap = null;
                                            } else {
                                                levelMap = tr1_rtOwner0._level.map;
                                            }
                                            var tr1_var453: Int = cast(tr1_rtLimit0, Int);
                                            var cellIdx: Int = tr1_var49 + i * levelMap.wid;
                                            if (cellIdx >= levelMap.fastSpots.length) {
                                                tr1_var60 = false;
                                            } else {
                                                var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                                if (fastSpot != null && (tr1_var453 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr1_var453 != 0) { tr1_var60 = true; } else { tr1_var60 = false; }
                                            }
                                        } else {
                                            tr1_var60 = true;
                                        }
                                        if (!tr1_var60) {
                                            tr1_var361 = false;
                                            break;
                                        }
                                        var diff: Int = tr1_var360 - absDiff4;
                                        tr1_var360 = diff;
                                        if (diff < 0) {
                                            tr1_var49 += tr1_var50;
                                            tr1_var360 += diff3;
                                        }
                                    }
                                } else {
                                    for (i in tr1_var127...(tr1_var30 + 1)) {
                                        var levelMap: level.LevelMap;
                                        if (tr1_rtOwner0._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var571: Bool;
                                        if (!(i >= 0 && i < levelMap.wid && tr1_var49 >= 0 && tr1_var49 < levelMap.hei) || (i >= 0 && i < levelMap.wid && tr1_var49 >= 0 && tr1_var49 < levelMap.hei ? levelMap.collisions[i + tr1_var49 * levelMap.wid] & 1 != 0 : true) && levelMap.collisions[i + tr1_var49 * levelMap.wid] & 4 == 0) {
                                            if (tr1_rtFlag0) {
                                                var levelMap: level.LevelMap;
                                                if (tr1_rtOwner0._level == null) {
                                                    levelMap = null;
                                                } else {
                                                    levelMap = tr1_rtOwner0._level.map;
                                                }
                                                if (i >= 0 && i < levelMap.wid && tr1_var49 >= 0 && tr1_var49 < levelMap.hei) {
                                                    if (levelMap.collisions[i + tr1_var49 * levelMap.wid] & 8 != 0) {
                                                        if (levelMap.hasColl(i, tr1_var49 + 1)) {
                                                            var tr1_rtIndex = tr1_var49 - 1;
                                                            tr1_var571 = i >= 0 && i < levelMap.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap.hei && levelMap.collisions[i + (tr1_rtIndex) * levelMap.wid] & 512 != 0;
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
                                            var levelMap: level.LevelMap;
                                            if (tr1_rtOwner0._level == null) {
                                                levelMap = null;
                                            } else {
                                                levelMap = tr1_rtOwner0._level.map;
                                            }
                                            var tr1_var575: Int = cast(tr1_rtLimit0, Int);
                                            var cellIdx: Int = i + tr1_var49 * levelMap.wid;
                                            if (cellIdx >= levelMap.fastSpots.length) {
                                                tr1_var581 = false;
                                            } else {
                                                var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                                if (fastSpot != null && (tr1_var575 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr1_var575 != 0) { tr1_var581 = true; } else { tr1_var581 = false; }
                                            }
                                        } else {
                                            tr1_var581 = true;
                                        }
                                        if (!tr1_var581) {
                                            tr1_var361 = false;
                                            break;
                                        }
                                        var diff: Int = tr1_var360 - absDiff4;
                                        tr1_var360 = diff;
                                        if (diff < 0) {
                                            tr1_var49 += tr1_var50;
                                            tr1_var360 += diff3;
                                        }
                                    }
                                }
                                tr1_var361_2 = tr1_var361;
                            }
                        } else {
                            var tr1_var598: Int = cx;
                            var tr1_var599: Int = centerCy;
                            var tr1_var600: Int = eCx;
                            var tr1_var601: Int = eCenterCy;
                            var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (!(tr1_var61(cx, centerCy) && tr1_var61(eCx, eCenterCy))) {
                                tr1_var361_2 = false;
                            } else {
                                var diff: Int = eCenterCy - centerCy;
                                var diff2: Int = eCx - cx;
                                var absDiff: Int = (diff < 0 ? -diff : diff);
                                var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                                var tr1_var611: Bool = absDiff > absDiff2;
                                if (tr1_var611) {
                                    tr1_var598 = centerCy;
                                    tr1_var599 = cx;
                                    tr1_var600 = eCenterCy;
                                    tr1_var601 = eCx;
                                }
                                if (tr1_var600 < tr1_var598) {
                                    var tr1_var612: Int = tr1_var598;
                                    tr1_var598 = tr1_var600;
                                    tr1_var600 = tr1_var612;
                                    var tr1_var613: Int = tr1_var599;
                                    tr1_var599 = tr1_var601;
                                    tr1_var601 = tr1_var613;
                                }
                                var diff3: Int = tr1_var600 - tr1_var598;
                                var tr1_var615: Int;
                                var diff4: Int = tr1_var601 - tr1_var599;
                                var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                                var absDiff4: Int = Math.floor(absDiff3);
                                var tr1_var623: Int = Math.floor(diff3 / 2.0);
                                var tr1_var624: Int = tr1_var599;
                                var tr1_var625: Int = (tr1_var599 < tr1_var601 ? 1 : -1);
                                var tr1_var626: Bool = true;
                                if (tr1_var611) {
                                    for (i in tr1_var598...(tr1_var600 + 1)) {
                                        if (!tr1_var61(tr1_var624, i)) {
                                            tr1_var626 = false;
                                            break;
                                        }
                                        var diff: Int = tr1_var623 - absDiff4;
                                        tr1_var623 = diff;
                                        if (diff < 0) {
                                            tr1_var624 += tr1_var625;
                                            tr1_var623 += diff3;
                                        }
                                    }
                                } else {
                                    for (i in tr1_var598...(tr1_var600 + 1)) {
                                        if (!tr1_var61(i, tr1_var624)) {
                                            tr1_var626 = false;
                                            break;
                                        }
                                        var diff: Int = tr1_var623 - absDiff4;
                                        tr1_var623 = diff;
                                        if (diff < 0) {
                                            tr1_var624 += tr1_var625;
                                            tr1_var623 += diff3;
                                        }
                                    }
                                }
                                tr1_var361_2 = tr1_var626;
                            }
                        }
                    }
                } else {
                    tr1_var361_2 = false;
                }
                if (tr1_var361_2) {
                    onIt = e;
                    break;
                }
            }
            for (e in (cast this._level.entitiesByClass.get(40423) : Array<pow.PolloPower>)) {
                var value3 = e._level != null && (e._level == null ? null : e._level.map) != null && ((e._level == null ? null : e._level.map).hasColl(e.cx, e.cy + 1) && e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = (e._level == null ? null : e._level.map); var slopeX: Int = e.cx; var slopeY: Int = e.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                var inRange: Bool;
                if (value3) {
                    var delta = (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0;
                    inRange = (delta < 0.0 ? -delta : delta) <= 18.0;
                } else inRange = false;
                var tr2_var361_2: Bool;
                if (inRange && e.cy == this.cy) {
                    var is4: Bool;
                    var tr2_rtFlag0:Bool = false;
                    var tr2_rtLimit0:Null<Int> = null;
                    var tr2_rtOwner0:Entity = this;
                    var hasColl: Bool;
                    if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                        var levelMap: level.LevelMap;
                        if (this._level == null) {
                            levelMap = null;
                        } else {
                            levelMap = this._level.map;
                        }
                        var tr2_eCx: Int = e.cx;
                        var tr2_eCy: Int = e.cy;
                        hasColl = levelMap.hasColl(tr2_eCx, tr2_eCy);
                    } else {
                        hasColl = false;
                    }
                    if (hasColl) {
                        tr2_var361_2 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                    } else {
                        var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                        var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                        var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                        var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                        if (tr2_rtLimit0 != null) {
                            var tr2_var127: Int = cx;
                            var tr2_var29: Int = centerCy;
                            var tr2_var30: Int = eCx;
                            var tr2_var31: Int = eCenterCy;
                            var levelMap: level.LevelMap;
                            if ((this : Entity)._level == null) {
                                levelMap = null;
                            } else {
                                levelMap = (this : Entity)._level.map;
                            }
                            var tr2_var37: Bool;
                            if (!(cx >= 0 && cx < levelMap.wid && centerCy >= 0 && centerCy < levelMap.hei) || levelMap.hasColl(cx, centerCy) && levelMap.collisions[cx + centerCy * levelMap.wid] & 4 == 0) {
                                if (tr2_rtFlag0) {
                                    var levelMap: level.LevelMap;
                                    if ((this : Entity)._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = (this : Entity)._level.map;
                                    }
                                    if (cx >= 0 && cx < levelMap.wid && centerCy >= 0 && centerCy < levelMap.hei) {
                                        if (levelMap.collisions[cx + centerCy * levelMap.wid] & 8 != 0) {
                                            if (levelMap.hasColl(cx, centerCy + 1)) {
                                                var tr2_rtIndex = centerCy - 1;
                                                tr2_var37 = cx >= 0 && cx < levelMap.wid && tr2_rtIndex >= 0 && tr2_rtIndex < levelMap.hei && levelMap.collisions[cx + (tr2_rtIndex) * levelMap.wid] & 512 != 0;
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
                                var levelMap: level.LevelMap;
                                if ((this : Entity)._level == null) {
                                    levelMap = null;
                                } else {
                                    levelMap = (this : Entity)._level.map;
                                }
                                var tr2_var217: Int = cast(tr2_rtLimit0, Int);
                                var cellIdx: Int = cx + centerCy * levelMap.wid;
                                if (cellIdx >= levelMap.fastSpots.length) {
                                    tr2_var40 = false;
                                } else {
                                    var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                    if (fastSpot != null && (tr2_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr2_var217 != 0) { tr2_var40 = true; } else { tr2_var40 = false; }
                                }
                            } else {
                                tr2_var40 = true;
                            }
                            var tr2_var341: Bool;
                            if (tr2_var40) {
                                var levelMap: level.LevelMap;
                                if ((this : Entity)._level == null) {
                                    levelMap = null;
                                } else {
                                    levelMap = (this : Entity)._level.map;
                                }
                                var tr2_var44: Bool;
                                if (!(eCx >= 0 && eCx < levelMap.wid && eCenterCy >= 0 && eCenterCy < levelMap.hei) || levelMap.hasColl(eCx, eCenterCy) && levelMap.collisions[eCx + eCenterCy * levelMap.wid] & 4 == 0) {
                                    if (tr2_rtFlag0) {
                                        var levelMap: level.LevelMap;
                                        if ((this : Entity)._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = (this : Entity)._level.map;
                                        }
                                        if (eCx >= 0 && eCx < levelMap.wid && eCenterCy >= 0 && eCenterCy < levelMap.hei) {
                                            if (levelMap.collisions[eCx + eCenterCy * levelMap.wid] & 8 != 0) {
                                                if (levelMap.hasColl(eCx, eCenterCy + 1)) {
                                                    var tr2_rtIndex = eCenterCy - 1;
                                                    tr2_var44 = eCx >= 0 && eCx < levelMap.wid && tr2_rtIndex >= 0 && tr2_rtIndex < levelMap.hei && levelMap.collisions[eCx + (tr2_rtIndex) * levelMap.wid] & 512 != 0;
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
                                    var levelMap: level.LevelMap;
                                    if ((this : Entity)._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = (this : Entity)._level.map;
                                    }
                                    var tr2_var324: Int = cast(tr2_rtLimit0, Int);
                                    var cellIdx: Int = eCx + eCenterCy * levelMap.wid;
                                    if (cellIdx >= levelMap.fastSpots.length) {
                                        tr2_var45 = false;
                                    } else {
                                        var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                        if (fastSpot != null && (tr2_var324 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr2_var324 != 0) { tr2_var45 = true; } else { tr2_var45 = false; }
                                    }
                                } else {
                                    tr2_var45 = true;
                                }
                                tr2_var341 = !tr2_var45;
                            } else {
                                tr2_var341 = true;
                            }
                            if (tr2_var341) {
                                tr2_var361_2 = false;
                            } else {
                                var diff: Int = eCenterCy - centerCy;
                                var diff2: Int = eCx - cx;
                                var absDiff: Int = (diff < 0 ? -diff : diff);
                                var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                                var tr2_var350: Bool = absDiff > absDiff2;
                                if (tr2_var350) {
                                    tr2_var127 = centerCy;
                                    tr2_var29 = cx;
                                    tr2_var30 = eCenterCy;
                                    tr2_var31 = eCx;
                                }
                                if (tr2_var30 < tr2_var127) {
                                    var tr2_var351: Int = tr2_var127;
                                    tr2_var127 = tr2_var30;
                                    tr2_var30 = tr2_var351;
                                    var tr2_var352: Int = tr2_var29;
                                    tr2_var29 = tr2_var31;
                                    tr2_var31 = tr2_var352;
                                }
                                var diff3: Int = tr2_var30 - tr2_var127;
                                var tr2_var354: Int;
                                var diff4: Int = tr2_var31 - tr2_var29;
                                var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                                var absDiff4: Int = Math.floor(absDiff3);
                                var tr2_var360: Int = Math.floor(diff3 / 2.0);
                                var tr2_var49: Int = tr2_var29;
                                var tr2_var50: Int = (tr2_var29 < tr2_var31 ? 1 : -1);
                                var tr2_var361: Bool = true;
                                if (tr2_var350) {
                                    for (i in tr2_var127...(tr2_var30 + 1)) {
                                        var levelMap: level.LevelMap;
                                        if (tr2_rtOwner0._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = tr2_rtOwner0._level.map;
                                        }
                                        var tr2_var58: Bool;
                                        if (!(tr2_var49 >= 0 && tr2_var49 < levelMap.wid && i >= 0 && i < levelMap.hei) || (tr2_var49 >= 0 && tr2_var49 < levelMap.wid && i >= 0 && i < levelMap.hei ? levelMap.collisions[tr2_var49 + i * levelMap.wid] & 1 != 0 : true) && levelMap.collisions[tr2_var49 + i * levelMap.wid] & 4 == 0) {
                                            if (tr2_rtFlag0) {
                                                var levelMap: level.LevelMap;
                                                if (tr2_rtOwner0._level == null) {
                                                    levelMap = null;
                                                } else {
                                                    levelMap = tr2_rtOwner0._level.map;
                                                }
                                                if (tr2_var49 >= 0 && tr2_var49 < levelMap.wid && i >= 0 && i < levelMap.hei) {
                                                    if (levelMap.collisions[tr2_var49 + i * levelMap.wid] & 8 != 0) {
                                                        if (levelMap.hasColl(tr2_var49, i + 1)) {
                                                            var tr2_rtIndex = i - 1;
                                                            tr2_var58 = tr2_var49 >= 0 && tr2_var49 < levelMap.wid && tr2_rtIndex >= 0 && tr2_rtIndex < levelMap.hei && levelMap.collisions[tr2_var49 + (tr2_rtIndex) * levelMap.wid] & 512 != 0;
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
                                            var levelMap: level.LevelMap;
                                            if (tr2_rtOwner0._level == null) {
                                                levelMap = null;
                                            } else {
                                                levelMap = tr2_rtOwner0._level.map;
                                            }
                                            var tr2_var453: Int = cast(tr2_rtLimit0, Int);
                                            var cellIdx: Int = tr2_var49 + i * levelMap.wid;
                                            if (cellIdx >= levelMap.fastSpots.length) {
                                                tr2_var60 = false;
                                            } else {
                                                var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                                if (fastSpot != null && (tr2_var453 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr2_var453 != 0) { tr2_var60 = true; } else { tr2_var60 = false; }
                                            }
                                        } else {
                                            tr2_var60 = true;
                                        }
                                        if (!tr2_var60) {
                                            tr2_var361 = false;
                                            break;
                                        }
                                        var diff: Int = tr2_var360 - absDiff4;
                                        tr2_var360 = diff;
                                        if (diff < 0) {
                                            tr2_var49 += tr2_var50;
                                            tr2_var360 += diff3;
                                        }
                                    }
                                } else {
                                    for (i in tr2_var127...(tr2_var30 + 1)) {
                                        var levelMap: level.LevelMap;
                                        if (tr2_rtOwner0._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = tr2_rtOwner0._level.map;
                                        }
                                        var tr2_var571: Bool;
                                        if (!(i >= 0 && i < levelMap.wid && tr2_var49 >= 0 && tr2_var49 < levelMap.hei) || (i >= 0 && i < levelMap.wid && tr2_var49 >= 0 && tr2_var49 < levelMap.hei ? levelMap.collisions[i + tr2_var49 * levelMap.wid] & 1 != 0 : true) && levelMap.collisions[i + tr2_var49 * levelMap.wid] & 4 == 0) {
                                            if (tr2_rtFlag0) {
                                                var levelMap: level.LevelMap;
                                                if (tr2_rtOwner0._level == null) {
                                                    levelMap = null;
                                                } else {
                                                    levelMap = tr2_rtOwner0._level.map;
                                                }
                                                if (i >= 0 && i < levelMap.wid && tr2_var49 >= 0 && tr2_var49 < levelMap.hei) {
                                                    if (levelMap.collisions[i + tr2_var49 * levelMap.wid] & 8 != 0) {
                                                        if (levelMap.hasColl(i, tr2_var49 + 1)) {
                                                            var tr2_rtIndex = tr2_var49 - 1;
                                                            tr2_var571 = i >= 0 && i < levelMap.wid && tr2_rtIndex >= 0 && tr2_rtIndex < levelMap.hei && levelMap.collisions[i + (tr2_rtIndex) * levelMap.wid] & 512 != 0;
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
                                            var levelMap: level.LevelMap;
                                            if (tr2_rtOwner0._level == null) {
                                                levelMap = null;
                                            } else {
                                                levelMap = tr2_rtOwner0._level.map;
                                            }
                                            var tr2_var575: Int = cast(tr2_rtLimit0, Int);
                                            var cellIdx: Int = i + tr2_var49 * levelMap.wid;
                                            if (cellIdx >= levelMap.fastSpots.length) {
                                                tr2_var581 = false;
                                            } else {
                                                var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                                if (fastSpot != null && (tr2_var575 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr2_var575 != 0) { tr2_var581 = true; } else { tr2_var581 = false; }
                                            }
                                        } else {
                                            tr2_var581 = true;
                                        }
                                        if (!tr2_var581) {
                                            tr2_var361 = false;
                                            break;
                                        }
                                        var diff: Int = tr2_var360 - absDiff4;
                                        tr2_var360 = diff;
                                        if (diff < 0) {
                                            tr2_var49 += tr2_var50;
                                            tr2_var360 += diff3;
                                        }
                                    }
                                }
                                tr2_var361_2 = tr2_var361;
                            }
                        } else {
                            var tr2_var598: Int = cx;
                            var tr2_var599: Int = centerCy;
                            var tr2_var600: Int = eCx;
                            var tr2_var601: Int = eCenterCy;
                            var tr2_var61: ((Int, Int) -> Bool) = (tr2_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (!(tr2_var61(cx, centerCy) && tr2_var61(eCx, eCenterCy))) {
                                tr2_var361_2 = false;
                            } else {
                                var diff: Int = eCenterCy - centerCy;
                                var diff2: Int = eCx - cx;
                                var absDiff: Int = (diff < 0 ? -diff : diff);
                                var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                                var tr2_var611: Bool = absDiff > absDiff2;
                                if (tr2_var611) {
                                    tr2_var598 = centerCy;
                                    tr2_var599 = cx;
                                    tr2_var600 = eCenterCy;
                                    tr2_var601 = eCx;
                                }
                                if (tr2_var600 < tr2_var598) {
                                    var tr2_var612: Int = tr2_var598;
                                    tr2_var598 = tr2_var600;
                                    tr2_var600 = tr2_var612;
                                    var tr2_var613: Int = tr2_var599;
                                    tr2_var599 = tr2_var601;
                                    tr2_var601 = tr2_var613;
                                }
                                var diff3: Int = tr2_var600 - tr2_var598;
                                var tr2_var615: Int;
                                var diff4: Int = tr2_var601 - tr2_var599;
                                var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                                var absDiff4: Int = Math.floor(absDiff3);
                                var tr2_var623: Int = Math.floor(diff3 / 2.0);
                                var tr2_var624: Int = tr2_var599;
                                var tr2_var625: Int = (tr2_var599 < tr2_var601 ? 1 : -1);
                                var tr2_var626: Bool = true;
                                if (tr2_var611) {
                                    for (i in tr2_var598...(tr2_var600 + 1)) {
                                        if (!tr2_var61(tr2_var624, i)) {
                                            tr2_var626 = false;
                                            break;
                                        }
                                        var diff: Int = tr2_var623 - absDiff4;
                                        tr2_var623 = diff;
                                        if (diff < 0) {
                                            tr2_var624 += tr2_var625;
                                            tr2_var623 += diff3;
                                        }
                                    }
                                } else {
                                    for (i in tr2_var598...(tr2_var600 + 1)) {
                                        if (!tr2_var61(i, tr2_var624)) {
                                            tr2_var626 = false;
                                            break;
                                        }
                                        var diff: Int = tr2_var623 - absDiff4;
                                        tr2_var623 = diff;
                                        if (diff < 0) {
                                            tr2_var624 += tr2_var625;
                                            tr2_var623 += diff3;
                                        }
                                    }
                                }
                                tr2_var361_2 = tr2_var626;
                            }
                        }
                    }
                } else {
                    tr2_var361_2 = false;
                }
                if (tr2_var361_2) {
                    onIt = e;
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
}
