// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.Platform;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class Golem extends en.Mob {
    public static var __eclids: Array<Int> = [10527, 32068, 38538];

    @:s public var tcx: Null<Int>;
    public var punchArea: tool.Area;
    @:s public var isAngry: Bool;
    public var fxPunch: HSprite;
    public var orgues: Array<{ var e: HSprite; var s: Float; var t: Float; }>;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Golem", dmgTier, lifeTier);
        this.hei = 84.0;
        this.radius = 36.0;
        this.tcx = null;
        this.multGlobalCD = 0.5;
        super.setAffectResist(8, 0.5);
        this.isAngry = false;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Golem {
        var e: en.mob.Golem = new en.mob.Golem(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function setAngry(): Void {
        this.isAngry = true;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        super.setGlowColor(cast(this._infos.glowInnerColor, Int), 14025218, null, this.spr);
        this.initSkills();
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.orgues = ([] : Array<{ var e: HSprite; var s: Float; var t: Float; }>);
        var get2: SpriteLib = Assets.lib.get("atlas/golem.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/golem_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("stun", 11, null, function(): Bool {
        if (this.cd != null) {
            return this.cd.fastCheck.exists(46137344);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
        var flag: Bool;
        var flag2: Bool;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                        var cx: Int = this.cx;
                        var cy: Int = this.cy;
                        flag = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int = this.cx;
                    var cy2: Int = this.cy;
                    flag = cx2 >= 0 && cx2 < levelMap2.wid && cy2 >= 0 && cy2 < levelMap2.hei && levelMap2.collisions[cx2 + cy2 * levelMap2.wid] & 512 != 0;
                } else {
                    flag = false;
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
        var flag: Bool;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                        var cx: Int = this.cx;
                        var cy: Int = this.cy;
                        flag = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int = this.cx;
                    var cy2: Int = this.cy;
                    flag = cx2 >= 0 && cx2 < levelMap2.wid && cy2 >= 0 && cy2 < levelMap2.hei && levelMap2.collisions[cx2 + cy2 * levelMap2.wid] & 512 != 0;
                } else {
                    flag = false;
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
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("Idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "Idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "Idle", "stunIdle", null, null, null);
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var smoothSprite = null;
        var parentSprite: h2d.Object = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.fxEnemy, "fxGolemPunch", 0, null);
        if (parentSprite != null) {
            parentSprite.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (smoothSprite != null) {
            hSprite.smooth = smoothSprite;
        }
        this.fxPunch = hSprite;
        this.fxPunch.get_anim().play("fxGolemPunch", null, null).loop(null);
        this.fxPunch.alpha = 0.0;
        this._level.scroller.addChildAt(this.fxPunch, this.curLayer + 1);
        if (this.isAngry) {
            this.setAngry();
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "dashing") {
            this.spr.get_anim().stopWithStateAnims();
            super.lockAiS(super.getOldSkillInfos("megaPunch").lockAiAfter);
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(1170210816);
            this.tw.create_(function(): Dynamic {
                return this.fxPunch.alpha;
            }, function(alpha: Dynamic): Void {
                this.fxPunch.alpha = cast(alpha, Float);
            }, null, 0.0, null, 100.0);
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.punchArea = new tool.Area(72.0, cast 48);
        this.punchArea.setRelativePos(this, this.punchArea.widPx * 0.5, 0.0);
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("megaPunch");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(cast(inf.props.distance, Float), 3.0, null, null, null);
        atk.dynOnChargeStart = () -> {
        atk.playChargeSfx(null, null);
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        return;
    };
        atk.dynOnCharging = function(r): Void { this._level.fx.chargePunchGolem(this.__uid, (this.cx + this.xr) * 24.0 - this.dir * 50, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 96.0, r, 15700282); };
        atk.dynOnExecute = function(value: Float): Void {
                this.spr.get_anim().play("atk", null, null).loop(null).stopOnLastFrame();
                this.cd._setF(1170210816, 0.5 * this.cd.baseFps, false);
                this.get_mvWalk().hJump(this.dir * cast(inf.props.distance, Float) * 1.5, 0.0, 3.0, false);
                this.get_mvWalk().onEndJump = function() {
                var this2: en.mob.Golem = this;
                this.spr.get_anim().stopWithStateAnims();
                var lockAfter: Float = this.getOldSkillInfos("megaPunch").lockAiAfter;
                this.lockAiS(lockAfter);
                this.cd._unsetK(1170210816);
                var cdInst: tool.Cooldown.ToolCdInst;

                this.tw.create_(function(): Dynamic { return this2.fxPunch.alpha; }, function(alpha: Dynamic): Void {
                    this2.fxPunch.alpha = cast(alpha, Float);
                }, null, 0.0, null, 100.0);
                this.cancelVelocities();
            };
                var get4: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(1170210816);
                this.lockAiS(((get4 == null ? 0.0 : get4.frames)) / this.cd.baseFps + cast(inf.props.duration, Float));
                atk.playReleaseSfx(null, null);
                var _tween: Tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return this.fxPunch.alpha; }, function(atk_in: Dynamic): Void { this.fxPunch.alpha = cast(atk_in, Float); }, null, 1.0, 100.0);
                var reset: tool.Team.TeamIterator;
                if (this._team == null) {
                    reset = null;
                } else {
                    var team: tool.Team = this._team;
                    reset = team.opponentsIterator.reset(team);
                }
                while (reset.hasNext()) {
                    var next: Entity;
                    next = reset.next();
                    if (next.isDodgingWithoutParry()) {
                        continue;
                    }
                    var value3: Float;
                    if (next == null) {
                        value3 = 99999.0;
                    } else {
                        var k: Float = 0.020833333333333332;
                        var value4: Float = this.cx + this.xr - (next.cx + next.xr);
                        var value5: Float = this.cy + this.yr - k * this.hei - (next.cy + next.yr - k * next.hei);
                        value3 = value4 * value4 + value5 * value5;
                    }
                    if (value3 <= 9.0) {
                        var punchArea: tool.Area = this.punchArea;
                        var flag: Bool;
                        if (next.life > 0 && !next.destroyed) {
                            if (next.useRectHitbox) {
                                if (punchArea.isCircle) {
                                    var value6: Float;
                                    if (punchArea.relativeTo == null) {
                                        value6 = punchArea.x;
                                    } else {
                                        var relativeTo2: Entity;
                                        relativeTo2 = punchArea.relativeTo;
                                        value6 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + punchArea.x * punchArea.relativeTo.dir;
                                    }
                                    var flag2: Bool;
                                    if (value6 >= (next.cx + next.xr) * 24.0 - next.radius - punchArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                        var value7: Float;
                                        if (punchArea.relativeTo == null) {
                                            value7 = punchArea.x;
                                        } else {
                                            var relativeTo3: Entity;
                                            relativeTo3 = punchArea.relativeTo;
                                            value7 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + punchArea.x * punchArea.relativeTo.dir;
                                        }
                                        flag2 = value7 < (next.cx + next.xr) * 24.0 + next.radius + punchArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        flag2 = false;
                                    }
                                    var flag3: Bool;
                                    if (flag2) {
                                        var value8: Float;
                                        if (punchArea.relativeTo == null) {
                                            value8 = punchArea.y;
                                        } else {
                                            if (punchArea.relativeTo.affects[0].length > 0) {
                                                var relativeTo4: Entity;
                                                relativeTo4 = punchArea.relativeTo;
                                                value8 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - punchArea.relativeTo.hei * 0.5 + punchArea.y;
                                            } else {
                                                var relativeTo5: Entity;
                                                relativeTo5 = punchArea.relativeTo;
                                                value8 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + punchArea.y;
                                            }
                                        }
                                        flag3 = value8 >= (next.cy + next.yr) * 24.0 - next.hei * 0.5 - next.hei * 0.5 - punchArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        flag3 = false;
                                    }
                                    if (flag3) {
                                        var value9: Float;
                                        if (punchArea.relativeTo == null) {
                                            value9 = punchArea.y;
                                        } else {
                                            if (punchArea.relativeTo.affects[0].length > 0) {
                                                var relativeTo6: Entity;
                                                relativeTo6 = punchArea.relativeTo;
                                                value9 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - punchArea.relativeTo.hei * 0.5 + punchArea.y;
                                            } else {
                                                var relativeTo7: Entity;
                                                relativeTo7 = punchArea.relativeTo;
                                                value9 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + punchArea.y;
                                            }
                                        }
                                        flag = value9 < (next.cy + next.yr) * 24.0 - next.hei * 0.5 + next.hei * 0.5 + punchArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        flag = false;
                                    }
                                } else {
                                    var value10: Float;
                                    if (punchArea.relativeTo == null) {
                                        value10 = punchArea.x;
                                    } else {
                                        var relativeTo8: Entity;
                                        relativeTo8 = punchArea.relativeTo;
                                        value10 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + punchArea.x * punchArea.relativeTo.dir;
                                    }
                                    var flag4: Bool;
                                    if (value10 >= (next.cx + next.xr) * 24.0 - next.radius - punchArea.widPx * 0.5) {
                                        var value11: Float;
                                        if (punchArea.relativeTo == null) {
                                            value11 = punchArea.x;
                                        } else {
                                            var relativeTo9: Entity;
                                            relativeTo9 = punchArea.relativeTo;
                                            value11 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + punchArea.x * punchArea.relativeTo.dir;
                                        }
                                        flag4 = value11 < (next.cx + next.xr) * 24.0 + next.radius + punchArea.widPx * 0.5;
                                    } else {
                                        flag4 = false;
                                    }
                                    var flag6: Bool;
                                    if (flag4) {
                                        var value12: Float;
                                        if (punchArea.relativeTo == null) {
                                            value12 = punchArea.y;
                                        } else {
                                            if (punchArea.relativeTo.affects[0].length > 0) {
                                                var relativeTo10: Entity;
                                                relativeTo10 = punchArea.relativeTo;
                                                value12 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - punchArea.relativeTo.hei * 0.5 + punchArea.y;
                                            } else {
                                                var relativeTo11: Entity;
                                                relativeTo11 = punchArea.relativeTo;
                                                value12 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + punchArea.y;
                                            }
                                        }
                                        flag6 = value12 >= (next.cy + next.yr) * 24.0 - next.hei * 0.5 - next.hei * 0.5 - punchArea.heiPx * 0.5;
                                    } else {
                                        flag6 = false;
                                    }
                                    if (flag6) {
                                        var value13: Float;
                                        if (punchArea.relativeTo == null) {
                                            value13 = punchArea.y;
                                        } else {
                                            if (punchArea.relativeTo.affects[0].length > 0) {
                                                var relativeTo12: Entity;
                                                relativeTo12 = punchArea.relativeTo;
                                                value13 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - punchArea.relativeTo.hei * 0.5 + punchArea.y;
                                            } else {
                                                var relativeTo13: Entity;
                                                relativeTo13 = punchArea.relativeTo;
                                                value13 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + punchArea.y;
                                            }
                                        }
                                        flag = value13 < (next.cy + next.yr) * 24.0 - next.hei * 0.5 + next.hei * 0.5 + punchArea.heiPx * 0.5;
                                    } else {
                                        flag = false;
                                    }
                                }
                            } else {
                                if (punchArea.isCircle) {
                                    var value14: Float;
                                    if (punchArea.relativeTo == null) {
                                        value14 = punchArea.x;
                                    } else {
                                        var relativeTo14: Entity;
                                        relativeTo14 = punchArea.relativeTo;
                                        value14 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + punchArea.x * punchArea.relativeTo.dir;
                                    }
                                    var value15: Float;
                                    if (punchArea.relativeTo == null) {
                                        value15 = punchArea.y;
                                    } else {
                                        if (punchArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo15: Entity;
                                            relativeTo15 = punchArea.relativeTo;
                                            value15 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - punchArea.relativeTo.hei * 0.5 + punchArea.y;
                                        } else {
                                            var relativeTo16: Entity;
                                            relativeTo16 = punchArea.relativeTo;
                                            value15 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + punchArea.y;
                                        }
                                    }
                                    var value16: Float;
                                    value16 = (next.cx + next.xr) * 24.0;
                                    var value17: Float;
                                    value17 = (next.cy + next.yr) * 24.0 - next.hei * 0.5;
                                    flag = (value14 - value16) * (value14 - value16) + (value15 - value17) * (value15 - value17) <= (punchArea.widPx / 24.0 * 24.0 * 0.5 + next.radius) * (punchArea.widPx / 24.0 * 24.0 * 0.5 + next.radius);
                                } else {
                                    var value18: Float;
                                    if (punchArea.relativeTo == null) {
                                        value18 = punchArea.x;
                                    } else {
                                        var relativeTo17: Entity;
                                        relativeTo17 = punchArea.relativeTo;
                                        value18 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + punchArea.x * punchArea.relativeTo.dir;
                                    }
                                    var flag7: Bool;
                                    if ((next.cx + next.xr) * 24.0 >= value18 - punchArea.widPx * 0.5 - next.radius * 0.75) {
                                        var value19: Float;
                                        if (punchArea.relativeTo == null) {
                                            value19 = punchArea.x;
                                        } else {
                                            var relativeTo18: Entity;
                                            relativeTo18 = punchArea.relativeTo;
                                            value19 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + punchArea.x * punchArea.relativeTo.dir;
                                        }
                                        flag7 = (next.cx + next.xr) * 24.0 < value19 + punchArea.widPx * 0.5 + next.radius * 0.75;
                                    } else {
                                        flag7 = false;
                                    }
                                    var flag8: Bool;
                                    if (flag7) {
                                        var value20: Float;
                                        if (punchArea.relativeTo == null) {
                                            value20 = punchArea.y;
                                        } else {
                                            if (punchArea.relativeTo.affects[0].length > 0) {
                                                var relativeTo19: Entity;
                                                relativeTo19 = punchArea.relativeTo;
                                                value20 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - punchArea.relativeTo.hei * 0.5 + punchArea.y;
                                            } else {
                                                var relativeTo20: Entity;
                                                relativeTo20 = punchArea.relativeTo;
                                                value20 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + punchArea.y;
                                            }
                                        }
                                        flag8 = (next.cy + next.yr) * 24.0 - next.hei * 0.5 >= value20 - punchArea.heiPx * 0.5 - next.radius * 0.75;
                                    } else {
                                        flag8 = false;
                                    }
                                    if (flag8) {
                                        var value21: Float;
                                        if (punchArea.relativeTo == null) {
                                            value21 = punchArea.y;
                                        } else {
                                            if (punchArea.relativeTo.affects[0].length > 0) {
                                                var relativeTo21: Entity;
                                                relativeTo21 = punchArea.relativeTo;
                                                value21 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - punchArea.relativeTo.hei * 0.5 + punchArea.y;
                                            } else {
                                                var relativeTo22: Entity;
                                                relativeTo22 = punchArea.relativeTo;
                                                value21 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + punchArea.y;
                                            }
                                        }
                                        flag = (next.cy + next.yr) * 24.0 - next.hei * 0.5 < value21 + punchArea.heiPx * 0.5 + next.radius * 0.75;
                                    } else {
                                        flag = false;
                                    }
                                }
                            }
                        } else {
                            flag = false;
                        }
                        if (flag) {
                            next.cancelVelocities();
                            var createFromMob: tool.atk.AttackData;
                            var punchPower: Dynamic = this.getOldSkillInfos("megaPunch").power;
                            createFromMob = tool.atk.AttackUtils.createFromMob(this, punchPower, null);
                            tool.atk.AttackUtils.hit(createFromMob, next);
                            if (!Std.is(next, en.PerfectDodgeCollision)) {
                                if (next.affects[3].length <= 0) {
                                    this.cd._setF(591396864, 0.5 * this.cd.baseFps, false);
                                    this.get_mvWalk().cancelJump();
                                    this.cancelVelocities();
                                    next.bump((this.dir * 2) * ((createFromMob.isSuccess() ? 1.0 : 0.3)), -0.1, null);
                                    var this3: en.mob.Golem;
                                    this3 = this;
                                    this.spr.get_anim().stopWithStateAnims();
                                    var lockAfter: Float = this.getOldSkillInfos("megaPunch").lockAiAfter;
                                    this.lockAiS(lockAfter);
                                    this.cd._unsetK(1170210816);

                                    this.tw.create_(function(): Dynamic { return this3.fxPunch.alpha; }, function(this2: Dynamic): Void { this3.fxPunch.alpha = cast(this2, Float); }, null, 0.0, null, 100.0);
                                }
                            }
                        }
                    }
                }
        };
        atk.canUse = () -> this.isOnScreen;
        if (this.isAngry) {
            var inf1: Rows.MobSkillRow = super.getOldSkillInfos("stunGround");
            var stunGroundAttack: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
            stunGroundAttack.addFrontRect(cast(inf1.props.range, Int), 3.0, null, null, null);
            stunGroundAttack.setTimers(inf1.charge, inf1.coolDown, null);
            stunGroundAttack.dynOnChargeStart = () -> {
        this.spr.get_anim().play("smashLoad", null, null).loop(null);
        stunGroundAttack.playChargeSfx(null, null);
        return;
    };
            stunGroundAttack.dynOnAttackAnim = function(): Void {
                this.spr.get_anim().play("smash", null, null);
            };
            stunGroundAttack.dynOnExecute = (inf) -> {
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var o: tool.Team.TeamIterator;
        var levelMap4: LevelMap;
        var flag9: Bool;
        var levelMap5: LevelMap;
        var n3: Int;
        var n4: Int;
        for (i in 1...999) {
            if (this._level == null) {
                levelMap2 = null;
            } else {
                levelMap2 = this._level.map;
            }
            var this4: en.mob.Golem = this;
            if (!(levelMap2.hasColl((this4.cx + i), (this.cy + 1)) ? !((this._level == null ? null : this._level.map).hasColl((this.cx + i), this.cy)) : false)) {
                break;
            }
            this.addOrgue(this.cx + i, this.cy);
        }
        for (i in 0...999) {
            if (this._level == null) {
                levelMap3 = null;
            } else {
                levelMap3 = this._level.map;
            }
            var this5: en.mob.Golem = this;
            if (!(levelMap3.hasColl((this5.cx - i), (this.cy + 1)) ? !((this._level == null ? null : this._level.map).hasColl((this.cx - i), this.cy)) : false)) {
                break;
            }
            this.addOrgue(this.cx - i, this.cy);
        }
        this._level.viewport.shakeS(0.0, 1.0, 1.0);
        if (this._team == null) {
            o = null;
        } else {
            var team2: tool.Team = this._team;
            o = team2.opponentsIterator.reset(team2);
        }
        while (o.hasNext()) {
            var o1: Entity = o.next();
            if (o1.get_pf() == this.get_pf()) {
                if (o1._level != null) {
                    if ((o1._level == null ? null : o1._level.map) != null) {
                        flag9 = (o1._level == null ? null : o1._level.map).hasColl(o1.cx, (o1.cy + 1)) && o1.yr >= (o1._level == null ? null : o1._level.map).getGroundYr(o1.cx, o1.cy, o1.xr, o1.yr) && o1.dy == 0.0 || !o1.ignoreSlopes && Math.abs(o1.dy) < 0.1 && ({
                            var slopeMap: LevelMap = (o1._level == null ? null : o1._level.map);
                            var slopeX: Int = o1.cx;
                            var slopeY: Int = o1.cy;
                            slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                        });
                    } else {
                        flag9 = false;
                    }
                } else {
                    flag9 = false;
                }
            } else {
                flag9 = false;
            }
            if (flag9) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf1.power, null);
                a.addTag(7);
                a.addTag(9);
                a.addTag(14);
                tool.atk.AttackUtils.hit(a, o1);
                if (a.isSuccess()) {
                    o1.setAffectS(8, cast(inf1.props.stunTime, Float), true);
                }
            }
        }
        this.lockAiS(inf1.lockAiAfter);
        stunGroundAttack.playReleaseSfx(null, null);
        return;
    };
            stunGroundAttack.canUse = () -> this.isOnScreen;
        }
        var inf11: Rows.MobSkillRow = super.getOldSkillInfos("teleport");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf11);
        atk1.addSurroundingCircle(inf11.radius);
        atk1.dynOnChargeStart = function(): Void { atk1.playChargeSfx(null, null); };
        atk1.dynOnCharging = (atk) -> {
        var hasSetF: Bool;
        var value2: Float;
        var flag5: Bool;
        var levelMap: LevelMap;
        var n: Int;
        var n2: Int;
        hasSetF = this.cd._hasSetF(-2053111808, 0.1 * this.cd.baseFps, false);
        if (!hasSetF) {
            var nemesisTarget2: Entity = this.nemesisTarget;
            var nemesisTarget3: Entity = this.nemesisTarget;
            this._level.fx.golemTpBolt((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (nemesisTarget2.cx + nemesisTarget2.xr) * 24.0, (nemesisTarget3.cy + nemesisTarget3.yr) * 24.0 - nemesisTarget3.hei * 0.5, 16715008, 16745984, atk, true, null);
        }
        this._level.fx.chargeCaster(this.nemesisTarget, atk, 16745984);
        var nemesisTarget4: Entity = this.nemesisTarget;
        if (nemesisTarget4._level != null) {
            if ((nemesisTarget4._level == null ? null : nemesisTarget4._level.map) != null) {
                flag5 = (nemesisTarget4._level == null ? null : nemesisTarget4._level.map).hasColl(nemesisTarget4.cx, (nemesisTarget4.cy + 1)) && nemesisTarget4.yr >= (nemesisTarget4._level == null ? null : nemesisTarget4._level.map).getGroundYr(nemesisTarget4.cx, nemesisTarget4.cy, nemesisTarget4.xr, nemesisTarget4.yr) && nemesisTarget4.dy == 0.0 || !nemesisTarget4.ignoreSlopes && Math.abs(nemesisTarget4.dy) < 0.1 && ({
                    var slopeMap: LevelMap = (nemesisTarget4._level == null ? null : nemesisTarget4._level.map);
                    var slopeX: Int = nemesisTarget4.cx;
                    var slopeY: Int = nemesisTarget4.cy;
                    slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                });
            } else {
                flag5 = false;
            }
        } else {
            flag5 = false;
        }
        if (flag5 && this.nemesisTarget.get_pf() == this.get_pf()) {
            atk1.interrupt();
        }
        return;
    };
        atk1.dynOnChargeComplete = () -> {
        var viewport: Viewport = this._level.viewport;
        viewport.cd._setCd(226492416, 0.5 * viewport.cd.baseFps, false, null);
        this.lockAiS(0.75);
        var nemesisTarget2: Entity = this.nemesisTarget;
        var nemesisTarget3: Entity = this.nemesisTarget;
        this._level.fx.entityTeleport((nemesisTarget2.cx + nemesisTarget2.xr) * 24.0, (nemesisTarget3.cy + nemesisTarget3.yr) * 24.0 - nemesisTarget3.hei * 0.5, (cast(this.tcx, Int) : Int) * 24, this.cy * 24, 16737792);
        this.nemesisTarget.setPosCase(cast(this.tcx, Int), this.cy, null, null);
        this.lookAt(this.nemesisTarget);
        atk1.playReleaseSfx(null, null);
        this.tcx = null;
        return;
    };
        atk1.dynOnInterrupt = function(r): Void { this.tcx = null; };
    }

    public function addOrgue(tcx: Int, tcy: Int): Void {
        var n: Int = 5 + Std.random(2);
        for (i in 0...n) {
            var assetsFxEnemy: SpriteLib;
            assetsFxEnemy = Assets.fxEnemy;
            var rtChooser:Int->Int = null;
            var rtParent:Null<h2d.Object> = null;
            var rtFirst = 0;
            if (rtFirst < 0 || !assetsFxEnemy.groups.exists("golemOrgue") || (assetsFxEnemy.groups.get("golemOrgue") : LibGroup).frames.length <= rtFirst) {
                throw "Unknown group " + "golemOrgue";
            }
            var rtChooser2: ((Int) -> Int);
            rtChooser2 = (rtChooser == null ? Std.random : rtChooser);
            var n2: Null<Int> = rtChooser2((assetsFxEnemy.groups.get("golemOrgue") : LibGroup).frames.length);
            var rtSmooth:Null<Bool> = null;
            if (n2 == null) {
                n2 = 0;
            }
            var e: HSprite;
            e = new HSprite(assetsFxEnemy, "golemOrgue", n2);
            if (rtParent != null) {
                rtParent.addChild(e);
            }
            var ePivot: SpritePivot;
            ePivot = e.pivot;
            ePivot.centerFactorX = 0.0;
            ePivot.centerFactorY = 0.0;
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (rtSmooth != null) {
                e.smooth = rtSmooth;
            }
            var ePivot2: SpritePivot;
            ePivot2 = e.pivot;
            ePivot2.centerFactorX = 0.5;
            ePivot2.centerFactorY = 0.95;
            ePivot2.usingFactor = true;
            ePivot2.isUndefined = false;
            this._level.scroller.addChildAt(e, Const.DP_ROOM_MAIN);
            e.x = (tcx + 0.2 + 0.6 * i / n) * 24.0;
            e.y = (tcy + 1) * 24;
            var s: Float;
            s = 0.5 + Math.random() * 0.5;
            var scaleX: Float;
            scaleX = s * 1.5;
            e.scaleX = scaleX;
            e.scaleY = scaleX;
            this.orgues.push({ e: e, s: s, t: -0.2 + Math.random() * 0.2 });
        }
    }

    public override function setAttackTarget(t: Entity): Void {
        super.setAttackTarget(t);
        if (t != null) {
            this.nemesisTarget = this._level.game.hero;
        }
    }

    public override function onStep(): Void {
        super.onStep();
        if (!this.cd.fastCheck.exists(1170210816)) {
            return;
        }
        var reset: tool.Team.TeamIterator;
        if (this._team == null) {
            reset = null;
        } else {
            var team: tool.Team = this._team;
            reset = team.opponentsIterator.reset(team);
        }
        while (reset.hasNext()) {
            var next: Entity;
            next = reset.next();
            if (next.isDodgingWithoutParry()) {
                continue;
            }
            var value: Float;
            if (next == null) {
                value = 99999.0;
            } else {
                var value2: Float = this.cx + this.xr - (next.cx + next.xr);
                var value3: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (next.cy + next.yr - 0.020833333333333332 * next.hei);
                value = value2 * value2 + value3 * value3;
            }
            if (value <= 9.0) {
                var punchArea: tool.Area = this.punchArea;
                var flag: Bool;
                if (next.life > 0 && !next.destroyed) {
                    if (next.useRectHitbox) {
                        if (punchArea.isCircle) {
                            var value4: Float;
                            if (punchArea.relativeTo == null) {
                                value4 = punchArea.x;
                            } else {
                                var relativeTo2: Entity;
                                relativeTo2 = punchArea.relativeTo;
                                value4 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + punchArea.x * punchArea.relativeTo.dir;
                            }
                            var flag2: Bool;
                            if (value4 >= (next.cx + next.xr) * 24.0 - next.radius - punchArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value5: Float;
                                if (punchArea.relativeTo == null) {
                                    value5 = punchArea.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = punchArea.relativeTo;
                                    value5 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + punchArea.x * punchArea.relativeTo.dir;
                                }
                                flag2 = value5 < (next.cx + next.xr) * 24.0 + next.radius + punchArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag2 = false;
                            }
                            var flag3: Bool;
                            if (flag2) {
                                var value6: Float;
                                if (punchArea.relativeTo == null) {
                                    value6 = punchArea.y;
                                } else {
                                    if (punchArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity;
                                        relativeTo4 = punchArea.relativeTo;
                                        value6 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - punchArea.relativeTo.hei * 0.5 + punchArea.y;
                                    } else {
                                        var relativeTo5: Entity;
                                        relativeTo5 = punchArea.relativeTo;
                                        value6 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + punchArea.y;
                                    }
                                }
                                flag3 = value6 >= (next.cy + next.yr) * 24.0 - next.hei * 0.5 - next.hei * 0.5 - punchArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var value7: Float;
                                if (punchArea.relativeTo == null) {
                                    value7 = punchArea.y;
                                } else {
                                    if (punchArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity;
                                        relativeTo6 = punchArea.relativeTo;
                                        value7 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - punchArea.relativeTo.hei * 0.5 + punchArea.y;
                                    } else {
                                        var relativeTo7: Entity;
                                        relativeTo7 = punchArea.relativeTo;
                                        value7 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + punchArea.y;
                                    }
                                }
                                flag = value7 < (next.cy + next.yr) * 24.0 - next.hei * 0.5 + next.hei * 0.5 + punchArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                        } else {
                            var value8: Float;
                            if (punchArea.relativeTo == null) {
                                value8 = punchArea.x;
                            } else {
                                var relativeTo8: Entity;
                                relativeTo8 = punchArea.relativeTo;
                                value8 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + punchArea.x * punchArea.relativeTo.dir;
                            }
                            var flag4: Bool;
                            if (value8 >= (next.cx + next.xr) * 24.0 - next.radius - punchArea.widPx * 0.5) {
                                var value9: Float;
                                if (punchArea.relativeTo == null) {
                                    value9 = punchArea.x;
                                } else {
                                    var relativeTo9: Entity;
                                    relativeTo9 = punchArea.relativeTo;
                                    value9 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + punchArea.x * punchArea.relativeTo.dir;
                                }
                                flag4 = value9 < (next.cx + next.xr) * 24.0 + next.radius + punchArea.widPx * 0.5;
                            } else {
                                flag4 = false;
                            }
                            var flag5: Bool;
                            if (flag4) {
                                var value10: Float;
                                if (punchArea.relativeTo == null) {
                                    value10 = punchArea.y;
                                } else {
                                    if (punchArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity;
                                        relativeTo10 = punchArea.relativeTo;
                                        value10 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - punchArea.relativeTo.hei * 0.5 + punchArea.y;
                                    } else {
                                        var relativeTo11: Entity;
                                        relativeTo11 = punchArea.relativeTo;
                                        value10 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + punchArea.y;
                                    }
                                }
                                flag5 = value10 >= (next.cy + next.yr) * 24.0 - next.hei * 0.5 - next.hei * 0.5 - punchArea.heiPx * 0.5;
                            } else {
                                flag5 = false;
                            }
                            if (flag5) {
                                var value11: Float;
                                if (punchArea.relativeTo == null) {
                                    value11 = punchArea.y;
                                } else {
                                    if (punchArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity;
                                        relativeTo12 = punchArea.relativeTo;
                                        value11 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - punchArea.relativeTo.hei * 0.5 + punchArea.y;
                                    } else {
                                        var relativeTo13: Entity;
                                        relativeTo13 = punchArea.relativeTo;
                                        value11 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + punchArea.y;
                                    }
                                }
                                flag = value11 < (next.cy + next.yr) * 24.0 - next.hei * 0.5 + next.hei * 0.5 + punchArea.heiPx * 0.5;
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        if (punchArea.isCircle) {
                            var value12: Float;
                            if (punchArea.relativeTo == null) {
                                value12 = punchArea.x;
                            } else {
                                var relativeTo14: Entity;
                                relativeTo14 = punchArea.relativeTo;
                                value12 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + punchArea.x * punchArea.relativeTo.dir;
                            }
                            var value13: Float;
                            if (punchArea.relativeTo == null) {
                                value13 = punchArea.y;
                            } else {
                                if (punchArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity;
                                    relativeTo15 = punchArea.relativeTo;
                                    value13 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - punchArea.relativeTo.hei * 0.5 + punchArea.y;
                                } else {
                                    var relativeTo16: Entity;
                                    relativeTo16 = punchArea.relativeTo;
                                    value13 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + punchArea.y;
                                }
                            }
                            var value14: Float;
                            value14 = (next.cx + next.xr) * 24.0;
                            var value15: Float;
                            value15 = (next.cy + next.yr) * 24.0 - next.hei * 0.5;
                            flag = (value12 - value14) * (value12 - value14) + (value13 - value15) * (value13 - value15) <= (punchArea.widPx / 24.0 * 24.0 * 0.5 + next.radius) * (punchArea.widPx / 24.0 * 24.0 * 0.5 + next.radius);
                        } else {
                            var value16: Float;
                            if (punchArea.relativeTo == null) {
                                value16 = punchArea.x;
                            } else {
                                var relativeTo17: Entity;
                                relativeTo17 = punchArea.relativeTo;
                                value16 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + punchArea.x * punchArea.relativeTo.dir;
                            }
                            var flag6: Bool;
                            if ((next.cx + next.xr) * 24.0 >= value16 - punchArea.widPx * 0.5 - next.radius * 0.75) {
                                var value17: Float;
                                if (punchArea.relativeTo == null) {
                                    value17 = punchArea.x;
                                } else {
                                    var relativeTo18: Entity;
                                    relativeTo18 = punchArea.relativeTo;
                                    value17 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + punchArea.x * punchArea.relativeTo.dir;
                                }
                                flag6 = (next.cx + next.xr) * 24.0 < value17 + punchArea.widPx * 0.5 + next.radius * 0.75;
                            } else {
                                flag6 = false;
                            }
                            var flag7: Bool;
                            if (flag6) {
                                var value18: Float;
                                if (punchArea.relativeTo == null) {
                                    value18 = punchArea.y;
                                } else {
                                    if (punchArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity;
                                        relativeTo19 = punchArea.relativeTo;
                                        value18 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - punchArea.relativeTo.hei * 0.5 + punchArea.y;
                                    } else {
                                        var relativeTo20: Entity;
                                        relativeTo20 = punchArea.relativeTo;
                                        value18 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + punchArea.y;
                                    }
                                }
                                flag7 = (next.cy + next.yr) * 24.0 - next.hei * 0.5 >= value18 - punchArea.heiPx * 0.5 - next.radius * 0.75;
                            } else {
                                flag7 = false;
                            }
                            if (flag7) {
                                var value19: Float;
                                if (punchArea.relativeTo == null) {
                                    value19 = punchArea.y;
                                } else {
                                    if (punchArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity;
                                        relativeTo21 = punchArea.relativeTo;
                                        value19 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - punchArea.relativeTo.hei * 0.5 + punchArea.y;
                                    } else {
                                        var relativeTo22: Entity;
                                        relativeTo22 = punchArea.relativeTo;
                                        value19 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + punchArea.y;
                                    }
                                }
                                flag = (next.cy + next.yr) * 24.0 - next.hei * 0.5 < value19 + punchArea.heiPx * 0.5 + next.radius * 0.75;
                            } else {
                                flag = false;
                            }
                        }
                    }
                } else {
                    flag = false;
                }
                if (flag) {
                    next.cancelVelocities();
                    var createFromMob: tool.atk.AttackData;
                    createFromMob = tool.atk.AttackUtils.createFromMob(this, super.getOldSkillInfos("megaPunch").power, null);
                    tool.atk.AttackUtils.hit(createFromMob, next);
                    if (!Std.is(next, en.PerfectDodgeCollision)) {
                        if (next.affects[3].length <= 0) {
                            var cd2: tool.Cooldown;
                            cd2 = this.cd;
                            cd2._setF(591396864, 0.5 * this.cd.baseFps, false);
                            super.get_mvWalk().cancelJump();
                            super.cancelVelocities();
                            var value20: Float;
                            value20 = this.dir * 2;
                            var value21: Float;
                            value21 = (createFromMob.isSuccess() ? 1.0 : 0.3);
                            next.bump(value20 * value21, -0.1, null);
                            this.spr.get_anim().stopWithStateAnims();
                            super.lockAiS(super.getOldSkillInfos("megaPunch").lockAiAfter);
                            var cd3: tool.Cooldown;
                            cd3 = this.cd;
                            cd3._unsetK(1170210816);
                            var tw2: Tweenie;
                            tw2 = this.tw;

                            tw2.create_(function(): Dynamic { return this.fxPunch.alpha; }, function(alpha: Dynamic): Void { this.fxPunch.alpha = cast(alpha, Float); }, null, 0.0, null, 100.0);
                        }
                    }
                }
            }
        }
    }

    public override function behaviourAi(): Void {
        super.behaviourAi();
        if (this.nemesisTarget != null && !this.nemesisTarget.canBeDetected()) {
            this.nemesisTarget = null;
        }
        if (!this.isAngry && super.getLifeRatio() < 0.75) {
            this.setAngry();
        }
        var flag: Bool;
        if (this.nemesisTarget != null) {
            var nemesisTarget2: Entity = this.nemesisTarget;
            var value: Float;
            if (nemesisTarget2 == null) {
                value = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var value2: Float = this.cx + this.xr - (nemesisTarget2.cx + nemesisTarget2.xr);
                var value3: Float = this.cy + this.yr - roundtripScale * this.hei - (nemesisTarget2.cy + nemesisTarget2.yr - roundtripScale * nemesisTarget2.hei);
                value = value2 * value2 + value3 * value3;
            }
            flag = value <= 9.0;
        } else {
            flag = false;
        }
        if (flag && this.move.hasTarget()) {
            this.move.stop();
        }
        var flag2: Bool;
        if (this.nemesisTarget != null) {
            var nemesisTarget3: Entity = this.nemesisTarget;
            flag2 = this.dir != ((nemesisTarget3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (nemesisTarget3.cx + nemesisTarget3.xr) * 24.0 ? -1 : 1)));
        } else {
            flag2 = false;
        }
        if (flag2 && this.delayedVolte == null) {
            super.lookAtDelayed(this.nemesisTarget);
        }
        var flag3: Bool;
        if (!super.hasSkillCharging() && super.getOldSkill("teleport").isReady() && this.nemesisTarget != null) {
            var nemesisTarget4: Entity = this.nemesisTarget;
            if ((nemesisTarget4._level != null) && (((nemesisTarget4._level == null ? null : nemesisTarget4._level.map)) != null)) {
                var levelMap: LevelMap = (nemesisTarget4._level == null ? null : nemesisTarget4._level.map);
                var cx2: Int = nemesisTarget4.cx;
                var n: Int = nemesisTarget4.cy + 1;
                flag3 = levelMap.hasColl(cx2, n) && nemesisTarget4.yr >= (nemesisTarget4._level == null ? null : nemesisTarget4._level.map).getGroundYr(nemesisTarget4.cx, nemesisTarget4.cy, nemesisTarget4.xr, nemesisTarget4.yr) && nemesisTarget4.dy == 0.0 || !nemesisTarget4.ignoreSlopes && Math.abs(nemesisTarget4.dy) < 0.1 && ({
                    var levelMap2: LevelMap = (nemesisTarget4._level == null ? null : nemesisTarget4._level.map);
                    var cx: Int = nemesisTarget4.cx;
                    var cy: Int = nemesisTarget4.cy;
                    cx >= 0 && cx < levelMap2.wid && cy >= 0 && cy < levelMap2.hei && levelMap2.collisions[cx + cy * levelMap2.wid] & 512 != 0;
                });
            } else {
                flag3 = false;
            }
        } else {
            flag3 = false;
        }
        if (flag3 && this.nemesisTarget.canBeDetected() && super.get_pf() != null && this.nemesisTarget.get_pf() != super.get_pf()) {
            var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
            var n2: Int = this.cx + this.dir * 2;
            var cy2: Int = this.cy;
            var flag4: Bool = !levelMap3.hasColl(n2, cy2) && (this.dir == 1 && this.cx + this.dir * 2 < ({ var pf: Platform = super.get_pf(); pf.left + pf.wid - 1; }) || this.dir == -1 && this.cx + this.dir * 2 > super.get_pf().left);
            if (flag4) {
                this.tcx = this.cx + this.dir * 2;
            } else {
                var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                var n3: Int = this.cx - this.dir * 2;
                var cy3: Int = this.cy;
                var flag5: Bool = !levelMap4.hasColl(n3, cy3) && (this.dir == 1 && this.cx + this.dir * 2 > super.get_pf().left || this.dir == -1 && this.cx + this.dir * 2 < ({ var pf: Platform = super.get_pf(); pf.left + pf.wid - 1; }));
                if (flag5) {
                    this.tcx = this.cx - this.dir * 2;
                }
            }
            if (this.tcx != null) {
                super.getOldSkill("teleport").prepare(null);
            }
        }
        if (this.cd.fastCheck.exists(1226833920) && (super.isUnconscious() || super.moveBlocked())) {
            this.spr.get_anim().stopWithStateAnims();
            super.lockAiS(super.getOldSkillInfos("megaPunch").lockAiAfter);
            this.cd._unsetK(1170210816);
            this.tw.create_(function(): Dynamic {
                return this.fxPunch.alpha;
            }, function(alpha: Dynamic): Void {
                this.fxPunch.alpha = cast(alpha, Float);
            }, null, 0.0, null, 100.0);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        for (e in this.orgues) {
            var eE: HSprite;
            eE = e.e;
            if (eE != null && eE.parent != null) {
                eE.parent.removeChild(eE);
            }
        }
        this.orgues = null;
        var fxPunch: HSprite = this.fxPunch;
        if (fxPunch != null && fxPunch.parent != null) {
            fxPunch.parent.removeChild(fxPunch);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var fxPunch2: HSprite = this.fxPunch;
        fxPunch2.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        fxPunch2.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        var fxPunch3: HSprite = this.fxPunch;
        fxPunch3.scaleX = this.spr.scaleX;
        if (this.cd.fastCheck.exists(1170210816) && !this.cd._hasSetF(-2051014656, 0.05 * this.cd.baseFps, false)) {
            tool.OnionSkin.fromEntity(this, null, 16737792);
        }
        for (e in this.orgues) {
            e.e.set_visible(e.t >= 0.0);
            e.t += 0.01 * super.get_tmod();
            if (e.t < 0.4) {
                var eE: HSprite;
                eE = e.e;
                eE.scaleX += ((e.s - e.e.scaleX) * 0.15);
                var eE2: HSprite;
                eE2 = e.e;
                eE2.scaleY += ((e.s - e.e.scaleY) * 0.15);
            } else {
                if (e.t >= 0.7 && e.t < 1.0) {
                    var eE3: HSprite;
                    eE3 = e.e;
                    eE3.scaleX += (e.s * 1.5 - e.e.scaleX) * 0.1;
                    var eE4: HSprite;
                    eE4 = e.e;
                    eE4.scaleY += (e.s * 1.5 - e.e.scaleY) * 0.1;
                } else {
                    var eE5: HSprite;
                    eE5 = e.e;
                    eE5.scaleX += ((0.0 - e.e.scaleX) * 0.25);
                    var eE6: HSprite;
                    eE6 = e.e;
                    eE6.scaleY += ((0.0 - e.e.scaleY) * 0.25);
                    if (e.e.scaleY <= 0.05) {
                        var eE7: HSprite;
                        eE7 = e.e;
                        if (eE7 != null && eE7.parent != null) {
                            eE7.parent.removeChild(eE7);
                        }
                        this.orgues.remove(e);
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Golem.__eclids;
    }
}
