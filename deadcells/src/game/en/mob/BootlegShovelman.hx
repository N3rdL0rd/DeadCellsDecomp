// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;

class BootlegShovelman extends en.mob.BootlegBase {
    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, reveal: Bool): en.mob.BootlegShovelman {
        var e: en.mob.BootlegShovelman = new en.mob.BootlegShovelman(lvl, x, y, dmgTier, lifeTier, reveal);
        e.init();
        return e;
    }

    public var repelSkill: OldSkill;
    public var repelSkillInf: Rows.MobSkillRow;
    public var repelArea: tool.Area;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, reveal: Bool) {
        super(lvl, x, y, "BootlegShovelman", dmgTier, lifeTier, reveal);
    }

    @:generated public static var __eclids: Array<Int> = [34558, 16926, 32068, 38538];

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/BootlegBeheadedShovel.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/BootlegBeheadedShovel0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("bootlegRaise", 12, 0.0, () -> this.hidden);
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        if (this._level != null) {
            get2 = this._level == null ? null : this._level.map;
            if (get2 != null) {
                levelMap = this._level == null ? null : this._level.map;
                if (levelMap.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    levelMap2 = this._level == null ? null : this._level.map;
                    groundYr = levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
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
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        if (this._level != null) {
            get2 = this._level == null ? null : this._level.map;
            if (get2 != null) {
                levelMap = this._level == null ? null : this._level.map;
                if (levelMap.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    levelMap2 = this._level == null ? null : this._level.map;
                    groundYr = levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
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
        this.spr.get_anim().registerStateAnim("bootlegWalk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("bootlegIdle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "bootlegIdle", "bootlegRaise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "bootlegIdle", "stunIdle", null, null, null);
        this.visible = true;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("shovelAttack");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.setTimers(inf.charge, inf.coolDown, inf.lockAiAfter);
        atk.fxStartFrame = Std.int(cast(inf.props.delay, Float));
        atk.addFrontRect(inf.radius, 2.0, null, null, false);
        atk.dynOnChargeStart = () -> {
        var loop: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        play.stopOnLastFrame();
        atk.playReleaseSfx(null, null);
        return;
    };
        atk.dynOnFxFrame = () -> {
        var fx2: Fx = this._level.fx;
        var value: Float = cast(inf.chargeAnimSpd, Float) * atk.getCastSpeed();
        fx2.playWeaponFx(this, "fxShovelA", value, null, null, null);
        return;
    };
        atk.dynOnTouchEntity = function(this_): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        };
        this.repelSkillInf = super.getOldSkillInfos("repel");
        this.repelSkill = super.createOldSkill("repel", null);
        this.repelSkill.useSoundsFromMob(this.repelSkillInf);
        this.repelSkill.setTimers(this.repelSkillInf.charge, this.repelSkillInf.coolDown, this.repelSkillInf.lockAiAfter);
        this.repelArea = new tool.Area(this.repelSkillInf.radius * 24.0, null);
        this.repelArea.setRelativePos(this, 1.0, -1.0);
        this.repelSkill.fxStartFrame = Std.int(cast(this.repelSkillInf.props.delay, Float));
        this.repelSkill.dynOnAttackAnim = function() {
        var play: AnimManager = this.spr.get_anim().play(this.repelSkillInf.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(this.repelSkillInf.execAnimSpd, Float);
        }
        play.stopOnLastFrame();
        this.repelSkill.playReleaseSfx(null, null);
    };
        var repelSkill: OldSkill = this.repelSkill;
        var playWeaponFx: (Void -> HSprite) = () -> this._level.fx.playWeaponFx(this, "fxShovelC", cast(this.repelSkillInf.chargeAnimSpd, Float) * this.repelSkill.getCastSpeed(), null, null, null);
        var playWeaponFx2: (Void -> Void);
        playWeaponFx2 = playWeaponFx;
        repelSkill.dynOnFxFrame = playWeaponFx2;
        this.repelSkill.dynOnChargeComplete = function() {
        var arg0RepelArea: tool.Area;
        var value2: Float;
        var relativeTo2: Entity;
        var value3: Float;
        var relativeTo3: Entity;
        var value4: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var value5: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var flag: Bool;
        var value6: Float;
        var relativeTo8: Entity;
        var value7: Float;
        var relativeTo9: Entity;
        var value8: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var value9: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var value10: Float;
        var relativeTo14: Entity;
        var value11: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var value12: Float;
        var value13: Float;
        var value14: Float;
        var relativeTo17: Entity;
        var value15: Float;
        var relativeTo18: Entity;
        var value16: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var value17: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var value18: Float;
        var ang: Float;
        var dx: Float;
        var dy: Float;
        var dy2: Float;
        this.repelSkill.playHitSfx(null, null);
        this._level.fx.playWeaponFx(this, "fxShovelC", cast(this.repelSkillInf.chargeAnimSpd, Float) * this.repelSkill.getCastSpeed(), null, null, null);
        for (g in (cast pr.Level.inlineL41(this._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
            if (this.isOpponent(g.parent)) {
                arg0RepelArea = this.repelArea;
                if (g.life <= 0 || g.destroyed) {
                    flag = false;
                } else {
                    if (g.useRectHitbox) {
                        if (arg0RepelArea.isCircle) {
                            var flag2:Bool;
                            var flag3:Bool;
                            if (arg0RepelArea.relativeTo == null) {
                                value2 = arg0RepelArea.x;
                            } else {
                                relativeTo2 = arg0RepelArea.relativeTo;
                                value2 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + arg0RepelArea.x * arg0RepelArea.relativeTo.dir;
                            }
                            if (value2 >= (g.cx + g.xr) * 24.0 - g.radius - arg0RepelArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (arg0RepelArea.relativeTo == null) {
                                    value3 = arg0RepelArea.x;
                                } else {
                                    relativeTo3 = arg0RepelArea.relativeTo;
                                    value3 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + arg0RepelArea.x * arg0RepelArea.relativeTo.dir;
                                }
                                flag2 = value3 < (g.cx + g.xr) * 24.0 + g.radius + arg0RepelArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag2 = false;
                            }
                            if (flag2) {
                                if (arg0RepelArea.relativeTo == null) {
                                    value4 = arg0RepelArea.y;
                                } else {
                                    if (arg0RepelArea.relativeTo.affects[0].length > 0) {
                                        relativeTo4 = arg0RepelArea.relativeTo;
                                        value4 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - arg0RepelArea.relativeTo.hei * 0.5 + arg0RepelArea.y;
                                    } else {
                                        relativeTo5 = arg0RepelArea.relativeTo;
                                        value4 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + arg0RepelArea.y;
                                    }
                                }
                                flag3 = value4 >= (g.cy + g.yr) * 24.0 - g.hei * 0.5 - g.hei * 0.5 - arg0RepelArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                if (arg0RepelArea.relativeTo == null) {
                                    value5 = arg0RepelArea.y;
                                } else {
                                    if (arg0RepelArea.relativeTo.affects[0].length > 0) {
                                        relativeTo6 = arg0RepelArea.relativeTo;
                                        value5 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - arg0RepelArea.relativeTo.hei * 0.5 + arg0RepelArea.y;
                                    } else {
                                        relativeTo7 = arg0RepelArea.relativeTo;
                                        value5 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + arg0RepelArea.y;
                                    }
                                }
                                flag = value5 < (g.cy + g.yr) * 24.0 - g.hei * 0.5 + g.hei * 0.5 + arg0RepelArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                        } else {
                            var flag4:Bool;
                            var flag3:Bool;
                            if (arg0RepelArea.relativeTo == null) {
                                value6 = arg0RepelArea.x;
                            } else {
                                relativeTo8 = arg0RepelArea.relativeTo;
                                value6 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + arg0RepelArea.x * arg0RepelArea.relativeTo.dir;
                            }
                            if (value6 >= (g.cx + g.xr) * 24.0 - g.radius - arg0RepelArea.widPx * 0.5) {
                                if (arg0RepelArea.relativeTo == null) {
                                    value7 = arg0RepelArea.x;
                                } else {
                                    relativeTo9 = arg0RepelArea.relativeTo;
                                    value7 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + arg0RepelArea.x * arg0RepelArea.relativeTo.dir;
                                }
                                flag4 = value7 < (g.cx + g.xr) * 24.0 + g.radius + arg0RepelArea.widPx * 0.5;
                            } else {
                                flag4 = false;
                            }
                            if (flag4) {
                                if (arg0RepelArea.relativeTo == null) {
                                    value8 = arg0RepelArea.y;
                                } else {
                                    if (arg0RepelArea.relativeTo.affects[0].length > 0) {
                                        relativeTo10 = arg0RepelArea.relativeTo;
                                        value8 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - arg0RepelArea.relativeTo.hei * 0.5 + arg0RepelArea.y;
                                    } else {
                                        relativeTo11 = arg0RepelArea.relativeTo;
                                        value8 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + arg0RepelArea.y;
                                    }
                                }
                                flag3 = value8 >= (g.cy + g.yr) * 24.0 - g.hei * 0.5 - g.hei * 0.5 - arg0RepelArea.heiPx * 0.5;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                if (arg0RepelArea.relativeTo == null) {
                                    value9 = arg0RepelArea.y;
                                } else {
                                    if (arg0RepelArea.relativeTo.affects[0].length > 0) {
                                        relativeTo12 = arg0RepelArea.relativeTo;
                                        value9 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - arg0RepelArea.relativeTo.hei * 0.5 + arg0RepelArea.y;
                                    } else {
                                        relativeTo13 = arg0RepelArea.relativeTo;
                                        value9 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + arg0RepelArea.y;
                                    }
                                }
                                flag = value9 < (g.cy + g.yr) * 24.0 - g.hei * 0.5 + g.hei * 0.5 + arg0RepelArea.heiPx * 0.5;
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        if (arg0RepelArea.isCircle) {
                            if (arg0RepelArea.relativeTo == null) {
                                value10 = arg0RepelArea.x;
                            } else {
                                relativeTo14 = arg0RepelArea.relativeTo;
                                value10 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + arg0RepelArea.x * arg0RepelArea.relativeTo.dir;
                            }
                            if (arg0RepelArea.relativeTo == null) {
                                value11 = arg0RepelArea.y;
                            } else {
                                if (arg0RepelArea.relativeTo.affects[0].length > 0) {
                                    relativeTo15 = arg0RepelArea.relativeTo;
                                    value11 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - arg0RepelArea.relativeTo.hei * 0.5 + arg0RepelArea.y;
                                } else {
                                    relativeTo16 = arg0RepelArea.relativeTo;
                                    value11 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + arg0RepelArea.y;
                                }
                            }
                            value12 = (g.cx + g.xr) * 24.0;
                            value13 = (g.cy + g.yr) * 24.0 - g.hei * 0.5;
                            flag = (value10 - value12) * (value10 - value12) + (value11 - value13) * (value11 - value13) <= (arg0RepelArea.widPx / 24.0 * 24.0 * 0.5 + g.radius) * (arg0RepelArea.widPx / 24.0 * 24.0 * 0.5 + g.radius);
                        } else {
                            var flag5:Bool;
                            var flag3:Bool;
                            if (arg0RepelArea.relativeTo == null) {
                                value14 = arg0RepelArea.x;
                            } else {
                                relativeTo17 = arg0RepelArea.relativeTo;
                                value14 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + arg0RepelArea.x * arg0RepelArea.relativeTo.dir;
                            }
                            if ((g.cx + g.xr) * 24.0 >= value14 - arg0RepelArea.widPx * 0.5 - g.radius * 0.75) {
                                if (arg0RepelArea.relativeTo == null) {
                                    value15 = arg0RepelArea.x;
                                } else {
                                    relativeTo18 = arg0RepelArea.relativeTo;
                                    value15 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + arg0RepelArea.x * arg0RepelArea.relativeTo.dir;
                                }
                                flag5 = (g.cx + g.xr) * 24.0 < value15 + arg0RepelArea.widPx * 0.5 + g.radius * 0.75;
                            } else {
                                flag5 = false;
                            }
                            if (flag5) {
                                if (arg0RepelArea.relativeTo == null) {
                                    value16 = arg0RepelArea.y;
                                } else {
                                    if (arg0RepelArea.relativeTo.affects[0].length > 0) {
                                        relativeTo19 = arg0RepelArea.relativeTo;
                                        value16 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - arg0RepelArea.relativeTo.hei * 0.5 + arg0RepelArea.y;
                                    } else {
                                        relativeTo20 = arg0RepelArea.relativeTo;
                                        value16 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + arg0RepelArea.y;
                                    }
                                }
                                flag3 = (g.cy + g.yr) * 24.0 - g.hei * 0.5 >= value16 - arg0RepelArea.heiPx * 0.5 - g.radius * 0.75;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                if (arg0RepelArea.relativeTo == null) {
                                    value17 = arg0RepelArea.y;
                                } else {
                                    if (arg0RepelArea.relativeTo.affects[0].length > 0) {
                                        relativeTo21 = arg0RepelArea.relativeTo;
                                        value17 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - arg0RepelArea.relativeTo.hei * 0.5 + arg0RepelArea.y;
                                    } else {
                                        relativeTo22 = arg0RepelArea.relativeTo;
                                        value17 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + arg0RepelArea.y;
                                    }
                                }
                                flag = (g.cy + g.yr) * 24.0 - g.hei * 0.5 < value17 + arg0RepelArea.heiPx * 0.5 + g.radius * 0.75;
                            } else {
                                flag = false;
                            }
                        }
                    }
                }
            } else {
                flag = false;
            }
            if (flag) {
                g.cancelVelocities();
                if (g == null) {
                    value18 = 0.0;
                } else {
                    value18 = Math.atan2((g.cy + g.yr) * 24.0 - g.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (g.cx + g.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                }
                ang = value18 + Math.random() * 0.1 * (Std.random(2) * 2 - 1);
                dx = Math.cos(ang) * cast(this.repelSkillInf.props.bump, Float);
                dy = Math.sin(ang) * cast(this.repelSkillInf.props.bump, Float);
                dy2 = (dy > -0.1 ? -0.1 : dy);
                dy = dy2;
                g.throwFree(dx, dy);
            }
        }
        this.lockAiS(this.repelSkillInf.lockAiAfter);
    };
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var flag: Bool;
        if (!super.aiLocked()) {
            var anim: AnimManager = this.spr.get_anim();
            flag = (anim.destroyed || anim.stack.length <= 0) && anim.spr.frame == anim.spr.totalFrames() - 1;
        } else {
            flag = false;
        }
        if (flag) {
            this.spr.get_anim().stopWithStateAnims();
        }
        if (!super.aiLocked() && !(0.0 < this.repelSkill.coolDownF)) {
            for (g in (cast pr.Level.inlineL41(this._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
                var flag2: Bool;
                if (super.isOpponent(g.parent)) {
                    var repelArea: tool.Area;
                    repelArea = this.repelArea;
                    if (g.life > 0 && !g.destroyed) {
                        if (g.useRectHitbox) {
                            if (repelArea.isCircle) {
                                var value: Float;
                                if (repelArea.relativeTo == null) {
                                    value = repelArea.x;
                                } else {
                                    var relativeTo2: Entity;
                                    relativeTo2 = repelArea.relativeTo;
                                    value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + repelArea.x * repelArea.relativeTo.dir;
                                }
                                var flag3: Bool;
                                if (value >= (g.cx + g.xr) * 24.0 - g.radius - repelArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value2: Float;
                                    if (repelArea.relativeTo == null) {
                                        value2 = repelArea.x;
                                    } else {
                                        var relativeTo3: Entity;
                                        relativeTo3 = repelArea.relativeTo;
                                        value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + repelArea.x * repelArea.relativeTo.dir;
                                    }
                                    flag3 = value2 < (g.cx + g.xr) * 24.0 + g.radius + repelArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag3 = false;
                                }
                                var flag4: Bool;
                                if (flag3) {
                                    var value3: Float;
                                    if (repelArea.relativeTo == null) {
                                        value3 = repelArea.y;
                                    } else {
                                        if (repelArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo4: Entity;
                                            relativeTo4 = repelArea.relativeTo;
                                            value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - repelArea.relativeTo.hei * 0.5 + repelArea.y;
                                        } else {
                                            var relativeTo5: Entity;
                                            relativeTo5 = repelArea.relativeTo;
                                            value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + repelArea.y;
                                        }
                                    }
                                    flag4 = value3 >= (g.cy + g.yr) * 24.0 - g.hei * 0.5 - g.hei * 0.5 - repelArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag4 = false;
                                }
                                if (flag4) {
                                    var value4: Float;
                                    if (repelArea.relativeTo == null) {
                                        value4 = repelArea.y;
                                    } else {
                                        if (repelArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo6: Entity;
                                            relativeTo6 = repelArea.relativeTo;
                                            value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - repelArea.relativeTo.hei * 0.5 + repelArea.y;
                                        } else {
                                            var relativeTo7: Entity;
                                            relativeTo7 = repelArea.relativeTo;
                                            value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + repelArea.y;
                                        }
                                    }
                                    flag2 = value4 < (g.cy + g.yr) * 24.0 - g.hei * 0.5 + g.hei * 0.5 + repelArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag2 = false;
                                }
                            } else {
                                var value5: Float;
                                if (repelArea.relativeTo == null) {
                                    value5 = repelArea.x;
                                } else {
                                    var relativeTo8: Entity;
                                    relativeTo8 = repelArea.relativeTo;
                                    value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + repelArea.x * repelArea.relativeTo.dir;
                                }
                                var flag5: Bool;
                                if (value5 >= (g.cx + g.xr) * 24.0 - g.radius - repelArea.widPx * 0.5) {
                                    var value6: Float;
                                    if (repelArea.relativeTo == null) {
                                        value6 = repelArea.x;
                                    } else {
                                        var relativeTo9: Entity;
                                        relativeTo9 = repelArea.relativeTo;
                                        value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + repelArea.x * repelArea.relativeTo.dir;
                                    }
                                    flag5 = value6 < (g.cx + g.xr) * 24.0 + g.radius + repelArea.widPx * 0.5;
                                } else {
                                    flag5 = false;
                                }
                                var flag6: Bool;
                                if (flag5) {
                                    var value7: Float;
                                    if (repelArea.relativeTo == null) {
                                        value7 = repelArea.y;
                                    } else {
                                        if (repelArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo10: Entity;
                                            relativeTo10 = repelArea.relativeTo;
                                            value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - repelArea.relativeTo.hei * 0.5 + repelArea.y;
                                        } else {
                                            var relativeTo11: Entity;
                                            relativeTo11 = repelArea.relativeTo;
                                            value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + repelArea.y;
                                        }
                                    }
                                    flag6 = value7 >= (g.cy + g.yr) * 24.0 - g.hei * 0.5 - g.hei * 0.5 - repelArea.heiPx * 0.5;
                                } else {
                                    flag6 = false;
                                }
                                if (flag6) {
                                    var value8: Float;
                                    if (repelArea.relativeTo == null) {
                                        value8 = repelArea.y;
                                    } else {
                                        if (repelArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo12: Entity;
                                            relativeTo12 = repelArea.relativeTo;
                                            value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - repelArea.relativeTo.hei * 0.5 + repelArea.y;
                                        } else {
                                            var relativeTo13: Entity;
                                            relativeTo13 = repelArea.relativeTo;
                                            value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + repelArea.y;
                                        }
                                    }
                                    flag2 = value8 < (g.cy + g.yr) * 24.0 - g.hei * 0.5 + g.hei * 0.5 + repelArea.heiPx * 0.5;
                                } else {
                                    flag2 = false;
                                }
                            }
                        } else {
                            if (repelArea.isCircle) {
                                var value9: Float;
                                if (repelArea.relativeTo == null) {
                                    value9 = repelArea.x;
                                } else {
                                    var relativeTo14: Entity;
                                    relativeTo14 = repelArea.relativeTo;
                                    value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + repelArea.x * repelArea.relativeTo.dir;
                                }
                                var value10: Float;
                                if (repelArea.relativeTo == null) {
                                    value10 = repelArea.y;
                                } else {
                                    if (repelArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo15: Entity;
                                        relativeTo15 = repelArea.relativeTo;
                                        value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - repelArea.relativeTo.hei * 0.5 + repelArea.y;
                                    } else {
                                        var relativeTo16: Entity;
                                        relativeTo16 = repelArea.relativeTo;
                                        value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + repelArea.y;
                                    }
                                }
                                var value11: Float;
                                value11 = (g.cx + g.xr) * 24.0;
                                var value12: Float;
                                value12 = (g.cy + g.yr) * 24.0 - g.hei * 0.5;
                                flag2 = (value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12) <= (repelArea.widPx / 24.0 * 24.0 * 0.5 + g.radius) * (repelArea.widPx / 24.0 * 24.0 * 0.5 + g.radius);
                            } else {
                                var value13: Float;
                                if (repelArea.relativeTo == null) {
                                    value13 = repelArea.x;
                                } else {
                                    var relativeTo17: Entity;
                                    relativeTo17 = repelArea.relativeTo;
                                    value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + repelArea.x * repelArea.relativeTo.dir;
                                }
                                var flag7: Bool;
                                if ((g.cx + g.xr) * 24.0 >= value13 - repelArea.widPx * 0.5 - g.radius * 0.75) {
                                    var value14: Float;
                                    if (repelArea.relativeTo == null) {
                                        value14 = repelArea.x;
                                    } else {
                                        var relativeTo18: Entity;
                                        relativeTo18 = repelArea.relativeTo;
                                        value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + repelArea.x * repelArea.relativeTo.dir;
                                    }
                                    flag7 = (g.cx + g.xr) * 24.0 < value14 + repelArea.widPx * 0.5 + g.radius * 0.75;
                                } else {
                                    flag7 = false;
                                }
                                var flag8: Bool;
                                if (flag7) {
                                    var value15: Float;
                                    if (repelArea.relativeTo == null) {
                                        value15 = repelArea.y;
                                    } else {
                                        if (repelArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity;
                                            relativeTo19 = repelArea.relativeTo;
                                            value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - repelArea.relativeTo.hei * 0.5 + repelArea.y;
                                        } else {
                                            var relativeTo20: Entity;
                                            relativeTo20 = repelArea.relativeTo;
                                            value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + repelArea.y;
                                        }
                                    }
                                    flag8 = (g.cy + g.yr) * 24.0 - g.hei * 0.5 >= value15 - repelArea.heiPx * 0.5 - g.radius * 0.75;
                                } else {
                                    flag8 = false;
                                }
                                if (flag8) {
                                    var value16: Float;
                                    if (repelArea.relativeTo == null) {
                                        value16 = repelArea.y;
                                    } else {
                                        if (repelArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo21: Entity;
                                            relativeTo21 = repelArea.relativeTo;
                                            value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - repelArea.relativeTo.hei * 0.5 + repelArea.y;
                                        } else {
                                            var relativeTo22: Entity;
                                            relativeTo22 = repelArea.relativeTo;
                                            value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + repelArea.y;
                                        }
                                    }
                                    flag2 = (g.cy + g.yr) * 24.0 - g.hei * 0.5 < value16 + repelArea.heiPx * 0.5 + g.radius * 0.75;
                                } else {
                                    flag2 = false;
                                }
                            }
                        }
                    } else {
                        flag2 = false;
                    }
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    this.repelSkill.prepare(null);
                    break;
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.BootlegShovelman.__eclids;
    }
}
