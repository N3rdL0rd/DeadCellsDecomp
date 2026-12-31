// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;

class BackShield extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.BackShield {
        var e: en.mob.BackShield = new en.mob.BackShield(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [7178, 32068, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "BackShield", dmgTier, lifeTier);
        this.hei = 43.2;
        this.radius = 24.0;
        this.baseWeight = 10.0;
        super.setAffectS(97, 99999.0, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), null);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/goat.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/goat_n.png", hxd.res.Image) : hxd.res.Image)));
        var spr: HSprite = this.spr;
        var scaleX: Float = 0.9 + Math.random() * 0.09999999999999998;
        spr.scaleX = scaleX;
        spr.scaleY = scaleX;
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("defend", 4, null, function(): Bool {
            if (this.cd.fastCheck.exists(2134900736)) {
                return !this.hasSkillCharging();
            }
            return false;
        });
        this.spr.get_anim().registerStateAnim("fall", 3, null, function(): Bool {
            var get2: LevelMap;
            var levelMap: LevelMap;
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
        this.spr.get_anim().registerStateAnim("land", 2, null, function(): Bool {
            var get2: LevelMap;
            var levelMap: LevelMap;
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
                return this.cd.fastCheck.exists(65011712);
            }
            return false;
        });
        this.spr.get_anim().registerStateAnim("walk", 1, null, function(): Bool {
            var get2: LevelMap;
            var levelMap: LevelMap;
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
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("cc1");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(6.0, 2.5, null, null, null);
        atk.dynOnChargeStart = function(): Void {
    this.spr.get_anim().play("atkLoad", null, null).loop(null);
};
        atk.dynOnExecute = function(_arg: Float) {
        this.spr.get_anim().play("atk", null, null);
        var d: Int = this.dir * 3;
        this._level.fx.entityHorizontalTeleport(this, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.cx + this.xr) * 24.0 + d * 24, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 16742656);
        var value: Float = this.dir * 0.33;
        if (this.life > 0 && !this.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (this.dx + this.bdx + (value < 0.0 ? -value : value)) * 5.0;
            var value3: Float;
            if (this.get_pf() == null) {
                value3 = 0.0;
            } else {
                var value4: Float = this.cx + this.xr;
                var left: Int;
                if (n == -1) {
                    left = this.get_pf().left;
                } else {
                    var pf: Platform = this.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var value5: Float = value4 - left;
                value3 = (value5 < 0.0 ? -value5 : value5);
            }
            if (value2 < value3) {
                this.bump(value, 0.0, true);
            }
        }
    };
        atk.dynOnTouchEntity = function(this_: Entity): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("cc2");
        atk = super.createOldMobSkill(inf1);
        atk.dynOnChargeStart = function(): Void {
            this.spr.get_anim().play("atkLoad", null, null).loop(null);
        };
        atk.dynOnExecute = function(_arg: Float) {
        this.spr.get_anim().play("atk", null, null);
        var d: Int = this.dir * 3;
        this._level.fx.entityHorizontalTeleport(this, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.cx + this.xr) * 24.0 + d * 24, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 16711680);
        this.setPosCase(this.cx + d, this.cy, null, null);
    };
        atk.dynOnTouchEntity = function(inf: Entity): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf1.power, null, inf);
        };
    }

    public override function setDirDelayed(d: Int): Bool {
        if (this.cd.fastCheck.exists(2134900736) && d != this.dir) {
            return false;
        }
        return super.setDirDelayed(d);
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        super.applyAttackResult(a);
        if (a.hitResult == HitResult.Block) {
            if (!this.cd._hasSetF(515899392, 0.2 * this.cd.baseFps, false)) {
                this._level.fx.hitLines((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, -this.dir, 16777215, null);
            }
            var audioTmp = this._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/weapon/weapon_shield_block.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.6 + Math.random() * 0.20000000000000007, null, null);
            if (a.hasTag(18) || a.source != null && Std.is(a.source, en.Hero) && a.carrier == null && !a.hasTag(14) && !a.hasTag(29)) {
                var value: Null<Float>;
                value = 0.1;
                if (value == null) {
                    value = 0.35;
                }
                this._level.fx.customMask(2142719, cast(value, Float), 0.04, 0.1, 0.15000000000000002, null);
                a.source.bump(-a.source.dir * 0.1, -0.3, null);
                a.source.setAffectS(8, 0.5);
            }
            if (!this.elite) {
                this.move.stop();
                if (this.delayedVolte != null) {
                    super.onDelayedVolteCancel();
                    this.delayedVolte = null;
                }
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                cd3._setF(2134900736, this.cd.baseFps, false);
                super.lockAiS(0.3);
            }
        }
    }

    public override function contactAttack(e: Entity): Void {
        if (!super.isFacing(e)) {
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
                    if (value5 >= 49.0) {
                        this.move.goto(this.aTarget.cx, this.aTarget.cy);
                    } else {
                        this.move.stop();
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.BackShield.__eclids;
    }
}
