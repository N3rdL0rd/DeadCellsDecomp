// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class Hammer extends en.Mob {
    public static var __eclids: Array<Int> = [38483, 32068, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Hammer", dmgTier, lifeTier);
        this.hei = 84.0;
        this.radius = 38.400000000000006;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Hammer {
        var e: en.mob.Hammer = new en.mob.Hammer(lvl, x, y, dmgTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/hammer.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.hammer_n));
        var spr: HSprite = this.spr;
        var scaleX: Float = 0.9 + Math.random() * 0.09999999999999998;
        spr.scaleX = scaleX;
        spr.scaleY = scaleX;
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var belowCy: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var levelMap3: LevelMap;
        var flag: Bool;
        if (this._level != null) {
            levelMap4 = this.getLevelMap();
            if (levelMap4 != null) {
                levelMap = this.getLevelMap();
                arg0Cx = this.cx;
                belowCy = this.cy + 1;
                if (levelMap.hasColl(arg0Cx, belowCy)) {
                    arg0Yr = this.yr;
                    levelMap2 = this.getLevelMap();
                    groundYr = levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap3 = this.getLevelMap();
                            flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap3 = this.getLevelMap();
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
        var flag2: Bool;
        if (!flag) {
            flag2 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !flag2;
    });
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var belowCy: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var levelMap3: LevelMap;
        var flag: Bool;
        if (this._level != null) {
            levelMap4 = this.getLevelMap();
            if (levelMap4 != null) {
                levelMap = this.getLevelMap();
                arg0Cx = this.cx;
                belowCy = this.cy + 1;
                if (levelMap.hasColl(arg0Cx, belowCy)) {
                    arg0Yr = this.yr;
                    levelMap2 = this.getLevelMap();
                    groundYr = levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap3 = this.getLevelMap();
                            flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap3 = this.getLevelMap();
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
        this.spr.get_anim().registerStateAnim("walk", 1, null, function(): Bool {
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var belowCy: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var levelMap3: LevelMap;
        var flag: Bool;
        if (this._level != null) {
            levelMap4 = this.getLevelMap();
            if (levelMap4 != null) {
                levelMap = this.getLevelMap();
                arg0Cx = this.cx;
                belowCy = this.cy + 1;
                if (levelMap.hasColl(arg0Cx, belowCy)) {
                    arg0Yr = this.yr;
                    levelMap2 = this.getLevelMap();
                    groundYr = levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap3 = this.getLevelMap();
                            flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap3 = this.getLevelMap();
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
        this.spr.get_anim().registerTransition("idle", "atkLoad", "idleAtkLoad", cast 2, null, null);
        this.spr.get_anim().registerTransition("walk", "atkLoad", "idleAtkLoad", cast 2, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIlde", null, null, null);
        en.mob.S_Fly.preloadGfx();
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 72.0;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Data.Mob_skill = super.getOldSkillInfos("jumpBack");
        var s: OldSkill = super.createOldSkill(inf.id, function(value: Float): Void {
            this.spr.get_anim().stopWithStateAnims();
            this.get_mvWalk().hJump(-this.dir * cast(inf.props.distance, Float), 0.6, 1.4, false);
        });
        s.dynOnChargeStart = function(): Void {
    this.spr.get_anim().play("idleAtkLoad", null, null).loop(null);
};
        s.setTimers(inf.charge, inf.coolDown, null);
        var inf3: Data.Mob_skill = super.getOldSkillInfos("grenade");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        var a: tool.Area = new tool.Area(384.0, cast 72);
        a.setRelativePos(this, 0.0, 0.0);
        atk.areas.push(a);
        var n: Null<Int> = inf3.props.count;
        atk.dynOnChargeStart = () -> {
        this._level.fx.chargeStarFree(this.get_shootX(), this.get_shootY(), inf3.charge, 10108609);
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnAttackAnim = function(): Void {
            this.spr.get_anim().play("atk", null, null);
        };
        atk.dynOnExecute = (inf) -> {
        atk.playReleaseSfx(null, null);
        for (i in 0...cast(n, Int)) {
            this.delayer.addS(null, () -> {
        var g: en.Grenade = new en.Grenade(this, 3.0);
        g.init();
        var a: Float = -3.14 * i / ((cast(n, Int) : Int) - 1);
        var s: Float = 0.6;
        var dx: Float = -this.dir * 0.25 + this.dir * (1.3 * i / cast(n, Int));
        var rand: Float = 0.25 + Math.random() * 0.15000000000000002;
        g.throwFree(dx, -rand);
        var gSpr: HSprite = g.spr;
                gSpr.set(null, "ennemyGrenade");
        g.color = 16711680;
        var propsTriggerDelay: Null<Float> = inf3.props.triggerDelay;
        var rand2: Float = 1.0 + Math.random() * 0.30000000000000004;
        var gCd: tool.Cooldown = g.cd;
        gCd.setF("gTimer", cast(propsTriggerDelay, Float) * rand2 * g.cd.baseFps, false);
        g.onTrigger = () -> {
        var e: tool.Team.TeamIterator;
        var dist: Float;
        var distSq: Float;
        var power3: Float;
        var value9: Float;
        var distSq2: Float;
        var r: Float = inf3.radius;
        g._level.fx.minorDeflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, r * 24.0, 16711680, null);
        g._level.viewport.shakeS(0.15, 0.25, 0.25);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf3.power, null);
        a.addTag(9);
        a.carrier = g;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            var flag: Bool;
            if (e.canBeHitBy(g)) {
                if (e == null) {
                    dist = 99999.0;
                } else {
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var roundtripScale: Float = 0.020833333333333332;
                        var dx: Float = g.cx + g.xr - (e.cx + e.xr);
                        var gCenterY: Float = g.cy + g.yr - roundtripScale * g.hei - (e.cy + e.yr - roundtripScale * e.hei);
                        distSq = dx * dx + gCenterY * gCenterY;
                    }
                    dist = Math.sqrt(distSq);
                }
                flag = dist <= r;
            } else {
                flag = false;
            }
            if (flag) {
                tool.atk.AttackUtils.hit(a, e);
            }
        }
        var radius: Float = inf3.radius;
        var power: Dynamic = inf3.power;
        var rng: libs.Rand = null;
        var det: Bool = false;
        if (power == null) {
            power3 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(power);
            switch (typeof) {
                case TInt, TFloat:
                    power3 = cast(power, Float);
                case TBool:
                    power3 = (cast(power, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var range: Array<Float> = power;
                    if (range.length == 1) {
                        if (det || Cdb.NO_RANDOM) {
                            power3 = range[0];
                        } else {
                            var first: Float = range[0];
                            var spread: Float;
                            if (rng == null) {
                                spread = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                spread = 0.9 + rng.rand() * 0.20000000000000007;
                            }
                            var scaled: Float = first * spread;
                            var rounded: Float = (Type.typeof(range[0]) == Type.ValueType.TInt ? Std.int((scaled > 0.0 ? scaled + 0.5 : (scaled < 0.0 ? scaled - 0.5 : 0.0))) : scaled);
                            power3 = rounded;
                        }
                    } else {
                        if (det) {
                            power3 = (range[0] + range[1]) * 0.5;
                        } else {
                            if (rng == null) {
                                var low: Float = range[0];
                                var high: Float = range[1];
                                power3 = low + Math.random() * (high - low);
                            } else {
                                var low2: Float = range[0];
                                power3 = low2 + rng.rand() * (range[1] - low2);
                            }
                        }
                    }
                case TClass(String):
                    power3 = cast(Std.parseInt("0x" + (power == null ? null : Std.string(power)).substr(1, 999)), Int);
                default:
                    power3 = 0.0;
            }
        }
        if (!(0.0 >= power3) && g._level != null) {
            for (listCurrentQuadElement in g._level.listCurrentQuadElements) {
                if (listCurrentQuadElement == null) {
                    value9 = 99999.0;
                } else {
                    if (listCurrentQuadElement == null) {
                        distSq2 = 99999.0;
                    } else {
                        var roundtripScale: Float = 0.020833333333333332;
                        var dx: Float = g.cx + g.xr - (listCurrentQuadElement.cx + listCurrentQuadElement.xr);
                        var gCenterY: Float = g.cy + g.yr - roundtripScale * g.hei - (listCurrentQuadElement.cy + listCurrentQuadElement.yr - roundtripScale * listCurrentQuadElement.hei);
                        distSq2 = dx * dx + gCenterY * gCenterY;
                    }
                    value9 = Math.sqrt(distSq2);
                }
                if (value9 < radius) {
                    var baseDmg: Float = power3 * g.getIntensityFromDist(listCurrentQuadElement, radius);
                    if (baseDmg <= 0.0) {
                        continue;
                    }
                    var is2: Bool = true;
                    if (g.parent != null) {
                        is2 = Std.is(g.parent, en.Hero);
                    }
                    if (is2) {
                        tool.atk.AttackUtils.createFromHeroAndHit(g.parent, baseDmg, null, listCurrentQuadElement);
                    } else {
                        tool.atk.AttackUtils.createFromMobAndHit(g.parent, baseDmg, null, listCurrentQuadElement);
                    }
                }
            }
        }
        return;
        };
        return;
        }, 0.4 * i / cast(n, Int));
        }
        return;
    };
        var inf2: Data.Mob_skill = super.getOldSkillInfos("invoke");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addSurroundingCircle(inf2.radius);
        atk2.canUse = () -> this.countChildren() <= cast(inf2.props.max, Int);
        atk2.dynOnChargeStart = function(): Void { atk2.playChargeSfx(null, null); };
        atk2.dynOnAttackAnim = function() {
        this.spr.get_anim().play("atk", null, null).setSpeed(1.5);
    };
        atk2.dynOnChargeComplete = () -> {
        this._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", (this.cx + this.xr) * 24.0 + this.dir * 30, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, cast 1, atk2.getCastSpeed(), null);
        var p: HParticle = this._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", (this.cx + this.xr) * 24.0 - this.dir * 25, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 10.0, -this.dir, 0.5, atk2.getCastSpeed(), null);
        p.scaleY *= -1.0;
        return;
    };
        atk2.dynOnExecute = (inf) -> {
        this._level.viewport.shakeS(0.2, 0.5, 0.3);
        atk2.playReleaseSfx(null, null);
        this._level.fx.hammerPop((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 75.6);
        var propsCount: Null<Int> = inf2.props.count;
        for (i in 0...cast(propsCount, Int)) {
            var level2: pr.Level = this._level;
            var cx2: Int = this.cx;
            var this2: en.mob.Hammer = this;
            var cy2: Int = this2.cy;
            var n2: Int = this2.cy - 2;
            var brutalityTier2: Int = this.brutalityTier;
            var this3: en.mob.Hammer = this;
            var survivalTier2: Int = this3.survivalTier;
            var n3: Int = brutalityTier2 + this3.survivalTier;
            var this4: en.mob.Hammer = this;
            var tacticTier2: Int = this4.tacticTier;
            var value15: Float = (n3 + this4.tacticTier) / 3.0;
            var dmgTier: Int = Std.int(value15);
            var brutalityTier3: Int = this.brutalityTier;
            var this5: en.mob.Hammer = this;
            var survivalTier3: Int = this5.survivalTier;
            var n4: Int = brutalityTier3 + this5.survivalTier;
            var this6: en.mob.Hammer = this;
            var tacticTier3: Int = this6.tacticTier;
            var e: en.mob.S_Fly = new en.mob.S_Fly(level2, cx2, n2, dmgTier, Std.int((n4 + this6.tacticTier) / 3.0));
            e.init();
            e.dy = -(0.35 + Math.random() * 0.20000000000000007);
            e.dx = Math.random() * 0.2 * (Std.random(2) * 2 - 1);
            var this7: en.mob.Hammer = this;
            var aTarget: Entity = this7.aTarget;
            e.setNemesisTarget(this7.aTarget);
            e.parent = this;
            e.lockAiS(i * 0.1);
        }
        return;
    };
    }

    public function countChildren(): Int {
        var n: Int = 0;
        for (e in this._level.getEntities(en.mob.S_Fly)) {
            if (e.parent == this && e.life > 0 && !e.destroyed) {
                n++;
            }
        }
        return n;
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
        if ((cast Const.value0("DetectRange")) >= dist) {
            return this.sightCheck(e);
        }
        return false;
    }

    public override function behaviourAi(): Void {
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
            return;
        }
        var aTarget3: Entity = this.aTarget;
        var dir2: Int = this.dir;
        var dir: Int = (aTarget3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1));
        if (dir2 != dir && !super.lookAtDelayed(this.aTarget)) {
            return;
        }
            var flag: Bool;
        if (super.get_pf() != null) {
            var aTarget4: Entity = this.aTarget;
            var dist: Float;
            if (aTarget4 == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (aTarget4 == null) {
                    distSq = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var dx: Float = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                    var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (aTarget4.cy + aTarget4.yr - roundtripScale * aTarget4.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            if (!(10.0 >= dist)) {
                var aTarget2: Entity = this.aTarget;
                flag = this.sightCheck(aTarget2);
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (flag) {
            var aTarget5: Entity = this.aTarget;
            var fDir: Int = ((aTarget5.cx + aTarget5.xr) * 24.0 > (this.cx + this.xr) * 24.0 ? -1 : 1);
            var move2: tool.AutoMove = this.move;
            var pf: Platform = super.get_pf();
            move2.goto((fDir == -1 ? pf.left : pf.left + pf.wid - 1), this.cy);
        }
        if (this.aTarget.get_pf() == super.get_pf()) {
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
            if (dist <= 6.0) {
                super.lookAtDelayed(this.aTarget);
                this.move.stop();
                var aTarget7: Entity = this.aTarget;
                var dist: Float;
                if (aTarget7 == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (aTarget7 == null) {
                        distSq = 99999.0;
                    } else {
                        var roundtripScale:Float = 0.020833333333333332;
                        var dx: Float = this.cx + this.xr - (aTarget7.cx + aTarget7.xr);
                        var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (aTarget7.cy + aTarget7.yr - roundtripScale * aTarget7.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    dist = Math.sqrt(distSq);
                }
                var flag15: Bool;
                if (dist <= 9.0) {
                    var aTarget8: Entity = this.aTarget;
                    var dir3: Int = this.dir;
                    var dir4: Int = (aTarget8 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget8.cx + aTarget8.xr) * 24.0 ? -1 : 1));
                    flag15 = dir3 == dir4;
                } else {
                    flag15 = false;
                }
                var tooFar: Bool;
                if (flag15) {
                    var negDir: Int = -this.dir;
                    var absDiff: Float;
                    if (super.get_pf() == null) {
                        absDiff = 0.0;
                    } else {
                        var cellX: Float = this.cx + this.xr;
                        var left: Int;
                        if (negDir == -1) {
                            left = super.get_pf().left;
                        } else {
                            var pf2: Platform = super.get_pf();
                            left = pf2.left + pf2.wid - 1 + 1;
                        }
                        var diff: Float = cellX - left;
                        absDiff = (diff < 0.0 ? -diff : diff);
                    }
                    tooFar = absDiff >= 2.0;
                } else {
                    tooFar = false;
                }
                if (tooFar && super.getOldSkill("jumpBack").isReady()) {
                    super.getOldSkill("jumpBack").prepare(null);
                }
            } else {
                this.move.goto(this.aTarget.cx, this.aTarget.cy);
            }
        } else {
            var dx: Float = this.cx - this.aTarget.cx;
            if ((dx < 0.0 ? -dx : dx) <= 4.0) {
                this.move.stop();
            } else {
                var aTarget9: Entity = this.aTarget;
                var dir5: Int = (aTarget9 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget9.cx + aTarget9.xr) * 24.0 ? -1 : 1));
                var absDiff: Float;
                if (super.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var cellX: Float = this.cx + this.xr;
                    var left2: Int;
                    if (dir5 == -1) {
                        left2 = super.get_pf().left;
                    } else {
                        var pf3: Platform = super.get_pf();
                        left2 = pf3.left + pf3.wid - 1 + 1;
                    }
                    var diff: Float = cellX - left2;
                    absDiff = (diff < 0.0 ? -diff : diff);
                }
                if (absDiff <= 1.0) {
                    super.lookAtDelayed(this.aTarget);
                } else {
                    var move3: tool.AutoMove = this.move;
                    var pf4: Platform = super.get_pf();
                    var aTarget10: Entity = this.aTarget;
                    move3.goto(((aTarget10 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget10.cx + aTarget10.xr) * 24.0 ? -1 : 1)) == -1 ? pf4.left : pf4.left + pf4.wid - 1), super.get_pf().walkY);
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Hammer.__eclids;
    }
}
