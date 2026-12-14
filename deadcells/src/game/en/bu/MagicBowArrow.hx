// This file has been completely decompiled.
package en.bu;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
class MagicBowArrow extends en.Bullet {
    public static var __eclids: Array<Int> = [11010, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.MagicBowArrow);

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

    public static function mod(a: Float, n: Float): Float {
        return a - Math.floor(a / n) * n;
    }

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
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1419771904);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
    }

    public override function fixedUpdate(): Void {
        var target2: Entity;
        var targetAng: Float;
        var diffAng: Float;
        var parent2: Entity;
        var var16: tool.Team.TeamIterator;
        var var33: tool.Team;
        var var17: Array<Entity>;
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
                target2 = this.target;
                if (target2 == null) {
                    targetAng = 0.0;
                } else {
                    targetAng = Math.atan2((target2.cy + target2.yr) * 24.0 - target2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (target2.cx + target2.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                }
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
                parent2 = this.parent;
                if (parent2._team == null) {
                    var16 = null;
                } else {
                    var33 = parent2._team;
                    var16 = var33.opponentsIterator.reset(var33);
                }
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
        var var19: Bool;
        var var17: LevelMap;
        var entityCx: Int;
        var entityCy: Int;
        var wid2: Int;
        var entityCx2: Int;
        var var90: Int;
        var entityCy2: Int;
        var var100: Bool;
        var cx3: Int;
        var cx2: Float;
        var xr2: Float;
        var var107: Int;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var112: Float;
        var hei3: Float;
        var var118: Int;
        var entityCx3: Int;
        var entityCx4: Float;
        var entityXr: Float;
        var var127: Int;
        var entityCy3: Int;
        var entityCy4: Float;
        var entityYr: Float;
        var var132: Float;
        var entityHei2: Float;
        var var138: Int;
        var var139: Int;
        var var35: Int;
        var var36: Int;
        var var37: Int;
        var var141: LevelMap;
        var wid3: Int;
        var var160: Bool;
        var wid5: Int;
        var var22: LevelMap;
        var var43: Bool;
        var var227: LevelMap;
        var var229: Int;
        var wid6: Int;
        var var232: Int;
        var var45: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var46: SpotFlags;
        var var239: Int;
        var var245: LevelMap;
        var wid7: Int;
        var var267: Bool;
        var wid8: Int;
        var var41: LevelMap;
        var var47: Bool;
        var var336: LevelMap;
        var var338: Int;
        var wid9: Int;
        var var341: Int;
        var var48: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var346: SpotFlags;
        var var350: Int;
        var var355: Bool;
        var var358: Int;
        var var359: Int;
        var var361: Int;
        var var363: Int;
        var var364: Bool;
        var var365: Int;
        var var366: Int;
        var var367: Int;
        var var368: Int;
        var var370: Int;
        var var374: Int;
        var var52: Int;
        var var53: Int;
        var var375: Bool;
        var var55: Int;
        var var378: LevelMap;
        var wid4: Int;
        var var397: Bool;
        var wid10: Int;
        var var411: LevelMap;
        var var61: Bool;
        var var465: LevelMap;
        var var467: Int;
        var wid11: Int;
        var var470: Int;
        var var63: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var475: SpotFlags;
        var var479: Int;
        var var485: Int;
        var var491: Int;
        var var494: LevelMap;
        var wid12: Int;
        var var516: Bool;
        var wid13: Int;
        var var530: LevelMap;
        var var585: Bool;
        var var587: LevelMap;
        var var589: Int;
        var wid14: Int;
        var var592: Int;
        var var595: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var598: SpotFlags;
        var var602: Int;
        var var608: Int;
        var var612: Int;
        var var613: Int;
        var var614: Int;
        var var615: Int;
        var var64: ((Int, Int) -> Bool);
        var var619: Int;
        var var620: Int;
        var var622: Int;
        var var624: Int;
        var var625: Bool;
        var var626: Int;
        var var627: Int;
        var var628: Int;
        var var629: Int;
        var var633: Int;
        var var637: Int;
        var var638: Int;
        var var639: Int;
        var var640: Bool;
        var var643: Int;
        var var647: Int;
        var var653: Int;
        var var657: Int;
        var var662: Bool;
        var entityDistance: Float;
        var var666: Float;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var671: Float;
        var entityCx5: Int;
        var entityCx6: Float;
        var entityXr2: Float;
        var var676: Float;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var680: Float;
        var hei2: Float;
        var var682: Float;
        var entityCy5: Int;
        var entityCy6: Float;
        var entityYr2: Float;
        var var686: Float;
        var entityHei: Float;
        var var688: Float;
        var isFacing2: Bool;
        var bdy2: Float;
        var var698: Float;
        var bdx2: Float;
        var ang: Float;
        var var702: Float;
        var entityCy7: Int;
        var entityCy8: Float;
        var entityYr3: Float;
        var var708: Float;
        var entityHei3: Float;
        var var712: Float;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var716: Float;
        var hei4: Float;
        var var723: Float;
        var entityCx7: Int;
        var entityCx8: Float;
        var entityXr3: Float;
        var var727: Float;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var angToEntity: Float;
        var var751: Float;
        var targetCy: Int;
        var targetCy2: Float;
        var targetYr: Float;
        var var757: Float;
        var targetHei: Float;
        var var761: Float;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var765: Float;
        var hei5: Float;
        var var772: Float;
        var targetCx: Int;
        var targetCx2: Float;
        var targetXr: Float;
        var var776: Float;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var angToTarget: Float;
        if (candidates.length == 0) {
            return null;
        }
        var minDistance: Float = this.homingRange;
        var target: Entity = null;
        for (entity in candidates) {
            if (entity.life > 0 && entity.canBeDetected()) {
                if (!Std.is(entity, en.inter.Door) && !Std.is(entity, en.active.EtheralDoorSocle)) {
                    var19 = false;
                } else {
                    if (this._level == null) {
                        var17 = null;
                    } else {
                        var17 = this._level.map;
                    }
                    entityCx = entity.cx;
                    entityCy = entity.cy;
                    if (entityCx >= 0 && entityCx < var17.wid && entityCy >= 0 && entityCy < var17.hei) {
                        wid2 = var17.wid;
                        var19 = var17.collisions[entityCx + entityCy * var17.wid] & 1 != 0;
                    } else {
                        var19 = true;
                    }
                }
                if (var19) {
                    entityCx2 = entity.cx;
                    var90 = entity.cx - 1;
                    entityCy2 = entity.cy;
                    var100 = super.sightCheckCase(var90, entity.cy, false, null) || super.sightCheckCase(entity.cx + 1, entity.cy, false, null);
                } else {
                    cx3 = this.cx;
                    cx2 = this.cx;
                    xr2 = this.xr;
                    var107 = Std.int((cx2 + this.xr) * 24.0 / 24.0);
                    cy2 = this.cy;
                    cy3 = this.cy;
                    yr2 = this.yr;
                    var112 = (cy3 + this.yr) * 24.0;
                    hei3 = this.hei;
                    var118 = Std.int((var112 - this.hei * 0.5) / 24.0);
                    entityCx3 = entity.cx;
                    entityCx4 = entity.cx;
                    entityXr = entity.xr;
                    var127 = Std.int((entityCx4 + entity.xr) * 24.0 / 24.0);
                    entityCy3 = entity.cy;
                    entityCy4 = entity.cy;
                    entityYr = entity.yr;
                    var132 = (entityCy4 + entity.yr) * 24.0;
                    entityHei2 = entity.hei;
                    var138 = Std.int((var132 - entity.hei * 0.5) / 24.0);
                    if (null != null) {
                        var139 = var107;
                        var35 = var118;
                        var36 = var127;
                        var37 = var138;
                        if (this._level == null) {
                            var141 = null;
                        } else {
                            var141 = this._level.map;
                        }
                        if (var107 >= 0 && var107 < var141.wid && var118 >= 0 && var118 < var141.hei) {
                            if (var107 >= 0 && var107 < var141.wid && var118 >= 0 && var118 < var141.hei) {
                                wid3 = var141.wid;
                                var160 = var141.collisions[var107 + var118 * var141.wid] & 1 != 0;
                            } else {
                                var160 = true;
                            }
                            if (var160) {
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
                        if (!var43) {
                            if (this._level == null) {
                                var227 = null;
                            } else {
                                var227 = this._level.map;
                            }
                            var229 = cast(null, Int);
                            wid6 = var227.wid;
                            var232 = var107 + var118 * var227.wid;
                            if (var232 >= var227.fastSpots.length) {
                                var45 = false;
                            } else {
                                fastSpots2 = cast var227.fastSpots;
                                var46 = var227.fastSpots[var232];
                                if (var46 != null) {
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
                        if (var45) {
                            if (this._level == null) {
                                var245 = null;
                            } else {
                                var245 = this._level.map;
                            }
                            if (var127 >= 0 && var127 < var245.wid && var138 >= 0 && var138 < var245.hei) {
                                if (var127 >= 0 && var127 < var245.wid && var138 >= 0 && var138 < var245.hei) {
                                    wid7 = var245.wid;
                                    var267 = var245.collisions[var127 + var138 * var245.wid] & 1 != 0;
                                } else {
                                    var267 = true;
                                }
                                if (var267) {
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
                            if (!var47) {
                                if (this._level == null) {
                                    var336 = null;
                                } else {
                                    var336 = this._level.map;
                                }
                                var338 = cast(null, Int);
                                wid9 = var336.wid;
                                var341 = var127 + var138 * var336.wid;
                                if (var341 >= var336.fastSpots.length) {
                                    var48 = false;
                                } else {
                                    fastSpots3 = cast var336.fastSpots;
                                    var346 = var336.fastSpots[var341];
                                    if (var346 != null) {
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
                            var358 = var138 - var118;
                            var359 = var127 - var107;
                            var361 = (var358 < 0 ? -var358 : var358);
                            var363 = (var359 < 0 ? -var359 : var359);
                            var364 = var361 > var363;
                            if (var361 > var363) {
                                var139 = var118;
                                var35 = var107;
                                var36 = var138;
                                var37 = var127;
                            }
                            if (var36 < var139) {
                                var365 = var139;
                                var139 = var36;
                                var36 = var365;
                                var366 = var35;
                                var35 = var37;
                                var37 = var366;
                            }
                            var367 = var36 - var139;
                            var368 = var37 - var35;
                            var370 = Math.floor((var37 - var35 < 0 ? -var368 : var368));
                            var374 = Math.floor(var367 / 2.0);
                            var52 = var35;
                            var53 = (var35 < var37 ? 1 : -1);
                            var375 = true;
                            if (var364) {
                                var55 = var36 + 1;
                                for (var376 in var139...var55) {
                                    if (this._level == null) {
                                        var378 = null;
                                    } else {
                                        var378 = this._level.map;
                                    }
                                    if (var52 >= 0 && var52 < var378.wid && var376 >= 0 && var376 < var378.hei) {
                                        if (var52 >= 0 && var52 < var378.wid && var376 >= 0 && var376 < var378.hei) {
                                            wid4 = var378.wid;
                                            var397 = var378.collisions[var52 + var376 * var378.wid] & 1 != 0;
                                        } else {
                                            var397 = true;
                                        }
                                        if (var397) {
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
                                    if (!var61) {
                                        if (this._level == null) {
                                            var465 = null;
                                        } else {
                                            var465 = this._level.map;
                                        }
                                        var467 = cast(null, Int);
                                        wid11 = var465.wid;
                                        var470 = var52 + var376 * var465.wid;
                                        if (var470 >= var465.fastSpots.length) {
                                            var63 = false;
                                        } else {
                                            fastSpots4 = cast var465.fastSpots;
                                            var475 = var465.fastSpots[var470];
                                            if (var475 != null) {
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
                                    var485 = var374 - var370;
                                    var374 = var485;
                                    if (var485 < 0) {
                                        var52 += var53;
                                        var374 += var367;
                                    }
                                }
                            } else {
                                var491 = var36 + 1;
                                for (var492 in var139...var491) {
                                    if (this._level == null) {
                                        var494 = null;
                                    } else {
                                        var494 = this._level.map;
                                    }
                                    if (var492 >= 0 && var492 < var494.wid && var52 >= 0 && var52 < var494.hei) {
                                        if (var492 >= 0 && var492 < var494.wid && var52 >= 0 && var52 < var494.hei) {
                                            wid12 = var494.wid;
                                            var516 = var494.collisions[var492 + var52 * var494.wid] & 1 != 0;
                                        } else {
                                            var516 = true;
                                        }
                                        if (var516) {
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
                                    if (!var585) {
                                        if (this._level == null) {
                                            var587 = null;
                                        } else {
                                            var587 = this._level.map;
                                        }
                                        var589 = cast(null, Int);
                                        wid14 = var587.wid;
                                        var592 = var492 + var52 * var587.wid;
                                        if (var592 >= var587.fastSpots.length) {
                                            var595 = false;
                                        } else {
                                            fastSpots5 = cast var587.fastSpots;
                                            var598 = var587.fastSpots[var592];
                                            if (var598 != null) {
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
                        var612 = var107;
                        var613 = var118;
                        var614 = var127;
                        var615 = var138;
                        if (false) {
                            var64 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var64 = this.isPositionEmpty;
                        }
                        if (var64(var107, var118) && var64(var127, var138)) {
                            var619 = var138 - var118;
                            var620 = var127 - var107;
                            var622 = (var619 < 0 ? -var619 : var619);
                            var624 = (var620 < 0 ? -var620 : var620);
                            var625 = var622 > var624;
                            if (var622 > var624) {
                                var612 = var118;
                                var613 = var107;
                                var614 = var138;
                                var615 = var127;
                            }
                            if (var614 < var612) {
                                var626 = var612;
                                var612 = var614;
                                var614 = var626;
                                var627 = var613;
                                var613 = var615;
                                var615 = var627;
                            }
                            var628 = var614 - var612;
                            var629 = var615 - var613;
                            var633 = Math.floor((var615 - var613 < 0 ? -var629 : var629));
                            var637 = Math.floor(var628 / 2.0);
                            var638 = var613;
                            var639 = (var613 < var615 ? 1 : -1);
                            var640 = true;
                            if (var625) {
                                var643 = var614 + 1;
                                for (var644 in var612...var643) {
                                    if (!var64(var638, var644)) {
                                        var640 = false;
                                        break;
                                    }
                                    var647 = var637 - var633;
                                    var637 = var647;
                                    if (var647 < 0) {
                                        var638 += var639;
                                        var637 += var628;
                                    }
                                }
                            } else {
                                var653 = var614 + 1;
                                for (var654 in var612...var653) {
                                    if (!var64(var654, var638)) {
                                        var640 = false;
                                        break;
                                    }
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
            if (entity == null) {
                entityDistance = 99999.0;
            } else {
                if (entity == null) {
                    var666 = 99999.0;
                } else {
                    cx4 = this.cx;
                    cx5 = this.cx;
                    xr3 = this.xr;
                    var671 = cx5 + this.xr;
                    entityCx5 = entity.cx;
                    entityCx6 = entity.cx;
                    entityXr2 = entity.xr;
                    var676 = var671 - (entityCx6 + entity.xr);
                    cy4 = this.cy;
                    cy5 = this.cy;
                    yr3 = this.yr;
                    var680 = cy5 + this.yr;
                    hei2 = this.hei;
                    var682 = var680 - 0.020833333333333332 * this.hei;
                    entityCy5 = entity.cy;
                    entityCy6 = entity.cy;
                    entityYr2 = entity.yr;
                    var686 = entityCy6 + entity.yr;
                    entityHei = entity.hei;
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
                    isFacing2 = super.isFacing(target);
                    if (isFacing2) {
                        bdy2 = this.bdy;
                        var698 = this.dy + this.bdy;
                        bdx2 = this.bdx;
                        ang = Math.atan2(var698, this.dx + this.bdx);
                        if (entity == null) {
                            var702 = 0.0;
                        } else {
                            entityCy7 = entity.cy;
                            entityCy8 = entity.cy;
                            entityYr3 = entity.yr;
                            var708 = (entityCy8 + entity.yr) * 24.0;
                            entityHei3 = entity.hei;
                            var712 = var708 - entity.hei * 0.5;
                            cy6 = this.cy;
                            cy7 = this.cy;
                            yr4 = this.yr;
                            var716 = cy7 + this.yr;
                            hei4 = this.hei;
                            var723 = var712 - (var716 * 24.0 - this.hei * 0.5);
                            entityCx7 = entity.cx;
                            entityCx8 = entity.cx;
                            entityXr3 = entity.xr;
                            var727 = entityCx8 + entity.xr;
                            cx6 = this.cx;
                            cx7 = this.cx;
                            xr4 = this.xr;
                            var702 = Math.atan2(var723, var727 * 24.0 - (cx7 + this.xr) * 24.0);
                        }
                        angToEntity = var702 - ang;
                        if (Math.PI < angToEntity) {
                            angToEntity -= 2.0 * Math.PI;
                        } else {
                            if (-Math.PI >= angToEntity) {
                                angToEntity += 2.0 * Math.PI;
                            }
                        }
                        if (target == null) {
                            var751 = 0.0;
                        } else {
                            targetCy = target.cy;
                            targetCy2 = target.cy;
                            targetYr = target.yr;
                            var757 = (targetCy2 + target.yr) * 24.0;
                            targetHei = target.hei;
                            var761 = var757 - target.hei * 0.5;
                            cy8 = this.cy;
                            cy9 = this.cy;
                            yr5 = this.yr;
                            var765 = cy9 + this.yr;
                            hei5 = this.hei;
                            var772 = var761 - (var765 * 24.0 - this.hei * 0.5);
                            targetCx = target.cx;
                            targetCx2 = target.cx;
                            targetXr = target.xr;
                            var776 = targetCx2 + target.xr;
                            cx8 = this.cx;
                            cx9 = this.cx;
                            xr5 = this.xr;
                            var751 = Math.atan2(var772, var776 * 24.0 - (cx9 + this.xr) * 24.0);
                        }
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
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var18: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1419771904);
        if (get2 == null || var18 >= get2.frames || !false) {
            if (var18 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var18;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1419771904, var18);
                    cd2.fastCheck.set(1419771904, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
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
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.distanceCheckPassed = input2.get(inPos2) != 0;
    }

    public override dynamic function onReachMaxDist(): Void {
        this.hasGravity = true;
        this.endGravity = 0.065 * 0.85;
    }
}
