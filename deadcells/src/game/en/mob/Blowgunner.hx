// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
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
    public var teleJumpInf: Rows.MobSkillRow;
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
        e.init();
        return e;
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
        var get3: SpriteLib = Assets.lib.get("atlas/Blowgunner.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get3, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Blowgunner0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.animationTracks = Assets.getAnimationTracks(({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Blowgunner_tracks.json", hxd.res.Resource); }));
        super.setGlowColor(16744448, 16711680, null, null);
        this.spr.get_anim().registerStateAnim("jump", 20, null, function(): Bool {
            if (this.cd.fastCheck.exists(73400320)) {
                var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(73400320);
                var frames: Float = (get2 == null ? 0.0 : get2.frames);
                return frames / this.cd.baseFps >= 0.1;
            }
            return false;
        });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
            var flag: Bool;
            if (this._level != null) {
                if ((this._level == null ? null : this._level.map) != null) {
                    var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                    if (levelMap.hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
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
                if ((this._level == null ? null : this._level.map) != null) {
                    var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                    if (levelMap.hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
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
                return this.cd.fastCheck.exists(65011712);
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
            var levelMap: LevelMap;
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            var flag: Bool;
            if (levelMap.platformGrid[element1.x + (element1.y + 1) * levelMap.wid] != this.get_pf()) {
                var levelMap2: LevelMap;
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                flag = !(levelMap2.hasColl(element1.x, (element1.y - 1)));
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                var levelMap3: LevelMap;
                if (this._level == null) {
                    levelMap3 = null;
                } else {
                    levelMap3 = this._level.map;
                }
                flag2 = !(levelMap3.hasColl(element1.x, element1.y));
            } else {
                flag2 = false;
            }
            var hasColl: Bool;
            if (flag2) {
                var levelMap4: LevelMap;
                if (this._level == null) {
                    levelMap4 = null;
                } else {
                    levelMap4 = this._level.map;
                }
                hasColl = levelMap4.hasColl(element1.x, (element1.y + 1));
            } else {
                hasColl = false;
            }
            var hasColl2: Bool;
            if (hasColl) {
                var levelMap5: LevelMap;
                if (this._level == null) {
                    levelMap5 = null;
                } else {
                    levelMap5 = this._level.map;
                }
                hasColl2 = levelMap5.hasColl((element1.x + 1), (element1.y + 1));
            } else {
                hasColl2 = false;
            }
            var hasColl3: Bool;
            if (hasColl2) {
                var levelMap6: LevelMap;
                if (this._level == null) {
                    levelMap6 = null;
                } else {
                    levelMap6 = this._level.map;
                }
                hasColl3 = levelMap6.hasColl((element1.x - 1), (element1.y + 1));
            } else {
                hasColl3 = false;
            }
            return hasColl3;
        });
        dh.score(function(element2) return element2.y > this.cy ? -100.0 : 0.0);
        if (this.aTarget != null) {
            dh.score(function(element3) {
                var levelMap7: LevelMap;
                if (this._level == null) {
                    levelMap7 = null;
                } else {
                    levelMap7 = this._level.map;
                }
                return levelMap7.platformGrid[element3.x + (element3.y + 1) * levelMap7.wid] != this.aTarget.get_pf() ? 20.0 : 0.0;
            });
            dh.score(function(element4) {
                var aTarget2: Entity = this.aTarget;
                var value: Float = aTarget2.cx + aTarget2.xr;
                var value2: Float = aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei;
                var value3: Float = element4.x + 0.5;
                var value4: Float = element4.y + 0.5;
                return Math.sqrt((value - value3) * (value - value3) + (value2 - value4) * (value2 - value4)) * 2.0;
            });
            dh.score(function(element5) return this.aTarget.sightCheckCase(element5.x, element5.y - 1, true, null) ? 5.0 : 0.0);
            dh.score(function(element6) {
                var aTarget3: Entity = this.aTarget;
                var value5: Float = aTarget3.cx + aTarget3.xr;
                var value6: Float = aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei;
                var value7: Float = element6.x + 0.5;
                var value8: Float = element6.y + 0.5;
                return Math.sqrt((value5 - value7) * (value5 - value7) + (value6 - value8) * (value6 - value8)) <= (cast 11 : Float) ? 5.0 : 0.0;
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
            var value11: Float = this.cx + this.xr;
            var value12: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
            var value13: Float = element8.x + 0.5;
            var value14: Float = element8.y + 0.5;
            return Math.sqrt((value11 - value13) * (value11 - value13) + (value12 - value14) * (value12 - value14));
        });
        dh.score(function(element9) {
            var levelMap8: LevelMap;
            if (this._level == null) {
                levelMap8 = null;
            } else {
                levelMap8 = this._level.map;
            }
            var platformGrid: Platform = levelMap8.platformGrid[element9.x + (element9.y + 1) * levelMap8.wid];
            var result: Float;
            if (platformGrid == null) {
                result = -50.0;
            } else {
                var mobs: Array<en.Mob> = ([] : Array<en.Mob>);
                for (item2 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                    if (item2.get_pf() == platformGrid) {
                        mobs.push(item2);
                    }
                }
                var value15: Float = mobs.length * 20.0;
                for (item in (cast pr.Level.inlineL41(this._level.entitiesByClass, 18300) : Array<en.mob.Blowgunner>)) {
                    var flag4: Bool;
                    if (item != this && item.life > 0 && item.teleJump.chargeF > 0.0) {
                        var levelMap9: LevelMap;
                        if (this._level == null) {
                            levelMap9 = null;
                        } else {
                            levelMap9 = this._level.map;
                        }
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
        var play: AnimManager = this.spr.get_anim().play("atkLoad", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 0.0;
        }
        play.setPlayRatio(ratio);
    }

    public function setAtkAngle(ang: Float): Void {
        var ratio: Float = this.getAnimRatioFromAng(ang);
        var play: AnimManager = this.spr.get_anim().play("atk", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 0.0;
        }
        play.setPlayRatio(ratio);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("shoot");
        this.shoot = super.createOldMobSkill(inf);
        var announced: Bool = false;
        var lastAngle: Float = 0.0;
        var totalTimeBeforeAnnouce: Float = inf.charge - 0.32 - 0.2;
        this.shootOffsetDist = cast(inf.props.distance, Float);
        this.shootOffsetX = cast(inf.props.x, Float);
        this.shootOffsetY = cast(inf.props.y, Float);
        this.shoot.addSurroundingCircle(cast 11);
        this.shoot.dynOnChargeStart = function(): Void {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 18300) : Array<en.mob.Blowgunner>)) {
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
                var value: Float = (aTarget3 == null ? 0.0 : Math.atan2((aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget3.cx + aTarget3.xr) * 24.0 - (this.cx + this.xr) * 24.0));
                var aTarget4: Entity = this.aTarget;
                var dir = aTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1);
                var value2: Float = (dir == 1 ? 0.0 : 3.14);
                var value3: Float = value;
                while (value3 < -3.141592653589793) {
                    value3 += 6.283185307179586;
                }
                while (value3 > 3.141592653589793) {
                    value3 -= 6.283185307179586;
                }
                var value4: Float = value2;
                while (value4 < -3.141592653589793) {
                    value4 += 6.283185307179586;
                }
                while (value4 > 3.141592653589793) {
                    value4 -= 6.283185307179586;
                }
                var value5: Float = value3 - value4;
                while (value5 < -3.141592653589793) {
                    value5 += 6.283185307179586;
                }
                while (value5 > 3.141592653589793) {
                    value5 -= 6.283185307179586;
                }
                if ((value5 < 0.0 ? -value5 : value5) < this.distAngMax) {
                    ang = value;
                } else {
                    ang = null;
                }
            }
            if (ang == null) {
                this.shoot.interrupt();
            }
            this.shootAng = ang;
            var play: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
            }
            play.onEnd(() -> this.setAtkLoadAngle(lastAngle));
            this.shoot.playChargeSfx(null, null);
            announced = false;
        };
        this.shoot.dynOnCharging = function(rtLiftedArg: Float): Void {
            var announced2: Bool = announced;
            if (!announced2) {
                var aTarget2: Entity = this.aTarget;
                var dir2 = aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1);
                var dir3: Int = (dir2 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != dir3) {
                    this.onDirChange(dir3);
                }
                @:bypassAccessor this.dir = dir3;
                var aTarget5: Entity = this.aTarget;
                var ang: Null<Float>;
                if ((aTarget5.cy + aTarget5.yr) * 24.0 - aTarget5.hei * 0.5 < (this.cy + this.yr) * 24.0 - this.hei * 0.5) {
                    ang = null;
                } else {
                    var aTarget3: Entity = this.aTarget;
                    var value6: Float = (aTarget3 == null ? 0.0 : Math.atan2((aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget3.cx + aTarget3.xr) * 24.0 - (this.cx + this.xr) * 24.0));
                    var aTarget4: Entity = this.aTarget;
                    var dir4 = aTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1);
                    var value7: Float = (dir4 == 1 ? 0.0 : 3.14);
                    var value2: Float = value6;
                    while (value2 < -3.141592653589793) {
                        value2 += 6.283185307179586;
                    }
                    while (value2 > 3.141592653589793) {
                        value2 -= 6.283185307179586;
                    }
                    var value8: Float = value7;
                    while (value8 < -3.141592653589793) {
                        value8 += 6.283185307179586;
                    }
                    while (value8 > 3.141592653589793) {
                        value8 -= 6.283185307179586;
                    }
                    var value9: Float = value2 - value8;
                    while (value9 < -3.141592653589793) {
                        value9 += 6.283185307179586;
                    }
                    while (value9 > 3.141592653589793) {
                        value9 -= 6.283185307179586;
                    }
                    if ((value9 < 0.0 ? -value9 : value9) < this.distAngMax) {
                        ang = value6;
                    } else {
                        ang = null;
                    }
                }
                this.shootAng = (ang != null ? ang : this.shootAng);
                var shoot: tool.skill.OldMobSkill = this.shoot;
                var framesToSec: Float = (shoot.chargeF > 0.0 ? shoot.framesToSec(shoot.chargeF) : 0.0);
                var timeBeforeAnnouce: Float = framesToSec - 0.32;
                var ratio: Float = 1.0 - timeBeforeAnnouce / totalTimeBeforeAnnouce;
                var shootAng: Float = cast(this.shootAng, Float);
                lastAngle = shootAng + (lastAngle - shootAng) * ratio;
                this.setAtkLoadAngle(cast(this.shootAng, Float));
            }
        };
        this.shoot.dynOnAnnounce = () -> {
            var ang: Null<Float>;
            var value10: Float;
            announced = true;
            var aTarget2: Entity = this.aTarget;
            var dir5 = aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1);
            var dir6: Int = (dir5 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir6) {
                this.onDirChange(dir6);
            }
            @:bypassAccessor this.dir = dir6;
            var aTarget5: Entity = this.aTarget;
            if ((aTarget5.cy + aTarget5.yr) * 24.0 - aTarget5.hei * 0.5 < (this.cy + this.yr) * 24.0 - this.hei * 0.5) {
                ang = null;
            } else {
                var aTarget3: Entity = this.aTarget;
                var value11: Float;
                if (aTarget3 == null) {
                    value11 = 0.0;
                } else {
                    value11 = Math.atan2((aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget3.cx + aTarget3.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                }
                var aTarget4: Entity = this.aTarget;
                var dir7 = aTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1);
                var value12: Float = (dir7 == 1 ? 0.0 : 3.14);
                var value7: Float = value11;
                while (value7 < -3.141592653589793) {
                    value7 += 6.283185307179586;
                }
                while (value7 > 3.141592653589793) {
                    value7 -= 6.283185307179586;
                }
                var value13: Float = value12;
                while (value13 < -3.141592653589793) {
                    value13 += 6.283185307179586;
                }
                while (value13 > 3.141592653589793) {
                    value13 -= 6.283185307179586;
                }
                var value14: Float = value7 - value13;
                while (value14 < -3.141592653589793) {
                    value14 += 6.283185307179586;
                }
                while (value14 > 3.141592653589793) {
                    value14 -= 6.283185307179586;
                }
                if ((value14 < 0.0 ? -value14 : value14) < this.distAngMax) {
                    ang = value11;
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
            var value15: Float;
            if (aTarget6 == null) {
                value15 = 99999.0;
            } else {
                var value16: Float;
                if (aTarget6 == null) {
                    value16 = 99999.0;
                } else {
                    var rpHalf = 0.020833333333333332;
                    var value17: Float = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                    value10 = this.cy + this.yr - rpHalf * this.hei - (aTarget6.cy + aTarget6.yr - rpHalf * aTarget6.hei);
                    value16 = value17 * value17 + value10 * value10;
                }
                value15 = Math.sqrt(value16);
            }
            fx2.linePreview(shootX, shootY, cast(shootAng, Float), 24.0 * (value15 < 10.0 ? value15 : 10.0), 0.3, 16770433, null);
            return;
        };
        this.shoot.dynOnAttackAnim = function() {
            this.lookAt(this.aTarget);
            this.setAtkAngle(cast(this.shootAng, Float));
        };
        this.shoot.dynOnExecute = (this_) -> {
            var pivot: SpritePivot;
            var dir2: LibGroup;
            var libGroup: LibGroup;
            var frameData: FrameData;
            this.shoot.playReleaseSfx(null, null);
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
            var speed: Null<Float> = inf.props.speed;
            if (speed == null) {
                speed = 1.0;
            }
            var b: en.Bullet = new en.Bullet(this, a, cast(this.shootAng, Float), speed, "smallArrow");
            b.init();
            var color: Int = 2489600;
            var bSpr: HSprite = b.spr;
            bSpr.set(null, "blowdart");
            var bSpr2: HSprite = b.spr;
            bSpr2.scaleX *= 5.0;
            bSpr2.scaleY *= 5.0;
            this._level.fx.playAnimOld("shot", (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, this.dir, null, null, null);
            b.maxDist = (cast 11) * 1.5 * 24.0;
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
                var value19: Float;
                if (arg0ATarget == null) {
                    value19 = 0.0;
                } else {
                    value19 = Math.atan2((arg0ATarget.cy + arg0ATarget.yr) * 24.0 - arg0ATarget.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (arg0ATarget.cx + arg0ATarget.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                }
                var arg0ATarget2: Entity = this.aTarget;
                var dir8: Int;
                if (arg0ATarget2 == null) {
                    dir8 = this.dir;
                } else {
                    dir8 = (this.cx+this.xr)*24.0 > (arg0ATarget2.cx+arg0ATarget2.xr)*24.0 ? -1 : 1;
                }
                var value20: Float = (dir8 == 1 ? 0.0 : 3.14);
                var value21: Float = value19;
                while (value21 < -3.141592653589793) {
                    value21 += 6.283185307179586;
                }
                while (value21 > 3.141592653589793) {
                    value21 -= 6.283185307179586;
                }
                var value3: Float = value20;
                while (value3 < -3.141592653589793) {
                    value3 += 6.283185307179586;
                }
                while (value3 > 3.141592653589793) {
                    value3 -= 6.283185307179586;
                }
                var value8: Float = value21 - value3;
                while (value8 < -3.141592653589793) {
                    value8 += 6.283185307179586;
                }
                while (value8 > 3.141592653589793) {
                    value8 -= 6.283185307179586;
                }
                if ((value8 < 0.0 ? -value8 : value8) < this.distAngMax) {
                    shootAng3 = value19;
                } else {
                    shootAng3 = null;
                }
            }
            this.shootAng = shootAng3;
            if (this.shootAng != null) {
                var tr0_rtLimit0:Null<Int> = null;
                var tr0_rtOwner0:Entity = this;
                var tr0_var13: Bool;
                if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                    var tr0_var9: level.LevelMap;
                    if (this._level == null) {
                        tr0_var9 = null;
                    } else {
                        tr0_var9 = this._level.map;
                    }
                    var tr0_eCx: Int = e.cx;
                    var tr0_eCy: Int = e.cy;
                    tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    tr0_var13 = false;
                }
                if (tr0_var13) {
                    return this.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || this.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                } else {
                    var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var tr0_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var tr0_var115: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                    var tr0_var126: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                    if (tr0_rtLimit0 != null) {
                        var tr0_var127: Int = tr0_var95;
                        var tr0_var29: Int = tr0_var106;
                        var tr0_var30: Int = tr0_var115;
                        var tr0_var31: Int = tr0_var126;
                        var tr0_var129: level.LevelMap;
                        if ((this : Entity)._level == null) {
                            tr0_var129 = null;
                        } else {
                            tr0_var129 = (this : Entity)._level.map;
                        }
                        var tr0_var37: Bool;
                        if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                            if (true) {
                                var tr0_var16: level.LevelMap;
                                if ((this : Entity)._level == null) {
                                    tr0_var16 = null;
                                } else {
                                    tr0_var16 = (this : Entity)._level.map;
                                }
                                if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                    if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                        if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                            var tr0_rtIndex = tr0_var106 - 1;
                                            tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                        } else {
                                            tr0_var37 = true;
                                        }
                                    } else {
                                        tr0_var37 = false;
                                    }
                                } else {
                                    tr0_var37 = false;
                                }
                            } else {
                                tr0_var37 = false;
                            }
                        } else {
                            tr0_var37 = true;
                        }
                        var tr0_var40: Bool;
                        if (!tr0_var37) {
                            var tr0_var215: level.LevelMap;
                            if ((this : Entity)._level == null) {
                                tr0_var215 = null;
                            } else {
                                tr0_var215 = (this : Entity)._level.map;
                            }
                            var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                            var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                            if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                tr0_var40 = false;
                            } else {
                                var tr0_var41: level.LevelTypes.SpotFlags = tr0_var215.fastSpots[tr0_var220];
                                if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                            }
                        } else {
                            tr0_var40 = true;
                        }
                        var tr0_var341: Bool;
                        if (tr0_var40) {
                            var tr0_var231: level.LevelMap;
                            if ((this : Entity)._level == null) {
                                tr0_var231 = null;
                            } else {
                                tr0_var231 = (this : Entity)._level.map;
                            }
                            var tr0_var44: Bool;
                            if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                if (true) {
                                    var tr0_var35: level.LevelMap;
                                    if ((this : Entity)._level == null) {
                                        tr0_var35 = null;
                                    } else {
                                        tr0_var35 = (this : Entity)._level.map;
                                    }
                                    if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                        if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                            if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                var tr0_rtIndex = tr0_var126 - 1;
                                                tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                            } else {
                                                tr0_var44 = true;
                                            }
                                        } else {
                                            tr0_var44 = false;
                                        }
                                    } else {
                                        tr0_var44 = false;
                                    }
                                } else {
                                    tr0_var44 = false;
                                }
                            } else {
                                tr0_var44 = true;
                            }
                            var tr0_var45: Bool;
                            if (!tr0_var44) {
                                var tr0_var322: level.LevelMap;
                                if ((this : Entity)._level == null) {
                                    tr0_var322 = null;
                                } else {
                                    tr0_var322 = (this : Entity)._level.map;
                                }
                                var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                    tr0_var45 = false;
                                } else {
                                    var tr0_var332: level.LevelTypes.SpotFlags = tr0_var322.fastSpots[tr0_var327];
                                    if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                }
                            } else {
                                tr0_var45 = true;
                            }
                            tr0_var341 = !tr0_var45;
                        } else {
                            tr0_var341 = true;
                        }
                        if (tr0_var341) {
                            return false;
                        } else {
                            var tr0_var344: Int = tr0_var126 - tr0_var106;
                            var tr0_var345: Int = tr0_var115 - tr0_var95;
                            var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                            var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                            var tr0_var350: Bool = tr0_var347 > tr0_var349;
                            if (tr0_var350) {
                                tr0_var127 = tr0_var106;
                                tr0_var29 = tr0_var95;
                                tr0_var30 = tr0_var126;
                                tr0_var31 = tr0_var115;
                            }
                            if (tr0_var30 < tr0_var127) {
                                var tr0_var351: Int = tr0_var127;
                                tr0_var127 = tr0_var30;
                                tr0_var30 = tr0_var351;
                                var tr0_var352: Int = tr0_var29;
                                tr0_var29 = tr0_var31;
                                tr0_var31 = tr0_var352;
                            }
                            var tr0_var353: Int = tr0_var30 - tr0_var127;
                            var tr0_var354: Int;
                            var tr0_var354: Int = tr0_var31 - tr0_var29;
                            var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                            var tr0_var356: Int = Math.floor(tr0_var356T);
                            var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                            var tr0_var49: Int = tr0_var29;
                            var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                            var tr0_var361: Bool = true;
                            if (tr0_var350) {
                                for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                    var tr0_var364: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var364 = null;
                                    } else {
                                        tr0_var364 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var58: Bool;
                                    if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                        if (true) {
                                            var tr0_var397: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var397 = null;
                                            } else {
                                                tr0_var397 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                    if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                        var tr0_rtIndex = tr0_var362 - 1;
                                                        tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var58 = true;
                                                    }
                                                } else {
                                                    tr0_var58 = false;
                                                }
                                            } else {
                                                tr0_var58 = false;
                                            }
                                        } else {
                                            tr0_var58 = false;
                                        }
                                    } else {
                                        tr0_var58 = true;
                                    }
                                    var tr0_var60: Bool;
                                    if (!tr0_var58) {
                                        var tr0_var451: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var451 = null;
                                        } else {
                                            tr0_var451 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                        if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                            tr0_var60 = false;
                                        } else {
                                            var tr0_var461: level.LevelTypes.SpotFlags = tr0_var451.fastSpots[tr0_var456];
                                            if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                        }
                                    } else {
                                        tr0_var60 = true;
                                    }
                                    if (!tr0_var60) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var tr0_var471: Int = tr0_var360 - tr0_var356;
                                    tr0_var360 = tr0_var471;
                                    if (tr0_var471 < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += tr0_var353;
                                    }
                                }
                            } else {
                                for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                    var tr0_var480: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var480 = null;
                                    } else {
                                        tr0_var480 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var571: Bool;
                                    if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                        if (true) {
                                            var tr0_var516: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var516 = null;
                                            } else {
                                                tr0_var516 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                    if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                        var tr0_rtIndex = tr0_var49 - 1;
                                                        tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var571 = true;
                                                    }
                                                } else {
                                                    tr0_var571 = false;
                                                }
                                            } else {
                                                tr0_var571 = false;
                                            }
                                        } else {
                                            tr0_var571 = false;
                                        }
                                    } else {
                                        tr0_var571 = true;
                                    }
                                    var tr0_var581: Bool;
                                    if (!tr0_var571) {
                                        var tr0_var573: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var573 = null;
                                        } else {
                                            tr0_var573 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                        if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                            tr0_var581 = false;
                                        } else {
                                            var tr0_var584: level.LevelTypes.SpotFlags = tr0_var573.fastSpots[tr0_var578];
                                            if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                        }
                                    } else {
                                        tr0_var581 = true;
                                    }
                                    if (!tr0_var581) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var tr0_var594: Int = tr0_var360 - tr0_var356;
                                    tr0_var360 = tr0_var594;
                                    if (tr0_var594 < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += tr0_var353;
                                    }
                                }
                            }
                            return tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = tr0_var95;
                        var tr0_var599: Int = tr0_var106;
                        var tr0_var600: Int = tr0_var115;
                        var tr0_var601: Int = tr0_var126;
                        var tr0_var61: ((Int, Int) -> Bool) = (true ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                            return false;
                        } else {
                            var tr0_var605: Int = tr0_var126 - tr0_var106;
                            var tr0_var606: Int = tr0_var115 - tr0_var95;
                            var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                            var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                            var tr0_var611: Bool = tr0_var608 > tr0_var610;
                            if (tr0_var611) {
                                tr0_var598 = tr0_var106;
                                tr0_var599 = tr0_var95;
                                tr0_var600 = tr0_var126;
                                tr0_var601 = tr0_var115;
                            }
                            if (tr0_var600 < tr0_var598) {
                                var tr0_var612: Int = tr0_var598;
                                tr0_var598 = tr0_var600;
                                tr0_var600 = tr0_var612;
                                var tr0_var613: Int = tr0_var599;
                                tr0_var599 = tr0_var601;
                                tr0_var601 = tr0_var613;
                            }
                            var tr0_var614: Int = tr0_var600 - tr0_var598;
                            var tr0_var615: Int;
                            var tr0_var615: Int = tr0_var601 - tr0_var599;
                            var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                            var tr0_var619: Int = Math.floor(tr0_var619T);
                            var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                            var tr0_var624: Int = tr0_var599;
                            var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                            var tr0_var626: Bool = true;
                            if (tr0_var611) {
                                for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var624, tr0_var630)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var tr0_var633: Int = tr0_var623 - tr0_var619;
                                    tr0_var623 = tr0_var633;
                                    if (tr0_var633 < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += tr0_var614;
                                    }
                                }
                            } else {
                                for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var640, tr0_var624)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var tr0_var643: Int = tr0_var623 - tr0_var619;
                                    tr0_var623 = tr0_var643;
                                    if (tr0_var643 < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += tr0_var614;
                                    }
                                }
                            }
                            return tr0_var626;
                        }
                    }
                }
            }
            return false;
        };
        this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(this.jumpData);
        this.teleJump.listAlikes = function(): Array<Entity> {
            var result: Array<Entity> = ([] : Array<Entity>);
            for (item in (cast pr.Level.inlineL41(this._level.entitiesByClass, 18300) : Array<en.mob.Blowgunner>)) {
                result.push(item);
            }
            return result;
        };
        this.teleJump.chooseDestination = this.getJumpingSpot;
        var teleJump: tool.skill.mobSkill.TeleJump = this.teleJump;
        var fn: (Void -> tool.CPoint) = function(): tool.CPoint {
            return this.aimingSpot = null;
        };
        var fn2: (Void -> Void);
        fn2 = fn;
        teleJump.onExecuteSucceed = fn2;
        this.teleJump.onJumpEnd = this.onJumpEnd;
        this.teleJumpInf = super.getOldSkillInfos("teleportJump");
    }

    public override function canBeHitBy(by: Entity): Bool {
        return super.canBeHitBy(by);
    }

    public override function inDetectArea(e: Entity): Bool {
        var value: Float;
        if (e == null) {
            value = 99999.0;
        } else {
            var value2: Float;
            if (e == null) {
                value2 = 99999.0;
            } else {
                var value3: Float;
                value3 = this.cx + this.xr - (e.cx + e.xr);
                var value4: Float;
                value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        {
        var flag: Bool;
        if ((cast 15) * (this.affects[33].length > 0 ? 0.5 : 1.0) >= value) {
            var levelMap: LevelMap;
            levelMap = (this._level == null ? null : this._level.map);
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            flag = !(levelMap.hasColl(eCx, eCy));
        } else {
            flag = false;
        }
        var n: Null<Int>;
        var this2: Entity;
        var hasColl: Bool;
        if (flag) {
            n = null;
            this2 = this;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                var levelMap2: LevelMap;
                levelMap2 = (this._level == null ? null : this._level.map);
                var eCx2: Int;
                eCx2 = e.cx;
                var eCy2: Int;
                eCy2 = e.cy;
                hasColl = levelMap2.hasColl(eCx2, eCy2);
            } else {
                hasColl = false;
            }
        if (hasColl) {
            if (!super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>))) {
                return super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            }
            return true;
        }
        var n2: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var n3: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var n4: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var n5: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (n != null) {
            var n6: Int = n2;
            var n7: Int = n3;
            var n8: Int = n4;
            var n9: Int = n5;
            var levelMap3: LevelMap;
            levelMap3 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
            var levelMap4: LevelMap;
            var flag2: Bool;
            if (!(n2 >= 0 && n2 < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) || levelMap3.hasColl(n2, n3) && levelMap3.collisions[n2 + n3 * levelMap3.wid] & 4 == 0) {
                levelMap4 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                flag2 = n2 >= 0 && n2 < levelMap4.wid && n3 >= 0 && n3 < levelMap4.hei && (levelMap4.collisions[n2 + n3 * levelMap4.wid] & 8 != 0 && (!(levelMap4.hasColl(n2, n3 + 1)) || ({ var probeY: Int = n3 - 1; n2 >= 0 && n2 < levelMap4.wid && probeY >= 0 && probeY < levelMap4.hei && levelMap4.collisions[n2 + probeY * levelMap4.wid] & 512 != 0; })));
            } else {
                flag2 = true;
            }
            var flag3: Bool;
            if (!flag2) {
                var levelMap5: LevelMap;
                levelMap5 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                var n10: Int;
                n10 = cast(n, Int);
                var n11: Int;
                n11 = n2 + n3 * levelMap5.wid;
                if (n11 >= levelMap5.fastSpots.length) {
                    flag3 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = levelMap5.fastSpots[n11];
                    if (fastSpot != null && (n10 > 31 ? fastSpot.high : fastSpot.low) & 1 << n10 != 0) { flag3 = true; } else { flag3 = false; }
                }
            } else {
                flag3 = true;
            }
            var flag4: Bool;
            if (flag3) {
                var levelMap6: LevelMap;
                levelMap6 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                var levelMap7: LevelMap;
                var flag5: Bool;
                if (!(n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) || levelMap6.hasColl(n4, n5) && levelMap6.collisions[n4 + n5 * levelMap6.wid] & 4 == 0) {
                    levelMap7 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    flag5 = n4 >= 0 && n4 < levelMap7.wid && n5 >= 0 && n5 < levelMap7.hei && (levelMap7.collisions[n4 + n5 * levelMap7.wid] & 8 != 0 && (!(levelMap7.hasColl(n4, n5 + 1)) || ({ var probeY: Int = n5 - 1; n4 >= 0 && n4 < levelMap7.wid && probeY >= 0 && probeY < levelMap7.hei && levelMap7.collisions[n4 + probeY * levelMap7.wid] & 512 != 0; })));
                } else {
                    flag5 = true;
                }
                var flag6: Bool;
                if (!flag5) {
                    var levelMap8: LevelMap;
                    levelMap8 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var n12: Int;
                    n12 = cast(n, Int);
                    var n13: Int;
                    n13 = n4 + n5 * levelMap8.wid;
                    if (n13 >= levelMap8.fastSpots.length) {
                        flag6 = false;
                    } else {
                        var fastSpot2: SpotFlags;
                        fastSpot2 = levelMap8.fastSpots[n13];
                        if (fastSpot2 != null && (n12 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n12 != 0) { flag6 = true; } else { flag6 = false; }
                    }
                } else {
                    flag6 = true;
                }
                flag4 = !flag6;
            } else {
                flag4 = true;
            }
            if (flag4) {
                return false;
            }
            var n14: Int = n5 - n3;
            var n15: Int = n4 - n2;
            var n16: Int = (n14 < 0 ? -n14 : n14);
            var n17: Int = (n15 < 0 ? -n15 : n15);
            var flag7: Bool = n16 > n17;
            if (flag7) {
                n6 = n3;
                n7 = n2;
                n8 = n5;
                n9 = n4;
            }
            if (n8 < n6) {
                var n18: Int;
                n18 = n6;
                n6 = n8;
                n8 = n18;
                var n19: Int;
                n19 = n7;
                n7 = n9;
                n9 = n19;
            }
            var n20: Int = n8 - n6;
            var n21: Int = n9 - n7;
            var n22: Int = (n21 < 0 ? -n21 : n21);
            var n23: Int = Math.floor(n22);
            var n24: Int = Math.floor(n20 / 2.0);
            var n25: Int = n7;
            var n26: Int = (n7 < n9 ? 1 : -1);
            var result: Bool = true;
            if (flag7) {
                for (i in n6...n8 + 1) {
                    var levelMap9: LevelMap;
                    levelMap9 = (this2._level == null ? null : this2._level.map);
                    var levelMap10: LevelMap;
                    var flag8: Bool;
                    if (!(n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei) || levelMap9.hasColl(n25, i) && levelMap9.collisions[n25 + i * levelMap9.wid] & 4 == 0) {
                        levelMap10 = (this2._level == null ? null : this2._level.map);
                        flag8 = n25 >= 0 && n25 < levelMap10.wid && i >= 0 && i < levelMap10.hei && (levelMap10.collisions[n25 + i * levelMap10.wid] & 8 != 0 && (!(levelMap10.hasColl(n25, i + 1)) || ({ var probeY: Int = i - 1; n25 >= 0 && n25 < levelMap10.wid && probeY >= 0 && probeY < levelMap10.hei && levelMap10.collisions[n25 + probeY * levelMap10.wid] & 512 != 0; })));
                    } else {
                            flag8 = true;
                        }
                    var flag9: Bool;
                    if (!flag8) {
                        var levelMap11: LevelMap;
                        levelMap11 = (this2._level == null ? null : this2._level.map);
                        var n27: Int;
                        n27 = cast(n, Int);
                        var wid4: Int;
                        var n28: Int;
                        n28 = n25 + i * levelMap11.wid;
                        if (n28 >= levelMap11.fastSpots.length) {
                            flag9 = false;
                        } else {
                            var fastSpot3: SpotFlags;
                            fastSpot3 = levelMap11.fastSpots[n28];
                            if (fastSpot3 != null && (n27 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n27 != 0) { flag9 = true; } else { flag9 = false; }
                        }
                    } else {
                        flag9 = true;
                    }
                    if (!flag9) {
                        result = false;
                        break;
                    }
                    var n29: Int;
                    n29 = n24 - n23;
                    n24 = n29;
                    if (n29 < 0) {
                        n25 += n26;
                        n24 += n20;
                    }
                }
            } else {
                for (i2 in n6...n8 + 1) {
                    var levelMap12: LevelMap;
                    levelMap12 = (this2._level == null ? null : this2._level.map);
                    var levelMap13: LevelMap;
                    var flag10: Bool;
                    if (!(i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) || levelMap12.hasColl(i2, n25) && levelMap12.collisions[i2 + n25 * levelMap12.wid] & 4 == 0) {
                        levelMap13 = (this2._level == null ? null : this2._level.map);
                        flag10 = i2 >= 0 && i2 < levelMap13.wid && n25 >= 0 && n25 < levelMap13.hei && (levelMap13.collisions[i2 + n25 * levelMap13.wid] & 8 != 0 && (!(levelMap13.hasColl(i2, n25 + 1)) || ({ var probeY: Int = n25 - 1; i2 >= 0 && i2 < levelMap13.wid && probeY >= 0 && probeY < levelMap13.hei && levelMap13.collisions[i2 + probeY * levelMap13.wid] & 512 != 0; })));
                    } else {
                            flag10 = true;
                        }
                    var flag11: Bool;
                    if (!flag10) {
                        var levelMap14: LevelMap;
                        if (this2._level == null) {
                            levelMap14 = null;
                        } else {
                            levelMap14 = this2._level.map;
                        }
                        var n30: Int;
                        n30 = cast(n, Int);
                        var wid7: Int;
                        var n31: Int;
                        n31 = i2 + n25 * levelMap14.wid;
                        if (n31 >= levelMap14.fastSpots.length) {
                            flag11 = false;
                        } else {
                            var fastSpot4: SpotFlags;
                            fastSpot4 = levelMap14.fastSpots[n31];
                            if (fastSpot4 != null && (n30 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n30 != 0) { flag11 = true; } else { flag11 = false; }
                        }
                    } else {
                        flag11 = true;
                    }
                    if (!flag11) {
                        result = false;
                        break;
                    }
                    var n32: Int;
                    n32 = n24 - n23;
                    n24 = n32;
                    if (n32 < 0) {
                        n25 += n26;
                        n24 += n20;
                    }
                }
            }
            return result;
        }
        var n33: Int = n2;
        var n34: Int = n3;
        var n35: Int = n4;
        var n36: Int = n5;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = this.isPositionEmptyWithoutOneWay;
        var n37: Int;
        var n38: Int;
        if (!(isPositionEmptyWithoutOneWay(n2, n3) && isPositionEmptyWithoutOneWay(n4, n5))) {
            return false;
        } else {
            var n39: Int = n5 - n3;
            n37 = n4 - n2;
            n38 = (n39 < 0 ? -n39 : n39);
        }
        var n40: Int = (n37 < 0 ? -n37 : n37);
        var flag12: Bool = n38 > n40;
        if (flag12) {
            n33 = n3;
            n34 = n2;
            n35 = n5;
            n36 = n4;
        }
        if (n35 < n33) {
            var n41: Int = n33;
            n33 = n35;
            n35 = n41;
            var n42: Int = n34;
            n34 = n36;
            n36 = n42;
        }
        var n43: Int = n35 - n33;
        var n44: Int = n36 - n34;
        var n45: Int = (n44 < 0 ? -n44 : n44);
        var n46: Int = Math.floor(n45);
        var n47: Int = Math.floor(n43 / 2.0);
        var n48: Int = n34;
        var n49: Int = (n34 < n36 ? 1 : -1);
        var result2: Bool = true;
        if (flag12) {
            for (i3 in n33...n35 + 1) {
                if (!isPositionEmptyWithoutOneWay(n48, i3)) {
                    result2 = false;
                    break;
                }
                var n50: Int;
                n50 = n47 - n46;
                n47 = n50;
                if (n50 < 0) {
                    n48 += n49;
                    n47 += n43;
                }
            }
        } else {
            for (i4 in n33...n35 + 1) {
                if (!isPositionEmptyWithoutOneWay(i4, n48)) {
                    result2 = false;
                    break;
                }
                var n51: Int;
                n51 = n47 - n46;
                n47 = n51;
                if (n51 < 0) {
                    n48 += n49;
                    n47 += n43;
                }
            }
        }
        return result2;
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
        var value: Float = 0.15 * this.dir;
        if (this.life > 0 && !this.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (this.dx + this.bdx + (value < 0.0 ? -value : value)) * 5.0;
            var value3: Float;
            if (super.get_pf() == null) {
                value3 = 0.0;
            } else {
                var value4: Float;
                value4 = this.cx + this.xr;
                var left: Int;
                if (n == -1) {
                    left = super.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = super.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var value5: Float;
                value5 = value4 - left;
                value3 = (value5 < 0.0 ? -value5 : value5);
            }
            if (value2 < value3) {
                super.bump(value, 0.0, true);
            }
        }
        this.abortTelejump();
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(65011712, this.teleJumpInf.lockAiAfter * this.cd.baseFps, false);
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
            if (e1.canBeHitBy(this)) {
                var value6: Float;
                if (e1 == null) {
                    value6 = 99999.0;
                } else {
                    var value7: Float;
                    if (e1 == null) {
                        value7 = 99999.0;
                    } else {
                        var cx2: Int;
                        cx2 = this.cx;
                        var cx3: Float;
                        cx3 = this.cx;
                        var xr2: Float;
                        xr2 = this.xr;
                        var value8: Float;
                        value8 = cx3 + this.xr;
                        var e1Cx: Int;
                        e1Cx = e1.cx;
                        var e1Cx2: Float;
                        e1Cx2 = e1.cx;
                        var e1Xr: Float;
                        e1Xr = e1.xr;
                        var value9: Float;
                        value9 = value8 - (e1Cx2 + e1.xr);
                        var cy2: Int;
                        cy2 = this.cy;
                        var cy3: Float;
                        cy3 = this.cy;
                        var yr2: Float;
                        yr2 = this.yr;
                        var value10: Float;
                        value10 = cy3 + this.yr;
                        var hei2: Float;
                        hei2 = this.hei;
                        var value11: Float;
                        value11 = value10 - 0.020833333333333332 * this.hei;
                        var e1Cy: Int;
                        e1Cy = e1.cy;
                        var e1Cy2: Float;
                        e1Cy2 = e1.cy;
                        var e1Yr: Float;
                        e1Yr = e1.yr;
                        var value12: Float;
                        value12 = e1Cy2 + e1.yr;
                        var e1Hei: Float;
                        e1Hei = e1.hei;
                        var value13: Float;
                        value13 = value11 - (value12 - 0.020833333333333332 * e1.hei);
                        value7 = value9 * value9 + value13 * value13;
                    }
                    value6 = Math.sqrt(value7);
                }
                flag = value6 <= 4.0;
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                var flag3: Bool;
                if (!Std.is(e1, en.inter.Door) && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    flag3 = false;
                } else {
                    var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                    var e1Cx3: Int;
                    e1Cx3 = e1.cx;
                    var e1Cy3: Int;
                    e1Cy3 = e1.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < levelMap.wid && e1Cy3 >= 0 && e1Cy3 < levelMap.hei) {
                        var wid2: Int;
                        wid2 = levelMap.wid;
                        flag3 = levelMap.collisions[e1Cx3 + e1Cy3 * levelMap.wid] & 1 != 0;
                    } else {
                        flag3 = true;
                    }
                }
                if (flag3) {
                    var e1Cx4: Int;
                    e1Cx4 = e1.cx;
                    var n2: Int;
                    n2 = e1.cx - 1;
                    var e1Cy4: Int;
                    e1Cy4 = e1.cy;
                    flag2 = super.sightCheckCase(n2, e1.cy, (null : Null<Int>)) || super.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                } else {
                    var cx4: Int;
                    cx4 = this.cx;
                    var cx5: Float;
                    cx5 = this.cx;
                    var xr3: Float;
                    xr3 = this.xr;
                    var n3: Int;
                    n3 = Std.int((cx5 + this.xr) * 24.0 / 24.0);
                    var cy4: Int;
                    cy4 = this.cy;
                    var cy5: Float;
                    cy5 = this.cy;
                    var yr3: Float;
                    yr3 = this.yr;
                    var value14: Float;
                    value14 = (cy5 + this.yr) * 24.0;
                    var hei3: Float;
                    hei3 = this.hei;
                    var n4: Int;
                    n4 = Std.int((value14 - this.hei * 0.5) / 24.0);
                    var e1Cx5: Int;
                    e1Cx5 = e1.cx;
                    var e1Cx6: Float;
                    e1Cx6 = e1.cx;
                    var e1Xr2: Float;
                    e1Xr2 = e1.xr;
                    var n5: Int;
                    n5 = Std.int((e1Cx6 + e1.xr) * 24.0 / 24.0);
                    var e1Cy5: Int;
                    e1Cy5 = e1.cy;
                    var e1Cy6: Float;
                    e1Cy6 = e1.cy;
                    var e1Yr2: Float;
                    e1Yr2 = e1.yr;
                    var value15: Float;
                    value15 = (e1Cy6 + e1.yr) * 24.0;
                    var e1Hei2: Float;
                    e1Hei2 = e1.hei;
                    var n6: Int;
                    n6 = Std.int((value15 - e1.hei * 0.5) / 24.0);
                    if (pickLimit != null) {
                        var n7: Int;
                        n7 = n3;
                        var n8: Int;
                        n8 = n4;
                        var n9: Int;
                        n9 = n5;
                        var n10: Int;
                        n10 = n6;
                        var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                        var levelMap3: LevelMap;
                        var flag4: Bool;
                        if (n3 >= 0 && n3 < levelMap2.wid && n4 >= 0 && n4 < levelMap2.hei) {
                            var flag5: Bool;
                            if (n3 >= 0 && n3 < levelMap2.wid && n4 >= 0 && n4 < levelMap2.hei) {
                                var wid3: Int;
                                wid3 = levelMap2.wid;
                                flag5 = levelMap2.collisions[n3 + n4 * levelMap2.wid] & 1 != 0;
                            } else {
                                flag5 = true;
                            }
                            if (flag5) {
                                var wid5: Int;
                                wid5 = levelMap2.wid;
                                if (levelMap2.collisions[n3 + n4 * levelMap2.wid] & 4 == 0) {
                                    if (pickFlag) {
                                        if (this._level == null) {
                                            levelMap3 = null;
                                        } else {
                                            levelMap3 = this._level.map;
                                        }
                                        if ((n3 >= 0 && n3 < levelMap3.wid && n4 >= 0 && n4 < levelMap3.hei) && (levelMap3.collisions[n3 + n4 * levelMap3.wid] & 8 != 0)) {
                                            if (levelMap3.hasColl(n3, n4 + 1)) {
                                                flag4 = ({ var probeY: Int = n4 - 1; n3 >= 0 && n3 < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[n3 + probeY * levelMap3.wid] & 512 != 0; });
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
                                if (this._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = this._level.map;
                                }
                                if ((n3 >= 0 && n3 < levelMap3.wid && n4 >= 0 && n4 < levelMap3.hei) && (levelMap3.collisions[n3 + n4 * levelMap3.wid] & 8 != 0)) {
                                    if (levelMap3.hasColl(n3, n4 + 1)) {
                                        flag4 = ({ var probeY: Int = n4 - 1; n3 >= 0 && n3 < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[n3 + probeY * levelMap3.wid] & 512 != 0; });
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
                            var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                            var pickLimit2: Int;
                            pickLimit2 = cast(pickLimit, Int);
                            var wid6: Int;
                            wid6 = levelMap4.wid;
                            var n11: Int;
                            n11 = n3 + n4 * levelMap4.wid;
                            if (n11 >= levelMap4.fastSpots.length) {
                                flag6 = false;
                            } else {
                                var fastSpot: SpotFlags;
                                fastSpot = levelMap4.fastSpots[n11];
                                if (fastSpot != null && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0) { flag6 = true; } else { flag6 = false; }
                            }
                        } else {
                            flag6 = true;
                        }
                        var flag7: Bool;
                        if (flag6) {
                            var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
                            var levelMap6: LevelMap;
                            var flag8: Bool;
                            if (n5 >= 0 && n5 < levelMap5.wid && n6 >= 0 && n6 < levelMap5.hei) {
                                var flag9: Bool;
                                if (n5 >= 0 && n5 < levelMap5.wid && n6 >= 0 && n6 < levelMap5.hei) {
                                    var wid7: Int;
                                    wid7 = levelMap5.wid;
                                    flag9 = levelMap5.collisions[n5 + n6 * levelMap5.wid] & 1 != 0;
                                } else {
                                    flag9 = true;
                                }
                                if (flag9) {
                                    var wid8: Int;
                                    wid8 = levelMap5.wid;
                                    if (levelMap5.collisions[n5 + n6 * levelMap5.wid] & 4 == 0) {
                                        if (pickFlag) {
                                            if (this._level == null) {
                                                levelMap6 = null;
                                            } else {
                                                levelMap6 = this._level.map;
                                            }
                                            if ((n5 >= 0 && n5 < levelMap6.wid && n6 >= 0 && n6 < levelMap6.hei) && (levelMap6.collisions[n5 + n6 * levelMap6.wid] & 8 != 0)) {
                                                if (levelMap6.hasColl(n5, n6 + 1)) {
                                                    flag8 = ({ var probeY: Int = n6 - 1; n5 >= 0 && n5 < levelMap6.wid && probeY >= 0 && probeY < levelMap6.hei && levelMap6.collisions[n5 + probeY * levelMap6.wid] & 512 != 0; });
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
                                    if (this._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = this._level.map;
                                    }
                                    if ((n5 >= 0 && n5 < levelMap6.wid && n6 >= 0 && n6 < levelMap6.hei) && (levelMap6.collisions[n5 + n6 * levelMap6.wid] & 8 != 0)) {
                                        if (levelMap6.hasColl(n5, n6 + 1)) {
                                            flag8 = ({ var probeY: Int = n6 - 1; n5 >= 0 && n5 < levelMap6.wid && probeY >= 0 && probeY < levelMap6.hei && levelMap6.collisions[n5 + probeY * levelMap6.wid] & 512 != 0; });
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
                                var levelMap7: LevelMap = (this._level == null ? null : this._level.map);
                                var pickLimit3: Int;
                                pickLimit3 = cast(pickLimit, Int);
                                var wid9: Int;
                                wid9 = levelMap7.wid;
                                var n12: Int;
                                n12 = n5 + n6 * levelMap7.wid;
                                if (n12 >= levelMap7.fastSpots.length) {
                                    flag10 = false;
                                } else {
                                    var fastSpot2: SpotFlags;
                                    fastSpot2 = levelMap7.fastSpots[n12];
                                    if (fastSpot2 != null && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0) { flag10 = true; } else { flag10 = false; }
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
                            var n13: Int;
                            n13 = n6 - n4;
                            var n14: Int;
                            n14 = n5 - n3;
                            var n15: Int;
                            n15 = (n13 < 0 ? -n13 : n13);
                            var n16: Int;
                            n16 = (n14 < 0 ? -n14 : n14);
                            var flag11: Bool;
                            flag11 = n15 > n16;
                            if (flag11) {
                                n7 = n4;
                                n8 = n3;
                                n9 = n6;
                                n10 = n5;
                            }
                            if (n9 < n7) {
                                var n17: Int;
                                n17 = n7;
                                n7 = n9;
                                n9 = n17;
                                var n18: Int;
                                n18 = n8;
                                n8 = n10;
                                n10 = n18;
                            }
                            var n19: Int;
                            n19 = n9 - n7;
                            var n20: Int;
                            n20 = n10 - n8;
                            var n21: Int;
                            var n22: Int = (n20 < 0 ? -n20 : n20);
                            n21 = Math.floor(n22);
                            var n23: Int;
                            n23 = Math.floor(n19 / 2.0);
                            var n24: Int;
                            n24 = n8;
                            var n25: Int;
                            n25 = (n8 < n10 ? 1 : -1);
                            var flag12: Bool;
                            flag12 = true;
                            if (flag11) {
                                var n26: Int;
                                n26 = n9 + 1;
                                for (i in n7...n26) {
                                    var levelMap8: LevelMap = (this._level == null ? null : this._level.map);
                                    var levelMap9: LevelMap;
                                    var flag13: Bool;
                                    if (n24 >= 0 && n24 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                        var flag14: Bool;
                                        if (n24 >= 0 && n24 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                            var wid4: Int;
                                            wid4 = levelMap8.wid;
                                            flag14 = levelMap8.collisions[n24 + i * levelMap8.wid] & 1 != 0;
                                        } else {
                                            flag14 = true;
                                        }
                                        if (flag14) {
                                            var wid10: Int;
                                            wid10 = levelMap8.wid;
                                            if (levelMap8.collisions[n24 + i * levelMap8.wid] & 4 == 0) {
                                                if (pickFlag) {
                                                    if (this._level == null) {
                                                        levelMap9 = null;
                                                    } else {
                                                        levelMap9 = this._level.map;
                                                    }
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
                                            if (this._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = this._level.map;
                                            }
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
                                        var levelMap10: LevelMap = (this._level == null ? null : this._level.map);
                                        var pickLimit4: Int;
                                        pickLimit4 = cast(pickLimit, Int);
                                        var wid11: Int;
                                        wid11 = levelMap10.wid;
                                        var n27: Int;
                                        n27 = n24 + i * levelMap10.wid;
                                        if (n27 >= levelMap10.fastSpots.length) {
                                            flag15 = false;
                                        } else {
                                            var fastSpot3: SpotFlags;
                                            fastSpot3 = levelMap10.fastSpots[n27];
                                            if (fastSpot3 != null && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0) { flag15 = true; } else { flag15 = false; }
                                        }
                                    } else {
                                        flag15 = true;
                                    }
                                    if (!flag15) {
                                        flag12 = false;
                                        break;
                                    }
                                    var n28: Int;
                                    n28 = n23 - n21;
                                    n23 = n28;
                                    if (n28 < 0) {
                                        n24 += n25;
                                        n23 += n19;
                                    }
                                }
                            } else {
                                var n29: Int;
                                n29 = n9 + 1;
                                for (i2 in n7...n29) {
                                    var levelMap11: LevelMap = (this._level == null ? null : this._level.map);
                                    var levelMap12: LevelMap;
                                    var flag16: Bool;
                                    if (i2 >= 0 && i2 < levelMap11.wid && n24 >= 0 && n24 < levelMap11.hei) {
                                        var flag17: Bool;
                                        if (i2 >= 0 && i2 < levelMap11.wid && n24 >= 0 && n24 < levelMap11.hei) {
                                            var wid12: Int;
                                            wid12 = levelMap11.wid;
                                            flag17 = levelMap11.collisions[i2 + n24 * levelMap11.wid] & 1 != 0;
                                        } else {
                                            flag17 = true;
                                        }
                                        if (flag17) {
                                            var wid13: Int;
                                            wid13 = levelMap11.wid;
                                            if (levelMap11.collisions[i2 + n24 * levelMap11.wid] & 4 == 0) {
                                                if (pickFlag) {
                                                    if (this._level == null) {
                                                        levelMap12 = null;
                                                    } else {
                                                        levelMap12 = this._level.map;
                                                    }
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
                                            if (this._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = this._level.map;
                                            }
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
                                        var levelMap13: LevelMap = (this._level == null ? null : this._level.map);
                                        var pickLimit5: Int;
                                        pickLimit5 = cast(pickLimit, Int);
                                        var wid14: Int;
                                        wid14 = levelMap13.wid;
                                        var n30: Int;
                                        n30 = i2 + n24 * levelMap13.wid;
                                        if (n30 >= levelMap13.fastSpots.length) {
                                            flag18 = false;
                                        } else {
                                            var fastSpot4: SpotFlags;
                                            fastSpot4 = levelMap13.fastSpots[n30];
                                            if (fastSpot4 != null && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0) { flag18 = true; } else { flag18 = false; }
                                        }
                                    } else {
                                        flag18 = true;
                                    }
                                    if (!flag18) {
                                        flag12 = false;
                                        break;
                                    }
                                    var n31: Int;
                                    n31 = n23 - n21;
                                    n23 = n31;
                                    if (n31 < 0) {
                                        n24 += n25;
                                        n23 += n19;
                                    }
                                }
                            }
                            flag2 = flag12;
                        }
                    } else {
                        var n32: Int;
                        n32 = n3;
                        var n33: Int;
                        n33 = n4;
                        var n34: Int;
                        n34 = n5;
                        var n35: Int;
                        n35 = n6;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (isPositionEmptyWithoutOneWay(n3, n4) && isPositionEmptyWithoutOneWay(n5, n6)) {
                            var n36: Int;
                            n36 = n6 - n4;
                            var n37: Int;
                            n37 = n5 - n3;
                            var n38: Int;
                            n38 = (n36 < 0 ? -n36 : n36);
                            var n39: Int;
                            n39 = (n37 < 0 ? -n37 : n37);
                            var flag19: Bool;
                            flag19 = n38 > n39;
                            if (flag19) {
                                n32 = n4;
                                n33 = n3;
                                n34 = n6;
                                n35 = n5;
                            }
                            if (n34 < n32) {
                                var n40: Int;
                                n40 = n32;
                                n32 = n34;
                                n34 = n40;
                                var n41: Int;
                                n41 = n33;
                                n33 = n35;
                                n35 = n41;
                            }
                            var n42: Int;
                            n42 = n34 - n32;
                            var n43: Int;
                            n43 = n35 - n33;
                            var n44: Int;
                            var n45: Int = (n43 < 0 ? -n43 : n43);
                            n44 = Math.floor(n45);
                            var n46: Int;
                            n46 = Math.floor(n42 / 2.0);
                            var n47: Int;
                            n47 = n33;
                            var n48: Int;
                            n48 = (n33 < n35 ? 1 : -1);
                            var flag20: Bool;
                            flag20 = true;
                            if (flag19) {
                                var n49: Int;
                                n49 = n34 + 1;
                                for (i3 in n32...n49) {
                                    if (!isPositionEmptyWithoutOneWay(n47, i3)) {
                                        flag20 = false;
                                        break;
                                    }
                                    var n50: Int;
                                    n50 = n46 - n44;
                                    n46 = n50;
                                    if (n50 < 0) {
                                        n47 += n48;
                                        n46 += n42;
                                    }
                                }
                            } else {
                                var n51: Int;
                                n51 = n34 + 1;
                                for (i4 in n32...n51) {
                                    if (!isPositionEmptyWithoutOneWay(i4, n47)) {
                                        flag20 = false;
                                        break;
                                    }
                                    var n52: Int;
                                    n52 = n46 - n44;
                                    n46 = n52;
                                    if (n52 < 0) {
                                        n47 += n48;
                                        n46 += n42;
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
                if (e1.affects[3].length <= 0) {
                    var teleJumpInf: Rows.MobSkillRow;
                    teleJumpInf = this.teleJumpInf;
                    var teleJumpInfProps: Rows.MobSkillRowProps;
                    teleJumpInfProps = this.teleJumpInf.props;
                    var bump2: Null<Float>;
                    bump2 = teleJumpInfProps.bump;
                    var bump3: Float;
                    bump3 = cast(teleJumpInfProps.bump, Float);
                    var cx: Int = e1.cx;
                    var dir: Int;
                    if (e1 == null) {
                        dir = this.dir;
                    } else {
                        var cx6: Int;
                        cx6 = this.cx;
                        var cx7: Float;
                        cx7 = this.cx;
                        var xr4: Float;
                        xr4 = this.xr;
                        var value16: Float;
                        value16 = cx7 + this.xr;
                        var e1Cx7: Int;
                        e1Cx7 = e1.cx;
                        var e1Cx8: Float;
                        e1Cx8 = e1.cx;
                        var e1Xr3: Float;
                        e1Xr3 = e1.xr;
                        if ((e1Cx8 + e1.xr) * 24.0 < value16 * 24.0) {
                            dir = -1;
                        } else {
                            dir = 1;
                        }
                    }
                    e1.bump(bump3 * dir, -0.1, null);
                }
            }
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        if (!a.hasTag(4) && this.cd.fastCheck.exists(73400320)) {
            this.abortTelejump();
        }
    }

    public function abortTelejump(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(73400320);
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
            var value: Float = aTarget2.cx + aTarget2.xr;
            var value2: Float = aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei;
            var value3: Float = element2.cx + 0.5;
            var value4: Float = element2.cy + 0.5;
            return Math.sqrt((value - value3) * (value - value3) + (value2 - value4) * (value2 - value4)) <= (cast 11 : Float) ? 5.0 : 0.0;
        });
        dh.score(function(element3) {
            var aTarget3: Entity = this.aTarget;
            var value5: Float = aTarget3.cx + aTarget3.xr;
            var value6: Float = aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei;
            var value7: Float = element3.cx + 0.5;
            var value8: Float = element3.cy + 0.5;
            var value9: Float = Math.sqrt((value5 - value7) * (value5 - value7) + (value6 - value8) * (value6 - value8));
            var flag: Bool;
            if (this.aTarget != null) {
                var aTarget4: Entity = this.aTarget;
                var aTargetDir: Int = this.aTarget.dir;
                var dir: Int = (this == null ? aTarget4.dir : ((aTarget4.cx + aTarget4.xr) * 24.0 > (this.cx + this.xr) * 24.0 ? -1 : 1));
                flag = aTargetDir == dir;
            } else {
                flag = false;
            }
            return (cast 11 : Float) * (flag && Math.abs(this.aTarget.cy - this.cy) <= 2.0 ? 0.5 : 0.33) < value9 ? 5.0 : 0.0;
        });
        dh.score(function(element4) {
            var pf: Platform = this.get_pf();
            var cx2: Int = element4.cx;
            var n: Int = cx2 - pf.left;
            var n2: Int = pf.left + pf.wid - 1 - cx2;
            var n3: Int = (n < n2 ? n : n2);
            var flag2: Bool;
            if (n3 == 0) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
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
            var value10: Float = aTarget5.cx + aTarget5.xr;
            var value11: Float = aTarget5.cy + aTarget5.yr - 0.020833333333333332 * aTarget5.hei;
            var value12: Float = element5.cx + 0.5;
            var value13: Float = element5.cy + 0.5;
            return -Math.sqrt((value10 - value12) * (value10 - value12) + (value11 - value13) * (value11 - value13)) * 0.1;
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
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            var n: Int = this.cy + 1;
            if (!((cx2 >= 0 && cx2 < levelMap.wid && n >= 0 && n < levelMap.hei ? levelMap.collisions[cx2 + n * levelMap.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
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
        if (!flag || this.cd.fastCheck.exists(73400320)) {
            return;
        }
        if (this.aTarget == null) {
            this.behaviour_platformPatrol();
        } else {
            var flag2: Bool;
            if (this.aTarget.cy >= this.cy) {
                var aTarget3: Entity;
                aTarget3 = this.aTarget;
                var value: Float;
                if (aTarget3 == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    if (aTarget3 == null) {
                        value2 = 99999.0;
                    } else {
                        var value3: Float;
                        value3 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                        var value4: Float;
                        var footOffset2: Float = 0.020833333333333332;
                        value4 = this.cy + this.yr - footOffset2 * this.hei - (aTarget3.cy + aTarget3.yr - footOffset2 * aTarget3.hei);
                        value2 = value3 * value3 + value4 * value4;
                    }
                    value = Math.sqrt(value2);
                }
                var flag3: Bool;
                if (this.aTarget != null) {
                    var aTarget4: Entity;
                    aTarget4 = this.aTarget;
                    flag3 = this.aTarget.dir == ((aTarget4.cx + aTarget4.xr) * 24.0 > (this.cx + this.xr) * 24.0 ? -1 : 1);
                } else {
                    flag3 = false;
                }
                var value5: Float;
                value5 = (flag3 && Math.abs(this.aTarget.cy - this.cy) <= 2.0 ? 0.5 : 0.33);
                flag2 = value <= (cast 11) * value5;
            } else {
                flag2 = true;
            }
            if (flag2) {
                if (this.getJumpingSpot() != null) {
                    this.teleJump.prepare(null);
                } else {
                    if (super.get_pf() != null) {
                        var leftCx: Int;
                        leftCx = super.get_pf().left;
                        var pf: Platform;
                        pf = super.get_pf();
                        var rightCx: Int;
                        rightCx = pf.left + pf.wid - 1;
                        var value6: Float;
                        value6 = Math.abs(this.aTarget.cx - leftCx);
                        var tx: Int = (Math.abs(this.aTarget.cx - rightCx) < value6 ? leftCx : rightCx);
                        if (this.cx != tx) {
                            this.move.goto(tx, super.get_pf().walkY);
                        }
                    }
                }
            } else {
                var aTarget5: Entity;
                aTarget5 = this.aTarget;
                var value7: Float;
                if (aTarget5 == null) {
                    value7 = 99999.0;
                } else {
                    var value8: Float;
                    if (aTarget5 == null) {
                        value8 = 99999.0;
                    } else {
                        var value9: Float;
                        value9 = this.cx + this.xr - (aTarget5.cx + aTarget5.xr);
                        var value10: Float;
                        var footOffset: Float = 0.020833333333333332;
                        value10 = this.cy + this.yr - footOffset * this.hei - (aTarget5.cy + aTarget5.yr - footOffset * aTarget5.hei);
                        value8 = value9 * value9 + value10 * value10;
                    }
                    value7 = Math.sqrt(value8);
                }
                var tr0_var361_2: Bool;
                if ((cast 11) >= value7) {
                    var aTarget6: Entity;
                    aTarget6 = this.aTarget;
                    var flag4: Bool;
                    var tr0_var9: level.LevelMap;
                    var tr0_var129: level.LevelMap;
                    var tr0_var16: level.LevelMap;
                    var tr0_var215: level.LevelMap;
                    var tr0_var41: level.LevelTypes.SpotFlags;
                    var tr0_var231: level.LevelMap;
                    var tr0_var35: level.LevelMap;
                    var tr0_var322: level.LevelMap;
                    var tr0_var332: level.LevelTypes.SpotFlags;
                    var tr0_var354: Int;
                    var tr0_var364: level.LevelMap;
                    var tr0_var397: level.LevelMap;
                    var tr0_var451: level.LevelMap;
                    var tr0_var461: level.LevelTypes.SpotFlags;
                    var tr0_var480: level.LevelMap;
                    var tr0_var516: level.LevelMap;
                    var tr0_var573: level.LevelMap;
                    var tr0_var584: level.LevelTypes.SpotFlags;
                    var tr0_var615: Int;

                    var tr0_rtLimit0:Null<Int> = null;
                    var tr0_rtOwner0:Entity = this;
                    var tr0_var13: Bool;
                    if (Std.is(aTarget6, en.inter.Door) || Std.is(aTarget6, en.active.EtheralDoorSocle)) {
                        if (this._level == null) {
                            tr0_var9 = null;
                        } else {
                            tr0_var9 = this._level.map;
                        }
                        var tr0_eCx: Int = aTarget6.cx;
                        var tr0_eCy: Int = aTarget6.cy;
                        tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                    } else {
                        tr0_var13 = false;
                    }
                    if (tr0_var13) {
                        tr0_var361_2 = super.sightCheckCase(aTarget6.cx - 1, aTarget6.cy, (null : Null<Int>)) || super.sightCheckCase(aTarget6.cx + 1, aTarget6.cy, (null : Null<Int>));
                    } else {
                        var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                        var tr0_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                        var tr0_var115: Int = Std.int((aTarget6.cx + aTarget6.xr) * 24.0 / 24.0);
                        var tr0_var126: Int = Std.int(((aTarget6.cy + aTarget6.yr) * 24.0 - aTarget6.hei * 0.5) / 24.0);
                        if (tr0_rtLimit0 != null) {
                            var tr0_var127: Int = tr0_var95;
                            var tr0_var29: Int = tr0_var106;
                            var tr0_var30: Int = tr0_var115;
                            var tr0_var31: Int = tr0_var126;
                            if ((this : Entity)._level == null) {
                                tr0_var129 = null;
                            } else {
                                tr0_var129 = (this : Entity)._level.map;
                            }
                            var tr0_var37: Bool;
                            if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                                if (true) {
                                    if ((this : Entity)._level == null) {
                                        tr0_var16 = null;
                                    } else {
                                        tr0_var16 = (this : Entity)._level.map;
                                    }
                                    if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                        if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                            if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                                var tr0_rtIndex = tr0_var106 - 1;
                                                tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                            } else {
                                                tr0_var37 = true;
                                            }
                                        } else {
                                            tr0_var37 = false;
                                        }
                                    } else {
                                        tr0_var37 = false;
                                    }
                                } else {
                                    tr0_var37 = false;
                                }
                            } else {
                                tr0_var37 = true;
                            }
                            var tr0_var40: Bool;
                            if (!tr0_var37) {
                                if ((this : Entity)._level == null) {
                                    tr0_var215 = null;
                                } else {
                                    tr0_var215 = (this : Entity)._level.map;
                                }
                                var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                                var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                                if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                    tr0_var40 = false;
                                } else {
                                    tr0_var41 = tr0_var215.fastSpots[tr0_var220];
                                    if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                                }
                            } else {
                                tr0_var40 = true;
                            }
                            var tr0_var341: Bool;
                            if (tr0_var40) {
                                if ((this : Entity)._level == null) {
                                    tr0_var231 = null;
                                } else {
                                    tr0_var231 = (this : Entity)._level.map;
                                }
                                var tr0_var44: Bool;
                                if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                    if (true) {
                                        if ((this : Entity)._level == null) {
                                            tr0_var35 = null;
                                        } else {
                                            tr0_var35 = (this : Entity)._level.map;
                                        }
                                        if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                            if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                                if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                    var tr0_rtIndex = tr0_var126 - 1;
                                                    tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                                } else {
                                                    tr0_var44 = true;
                                                }
                                            } else {
                                                tr0_var44 = false;
                                            }
                                        } else {
                                            tr0_var44 = false;
                                        }
                                    } else {
                                        tr0_var44 = false;
                                    }
                                } else {
                                    tr0_var44 = true;
                                }
                                var tr0_var45: Bool;
                                if (!tr0_var44) {
                                    if ((this : Entity)._level == null) {
                                        tr0_var322 = null;
                                    } else {
                                        tr0_var322 = (this : Entity)._level.map;
                                    }
                                    var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                    if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                        tr0_var45 = false;
                                    } else {
                                        tr0_var332 = tr0_var322.fastSpots[tr0_var327];
                                        if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                    }
                                } else {
                                    tr0_var45 = true;
                                }
                                tr0_var341 = !tr0_var45;
                            } else {
                                tr0_var341 = true;
                            }
                            if (tr0_var341) {
                                tr0_var361_2 = false;
                            } else {
                                var tr0_var344: Int = tr0_var126 - tr0_var106;
                                var tr0_var345: Int = tr0_var115 - tr0_var95;
                                var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                                var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                                var tr0_var350: Bool = tr0_var347 > tr0_var349;
                                if (tr0_var350) {
                                    tr0_var127 = tr0_var106;
                                    tr0_var29 = tr0_var95;
                                    tr0_var30 = tr0_var126;
                                    tr0_var31 = tr0_var115;
                                }
                                if (tr0_var30 < tr0_var127) {
                                    var tr0_var351: Int = tr0_var127;
                                    tr0_var127 = tr0_var30;
                                    tr0_var30 = tr0_var351;
                                    var tr0_var352: Int = tr0_var29;
                                    tr0_var29 = tr0_var31;
                                    tr0_var31 = tr0_var352;
                                }
                                var tr0_var353: Int = tr0_var30 - tr0_var127;
                                var tr0_var354: Int = tr0_var31 - tr0_var29;
                                var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                                var tr0_var356: Int = Math.floor(tr0_var356T);
                                var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                                var tr0_var49: Int = tr0_var29;
                                var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                                var tr0_var361: Bool = true;
                                if (tr0_var350) {
                                    for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var364 = null;
                                        } else {
                                            tr0_var364 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var58: Bool;
                                        if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                            if (true) {
                                                if (tr0_rtOwner0._level == null) {
                                                    tr0_var397 = null;
                                                } else {
                                                    tr0_var397 = tr0_rtOwner0._level.map;
                                                }
                                                if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                    if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                        if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                            var tr0_rtIndex = tr0_var362 - 1;
                                                            tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                        } else {
                                                            tr0_var58 = true;
                                                        }
                                                    } else {
                                                        tr0_var58 = false;
                                                    }
                                                } else {
                                                    tr0_var58 = false;
                                                }
                                            } else {
                                                tr0_var58 = false;
                                            }
                                        } else {
                                            tr0_var58 = true;
                                        }
                                        var tr0_var60: Bool;
                                        if (!tr0_var58) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var451 = null;
                                            } else {
                                                tr0_var451 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                            var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                            if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                                tr0_var60 = false;
                                            } else {
                                                tr0_var461 = tr0_var451.fastSpots[tr0_var456];
                                                if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                            }
                                        } else {
                                            tr0_var60 = true;
                                        }
                                        if (!tr0_var60) {
                                            tr0_var361 = false;
                                            break;
                                        }
                                        var tr0_var471: Int = tr0_var360 - tr0_var356;
                                        tr0_var360 = tr0_var471;
                                        if (tr0_var471 < 0) {
                                            tr0_var49 += tr0_var50;
                                            tr0_var360 += tr0_var353;
                                        }
                                    }
                                } else {
                                    for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var480 = null;
                                        } else {
                                            tr0_var480 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var571: Bool;
                                        if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                            if (true) {
                                                if (tr0_rtOwner0._level == null) {
                                                    tr0_var516 = null;
                                                } else {
                                                    tr0_var516 = tr0_rtOwner0._level.map;
                                                }
                                                if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                    if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                        if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                            var tr0_rtIndex = tr0_var49 - 1;
                                                            tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                        } else {
                                                            tr0_var571 = true;
                                                        }
                                                    } else {
                                                        tr0_var571 = false;
                                                    }
                                                } else {
                                                    tr0_var571 = false;
                                                }
                                            } else {
                                                tr0_var571 = false;
                                            }
                                        } else {
                                            tr0_var571 = true;
                                        }
                                        var tr0_var581: Bool;
                                        if (!tr0_var571) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var573 = null;
                                            } else {
                                                tr0_var573 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                            var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                            if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                                tr0_var581 = false;
                                            } else {
                                                tr0_var584 = tr0_var573.fastSpots[tr0_var578];
                                                if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                            }
                                        } else {
                                            tr0_var581 = true;
                                        }
                                        if (!tr0_var581) {
                                            tr0_var361 = false;
                                            break;
                                        }
                                        var tr0_var594: Int = tr0_var360 - tr0_var356;
                                        tr0_var360 = tr0_var594;
                                        if (tr0_var594 < 0) {
                                            tr0_var49 += tr0_var50;
                                            tr0_var360 += tr0_var353;
                                        }
                                    }
                                }
                                tr0_var361_2 = tr0_var361;
                            }
                        } else {
                            var tr0_var598: Int = tr0_var95;
                            var tr0_var599: Int = tr0_var106;
                            var tr0_var600: Int = tr0_var115;
                            var tr0_var601: Int = tr0_var126;
                            var tr0_var61: ((Int, Int) -> Bool) = (true ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                                tr0_var361_2 = false;
                            } else {
                                var tr0_var605: Int = tr0_var126 - tr0_var106;
                                var tr0_var606: Int = tr0_var115 - tr0_var95;
                                var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                                var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                                var tr0_var611: Bool = tr0_var608 > tr0_var610;
                                if (tr0_var611) {
                                    tr0_var598 = tr0_var106;
                                    tr0_var599 = tr0_var95;
                                    tr0_var600 = tr0_var126;
                                    tr0_var601 = tr0_var115;
                                }
                                if (tr0_var600 < tr0_var598) {
                                    var tr0_var612: Int = tr0_var598;
                                    tr0_var598 = tr0_var600;
                                    tr0_var600 = tr0_var612;
                                    var tr0_var613: Int = tr0_var599;
                                    tr0_var599 = tr0_var601;
                                    tr0_var601 = tr0_var613;
                                }
                                var tr0_var614: Int = tr0_var600 - tr0_var598;
                                var tr0_var615: Int = tr0_var601 - tr0_var599;
                                var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                                var tr0_var619: Int = Math.floor(tr0_var619T);
                                var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                                var tr0_var624: Int = tr0_var599;
                                var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                                var tr0_var626: Bool = true;
                                if (tr0_var611) {
                                    for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                        if (!tr0_var61(tr0_var624, tr0_var630)) {
                                            tr0_var626 = false;
                                            break;
                                        }
                                        var tr0_var633: Int = tr0_var623 - tr0_var619;
                                        tr0_var623 = tr0_var633;
                                        if (tr0_var633 < 0) {
                                            tr0_var624 += tr0_var625;
                                            tr0_var623 += tr0_var614;
                                        }
                                    }
                                } else {
                                    for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                        if (!tr0_var61(tr0_var640, tr0_var624)) {
                                            tr0_var626 = false;
                                            break;
                                        }
                                        var tr0_var643: Int = tr0_var623 - tr0_var619;
                                        tr0_var623 = tr0_var643;
                                        if (tr0_var643 < 0) {
                                            tr0_var624 += tr0_var625;
                                            tr0_var623 += tr0_var614;
                                        }
                                    }
                                }
                                tr0_var361_2 = tr0_var626;
                            }
                        }
                    }
                } else {
                    tr0_var361_2 = false;
                }
                var flag5: Bool;
                if (tr0_var361_2) {
                    var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                    var aTargetCx: Int;
                    aTargetCx = this.aTarget.cx;
                    var aTargetCy: Int;
                    aTargetCy = this.aTarget.cy;
                    flag5 = !(aTargetCx < 0 || aTargetCx >= levelMap3.wid || aTargetCy < 0 || aTargetCy >= levelMap3.hei || levelMap3.collisions[aTargetCx + aTargetCy * levelMap3.wid] & 1 != 0);
                } else {
                    flag5 = false;
                }
                var flag6: Bool;
                if (flag5 && !(0.0 < this.shoot.coolDownF)) {
                    var value11: Null<Float>;
                    var trTarget = this.aTarget;
                    if ((trTarget.cy + trTarget.yr) * 24.0 - trTarget.hei * 0.5 < (this.cy + this.yr) * 24.0 - this.hei * 0.5) {
                        value11 = null;
                    } else {
                        var aTarget7: Entity;
                        aTarget7 = this.aTarget;
                        var value12: Float = (aTarget7 == null ? 0.0 : Math.atan2((aTarget7.cy + aTarget7.yr) * 24.0 - aTarget7.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget7.cx + aTarget7.xr) * 24.0 - (this.cx + this.xr) * 24.0));
                        var aTarget2: Entity;
                        aTarget2 = this.aTarget;
                        var dir: Int = (aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1));
                        var value13: Float;
                        value13 = (dir == 1 ? 0.0 : 3.14);
                        var value14: Float;
                        value14 = value12;
                        while (value14 < -3.141592653589793) {
                            value14 += 6.283185307179586;
                        }
                        while (value14 > 3.141592653589793) {
                            value14 -= 6.283185307179586;
                        }
                        var value15: Float;
                        value15 = value13;
                        while (value15 < -3.141592653589793) {
                            value15 += 6.283185307179586;
                        }
                        while (value15 > 3.141592653589793) {
                            value15 -= 6.283185307179586;
                        }
                        var value16: Float;
                        value16 = value14 - value15;
                        while (value16 < -3.141592653589793) {
                            value16 += 6.283185307179586;
                        }
                        while (value16 > 3.141592653589793) {
                            value16 -= 6.283185307179586;
                        }
                        if ((value16 < 0.0 ? -value16 : value16) < this.distAngMax) {
                            value11 = value12;
                        } else {
                            value11 = null;
                        }
                    }
                    flag6 = value11 != null;
                } else {
                    flag6 = false;
                }
                if (flag6) {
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
                    var cx2: Int;
                    cx2 = this.cx;
                    var left: Int;
                    left = super.get_pf().left;
                    if (left + this.pfEndMinDist >= cx2 || super.isNearSpikes()) {
                        super.setDirDelayed(-this.dir);
                    }
                }
                var flag: Bool;
                if (this.dir == 1) {
                    var cx3: Int;
                    cx3 = this.cx;
                    var pf: Platform;
                    pf = super.get_pf();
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
                var pf2: Platform;
                pf2 = super.get_pf();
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
