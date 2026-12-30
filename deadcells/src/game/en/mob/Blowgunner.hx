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

enum __ClosureCtx_12385 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: Array<Dynamic>, arg2: Array<Float>, arg3: en.mob.Blowgunner);
}

enum __ClosureCtx_12387 {
    Ctx(arg0: Array<Dynamic>, arg1: Array<Float>, arg2: Float, arg3: en.mob.Blowgunner);
}

class Blowgunner extends en.Mob {
    public static var __eclids: Array<Int> = [18300, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Blowgunner);

    public var shootOffsetDist: Float;
    public var shootOffsetX: Float;
    public var shootOffsetY: Float;
    public var shoot: tool.skill.OldMobSkill;
    public var teleJump: tool.skill.mobSkill.TeleJump;
    public var teleJumpInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;
    public var distAngMax: Float;
    public var shootAng: Null<Float>;
    public var aimingSpot: tool.CPoint;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.shootAng = 0.0;
        this.distAngMax = 1.2566000000000002;
        super(lvl, x, y, "Blowgunner", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 16.32;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Blowgunner {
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
                var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(73400320);
                var var7: Float = (get2 == null ? 0.0 : get2.frames);
                return var7 / this.cd.baseFps >= 0.1;
            }
            return false;
        });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
            var var18: Bool;
            if (this._level != null) {
                if ((this._level == null ? null : this._level.map) != null) {
                    var var26: LevelMap = (this._level == null ? null : this._level.map);
                    if (var26.hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        var18 = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var var51: LevelMap = (this._level == null ? null : this._level.map);
                        var var53: Int = this.cx;
                        var var54: Int = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                } else {
                    var18 = false;
                }
            } else {
                var18 = false;
            }
            var var71: Bool;
            if (!var18) {
                var71 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
            } else {
                return false;
            }
            return !var71;
        });
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
            var var18: Bool;
            if (this._level != null) {
                if ((this._level == null ? null : this._level.map) != null) {
                    var var26: LevelMap = (this._level == null ? null : this._level.map);
                    if (var26.hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        var18 = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var var51: LevelMap = (this._level == null ? null : this._level.map);
                        var var53: Int = this.cx;
                        var var54: Int = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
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
            var var21: LevelMap;
            if (this._level == null) {
                var21 = null;
            } else {
                var21 = this._level.map;
            }
            var var98: Bool;
            if (var21.platformGrid[element1.x + (element1.y + 1) * var21.wid] != this.get_pf()) {
                var var24: LevelMap;
                if (this._level == null) {
                    var24 = null;
                } else {
                    var24 = this._level.map;
                }
                var98 = !(var24.hasColl(element1.x, (element1.y - 1)));
            } else {
                var98 = false;
            }
            var var120: Bool;
            if (var98) {
                var var100: LevelMap;
                if (this._level == null) {
                    var100 = null;
                } else {
                    var100 = this._level.map;
                }
                var120 = !(var100.hasColl(element1.x, element1.y));
            } else {
                var120 = false;
            }
            var var34: Bool;
            if (var120) {
                var var122: LevelMap;
                if (this._level == null) {
                    var122 = null;
                } else {
                    var122 = this._level.map;
                }
                var34 = var122.hasColl(element1.x, (element1.y + 1));
            } else {
                var34 = false;
            }
            var var35: Bool;
            if (var34) {
                var var145: LevelMap;
                if (this._level == null) {
                    var145 = null;
                } else {
                    var145 = this._level.map;
                }
                var35 = var145.hasColl((element1.x + 1), (element1.y + 1));
            } else {
                var35 = false;
            }
            var var36: Bool;
            if (var35) {
                var var170: LevelMap;
                if (this._level == null) {
                    var170 = null;
                } else {
                    var170 = this._level.map;
                }
                var36 = var170.hasColl((element1.x - 1), (element1.y + 1));
            } else {
                var36 = false;
            }
            return var36;
        });
        dh.score(function(element2) return element2.y > this.cy ? -100.0 : 0.0);
        if (this.aTarget != null) {
            dh.score(function(element3) {
                var var238: LevelMap;
                if (this._level == null) {
                    var238 = null;
                } else {
                    var238 = this._level.map;
                }
                return var238.platformGrid[element3.x + (element3.y + 1) * var238.wid] != this.aTarget.get_pf() ? 20.0 : 0.0;
            });
            dh.score(function(element4) {
                var aTarget2: Entity = this.aTarget;
                var var281: Float = aTarget2.cx + aTarget2.xr;
                var var287: Float = aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei;
                var var291: Float = element4.x + 0.5;
                var var294: Float = element4.y + 0.5;
                return Math.sqrt((var281 - var291) * (var281 - var291) + (var287 - var294) * (var287 - var294)) * 2.0;
            });
            dh.score(function(element5) return this.aTarget.sightCheckCase(element5.x, element5.y - 1, true, null) ? 5.0 : 0.0);
            dh.score(function(element6) {
                var aTarget3: Entity = this.aTarget;
                var var357: Float = aTarget3.cx + aTarget3.xr;
                var var365: Float = aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei;
                var var369: Float = element6.x + 0.5;
                var var373: Float = element6.y + 0.5;
                return Math.sqrt((var357 - var369) * (var357 - var369) + (var365 - var373) * (var365 - var373)) <= (cast 11 : Float) ? 5.0 : 0.0;
            });
        }
        dh.score(function(element7) {
            var viewport2: Viewport = this._level.viewport;
            var margin: Int = 100;
            var var415: Float = element7.x * 24 - viewport2.x;
            var var436: Bool;
            if ((var415 < 0.0 ? -var415 : var415) <= ((viewport2.wid >> 1) + margin : Float)) {
                var var428: Float = element7.y * 24 - viewport2.y;
                var436 = (var428 < 0.0 ? -var428 : var428) <= ((viewport2.hei >> 1) + margin : Float);
            } else {
                var436 = false;
            }
            return var436 ? 5.0 : 0.0;
        });
        dh.score(function(element8) {
            var var464: Float = this.cx + this.xr;
            var var472: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
            var var476: Float = element8.x + 0.5;
            var var480: Float = element8.y + 0.5;
            return Math.sqrt((var464 - var476) * (var464 - var476) + (var472 - var480) * (var472 - var480));
        });
        dh.score(function(element9) {
            var var519: LevelMap;
            if (this._level == null) {
                var519 = null;
            } else {
                var519 = this._level.map;
            }
            var var530: Platform = var519.platformGrid[element9.x + (element9.y + 1) * var519.wid];
            var var534: Float;
            if (var530 == null) {
                var534 = -50.0;
            } else {
                var var537: Array<en.Mob> = ([] : Array<en.Mob>);
                for (var54 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                    if (var54.get_pf() == var530) {
                        var537.push(var54);
                    }
                }
                var var551: Float = var537.length * 20.0;
                for (var23 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 18300) : Array<en.mob.Blowgunner>)) {
                    var var585: Bool;
                    if (var23 != this && var23.life > 0 && var23.teleJump.chargeF > 0.0) {
                        var var567: LevelMap;
                        if (this._level == null) {
                            var567 = null;
                        } else {
                            var567 = this._level.map;
                        }
                        var585 = var567.platformGrid[Std.int(var23.jumpData.jumpTo.x / 24.0) + Std.int(var23.jumpData.jumpTo.y / 24.0) * var567.wid] == var530;
                    } else {
                        var585 = false;
                    }
                    if (var585) {
                        var551 += 20.0;
                    }
                }
                var534 = -(var551 / var530.wid);
            }
            return var534;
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
        var play2: AnimManager = this.spr.get_anim().play("atkLoad", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.0;
        }
        play2.setPlayRatio(ratio);
    }

    public function setAtkAngle(ang: Float): Void {
        var ratio: Float = this.getAnimRatioFromAng(ang);
        var play2: AnimManager = this.spr.get_anim().play("atk", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.0;
        }
        play2.setPlayRatio(ratio);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shoot");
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
                    var shoot2: tool.skill.OldMobSkill = this.shoot;
                    shoot2.coolDownF = t;
                    shoot2.onSetCooldown(t);
                }
            }
            var aTarget2: Entity = this.aTarget;
            var ang: Null<Float>;
            if ((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 < (this.cy + this.yr) * 24.0 - this.hei * 0.5) {
                ang = null;
            } else {
                var aTarget3: Entity = this.aTarget;
                var var77: Float = (aTarget3 == null ? 0.0 : Math.atan2((aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget3.cx + aTarget3.xr) * 24.0 - (this.cx + this.xr) * 24.0));
                var aTarget4: Entity = this.aTarget;
                var var119 = aTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1);
                var var134: Float = (var119 == 1 ? 0.0 : 3.14);
                var var135: Float = var77;
                while (var135 < -3.141592653589793) {
                    var135 += 6.283185307179586;
                }
                while (var135 > 3.141592653589793) {
                    var135 -= 6.283185307179586;
                }
                var var142: Float = var134;
                while (var142 < -3.141592653589793) {
                    var142 += 6.283185307179586;
                }
                while (var142 > 3.141592653589793) {
                    var142 -= 6.283185307179586;
                }
                var var148: Float = var135 - var142;
                while (var148 < -3.141592653589793) {
                    var148 += 6.283185307179586;
                }
                while (var148 > 3.141592653589793) {
                    var148 -= 6.283185307179586;
                }
                if ((var148 < 0.0 ? -var148 : var148) < this.distAngMax) {
                    ang = var77;
                } else {
                    ang = null;
                }
            }
            if (ang == null) {
                this.shoot.interrupt();
            }
            this.shootAng = ang;
            var play2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
            }
            play2.onEnd(() -> this.setAtkLoadAngle(lastAngle));
            this.shoot.playChargeSfx(null, null);
            announced = false;
        };
        this.shoot.dynOnCharging = function(rtLiftedArg0: Float): Void {
            var var6: Bool = announced;
            if (!var6) {
                var aTarget2: Entity = this.aTarget;
                var var31 = aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1);
                var var44: Int = (var31 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var44) {
                    this.onDirChange(var44);
                }
                this.dir = var44;
                var aTarget5: Entity = this.aTarget;
                var ang: Null<Float>;
                if ((aTarget5.cy + aTarget5.yr) * 24.0 - aTarget5.hei * 0.5 < (this.cy + this.yr) * 24.0 - this.hei * 0.5) {
                    ang = null;
                } else {
                    var aTarget3: Entity = this.aTarget;
                    var var76: Float = (aTarget3 == null ? 0.0 : Math.atan2((aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget3.cx + aTarget3.xr) * 24.0 - (this.cx + this.xr) * 24.0));
                    var aTarget4: Entity = this.aTarget;
                    var var118 = aTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1);
                    var var133: Float = (var118 == 1 ? 0.0 : 3.14);
                    var var134: Float = var76;
                    while (var134 < -3.141592653589793) {
                        var134 += 6.283185307179586;
                    }
                    while (var134 > 3.141592653589793) {
                        var134 -= 6.283185307179586;
                    }
                    var var141: Float = var133;
                    while (var141 < -3.141592653589793) {
                        var141 += 6.283185307179586;
                    }
                    while (var141 > 3.141592653589793) {
                        var141 -= 6.283185307179586;
                    }
                    var var147: Float = var134 - var141;
                    while (var147 < -3.141592653589793) {
                        var147 += 6.283185307179586;
                    }
                    while (var147 > 3.141592653589793) {
                        var147 -= 6.283185307179586;
                    }
                    if ((var147 < 0.0 ? -var147 : var147) < this.distAngMax) {
                        ang = var76;
                    } else {
                        ang = null;
                    }
                }
                this.shootAng = (ang != null ? ang : this.shootAng);
                var shoot2: tool.skill.OldMobSkill = this.shoot;
                var var161: Float = (shoot2.chargeF > 0.0 ? shoot2.framesToSec(shoot2.chargeF) : 0.0);
                var timeBeforeAnnouce: Float = var161 - 0.32;
                var ratio: Float = 1.0 - timeBeforeAnnouce / totalTimeBeforeAnnouce;
                var shootAng2: Float = cast(this.shootAng, Float);
                lastAngle = shootAng2 + (lastAngle - shootAng2) * ratio;
                this.setAtkLoadAngle(cast(this.shootAng, Float));
            }
        };
        this.shoot.dynOnAnnounce = () -> {
            var ang: Null<Float>;
            var var200: Float;
            announced = true;
            var aTarget2: Entity = this.aTarget;
            var var30 = aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1);
            var var43: Int = (var30 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var43) {
                this.onDirChange(var43);
            }
            this.dir = var43;
            var aTarget5: Entity = this.aTarget;
            if ((aTarget5.cy + aTarget5.yr) * 24.0 - aTarget5.hei * 0.5 < (this.cy + this.yr) * 24.0 - this.hei * 0.5) {
                ang = null;
            } else {
                var aTarget3: Entity = this.aTarget;
                var var75: Float;
                if (aTarget3 == null) {
                    var75 = 0.0;
                } else {
                    var75 = Math.atan2((aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget3.cx + aTarget3.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                }
                var aTarget4: Entity = this.aTarget;
                var var117 = aTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1);
                var var132: Float = (var117 == 1 ? 0.0 : 3.14);
                var var133: Float = var75;
                while (var133 < -3.141592653589793) {
                    var133 += 6.283185307179586;
                }
                while (var133 > 3.141592653589793) {
                    var133 -= 6.283185307179586;
                }
                var var140: Float = var132;
                while (var140 < -3.141592653589793) {
                    var140 += 6.283185307179586;
                }
                while (var140 > 3.141592653589793) {
                    var140 -= 6.283185307179586;
                }
                var var146: Float = var133 - var140;
                while (var146 < -3.141592653589793) {
                    var146 += 6.283185307179586;
                }
                while (var146 > 3.141592653589793) {
                    var146 -= 6.283185307179586;
                }
                if ((var146 < 0.0 ? -var146 : var146) < this.distAngMax) {
                    ang = var75;
                } else {
                    ang = null;
                }
            }
            this.shootAng = (ang != null ? ang : this.shootAng);
            this.setAtkLoadAngle(cast(this.shootAng, Float));
            var fx2: Fx = this._level.fx;
            var shootX: Float = this.get_shootX();
            var shootY: Float = this.get_shootY();
            var shootAng2: Null<Float> = this.shootAng;
            var aTarget6: Entity = this.aTarget;
            var var169: Float;
            if (aTarget6 == null) {
                var169 = 99999.0;
            } else {
                var var171: Float;
                if (aTarget6 == null) {
                    var171 = 99999.0;
                } else {
                    var rpHalf = 0.020833333333333332;
                    var var183: Float = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                    var200 = this.cy + this.yr - rpHalf * this.hei - (aTarget6.cy + aTarget6.yr - rpHalf * aTarget6.hei);
                    var171 = var183 * var183 + var200 * var200;
                }
                var169 = Math.sqrt(var171);
            }
            fx2.linePreview(shootX, shootY, cast(shootAng2, Float), 24.0 * (var169 < 10.0 ? var169 : 10.0), 0.3, 16770433, null);
            return;
        };
        this.shoot.dynOnAttackAnim = function() {
            this.lookAt(this.aTarget);
            this.setAtkAngle(cast(this.shootAng, Float));
        };
        this.shoot.dynOnExecute = (this_) -> {
            var pivot2: SpritePivot;
            var var31: LibGroup;
            var var88: LibGroup;
            var var36: FrameData;
            this.shoot.playReleaseSfx(null, null);
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
            var var60: Null<Float> = inf.props.speed;
            if (var60 == null) {
                var60 = 1.0;
            }
            var b: en.Bullet = new en.Bullet(this, a, cast(this.shootAng, Float), var60, "smallArrow");
            b.init();
            var color: Int = 2489600;
            var bSpr: HSprite = b.spr;
            bSpr.set(null, "blowdart");
            var bSpr2: HSprite = b.spr;
            bSpr2.posChanged = true;
            bSpr2.scaleX *= 5.0;
            bSpr2.posChanged = true;
            bSpr2.scaleY *= 5.0;
            this._level.fx.playAnimOld("shot", (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, this.dir, null, null, null);
            b.maxDist = (cast 11) * 1.5 * 24.0;
            b.tail = en.BulletTail.Line(color, 1.0, null);
            var var163: Null<Float> = cast 2;
            if (var163 == null) {
                var163 = 1.0;
            }
            b.removeAllLights(true);
            b.createLight(color, 1.2 * cast(var163, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
            var bSpr3: HSprite = b.spr;
            bSpr3.posChanged = true;
            bSpr3.scaleX = 1.0;
            bSpr3.posChanged = true;
            bSpr3.scaleY = 1.0;
            b.ignoreOneWays = true;
            this._level.fx.shoot(this.get_shootX(), this.get_shootY(), cast(this.shootAng, Float), color);
            this.spr.get_anim().stopWithStateAnims();
            return;
        };
        this.shoot.canUseOn = function(e: Entity): Bool {
            var var9: Null<Float>;
            var firstTarget = this.aTarget;
            if ((firstTarget.cy + firstTarget.yr) * 24.0 - firstTarget.hei * 0.5 < (this.cy + this.yr) * 24.0 - this.hei * 0.5) {
                var9 = null;
            } else {
                var arg0ATarget: Entity = this.aTarget;
                var var80: Float;
                if (arg0ATarget == null) {
                    var80 = 0.0;
                } else {
                    var80 = Math.atan2((arg0ATarget.cy + arg0ATarget.yr) * 24.0 - arg0ATarget.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (arg0ATarget.cx + arg0ATarget.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                }
                var arg0ATarget2: Entity = this.aTarget;
                var var115: Int;
                if (arg0ATarget2 == null) {
                    var115 = this.dir;
                } else {
                    var115 = (this.cx+this.xr)*24.0 > (arg0ATarget2.cx+arg0ATarget2.xr)*24.0 ? -1 : 1;
                }
                var var127: Float = (var115 == 1 ? 0.0 : 3.14);
                var var128: Float = var80;
                while (var128 < -3.141592653589793) {
                    var128 += 6.283185307179586;
                }
                while (var128 > 3.141592653589793) {
                    var128 -= 6.283185307179586;
                }
                var var135: Float = var127;
                while (var135 < -3.141592653589793) {
                    var135 += 6.283185307179586;
                }
                while (var135 > 3.141592653589793) {
                    var135 -= 6.283185307179586;
                }
                var var141: Float = var128 - var135;
                while (var141 < -3.141592653589793) {
                    var141 += 6.283185307179586;
                }
                while (var141 > 3.141592653589793) {
                    var141 -= 6.283185307179586;
                }
                if ((var141 < 0.0 ? -var141 : var141) < this.distAngMax) {
                    var9 = var80;
                } else {
                    var9 = null;
                }
            }
            this.shootAng = var9;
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
            var var1: Array<Entity> = ([] : Array<Entity>);
            for (var8 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 18300) : Array<en.mob.Blowgunner>)) {
                var1.push(var8);
            }
            return var1;
        };
        this.teleJump.chooseDestination = this.getJumpingSpot;
        var teleJump2: tool.skill.mobSkill.TeleJump = this.teleJump;
        var var32: (Void -> tool.CPoint) = function(): tool.CPoint {
            return this.aimingSpot = null;
        };
        var var67: (Void -> Void);
        var67 = var32;
        teleJump2.onExecuteSucceed = var67;
        this.teleJump.onJumpEnd = this.onJumpEnd;
        this.teleJumpInf = super.getOldSkillInfos("teleportJump");
    }

    public override function canBeHitBy(by: Entity): Bool {
        return super.canBeHitBy(by);
    }

    public override function inDetectArea(e: Entity): Bool {
        var var3: Float;
        if (e == null) {
            var3 = 99999.0;
        } else {
            var var61: Float;
            if (e == null) {
                var61 = 99999.0;
            } else {
                var var67: Float;
                var67 = this.cx + this.xr - (e.cx + e.xr);
                var var80: Float;
                var80 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                var61 = var67 * var67 + var80 * var80;
            }
            var3 = Math.sqrt(var61);
        }
        {
        var var107: Bool;
        if ((cast 15) * (this.affects[33].length > 0 ? 0.5 : 1.0) >= var3) {
            var var16: LevelMap;
            var16 = (this._level == null ? null : this._level.map);
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            var107 = !(var16.hasColl(eCx, eCy));
        } else {
            var107 = false;
        }
        var var25: Null<Int>;
        var var2: Entity;
        var var28: Bool;
        if (var107) {
            var25 = null;
            var2 = this;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                var var111: LevelMap;
                var111 = (this._level == null ? null : this._level.map);
                var eCx2: Int;
                eCx2 = e.cx;
                var eCy2: Int;
                eCy2 = e.cy;
                var28 = var111.hasColl(eCx2, eCy2);
            } else {
                var28 = false;
            }
        if (var28) {
            if (!super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>))) {
                return super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            }
            return true;
        }
        var var152: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var var165: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var var174: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var var187: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (var25 != null) {
            var var188: Int = var152;
            var var31: Int = var165;
            var var32: Int = var174;
            var var33: Int = var187;
            var var190: LevelMap;
            var190 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
            var var21: LevelMap;
            var var39: Bool;
            if (!(var152 >= 0 && var152 < var190.wid && var165 >= 0 && var165 < var190.hei) || var190.hasColl(var152, var165) && var190.collisions[var152 + var165 * var190.wid] & 4 == 0) {
                var21 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                var39 = var152 >= 0 && var152 < var21.wid && var165 >= 0 && var165 < var21.hei && (var21.collisions[var152 + var165 * var21.wid] & 8 != 0 && (!(var21.hasColl(var152, var165 + 1)) || ({ var probeY: Int = var165 - 1; var152 >= 0 && var152 < var21.wid && probeY >= 0 && probeY < var21.hei && var21.collisions[var152 + probeY * var21.wid] & 512 != 0; })));
            } else {
                var39 = true;
            }
            var var41: Bool;
            if (!var39) {
                var var276: LevelMap;
                var276 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                var var278: Int;
                var278 = cast(var25, Int);
                var var281: Int;
                var281 = var152 + var165 * var276.wid;
                if (var281 >= var276.fastSpots.length) {
                    var41 = false;
                } else {
                    var var42: SpotFlags;
                    var42 = var276.fastSpots[var281];
                    if (var42 != null && (var278 > 31 ? var42.high : var42.low) & 1 << var278 != 0) { var41 = true; } else { var41 = false; }
                }
            } else {
                var41 = true;
            }
            var var405: Bool;
            if (var41) {
                var var295: LevelMap;
                var295 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                var var37: LevelMap;
                var var43: Bool;
                if (!(var174 >= 0 && var174 < var295.wid && var187 >= 0 && var187 < var295.hei) || var295.hasColl(var174, var187) && var295.collisions[var174 + var187 * var295.wid] & 4 == 0) {
                    var37 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var43 = var174 >= 0 && var174 < var37.wid && var187 >= 0 && var187 < var37.hei && (var37.collisions[var174 + var187 * var37.wid] & 8 != 0 && (!(var37.hasColl(var174, var187 + 1)) || ({ var probeY: Int = var187 - 1; var174 >= 0 && var174 < var37.wid && probeY >= 0 && probeY < var37.hei && var37.collisions[var174 + probeY * var37.wid] & 512 != 0; })));
                } else {
                    var43 = true;
                }
                var var44: Bool;
                if (!var43) {
                    var var386: LevelMap;
                    var386 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var var388: Int;
                    var388 = cast(var25, Int);
                    var var391: Int;
                    var391 = var174 + var187 * var386.wid;
                    if (var391 >= var386.fastSpots.length) {
                        var44 = false;
                    } else {
                        var var396: SpotFlags;
                        var396 = var386.fastSpots[var391];
                        if (var396 != null && (var388 > 31 ? var396.high : var396.low) & 1 << var388 != 0) { var44 = true; } else { var44 = false; }
                    }
                } else {
                    var44 = true;
                }
                var405 = !var44;
            } else {
                var405 = true;
            }
            if (var405) {
                return false;
            }
            var var408: Int = var187 - var165;
            var var409: Int = var174 - var152;
            var var411: Int = (var408 < 0 ? -var408 : var408);
            var var413: Int = (var409 < 0 ? -var409 : var409);
            var var414: Bool = var411 > var413;
            if (var414) {
                var188 = var165;
                var31 = var152;
                var32 = var187;
                var33 = var174;
            }
            if (var32 < var188) {
                var var415: Int;
                var415 = var188;
                var188 = var32;
                var32 = var415;
                var var416: Int;
                var416 = var31;
                var31 = var33;
                var33 = var416;
            }
            var var417: Int = var32 - var188;
            var var418: Int = var33 - var31;
            var var420T: Int = (var418 < 0 ? -var418 : var418);
            var var420: Int = Math.floor(var420T);
            var var424: Int = Math.floor(var417 / 2.0);
            var var48: Int = var31;
            var var49: Int = (var31 < var33 ? 1 : -1);
            var var425: Bool = true;
            if (var414) {
                for (var426 in var188...var32 + 1) {
                    var var428: LevelMap;
                    var428 = (var2._level == null ? null : var2._level.map);
                    var var461: LevelMap;
                    var var57: Bool;
                    if (!(var48 >= 0 && var48 < var428.wid && var426 >= 0 && var426 < var428.hei) || var428.hasColl(var48, var426) && var428.collisions[var48 + var426 * var428.wid] & 4 == 0) {
                        var461 = (var2._level == null ? null : var2._level.map);
                        var57 = var48 >= 0 && var48 < var461.wid && var426 >= 0 && var426 < var461.hei && (var461.collisions[var48 + var426 * var461.wid] & 8 != 0 && (!(var461.hasColl(var48, var426 + 1)) || ({ var probeY: Int = var426 - 1; var48 >= 0 && var48 < var461.wid && probeY >= 0 && probeY < var461.hei && var461.collisions[var48 + probeY * var461.wid] & 512 != 0; })));
                    } else {
                            var57 = true;
                        }
                    var var59: Bool;
                    if (!var57) {
                        var var515: LevelMap;
                        var515 = (var2._level == null ? null : var2._level.map);
                        var var517: Int;
                        var517 = cast(var25, Int);
                        var wid4: Int;
                        var var520: Int;
                        var520 = var48 + var426 * var515.wid;
                        if (var520 >= var515.fastSpots.length) {
                            var59 = false;
                        } else {
                            var var525: SpotFlags;
                            var525 = var515.fastSpots[var520];
                            if (var525 != null && (var517 > 31 ? var525.high : var525.low) & 1 << var517 != 0) { var59 = true; } else { var59 = false; }
                        }
                    } else {
                        var59 = true;
                    }
                    if (!var59) {
                        var425 = false;
                        break;
                    }
                    var var535: Int;
                    var535 = var424 - var420;
                    var424 = var535;
                    if (var535 < 0) {
                        var48 += var49;
                        var424 += var417;
                    }
                }
            } else {
                for (var542 in var188...var32 + 1) {
                    var var544: LevelMap;
                    var544 = (var2._level == null ? null : var2._level.map);
                    var var580: LevelMap;
                    var var635: Bool;
                    if (!(var542 >= 0 && var542 < var544.wid && var48 >= 0 && var48 < var544.hei) || var544.hasColl(var542, var48) && var544.collisions[var542 + var48 * var544.wid] & 4 == 0) {
                        var580 = (var2._level == null ? null : var2._level.map);
                        var635 = var542 >= 0 && var542 < var580.wid && var48 >= 0 && var48 < var580.hei && (var580.collisions[var542 + var48 * var580.wid] & 8 != 0 && (!(var580.hasColl(var542, var48 + 1)) || ({ var probeY: Int = var48 - 1; var542 >= 0 && var542 < var580.wid && probeY >= 0 && probeY < var580.hei && var580.collisions[var542 + probeY * var580.wid] & 512 != 0; })));
                    } else {
                            var635 = true;
                        }
                    var var645: Bool;
                    if (!var635) {
                        var var637: LevelMap;
                        if (var2._level == null) {
                            var637 = null;
                        } else {
                            var637 = var2._level.map;
                        }
                        var var639: Int;
                        var639 = cast(var25, Int);
                        var wid7: Int;
                        var var642: Int;
                        var642 = var542 + var48 * var637.wid;
                        if (var642 >= var637.fastSpots.length) {
                            var645 = false;
                        } else {
                            var var648: SpotFlags;
                            var648 = var637.fastSpots[var642];
                            if (var648 != null && (var639 > 31 ? var648.high : var648.low) & 1 << var639 != 0) { var645 = true; } else { var645 = false; }
                        }
                    } else {
                        var645 = true;
                    }
                    if (!var645) {
                        var425 = false;
                        break;
                    }
                    var var658: Int;
                    var658 = var424 - var420;
                    var424 = var658;
                    if (var658 < 0) {
                        var48 += var49;
                        var424 += var417;
                    }
                }
            }
            return var425;
        }
        var var662: Int = var152;
        var var663: Int = var165;
        var var664: Int = var174;
        var var665: Int = var187;
        var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool) = this.isPositionEmptyWithoutOneWay;
        var var670: Int;
        var var672: Int;
        if (!(isPositionEmptyWithoutOneWay2(var152, var165) && isPositionEmptyWithoutOneWay2(var174, var187))) {
            return false;
        } else {
            var var669: Int = var187 - var165;
            var670 = var174 - var152;
            var672 = (var669 < 0 ? -var669 : var669);
        }
        var var674: Int = (var670 < 0 ? -var670 : var670);
        var var675: Bool = var672 > var674;
        if (var675) {
            var662 = var165;
            var663 = var152;
            var664 = var187;
            var665 = var174;
        }
        if (var664 < var662) {
            var var676: Int = var662;
            var662 = var664;
            var664 = var676;
            var var677: Int = var663;
            var663 = var665;
            var665 = var677;
        }
        var var678: Int = var664 - var662;
        var var679: Int = var665 - var663;
        var var683T: Int = (var679 < 0 ? -var679 : var679);
        var var683: Int = Math.floor(var683T);
        var var687: Int = Math.floor(var678 / 2.0);
        var var688: Int = var663;
        var var689: Int = (var663 < var665 ? 1 : -1);
        var var690: Bool = true;
        if (var675) {
            for (var694 in var662...var664 + 1) {
                if (!isPositionEmptyWithoutOneWay2(var688, var694)) {
                    var690 = false;
                    break;
                }
                var var697: Int;
                var697 = var687 - var683;
                var687 = var697;
                if (var697 < 0) {
                    var688 += var689;
                    var687 += var678;
                }
            }
        } else {
            for (var704 in var662...var664 + 1) {
                if (!isPositionEmptyWithoutOneWay2(var704, var688)) {
                    var690 = false;
                    break;
                }
                var var707: Int;
                var707 = var687 - var683;
                var687 = var707;
                if (var707 < 0) {
                    var688 += var689;
                    var687 += var678;
                }
            }
        }
        return var690;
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
        var pickFlag0: Bool = false;
        var pickLimit: Null<Int> = null;
        super.setPosPixel(this.jumpData.jumpTo.x, this.jumpData.jumpTo.y);
        this.teleJump.playHitSfx(null, null);
        var var88: Float = 0.15 * this.dir;
        if (this.life > 0 && !this.destroyed) {
            var var90: Int = (var88 > 0.0 ? 1 : -1);
            var var98: Float = 0.5 + (this.dx + this.bdx + (var88 < 0.0 ? -var88 : var88)) * 5.0;
            var var100: Float;
            if (super.get_pf() == null) {
                var100 = 0.0;
            } else {
                var var104: Float;
                var104 = this.cx + this.xr;
                var var106: Int;
                if (var90 == -1) {
                    var106 = super.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = super.get_pf();
                    var106 = pf.left + pf.wid - 1 + 1;
                }
                var var113: Float;
                var113 = var104 - var106;
                var100 = (var113 < 0.0 ? -var113 : var113);
            }
            if (var98 < var100) {
                super.bump(var88, 0.0, true);
            }
        }
        this.abortTelejump();
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(65011712, this.teleJumpInf.lockAiAfter * this.cd.baseFps, false);
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var var139: tool.Team = this._team;
            e = var139.opponentsIterator.reset(var139);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var var38: Bool;
            if (e1.canBeHitBy(this)) {
                var var145: Float;
                if (e1 == null) {
                    var145 = 99999.0;
                } else {
                    var var147: Float;
                    if (e1 == null) {
                        var147 = 99999.0;
                    } else {
                        var cx2: Int;
                        cx2 = this.cx;
                        var cx3: Float;
                        cx3 = this.cx;
                        var xr2: Float;
                        xr2 = this.xr;
                        var var152: Float;
                        var152 = cx3 + this.xr;
                        var e1Cx: Int;
                        e1Cx = e1.cx;
                        var e1Cx2: Float;
                        e1Cx2 = e1.cx;
                        var e1Xr: Float;
                        e1Xr = e1.xr;
                        var var157: Float;
                        var157 = var152 - (e1Cx2 + e1.xr);
                        var cy2: Int;
                        cy2 = this.cy;
                        var cy3: Float;
                        cy3 = this.cy;
                        var yr2: Float;
                        yr2 = this.yr;
                        var var161: Float;
                        var161 = cy3 + this.yr;
                        var hei2: Float;
                        hei2 = this.hei;
                        var var164: Float;
                        var164 = var161 - 0.020833333333333332 * this.hei;
                        var e1Cy: Int;
                        e1Cy = e1.cy;
                        var e1Cy2: Float;
                        e1Cy2 = e1.cy;
                        var e1Yr: Float;
                        e1Yr = e1.yr;
                        var var168: Float;
                        var168 = e1Cy2 + e1.yr;
                        var e1Hei: Float;
                        e1Hei = e1.hei;
                        var var171: Float;
                        var171 = var164 - (var168 - 0.020833333333333332 * e1.hei);
                        var147 = var157 * var157 + var171 * var171;
                    }
                    var145 = Math.sqrt(var147);
                }
                var38 = var145 <= 4.0;
            } else {
                var38 = false;
            }
            var var208: Bool;
            if (var38) {
                var var45: Bool;
                if (!Std.is(e1, en.inter.Door) && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    var45 = false;
                } else {
                    var var43: LevelMap = (this._level == null ? null : this._level.map);
                    var e1Cx3: Int;
                    e1Cx3 = e1.cx;
                    var e1Cy3: Int;
                    e1Cy3 = e1.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < var43.wid && e1Cy3 >= 0 && e1Cy3 < var43.hei) {
                        var wid2: Int;
                        wid2 = var43.wid;
                        var45 = var43.collisions[e1Cx3 + e1Cy3 * var43.wid] & 1 != 0;
                    } else {
                        var45 = true;
                    }
                }
                if (var45) {
                    var e1Cx4: Int;
                    e1Cx4 = e1.cx;
                    var var197: Int;
                    var197 = e1.cx - 1;
                    var e1Cy4: Int;
                    e1Cy4 = e1.cy;
                    var208 = super.sightCheckCase(var197, e1.cy, (null : Null<Int>)) || super.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                } else {
                    var cx4: Int;
                    cx4 = this.cx;
                    var cx5: Float;
                    cx5 = this.cx;
                    var xr3: Float;
                    xr3 = this.xr;
                    var var217: Int;
                    var217 = Std.int((cx5 + this.xr) * 24.0 / 24.0);
                    var cy4: Int;
                    cy4 = this.cy;
                    var cy5: Float;
                    cy5 = this.cy;
                    var yr3: Float;
                    yr3 = this.yr;
                    var var223: Float;
                    var223 = (cy5 + this.yr) * 24.0;
                    var hei3: Float;
                    hei3 = this.hei;
                    var var230: Int;
                    var230 = Std.int((var223 - this.hei * 0.5) / 24.0);
                    var e1Cx5: Int;
                    e1Cx5 = e1.cx;
                    var e1Cx6: Float;
                    e1Cx6 = e1.cx;
                    var e1Xr2: Float;
                    e1Xr2 = e1.xr;
                    var var239: Int;
                    var239 = Std.int((e1Cx6 + e1.xr) * 24.0 / 24.0);
                    var e1Cy5: Int;
                    e1Cy5 = e1.cy;
                    var e1Cy6: Float;
                    e1Cy6 = e1.cy;
                    var e1Yr2: Float;
                    e1Yr2 = e1.yr;
                    var var245: Float;
                    var245 = (e1Cy6 + e1.yr) * 24.0;
                    var e1Hei2: Float;
                    e1Hei2 = e1.hei;
                    var var252: Int;
                    var252 = Std.int((var245 - e1.hei * 0.5) / 24.0);
                    if (pickLimit != null) {
                        var var253: Int;
                        var253 = var217;
                        var var52: Int;
                        var52 = var230;
                        var var53: Int;
                        var53 = var239;
                        var var54: Int;
                        var54 = var252;
                        var var255: LevelMap = (this._level == null ? null : this._level.map);
                        var var46: LevelMap;
                        var var60: Bool;
                        if (var217 >= 0 && var217 < var255.wid && var230 >= 0 && var230 < var255.hei) {
                            var var274: Bool;
                            if (var217 >= 0 && var217 < var255.wid && var230 >= 0 && var230 < var255.hei) {
                                var wid3: Int;
                                wid3 = var255.wid;
                                var274 = var255.collisions[var217 + var230 * var255.wid] & 1 != 0;
                            } else {
                                var274 = true;
                            }
                            if (var274) {
                                var wid5: Int;
                                wid5 = var255.wid;
                                if (var255.collisions[var217 + var230 * var255.wid] & 4 == 0) {
                                    if (pickFlag0) {
                                        if (this._level == null) {
                                            var46 = null;
                                        } else {
                                            var46 = this._level.map;
                                        }
                                        if ((var217 >= 0 && var217 < var46.wid && var230 >= 0 && var230 < var46.hei) && (var46.collisions[var217 + var230 * var46.wid] & 8 != 0)) {
                                            if (var46.hasColl(var217, var230 + 1)) {
                                                var60 = ({ var probeY: Int = var230 - 1; var217 >= 0 && var217 < var46.wid && probeY >= 0 && probeY < var46.hei && var46.collisions[var217 + probeY * var46.wid] & 512 != 0; });
                                            } else {
                                                var60 = true;
                                            }
                                        } else {
                                            var60 = false;
                                        }
                                    } else {
                                        var60 = false;
                                    }
                                } else {
                                    var60 = true;
                                }
                            } else {
                                var60 = true;
                            }
                        } else {
                            if (pickFlag0) {
                                if (this._level == null) {
                                    var46 = null;
                                } else {
                                    var46 = this._level.map;
                                }
                                if ((var217 >= 0 && var217 < var46.wid && var230 >= 0 && var230 < var46.hei) && (var46.collisions[var217 + var230 * var46.wid] & 8 != 0)) {
                                    if (var46.hasColl(var217, var230 + 1)) {
                                        var60 = ({ var probeY: Int = var230 - 1; var217 >= 0 && var217 < var46.wid && probeY >= 0 && probeY < var46.hei && var46.collisions[var217 + probeY * var46.wid] & 512 != 0; });
                                    } else {
                                        var60 = true;
                                    }
                                } else {
                                    var60 = false;
                                }
                            } else {
                                var60 = false;
                            }
                        }
                        var var62: Bool;
                        if (!var60) {
                            var var341: LevelMap = (this._level == null ? null : this._level.map);
                            var var343: Int;
                            var343 = cast(pickLimit, Int);
                            var wid6: Int;
                            wid6 = var341.wid;
                            var var346: Int;
                            var346 = var217 + var230 * var341.wid;
                            if (var346 >= var341.fastSpots.length) {
                                var62 = false;
                            } else {
                                var var63: SpotFlags;
                                var63 = var341.fastSpots[var346];
                                if (var63 != null && (var343 > 31 ? var63.high : var63.low) & 1 << var343 != 0) { var62 = true; } else { var62 = false; }
                            }
                        } else {
                            var62 = true;
                        }
                        var var469: Bool;
                        if (var62) {
                            var var359: LevelMap = (this._level == null ? null : this._level.map);
                            var var58: LevelMap;
                            var var65: Bool;
                            if (var239 >= 0 && var239 < var359.wid && var252 >= 0 && var252 < var359.hei) {
                                var var381: Bool;
                                if (var239 >= 0 && var239 < var359.wid && var252 >= 0 && var252 < var359.hei) {
                                    var wid7: Int;
                                    wid7 = var359.wid;
                                    var381 = var359.collisions[var239 + var252 * var359.wid] & 1 != 0;
                                } else {
                                    var381 = true;
                                }
                                if (var381) {
                                    var wid8: Int;
                                    wid8 = var359.wid;
                                    if (var359.collisions[var239 + var252 * var359.wid] & 4 == 0) {
                                        if (pickFlag0) {
                                            if (this._level == null) {
                                                var58 = null;
                                            } else {
                                                var58 = this._level.map;
                                            }
                                            if ((var239 >= 0 && var239 < var58.wid && var252 >= 0 && var252 < var58.hei) && (var58.collisions[var239 + var252 * var58.wid] & 8 != 0)) {
                                                if (var58.hasColl(var239, var252 + 1)) {
                                                    var65 = ({ var probeY: Int = var252 - 1; var239 >= 0 && var239 < var58.wid && probeY >= 0 && probeY < var58.hei && var58.collisions[var239 + probeY * var58.wid] & 512 != 0; });
                                                } else {
                                                    var65 = true;
                                                }
                                            } else {
                                                var65 = false;
                                            }
                                        } else {
                                            var65 = false;
                                        }
                                    } else {
                                        var65 = true;
                                    }
                                } else {
                                    var65 = true;
                                }
                            } else {
                                if (pickFlag0) {
                                    if (this._level == null) {
                                        var58 = null;
                                    } else {
                                        var58 = this._level.map;
                                    }
                                    if ((var239 >= 0 && var239 < var58.wid && var252 >= 0 && var252 < var58.hei) && (var58.collisions[var239 + var252 * var58.wid] & 8 != 0)) {
                                        if (var58.hasColl(var239, var252 + 1)) {
                                            var65 = ({ var probeY: Int = var252 - 1; var239 >= 0 && var239 < var58.wid && probeY >= 0 && probeY < var58.hei && var58.collisions[var239 + probeY * var58.wid] & 512 != 0; });
                                        } else {
                                            var65 = true;
                                        }
                                    } else {
                                        var65 = false;
                                    }
                                } else {
                                    var65 = false;
                                }
                            }
                            var var66: Bool;
                            if (!var65) {
                                var var450: LevelMap = (this._level == null ? null : this._level.map);
                                var var452: Int;
                                var452 = cast(pickLimit, Int);
                                var wid9: Int;
                                wid9 = var450.wid;
                                var var455: Int;
                                var455 = var239 + var252 * var450.wid;
                                if (var455 >= var450.fastSpots.length) {
                                    var66 = false;
                                } else {
                                    var var460: SpotFlags;
                                    var460 = var450.fastSpots[var455];
                                    if (var460 != null && (var452 > 31 ? var460.high : var460.low) & 1 << var452 != 0) { var66 = true; } else { var66 = false; }
                                }
                            } else {
                                var66 = true;
                            }
                            var469 = !var66;
                        } else {
                            var469 = true;
                        }
                        if (var469) {
                            var208 = false;
                        } else {
                            var var472: Int;
                            var472 = var252 - var230;
                            var var473: Int;
                            var473 = var239 - var217;
                            var var475: Int;
                            var475 = (var472 < 0 ? -var472 : var472);
                            var var477: Int;
                            var477 = (var473 < 0 ? -var473 : var473);
                            var var478: Bool;
                            var478 = var475 > var477;
                            if (var478) {
                                var253 = var230;
                                var52 = var217;
                                var53 = var252;
                                var54 = var239;
                            }
                            if (var53 < var253) {
                                var var479: Int;
                                var479 = var253;
                                var253 = var53;
                                var53 = var479;
                                var var480: Int;
                                var480 = var52;
                                var52 = var54;
                                var54 = var480;
                            }
                            var var481: Int;
                            var481 = var53 - var253;
                            var var482: Int;
                            var482 = var54 - var52;
                            var var484: Int;
                            var var484T: Int = (var482 < 0 ? -var482 : var482);
                            var484 = Math.floor(var484T);
                            var var488: Int;
                            var488 = Math.floor(var481 / 2.0);
                            var var70: Int;
                            var70 = var52;
                            var var71: Int;
                            var71 = (var52 < var54 ? 1 : -1);
                            var var489: Bool;
                            var489 = true;
                            if (var478) {
                                var var73: Int;
                                var73 = var53 + 1;
                                for (var490 in var253...var73) {
                                    var var492: LevelMap = (this._level == null ? null : this._level.map);
                                    var var525: LevelMap;
                                    var var79: Bool;
                                    if (var70 >= 0 && var70 < var492.wid && var490 >= 0 && var490 < var492.hei) {
                                        var var511: Bool;
                                        if (var70 >= 0 && var70 < var492.wid && var490 >= 0 && var490 < var492.hei) {
                                            var wid4: Int;
                                            wid4 = var492.wid;
                                            var511 = var492.collisions[var70 + var490 * var492.wid] & 1 != 0;
                                        } else {
                                            var511 = true;
                                        }
                                        if (var511) {
                                            var wid10: Int;
                                            wid10 = var492.wid;
                                            if (var492.collisions[var70 + var490 * var492.wid] & 4 == 0) {
                                                if (pickFlag0) {
                                                    if (this._level == null) {
                                                        var525 = null;
                                                    } else {
                                                        var525 = this._level.map;
                                                    }
                                                    if ((var70 >= 0 && var70 < var525.wid && var490 >= 0 && var490 < var525.hei) && (var525.collisions[var70 + var490 * var525.wid] & 8 != 0)) {
                                                        if (var525.hasColl(var70, var490 + 1)) {
                                                            var79 = ({ var probeY: Int = var490 - 1; var70 >= 0 && var70 < var525.wid && probeY >= 0 && probeY < var525.hei && var525.collisions[var70 + probeY * var525.wid] & 512 != 0; });
                                                        } else {
                                                            var79 = true;
                                                        }
                                                    } else {
                                                        var79 = false;
                                                    }
                                                } else {
                                                    var79 = false;
                                                }
                                            } else {
                                                var79 = true;
                                            }
                                        } else {
                                            var79 = true;
                                        }
                                    } else {
                                        if (pickFlag0) {
                                            if (this._level == null) {
                                                var525 = null;
                                            } else {
                                                var525 = this._level.map;
                                            }
                                            if ((var70 >= 0 && var70 < var525.wid && var490 >= 0 && var490 < var525.hei) && (var525.collisions[var70 + var490 * var525.wid] & 8 != 0)) {
                                                if (var525.hasColl(var70, var490 + 1)) {
                                                    var79 = ({ var probeY: Int = var490 - 1; var70 >= 0 && var70 < var525.wid && probeY >= 0 && probeY < var525.hei && var525.collisions[var70 + probeY * var525.wid] & 512 != 0; });
                                                } else {
                                                    var79 = true;
                                                }
                                            } else {
                                                var79 = false;
                                            }
                                        } else {
                                            var79 = false;
                                        }
                                    }
                                    var var81: Bool;
                                    if (!var79) {
                                        var var579: LevelMap = (this._level == null ? null : this._level.map);
                                        var var581: Int;
                                        var581 = cast(pickLimit, Int);
                                        var wid11: Int;
                                        wid11 = var579.wid;
                                        var var584: Int;
                                        var584 = var70 + var490 * var579.wid;
                                        if (var584 >= var579.fastSpots.length) {
                                            var81 = false;
                                        } else {
                                            var var589: SpotFlags;
                                            var589 = var579.fastSpots[var584];
                                            if (var589 != null && (var581 > 31 ? var589.high : var589.low) & 1 << var581 != 0) { var81 = true; } else { var81 = false; }
                                        }
                                    } else {
                                        var81 = true;
                                    }
                                    if (!var81) {
                                        var489 = false;
                                        break;
                                    }
                                    var var599: Int;
                                    var599 = var488 - var484;
                                    var488 = var599;
                                    if (var599 < 0) {
                                        var70 += var71;
                                        var488 += var481;
                                    }
                                }
                            } else {
                                var var605: Int;
                                var605 = var53 + 1;
                                for (var606 in var253...var605) {
                                    var var608: LevelMap = (this._level == null ? null : this._level.map);
                                    var var644: LevelMap;
                                    var var699: Bool;
                                    if (var606 >= 0 && var606 < var608.wid && var70 >= 0 && var70 < var608.hei) {
                                        var var630: Bool;
                                        if (var606 >= 0 && var606 < var608.wid && var70 >= 0 && var70 < var608.hei) {
                                            var wid12: Int;
                                            wid12 = var608.wid;
                                            var630 = var608.collisions[var606 + var70 * var608.wid] & 1 != 0;
                                        } else {
                                            var630 = true;
                                        }
                                        if (var630) {
                                            var wid13: Int;
                                            wid13 = var608.wid;
                                            if (var608.collisions[var606 + var70 * var608.wid] & 4 == 0) {
                                                if (pickFlag0) {
                                                    if (this._level == null) {
                                                        var644 = null;
                                                    } else {
                                                        var644 = this._level.map;
                                                    }
                                                    if ((var606 >= 0 && var606 < var644.wid && var70 >= 0 && var70 < var644.hei) && (var644.collisions[var606 + var70 * var644.wid] & 8 != 0)) {
                                                        if (var644.hasColl(var606, var70 + 1)) {
                                                            var699 = ({ var probeY: Int = var70 - 1; var606 >= 0 && var606 < var644.wid && probeY >= 0 && probeY < var644.hei && var644.collisions[var606 + probeY * var644.wid] & 512 != 0; });
                                                        } else {
                                                            var699 = true;
                                                        }
                                                    } else {
                                                        var699 = false;
                                                    }
                                                } else {
                                                    var699 = false;
                                                }
                                            } else {
                                                var699 = true;
                                            }
                                        } else {
                                            var699 = true;
                                        }
                                    } else {
                                        if (pickFlag0) {
                                            if (this._level == null) {
                                                var644 = null;
                                            } else {
                                                var644 = this._level.map;
                                            }
                                            if ((var606 >= 0 && var606 < var644.wid && var70 >= 0 && var70 < var644.hei) && (var644.collisions[var606 + var70 * var644.wid] & 8 != 0)) {
                                                if (var644.hasColl(var606, var70 + 1)) {
                                                    var699 = ({ var probeY: Int = var70 - 1; var606 >= 0 && var606 < var644.wid && probeY >= 0 && probeY < var644.hei && var644.collisions[var606 + probeY * var644.wid] & 512 != 0; });
                                                } else {
                                                    var699 = true;
                                                }
                                            } else {
                                                var699 = false;
                                            }
                                        } else {
                                            var699 = false;
                                        }
                                    }
                                    var var709: Bool;
                                    if (!var699) {
                                        var var701: LevelMap = (this._level == null ? null : this._level.map);
                                        var var703: Int;
                                        var703 = cast(pickLimit, Int);
                                        var wid14: Int;
                                        wid14 = var701.wid;
                                        var var706: Int;
                                        var706 = var606 + var70 * var701.wid;
                                        if (var706 >= var701.fastSpots.length) {
                                            var709 = false;
                                        } else {
                                            var var712: SpotFlags;
                                            var712 = var701.fastSpots[var706];
                                            if (var712 != null && (var703 > 31 ? var712.high : var712.low) & 1 << var703 != 0) { var709 = true; } else { var709 = false; }
                                        }
                                    } else {
                                        var709 = true;
                                    }
                                    if (!var709) {
                                        var489 = false;
                                        break;
                                    }
                                    var var722: Int;
                                    var722 = var488 - var484;
                                    var488 = var722;
                                    if (var722 < 0) {
                                        var70 += var71;
                                        var488 += var481;
                                    }
                                }
                            }
                            var208 = var489;
                        }
                    } else {
                        var var726: Int;
                        var726 = var217;
                        var var727: Int;
                        var727 = var230;
                        var var728: Int;
                        var728 = var239;
                        var var729: Int;
                        var729 = var252;
                        var var82: ((Int, Int) -> Bool) = (pickFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (var82(var217, var230) && var82(var239, var252)) {
                            var var733: Int;
                            var733 = var252 - var230;
                            var var734: Int;
                            var734 = var239 - var217;
                            var var736: Int;
                            var736 = (var733 < 0 ? -var733 : var733);
                            var var738: Int;
                            var738 = (var734 < 0 ? -var734 : var734);
                            var var739: Bool;
                            var739 = var736 > var738;
                            if (var739) {
                                var726 = var230;
                                var727 = var217;
                                var728 = var252;
                                var729 = var239;
                            }
                            if (var728 < var726) {
                                var var740: Int;
                                var740 = var726;
                                var726 = var728;
                                var728 = var740;
                                var var741: Int;
                                var741 = var727;
                                var727 = var729;
                                var729 = var741;
                            }
                            var var742: Int;
                            var742 = var728 - var726;
                            var var743: Int;
                            var743 = var729 - var727;
                            var var747: Int;
                            var var747T: Int = (var743 < 0 ? -var743 : var743);
                            var747 = Math.floor(var747T);
                            var var751: Int;
                            var751 = Math.floor(var742 / 2.0);
                            var var752: Int;
                            var752 = var727;
                            var var753: Int;
                            var753 = (var727 < var729 ? 1 : -1);
                            var var754: Bool;
                            var754 = true;
                            if (var739) {
                                var var757: Int;
                                var757 = var728 + 1;
                                for (var758 in var726...var757) {
                                    if (!var82(var752, var758)) {
                                        var754 = false;
                                        break;
                                    }
                                    var var761: Int;
                                    var761 = var751 - var747;
                                    var751 = var761;
                                    if (var761 < 0) {
                                        var752 += var753;
                                        var751 += var742;
                                    }
                                }
                            } else {
                                var var767: Int;
                                var767 = var728 + 1;
                                for (var768 in var726...var767) {
                                    if (!var82(var768, var752)) {
                                        var754 = false;
                                        break;
                                    }
                                    var var771: Int;
                                    var771 = var751 - var747;
                                    var751 = var771;
                                    if (var771 < 0) {
                                        var752 += var753;
                                        var751 += var742;
                                    }
                                }
                            }
                            var208 = var754;
                        } else {
                            var208 = false;
                        }
                    }
                }
            } else {
                var208 = false;
            }
            if (var208) {
                if (e1.affects[3].length <= 0) {
                    var teleJumpInf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                    teleJumpInf2 = this.teleJumpInf;
                    var teleJumpInfProps: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
                    teleJumpInfProps = this.teleJumpInf.props;
                    var bump2: Null<Float>;
                    bump2 = teleJumpInfProps.bump;
                    var bump3: Float;
                    bump3 = cast(teleJumpInfProps.bump, Float);
                    var var787Checked: Int = e1.cx;
                    var var787: Int;
                    if (e1 == null) {
                        var787 = this.dir;
                    } else {
                        var cx6: Int;
                        cx6 = this.cx;
                        var cx7: Float;
                        cx7 = this.cx;
                        var xr4: Float;
                        xr4 = this.xr;
                        var var791: Float;
                        var791 = cx7 + this.xr;
                        var e1Cx7: Int;
                        e1Cx7 = e1.cx;
                        var e1Cx8: Float;
                        e1Cx8 = e1.cx;
                        var e1Xr3: Float;
                        e1Xr3 = e1.xr;
                        if ((e1Cx8 + e1.xr) * 24.0 < var791 * 24.0) {
                            var787 = -1;
                        } else {
                            var787 = 1;
                        }
                    }
                    e1.bump(bump3 * var787, -0.1, null);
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
            var var92: Float = aTarget2.cx + aTarget2.xr;
            var var98: Float = aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei;
            var var102: Float = element2.cx + 0.5;
            var var105: Float = element2.cy + 0.5;
            return Math.sqrt((var92 - var102) * (var92 - var102) + (var98 - var105) * (var98 - var105)) <= (cast 11 : Float) ? 5.0 : 0.0;
        });
        dh.score(function(element3) {
            var aTarget3: Entity = this.aTarget;
            var var146: Float = aTarget3.cx + aTarget3.xr;
            var var154: Float = aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei;
            var var158: Float = element3.cx + 0.5;
            var var162: Float = element3.cy + 0.5;
            var var170: Float = Math.sqrt((var146 - var158) * (var146 - var158) + (var154 - var162) * (var154 - var162));
            var var185: Bool;
            if (this.aTarget != null) {
                var aTarget4: Entity = this.aTarget;
                var aTargetDir: Int = this.aTarget.dir;
                var var173: Int = (this == null ? aTarget4.dir : ((aTarget4.cx + aTarget4.xr) * 24.0 > (this.cx + this.xr) * 24.0 ? -1 : 1));
                var185 = aTargetDir == var173;
            } else {
                var185 = false;
            }
            return (cast 11 : Float) * (var185 && Math.abs(this.aTarget.cy - this.cy) <= 2.0 ? 0.5 : 0.33) < var170 ? 5.0 : 0.0;
        });
        dh.score(function(element4) {
            var pf: Platform = this.get_pf();
            var cx2: Int = element4.cx;
            var var222: Int = cx2 - pf.left;
            var var227: Int = pf.left + pf.wid - 1 - cx2;
            var var228: Int = (var222 < var227 ? var222 : var227);
            var var243: Bool;
            if (var228 == 0) {
                var var40: LevelMap = (this._level == null ? null : this._level.map);
                var cx3: Int = element4.cx;
                var cy2: Int = element4.cy;
                var var237: Int = (cx3 >= 0 && cx3 < var40.wid && cy2 >= 0 && cy2 < var40.hei ? var40.decoGrid[cx3 + cy2 * var40.wid] : 0);
                var243 = var237 & 65536 != 0;
            } else {
                var243 = false;
            }
            return var243 ? 3.0 : 0.0;
        });
        dh.score(function(element5) {
            var aTarget5: Entity = this.aTarget;
            var var266: Float = aTarget5.cx + aTarget5.xr;
            var var274: Float = aTarget5.cy + aTarget5.yr - 0.020833333333333332 * aTarget5.hei;
            var var278: Float = element5.cx + 0.5;
            var var282: Float = element5.cy + 0.5;
            return -Math.sqrt((var266 - var278) * (var266 - var278) + (var274 - var282) * (var274 - var282)) * 0.1;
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
        var var19: Bool;
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            var var88: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            var var90: Int = this.cy + 1;
            if (!((cx2 >= 0 && cx2 < var88.wid && var90 >= 0 && var90 < var88.hei ? var88.collisions[cx2 + var90 * var88.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var var113: LevelMap = (this._level == null ? null : this._level.map);
                    var var115: Int = this.cx;
                    var var116: Int = this.cy;
                    var19 = var115 >= 0 && var115 < var113.wid && var116 >= 0 && var116 < var113.hei && var113.collisions[var115 + var116 * var113.wid] & 512 != 0;
                } else {
                    var19 = false;
                }
            } else {
                var19 = true;
            }
        } else {
            var19 = false;
        }
        if (!var19 || this.cd.fastCheck.exists(73400320)) {
            return;
        }
        if (this.aTarget == null) {
            this.behaviour_platformPatrol();
        } else {
            var var190: Bool;
            if (this.aTarget.cy >= this.cy) {
                var aTarget3: Entity;
                aTarget3 = this.aTarget;
                var var138: Float;
                if (aTarget3 == null) {
                    var138 = 99999.0;
                } else {
                    var var139: Float;
                    if (aTarget3 == null) {
                        var139 = 99999.0;
                    } else {
                        var var146: Float;
                        var146 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                        var var159: Float;
                        var footOffset2: Float = 0.020833333333333332;
                        var159 = this.cy + this.yr - footOffset2 * this.hei - (aTarget3.cy + aTarget3.yr - footOffset2 * aTarget3.hei);
                        var139 = var146 * var146 + var159 * var159;
                    }
                    var138 = Math.sqrt(var139);
                }
                var var34: Bool;
                if (this.aTarget != null) {
                    var aTarget4: Entity;
                    aTarget4 = this.aTarget;
                    var34 = this.aTarget.dir == ((aTarget4.cx + aTarget4.xr) * 24.0 > (this.cx + this.xr) * 24.0 ? -1 : 1);
                } else {
                    var34 = false;
                }
                var var188: Float;
                var188 = (var34 && Math.abs(this.aTarget.cy - this.cy) <= 2.0 ? 0.5 : 0.33);
                var190 = var138 <= (cast 11) * var188;
            } else {
                var190 = true;
            }
            if (var190) {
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
                        var var202: Float;
                        var202 = Math.abs(this.aTarget.cx - leftCx);
                        var tx: Int = (Math.abs(this.aTarget.cx - rightCx) < var202 ? leftCx : rightCx);
                        if (this.cx != tx) {
                            this.move.goto(tx, super.get_pf().walkY);
                        }
                    }
                }
            } else {
                var aTarget5: Entity;
                aTarget5 = this.aTarget;
                var var213: Float;
                if (aTarget5 == null) {
                    var213 = 99999.0;
                } else {
                    var var215: Float;
                    if (aTarget5 == null) {
                        var215 = 99999.0;
                    } else {
                        var var225: Float;
                        var225 = this.cx + this.xr - (aTarget5.cx + aTarget5.xr);
                        var var240: Float;
                        var footOffset: Float = 0.020833333333333332;
                        var240 = this.cy + this.yr - footOffset * this.hei - (aTarget5.cy + aTarget5.yr - footOffset * aTarget5.hei);
                        var215 = var225 * var225 + var240 * var240;
                    }
                    var213 = Math.sqrt(var215);
                }
                var var286: Bool;
                if ((cast 11) >= var213) {
                    var aTarget6: Entity;
                    aTarget6 = this.aTarget;
                    var var273: Bool;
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
                        var286 = super.sightCheckCase(aTarget6.cx - 1, aTarget6.cy, (null : Null<Int>)) || super.sightCheckCase(aTarget6.cx + 1, aTarget6.cy, (null : Null<Int>));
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
                                var286 = false;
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
                                var286 = tr0_var361;
                            }
                        } else {
                            var tr0_var598: Int = tr0_var95;
                            var tr0_var599: Int = tr0_var106;
                            var tr0_var600: Int = tr0_var115;
                            var tr0_var601: Int = tr0_var126;
                            var tr0_var61: ((Int, Int) -> Bool) = (true ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                                var286 = false;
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
                                var286 = tr0_var626;
                            }
                        }
                    }
                } else {
                    var286 = false;
                }
                var var879: Bool;
                if (var286) {
                    var var856: LevelMap = (this._level == null ? null : this._level.map);
                    var aTargetCx: Int;
                    aTargetCx = this.aTarget.cx;
                    var aTargetCy: Int;
                    aTargetCy = this.aTarget.cy;
                    var879 = !(aTargetCx < 0 || aTargetCx >= var856.wid || aTargetCy < 0 || aTargetCy >= var856.hei || var856.collisions[aTargetCx + aTargetCy * var856.wid] & 1 != 0);
                } else {
                    var879 = false;
                }
                var var977: Bool;
                if (var879 && !(0.0 < this.shoot.coolDownF)) {
                    var var80: Null<Float>;
                    var trTarget = this.aTarget;
                    if ((trTarget.cy + trTarget.yr) * 24.0 - trTarget.hei * 0.5 < (this.cy + this.yr) * 24.0 - this.hei * 0.5) {
                        var80 = null;
                    } else {
                        var aTarget7: Entity;
                        aTarget7 = this.aTarget;
                        var var904: Float = (aTarget7 == null ? 0.0 : Math.atan2((aTarget7.cy + aTarget7.yr) * 24.0 - aTarget7.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget7.cx + aTarget7.xr) * 24.0 - (this.cx + this.xr) * 24.0));
                        var aTarget2: Entity;
                        aTarget2 = this.aTarget;
                        var var939: Int = (aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1));
                        var var953: Float;
                        var953 = (var939 == 1 ? 0.0 : 3.14);
                        var var954: Float;
                        var954 = var904;
                        while (var954 < -3.141592653589793) {
                            var954 += 6.283185307179586;
                        }
                        while (var954 > 3.141592653589793) {
                            var954 -= 6.283185307179586;
                        }
                        var var962: Float;
                        var962 = var953;
                        while (var962 < -3.141592653589793) {
                            var962 += 6.283185307179586;
                        }
                        while (var962 > 3.141592653589793) {
                            var962 -= 6.283185307179586;
                        }
                        var var969: Float;
                        var969 = var954 - var962;
                        while (var969 < -3.141592653589793) {
                            var969 += 6.283185307179586;
                        }
                        while (var969 > 3.141592653589793) {
                            var969 -= 6.283185307179586;
                        }
                        if ((var969 < 0.0 ? -var969 : var969) < this.distAngMax) {
                            var80 = var904;
                        } else {
                            var80 = null;
                        }
                    }
                    var977 = var80 != null;
                } else {
                    var977 = false;
                }
                if (var977) {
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
                    var left2: Int;
                    left2 = super.get_pf().left;
                    if (left2 + this.pfEndMinDist >= cx2 || super.isNearSpikes()) {
                        super.setDirDelayed(-this.dir);
                    }
                }
                var var29: Bool;
                if (this.dir == 1) {
                    var cx3: Int;
                    cx3 = this.cx;
                    var pf: Platform;
                    pf = super.get_pf();
                    var29 = cx3 >= pf.left + pf.wid - 1 - this.pfEndMinDist || super.isNearSpikes();
                } else {
                    var29 = false;
                }
                if (var29) {
                    super.setDirDelayed(-this.dir);
                }
            }
            var move2: tool.AutoMove = this.move;
            var var39: Int;
            if (this.dir == -1) {
                var39 = super.get_pf().left + this.pfEndMinDist;
            } else {
                var pf2: Platform;
                pf2 = super.get_pf();
                var39 = pf2.left + pf2.wid - 1 - this.pfEndMinDist;
            }
            move2.goto(var39, super.get_pf().walkY);
        }
        if (super.isNearSpikes()) {
            this.move.stop();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Blowgunner.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Blowgunner.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.jumpData);
        var distAngMax2: Float = this.distAngMax;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), distAngMax2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, distAngMax2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        __ctx.addKnownRef(this.aimingSpot);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("jumpData");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.skill.mobSkill.TeleJumpData"));
        schema.fieldsNames.push("distAngMax");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("aimingSpot");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.CPoint"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Blowgunner.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.distAngMax = 1.2566000000000002;
        this.shootAng = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.jumpData = (cast __ctx.getRef(tool.skill.mobSkill.TeleJump.TeleJumpData, tool.skill.mobSkill.TeleJump.TeleJumpData.__clid) : tool.skill.mobSkill.TeleJump.TeleJumpData);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.distAngMax = float;
        this.aimingSpot = (cast __ctx.getRef(tool.CPoint, tool.CPoint.__clid) : tool.CPoint);
    }

    public static function __anon_27468(inf: __ClosureCtx_12385): Void {
        for (e in (cast pr.Level.inlineL41((switch (inf) { case __ClosureCtx_12385.Ctx(_, _, _, __param): __param; })._level.entitiesByClass, 18300) : Array<en.mob.Blowgunner>)) {
            var a: tool.skill.OldMobSkill;
            a = e.shoot;
            if (e != (switch (inf) { case __ClosureCtx_12385.Ctx(_, _, _, __param): __param; }) && e.life > 0 && a.chargeF > 0.0) {
                var t: Float;
                t = (a.chargeMaxF + a.coolDownMaxF) * 0.6;
                (switch (inf) { case __ClosureCtx_12385.Ctx(_, _, _, __param): __param; }).shoot.interrupt();
                var shoot2: tool.skill.OldMobSkill;
                shoot2 = (switch (inf) { case __ClosureCtx_12385.Ctx(_, _, _, __param): __param; }).shoot;
                shoot2.coolDownF = t;
                shoot2.onSetCooldown(t);
            }
        }
        var aTarget2: Entity = (switch (inf) { case __ClosureCtx_12385.Ctx(_, _, _, __param): __param; }).aTarget;
        var ang: Null<Float>;
        if ((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 < ((switch (inf) { case __ClosureCtx_12385.Ctx(_, _, _, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_12385.Ctx(_, _, _, __param): __param; }).yr) * 24.0 - (switch (inf) { case __ClosureCtx_12385.Ctx(_, _, _, __param): __param; }).hei * 0.5) {
            ang = null;
        } else {
            var aTarget3: Entity = (switch (inf) { case __ClosureCtx_12385.Ctx(_, _, _, __param): __param; }).aTarget;
            var var77: Float = (aTarget3 == null ? 0.0 : Math.atan2((aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5 - (((switch (inf) { case __ClosureCtx_12385.Ctx(_, _, _, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_12385.Ctx(_, _, _, __param): __param; }).yr) * 24.0 - (switch (inf) { case __ClosureCtx_12385.Ctx(_, _, _, __param): __param; }).hei * 0.5), (aTarget3.cx + aTarget3.xr) * 24.0 - ((switch (inf) { case __ClosureCtx_12385.Ctx(_, _, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_12385.Ctx(_, _, _, __param): __param; }).xr) * 24.0));
            var aTarget4: Entity = (switch (inf) { case __ClosureCtx_12385.Ctx(_, _, _, __param): __param; }).aTarget;
            var var119: Int;
            if (aTarget4 == null) {
                var119 = (switch (inf) { case __ClosureCtx_12385.Ctx(_, _, _, __param): __param; }).dir;
            } else {
                var var125: Float;
                var125 = (switch (inf) { case __ClosureCtx_12385.Ctx(_, _, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_12385.Ctx(_, _, _, __param): __param; }).xr;
                var119 = ((aTarget4.cx + aTarget4.xr) * 24.0 < var125 * 24.0 ? -1 : 1);
            }
            var var134: Float = (var119 == 1 ? 0.0 : 3.14);
            var var135: Float = var77;
            while (var135 < -3.141592653589793) {
                var135 += 6.283185307179586;
            }
            while (var135 > 3.141592653589793) {
                var135 -= 6.283185307179586;
            }
            var var142: Float = var134;
            while (var142 < -3.141592653589793) {
                var142 += 6.283185307179586;
            }
            while (var142 > 3.141592653589793) {
                var142 -= 6.283185307179586;
            }
            var var148: Float = var135 - var142;
            while (var148 < -3.141592653589793) {
                var148 += 6.283185307179586;
            }
            while (var148 > 3.141592653589793) {
                var148 -= 6.283185307179586;
            }
            if ((var148 < 0.0 ? -var148 : var148) < (switch (inf) { case __ClosureCtx_12385.Ctx(_, _, _, __param): __param; }).distAngMax) {
                ang = var77;
            } else {
                ang = null;
            }
        }
        if (ang == null) {
            (switch (inf) { case __ClosureCtx_12385.Ctx(_, _, _, __param): __param; }).shoot.interrupt();
        }
        (switch (inf) { case __ClosureCtx_12385.Ctx(_, _, _, __param): __param; }).shootAng = ang;
        var play2: AnimManager = (switch (inf) { case __ClosureCtx_12385.Ctx(_, _, _, __param): __param; }).spr.get_anim().play((switch (inf) { case __ClosureCtx_12385.Ctx(__param, _, _, _): __param; }).chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast((switch (inf) { case __ClosureCtx_12385.Ctx(__param, _, _, _): __param; }).chargeAnimSpd, Float);
        }
        play2.onEnd(() -> (switch (inf) { case __ClosureCtx_12385.Ctx(_, _, _, __param): __param; }).setAtkLoadAngle((switch (inf) { case __ClosureCtx_12385.Ctx(_, _, __param, _): __param; })[0]));
        (switch (inf) { case __ClosureCtx_12385.Ctx(_, _, _, __param): __param; }).shoot.playChargeSfx(null, null);
        var var176: Array<Dynamic> = (switch (inf) { case __ClosureCtx_12385.Ctx(_, __param, _, _): __param; });
        var176[0] = false;
    }

    public static function __anon_27470(announced: __ClosureCtx_12387, lastAngle: Float): Void {
        var var6: Bool = (switch (announced) { case __ClosureCtx_12387.Ctx(__param, _, _, _): __param; })[0];
        if (!var6) {
            var aTarget2: Entity = (switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).aTarget;
            var var31: Int;
            if (aTarget2 == null) {
                var31 = (switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).dir;
            } else {
                var var35: Float;
                var35 = (switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).cx + (switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).xr;
                var31 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var35 * 24.0 ? -1 : 1);
            }
            var var44: Int = (var31 >= 0 ? 1 : -1);
            if ((switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).onDirChange != null && (switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).dir != var44) {
                (switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).onDirChange(var44);
            }
            (switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).dir = var44;
            var aTarget5: Entity = (switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).aTarget;
            var ang: Null<Float>;
            if ((aTarget5.cy + aTarget5.yr) * 24.0 - aTarget5.hei * 0.5 < ((switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).cy + (switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).yr) * 24.0 - (switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).hei * 0.5) {
                ang = null;
            } else {
                var aTarget3: Entity;
                aTarget3 = (switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).aTarget;
                var var76: Float = (aTarget3 == null ? 0.0 : Math.atan2((aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5 - (((switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).cy + (switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).yr) * 24.0 - (switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).hei * 0.5), (aTarget3.cx + aTarget3.xr) * 24.0 - ((switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).cx + (switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).xr) * 24.0));
                var aTarget4: Entity;
                aTarget4 = (switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).aTarget;
                var var118: Int;
                if (aTarget4 == null) {
                    var118 = (switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).dir;
                } else {
                    var var124: Float;
                    var124 = (switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).cx + (switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).xr;
                    var118 = ((aTarget4.cx + aTarget4.xr) * 24.0 < var124 * 24.0 ? -1 : 1);
                }
                var var133: Float;
                var133 = (var118 == 1 ? 0.0 : 3.14);
                var var134: Float;
                var134 = var76;
                while (var134 < -3.141592653589793) {
                    var134 += 6.283185307179586;
                }
                while (var134 > 3.141592653589793) {
                    var134 -= 6.283185307179586;
                }
                var var141: Float;
                var141 = var133;
                while (var141 < -3.141592653589793) {
                    var141 += 6.283185307179586;
                }
                while (var141 > 3.141592653589793) {
                    var141 -= 6.283185307179586;
                }
                var var147: Float;
                var147 = var134 - var141;
                while (var147 < -3.141592653589793) {
                    var147 += 6.283185307179586;
                }
                while (var147 > 3.141592653589793) {
                    var147 -= 6.283185307179586;
                }
                if ((var147 < 0.0 ? -var147 : var147) < (switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).distAngMax) {
                    ang = var76;
                } else {
                    ang = null;
                }
            }
            var var156: en.mob.Blowgunner = (switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; });
            var var184: Null<Float> = (ang != null ? ang : (switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).shootAng);
            var156.shootAng = var184;
            var shoot2: tool.skill.OldMobSkill = (switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).shoot;
            var var161: Float = (shoot2.chargeF > 0.0 ? shoot2.framesToSec(shoot2.chargeF) : 0.0);
            var timeBeforeAnnouce: Float = var161 - 0.32;
            var ratio: Float = 1.0 - timeBeforeAnnouce / (switch (announced) { case __ClosureCtx_12387.Ctx(_, _, __param, _): __param; });
            var shootAng2: Float = cast((switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).shootAng, Float);
            var var27: Array<Float> = (switch (announced) { case __ClosureCtx_12387.Ctx(_, __param, _, _): __param; });
            var27[0] = shootAng2 + ((switch (announced) { case __ClosureCtx_12387.Ctx(_, __param, _, _): __param; })[0] - shootAng2) * ratio;
            (switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).setAtkLoadAngle(cast((switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).shootAng, Float));
        }
    }
}
