// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;

class Curser extends en.Mob {
    public static var __eclids: Array<Int> = [22574, 32068, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Curser", dmgTier, lifeTier);
        this.hei = 72.0;
        this.radius = 16.32;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Curser {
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
    this.animationTracks = Assets.getAnimationTracks(({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Curser_tracks.json", hxd.res.Resource); }));
    this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        var flag2: Bool;
        if (this._level != null) {
            levelMap = (this._level == null ? null : this._level.map);
            if (levelMap != null) {
                levelMap2 = (this._level == null ? null : this._level.map);
                if (levelMap2.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    levelMap3 = (this._level == null ? null : this._level.map);
                    groundYr = levelMap3.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap4 = (this._level == null ? null : this._level.map);
                            flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap4 = (this._level == null ? null : this._level.map);
                        flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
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
    this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
    this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        if (this._level != null) {
            levelMap = (this._level == null ? null : this._level.map);
            if (levelMap != null) {
                levelMap2 = (this._level == null ? null : this._level.map);
                if (levelMap2.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    levelMap3 = (this._level == null ? null : this._level.map);
                    groundYr = levelMap3.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap4 = (this._level == null ? null : this._level.map);
                            flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap4 = (this._level == null ? null : this._level.map);
                        flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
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
    this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
    this.spr.get_anim().registerStateAnim("idle", 0, null, null);
    this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
    this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
}

    public override function initSkills(): Void {
        super.initSkills();
        var projectileAtk: tool.skill.MobSkill = (cast super.getSkill("projectile") : tool.skill.MobSkill);
        var projectileSkill: tool.skill.SkillProjectile = projectileAtk.getProjectile("curse");
        projectileSkill.spawnCustomBullet = function(attackData: tool.atk.AttackData, __lam1: Float): en.Bullet {
                var sprite: String = projectileSkill.sprite;
                if (sprite == null) {
                    sprite = "smallArrow";
                }
                var bullet: en.bu.HomingBullet = new en.bu.HomingBullet(this, this.aTarget, attackData, __lam1, projectileSkill.speed, sprite, cast(projectileAtk.infos.props.duration, Float));
                bullet.init();
                var bmp: Null<Float> = projectileAtk.infos.props.bump;
                bullet.bump(cast(bmp, Float) * Math.cos(__lam1), cast(bmp, Float) * Math.sin(__lam1), null);
                var loop: AnimManager = bullet.spr.get_anim().play(projectileSkill.sprite, null, null).loop(null);
                if (!loop.destroyed && loop.stack.length > 0) {
                    loop.stack[loop.stack.length - 1].speed = 0.5;
                }
                bullet.beforeHit = function(attackData: Entity, __lam1: tool.atk.AttackData) {
                if (__lam1 != null && Std.is(attackData, en.Hero)) {
                    tool.atk.AttackUtils.hit(__lam1, attackData);
                    if (__lam1.hitResult != HitResult.Miss && __lam1.hitResult != HitResult.Block) {
                        (cast attackData : en.Hero).curse(cast(projectileAtk.infos.props.count, Int), null, true);
                    }
                }
            };
                return bullet;
        };
    }

    public override function inDetectArea(e: Entity): Bool {
        var roomAt: Room;
        if (this._level == null) {
            roomAt = null;
        } else {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            roomAt = levelMap.getRoomAt(this.cx, this.cy);
        }
        var flag: Bool;
        if (roomAt != null) {
            var roomAt2: Room;
            if (e._level == null) {
                roomAt2 = null;
            } else {
                var levelMap2: LevelMap = (e._level == null ? null : e._level.map);
                roomAt2 = levelMap2.getRoomAt(e.cx, e.cy);
            }
            if (roomAt2 != null) {
                var n: Int;
                if (this._level == null) {
                    n = -1;
                } else {
                    var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int;
                    cx2 = this.cx;
                    var cy2: Int;
                    cy2 = this.cy;
                    var cellToRoom: Int = (cx2 >= 0 && cx2 < levelMap3.wid && cy2 >= 0 && cy2 < levelMap3.hei ? levelMap3.cellToRoom[cx2 + cy2 * levelMap3.wid] : -1);
                    n = cellToRoom;
                }
                var n2: Int;
                if (e._level == null) {
                    n2 = -1;
                } else {
                    var levelMap4: LevelMap = (e._level == null ? null : e._level.map);
                    var eCx: Int;
                    eCx = e.cx;
                    var eCy: Int;
                    eCy = e.cy;
                    var cellToRoom2: Int = (eCx >= 0 && eCx < levelMap4.wid && eCy >= 0 && eCy < levelMap4.hei ? levelMap4.cellToRoom[eCx + eCy * levelMap4.wid] : -1);
                    n2 = cellToRoom2;
                }
                flag = n == n2 || (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).isConnected((e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy)));
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        var value: Float;
        if (flag) {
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

        var value5: Float;
        if (this.affects[33].length > 0) {
            var value6: Float = this.cy - e.cy;
            value5 = ((value6 < 0.0 ? -value6 : value6) <= 3.0 ? 0.75 : 0.4);
        } else {
            value5 = 1.0;
        }
        return value <= (cast 15) * value5;
        } else {
            return false;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Curser.__eclids;
    }
}
