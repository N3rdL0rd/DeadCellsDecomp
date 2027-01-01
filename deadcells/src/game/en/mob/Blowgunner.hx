// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;

class Blowgunner extends en.Mob {
    public static var __eclids: Array<Int> = [18300, 32068, 38538];

    public var shootOffsetDist: Float;
    public var shootOffsetX: Float;
    public var shootOffsetY: Float;
    public var shoot: tool.skill.OldMobSkill;
    public var teleJump: tool.skill.mobSkill.TeleJump;
    public var teleJumpInf: Data.Mob_skill;
    @:s public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;
    @:s public var distAngMax: Float = 1.2566000000000002;
    public var shootAng: Null<Float> = 0.0;
    @:s public var aimingSpot: tool.CPoint;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Blowgunner", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 16.32;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Blowgunner {
        var e: en.mob.Blowgunner = new en.mob.Blowgunner(lvl, x, y, dmgTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public function get_blowgunTracks(): Array<Int> {
        if (this.animationTracks != null) {
            return (this.animationTracks.get("atk") : haxe.ds.StringMap<Dynamic>).get("boneGun");
        }
        return null;
    }

    public override function get_shootX(): Float {
        if (this.shootAng != null && this.animationTracks != null) {
            var px: Float = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir;
            var frame: Int = this.spr.frame;
            return px + (this.get_blowgunTracks() : tool.AnimationTrack.AnimationTrack).x(frame) * this.dir;
        }
        return (this.cx + this.xr) * 24.0 + 24 * this.dir * (this.shootOffsetX + this.shootOffsetDist);
    }

    public override function get_shootY(): Float {
        if (this.shootAng != null && this.animationTracks != null) {
            var py: Float = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY;
            var frame: Int = this.spr.frame;
            return py + (this.get_blowgunTracks() : tool.AnimationTrack.AnimationTrack).y(frame);
        }
        return (this.cy + this.yr) * 24.0 + 24.0 * this.shootOffsetY;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/Blowgunner.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.Blowgunner0_n));
        this.animationTracks = Assets.getAnimationTracks(hxd.Res.atlas.Blowgunner_tracks);
        super.setGlowColor(16744448, 16711680, null, null);
        this.spr.get_anim().registerStateAnim("jump", 20, null, function(): Bool {
            if (this.cd.has("teleJumping")) {
                var frames: Float = this.cd.getF("teleJumping");
                return frames / this.cd.baseFps >= 0.1;
            }
            return false;
        });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
            var flag: Bool;
            if (this._level != null) {
                if (this.getLevelMap() != null) {
                    var levelMap: LevelMap = this.getLevelMap();
                    if (levelMap.hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var levelMap2: LevelMap = this.getLevelMap();
                        var cx: Int = this.cx;
                        var cy: Int = this.cy;
                        flag = cx >= 0 && cx < levelMap2.wid && cy >= 0 && cy < levelMap2.hei && levelMap2.collisions[cx + cy * levelMap2.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            var flag2: Bool;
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
                if (this.getLevelMap() != null) {
                    var levelMap: LevelMap = this.getLevelMap();
                    if (levelMap.hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var levelMap2: LevelMap = this.getLevelMap();
                        var cx: Int = this.cx;
                        var cy: Int = this.cy;
                        flag = cx >= 0 && cx < levelMap2.wid && cy >= 0 && cy < levelMap2.hei && levelMap2.collisions[cx + cy * levelMap2.wid] & 512 != 0;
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
                return this.cd.has("land");
            }
            return false;
        });
        this.spr.get_anim().registerStateAnim("walk", 2, cast 3, () -> this.isWalking() && this.aTarget != null);
        this.spr.get_anim().registerStateAnim("walk", 1, null, () -> this.isWalking() && this.aTarget == null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "jump", "stunIdle", null, null, null);
    }

    public function getJumpingSpot(): { var x: Int; var y: Int; } {
        var dh: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast Bresenham.getDisc(this.cx, this.cy, Std.int(cast(this.teleJumpInf.props.distance, Float))) : Array<h2d.col.IPoint>));
        dh.keepOnly(function(element1) {
            var levelMap: LevelMap = this.getLevelMap();
            var noColl: Bool = levelMap.platformGrid[element1.x + (element1.y + 1) * levelMap.wid] != this.get_pf()
                && !(this.getLevelMap().hasColl(element1.x, (element1.y - 1)));
            var noColl2: Bool = noColl && !(this.getLevelMap().hasColl(element1.x, element1.y));
            var hasColl: Bool;
            hasColl = noColl2 && this.getLevelMap().hasColl(element1.x, (element1.y + 1));
            var hasColl2: Bool = hasColl && this.getLevelMap().hasColl((element1.x + 1), (element1.y + 1));
            var hasColl3: Bool = hasColl2 && this.getLevelMap().hasColl((element1.x - 1), (element1.y + 1));
            return hasColl3;
        });
        dh.score(function(element2) return element2.y > this.cy ? -100.0 : 0.0);
        if (this.aTarget != null) {
            dh.score(function(element3) {
                var levelMap7: LevelMap = this.getLevelMap();
                return levelMap7.platformGrid[element3.x + (element3.y + 1) * levelMap7.wid] != this.aTarget.get_pf() ? 20.0 : 0.0;
            });
            dh.score(function(element4) {
                var aTarget2: Entity = this.aTarget;
                var aTargetCellX: Float = aTarget2.cx + aTarget2.xr;
                var aTargetCenterY: Float = aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei;
                var value3: Float = element4.x + 0.5;
                var value4: Float = element4.y + 0.5;
                return Math.sqrt((aTargetCellX - value3) * (aTargetCellX - value3) + (aTargetCenterY - value4) * (aTargetCenterY - value4)) * 2.0;
            });
            dh.score(function(element5) return this.aTarget.sightCheckCase(element5.x, element5.y - 1, true, null) ? 5.0 : 0.0);
            dh.score(function(element6) {
                var aTarget3: Entity = this.aTarget;
                var aTargetCellX: Float = aTarget3.cx + aTarget3.xr;
                var aTargetCenterY: Float = aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei;
                var value7: Float = element6.x + 0.5;
                var value8: Float = element6.y + 0.5;
                return Math.sqrt((aTargetCellX - value7) * (aTargetCellX - value7) + (aTargetCenterY - value8) * (aTargetCenterY - value8)) <= (cast 11 : Float) ? 5.0 : 0.0;
            });
        }
        dh.score(function(element7) {
            var viewport: Viewport = this._level.viewport;
            var margin: Int = 100;
            var value9: Float = element7.x * 24 - viewport.x;
            var flag3: Bool;
            if ((value9 < 0.0 ? -value9 : value9) <= ((viewport.wid >> 1) + margin : Float)) {
                var value10: Float = element7.y * 24 - viewport.y;
                flag3 = (value10 < 0.0 ? -value10 : value10) <= ((viewport.hei >> 1) + margin : Float);
            } else {
                flag3 = false;
            }
            return flag3 ? 5.0 : 0.0;
        });
        dh.score(function(element8) {
            var cellX: Float = this.cx + this.xr;
            var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
            var value13: Float = element8.x + 0.5;
            var value14: Float = element8.y + 0.5;
            return Math.sqrt((cellX - value13) * (cellX - value13) + (centerY - value14) * (centerY - value14));
        });
        dh.score(function(element9) {
            var levelMap8: LevelMap = this.getLevelMap();
            var platformGrid: Platform = levelMap8.platformGrid[element9.x + (element9.y + 1) * levelMap8.wid];
            var result: Float;
            if (platformGrid == null) {
                result = -50.0;
            } else {
                var mobs: Array<en.Mob> = ([] : Array<en.Mob>);
                for (item2 in this._level.getEntities(en.Mob)) {
                    if (item2.get_pf() == platformGrid) {
                        mobs.push(item2);
                    }
                }
                var value15: Float = mobs.length * 20.0;
                for (item in this._level.getEntities(en.mob.Blowgunner)) {
                    var flag4: Bool;
                    if (item != this && item.life > 0 && item.teleJump.chargeF > 0.0) {
                        var levelMap9: LevelMap = this.getLevelMap();
                        flag4 = levelMap9.platformGrid[Std.int(item.jumpData.jumpTo.x / 24.0) + Std.int(item.jumpData.jumpTo.y / 24.0) * levelMap9.wid] == platformGrid;
                    } else {
                        flag4 = false;
                    }
                    if (flag4) {
                        value15 += 20.0;
                    }
                }
                result = -(value15 / platformGrid.wid);
            }
            return result;
        });
        dh.score(function(element10) {
            element10;
            return Math.random();
        });
        return cast dh.getBest();
    }

    public function getAnimRatioFromAng(ang: Float): Float {
        if (!(ang < 0.0) && !(Math.PI < ang)) {
            if (this.dir == 1) {
                return ang / (Math.PI * 0.5);
            }
            return (Math.PI - ang) / (Math.PI * 0.5);
        }
        return 0.0;
    }

    public function setAtkLoadAngle(ang: Float): Void {
        var ratio: Float = this.getAnimRatioFromAng(ang);
        this.spr.get_anim().play("atkLoad", null, null).setSpeed(0.0).setPlayRatio(ratio);
    }

    public function setAtkAngle(ang: Float): Void {
        var ratio: Float = this.getAnimRatioFromAng(ang);
        this.spr.get_anim().play("atk", null, null).setSpeed(0.0).setPlayRatio(ratio);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Data.Mob_skill = super.getOldSkillInfos("shoot");
        this.shoot = super.createOldMobSkill(inf);
        var announced: Bool = false;
        var lastAngle: Float = 0.0;
        var totalTimeBeforeAnnouce: Float = inf.charge - Const.value0("MobAttackAnnounce") - 0.2;
        this.shootOffsetDist = cast(inf.props.distance, Float);
        this.shootOffsetX = cast(inf.props.x, Float);
        this.shootOffsetY = cast(inf.props.y, Float);
        this.shoot.addSurroundingCircle(cast Const.value0("ShootRange"));
        this.shoot.dynOnChargeStart = function(): Void {
            for (e in this._level.getEntities(en.mob.Blowgunner)) {
                var a: tool.skill.OldMobSkill = e.shoot;
                if (e != this && e.life > 0 && a.chargeF > 0.0) {
                    var t: Float = (a.chargeMaxF + a.coolDownMaxF) * 0.6;
                    this.shoot.interrupt();
                    var shoot: tool.skill.OldMobSkill = this.shoot;
                    shoot.coolDownF = t;
                    shoot.onSetCooldown(t);
                }
            }
            var aTarget2: Entity = this.aTarget;
            var ang: Null<Float>;
            if ((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 < (this.cy + this.yr) * 24.0 - this.hei * 0.5) {
                ang = null;
            } else {
                var aTarget3: Entity = this.aTarget;
                var ang2: Float = (aTarget3 == null ? 0.0 : Math.atan2((aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget3.cx + aTarget3.xr) * 24.0 - (this.cx + this.xr) * 24.0));
                var aTarget4: Entity = this.aTarget;
                var dir = aTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1);
                var value2: Float = (dir == 1 ? 0.0 : 3.14);
                var ang3: Float = ang2;
                while (ang3 < -3.141592653589793) {
                    ang3 += 6.283185307179586;
                }
                while (ang3 > 3.141592653589793) {
                    ang3 -= 6.283185307179586;
                }
                var value4: Float = value2;
                while (value4 < -3.141592653589793) {
                    value4 += 6.283185307179586;
                }
                while (value4 > 3.141592653589793) {
                    value4 -= 6.283185307179586;
                }
                var value5: Float = ang3 - value4;
                while (value5 < -3.141592653589793) {
                    value5 += 6.283185307179586;
                }
                while (value5 > 3.141592653589793) {
                    value5 -= 6.283185307179586;
                }
                if ((value5 < 0.0 ? -value5 : value5) < this.distAngMax) {
                    ang = ang2;
                } else {
                    ang = null;
                }
            }
            if (ang == null) {
                this.shoot.interrupt();
            }
            this.shootAng = ang;
            this.spr.get_anim().play(inf.chargeAnim, null, null).setSpeed(cast(inf.chargeAnimSpd, Float)).onEnd(() -> this.setAtkLoadAngle(lastAngle));
            this.shoot.playChargeSfx(null, null);
            announced = false;
        };
        this.shoot.dynOnCharging = function(r: Float): Void {
            var announced2: Bool = announced;
            if (!announced2) {
                var aTarget2: Entity = this.aTarget;
                var dir2 = aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1);
                this.dir = dir2;
                var aTarget5: Entity = this.aTarget;
                var ang: Null<Float>;
                if ((aTarget5.cy + aTarget5.yr) * 24.0 - aTarget5.hei * 0.5 < (this.cy + this.yr) * 24.0 - this.hei * 0.5) {
                    ang = null;
                } else {
                    var aTarget3: Entity = this.aTarget;
                    var ang2: Float = (aTarget3 == null ? 0.0 : Math.atan2((aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget3.cx + aTarget3.xr) * 24.0 - (this.cx + this.xr) * 24.0));
                    var aTarget4: Entity = this.aTarget;
                    var dir4 = aTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1);
                    var value7: Float = (dir4 == 1 ? 0.0 : 3.14);
                    var ang3: Float = ang2;
                    while (ang3 < -3.141592653589793) {
                        ang3 += 6.283185307179586;
                    }
                    while (ang3 > 3.141592653589793) {
                        ang3 -= 6.283185307179586;
                    }
                    var value8: Float = value7;
                    while (value8 < -3.141592653589793) {
                        value8 += 6.283185307179586;
                    }
                    while (value8 > 3.141592653589793) {
                        value8 -= 6.283185307179586;
                    }
                    var value9: Float = ang3 - value8;
                    while (value9 < -3.141592653589793) {
                        value9 += 6.283185307179586;
                    }
                    while (value9 > 3.141592653589793) {
                        value9 -= 6.283185307179586;
                    }
                    if ((value9 < 0.0 ? -value9 : value9) < this.distAngMax) {
                        ang = ang2;
                    } else {
                        ang = null;
                    }
                }
                this.shootAng = (ang != null ? ang : this.shootAng);
                var shoot: tool.skill.OldMobSkill = this.shoot;
                var framesToSec: Float = (shoot.chargeF > 0.0 ? shoot.framesToSec(shoot.chargeF) : 0.0);
                var timeBeforeAnnouce: Float = framesToSec - Const.value0("MobAttackAnnounce");
                var ratio: Float = 1.0 - timeBeforeAnnouce / totalTimeBeforeAnnouce;
                var shootAng: Float = cast(this.shootAng, Float);
                lastAngle = shootAng + (lastAngle - shootAng) * ratio;
                this.setAtkLoadAngle(cast(this.shootAng, Float));
            }
        };
        this.shoot.dynOnAnnounce = () -> {
            var ang: Null<Float>;
            var centerY: Float;
            announced = true;
            var aTarget2: Entity = this.aTarget;
            var dir5 = aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1);
            this.dir = dir5;
            var aTarget5: Entity = this.aTarget;
            if ((aTarget5.cy + aTarget5.yr) * 24.0 - aTarget5.hei * 0.5 < (this.cy + this.yr) * 24.0 - this.hei * 0.5) {
                ang = null;
            } else {
                var aTarget3: Entity = this.aTarget;
                var ang2: Float;
                if (aTarget3 == null) {
                    ang2 = 0.0;
                } else {
                    ang2 = Math.atan2((aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget3.cx + aTarget3.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                }
                var aTarget4: Entity = this.aTarget;
                var dir7 = aTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1);
                var value12: Float = (dir7 == 1 ? 0.0 : 3.14);
                var ang3: Float = ang2;
                while (ang3 < -3.141592653589793) {
                    ang3 += 6.283185307179586;
                }
                while (ang3 > 3.141592653589793) {
                    ang3 -= 6.283185307179586;
                }
                var value13: Float = value12;
                while (value13 < -3.141592653589793) {
                    value13 += 6.283185307179586;
                }
                while (value13 > 3.141592653589793) {
                    value13 -= 6.283185307179586;
                }
                var value14: Float = ang3 - value13;
                while (value14 < -3.141592653589793) {
                    value14 += 6.283185307179586;
                }
                while (value14 > 3.141592653589793) {
                    value14 -= 6.283185307179586;
                }
                if ((value14 < 0.0 ? -value14 : value14) < this.distAngMax) {
                    ang = ang2;
                } else {
                    ang = null;
                }
            }
            this.shootAng = (ang != null ? ang : this.shootAng);
            this.setAtkLoadAngle(cast(this.shootAng, Float));
            var fx2: Fx = this._level.fx;
            var shootX: Float = this.get_shootX();
            var shootY: Float = this.get_shootY();
            var shootAng: Null<Float> = this.shootAng;
            var aTarget6: Entity = this.aTarget;
            var dist: Float;
            if (aTarget6 == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (aTarget6 == null) {
                    distSq = 99999.0;
                } else {
                    var rpHalf = 0.020833333333333332;
                    var dx: Float = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                    centerY = this.cy + this.yr - rpHalf * this.hei - (aTarget6.cy + aTarget6.yr - rpHalf * aTarget6.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            fx2.linePreview(shootX, shootY, cast(shootAng, Float), 24.0 * (dist < 10.0 ? dist : 10.0), 0.3, 16770433, null);
            return;
        };
        this.shoot.dynOnAttackAnim = function() {
            this.lookAt(this.aTarget);
            this.setAtkAngle(cast(this.shootAng, Float));
        };
        this.shoot.dynOnExecute = (this_) -> {
            this.shoot.playReleaseSfx(null, null);
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
            var b: en.Bullet = en.Bullet.shoot(this, a, cast(this.shootAng, Float), inf.props.speed, "smallArrow");
            var color: Int = 2489600;
            var bSpr: HSprite = b.spr;
            bSpr.set(null, "blowdart");
            var bSpr2: HSprite = b.spr;
            bSpr2.scaleX *= 5.0;
            bSpr2.scaleY *= 5.0;
            this._level.fx.playAnimOld("shot", (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, this.dir, null, null, null);
            b.maxDist = (cast Const.value0("ShootRange")) * 1.5 * 24.0;
            b.tail = en.BulletTail.Line(color, 1.0, null);
            var value18: Null<Float> = cast 2;
            if (value18 == null) {
                value18 = 1.0;
            }
            b.removeAllLights(true);
            b.createLight(color, 1.2 * cast(value18, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
            var bSpr3: HSprite = b.spr;
            bSpr3.scaleX = 1.0;
            bSpr3.scaleY = 1.0;
            b.ignoreOneWays = true;
            this._level.fx.shoot(this.get_shootX(), this.get_shootY(), cast(this.shootAng, Float), color);
            this.spr.get_anim().stopWithStateAnims();
            return;
        };
        this.shoot.canUseOn = function(e: Entity): Bool {
            var shootAng3: Null<Float>;
            var firstTarget = this.aTarget;
            if ((firstTarget.cy + firstTarget.yr) * 24.0 - firstTarget.hei * 0.5 < (this.cy + this.yr) * 24.0 - this.hei * 0.5) {
                shootAng3 = null;
            } else {
                var arg0ATarget: Entity = this.aTarget;
                var ang: Float;
                if (arg0ATarget == null) {
                    ang = 0.0;
                } else {
                    ang = Math.atan2((arg0ATarget.cy + arg0ATarget.yr) * 24.0 - arg0ATarget.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (arg0ATarget.cx + arg0ATarget.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                }
                var arg0ATarget2: Entity = this.aTarget;
                var dir8: Int;
                if (arg0ATarget2 == null) {
                    dir8 = this.dir;
                } else {
                    dir8 = (this.cx+this.xr)*24.0 > (arg0ATarget2.cx+arg0ATarget2.xr)*24.0 ? -1 : 1;
                }
                var value20: Float = (dir8 == 1 ? 0.0 : 3.14);
                var ang2: Float = ang;
                while (ang2 < -3.141592653589793) {
                    ang2 += 6.283185307179586;
                }
                while (ang2 > 3.141592653589793) {
                    ang2 -= 6.283185307179586;
                }
                var value3: Float = value20;
                while (value3 < -3.141592653589793) {
                    value3 += 6.283185307179586;
                }
                while (value3 > 3.141592653589793) {
                    value3 -= 6.283185307179586;
                }
                var value8: Float = ang2 - value3;
                while (value8 < -3.141592653589793) {
                    value8 += 6.283185307179586;
                }
                while (value8 > 3.141592653589793) {
                    value8 -= 6.283185307179586;
                }
                if ((value8 < 0.0 ? -value8 : value8) < this.distAngMax) {
                    shootAng3 = ang;
                } else {
                    shootAng3 = null;
                }
            }
            this.shootAng = shootAng3;
            if (this.shootAng != null) {
                return this.sightCheck(e, true);
            }
            return false;
        };
        this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(this.jumpData);
        this.teleJump.listAlikes = function(): Array<Entity> {
            var result: Array<Entity> = ([] : Array<Entity>);
            for (item in this._level.getEntities(en.mob.Blowgunner)) {
                result.push(item);
            }
            return result;
        };
        this.teleJump.chooseDestination = this.getJumpingSpot;
        var teleJump: tool.skill.mobSkill.TeleJump = this.teleJump;
        var fn: (Void -> tool.CPoint) = function(): tool.CPoint {
            return this.aimingSpot = null;
        };
        var onExecuteSucceed: (Void -> Void) = fn;
        teleJump.onExecuteSucceed = onExecuteSucceed;
        this.teleJump.onJumpEnd = this.onJumpEnd;
        this.teleJumpInf = super.getOldSkillInfos("teleportJump");
    }

    public override function canBeHitBy(by: Entity): Bool {
        return super.canBeHitBy(by);
    }

    public override function inDetectArea(e: Entity): Bool {
        var dist: Float;
        if (e == null) {
            dist = 99999.0;
        } else {
            var distSq: Float;
            if (e == null) {
                distSq = 99999.0;
            } else {
                var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist = Math.sqrt(distSq);
        }
        {
        var noColl: Bool;
        if ((cast Const.value0("DetectRange")) * (this.affects[33].length > 0 ? 0.5 : 1.0) >= dist) {
            var levelMap: LevelMap = this.getLevelMap();
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            noColl = !(levelMap.hasColl(eCx, eCy));
        } else {
            noColl = false;
        }
        var n: Null<Int>;
        var entity: Entity;
        if (noColl) {
            n = null;
            entity = this;
            return this.sightCheck(e, true);
        }
        }
        return false;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.teleJump.updateJump();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public function onJumpEnd(): Void {
        var pickFlag: Bool = false;
        var pickLimit: Null<Int> = null;
        super.setPosPixel(this.jumpData.jumpTo.x, this.jumpData.jumpTo.y);
        this.teleJump.playHitSfx(null, null);
        var dx: Float = 0.15 * this.dir;
        if (this.life > 0 && !this.destroyed) {
            var signDx: Int = (dx > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (this.dx + this.bdx + (dx < 0.0 ? -dx : dx)) * 5.0;
            var absDiff: Float;
            if (super.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var cellX: Float = this.cx + this.xr;
                var left: Int;
                if (signDx == -1) {
                    left = super.get_pf().left;
                } else {
                    var pf: Platform = super.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float = cellX - left;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            if (value2 < absDiff) {
                super.bump(dx, 0.0, true);
            }
        }
        this.abortTelejump();
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("land", this.teleJumpInf.lockAiAfter * this.cd.baseFps, false);
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            var flag: Bool;
            if (e.canBeHitBy(this)) {
                var dist: Float;
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var cx2: Int = this.cx;
                        var cx3: Float = this.cx;
                        var xr2: Float = this.xr;
                        var value8: Float = cx3 + this.xr;
                        var e1Cx: Int = e.cx;
                        var e1Cx2: Float = e.cx;
                        var e1Xr: Float = e.xr;
                        var value9: Float = value8 - (e1Cx2 + e.xr);
                        var cy2: Int = this.cy;
                        var cy3: Float = this.cy;
                        var yr2: Float = this.yr;
                        var value10: Float = cy3 + this.yr;
                        var hei2: Float = this.hei;
                        var value11: Float = value10 - 0.020833333333333332 * this.hei;
                        var e1Cy: Int = e.cy;
                        var e1Cy2: Float = e.cy;
                        var e1Yr: Float = e.yr;
                        var value12: Float = e1Cy2 + e.yr;
                        var e1Hei: Float = e.hei;
                        var value13: Float = value11 - (value12 - 0.020833333333333332 * e.hei);
                        distSq = value9 * value9 + value13 * value13;
                    }
                    dist = Math.sqrt(distSq);
                }
                flag = dist <= 4.0;
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                var flag3: Bool;
                if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                    flag3 = false;
                } else {
                    var levelMap: LevelMap = this.getLevelMap();
                    var e1Cx3: Int = e.cx;
                    var e1Cy3: Int = e.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < levelMap.wid && e1Cy3 >= 0 && e1Cy3 < levelMap.hei) {
                        var wid2: Int = levelMap.wid;
                        flag3 = levelMap.collisions[e1Cx3 + e1Cy3 * levelMap.wid] & 1 != 0;
                    } else {
                        flag3 = true;
                    }
                }
                if (flag3) {
                    var e1Cx4: Int = e.cx;
                    var leftECx: Int = e.cx - 1;
                    var e1Cy4: Int = e.cy;
                    flag2 = super.sightCheckCase(leftECx, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                } else {
                    var cx4: Int = this.cx;
                    var cx5: Float = this.cx;
                    var xr3: Float = this.xr;
                    var n3: Int = Std.int((cx5 + this.xr) * 24.0 / 24.0);
                    var cy4: Int = this.cy;
                    var cy5: Float = this.cy;
                    var yr3: Float = this.yr;
                    var value14: Float = (cy5 + this.yr) * 24.0;
                    var hei3: Float = this.hei;
                    var y: Int = Std.int((value14 - this.hei * 0.5) / 24.0);
                    var e1Cx5: Int = e.cx;
                    var e1Cx6: Float = e.cx;
                    var e1Xr2: Float = e.xr;
                    var n5: Int = Std.int((e1Cx6 + e.xr) * 24.0 / 24.0);
                    var e1Cy5: Int = e.cy;
                    var e1Cy6: Float = e.cy;
                    var e1Yr2: Float = e.yr;
                    var value15: Float = (e1Cy6 + e.yr) * 24.0;
                    var e1Hei2: Float = e.hei;
                    var y2: Int = Std.int((value15 - e.hei * 0.5) / 24.0);
                    if (pickLimit != null) {
                        var n7: Int = n3;
                        var n8: Int = y;
                        var n9: Int = n5;
                        var n10: Int = y2;
                        var levelMap2: LevelMap = this.getLevelMap();
                        var levelMap3: LevelMap;
                        var flag4: Bool;
                        if (n3 >= 0 && n3 < levelMap2.wid && y >= 0 && y < levelMap2.hei) {
                            var flag5: Bool;
                            if (n3 >= 0 && n3 < levelMap2.wid && y >= 0 && y < levelMap2.hei) {
                                var wid3: Int = levelMap2.wid;
                                flag5 = levelMap2.collisions[n3 + y * levelMap2.wid] & 1 != 0;
                            } else {
                                flag5 = true;
                            }
                            if (flag5) {
                                var wid5: Int = levelMap2.wid;
                                if (levelMap2.collisions[n3 + y * levelMap2.wid] & 4 == 0) {
                                    if (pickFlag) {
                                        levelMap3 = this.getLevelMap();
                                        if ((n3 >= 0 && n3 < levelMap3.wid && y >= 0 && y < levelMap3.hei) && (levelMap3.collisions[n3 + y * levelMap3.wid] & 8 != 0)) {
                                            if (levelMap3.hasColl(n3, y + 1)) {
                                                flag4 = ({ var probeY: Int = y - 1; n3 >= 0 && n3 < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[n3 + probeY * levelMap3.wid] & 512 != 0; });
                                            } else {
                                                flag4 = true;
                                            }
                                        } else {
                                            flag4 = false;
                                        }
                                    } else {
                                        flag4 = false;
                                    }
                                } else {
                                    flag4 = true;
                                }
                            } else {
                                flag4 = true;
                            }
                        } else {
                            if (pickFlag) {
                                levelMap3 = this.getLevelMap();
                                if ((n3 >= 0 && n3 < levelMap3.wid && y >= 0 && y < levelMap3.hei) && (levelMap3.collisions[n3 + y * levelMap3.wid] & 8 != 0)) {
                                    if (levelMap3.hasColl(n3, y + 1)) {
                                        flag4 = ({ var probeY: Int = y - 1; n3 >= 0 && n3 < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[n3 + probeY * levelMap3.wid] & 512 != 0; });
                                    } else {
                                        flag4 = true;
                                    }
                                } else {
                                    flag4 = false;
                                }
                            } else {
                                flag4 = false;
                            }
                        }
                        var flag6: Bool;
                        if (!flag4) {
                            var levelMap4: LevelMap = this.getLevelMap();
                            var pickLimit2: Int = cast(pickLimit, Int);
                            var wid6: Int = levelMap4.wid;
                            var cellIdx: Int = n3 + y * levelMap4.wid;
                            if (cellIdx >= levelMap4.fastSpots.length) {
                                flag6 = false;
                            } else {
                                var fastSpot: SpotFlags = levelMap4.fastSpots[cellIdx];
                                flag6 = fastSpot != null
                                    && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0;
                            }
                        } else {
                            flag6 = true;
                        }
                        var flag7: Bool;
                        if (flag6) {
                            var levelMap5: LevelMap = this.getLevelMap();
                            var levelMap6: LevelMap;
                            var flag8: Bool;
                            if (n5 >= 0 && n5 < levelMap5.wid && y2 >= 0 && y2 < levelMap5.hei) {
                                var flag9: Bool;
                                if (n5 >= 0 && n5 < levelMap5.wid && y2 >= 0 && y2 < levelMap5.hei) {
                                    var wid7: Int = levelMap5.wid;
                                    flag9 = levelMap5.collisions[n5 + y2 * levelMap5.wid] & 1 != 0;
                                } else {
                                    flag9 = true;
                                }
                                if (flag9) {
                                    var wid8: Int = levelMap5.wid;
                                    if (levelMap5.collisions[n5 + y2 * levelMap5.wid] & 4 == 0) {
                                        if (pickFlag) {
                                            levelMap6 = this.getLevelMap();
                                            if ((n5 >= 0 && n5 < levelMap6.wid && y2 >= 0 && y2 < levelMap6.hei) && (levelMap6.collisions[n5 + y2 * levelMap6.wid] & 8 != 0)) {
                                                if (levelMap6.hasColl(n5, y2 + 1)) {
                                                    flag8 = ({ var probeY: Int = y2 - 1; n5 >= 0 && n5 < levelMap6.wid && probeY >= 0 && probeY < levelMap6.hei && levelMap6.collisions[n5 + probeY * levelMap6.wid] & 512 != 0; });
                                                } else {
                                                    flag8 = true;
                                                }
                                            } else {
                                                flag8 = false;
                                            }
                                        } else {
                                            flag8 = false;
                                        }
                                    } else {
                                        flag8 = true;
                                    }
                                } else {
                                    flag8 = true;
                                }
                            } else {
                                if (pickFlag) {
                                    levelMap6 = this.getLevelMap();
                                    if ((n5 >= 0 && n5 < levelMap6.wid && y2 >= 0 && y2 < levelMap6.hei) && (levelMap6.collisions[n5 + y2 * levelMap6.wid] & 8 != 0)) {
                                        if (levelMap6.hasColl(n5, y2 + 1)) {
                                            flag8 = ({ var probeY: Int = y2 - 1; n5 >= 0 && n5 < levelMap6.wid && probeY >= 0 && probeY < levelMap6.hei && levelMap6.collisions[n5 + probeY * levelMap6.wid] & 512 != 0; });
                                        } else {
                                            flag8 = true;
                                        }
                                    } else {
                                        flag8 = false;
                                    }
                                } else {
                                    flag8 = false;
                                }
                            }
                            var flag10: Bool;
                            if (!flag8) {
                                var levelMap7: LevelMap = this.getLevelMap();
                                var pickLimit3: Int = cast(pickLimit, Int);
                                var wid9: Int = levelMap7.wid;
                                var cellIdx: Int = n5 + y2 * levelMap7.wid;
                                if (cellIdx >= levelMap7.fastSpots.length) {
                                    flag10 = false;
                                } else {
                                    var fastSpot2: SpotFlags = levelMap7.fastSpots[cellIdx];
                                    flag10 = fastSpot2 != null
                                        && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0;
                                }
                            } else {
                                flag10 = true;
                            }
                            flag7 = !flag10;
                        } else {
                            flag7 = true;
                        }
                        if (flag7) {
                            flag2 = false;
                        } else {
                            var dy: Int = y2 - y;
                            var diff: Int = n5 - n3;
                            var absDy: Int = (dy < 0 ? -dy : dy);
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var flag11: Bool = absDy > absDiff;
                            if (flag11) {
                                n7 = y;
                                n8 = n3;
                                n9 = y2;
                                n10 = n5;
                            }
                            if (n9 < n7) {
                                var n17: Int = n7;
                                n7 = n9;
                                n9 = n17;
                                var n18: Int = n8;
                                n8 = n10;
                                n10 = n18;
                            }
                            var diff2: Int = n9 - n7;
                            var diff3: Int = n10 - n8;
                            var absDiff3: Int;
                            var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                            absDiff3 = Math.floor(absDiff2);
                            var n23: Int = Math.floor(diff2 / 2.0);
                            var n24: Int = n8;
                            var n25: Int = (n8 < n10 ? 1 : -1);
                            var flag12: Bool = true;
                            if (flag11) {
                                var n26: Int = n9 + 1;
                                for (i in n7...n26) {
                                    var levelMap8: LevelMap = this.getLevelMap();
                                    var levelMap9: LevelMap;
                                    var flag13: Bool;
                                    if (n24 >= 0 && n24 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                        var flag14: Bool;
                                        if (n24 >= 0 && n24 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                            var wid4: Int = levelMap8.wid;
                                            flag14 = levelMap8.collisions[n24 + i * levelMap8.wid] & 1 != 0;
                                        } else {
                                            flag14 = true;
                                        }
                                        if (flag14) {
                                            var wid10: Int = levelMap8.wid;
                                            if (levelMap8.collisions[n24 + i * levelMap8.wid] & 4 == 0) {
                                                if (pickFlag) {
                                                    levelMap9 = this.getLevelMap();
                                                    if ((n24 >= 0 && n24 < levelMap9.wid && i >= 0 && i < levelMap9.hei) && (levelMap9.collisions[n24 + i * levelMap9.wid] & 8 != 0)) {
                                                        if (levelMap9.hasColl(n24, i + 1)) {
                                                            flag13 = ({ var probeY: Int = i - 1; n24 >= 0 && n24 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n24 + probeY * levelMap9.wid] & 512 != 0; });
                                                        } else {
                                                            flag13 = true;
                                                        }
                                                    } else {
                                                        flag13 = false;
                                                    }
                                                } else {
                                                    flag13 = false;
                                                }
                                            } else {
                                                flag13 = true;
                                            }
                                        } else {
                                            flag13 = true;
                                        }
                                    } else {
                                        if (pickFlag) {
                                            levelMap9 = this.getLevelMap();
                                            if ((n24 >= 0 && n24 < levelMap9.wid && i >= 0 && i < levelMap9.hei) && (levelMap9.collisions[n24 + i * levelMap9.wid] & 8 != 0)) {
                                                if (levelMap9.hasColl(n24, i + 1)) {
                                                    flag13 = ({ var probeY: Int = i - 1; n24 >= 0 && n24 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n24 + probeY * levelMap9.wid] & 512 != 0; });
                                                } else {
                                                    flag13 = true;
                                                }
                                            } else {
                                                flag13 = false;
                                            }
                                        } else {
                                            flag13 = false;
                                        }
                                    }
                                    var flag15: Bool;
                                    if (!flag13) {
                                        var levelMap10: LevelMap = this.getLevelMap();
                                        var pickLimit4: Int = cast(pickLimit, Int);
                                        var wid11: Int = levelMap10.wid;
                                        var cellIdx: Int = n24 + i * levelMap10.wid;
                                        if (cellIdx >= levelMap10.fastSpots.length) {
                                            flag15 = false;
                                        } else {
                                            var fastSpot3: SpotFlags = levelMap10.fastSpots[cellIdx];
                                            flag15 = fastSpot3 != null
                                                && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0;
                                        }
                                    } else {
                                        flag15 = true;
                                    }
                                    if (!flag15) {
                                        flag12 = false;
                                        break;
                                    }
                                    var diff: Int = n23 - absDiff3;
                                    n23 = diff;
                                    if (diff < 0) {
                                        n24 += n25;
                                        n23 += diff2;
                                    }
                                }
                            } else {
                                var n29: Int = n9 + 1;
                                for (i2 in n7...n29) {
                                    var levelMap11: LevelMap = this.getLevelMap();
                                    var levelMap12: LevelMap;
                                    var flag16: Bool;
                                    if (i2 >= 0 && i2 < levelMap11.wid && n24 >= 0 && n24 < levelMap11.hei) {
                                        var flag17: Bool;
                                        if (i2 >= 0 && i2 < levelMap11.wid && n24 >= 0 && n24 < levelMap11.hei) {
                                            var wid12: Int = levelMap11.wid;
                                            flag17 = levelMap11.collisions[i2 + n24 * levelMap11.wid] & 1 != 0;
                                        } else {
                                            flag17 = true;
                                        }
                                        if (flag17) {
                                            var wid13: Int = levelMap11.wid;
                                            if (levelMap11.collisions[i2 + n24 * levelMap11.wid] & 4 == 0) {
                                                if (pickFlag) {
                                                    levelMap12 = this.getLevelMap();
                                                    if ((i2 >= 0 && i2 < levelMap12.wid && n24 >= 0 && n24 < levelMap12.hei) && (levelMap12.collisions[i2 + n24 * levelMap12.wid] & 8 != 0)) {
                                                        if (levelMap12.hasColl(i2, n24 + 1)) {
                                                            flag16 = ({ var probeY: Int = n24 - 1; i2 >= 0 && i2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i2 + probeY * levelMap12.wid] & 512 != 0; });
                                                        } else {
                                                            flag16 = true;
                                                        }
                                                    } else {
                                                        flag16 = false;
                                                    }
                                                } else {
                                                    flag16 = false;
                                                }
                                            } else {
                                                flag16 = true;
                                            }
                                        } else {
                                            flag16 = true;
                                        }
                                    } else {
                                        if (pickFlag) {
                                            levelMap12 = this.getLevelMap();
                                            if ((i2 >= 0 && i2 < levelMap12.wid && n24 >= 0 && n24 < levelMap12.hei) && (levelMap12.collisions[i2 + n24 * levelMap12.wid] & 8 != 0)) {
                                                if (levelMap12.hasColl(i2, n24 + 1)) {
                                                    flag16 = ({ var probeY: Int = n24 - 1; i2 >= 0 && i2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i2 + probeY * levelMap12.wid] & 512 != 0; });
                                                } else {
                                                    flag16 = true;
                                                }
                                            } else {
                                                flag16 = false;
                                            }
                                        } else {
                                            flag16 = false;
                                        }
                                    }
                                    var flag18: Bool;
                                    if (!flag16) {
                                        var levelMap13: LevelMap = this.getLevelMap();
                                        var pickLimit5: Int = cast(pickLimit, Int);
                                        var wid14: Int = levelMap13.wid;
                                        var cellIdx: Int = i2 + n24 * levelMap13.wid;
                                        if (cellIdx >= levelMap13.fastSpots.length) {
                                            flag18 = false;
                                        } else {
                                            var fastSpot4: SpotFlags = levelMap13.fastSpots[cellIdx];
                                            flag18 = fastSpot4 != null
                                                && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0;
                                        }
                                    } else {
                                        flag18 = true;
                                    }
                                    if (!flag18) {
                                        flag12 = false;
                                        break;
                                    }
                                    var diff: Int = n23 - absDiff3;
                                    n23 = diff;
                                    if (diff < 0) {
                                        n24 += n25;
                                        n23 += diff2;
                                    }
                                }
                            }
                            flag2 = flag12;
                        }
                    } else {
                        var n32: Int = n3;
                        var n33: Int = y;
                        var n34: Int = n5;
                        var n35: Int = y2;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (isPositionEmptyWithoutOneWay(n3, y) && isPositionEmptyWithoutOneWay(n5, y2)) {
                            var dy: Int = y2 - y;
                            var diff: Int = n5 - n3;
                            var absDy: Int = (dy < 0 ? -dy : dy);
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var flag19: Bool = absDy > absDiff;
                            if (flag19) {
                                n32 = y;
                                n33 = n3;
                                n34 = y2;
                                n35 = n5;
                            }
                            if (n34 < n32) {
                                var n40: Int = n32;
                                n32 = n34;
                                n34 = n40;
                                var n41: Int = n33;
                                n33 = n35;
                                n35 = n41;
                            }
                            var diff2: Int = n34 - n32;
                            var diff3: Int = n35 - n33;
                            var absDiff3: Int;
                            var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                            absDiff3 = Math.floor(absDiff2);
                            var n46: Int = Math.floor(diff2 / 2.0);
                            var n47: Int = n33;
                            var n48: Int = (n33 < n35 ? 1 : -1);
                            var flag20: Bool = true;
                            if (flag19) {
                                var n49: Int = n34 + 1;
                                for (i3 in n32...n49) {
                                    if (!isPositionEmptyWithoutOneWay(n47, i3)) {
                                        flag20 = false;
                                        break;
                                    }
                                    var diff: Int = n46 - absDiff3;
                                    n46 = diff;
                                    if (diff < 0) {
                                        n47 += n48;
                                        n46 += diff2;
                                    }
                                }
                            } else {
                                var n51: Int = n34 + 1;
                                for (i4 in n32...n51) {
                                    if (!isPositionEmptyWithoutOneWay(i4, n47)) {
                                        flag20 = false;
                                        break;
                                    }
                                    var diff: Int = n46 - absDiff3;
                                    n46 = diff;
                                    if (diff < 0) {
                                        n47 += n48;
                                        n46 += diff2;
                                    }
                                }
                            }
                            flag2 = flag20;
                        } else {
                            flag2 = false;
                        }
                    }
                }
            } else {
                flag2 = false;
            }
            if (flag2) {
                if (e.affects[3].length <= 0) {
                    var teleJumpInf: Data.Mob_skill;
                    teleJumpInf = this.teleJumpInf;
                    var teleJumpInfProps: Data.Mob_skill_props = this.teleJumpInf.props;
                    var bump2: Null<Float> = teleJumpInfProps.bump;
                    var bump3: Float = cast(teleJumpInfProps.bump, Float);
                    var cx: Int = e.cx;
                    var dir: Int;
                    if (e == null) {
                        dir = this.dir;
                    } else {
                        var cx6: Int = this.cx;
                        var cx7: Float = this.cx;
                        var xr4: Float = this.xr;
                        var value16: Float = cx7 + this.xr;
                        var e1Cx7: Int = e.cx;
                        var e1Cx8: Float = e.cx;
                        var e1Xr3: Float = e.xr;
                        if ((e1Cx8 + e.xr) * 24.0 < value16 * 24.0) {
                            dir = -1;
                        } else {
                            dir = 1;
                        }
                    }
                    e.bump(bump3 * dir, -0.1, null);
                }
            }
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        if (!a.hasTag(4) && this.cd.has("teleJumping")) {
            this.abortTelejump();
        }
    }

    public function abortTelejump(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2.unset("teleJumping");
        super.setDepth(Const.DP_ROOM_MAIN);
        this.collisionMode = CollisionMode.Normal;
        this.hasGravity = true;
        super.enableRepelling();
        this.teleJump.startCooldown(null);
        super.lockAiS(this.teleJumpInf.lockAiAfter);
    }

    public function getAimingSpot(): tool.CPoint {
        if (super.get_pf() == null) {
            return null;
        }
        var dh: tool.DecisionHelper<tool.CPoint> = new tool.DecisionHelper<tool.CPoint>((cast super.get_pf().getPoints() : Array<tool.CPoint>));
        dh.remove(function(element1) {
            return !(this.move.canGoto(element1.cx, element1.cy) && this.aTarget.sightCheckCase(element1.cx, element1.cy - 1, true, null) && Math.abs(this.aTarget.cx - element1.cx) > 2.0);
        });
        dh.score(function(element2) {
            var aTarget2: Entity = this.aTarget;
            var aTargetCellX: Float = aTarget2.cx + aTarget2.xr;
            var aTargetCenterY: Float = aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei;
            var value3: Float = element2.cx + 0.5;
            var value4: Float = element2.cy + 0.5;
            return Math.sqrt((aTargetCellX - value3) * (aTargetCellX - value3) + (aTargetCenterY - value4) * (aTargetCenterY - value4)) <= (cast 11 : Float) ? 5.0 : 0.0;
        });
        dh.score(function(element3) {
            var aTarget3: Entity = this.aTarget;
            var aTargetCellX: Float = aTarget3.cx + aTarget3.xr;
            var aTargetCenterY: Float = aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei;
            var value7: Float = element3.cx + 0.5;
            var value8: Float = element3.cy + 0.5;
            var dist: Float = Math.sqrt((aTargetCellX - value7) * (aTargetCellX - value7) + (aTargetCenterY - value8) * (aTargetCenterY - value8));
            var flag: Bool;
            if (this.aTarget != null) {
                var aTarget4: Entity = this.aTarget;
                var aTargetDir: Int = this.aTarget.dir;
                var dir: Int = (this == null ? aTarget4.dir : ((aTarget4.cx + aTarget4.xr) * 24.0 > (this.cx + this.xr) * 24.0 ? -1 : 1));
                flag = aTargetDir == dir;
            } else {
                flag = false;
            }
            return (cast 11 : Float) * (flag && Math.abs(this.aTarget.cy - this.cy) <= 2.0 ? 0.5 : 0.33) < dist ? 5.0 : 0.0;
        });
        dh.score(function(element4) {
            var pf: Platform = this.get_pf();
            var cx2: Int = element4.cx;
            var diff: Int = cx2 - pf.left;
            var n2: Int = pf.left + pf.wid - 1 - cx2;
            var n3: Int = (diff < n2 ? diff : n2);
            var flag2: Bool;
            if (n3 == 0) {
                var levelMap: LevelMap = this.getLevelMap();
                var cx3: Int = element4.cx;
                var cy2: Int = element4.cy;
                var decoGrid: Int = (cx3 >= 0 && cx3 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei ? levelMap.decoGrid[cx3 + cy2 * levelMap.wid] : 0);
                flag2 = decoGrid & 65536 != 0;
            } else {
                flag2 = false;
            }
            return flag2 ? 3.0 : 0.0;
        });
        dh.score(function(element5) {
            var aTarget5: Entity = this.aTarget;
            var aTargetCellX: Float = aTarget5.cx + aTarget5.xr;
            var aTargetCenterY: Float = aTarget5.cy + aTarget5.yr - 0.020833333333333332 * aTarget5.hei;
            var value12: Float = element5.cx + 0.5;
            var value13: Float = element5.cy + 0.5;
            return -Math.sqrt((aTargetCellX - value12) * (aTargetCellX - value12) + (aTargetCenterY - value13) * (aTargetCenterY - value13)) * 0.1;
        });
        dh.score(function(element6) {
            element6;
            return Math.random() * 5.0;
        });
        return dh.getBest();
    }

    public override function getMoveSpeedMul(): Float {
        return super.getMoveSpeedMul() * (this.aTarget != null ? 3 : 1);
    }

    public override function behaviourAi(): Void {
        var flag: Bool;
        if (this._level != null && this.getLevelMap() != null) {
            var levelMap: LevelMap = this.getLevelMap();
            var cx2: Int = this.cx;
            var belowCy: Int = this.cy + 1;
            if (!((cx2 >= 0 && cx2 < levelMap.wid && belowCy >= 0 && belowCy < levelMap.hei ? levelMap.collisions[cx2 + belowCy * levelMap.wid] & 1 != 0 : true) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var levelMap2: LevelMap = this.getLevelMap();
                    var cx: Int = this.cx;
                    var cy: Int = this.cy;
                    flag = cx >= 0 && cx < levelMap2.wid && cy >= 0 && cy < levelMap2.hei && levelMap2.collisions[cx + cy * levelMap2.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (!flag || this.cd.has("teleJumping")) {
            return;
        }
        if (this.aTarget == null) {
            this.behaviour_platformPatrol();
        } else {
            var flag2: Bool;
            if (this.aTarget.cy >= this.cy) {
                var aTarget3: Entity = this.aTarget;
                var dist: Float;
                if (aTarget3 == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (aTarget3 == null) {
                        distSq = 99999.0;
                    } else {
                        var dx: Float = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                        var centerY: Float;
                        var footOffset2: Float = 0.020833333333333332;
                        centerY = this.cy + this.yr - footOffset2 * this.hei - (aTarget3.cy + aTarget3.yr - footOffset2 * aTarget3.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    dist = Math.sqrt(distSq);
                }
                var flag3: Bool;
                if (this.aTarget != null) {
                    var aTarget4: Entity = this.aTarget;
                    flag3 = this.aTarget.dir == ((aTarget4.cx + aTarget4.xr) * 24.0 > (this.cx + this.xr) * 24.0 ? -1 : 1);
                } else {
                    flag3 = false;
                }
                var value5: Float = (flag3 && Math.abs(this.aTarget.cy - this.cy) <= 2.0 ? 0.5 : 0.33);
                flag2 = dist <= (cast 11) * value5;
            } else {
                flag2 = true;
            }
            if (flag2) {
                if (this.getJumpingSpot() != null) {
                    this.teleJump.prepare(null);
                } else {
                    if (super.get_pf() != null) {
                        var leftCx: Int = super.get_pf().left;
                        var pf: Platform = super.get_pf();
                        var rightCx: Int = pf.left + pf.wid - 1;
                        var absDiff: Float = Math.abs(this.aTarget.cx - leftCx);
                        var tx: Int = (Math.abs(this.aTarget.cx - rightCx) < absDiff ? leftCx : rightCx);
                        if (this.cx != tx) {
                            this.move.goto(tx, super.get_pf().walkY);
                        }
                    }
                }
            } else {
                var aTarget5: Entity = this.aTarget;
                var dist: Float;
                if (aTarget5 == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (aTarget5 == null) {
                        distSq = 99999.0;
                    } else {
                        var dx: Float = this.cx + this.xr - (aTarget5.cx + aTarget5.xr);
                        var centerY: Float;
                        var footOffset: Float = 0.020833333333333332;
                        centerY = this.cy + this.yr - footOffset * this.hei - (aTarget5.cy + aTarget5.yr - footOffset * aTarget5.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    dist = Math.sqrt(distSq);
                }
                var tr0_var361_2: Bool;
                if ((cast 11) >= dist) {
                    var aTarget6: Entity = this.aTarget;

                    tr0_var361_2 = this.sightCheck(aTarget6, true);
                } else {
                    tr0_var361_2 = false;
                }
                var flag5: Bool;
                if (tr0_var361_2) {
                    var levelMap3: LevelMap = this.getLevelMap();
                    var aTargetCx: Int = this.aTarget.cx;
                    var aTargetCy: Int = this.aTarget.cy;
                    flag5 = !(aTargetCx < 0 || aTargetCx >= levelMap3.wid || aTargetCy < 0 || aTargetCy >= levelMap3.hei || levelMap3.collisions[aTargetCx + aTargetCy * levelMap3.wid] & 1 != 0);
                } else {
                    flag5 = false;
                }
                var hasAng: Bool;
                if (flag5 && !(0.0 < this.shoot.coolDownF)) {
                    var ang3: Null<Float>;
                    var trTarget = this.aTarget;
                    if ((trTarget.cy + trTarget.yr) * 24.0 - trTarget.hei * 0.5 < (this.cy + this.yr) * 24.0 - this.hei * 0.5) {
                        ang3 = null;
                    } else {
                        var aTarget7: Entity = this.aTarget;
                        var ang: Float = (aTarget7 == null ? 0.0 : Math.atan2((aTarget7.cy + aTarget7.yr) * 24.0 - aTarget7.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget7.cx + aTarget7.xr) * 24.0 - (this.cx + this.xr) * 24.0));
                        var aTarget2: Entity = this.aTarget;
                        var dir: Int = (aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1));
                        var value13: Float = (dir == 1 ? 0.0 : 3.14);
                        var ang2: Float = ang;
                        while (ang2 < -3.141592653589793) {
                            ang2 += 6.283185307179586;
                        }
                        while (ang2 > 3.141592653589793) {
                            ang2 -= 6.283185307179586;
                        }
                        var value15: Float = value13;
                        while (value15 < -3.141592653589793) {
                            value15 += 6.283185307179586;
                        }
                        while (value15 > 3.141592653589793) {
                            value15 -= 6.283185307179586;
                        }
                        var value16: Float = ang2 - value15;
                        while (value16 < -3.141592653589793) {
                            value16 += 6.283185307179586;
                        }
                        while (value16 > 3.141592653589793) {
                            value16 -= 6.283185307179586;
                        }
                        if ((value16 < 0.0 ? -value16 : value16) < this.distAngMax) {
                            ang3 = ang;
                        } else {
                            ang3 = null;
                        }
                    }
                    hasAng = ang3 != null;
                } else {
                    hasAng = false;
                }
                if (hasAng) {
                    if (!(0.0 < this.shoot.chargeF)) {
                        super.queueAttack(this.shoot, true, null);
                    }
                } else {
                    if (this.aimingSpot == null || this.cx == this.aimingSpot.cx && this.cy == this.aimingSpot.cy) {
                        this.aimingSpot = this.getAimingSpot();
                    }
                    if (this.aimingSpot != null) {
                        this.move.goto(this.aimingSpot.cx, this.aimingSpot.cy);
                    } else {
                        this.behaviour_platformPatrol();
                    }
                }
            }
        }
    }

    public override function behaviour_platformPatrol(): Void {
        if (super.get_pf() == null) {
            return;
        }
        if (this.delayedVolte == null) {
            if (!this.move.hasTarget()) {
                if (this.dir == -1) {
                    var cx2: Int = this.cx;
                    var left: Int;
                    left = super.get_pf().left;
                    if (left + this.pfEndMinDist >= cx2 || super.isNearSpikes()) {
                        super.setDirDelayed(-this.dir);
                    }
                }
                var flag: Bool;
                if (this.dir == 1) {
                    var cx3: Int = this.cx;
                    var pf: Platform = super.get_pf();
                    flag = cx3 >= pf.left + pf.wid - 1 - this.pfEndMinDist || super.isNearSpikes();
                } else {
                    flag = false;
                }
                if (flag) {
                    super.setDirDelayed(-this.dir);
                }
            }
            var move: tool.AutoMove = this.move;
            var n: Int;
            if (this.dir == -1) {
                n = super.get_pf().left + this.pfEndMinDist;
            } else {
                var pf2: Platform = super.get_pf();
                n = pf2.left + pf2.wid - 1 - this.pfEndMinDist;
            }
            move.goto(n, super.get_pf().walkY);
        }
        if (super.isNearSpikes()) {
            this.move.stop();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Blowgunner.__eclids;
    }
}
