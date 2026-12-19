// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;

enum __ClosureCtx_12769 {
    Ctx(arg0: tool.skill.MobSkill, arg1: tool.skill.SkillProjectile, arg2: en.mob.Curser);
}

class Curser extends en.Mob {
    public static var __eclids: Array<Int> = [22574, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Curser);

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Curser", dmgTier, lifeTier);
        this.hei = 72.0;
        this.radius = 16.32;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Curser {
        var e: en.mob.Curser = new en.mob.Curser(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0 + this.dir * 50;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 44.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Curser.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Curser0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.animationTracks = Assets.getAnimationTracks(hxd.Res.get_loader().loadCache("atlas/Curser_tracks.json", hxd.res.Resource));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        var var71: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[arg0Cx + var28 * var26.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (!var18) {
            var71 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !var71;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[arg0Cx + var28 * var26.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (var18) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var projectileAtk: tool.skill.MobSkill = (cast super.getSkill("projectile") : tool.skill.MobSkill);
        var projectileSkill: tool.skill.SkillProjectile = projectileAtk.getProjectile("curse");
        projectileSkill.spawnCustomBullet = (__lam0: tool.atk.AttackData, __lam1: Float) -> __anon_27742(__ClosureCtx_12769.Ctx(projectileAtk, projectileSkill, this), __lam0, __lam1);
    }

    public override function inDetectArea(e: Entity): Bool {
        var var2: Room;
        if (this._level == null) {
            var2 = null;
        } else {
            var var4: LevelMap;
            if (this._level == null) {
                var4 = null;
            } else {
                var4 = this._level.map;
            }
            var2 = var4.getRoomAt(this.cx, this.cy);
        }
        var var84: Bool;
        if (var2 != null) {
            var var30: Room;
            if (e._level == null) {
                var30 = null;
            } else {
                var var32: LevelMap;
                if (e._level == null) {
                    var32 = null;
                } else {
                    var32 = e._level.map;
                }
                var30 = var32.getRoomAt(e.cx, e.cy);
            }
            if (var30 != null) {
                var var38: Int;
                if (this._level == null) {
                    var38 = -1;
                } else {
                    var var40: LevelMap;
                    if (this._level == null) {
                        var40 = null;
                    } else {
                        var40 = this._level.map;
                    }
                    var cx2: Int;
                    cx2 = this.cx;
                    var cy2: Int;
                    cy2 = this.cy;
                    var var48: Int;
                    if (cx2 >= 0 && cx2 < var40.wid && cy2 >= 0 && cy2 < var40.hei) {
                        var48 = var40.cellToRoom[cx2 + cy2 * var40.wid];
                    } else {
                        var48 = -1;
                    }
                    var38 = var48;
                }
                var var53: Int;
                if (e._level == null) {
                    var53 = -1;
                } else {
                    var var55: LevelMap;
                    if (e._level == null) {
                        var55 = null;
                    } else {
                        var55 = e._level.map;
                    }
                    var eCx: Int;
                    eCx = e.cx;
                    var eCy: Int;
                    eCy = e.cy;
                    var var67: Int;
                    if (eCx >= 0 && eCx < var55.wid && eCy >= 0 && eCy < var55.hei) {
                        var67 = var55.cellToRoom[eCx + eCy * var55.wid];
                    } else {
                        var67 = -1;
                    }
                    var53 = var67;
                }
                if (var38 != var53) {
                    var var72: Room;
                    if (this._level == null) {
                        var72 = null;
                    } else {
                        var var74: LevelMap;
                        if (this._level == null) {
                            var74 = null;
                        } else {
                            var74 = this._level.map;
                        }
                        var72 = var74.getRoomAt(this.cx, this.cy);
                    }
                    var var15: Room;
                    if (e._level == null) {
                        var15 = null;
                    } else {
                        var var80: LevelMap;
                        if (e._level == null) {
                            var80 = null;
                        } else {
                            var80 = e._level.map;
                        }
                        var15 = var80.getRoomAt(e.cx, e.cy);
                    }
                    var84 = var72.isConnected(var15);
                } else {
                    var84 = true;
                }
            } else {
                var84 = false;
            }
        } else {
            var84 = false;
        }
        var var16: Float;
        if (var84) {
            if (e == null) {
                var16 = 99999.0;
            } else {
                var var85: Float;
                if (e == null) {
                    var85 = 99999.0;
                } else {
                    var var92: Float;
                    var92 = this.cx + this.xr - (e.cx + e.xr);
                    var var105: Float;
                    var105 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var85 = var92 * var92 + var105 * var105;
                }
                var16 = Math.sqrt(var85);
            }
        } else {
            return false;
        }
        var var123: Float;
        if (this.affects[33].length > 0) {
            var var118: Float = this.cy - e.cy;
            var123 = ((var118 < 0.0 ? -var118 : var118) <= 3.0 ? 0.75 : 0.4);
        } else {
            var123 = 1.0;
        }
        return var16 <= (cast 15) * var123;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Curser.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Curser.__clid;
    }

    public static function __anon_27742(projectileAtk: __ClosureCtx_12769, projectileSkill: tool.atk.AttackData, this_: Float): en.Bullet {
        var var3: String = (switch (projectileAtk) { case __ClosureCtx_12769.Ctx(_, __param, _): __param; }).sprite;
        if (var3 == null) {
            var3 = "smallArrow";
        }
        var bullet: en.bu.HomingBullet = new en.bu.HomingBullet((switch (projectileAtk) { case __ClosureCtx_12769.Ctx(_, _, __param): __param; }), (switch (projectileAtk) { case __ClosureCtx_12769.Ctx(_, _, __param): __param; }).aTarget, projectileSkill, this_, (switch (projectileAtk) { case __ClosureCtx_12769.Ctx(_, __param, _): __param; }).speed, var3, cast((switch (projectileAtk) { case __ClosureCtx_12769.Ctx(__param, _, _): __param; }).infos.props.duration, Float));
        bullet.init();
        var bmp: Null<Float> = (switch (projectileAtk) { case __ClosureCtx_12769.Ctx(__param, _, _): __param; }).infos.props.bump;
        bullet.bump(cast(bmp, Float) * Math.cos(this_), cast(bmp, Float) * Math.sin(this_), null);
        var loop2: AnimManager = bullet.spr.get_anim().play((switch (projectileAtk) { case __ClosureCtx_12769.Ctx(_, __param, _): __param; }).sprite, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = 0.5;
        }
        bullet.beforeHit = function(projectileSkill: Entity, this_: tool.atk.AttackData) {
        if (this_ != null && Std.is(projectileSkill, en.Hero)) {
            tool.atk.AttackUtils.hit(this_, projectileSkill);
            if (this_.hitResult != HitResult.Miss && this_.hitResult != HitResult.Block) {
                (cast projectileSkill : en.Hero).curse(cast((switch (projectileAtk) { case __ClosureCtx_12769.Ctx(__param, _, _): __param; }).infos.props.count, Int), null, true);
            }
        }
    };
        return bullet;
    }
}
