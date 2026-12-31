// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;

class Shield extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Shield {
        var e: en.mob.Shield = new en.mob.Shield(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [49641, 32068, 38538];

    @:s public var shieldDir: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Shield", dmgTier, lifeTier);
        this.hei = 43.2;
        this.radius = 24.0;
        this.baseWeight = 10.0;
        super.setAffectS(96, 99999.0, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), null);
        this.shieldDir = this.dir;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/zombieShield.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/zombieShield_n.png", hxd.res.Image) : hxd.res.Image)));
        super.setGlowColor(16744448, 16711680, null, null);
        var spr: HSprite = this.spr;
        var scaleX: Float = 0.9 + Math.random() * 0.09999999999999998;
        spr.scaleX = scaleX;
        spr.scaleY = scaleX;
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("fall", 3, null, function(): Bool {
        var flag: Bool;
        var get2: LevelMap;
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        if (this._level != null) {
            get2 = this._level == null ? null : this._level.map;
            if (get2 != null) {
                levelMap = this._level == null ? null : this._level.map;
                if (levelMap.hasColl(this.cx, this.cy + 1)) {
                    levelMap2 = this._level == null ? null : this._level.map;
                    if (this.yr >= levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap3 = this._level == null ? null : this._level.map;
                            flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap3 = this._level == null ? null : this._level.map;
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
            return false;
        }
        return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
    });
        this.spr.get_anim().registerStateAnim("land", 2, null, function(): Bool {
        var flag: Bool;
        var get2: LevelMap;
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        if (this._level != null) {
            get2 = this._level == null ? null : this._level.map;
            if (get2 != null) {
                levelMap = this._level == null ? null : this._level.map;
                if (levelMap.hasColl(this.cx, this.cy + 1)) {
                    levelMap2 = this._level == null ? null : this._level.map;
                    if (this.yr >= levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap3 = this._level == null ? null : this._level.map;
                            flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap3 = this._level == null ? null : this._level.map;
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
        var flag: Bool;
        var flag2: Bool;
        var get2: LevelMap;
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        if (this._level != null) {
            get2 = this._level == null ? null : this._level.map;
            if (get2 != null) {
                levelMap = this._level == null ? null : this._level.map;
                if (levelMap.hasColl(this.cx, this.cy + 1)) {
                    levelMap2 = this._level == null ? null : this._level.map;
                    if (this.yr >= levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap3 = this._level == null ? null : this._level.map;
                            flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap3 = this._level == null ? null : this._level.map;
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
            flag2 = (this.dx < 0.0 ? -this.dx : this.dx) >= 0.03;
        } else {
            flag2 = false;
        }
        if (flag2 && !this.isUnconscious() && !this.moveBlocked()) {
            return !this.aiLocked();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        var anim: AnimManager = this.spr.get_anim();
        var value = ["land"];
        var list: Array<String> = ["idle", "walk"];
        for (item in value) {
            for (item2 in list) {
                anim.registerTransition(item, item2, "rise", 1.0, false, null);
            }
        }
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("dash");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(cast(inf.props.distance, Float), 4.0, null, null, null);
        atk.dynOnChargeStart = function(): Void { atk.playChargeSfx(null, null); };
        atk.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 16711680); };
        atk.canUseOn = function(e: Entity): Bool {
        var levelMap: LevelMap;
        var arg0Cx2: Int;
        var arg0Cy: Int;
        var collision: Int;
        if (this.hasPlatformUntil(e.cx)) {
            if (this._level != null) {
                if ((this._level == null ? null : this._level.map) != null) {
                    if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                        if ((this.yr : Float) >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            return true;
                        }
                    }
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap = null;
                        } else {
                            levelMap = this._level.map;
                        }
                    } else {
                        return false;
                    }
                    arg0Cx2 = this.cx;
                    arg0Cy = this.cy;
                    if (arg0Cx2 >= 0 && arg0Cx2 < levelMap.wid && arg0Cy >= 0 && arg0Cy < levelMap.hei) {
                        collision = levelMap.collisions[arg0Cx2 + arg0Cy * levelMap.wid];
                    } else {
                        return false;
                    }
                    return collision & 512 != 0;
                }
            }
            return false;
        }
        return false;
    };
        atk.dynOnAttackAnim = function(): Void {
            this.spr.get_anim().play("atk", null, null);
        };
        atk.dynOnChargeComplete = () -> {
        var yr2: Float;
        var levelMap2: LevelMap;
        var cx3: Int;
        var cy2: Int;
        var value: Float;
        var levelMap3: LevelMap;
        var n: Int;
        var n2: Int;
        var flag: Bool;
        if ((this._level != null) && ((this._level == null ? null : this._level.map) != null)) {
            flag = (this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({
                var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                var slopeX: Int = this.cx;
                var slopeY: Int = this.cy;
                slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
            });
        } else {
            flag = false;
        }
        if (!flag) {
            return;
        }
        this.cd._setF(1170210816, 0.5 * this.cd.baseFps, false);
        this.get_mvWalk().hJump(this.dir * cast(inf.props.distance, Float), 0.0, 3.0, false);
        var get3: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(1170210816);
        this.lockAiS((get3 == null ? 0.0 : get3.frames) / this.cd.baseFps + cast(inf.props.duration, Float));
        atk.playReleaseSfx(null, null);
        return;
    };
    }

    public function hasPlatformUntil(tx: Int): Bool {
        var x: Int = this.cx;
        while (x != tx) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var cy2: Int = this.cy;
            if (levelMap.hasColl(x, cy2)) {
                return false;
            }
            var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
            var n: Int;
            n = this.cy + 1;
            if (!(levelMap2.hasColl(x, n))) {
                return false;
            }
            x += (tx < this.cx ? -1 : 1);
        }
        return true;
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        super.applyAttackResult(a);
        if (a.hitResult == HitResult.Block) {
            if (!this.cd._hasSetF(515899392, 0.2 * this.cd.baseFps, false)) {
                this._level.fx.hitLines((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 16777215, null);
            }
            if (!a.hasTag(18) && (a.source == null || !Std.is(a.source, en.Hero) || a.carrier != null || a.hasTag(14) || a.hasTag(29)) || a.hasTag(22)) {
                if (!this.elite) {
                    super.lockAiS(0.5);
                }
            } else {
                var value: Null<Float>;
                value = 0.1;
                if (value == null) {
                    value = 0.35;
                }
                this._level.fx.customMask(2142719, cast(value, Float), 0.04, 0.1, 0.15000000000000002, null);
                a.source.bump(-a.source.dir * 0.1, -0.3, null);
                a.source.setAffectS(8, 0.25);
            }
        }
    }

    public override function contactAttack(e: Entity): Void {
        if (super.isFacing(e)) {
            this.ccRepel(e);
        } else {
            super.contactAttack(e);
        }
    }

    public function ccRepel(e: Entity): Void {
        e.removeAllAffects(3);
        e.cancelVelocities();
        e.bump(-e.dir * 0.3, 0.0, null);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(591396864, 0.5 * this.cd.baseFps, false);
    }

    public override function onStep(): Void {
        super.onStep();
        if (this.cd.fastCheck.exists(1170210816) && super.canApplyRepelling()) {
            if (this.affects[8].length <= 0) {
                for (e in this._level.entities) {
                    if (e.life > 0 && !e.destroyed && e.canBeHitBy(this) && (Std.is(e, en.Hero) || Std.is(e, pow.PolloPower) || Std.is(e, en.Active)) && e._team != this._team) {
                        var value: Float;
                        if (e == null) {
                            value = 99999.0;
                        } else {
                            var value2: Float;
                            value2 = this.cx + this.xr - (e.cx + e.xr);
                            var value3: Float;
                            value3 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                            value = value2 * value2 + value3 * value3;
                        }
                        if (value <= 4.0 && (this.dir == 1 && (this.cx + this.xr) * 24.0 + this.dir * 5 < (e.cx + e.xr) * 24.0 || this.dir == -1 && (e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 + this.dir * 5)) {
                            var atk: tool.atk.AttackData;
                            atk = tool.atk.AttackUtils.createFromMob(this, super.getOldSkillInfos("dash").power, null);
                            tool.atk.AttackUtils.hit(atk, e);
                            if (atk.hitResult != HitResult.Miss) {
                                super.get_mvWalk().cancelJump();
                                this.bdx = this.dx = 0.0;
                                super.bump(-this.dir * 0.1, -0.2, null);
                                var cd2: tool.Cooldown;
                                cd2 = this.cd;
                                cd2._setF(591396864, 0.5 * this.cd.baseFps, false);
                                e.cancelVelocities();
                                var value4: Float;
                                value4 = this.dir * 0.6;
                                var value5: Float;
                                value5 = (atk.isSuccess() ? 1.0 : 0.3);
                                e.bump(value4 * value5, -0.1, null);
                                if (atk.isSuccess()) {
                                    var propsStunTime: Float;
                                    propsStunTime = cast(super.getOldSkillInfos("dash").props.stunTime, Float);
                                    e.setAffectS(8, propsStunTime);
                                }
                                var cd3: tool.Cooldown;
                                cd3 = this.cd;
                                cd3._unsetK(1170210816);
                            }
                        }
                    }
                }
                return;
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var dir: Int = (this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab ? this.dir : -this.dir);
        this.shieldDir = dir;
        if (this.cd.fastCheck.exists(1170210816)) {
            this._level.fx.tailLine(this, 16711680, 1.0, 2.0, null);
        }
    }

    public override function behaviourAi(): Void {
        var flag: Bool;
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            var groundMap: LevelMap = (this._level == null ? null : this._level.map);
            var groundX: Int = this.cx;
            var groundY: Int = this.cy + 1;
            if (!(groundMap.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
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
            if (super.lookAtDelayed(this.aTarget)) {
                if (super.get_pf() != this.aTarget.get_pf()) {
                    var value: Float;
                    value = this.cx - this.aTarget.cx;
                    if ((value < 0.0 ? -value : value) <= 1.0) {
                        this.move.stop();
                    } else {
                        var minDist: Int;
                        minDist = 3;
                        var aTarget3: Entity;
                        aTarget3 = this.aTarget;
                        var dir: Int = (aTarget3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1));
                        var value2: Float;
                        if (super.get_pf() == null) {
                            value2 = 0.0;
                        } else {
                            var value3: Float;
                            value3 = this.cx + this.xr;
                            var left: Int;
                            if (dir == -1) {
                                left = super.get_pf().left;
                            } else {
                                var pf: Platform;
                                pf = super.get_pf();
                                left = pf.left + pf.wid - 1 + 1;
                            }
                            var value4: Float;
                            value4 = value3 - left;
                            value2 = (value4 < 0.0 ? -value4 : value4);
                        }
                        var d: Int;
                        d = Std.int(value2);
                        if (d < minDist && !this.cd._hasSetF(2136997888, 1.2 * this.cd.baseFps, false) && !super.hasSkillCharging()) {
                            var mvWalk: tool.mv.MobWalk;
                            mvWalk = super.get_mvWalk();
                            var aTarget2: Entity;
                            aTarget2 = this.aTarget;
                            mvWalk.hJump(-(aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1)) * (minDist - d), 0.2, 0.8, false);
                        } else {
                            if (minDist < d) {
                                var move: tool.AutoMove;
                                move = this.move;
                                var pf2: Platform;
                                pf2 = super.get_pf();
                                var aTarget4: Entity;
                                aTarget4 = this.aTarget;
                                var minDist2: Null<Int>;
                                minDist2 = minDist;
                                if (minDist2 == null) {
                                    minDist2 = 0;
                                }
                                move.goto(((aTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1)) == -1 ? pf2.left + cast(minDist2, Int) : pf2.left + pf2.wid - 1 - cast(minDist2, Int)), super.get_pf().walkY);
                            }
                        }
                    }
                } else {
                    var aTarget5: Entity;
                    aTarget5 = this.aTarget;
                    var value5: Float;
                    if (aTarget5 == null) {
                        value5 = 99999.0;
                    } else {
                        var roundtripScale:Float = 0.020833333333333332;
                        var value6: Float;
                        value6 = this.cx + this.xr - (aTarget5.cx + aTarget5.xr);
                        var value7: Float;
                        value7 = this.cy + this.yr - roundtripScale * this.hei - (aTarget5.cy + aTarget5.yr - roundtripScale * aTarget5.hei);
                        value5 = value6 * value6 + value7 * value7;
                    }
                    if (value5 <= 25.0) {
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var value8: Float;
                        value8 = 1.2 * this.cd.baseFps;
                        var flag2: Bool;
                        if (cd3.fastCheck.exists(2136997888)) {
                            flag2 = true;
                        } else {
                            cd3._setF(2136997888, value8, false);
                            flag2 = false;
                        }
                        if (!flag2 && !super.hasSkillCharging()) {
                            super.lockAiS(0.2);
                            super.get_mvWalk().hJump(-this.dir * 2, 0.2, 0.8, false);
                        }
                    } else {
                        var aTarget6: Entity;
                        aTarget6 = this.aTarget;
                        var value9: Float;
                        if (aTarget6 == null) {
                            value9 = 99999.0;
                        } else {
                            var roundtripScale:Float = 0.020833333333333332;
                            var value10: Float;
                            value10 = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                            var value11: Float;
                            value11 = this.cy + this.yr - roundtripScale * this.hei - (aTarget6.cy + aTarget6.yr - roundtripScale * aTarget6.hei);
                            value9 = value10 * value10 + value11 * value11;
                        }
                        if (value9 >= 49.0) {
                            this.move.goto(this.aTarget.cx, this.aTarget.cy);
                        } else {
                            this.move.stop();
                        }
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Shield.__eclids;
    }
}
