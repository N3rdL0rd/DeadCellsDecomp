// This file has been completely decompiled.
package en.bu;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
class MagicBowArrow extends en.Bullet {
    public static function mod(a: Float, n: Float): Float {
        return a - Math.floor(a / n) * n;
    }
    public static var __eclids: Array<Int> = [11010, 1428, 38538];

    public var target: Entity;
    public var speed: Float;
    public var currAng: Float;
    public var homingRange: Float;
    public var startHomingDist: Float;
    public var homingAngleThreshold: Float;
    public var distanceCheckPassed: Bool;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, range: Float, dist: Float, homingAng: Float, spd: Null<Float> = 1.0) {
        this.distanceCheckPassed = false;
        super(from, atk, ang, spd, null);
        this.speed = cast(spd, Float);
        this.currAng = ang;
        this.homingRange = range;
        this.startHomingDist = dist;
        this.homingAngleThreshold = homingAng;
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.MagicBowArrow);

    public override function initOrigin(x: Float, y: Float): Void {
        super.initOrigin(x, y);
        this.target = null;
        this.distanceCheckPassed = false;
        var var17: Int = (this.parent.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var17) {
            this.onDirChange(var17);
        }
        this.dir = var17;
        if (this.dx != 0.0 || this.dy != 0.0) {
            this.currAng = Math.atan2(this.dy, this.dx);
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(1419771904);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.spr.groupName == "magicArrow" || this.cd.fastCheck.exists(1419771904)) {
            return;
        }
        if (!this.distanceCheckPassed) {
            if (super.getElapsedDistCase() >= this.startHomingDist) {
                this.distanceCheckPassed = true;
            }
        } else {
            if (this.target != null && this.target.life > 0) {
                var target2: Entity;
                target2 = this.target;
                var targetAng: Float = (target2 == null ? 0.0 : Math.atan2((target2.cy + target2.yr) * 24.0 - target2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (target2.cx + target2.xr) * 24.0 - (this.cx + this.xr) * 24.0));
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
                var parent2: Entity;
                parent2 = this.parent;
                var var16: tool.Team.TeamIterator;
                if (parent2._team == null) {
                    var16 = null;
                } else {
                    var var33: tool.Team;
                    var33 = parent2._team;
                    var16 = var33.opponentsIterator.reset(var33);
                }
                var var17: Array<Entity>;
                var17 = ([] : Array<Entity>);
                for (var15 in var16.toArray()) {
                    if (!Std.is(var15, en.Mob) && !Std.is(var15, en.Hero)) {
                        continue;
                    }
                    var17.push(var15);
                }
                this.target = this.chooseTarget(var17);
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
            var var662: Bool;
            if (entity.life > 0 && entity.canBeDetected()) {
                var var100: Bool;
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
                    var100 = super.sightCheckCase(entity.cx - 1, entity.cy, (null : Null<Int>)) || super.sightCheckCase(entity.cx + 1, entity.cy, (null : Null<Int>));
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
                            var100 = false;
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
                            var100 = ray0Var397;
                        }
                    } else {
                        var ray0Var634: Int = ray0Var132;
                        var ray0Var635: Int = ray0Var140;
                        var ray0Var636: Int = ray0Var149;
                        var ray0Var637: Int = ray0Var162;
                        var ray0Var66: ((Int, Int) -> Bool) = (ray0RtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(ray0Var66(ray0Var132, ray0Var140) && ray0Var66(ray0Var149, ray0Var162))) {
                            var100 = false;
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
                            var100 = ray0Var662;
                        }
                    }
                }
                var662 = !var100;
            } else {
                var662 = true;
            }
            if (var662) {
                continue;
            }
            var entityDistance: Float;
            if (entity == null) {
                entityDistance = 99999.0;
            } else {
                var var666: Float;
                if (entity == null) {
                    var666 = 99999.0;
                } else {
                    var cx4: Int;
                    cx4 = this.cx;
                    var cx5: Float;
                    cx5 = this.cx;
                    var xr3: Float;
                    xr3 = this.xr;
                    var var671: Float;
                    var671 = cx5 + this.xr;
                    var entityCx5: Int;
                    entityCx5 = entity.cx;
                    var entityCx6: Float;
                    entityCx6 = entity.cx;
                    var entityXr2: Float;
                    entityXr2 = entity.xr;
                    var var676: Float;
                    var676 = var671 - (entityCx6 + entity.xr);
                    var cy4: Int;
                    cy4 = this.cy;
                    var cy5: Float;
                    cy5 = this.cy;
                    var yr3: Float;
                    yr3 = this.yr;
                    var var680: Float;
                    var680 = cy5 + this.yr;
                    var hei2: Float;
                    hei2 = this.hei;
                    var var682: Float;
                    var682 = var680 - 0.020833333333333332 * this.hei;
                    var entityCy5: Int;
                    entityCy5 = entity.cy;
                    var entityCy6: Float;
                    entityCy6 = entity.cy;
                    var entityYr2: Float;
                    entityYr2 = entity.yr;
                    var var686: Float;
                    var686 = entityCy6 + entity.yr;
                    var entityHei: Float;
                    entityHei = entity.hei;
                    var var688: Float;
                    var688 = var686 - 0.020833333333333332 * entity.hei;
                    var666 = var676 * var676 + (var682 - var688) * (var682 - var688);
                }
                entityDistance = Math.sqrt(var666);
            }
            if (entityDistance < minDistance) {
                target = entity;
                minDistance = entityDistance;
            } else {
                if (entityDistance == minDistance && super.isFacing(entity)) {
                    var isFacing2: Bool;
                    isFacing2 = super.isFacing(target);
                    if (isFacing2) {
                        var bdy2: Float;
                        bdy2 = this.bdy;
                        var var698: Float;
                        var698 = this.dy + this.bdy;
                        var bdx2: Float;
                        bdx2 = this.bdx;
                        var ang: Float;
                        ang = Math.atan2(var698, this.dx + this.bdx);
                        var var702: Float;
                        if (entity == null) {
                            var702 = 0.0;
                        } else {
                            var entityCy7: Int;
                            entityCy7 = entity.cy;
                            var entityCy8: Float;
                            entityCy8 = entity.cy;
                            var entityYr3: Float;
                            entityYr3 = entity.yr;
                            var var708: Float;
                            var708 = (entityCy8 + entity.yr) * 24.0;
                            var entityHei3: Float;
                            entityHei3 = entity.hei;
                            var var712: Float;
                            var712 = var708 - entity.hei * 0.5;
                            var cy6: Int;
                            cy6 = this.cy;
                            var cy7: Float;
                            cy7 = this.cy;
                            var yr4: Float;
                            yr4 = this.yr;
                            var var716: Float;
                            var716 = cy7 + this.yr;
                            var hei4: Float;
                            hei4 = this.hei;
                            var var723: Float;
                            var723 = var712 - (var716 * 24.0 - this.hei * 0.5);
                            var entityCx7: Int;
                            entityCx7 = entity.cx;
                            var entityCx8: Float;
                            entityCx8 = entity.cx;
                            var entityXr3: Float;
                            entityXr3 = entity.xr;
                            var var727: Float;
                            var727 = entityCx8 + entity.xr;
                            var cx6: Int;
                            cx6 = this.cx;
                            var cx7: Float;
                            cx7 = this.cx;
                            var xr4: Float;
                            xr4 = this.xr;
                            var702 = Math.atan2(var723, var727 * 24.0 - (cx7 + this.xr) * 24.0);
                        }
                        var angToEntity: Float;
                        angToEntity = var702 - ang;
                        if (Math.PI < angToEntity) {
                            angToEntity -= 2.0 * Math.PI;
                        } else {
                            if (-Math.PI >= angToEntity) {
                                angToEntity += 2.0 * Math.PI;
                            }
                        }
                        var var751: Float;
                        if (target == null) {
                            var751 = 0.0;
                        } else {
                            var targetCy: Int;
                            targetCy = target.cy;
                            var targetCy2: Float;
                            targetCy2 = target.cy;
                            var targetYr: Float;
                            targetYr = target.yr;
                            var var757: Float;
                            var757 = (targetCy2 + target.yr) * 24.0;
                            var targetHei: Float;
                            targetHei = target.hei;
                            var var761: Float;
                            var761 = var757 - target.hei * 0.5;
                            var cy8: Int;
                            cy8 = this.cy;
                            var cy9: Float;
                            cy9 = this.cy;
                            var yr5: Float;
                            yr5 = this.yr;
                            var var765: Float;
                            var765 = cy9 + this.yr;
                            var hei5: Float;
                            hei5 = this.hei;
                            var var772: Float;
                            var772 = var761 - (var765 * 24.0 - this.hei * 0.5);
                            var targetCx: Int;
                            targetCx = target.cx;
                            var targetCx2: Float;
                            targetCx2 = target.cx;
                            var targetXr: Float;
                            targetXr = target.xr;
                            var var776: Float;
                            var776 = targetCx2 + target.xr;
                            var cx8: Int;
                            cx8 = this.cx;
                            var cx9: Float;
                            cx9 = this.cx;
                            var xr5: Float;
                            xr5 = this.xr;
                            var751 = Math.atan2(var772, var776 * 24.0 - (cx9 + this.xr) * 24.0);
                        }
                        var angToTarget: Float;
                        angToTarget = var751 - ang;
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
        cd2._setF(1419771904, 99999.0 * this.cd.baseFps, false);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.MagicBowArrow.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.MagicBowArrow.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.target);
        var speed2: Float = this.speed;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), speed2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, speed2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var currAng2: Float = this.currAng;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), currAng2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, currAng2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var homingRange2: Float = this.homingRange;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), homingRange2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, homingRange2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
        var startHomingDist2: Float = this.startHomingDist;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), startHomingDist2);
        } else {
            var bytesAlignBuffer4: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer4.setF32(0, startHomingDist2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
        var homingAngleThreshold2: Float = this.homingAngleThreshold;
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
            (@:privateAccess out6.__expand(0));
        }
        if ((@:privateAccess out6.pos) & 3 == 0) {
            (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), homingAngleThreshold2);
        } else {
            var bytesAlignBuffer5: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer5.setF32(0, homingAngleThreshold2);
            ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out6.pos += 4;
        var var141: Int = (this.distanceCheckPassed ? 1 : 0);
        var out7: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
            (@:privateAccess out7.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out7.b);
        var pos2: Int = (@:privateAccess out7.pos);
        @:privateAccess out7.pos = pos2 + 1;
        b2[pos2] = var141;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("target");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("Entity"));
        schema.fieldsNames.push("speed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("currAng");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("homingRange");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("startHomingDist");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("homingAngleThreshold");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("distanceCheckPassed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.bu.MagicBowArrow.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.distanceCheckPassed = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.target = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.speed = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.currAng = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.homingRange = float3;
        var float4: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.startHomingDist = float4;
        var float5: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.homingAngleThreshold = float5;
        this.distanceCheckPassed = __ctx.input.get(__ctx.inPos++) != 0;
    }

    public override dynamic function onReachMaxDist(): Void {
        this.hasGravity = true;
        this.endGravity = 0.065 * 0.85;
    }
}
