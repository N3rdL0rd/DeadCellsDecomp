// This file has been completely decompiled.
package en.bu;

import level.LevelMap;
import level.LevelTypes.SpotFlags;

class MagicBowArrow extends en.Bullet {
    public static function mod(a: Float, n: Float): Float {
        return a - Math.floor(a / n) * n;
    }

    public static var __eclids: Array<Int> = [11010, 1428, 38538];

    @:s public var target: Entity;
    @:s public var speed: Float;
    @:s public var currAng: Float;
    @:s public var homingRange: Float;
    @:s public var startHomingDist: Float;
    @:s public var homingAngleThreshold: Float;
    @:s public var distanceCheckPassed: Bool = false;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, range: Float, dist: Float, homingAng: Float, spd: Null<Float> = 1.0) {
        super(from, atk, ang, spd, null);
        this.speed = cast(spd, Float);
        this.currAng = ang;
        this.homingRange = range;
        this.startHomingDist = dist;
        this.homingAngleThreshold = homingAng;
    }

    public override function initOrigin(x: Float, y: Float): Void {
        super.initOrigin(x, y);
        this.target = null;
        this.distanceCheckPassed = false;
        var dir: Int = (this.parent.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
        if (this.dx != 0.0 || this.dy != 0.0) {
            this.currAng = Math.atan2(this.dy, this.dx);
        }
        var cd2: tool.Cooldown = this.cd;
        cd2.unset("disabledTracking");
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.spr.groupName == "magicArrow" || this.cd.has("disabledTracking")) {
            return;
        }
        if (!this.distanceCheckPassed) {
            if (super.getElapsedDistCase() >= this.startHomingDist) {
                this.distanceCheckPassed = true;
            }
        } else {
            if (this.target != null && this.target.life > 0) {
                var target: Entity;
                target = this.target;
                var targetAng: Float = (target == null ? 0.0 : Math.atan2((target.cy + target.yr) * 24.0 - target.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (target.cx + target.xr) * 24.0 - (this.cx + this.xr) * 24.0));
                var diffAng: Float;
                diffAng = (en.bu.MagicBowArrow.mod(targetAng - this.currAng + Math.PI, 2.0 * Math.PI) - Math.PI) / 1.9;
                if (this.homingAngleThreshold < diffAng) {
                    this.currAng += this.homingAngleThreshold;
                } else {
                    if (diffAng < -this.homingAngleThreshold) {
                        this.currAng -= this.homingAngleThreshold;
                    } else {
                        this.currAng += diffAng;
                    }
                }
                if (Math.PI < this.currAng) {
                    this.currAng -= 2.0 * Math.PI;
                } else {
                    if (-Math.PI >= this.currAng) {
                        this.currAng += 2.0 * Math.PI;
                    }
                }
                this.dx = Math.cos(this.currAng) * this.speed;
                this.dy = Math.sin(this.currAng) * this.speed;
            } else {
                var parent: Entity;
                parent = this.parent;
                var reset: tool.Team.TeamIterator;
                if (parent._team == null) {
                    reset = null;
                } else {
                    var team: tool.Team;
                    team = parent._team;
                    reset = team.opponentsIterator.reset(team);
                }
                var entitys: Array<Entity>;
                entitys = ([] : Array<Entity>);
                for (item in reset.toArray()) {
                    if (!Std.is(item, en.Mob) && !Std.is(item, en.Hero)) {
                        continue;
                    }
                    entitys.push(item);
                }
                this.target = this.chooseTarget(entitys);
            }
        }
    }

    public function chooseTarget(candidates: Array<Entity>): Entity {
        if (candidates.length == 0) {
            return null;
        }
        var minDistance: Float = this.homingRange;
        var target: Entity = null;
        for (entity in candidates) {
            var flag: Bool;
            if (entity.life > 0 && entity.canBeDetected()) {
                var ray0Var397_2: Bool;
                var ray0Var165: LevelMap;
                var ray0Var27: LevelMap;
                var ray0Var251: LevelMap;
                var ray0Var267: LevelMap;
                var ray0Var40: LevelMap;
                var ray0Var358: LevelMap;
                var ray0Var390: Int;
                var ray0Var651: Int;
                var ray0RtFlag0:Bool = false;
                var ray0RtLimit0:Null<Int> = null;
                var ray0RtOwner0:Entity = this;
                var ray0Var24: Bool;
                if (Std.is(entity, en.inter.Door) || Std.is(entity, en.active.EtheralDoorSocle)) {
                    var ray0Var22: LevelMap = (this._level == null ? null : this._level.map);
                    var ray0HCx: Int = entity.cx;
                    var ray0HCy: Int = entity.cy;
                    ray0Var24 = ray0Var22.hasColl(ray0HCx, ray0HCy);
                } else {
                    ray0Var24 = false;
                }
                if (ray0Var24) {
                    ray0Var397_2 = super.sightCheckCase(entity.cx - 1, entity.cy, (null : Null<Int>)) || super.sightCheckCase(entity.cx + 1, entity.cy, (null : Null<Int>));
                } else {
                    var ray0Var132: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var ray0Var140: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var ray0Var149: Int = Std.int((entity.cx + entity.xr) * 24.0 / 24.0);
                    var ray0Var162: Int = Std.int(((entity.cy + entity.yr) * 24.0 - entity.hei * 0.5) / 24.0);
                    if (ray0RtLimit0 != null) {
                        var ray0Var163: Int = ray0Var132;
                        var ray0Var34: Int = ray0Var140;
                        var ray0Var35: Int = ray0Var149;
                        var ray0Var36: Int = ray0Var162;
                        if ((this : Entity)._level == null) {
                            ray0Var165 = null;
                        } else {
                            ray0Var165 = (this : Entity)._level.map;
                        }
                        var ray0Var42: Bool;
                        if (!(ray0Var132 >= 0 && ray0Var132 < ray0Var165.wid && ray0Var140 >= 0 && ray0Var140 < ray0Var165.hei) || ray0Var165.hasColl(ray0Var132, ray0Var140) && ray0Var165.collisions[ray0Var132 + ray0Var140 * ray0Var165.wid] & 4 == 0) {
                            if (ray0RtFlag0) {
                                if ((this : Entity)._level == null) {
                                    ray0Var27 = null;
                                } else {
                                    ray0Var27 = (this : Entity)._level.map;
                                }
                                if (ray0Var132 >= 0 && ray0Var132 < ray0Var27.wid && ray0Var140 >= 0 && ray0Var140 < ray0Var27.hei) {
                                    if (ray0Var27.collisions[ray0Var132 + ray0Var140 * ray0Var27.wid] & 8 != 0) {
                                        if (ray0Var27.hasColl(ray0Var132, ray0Var140 + 1)) {
                                            var ray0RtIndex = ray0Var140 - 1;
                                            ray0Var42 = ray0Var132 >= 0 && ray0Var132 < ray0Var27.wid && ray0RtIndex >= 0 && ray0RtIndex < ray0Var27.hei && ray0Var27.collisions[ray0Var132 + (ray0RtIndex) * ray0Var27.wid] & 512 != 0;
                                        } else {
                                            ray0Var42 = true;
                                        }
                                    } else {
                                        ray0Var42 = false;
                                    }
                                } else {
                                    ray0Var42 = false;
                                }
                            } else {
                                ray0Var42 = false;
                            }
                        } else {
                            ray0Var42 = true;
                        }
                        var ray0Var45: Bool;
                        if (!ray0Var42) {
                            if ((this : Entity)._level == null) {
                                ray0Var251 = null;
                            } else {
                                ray0Var251 = (this : Entity)._level.map;
                            }
                            var ray0Var253: Int = cast(ray0RtLimit0, Int);
                            var ray0Var256: Int = ray0Var132 + ray0Var140 * ray0Var251.wid;
                            if (ray0Var256 >= ray0Var251.fastSpots.length) {
                                ray0Var45 = false;
                            } else {
                                var ray0Var46: SpotFlags = ray0Var251.fastSpots[ray0Var256];
                                if (ray0Var46 != null && (ray0Var253 > 31 ? ray0Var46.high : ray0Var46.low) & 1 << ray0Var253 != 0) { ray0Var45 = true; } else { ray0Var45 = false; }
                            }
                        } else {
                            ray0Var45 = true;
                        }
                        var ray0Var377: Bool;
                        if (ray0Var45) {
                            if ((this : Entity)._level == null) {
                                ray0Var267 = null;
                            } else {
                                ray0Var267 = (this : Entity)._level.map;
                            }
                            var ray0Var49: Bool;
                            if (!(ray0Var149 >= 0 && ray0Var149 < ray0Var267.wid && ray0Var162 >= 0 && ray0Var162 < ray0Var267.hei) || ray0Var267.hasColl(ray0Var149, ray0Var162) && ray0Var267.collisions[ray0Var149 + ray0Var162 * ray0Var267.wid] & 4 == 0) {
                                if (ray0RtFlag0) {
                                    if ((this : Entity)._level == null) {
                                        ray0Var40 = null;
                                    } else {
                                        ray0Var40 = (this : Entity)._level.map;
                                    }
                                    if (ray0Var149 >= 0 && ray0Var149 < ray0Var40.wid && ray0Var162 >= 0 && ray0Var162 < ray0Var40.hei) {
                                        if (ray0Var40.collisions[ray0Var149 + ray0Var162 * ray0Var40.wid] & 8 != 0) {
                                            if (ray0Var40.hasColl(ray0Var149, ray0Var162 + 1)) {
                                                var ray0RtIndex = ray0Var162 - 1;
                                                ray0Var49 = ray0Var149 >= 0 && ray0Var149 < ray0Var40.wid && ray0RtIndex >= 0 && ray0RtIndex < ray0Var40.hei && ray0Var40.collisions[ray0Var149 + (ray0RtIndex) * ray0Var40.wid] & 512 != 0;
                                            } else {
                                                ray0Var49 = true;
                                            }
                                        } else {
                                            ray0Var49 = false;
                                        }
                                    } else {
                                        ray0Var49 = false;
                                    }
                                } else {
                                    ray0Var49 = false;
                                }
                            } else {
                                ray0Var49 = true;
                            }
                            var ray0Var50: Bool;
                            if (!ray0Var49) {
                                if ((this : Entity)._level == null) {
                                    ray0Var358 = null;
                                } else {
                                    ray0Var358 = (this : Entity)._level.map;
                                }
                                var ray0Var360: Int = cast(ray0RtLimit0, Int);
                                var ray0Var363: Int = ray0Var149 + ray0Var162 * ray0Var358.wid;
                                if (ray0Var363 >= ray0Var358.fastSpots.length) {
                                    ray0Var50 = false;
                                } else {
                                    var ray0Var368: SpotFlags = ray0Var358.fastSpots[ray0Var363];
                                    if (ray0Var368 != null && (ray0Var360 > 31 ? ray0Var368.high : ray0Var368.low) & 1 << ray0Var360 != 0) { ray0Var50 = true; } else { ray0Var50 = false; }
                                }
                            } else {
                                ray0Var50 = true;
                            }
                            ray0Var377 = !ray0Var50;
                        } else {
                            ray0Var377 = true;
                        }
                        if (ray0Var377) {
                            ray0Var397_2 = false;
                        } else {
                            var ray0Var380: Int = ray0Var162 - ray0Var140;
                            var ray0Var381: Int = ray0Var149 - ray0Var132;
                            var ray0Var383: Int = (ray0Var380 < 0 ? -ray0Var380 : ray0Var380);
                            var ray0Var385: Int = (ray0Var381 < 0 ? -ray0Var381 : ray0Var381);
                            var ray0Var386: Bool = ray0Var383 > ray0Var385;
                            if (ray0Var386) {
                                ray0Var163 = ray0Var140;
                                ray0Var34 = ray0Var132;
                                ray0Var35 = ray0Var162;
                                ray0Var36 = ray0Var149;
                            }
                            if (ray0Var35 < ray0Var163) {
                                var ray0Var387: Int = ray0Var163;
                                ray0Var163 = ray0Var35;
                                ray0Var35 = ray0Var387;
                                var ray0Var388: Int = ray0Var34;
                                ray0Var34 = ray0Var36;
                                ray0Var36 = ray0Var388;
                            }
                            var ray0Var389: Int = ray0Var35 - ray0Var163;
                            var ray0Var390: Int = ray0Var36 - ray0Var34;
                            var ray0Var392T: Int = (ray0Var390 < 0 ? -ray0Var390 : ray0Var390);
                            var ray0Var392: Int = Math.floor(ray0Var392T);
                            var ray0Var396: Int = Math.floor(ray0Var389 / 2.0);
                            var ray0Var54: Int = ray0Var34;
                            var ray0Var55: Int = (ray0Var34 < ray0Var36 ? 1 : -1);
                            var ray0Var397: Bool = true;
                            if (ray0Var386) {
                                for (ray0Var398 in ray0Var163...(ray0Var35 + 1)) {
                                    var ray0Var400: LevelMap = (ray0RtOwner0._level == null ? null : ray0RtOwner0._level.map);
                                    var ray0Var63: Bool;
                                    if (!(ray0Var54 >= 0 && ray0Var54 < ray0Var400.wid && ray0Var398 >= 0 && ray0Var398 < ray0Var400.hei) || (ray0Var54 >= 0 && ray0Var54 < ray0Var400.wid && ray0Var398 >= 0 && ray0Var398 < ray0Var400.hei ? ray0Var400.collisions[ray0Var54 + ray0Var398 * ray0Var400.wid] & 1 != 0 : true) && ray0Var400.collisions[ray0Var54 + ray0Var398 * ray0Var400.wid] & 4 == 0) {
                                        if (ray0RtFlag0) {
                                            var ray0Var433: LevelMap = (ray0RtOwner0._level == null ? null : ray0RtOwner0._level.map);
                                            if (ray0Var54 >= 0 && ray0Var54 < ray0Var433.wid && ray0Var398 >= 0 && ray0Var398 < ray0Var433.hei) {
                                                if (ray0Var433.collisions[ray0Var54 + ray0Var398 * ray0Var433.wid] & 8 != 0) {
                                                    if (ray0Var433.hasColl(ray0Var54, ray0Var398 + 1)) {
                                                        var ray0RtIndex = ray0Var398 - 1;
                                                        ray0Var63 = ray0Var54 >= 0 && ray0Var54 < ray0Var433.wid && ray0RtIndex >= 0 && ray0RtIndex < ray0Var433.hei && ray0Var433.collisions[ray0Var54 + (ray0RtIndex) * ray0Var433.wid] & 512 != 0;
                                                    } else {
                                                        ray0Var63 = true;
                                                    }
                                                } else {
                                                    ray0Var63 = false;
                                                }
                                            } else {
                                                ray0Var63 = false;
                                            }
                                        } else {
                                            ray0Var63 = false;
                                        }
                                    } else {
                                        ray0Var63 = true;
                                    }
                                    var ray0Var65: Bool;
                                    if (!ray0Var63) {
                                        var ray0Var487: LevelMap = (ray0RtOwner0._level == null ? null : ray0RtOwner0._level.map);
                                        var ray0Var489: Int = cast(ray0RtLimit0, Int);
                                        var ray0Var492: Int = ray0Var54 + ray0Var398 * ray0Var487.wid;
                                        if (ray0Var492 >= ray0Var487.fastSpots.length) {
                                            ray0Var65 = false;
                                        } else {
                                            var ray0Var497: SpotFlags = ray0Var487.fastSpots[ray0Var492];
                                            if (ray0Var497 != null && (ray0Var489 > 31 ? ray0Var497.high : ray0Var497.low) & 1 << ray0Var489 != 0) { ray0Var65 = true; } else { ray0Var65 = false; }
                                        }
                                    } else {
                                        ray0Var65 = true;
                                    }
                                    if (!ray0Var65) {
                                        ray0Var397 = false;
                                        break;
                                    }
                                    ray0Var396 -= ray0Var392;
                                    if (ray0Var396 < 0) {
                                        ray0Var54 += ray0Var55;
                                        ray0Var396 += ray0Var389;
                                    }
                                }
                            } else {
                                for (ray0Var514 in ray0Var163...(ray0Var35 + 1)) {
                                    var ray0Var516: LevelMap = (ray0RtOwner0._level == null ? null : ray0RtOwner0._level.map);
                                    var ray0Var607: Bool;
                                    if (!(ray0Var514 >= 0 && ray0Var514 < ray0Var516.wid && ray0Var54 >= 0 && ray0Var54 < ray0Var516.hei) || (ray0Var514 >= 0 && ray0Var514 < ray0Var516.wid && ray0Var54 >= 0 && ray0Var54 < ray0Var516.hei ? ray0Var516.collisions[ray0Var514 + ray0Var54 * ray0Var516.wid] & 1 != 0 : true) && ray0Var516.collisions[ray0Var514 + ray0Var54 * ray0Var516.wid] & 4 == 0) {
                                        if (ray0RtFlag0) {
                                            var ray0Var552: LevelMap = (ray0RtOwner0._level == null ? null : ray0RtOwner0._level.map);
                                            if (ray0Var514 >= 0 && ray0Var514 < ray0Var552.wid && ray0Var54 >= 0 && ray0Var54 < ray0Var552.hei) {
                                                if (ray0Var552.collisions[ray0Var514 + ray0Var54 * ray0Var552.wid] & 8 != 0) {
                                                    if (ray0Var552.hasColl(ray0Var514, ray0Var54 + 1)) {
                                                        var ray0RtIndex = ray0Var54 - 1;
                                                        ray0Var607 = ray0Var514 >= 0 && ray0Var514 < ray0Var552.wid && ray0RtIndex >= 0 && ray0RtIndex < ray0Var552.hei && ray0Var552.collisions[ray0Var514 + (ray0RtIndex) * ray0Var552.wid] & 512 != 0;
                                                    } else {
                                                        ray0Var607 = true;
                                                    }
                                                } else {
                                                    ray0Var607 = false;
                                                }
                                            } else {
                                                ray0Var607 = false;
                                            }
                                        } else {
                                            ray0Var607 = false;
                                        }
                                    } else {
                                        ray0Var607 = true;
                                    }
                                    var ray0Var617: Bool;
                                    if (!ray0Var607) {
                                        var ray0Var609: LevelMap = (ray0RtOwner0._level == null ? null : ray0RtOwner0._level.map);
                                        var ray0Var611: Int = cast(ray0RtLimit0, Int);
                                        var ray0Var614: Int = ray0Var514 + ray0Var54 * ray0Var609.wid;
                                        if (ray0Var614 >= ray0Var609.fastSpots.length) {
                                            ray0Var617 = false;
                                        } else {
                                            var ray0Var620: SpotFlags = ray0Var609.fastSpots[ray0Var614];
                                            if (ray0Var620 != null && (ray0Var611 > 31 ? ray0Var620.high : ray0Var620.low) & 1 << ray0Var611 != 0) { ray0Var617 = true; } else { ray0Var617 = false; }
                                        }
                                    } else {
                                        ray0Var617 = true;
                                    }
                                    if (!ray0Var617) {
                                        ray0Var397 = false;
                                        break;
                                    }
                                    ray0Var396 -= ray0Var392;
                                    if (ray0Var396 < 0) {
                                        ray0Var54 += ray0Var55;
                                        ray0Var396 += ray0Var389;
                                    }
                                }
                            }
                            ray0Var397_2 = ray0Var397;
                        }
                    } else {
                        var ray0Var634: Int = ray0Var132;
                        var ray0Var635: Int = ray0Var140;
                        var ray0Var636: Int = ray0Var149;
                        var ray0Var637: Int = ray0Var162;
                        var ray0Var66: ((Int, Int) -> Bool) = (ray0RtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(ray0Var66(ray0Var132, ray0Var140) && ray0Var66(ray0Var149, ray0Var162))) {
                            ray0Var397_2 = false;
                        } else {
                            var ray0Var641: Int = ray0Var162 - ray0Var140;
                            var ray0Var642: Int = ray0Var149 - ray0Var132;
                            var ray0Var644: Int = (ray0Var641 < 0 ? -ray0Var641 : ray0Var641);
                            var ray0Var646: Int = (ray0Var642 < 0 ? -ray0Var642 : ray0Var642);
                            var ray0Var647: Bool = ray0Var644 > ray0Var646;
                            if (ray0Var647) {
                                ray0Var634 = ray0Var140;
                                ray0Var635 = ray0Var132;
                                ray0Var636 = ray0Var162;
                                ray0Var637 = ray0Var149;
                            }
                            if (ray0Var636 < ray0Var634) {
                                var ray0Var648: Int = ray0Var634;
                                ray0Var634 = ray0Var636;
                                ray0Var636 = ray0Var648;
                                var ray0Var649: Int = ray0Var635;
                                ray0Var635 = ray0Var637;
                                ray0Var637 = ray0Var649;
                            }
                            var ray0Var650: Int = ray0Var636 - ray0Var634;
                            var ray0Var651: Int = ray0Var637 - ray0Var635;
                            var ray0Var655T: Int = (ray0Var651 < 0 ? -ray0Var651 : ray0Var651);
                            var ray0Var655: Int = Math.floor(ray0Var655T);
                            var ray0Var659: Int = Math.floor(ray0Var650 / 2.0);
                            var ray0Var660: Int = ray0Var635;
                            var ray0Var661: Int = (ray0Var635 < ray0Var637 ? 1 : -1);
                            var ray0Var662: Bool = true;
                            if (ray0Var647) {
                                for (ray0Var666 in ray0Var634...(ray0Var636 + 1)) {
                                    if (!ray0Var66(ray0Var660, ray0Var666)) {
                                        ray0Var662 = false;
                                        break;
                                    }
                                    ray0Var659 -= ray0Var655;
                                    if (ray0Var659 < 0) {
                                        ray0Var660 += ray0Var661;
                                        ray0Var659 += ray0Var650;
                                    }
                                }
                            } else {
                                for (ray0Var676 in ray0Var634...(ray0Var636 + 1)) {
                                    if (!ray0Var66(ray0Var676, ray0Var660)) {
                                        ray0Var662 = false;
                                        break;
                                    }
                                    ray0Var659 -= ray0Var655;
                                    if (ray0Var659 < 0) {
                                        ray0Var660 += ray0Var661;
                                        ray0Var659 += ray0Var650;
                                    }
                                }
                            }
                            ray0Var397_2 = ray0Var662;
                        }
                    }
                }
                flag = !ray0Var397_2;
            } else {
                flag = true;
            }
            if (flag) {
                continue;
            }
            var entityDistance: Float;
            if (entity == null) {
                entityDistance = 99999.0;
            } else {
                var value: Float;
                if (entity == null) {
                    value = 99999.0;
                } else {
                    var cx4: Int;
                    cx4 = this.cx;
                    var cx5: Float;
                    cx5 = this.cx;
                    var xr3: Float;
                    xr3 = this.xr;
                    var value2: Float;
                    value2 = cx5 + this.xr;
                    var entityCx5: Int;
                    entityCx5 = entity.cx;
                    var entityCx6: Float;
                    entityCx6 = entity.cx;
                    var entityXr2: Float;
                    entityXr2 = entity.xr;
                    var value3: Float;
                    value3 = value2 - (entityCx6 + entity.xr);
                    var cy4: Int;
                    cy4 = this.cy;
                    var cy5: Float;
                    cy5 = this.cy;
                    var yr3: Float;
                    yr3 = this.yr;
                    var value4: Float;
                    value4 = cy5 + this.yr;
                    var hei2: Float;
                    hei2 = this.hei;
                    var value5: Float;
                    value5 = value4 - 0.020833333333333332 * this.hei;
                    var entityCy5: Int;
                    entityCy5 = entity.cy;
                    var entityCy6: Float;
                    entityCy6 = entity.cy;
                    var entityYr2: Float;
                    entityYr2 = entity.yr;
                    var value6: Float;
                    value6 = entityCy6 + entity.yr;
                    var entityHei: Float;
                    entityHei = entity.hei;
                    var value7: Float;
                    value7 = value6 - 0.020833333333333332 * entity.hei;
                    value = value3 * value3 + (value5 - value7) * (value5 - value7);
                }
                entityDistance = Math.sqrt(value);
            }
            if (entityDistance < minDistance) {
                target = entity;
                minDistance = entityDistance;
            } else {
                if (entityDistance == minDistance && super.isFacing(entity)) {
                    var isFacing: Bool;
                    isFacing = super.isFacing(target);
                    if (isFacing) {
                        var bdy: Float;
                        bdy = this.bdy;
                        var value8: Float;
                        value8 = this.dy + this.bdy;
                        var bdx: Float;
                        bdx = this.bdx;
                        var ang: Float;
                        ang = Math.atan2(value8, this.dx + this.bdx);
                        var value9: Float;
                        if (entity == null) {
                            value9 = 0.0;
                        } else {
                            var entityCy7: Int;
                            entityCy7 = entity.cy;
                            var entityCy8: Float;
                            entityCy8 = entity.cy;
                            var entityYr3: Float;
                            entityYr3 = entity.yr;
                            var value10: Float;
                            value10 = (entityCy8 + entity.yr) * 24.0;
                            var entityHei3: Float;
                            entityHei3 = entity.hei;
                            var value11: Float;
                            value11 = value10 - entity.hei * 0.5;
                            var cy6: Int;
                            cy6 = this.cy;
                            var cy7: Float;
                            cy7 = this.cy;
                            var yr4: Float;
                            yr4 = this.yr;
                            var value12: Float;
                            value12 = cy7 + this.yr;
                            var hei4: Float;
                            hei4 = this.hei;
                            var value13: Float;
                            value13 = value11 - (value12 * 24.0 - this.hei * 0.5);
                            var entityCx7: Int;
                            entityCx7 = entity.cx;
                            var entityCx8: Float;
                            entityCx8 = entity.cx;
                            var entityXr3: Float;
                            entityXr3 = entity.xr;
                            var value14: Float;
                            value14 = entityCx8 + entity.xr;
                            var cx6: Int;
                            cx6 = this.cx;
                            var cx7: Float;
                            cx7 = this.cx;
                            var xr4: Float;
                            xr4 = this.xr;
                            value9 = Math.atan2(value13, value14 * 24.0 - (cx7 + this.xr) * 24.0);
                        }
                        var angToEntity: Float;
                        angToEntity = value9 - ang;
                        if (Math.PI < angToEntity) {
                            angToEntity -= 2.0 * Math.PI;
                        } else {
                            if (-Math.PI >= angToEntity) {
                                angToEntity += 2.0 * Math.PI;
                            }
                        }
                        var value15: Float;
                        if (target == null) {
                            value15 = 0.0;
                        } else {
                            var targetCy: Int;
                            targetCy = target.cy;
                            var targetCy2: Float;
                            targetCy2 = target.cy;
                            var targetYr: Float;
                            targetYr = target.yr;
                            var value16: Float;
                            value16 = (targetCy2 + target.yr) * 24.0;
                            var targetHei: Float;
                            targetHei = target.hei;
                            var value17: Float;
                            value17 = value16 - target.hei * 0.5;
                            var cy8: Int;
                            cy8 = this.cy;
                            var cy9: Float;
                            cy9 = this.cy;
                            var yr5: Float;
                            yr5 = this.yr;
                            var value18: Float;
                            value18 = cy9 + this.yr;
                            var hei5: Float;
                            hei5 = this.hei;
                            var value19: Float;
                            value19 = value17 - (value18 * 24.0 - this.hei * 0.5);
                            var targetCx: Int;
                            targetCx = target.cx;
                            var targetCx2: Float;
                            targetCx2 = target.cx;
                            var targetXr: Float;
                            targetXr = target.xr;
                            var value20: Float;
                            value20 = targetCx2 + target.xr;
                            var cx8: Int;
                            cx8 = this.cx;
                            var cx9: Float;
                            cx9 = this.cx;
                            var xr5: Float;
                            xr5 = this.xr;
                            value15 = Math.atan2(value19, value20 * 24.0 - (cx9 + this.xr) * 24.0);
                        }
                        var angToTarget: Float;
                        angToTarget = value15 - ang;
                        if (Math.PI < angToTarget) {
                            angToTarget -= 2.0 * Math.PI;
                        } else {
                            if (-Math.PI >= angToTarget) {
                                angToTarget += 2.0 * Math.PI;
                            }
                        }
                        if (Math.abs(angToEntity) < Math.abs(angToTarget)) {
                            target = entity;
                        }
                    } else {
                        target = entity;
                    }
                }
            }
        }
        return target;
    }

    public function disableTracking(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("disabledTracking", 99999.0 * this.cd.baseFps, false);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.MagicBowArrow.__eclids;
    }

    public override dynamic function onReachMaxDist(): Void {
        this.hasGravity = true;
        this.endGravity = 0.065 * 0.85;
    }
}
