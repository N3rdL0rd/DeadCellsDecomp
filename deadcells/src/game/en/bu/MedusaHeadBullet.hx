// This file has been completely decompiled.
package en.bu;

import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import level.LevelAudio.Event;

class MedusaHeadBullet extends en.Bullet {
    public static var __eclids: Array<Int> = [42607, 1428, 38538];

    public var weapon: tool.Cooldown.Weapon;
    public var weaponMedusaHead: tool.weap.MedusaHead;
    public var atkAoe: tool.atk.AttackData;
    public var owner: Entity;
    public var itemInf: Rows.ItemRow2;
    public var aoeSkillInf: Rows.StrikeRow;
    public var hasReachedMaxDist: Bool;
    public var fakeOriginX: Float;
    public var fakeOriginY: Float;
    public var storedCoveredDist: Float;
    public var baseDx: Float;
    public var isMoving: Bool = true;
    public var DEATH_FX_DURATION: Float = 1.0;
    public var DEATH_FX_DURATION_BEFORE_INVISIBLE: Float = 0.1;
    public var DEATH_FX_DISAPPEAR_TWEEN_DURATION: Float = 0.1;
    public var DEATH_FX_COLOR_1: Int = 16777215;
    public var DEATH_FX_COLOR_2: Int = 16723712;

    public function new(weapon: tool.Cooldown.Weapon, atkRoll: tool.atk.AttackData, atkAoe: tool.atk.AttackData) {
        this.weapon = weapon;
        this.weaponMedusaHead = Std.downcast(weapon, tool.weap.MedusaHead);
        this.atkAoe = atkAoe;
        this.owner = weapon.owner;
        this.itemInf = (cast weapon.itemInf);
        this.aoeSkillInf = weapon.wInfos.strikeChain[1];
        super(this.owner, atkRoll, cast(this.itemInf.props.ang, Float), this.itemInf.props.speed, null);
        this.radius = cast(this.itemInf.props.size, Float) * 24.0;
        this.baseDx = this.dx;
        this.hitFrequency = cast(weapon.get_curSkillInf().props.tick, Float);
        this.hei = 12.0;
        var dir: Int = (this.owner.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
        this.dx *= this.dir;
        this.collisionMode = CollisionMode.Normal;
        this.ignoreOneWays = true;
        this.autoSetDir = false;
        this.switchToMagicOnPierce = false;
        this.useRectHitbox = true;
        this.pierceCount += 99999;
        this.maxDist = cast(this.itemInf.props.range, Float) * 24.0;
        super.enableDefaultGravity(null);
        this.isHeavy = true;
    }

    public override function initOrigin(x: Float, y: Float): Void {
        var levelMap: LevelMap;
        var flag: Bool;
        var flag2: Bool;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var flag3: Bool;
        var flag4: Bool;
        var flag5: Bool;
        var levelMap4: LevelMap;
        super.initOrigin(x, y);
        if (this._level == null) {
            levelMap = null;
        } else {
            levelMap = this._level.map;
        }
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        var flag6: Bool = cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei && levelMap.collisions[cx2 + cy2 * levelMap.wid] & 512 != 0;
        if (flag6) {
            var flag7: Bool = cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei && levelMap.collisions[cx2 + cy2 * levelMap.wid] & 512 != 0;
            var flag8: Bool = ({ var ny: Int = cy2 + 1; cx2 >= 0 && cx2 < levelMap.wid && ny >= 0 && ny < levelMap.hei && levelMap.collisions[cx2 + (cy2 + 1) * levelMap.wid] & 8 != 0; });
            if (flag7) {
                if (levelMap.collisions[cx2 + cy2 * levelMap.wid] & 1024 != 0) {
                    flag = ({ var nx: Int = cx2 - 1; nx >= 0 && nx < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei && levelMap.collisions[cx2 - 1 + cy2 * levelMap.wid] & 8 != 0; });
                } else {
                    flag = ({ var nx: Int = cx2 + 1; nx >= 0 && nx < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei && levelMap.collisions[cx2 + 1 + cy2 * levelMap.wid] & 8 != 0; });
                }
            } else {
                flag = false;
            }
            flag2 = !(flag7 && (flag8 || flag));
        } else {
            flag2 = false;
        }
        if (flag2) {
            if (this._level == null) {
                levelMap2 = null;
            } else {
                levelMap2 = this._level.map;
            }
            this.yr = levelMap2.getGroundYr(this.cx, this.cy, this.xr, cast 0);
            super.initOrigin((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0);
        } else {
            if (this._level == null) {
                levelMap3 = null;
            } else {
                levelMap3 = this._level.map;
            }
            var cx3: Int = this.cx;
            var n: Int = this.cy - 1;
            var isSlope: Bool = cx3 >= 0 && cx3 < levelMap3.wid && n >= 0 && n < levelMap3.hei && levelMap3.collisions[cx3 + n * levelMap3.wid] & 512 != 0;
            if (isSlope) {
                var flag9: Bool = cx3 >= 0 && cx3 < levelMap3.wid && n >= 0 && n < levelMap3.hei && levelMap3.collisions[cx3 + n * levelMap3.wid] & 512 != 0;
                var flag10: Bool = ({ var ny: Int = n + 1; cx3 >= 0 && cx3 < levelMap3.wid && ny >= 0 && ny < levelMap3.hei && levelMap3.collisions[cx3 + (n + 1) * levelMap3.wid] & 8 != 0; });
                if (flag9) {
                    if (levelMap3.collisions[cx3 + n * levelMap3.wid] & 1024 != 0) {
                        flag3 = ({ var nx: Int = cx3 - 1; nx >= 0 && nx < levelMap3.wid && n >= 0 && n < levelMap3.hei && levelMap3.collisions[cx3 - 1 + n * levelMap3.wid] & 8 != 0; });
                    } else {
                        flag3 = ({ var nx: Int = cx3 + 1; nx >= 0 && nx < levelMap3.wid && n >= 0 && n < levelMap3.hei && levelMap3.collisions[cx3 + 1 + n * levelMap3.wid] & 8 != 0; });
                    }
                } else {
                    flag3 = false;
                }
                flag4 = flag9 && (flag10 || flag3);
                flag5 = !flag4;
            } else {
                flag5 = false;
            }
            if (flag5) {
                this.cy--;
                if (this._level == null) {
                    levelMap4 = null;
                } else {
                    levelMap4 = this._level.map;
                }
                this.yr = levelMap4.getGroundYr(this.cx, this.cy, this.xr, cast 0);
                super.initOrigin((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0);
            }
        }
    }

    public override function init(): Void {
        super.init();
        this.fakeOriginX = this.ox;
        this.fakeOriginY = this.oy;
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var e: Event = la.playEventOn((cast loader.loadCache("sfx/enm/enm_pirate_balls_loop.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        e.volume = 0.0;
        e.holdWhile(function(): Bool {
        if (this.life > 0 && !this.destroyed && !this.destroyed) {
            return this.isMoving;
        }
        return false;
    }, true, 0.1, function(chan: hxd.snd.Channel) {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var value: LevelMap;
        var cx: Int;
        var cy: Int;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = (this._level == null ? null : this._level.map); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        var target: Float = (flag ? 1.0 : 0.0);
        chan.set_volume(chan.volume + (target - chan.volume) * 0.1);
    });
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/MedusaHead.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/MedusaHead0_n.png", hxd.res.Image) : hxd.res.Image)));
        var sprPivot: SpritePivot = this.spr.pivot;
        sprPivot.centerFactorX = 0.5;
        sprPivot.centerFactorY = 0.5;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
        var spr: HSprite = this.spr;
        spr.rotation = 0.0;
        this.spr.get_anim().play("AtkMedusaSpinning", null, null).loop(null);
    }

    public override function setSpriteTransform(): Void {
        var spr: HSprite = this.spr;
        var sprScaleX: Float = this.spr.scaleX;
        spr.scaleX = (sprScaleX < 0.0 ? -sprScaleX : sprScaleX) * this.dir;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.frict < 1.0 && this.isMoving) {
            var lerpVal: Float = Math.abs(this.dx) / this.baseDx;
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = lerpVal;
            }
        }
    }

    public override function getCoveredDistSqr(): Float {
        var value: Float = (this.cx + this.xr) * 24.0;
        var value2: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var fakeOriginX2: Float = this.fakeOriginX;
        var fakeOriginY2: Float = this.fakeOriginY;
        return (value - fakeOriginX2) * (value - fakeOriginX2) + (value2 - fakeOriginY2) * (value2 - fakeOriginY2) + this.storedCoveredDist;
    }

    public override function onTouchValidTarget(e: Entity): Void {
        if (!this.isMoving) {
            return;
        }
        if (this.weapon.item.hasAffix("UnstableHead")) {
            var bumpDir: Int = (e == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1));
            e.bump(bumpDir * cast(this.aoeSkillInf.props.bump, Float), -cast(this.aoeSkillInf.props.bump, Float) * 0.8, null);
        }
        this._level.viewport.shakeS(0.5, 0.5, 0.2);
        super.onTouchValidTarget(e);
    }

    public override function onTouchGround(): Void {
        this.dy = this.bdy = 0.0;
        var curFallHeight: Float = super.getCurFallHeight();
        var heightMul: Float = 1.0 + (curFallHeight < 0.0 ? 0.0 : (curFallHeight > 1.5 ? 1.5 : curFallHeight));
        this._level.viewport.shakeS(0.2 * heightMul, 0.6 * heightMul, 0.2 * heightMul);
        this._level.fx.stoneExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 9.600000000000001 * heightMul, 3355443, null, null);
    }

    public override function onTouchWall(wDir: Int): Void {
        var dir: Int = (-wDir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
        var dx2: Float = this.dx;
        this.dx = (dx2 < 0.0 ? -dx2 : dx2) * this.dir;
        this.storedCoveredDist = this.getCoveredDistSqr();
        this.fakeOriginX = (this.cx + this.xr) * 24.0;
        this.fakeOriginY = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        this._level.fx.stoneHit((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, -wDir, 1118481);
        this._level.viewport.shakeS(0.7, 0.3, 0.2);
    }

    public override function onHitWall(): Void {
        var self: MedusaHeadBullet = this;
        var dir: Int = (self.dir * -1 >= 0 ? 1 : -1);
        if (self.onDirChange != null && self.dir != dir) {
            self.onDirChange(dir);
        }
        @:bypassAccessor self.dir = dir;
    }

    public override function reachMaxDist(): Void {
        if (!this.hasReachedMaxDist) {
            this.hasReachedMaxDist = true;
            this.frict = cast(this.itemInf.props.frict, Float);
            this.delayer.addS(null, this.trigger, cast(this.itemInf.props.duration, Float));
        }
    }

    public function forceTrigger(): Void {
        if (this.isMoving && !this.destroyed) {
            this.delayer.cancelEverything();
            this.trigger();
            return;
        }
    }

    public function trigger(): Void {
        var owner2: Entity = this.owner;
        if (owner2.life <= 0 || owner2.destroyed) {
            return;
        }
        this.delayer.addS(null, this.startVanish, cast(this.itemInf.props.duration2, Float));
        this.frict = 0.0;
        this.isMoving = false;
        var play: AnimManager = this.spr.get_anim().play("AtkMedusaPetrification", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 1.5;
        }
        play.stopOnLastFrame();
        var areaRadius: Float = 0.5 * this.aoeSkillInf.area.width * 24.0;
        var aoeArea: tool.Area = new tool.Area(areaRadius, null);
        aoeArea.setRelativePos(this, 0.0, 0.0);
        this._level.fx.kickShockWave((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, areaRadius, 12231073);
        this._level.viewport.shakeS(1.2, 1.2, 0.2);
        var value: Null<Float> = 0.1;
        var value2: Null<Float> = 0.05;
        if (value2 == null) {
            value2 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        this._level.fx.customMask(12231073, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
        Boot.ME.slowMo(0.05, 0.0, true, null);
        FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 12231073, 600.0, 2.2, 1.0, null);
        this.atkAoe.onHit = function(b: Entity, e: Entity) {
        var bumpDir: Int;
        if (!this.atkAoe.isSuccess()) {
            return;
        }
        if (e == null) {
            bumpDir = this.dir;
        } else {
            bumpDir = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        e.bump(bumpDir * cast(this.aoeSkillInf.props.bump, Float), -cast(this.aoeSkillInf.props.bump, Float) * 0.75, null);
    };
        this._level.lAudio.playEventAt(hxd.Res.load(this.aoeSkillInf.sfxRelease).toSound(), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        var owner3: Entity = this.owner;
        var reset: tool.Team.TeamMobIterator;
        if (owner3._team == null) {
            reset = null;
        } else {
            var team: tool.Team = owner3._team;
            reset = team.opponentMobsIterator.reset(team);
        }
        while (reset.team.opposingTeams != null) {
            if (reset.teamIdx >= reset.team.opposingTeams.length) {
                break;
            }
            if (reset.team.opposingTeams[reset.teamIdx] != null) {
                if (reset.memberIdx >= reset.team.opposingTeams[reset.teamIdx].asMobs.length) {
                    break;
                }
                var e: en.Mob = reset.next();
                var flag: Bool;
                if (e.life > 0 && !e.destroyed) {
                    if (e.useRectHitbox) {
                        if (aoeArea.isCircle) {
                            var value3: Float;
                            if (aoeArea.relativeTo == null) {
                                value3 = aoeArea.x;
                            } else {
                                var aoeAreaRelativeTo: Entity;
                                aoeAreaRelativeTo = aoeArea.relativeTo;
                                value3 = (aoeAreaRelativeTo.cx + aoeAreaRelativeTo.xr) * 24.0 + aoeArea.x * aoeArea.relativeTo.dir;
                            }
                            var flag2: Bool;
                            if (value3 >= (e.cx + e.xr) * 24.0 - e.radius - aoeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value4: Float;
                                if (aoeArea.relativeTo == null) {
                                    value4 = aoeArea.x;
                                } else {
                                    var aoeAreaRelativeTo2: Entity;
                                    aoeAreaRelativeTo2 = aoeArea.relativeTo;
                                    value4 = (aoeAreaRelativeTo2.cx + aoeAreaRelativeTo2.xr) * 24.0 + aoeArea.x * aoeArea.relativeTo.dir;
                                }
                                flag2 = value4 < (e.cx + e.xr) * 24.0 + e.radius + aoeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag2 = false;
                            }
                            var flag3: Bool;
                            if (flag2) {
                                var value5: Float;
                                if (aoeArea.relativeTo == null) {
                                    value5 = aoeArea.y;
                                } else {
                                    if (aoeArea.relativeTo.affects[0].length > 0) {
                                        var aoeAreaRelativeTo3: Entity;
                                        aoeAreaRelativeTo3 = aoeArea.relativeTo;
                                        value5 = (aoeAreaRelativeTo3.cy + aoeAreaRelativeTo3.yr) * 24.0 - aoeArea.relativeTo.hei * 0.5 + aoeArea.y;
                                    } else {
                                        var aoeAreaRelativeTo4: Entity;
                                        aoeAreaRelativeTo4 = aoeArea.relativeTo;
                                        value5 = (aoeAreaRelativeTo4.cy + aoeAreaRelativeTo4.yr) * 24.0 - aoeAreaRelativeTo4.hei * 0.5 + aoeArea.y;
                                    }
                                }
                                flag3 = value5 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - aoeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var value6: Float;
                                if (aoeArea.relativeTo == null) {
                                    value6 = aoeArea.y;
                                } else {
                                    if (aoeArea.relativeTo.affects[0].length > 0) {
                                        var aoeAreaRelativeTo5: Entity;
                                        aoeAreaRelativeTo5 = aoeArea.relativeTo;
                                        value6 = (aoeAreaRelativeTo5.cy + aoeAreaRelativeTo5.yr) * 24.0 - aoeArea.relativeTo.hei * 0.5 + aoeArea.y;
                                    } else {
                                        var aoeAreaRelativeTo6: Entity;
                                        aoeAreaRelativeTo6 = aoeArea.relativeTo;
                                        value6 = (aoeAreaRelativeTo6.cy + aoeAreaRelativeTo6.yr) * 24.0 - aoeAreaRelativeTo6.hei * 0.5 + aoeArea.y;
                                    }
                                }
                                flag = value6 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + aoeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                        } else {
                            var value7: Float;
                            if (aoeArea.relativeTo == null) {
                                value7 = aoeArea.x;
                            } else {
                                var aoeAreaRelativeTo7: Entity;
                                aoeAreaRelativeTo7 = aoeArea.relativeTo;
                                value7 = (aoeAreaRelativeTo7.cx + aoeAreaRelativeTo7.xr) * 24.0 + aoeArea.x * aoeArea.relativeTo.dir;
                            }
                            var flag4: Bool;
                            if (value7 >= (e.cx + e.xr) * 24.0 - e.radius - aoeArea.widPx * 0.5) {
                                var value8: Float;
                                if (aoeArea.relativeTo == null) {
                                    value8 = aoeArea.x;
                                } else {
                                    var aoeAreaRelativeTo8: Entity;
                                    aoeAreaRelativeTo8 = aoeArea.relativeTo;
                                    value8 = (aoeAreaRelativeTo8.cx + aoeAreaRelativeTo8.xr) * 24.0 + aoeArea.x * aoeArea.relativeTo.dir;
                                }
                                flag4 = value8 < (e.cx + e.xr) * 24.0 + e.radius + aoeArea.widPx * 0.5;
                            } else {
                                flag4 = false;
                            }
                            var flag5: Bool;
                            if (flag4) {
                                var value9: Float;
                                if (aoeArea.relativeTo == null) {
                                    value9 = aoeArea.y;
                                } else {
                                    if (aoeArea.relativeTo.affects[0].length > 0) {
                                        var aoeAreaRelativeTo9: Entity;
                                        aoeAreaRelativeTo9 = aoeArea.relativeTo;
                                        value9 = (aoeAreaRelativeTo9.cy + aoeAreaRelativeTo9.yr) * 24.0 - aoeArea.relativeTo.hei * 0.5 + aoeArea.y;
                                    } else {
                                        var aoeAreaRelativeTo10: Entity;
                                        aoeAreaRelativeTo10 = aoeArea.relativeTo;
                                        value9 = (aoeAreaRelativeTo10.cy + aoeAreaRelativeTo10.yr) * 24.0 - aoeAreaRelativeTo10.hei * 0.5 + aoeArea.y;
                                    }
                                }
                                flag5 = value9 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - aoeArea.heiPx * 0.5;
                            } else {
                                flag5 = false;
                            }
                            if (flag5) {
                                var value10: Float;
                                if (aoeArea.relativeTo == null) {
                                    value10 = aoeArea.y;
                                } else {
                                    if (aoeArea.relativeTo.affects[0].length > 0) {
                                        var aoeAreaRelativeTo11: Entity;
                                        aoeAreaRelativeTo11 = aoeArea.relativeTo;
                                        value10 = (aoeAreaRelativeTo11.cy + aoeAreaRelativeTo11.yr) * 24.0 - aoeArea.relativeTo.hei * 0.5 + aoeArea.y;
                                    } else {
                                        var aoeAreaRelativeTo12: Entity;
                                        aoeAreaRelativeTo12 = aoeArea.relativeTo;
                                        value10 = (aoeAreaRelativeTo12.cy + aoeAreaRelativeTo12.yr) * 24.0 - aoeAreaRelativeTo12.hei * 0.5 + aoeArea.y;
                                    }
                                }
                                flag = value10 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + aoeArea.heiPx * 0.5;
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        if (aoeArea.isCircle) {
                            var value11: Float;
                            if (aoeArea.relativeTo == null) {
                                value11 = aoeArea.x;
                            } else {
                                var aoeAreaRelativeTo13: Entity;
                                aoeAreaRelativeTo13 = aoeArea.relativeTo;
                                value11 = (aoeAreaRelativeTo13.cx + aoeAreaRelativeTo13.xr) * 24.0 + aoeArea.x * aoeArea.relativeTo.dir;
                            }
                            var value12: Float;
                            if (aoeArea.relativeTo == null) {
                                value12 = aoeArea.y;
                            } else {
                                if (aoeArea.relativeTo.affects[0].length > 0) {
                                    var aoeAreaRelativeTo14: Entity;
                                    aoeAreaRelativeTo14 = aoeArea.relativeTo;
                                    value12 = (aoeAreaRelativeTo14.cy + aoeAreaRelativeTo14.yr) * 24.0 - aoeArea.relativeTo.hei * 0.5 + aoeArea.y;
                                } else {
                                    var aoeAreaRelativeTo15: Entity;
                                    aoeAreaRelativeTo15 = aoeArea.relativeTo;
                                    value12 = (aoeAreaRelativeTo15.cy + aoeAreaRelativeTo15.yr) * 24.0 - aoeAreaRelativeTo15.hei * 0.5 + aoeArea.y;
                                }
                            }
                            var value13: Float;
                            value13 = (e.cx + e.xr) * 24.0;
                            var value14: Float;
                            value14 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                            flag = (value11 - value13) * (value11 - value13) + (value12 - value14) * (value12 - value14) <= (aoeArea.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (aoeArea.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                        } else {
                            var value15: Float;
                            if (aoeArea.relativeTo == null) {
                                value15 = aoeArea.x;
                            } else {
                                var aoeAreaRelativeTo16: Entity;
                                aoeAreaRelativeTo16 = aoeArea.relativeTo;
                                value15 = (aoeAreaRelativeTo16.cx + aoeAreaRelativeTo16.xr) * 24.0 + aoeArea.x * aoeArea.relativeTo.dir;
                            }
                            var flag6: Bool;
                            if ((e.cx + e.xr) * 24.0 >= value15 - aoeArea.widPx * 0.5 - e.radius * 0.75) {
                                var value16: Float;
                                if (aoeArea.relativeTo == null) {
                                    value16 = aoeArea.x;
                                } else {
                                    var aoeAreaRelativeTo17: Entity;
                                    aoeAreaRelativeTo17 = aoeArea.relativeTo;
                                    value16 = (aoeAreaRelativeTo17.cx + aoeAreaRelativeTo17.xr) * 24.0 + aoeArea.x * aoeArea.relativeTo.dir;
                                }
                                flag6 = (e.cx + e.xr) * 24.0 < value16 + aoeArea.widPx * 0.5 + e.radius * 0.75;
                            } else {
                                flag6 = false;
                            }
                            var flag7: Bool;
                            if (flag6) {
                                var value17: Float;
                                if (aoeArea.relativeTo == null) {
                                    value17 = aoeArea.y;
                                } else {
                                    if (aoeArea.relativeTo.affects[0].length > 0) {
                                        var aoeAreaRelativeTo18: Entity;
                                        aoeAreaRelativeTo18 = aoeArea.relativeTo;
                                        value17 = (aoeAreaRelativeTo18.cy + aoeAreaRelativeTo18.yr) * 24.0 - aoeArea.relativeTo.hei * 0.5 + aoeArea.y;
                                    } else {
                                        var aoeAreaRelativeTo19: Entity;
                                        aoeAreaRelativeTo19 = aoeArea.relativeTo;
                                        value17 = (aoeAreaRelativeTo19.cy + aoeAreaRelativeTo19.yr) * 24.0 - aoeAreaRelativeTo19.hei * 0.5 + aoeArea.y;
                                    }
                                }
                                flag7 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= value17 - aoeArea.heiPx * 0.5 - e.radius * 0.75;
                            } else {
                                flag7 = false;
                            }
                            if (flag7) {
                                var value18: Float;
                                if (aoeArea.relativeTo == null) {
                                    value18 = aoeArea.y;
                                } else {
                                    if (aoeArea.relativeTo.affects[0].length > 0) {
                                        var aoeAreaRelativeTo20: Entity;
                                        aoeAreaRelativeTo20 = aoeArea.relativeTo;
                                        value18 = (aoeAreaRelativeTo20.cy + aoeAreaRelativeTo20.yr) * 24.0 - aoeArea.relativeTo.hei * 0.5 + aoeArea.y;
                                    } else {
                                        var aoeAreaRelativeTo21: Entity;
                                        aoeAreaRelativeTo21 = aoeArea.relativeTo;
                                        value18 = (aoeAreaRelativeTo21.cy + aoeAreaRelativeTo21.yr) * 24.0 - aoeAreaRelativeTo21.hei * 0.5 + aoeArea.y;
                                    }
                                }
                                flag = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < value18 + aoeArea.heiPx * 0.5 + e.radius * 0.75;
                            } else {
                                flag = false;
                            }
                        }
                    }
                } else {
                    flag = false;
                }
                if (!flag) {
                    continue;
                }
                tool.atk.AttackUtils.hit(this.atkAoe, e);
            } else {
                break;
            }
        }
    }

    public function startVanish(): Void {
        this.delayer.addS(null, this.vanish, this.DEATH_FX_DURATION);
        this.delayer.addS(null, this.tweenDisappear, this.DEATH_FX_DURATION_BEFORE_INVISIBLE);
        var deathFx: HSprite = this._level.fx.playWeaponFx(this, "fxMedusaHeadFlamme", 1.0, null, this.DEATH_FX_COLOR_1, this.DEATH_FX_COLOR_2);
        var anim: AnimManager = deathFx.get_anim();
        var deathFxDuration: Float = this.DEATH_FX_DURATION;
        if (!anim.destroyed && anim.stack.length > 0) {
            var sprLib: SpriteLib = anim.spr.lib;
            var group: String = anim.stack[0].group;
            var currentGroup: LibGroup = (group == null ? sprLib.currentGroup : sprLib.groups.get(group));
            var speed: Float = currentGroup.anim.length * (1.0 / deathFxDuration / 30.0);
            anim.stack[anim.stack.length - 1].speed = speed;
        }
        this.tryToResetWeapon();
    }

    public function tweenDisappear(): Void {
        var vec: h3d.Vector = new h3d.Vector(1.0, 1.0, 1.0, 1.0);
        this.spr.blendMode = h2d.BlendMode.Add;
        var tween = this.tw.create_(
            function(): Dynamic { return vec.w; },
            function(value: Dynamic): Void { vec.w = cast(value, Float); },
            null, 0.0, null, this.DEATH_FX_DISAPPEAR_TWEEN_DURATION * 1000.0
        );
        tween.onUpdate = () -> {
            if (this.outlineShader != null) {
                this.outlineShader.color.w = vec.w;
            }
        };
        this.spr.color = vec;
    }

    public function tryToResetWeapon(): Void {
        if (this.weaponMedusaHead != null && this.weaponMedusaHead.spawnedBullet == this) {
            this.weaponMedusaHead.reset();
        }
    }

    public override function destroy(): Void {
        this.tryToResetWeapon();
        super.destroy();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return MedusaHeadBullet.__eclids;
    }
}
