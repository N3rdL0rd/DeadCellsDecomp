// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;

class Zombie extends en.Mob {
    public static function preloadGfx(): SpriteLib {
        return Assets.lib.get("atlas/zombie.atlas");
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Zombie {
        var e: en.mob.Zombie = new en.mob.Zombie(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public var jumpHit: tool.Area;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Zombie", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 16.32;
    }

    public static var __eclids: Array<Int> = [49444, 32068, 38538];

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/zombie.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/zombie0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var value: LevelMap;
        var cx: Int;
        var cy: Int;
        var flag2: Bool;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = (this._level == null ? null : this._level.map); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        if (flag) {
            return false;
        }
        return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var value: LevelMap;
        var cx: Int;
        var cy: Int;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = (this._level == null ? null : this._level.map); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        if (flag) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.sprScaleX = this.sprScaleY = 0.9 + Math.random() * 0.09999999999999998;
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("cc");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontCircle(inf.radius, false, null);
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoadA", null, null).loop(null);
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnAttackAnim = () -> {
        this.spr.get_anim().play("atkA", null, null);
        atk.playReleaseSfx(null, null);
        return;
    };
        atk.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 0.75, atk.getCastSpeed(), null);
        };
        atk.dynOnTouchEntity = function(this_): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("jump");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addFrontRect(cast(inf1.props.distance, Float), 3.0, cast 3, null, null);
        atk1.canUseOn = (e) -> this.get_pf() != null && e.get_pf() == this.get_pf();
        atk1.dynOnExecute = (inf) -> {
        var play: AnimManager = this.spr.get_anim().play("atkB", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 0.5;
        }
        this._level.fx.jumpFrom((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 16711680);
        var fx: HParticle = this._level.fx.playAnimOld("fxAirDash", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 1, 0.5, cast 1, false);
        fx.a = 0.4;
        var fxT: h2d.Tile = fx.t;
        fxT.dx = -Std.int(0.5 * fxT.width);
        fxT.dy = -Std.int(0.7 * fxT.height);
        fx.animXr = 0.5;
        fx.animYr = 0.7;
        if (!this.moveBlocked()) {
            this.get_mvWalk().hJump(this.dir * (cast(inf1.props.distance, Float) + 3.0), 1.2, 2.5, false);
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1226833920, this.cd.baseFps, false);
        atk1.playReleaseSfx(null, null);
        return;
    };
        atk1.dynOnChargeStart = () -> {
        atk1.playChargeSfx(null, null);
        this.spr.get_anim().play("atkLoadB", null, null).loop(null);
        return;
    };
        this.jumpHit = new tool.Area(24.0, null);
        this.jumpHit.setRelativePos(this, 0.0, 0.0);
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        if (this.cd.fastCheck.exists(1226833920)) {
            this.applyJumpHit();
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(1226833920);
            var get3: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(65011712);
            var frames: Float = (get3 == null ? 0.0 : get3.frames);
            super.lockAiS(frames / this.cd.baseFps + 0.5);
        }
        if (this.cd.fastCheck.exists(-2015363072)) {
            var cd3: tool.Cooldown = this.cd;
            cd3._unsetK(-2015363072);
            var get5: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(65011712);
            var frames2: Float = (get5 == null ? 0.0 : get5.frames);
            super.lockAiS(frames2 / this.cd.baseFps + 0.5);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(1226833920)) {
            var lastStablePt: tool.CPoint = this.lastStablePt;
            var cx2: Int = this.cx;
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var groundY: Int = levelMap.getGroundY(this.cx, this.cy);
            lastStablePt.cx = cx2;
            lastStablePt.cy = groundY;
            this._level.fx.tailLine(this, 16711680, 0.7, 3.0, null);
            if (super.isUnconscious() || super.moveBlocked()) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._unsetK(1226833920);
            }
            this.applyJumpHit();
        }
    }

    public function applyJumpHit(): Void {
        if (this.jumpHit == null) {
            return;
        }
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var flag: Bool;
            if (e1.life > 0 && !e1.destroyed) {
                var jumpHit: tool.Area = this.jumpHit;
                if (e1.life > 0 && !e1.destroyed) {
                    if (e1.useRectHitbox) {
                        if (jumpHit.isCircle) {
                            var value: Float;
                            if (jumpHit.relativeTo == null) {
                                value = jumpHit.x;
                            } else {
                                var relativeTo2: Entity;
                                relativeTo2 = jumpHit.relativeTo;
                                value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + jumpHit.x * jumpHit.relativeTo.dir;
                            }
                            var flag2: Bool;
                            if (value >= (e1.cx + e1.xr) * 24.0 - e1.radius - jumpHit.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value2: Float;
                                if (jumpHit.relativeTo == null) {
                                    value2 = jumpHit.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = jumpHit.relativeTo;
                                    value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + jumpHit.x * jumpHit.relativeTo.dir;
                                }
                                flag2 = value2 < (e1.cx + e1.xr) * 24.0 + e1.radius + jumpHit.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag2 = false;
                            }
                            var flag3: Bool;
                            if (flag2) {
                                var value3: Float;
                                if (jumpHit.relativeTo == null) {
                                    value3 = jumpHit.y;
                                } else {
                                    if (jumpHit.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity;
                                        relativeTo4 = jumpHit.relativeTo;
                                        value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - jumpHit.relativeTo.hei * 0.5 + jumpHit.y;
                                    } else {
                                        var relativeTo5: Entity;
                                        relativeTo5 = jumpHit.relativeTo;
                                        value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + jumpHit.y;
                                    }
                                }
                                flag3 = value3 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - jumpHit.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var value4: Float;
                                if (jumpHit.relativeTo == null) {
                                    value4 = jumpHit.y;
                                } else {
                                    if (jumpHit.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity;
                                        relativeTo6 = jumpHit.relativeTo;
                                        value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - jumpHit.relativeTo.hei * 0.5 + jumpHit.y;
                                    } else {
                                        var relativeTo7: Entity;
                                        relativeTo7 = jumpHit.relativeTo;
                                        value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + jumpHit.y;
                                    }
                                }
                                flag = value4 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + jumpHit.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                        } else {
                            var value5: Float;
                            if (jumpHit.relativeTo == null) {
                                value5 = jumpHit.x;
                            } else {
                                var relativeTo8: Entity;
                                relativeTo8 = jumpHit.relativeTo;
                                value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + jumpHit.x * jumpHit.relativeTo.dir;
                            }
                            var flag4: Bool;
                            if (value5 >= (e1.cx + e1.xr) * 24.0 - e1.radius - jumpHit.widPx * 0.5) {
                                var value6: Float;
                                if (jumpHit.relativeTo == null) {
                                    value6 = jumpHit.x;
                                } else {
                                    var relativeTo9: Entity;
                                    relativeTo9 = jumpHit.relativeTo;
                                    value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + jumpHit.x * jumpHit.relativeTo.dir;
                                }
                                flag4 = value6 < (e1.cx + e1.xr) * 24.0 + e1.radius + jumpHit.widPx * 0.5;
                            } else {
                                flag4 = false;
                            }
                            var flag5: Bool;
                            if (flag4) {
                                var value7: Float;
                                if (jumpHit.relativeTo == null) {
                                    value7 = jumpHit.y;
                                } else {
                                    if (jumpHit.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity;
                                        relativeTo10 = jumpHit.relativeTo;
                                        value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - jumpHit.relativeTo.hei * 0.5 + jumpHit.y;
                                    } else {
                                        var relativeTo11: Entity;
                                        relativeTo11 = jumpHit.relativeTo;
                                        value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + jumpHit.y;
                                    }
                                }
                                flag5 = value7 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - jumpHit.heiPx * 0.5;
                            } else {
                                flag5 = false;
                            }
                            if (flag5) {
                                var value8: Float;
                                if (jumpHit.relativeTo == null) {
                                    value8 = jumpHit.y;
                                } else {
                                    if (jumpHit.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity;
                                        relativeTo12 = jumpHit.relativeTo;
                                        value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - jumpHit.relativeTo.hei * 0.5 + jumpHit.y;
                                    } else {
                                        var relativeTo13: Entity;
                                        relativeTo13 = jumpHit.relativeTo;
                                        value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + jumpHit.y;
                                    }
                                }
                                flag = value8 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + jumpHit.heiPx * 0.5;
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        if (jumpHit.isCircle) {
                            var value9: Float;
                            if (jumpHit.relativeTo == null) {
                                value9 = jumpHit.x;
                            } else {
                                var relativeTo14: Entity;
                                relativeTo14 = jumpHit.relativeTo;
                                value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + jumpHit.x * jumpHit.relativeTo.dir;
                            }
                            var value10: Float;
                            if (jumpHit.relativeTo == null) {
                                value10 = jumpHit.y;
                            } else {
                                if (jumpHit.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity;
                                    relativeTo15 = jumpHit.relativeTo;
                                    value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - jumpHit.relativeTo.hei * 0.5 + jumpHit.y;
                                } else {
                                    var relativeTo16: Entity;
                                    relativeTo16 = jumpHit.relativeTo;
                                    value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + jumpHit.y;
                                }
                            }
                            var value11: Float;
                            value11 = (e1.cx + e1.xr) * 24.0;
                            var value12: Float;
                            value12 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                            flag = (value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12) <= (jumpHit.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (jumpHit.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                        } else {
                            var value13: Float;
                            if (jumpHit.relativeTo == null) {
                                value13 = jumpHit.x;
                            } else {
                                var relativeTo17: Entity;
                                relativeTo17 = jumpHit.relativeTo;
                                value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + jumpHit.x * jumpHit.relativeTo.dir;
                            }
                            var flag6: Bool;
                            if ((e1.cx + e1.xr) * 24.0 >= value13 - jumpHit.widPx * 0.5 - e1.radius * 0.75) {
                                var value14: Float;
                                if (jumpHit.relativeTo == null) {
                                    value14 = jumpHit.x;
                                } else {
                                    var relativeTo18: Entity;
                                    relativeTo18 = jumpHit.relativeTo;
                                    value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + jumpHit.x * jumpHit.relativeTo.dir;
                                }
                                flag6 = (e1.cx + e1.xr) * 24.0 < value14 + jumpHit.widPx * 0.5 + e1.radius * 0.75;
                            } else {
                                flag6 = false;
                            }
                            var flag7: Bool;
                            if (flag6) {
                                var value15: Float;
                                if (jumpHit.relativeTo == null) {
                                    value15 = jumpHit.y;
                                } else {
                                    if (jumpHit.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity;
                                        relativeTo19 = jumpHit.relativeTo;
                                        value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - jumpHit.relativeTo.hei * 0.5 + jumpHit.y;
                                    } else {
                                        var relativeTo20: Entity;
                                        relativeTo20 = jumpHit.relativeTo;
                                        value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + jumpHit.y;
                                    }
                                }
                                flag7 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= value15 - jumpHit.heiPx * 0.5 - e1.radius * 0.75;
                            } else {
                                flag7 = false;
                            }
                            if (flag7) {
                                var value16: Float;
                                if (jumpHit.relativeTo == null) {
                                    value16 = jumpHit.y;
                                } else {
                                    if (jumpHit.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity;
                                        relativeTo21 = jumpHit.relativeTo;
                                        value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - jumpHit.relativeTo.hei * 0.5 + jumpHit.y;
                                    } else {
                                        var relativeTo22: Entity;
                                        relativeTo22 = jumpHit.relativeTo;
                                        value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + jumpHit.y;
                                    }
                                }
                                flag = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < value16 + jumpHit.heiPx * 0.5 + e1.radius * 0.75;
                            } else {
                                flag = false;
                            }
                        }
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            var flag8: Bool;
            if (flag) {
                var cd2: tool.Cooldown = this.cd;
                var n: Int = 1728053248 | (e1.__uid & 2097151);
                var cdBaseFps: Float = this.cd.baseFps;
                var flag9: Bool;
                if (cd2.fastCheck.exists(n)) {
                    flag9 = true;
                } else {
                    cd2._setF(n, cdBaseFps, false);
                    flag9 = false;
                }
                flag8 = !flag9;
            } else {
                flag8 = false;
            }
            if (flag8 && !super.moveBlocked()) {
                var dir: Int = this.dir;
                var dir3: Int = (e1 == null ? this.dir : ((e1.cx + e1.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                if (dir == dir3) {
                    var a: tool.atk.AttackData;
                    a = tool.atk.AttackUtils.createFromMobAndHit(this, super.getOldSkillInfos("jump").power, null, e1);
                    if (a.isSuccess()) {
                        if (Std.is(e1, en.Hero)) {
                            var cd3: tool.Cooldown;
                            cd3 = this.cd;
                            cd3._unsetK(1226833920);
                        }
                        e1.bump(this.dir * 0.6, -0.04, null);
                    } else {
                        if (a.hitResult == HitResult.Block) {
                            var cd4: tool.Cooldown;
                            cd4 = this.cd;
                            cd4._unsetK(1226833920);
                            super.get_mvWalk().cancelJump();
                            e1.bump(this.dir * 0.03, 0.0, null);
                        }
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Zombie.__eclids;
    }
}
