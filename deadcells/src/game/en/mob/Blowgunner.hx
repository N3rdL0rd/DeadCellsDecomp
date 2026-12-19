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
        this.animationTracks = Assets.getAnimationTracks(hxd.Res.get_loader().loadCache("atlas/Blowgunner_tracks.json", hxd.res.Resource));
        super.setGlowColor(16744448, 16711680, null, null);
        this.spr.get_anim().registerStateAnim("jump", 20, null, function(): Bool {
        var var7: Float;
        if (this.cd.fastCheck.exists(73400320)) {
            var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(73400320);
            if (get2 == null) {
                var7 = 0.0;
            } else {
                var7 = get2.frames;
            }
        } else {
            return false;
        }
        return var7 / this.cd.baseFps >= 0.1;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
        var get3: LevelMap;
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
                get3 = null;
            } else {
                get3 = this._level.map;
            }
            if (get3 != null) {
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
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var get3: LevelMap;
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
                get3 = null;
            } else {
                get3 = this._level.map;
            }
            if (get3 != null) {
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
        this.spr.get_anim().registerStateAnim("walk", 2, cast 3, () -> this.isWalking() && this.aTarget != null);
        this.spr.get_anim().registerStateAnim("walk", 1, null, () -> this.isWalking() && this.aTarget == null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "jump", "stunIdle", null, null, null);
    }

    public function getJumpingSpot(): { var x: Int; var y: Int; } {
        var propsDistance: Float = cast(this.teleJumpInf.props.distance, Float);
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast Bresenham.getDisc(this.cx, this.cy, Std.int(propsDistance)) : Array<Dynamic>));
        for (var62 in 0...(dh.elementsCount)) {
            var var194: Bool;
            if (!dh.all[var62].out) {
                var item2: h2d.col.IPoint;
                item2 = dh.all[var62].item;
                var var21: LevelMap;
                if (this._level == null) {
                    var21 = null;
                } else {
                    var21 = this._level.map;
                }
                var var98: Bool;
                if (var21.platformGrid[item2.x + (item2.y + 1) * var21.wid] != super.get_pf()) {
                    var var24: LevelMap;
                    if (this._level == null) {
                        var24 = null;
                    } else {
                        var24 = this._level.map;
                    }
                    var x2: Int;
                    x2 = item2.x;
                    var var85: Int;
                    var85 = item2.y - 1;
                    var98 = !(x2 < 0 || x2 >= var24.wid || var85 < 0 || var85 >= var24.hei || var24.collisions[x2 + var85 * var24.wid] & 1 != 0);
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
                    var x3: Int;
                    x3 = item2.x;
                    var y2: Int;
                    y2 = item2.y;
                    var120 = !(x3 < 0 || x3 >= var100.wid || y2 < 0 || y2 >= var100.hei || var100.collisions[x3 + y2 * var100.wid] & 1 != 0);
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
                    var x4: Int;
                    x4 = item2.x;
                    var var127: Int;
                    var127 = item2.y + 1;
                    var34 = x4 < 0 || x4 >= var122.wid || var127 < 0 || var127 >= var122.hei || var122.collisions[x4 + var127 * var122.wid] & 1 != 0;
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
                    var var149: Int;
                    var149 = item2.x + 1;
                    var var152: Int;
                    var152 = item2.y + 1;
                    var35 = var149 < 0 || var149 >= var145.wid || var152 < 0 || var152 >= var145.hei || var145.collisions[var149 + var152 * var145.wid] & 1 != 0;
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
                    var var174: Int;
                    var174 = item2.x - 1;
                    var var177: Int;
                    var177 = item2.y + 1;
                    var36 = var174 < 0 || var174 >= var170.wid || var177 < 0 || var177 >= var170.hei || var170.collisions[var174 + var177 * var170.wid] & 1 != 0;
                } else {
                    var36 = false;
                }
                var194 = !var36;
            } else {
                var194 = false;
            }
            if (var194) {
                dh.all[var62].out = true;
            }
        }
        for (var202 in 0...(dh.elementsCount)) {
            if (!dh.all[var202].out) {
                var var210: tool.DecisionHelper.DecisionElement;
                var210 = dh.all[var202];
                var210.score += (this.cy < (dh.all[var202].item : h2d.col.IPoint).y ? -100.0 : 0.0);
            }
        }
        if (this.aTarget != null) {
            for (var224 in 0...(dh.elementsCount)) {
                if (!dh.all[var224].out) {
                    var item3: h2d.col.IPoint;
                    item3 = dh.all[var224].item;
                    var var238: LevelMap;
                    if (this._level == null) {
                        var238 = null;
                    } else {
                        var238 = this._level.map;
                    }
                    var var242: tool.DecisionHelper.DecisionElement;
                    var242 = dh.all[var224];
                    var242.score += (var238.platformGrid[item3.x + (item3.y + 1) * var238.wid] != this.aTarget.get_pf() ? 20.0 : 0.0);
                }
            }
            for (var264 in 0...(dh.elementsCount)) {
                if (!dh.all[var264].out) {
                    var item4: h2d.col.IPoint;
                    item4 = dh.all[var264].item;
                    var aTarget2: Entity;
                    aTarget2 = this.aTarget;
                    var var281: Float;
                    var281 = aTarget2.cx + aTarget2.xr;
                    var var287: Float;
                    var287 = aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei;
                    var var291: Float;
                    var291 = item4.x + 0.5;
                    var var294: Float;
                    var294 = item4.y + 0.5;
                    var var297: tool.DecisionHelper.DecisionElement;
                    var297 = dh.all[var264];
                    var297.score += Math.sqrt((var281 - var291) * (var281 - var291) + (var287 - var294) * (var287 - var294)) * 2.0;
                }
            }
            for (var311 in 0...(dh.elementsCount)) {
                if (!dh.all[var311].out) {
                    var item5: h2d.col.IPoint;
                    item5 = dh.all[var311].item;
                    var var326: tool.DecisionHelper.DecisionElement;
                    var326 = dh.all[var311];
                    var326.score += (this.aTarget.sightCheckCase(item5.x, item5.y - 1, true, null) ? 5.0 : 0.0);
                }
            }
            for (var339 in 0...(dh.elementsCount)) {
                if (!dh.all[var339].out) {
                    var item6: h2d.col.IPoint;
                    item6 = dh.all[var339].item;
                    var aTarget3: Entity;
                    aTarget3 = this.aTarget;
                    var var357: Float;
                    var357 = aTarget3.cx + aTarget3.xr;
                    var var365: Float;
                    var365 = aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei;
                    var var369: Float;
                    var369 = item6.x + 0.5;
                    var var373: Float;
                    var373 = item6.y + 0.5;
                    var var376: tool.DecisionHelper.DecisionElement;
                    var376 = dh.all[var339];
                    var score2: Float;
                    score2 = var376.score;
                    var var387: Float;
                    var387 = Math.sqrt((var357 - var369) * (var357 - var369) + (var365 - var373) * (var365 - var373));
                    var376.score = score2 + ((cast 11) >= var387 ? 5.0 : 0.0);
                }
            }
        }
        for (var394 in 0...(dh.elementsCount)) {
            if (!dh.all[var394].out) {
                var item7: h2d.col.IPoint;
                item7 = dh.all[var394].item;
                var viewport2: Viewport;
                viewport2 = this._level.viewport;
                var var415: Float;
                var415 = item7.x * 24 - viewport2.x;
                var var436: Bool;
                if (((viewport2.wid >> 1) + 100 : Float) >= (var415 < 0.0 ? -var415 : var415)) {
                    var var428: Float;
                    var428 = item7.y * 24 - viewport2.y;
                    var436 = (var428 < 0.0 ? -var428 : var428) <= ((viewport2.hei >> 1) + 100 : Float);
                } else {
                    var436 = false;
                }
                var var439: tool.DecisionHelper.DecisionElement;
                var439 = dh.all[var394];
                var439.score += (var436 ? 5.0 : 0.0);
            }
        }
        for (var447 in 0...(dh.elementsCount)) {
            if (!dh.all[var447].out) {
                var item8: h2d.col.IPoint;
                item8 = dh.all[var447].item;
                var var464: Float;
                var464 = this.cx + this.xr;
                var var472: Float;
                var472 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var var476: Float;
                var476 = item8.x + 0.5;
                var var480: Float;
                var480 = item8.y + 0.5;
                var var483: tool.DecisionHelper.DecisionElement;
                var483 = dh.all[var447];
                var483.score += Math.sqrt((var464 - var476) * (var464 - var476) + (var472 - var480) * (var472 - var480));
            }
        }
        for (var498 in 0...(dh.elementsCount)) {
            if (!dh.all[var498].out) {
                var var507: tool.DecisionHelper.DecisionElement;
                var507 = dh.all[var498];
                var score3: Float;
                score3 = var507.score;
                var item9: h2d.col.IPoint;
                item9 = dh.all[var498].item;
                var var519: LevelMap;
                if (this._level == null) {
                    var519 = null;
                } else {
                    var519 = this._level.map;
                }
                var var530: Platform;
                var530 = var519.platformGrid[item9.x + (item9.y + 1) * var519.wid];
                var var534: Float;
                if (var530 == null) {
                    var534 = -50.0;
                } else {
                    var var537: Array<en.Mob>;
                    var537 = ([] : Array<en.Mob>);
                    for (var54 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                        if (var54.get_pf() == var530) {
                            var537.push(var54);
                        }
                    }
                    var var551: Float;
                    var551 = var537.length * 20.0;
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
                var507.score = score3 + var534;
            }
        }
        for (var595 in 0...(dh.elementsCount)) {
            if (!dh.all[var595].out) {
                dh.all[var595].item;
                var var611: tool.DecisionHelper.DecisionElement;
                var611 = dh.all[var595];
                var611.score += Math.random();
            }
        }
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
        var announced: Array<Bool> = [false];
        var lastAngle: Array<Float> = [0.0];
        var totalTimeBeforeAnnouce: Float = inf.charge - 0.32 - 0.2;
        this.shootOffsetDist = cast(inf.props.distance, Float);
        this.shootOffsetX = cast(inf.props.x, Float);
        this.shootOffsetY = cast(inf.props.y, Float);
        this.shoot.addSurroundingCircle(cast 11);
        this.shoot.dynOnChargeStart = function(): Void { __anon_27468(__ClosureCtx_12385.Ctx(inf, announced, lastAngle, this)); };
        this.shoot.dynOnCharging = function(__lam0: Float): Void { __anon_27470(__ClosureCtx_12387.Ctx(announced, lastAngle, totalTimeBeforeAnnouce, this), __lam0); };
        this.shoot.dynOnAnnounce = () -> {
        var var30: Int;
        var ang: Null<Float>;
        var var75: Float;
        var var117: Int;
        var var123: Float;
        var var169: Float;
        var var171: Float;
        var var183: Float;
        var var200: Float;
        var var1: Array<Dynamic> = announced;
        var1[0] = true;
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            var30 = this.dir;
        } else {
            var var34: Float = this.cx + this.xr;
            var30 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var34 * 24.0 ? -1 : 1);
        }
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
            if (aTarget3 == null) {
                var75 = 0.0;
            } else {
                var75 = Math.atan2((aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget3.cx + aTarget3.xr) * 24.0 - (this.cx + this.xr) * 24.0);
            }
            var aTarget4: Entity = this.aTarget;
            if (aTarget4 == null) {
                var117 = this.dir;
            } else {
                var123 = this.cx + this.xr;
                var117 = ((aTarget4.cx + aTarget4.xr) * 24.0 < var123 * 24.0 ? -1 : 1);
            }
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
        var var155: en.mob.Blowgunner = this;
        var var1610: Null<Float> = (ang != null ? ang : this.shootAng);
        var155.shootAng = var1610;
        this.setAtkLoadAngle(cast(this.shootAng, Float));
        var fx2: Fx = this._level.fx;
        var shootX: Float = this.get_shootX();
        var shootY: Float = this.get_shootY();
        var shootAng2: Null<Float> = this.shootAng;
        var aTarget6: Entity = this.aTarget;
        if (aTarget6 == null) {
            var169 = 99999.0;
        } else {
            if (aTarget6 == null) {
                var171 = 99999.0;
            } else {
                var183 = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                var200 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget6.cy + aTarget6.yr - 0.020833333333333332 * aTarget6.hei);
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
        this.shoot.playReleaseSfx(null, null, false, 0.0, null);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        var var60: Null<Float> = inf.props.speed;
        if (var60 == null) {
            var60 = 1.0;
        }
        var b: en.Bullet = new en.Bullet(this, a, cast(this.shootAng, Float), var60, "smallArrow");
        b.init();
        var color: Int = 2489600;
        var bSpr: HSprite = b.spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (bSpr.allocated && bSpr.lib != null) {
                bSpr.lib.removeChild(bSpr);
            }
            bSpr.lib = null;
            if (bSpr.allocated) {
                bSpr.lib.addChild(bSpr);
            }
            if (bSpr.pivot.isUndefined) {
                pivot2 = bSpr.pivot;
                pivot2.centerFactorX = bSpr.lib.defaultCenterX;
                pivot2.centerFactorY = bSpr.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (bSpr.groupName != "blowdart") {
            bSpr.groupName = "blowdart";
        }
        if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
            var lib3: SpriteLib = bSpr.lib;
            var groupName2: String = bSpr.groupName;
            if (groupName2 == null) {
                var31 = lib3.currentGroup;
            } else {
                var31 = lib3.groups.get(groupName2);
            }
            bSpr.group = var31;
            var lib2: SpriteLib = bSpr.lib;
            var groupName3: String = bSpr.groupName;
            if (groupName3 == null) {
                var88 = lib2.currentGroup;
            } else {
                var88 = lib2.groups.get(groupName3);
            }
            if (var88 == null) {
                var36 = null;
            } else {
                var36 = var88.frames[0];
            }
            bSpr.frameData = var36;
            if (bSpr.frameData == null) {
                throw 'Unknown frame: ${bSpr.groupName}(${0})';
            }
            if (bSpr.rawTile == null) {
                bSpr.rawTile = bSpr.lib.pages[bSpr.frameData.page].clone();
            } else {
                bSpr.rawTile.setTexture(bSpr.lib.pages[bSpr.frameData.page].innerTex);
            }
            if (bSpr.lastPage != bSpr.frameData.page && bSpr.onPageChange != null) {
                bSpr.onPageChange();
            }
            bSpr.lastPage = bSpr.frameData.page;
            bSpr.setFrame(0);
        } else {
            bSpr.setEmptyTexture();
        }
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
        var var80: Float;
        var var115: Int;
        var var17: Null<Int>;
        var var150: Entity;
        var var23: Bool;
        var var21: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var225: LevelMap;
        var var26: LevelMap;
        var var41: Bool;
        var var311: LevelMap;
        var var313: Int;
        var var316: Int;
        var var44: Bool;
        var var45: SpotFlags;
        var var321: Int;
        var var327: LevelMap;
        var var39: LevelMap;
        var var47: Bool;
        var var418: LevelMap;
        var var420: Int;
        var var423: Int;
        var var48: Bool;
        var var428: SpotFlags;
        var var432: Int;
        var var437: Bool;
        var var447: Int;
        var var448: Int;
        var var55: Int;
        var var460: LevelMap;
        var wid2: Int;
        var var479: Bool;
        var wid3: Int;
        var var493: LevelMap;
        var var61: Bool;
        var var547: LevelMap;
        var var549: Int;
        var wid4: Int;
        var var552: Int;
        var var63: Bool;
        var var557: SpotFlags;
        var var561: Int;
        var var567: Int;
        var var573: Int;
        var var576: LevelMap;
        var wid5: Int;
        var var598: Bool;
        var wid6: Int;
        var var612: LevelMap;
        var var667: Bool;
        var var669: LevelMap;
        var var671: Int;
        var wid7: Int;
        var var674: Int;
        var var677: Bool;
        var var680: SpotFlags;
        var var684: Int;
        var var690: Int;
        var var702: Int;
        var var704: Int;
        var var729: Int;
        var var739: Int;
        if ((this.aTarget.cy + this.aTarget.yr) * 24.0 - this.aTarget.hei * 0.5 < (this.cy + this.yr) * 24.0 - this.hei * 0.5) {
            var9 = null;
        } else {
            var arg0ATarget: Entity = this.aTarget;
            if (arg0ATarget == null) {
                var80 = 0.0;
            } else {
                var80 = Math.atan2((arg0ATarget.cy + arg0ATarget.yr) * 24.0 - arg0ATarget.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (arg0ATarget.cx + arg0ATarget.xr) * 24.0 - (this.cx + this.xr) * 24.0);
            }
            var arg0ATarget2: Entity = this.aTarget;
            if (arg0ATarget2 == null) {
                var115 = this.dir;
            } else {
                var115 = ((arg0ATarget2.cx + arg0ATarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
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
            var17 = null;
            var150 = this;
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var23 = false;
            } else {
                if (this._level == null) {
                    var21 = null;
                } else {
                    var21 = this._level.map;
                }
                eCx = e.cx;
                eCy = e.cy;
                var23 = eCx < 0 || eCx >= var21.wid || eCy < 0 || eCy >= var21.hei || var21.collisions[eCx + eCy * var21.wid] & 1 != 0;
            }
        } else {
            return false;
        }
        if (var23) {
            if (!this.sightCheckCase(e.cx - 1, e.cy, false, null)) {
                return this.sightCheckCase(e.cx + 1, e.cy, false, null);
            }
            return true;
        }
        var var187: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var var200: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var var209: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var var222: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (var17 != null) {
            var var223: Int = var187;
            var var33: Int = var200;
            var var34: Int = var209;
            var var35: Int = var222;
            if (this._level == null) {
                var225 = null;
            } else {
                var225 = this._level.map;
            }
            if (var187 >= 0 && var187 < var225.wid && var200 >= 0 && var200 < var225.hei) {
                if (var187 < 0 || var187 >= var225.wid || var200 < 0 || var200 >= var225.hei || var225.collisions[var187 + var200 * var225.wid] & 1 != 0 && var225.collisions[var187 + var200 * var225.wid] & 4 == 0) {
                    if (this._level == null) {
                        var26 = null;
                    } else {
                        var26 = this._level.map;
                    }
                    if (var187 >= 0 && var187 < var26.wid && var200 >= 0 && var200 < var26.hei) {
                        if (var26.collisions[var187 + var200 * var26.wid] & 8 != 0) {
                            if (var187 < 0 || var187 >= var26.wid || var200 + 1 < 0 || var200 + 1 >= var26.hei || var26.collisions[var187 + (var200 + 1) * var26.wid] & 1 != 0) {
                                var41 = var187 >= 0 && var187 < var26.wid && var200 - 1 >= 0 && var200 - 1 < var26.hei && var26.collisions[var187 + (var200 - 1) * var26.wid] & 512 != 0;
                            } else {
                                var41 = true;
                            }
                        } else {
                            var41 = false;
                        }
                    } else {
                        var41 = false;
                    }
                } else {
                    var41 = true;
                }
            } else {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                if (var187 >= 0 && var187 < var26.wid && var200 >= 0 && var200 < var26.hei) {
                    if (var26.collisions[var187 + var200 * var26.wid] & 8 != 0) {
                        if (var187 < 0 || var187 >= var26.wid || var200 + 1 < 0 || var200 + 1 >= var26.hei || var26.collisions[var187 + (var200 + 1) * var26.wid] & 1 != 0) {
                            var41 = var187 >= 0 && var187 < var26.wid && var200 - 1 >= 0 && var200 - 1 < var26.hei && var26.collisions[var187 + (var200 - 1) * var26.wid] & 512 != 0;
                        } else {
                            var41 = true;
                        }
                    } else {
                        var41 = false;
                    }
                } else {
                    var41 = false;
                }
            }
            if (!var41) {
                if (this._level == null) {
                    var311 = null;
                } else {
                    var311 = this._level.map;
                }
                var313 = cast(var17, Int);
                var316 = var187 + var200 * var311.wid;
                if (var316 >= var311.fastSpots.length) {
                    var44 = false;
                } else {
                    var45 = var311.fastSpots[var316];
                    if (var45 != null) {
                        if (var313 > 31) {
                            var321 = var45.high;
                        } else {
                            var321 = var45.low;
                        }
                        var44 = var321 & 1 << var313 != 0;
                    } else {
                        var44 = false;
                    }
                }
            } else {
                var44 = true;
            }
            if (var44) {
                if (this._level == null) {
                    var327 = null;
                } else {
                    var327 = this._level.map;
                }
                if (var209 >= 0 && var209 < var327.wid && var222 >= 0 && var222 < var327.hei) {
                    if (var209 < 0 || var209 >= var327.wid || var222 < 0 || var222 >= var327.hei || var327.collisions[var209 + var222 * var327.wid] & 1 != 0 && var327.collisions[var209 + var222 * var327.wid] & 4 == 0) {
                        if (this._level == null) {
                            var39 = null;
                        } else {
                            var39 = this._level.map;
                        }
                        if (var209 >= 0 && var209 < var39.wid && var222 >= 0 && var222 < var39.hei) {
                            if (var39.collisions[var209 + var222 * var39.wid] & 8 != 0) {
                                if (var209 < 0 || var209 >= var39.wid || var222 + 1 < 0 || var222 + 1 >= var39.hei || var39.collisions[var209 + (var222 + 1) * var39.wid] & 1 != 0) {
                                    var47 = var209 >= 0 && var209 < var39.wid && var222 - 1 >= 0 && var222 - 1 < var39.hei && var39.collisions[var209 + (var222 - 1) * var39.wid] & 512 != 0;
                                } else {
                                    var47 = true;
                                }
                            } else {
                                var47 = false;
                            }
                        } else {
                            var47 = false;
                        }
                    } else {
                        var47 = true;
                    }
                } else {
                    if (this._level == null) {
                        var39 = null;
                    } else {
                        var39 = this._level.map;
                    }
                    if (var209 >= 0 && var209 < var39.wid && var222 >= 0 && var222 < var39.hei) {
                        if (var39.collisions[var209 + var222 * var39.wid] & 8 != 0) {
                            if (var209 < 0 || var209 >= var39.wid || var222 + 1 < 0 || var222 + 1 >= var39.hei || var39.collisions[var209 + (var222 + 1) * var39.wid] & 1 != 0) {
                                var47 = var209 >= 0 && var209 < var39.wid && var222 - 1 >= 0 && var222 - 1 < var39.hei && var39.collisions[var209 + (var222 - 1) * var39.wid] & 512 != 0;
                            } else {
                                var47 = true;
                            }
                        } else {
                            var47 = false;
                        }
                    } else {
                        var47 = false;
                    }
                }
                if (!var47) {
                    if (this._level == null) {
                        var418 = null;
                    } else {
                        var418 = this._level.map;
                    }
                    var420 = cast(var17, Int);
                    var423 = var209 + var222 * var418.wid;
                    if (var423 >= var418.fastSpots.length) {
                        var48 = false;
                    } else {
                        var428 = var418.fastSpots[var423];
                        if (var428 != null) {
                            if (var420 > 31) {
                                var432 = var428.high;
                            } else {
                                var432 = var428.low;
                            }
                            var48 = var432 & 1 << var420 != 0;
                        } else {
                            var48 = false;
                        }
                    }
                } else {
                    var48 = true;
                }
                var437 = !var48;
            } else {
                var437 = true;
            }
            if (var437) {
                return false;
            }
            var var440: Int = var222 - var200;
            var var441: Int = var209 - var187;
            var var443: Int = (var440 < 0 ? -var440 : var440);
            var var445: Int = (var441 < 0 ? -var441 : var441);
            var var446: Bool = var443 > var445;
            if (var443 > var445) {
                var223 = var200;
                var33 = var187;
                var34 = var222;
                var35 = var209;
            }
            if (var34 < var223) {
                var447 = var223;
                var223 = var34;
                var34 = var447;
                var448 = var33;
                var33 = var35;
                var35 = var448;
            }
            var var449: Int = var34 - var223;
            var var450: Int = var35 - var33;
            var var452: Int = Math.floor((var35 - var33 < 0 ? -var450 : var450));
            var var456: Int = Math.floor(var449 / 2.0);
            var var52: Int = var33;
            var var53: Int = (var33 < var35 ? 1 : -1);
            var var457: Bool = true;
            if (var446) {
                var55 = var34 + 1;
                for (var458 in var223...var55) {
                    if (var150._level == null) {
                        var460 = null;
                    } else {
                        var460 = var150._level.map;
                    }
                    if (var52 >= 0 && var52 < var460.wid && var458 >= 0 && var458 < var460.hei) {
                        if (var52 >= 0 && var52 < var460.wid && var458 >= 0 && var458 < var460.hei) {
                            wid2 = var460.wid;
                            var479 = var460.collisions[var52 + var458 * var460.wid] & 1 != 0;
                        } else {
                            var479 = true;
                        }
                        if (var479) {
                            wid3 = var460.wid;
                            if (var460.collisions[var52 + var458 * var460.wid] & 4 == 0) {
                                if (var150._level == null) {
                                    var493 = null;
                                } else {
                                    var493 = var150._level.map;
                                }
                                if (var52 >= 0 && var52 < var493.wid && var458 >= 0 && var458 < var493.hei) {
                                    if (var493.collisions[var52 + var458 * var493.wid] & 8 != 0) {
                                        if (var52 < 0 || var52 >= var493.wid || var458 + 1 < 0 || var458 + 1 >= var493.hei || var493.collisions[var52 + (var458 + 1) * var493.wid] & 1 != 0) {
                                            var61 = var52 >= 0 && var52 < var493.wid && var458 - 1 >= 0 && var458 - 1 < var493.hei && var493.collisions[var52 + (var458 - 1) * var493.wid] & 512 != 0;
                                        } else {
                                            var61 = true;
                                        }
                                    } else {
                                        var61 = false;
                                    }
                                } else {
                                    var61 = false;
                                }
                            } else {
                                var61 = true;
                            }
                        } else {
                            var61 = true;
                        }
                    } else {
                        if (var150._level == null) {
                            var493 = null;
                        } else {
                            var493 = var150._level.map;
                        }
                        if (var52 >= 0 && var52 < var493.wid && var458 >= 0 && var458 < var493.hei) {
                            if (var493.collisions[var52 + var458 * var493.wid] & 8 != 0) {
                                if (var52 < 0 || var52 >= var493.wid || var458 + 1 < 0 || var458 + 1 >= var493.hei || var493.collisions[var52 + (var458 + 1) * var493.wid] & 1 != 0) {
                                    var61 = var52 >= 0 && var52 < var493.wid && var458 - 1 >= 0 && var458 - 1 < var493.hei && var493.collisions[var52 + (var458 - 1) * var493.wid] & 512 != 0;
                                } else {
                                    var61 = true;
                                }
                            } else {
                                var61 = false;
                            }
                        } else {
                            var61 = false;
                        }
                    }
                    if (!var61) {
                        if (var150._level == null) {
                            var547 = null;
                        } else {
                            var547 = var150._level.map;
                        }
                        var549 = cast(var17, Int);
                        wid4 = var547.wid;
                        var552 = var52 + var458 * var547.wid;
                        if (var552 >= var547.fastSpots.length) {
                            var63 = false;
                        } else {
                            var557 = var547.fastSpots[var552];
                            if (var557 != null) {
                                if (var549 > 31) {
                                    var561 = var557.high;
                                } else {
                                    var561 = var557.low;
                                }
                                var63 = var561 & 1 << var549 != 0;
                            } else {
                                var63 = false;
                            }
                        }
                    } else {
                        var63 = true;
                    }
                    if (!var63) {
                        var457 = false;
                        break;
                    }
                    var567 = var456 - var452;
                    var456 = var567;
                    if (var567 < 0) {
                        var52 += var53;
                        var456 += var449;
                    }
                }
            } else {
                var573 = var34 + 1;
                for (var574 in var223...var573) {
                    if (var150._level == null) {
                        var576 = null;
                    } else {
                        var576 = var150._level.map;
                    }
                    if (var574 >= 0 && var574 < var576.wid && var52 >= 0 && var52 < var576.hei) {
                        if (var574 >= 0 && var574 < var576.wid && var52 >= 0 && var52 < var576.hei) {
                            wid5 = var576.wid;
                            var598 = var576.collisions[var574 + var52 * var576.wid] & 1 != 0;
                        } else {
                            var598 = true;
                        }
                        if (var598) {
                            wid6 = var576.wid;
                            if (var576.collisions[var574 + var52 * var576.wid] & 4 == 0) {
                                if (var150._level == null) {
                                    var612 = null;
                                } else {
                                    var612 = var150._level.map;
                                }
                                if (var574 >= 0 && var574 < var612.wid && var52 >= 0 && var52 < var612.hei) {
                                    if (var612.collisions[var574 + var52 * var612.wid] & 8 != 0) {
                                        if (var574 < 0 || var574 >= var612.wid || var52 + 1 < 0 || var52 + 1 >= var612.hei || var612.collisions[var574 + (var52 + 1) * var612.wid] & 1 != 0) {
                                            var667 = var574 >= 0 && var574 < var612.wid && var52 - 1 >= 0 && var52 - 1 < var612.hei && var612.collisions[var574 + (var52 - 1) * var612.wid] & 512 != 0;
                                        } else {
                                            var667 = true;
                                        }
                                    } else {
                                        var667 = false;
                                    }
                                } else {
                                    var667 = false;
                                }
                            } else {
                                var667 = true;
                            }
                        } else {
                            var667 = true;
                        }
                    } else {
                        if (var150._level == null) {
                            var612 = null;
                        } else {
                            var612 = var150._level.map;
                        }
                        if (var574 >= 0 && var574 < var612.wid && var52 >= 0 && var52 < var612.hei) {
                            if (var612.collisions[var574 + var52 * var612.wid] & 8 != 0) {
                                if (var574 < 0 || var574 >= var612.wid || var52 + 1 < 0 || var52 + 1 >= var612.hei || var612.collisions[var574 + (var52 + 1) * var612.wid] & 1 != 0) {
                                    var667 = var574 >= 0 && var574 < var612.wid && var52 - 1 >= 0 && var52 - 1 < var612.hei && var612.collisions[var574 + (var52 - 1) * var612.wid] & 512 != 0;
                                } else {
                                    var667 = true;
                                }
                            } else {
                                var667 = false;
                            }
                        } else {
                            var667 = false;
                        }
                    }
                    if (!var667) {
                        if (var150._level == null) {
                            var669 = null;
                        } else {
                            var669 = var150._level.map;
                        }
                        var671 = cast(var17, Int);
                        wid7 = var669.wid;
                        var674 = var574 + var52 * var669.wid;
                        if (var674 >= var669.fastSpots.length) {
                            var677 = false;
                        } else {
                            var680 = var669.fastSpots[var674];
                            if (var680 != null) {
                                if (var671 > 31) {
                                    var684 = var680.high;
                                } else {
                                    var684 = var680.low;
                                }
                                var677 = var684 & 1 << var671 != 0;
                            } else {
                                var677 = false;
                            }
                        }
                    } else {
                        var677 = true;
                    }
                    if (!var677) {
                        var457 = false;
                        break;
                    }
                    var690 = var456 - var452;
                    var456 = var690;
                    if (var690 < 0) {
                        var52 += var53;
                        var456 += var449;
                    }
                }
            }
            return var457;
        }
        var var694: Int = var187;
        var var695: Int = var200;
        var var696: Int = var209;
        var var697: Int = var222;
        var arg0IsPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = this.isPositionEmptyWithoutOneWay;
        if (arg0IsPositionEmptyWithoutOneWay(var187, var200) && arg0IsPositionEmptyWithoutOneWay(var209, var222)) {
            var var701: Int = var222 - var200;
            var702 = var209 - var187;
            var704 = (var701 < 0 ? -var701 : var701);
        } else {
            return false;
        }
        var var706: Int = (var702 < 0 ? -var702 : var702);
        var var707: Bool = var704 > var706;
        if (var704 > var706) {
            var694 = var200;
            var695 = var187;
            var696 = var222;
            var697 = var209;
        }
        if (var696 < var694) {
            var var708: Int = var694;
            var694 = var696;
            var696 = var708;
            var var709: Int = var695;
            var695 = var697;
            var697 = var709;
        }
        var var710: Int = var696 - var694;
        var var711: Int = var697 - var695;
        var var715: Int = Math.floor((var697 - var695 < 0 ? -var711 : var711));
        var var719: Int = Math.floor(var710 / 2.0);
        var var720: Int = var695;
        var var721: Int = (var695 < var697 ? 1 : -1);
        var var722: Bool = true;
        if (var707) {
            var var725: Int = var696 + 1;
            for (var726 in var694...var725) {
                if (!arg0IsPositionEmptyWithoutOneWay(var720, var726)) {
                    var722 = false;
                    break;
                }
                var729 = var719 - var715;
                var719 = var729;
                if (var729 < 0) {
                    var720 += var721;
                    var719 += var710;
                }
            }
        } else {
            var var735: Int = var696 + 1;
            for (var736 in var694...var735) {
                if (!arg0IsPositionEmptyWithoutOneWay(var736, var720)) {
                    var722 = false;
                    break;
                }
                var739 = var719 - var715;
                var719 = var739;
                if (var739 < 0) {
                    var720 += var721;
                    var719 += var710;
                }
            }
        }
        return var722;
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
        this.aimingSpot = null;
        return null;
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
        var var107: Bool;
        if ((cast 15) * (this.affects[33].length > 0 ? 0.5 : 1.0) >= var3) {
            var var16: LevelMap;
            if (this._level == null) {
                var16 = null;
            } else {
                var16 = this._level.map;
            }
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            var107 = !(eCx < 0 || eCx >= var16.wid || eCy < 0 || eCy >= var16.hei || var16.collisions[eCx + eCy * var16.wid] & 1 != 0);
        } else {
            var107 = false;
        }
        var var25: Null<Int>;
        var var2: Entity;
        var var28: Bool;
        if (var107) {
            var25 = null;
            var2 = this;
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var28 = false;
            } else {
                var var111: LevelMap;
                if (this._level == null) {
                    var111 = null;
                } else {
                    var111 = this._level.map;
                }
                var eCx2: Int;
                eCx2 = e.cx;
                var eCy2: Int;
                eCy2 = e.cy;
                var28 = eCx2 < 0 || eCx2 >= var111.wid || eCy2 < 0 || eCy2 >= var111.hei || var111.collisions[eCx2 + eCy2 * var111.wid] & 1 != 0;
            }
        } else {
            return false;
        }
        if (var28) {
            if (!super.sightCheckCase(e.cx - 1, e.cy, false, null)) {
                return super.sightCheckCase(e.cx + 1, e.cy, false, null);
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
            if (this._level == null) {
                var190 = null;
            } else {
                var190 = this._level.map;
            }
            var var21: LevelMap;
            var var39: Bool;
            if (var152 >= 0 && var152 < var190.wid && var165 >= 0 && var165 < var190.hei) {
                if (var152 < 0 || var152 >= var190.wid || var165 < 0 || var165 >= var190.hei || var190.collisions[var152 + var165 * var190.wid] & 1 != 0 && var190.collisions[var152 + var165 * var190.wid] & 4 == 0) {
                    if (this._level == null) {
                        var21 = null;
                    } else {
                        var21 = this._level.map;
                    }
                    if (var152 >= 0 && var152 < var21.wid && var165 >= 0 && var165 < var21.hei) {
                        if (var21.collisions[var152 + var165 * var21.wid] & 8 != 0) {
                            if (var152 < 0 || var152 >= var21.wid || var165 + 1 < 0 || var165 + 1 >= var21.hei || var21.collisions[var152 + (var165 + 1) * var21.wid] & 1 != 0) {
                                var39 = var152 >= 0 && var152 < var21.wid && var165 - 1 >= 0 && var165 - 1 < var21.hei && var21.collisions[var152 + (var165 - 1) * var21.wid] & 512 != 0;
                            } else {
                                var39 = true;
                            }
                        } else {
                            var39 = false;
                        }
                    } else {
                        var39 = false;
                    }
                } else {
                    var39 = true;
                }
            } else {
                if (this._level == null) {
                    var21 = null;
                } else {
                    var21 = this._level.map;
                }
                if (var152 >= 0 && var152 < var21.wid && var165 >= 0 && var165 < var21.hei) {
                    if (var21.collisions[var152 + var165 * var21.wid] & 8 != 0) {
                        if (var152 < 0 || var152 >= var21.wid || var165 + 1 < 0 || var165 + 1 >= var21.hei || var21.collisions[var152 + (var165 + 1) * var21.wid] & 1 != 0) {
                            var39 = var152 >= 0 && var152 < var21.wid && var165 - 1 >= 0 && var165 - 1 < var21.hei && var21.collisions[var152 + (var165 - 1) * var21.wid] & 512 != 0;
                        } else {
                            var39 = true;
                        }
                    } else {
                        var39 = false;
                    }
                } else {
                    var39 = false;
                }
            }
            var var41: Bool;
            if (!var39) {
                var var276: LevelMap;
                if (this._level == null) {
                    var276 = null;
                } else {
                    var276 = this._level.map;
                }
                var var278: Int;
                var278 = cast(var25, Int);
                var var281: Int;
                var281 = var152 + var165 * var276.wid;
                if (var281 >= var276.fastSpots.length) {
                    var41 = false;
                } else {
                    var var42: SpotFlags;
                    var42 = var276.fastSpots[var281];
                    if (var42 != null) {
                        var var289: Int;
                        if (var278 > 31) {
                            var289 = var42.high;
                        } else {
                            var289 = var42.low;
                        }
                        var41 = var289 & 1 << var278 != 0;
                    } else {
                        var41 = false;
                    }
                }
            } else {
                var41 = true;
            }
            var var405: Bool;
            if (var41) {
                var var295: LevelMap;
                if (this._level == null) {
                    var295 = null;
                } else {
                    var295 = this._level.map;
                }
                var var37: LevelMap;
                var var43: Bool;
                if (var174 >= 0 && var174 < var295.wid && var187 >= 0 && var187 < var295.hei) {
                    if (var174 < 0 || var174 >= var295.wid || var187 < 0 || var187 >= var295.hei || var295.collisions[var174 + var187 * var295.wid] & 1 != 0 && var295.collisions[var174 + var187 * var295.wid] & 4 == 0) {
                        if (this._level == null) {
                            var37 = null;
                        } else {
                            var37 = this._level.map;
                        }
                        if (var174 >= 0 && var174 < var37.wid && var187 >= 0 && var187 < var37.hei) {
                            if (var37.collisions[var174 + var187 * var37.wid] & 8 != 0) {
                                if (var174 < 0 || var174 >= var37.wid || var187 + 1 < 0 || var187 + 1 >= var37.hei || var37.collisions[var174 + (var187 + 1) * var37.wid] & 1 != 0) {
                                    var43 = var174 >= 0 && var174 < var37.wid && var187 - 1 >= 0 && var187 - 1 < var37.hei && var37.collisions[var174 + (var187 - 1) * var37.wid] & 512 != 0;
                                } else {
                                    var43 = true;
                                }
                            } else {
                                var43 = false;
                            }
                        } else {
                            var43 = false;
                        }
                    } else {
                        var43 = true;
                    }
                } else {
                    if (this._level == null) {
                        var37 = null;
                    } else {
                        var37 = this._level.map;
                    }
                    if (var174 >= 0 && var174 < var37.wid && var187 >= 0 && var187 < var37.hei) {
                        if (var37.collisions[var174 + var187 * var37.wid] & 8 != 0) {
                            if (var174 < 0 || var174 >= var37.wid || var187 + 1 < 0 || var187 + 1 >= var37.hei || var37.collisions[var174 + (var187 + 1) * var37.wid] & 1 != 0) {
                                var43 = var174 >= 0 && var174 < var37.wid && var187 - 1 >= 0 && var187 - 1 < var37.hei && var37.collisions[var174 + (var187 - 1) * var37.wid] & 512 != 0;
                            } else {
                                var43 = true;
                            }
                        } else {
                            var43 = false;
                        }
                    } else {
                        var43 = false;
                    }
                }
                var var44: Bool;
                if (!var43) {
                    var var386: LevelMap;
                    if (this._level == null) {
                        var386 = null;
                    } else {
                        var386 = this._level.map;
                    }
                    var var388: Int;
                    var388 = cast(var25, Int);
                    var var391: Int;
                    var391 = var174 + var187 * var386.wid;
                    if (var391 >= var386.fastSpots.length) {
                        var44 = false;
                    } else {
                        var var396: SpotFlags;
                        var396 = var386.fastSpots[var391];
                        if (var396 != null) {
                            var var400: Int;
                            if (var388 > 31) {
                                var400 = var396.high;
                            } else {
                                var400 = var396.low;
                            }
                            var44 = var400 & 1 << var388 != 0;
                        } else {
                            var44 = false;
                        }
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
            if (var411 > var413) {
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
            var var420: Int = Math.floor((var33 - var31 < 0 ? -var418 : var418));
            var var424: Int = Math.floor(var417 / 2.0);
            var var48: Int = var31;
            var var49: Int = (var31 < var33 ? 1 : -1);
            var var425: Bool = true;
            if (var414) {
                var var51: Int;
                var51 = var32 + 1;
                for (var426 in var188...var51) {
                    var var428: LevelMap;
                    if (var2._level == null) {
                        var428 = null;
                    } else {
                        var428 = var2._level.map;
                    }
                    var var461: LevelMap;
                    var var57: Bool;
                    if (var48 >= 0 && var48 < var428.wid && var426 >= 0 && var426 < var428.hei) {
                        var var447: Bool;
                        if (var48 >= 0 && var48 < var428.wid && var426 >= 0 && var426 < var428.hei) {
                            var wid2: Int;
                            wid2 = var428.wid;
                            var447 = var428.collisions[var48 + var426 * var428.wid] & 1 != 0;
                        } else {
                            var447 = true;
                        }
                        if (var447) {
                            var wid3: Int;
                            wid3 = var428.wid;
                            if (var428.collisions[var48 + var426 * var428.wid] & 4 == 0) {
                                if (var2._level == null) {
                                    var461 = null;
                                } else {
                                    var461 = var2._level.map;
                                }
                                if (var48 >= 0 && var48 < var461.wid && var426 >= 0 && var426 < var461.hei) {
                                    if (var461.collisions[var48 + var426 * var461.wid] & 8 != 0) {
                                        if (var48 < 0 || var48 >= var461.wid || var426 + 1 < 0 || var426 + 1 >= var461.hei || var461.collisions[var48 + (var426 + 1) * var461.wid] & 1 != 0) {
                                            var57 = var48 >= 0 && var48 < var461.wid && var426 - 1 >= 0 && var426 - 1 < var461.hei && var461.collisions[var48 + (var426 - 1) * var461.wid] & 512 != 0;
                                        } else {
                                            var57 = true;
                                        }
                                    } else {
                                        var57 = false;
                                    }
                                } else {
                                    var57 = false;
                                }
                            } else {
                                var57 = true;
                            }
                        } else {
                            var57 = true;
                        }
                    } else {
                        if (var2._level == null) {
                            var461 = null;
                        } else {
                            var461 = var2._level.map;
                        }
                        if (var48 >= 0 && var48 < var461.wid && var426 >= 0 && var426 < var461.hei) {
                            if (var461.collisions[var48 + var426 * var461.wid] & 8 != 0) {
                                if (var48 < 0 || var48 >= var461.wid || var426 + 1 < 0 || var426 + 1 >= var461.hei || var461.collisions[var48 + (var426 + 1) * var461.wid] & 1 != 0) {
                                    var57 = var48 >= 0 && var48 < var461.wid && var426 - 1 >= 0 && var426 - 1 < var461.hei && var461.collisions[var48 + (var426 - 1) * var461.wid] & 512 != 0;
                                } else {
                                    var57 = true;
                                }
                            } else {
                                var57 = false;
                            }
                        } else {
                            var57 = false;
                        }
                    }
                    var var59: Bool;
                    if (!var57) {
                        var var515: LevelMap;
                        if (var2._level == null) {
                            var515 = null;
                        } else {
                            var515 = var2._level.map;
                        }
                        var var517: Int;
                        var517 = cast(var25, Int);
                        var wid4: Int;
                        wid4 = var515.wid;
                        var var520: Int;
                        var520 = var48 + var426 * var515.wid;
                        if (var520 >= var515.fastSpots.length) {
                            var59 = false;
                        } else {
                            var var525: SpotFlags;
                            var525 = var515.fastSpots[var520];
                            if (var525 != null) {
                                var var529: Int;
                                if (var517 > 31) {
                                    var529 = var525.high;
                                } else {
                                    var529 = var525.low;
                                }
                                var59 = var529 & 1 << var517 != 0;
                            } else {
                                var59 = false;
                            }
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
                var var541: Int;
                var541 = var32 + 1;
                for (var542 in var188...var541) {
                    var var544: LevelMap;
                    if (var2._level == null) {
                        var544 = null;
                    } else {
                        var544 = var2._level.map;
                    }
                    var var580: LevelMap;
                    var var635: Bool;
                    if (var542 >= 0 && var542 < var544.wid && var48 >= 0 && var48 < var544.hei) {
                        var var566: Bool;
                        if (var542 >= 0 && var542 < var544.wid && var48 >= 0 && var48 < var544.hei) {
                            var wid5: Int;
                            wid5 = var544.wid;
                            var566 = var544.collisions[var542 + var48 * var544.wid] & 1 != 0;
                        } else {
                            var566 = true;
                        }
                        if (var566) {
                            var wid6: Int;
                            wid6 = var544.wid;
                            if (var544.collisions[var542 + var48 * var544.wid] & 4 == 0) {
                                if (var2._level == null) {
                                    var580 = null;
                                } else {
                                    var580 = var2._level.map;
                                }
                                if (var542 >= 0 && var542 < var580.wid && var48 >= 0 && var48 < var580.hei) {
                                    if (var580.collisions[var542 + var48 * var580.wid] & 8 != 0) {
                                        if (var542 < 0 || var542 >= var580.wid || var48 + 1 < 0 || var48 + 1 >= var580.hei || var580.collisions[var542 + (var48 + 1) * var580.wid] & 1 != 0) {
                                            var635 = var542 >= 0 && var542 < var580.wid && var48 - 1 >= 0 && var48 - 1 < var580.hei && var580.collisions[var542 + (var48 - 1) * var580.wid] & 512 != 0;
                                        } else {
                                            var635 = true;
                                        }
                                    } else {
                                        var635 = false;
                                    }
                                } else {
                                    var635 = false;
                                }
                            } else {
                                var635 = true;
                            }
                        } else {
                            var635 = true;
                        }
                    } else {
                        if (var2._level == null) {
                            var580 = null;
                        } else {
                            var580 = var2._level.map;
                        }
                        if (var542 >= 0 && var542 < var580.wid && var48 >= 0 && var48 < var580.hei) {
                            if (var580.collisions[var542 + var48 * var580.wid] & 8 != 0) {
                                if (var542 < 0 || var542 >= var580.wid || var48 + 1 < 0 || var48 + 1 >= var580.hei || var580.collisions[var542 + (var48 + 1) * var580.wid] & 1 != 0) {
                                    var635 = var542 >= 0 && var542 < var580.wid && var48 - 1 >= 0 && var48 - 1 < var580.hei && var580.collisions[var542 + (var48 - 1) * var580.wid] & 512 != 0;
                                } else {
                                    var635 = true;
                                }
                            } else {
                                var635 = false;
                            }
                        } else {
                            var635 = false;
                        }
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
                        wid7 = var637.wid;
                        var var642: Int;
                        var642 = var542 + var48 * var637.wid;
                        if (var642 >= var637.fastSpots.length) {
                            var645 = false;
                        } else {
                            var var648: SpotFlags;
                            var648 = var637.fastSpots[var642];
                            if (var648 != null) {
                                var var652: Int;
                                if (var639 > 31) {
                                    var652 = var648.high;
                                } else {
                                    var652 = var648.low;
                                }
                                var645 = var652 & 1 << var639 != 0;
                            } else {
                                var645 = false;
                            }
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
        if (isPositionEmptyWithoutOneWay2(var152, var165) && isPositionEmptyWithoutOneWay2(var174, var187)) {
            var var669: Int = var187 - var165;
            var670 = var174 - var152;
            var672 = (var669 < 0 ? -var669 : var669);
        } else {
            return false;
        }
        var var674: Int = (var670 < 0 ? -var670 : var670);
        var var675: Bool = var672 > var674;
        if (var672 > var674) {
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
        var var683: Int = Math.floor((var665 - var663 < 0 ? -var679 : var679));
        var var687: Int = Math.floor(var678 / 2.0);
        var var688: Int = var663;
        var var689: Int = (var663 < var665 ? 1 : -1);
        var var690: Bool = true;
        if (var675) {
            var var693: Int = var664 + 1;
            for (var694 in var662...var693) {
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
            var var703: Int = var664 + 1;
            for (var704 in var662...var703) {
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

    public override function postUpdate(): Void {
        super.postUpdate();
        this.teleJump.updateJump();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public function onJumpEnd(): Void {
        super.setPosPixel(this.jumpData.jumpTo.x, this.jumpData.jumpTo.y);
        this.teleJump.playHitSfx(null, null, false, 0.0, null);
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
                    var var43: LevelMap;
                    if (this._level == null) {
                        var43 = null;
                    } else {
                        var43 = this._level.map;
                    }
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
                    var208 = super.sightCheckCase(var197, e1.cy, false, null) || super.sightCheckCase(e1.cx + 1, e1.cy, false, null);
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
                    if (null != null) {
                        var var253: Int;
                        var253 = var217;
                        var var52: Int;
                        var52 = var230;
                        var var53: Int;
                        var53 = var239;
                        var var54: Int;
                        var54 = var252;
                        var var255: LevelMap;
                        if (this._level == null) {
                            var255 = null;
                        } else {
                            var255 = this._level.map;
                        }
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
                                    if (false) {
                                        if (this._level == null) {
                                            var46 = null;
                                        } else {
                                            var46 = this._level.map;
                                        }
                                        if (var217 >= 0 && var217 < var46.wid && var230 >= 0 && var230 < var46.hei) {
                                            if (var46.collisions[var217 + var230 * var46.wid] & 8 != 0) {
                                                if (var217 < 0 || var217 >= var46.wid || var230 + 1 < 0 || var230 + 1 >= var46.hei || var46.collisions[var217 + (var230 + 1) * var46.wid] & 1 != 0) {
                                                    var60 = var217 >= 0 && var217 < var46.wid && var230 - 1 >= 0 && var230 - 1 < var46.hei && var46.collisions[var217 + (var230 - 1) * var46.wid] & 512 != 0;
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
                                        var60 = false;
                                    }
                                } else {
                                    var60 = true;
                                }
                            } else {
                                var60 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var46 = null;
                                } else {
                                    var46 = this._level.map;
                                }
                                if (var217 >= 0 && var217 < var46.wid && var230 >= 0 && var230 < var46.hei) {
                                    if (var46.collisions[var217 + var230 * var46.wid] & 8 != 0) {
                                        if (var217 < 0 || var217 >= var46.wid || var230 + 1 < 0 || var230 + 1 >= var46.hei || var46.collisions[var217 + (var230 + 1) * var46.wid] & 1 != 0) {
                                            var60 = var217 >= 0 && var217 < var46.wid && var230 - 1 >= 0 && var230 - 1 < var46.hei && var46.collisions[var217 + (var230 - 1) * var46.wid] & 512 != 0;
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
                                var60 = false;
                            }
                        }
                        var var62: Bool;
                        if (!var60) {
                            var var341: LevelMap;
                            if (this._level == null) {
                                var341 = null;
                            } else {
                                var341 = this._level.map;
                            }
                            var var343: Int;
                            var343 = cast(null, Int);
                            var wid6: Int;
                            wid6 = var341.wid;
                            var var346: Int;
                            var346 = var217 + var230 * var341.wid;
                            if (var346 >= var341.fastSpots.length) {
                                var62 = false;
                            } else {
                                var var63: SpotFlags;
                                var63 = var341.fastSpots[var346];
                                if (var63 != null) {
                                    var var353: Int;
                                    if (var343 > 31) {
                                        var353 = var63.high;
                                    } else {
                                        var353 = var63.low;
                                    }
                                    var62 = var353 & 1 << var343 != 0;
                                } else {
                                    var62 = false;
                                }
                            }
                        } else {
                            var62 = true;
                        }
                        var var469: Bool;
                        if (var62) {
                            var var359: LevelMap;
                            if (this._level == null) {
                                var359 = null;
                            } else {
                                var359 = this._level.map;
                            }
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
                                        if (false) {
                                            if (this._level == null) {
                                                var58 = null;
                                            } else {
                                                var58 = this._level.map;
                                            }
                                            if (var239 >= 0 && var239 < var58.wid && var252 >= 0 && var252 < var58.hei) {
                                                if (var58.collisions[var239 + var252 * var58.wid] & 8 != 0) {
                                                    if (var239 < 0 || var239 >= var58.wid || var252 + 1 < 0 || var252 + 1 >= var58.hei || var58.collisions[var239 + (var252 + 1) * var58.wid] & 1 != 0) {
                                                        var65 = var239 >= 0 && var239 < var58.wid && var252 - 1 >= 0 && var252 - 1 < var58.hei && var58.collisions[var239 + (var252 - 1) * var58.wid] & 512 != 0;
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
                                            var65 = false;
                                        }
                                    } else {
                                        var65 = true;
                                    }
                                } else {
                                    var65 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var58 = null;
                                    } else {
                                        var58 = this._level.map;
                                    }
                                    if (var239 >= 0 && var239 < var58.wid && var252 >= 0 && var252 < var58.hei) {
                                        if (var58.collisions[var239 + var252 * var58.wid] & 8 != 0) {
                                            if (var239 < 0 || var239 >= var58.wid || var252 + 1 < 0 || var252 + 1 >= var58.hei || var58.collisions[var239 + (var252 + 1) * var58.wid] & 1 != 0) {
                                                var65 = var239 >= 0 && var239 < var58.wid && var252 - 1 >= 0 && var252 - 1 < var58.hei && var58.collisions[var239 + (var252 - 1) * var58.wid] & 512 != 0;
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
                                    var65 = false;
                                }
                            }
                            var var66: Bool;
                            if (!var65) {
                                var var450: LevelMap;
                                if (this._level == null) {
                                    var450 = null;
                                } else {
                                    var450 = this._level.map;
                                }
                                var var452: Int;
                                var452 = cast(null, Int);
                                var wid9: Int;
                                wid9 = var450.wid;
                                var var455: Int;
                                var455 = var239 + var252 * var450.wid;
                                if (var455 >= var450.fastSpots.length) {
                                    var66 = false;
                                } else {
                                    var var460: SpotFlags;
                                    var460 = var450.fastSpots[var455];
                                    if (var460 != null) {
                                        var var464: Int;
                                        if (var452 > 31) {
                                            var464 = var460.high;
                                        } else {
                                            var464 = var460.low;
                                        }
                                        var66 = var464 & 1 << var452 != 0;
                                    } else {
                                        var66 = false;
                                    }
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
                            if (var475 > var477) {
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
                            var484 = Math.floor((var54 - var52 < 0 ? -var482 : var482));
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
                                    var var492: LevelMap;
                                    if (this._level == null) {
                                        var492 = null;
                                    } else {
                                        var492 = this._level.map;
                                    }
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
                                                if (false) {
                                                    if (this._level == null) {
                                                        var525 = null;
                                                    } else {
                                                        var525 = this._level.map;
                                                    }
                                                    if (var70 >= 0 && var70 < var525.wid && var490 >= 0 && var490 < var525.hei) {
                                                        if (var525.collisions[var70 + var490 * var525.wid] & 8 != 0) {
                                                            if (var70 < 0 || var70 >= var525.wid || var490 + 1 < 0 || var490 + 1 >= var525.hei || var525.collisions[var70 + (var490 + 1) * var525.wid] & 1 != 0) {
                                                                var79 = var70 >= 0 && var70 < var525.wid && var490 - 1 >= 0 && var490 - 1 < var525.hei && var525.collisions[var70 + (var490 - 1) * var525.wid] & 512 != 0;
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
                                                    var79 = false;
                                                }
                                            } else {
                                                var79 = true;
                                            }
                                        } else {
                                            var79 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var525 = null;
                                            } else {
                                                var525 = this._level.map;
                                            }
                                            if (var70 >= 0 && var70 < var525.wid && var490 >= 0 && var490 < var525.hei) {
                                                if (var525.collisions[var70 + var490 * var525.wid] & 8 != 0) {
                                                    if (var70 < 0 || var70 >= var525.wid || var490 + 1 < 0 || var490 + 1 >= var525.hei || var525.collisions[var70 + (var490 + 1) * var525.wid] & 1 != 0) {
                                                        var79 = var70 >= 0 && var70 < var525.wid && var490 - 1 >= 0 && var490 - 1 < var525.hei && var525.collisions[var70 + (var490 - 1) * var525.wid] & 512 != 0;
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
                                            var79 = false;
                                        }
                                    }
                                    var var81: Bool;
                                    if (!var79) {
                                        var var579: LevelMap;
                                        if (this._level == null) {
                                            var579 = null;
                                        } else {
                                            var579 = this._level.map;
                                        }
                                        var var581: Int;
                                        var581 = cast(null, Int);
                                        var wid11: Int;
                                        wid11 = var579.wid;
                                        var var584: Int;
                                        var584 = var70 + var490 * var579.wid;
                                        if (var584 >= var579.fastSpots.length) {
                                            var81 = false;
                                        } else {
                                            var var589: SpotFlags;
                                            var589 = var579.fastSpots[var584];
                                            if (var589 != null) {
                                                var var593: Int;
                                                if (var581 > 31) {
                                                    var593 = var589.high;
                                                } else {
                                                    var593 = var589.low;
                                                }
                                                var81 = var593 & 1 << var581 != 0;
                                            } else {
                                                var81 = false;
                                            }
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
                                    var var608: LevelMap;
                                    if (this._level == null) {
                                        var608 = null;
                                    } else {
                                        var608 = this._level.map;
                                    }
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
                                                if (false) {
                                                    if (this._level == null) {
                                                        var644 = null;
                                                    } else {
                                                        var644 = this._level.map;
                                                    }
                                                    if (var606 >= 0 && var606 < var644.wid && var70 >= 0 && var70 < var644.hei) {
                                                        if (var644.collisions[var606 + var70 * var644.wid] & 8 != 0) {
                                                            if (var606 < 0 || var606 >= var644.wid || var70 + 1 < 0 || var70 + 1 >= var644.hei || var644.collisions[var606 + (var70 + 1) * var644.wid] & 1 != 0) {
                                                                var699 = var606 >= 0 && var606 < var644.wid && var70 - 1 >= 0 && var70 - 1 < var644.hei && var644.collisions[var606 + (var70 - 1) * var644.wid] & 512 != 0;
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
                                                    var699 = false;
                                                }
                                            } else {
                                                var699 = true;
                                            }
                                        } else {
                                            var699 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var644 = null;
                                            } else {
                                                var644 = this._level.map;
                                            }
                                            if (var606 >= 0 && var606 < var644.wid && var70 >= 0 && var70 < var644.hei) {
                                                if (var644.collisions[var606 + var70 * var644.wid] & 8 != 0) {
                                                    if (var606 < 0 || var606 >= var644.wid || var70 + 1 < 0 || var70 + 1 >= var644.hei || var644.collisions[var606 + (var70 + 1) * var644.wid] & 1 != 0) {
                                                        var699 = var606 >= 0 && var606 < var644.wid && var70 - 1 >= 0 && var70 - 1 < var644.hei && var644.collisions[var606 + (var70 - 1) * var644.wid] & 512 != 0;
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
                                            var699 = false;
                                        }
                                    }
                                    var var709: Bool;
                                    if (!var699) {
                                        var var701: LevelMap;
                                        if (this._level == null) {
                                            var701 = null;
                                        } else {
                                            var701 = this._level.map;
                                        }
                                        var var703: Int;
                                        var703 = cast(null, Int);
                                        var wid14: Int;
                                        wid14 = var701.wid;
                                        var var706: Int;
                                        var706 = var606 + var70 * var701.wid;
                                        if (var706 >= var701.fastSpots.length) {
                                            var709 = false;
                                        } else {
                                            var var712: SpotFlags;
                                            var712 = var701.fastSpots[var706];
                                            if (var712 != null) {
                                                var var716: Int;
                                                if (var703 > 31) {
                                                    var716 = var712.high;
                                                } else {
                                                    var716 = var712.low;
                                                }
                                                var709 = var716 & 1 << var703 != 0;
                                            } else {
                                                var709 = false;
                                            }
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
                        var var82: ((Int, Int) -> Bool);
                        if (false) {
                            var82 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var82 = this.isPositionEmpty;
                        }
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
                            if (var736 > var738) {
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
                            var747 = Math.floor((var729 - var727 < 0 ? -var743 : var743));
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
                        var787 = ((e1Cx8 + e1.xr) * 24.0 < var791 * 24.0 ? -1 : 1);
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
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast super.get_pf().getPoints() : Array<Dynamic>));
        for (var11 in 0...(dh.elementsCount)) {
            var var65: Bool;
            if (!dh.all[var11].out) {
                var item2: tool.CPoint;
                item2 = dh.all[var11].item;
                var var17: Bool;
                var17 = this.move.canGoto(item2.cx, item2.cy);
                if (var17) {
                    var17 = this.aTarget.sightCheckCase(item2.cx, item2.cy - 1, true, null);
                    var17 = var17 && Math.abs(this.aTarget.cx - item2.cx) > 2.0;
                } else {
                    var17 = false;
                }
                var17 = !var17;
                var65 = var17;
            } else {
                var65 = false;
            }
            if (var65) {
                dh.all[var11].out = true;
            }
        }
        for (var74 in 0...(dh.elementsCount)) {
            if (!dh.all[var74].out) {
                var item3: tool.CPoint;
                item3 = dh.all[var74].item;
                var aTarget2: Entity;
                aTarget2 = this.aTarget;
                var var92: Float;
                var92 = aTarget2.cx + aTarget2.xr;
                var var98: Float;
                var98 = aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei;
                var var102: Float;
                var102 = item3.cx + 0.5;
                var var105: Float;
                var105 = item3.cy + 0.5;
                var var108: tool.DecisionHelper.DecisionElement;
                var108 = dh.all[var74];
                var score2: Float;
                score2 = var108.score;
                var var116: Float;
                var116 = Math.sqrt((var92 - var102) * (var92 - var102) + (var98 - var105) * (var98 - var105));
                var108.score = score2 + ((cast 11) >= var116 ? 5.0 : 0.0);
            }
        }
        for (var123 in 0...(dh.elementsCount)) {
            if (!dh.all[var123].out) {
                var var132: tool.DecisionHelper.DecisionElement;
                var132 = dh.all[var123];
                var score3: Float;
                score3 = var132.score;
                var item4: tool.CPoint;
                item4 = dh.all[var123].item;
                var aTarget3: Entity;
                aTarget3 = this.aTarget;
                var var146: Float;
                var146 = aTarget3.cx + aTarget3.xr;
                var var154: Float;
                var154 = aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei;
                var var158: Float;
                var158 = item4.cx + 0.5;
                var var162: Float;
                var162 = item4.cy + 0.5;
                var var170: Float;
                var170 = Math.sqrt((var146 - var158) * (var146 - var158) + (var154 - var162) * (var154 - var162));
                var var185: Bool;
                if (this.aTarget != null) {
                    var aTarget4: Entity;
                    aTarget4 = this.aTarget;
                    var aTargetDir: Int;
                    aTargetDir = this.aTarget.dir;
                    var var173: Int;
                    if (this == null) {
                        var173 = aTarget4.dir;
                    } else {
                        var173 = ((this.cx + this.xr) * 24.0 < (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1);
                    }
                    var185 = aTargetDir == var173;
                } else {
                    var185 = false;
                }
                var var193: Float;
                var193 = (var185 && Math.abs(this.aTarget.cy - this.cy) <= 2.0 ? 0.5 : 0.33);
                var132.score = score3 + ((cast 11) * var193 < var170 ? 5.0 : 0.0);
            }
        }
        for (var199 in 0...(dh.elementsCount)) {
            if (!dh.all[var199].out) {
                var var208: tool.DecisionHelper.DecisionElement;
                var208 = dh.all[var199];
                var score4: Float;
                score4 = var208.score;
                var item5: tool.CPoint;
                item5 = dh.all[var199].item;
                var pf: Platform;
                pf = super.get_pf();
                var cx2: Int;
                cx2 = item5.cx;
                var var222: Int;
                var222 = cx2 - pf.left;
                var var227: Int;
                var227 = pf.left + pf.wid - 1 - cx2;
                var var228: Int;
                if (var222 < var227) {
                    var228 = var222;
                } else {
                    var228 = var227;
                }
                var var243: Bool;
                if (var228 == 0) {
                    var var40: LevelMap;
                    if (this._level == null) {
                        var40 = null;
                    } else {
                        var40 = this._level.map;
                    }
                    var cx3: Int;
                    cx3 = item5.cx;
                    var cy2: Int;
                    cy2 = item5.cy;
                    var var237: Int;
                    if (cx3 >= 0 && cx3 < var40.wid && cy2 >= 0 && cy2 < var40.hei) {
                        var237 = var40.decoGrid[cx3 + cy2 * var40.wid];
                    } else {
                        var237 = 0;
                    }
                    var243 = var237 & 65536 != 0;
                } else {
                    var243 = false;
                }
                var208.score = score4 + (var243 ? 3.0 : 0.0);
            }
        }
        for (var248 in 0...(dh.elementsCount)) {
            if (!dh.all[var248].out) {
                var item6: tool.CPoint;
                item6 = dh.all[var248].item;
                var aTarget5: Entity;
                aTarget5 = this.aTarget;
                var var266: Float;
                var266 = aTarget5.cx + aTarget5.xr;
                var var274: Float;
                var274 = aTarget5.cy + aTarget5.yr - 0.020833333333333332 * aTarget5.hei;
                var var278: Float;
                var278 = item6.cx + 0.5;
                var var282: Float;
                var282 = item6.cy + 0.5;
                var var285: tool.DecisionHelper.DecisionElement;
                var285 = dh.all[var248];
                var285.score += -Math.sqrt((var266 - var278) * (var266 - var278) + (var274 - var282) * (var274 - var282)) * 0.1;
            }
        }
        for (var303 in 0...(dh.elementsCount)) {
            if (!dh.all[var303].out) {
                dh.all[var303].item;
                var var319: tool.DecisionHelper.DecisionElement;
                var319 = dh.all[var303];
                var319.score += Math.random() * 5.0;
            }
        }
        return dh.getBest();
    }

    public override function getMoveSpeedMul(): Float {
        return super.getMoveSpeedMul() * (this.aTarget != null ? 3 : 1);
    }

    public override function behaviourAi(): Void {
        var var19: Bool;
        if (this._level != null) {
            var var3: LevelMap;
            if (this._level == null) {
                var3 = null;
            } else {
                var3 = this._level.map;
            }
            if (var3 != null) {
                var var88: LevelMap;
                if (this._level == null) {
                    var88 = null;
                } else {
                    var88 = this._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var var90: Int;
                var90 = this.cy + 1;
                var var113: LevelMap;
                var var115: Int;
                var var116: Int;
                if (cx2 < 0 || cx2 >= var88.wid || var90 < 0 || var90 >= var88.hei || var88.collisions[cx2 + var90 * var88.wid] & 1 != 0) {
                    var yr2: Float;
                    yr2 = this.yr;
                    var var9: LevelMap;
                    if (this._level == null) {
                        var9 = null;
                    } else {
                        var9 = this._level.map;
                    }
                    var groundYr: Float;
                    groundYr = var9.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var19 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var113 = null;
                            } else {
                                var113 = this._level.map;
                            }
                            var115 = this.cx;
                            var116 = this.cy;
                            var19 = var115 >= 0 && var115 < var113.wid && var116 >= 0 && var116 < var113.hei && var113.collisions[var115 + var116 * var113.wid] & 512 != 0;
                        } else {
                            var19 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var113 = null;
                        } else {
                            var113 = this._level.map;
                        }
                        var115 = this.cx;
                        var116 = this.cy;
                        var19 = var115 >= 0 && var115 < var113.wid && var116 >= 0 && var116 < var113.hei && var113.collisions[var115 + var116 * var113.wid] & 512 != 0;
                    } else {
                        var19 = false;
                    }
                }
            } else {
                var19 = false;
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
                        var159 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                        var139 = var146 * var146 + var159 * var159;
                    }
                    var138 = Math.sqrt(var139);
                }
                var var34: Bool;
                if (this.aTarget != null) {
                    var aTarget4: Entity;
                    aTarget4 = this.aTarget;
                    var34 = this.aTarget.dir == ((this.cx + this.xr) * 24.0 < (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1);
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
                        var tx: Int;
                        if (Math.abs(this.aTarget.cx - rightCx) < var202) {
                            tx = leftCx;
                        } else {
                            tx = rightCx;
                        }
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
                        var240 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget5.cy + aTarget5.yr - 0.020833333333333332 * aTarget5.hei);
                        var215 = var225 * var225 + var240 * var240;
                    }
                    var213 = Math.sqrt(var215);
                }
                var var286: Bool;
                if ((cast 11) >= var213) {
                    var aTarget6: Entity;
                    aTarget6 = this.aTarget;
                    var var273: Bool;
                    if (!Std.is(aTarget6, en.inter.Door) && !Std.is(aTarget6, en.active.EtheralDoorSocle)) {
                        var273 = false;
                    } else {
                        var var253: LevelMap;
                        if (this._level == null) {
                            var253 = null;
                        } else {
                            var253 = this._level.map;
                        }
                        var cx3: Int;
                        cx3 = aTarget6.cx;
                        var cy2: Int;
                        cy2 = aTarget6.cy;
                        var273 = cx3 < 0 || cx3 >= var253.wid || cy2 < 0 || cy2 >= var253.hei || var253.collisions[cx3 + cy2 * var253.wid] & 1 != 0;
                    }
                    if (var273) {
                        var286 = super.sightCheckCase(aTarget6.cx - 1, aTarget6.cy, false, null) || super.sightCheckCase(aTarget6.cx + 1, aTarget6.cy, false, null);
                    } else {
                        var var295: Int;
                        var295 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                        var var308: Int;
                        var308 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                        var var317: Int;
                        var317 = Std.int((aTarget6.cx + aTarget6.xr) * 24.0 / 24.0);
                        var var330: Int;
                        var330 = Std.int(((aTarget6.cy + aTarget6.yr) * 24.0 - aTarget6.hei * 0.5) / 24.0);
                        if (null != null) {
                            var var331: Int;
                            var331 = var295;
                            var var332: Int;
                            var332 = var308;
                            var var333: Int;
                            var333 = var317;
                            var var50: Int;
                            var50 = var330;
                            var var335: LevelMap;
                            if (this._level == null) {
                                var335 = null;
                            } else {
                                var335 = this._level.map;
                            }
                            var var368: LevelMap;
                            var var55: Bool;
                            if (var295 >= 0 && var295 < var335.wid && var308 >= 0 && var308 < var335.hei) {
                                if (var295 < 0 || var295 >= var335.wid || var308 < 0 || var308 >= var335.hei || var335.collisions[var295 + var308 * var335.wid] & 1 != 0 && var335.collisions[var295 + var308 * var335.wid] & 4 == 0) {
                                    if (this._level == null) {
                                        var368 = null;
                                    } else {
                                        var368 = this._level.map;
                                    }
                                    if (var295 >= 0 && var295 < var368.wid && var308 >= 0 && var308 < var368.hei) {
                                        if (var368.collisions[var295 + var308 * var368.wid] & 8 != 0) {
                                            if (var295 < 0 || var295 >= var368.wid || var308 + 1 < 0 || var308 + 1 >= var368.hei || var368.collisions[var295 + (var308 + 1) * var368.wid] & 1 != 0) {
                                                var55 = var295 >= 0 && var295 < var368.wid && var308 - 1 >= 0 && var308 - 1 < var368.hei && var368.collisions[var295 + (var308 - 1) * var368.wid] & 512 != 0;
                                            } else {
                                                var55 = true;
                                            }
                                        } else {
                                            var55 = false;
                                        }
                                    } else {
                                        var55 = false;
                                    }
                                } else {
                                    var55 = true;
                                }
                            } else {
                                if (this._level == null) {
                                    var368 = null;
                                } else {
                                    var368 = this._level.map;
                                }
                                if (var295 >= 0 && var295 < var368.wid && var308 >= 0 && var308 < var368.hei) {
                                    if (var368.collisions[var295 + var308 * var368.wid] & 8 != 0) {
                                        if (var295 < 0 || var295 >= var368.wid || var308 + 1 < 0 || var308 + 1 >= var368.hei || var368.collisions[var295 + (var308 + 1) * var368.wid] & 1 != 0) {
                                            var55 = var295 >= 0 && var295 < var368.wid && var308 - 1 >= 0 && var308 - 1 < var368.hei && var368.collisions[var295 + (var308 - 1) * var368.wid] & 512 != 0;
                                        } else {
                                            var55 = true;
                                        }
                                    } else {
                                        var55 = false;
                                    }
                                } else {
                                    var55 = false;
                                }
                            }
                            var var58: Bool;
                            if (!var55) {
                                var var422: LevelMap;
                                if (this._level == null) {
                                    var422 = null;
                                } else {
                                    var422 = this._level.map;
                                }
                                var var424: Int;
                                var424 = cast(null, Int);
                                var var427: Int;
                                var427 = var295 + var308 * var422.wid;
                                if (var427 >= var422.fastSpots.length) {
                                    var58 = false;
                                } else {
                                    var var59: SpotFlags;
                                    var59 = var422.fastSpots[var427];
                                    if (var59 != null) {
                                        var var432: Int;
                                        if (var424 > 31) {
                                            var432 = var59.high;
                                        } else {
                                            var432 = var59.low;
                                        }
                                        var58 = var432 & 1 << var424 != 0;
                                    } else {
                                        var58 = false;
                                    }
                                }
                            } else {
                                var58 = true;
                            }
                            var var548: Bool;
                            if (var58) {
                                var var438: LevelMap;
                                if (this._level == null) {
                                    var438 = null;
                                } else {
                                    var438 = this._level.map;
                                }
                                var var21: LevelMap;
                                var var61: Bool;
                                if (var317 >= 0 && var317 < var438.wid && var330 >= 0 && var330 < var438.hei) {
                                    if (var317 < 0 || var317 >= var438.wid || var330 < 0 || var330 >= var438.hei || var438.collisions[var317 + var330 * var438.wid] & 1 != 0 && var438.collisions[var317 + var330 * var438.wid] & 4 == 0) {
                                        if (this._level == null) {
                                            var21 = null;
                                        } else {
                                            var21 = this._level.map;
                                        }
                                        if (var317 >= 0 && var317 < var21.wid && var330 >= 0 && var330 < var21.hei) {
                                            if (var21.collisions[var317 + var330 * var21.wid] & 8 != 0) {
                                                if (var317 < 0 || var317 >= var21.wid || var330 + 1 < 0 || var330 + 1 >= var21.hei || var21.collisions[var317 + (var330 + 1) * var21.wid] & 1 != 0) {
                                                    var61 = var317 >= 0 && var317 < var21.wid && var330 - 1 >= 0 && var330 - 1 < var21.hei && var21.collisions[var317 + (var330 - 1) * var21.wid] & 512 != 0;
                                                } else {
                                                    var61 = true;
                                                }
                                            } else {
                                                var61 = false;
                                            }
                                        } else {
                                            var61 = false;
                                        }
                                    } else {
                                        var61 = true;
                                    }
                                } else {
                                    if (this._level == null) {
                                        var21 = null;
                                    } else {
                                        var21 = this._level.map;
                                    }
                                    if (var317 >= 0 && var317 < var21.wid && var330 >= 0 && var330 < var21.hei) {
                                        if (var21.collisions[var317 + var330 * var21.wid] & 8 != 0) {
                                            if (var317 < 0 || var317 >= var21.wid || var330 + 1 < 0 || var330 + 1 >= var21.hei || var21.collisions[var317 + (var330 + 1) * var21.wid] & 1 != 0) {
                                                var61 = var317 >= 0 && var317 < var21.wid && var330 - 1 >= 0 && var330 - 1 < var21.hei && var21.collisions[var317 + (var330 - 1) * var21.wid] & 512 != 0;
                                            } else {
                                                var61 = true;
                                            }
                                        } else {
                                            var61 = false;
                                        }
                                    } else {
                                        var61 = false;
                                    }
                                }
                                var var62: Bool;
                                if (!var61) {
                                    var var529: LevelMap;
                                    if (this._level == null) {
                                        var529 = null;
                                    } else {
                                        var529 = this._level.map;
                                    }
                                    var var531: Int;
                                    var531 = cast(null, Int);
                                    var var534: Int;
                                    var534 = var317 + var330 * var529.wid;
                                    if (var534 >= var529.fastSpots.length) {
                                        var62 = false;
                                    } else {
                                        var var539: SpotFlags;
                                        var539 = var529.fastSpots[var534];
                                        if (var539 != null) {
                                            var var543: Int;
                                            if (var531 > 31) {
                                                var543 = var539.high;
                                            } else {
                                                var543 = var539.low;
                                            }
                                            var62 = var543 & 1 << var531 != 0;
                                        } else {
                                            var62 = false;
                                        }
                                    }
                                } else {
                                    var62 = true;
                                }
                                var548 = !var62;
                            } else {
                                var548 = true;
                            }
                            if (var548) {
                                var286 = false;
                            } else {
                                var var551: Int;
                                var551 = var330 - var308;
                                var var552: Int;
                                var552 = var317 - var295;
                                var var554: Int;
                                var554 = (var551 < 0 ? -var551 : var551);
                                var var556: Int;
                                var556 = (var552 < 0 ? -var552 : var552);
                                var var557: Bool;
                                var557 = var554 > var556;
                                if (var554 > var556) {
                                    var331 = var308;
                                    var332 = var295;
                                    var333 = var330;
                                    var50 = var317;
                                }
                                if (var333 < var331) {
                                    var var558: Int;
                                    var558 = var331;
                                    var331 = var333;
                                    var333 = var558;
                                    var var559: Int;
                                    var559 = var332;
                                    var332 = var50;
                                    var50 = var559;
                                }
                                var var560: Int;
                                var560 = var333 - var331;
                                var var561: Int;
                                var561 = var50 - var332;
                                var var563: Int;
                                var563 = Math.floor((var50 - var332 < 0 ? -var561 : var561));
                                var var567: Int;
                                var567 = Math.floor(var560 / 2.0);
                                var var66: Int;
                                var66 = var332;
                                var var67: Int;
                                var67 = (var332 < var50 ? 1 : -1);
                                var var568: Bool;
                                var568 = true;
                                if (var557) {
                                    var var69: Int;
                                    var69 = var333 + 1;
                                    for (var569 in var331...var69) {
                                        var var571: LevelMap;
                                        if (this._level == null) {
                                            var571 = null;
                                        } else {
                                            var571 = this._level.map;
                                        }
                                        var var604: LevelMap;
                                        var var75: Bool;
                                        if (var66 >= 0 && var66 < var571.wid && var569 >= 0 && var569 < var571.hei) {
                                            var var590: Bool;
                                            if (var66 >= 0 && var66 < var571.wid && var569 >= 0 && var569 < var571.hei) {
                                                var wid2: Int;
                                                wid2 = var571.wid;
                                                var590 = var571.collisions[var66 + var569 * var571.wid] & 1 != 0;
                                            } else {
                                                var590 = true;
                                            }
                                            if (var590) {
                                                var wid3: Int;
                                                wid3 = var571.wid;
                                                if (var571.collisions[var66 + var569 * var571.wid] & 4 == 0) {
                                                    if (this._level == null) {
                                                        var604 = null;
                                                    } else {
                                                        var604 = this._level.map;
                                                    }
                                                    if (var66 >= 0 && var66 < var604.wid && var569 >= 0 && var569 < var604.hei) {
                                                        if (var604.collisions[var66 + var569 * var604.wid] & 8 != 0) {
                                                            if (var66 < 0 || var66 >= var604.wid || var569 + 1 < 0 || var569 + 1 >= var604.hei || var604.collisions[var66 + (var569 + 1) * var604.wid] & 1 != 0) {
                                                                var75 = var66 >= 0 && var66 < var604.wid && var569 - 1 >= 0 && var569 - 1 < var604.hei && var604.collisions[var66 + (var569 - 1) * var604.wid] & 512 != 0;
                                                            } else {
                                                                var75 = true;
                                                            }
                                                        } else {
                                                            var75 = false;
                                                        }
                                                    } else {
                                                        var75 = false;
                                                    }
                                                } else {
                                                    var75 = true;
                                                }
                                            } else {
                                                var75 = true;
                                            }
                                        } else {
                                            if (this._level == null) {
                                                var604 = null;
                                            } else {
                                                var604 = this._level.map;
                                            }
                                            if (var66 >= 0 && var66 < var604.wid && var569 >= 0 && var569 < var604.hei) {
                                                if (var604.collisions[var66 + var569 * var604.wid] & 8 != 0) {
                                                    if (var66 < 0 || var66 >= var604.wid || var569 + 1 < 0 || var569 + 1 >= var604.hei || var604.collisions[var66 + (var569 + 1) * var604.wid] & 1 != 0) {
                                                        var75 = var66 >= 0 && var66 < var604.wid && var569 - 1 >= 0 && var569 - 1 < var604.hei && var604.collisions[var66 + (var569 - 1) * var604.wid] & 512 != 0;
                                                    } else {
                                                        var75 = true;
                                                    }
                                                } else {
                                                    var75 = false;
                                                }
                                            } else {
                                                var75 = false;
                                            }
                                        }
                                        var var77: Bool;
                                        if (!var75) {
                                            var var658: LevelMap;
                                            if (this._level == null) {
                                                var658 = null;
                                            } else {
                                                var658 = this._level.map;
                                            }
                                            var var660: Int;
                                            var660 = cast(null, Int);
                                            var wid4: Int;
                                            wid4 = var658.wid;
                                            var var663: Int;
                                            var663 = var66 + var569 * var658.wid;
                                            if (var663 >= var658.fastSpots.length) {
                                                var77 = false;
                                            } else {
                                                var fastSpots2: Array<SpotFlags>;
                                                fastSpots2 = cast var658.fastSpots;
                                                var var668: SpotFlags;
                                                var668 = var658.fastSpots[var663];
                                                if (var668 != null) {
                                                    var var672: Int;
                                                    if (var660 > 31) {
                                                        var672 = var668.high;
                                                    } else {
                                                        var672 = var668.low;
                                                    }
                                                    var77 = var672 & 1 << var660 != 0;
                                                } else {
                                                    var77 = false;
                                                }
                                            }
                                        } else {
                                            var77 = true;
                                        }
                                        if (!var77) {
                                            var568 = false;
                                            break;
                                        }
                                        var var678: Int;
                                        var678 = var567 - var563;
                                        var567 = var678;
                                        if (var678 < 0) {
                                            var66 += var67;
                                            var567 += var560;
                                        }
                                    }
                                } else {
                                    var var684: Int;
                                    var684 = var333 + 1;
                                    for (var685 in var331...var684) {
                                        var var687: LevelMap;
                                        if (this._level == null) {
                                            var687 = null;
                                        } else {
                                            var687 = this._level.map;
                                        }
                                        var var723: LevelMap;
                                        var var778: Bool;
                                        if (var685 >= 0 && var685 < var687.wid && var66 >= 0 && var66 < var687.hei) {
                                            var var709: Bool;
                                            if (var685 >= 0 && var685 < var687.wid && var66 >= 0 && var66 < var687.hei) {
                                                var wid5: Int;
                                                wid5 = var687.wid;
                                                var709 = var687.collisions[var685 + var66 * var687.wid] & 1 != 0;
                                            } else {
                                                var709 = true;
                                            }
                                            if (var709) {
                                                var wid6: Int;
                                                wid6 = var687.wid;
                                                if (var687.collisions[var685 + var66 * var687.wid] & 4 == 0) {
                                                    if (this._level == null) {
                                                        var723 = null;
                                                    } else {
                                                        var723 = this._level.map;
                                                    }
                                                    if (var685 >= 0 && var685 < var723.wid && var66 >= 0 && var66 < var723.hei) {
                                                        if (var723.collisions[var685 + var66 * var723.wid] & 8 != 0) {
                                                            if (var685 < 0 || var685 >= var723.wid || var66 + 1 < 0 || var66 + 1 >= var723.hei || var723.collisions[var685 + (var66 + 1) * var723.wid] & 1 != 0) {
                                                                var778 = var685 >= 0 && var685 < var723.wid && var66 - 1 >= 0 && var66 - 1 < var723.hei && var723.collisions[var685 + (var66 - 1) * var723.wid] & 512 != 0;
                                                            } else {
                                                                var778 = true;
                                                            }
                                                        } else {
                                                            var778 = false;
                                                        }
                                                    } else {
                                                        var778 = false;
                                                    }
                                                } else {
                                                    var778 = true;
                                                }
                                            } else {
                                                var778 = true;
                                            }
                                        } else {
                                            if (this._level == null) {
                                                var723 = null;
                                            } else {
                                                var723 = this._level.map;
                                            }
                                            if (var685 >= 0 && var685 < var723.wid && var66 >= 0 && var66 < var723.hei) {
                                                if (var723.collisions[var685 + var66 * var723.wid] & 8 != 0) {
                                                    if (var685 < 0 || var685 >= var723.wid || var66 + 1 < 0 || var66 + 1 >= var723.hei || var723.collisions[var685 + (var66 + 1) * var723.wid] & 1 != 0) {
                                                        var778 = var685 >= 0 && var685 < var723.wid && var66 - 1 >= 0 && var66 - 1 < var723.hei && var723.collisions[var685 + (var66 - 1) * var723.wid] & 512 != 0;
                                                    } else {
                                                        var778 = true;
                                                    }
                                                } else {
                                                    var778 = false;
                                                }
                                            } else {
                                                var778 = false;
                                            }
                                        }
                                        var var788: Bool;
                                        if (!var778) {
                                            var var780: LevelMap;
                                            if (this._level == null) {
                                                var780 = null;
                                            } else {
                                                var780 = this._level.map;
                                            }
                                            var var782: Int;
                                            var782 = cast(null, Int);
                                            var wid7: Int;
                                            wid7 = var780.wid;
                                            var var785: Int;
                                            var785 = var685 + var66 * var780.wid;
                                            if (var785 >= var780.fastSpots.length) {
                                                var788 = false;
                                            } else {
                                                var fastSpots3: Array<SpotFlags>;
                                                fastSpots3 = cast var780.fastSpots;
                                                var var791: SpotFlags;
                                                var791 = var780.fastSpots[var785];
                                                if (var791 != null) {
                                                    var var795: Int;
                                                    if (var782 > 31) {
                                                        var795 = var791.high;
                                                    } else {
                                                        var795 = var791.low;
                                                    }
                                                    var788 = var795 & 1 << var782 != 0;
                                                } else {
                                                    var788 = false;
                                                }
                                            }
                                        } else {
                                            var788 = true;
                                        }
                                        if (!var788) {
                                            var568 = false;
                                            break;
                                        }
                                        var var801: Int;
                                        var801 = var567 - var563;
                                        var567 = var801;
                                        if (var801 < 0) {
                                            var66 += var67;
                                            var567 += var560;
                                        }
                                    }
                                }
                                var286 = var568;
                            }
                        } else {
                            var var805: Int;
                            var805 = var295;
                            var var806: Int;
                            var806 = var308;
                            var var807: Int;
                            var807 = var317;
                            var var808: Int;
                            var808 = var330;
                            var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool);
                            isPositionEmptyWithoutOneWay2 = this.isPositionEmptyWithoutOneWay;
                            if (isPositionEmptyWithoutOneWay2(var295, var308) && isPositionEmptyWithoutOneWay2(var317, var330)) {
                                var var812: Int;
                                var812 = var330 - var308;
                                var var813: Int;
                                var813 = var317 - var295;
                                var var815: Int;
                                var815 = (var812 < 0 ? -var812 : var812);
                                var var817: Int;
                                var817 = (var813 < 0 ? -var813 : var813);
                                var var818: Bool;
                                var818 = var815 > var817;
                                if (var815 > var817) {
                                    var805 = var308;
                                    var806 = var295;
                                    var807 = var330;
                                    var808 = var317;
                                }
                                if (var807 < var805) {
                                    var var819: Int;
                                    var819 = var805;
                                    var805 = var807;
                                    var807 = var819;
                                    var var820: Int;
                                    var820 = var806;
                                    var806 = var808;
                                    var808 = var820;
                                }
                                var var821: Int;
                                var821 = var807 - var805;
                                var var822: Int;
                                var822 = var808 - var806;
                                var var826: Int;
                                var826 = Math.floor((var808 - var806 < 0 ? -var822 : var822));
                                var var830: Int;
                                var830 = Math.floor(var821 / 2.0);
                                var var831: Int;
                                var831 = var806;
                                var var832: Int;
                                var832 = (var806 < var808 ? 1 : -1);
                                var var833: Bool;
                                var833 = true;
                                if (var818) {
                                    var var836: Int;
                                    var836 = var807 + 1;
                                    for (var837 in var805...var836) {
                                        if (!isPositionEmptyWithoutOneWay2(var831, var837)) {
                                            var833 = false;
                                            break;
                                        }
                                        var var840: Int;
                                        var840 = var830 - var826;
                                        var830 = var840;
                                        if (var840 < 0) {
                                            var831 += var832;
                                            var830 += var821;
                                        }
                                    }
                                } else {
                                    var var846: Int;
                                    var846 = var807 + 1;
                                    for (var847 in var805...var846) {
                                        if (!isPositionEmptyWithoutOneWay2(var847, var831)) {
                                            var833 = false;
                                            break;
                                        }
                                        var var850: Int;
                                        var850 = var830 - var826;
                                        var830 = var850;
                                        if (var850 < 0) {
                                            var831 += var832;
                                            var830 += var821;
                                        }
                                    }
                                }
                                var286 = var833;
                            } else {
                                var286 = false;
                            }
                        }
                    }
                } else {
                    var286 = false;
                }
                var var879: Bool;
                if (var286) {
                    var var856: LevelMap;
                    if (this._level == null) {
                        var856 = null;
                    } else {
                        var856 = this._level.map;
                    }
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
                    if ((this.aTarget.cy + this.aTarget.yr) * 24.0 - this.aTarget.hei * 0.5 < (this.cy + this.yr) * 24.0 - this.hei * 0.5) {
                        var80 = null;
                    } else {
                        var aTarget7: Entity;
                        aTarget7 = this.aTarget;
                        var var904: Float;
                        if (aTarget7 == null) {
                            var904 = 0.0;
                        } else {
                            var904 = Math.atan2((aTarget7.cy + aTarget7.yr) * 24.0 - aTarget7.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget7.cx + aTarget7.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                        }
                        var aTarget2: Entity;
                        aTarget2 = this.aTarget;
                        var var939: Int;
                        if (aTarget2 == null) {
                            var939 = this.dir;
                        } else {
                            var939 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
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
            var var77: Float;
            if (aTarget3 == null) {
                var77 = 0.0;
            } else {
                var77 = Math.atan2((aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5 - (((switch (inf) { case __ClosureCtx_12385.Ctx(_, _, _, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_12385.Ctx(_, _, _, __param): __param; }).yr) * 24.0 - (switch (inf) { case __ClosureCtx_12385.Ctx(_, _, _, __param): __param; }).hei * 0.5), (aTarget3.cx + aTarget3.xr) * 24.0 - ((switch (inf) { case __ClosureCtx_12385.Ctx(_, _, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_12385.Ctx(_, _, _, __param): __param; }).xr) * 24.0);
            }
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
        (switch (inf) { case __ClosureCtx_12385.Ctx(_, _, _, __param): __param; }).shoot.playChargeSfx(null, null, false, 0.0, null);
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
                var var76: Float;
                if (aTarget3 == null) {
                    var76 = 0.0;
                } else {
                    var76 = Math.atan2((aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5 - (((switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).cy + (switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).yr) * 24.0 - (switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).hei * 0.5), (aTarget3.cx + aTarget3.xr) * 24.0 - ((switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).cx + (switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).xr) * 24.0);
                }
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
            var var161: Float;
            if (shoot2.chargeF > 0.0) {
                var161 = shoot2.framesToSec(shoot2.chargeF);
            } else {
                var161 = 0.0;
            }
            var timeBeforeAnnouce: Float = var161 - 0.32;
            var ratio: Float = 1.0 - timeBeforeAnnouce / (switch (announced) { case __ClosureCtx_12387.Ctx(_, _, __param, _): __param; });
            var shootAng2: Float = cast((switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).shootAng, Float);
            var var27: Array<Float> = (switch (announced) { case __ClosureCtx_12387.Ctx(_, __param, _, _): __param; });
            var27[0] = shootAng2 + ((switch (announced) { case __ClosureCtx_12387.Ctx(_, __param, _, _): __param; })[0] - shootAng2) * ratio;
            (switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).setAtkLoadAngle(cast((switch (announced) { case __ClosureCtx_12387.Ctx(_, _, _, __param): __param; }).shootAng, Float));
        }
    }
}
