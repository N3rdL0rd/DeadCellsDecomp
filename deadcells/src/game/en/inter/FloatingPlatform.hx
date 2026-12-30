// This file has been completely decompiled.
package en.inter;

import level.ColType;
import level.LevelMap;
import level.LevelMap.CollisionData;
import level.LevelTypes.SpotFlags;
import level.Platform;

class FloatingPlatform extends en.Interactive {
    public static var __eclids: Array<Int> = [35390, 47977, 38538];
    public var accelStep: Float = 0.02;
    @:s public var enabled: Bool = true;
    @:s public var attractPoint: tool.CPoint;
    @:s public var active: Bool = false;
    @:s public var snappeds: haxe.ds.Vector<Entity>;
    @:s public var lastCy: Int;
    @:s public var offsetX: Int = 0;
    @:s public var offsetY: Int = 0;
    @:s public var chei: Int = 0;
    @:s public var cwid: Int = 0;
    @:s public var customId: String;
    public var floatingPf: Platform;
    public var targetCol: Int = CollisionData.fromColType(ColType.Invisible);
    public var maxForce: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, customId: String, maxForce: Float = -1.0) {
        super(lvl, x, y);
        super.disableAllPhysics(true);
        this.customId = customId;
        super.set_team(this._level.teamProp);
        super.set_targetable(false);
        this.hei = 0.0;
        this.radius = 0.0;
        var var17: Array<Entity> = ([] : Array<Entity>);
        var17[31] = cast null;
        this.snappeds = cast var17;
        super.setAffectS(25, 99999.0);
        super.setAffectS(76, 99999.0);
        this.isAlwaysUpdated = true;
        this.collisionMode = CollisionMode.None;
        this.attractPoint = new tool.CPoint(this.cx, this.cy);
        this.frict = 0.65;
        this.resetLastCy();
        this.maxForce = maxForce;
    }

    public function get_leftX(): Int {
        return this.cx + this.offsetX;
    }

    public function get_rightX(): Int {
        return this.cx + this.offsetX + this.cwid;
    }

    public function get_floorY(): Int {
        return this.cy + this.offsetY;
    }

    public function get_pfCenterX(): Float {
        return (this.cx + this.offsetX + this.cwid / 2.0) * 24.0;
    }

    public function get_rFootY(): Float {
        return (this.cy + this.offsetY - 1 + this.yr) * 24.0;
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public function initSize(chei: Int, cwid: Int, offsetX: Int = 0, offsetY: Int = 0): Void {
        this.offsetX = offsetX;
        this.offsetY = offsetY;
        this.chei = chei;
        this.cwid = cwid;
        this.initCol();
    }

    public function initCol(): Void {
        var chei2: Int = this.chei;
        for (dy in 0...chei2) {
            var var6: LevelMap = (this._level == null ? null : this._level.map);
            var var47: Int;
            var47 = this.get_leftX() - 1 + (this.get_floorY() + dy) * var6.wid;
            var var13: Bool;
            if (var47 >= var6.fastSpots.length) {
                var13 = false;
            } else {
                var var14: SpotFlags;
                var14 = var6.fastSpots[var47];
                var spotK: Int = 15;
                if (var14 != null && (spotK > 31 ? var14.high : var14.low) & 1 << spotK != 0) { var13 = true; } else { var13 = false; }
            }
            if (!var13) {
                var var11: LevelMap = (this._level == null ? null : this._level.map);
                var11.addSpot(15, this.get_leftX() - 1, this.get_floorY() + dy);
            }
            var var65: LevelMap = (this._level == null ? null : this._level.map);
            var var72: Int;
            var72 = this.get_rightX() + (this.get_floorY() + dy) * var65.wid;
            var var22: Bool;
            if (var72 >= var65.fastSpots.length) {
                var22 = false;
            } else {
                var var77: SpotFlags;
                var77 = var65.fastSpots[var72];
                var spotK2: Int = 14;
                if (var77 != null && (spotK2 > 31 ? var77.high : var77.low) & 1 << spotK2 != 0) { var22 = true; } else { var22 = false; }
            }
            if (!var22) {
                var var21: LevelMap = (this._level == null ? null : this._level.map);
                var21.addSpot(14, this.get_rightX(), this.get_floorY() + dy);
            }
            var var95: LevelMap = (this._level == null ? null : this._level.map);
            var var103: Int;
            var103 = this.get_leftX() - 1 + (this.get_floorY() + dy) * var95.wid;
            var var26: Bool;
            if (var103 >= var95.fastSpots.length) {
                var26 = false;
            } else {
                var var108: SpotFlags;
                var108 = var95.fastSpots[var103];
                var spotK3: Int = 20;
                if (var108 != null && (spotK3 > 31 ? var108.high : var108.low) & 1 << spotK3 != 0) { var26 = true; } else { var26 = false; }
            }
            if (!var26) {
                var var25: LevelMap = (this._level == null ? null : this._level.map);
                var25.addSpot(20, this.get_leftX() - 1, this.get_floorY() + dy);
            }
            var var127: LevelMap = (this._level == null ? null : this._level.map);
            var var134: Int;
            var134 = this.get_rightX() + (this.get_floorY() + dy) * var127.wid;
            var var30: Bool;
            if (var134 >= var127.fastSpots.length) {
                var30 = false;
            } else {
                var var139: SpotFlags;
                var139 = var127.fastSpots[var134];
                var spotK4: Int = 19;
                if (var139 != null && (spotK4 > 31 ? var139.high : var139.low) & 1 << spotK4 != 0) { var30 = true; } else { var30 = false; }
            }
            if (!var30) {
                var var29: LevelMap = (this._level == null ? null : this._level.map);
                var29.addSpot(19, this.get_rightX(), this.get_floorY() + dy);
            }
            var cwid2: Int;
            cwid2 = this.cwid;
            for (dx in 0...cwid2) {
                var cdat: Int;
                cdat = this.targetCol;
                var var159: LevelMap = (this._level == null ? null : this._level.map);
                var var161: Int;
                var161 = this.get_leftX() + dx;
                var var162: Int;
                var162 = this.get_floorY() + dy;
                var159.collisions[var161 + var162 * var159.wid] = cdat;
                if (dy == 0) {
                    var var168: LevelMap = (this._level == null ? null : this._level.map);
                    var var37: LevelMap = (this._level == null ? null : this._level.map);
                    var37.groundYr[this.get_leftX() + dx + (this.get_floorY() - 1) * var168.wid] = this.yr;
                }
            }
        }
        var var186: LevelMap = (this._level == null ? null : this._level.map);
        var var196: Int = this.get_leftX() - 1 + (this.get_floorY() + this.chei) * var186.wid;
        var var199: Bool;
        if (var196 >= var186.fastSpots.length) {
            var199 = false;
        } else {
            var var202: SpotFlags = var186.fastSpots[var196];
            var spotK5: Int = 15;
            if (var202 != null && (spotK5 > 31 ? var202.high : var202.low) & 1 << spotK5 != 0) { var199 = true; } else { var199 = false; }
        }
        if (!var199) {
            var var212: LevelMap = (this._level == null ? null : this._level.map);
            var212.addSpot(15, this.get_leftX() - 1, this.get_floorY() + this.chei);
        }
        var var224: LevelMap = (this._level == null ? null : this._level.map);
        var var233: Int = this.get_rightX() + (this.get_floorY() + this.chei) * var224.wid;
        var var236: Bool;
        if (var233 >= var224.fastSpots.length) {
            var236 = false;
        } else {
            var var239: SpotFlags = var224.fastSpots[var233];
            var spotK6: Int = 14;
            if (var239 != null && (spotK6 > 31 ? var239.high : var239.low) & 1 << spotK6 != 0) { var236 = true; } else { var236 = false; }
        }
        if (!var236) {
            var var249: LevelMap = (this._level == null ? null : this._level.map);
            var249.addSpot(14, this.get_rightX(), this.get_floorY() + this.chei);
        }
        var var259: LevelMap = (this._level == null ? null : this._level.map);
        var var270: Int = this.get_leftX() - 1 + (this.get_floorY() + this.chei) * var259.wid;
        var var273: Bool;
        if (var270 >= var259.fastSpots.length) {
            var273 = false;
        } else {
            var var276: SpotFlags = var259.fastSpots[var270];
            var spotK7: Int = 20;
            if (var276 != null && (spotK7 > 31 ? var276.high : var276.low) & 1 << spotK7 != 0) { var273 = true; } else { var273 = false; }
        }
        if (!var273) {
            var var286: LevelMap = (this._level == null ? null : this._level.map);
            var286.addSpot(20, this.get_leftX() - 1, this.get_floorY() + this.chei);
        }
        var var298: LevelMap = (this._level == null ? null : this._level.map);
        var var307: Int = this.get_rightX() + (this.get_floorY() + this.chei) * var298.wid;
        var var310: Bool;
        if (var307 >= var298.fastSpots.length) {
            var310 = false;
        } else {
            var var313: SpotFlags = var298.fastSpots[var307];
            var spotK8: Int = 19;
            if (var313 != null && (spotK8 > 31 ? var313.high : var313.low) & 1 << spotK8 != 0) { var310 = true; } else { var310 = false; }
        }
        if (!var310) {
            var var323: LevelMap = (this._level == null ? null : this._level.map);
            var323.addSpot(19, this.get_rightX(), this.get_floorY() + this.chei);
        }
    }

    public function setAsNotAStablePos(value: Bool): Void {
        var var25: Int;
        var var11: LevelMap;
        var var30: Int;
        var var17: Bool;
        var var18: SpotFlags;
        var var35: Int;
        var var40: Bool;
        var var42: LevelMap;
        var var50: LevelMap;
        var var24: Int = this.chei + 1;
        for (dy in -1...var24) {
            var25 = this.cwid + 1;
            for (dx in -1...var25) {
                if (value) {
                    if (this._level == null) {
                        var11 = null;
                    } else {
                        var11 = this._level.map;
                    }
                    var30 = this.get_leftX() + dx + (this.lastCy + dy) * var11.wid;
                    if (var30 >= var11.fastSpots.length) {
                        var17 = false;
                    } else {
                        var18 = var11.fastSpots[var30];
                        var spotK9: Int = 23;
                        if (var18 != null && (spotK9 > 31 ? var18.high : var18.low) & 1 << spotK9 != 0) { var17 = true; } else { var17 = false; }
                    }
                    var40 = !var17;
                } else {
                    var40 = false;
                }
                if (var40) {
                    if (this._level == null) {
                        var42 = null;
                    } else {
                        var42 = this._level.map;
                    }
                    var42.addSpot(23, this.get_leftX() + dx, this.lastCy + dy);
                } else {
                    if (this._level == null) {
                        var50 = null;
                    } else {
                        var50 = this._level.map;
                    }
                    var50.removeSpot(23, this.get_leftX() + dx, this.lastCy + dy);
                }
            }
        }
    }

    public function clearCol(): Void {
        for (dy in 0...(this.chei + 2)) {
            (this._level == null ? null : this._level.map).removeSpot(15, this.get_leftX() - 1, this.lastCy + dy);
            (this._level == null ? null : this._level.map).removeSpot(14, this.get_rightX(), this.lastCy + dy);
            (this._level == null ? null : this._level.map).removeSpot(20, this.get_leftX() - 1, this.lastCy + dy);
            (this._level == null ? null : this._level.map).removeSpot(19, this.get_rightX(), this.lastCy + dy);
            for (dx in 0...this.cwid) {
                var cxCol: Int = this.get_leftX() + dx;
                var var52: LevelMap = (this._level == null ? null : this._level.map);
                var c: Int = var52.collisions[cxCol + (this.lastCy + dy + 1) * var52.wid];
                if (c & 1 != 0) {
                    c = c & -3;
                    var flag: Bool = false;
                    c = (flag ? c | 1 : c & -2);
                    c = (flag ? c | 256 : c & -257);
                    c = (flag ? c | 32 : c & -33);
                }
                var var13: LevelMap = (this._level == null ? null : this._level.map);
                var13.collisions[cxCol + (this.lastCy + dy) * var13.wid] = c;
                if (dy == 0) {
                    var groundYr2: Array<Float> = cast (this._level == null ? null : this._level.map).groundYr;
                    var var88: Int = this.lastCy - 1;
                    groundYr2[cxCol + var88 * (this._level == null ? null : this._level.map).wid] = 1.0;
                }
            }
        }
        (this._level == null ? null : this._level.map).removeSpot(15, this.get_leftX() - 1, this.lastCy - 1);
        (this._level == null ? null : this._level.map).removeSpot(14, this.get_rightX(), this.lastCy - 1);
        (this._level == null ? null : this._level.map).removeSpot(20, this.get_leftX() - 1, this.lastCy - 1);
        (this._level == null ? null : this._level.map).removeSpot(19, this.get_rightX(), this.lastCy - 1);
    }

    public function resetLastCy(): Void {
        this.lastCy = this.get_floorY();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this._level.slib, this.customId, cast 0, cast 0, Const.DP_FOREGROUND, null, null, null);
    }

    public override function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = null): Void {
    }

    public override function canApplyRepelling(): Bool {
        return false;
    }

    public override function onDie(): Void {
        super.onDie();
        this.visible = false;
        this.clearCol();
    }

    public override function destroy(): Void {
        this.clearCol();
        this.setAsNotAStablePos(true);
        this.enabled = false;
        this.spr.set_visible(false);
        super.destroy();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public function recreatePlatform(): Void {
        if (this.floatingPf == null) {
            var map2: LevelMap = this._level.map;
            var leftX: Int = this.get_leftX();
            var floorY: Int = this.get_floorY();
            this.floatingPf = map2.platformGrid[leftX + floorY * map2.wid];
        }
        this._level.map.platforms.remove(this.floatingPf);
        this.floatingPf = new Platform(this._level.map, this.get_leftX(), this.get_floorY() - 1, this.cwid);
        this._level.map.platforms.push(this.floatingPf);
        var platformGridLength: Int = this._level.map.platformGrid.length;
        for (i in 0...platformGridLength) {
            var map3: LevelMap;
            map3 = this._level.map;
            map3.platformGrid[i] = null;
        }
        for (pf in this._level.map.platforms) {
            var var62: Int;
            var62 = pf.left + pf.wid - 1 + 1;
            for (cx in pf.left...var62) {
                var mapPlatformGrid: Array<Platform>;
                mapPlatformGrid = cast this._level.map.platformGrid;
                var map4: LevelMap;
                map4 = this._level.map;
                var wid2: Int;
                wid2 = map4.wid;
                var var68: Int;
                var68 = cx + (pf.walkY : Int) * map4.wid;
                mapPlatformGrid[var68] = pf;
                var mapPlatformGrid2: Array<Platform>;
                mapPlatformGrid2 = cast this._level.map.platformGrid;
                var var76: Int;
                var76 = pf.walkY + 1;
                var map5: LevelMap;
                map5 = this._level.map;
                var wid3: Int;
                wid3 = map5.wid;
                var var81: Int;
                var81 = cx + var76 * map5.wid;
                mapPlatformGrid2[var81] = pf;
            }
        }
    }

    public override function fixedUpdate(): Void {
        if (!this.enabled) {
            super.fixedUpdate();
            return;
        }
        var i: Int = 0;
        for (e in this._level.entities) {
            if (e.canUpdate() && (!Std.is(e, en.Hero) && !Std.is(e, en.Active) && !Std.is(e, en.Mob) && !Std.is(e, en.Interactive) || Std.is(e, en.inter.FloatingPlatform))) {
                continue;
            }
            var var20: Bool;
            if (e.cx >= this.get_leftX() && e.cx < this.get_rightX()) {
                var var49: Float;
                var49 = (e.cy + e.yr) * 24.0 - this.get_rFootY();
                var20 = (var49 < 0.0 ? -var49 : var49) <= 2.0;
            } else {
                var20 = false;
            }
            if (var20) {
                this.snappeds[i] = e;
                i++;
            }
        }
        for (j in i...this.snappeds.length) {
            this.snappeds[j] = null;
        }
        super.fixedUpdate();
        if (this.get_floorY() != this.lastCy) {
            this.clearCol();
            this.resetLastCy();
            for (h in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                if (h.dy + h.bdy != 0.0 && this.dy < 0.0 && h.cx >= this.get_leftX() && h.cx <= this.get_rightX() && h.cy == this.lastCy + 1 && (h.ignoreGround == null || h.cy >= h.ignoreGround.untilY)) {
                    h.yr = this.yr;
                    h.cy = this.get_floorY() - 1;
                }
            }
            this.recreatePlatform();
        }
        this.initCol();
        for (e in this.snappeds) {
            if (e == null) {
                break;
            }
            e.cy = this.get_floorY() - 1;
            e.yr = this.yr;
        }
        if (this.cy != this.attractPoint.cy && !this.cd.fastCheck.exists(786432000)) {
            var var108: Float = this.cx + this.xr;
            var var115: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
            var var120: Float = this.attractPoint.cx + 0.5;
            var var124: Float = this.attractPoint.cy + 0.5;
            var realAccelStep: Float = this.accelStep * Math.sqrt((var108 - var120) * (var108 - var120) + (var115 - var124) * (var115 - var124));
            if (this.cy < this.attractPoint.cy) {
                var var135: Float;
                var135 = this.dy + realAccelStep;
                this.dy = (var135 < -3.0 ? -3.0 : (var135 > 3.0 ? 3.0 : var135));
            } else {
                if (this.cy > this.attractPoint.cy) {
                    var var143: Float;
                    var143 = this.dy - realAccelStep;
                    this.dy = (var143 < -3.0 ? -3.0 : (var143 > 3.0 ? 3.0 : var143));
                }
            }
        }
    }

    public function addForce(pushDy: Float): Void {
        if (this.maxForce > -1.0) {
            var maxForce2: Float = this.maxForce;
            var var7: Float;
            if (pushDy < 0.0) {
                var7 = 0.0;
            } else {
                if (maxForce2 < pushDy) {
                    var7 = maxForce2;
                } else {
                    var7 = pushDy;
                }
            }
            pushDy = var7;
        }
        this.dy += pushDy;
    }

    public override function onOutOfGameChange(): Void {
    }

    public override function dispose(): Void {
        super.dispose();
        this.snappeds = null;
    }

    public override function onLeaveMap(): Void {
    }

    public override function onFatalFallDamage(): Void {
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.FloatingPlatform.__eclids;
    }

}
