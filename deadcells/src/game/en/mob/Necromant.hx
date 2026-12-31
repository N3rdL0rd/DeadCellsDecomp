// This file has been completely decompiled.
package en.mob;

import achievements.EAchievement;
import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;

class Necromant extends en.Mob {
    public static var __eclids: Array<Int> = [47958, 32068, 38538];

    public var reviveSkill: OldSkill;
    public var reviveSkillInf: Rows.MobSkillRow;
    public var nbRevive: Int = 0;
    @:s public var revivedEntities: Array<Entity>;
    public var isFleeing: Bool = false;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Necromant", dmgTier, lifeTier);
        this.hei = 72.0;
        this.radius = this.hei * 0.5;
        this.pfEndMinDist = 2;
        this.revivedEntities = ([] : Array<Entity>);
        this.nbRevive = 0;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Necromant {
        var e: en.mob.Necromant = new en.mob.Necromant(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/Necromant.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.Necromant0_n));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        var flag2: Bool;
        if (this._level != null) {
            if (this._level == null) {
                levelMap4 = null;
            } else {
                levelMap4 = this._level.map;
            }
            if (levelMap4 != null) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                if (levelMap.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    groundYr = levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = this._level.map;
                            }
                            flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (!flag) {
            flag2 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !flag2;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        if (this._level != null) {
            if (this._level == null) {
                levelMap4 = null;
            } else {
                levelMap4 = this._level.map;
            }
            if (levelMap4 != null) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                if (levelMap.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    groundYr = levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = this._level.map;
                            }
                            flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            return this.cd.has("land");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("melee");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontCircle(inf.radius, true, null);
        atk.dynOnChargeStart = function(): Void {
            var loop: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
            if (!loop.destroyed && loop.stack.length > 0) {
                loop.stack[loop.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
            }
            atk.playChargeSfx(null, null);
            this.isFleeing = false;
        };
        atk.dynOnAttackAnim = function(): Void {
            var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
            }
            atk.playReleaseSfx(null, null);
        };
        atk.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", (this.cx + this.xr) * 24.0 + this.dir * inf.radius * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 0.75, atk.getCastSpeed(), null);
        };
        atk.dynOnTouchEntity = function(e: Entity): Void {
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, e);
            if (a.isSuccess()) {
                e.bump(this.dir * cast(inf.props.bump, Float), -0.2, null);
            }
        };
        var reviveTarget: Entity = null;
        this.reviveSkillInf = super.getOldSkillInfos("revive");
        this.reviveSkill = super.createOldSkill("revive", null);
        this.reviveSkill.useSoundsFromMob(this.reviveSkillInf);
        this.reviveSkill.setTimers(this.reviveSkillInf.charge, this.reviveSkillInf.coolDown, this.reviveSkillInf.lockAiAfter);
        this.reviveSkill.dynOnChargeStart = () -> {
        var reviveTarget_: Entity = this.getReviveTarget();
        reviveTarget = reviveTarget_;
        var reviveTarget2: Entity = reviveTarget;
        if (reviveTarget2 == null) {
            this.reviveSkill.interrupt();
            return;
        }
        var loop: AnimManager = this.spr.get_anim().play(this.reviveSkillInf.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(this.reviveSkillInf.chargeAnimSpd, Float);
        }
        this.reviveSkill.playChargeSfx(null, null);
        return;
    };
        this.reviveSkill.dynOnAttackAnim = function() {
        var play: AnimManager = this.spr.get_anim().play(this.reviveSkillInf.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(this.reviveSkillInf.execAnimSpd, Float);
        }
    };
        this.reviveSkill.dynOnChargeComplete = () -> {
        this._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 0.75, this.reviveSkill.getCastSpeed(), null);
        var reviveTarget3: Entity = reviveTarget;
        var reviveTarget4: { function activateByNecromant(a0: en.mob.Necromant): Entity; } = cast(reviveTarget3, en.interfaces.INecromancable);
        var revivedEntity: Entity = reviveTarget4.activateByNecromant(this);
        this._level.lAudio.playEventAt(this.reviveSkill.sfxRelease, (reviveTarget.cx + reviveTarget.xr) * 24.0, (reviveTarget.cy + reviveTarget.yr) * 24.0 - reviveTarget.hei * 0.5, null, null, null);
        if (revivedEntity != null) {
            this.revivedEntities.push(revivedEntity);
        }
        var this2: en.mob.Necromant = this;
        this2.nbRevive++;
        var nbRevive: Int = this.nbRevive;
        if (nbRevive == 3) {
            Achievements.setAchievement(EAchievement.FEAT_NECROMANT_REVIVE_3_MOBS);
        }
        return;
    };
        var inf = super.getOldSkillInfos("placeBarrier");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk2.addFrontCircle(inf.radius, true, inf.props.distance);
        atk2.canUse = function(): Bool {
            if (this.get_pf() != null) {
                var pf = this.get_pf();
                var targetBarrierCx = this.getTargetBarrierCx();
                var target = this.aTarget;
                var rel = target == null ? this.dir : (((this.cx + this.xr) * 24.0 > (target.cx + target.xr) * 24.0) ? -1 : 1);
                var dist = -rel == -1 ? targetBarrierCx - pf.left : pf.left + pf.wid - 1 - targetBarrierCx;
                return dist >= 4;
            }
            return false;
    };
        atk2.dynOnChargeStart = () -> {
        var loop: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        atk2.playChargeSfx(null, null);
        return;
    };
        atk2.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        atk2.playReleaseSfx(null, null);
        return;
    };
        atk2.dynOnChargeComplete = () -> {
        var targetCx: Int = this.getTargetBarrierCx();
        if (targetCx == -1) {
            atk2.interrupt();
            return;
        }
        for (e in (cast this._level.entitiesByClass.get(38538) : Array<Entity>)) {
            var flag: Bool;
            if (!Std.is(e, en.Mob) && !Std.is(e, en.Pet)) {
                var flag2: Bool;
                if (Std.is(e, en.Hero)) {
                    var diff: Float = e.cx - targetCx;
                    flag2 = (diff < 0.0 ? -diff : diff) <= (cast(inf.props.range, Int) : Float);
                } else {
                    flag2 = false;
                }
                flag = flag2 && e.cy <= this.get_pf().walkY;
            } else {
                flag = true;
            }
            if (flag) {
                var value2: Float = -(targetCx < e.cx ? -1 : 1) * cast(inf.props.bump, Float);
                e.bump(value2, 0.0, true);
            }
        }
        (new en.inter.NecromantForceField(this._level, targetCx, this.get_pf().walkY, this, cast(inf.props.duration, Float), cast(inf.props.delay, Float))).init();
        return;
    };
    }

    public function getTargetBarrierCx(): Int {
        if (this.aTarget == null || super.get_pf() == null) {
            return -1;
        }
        var propsX: Float = cast(super.getOldSkillInfos("placeBarrier").props.x, Float);
        var propsX2: Int;
        if (propsX >= 0.0) {
            propsX2 = Std.int(propsX);
        } else {
            var propsX3: Int = Std.int(propsX);
            propsX2 = (propsX == propsX3 ? propsX3 : propsX3 - 1);
        }
        var pf: Platform = super.get_pf();
        var cx2: Int = this.cx;
        var aTarget4: Entity = this.aTarget;
        var dir: Int = (aTarget4 == null ? this.dir : ((aTarget4.cx + aTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        var n: Int = (dir == -1 ? cx2 - pf.left : pf.left + pf.wid - 1 - cx2);
        var dist: Int = (propsX2 < n ? propsX2 : n);
        var aTarget2: Entity = this.aTarget;
        var dist3: Float;
        if (aTarget2 == null) {
            dist3 = 99999.0;
        } else {
            var distSq: Float;
            if (aTarget2 == null) {
                distSq = 99999.0;
            } else {
                var dx: Float;
                dx = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                var centerY: Float;
                centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist3 = Math.sqrt(distSq);
        }
        var value5: Int;
        if (dist3 >= 0.0) {
            value5 = Std.int(dist3);
        } else {
            var dist: Int = Std.int(dist3);
            value5 = (dist3 == dist ? dist : dist - 1);
        }
        var dist2: Int = (dist < value5 ? dist : value5);
        dist = dist2;
        var aTarget3: Entity = this.aTarget;
        var cx3: Int = this.cx;
        var dir2: Int = (aTarget3 == null ? this.dir : ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        return cx3 + dir2 * dist;
    }

    public function getReviveTarget(): Entity {
        var all: Array<Entity> = ([] : Array<Entity>);
        var necromancySpots: Array<en.NecromancySpot> = ([] : Array<en.NecromancySpot>);
        for (item in (cast this._level.entitiesByClass.get(11059) : Array<en.NecromancySpot>)) {
            if (item.canStartNecromancy()) {
                necromancySpots.push(item);
            }
        }
        all = cast all.concat(cast necromancySpots);
        var bootlegSwordsmans: Array<en.mob.BootlegSwordsman> = ([] : Array<en.mob.BootlegSwordsman>);
        for (item2 in (cast this._level.entitiesByClass.get(25270) : Array<en.mob.BootlegSwordsman>)) {
            if (item2.canStartNecromancy()) {
                bootlegSwordsmans.push(item2);
            }
        }
        all = cast all.concat(cast bootlegSwordsmans);
        var bootlegBowmans: Array<en.mob.BootlegBowman> = ([] : Array<en.mob.BootlegBowman>);
        for (item3 in (cast this._level.entitiesByClass.get(14634) : Array<en.mob.BootlegBowman>)) {
            if (item3.canStartNecromancy()) {
                bootlegBowmans.push(item3);
            }
        }
        all = cast all.concat(cast bootlegBowmans);
        var bootlegShovelmans: Array<en.mob.BootlegShovelman> = ([] : Array<en.mob.BootlegShovelman>);
        for (item4 in (cast this._level.entitiesByClass.get(34558) : Array<en.mob.BootlegShovelman>)) {
            if (item4.canStartNecromancy()) {
                bootlegShovelmans.push(item4);
            }
        }
        all = cast all.concat(cast bootlegShovelmans);
        var chooser: tool.DecisionHelper<Entity> = new tool.DecisionHelper<Entity>((cast all : Array<Entity>));
        chooser.remove(function(element1) {
            var dist: Float;
            if (element1 == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (element1 == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float = this.cx + this.xr - (element1.cx + element1.xr);
                    var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (element1.cy + element1.yr - 0.020833333333333332 * element1.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            return dist > this.reviveSkillInf.radius;
        });
        if (this.aTarget != null) {
            chooser.score(function(element2) {
                var aTarget: Entity = this.aTarget;
                var dist: Float;
                if (aTarget == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (aTarget == null) {
                        distSq = 99999.0;
                    } else {
                        var dx: Float = element2.cx + element2.xr - (aTarget.cx + aTarget.xr);
                        var elementCenterY: Float = element2.cy + element2.yr - 0.020833333333333332 * element2.hei - (aTarget.cy + aTarget.yr - 0.020833333333333332 * aTarget.hei);
                        distSq = dx * dx + elementCenterY * elementCenterY;
                    }
                    dist = Math.sqrt(distSq);
                }
                return -dist;
            });
        }
        chooser.score(function(element3) {
            var dist: Float;
            if (element3 == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (element3 == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float = this.cx + this.xr - (element3.cx + element3.xr);
                    var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (element3.cy + element3.yr - 0.020833333333333332 * element3.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            return -dist;
        });
        chooser.score(function(element4) {
            element4;
            return Math.random() * 3.0;
        });
        return chooser.getBest();
    }

    public function isInDangerFrom(aTarget: Entity): Bool {
        var dist: Float;
        var distSq: Float;
        var dx: Float;
        var centerY: Float;
        if (this.isOnScreen && aTarget != null) {
            if (aTarget.get_pf() != super.get_pf()) {
                if (aTarget == null) {
                    dist = 99999.0;
                } else {
                    if (aTarget == null) {
                        distSq = 99999.0;
                    } else {
                        dx = this.cx + this.xr - (aTarget.cx + aTarget.xr);
                        centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget.cy + aTarget.yr - 0.020833333333333332 * aTarget.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    dist = Math.sqrt(distSq);
                }
            } else {
                return true;
            }
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            return dist <= cast(this._infos.props.near, Float);
        }
        return false;
    }

    public override function behaviourAi(): Void {
        if (this.nemesisTarget != null) {
            super.setAttackTarget(this.nemesisTarget);
        }
        this.isFleeing = false;
        if (this.aTarget != null && this.aTarget.canBeDetected()) {
            var flag: Bool;
            if (this._level != null && (this._level == null ? null : this._level.map) != null) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int = this.cx;
                var belowCy: Int = this.cy + 1;
                if (!(levelMap.hasColl(cx2, belowCy) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                        var cx: Int = this.cx;
                        var cy: Int = this.cy;
                        flag = cx >= 0 && cx < levelMap2.wid && cy >= 0 && cy < levelMap2.hei && levelMap2.collisions[cx + cy * levelMap2.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                } else {
                    flag = true;
                }
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag && this.isInDangerFrom(this.aTarget) && super.get_pf() != null) {
                var cx3: Int;
                cx3 = this.cx;
                var pf: Platform;
                pf = super.get_pf();
                var aTarget2: Entity;
                aTarget2 = this.aTarget;
                flag2 = cx3 != (-(aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1)) == -1 ? pf.left : pf.left + pf.wid - 1);
            } else {
                flag2 = false;
            }
            if (flag2) {
                var move: tool.AutoMove;
                move = this.move;
                var pf2: Platform;
                pf2 = super.get_pf();
                var aTarget3: Entity;
                aTarget3 = this.aTarget;
                move.goto((-(aTarget3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1)) == -1 ? pf2.left : pf2.left + pf2.wid - 1), this.cy);
                this.isFleeing = true;
            } else {
                super.lookAt(this.aTarget);
                this.move.stop();
            }
        } else {
            super.behaviour_platformPatrol();
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!super.aiLocked() && this.reviveSkill.isReady() && !this.cd.hasSetF("checkRevive", 0.2 * this.cd.baseFps, false) && this.getReviveTarget() != null) {
            this.reviveSkill.prepare(null);
        }
    }

    public override function postUpdate(): Void {
        var hasChanged: Bool = false;
        if (this.isFleeing && !super.hasSkillCharging()) {
            var dir: Int = (-this.dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir) {
                this.onDirChange(dir);
            }
            @:bypassAccessor this.dir = dir;
            hasChanged = true;
        }
        super.postUpdate();
        if (hasChanged) {
            var dir2: Int = (-this.dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir2) {
                this.onDirChange(dir2);
            }
            @:bypassAccessor this.dir = dir2;
        }
    }

    public override function onDie(): Void {
        super.onDie();
        for (entity in this.revivedEntities) {
            if (entity.life > 0 && !entity.destroyed) {
                entity.kill();
            }
        }
        this.revivedEntities = ([] : Array<Entity>);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Necromant.__eclids;
    }
}
