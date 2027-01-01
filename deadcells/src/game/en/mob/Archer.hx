// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.SpriteLib;

class Archer extends en.Mob {
    public static var __eclids: Array<Int> = [57532, 32068, 38538];

    public var swap: OldSkill;
    public var dodge: OldSkill;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, this.getKind(), dmgTier, lifeTier);
        this.hei = 57.599999999999994;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Archer {
        var e: en.mob.Archer = new en.mob.Archer(lvl, x, y, dmgTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public function getKind(): String {
        return "Archer";
    }

    public function getLib(): SpriteLib {
        return Assets.lib.get("atlas/skeletonArcher.atlas");
    }

    public function getNormalMap(): h3d.mat.Texture {
        return ImageExtender.toNormalMap(hxd.Res.atlas.skeletonArcher_n);
    }

    public function getPivotY(): Float {
        return 0.5;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this.getLib(), null, 0.5, this.getPivotY(), null, true, null, this.getNormalMap());
        super.setGlowColor(16744448, 16711680, null, null);
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Cx: Int;
        var belowCy: Int;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var levelMap4: LevelMap;
        var flag: Bool;
        if (this._level != null) {
            levelMap = this.getLevelMap();
            if (levelMap != null) {
                levelMap2 = this.getLevelMap();
                arg0Cx = this.cx;
                belowCy = this.cy + 1;
                if (levelMap2.hasColl(arg0Cx, belowCy)) {
                    arg0Yr = this.yr;
                    levelMap3 = this.getLevelMap();
                    groundYr = levelMap3.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap4 = this.getLevelMap();
                            flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap4 = this.getLevelMap();
                        flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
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
        var flag2: Bool;
        if (!flag) {
            flag2 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !flag2;
    });
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Cx: Int;
        var belowCy: Int;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var levelMap4: LevelMap;
        var flag: Bool;
        if (this._level != null) {
            levelMap = this.getLevelMap();
            if (levelMap != null) {
                levelMap2 = this.getLevelMap();
                arg0Cx = this.cx;
                belowCy = this.cy + 1;
                if (levelMap2.hasColl(arg0Cx, belowCy)) {
                    arg0Yr = this.yr;
                    levelMap3 = this.getLevelMap();
                    groundYr = levelMap3.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap4 = this.getLevelMap();
                            flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap4 = this.getLevelMap();
                        flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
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
        this.spr.get_anim().registerStateAnim("walk", 1, 1.75, function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Cx: Int;
        var belowCy: Int;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var levelMap4: LevelMap;
        var flag: Bool;
        if (this._level != null) {
            levelMap = this.getLevelMap();
            if (levelMap != null) {
                levelMap2 = this.getLevelMap();
                arg0Cx = this.cx;
                belowCy = this.cy + 1;
                if (levelMap2.hasColl(arg0Cx, belowCy)) {
                    arg0Yr = this.yr;
                    levelMap3 = this.getLevelMap();
                    groundYr = levelMap3.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap4 = this.getLevelMap();
                            flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap4 = this.getLevelMap();
                        flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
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
        var flag3: Bool;
        if (flag) {
            var arg0Dx: Float = this.dx;
            flag3 = (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) >= 0.03;
        } else {
            flag3 = false;
        }
        if (flag3 && !this.isUnconscious() && !this.moveBlocked()) {
            return !this.aiLocked();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 48.0;
    }

    public override function getSkillSpeedMul(): Float {
        return super.getSkillSpeedMul() * (this.elite ? 1.5 : 1.0);
    }

    public override function initSkills(): Void {
    super.initSkills();
    var inf = super.getOldSkillInfos("shoot");
    var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
    atk.addFrontRect((Const.value0("ShootRange") : Float) * (this.elite ? 2 : 1), 3.0, null, null, null);
    atk.dynOnAttackAnim = () -> {
        atk.playChargeSfx(null, null);
        this.spr.get_anim().play(inf.execAnim, null, null);
        this.lookAt(this.aTarget);
        return;
    };
    atk.dynOnExecute = function(value: Float): Void {
        atk.playReleaseSfx(null, null);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        a.onHit = function(f: Entity, t: Entity): Void {
            t.cd.setF("arrowHit" + this.__uid, t.cd.baseFps, false);
        };
        var ang: Float = (this.dir == 1 ? 0.0 : 3.14);
        for (i in 0...(this.elite ? 2 : 1)) {
            var spd: Null<Float> = 0.5;
            if (spd == null) spd = 1.0;
            var b: en.Bullet = new en.Bullet(this, a, ang, spd, "smallArrow");
            b.init();
            var diffHeight: Float = i * 22 - (this.elite ? 8.0 * (1.0 + (this.sprScaleY - 1.0) * 4.0) : 0.0);
            b.setPosPixel((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5 + diffHeight);
            this._level.fx.playAnimOld("shot", (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, this.dir, null, null, null);
            b.maxDist = (cast Const.value0("ShootRange")) * 2.0 * 24.0;
            b.tail = en.BulletTail.Line(16711680, 1.0, null);
            b.sprScaleX = b.sprScaleY = 1.0;
            b.canHit = function(e: Entity): Bool {
                return !e.cd.has("arrowHit" + this.__uid);
            };
            this._level.fx.shoot(this.get_shootX(), this.get_shootY(), Math.atan2(b.dy + b.bdy, b.dx + b.bdx), 16711680);
        }
        return;
    };
    var inf3 = super.getOldSkillInfos("swap");
    this.swap = new OldSkill(inf3.id, this, function(_arg: Float) {
        this._level.fx.dash(this, cast(this.swap.data, Int), 7628951);
        this._level.fx.smokeBomb((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, 7628951, null, null);
        this.setPosCase(this.cx + (cast(this.swap.data, Int) : Int) * 3, this.cy, null, null);
        this.bump(cast(this.swap.data, Int) * 0.4, 0.0, null);
        this.swap.playReleaseSfx(null, null);
    });
    this.swap.useSoundsFromMob(inf3);
    this.swap.setTimers(inf3.charge, inf3.coolDown, null);
    this.swap.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 7628951); };
    var inf2 = super.getOldSkillInfos("dodge");
    this.dodge = new OldSkill(inf2.id, this, function(_arg: Float) {
        this._level.fx.dash(this, cast(this.dodge.data, Int), 7628951);
        this.get_mvWalk().hJump((cast(this.dodge.data, Int) : Int) * 3, 0.5, 2.0, false);
        this.dodge.playReleaseSfx(null, null);
    });
    this.dodge.useSoundsFromMob(inf2);
    this.dodge.setTimers(inf2.charge, inf2.coolDown, null);
}

    public override function inDetectArea(e: Entity): Bool {
        var dist: Float;
        if (e == null) {
            dist = 99999.0;
        } else {
            var distSq: Float;
            if (e == null) {
                distSq = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist = Math.sqrt(distSq);
        }
        var noColl: Bool;
        if ((cast Const.value0("DetectRange")) * (this.affects[33].length > 0 ? 0.5 : 1.0) >= dist) {
            var levelMap: LevelMap = this.getLevelMap();
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            noColl = !(levelMap.hasColl(eCx, eCy));
        } else {
            noColl = false;
        }
        if (noColl) {
            var flag2: Bool = false;
            var n: Null<Int> = null;
            var entity: Entity = this;
            return this.sightCheck(e, flag2);
        }
        return false;
    }

    public override function behaviourAi(): Void {
        var flag: Bool;
        if (this._level != null && this.getLevelMap() != null) {
            var groundMap: LevelMap = this.getLevelMap();
            var groundX: Int = this.cx;
            var groundY: Int = this.cy + 1;
            if (!(groundMap.hasColl(groundX, groundY) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var slopeMap: LevelMap = this.getLevelMap();
                    var slopeX: Int = this.cx;
                    var slopeY: Int = this.cy;
                    flag = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (!flag) {
            return;
        }
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
        } else {
            var d: Float = (cast Const.value0("ShootRange")) * 0.75;
            var aTarget3: Entity = this.aTarget;
            var dist: Float;
            if (aTarget3 == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (aTarget3 == null) {
                    distSq = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var dx: Float = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                    var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (aTarget3.cy + aTarget3.yr - roundtripScale * aTarget3.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            if ((cast Const.value0("ShootRange")) * 0.75 >= dist) {
                if (super.lookAtDelayed(this.aTarget)) {
                    var aTarget4: Entity = this.aTarget;
                    var dir: Int = (aTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1));
                    var absDiff: Float;
                    if (super.get_pf() == null) {
                        absDiff = 0.0;
                    } else {
                        var cellX: Float = this.cx + this.xr;
                        var left: Int;
                        if (-dir == -1) {
                            left = super.get_pf().left;
                        } else {
                            var pf2: Platform = super.get_pf();
                            left = pf2.left + pf2.wid - 1 + 1;
                        }
                        var diff: Float = cellX - left;
                        absDiff = (diff < 0.0 ? -diff : diff);
                    }
                    if (absDiff >= 2.0 && !this.cd.hasSetS("flee", 0.6, false)) {
                        var aTarget2: Entity = this.aTarget;
                        var dodge: OldSkill;
                        dodge = this.dodge;
                        dodge.prepare(-(aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1)));
                    } else {
                        var inRange: Bool;
                        if (this.swap.isReady() && super.get_pf() != null && super.get_pf().wid >= 6) {
                            var aTarget5: Entity = this.aTarget;
                            var dir2: Int = (aTarget5 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget5.cx + aTarget5.xr) * 24.0 ? -1 : 1));
                            var absDiff: Float;
                            if (super.get_pf() == null) {
                                absDiff = 0.0;
                            } else {
                                var cellX: Float = this.cx + this.xr;
                                var left2: Int;
                                if (-dir2 == -1) {
                                    left2 = super.get_pf().left;
                                } else {
                                    var pf3: Platform = super.get_pf();
                                    left2 = pf3.left + pf3.wid - 1 + 1;
                                }
                                var diff: Float = cellX - left2;
                                absDiff = (diff < 0.0 ? -diff : diff);
                            }
                            inRange = absDiff < 2.0;
                        } else {
                            inRange = false;
                        }
                        var inRange2: Bool;
                        if (inRange) {
                            var aTarget6: Entity = this.aTarget;
                            var dist: Float;
                            if (aTarget6 == null) {
                                dist = 99999.0;
                            } else {
                                var distSq: Float;
                                if (aTarget6 == null) {
                                    distSq = 99999.0;
                                } else {
                                    var roundtripScale:Float = 0.020833333333333332;
                                    var dx: Float = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                                    var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (aTarget6.cy + aTarget6.yr - roundtripScale * aTarget6.hei);
                                    distSq = dx * dx + centerY * centerY;
                                }
                                dist = Math.sqrt(distSq);
                            }
                            inRange2 = dist <= 3.0;
                        } else {
                            inRange2 = false;
                        }
                        if (inRange2 && !this.cd.hasSetS("swap", 3.5, false) && !super.moveBlocked()) {
                            var aTarget7: Entity = this.aTarget;
                            var swap: OldSkill;
                            swap = this.swap;
                            swap.prepare(((aTarget7 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget7.cx + aTarget7.xr) * 24.0 ? -1 : 1)) : Int));
                        } else {
                            this.move.stop();
                        }
                    }
                }
            } else {
                var aTarget8: Entity = this.aTarget;
                var dist: Float;
                if (aTarget8 == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (aTarget8 == null) {
                        distSq = 99999.0;
                    } else {
                        var roundtripScale:Float = 0.020833333333333332;
                        var dx: Float = this.cx + this.xr - (aTarget8.cx + aTarget8.xr);
                        var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (aTarget8.cy + aTarget8.yr - roundtripScale * aTarget8.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    dist = Math.sqrt(distSq);
                }
                if ((cast Const.value0("ShootRange")) < dist) {
                    var aTarget9: Entity = this.aTarget;
                    var dir3: Int = (aTarget9 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget9.cx + aTarget9.xr) * 24.0 ? -1 : 1));
                    var absDiff: Float;
                    if (super.get_pf() == null) {
                        absDiff = 0.0;
                    } else {
                        var cellX: Float = this.cx + this.xr;
                        var left3: Int;
                        if (dir3 == -1) {
                            left3 = super.get_pf().left;
                        } else {
                            var pf4: Platform = super.get_pf();
                            left3 = pf4.left + pf4.wid - 1 + 1;
                        }
                        var diff: Float = cellX - left3;
                        absDiff = (diff < 0.0 ? -diff : diff);
                    }
                    if (absDiff <= 1.0) {
                        super.lookAtDelayed(this.aTarget);
                        super.reduceThreat(this.aTarget, (cast Const.value0("DetectThreat")) * 2.0 / 30.0);
                    } else {
                        var move: tool.AutoMove;
                        move = this.move;
                        var pf5: Platform = super.get_pf();
                        var aTarget10: Entity = this.aTarget;
                        move.goto(((aTarget10 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget10.cx + aTarget10.xr) * 24.0 ? -1 : 1)) == -1 ? pf5.left : pf5.left + pf5.wid - 1), super.get_pf().walkY);
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Archer.__eclids;
    }
}
