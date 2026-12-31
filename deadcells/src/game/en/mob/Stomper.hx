// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import tool.Cooldown.__ClosureCtx_14200;

class Stomper extends en.Mob {
    public static var __eclids: Array<Int> = [36422, 32068, 38538];

    @:s public var stomp: tool.CPoint;
    @:s public var stompTcx: Int;
    public var jumpInf: Rows.MobSkillRow;
    public var teleJump: tool.skill.mobSkill.TeleJump;
    @:s public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;
    @:s public var useIdleA: Bool = true;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Stomper", dmgTier, lifeTier);
        this.hei = 72.0;
        this.radius = this.hei * 0.5;
        super.setAffectResist(8, 1.0);
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Stomper {
        var e: en.mob.Stomper = new en.mob.Stomper(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
    super.initGfx();
    var get4: SpriteLib = Assets.lib.get("atlas/stomper.atlas");
    var loader: hxd.res.Loader = hxd.Res.get_loader();
    super.initSprite(get4, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/stomper0_n.png", hxd.res.Image) : hxd.res.Image)));
    this.spr.get_anim().registerStateAnim("jumpLoop", 20, null, function(): Bool {
        var frames: Float;
        var flag: Bool;
        if (this.cd.fastCheck.exists(1226833920)) {
            var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(1226833920);
            if (get2 == null) {
                frames = 0.0;
            } else {
                frames = get2.frames;
            }
            flag = frames / this.cd.baseFps > 0.1;
        } else {
            flag = false;
        }
        if (!flag) {
            var frames2: Float;
            if (this.cd.fastCheck.exists(73400320)) {
                var get3: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(73400320);
                if (get3 == null) {
                    frames2 = 0.0;
                } else {
                    frames2 = get3.frames;
                }
            } else {
                return false;
            }
            return frames2 / this.cd.baseFps >= 0.1;
        }
        return true;
    });
    this.spr.get_anim().registerStateAnim("land", 12, null, function(): Bool {
        var flag2: Bool;
        var levelMap: LevelMap;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag2 = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap = (this._level == null ? null : this._level.map);
                        flag2 = this.cx >= 0 && this.cx < levelMap.wid && this.cy >= 0 && this.cy < levelMap.hei && levelMap.collisions[this.cx + this.cy * levelMap.wid] & 512 != 0;
                    } else {
                        flag2 = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    levelMap = (this._level == null ? null : this._level.map);
                    flag2 = this.cx >= 0 && this.cx < levelMap.wid && this.cy >= 0 && this.cy < levelMap.hei && levelMap.collisions[this.cx + this.cy * levelMap.wid] & 512 != 0;
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = false;
            }
        } else {
            flag2 = false;
        }
        if (flag2) {
            return this.cd.fastCheck.exists(2086666240);
        }
        return false;
    });
    this.spr.get_anim().registerStateAnim("jumpLoop", 11, null, function(): Bool {
        var flag2: Bool;
        var levelMap: LevelMap;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag2 = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap = (this._level == null ? null : this._level.map);
                        flag2 = this.cx >= 0 && this.cx < levelMap.wid && this.cy >= 0 && this.cy < levelMap.hei && levelMap.collisions[this.cx + this.cy * levelMap.wid] & 512 != 0;
                    } else {
                        flag2 = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    levelMap = (this._level == null ? null : this._level.map);
                    flag2 = this.cx >= 0 && this.cx < levelMap.wid && this.cy >= 0 && this.cy < levelMap.hei && levelMap.collisions[this.cx + this.cy * levelMap.wid] & 512 != 0;
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = false;
            }
        } else {
            flag2 = false;
        }
        if (!flag2) {
            return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
        }
        return false;
    });
    this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
    this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var flag2: Bool;
        var levelMap: LevelMap;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag2 = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap = (this._level == null ? null : this._level.map);
                        flag2 = this.cx >= 0 && this.cx < levelMap.wid && this.cy >= 0 && this.cy < levelMap.hei && levelMap.collisions[this.cx + this.cy * levelMap.wid] & 512 != 0;
                    } else {
                        flag2 = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    levelMap = (this._level == null ? null : this._level.map);
                    flag2 = this.cx >= 0 && this.cx < levelMap.wid && this.cy >= 0 && this.cy < levelMap.hei && levelMap.collisions[this.cx + this.cy * levelMap.wid] & 512 != 0;
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = false;
            }
        } else {
            flag2 = false;
        }
        if (flag2) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
    this.spr.get_anim().registerStateAnim("walk", 3, null, this.isWalking);
    this.spr.get_anim().registerStateAnim("idleB", 2, 1.5, function(): Bool {
        if (this.cd.fastCheck.exists(-2067791872)) {
            return !this.useIdleA;
        }
        return false;
    });
    this.spr.get_anim().registerStateAnim("idleA", 1, 1.5, function(): Bool {
        if (this.cd.fastCheck.exists(-2067791872)) {
            return this.useIdleA;
        }
        return false;
    });
    this.spr.get_anim().registerStateAnim("idle", 0, null, null);
    this.spr.get_anim().registerTransition("atk", "*", "atkIdle", null, null, null);
    this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
    this.spr.get_anim().registerTransition("idle", "atkLoad", "idleAtkLoad", cast 2, null, null);
    this.spr.get_anim().registerTransition("idle", "jumpLoad", "idleJumpLoad", cast 1, null, null);
    this.spr.get_anim().registerTransition("jumpLoop", "idle", "jumpLoopIdle", cast 2, null, null);
    this.spr.get_anim().registerTransition("walk", "atkLoad", "idleAtkLoad", cast 2, null, null);
    this.spr.get_anim().registerTransition("stun", "idle", "stunIlde", null, null, null);
    this.sprScaleX = this.sprScaleY = 0.75;
    this.stomp = new tool.CPoint(0, 0);
    this.stompTcx = -1;
}

    public override function canBeHitBy(by: Entity): Bool {
        if (super.canBeHitBy(by)) {
            return !this.cd.fastCheck.exists(73400320);
        }
        return false;
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        super.applyAttackResult(a);
        if (a.hitResult == HitResult.Block) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(-2065694720, 0.1 * this.cd.baseFps, false);
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        var count: Int = 0;
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("cc");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.canUse = function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        var n2: Int;
        var n3: Int;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (flag) {
            return !this.cd.fastCheck.exists(1226833920);
        }
        return false;
    };
        atk.addFrontRect(inf.radius, 4.0, null, null, null);
        atk.dynOnChargeStart = function(): Void {
            if (atk.data == null) {
                count = cast(inf.props.count, Int);
            } else {
                var this2: en.mob.Stomper = this;
                var dir3: Int = (this2.dir * -1 >= 0 ? 1 : -1);
                if (this2.onDirChange != null && this2.dir != dir3) {
                    this2.onDirChange(dir3);
                }
                @:bypassAccessor this2.dir = dir3;
            }
            var loop: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
            if (!loop.destroyed && loop.stack.length > 0) {
                loop.stack[loop.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
            }
            atk.playChargeSfx(null, null);
            var tcx: Int = this.getStompTcx(cast(inf.props.distance, Float));
            var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
            var y: Int = levelMap5.getGroundY(this.cx, this.cy);
            var d: Float = inf.charge;
            var propsMove: Float = cast(inf.props.move, Float);
            var n4: Int = this.cx + this.dir * Std.int(propsMove) - tcx;
            var dist: Int = (n4 < 0 ? -n4 : n4);
            for (dx in 0...dist) {
                var inf2: Rows.MobSkillRow;
                inf2 = inf;
                var props: Rows.MobSkillRowProps;
                props = inf2.props;
                var propsMove2: Float;
                propsMove2 = cast(props.move, Float);
                var this3: en.mob.Stomper;
                this3 = this;
                var level2: pr.Level;
                level2 = this3._level;
                var fx2: Fx;
                fx2 = this3._level.fx;
                var n5: Int;
                n5 = this.cx + this.dir * Std.int(propsMove2);
                var this4: en.mob.Stomper;
                this4 = this;
                var dir: Int;
                dir = this4.dir;
                fx2.groundAreaAnnounce((n5 + dx * dir + 0.5) * 24.0, (y + 1) * 24, 8445153, dx / (dist - 1), inf.charge);
            }
        };
        atk.dynOnAttackAnim = () -> {
        var value2: Float;
        var value3: Float;
        var left: Int;
        var pf: Platform;
        var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        atk.playReleaseSfx(null, null);
        var value4: Float = cast(inf.props.bump, Float) * this.dir;
        var life: Int = this.life;
        if (life > 0 && !this.destroyed) {
            var n2: Int = (value4 > 0.0 ? 1 : -1);
            var value5: Float = 0.5 + (this.dx + this.bdx + (value4 < 0.0 ? -value4 : value4)) * 5.0;
            if (this.get_pf() == null) {
                value2 = 0.0;
            } else {
                value3 = this.cx + this.xr;
                if (n2 == -1) {
                    left = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var value6: Float = value3 - left;
                value2 = (value6 < 0.0 ? -value6 : value6);
            }
            if (value5 < value2) {
                this.bump(value4, 0.0, true);
            }
        }
        return;
    };
        atk.dynOnExecute = function(value7: Float): Void {
            this._level.viewport.shakeS(0.2, 0.5, 1.0);
            var stomp: tool.CPoint = this.stomp;
            var propsMove: Float = cast(inf.props.move, Float);
            var cx: Int = this.cx + this.dir * Std.int(propsMove);
            var levelMap6: LevelMap = (this._level == null ? null : this._level.map);
            var groundY: Int = levelMap6.getGroundY(this.cx, this.cy);
            stomp.cx = cx;
            stomp.cy = groundY;
            this.stompTcx = this.getStompTcx(cast(inf.props.distance, Float));
            if (--count > 0) {
                atk.resetCoolDown();
                var oldSkill: OldSkill = this.getOldSkill("cc");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "cc";
                }
                var downcast: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
                this.queueAttack(downcast, false, 1);
            }
        };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("jump");
        this.jumpInf = inf1;
        var s: OldSkill = super.createOldSkill(inf1.id, null);
        s.setTimers(inf1.charge, inf1.coolDown, null);
        s.useSoundsFromMob(inf1);
        s.dynOnChargeStart = () -> {
        var loop: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
        }
        s.playChargeSfx(null, null);
        return;
    };
        s.dynOnAttackAnim = () -> {};
        s.dynOnExecute = (inf) -> {
        var value: Float;
        var d: Float;
        var propsDistance: Float = cast(inf1.props.distance, Float);
        if (this.aTarget == null) {
            value = 999.0;
        } else {
            var n6: Int = this.cx - this.aTarget.cx;
            value = (n6 < 0 ? -n6 : n6) - 2;
        }
        if (propsDistance < value) {
            d = propsDistance;
        } else {
            d = value;
        }
        this.get_mvWalk().hJump(this.dir * d, cast(inf1.props.height, Float), cast(inf1.props.speed, Float), false);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1226833920, 99999.0 * this.cd.baseFps, false);
        this.spr.get_anim().stopWithStateAnims();
        s.playReleaseSfx(null, null);
        return;
    };
        this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(this.jumpData);
        this.teleJump.listAlikes = function(): Array<Entity> {
        var result: Array<Entity> = ([] : Array<Entity>);
        for (levelMap3 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 36422) : Array<en.mob.Stomper>)) {
            result.push(levelMap3);
        }
        return result;
    };
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        if (this.cd.fastCheck.exists(1226833920)) {
            this._level.viewport.bumpAng(1.57, cast 2);
            this._level.viewport.shakeS(0.0, 0.3, 1.0);
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(1226833920);
            super.getOldSkill("jump").playHitSfx(null, null);
            var t: Float = this.jumpInf.lockAiAfter;
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(-2063597568, t * this.cd.baseFps, false);
            super.lockAiS(t);
        }
    }

    public function getStompTcx(maxDist: Float): Int {
        var cx2: Int = this.cx;
        var dir: Int = this.dir;
        var value: Float;
        if (super.get_pf() == null) {
            value = 0.0;
        } else {
            var value2: Float = this.cx + this.xr;
            var left: Int;
            if (dir == -1) {
                left = super.get_pf().left;
            } else {
                var pf: Platform;
                pf = super.get_pf();
                left = pf.left + pf.wid - 1 + 1;
            }
            var value3: Float = value2 - left;
            value = (value3 < 0.0 ? -value3 : value3);
        }
        var value4: Float = (value < maxDist ? value : maxDist);
        return cx2 + Std.int(value4 * this.dir);
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (e.canBeHitBy(this) && super.isOpponent(e) && this.cd.fastCheck.exists(1226833920) && !e.cd.fastCheck.exists(-2061500416)) {
            if (e.affects[3].length <= 0 && !Std.is(e, en.Interactive)) {
                var eCd: tool.Cooldown;
                eCd = e.cd;
                eCd._setF(-2061500416, cast(this.jumpInf.props.effectCD, Float) * e.cd.baseFps, false);
                e.setAffectS(8, cast(this.jumpInf.props.stunTime, Float));
                e.bump(this.dir * cast(this.jumpInf.props.bump, Float), -0.1, null);
            }
        }
    }

    public override function behaviourAi(): Void {
        if (this.cd.fastCheck.exists(73400320)) {
            return;
        }
        if (this.aTarget == null || !this.aTarget.canBeDetected()) {
            this.behaviour_platformPatrol();
        } else {
            var flag: Bool;
            if (!super.hasSkillCharging()) {
                if (this._level != null && (this._level == null ? null : this._level.map) != null) {
                    var groundMap3: LevelMap = (this._level == null ? null : this._level.map);
                    var groundX: Int = this.cx;
                    var groundY: Int = this.cy + 1;
                    if (!(groundMap3.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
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
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag && this.queuedOldSkill == null && this.aTarget.get_pf() == super.get_pf()) {
                var aTarget2: Entity = this.aTarget;
                var hasColl: Bool;
                var rtFlag:Bool = false;
                var rtLimit:Null<Int> = null;
                var rtOwner:Entity = this;
                if (Std.is(aTarget2, en.inter.Door) || Std.is(aTarget2, en.active.EtheralDoorSocle)) {
                    var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                    var cx3: Int = aTarget2.cx;
                    var cy2: Int = aTarget2.cy;
                    hasColl = levelMap.hasColl(cx3, cy2);
                } else {
                    hasColl = false;
                }
                if (hasColl) {
                    flag2 = super.sightCheckCase(aTarget2.cx - 1, aTarget2.cy, (null : Null<Int>)) || super.sightCheckCase(aTarget2.cx + 1, aTarget2.cy, (null : Null<Int>));
                } else {
                    var n: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var n2: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var n3: Int = Std.int((aTarget2.cx + aTarget2.xr) * 24.0 / 24.0);
                    var n4: Int = Std.int(((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5) / 24.0);
                    if (rtLimit != null) {
                        var n5: Int = n;
                        var n6: Int = n2;
                        var n7: Int = n3;
                        var n8: Int = n4;
                        var levelMap2: LevelMap;
                        if ((this : Entity)._level == null) {
                            levelMap2 = null;
                        } else {
                            levelMap2 = (this : Entity)._level.map;
                        }
                        var levelMap3: LevelMap;
                        var flag3: Bool;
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
                                            flag3 = n >= 0 && n < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n + (rtIndex) * levelMap3.wid] & 512 != 0;
                                        } else {
                                            flag3 = true;
                                        }
                                    } else {
                                        flag3 = false;
                                    }
                                } else {
                                    flag3 = false;
                                }
                            } else {
                                flag3 = false;
                            }
                        } else {
                            flag3 = true;
                        }
                        var flag4: Bool;
                        if (!flag3) {
                            var levelMap4: LevelMap;
                            if ((this : Entity)._level == null) {
                                levelMap4 = null;
                            } else {
                                levelMap4 = (this : Entity)._level.map;
                            }
                            var rtLimit2: Int = cast(rtLimit, Int);
                            var n9: Int = n + n2 * levelMap4.wid;
                            if (n9 >= levelMap4.fastSpots.length) {
                                flag4 = false;
                            } else {
                                var fastSpot: SpotFlags = levelMap4.fastSpots[n9];
                                if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag4 = true; } else { flag4 = false; }
                            }
                        } else {
                            flag4 = true;
                        }
                        var flag5: Bool;
                        if (flag4) {
                            var levelMap5: LevelMap;
                            if ((this : Entity)._level == null) {
                                levelMap5 = null;
                            } else {
                                levelMap5 = (this : Entity)._level.map;
                            }
                            var levelMap6: LevelMap;
                            var flag6: Bool;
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
                                                flag6 = n3 >= 0 && n3 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n3 + (rtIndex) * levelMap6.wid] & 512 != 0;
                                            } else {
                                                flag6 = true;
                                            }
                                        } else {
                                            flag6 = false;
                                        }
                                    } else {
                                        flag6 = false;
                                    }
                                } else {
                                    flag6 = false;
                                }
                            } else {
                                flag6 = true;
                            }
                            var flag7: Bool;
                            if (!flag6) {
                                var levelMap7: LevelMap;
                                if ((this : Entity)._level == null) {
                                    levelMap7 = null;
                                } else {
                                    levelMap7 = (this : Entity)._level.map;
                                }
                                var rtLimit3: Int = cast(rtLimit, Int);
                                var n10: Int = n3 + n4 * levelMap7.wid;
                                if (n10 >= levelMap7.fastSpots.length) {
                                    flag7 = false;
                                } else {
                                    var fastSpot2: SpotFlags = levelMap7.fastSpots[n10];
                                    if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag7 = true; } else { flag7 = false; }
                                }
                            } else {
                                flag7 = true;
                            }
                            flag5 = !flag7;
                        } else {
                            flag5 = true;
                        }
                        if (flag5) {
                            flag2 = false;
                        } else {
                            var n11: Int = n4 - n2;
                            var n12: Int = n3 - n;
                            var n13: Int = (n11 < 0 ? -n11 : n11);
                            var n14: Int = (n12 < 0 ? -n12 : n12);
                            var flag8: Bool = n13 > n14;
                            if (flag8) {
                                n5 = n2;
                                n6 = n;
                                n7 = n4;
                                n8 = n3;
                            }
                            if (n7 < n5) {
                                var n15: Int = n5;
                                n5 = n7;
                                n7 = n15;
                                var n16: Int = n6;
                                n6 = n8;
                                n8 = n16;
                            }
                            var n17: Int = n7 - n5;
                            var n18: Int = n8 - n6;
                            var n19: Int = (n18 < 0 ? -n18 : n18);
                            var n20: Int = Math.floor(n19);
                            var n21: Int = Math.floor(n17 / 2.0);
                            var n22: Int = n6;
                            var n23: Int = (n6 < n8 ? 1 : -1);
                            var flag9: Bool = true;
                            if (flag8) {
                                for (i in n5...(n7 + 1)) {
                                    var levelMap8: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var flag10: Bool;
                                    if (!(n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n22 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n22 + i * levelMap8.wid] & 4 == 0) {
                                        if (rtFlag) {
                                            var levelMap9: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                            if (n22 >= 0 && n22 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                if (levelMap9.collisions[n22 + i * levelMap9.wid] & 8 != 0) {
                                                    if (levelMap9.hasColl(n22, i + 1)) {
                                                        var rtIndex = i - 1;
                                                        flag10 = n22 >= 0 && n22 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n22 + (rtIndex) * levelMap9.wid] & 512 != 0;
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
                                        var levelMap10: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                        var rtLimit4: Int = cast(rtLimit, Int);
                                        var n24: Int = n22 + i * levelMap10.wid;
                                        if (n24 >= levelMap10.fastSpots.length) {
                                            flag11 = false;
                                        } else {
                                            var fastSpots2: Array<SpotFlags>;
                                            var fastSpot3: SpotFlags = levelMap10.fastSpots[n24];
                                            if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag11 = true; } else { flag11 = false; }
                                        }
                                    } else {
                                        flag11 = true;
                                    }
                                    if (!flag11) {
                                        flag9 = false;
                                        break;
                                    }
                                    n21 -= n20;
                                    if (n21 < 0) {
                                        n22 += n23;
                                        n21 += n17;
                                    }
                                }
                            } else {
                                for (i2 in n5...(n7 + 1)) {
                                    var levelMap11: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var flag12: Bool;
                                    if (!(i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei ? levelMap11.collisions[i2 + n22 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n22 * levelMap11.wid] & 4 == 0) {
                                        if (rtFlag) {
                                            var levelMap12: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                            if (i2 >= 0 && i2 < levelMap12.wid && n22 >= 0 && n22 < levelMap12.hei) {
                                                if (levelMap12.collisions[i2 + n22 * levelMap12.wid] & 8 != 0) {
                                                    if (levelMap12.hasColl(i2, n22 + 1)) {
                                                        var rtIndex = n22 - 1;
                                                        flag12 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                    } else {
                                                        flag12 = true;
                                                    }
                                                } else {
                                                    flag12 = false;
                                                }
                                            } else {
                                                flag12 = false;
                                            }
                                        } else {
                                            flag12 = false;
                                        }
                                    } else {
                                        flag12 = true;
                                    }
                                    var flag13: Bool;
                                    if (!flag12) {
                                        var levelMap13: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                        var rtLimit5: Int = cast(rtLimit, Int);
                                        var n25: Int = i2 + n22 * levelMap13.wid;
                                        if (n25 >= levelMap13.fastSpots.length) {
                                            flag13 = false;
                                        } else {
                                            var fastSpots3: Array<SpotFlags>;
                                            var fastSpot4: SpotFlags = levelMap13.fastSpots[n25];
                                            if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag13 = true; } else { flag13 = false; }
                                        }
                                    } else {
                                        flag13 = true;
                                    }
                                    if (!flag13) {
                                        flag9 = false;
                                        break;
                                    }
                                    n21 -= n20;
                                    if (n21 < 0) {
                                        n22 += n23;
                                        n21 += n17;
                                    }
                                }
                            }
                            flag2 = flag9;
                        }
                    } else {
                        var n26: Int = n;
                        var n27: Int = n2;
                        var n28: Int = n3;
                        var n29: Int = n4;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtFlag ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(isPositionEmptyWithoutOneWay(n, n2) && isPositionEmptyWithoutOneWay(n3, n4))) {
                            flag2 = false;
                        } else {
                            var n30: Int = n4 - n2;
                            var n31: Int = n3 - n;
                            var n32: Int = (n30 < 0 ? -n30 : n30);
                            var n33: Int = (n31 < 0 ? -n31 : n31);
                            var flag14: Bool = n32 > n33;
                            if (flag14) {
                                n26 = n2;
                                n27 = n;
                                n28 = n4;
                                n29 = n3;
                            }
                            if (n28 < n26) {
                                var n34: Int = n26;
                                n26 = n28;
                                n28 = n34;
                                var n35: Int = n27;
                                n27 = n29;
                                n29 = n35;
                            }
                            var n36: Int = n28 - n26;
                            var n37: Int = n29 - n27;
                            var n38: Int = (n37 < 0 ? -n37 : n37);
                            var n39: Int = Math.floor(n38);
                            var n40: Int = Math.floor(n36 / 2.0);
                            var n41: Int = n27;
                            var n42: Int = (n27 < n29 ? 1 : -1);
                            var flag15: Bool = true;
                            if (flag14) {
                                for (i3 in n26...(n28 + 1)) {
                                    if (!isPositionEmptyWithoutOneWay(n41, i3)) {
                                        flag15 = false;
                                        break;
                                    }
                                    n40 -= n39;
                                    if (n40 < 0) {
                                        n41 += n42;
                                        n40 += n36;
                                    }
                                }
                            } else {
                                for (i4 in n26...(n28 + 1)) {
                                    if (!isPositionEmptyWithoutOneWay(i4, n41)) {
                                        flag15 = false;
                                        break;
                                    }
                                    n40 -= n39;
                                    if (n40 < 0) {
                                        n41 += n42;
                                        n40 += n36;
                                    }
                                }
                            }
                            flag2 = flag15;
                        }
                    }
                }
            } else {
                flag2 = false;
            }
            var flag16: Bool;
            if (flag2) {
                var aTarget3: Entity = this.aTarget;
                var dir: Int = (aTarget3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1));
                var value2: Float;
                if (super.get_pf() == null) {
                    value2 = 0.0;
                } else {
                    var value: Float = this.cx + this.xr;
                    var left: Int;
                    if (dir == -1) {
                        left = super.get_pf().left;
                    } else {
                        var pf: Platform = super.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var value3: Float = value - left;
                    value2 = (value3 < 0.0 ? -value3 : value3);
                }
                flag16 = value2 > 1.0;
            } else {
                flag16 = false;
            }
            var flag17: Bool;
            if (flag16 && super.lookAtDelayed(this.aTarget)) {
                var value4: Float = this.cx + this.xr - (this.aTarget.cx + this.aTarget.xr);
                flag17 = (value4 < 0.0 ? -value4 : value4) >= cast(this.jumpInf.props.triggerDistance, Float);
            } else {
                flag17 = false;
            }
            if (flag17 && super.getOldSkill("jump").isReady()) {
                super.getOldSkill("jump").prepare(null);
            } else {
                var flag18: Bool;
                if (this._level != null && (this._level == null ? null : this._level.map) != null) {
                    var groundMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var groundX: Int = this.cx;
                    var groundY: Int = this.cy + 1;
                    if (!(groundMap2.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                            var slopeX: Int = this.cx;
                            var slopeY: Int = this.cy;
                            flag18 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                        } else {
                            flag18 = false;
                        }
                    } else {
                        flag18 = true;
                    }
                } else {
                    flag18 = false;
                }
                if (flag18) {
                    this.move.stop();
                    var flag19: Bool;
                    if (!super.moveBlocked() && !this.cd.fastCheck.exists(492830720) && this.teleJump.isReady()) {
                        var aTarget4: Entity = this.aTarget;
                        if (aTarget4._level != null && (aTarget4._level == null ? null : aTarget4._level.map) != null) {
                            var groundMap: LevelMap = (aTarget4._level == null ? null : aTarget4._level.map);
                            var groundX: Int = aTarget4.cx;
                            var groundY: Int = aTarget4.cy + 1;
                            if (!(groundMap.hasColl(groundX, groundY) && aTarget4.yr >= (aTarget4._level == null ? null : aTarget4._level.map).getGroundYr(aTarget4.cx, aTarget4.cy, aTarget4.xr, aTarget4.yr) && aTarget4.dy == 0.0)) {
                                if (!aTarget4.ignoreSlopes && Math.abs(aTarget4.dy) < 0.1) {
                                    var slopeMap: LevelMap = (aTarget4._level == null ? null : aTarget4._level.map);
                                    var slopeX: Int = aTarget4.cx;
                                    var slopeY: Int = aTarget4.cy;
                                    flag19 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                                } else {
                                    flag19 = false;
                                }
                            } else {
                                flag19 = true;
                            }
                        } else {
                            flag19 = false;
                        }
                    } else {
                        flag19 = false;
                    }
                    if (flag19 && this.aTarget.get_pf() != super.get_pf()) {
                        this.teleJump.prepare(null);
                    }
                }
            }
        }
    }

    public override function behaviour_platformPatrol(): Void {
        if (!this.cd.fastCheck.exists(-2067791872)) {
            super.behaviour_platformPatrol();
        }
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.aTarget != null && Std.is(this.aTarget, en.Hero) && this.nemesisTarget != this.aTarget) {
            super.setNemesisTarget(this.aTarget);
        }
        if (this.aTarget != null && !this.aTarget.canBeDetected()) {
            super.setNemesisTarget(null);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.teleJump.updateJump();
    }

    public override function fixedUpdate(): Void {
        if (this.cd.fastCheck.exists(1226833920) && (super.isUnconscious() || super.moveBlocked())) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(1226833920);
        }
        super.fixedUpdate();
        var flag: Bool;
        if (this.aTarget == null) {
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
        } else {
            flag = false;
        }
        if (flag && this.life > 0 && !this.destroyed && !this.cd.fastCheck.exists(-2059403264)) {
            {
                var stompCd: tool.Cooldown = this.cd;
                var stompTimer = this.cd;
                stompCd._setF(-2067791872, (2.0 + Math.random()) * stompTimer.baseFps, false);
            }
            var cd4: tool.Cooldown = this.cd;
            var cd5: tool.Cooldown = this.cd;
            var get4: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(-2067791872);
            var frames: Float;
            if (get4 == null) {
                frames = 0.0;
            } else {
                frames = get4.frames;
            }
            cd4._setF(-2059403264, (frames / this.cd.baseFps + (4.0 + Math.random() * 4.0)) * cd5.baseFps, false);
            this.move.stop();
            this.useIdleA = Std.random(2) == 0;
        }
        if (this.stompTcx != -1) {
            var inf: Rows.MobSkillRow = super.getOldSkillInfos("cc");
            var oldSkill: OldSkill = super.getOldSkill("cc");
            var a: tool.atk.AttackData;
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "cc";
            }
            var atk: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            var i: Int = 0;
            var propsMove: Int = Std.int(cast(inf.props.move, Float));
            while (i < propsMove) {
                i++;
                this._level.fx.heavyIceStomp((this.stomp.cx + 0.5) * 24.0, (this.stomp.cy + 1) * 24, 8445153, 11133661);
                var e: tool.Team.TeamIterator;
                if (this._team == null) {
                    e = null;
                } else {
                    var team: tool.Team;
                    team = this._team;
                    e = team.opponentsIterator.reset(team);
                }
                while (e.hasNext()) {
                    var e1: Entity;
                    e1 = e.next();
                    var flag2: Bool;
                    if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this)) {
                        var value: Float;
                        value = (this.stomp.cx + 0.5) * 24.0 - (e1.cx + e1.xr) * 24.0;
                        flag2 = (value < 0.0 ? -value : value) <= 36.0;
                    } else {
                        flag2 = false;
                    }
                    if (flag2 && e1.cy == this.stomp.cy && !e1.cd.fastCheck.exists(-2057306112)) {
                        a = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                        a.addTag(7);
                        tool.atk.AttackUtils.hit(a, e1);
                        var e1Cd: tool.Cooldown = e1.cd;
                        var effectCooldown: tool.Cooldown = e1.cd;
                        e1Cd._setF(-2057306112, cast(inf.props.effectCD, Float) * (1.0 / atk.getCastSpeed()) * effectCooldown.baseFps, false);
                    }
                }
                var stomp: tool.CPoint;
                stomp = this.stomp;
                var cx3: Int;
                cx3 = stomp.cx;
                var n: Int;
                n = (this.stomp.cx > this.stompTcx ? -1 : 1);
                stomp.cx = cx3 + n;
                if (this.stomp.cx == this.stompTcx) {
                    this.stompTcx = -1;
                    break;
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Stomper.__eclids;
    }
}
