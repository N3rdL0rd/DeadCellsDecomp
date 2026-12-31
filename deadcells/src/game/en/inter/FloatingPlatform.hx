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
        var snappeds: Array<Entity> = ([] : Array<Entity>);
        snappeds[31] = cast null;
        this.snappeds = cast snappeds;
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
        var chei: Int = this.chei;
        for (dy in 0...chei) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var idx: Int;
            idx = this.get_leftX() - 1 + (this.get_floorY() + dy) * levelMap.wid;
            var flag: Bool;
            if (idx >= levelMap.fastSpots.length) {
                flag = false;
            } else {
                var fastSpot: SpotFlags;
                fastSpot = levelMap.fastSpots[idx];
                var spotK: Int = 15;
                if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag = true; } else { flag = false; }
            }
            if (!flag) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                levelMap2.addSpot(15, this.get_leftX() - 1, this.get_floorY() + dy);
            }
            var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
            var idx2: Int;
            idx2 = this.get_rightX() + (this.get_floorY() + dy) * levelMap3.wid;
            var flag2: Bool;
            if (idx2 >= levelMap3.fastSpots.length) {
                flag2 = false;
            } else {
                var fastSpot2: SpotFlags;
                fastSpot2 = levelMap3.fastSpots[idx2];
                var spotK2: Int = 14;
                if (fastSpot2 != null && (spotK2 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK2 != 0) { flag2 = true; } else { flag2 = false; }
            }
            if (!flag2) {
                var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                levelMap4.addSpot(14, this.get_rightX(), this.get_floorY() + dy);
            }
            var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
            var idx3: Int;
            idx3 = this.get_leftX() - 1 + (this.get_floorY() + dy) * levelMap5.wid;
            var flag3: Bool;
            if (idx3 >= levelMap5.fastSpots.length) {
                flag3 = false;
            } else {
                var fastSpot3: SpotFlags;
                fastSpot3 = levelMap5.fastSpots[idx3];
                var spotK3: Int = 20;
                if (fastSpot3 != null && (spotK3 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << spotK3 != 0) { flag3 = true; } else { flag3 = false; }
            }
            if (!flag3) {
                var levelMap6: LevelMap = (this._level == null ? null : this._level.map);
                levelMap6.addSpot(20, this.get_leftX() - 1, this.get_floorY() + dy);
            }
            var levelMap7: LevelMap = (this._level == null ? null : this._level.map);
            var idx4: Int;
            idx4 = this.get_rightX() + (this.get_floorY() + dy) * levelMap7.wid;
            var flag4: Bool;
            if (idx4 >= levelMap7.fastSpots.length) {
                flag4 = false;
            } else {
                var fastSpot4: SpotFlags;
                fastSpot4 = levelMap7.fastSpots[idx4];
                var spotK4: Int = 19;
                if (fastSpot4 != null && (spotK4 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << spotK4 != 0) { flag4 = true; } else { flag4 = false; }
            }
            if (!flag4) {
                var levelMap8: LevelMap = (this._level == null ? null : this._level.map);
                levelMap8.addSpot(19, this.get_rightX(), this.get_floorY() + dy);
            }
            var cwid: Int;
            cwid = this.cwid;
            for (dx in 0...cwid) {
                var cdat: Int;
                cdat = this.targetCol;
                var levelMap9: LevelMap = (this._level == null ? null : this._level.map);
                var n5: Int;
                n5 = this.get_leftX() + dx;
                var n6: Int;
                n6 = this.get_floorY() + dy;
                levelMap9.collisions[n5 + n6 * levelMap9.wid] = cdat;
                if (dy == 0) {
                    var levelMap10: LevelMap = (this._level == null ? null : this._level.map);
                    var levelMap11: LevelMap = (this._level == null ? null : this._level.map);
                    levelMap11.groundYr[this.get_leftX() + dx + (this.get_floorY() - 1) * levelMap10.wid] = this.yr;
                }
            }
        }
        var levelMap12: LevelMap = (this._level == null ? null : this._level.map);
        var idx: Int = this.get_leftX() - 1 + (this.get_floorY() + this.chei) * levelMap12.wid;
        var flag5: Bool;
        if (idx >= levelMap12.fastSpots.length) {
            flag5 = false;
        } else {
            var fastSpot5: SpotFlags = levelMap12.fastSpots[idx];
            var spotK5: Int = 15;
            if (fastSpot5 != null && (spotK5 > 31 ? fastSpot5.high : fastSpot5.low) & 1 << spotK5 != 0) { flag5 = true; } else { flag5 = false; }
        }
        if (!flag5) {
            var levelMap13: LevelMap = (this._level == null ? null : this._level.map);
            levelMap13.addSpot(15, this.get_leftX() - 1, this.get_floorY() + this.chei);
        }
        var levelMap14: LevelMap = (this._level == null ? null : this._level.map);
        var idx2: Int = this.get_rightX() + (this.get_floorY() + this.chei) * levelMap14.wid;
        var flag6: Bool;
        if (idx2 >= levelMap14.fastSpots.length) {
            flag6 = false;
        } else {
            var fastSpot6: SpotFlags = levelMap14.fastSpots[idx2];
            var spotK6: Int = 14;
            if (fastSpot6 != null && (spotK6 > 31 ? fastSpot6.high : fastSpot6.low) & 1 << spotK6 != 0) { flag6 = true; } else { flag6 = false; }
        }
        if (!flag6) {
            var levelMap15: LevelMap = (this._level == null ? null : this._level.map);
            levelMap15.addSpot(14, this.get_rightX(), this.get_floorY() + this.chei);
        }
        var levelMap16: LevelMap = (this._level == null ? null : this._level.map);
        var idx3: Int = this.get_leftX() - 1 + (this.get_floorY() + this.chei) * levelMap16.wid;
        var flag7: Bool;
        if (idx3 >= levelMap16.fastSpots.length) {
            flag7 = false;
        } else {
            var fastSpot7: SpotFlags = levelMap16.fastSpots[idx3];
            var spotK7: Int = 20;
            if (fastSpot7 != null && (spotK7 > 31 ? fastSpot7.high : fastSpot7.low) & 1 << spotK7 != 0) { flag7 = true; } else { flag7 = false; }
        }
        if (!flag7) {
            var levelMap17: LevelMap = (this._level == null ? null : this._level.map);
            levelMap17.addSpot(20, this.get_leftX() - 1, this.get_floorY() + this.chei);
        }
        var levelMap18: LevelMap = (this._level == null ? null : this._level.map);
        var idx4: Int = this.get_rightX() + (this.get_floorY() + this.chei) * levelMap18.wid;
        var flag8: Bool;
        if (idx4 >= levelMap18.fastSpots.length) {
            flag8 = false;
        } else {
            var fastSpot8: SpotFlags = levelMap18.fastSpots[idx4];
            var spotK8: Int = 19;
            if (fastSpot8 != null && (spotK8 > 31 ? fastSpot8.high : fastSpot8.low) & 1 << spotK8 != 0) { flag8 = true; } else { flag8 = false; }
        }
        if (!flag8) {
            var levelMap19: LevelMap = (this._level == null ? null : this._level.map);
            levelMap19.addSpot(19, this.get_rightX(), this.get_floorY() + this.chei);
        }
    }

    public function setAsNotAStablePos(value: Bool): Void {
        var nextCwid: Int;
        var levelMap: LevelMap;
        var idx: Int;
        var flag: Bool;
        var fastSpot: SpotFlags;
        var n3: Int;
        var flag2: Bool;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var nextChei: Int = this.chei + 1;
        for (dy in -1...nextChei) {
            nextCwid = this.cwid + 1;
            for (dx in -1...nextCwid) {
                if (value) {
                    if (this._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = this._level.map;
                    }
                    idx = this.get_leftX() + dx + (this.lastCy + dy) * levelMap.wid;
                    if (idx >= levelMap.fastSpots.length) {
                        flag = false;
                    } else {
                        fastSpot = levelMap.fastSpots[idx];
                        var spotK9: Int = 23;
                        if (fastSpot != null && (spotK9 > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK9 != 0) { flag = true; } else { flag = false; }
                    }
                    flag2 = !flag;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    levelMap2.addSpot(23, this.get_leftX() + dx, this.lastCy + dy);
                } else {
                    if (this._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = this._level.map;
                    }
                    levelMap3.removeSpot(23, this.get_leftX() + dx, this.lastCy + dy);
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
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var c: Int = levelMap.collisions[cxCol + (this.lastCy + dy + 1) * levelMap.wid];
                if (c & 1 != 0) {
                    c = c & -3;
                    var flag: Bool = false;
                    c = (flag ? c | 1 : c & -2);
                    c = (flag ? c | 256 : c & -257);
                    c = (flag ? c | 32 : c & -33);
                }
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                levelMap2.collisions[cxCol + (this.lastCy + dy) * levelMap2.wid] = c;
                if (dy == 0) {
                    var groundYr: Array<Float> = cast (this._level == null ? null : this._level.map).groundYr;
                    var aboveLastCy: Int = this.lastCy - 1;
                    groundYr[cxCol + aboveLastCy * (this._level == null ? null : this._level.map).wid] = 1.0;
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
            var levelMap: LevelMap = this._level.map;
            var leftX: Int = this.get_leftX();
            var floorY: Int = this.get_floorY();
            this.floatingPf = levelMap.platformGrid[leftX + floorY * levelMap.wid];
        }
        this._level.map.platforms.remove(this.floatingPf);
        this.floatingPf = new Platform(this._level.map, this.get_leftX(), this.get_floorY() - 1, this.cwid);
        this._level.map.platforms.push(this.floatingPf);
        var platformGridLength: Int = this._level.map.platformGrid.length;
        for (i in 0...platformGridLength) {
            var levelMap: LevelMap;
            levelMap = this._level.map;
            levelMap.platformGrid[i] = null;
        }
        for (pf in this._level.map.platforms) {
            var n: Int;
            n = pf.left + pf.wid - 1 + 1;
            for (cx in pf.left...n) {
                var mapPlatformGrid: Array<Platform>;
                mapPlatformGrid = cast this._level.map.platformGrid;
                var levelMap: LevelMap;
                levelMap = this._level.map;
                var wid2: Int;
                wid2 = levelMap.wid;
                var cellIdx: Int;
                cellIdx = cx + (pf.walkY : Int) * levelMap.wid;
                mapPlatformGrid[cellIdx] = pf;
                var mapPlatformGrid2: Array<Platform>;
                mapPlatformGrid2 = cast this._level.map.platformGrid;
                var belowWalkY: Int;
                belowWalkY = pf.walkY + 1;
                var levelMap2: LevelMap;
                levelMap2 = this._level.map;
                var wid3: Int;
                wid3 = levelMap2.wid;
                var cellIdx2: Int;
                cellIdx2 = cx + belowWalkY * levelMap2.wid;
                mapPlatformGrid2[cellIdx2] = pf;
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
            var flag: Bool;
            if (e.cx >= this.get_leftX() && e.cx < this.get_rightX()) {
                var value: Float;
                value = (e.cy + e.yr) * 24.0 - this.get_rFootY();
                flag = (value < 0.0 ? -value : value) <= 2.0;
            } else {
                flag = false;
            }
            if (flag) {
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
            for (h in (cast this._level.entitiesByClass.get(60929) : Array<en.Hero>)) {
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
        if (this.cy != this.attractPoint.cy && !this.cd.has("waitToMove")) {
            var cellX: Float = this.cx + this.xr;
            var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
            var value4: Float = this.attractPoint.cx + 0.5;
            var value5: Float = this.attractPoint.cy + 0.5;
            var realAccelStep: Float = this.accelStep * Math.sqrt((cellX - value4) * (cellX - value4) + (centerY - value5) * (centerY - value5));
            if (this.cy < this.attractPoint.cy) {
                var value6: Float;
                value6 = this.dy + realAccelStep;
                this.dy = (value6 < -3.0 ? -3.0 : (value6 > 3.0 ? 3.0 : value6));
            } else {
                if (this.cy > this.attractPoint.cy) {
                    var diff: Float;
                    diff = this.dy - realAccelStep;
                    this.dy = (diff < -3.0 ? -3.0 : (diff > 3.0 ? 3.0 : diff));
                }
            }
        }
    }

    public function addForce(pushDy: Float): Void {
        if (this.maxForce > -1.0) {
            var maxForce: Float = this.maxForce;
            var maxForce3: Float;
            if (pushDy < 0.0) {
                maxForce3 = 0.0;
            } else {
                if (maxForce < pushDy) {
                    maxForce3 = maxForce;
                } else {
                    maxForce3 = pushDy;
                }
            }
            pushDy = maxForce3;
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
