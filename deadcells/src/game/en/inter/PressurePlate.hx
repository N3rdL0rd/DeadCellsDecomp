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
        var hSprite: HSprite = Assets.gameElements.h_get("pressurePlateBottom", 0, 0.5, 0, __dcNs, __dcNp);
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
        for (item in this._level.getEntities(Entity)) {
            var cellToRoom2: Int;
            if (item._level == null) {
                cellToRoom2 = -1;
            } else {
                var levelMap: LevelMap = item.getLevelMap();
                var cx2: Int = item.cx;
                var cy2: Int = item.cy;
                var cellToRoom: Int = (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei ? levelMap.cellToRoom[cx2 + cy2 * levelMap.wid] : -1);
                cellToRoom2 = cellToRoom;
            }
            var cellToRoom: Int;
            if (self._level == null) {
                cellToRoom = -1;
            } else {
                var levelMap2: LevelMap = self.getLevelMap();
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
            for (item in this._level.getEntities(en.ltrap.TriggeredPF)) {
                var cellToRoom2: Int;
                if (item._level == null) {
                    cellToRoom2 = -1;
                } else {
                    var levelMap: LevelMap = item.getLevelMap();
                    var cx2: Int = item.cx;
                    var cy2: Int = item.cy;
                    var cellToRoom: Int = (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei ? levelMap.cellToRoom[cx2 + cy2 * levelMap.wid] : -1);
                    cellToRoom2 = cellToRoom;
                }
                var cellToRoom: Int;
                if (pe._level == null) {
                    cellToRoom = -1;
                } else {
                    var levelMap2: LevelMap = pe.getLevelMap();
                    var peCx: Int = pe.cx;
                    var peCy: Int = pe.cy;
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
            for (item2 in this._level.getEntities(en.ltrap.TriggeredSpikes)) {
                var cellToRoom: Int;
                if (item2._level == null) {
                    cellToRoom = -1;
                } else {
                    var levelMap3: LevelMap = item2.getLevelMap();
                    var cx3: Int = item2.cx;
                    var cy3: Int = item2.cy;
                    var cellToRoom3: Int = (cx3 >= 0 && cx3 < levelMap3.wid && cy3 >= 0 && cy3 < levelMap3.hei ? levelMap3.cellToRoom[cx3 + cy3 * levelMap3.wid] : -1);
                    cellToRoom = cellToRoom3;
                }
                var cellToRoom2: Int;
                if (pe._level == null) {
                    cellToRoom2 = -1;
                } else {
                    var levelMap4: LevelMap = pe.getLevelMap();
                    var pe1Cx: Int = pe.cx;
                    var pe1Cy: Int = pe.cy;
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
            for (e in this._level.getEntities(en.Hero)) {
                var value = e._level != null && e.getLevelMap() != null && (e.getLevelMap().hasColl(e.cx, e.cy + 1) && e.yr >= e.getLevelMap().getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = e.getLevelMap(); var slopeX: Int = e.cx; var slopeY: Int = e.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                var inRange: Bool;
                if (value) {
                    var delta = (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0;
                    inRange = (delta < 0.0 ? -delta : delta) <= 18.0;
                } else inRange = false;
                var tr0_var361_2: Bool;
                if (inRange && e.cy == this.cy) {
                    tr0_var361_2 = this.sightCheck(e);
                } else {
                    tr0_var361_2 = false;
                }
                if (tr0_var361_2) {
                    onIt = e;
                    break;
                }
            }
            for (e in this._level.getEntities(en.Homunculus)) {
                var value2 = e._level != null && e.getLevelMap() != null && (e.getLevelMap().hasColl(e.cx, e.cy + 1) && e.yr >= e.getLevelMap().getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = e.getLevelMap(); var slopeX: Int = e.cx; var slopeY: Int = e.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                var inRange: Bool;
                if (value2) {
                    var delta = (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0;
                    inRange = (delta < 0.0 ? -delta : delta) <= 18.0;
                } else inRange = false;
                var tr1_var361_2: Bool;
                if (inRange && e.cy == this.cy) {
                    tr1_var361_2 = this.sightCheck(e);
                } else {
                    tr1_var361_2 = false;
                }
                if (tr1_var361_2) {
                    onIt = e;
                    break;
                }
            }
            for (e in this._level.getEntities(pow.PolloPower)) {
                var value3 = e._level != null && e.getLevelMap() != null && (e.getLevelMap().hasColl(e.cx, e.cy + 1) && e.yr >= e.getLevelMap().getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = e.getLevelMap(); var slopeX: Int = e.cx; var slopeY: Int = e.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                var inRange: Bool;
                if (value3) {
                    var delta = (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0;
                    inRange = (delta < 0.0 ? -delta : delta) <= 18.0;
                } else inRange = false;
                var tr2_var361_2: Bool;
                if (inRange && e.cy == this.cy) {
                    tr2_var361_2 = this.sightCheck(e);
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
