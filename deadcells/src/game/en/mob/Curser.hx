// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;

class Curser extends en.Mob {
    public static var __eclids: Array<Int> = [22574, 32068, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Curser", dmgTier, lifeTier);
        this.hei = 72.0;
        this.radius = 16.32;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Curser {
        var e: en.mob.Curser = new en.mob.Curser(lvl, x, y, dmgTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0 + this.dir * 50;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 44.0;
    }

    public override function initGfx(): Void {
    super.initGfx();
    var lib: SpriteLib = Assets.lib.get("atlas/Curser.atlas");
    super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.Curser0_n));
    this.animationTracks = Assets.getAnimationTracks(hxd.Res.atlas.Curser_tracks);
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
            return this.cd.has("land");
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
        projectileSkill.spawnCustomBullet = function(skillData: tool.atk.AttackData, ang: Float): en.Bullet {
                var sprite: String = projectileSkill.sprite;
                if (sprite == null) {
                    sprite = "smallArrow";
                }
                var bullet: en.bu.HomingBullet = new en.bu.HomingBullet(this, this.aTarget, skillData, ang, projectileSkill.speed, sprite, cast(projectileAtk.infos.props.duration, Float));
                bullet.init();
                var bmp: Null<Float> = projectileAtk.infos.props.bump;
                bullet.bump(cast(bmp, Float) * Math.cos(ang), cast(bmp, Float) * Math.sin(ang), null);
                var loop: AnimManager = bullet.spr.get_anim().play(projectileSkill.sprite, null, null).loop(null);
                if (!loop.destroyed && loop.stack.length > 0) {
                    loop.stack[loop.stack.length - 1].speed = 0.5;
                }
                bullet.beforeHit = function(skillData: Entity, ang: tool.atk.AttackData) {
                if (ang != null && Std.is(skillData, en.Hero)) {
                    tool.atk.AttackUtils.hit(ang, skillData);
                    if (ang.hitResult != HitResult.Miss && ang.hitResult != HitResult.Block) {
                        (cast skillData : en.Hero).curse(cast(projectileAtk.infos.props.count, Int), null, true);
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
                var cellToRoom2: Int;
                if (this._level == null) {
                    cellToRoom2 = -1;
                } else {
                    var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int;
                    cx2 = this.cx;
                    var cy2: Int;
                    cy2 = this.cy;
                    var cellToRoom: Int = (cx2 >= 0 && cx2 < levelMap3.wid && cy2 >= 0 && cy2 < levelMap3.hei ? levelMap3.cellToRoom[cx2 + cy2 * levelMap3.wid] : -1);
                    cellToRoom2 = cellToRoom;
                }
                var cellToRoom: Int;
                if (e._level == null) {
                    cellToRoom = -1;
                } else {
                    var levelMap4: LevelMap = (e._level == null ? null : e._level.map);
                    var eCx: Int;
                    eCx = e.cx;
                    var eCy: Int;
                    eCy = e.cy;
                    var cellToRoom2: Int = (eCx >= 0 && eCx < levelMap4.wid && eCy >= 0 && eCy < levelMap4.hei ? levelMap4.cellToRoom[eCx + eCy * levelMap4.wid] : -1);
                    cellToRoom = cellToRoom2;
                }
                flag = cellToRoom2 == cellToRoom || (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).isConnected((e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy)));
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        var dist: Float;
        if (flag) {
            if (e == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var dx: Float;
                    dx = this.cx + this.xr - (e.cx + e.xr);
                    var centerY: Float;
                    centerY = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }

        var value5: Float;
        if (this.affects[33].length > 0) {
            var dy: Float = this.cy - e.cy;
            value5 = ((dy < 0.0 ? -dy : dy) <= 3.0 ? 0.75 : 0.4);
        } else {
            value5 = 1.0;
        }
        return dist <= (cast 15) * value5;
        } else {
            return false;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Curser.__eclids;
    }
}
