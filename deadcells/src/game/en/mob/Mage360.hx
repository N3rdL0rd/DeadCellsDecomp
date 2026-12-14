// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.__ClosureCtx_13405;
class Mage360 extends en.Mob {
    public static var __eclids: Array<Int> = [58131, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Mage360);

    public var dodge: OldSkill;
    public var leftHandOrb: HSpriteBE;
    public var rightHandOrb: HSpriteBE;
    public var distAngMax: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.distAngMax = 1.0471666666666668;
        super(lvl, x, y, "Mage360", dmgTier, lifeTier);
        this.hei = 57.599999999999994;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Mage360 {
        var e: en.mob.Mage360 = new en.mob.Mage360(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function init(): Void {
        this.animationTracks = Assets.getAnimationTracks(hxd.Res.get_loader().loadCache("atlas/mago360_tracks.json", hxd.res.Resource));
        super.init();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/mago360.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/mago360_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("stun", 11, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15, true, null);
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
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
    }, true, null);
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
    }, true, null);
        this.spr.get_anim().registerStateAnim("walk", 1, null, function(): Bool {
        var get2: LevelMap;
        var var25: LevelMap;
        var arg0Cx: Int;
        var var27: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var leftHandOrb2: LevelMap;
        var var52: Int;
        var var53: Int;
        var var71: Float;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var25 = null;
                } else {
                    var25 = this._level.map;
                }
                arg0Cx = this.cx;
                var27 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var25.wid || var27 < 0 || var27 >= var25.hei || var25.collisions[arg0Cx + var27 * var25.wid] & 1 != 0) {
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
                                leftHandOrb2 = null;
                            } else {
                                leftHandOrb2 = this._level.map;
                            }
                            var52 = this.cx;
                            var53 = this.cy;
                            var18 = var52 >= 0 && var52 < leftHandOrb2.wid && var53 >= 0 && var53 < leftHandOrb2.hei && leftHandOrb2.collisions[var52 + var53 * leftHandOrb2.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            leftHandOrb2 = null;
                        } else {
                            leftHandOrb2 = this._level.map;
                        }
                        var52 = this.cx;
                        var53 = this.cy;
                        var18 = var52 >= 0 && var52 < leftHandOrb2.wid && var53 >= 0 && var53 < leftHandOrb2.hei && leftHandOrb2.collisions[var52 + var53 * leftHandOrb2.wid] & 512 != 0;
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
            var var70: Float = this.dx + this.bdx;
            var71 = (var70 < 0.0 ? -var70 : var70);
        } else {
            return false;
        }
        return var71 >= 0.01;
    }, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        var anim: AnimManager = this.spr.get_anim();
        var var30: Array<String> = ["idle", "walk"];
        var var116_src = ["land"];
        for (var116 in var116_src) {
            for (var119 in var30) {
                anim.registerTransition(var116, var119, "rise", 1.0, false, null);
            }
        }
        var assetsFx: SpriteLib = Assets.fx;
        var fxMidAddSb: HSpriteBatch = this._level.fx.midAddSb;
        if (fxMidAddSb.tile.isDisposed() && assetsFx.pages.length == 1) {
            fxMidAddSb.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(fxMidAddSb, assetsFx, "fxMagicOrb", 0);
        var pivot2: SpritePivot = hSpriteBE.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        hSpriteBE.updateTile();
        if (hSpriteBE._animManager == null) {
            hSpriteBE._animManager = new AnimManager(hSpriteBE);
            if (hSpriteBE.batch != null) {
                hSpriteBE.batch.hasUpdate = true;
            }
            if (hSpriteBE.onAnimManAlloc != null) {
                hSpriteBE.onAnimManAlloc(hSpriteBE._animManager);
            }
        }
        hSpriteBE._animManager.play("fxMagicOrb", 99999, null);
        this.leftHandOrb = hSpriteBE;
        var assetsFx2: SpriteLib = Assets.fx;
        var fxMidAddSb2: HSpriteBatch = this._level.fx.midAddSb;
        if (fxMidAddSb2.tile.isDisposed() && assetsFx2.pages.length == 1) {
            fxMidAddSb2.tile.setTexture(assetsFx2.pages[0].innerTex);
        }
        var hSpriteBE2: HSpriteBE = new HSpriteBE(fxMidAddSb2, assetsFx2, "fxMagicOrb", 0);
        var pivot3: SpritePivot = hSpriteBE2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        hSpriteBE2.updateTile();
        if (hSpriteBE2._animManager == null) {
            hSpriteBE2._animManager = new AnimManager(hSpriteBE2);
            if (hSpriteBE2.batch != null) {
                hSpriteBE2.batch.hasUpdate = true;
            }
            if (hSpriteBE2.onAnimManAlloc != null) {
                hSpriteBE2.onAnimManAlloc(hSpriteBE2._animManager);
            }
        }
        hSpriteBE2._animManager.play("fxMagicOrb", 99999, null);
        this.rightHandOrb = hSpriteBE2;
        var leftHandOrb2: HSpriteBE = this.leftHandOrb;
        var var51: Float = 16777215 >>> 16;
        var var52: Float = var51 + ((7819992 >>> 16) - var51) * 1.0;
        leftHandOrb2.r = Std.int((var52 > 0.0 ? var52 + 0.5 : (var52 < 0.0 ? var52 - 0.5 : 0.0))) / 255.0;
        var var218: Float = 16777215 >>> 8 & 255;
        var var226: Float = var218 + ((7819992 >>> 8 & 255) - var218) * 1.0;
        leftHandOrb2.g = Std.int((var226 > 0.0 ? var226 + 0.5 : (var226 < 0.0 ? var226 - 0.5 : 0.0))) / 255.0;
        var var238: Float = 16777215 & 255;
        var var244: Float = var238 + ((7819992 & 255) - var238) * 1.0;
        leftHandOrb2.b = Std.int((var244 > 0.0 ? var244 + 0.5 : (var244 < 0.0 ? var244 - 0.5 : 0.0))) / 255.0;
        var rightHandOrb2: HSpriteBE = this.rightHandOrb;
        var var258: Float = 16777215 >>> 16;
        var var265: Float = var258 + ((7819992 >>> 16) - var258) * 1.0;
        rightHandOrb2.r = Std.int((var265 > 0.0 ? var265 + 0.5 : (var265 < 0.0 ? var265 - 0.5 : 0.0))) / 255.0;
        var var280: Float = 16777215 >>> 8 & 255;
        var var289: Float = var280 + ((7819992 >>> 8 & 255) - var280) * 1.0;
        rightHandOrb2.g = Std.int((var289 > 0.0 ? var289 + 0.5 : (var289 < 0.0 ? var289 - 0.5 : 0.0))) / 255.0;
        var var302: Float = 16777215 & 255;
        var var309: Float = var302 + ((7819992 & 255) - var302) * 1.0;
        rightHandOrb2.b = Std.int((var309 > 0.0 ? var309 + 0.5 : (var309 < 0.0 ? var309 - 0.5 : 0.0))) / 255.0;
        var leftHandOrb3: HSpriteBE = this.leftHandOrb;
        var pivot4: SpritePivot = leftHandOrb3.pivot;
        pivot4.centerFactorX = 0.5;
        pivot4.centerFactorY = 0.5;
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        leftHandOrb3.updateTile();
        var rightHandOrb3: HSpriteBE = this.rightHandOrb;
        var pivot5: SpritePivot = rightHandOrb3.pivot;
        pivot5.centerFactorX = 0.5;
        pivot5.centerFactorY = 0.5;
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        rightHandOrb3.updateTile();
    }

    public override function dispose(): Void {
        super.dispose();
        this.leftHandOrb.remove();
        this.rightHandOrb.remove();
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 72.0;
    }

    public override function onDie(): Void {
        super.onDie();
        this.leftHandOrb.remove();
        this.rightHandOrb.remove();
    }

    public override function initSkills(): Void {
        super.initSkills();
        var shootAng: Array<Null<Float>> = [0.0];
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shoot");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addSurroundingCircle(cast 11);
        atk.dynOnAttackAnim = function() {
        this.spr.get_anim().play("cast", null, null).loop(null);
        this.lookAt(this.aTarget);
    };
        atk.dynOnChargeStart = () -> {
        var leftHandOrb2: HSpriteBE = this.leftHandOrb;
        if (leftHandOrb2._animManager == null) {
            leftHandOrb2._animManager = new AnimManager(leftHandOrb2);
            if (leftHandOrb2.batch != null) {
                leftHandOrb2.batch.hasUpdate = true;
            }
            if (leftHandOrb2.onAnimManAlloc != null) {
                leftHandOrb2.onAnimManAlloc(leftHandOrb2._animManager);
            }
        }
        var loop2: AnimManager = leftHandOrb2._animManager.play("fxMagicOrbCast", null, null).loop(null);
        var castSpeed: Float = atk.getCastSpeed();
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = castSpeed;
        }
        var rightHandOrb2: HSpriteBE = this.rightHandOrb;
        if (rightHandOrb2._animManager == null) {
            rightHandOrb2._animManager = new AnimManager(rightHandOrb2);
            if (rightHandOrb2.batch != null) {
                rightHandOrb2.batch.hasUpdate = true;
            }
            if (rightHandOrb2.onAnimManAlloc != null) {
                rightHandOrb2.onAnimManAlloc(rightHandOrb2._animManager);
            }
        }
        var loop3: AnimManager = rightHandOrb2._animManager.play("fxMagicOrbCast", null, null).loop(null);
        var castSpeed2: Float = atk.getCastSpeed();
        if (!loop3.destroyed && loop3.stack.length > 0) {
            loop3.stack[loop3.stack.length - 1].speed = castSpeed2;
        }
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnCharging = (this_) -> {
        var var5: Int;
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            var5 = this.dir;
        } else {
            var var17: Float = this.cx + this.xr;
            var5 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var17 * 24.0 ? -1 : 1);
        }
        if (var5 != this.dir) {
            atk.interrupt();
        } else {
            this._level.fx.chargeMage360(this, this_, 7819992, 13186677);
        }
        return;
    };
        atk.dynOnAnnounce = () -> {
        var var4: Float;
        var var57: Int;
        var ang: Null<Float>;
        var var26: Float;
        var var109: Float;
        var var118: Float;
        var var134: Float;
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            var4 = 0.0;
        } else {
            var4 = Math.atan2((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - this.get_shootY(), (aTarget2.cx + aTarget2.xr) * 24.0 - this.get_shootX());
        }
        var aTarget3: Entity = this.aTarget;
        if (aTarget3 == null) {
            var57 = this.dir;
        } else {
            var var62: Float = this.cx + this.xr;
            var57 = ((aTarget3.cx + aTarget3.xr) * 24.0 < var62 * 24.0 ? -1 : 1);
        }
        var var70: Float = (var57 == 1 ? 0.0 : 3.14);
        var var71: Float = var4;
        while (var71 < -3.141592653589793) {
            var71 += 6.283185307179586;
        }
        while (var71 > 3.141592653589793) {
            var71 -= 6.283185307179586;
        }
        var var78: Float = var70;
        while (var78 < -3.141592653589793) {
            var78 += 6.283185307179586;
        }
        while (var78 > 3.141592653589793) {
            var78 -= 6.283185307179586;
        }
        var var84: Float = var71 - var78;
        while (var84 < -3.141592653589793) {
            var84 += 6.283185307179586;
        }
        while (var84 > 3.141592653589793) {
            var84 -= 6.283185307179586;
        }
        if ((var84 < 0.0 ? -var84 : var84) < this.distAngMax) {
            ang = var4;
        } else {
            ang = null;
        }
        var var18: Array<Null<Float>> = shootAng;
        var var19: Null<Float> = (ang != null ? ang : shootAng[0]);
        var18[0] = var19;
        var fx2: Fx = this._level.fx;
        var shootX: Float = this.get_shootX();
        var shootY: Float = this.get_shootY();
        var var105: Null<Float> = shootAng[0];
        var aTarget4: Entity = this.aTarget;
        if (aTarget4 == null) {
            var26 = 99999.0;
        } else {
            if (aTarget4 == null) {
                var109 = 99999.0;
            } else {
                var118 = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                var134 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget4.cy + aTarget4.yr - 0.020833333333333332 * aTarget4.hei);
                var109 = var118 * var118 + var134 * var134;
            }
            var26 = Math.sqrt(var109);
        }
        fx2.linePreview(shootX, shootY, cast(var105, Float), 24.0 * (var26 < 10.0 ? var26 : 10.0), 0.6, 7819992, null);
        return;
    };
        atk.dynOnExecute = (__anon_28230).bind(__ClosureCtx_13405.Ctx(shootAng, inf, atk, this), _);
        atk.canUseOn = (this_) -> {
        var var5: Float;
        var var44: Int;
        var var17: Null<Float>;
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            var5 = 0.0;
        } else {
            var5 = Math.atan2((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - this.get_shootY(), (aTarget2.cx + aTarget2.xr) * 24.0 - this.get_shootX());
        }
        var aTarget3: Entity = this.aTarget;
        if (aTarget3 == null) {
            var44 = this.dir;
        } else {
            var var49: Float = this.cx + this.xr;
            var44 = ((aTarget3.cx + aTarget3.xr) * 24.0 < var49 * 24.0 ? -1 : 1);
        }
        var var57: Float = (var44 == 1 ? 0.0 : 3.14);
        var var58: Float = var5;
        while (var58 < -3.141592653589793) {
            var58 += 6.283185307179586;
        }
        while (var58 > 3.141592653589793) {
            var58 -= 6.283185307179586;
        }
        var var65: Float = var57;
        while (var65 < -3.141592653589793) {
            var65 += 6.283185307179586;
        }
        while (var65 > 3.141592653589793) {
            var65 -= 6.283185307179586;
        }
        var var71: Float = var58 - var65;
        while (var71 < -3.141592653589793) {
            var71 += 6.283185307179586;
        }
        while (var71 > 3.141592653589793) {
            var71 -= 6.283185307179586;
        }
        var var16: Array<Null<Float>> = shootAng;
        if ((var71 < 0.0 ? -var71 : var71) < this.distAngMax) {
            var17 = var5;
        } else {
            var17 = null;
        }
        var16[0] = var17;
        return shootAng[0] != null;
    };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("dodge");
        this.dodge = new OldSkill(inf1.id, this, (this_) -> {
        this._level.fx.dash(this, cast(this.dodge.data, Int), 7628951);
        var mvWalk: tool.mv.MobWalk = this.get_mvWalk();
        var dodgeData: Int = cast(this.dodge.data, Int);
        var propsDistance: Float = cast(inf1.props.distance, Float);
        mvWalk.hJump(dodgeData * propsDistance, 0.5, 2.0, false);
        return;
    });
        this.dodge.setTimers(inf1.charge, inf1.coolDown, null);
    }

    public override function inDetectArea(e: Entity): Bool {
        var var2: Room;
        var var4: LevelMap;
        var var30: Room;
        var var32: LevelMap;
        var var38: Int;
        var var40: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var48: Int;
        var var53: Int;
        var var55: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var67: Int;
        var var72: Room;
        var var74: LevelMap;
        var var15: Room;
        var var80: LevelMap;
        var var84: Bool;
        var var16: Float;
        var var85: Float;
        var var92: Float;
        var var105: Float;
        var var123: Float;
        if (this._level == null) {
            var2 = null;
        } else {
            if (this._level == null) {
                var4 = null;
            } else {
                var4 = this._level.map;
            }
            var2 = var4.getRoomAt(this.cx, this.cy);
        }
        if (var2 != null) {
            if (e._level == null) {
                var30 = null;
            } else {
                if (e._level == null) {
                    var32 = null;
                } else {
                    var32 = e._level.map;
                }
                var30 = var32.getRoomAt(e.cx, e.cy);
            }
            if (var30 != null) {
                if (this._level == null) {
                    var38 = -1;
                } else {
                    if (this._level == null) {
                        var40 = null;
                    } else {
                        var40 = this._level.map;
                    }
                    cx2 = this.cx;
                    cy2 = this.cy;
                    if (cx2 >= 0 && cx2 < var40.wid && cy2 >= 0 && cy2 < var40.hei) {
                        var48 = var40.cellToRoom[cx2 + cy2 * var40.wid];
                    } else {
                        var48 = -1;
                    }
                    var38 = var48;
                }
                if (e._level == null) {
                    var53 = -1;
                } else {
                    if (e._level == null) {
                        var55 = null;
                    } else {
                        var55 = e._level.map;
                    }
                    eCx = e.cx;
                    eCy = e.cy;
                    if (eCx >= 0 && eCx < var55.wid && eCy >= 0 && eCy < var55.hei) {
                        var67 = var55.cellToRoom[eCx + eCy * var55.wid];
                    } else {
                        var67 = -1;
                    }
                    var53 = var67;
                }
                if (var38 != var53) {
                    if (this._level == null) {
                        var72 = null;
                    } else {
                        if (this._level == null) {
                            var74 = null;
                        } else {
                            var74 = this._level.map;
                        }
                        var72 = var74.getRoomAt(this.cx, this.cy);
                    }
                    if (e._level == null) {
                        var15 = null;
                    } else {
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
        if (var84) {
            if (e == null) {
                var16 = 99999.0;
            } else {
                if (e == null) {
                    var85 = 99999.0;
                } else {
                    var92 = this.cx + this.xr - (e.cx + e.xr);
                    var105 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var85 = var92 * var92 + var105 * var105;
                }
                var16 = Math.sqrt(var85);
            }
        } else {
            return false;
        }
        if (this.affects[33].length > 0) {
            var var118: Float = this.cy - e.cy;
            var123 = ((var118 < 0.0 ? -var118 : var118) <= 3.0 ? 0.75 : 0.4);
        } else {
            var123 = 1.0;
        }
        return var16 <= (cast 15) * var123;
    }

    public override function postUpdate(): Void {
        var var19: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            if (anim.stack[0].group == "cast" && !super.aiLocked()) {
                this.spr.get_anim().stopWithStateAnims();
            }
        }
        var cd2: tool.Cooldown = this.cd;
        var var39: Float = 0.1 * this.cd.baseFps;
        if (cd2.fastCheck.exists(-2134900736)) {
            var19 = true;
        } else {
            var var44: Float = Math.ffloor(var39 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-2134900736);
            if (get2 == null || var44 >= get2.frames || !false) {
                if (var44 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var44;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-2134900736, var44);
                        cd2.fastCheck.set(-2134900736, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var19 = false;
        }
        if (!var19) {
            this._level.fx.shooterOrb(this.get_shootX(), this.get_shootY(), 7819992);
        }
        var lp: Array<Int> = (this.animationTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("miniOrbA");
        var rp: Array<Int> = (this.animationTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("miniOrbB");
        var px: Float = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir;
        var py: Float = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY;
        var leftHandOrb2: HSpriteBE = this.leftHandOrb;
        var var104: Float = px + (lp : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
        var var108: Float = py + (lp : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
        leftHandOrb2.x = var104;
        leftHandOrb2.y = var108;
        var rightHandOrb2: HSpriteBE = this.rightHandOrb;
        var var116: Float = px + (rp : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
        var var121: Float = py + (rp : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
        rightHandOrb2.x = var116;
        rightHandOrb2.y = var121;
    }

    public override function behaviourAi(): Void {
        var var3: LevelMap;
        var var52: LevelMap;
        var cx2: Int;
        var var54: Int;
        var yr2: Float;
        var var9: LevelMap;
        var groundYr: Float;
        var var19: Bool;
        var var77: LevelMap;
        var var79: Int;
        var var80: Int;
        var var97: Float;
        var var98: Float;
        var var105: Float;
        var var118: Float;
        var oldSkill: OldSkill;
        var a: tool.skill.OldMobSkill;
        var pf2: Platform;
        var cx3: Int;
        var aTarget4: Entity;
        var var135: Int;
        var var151: Int;
        var var39: Bool;
        var aTarget5: Entity;
        var dodge2: OldSkill;
        var var159: Int;
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var aTarget6: Entity;
        var var177: Float;
        var var179: Float;
        var var189: Float;
        var var203: Float;
        var aTarget2: Entity;
        var var212: Int;
        var var227: Float;
        var var231: Float;
        var var234: Int;
        var pf3: Platform;
        var var243: Float;
        var var48: Bool;
        var aTarget7: Entity;
        var dodge3: OldSkill;
        var var251: Int;
        var aTarget8: Entity;
        var var270: Int;
        var var285: Float;
        var var289: Float;
        var var292: Int;
        var pf4: Platform;
        var var301: Float;
        var move2: tool.AutoMove;
        var pf5: Platform;
        var aTarget9: Entity;
        var var317: Int;
        var var331: Int;
        var pf: Platform;
        if (this._level != null) {
            if (this._level == null) {
                var3 = null;
            } else {
                var3 = this._level.map;
            }
            if (var3 != null) {
                if (this._level == null) {
                    var52 = null;
                } else {
                    var52 = this._level.map;
                }
                cx2 = this.cx;
                var54 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var52.wid || var54 < 0 || var54 >= var52.hei || var52.collisions[cx2 + var54 * var52.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var9 = null;
                    } else {
                        var9 = this._level.map;
                    }
                    groundYr = var9.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var19 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var77 = null;
                            } else {
                                var77 = this._level.map;
                            }
                            var79 = this.cx;
                            var80 = this.cy;
                            var19 = var79 >= 0 && var79 < var77.wid && var80 >= 0 && var80 < var77.hei && var77.collisions[var79 + var80 * var77.wid] & 512 != 0;
                        } else {
                            var19 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var77 = null;
                        } else {
                            var77 = this._level.map;
                        }
                        var79 = this.cx;
                        var80 = this.cy;
                        var19 = var79 >= 0 && var79 < var77.wid && var80 >= 0 && var80 < var77.hei && var77.collisions[var79 + var80 * var77.wid] & 512 != 0;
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
        if (!var19) {
            return;
        }
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
        } else {
            var aTarget3: Entity = this.aTarget;
            if (aTarget3 == null) {
                var97 = 99999.0;
            } else {
                if (aTarget3 == null) {
                    var98 = 99999.0;
                } else {
                    var105 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                    var118 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                    var98 = var105 * var105 + var118 * var118;
                }
                var97 = Math.sqrt(var98);
            }
            if ((cast 11) >= var97) {
                oldSkill = super.getOldSkill("shoot");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "shoot";
                }
                a = Std.downcast(oldSkill, tool.skill.OldMobSkill);
                if (a.getTouchingAreaFor(this.aTarget) != null && !a.canUseOn(this.aTarget) && super.get_pf() != null) {
                    pf2 = super.get_pf();
                    cx3 = this.cx;
                    aTarget4 = this.aTarget;
                    if (aTarget4 == null) {
                        var135 = this.dir;
                    } else {
                        var135 = ((aTarget4.cx + aTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    if (-var135 == -1) {
                        var151 = cx3 - pf2.left;
                    } else {
                        var151 = pf2.left + pf2.wid - 1 - cx3;
                    }
                    var39 = var151 > 2;
                } else {
                    var39 = false;
                }
                if (var39) {
                    aTarget5 = this.aTarget;
                    dodge2 = this.dodge;
                    if (aTarget5 == null) {
                        var159 = this.dir;
                    } else {
                        var159 = ((aTarget5.cx + aTarget5.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    dodge2.prepare(-var159);
                }
                this.move.stop();
                inf = super.getOldSkillInfos("dodge");
                aTarget6 = this.aTarget;
                if (aTarget6 == null) {
                    var177 = 99999.0;
                } else {
                    if (aTarget6 == null) {
                        var179 = 99999.0;
                    } else {
                        var189 = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                        var203 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget6.cy + aTarget6.yr - 0.020833333333333332 * aTarget6.hei);
                        var179 = var189 * var189 + var203 * var203;
                    }
                    var177 = Math.sqrt(var179);
                }
                if ((cast 11) - cast(inf.props.distance, Float) >= var177) {
                    aTarget2 = this.aTarget;
                    if (aTarget2 == null) {
                        var212 = this.dir;
                    } else {
                        var212 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    if (super.get_pf() == null) {
                        var227 = 0.0;
                    } else {
                        var231 = this.cx + this.xr;
                        if (var212 == -1) {
                            var234 = super.get_pf().left;
                        } else {
                            pf3 = super.get_pf();
                            var234 = pf3.left + pf3.wid - 1 + 1;
                        }
                        var243 = var231 - var234;
                        var227 = (var243 < 0.0 ? -var243 : var243);
                    }
                    var48 = var227 < cast(inf.props.distance, Float);
                } else {
                    var48 = false;
                }
                if (var48) {
                    aTarget7 = this.aTarget;
                    dodge3 = this.dodge;
                    if (aTarget7 == null) {
                        var251 = this.dir;
                    } else {
                        var251 = ((aTarget7.cx + aTarget7.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    dodge3.prepare(-var251);
                } else {
                    super.lookAtDelayed(this.aTarget);
                }
            } else {
                aTarget8 = this.aTarget;
                if (aTarget8 == null) {
                    var270 = this.dir;
                } else {
                    var270 = ((aTarget8.cx + aTarget8.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                if (super.get_pf() == null) {
                    var285 = 0.0;
                } else {
                    var289 = this.cx + this.xr;
                    if (var270 == -1) {
                        var292 = super.get_pf().left;
                    } else {
                        pf4 = super.get_pf();
                        var292 = pf4.left + pf4.wid - 1 + 1;
                    }
                    var301 = var289 - var292;
                    var285 = (var301 < 0.0 ? -var301 : var301);
                }
                if (var285 <= 1.0) {
                    super.lookAtDelayed(this.aTarget);
                    super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                } else {
                    move2 = this.move;
                    pf5 = super.get_pf();
                    aTarget9 = this.aTarget;
                    if (aTarget9 == null) {
                        var317 = this.dir;
                    } else {
                        var317 = ((aTarget9.cx + aTarget9.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    if (var317 == -1) {
                        var331 = pf5.left;
                    } else {
                        var331 = pf5.left + pf5.wid - 1;
                    }
                    pf = super.get_pf();
                    move2.goto(var331, pf.walkY);
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Mage360.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Mage360.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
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
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("distAngMax");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Mage360.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.distAngMax = 1.0471666666666668;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.distAngMax = float;
    }

    public static function __anon_28230(shootAng: __ClosureCtx_13405, inf: Float): Void {
        (switch (shootAng) { case __ClosureCtx_13405.Ctx(_, _, __param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob((switch (shootAng) { case __ClosureCtx_13405.Ctx(_, _, _, __param): __param; }), (switch (shootAng) { case __ClosureCtx_13405.Ctx(_, __param, _, _): __param; }).power, null);
        var magicBall: en.bu.MagicBall = new en.bu.MagicBall((switch (shootAng) { case __ClosureCtx_13405.Ctx(_, _, _, __param): __param; }), a, cast((switch (shootAng) { case __ClosureCtx_13405.Ctx(__param, _, _, _): __param; })[0], Float), cast((switch (shootAng) { case __ClosureCtx_13405.Ctx(_, __param, _, _): __param; }).props.speed, Float), 7819992);
        magicBall.init();
        (switch (shootAng) { case __ClosureCtx_13405.Ctx(_, _, _, __param): __param; })._level.fx.playAnimOld("shot", (magicBall.cx + magicBall.xr) * 24.0, (magicBall.cy + magicBall.yr) * 24.0 - magicBall.hei * 0.5, (switch (shootAng) { case __ClosureCtx_13405.Ctx(_, _, _, __param): __param; }).dir, null, null, null);
        magicBall.maxDist = (cast 11) * 1.5 * 24.0;
        magicBall.tail = en.BulletTail.Line(7819992, 1.0, null);
        var spr2: HSprite = magicBall.spr;
        spr2.posChanged = true;
        spr2.scaleX = 1.0;
        spr2.posChanged = true;
        spr2.scaleY = 1.0;
        magicBall.ignoreWalls = true;
        (switch (shootAng) { case __ClosureCtx_13405.Ctx(_, _, _, __param): __param; })._level.fx.shoot((switch (shootAng) { case __ClosureCtx_13405.Ctx(_, _, _, __param): __param; }).get_shootX(), (switch (shootAng) { case __ClosureCtx_13405.Ctx(_, _, _, __param): __param; }).get_shootY(), cast((switch (shootAng) { case __ClosureCtx_13405.Ctx(__param, _, _, _): __param; })[0], Float), 7819992);
        var leftHandOrb2: HSpriteBE = (switch (shootAng) { case __ClosureCtx_13405.Ctx(_, _, _, __param): __param; }).leftHandOrb;
        if (leftHandOrb2._animManager == null) {
            leftHandOrb2._animManager = new AnimManager(leftHandOrb2);
            if (leftHandOrb2.batch != null) {
                leftHandOrb2.batch.hasUpdate = true;
            }
            if (leftHandOrb2.onAnimManAlloc != null) {
                leftHandOrb2.onAnimManAlloc(leftHandOrb2._animManager);
            }
        }
        leftHandOrb2._animManager.play("fxMagicOrb", null, null).loop(null);
        var rightHandOrb2: HSpriteBE = (switch (shootAng) { case __ClosureCtx_13405.Ctx(_, _, _, __param): __param; }).rightHandOrb;
        if (rightHandOrb2._animManager == null) {
            rightHandOrb2._animManager = new AnimManager(rightHandOrb2);
            if (rightHandOrb2.batch != null) {
                rightHandOrb2.batch.hasUpdate = true;
            }
            if (rightHandOrb2.onAnimManAlloc != null) {
                rightHandOrb2.onAnimManAlloc(rightHandOrb2._animManager);
            }
        }
        rightHandOrb2._animManager.play("fxMagicOrb", null, null).loop(null);
    }
}
