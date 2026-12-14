// This file has been completely decompiled.
package en.inter;

import level.ColType;
import level.LevelMap;
import level.LevelMap.CollisionData;
import level.LevelTypes.SpotFlags;
import level.Platform;

class FloatingPlatform extends en.Interactive {
    public static var __eclids: Array<Int> = [35390, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.FloatingPlatform);

    public var accelStep: Float;
    public var enabled: Bool;
    public var attractPoint: tool.CPoint;
    public var active: Bool;
    public var snappeds: Array<Entity>;
    public var lastCy: Int;
    public var offsetX: Int;
    public var offsetY: Int;
    public var chei: Int;
    public var cwid: Int;
    public var customId: String;
    public var floatingPf: Platform;
    public var targetCol: Int;
    public var maxForce: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, customId: String, maxForce: Float = -1.0) {
        this.targetCol = CollisionData.fromColType(ColType.Invisible);
        this.cwid = 0;
        this.chei = 0;
        this.offsetY = 0;
        this.offsetX = 0;
        this.active = false;
        this.enabled = true;
        this.accelStep = 0.02;
        super(lvl, x, y);
        super.disableAllPhysics(true);
        this.customId = customId;
        super.set_team(this._level.teamProp);
        super.set_targetable(false);
        this.hei = 0.0;
        this.radius = 0.0;
        var var17: Array<Entity> = ([] : Array<Entity>);
        var17[31] = cast null;
        this.snappeds = var17;
        super.setAffectS(25, 99999.0, 0.0, null);
        super.setAffectS(76, 99999.0, 0.0, null);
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
        var var6: LevelMap;
        var var47: Int;
        var var13: Bool;
        var var14: SpotFlags;
        var var52: Int;
        var var11: LevelMap;
        var var65: LevelMap;
        var var72: Int;
        var var22: Bool;
        var var77: SpotFlags;
        var var81: Int;
        var var21: LevelMap;
        var var95: LevelMap;
        var var103: Int;
        var var26: Bool;
        var var108: SpotFlags;
        var var112: Int;
        var var25: LevelMap;
        var var127: LevelMap;
        var var134: Int;
        var var30: Bool;
        var var139: SpotFlags;
        var var143: Int;
        var var29: LevelMap;
        var cwid2: Int;
        var cdat: Int;
        var var159: LevelMap;
        var var161: Int;
        var var162: Int;
        var var168: LevelMap;
        var var37: LevelMap;
        var var186: LevelMap;
        var var199: Bool;
        var var206: Int;
        var var212: LevelMap;
        var var224: LevelMap;
        var var236: Bool;
        var var243: Int;
        var var249: LevelMap;
        var var259: LevelMap;
        var var273: Bool;
        var var280: Int;
        var var286: LevelMap;
        var var298: LevelMap;
        var var310: Bool;
        var var317: Int;
        var var323: LevelMap;
        var chei2: Int = this.chei;
        for (dy in 0...chei2) {
            if (this._level == null) {
                var6 = null;
            } else {
                var6 = this._level.map;
            }
            var47 = this.get_leftX() - 1 + (this.get_floorY() + dy) * var6.wid;
            if (var47 >= var6.fastSpots.length) {
                var13 = false;
            } else {
                var14 = var6.fastSpots[var47];
                if (var14 != null) {
                    if (31 < 15) {
                        var52 = var14.high;
                    } else {
                        var52 = var14.low;
                    }
                    var13 = var52 & 1 << 15 != 0;
                } else {
                    var13 = false;
                }
            }
            if (!var13) {
                if (this._level == null) {
                    var11 = null;
                } else {
                    var11 = this._level.map;
                }
                var11.addSpot(15, this.get_leftX() - 1, this.get_floorY() + dy);
            }
            if (this._level == null) {
                var65 = null;
            } else {
                var65 = this._level.map;
            }
            var72 = this.get_rightX() + (this.get_floorY() + dy) * var65.wid;
            if (var72 >= var65.fastSpots.length) {
                var22 = false;
            } else {
                var77 = var65.fastSpots[var72];
                if (var77 != null) {
                    if (31 < 14) {
                        var81 = var77.high;
                    } else {
                        var81 = var77.low;
                    }
                    var22 = var81 & 1 << 14 != 0;
                } else {
                    var22 = false;
                }
            }
            if (!var22) {
                if (this._level == null) {
                    var21 = null;
                } else {
                    var21 = this._level.map;
                }
                var21.addSpot(14, this.get_rightX(), this.get_floorY() + dy);
            }
            if (this._level == null) {
                var95 = null;
            } else {
                var95 = this._level.map;
            }
            var103 = this.get_leftX() - 1 + (this.get_floorY() + dy) * var95.wid;
            if (var103 >= var95.fastSpots.length) {
                var26 = false;
            } else {
                var108 = var95.fastSpots[var103];
                if (var108 != null) {
                    if (31 < 20) {
                        var112 = var108.high;
                    } else {
                        var112 = var108.low;
                    }
                    var26 = var112 & 1 << 20 != 0;
                } else {
                    var26 = false;
                }
            }
            if (!var26) {
                if (this._level == null) {
                    var25 = null;
                } else {
                    var25 = this._level.map;
                }
                var25.addSpot(20, this.get_leftX() - 1, this.get_floorY() + dy);
            }
            if (this._level == null) {
                var127 = null;
            } else {
                var127 = this._level.map;
            }
            var134 = this.get_rightX() + (this.get_floorY() + dy) * var127.wid;
            if (var134 >= var127.fastSpots.length) {
                var30 = false;
            } else {
                var139 = var127.fastSpots[var134];
                if (var139 != null) {
                    if (31 < 19) {
                        var143 = var139.high;
                    } else {
                        var143 = var139.low;
                    }
                    var30 = var143 & 1 << 19 != 0;
                } else {
                    var30 = false;
                }
            }
            if (!var30) {
                if (this._level == null) {
                    var29 = null;
                } else {
                    var29 = this._level.map;
                }
                var29.addSpot(19, this.get_rightX(), this.get_floorY() + dy);
            }
            cwid2 = this.cwid;
            for (dx in 0...cwid2) {
                cdat = this.targetCol;
                if (this._level == null) {
                    var159 = null;
                } else {
                    var159 = this._level.map;
                }
                var161 = this.get_leftX() + dx;
                var162 = this.get_floorY() + dy;
                var159.collisions[var161 + var162 * var159.wid] = cdat;
                if (dy == 0) {
                    if (this._level == null) {
                        var168 = null;
                    } else {
                        var168 = this._level.map;
                    }
                    if (this._level == null) {
                        var37 = null;
                    } else {
                        var37 = this._level.map;
                    }
                    var37.groundYr[this.get_leftX() + dx + (this.get_floorY() - 1) * var168.wid] = this.yr;
                }
            }
        }
        if (this._level == null) {
            var186 = null;
        } else {
            var186 = this._level.map;
        }
        var var196: Int = this.get_leftX() - 1 + (this.get_floorY() + this.chei) * var186.wid;
        if (var196 >= var186.fastSpots.length) {
            var199 = false;
        } else {
            var var202: SpotFlags = var186.fastSpots[var196];
            if (var202 != null) {
                if (31 < 15) {
                    var206 = var202.high;
                } else {
                    var206 = var202.low;
                }
                var199 = var206 & 1 << 15 != 0;
            } else {
                var199 = false;
            }
        }
        if (!var199) {
            if (this._level == null) {
                var212 = null;
            } else {
                var212 = this._level.map;
            }
            var212.addSpot(15, this.get_leftX() - 1, this.get_floorY() + this.chei);
        }
        if (this._level == null) {
            var224 = null;
        } else {
            var224 = this._level.map;
        }
        var var233: Int = this.get_rightX() + (this.get_floorY() + this.chei) * var224.wid;
        if (var233 >= var224.fastSpots.length) {
            var236 = false;
        } else {
            var var239: SpotFlags = var224.fastSpots[var233];
            if (var239 != null) {
                if (31 < 14) {
                    var243 = var239.high;
                } else {
                    var243 = var239.low;
                }
                var236 = var243 & 1 << 14 != 0;
            } else {
                var236 = false;
            }
        }
        if (!var236) {
            if (this._level == null) {
                var249 = null;
            } else {
                var249 = this._level.map;
            }
            var249.addSpot(14, this.get_rightX(), this.get_floorY() + this.chei);
        }
        if (this._level == null) {
            var259 = null;
        } else {
            var259 = this._level.map;
        }
        var var270: Int = this.get_leftX() - 1 + (this.get_floorY() + this.chei) * var259.wid;
        if (var270 >= var259.fastSpots.length) {
            var273 = false;
        } else {
            var var276: SpotFlags = var259.fastSpots[var270];
            if (var276 != null) {
                if (31 < 20) {
                    var280 = var276.high;
                } else {
                    var280 = var276.low;
                }
                var273 = var280 & 1 << 20 != 0;
            } else {
                var273 = false;
            }
        }
        if (!var273) {
            if (this._level == null) {
                var286 = null;
            } else {
                var286 = this._level.map;
            }
            var286.addSpot(20, this.get_leftX() - 1, this.get_floorY() + this.chei);
        }
        if (this._level == null) {
            var298 = null;
        } else {
            var298 = this._level.map;
        }
        var var307: Int = this.get_rightX() + (this.get_floorY() + this.chei) * var298.wid;
        if (var307 >= var298.fastSpots.length) {
            var310 = false;
        } else {
            var var313: SpotFlags = var298.fastSpots[var307];
            if (var313 != null) {
                if (31 < 19) {
                    var317 = var313.high;
                } else {
                    var317 = var313.low;
                }
                var310 = var317 & 1 << 19 != 0;
            } else {
                var310 = false;
            }
        }
        if (!var310) {
            if (this._level == null) {
                var323 = null;
            } else {
                var323 = this._level.map;
            }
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
                        if (var18 != null) {
                            if (31 < 23) {
                                var35 = var18.high;
                            } else {
                                var35 = var18.low;
                            }
                            var17 = var35 & 1 << 23 != 0;
                        } else {
                            var17 = false;
                        }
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
        var var6: LevelMap;
        var var27: LevelMap;
        var var34: LevelMap;
        var var43: LevelMap;
        var cwid2: Int;
        var cxCol: Int;
        var var52: LevelMap;
        var c: Int;
        var var13: LevelMap;
        var var84: LevelMap;
        var groundYr2: Array<Float>;
        var var88: Int;
        var var90: LevelMap;
        var var94: Int;
        var var100: LevelMap;
        var var110: LevelMap;
        var var118: LevelMap;
        var var128: LevelMap;
        var var21: Int = this.chei + 2;
        for (dy in 0...var21) {
            if (this._level == null) {
                var6 = null;
            } else {
                var6 = this._level.map;
            }
            var6.removeSpot(15, this.get_leftX() - 1, this.lastCy + dy);
            if (this._level == null) {
                var27 = null;
            } else {
                var27 = this._level.map;
            }
            var27.removeSpot(14, this.get_rightX(), this.lastCy + dy);
            if (this._level == null) {
                var34 = null;
            } else {
                var34 = this._level.map;
            }
            var34.removeSpot(20, this.get_leftX() - 1, this.lastCy + dy);
            if (this._level == null) {
                var43 = null;
            } else {
                var43 = this._level.map;
            }
            var43.removeSpot(19, this.get_rightX(), this.lastCy + dy);
            cwid2 = this.cwid;
            for (dx in 0...cwid2) {
                cxCol = this.get_leftX() + dx;
                if (this._level == null) {
                    var52 = null;
                } else {
                    var52 = this._level.map;
                }
                c = var52.collisions[cxCol + (this.lastCy + dy + 1) * var52.wid];
                if (c & 1 != 0) {
                    c = c & -3;
                    c = (false ? c | 1 : c & -2);
                    c = (false ? c | 256 : c & -257);
                    c = (false ? c | 32 : c & -33);
                }
                if (this._level == null) {
                    var13 = null;
                } else {
                    var13 = this._level.map;
                }
                var13.collisions[cxCol + (this.lastCy + dy) * var13.wid] = c;
                if (dy == 0) {
                    if (this._level == null) {
                        var84 = null;
                    } else {
                        var84 = this._level.map;
                    }
                    groundYr2 = var84.groundYr;
                    var88 = this.lastCy - 1;
                    if (this._level == null) {
                        var90 = null;
                    } else {
                        var90 = this._level.map;
                    }
                    var94 = cxCol + var88 * var90.wid;
                    groundYr2[var94] = 1.0;
                }
            }
        }
        if (this._level == null) {
            var100 = null;
        } else {
            var100 = this._level.map;
        }
        var100.removeSpot(15, this.get_leftX() - 1, this.lastCy - 1);
        if (this._level == null) {
            var110 = null;
        } else {
            var110 = this._level.map;
        }
        var110.removeSpot(14, this.get_rightX(), this.lastCy - 1);
        if (this._level == null) {
            var118 = null;
        } else {
            var118 = this._level.map;
        }
        var118.removeSpot(20, this.get_leftX() - 1, this.lastCy - 1);
        if (this._level == null) {
            var128 = null;
        } else {
            var128 = this._level.map;
        }
        var128.removeSpot(19, this.get_rightX(), this.lastCy - 1);
    }

    public function resetLastCy(): Void {
        this.lastCy = this.get_floorY();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this._level.slib, this.customId, cast 0, cast 0, Const.DP_FOREGROUND, null, null, null);
    }

    public override function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = false): Void {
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
        var map3: LevelMap;
        var var62: Int;
        var mapPlatformGrid: Array<Platform>;
        var map4: LevelMap;
        var wid2: Int;
        var var68: Int;
        var mapPlatformGrid2: Array<Platform>;
        var var76: Int;
        var map5: LevelMap;
        var wid3: Int;
        var var81: Int;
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
            map3 = this._level.map;
            map3.platformGrid[i] = null;
        }
        for (pf in this._level.map.platforms) {
            var62 = pf.left + pf.wid - 1 + 1;
            for (cx in pf.left...var62) {
                mapPlatformGrid = cast this._level.map.platformGrid;
                map4 = this._level.map;
                wid2 = map4.wid;
                var68 = cx + (pf.walkY : Int) * map4.wid;
                mapPlatformGrid[var68] = pf;
                mapPlatformGrid2 = cast this._level.map.platformGrid;
                var76 = pf.walkY + 1;
                map5 = this._level.map;
                wid3 = map5.wid;
                var81 = cx + var76 * map5.wid;
                mapPlatformGrid2[var81] = pf;
            }
        }
    }

    public override function fixedUpdate(): Void {
        var var49: Float;
        var var20: Bool;
        var var135: Float;
        var var143: Float;
        if (!this.enabled) {
            super.fixedUpdate();
            return;
        }
        var i: Int = 0;
        var e: Entity = null;
        for (e_it in this._level.entities) {
            e = e_it;
            if (e.canUpdate() && (!Std.is(e, en.Hero) && !Std.is(e, en.Active) && !Std.is(e, en.Mob) && !Std.is(e, en.Interactive) || Std.is(e, en.inter.FloatingPlatform))) {
                continue;
            }
            if (e.cx >= this.get_leftX() && e.cx < this.get_rightX()) {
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
        var snappedsLength: Int = this.snappeds.length;
        for (j in i...snappedsLength) {
            this.snappeds[j] = null;
        }
        super.fixedUpdate();
        if (this.get_floorY() != this.lastCy) {
            this.clearCol();
            this.resetLastCy();
            for (h in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                if (h.dy + h.bdy != 0.0 && this.dy < 0.0 && h.cx >= this.get_leftX() && this.get_rightX() >= h.cx && h.cy == this.lastCy + 1 && (h.ignoreGround == null || h.cy >= h.ignoreGround.untilY)) {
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
                var135 = this.dy + realAccelStep;
                this.dy = (var135 < -3.0 ? -3.0 : (var135 > 3.0 ? 3.0 : var135));
            } else {
                if (this.attractPoint.cy < this.cy) {
                    var143 = this.dy - realAccelStep;
                    this.dy = (var143 < -3.0 ? -3.0 : (var143 > 3.0 ? 3.0 : var143));
                }
            }
        }
    }

    public function addForce(pushDy: Float): Void {
        var var7: Float;
        if (this.maxForce > -1.0) {
            var maxForce2: Float = this.maxForce;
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

    public override function getCLID(): Int {
        return en.inter.FloatingPlatform.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out5: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var out6: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out7: haxe.io.BytesBuffer;
        var out24: haxe.io.BytesBuffer;
        var b18: hl.Bytes;
        var pos18: Int;
        var out25: haxe.io.BytesBuffer;
        var b19: hl.Bytes;
        var pos19: Int;
        var out26: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var var3: Int = (this.enabled ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        __ctx.addKnownRef(this.attractPoint);
        var var24: Int = (this.active ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out3.b);
        var pos3: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos3 + 1;
        b3[pos3] = var24;
        var snappeds2: Array<Entity> = cast this.snappeds;
        if (snappeds2 == null) {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out4.b);
            var pos4: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos4 + 1;
            b4[pos4] = 0;
        } else {
            var var44: Int = snappeds2.length + 1;
            if (var44 >= 0 && var44 < 128) {
                out5 = __ctx.out;
                if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                    (@:privateAccess out5.__expand(0));
                }
                b5 = (@:privateAccess out5.b);
                pos5 = (@:privateAccess out5.pos);
                @:privateAccess out5.pos = pos5 + 1;
                b5[pos5] = var44;
            } else {
                out6 = __ctx.out;
                if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                    (@:privateAccess out6.__expand(0));
                }
                b6 = (@:privateAccess out6.b);
                pos6 = (@:privateAccess out6.pos);
                @:privateAccess out6.pos = pos6 + 1;
                b6[pos6] = 128;
                out7 = __ctx.out;
                if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                    (@:privateAccess out7.__expand(0));
                }
                (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), var44);
                @:privateAccess out7.pos += 4;
            }
            for (var13 in snappeds2) {
                __ctx.addKnownRef(var13);
            }
        }
        var lastCy2: Int = this.lastCy;
        if (lastCy2 >= 0 && lastCy2 < 128) {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out8.b);
            var pos7: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos7 + 1;
            b7[pos7] = lastCy2;
        } else {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out9.b);
            var pos8: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos8 + 1;
            b8[pos8] = 128;
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                (@:privateAccess out10.__expand(0));
            }
            (@:privateAccess out10.b).setI32((@:privateAccess out10.pos), lastCy2);
            @:privateAccess out10.pos += 4;
        }
        var offsetX2: Int = this.offsetX;
        if (offsetX2 >= 0 && offsetX2 < 128) {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out11.b);
            var pos9: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos9 + 1;
            b9[pos9] = offsetX2;
        } else {
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                (@:privateAccess out12.__expand(0));
            }
            var b10: hl.Bytes = (@:privateAccess out12.b);
            var pos10: Int = (@:privateAccess out12.pos);
            @:privateAccess out12.pos = pos10 + 1;
            b10[pos10] = 128;
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                (@:privateAccess out13.__expand(0));
            }
            (@:privateAccess out13.b).setI32((@:privateAccess out13.pos), offsetX2);
            @:privateAccess out13.pos += 4;
        }
        var offsetY2: Int = this.offsetY;
        if (offsetY2 >= 0 && offsetY2 < 128) {
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                (@:privateAccess out14.__expand(0));
            }
            var b11: hl.Bytes = (@:privateAccess out14.b);
            var pos11: Int = (@:privateAccess out14.pos);
            @:privateAccess out14.pos = pos11 + 1;
            b11[pos11] = offsetY2;
        } else {
            var out15: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                (@:privateAccess out15.__expand(0));
            }
            var b12: hl.Bytes = (@:privateAccess out15.b);
            var pos12: Int = (@:privateAccess out15.pos);
            @:privateAccess out15.pos = pos12 + 1;
            b12[pos12] = 128;
            var out16: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out16.size) < (@:privateAccess out16.pos) + 4) {
                (@:privateAccess out16.__expand(0));
            }
            (@:privateAccess out16.b).setI32((@:privateAccess out16.pos), offsetY2);
            @:privateAccess out16.pos += 4;
        }
        var chei2: Int = this.chei;
        if (chei2 >= 0 && chei2 < 128) {
            var out17: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                (@:privateAccess out17.__expand(0));
            }
            var b13: hl.Bytes = (@:privateAccess out17.b);
            var pos13: Int = (@:privateAccess out17.pos);
            @:privateAccess out17.pos = pos13 + 1;
            b13[pos13] = chei2;
        } else {
            var out18: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
                (@:privateAccess out18.__expand(0));
            }
            var b14: hl.Bytes = (@:privateAccess out18.b);
            var pos14: Int = (@:privateAccess out18.pos);
            @:privateAccess out18.pos = pos14 + 1;
            b14[pos14] = 128;
            var out19: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out19.size) < (@:privateAccess out19.pos) + 4) {
                (@:privateAccess out19.__expand(0));
            }
            (@:privateAccess out19.b).setI32((@:privateAccess out19.pos), chei2);
            @:privateAccess out19.pos += 4;
        }
        var cwid2: Int = this.cwid;
        if (cwid2 >= 0 && cwid2 < 128) {
            var out20: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                (@:privateAccess out20.__expand(0));
            }
            var b15: hl.Bytes = (@:privateAccess out20.b);
            var pos15: Int = (@:privateAccess out20.pos);
            @:privateAccess out20.pos = pos15 + 1;
            b15[pos15] = cwid2;
        } else {
            var out21: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                (@:privateAccess out21.__expand(0));
            }
            var b16: hl.Bytes = (@:privateAccess out21.b);
            var pos16: Int = (@:privateAccess out21.pos);
            @:privateAccess out21.pos = pos16 + 1;
            b16[pos16] = 128;
            var out22: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out22.size) < (@:privateAccess out22.pos) + 4) {
                (@:privateAccess out22.__expand(0));
            }
            (@:privateAccess out22.b).setI32((@:privateAccess out22.pos), cwid2);
            @:privateAccess out22.pos += 4;
        }
        var customId2: String = this.customId;
        if (customId2 == null) {
            var out23: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                (@:privateAccess out23.__expand(0));
            }
            var b17: hl.Bytes = (@:privateAccess out23.b);
            var pos17: Int = (@:privateAccess out23.pos);
            @:privateAccess out23.pos = pos17 + 1;
            b17[pos17] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(customId2, null);
            var var244: Int = ofString2.length + 1;
            if (var244 >= 0 && var244 < 128) {
                out24 = __ctx.out;
                if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                    (@:privateAccess out24.__expand(0));
                }
                b18 = (@:privateAccess out24.b);
                pos18 = (@:privateAccess out24.pos);
                @:privateAccess out24.pos = pos18 + 1;
                b18[pos18] = var244;
            } else {
                out25 = __ctx.out;
                if ((@:privateAccess out25.pos) == (@:privateAccess out25.size)) {
                    (@:privateAccess out25.__expand(0));
                }
                b19 = (@:privateAccess out25.b);
                pos19 = (@:privateAccess out25.pos);
                @:privateAccess out25.pos = pos19 + 1;
                b19[pos19] = 128;
                out26 = __ctx.out;
                if ((@:privateAccess out26.size) < (@:privateAccess out26.pos) + 4) {
                    (@:privateAccess out26.__expand(0));
                }
                (@:privateAccess out26.b).setI32((@:privateAccess out26.pos), var244);
                @:privateAccess out26.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("enabled");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("attractPoint");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.CPoint"));
        schema.fieldsNames.push("active");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("snappeds");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PVector((hxbit.PropTypeDesc.PSerializable("Entity") : Dynamic)));
        schema.fieldsNames.push("lastCy");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("offsetX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("offsetY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("chei");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("cwid");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("customId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.FloatingPlatform.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.accelStep = 0.02;
        this.enabled = true;
        this.active = false;
        this.offsetX = 0;
        this.offsetY = 0;
        this.chei = 0;
        this.cwid = 0;
        this.targetCol = CollisionData.fromColType(ColType.Invisible);
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var13: Array<Entity>;
        var e0: Entity;
        var var27: String;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.enabled = input2.get(inPos2) != 0;
        this.attractPoint = (cast __ctx.getRef(tool.CPoint, tool.CPoint.__clid) : tool.CPoint);
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.active = input3.get(inPos3) != 0;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var42: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var44: Int = input4.get(inPos4);
        if (var44 == 128) {
            var44 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var44 == 0) {
            var13 = null;
        } else {
            var var52: Int = var44 - 1;
            var var54: Array<Entity> = ([] : Array<Entity>);
            if (var52 > 0) {
                var54[var52 - 1] = cast null;
            }
            for (var19 in 0...var52) {
                e0 = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
                var54[var19] = e0;
            }
            var13 = var54;
        }
        this.snappeds = var13;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var67: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var69: Int = input5.get(inPos5);
        if (var69 == 128) {
            var69 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.lastCy = var69;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        var var79: Int = inPos6;
        __ctx.inPos = inPos6 + 1;
        var var81: Int = input6.get(inPos6);
        if (var81 == 128) {
            var81 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.offsetX = var81;
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        var var91: Int = inPos7;
        __ctx.inPos = inPos7 + 1;
        var var93: Int = input7.get(inPos7);
        if (var93 == 128) {
            var93 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.offsetY = var93;
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos;
        var var103: Int = inPos8;
        __ctx.inPos = inPos8 + 1;
        var var105: Int = input8.get(inPos8);
        if (var105 == 128) {
            var105 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.chei = var105;
        var input9: haxe.io.Bytes = __ctx.input;
        var inPos9: Int = __ctx.inPos;
        var var115: Int = inPos9;
        __ctx.inPos = inPos9 + 1;
        var var117: Int = input9.get(inPos9);
        if (var117 == 128) {
            var117 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cwid = var117;
        var input10: haxe.io.Bytes = __ctx.input;
        var inPos10: Int = __ctx.inPos;
        var var127: Int = inPos10;
        __ctx.inPos = inPos10 + 1;
        var var129: Int = input10.get(inPos10);
        if (var129 == 128) {
            var129 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var129 == 0) {
            var27 = null;
        } else {
            var27 = __ctx.input.getString(__ctx.inPos, var129 - 1, null);
            __ctx.inPos += var129 - 1;
        }
        this.customId = var27;
    }
}
