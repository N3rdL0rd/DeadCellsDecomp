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
        this.dir = this.parent.dir;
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
                var diffAng: Float = (en.bu.MagicBowArrow.mod(targetAng - this.currAng + Math.PI, 2.0 * Math.PI) - Math.PI) / 1.9;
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
                    var team: tool.Team = parent._team;
                    reset = team.opponentsIterator.reset(team);
                }
                var entitys: Array<Entity> = ([] : Array<Entity>);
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
                ray0Var397_2 = this.sightCheck(entity);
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
                var distSq: Float;
                if (entity == null) {
                    distSq = 99999.0;
                } else {
                    var cx4: Int = this.cx;
                    var cx5: Float = this.cx;
                    var xr3: Float = this.xr;
                    var value2: Float = cx5 + this.xr;
                    var entityCx5: Int = entity.cx;
                    var entityCx6: Float = entity.cx;
                    var entityXr2: Float = entity.xr;
                    var value3: Float = value2 - (entityCx6 + entity.xr);
                    var cy4: Int = this.cy;
                    var cy5: Float = this.cy;
                    var yr3: Float = this.yr;
                    var value4: Float = cy5 + this.yr;
                    var hei2: Float = this.hei;
                    var value5: Float = value4 - 0.020833333333333332 * this.hei;
                    var entityCy5: Int = entity.cy;
                    var entityCy6: Float = entity.cy;
                    var entityYr2: Float = entity.yr;
                    var value6: Float = entityCy6 + entity.yr;
                    var entityHei: Float = entity.hei;
                    var value7: Float = value6 - 0.020833333333333332 * entity.hei;
                    distSq = value3 * value3 + (value5 - value7) * (value5 - value7);
                }
                entityDistance = Math.sqrt(distSq);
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
                        var y: Float = this.dy + this.bdy;
                        var bdx: Float;
                        bdx = this.bdx;
                        var ang: Float = Math.atan2(y, this.dx + this.bdx);
                        var ang2: Float;
                        if (entity == null) {
                            ang2 = 0.0;
                        } else {
                            var entityCy7: Int = entity.cy;
                            var entityCy8: Float = entity.cy;
                            var entityYr3: Float = entity.yr;
                            var value10: Float = (entityCy8 + entity.yr) * 24.0;
                            var entityHei3: Float = entity.hei;
                            var value11: Float = value10 - entity.hei * 0.5;
                            var cy6: Int = this.cy;
                            var cy7: Float = this.cy;
                            var yr4: Float = this.yr;
                            var value12: Float = cy7 + this.yr;
                            var hei4: Float = this.hei;
                            var y: Float = value11 - (value12 * 24.0 - this.hei * 0.5);
                            var entityCx7: Int = entity.cx;
                            var entityCx8: Float = entity.cx;
                            var entityXr3: Float = entity.xr;
                            var value14: Float = entityCx8 + entity.xr;
                            var cx6: Int = this.cx;
                            var cx7: Float = this.cx;
                            var xr4: Float = this.xr;
                            ang2 = Math.atan2(y, value14 * 24.0 - (cx7 + this.xr) * 24.0);
                        }
                        var angToEntity: Float = ang2 - ang;
                        if (Math.PI < angToEntity) {
                            angToEntity -= 2.0 * Math.PI;
                        } else {
                            if (-Math.PI >= angToEntity) {
                                angToEntity += 2.0 * Math.PI;
                            }
                        }
                        var ang3: Float;
                        if (target == null) {
                            ang3 = 0.0;
                        } else {
                            var targetCy: Int = target.cy;
                            var targetCy2: Float = target.cy;
                            var targetYr: Float = target.yr;
                            var value16: Float = (targetCy2 + target.yr) * 24.0;
                            var targetHei: Float = target.hei;
                            var value17: Float = value16 - target.hei * 0.5;
                            var cy8: Int = this.cy;
                            var cy9: Float = this.cy;
                            var yr5: Float = this.yr;
                            var value18: Float = cy9 + this.yr;
                            var hei5: Float = this.hei;
                            var y: Float = value17 - (value18 * 24.0 - this.hei * 0.5);
                            var targetCx: Int = target.cx;
                            var targetCx2: Float = target.cx;
                            var targetXr: Float = target.xr;
                            var value20: Float = targetCx2 + target.xr;
                            var cx8: Int = this.cx;
                            var cx9: Float = this.cx;
                            var xr5: Float = this.xr;
                            ang3 = Math.atan2(y, value20 * 24.0 - (cx9 + this.xr) * 24.0);
                        }
                        var angToTarget: Float = ang3 - ang;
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
        this.endGravity = Const.value0("Gravity") * 0.85;
    }
}
