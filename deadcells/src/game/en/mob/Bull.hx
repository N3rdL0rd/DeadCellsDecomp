// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import tool.Cooldown.__ClosureCtx_12637;

class Bull extends en.Mob {
    public static var __eclids: Array<Int> = [13852, 32068, 38538];

    @:s public var currentTarget: Entity;
    public var infCharge: Rows.MobSkillRow;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Bull", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 16.32;
        this.currentTarget = null;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Bull {
        var e: en.mob.Bull = new en.mob.Bull(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/zombie.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/zombie0_n.png", hxd.res.Image) : hxd.res.Image)));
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
        var cx: Int;
        var cy: Int;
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
                if ((levelMap.hasColl(arg0Cx, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        cx = this.cx;
                        cy = this.cy;
                        flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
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
        var cx: Int;
        var cy: Int;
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
                if ((levelMap.hasColl(arg0Cx, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        cx = this.cx;
                        cy = this.cy;
                        flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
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
        var cx: Int;
        var cy: Int;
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
                if ((levelMap.hasColl(arg0Cx, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        cx = this.cx;
                        cy = this.cy;
                        flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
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
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.infCharge = super.getOldSkillInfos("charge");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(this.infCharge);
        atk.addFrontRect(50.0, 3.0, null, null, null);
        atk.canUseOn = (e) -> this.get_pf() != null && e.get_pf() == this.get_pf();
        atk.dynOnExecute = function(this_) {
        var play: AnimManager = this.spr.get_anim().play("atkB", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 0.5;
        }
        this._level.fx.jumpFrom((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 16711680);
        var fx: HParticle = this._level.fx.playAnimOld("fxAirDash", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 1, 0.5, atk.getCastSpeed(), false);
        fx.a = 0.4;
        var fxT: h2d.Tile = fx.t;
        fxT.dx = -Std.int(0.5 * fxT.width);
        fxT.dy = -Std.int(0.7 * fxT.height);
        fx.animXr = 0.5;
        fx.animYr = 0.7;
        this.get_mvWalk().hJump(this.dir * (cast(this.infCharge.props.distance, Float) + 50.0), 0.0, 2.5, false);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(134217728, 2.0 * this.cd.baseFps, false);
        return;
    };
        atk.dynOnChargeStart = function(): Void {
            this.spr.get_anim().play("atkLoadB", null, null).loop(null);
        };
    }

    public function interruptCharge(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(134217728);
        this.currentTarget = null;
        super.get_mvWalk().cancelJump();
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (!this.cd.fastCheck.exists(134217728) || this.currentTarget != null || !e._targetable || !e.isOpponent(this)) {
            return;
        }
        var h: en.Hero = cast e;
        if (h != null && h.affects[3].length > 0) {
            return;
        }
        this.currentTarget = e;
        var ad = tool.atk.AttackUtils.createFromMob(this, this.infCharge.power, null);
        ad.onHit = function(source, target) {
            if (ad.hitResult == HitResult.Block) {
                this.interruptCharge();
            }
        };
        tool.atk.AttackUtils.hit(ad, this.currentTarget);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(134217728)) {
            if (this.dx >= -0.1 && this.dx <= 0.1) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._unsetK(134217728);
                if (this.currentTarget != null) {
                    var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                    var colData: Int;
                    colData = levelMap.collisions[this.cx + this.dir + this.cy * levelMap.wid];
                    if (colData & 1 != 0) {
                        tool.atk.AttackUtils.createFromMobAndHit(this, this.infCharge.power, null, this.currentTarget);
                        this.currentTarget.bump(0.75 * -this.dir, -0.75, null);
                    } else {
                        this.currentTarget.bump(0.75 * this.dir, -0.75, null);
                    }
                    this.currentTarget.setAffectS(8, 1.0);
                    this.currentTarget = null;
                }
            }
            this._level.fx.tailLine(this, 16711680, 0.7, 10.0, null);
        }
        if (this.currentTarget != null) {
            this.currentTarget.setPosPixel((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 10.0);
            this.currentTarget.setAffectS(8, 0.1);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Bull.__eclids;
    }
}
