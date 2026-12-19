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
                var targetAng: Float;
                if (target2 == null) {
                    targetAng = 0.0;
                } else {
                    targetAng = Math.atan2((target2.cy + target2.yr) * 24.0 - target2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (target2.cx + target2.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                }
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
                var var19: Bool;
                if (!Std.is(entity, en.inter.Door) && !Std.is(entity, en.active.EtheralDoorSocle)) {
                    var19 = false;
                } else {
                    var var17: LevelMap;
                    if (this._level == null) {
                        var17 = null;
                    } else {
                        var17 = this._level.map;
                    }
                    var entityCx: Int;
                    entityCx = entity.cx;
                    var entityCy: Int;
                    entityCy = entity.cy;
                    if (entityCx >= 0 && entityCx < var17.wid && entityCy >= 0 && entityCy < var17.hei) {
                        var wid2: Int;
                        wid2 = var17.wid;
                        var19 = var17.collisions[entityCx + entityCy * var17.wid] & 1 != 0;
                    } else {
                        var19 = true;
                    }
                }
                var var100: Bool;
                if (var19) {
                    var entityCx2: Int;
                    entityCx2 = entity.cx;
                    var var90: Int;
                    var90 = entity.cx - 1;
                    var entityCy2: Int;
                    entityCy2 = entity.cy;
                    var100 = super.sightCheckCase(var90, entity.cy, false, null) || super.sightCheckCase(entity.cx + 1, entity.cy, false, null);
                } else {
                    var cx3: Int;
                    cx3 = this.cx;
                    var cx2: Float;
                    cx2 = this.cx;
                    var xr2: Float;
                    xr2 = this.xr;
                    var var107: Int;
                    var107 = Std.int((cx2 + this.xr) * 24.0 / 24.0);
                    var cy2: Int;
                    cy2 = this.cy;
                    var cy3: Float;
                    cy3 = this.cy;
                    var yr2: Float;
                    yr2 = this.yr;
                    var var112: Float;
                    var112 = (cy3 + this.yr) * 24.0;
                    var hei3: Float;
                    hei3 = this.hei;
                    var var118: Int;
                    var118 = Std.int((var112 - this.hei * 0.5) / 24.0);
                    var entityCx3: Int;
                    entityCx3 = entity.cx;
                    var entityCx4: Float;
                    entityCx4 = entity.cx;
                    var entityXr: Float;
                    entityXr = entity.xr;
                    var var127: Int;
                    var127 = Std.int((entityCx4 + entity.xr) * 24.0 / 24.0);
                    var entityCy3: Int;
                    entityCy3 = entity.cy;
                    var entityCy4: Float;
                    entityCy4 = entity.cy;
                    var entityYr: Float;
                    entityYr = entity.yr;
                    var var132: Float;
                    var132 = (entityCy4 + entity.yr) * 24.0;
                    var entityHei2: Float;
                    entityHei2 = entity.hei;
                    var var138: Int;
                    var138 = Std.int((var132 - entity.hei * 0.5) / 24.0);
                    if (null != null) {
                        var var139: Int;
                        var139 = var107;
                        var var35: Int;
                        var35 = var118;
                        var var36: Int;
                        var36 = var127;
                        var var37: Int;
                        var37 = var138;
                        var var141: LevelMap;
                        if (this._level == null) {
                            var141 = null;
                        } else {
                            var141 = this._level.map;
                        }
                        var var22: LevelMap;
                        var var43: Bool;
                        if (var107 >= 0 && var107 < var141.wid && var118 >= 0 && var118 < var141.hei) {
                            var var160: Bool;
                            if (var107 >= 0 && var107 < var141.wid && var118 >= 0 && var118 < var141.hei) {
                                var wid3: Int;
                                wid3 = var141.wid;
                                var160 = var141.collisions[var107 + var118 * var141.wid] & 1 != 0;
                            } else {
                                var160 = true;
                            }
                            if (var160) {
                                var wid5: Int;
                                wid5 = var141.wid;
                                if (var141.collisions[var107 + var118 * var141.wid] & 4 == 0) {
                                    if (false) {
                                        if (this._level == null) {
                                            var22 = null;
                                        } else {
                                            var22 = this._level.map;
                                        }
                                        if (var107 >= 0 && var107 < var22.wid && var118 >= 0 && var118 < var22.hei) {
                                            if (var22.collisions[var107 + var118 * var22.wid] & 8 != 0) {
                                                if (var107 < 0 || var107 >= var22.wid || var118 + 1 < 0 || var118 + 1 >= var22.hei || var22.collisions[var107 + (var118 + 1) * var22.wid] & 1 != 0) {
                                                    var43 = var107 >= 0 && var107 < var22.wid && var118 - 1 >= 0 && var118 - 1 < var22.hei && var22.collisions[var107 + (var118 - 1) * var22.wid] & 512 != 0;
                                                } else {
                                                    var43 = true;
                                                }
                                            } else {
                                                var43 = false;
                                            }
                                        } else {
                                            var43 = false;
                                        }
                                    } else {
                                        var43 = false;
                                    }
                                } else {
                                    var43 = true;
                                }
                            } else {
                                var43 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var22 = null;
                                } else {
                                    var22 = this._level.map;
                                }
                                if (var107 >= 0 && var107 < var22.wid && var118 >= 0 && var118 < var22.hei) {
                                    if (var22.collisions[var107 + var118 * var22.wid] & 8 != 0) {
                                        if (var107 < 0 || var107 >= var22.wid || var118 + 1 < 0 || var118 + 1 >= var22.hei || var22.collisions[var107 + (var118 + 1) * var22.wid] & 1 != 0) {
                                            var43 = var107 >= 0 && var107 < var22.wid && var118 - 1 >= 0 && var118 - 1 < var22.hei && var22.collisions[var107 + (var118 - 1) * var22.wid] & 512 != 0;
                                        } else {
                                            var43 = true;
                                        }
                                    } else {
                                        var43 = false;
                                    }
                                } else {
                                    var43 = false;
                                }
                            } else {
                                var43 = false;
                            }
                        }
                        var var45: Bool;
                        if (!var43) {
                            var var227: LevelMap;
                            if (this._level == null) {
                                var227 = null;
                            } else {
                                var227 = this._level.map;
                            }
                            var var229: Int;
                            var229 = cast(null, Int);
                            var wid6: Int;
                            wid6 = var227.wid;
                            var var232: Int;
                            var232 = var107 + var118 * var227.wid;
                            if (var232 >= var227.fastSpots.length) {
                                var45 = false;
                            } else {
                                var fastSpots2: Array<SpotFlags>;
                                fastSpots2 = cast var227.fastSpots;
                                var var46: SpotFlags;
                                var46 = var227.fastSpots[var232];
                                if (var46 != null) {
                                    var var239: Int;
                                    if (var229 > 31) {
                                        var239 = var46.high;
                                    } else {
                                        var239 = var46.low;
                                    }
                                    var45 = var239 & 1 << var229 != 0;
                                } else {
                                    var45 = false;
                                }
                            }
                        } else {
                            var45 = true;
                        }
                        var var355: Bool;
                        if (var45) {
                            var var245: LevelMap;
                            if (this._level == null) {
                                var245 = null;
                            } else {
                                var245 = this._level.map;
                            }
                            var var41: LevelMap;
                            var var47: Bool;
                            if (var127 >= 0 && var127 < var245.wid && var138 >= 0 && var138 < var245.hei) {
                                var var267: Bool;
                                if (var127 >= 0 && var127 < var245.wid && var138 >= 0 && var138 < var245.hei) {
                                    var wid7: Int;
                                    wid7 = var245.wid;
                                    var267 = var245.collisions[var127 + var138 * var245.wid] & 1 != 0;
                                } else {
                                    var267 = true;
                                }
                                if (var267) {
                                    var wid8: Int;
                                    wid8 = var245.wid;
                                    if (var245.collisions[var127 + var138 * var245.wid] & 4 == 0) {
                                        if (false) {
                                            if (this._level == null) {
                                                var41 = null;
                                            } else {
                                                var41 = this._level.map;
                                            }
                                            if (var127 >= 0 && var127 < var41.wid && var138 >= 0 && var138 < var41.hei) {
                                                if (var41.collisions[var127 + var138 * var41.wid] & 8 != 0) {
                                                    if (var127 < 0 || var127 >= var41.wid || var138 + 1 < 0 || var138 + 1 >= var41.hei || var41.collisions[var127 + (var138 + 1) * var41.wid] & 1 != 0) {
                                                        var47 = var127 >= 0 && var127 < var41.wid && var138 - 1 >= 0 && var138 - 1 < var41.hei && var41.collisions[var127 + (var138 - 1) * var41.wid] & 512 != 0;
                                                    } else {
                                                        var47 = true;
                                                    }
                                                } else {
                                                    var47 = false;
                                                }
                                            } else {
                                                var47 = false;
                                            }
                                        } else {
                                            var47 = false;
                                        }
                                    } else {
                                        var47 = true;
                                    }
                                } else {
                                    var47 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var41 = null;
                                    } else {
                                        var41 = this._level.map;
                                    }
                                    if (var127 >= 0 && var127 < var41.wid && var138 >= 0 && var138 < var41.hei) {
                                        if (var41.collisions[var127 + var138 * var41.wid] & 8 != 0) {
                                            if (var127 < 0 || var127 >= var41.wid || var138 + 1 < 0 || var138 + 1 >= var41.hei || var41.collisions[var127 + (var138 + 1) * var41.wid] & 1 != 0) {
                                                var47 = var127 >= 0 && var127 < var41.wid && var138 - 1 >= 0 && var138 - 1 < var41.hei && var41.collisions[var127 + (var138 - 1) * var41.wid] & 512 != 0;
                                            } else {
                                                var47 = true;
                                            }
                                        } else {
                                            var47 = false;
                                        }
                                    } else {
                                        var47 = false;
                                    }
                                } else {
                                    var47 = false;
                                }
                            }
                            var var48: Bool;
                            if (!var47) {
                                var var336: LevelMap;
                                if (this._level == null) {
                                    var336 = null;
                                } else {
                                    var336 = this._level.map;
                                }
                                var var338: Int;
                                var338 = cast(null, Int);
                                var wid9: Int;
                                wid9 = var336.wid;
                                var var341: Int;
                                var341 = var127 + var138 * var336.wid;
                                if (var341 >= var336.fastSpots.length) {
                                    var48 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags>;
                                    fastSpots3 = cast var336.fastSpots;
                                    var var346: SpotFlags;
                                    var346 = var336.fastSpots[var341];
                                    if (var346 != null) {
                                        var var350: Int;
                                        if (var338 > 31) {
                                            var350 = var346.high;
                                        } else {
                                            var350 = var346.low;
                                        }
                                        var48 = var350 & 1 << var338 != 0;
                                    } else {
                                        var48 = false;
                                    }
                                }
                            } else {
                                var48 = true;
                            }
                            var355 = !var48;
                        } else {
                            var355 = true;
                        }
                        if (var355) {
                            var100 = false;
                        } else {
                            var var358: Int;
                            var358 = var138 - var118;
                            var var359: Int;
                            var359 = var127 - var107;
                            var var361: Int;
                            var361 = (var358 < 0 ? -var358 : var358);
                            var var363: Int;
                            var363 = (var359 < 0 ? -var359 : var359);
                            var var364: Bool;
                            var364 = var361 > var363;
                            if (var361 > var363) {
                                var139 = var118;
                                var35 = var107;
                                var36 = var138;
                                var37 = var127;
                            }
                            if (var36 < var139) {
                                var var365: Int;
                                var365 = var139;
                                var139 = var36;
                                var36 = var365;
                                var var366: Int;
                                var366 = var35;
                                var35 = var37;
                                var37 = var366;
                            }
                            var var367: Int;
                            var367 = var36 - var139;
                            var var368: Int;
                            var368 = var37 - var35;
                            var var370: Int;
                            var370 = Math.floor((var37 - var35 < 0 ? -var368 : var368));
                            var var374: Int;
                            var374 = Math.floor(var367 / 2.0);
                            var var52: Int;
                            var52 = var35;
                            var var53: Int;
                            var53 = (var35 < var37 ? 1 : -1);
                            var var375: Bool;
                            var375 = true;
                            if (var364) {
                                var var55: Int;
                                var55 = var36 + 1;
                                for (var376 in var139...var55) {
                                    var var378: LevelMap;
                                    if (this._level == null) {
                                        var378 = null;
                                    } else {
                                        var378 = this._level.map;
                                    }
                                    var var411: LevelMap;
                                    var var61: Bool;
                                    if (var52 >= 0 && var52 < var378.wid && var376 >= 0 && var376 < var378.hei) {
                                        var var397: Bool;
                                        if (var52 >= 0 && var52 < var378.wid && var376 >= 0 && var376 < var378.hei) {
                                            var wid4: Int;
                                            wid4 = var378.wid;
                                            var397 = var378.collisions[var52 + var376 * var378.wid] & 1 != 0;
                                        } else {
                                            var397 = true;
                                        }
                                        if (var397) {
                                            var wid10: Int;
                                            wid10 = var378.wid;
                                            if (var378.collisions[var52 + var376 * var378.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var411 = null;
                                                    } else {
                                                        var411 = this._level.map;
                                                    }
                                                    if (var52 >= 0 && var52 < var411.wid && var376 >= 0 && var376 < var411.hei) {
                                                        if (var411.collisions[var52 + var376 * var411.wid] & 8 != 0) {
                                                            if (var52 < 0 || var52 >= var411.wid || var376 + 1 < 0 || var376 + 1 >= var411.hei || var411.collisions[var52 + (var376 + 1) * var411.wid] & 1 != 0) {
                                                                var61 = var52 >= 0 && var52 < var411.wid && var376 - 1 >= 0 && var376 - 1 < var411.hei && var411.collisions[var52 + (var376 - 1) * var411.wid] & 512 != 0;
                                                            } else {
                                                                var61 = true;
                                                            }
                                                        } else {
                                                            var61 = false;
                                                        }
                                                    } else {
                                                        var61 = false;
                                                    }
                                                } else {
                                                    var61 = false;
                                                }
                                            } else {
                                                var61 = true;
                                            }
                                        } else {
                                            var61 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var411 = null;
                                            } else {
                                                var411 = this._level.map;
                                            }
                                            if (var52 >= 0 && var52 < var411.wid && var376 >= 0 && var376 < var411.hei) {
                                                if (var411.collisions[var52 + var376 * var411.wid] & 8 != 0) {
                                                    if (var52 < 0 || var52 >= var411.wid || var376 + 1 < 0 || var376 + 1 >= var411.hei || var411.collisions[var52 + (var376 + 1) * var411.wid] & 1 != 0) {
                                                        var61 = var52 >= 0 && var52 < var411.wid && var376 - 1 >= 0 && var376 - 1 < var411.hei && var411.collisions[var52 + (var376 - 1) * var411.wid] & 512 != 0;
                                                    } else {
                                                        var61 = true;
                                                    }
                                                } else {
                                                    var61 = false;
                                                }
                                            } else {
                                                var61 = false;
                                            }
                                        } else {
                                            var61 = false;
                                        }
                                    }
                                    var var63: Bool;
                                    if (!var61) {
                                        var var465: LevelMap;
                                        if (this._level == null) {
                                            var465 = null;
                                        } else {
                                            var465 = this._level.map;
                                        }
                                        var var467: Int;
                                        var467 = cast(null, Int);
                                        var wid11: Int;
                                        wid11 = var465.wid;
                                        var var470: Int;
                                        var470 = var52 + var376 * var465.wid;
                                        if (var470 >= var465.fastSpots.length) {
                                            var63 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags>;
                                            fastSpots4 = cast var465.fastSpots;
                                            var var475: SpotFlags;
                                            var475 = var465.fastSpots[var470];
                                            if (var475 != null) {
                                                var var479: Int;
                                                if (var467 > 31) {
                                                    var479 = var475.high;
                                                } else {
                                                    var479 = var475.low;
                                                }
                                                var63 = var479 & 1 << var467 != 0;
                                            } else {
                                                var63 = false;
                                            }
                                        }
                                    } else {
                                        var63 = true;
                                    }
                                    if (!var63) {
                                        var375 = false;
                                        break;
                                    }
                                    var var485: Int;
                                    var485 = var374 - var370;
                                    var374 = var485;
                                    if (var485 < 0) {
                                        var52 += var53;
                                        var374 += var367;
                                    }
                                }
                            } else {
                                var var491: Int;
                                var491 = var36 + 1;
                                for (var492 in var139...var491) {
                                    var var494: LevelMap;
                                    if (this._level == null) {
                                        var494 = null;
                                    } else {
                                        var494 = this._level.map;
                                    }
                                    var var530: LevelMap;
                                    var var585: Bool;
                                    if (var492 >= 0 && var492 < var494.wid && var52 >= 0 && var52 < var494.hei) {
                                        var var516: Bool;
                                        if (var492 >= 0 && var492 < var494.wid && var52 >= 0 && var52 < var494.hei) {
                                            var wid12: Int;
                                            wid12 = var494.wid;
                                            var516 = var494.collisions[var492 + var52 * var494.wid] & 1 != 0;
                                        } else {
                                            var516 = true;
                                        }
                                        if (var516) {
                                            var wid13: Int;
                                            wid13 = var494.wid;
                                            if (var494.collisions[var492 + var52 * var494.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var530 = null;
                                                    } else {
                                                        var530 = this._level.map;
                                                    }
                                                    if (var492 >= 0 && var492 < var530.wid && var52 >= 0 && var52 < var530.hei) {
                                                        if (var530.collisions[var492 + var52 * var530.wid] & 8 != 0) {
                                                            if (var492 < 0 || var492 >= var530.wid || var52 + 1 < 0 || var52 + 1 >= var530.hei || var530.collisions[var492 + (var52 + 1) * var530.wid] & 1 != 0) {
                                                                var585 = var492 >= 0 && var492 < var530.wid && var52 - 1 >= 0 && var52 - 1 < var530.hei && var530.collisions[var492 + (var52 - 1) * var530.wid] & 512 != 0;
                                                            } else {
                                                                var585 = true;
                                                            }
                                                        } else {
                                                            var585 = false;
                                                        }
                                                    } else {
                                                        var585 = false;
                                                    }
                                                } else {
                                                    var585 = false;
                                                }
                                            } else {
                                                var585 = true;
                                            }
                                        } else {
                                            var585 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var530 = null;
                                            } else {
                                                var530 = this._level.map;
                                            }
                                            if (var492 >= 0 && var492 < var530.wid && var52 >= 0 && var52 < var530.hei) {
                                                if (var530.collisions[var492 + var52 * var530.wid] & 8 != 0) {
                                                    if (var492 < 0 || var492 >= var530.wid || var52 + 1 < 0 || var52 + 1 >= var530.hei || var530.collisions[var492 + (var52 + 1) * var530.wid] & 1 != 0) {
                                                        var585 = var492 >= 0 && var492 < var530.wid && var52 - 1 >= 0 && var52 - 1 < var530.hei && var530.collisions[var492 + (var52 - 1) * var530.wid] & 512 != 0;
                                                    } else {
                                                        var585 = true;
                                                    }
                                                } else {
                                                    var585 = false;
                                                }
                                            } else {
                                                var585 = false;
                                            }
                                        } else {
                                            var585 = false;
                                        }
                                    }
                                    var var595: Bool;
                                    if (!var585) {
                                        var var587: LevelMap;
                                        if (this._level == null) {
                                            var587 = null;
                                        } else {
                                            var587 = this._level.map;
                                        }
                                        var var589: Int;
                                        var589 = cast(null, Int);
                                        var wid14: Int;
                                        wid14 = var587.wid;
                                        var var592: Int;
                                        var592 = var492 + var52 * var587.wid;
                                        if (var592 >= var587.fastSpots.length) {
                                            var595 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags>;
                                            fastSpots5 = cast var587.fastSpots;
                                            var var598: SpotFlags;
                                            var598 = var587.fastSpots[var592];
                                            if (var598 != null) {
                                                var var602: Int;
                                                if (var589 > 31) {
                                                    var602 = var598.high;
                                                } else {
                                                    var602 = var598.low;
                                                }
                                                var595 = var602 & 1 << var589 != 0;
                                            } else {
                                                var595 = false;
                                            }
                                        }
                                    } else {
                                        var595 = true;
                                    }
                                    if (!var595) {
                                        var375 = false;
                                        break;
                                    }
                                    var var608: Int;
                                    var608 = var374 - var370;
                                    var374 = var608;
                                    if (var608 < 0) {
                                        var52 += var53;
                                        var374 += var367;
                                    }
                                }
                            }
                            var100 = var375;
                        }
                    } else {
                        var var612: Int;
                        var612 = var107;
                        var var613: Int;
                        var613 = var118;
                        var var614: Int;
                        var614 = var127;
                        var var615: Int;
                        var615 = var138;
                        var var64: ((Int, Int) -> Bool);
                        if (false) {
                            var64 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var64 = this.isPositionEmpty;
                        }
                        if (var64(var107, var118) && var64(var127, var138)) {
                            var var619: Int;
                            var619 = var138 - var118;
                            var var620: Int;
                            var620 = var127 - var107;
                            var var622: Int;
                            var622 = (var619 < 0 ? -var619 : var619);
                            var var624: Int;
                            var624 = (var620 < 0 ? -var620 : var620);
                            var var625: Bool;
                            var625 = var622 > var624;
                            if (var622 > var624) {
                                var612 = var118;
                                var613 = var107;
                                var614 = var138;
                                var615 = var127;
                            }
                            if (var614 < var612) {
                                var var626: Int;
                                var626 = var612;
                                var612 = var614;
                                var614 = var626;
                                var var627: Int;
                                var627 = var613;
                                var613 = var615;
                                var615 = var627;
                            }
                            var var628: Int;
                            var628 = var614 - var612;
                            var var629: Int;
                            var629 = var615 - var613;
                            var var633: Int;
                            var633 = Math.floor((var615 - var613 < 0 ? -var629 : var629));
                            var var637: Int;
                            var637 = Math.floor(var628 / 2.0);
                            var var638: Int;
                            var638 = var613;
                            var var639: Int;
                            var639 = (var613 < var615 ? 1 : -1);
                            var var640: Bool;
                            var640 = true;
                            if (var625) {
                                var var643: Int;
                                var643 = var614 + 1;
                                for (var644 in var612...var643) {
                                    if (!var64(var638, var644)) {
                                        var640 = false;
                                        break;
                                    }
                                    var var647: Int;
                                    var647 = var637 - var633;
                                    var637 = var647;
                                    if (var647 < 0) {
                                        var638 += var639;
                                        var637 += var628;
                                    }
                                }
                            } else {
                                var var653: Int;
                                var653 = var614 + 1;
                                for (var654 in var612...var653) {
                                    if (!var64(var654, var638)) {
                                        var640 = false;
                                        break;
                                    }
                                    var var657: Int;
                                    var657 = var637 - var633;
                                    var637 = var657;
                                    if (var657 < 0) {
                                        var638 += var639;
                                        var637 += var628;
                                    }
                                }
                            }
                            var100 = var640;
                        } else {
                            var100 = false;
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
