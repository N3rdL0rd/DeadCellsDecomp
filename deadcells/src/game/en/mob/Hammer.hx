// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.__ClosureCtx_13126;

class Hammer extends en.Mob {
    public static var __eclids: Array<Int> = [38483, 32068, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Hammer", dmgTier, lifeTier);
        this.hei = 84.0;
        this.radius = 38.400000000000006;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Hammer {
        var e: en.mob.Hammer = new en.mob.Hammer(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/hammer.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/hammer_n.png", hxd.res.Image) : hxd.res.Image)));
        var spr: HSprite = this.spr;
        var scaleX: Float = 0.9 + Math.random() * 0.09999999999999998;
        spr.scaleX = scaleX;
        spr.scaleY = scaleX;
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        var flag2: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                arg0Cx = this.cx;
                n = this.cy + 1;
                if (levelMap.hasColl(arg0Cx, n)) {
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
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                arg0Cx = this.cx;
                n = this.cy + 1;
                if (levelMap.hasColl(arg0Cx, n)) {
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
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        var flag3: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                arg0Cx = this.cx;
                n = this.cy + 1;
                if (levelMap.hasColl(arg0Cx, n)) {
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
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("jumpBack");
        var s: OldSkill = super.createOldSkill(inf.id, function(value: Float): Void {
            this.spr.get_anim().stopWithStateAnims();
            this.get_mvWalk().hJump(-this.dir * cast(inf.props.distance, Float), 0.6, 1.4, false);
        });
        s.dynOnChargeStart = function(): Void {
    this.spr.get_anim().play("idleAtkLoad", null, null).loop(null);
};
        s.setTimers(inf.charge, inf.coolDown, null);
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("grenade");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        var a: tool.Area = new tool.Area(384.0, cast 72);
        a.setRelativePos(this, 0.0, 0.0);
        atk.areas.push(a);
        var n: Null<Int> = inf1.props.count;
        atk.dynOnChargeStart = () -> {
        this._level.fx.chargeStarFree(this.get_shootX(), this.get_shootY(), inf1.charge, 10108609);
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
        var pivot: SpritePivot;
        var libGroup: LibGroup;
        var value2: LibGroup;
        var frameData: FrameData;
        var g: en.Grenade = new en.Grenade(this, 3.0);
        g.init();
        var a: Float = -3.14 * i / ((cast(n, Int) : Int) - 1);
        var s: Float = 0.6;
        var value3: Float = -this.dir * 0.25 + this.dir * (1.3 * i / cast(n, Int));
        var value4: Float = 0.25 + Math.random() * 0.15000000000000002;
        g.throwFree(value3, -value4);
        var gSpr: HSprite = g.spr;
                gSpr.set(null, "ennemyGrenade");
        g.color = 16711680;
        var propsTriggerDelay: Null<Float> = inf1.props.triggerDelay;
        var value5: Float = 1.0 + Math.random() * 0.30000000000000004;
        var gCd: tool.Cooldown = g.cd;
        gCd._setF(369098752, cast(propsTriggerDelay, Float) * value5 * g.cd.baseFps, false);
        g.onTrigger = () -> {
        var e: tool.Team.TeamIterator;
        var value6: Float;
        var value7: Float;
        var flag: Bool;
        var power3: Float;
        var value8: Float;
        var value9: Float;
        var value10: Float;
        var r: Float = inf1.radius;
        g._level.fx.minorDeflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, r * 24.0, 16711680, null);
        g._level.viewport.shakeS(0.15, 0.25, 0.25);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf1.power, null);
        a.addTag(9);
        a.carrier = g;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if (e1.canBeHitBy(g)) {
                if (e1 == null) {
                    value6 = 99999.0;
                } else {
                    if (e1 == null) {
                        value7 = 99999.0;
                    } else {
                        var roundtripScale: Float = 0.020833333333333332;
                        var value2: Float = g.cx + g.xr - (e1.cx + e1.xr);
                        var value11: Float = g.cy + g.yr - roundtripScale * g.hei - (e1.cy + e1.yr - roundtripScale * e1.hei);
                        value7 = value2 * value2 + value11 * value11;
                    }
                    value6 = Math.sqrt(value7);
                }
                flag = value6 <= r;
            } else {
                flag = false;
            }
            if (flag) {
                tool.atk.AttackUtils.hit(a, e1);
            }
        }
        var radius: Float = inf1.radius;
        var power: Dynamic = inf1.power;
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
                        value10 = 99999.0;
                    } else {
                        var roundtripScale: Float = 0.020833333333333332;
                        var value12: Float = g.cx + g.xr - (listCurrentQuadElement.cx + listCurrentQuadElement.xr);
                        var value13: Float = g.cy + g.yr - roundtripScale * g.hei - (listCurrentQuadElement.cy + listCurrentQuadElement.yr - roundtripScale * listCurrentQuadElement.hei);
                        value10 = value12 * value12 + value13 * value13;
                    }
                    value9 = Math.sqrt(value10);
                }
                if (value9 < radius) {
                    var value14: Float = power3 * g.getIntensityFromDist(listCurrentQuadElement, radius);
                    if (value14 <= 0.0) {
                        continue;
                    }
                    var is2: Bool = true;
                    if (g.parent != null) {
                        is2 = Std.is(g.parent, en.Hero);
                    }
                    if (is2) {
                        tool.atk.AttackUtils.createFromHeroAndHit(g.parent, value14, null, listCurrentQuadElement);
                    } else {
                        tool.atk.AttackUtils.createFromMobAndHit(g.parent, value14, null, listCurrentQuadElement);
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
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("invoke");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk1.addSurroundingCircle(inf2.radius);
        atk1.canUse = () -> this.countChildren() <= cast(inf2.props.max, Int);
        atk1.dynOnChargeStart = function(): Void { atk1.playChargeSfx(null, null); };
        atk1.dynOnAttackAnim = function() {
        var play: AnimManager = this.spr.get_anim().play("atk", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 1.5;
        }
    };
        atk1.dynOnChargeComplete = () -> {
        this._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", (this.cx + this.xr) * 24.0 + this.dir * 30, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, cast 1, atk1.getCastSpeed(), null);
        var p: HParticle = this._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", (this.cx + this.xr) * 24.0 - this.dir * 25, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 10.0, -this.dir, 0.5, atk1.getCastSpeed(), null);
        p.scaleY *= -1.0;
        return;
    };
        atk1.dynOnExecute = (inf) -> {
        this._level.viewport.shakeS(0.2, 0.5, 0.3);
        atk1.playReleaseSfx(null, null);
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
            var value16: Int = Std.int(value15);
            var brutalityTier3: Int = this.brutalityTier;
            var this5: en.mob.Hammer = this;
            var survivalTier3: Int = this5.survivalTier;
            var n4: Int = brutalityTier3 + this5.survivalTier;
            var this6: en.mob.Hammer = this;
            var tacticTier3: Int = this6.tacticTier;
            var e: en.mob.S_Fly = new en.mob.S_Fly(level2, cx2, n2, value16, Std.int((n4 + this6.tacticTier) / 3.0));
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
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 59993) : Array<en.mob.S_Fly>)) {
            if (e.parent == this && e.life > 0 && !e.destroyed) {
                n++;
            }
        }
        return n;
    }

    public override function inDetectArea(e: Entity): Bool {
        var value: Float;
        if (e == null) {
            value = 99999.0;
        } else {
            var value2: Float;
            if (e == null) {
                value2 = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var value3: Float;
                value3 = this.cx + this.xr - (e.cx + e.xr);
                var value4: Float;
                value4 = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        var hasColl: Bool;
        if ((cast 15) >= value) {
            var flag: Bool = false;
            var n: Null<Int> = null;
            var this2: Entity = this;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap;
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                hasColl = levelMap.hasColl(eCx, eCy);
            } else {
                hasColl = false;
            }
        if (hasColl) {
            if (!super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>))) {
                return super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            }
            return true;
        }
        var n2: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var n3: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var n4: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var n5: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (n != null) {
            var n6: Int = n2;
            var n7: Int = n3;
            var n8: Int = n4;
            var n9: Int = n5;
            var levelMap2: LevelMap;
            if ((this : Entity)._level == null) {
                levelMap2 = null;
            } else {
                levelMap2 = (this : Entity)._level.map;
            }
            var levelMap3: LevelMap;
            var flag2: Bool;
            if (!(n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) || levelMap2.hasColl(n2, n3) && levelMap2.collisions[n2 + n3 * levelMap2.wid] & 4 == 0) {
                if (flag) {
                    if ((this : Entity)._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = (this : Entity)._level.map;
                    }
                    if (n2 >= 0 && n2 < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) {
                        if (levelMap3.collisions[n2 + n3 * levelMap3.wid] & 8 != 0) {
                            if (levelMap3.hasColl(n2, n3 + 1)) {
                                var rtIndex = n3 - 1;
                                flag2 = n2 >= 0 && n2 < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n2 + (rtIndex) * levelMap3.wid] & 512 != 0;
                            } else {
                                flag2 = true;
                            }
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = false;
                    }
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = true;
            }
            var flag3: Bool;
            if (!flag2) {
                var levelMap4: LevelMap;
                if ((this : Entity)._level == null) {
                    levelMap4 = null;
                } else {
                    levelMap4 = (this : Entity)._level.map;
                }
                var n10: Int;
                n10 = cast(n, Int);
                var n11: Int;
                n11 = n2 + n3 * levelMap4.wid;
                if (n11 >= levelMap4.fastSpots.length) {
                    flag3 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = levelMap4.fastSpots[n11];
                    if (fastSpot != null && (n10 > 31 ? fastSpot.high : fastSpot.low) & 1 << n10 != 0) { flag3 = true; } else { flag3 = false; }
                }
            } else {
                flag3 = true;
            }
            var flag4: Bool;
            if (flag3) {
                var levelMap5: LevelMap;
                if ((this : Entity)._level == null) {
                    levelMap5 = null;
                } else {
                    levelMap5 = (this : Entity)._level.map;
                }
                var levelMap6: LevelMap;
                var flag5: Bool;
                if (!(n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) || levelMap5.hasColl(n4, n5) && levelMap5.collisions[n4 + n5 * levelMap5.wid] & 4 == 0) {
                    if (flag) {
                        if ((this : Entity)._level == null) {
                            levelMap6 = null;
                        } else {
                            levelMap6 = (this : Entity)._level.map;
                        }
                        if (n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) {
                            if (levelMap6.collisions[n4 + n5 * levelMap6.wid] & 8 != 0) {
                                if (levelMap6.hasColl(n4, n5 + 1)) {
                                    var rtIndex = n5 - 1;
                                    flag5 = n4 >= 0 && n4 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n4 + (rtIndex) * levelMap6.wid] & 512 != 0;
                                } else {
                                    flag5 = true;
                                }
                            } else {
                                flag5 = false;
                            }
                        } else {
                            flag5 = false;
                        }
                    } else {
                        flag5 = false;
                    }
                } else {
                    flag5 = true;
                }
                var flag6: Bool;
                if (!flag5) {
                    var levelMap7: LevelMap;
                    if ((this : Entity)._level == null) {
                        levelMap7 = null;
                    } else {
                        levelMap7 = (this : Entity)._level.map;
                    }
                    var n12: Int;
                    n12 = cast(n, Int);
                    var n13: Int;
                    n13 = n4 + n5 * levelMap7.wid;
                    if (n13 >= levelMap7.fastSpots.length) {
                        flag6 = false;
                    } else {
                        var fastSpot2: SpotFlags;
                        fastSpot2 = levelMap7.fastSpots[n13];
                        if (fastSpot2 != null && (n12 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n12 != 0) { flag6 = true; } else { flag6 = false; }
                    }
                } else {
                    flag6 = true;
                }
                flag4 = !flag6;
            } else {
                flag4 = true;
            }
            if (flag4) {
                return false;
            }
            var n14: Int = n5 - n3;
            var n15: Int = n4 - n2;
            var n16: Int = (n14 < 0 ? -n14 : n14);
            var n17: Int = (n15 < 0 ? -n15 : n15);
            var flag7: Bool = n16 > n17;
            if (flag7) {
                n6 = n3;
                n7 = n2;
                n8 = n5;
                n9 = n4;
            }
            if (n8 < n6) {
                var n18: Int;
                n18 = n6;
                n6 = n8;
                n8 = n18;
                var n19: Int;
                n19 = n7;
                n7 = n9;
                n9 = n19;
            }
            var n20: Int = n8 - n6;
            var n21: Int = n9 - n7;
            var n22: Int = (n21 < 0 ? -n21 : n21);
            var n23: Int = Math.floor(n22);
            var n24: Int = Math.floor(n20 / 2.0);
            var n25: Int = n7;
            var n26: Int = (n7 < n9 ? 1 : -1);
            var result: Bool = true;
            if (flag7) {
                var n27: Int;
                for (i in n6...(n8 + 1)) {
                    var levelMap8: LevelMap;
                    if (this2._level == null) {
                        levelMap8 = null;
                    } else {
                        levelMap8 = this2._level.map;
                    }
                    var levelMap9: LevelMap;
                    var flag8: Bool;
                    if (!(n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n25 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n25 + i * levelMap8.wid] & 4 == 0) {
                        if (flag) {
                            if (this2._level == null) {
                                levelMap9 = null;
                            } else {
                                levelMap9 = this2._level.map;
                            }
                            if (n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                if (levelMap9.collisions[n25 + i * levelMap9.wid] & 8 != 0) {
                                    if (levelMap9.hasColl(n25, i + 1)) {
                                        var rtIndex = i - 1;
                                        flag8 = n25 >= 0 && n25 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n25 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                    } else {
                                        flag8 = true;
                                    }
                                } else {
                                    flag8 = false;
                                }
                            } else {
                                flag8 = false;
                            }
                        } else {
                            flag8 = false;
                        }
                    } else {
                        flag8 = true;
                    }
                    var flag9: Bool;
                    if (!flag8) {
                        var levelMap10: LevelMap;
                        if (this2._level == null) {
                            levelMap10 = null;
                        } else {
                            levelMap10 = this2._level.map;
                        }
                        var n28: Int;
                        n28 = cast(n, Int);
                        var wid4: Int;
                        var n29: Int;
                        n29 = n25 + i * levelMap10.wid;
                        if (n29 >= levelMap10.fastSpots.length) {
                            flag9 = false;
                        } else {
                            var fastSpot3: SpotFlags;
                            fastSpot3 = levelMap10.fastSpots[n29];
                            if (fastSpot3 != null && (n28 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n28 != 0) { flag9 = true; } else { flag9 = false; }
                        }
                    } else {
                        flag9 = true;
                    }
                    if (!flag9) {
                        result = false;
                        break;
                    }
                    var n30: Int;
                    n30 = n24 - n23;
                    n24 = n30;
                    if (n30 < 0) {
                        n25 += n26;
                        n24 += n20;
                    }
                }
            } else {
                var n31: Int;
                for (i2 in n6...(n8 + 1)) {
                    var levelMap11: LevelMap;
                    if (this2._level == null) {
                        levelMap11 = null;
                    } else {
                        levelMap11 = this2._level.map;
                    }
                    var levelMap12: LevelMap;
                    var flag10: Bool;
                    if (!(i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei ? levelMap11.collisions[i2 + n25 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n25 * levelMap11.wid] & 4 == 0) {
                        if (flag) {
                            if (this2._level == null) {
                                levelMap12 = null;
                            } else {
                                levelMap12 = this2._level.map;
                            }
                            if (i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) {
                                if (levelMap12.collisions[i2 + n25 * levelMap12.wid] & 8 != 0) {
                                    if (levelMap12.hasColl(i2, n25 + 1)) {
                                        var rtIndex = n25 - 1;
                                        flag10 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                    } else {
                                        flag10 = true;
                                    }
                                } else {
                                    flag10 = false;
                                }
                            } else {
                                flag10 = false;
                            }
                        } else {
                            flag10 = false;
                        }
                    } else {
                        flag10 = true;
                    }
                    var flag11: Bool;
                    if (!flag10) {
                        var levelMap13: LevelMap;
                        if (this2._level == null) {
                            levelMap13 = null;
                        } else {
                            levelMap13 = this2._level.map;
                        }
                        var n32: Int;
                        n32 = cast(n, Int);
                        var wid7: Int;
                        var n33: Int;
                        n33 = i2 + n25 * levelMap13.wid;
                        if (n33 >= levelMap13.fastSpots.length) {
                            flag11 = false;
                        } else {
                            var fastSpot4: SpotFlags;
                            fastSpot4 = levelMap13.fastSpots[n33];
                            if (fastSpot4 != null && (n32 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n32 != 0) { flag11 = true; } else { flag11 = false; }
                        }
                    } else {
                        flag11 = true;
                    }
                    if (!flag11) {
                        result = false;
                        break;
                    }
                    var n34: Int;
                    n34 = n24 - n23;
                    n24 = n34;
                    if (n34 < 0) {
                        n25 += n26;
                        n24 += n20;
                    }
                }
            }
            return result;
        }
        var n35: Int = n2;
        var n36: Int = n3;
        var n37: Int = n4;
        var n38: Int = n5;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
        if (flag) {
            isPositionEmptyWithoutOneWay = this.isPositionEmptyWithoutOneWay;
        } else {
            isPositionEmptyWithoutOneWay = this.isPositionEmpty;
        }
        var n39: Int;
        var n40: Int;
        if (!(isPositionEmptyWithoutOneWay(n2, n3) && isPositionEmptyWithoutOneWay(n4, n5))) {
            return false;
        } else {
            var n41: Int = n5 - n3;
            n39 = n4 - n2;
            n40 = (n41 < 0 ? -n41 : n41);
        }
        var n42: Int = (n39 < 0 ? -n39 : n39);
        var flag12: Bool = n40 > n42;
        if (flag12) {
            n35 = n3;
            n36 = n2;
            n37 = n5;
            n38 = n4;
        }
        if (n37 < n35) {
            var n43: Int = n35;
            n35 = n37;
            n37 = n43;
            var n44: Int = n36;
            n36 = n38;
            n38 = n44;
        }
        var n45: Int = n37 - n35;
        var n46: Int = n38 - n36;
        var n47: Int = (n46 < 0 ? -n46 : n46);
        var n48: Int = Math.floor(n47);
        var n49: Int = Math.floor(n45 / 2.0);
        var n50: Int = n36;
        var n51: Int = (n36 < n38 ? 1 : -1);
        var result2: Bool = true;
        if (flag12) {
            for (i3 in n35...(n37 + 1)) {
                if (!isPositionEmptyWithoutOneWay(n50, i3)) {
                    result2 = false;
                    break;
                }
                var n52: Int;
                n52 = n49 - n48;
                n49 = n52;
                if (n52 < 0) {
                    n50 += n51;
                    n49 += n45;
                }
            }
        } else {
            for (i4 in n35...(n37 + 1)) {
                if (!isPositionEmptyWithoutOneWay(i4, n50)) {
                    result2 = false;
                    break;
                }
                var n53: Int;
                n53 = n49 - n48;
                n49 = n53;
                if (n53 < 0) {
                    n50 += n51;
                    n49 += n45;
                }
            }
        }
        return result2;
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
            var value: Float;
            if (aTarget4 == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (aTarget4 == null) {
                    value2 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var value3: Float;
                    value3 = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - roundtripScale * this.hei - (aTarget4.cy + aTarget4.yr - roundtripScale * aTarget4.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            if (!(10.0 >= value)) {
                var aTarget2: Entity;
                aTarget2 = this.aTarget;
                var hasColl: Bool;
                var rtFlag:Bool = false;
                var rtLimit:Null<Int> = null;
                var rtOwner:Entity = this;
                if (Std.is(aTarget2, en.inter.Door) || Std.is(aTarget2, en.active.EtheralDoorSocle)) {
                    var levelMap: LevelMap;
                    if (this._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = this._level.map;
                    }
                    var cx2: Int;
                    cx2 = aTarget2.cx;
                    var cy2: Int;
                    cy2 = aTarget2.cy;
                    hasColl = levelMap.hasColl(cx2, cy2);
                } else {
                    hasColl = false;
                }
                if (hasColl) {
                    flag = super.sightCheckCase(aTarget2.cx - 1, aTarget2.cy, (null : Null<Int>)) || super.sightCheckCase(aTarget2.cx + 1, aTarget2.cy, (null : Null<Int>));
                } else {
                    var n: Int;
                    n = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var n2: Int;
                    n2 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var n3: Int;
                    n3 = Std.int((aTarget2.cx + aTarget2.xr) * 24.0 / 24.0);
                    var n4: Int;
                    n4 = Std.int(((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5) / 24.0);
                    if (rtLimit != null) {
                        var n5: Int;
                        n5 = n;
                        var n6: Int;
                        n6 = n2;
                        var n7: Int;
                        n7 = n3;
                        var n8: Int;
                        n8 = n4;
                        var levelMap2: LevelMap;
                        if ((this : Entity)._level == null) {
                            levelMap2 = null;
                        } else {
                            levelMap2 = (this : Entity)._level.map;
                        }
                        var levelMap3: LevelMap;
                        var flag2: Bool;
                        if (!(n >= 0 && n < levelMap2.wid && n2 >= 0 && n2 < levelMap2.hei) || levelMap2.hasColl(n, n2) && levelMap2.collisions[n + n2 * levelMap2.wid] & 4 == 0) {
                            if (rtFlag) {
                                if ((this : Entity)._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = (this : Entity)._level.map;
                                }
                                if (n >= 0 && n < levelMap3.wid && n2 >= 0 && n2 < levelMap3.hei) {
                                    if (levelMap3.collisions[n + n2 * levelMap3.wid] & 8 != 0) {
                                        if (levelMap3.hasColl(n, n2 + 1)) {
                                            var rtIndex = n2 - 1;
                                            flag2 = n >= 0 && n < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n + (rtIndex) * levelMap3.wid] & 512 != 0;
                                        } else {
                                            flag2 = true;
                                        }
                                    } else {
                                        flag2 = false;
                                    }
                                } else {
                                    flag2 = false;
                                }
                            } else {
                                flag2 = false;
                            }
                        } else {
                            flag2 = true;
                        }
                        var flag3: Bool;
                        if (!flag2) {
                            var levelMap4: LevelMap;
                            if ((this : Entity)._level == null) {
                                levelMap4 = null;
                            } else {
                                levelMap4 = (this : Entity)._level.map;
                            }
                            var rtLimit2: Int;
                            rtLimit2 = cast(rtLimit, Int);
                            var n9: Int;
                            n9 = n + n2 * levelMap4.wid;
                            if (n9 >= levelMap4.fastSpots.length) {
                                flag3 = false;
                            } else {
                                var fastSpot: SpotFlags;
                                fastSpot = levelMap4.fastSpots[n9];
                                if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag3 = true; } else { flag3 = false; }
                            }
                        } else {
                            flag3 = true;
                        }
                        var flag4: Bool;
                        if (flag3) {
                            var levelMap5: LevelMap;
                            if ((this : Entity)._level == null) {
                                levelMap5 = null;
                            } else {
                                levelMap5 = (this : Entity)._level.map;
                            }
                            var levelMap6: LevelMap;
                            var flag5: Bool;
                            if (!(n3 >= 0 && n3 < levelMap5.wid && n4 >= 0 && n4 < levelMap5.hei) || levelMap5.hasColl(n3, n4) && levelMap5.collisions[n3 + n4 * levelMap5.wid] & 4 == 0) {
                                if (rtFlag) {
                                    if ((this : Entity)._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = (this : Entity)._level.map;
                                    }
                                    if (n3 >= 0 && n3 < levelMap6.wid && n4 >= 0 && n4 < levelMap6.hei) {
                                        if (levelMap6.collisions[n3 + n4 * levelMap6.wid] & 8 != 0) {
                                            if (levelMap6.hasColl(n3, n4 + 1)) {
                                                var rtIndex = n4 - 1;
                                                flag5 = n3 >= 0 && n3 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n3 + (rtIndex) * levelMap6.wid] & 512 != 0;
                                            } else {
                                                flag5 = true;
                                            }
                                        } else {
                                            flag5 = false;
                                        }
                                    } else {
                                        flag5 = false;
                                    }
                                } else {
                                    flag5 = false;
                                }
                            } else {
                                flag5 = true;
                            }
                            var flag6: Bool;
                            if (!flag5) {
                                var levelMap7: LevelMap;
                                if ((this : Entity)._level == null) {
                                    levelMap7 = null;
                                } else {
                                    levelMap7 = (this : Entity)._level.map;
                                }
                                var rtLimit3: Int;
                                rtLimit3 = cast(rtLimit, Int);
                                var n10: Int;
                                n10 = n3 + n4 * levelMap7.wid;
                                if (n10 >= levelMap7.fastSpots.length) {
                                    flag6 = false;
                                } else {
                                    var fastSpot2: SpotFlags;
                                    fastSpot2 = levelMap7.fastSpots[n10];
                                    if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag6 = true; } else { flag6 = false; }
                                }
                            } else {
                                flag6 = true;
                            }
                            flag4 = !flag6;
                        } else {
                            flag4 = true;
                        }
                        if (flag4) {
                            flag = false;
                        } else {
                            var n11: Int;
                            n11 = n4 - n2;
                            var n12: Int;
                            n12 = n3 - n;
                            var n13: Int;
                            n13 = (n11 < 0 ? -n11 : n11);
                            var n14: Int;
                            n14 = (n12 < 0 ? -n12 : n12);
                            var flag7: Bool;
                            flag7 = n13 > n14;
                            if (flag7) {
                                n5 = n2;
                                n6 = n;
                                n7 = n4;
                                n8 = n3;
                            }
                            if (n7 < n5) {
                                var n15: Int;
                                n15 = n5;
                                n5 = n7;
                                n7 = n15;
                                var n16: Int;
                                n16 = n6;
                                n6 = n8;
                                n8 = n16;
                            }
                            var n17: Int;
                            n17 = n7 - n5;
                            var n18: Int;
                            n18 = n8 - n6;
                            var n19: Int;
                            var n20: Int = (n18 < 0 ? -n18 : n18);
                            n19 = Math.floor(n20);
                            var n21: Int;
                            n21 = Math.floor(n17 / 2.0);
                            var n22: Int;
                            n22 = n6;
                            var n23: Int;
                            n23 = (n6 < n8 ? 1 : -1);
                            var flag8: Bool;
                            flag8 = true;
                            if (flag7) {
                                var n24: Int;
                                for (i in n5...(n7 + 1)) {
                                    var levelMap8: LevelMap;
                                    if (rtOwner._level == null) {
                                        levelMap8 = null;
                                    } else {
                                        levelMap8 = rtOwner._level.map;
                                    }
                                    var levelMap9: LevelMap;
                                    var flag9: Bool;
                                    if (!(n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n22 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n22 + i * levelMap8.wid] & 4 == 0) {
                                        if (rtFlag) {
                                            if (rtOwner._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = rtOwner._level.map;
                                            }
                                            if (n22 >= 0 && n22 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                if (levelMap9.collisions[n22 + i * levelMap9.wid] & 8 != 0) {
                                                    if (levelMap9.hasColl(n22, i + 1)) {
                                                        var rtIndex = i - 1;
                                                        flag9 = n22 >= 0 && n22 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n22 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                                    } else {
                                                        flag9 = true;
                                                    }
                                                } else {
                                                    flag9 = false;
                                                }
                                            } else {
                                                flag9 = false;
                                            }
                                        } else {
                                            flag9 = false;
                                        }
                                    } else {
                                        flag9 = true;
                                    }
                                    var flag10: Bool;
                                    if (!flag9) {
                                        var levelMap10: LevelMap;
                                        if (rtOwner._level == null) {
                                            levelMap10 = null;
                                        } else {
                                            levelMap10 = rtOwner._level.map;
                                        }
                                        var rtLimit4: Int;
                                        rtLimit4 = cast(rtLimit, Int);
                                        var wid4: Int;
                                        var n25: Int;
                                        n25 = n22 + i * levelMap10.wid;
                                        if (n25 >= levelMap10.fastSpots.length) {
                                            flag10 = false;
                                        } else {
                                            var fastSpot3: SpotFlags;
                                            fastSpot3 = levelMap10.fastSpots[n25];
                                            if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag10 = true; } else { flag10 = false; }
                                        }
                                    } else {
                                        flag10 = true;
                                    }
                                    if (!flag10) {
                                        flag8 = false;
                                        break;
                                    }
                                    n21 -= n19;
                                    if (n21 < 0) {
                                        n22 += n23;
                                        n21 += n17;
                                    }
                                }
                            } else {
                                var n26: Int;
                                for (i2 in n5...(n7 + 1)) {
                                    var levelMap11: LevelMap;
                                    if (rtOwner._level == null) {
                                        levelMap11 = null;
                                    } else {
                                        levelMap11 = rtOwner._level.map;
                                    }
                                    var levelMap12: LevelMap;
                                    var flag11: Bool;
                                    if (!(i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei ? levelMap11.collisions[i2 + n22 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n22 * levelMap11.wid] & 4 == 0) {
                                        if (rtFlag) {
                                            if (rtOwner._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = rtOwner._level.map;
                                            }
                                            if (i2 >= 0 && i2 < levelMap12.wid && n22 >= 0 && n22 < levelMap12.hei) {
                                                if (levelMap12.collisions[i2 + n22 * levelMap12.wid] & 8 != 0) {
                                                    if (levelMap12.hasColl(i2, n22 + 1)) {
                                                        var rtIndex = n22 - 1;
                                                        flag11 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                    } else {
                                                        flag11 = true;
                                                    }
                                                } else {
                                                    flag11 = false;
                                                }
                                            } else {
                                                flag11 = false;
                                            }
                                        } else {
                                            flag11 = false;
                                        }
                                    } else {
                                        flag11 = true;
                                    }
                                    var flag12: Bool;
                                    if (!flag11) {
                                        var levelMap13: LevelMap;
                                        if (rtOwner._level == null) {
                                            levelMap13 = null;
                                        } else {
                                            levelMap13 = rtOwner._level.map;
                                        }
                                        var rtLimit5: Int;
                                        rtLimit5 = cast(rtLimit, Int);
                                        var wid7: Int;
                                        var n27: Int;
                                        n27 = i2 + n22 * levelMap13.wid;
                                        if (n27 >= levelMap13.fastSpots.length) {
                                            flag12 = false;
                                        } else {
                                            var fastSpot4: SpotFlags;
                                            fastSpot4 = levelMap13.fastSpots[n27];
                                            if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag12 = true; } else { flag12 = false; }
                                        }
                                    } else {
                                        flag12 = true;
                                    }
                                    if (!flag12) {
                                        flag8 = false;
                                        break;
                                    }
                                    n21 -= n19;
                                    if (n21 < 0) {
                                        n22 += n23;
                                        n21 += n17;
                                    }
                                }
                            }
                            flag = flag8;
                        }
                    } else {
                        var n28: Int;
                        n28 = n;
                        var n29: Int;
                        n29 = n2;
                        var n30: Int;
                        n30 = n3;
                        var n31: Int;
                        n31 = n4;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
                        if (rtFlag) {
                            isPositionEmptyWithoutOneWay = this.isPositionEmptyWithoutOneWay;
                        } else {
                            isPositionEmptyWithoutOneWay = this.isPositionEmpty;
                        }
                        if (!(isPositionEmptyWithoutOneWay(n, n2) && isPositionEmptyWithoutOneWay(n3, n4))) {
                            flag = false;
                        } else {
                            var n32: Int;
                            n32 = n4 - n2;
                            var n33: Int;
                            n33 = n3 - n;
                            var n34: Int;
                            n34 = (n32 < 0 ? -n32 : n32);
                            var n35: Int;
                            n35 = (n33 < 0 ? -n33 : n33);
                            var flag13: Bool;
                            flag13 = n34 > n35;
                            if (flag13) {
                                n28 = n2;
                                n29 = n;
                                n30 = n4;
                                n31 = n3;
                            }
                            if (n30 < n28) {
                                var n36: Int;
                                n36 = n28;
                                n28 = n30;
                                n30 = n36;
                                var n37: Int;
                                n37 = n29;
                                n29 = n31;
                                n31 = n37;
                            }
                            var n38: Int;
                            n38 = n30 - n28;
                            var n39: Int;
                            n39 = n31 - n29;
                            var n40: Int;
                            var n41: Int = (n39 < 0 ? -n39 : n39);
                            n40 = Math.floor(n41);
                            var n42: Int;
                            n42 = Math.floor(n38 / 2.0);
                            var n43: Int;
                            n43 = n29;
                            var n44: Int;
                            n44 = (n29 < n31 ? 1 : -1);
                            var flag14: Bool;
                            flag14 = true;
                            if (flag13) {
                                var n45: Int;
                                for (i3 in n28...(n30 + 1)) {
                                    if (!isPositionEmptyWithoutOneWay(n43, i3)) {
                                        flag14 = false;
                                        break;
                                    }
                                    n42 -= n40;
                                    if (n42 < 0) {
                                        n43 += n44;
                                        n42 += n38;
                                    }
                                }
                            } else {
                                var n46: Int;
                                for (i4 in n28...(n30 + 1)) {
                                    if (!isPositionEmptyWithoutOneWay(i4, n43)) {
                                        flag14 = false;
                                        break;
                                    }
                                    n42 -= n40;
                                    if (n42 < 0) {
                                        n43 += n44;
                                        n42 += n38;
                                    }
                                }
                            }
                            flag = flag14;
                        }
                    }
                }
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
            var value5: Float;
            if (aTarget6 == null) {
                value5 = 99999.0;
            } else {
                var value6: Float;
                if (aTarget6 == null) {
                    value6 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var value7: Float;
                    value7 = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                    var value8: Float;
                    value8 = this.cy + this.yr - roundtripScale * this.hei - (aTarget6.cy + aTarget6.yr - roundtripScale * aTarget6.hei);
                    value6 = value7 * value7 + value8 * value8;
                }
                value5 = Math.sqrt(value6);
            }
            if (value5 <= 6.0) {
                super.lookAtDelayed(this.aTarget);
                this.move.stop();
                var aTarget7: Entity;
                aTarget7 = this.aTarget;
                var value9: Float;
                if (aTarget7 == null) {
                    value9 = 99999.0;
                } else {
                    var value10: Float;
                    if (aTarget7 == null) {
                        value10 = 99999.0;
                    } else {
                        var roundtripScale:Float = 0.020833333333333332;
                        var value11: Float;
                        value11 = this.cx + this.xr - (aTarget7.cx + aTarget7.xr);
                        var value12: Float;
                        value12 = this.cy + this.yr - roundtripScale * this.hei - (aTarget7.cy + aTarget7.yr - roundtripScale * aTarget7.hei);
                        value10 = value11 * value11 + value12 * value12;
                    }
                    value9 = Math.sqrt(value10);
                }
                var flag15: Bool;
                if (value9 <= 9.0) {
                    var aTarget8: Entity;
                    aTarget8 = this.aTarget;
                    var dir3: Int;
                    dir3 = this.dir;
                    var dir4: Int = (aTarget8 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget8.cx + aTarget8.xr) * 24.0 ? -1 : 1));
                    flag15 = dir3 == dir4;
                } else {
                    flag15 = false;
                }
                var flag16: Bool;
                if (flag15) {
                    var n47: Int;
                    n47 = -this.dir;
                    var value13: Float;
                    if (super.get_pf() == null) {
                        value13 = 0.0;
                    } else {
                        var value14: Float;
                        value14 = this.cx + this.xr;
                        var left: Int;
                        if (n47 == -1) {
                            left = super.get_pf().left;
                        } else {
                            var pf2: Platform;
                            pf2 = super.get_pf();
                            left = pf2.left + pf2.wid - 1 + 1;
                        }
                        var value15: Float;
                        value15 = value14 - left;
                        value13 = (value15 < 0.0 ? -value15 : value15);
                    }
                    flag16 = value13 >= 2.0;
                } else {
                    flag16 = false;
                }
                if (flag16 && super.getOldSkill("jumpBack").isReady()) {
                    super.getOldSkill("jumpBack").prepare(null);
                }
            } else {
                this.move.goto(this.aTarget.cx, this.aTarget.cy);
            }
        } else {
            var value16: Float = this.cx - this.aTarget.cx;
            if ((value16 < 0.0 ? -value16 : value16) <= 4.0) {
                this.move.stop();
            } else {
                var aTarget9: Entity;
                aTarget9 = this.aTarget;
                var dir5: Int = (aTarget9 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget9.cx + aTarget9.xr) * 24.0 ? -1 : 1));
                var value17: Float;
                if (super.get_pf() == null) {
                    value17 = 0.0;
                } else {
                    var value18: Float;
                    value18 = this.cx + this.xr;
                    var left2: Int;
                    if (dir5 == -1) {
                        left2 = super.get_pf().left;
                    } else {
                        var pf3: Platform;
                        pf3 = super.get_pf();
                        left2 = pf3.left + pf3.wid - 1 + 1;
                    }
                    var value19: Float;
                    value19 = value18 - left2;
                    value17 = (value19 < 0.0 ? -value19 : value19);
                }
                if (value17 <= 1.0) {
                    super.lookAtDelayed(this.aTarget);
                } else {
                    var move3: tool.AutoMove;
                    move3 = this.move;
                    var pf4: Platform;
                    pf4 = super.get_pf();
                    var aTarget10: Entity;
                    aTarget10 = this.aTarget;
                    move3.goto(((aTarget10 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget10.cx + aTarget10.xr) * 24.0 ? -1 : 1)) == -1 ? pf4.left : pf4.left + pf4.wid - 1), super.get_pf().walkY);
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Hammer.__eclids;
    }
}
