// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.misc.Lib;
import shader.GlowKey;
import tool.Cooldown.__ClosureCtx_12902;
class Earthquaker extends en.Mob {
    public static var FOOT_GROUND_F0: Int = 10;
    public static var FOOT_GROUND_F1: Int = 35;
    public static var __eclids: Array<Int> = [37815, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Earthquaker);

    public var fallCxs: Array<Int>;
    public var fallCy: Int;
    public var lastFrame: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.lastFrame = -1;
        super(lvl, x, y, "Earthquaker", dmgTier, lifeTier);
        this.hei = 108.0;
        this.radius = 48.0;
        this.pfEndMinDist = 2;
        super.setAffectResist(8, 1.0);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Earthquaker {
        var e: en.mob.Earthquaker = new en.mob.Earthquaker(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/earthquaker.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/earthquaker0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("land", 12, null, function(): Bool {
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
            return this.cd.fastCheck.exists(2086666240);
        }
        return false;
    }, true, null);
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
    }, true, null);
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15, true, null);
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
        var anim: AnimManager = this.spr.get_anim();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        anim.registerStateAnim("walk", 1, this._infos.props.walkAnimSpeed, this.isWalking, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
        this.spr.get_anim().registerTransition("*", "atkALoad", "idleAtkALoad", super.getOldSkillInfos("cc1").props.speed, null, null);
        this.spr.get_anim().registerTransition("atkA", "idle", "atkAIdle", cast 2, null, null);
        this.spr.get_anim().registerTransition("*", "atkBLoad", "idleAtkBLoad", null, null, null);
        this.spr.get_anim().registerTransition("atkB", "idle", "atkBIdle", cast 2, null, null);
        this.spr.get_anim().registerTransition("*", "atkCLoad", "idleAtkCLoad", null, null, null);
        this.spr.get_anim().registerTransition("atkC", "idle", "atkCIdle", 1.5, null, null);
        this.spr.get_anim().registerTransition("*", "atkDLoad", "idleAtkDLoad", super.getOldSkillInfos("cc4").props.speed, null, null);
        this.spr.get_anim().registerTransition("atkD", "idle", "atkDIdle", null, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "spikeBlink") {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var glowInnerColor2: Null<Int> = this._infos.glowInnerColor;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            super.setGlowColor(cast(glowInnerColor2, Int), this._infos.glowOuterColor, null, null);
        }
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        var var10: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
        var glowShader: GlowKey;
        var cd2: tool.Cooldown;
        var var54: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var27: Bool;
        var var81: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var aSource2: Entity;
        var aSource: Entity;
        var var135: Int;
        super.applyAttackResult(a);
        if (a.hitResult == HitResult.Block) {
            if (!this.cd.fastCheck.exists(2088763392)) {
                var10 = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
                var10[0] = cast { inner: 16777215, outer: 5359871 };
                colorsData = cast hl.types.ArrayObj.alloc(var10);
                glowShader = (cast this.spr.getShader(GlowKey) : GlowKey);
                glowShader.setGlowDatas(colorsData);
                cd2 = this.cd;
                var54 = Math.ffloor(0.06 * this.cd.baseFps * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(2088763392);
                if (get2 == null || var54 >= get2.frames || !false) {
                    if (var54 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var54;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(2088763392, var54);
                            cd2.fastCheck.set(2088763392, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
            }
            var cd3: tool.Cooldown = this.cd;
            var var74: Float = 0.1 * this.cd.baseFps;
            if (cd3.fastCheck.exists(2090860544)) {
                var27 = true;
            } else {
                var81 = Math.ffloor(var74 * 1000.0) / 1000.0;
                get3 = cd3.fastCheck.get(2090860544);
                if (get3 == null || var81 >= get3.frames || !false) {
                    if (var81 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var81;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(2090860544, var81);
                            cd3.fastCheck.set(2090860544, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
                var27 = false;
            }
            if (!var27) {
                super.colorBlink(16777215, 0.45, 0.1);
            }
            if (a.source != null && Std.is(a.source, en.Hero)) {
                this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/weapon/weapon_shield_block.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            }
            if (a.hasTag(18) || a.source != null && Std.is(a.source, en.Hero) && a.carrier == null && !a.hasTag(14) && !a.hasTag(29)) {
                aSource2 = a.source;
                aSource = a.source;
                if (aSource2 == null) {
                    var135 = this.dir;
                } else {
                    var135 = ((aSource2.cx + aSource2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                aSource.bump(var135 * 0.09, 0.0, null);
                a.source.setAffectS(8, 0.15, 0.0, null);
            }
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc1");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(inf.radius, 3.0, null, null, null);
        atk.dynOnChargeStart = () -> {
        var loop2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnChargeComplete = () -> this._level.fx.playEnmAnim("fxEarthQuakerAtkA/FxEarthQuakerAtkA", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk.getCastSpeed(), null);
        atk.dynOnAttackAnim = () -> {
        var var66: Float;
        var var72: Float;
        var var75: Int;
        var pf: Platform;
        var var83: Float;
        var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        atk.playReleaseSfx(null, null, false, 0.0, null);
        var var47: Float = cast(inf.props.bump, Float) * this.dir;
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            var var53: Int = (var47 > 0.0 ? 1 : -1);
            var var63: Float = 0.5 + (this.dx + this.bdx + (var47 < 0.0 ? -var47 : var47)) * 5.0;
            if (this.get_pf() == null) {
                var66 = 0.0;
            } else {
                var72 = this.cx + this.xr;
                if (var53 == -1) {
                    var75 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var75 = pf.left + pf.wid - 1 + 1;
                }
                var83 = var72 - var75;
                var66 = (var83 < 0.0 ? -var83 : var83);
            }
            if (var63 < var66) {
                this.bump(var47, 0.0, true);
            }
        }
        return;
    };
        atk.dynOnExecute = (__anon_27856).bind(__ClosureCtx_12902.Ctx(inf, atk, this), _);
        atk.dynOnTouchEntity = (this_) -> {
        var var14: Bool;
        var var10: LevelMap;
        var var94: Bool;
        var var138: Int;
        var var30: Int;
        var var31: Int;
        var var32: Int;
        var var140: LevelMap;
        var var17: LevelMap;
        var var38: Bool;
        var var226: LevelMap;
        var var228: Int;
        var var231: Int;
        var var41: Bool;
        var var42: SpotFlags;
        var var236: Int;
        var var242: LevelMap;
        var var36: LevelMap;
        var var45: Bool;
        var var333: LevelMap;
        var var335: Int;
        var var338: Int;
        var var46: Bool;
        var var343: SpotFlags;
        var var347: Int;
        var var352: Bool;
        var var355: Int;
        var var356: Int;
        var var358: Int;
        var var360: Int;
        var var361: Bool;
        var var362: Int;
        var var363: Int;
        var var364: Int;
        var var365: Int;
        var var367: Int;
        var var371: Int;
        var var50: Int;
        var var51: Int;
        var var372: Bool;
        var var53: Int;
        var var375: LevelMap;
        var wid2: Int;
        var var394: Bool;
        var wid3: Int;
        var var408: LevelMap;
        var var59: Bool;
        var var462: LevelMap;
        var var464: Int;
        var wid4: Int;
        var var467: Int;
        var var61: Bool;
        var var472: SpotFlags;
        var var476: Int;
        var var482: Int;
        var var488: Int;
        var var491: LevelMap;
        var wid5: Int;
        var var513: Bool;
        var wid6: Int;
        var var527: LevelMap;
        var var582: Bool;
        var var584: LevelMap;
        var var586: Int;
        var wid7: Int;
        var var589: Int;
        var var592: Bool;
        var var595: SpotFlags;
        var var599: Int;
        var var605: Int;
        var var609: Int;
        var var610: Int;
        var var611: Int;
        var var612: Int;
        var var62: ((Int, Int) -> Bool);
        var var618: Int;
        var var619: Int;
        var var621: Int;
        var var623: Int;
        var var624: Bool;
        var var625: Int;
        var var626: Int;
        var var627: Int;
        var var628: Int;
        var var632: Int;
        var var636: Int;
        var var637: Int;
        var var638: Int;
        var var639: Bool;
        var var642: Int;
        var var646: Int;
        var var652: Int;
        var var656: Int;
        var var6: Entity = this;
        if (!Std.is(this_, en.inter.Door) && !Std.is(this_, en.active.EtheralDoorSocle)) {
            var14 = false;
        } else {
            if (this._level == null) {
                var10 = null;
            } else {
                var10 = this._level.map;
            }
            var this_Cx: Int = this_.cx;
            var this_Cy: Int = this_.cy;
            var14 = this_Cx < 0 || this_Cx >= var10.wid || this_Cy < 0 || this_Cy >= var10.hei || var10.collisions[this_Cx + this_Cy * var10.wid] & 1 != 0;
        }
        if (var14) {
            var94 = this.sightCheckCase(this_.cx - 1, this_.cy, false, null) || this.sightCheckCase(this_.cx + 1, this_.cy, false, null);
        } else {
            var var103: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var var117: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var var126: Int = Std.int((this_.cx + this_.xr) * 24.0 / 24.0);
            var var137: Int = Std.int(((this_.cy + this_.yr) * 24.0 - this_.hei * 0.5) / 24.0);
            if (null != null) {
                var138 = var103;
                var30 = var117;
                var31 = var126;
                var32 = var137;
                if (var6._level == null) {
                    var140 = null;
                } else {
                    var140 = var6._level.map;
                }
                if (var103 >= 0 && var103 < var140.wid && var117 >= 0 && var117 < var140.hei) {
                    if (var103 < 0 || var103 >= var140.wid || var117 < 0 || var117 >= var140.hei || var140.collisions[var103 + var117 * var140.wid] & 1 != 0 && var140.collisions[var103 + var117 * var140.wid] & 4 == 0) {
                        if (false) {
                            if (var6._level == null) {
                                var17 = null;
                            } else {
                                var17 = var6._level.map;
                            }
                            if (var103 >= 0 && var103 < var17.wid && var117 >= 0 && var117 < var17.hei) {
                                if (var17.collisions[var103 + var117 * var17.wid] & 8 != 0) {
                                    if (var103 < 0 || var103 >= var17.wid || var117 + 1 < 0 || var117 + 1 >= var17.hei || var17.collisions[var103 + (var117 + 1) * var17.wid] & 1 != 0) {
                                        var38 = var103 >= 0 && var103 < var17.wid && var117 - 1 >= 0 && var117 - 1 < var17.hei && var17.collisions[var103 + (var117 - 1) * var17.wid] & 512 != 0;
                                    } else {
                                        var38 = true;
                                    }
                                } else {
                                    var38 = false;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = false;
                        }
                    } else {
                        var38 = true;
                    }
                } else {
                    if (false) {
                        if (var6._level == null) {
                            var17 = null;
                        } else {
                            var17 = var6._level.map;
                        }
                        if (var103 >= 0 && var103 < var17.wid && var117 >= 0 && var117 < var17.hei) {
                            if (var17.collisions[var103 + var117 * var17.wid] & 8 != 0) {
                                if (var103 < 0 || var103 >= var17.wid || var117 + 1 < 0 || var117 + 1 >= var17.hei || var17.collisions[var103 + (var117 + 1) * var17.wid] & 1 != 0) {
                                    var38 = var103 >= 0 && var103 < var17.wid && var117 - 1 >= 0 && var117 - 1 < var17.hei && var17.collisions[var103 + (var117 - 1) * var17.wid] & 512 != 0;
                                } else {
                                    var38 = true;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = false;
                        }
                    } else {
                        var38 = false;
                    }
                }
                if (!var38) {
                    if (var6._level == null) {
                        var226 = null;
                    } else {
                        var226 = var6._level.map;
                    }
                    var228 = cast(null, Int);
                    var231 = var103 + var117 * var226.wid;
                    if (var231 >= var226.fastSpots.length) {
                        var41 = false;
                    } else {
                        var42 = var226.fastSpots[var231];
                        if (var42 != null) {
                            if (var228 > 31) {
                                var236 = var42.high;
                            } else {
                                var236 = var42.low;
                            }
                            var41 = var236 & 1 << var228 != 0;
                        } else {
                            var41 = false;
                        }
                    }
                } else {
                    var41 = true;
                }
                if (var41) {
                    if (var6._level == null) {
                        var242 = null;
                    } else {
                        var242 = var6._level.map;
                    }
                    if (var126 >= 0 && var126 < var242.wid && var137 >= 0 && var137 < var242.hei) {
                        if (var126 < 0 || var126 >= var242.wid || var137 < 0 || var137 >= var242.hei || var242.collisions[var126 + var137 * var242.wid] & 1 != 0 && var242.collisions[var126 + var137 * var242.wid] & 4 == 0) {
                            if (false) {
                                if (var6._level == null) {
                                    var36 = null;
                                } else {
                                    var36 = var6._level.map;
                                }
                                if (var126 >= 0 && var126 < var36.wid && var137 >= 0 && var137 < var36.hei) {
                                    if (var36.collisions[var126 + var137 * var36.wid] & 8 != 0) {
                                        if (var126 < 0 || var126 >= var36.wid || var137 + 1 < 0 || var137 + 1 >= var36.hei || var36.collisions[var126 + (var137 + 1) * var36.wid] & 1 != 0) {
                                            var45 = var126 >= 0 && var126 < var36.wid && var137 - 1 >= 0 && var137 - 1 < var36.hei && var36.collisions[var126 + (var137 - 1) * var36.wid] & 512 != 0;
                                        } else {
                                            var45 = true;
                                        }
                                    } else {
                                        var45 = false;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        } else {
                            var45 = true;
                        }
                    } else {
                        if (false) {
                            if (var6._level == null) {
                                var36 = null;
                            } else {
                                var36 = var6._level.map;
                            }
                            if (var126 >= 0 && var126 < var36.wid && var137 >= 0 && var137 < var36.hei) {
                                if (var36.collisions[var126 + var137 * var36.wid] & 8 != 0) {
                                    if (var126 < 0 || var126 >= var36.wid || var137 + 1 < 0 || var137 + 1 >= var36.hei || var36.collisions[var126 + (var137 + 1) * var36.wid] & 1 != 0) {
                                        var45 = var126 >= 0 && var126 < var36.wid && var137 - 1 >= 0 && var137 - 1 < var36.hei && var36.collisions[var126 + (var137 - 1) * var36.wid] & 512 != 0;
                                    } else {
                                        var45 = true;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        } else {
                            var45 = false;
                        }
                    }
                    if (!var45) {
                        if (var6._level == null) {
                            var333 = null;
                        } else {
                            var333 = var6._level.map;
                        }
                        var335 = cast(null, Int);
                        var338 = var126 + var137 * var333.wid;
                        if (var338 >= var333.fastSpots.length) {
                            var46 = false;
                        } else {
                            var343 = var333.fastSpots[var338];
                            if (var343 != null) {
                                if (var335 > 31) {
                                    var347 = var343.high;
                                } else {
                                    var347 = var343.low;
                                }
                                var46 = var347 & 1 << var335 != 0;
                            } else {
                                var46 = false;
                            }
                        }
                    } else {
                        var46 = true;
                    }
                    var352 = !var46;
                } else {
                    var352 = true;
                }
                if (var352) {
                    var94 = false;
                } else {
                    var355 = var137 - var117;
                    var356 = var126 - var103;
                    var358 = (var355 < 0 ? -var355 : var355);
                    var360 = (var356 < 0 ? -var356 : var356);
                    var361 = var358 > var360;
                    if (var358 > var360) {
                        var138 = var117;
                        var30 = var103;
                        var31 = var137;
                        var32 = var126;
                    }
                    if (var31 < var138) {
                        var362 = var138;
                        var138 = var31;
                        var31 = var362;
                        var363 = var30;
                        var30 = var32;
                        var32 = var363;
                    }
                    var364 = var31 - var138;
                    var365 = var32 - var30;
                    var367 = Math.floor((var32 - var30 < 0 ? -var365 : var365));
                    var371 = Math.floor(var364 / 2.0);
                    var50 = var30;
                    var51 = (var30 < var32 ? 1 : -1);
                    var372 = true;
                    if (var361) {
                        var53 = var31 + 1;
                        for (var373 in var138...var53) {
                            if (var6._level == null) {
                                var375 = null;
                            } else {
                                var375 = var6._level.map;
                            }
                            if (var50 >= 0 && var50 < var375.wid && var373 >= 0 && var373 < var375.hei) {
                                if (var50 >= 0 && var50 < var375.wid && var373 >= 0 && var373 < var375.hei) {
                                    wid2 = var375.wid;
                                    var394 = var375.collisions[var50 + var373 * var375.wid] & 1 != 0;
                                } else {
                                    var394 = true;
                                }
                                if (var394) {
                                    wid3 = var375.wid;
                                    if (var375.collisions[var50 + var373 * var375.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var408 = null;
                                            } else {
                                                var408 = var6._level.map;
                                            }
                                            if (var50 >= 0 && var50 < var408.wid && var373 >= 0 && var373 < var408.hei) {
                                                if (var408.collisions[var50 + var373 * var408.wid] & 8 != 0) {
                                                    if (var50 < 0 || var50 >= var408.wid || var373 + 1 < 0 || var373 + 1 >= var408.hei || var408.collisions[var50 + (var373 + 1) * var408.wid] & 1 != 0) {
                                                        var59 = var50 >= 0 && var50 < var408.wid && var373 - 1 >= 0 && var373 - 1 < var408.hei && var408.collisions[var50 + (var373 - 1) * var408.wid] & 512 != 0;
                                                    } else {
                                                        var59 = true;
                                                    }
                                                } else {
                                                    var59 = false;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = true;
                                    }
                                } else {
                                    var59 = true;
                                }
                            } else {
                                if (false) {
                                    if (var6._level == null) {
                                        var408 = null;
                                    } else {
                                        var408 = var6._level.map;
                                    }
                                    if (var50 >= 0 && var50 < var408.wid && var373 >= 0 && var373 < var408.hei) {
                                        if (var408.collisions[var50 + var373 * var408.wid] & 8 != 0) {
                                            if (var50 < 0 || var50 >= var408.wid || var373 + 1 < 0 || var373 + 1 >= var408.hei || var408.collisions[var50 + (var373 + 1) * var408.wid] & 1 != 0) {
                                                var59 = var50 >= 0 && var50 < var408.wid && var373 - 1 >= 0 && var373 - 1 < var408.hei && var408.collisions[var50 + (var373 - 1) * var408.wid] & 512 != 0;
                                            } else {
                                                var59 = true;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = false;
                                    }
                                } else {
                                    var59 = false;
                                }
                            }
                            if (!var59) {
                                if (var6._level == null) {
                                    var462 = null;
                                } else {
                                    var462 = var6._level.map;
                                }
                                var464 = cast(null, Int);
                                wid4 = var462.wid;
                                var467 = var50 + var373 * var462.wid;
                                if (var467 >= var462.fastSpots.length) {
                                    var61 = false;
                                } else {
                                    var472 = var462.fastSpots[var467];
                                    if (var472 != null) {
                                        if (var464 > 31) {
                                            var476 = var472.high;
                                        } else {
                                            var476 = var472.low;
                                        }
                                        var61 = var476 & 1 << var464 != 0;
                                    } else {
                                        var61 = false;
                                    }
                                }
                            } else {
                                var61 = true;
                            }
                            if (!var61) {
                                var372 = false;
                                break;
                            }
                            var482 = var371 - var367;
                            var371 = var482;
                            if (var482 < 0) {
                                var50 += var51;
                                var371 += var364;
                            }
                        }
                    } else {
                        var488 = var31 + 1;
                        for (var489 in var138...var488) {
                            if (var6._level == null) {
                                var491 = null;
                            } else {
                                var491 = var6._level.map;
                            }
                            if (var489 >= 0 && var489 < var491.wid && var50 >= 0 && var50 < var491.hei) {
                                if (var489 >= 0 && var489 < var491.wid && var50 >= 0 && var50 < var491.hei) {
                                    wid5 = var491.wid;
                                    var513 = var491.collisions[var489 + var50 * var491.wid] & 1 != 0;
                                } else {
                                    var513 = true;
                                }
                                if (var513) {
                                    wid6 = var491.wid;
                                    if (var491.collisions[var489 + var50 * var491.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var527 = null;
                                            } else {
                                                var527 = var6._level.map;
                                            }
                                            if (var489 >= 0 && var489 < var527.wid && var50 >= 0 && var50 < var527.hei) {
                                                if (var527.collisions[var489 + var50 * var527.wid] & 8 != 0) {
                                                    if (var489 < 0 || var489 >= var527.wid || var50 + 1 < 0 || var50 + 1 >= var527.hei || var527.collisions[var489 + (var50 + 1) * var527.wid] & 1 != 0) {
                                                        var582 = var489 >= 0 && var489 < var527.wid && var50 - 1 >= 0 && var50 - 1 < var527.hei && var527.collisions[var489 + (var50 - 1) * var527.wid] & 512 != 0;
                                                    } else {
                                                        var582 = true;
                                                    }
                                                } else {
                                                    var582 = false;
                                                }
                                            } else {
                                                var582 = false;
                                            }
                                        } else {
                                            var582 = false;
                                        }
                                    } else {
                                        var582 = true;
                                    }
                                } else {
                                    var582 = true;
                                }
                            } else {
                                if (false) {
                                    if (var6._level == null) {
                                        var527 = null;
                                    } else {
                                        var527 = var6._level.map;
                                    }
                                    if (var489 >= 0 && var489 < var527.wid && var50 >= 0 && var50 < var527.hei) {
                                        if (var527.collisions[var489 + var50 * var527.wid] & 8 != 0) {
                                            if (var489 < 0 || var489 >= var527.wid || var50 + 1 < 0 || var50 + 1 >= var527.hei || var527.collisions[var489 + (var50 + 1) * var527.wid] & 1 != 0) {
                                                var582 = var489 >= 0 && var489 < var527.wid && var50 - 1 >= 0 && var50 - 1 < var527.hei && var527.collisions[var489 + (var50 - 1) * var527.wid] & 512 != 0;
                                            } else {
                                                var582 = true;
                                            }
                                        } else {
                                            var582 = false;
                                        }
                                    } else {
                                        var582 = false;
                                    }
                                } else {
                                    var582 = false;
                                }
                            }
                            if (!var582) {
                                if (var6._level == null) {
                                    var584 = null;
                                } else {
                                    var584 = var6._level.map;
                                }
                                var586 = cast(null, Int);
                                wid7 = var584.wid;
                                var589 = var489 + var50 * var584.wid;
                                if (var589 >= var584.fastSpots.length) {
                                    var592 = false;
                                } else {
                                    var595 = var584.fastSpots[var589];
                                    if (var595 != null) {
                                        if (var586 > 31) {
                                            var599 = var595.high;
                                        } else {
                                            var599 = var595.low;
                                        }
                                        var592 = var599 & 1 << var586 != 0;
                                    } else {
                                        var592 = false;
                                    }
                                }
                            } else {
                                var592 = true;
                            }
                            if (!var592) {
                                var372 = false;
                                break;
                            }
                            var605 = var371 - var367;
                            var371 = var605;
                            if (var605 < 0) {
                                var50 += var51;
                                var371 += var364;
                            }
                        }
                    }
                    var94 = var372;
                }
            } else {
                var609 = var103;
                var610 = var117;
                var611 = var126;
                var612 = var137;
                if (false) {
                    var62 = this.isPositionEmptyWithoutOneWay;
                } else {
                    var62 = this.isPositionEmpty;
                }
                if (var62(var103, var117) && var62(var126, var137)) {
                    var618 = var137 - var117;
                    var619 = var126 - var103;
                    var621 = (var618 < 0 ? -var618 : var618);
                    var623 = (var619 < 0 ? -var619 : var619);
                    var624 = var621 > var623;
                    if (var621 > var623) {
                        var609 = var117;
                        var610 = var103;
                        var611 = var137;
                        var612 = var126;
                    }
                    if (var611 < var609) {
                        var625 = var609;
                        var609 = var611;
                        var611 = var625;
                        var626 = var610;
                        var610 = var612;
                        var612 = var626;
                    }
                    var627 = var611 - var609;
                    var628 = var612 - var610;
                    var632 = Math.floor((var612 - var610 < 0 ? -var628 : var628));
                    var636 = Math.floor(var627 / 2.0);
                    var637 = var610;
                    var638 = (var610 < var612 ? 1 : -1);
                    var639 = true;
                    if (var624) {
                        var642 = var611 + 1;
                        for (var643 in var609...var642) {
                            if (!var62(var637, var643)) {
                                var639 = false;
                                break;
                            }
                            var646 = var636 - var632;
                            var636 = var646;
                            if (var646 < 0) {
                                var637 += var638;
                                var636 += var627;
                            }
                        }
                    } else {
                        var652 = var611 + 1;
                        for (var653 in var609...var652) {
                            if (!var62(var653, var637)) {
                                var639 = false;
                                break;
                            }
                            var656 = var636 - var632;
                            var636 = var656;
                            if (var656 < 0) {
                                var637 += var638;
                                var636 += var627;
                            }
                        }
                    }
                    var94 = var639;
                } else {
                    var94 = false;
                }
            }
        }
        if (var94) {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        }
        return;
    };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc2");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addFrontRect(inf1.radius, 3.0, null, null, null);
        atk1.dynOnChargeStart = () -> {
        var loop2: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
        }
        atk1.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk1.dynOnChargeComplete = () -> this._level.fx.playEnmAnim("fxEarthQuakerAtkB/fxEarthQuakerAtkB", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk1.getCastSpeed(), null);
        atk1.dynOnAttackAnim = () -> {
        var var66: Float;
        var var72: Float;
        var var75: Int;
        var pf: Platform;
        var var83: Float;
        var play2: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        atk1.playReleaseSfx(null, null, false, 0.0, null);
        var var47: Float = cast(inf1.props.bump, Float) * this.dir;
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            var var53: Int = (var47 > 0.0 ? 1 : -1);
            var var63: Float = 0.5 + (this.dx + this.bdx + (var47 < 0.0 ? -var47 : var47)) * 5.0;
            if (this.get_pf() == null) {
                var66 = 0.0;
            } else {
                var72 = this.cx + this.xr;
                if (var53 == -1) {
                    var75 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var75 = pf.left + pf.wid - 1 + 1;
                }
                var83 = var72 - var75;
                var66 = (var83 < 0.0 ? -var83 : var83);
            }
            if (var63 < var66) {
                this.bump(var47, 0.0, true);
            }
        }
        return;
    };
        atk1.dynOnExecute = (inf) -> {
        atk1.playHitSfx(null, null, false, 0.0, null);
        var var9: en.mob.Earthquaker = this;
        var var26: Float = this.cx + this.xr;
        var var31: Int = this.dir * 24;
        var var16: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = inf1;
        var9.legHitAt(var26 * 24.0 + var31 * var16.radius * 0.5, (this.cy + this.yr) * 24.0, true);
        var oldSkill: OldSkill = this.getOldSkill("cc3");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "cc3";
        }
        var var51: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        this.queueAttack(var51, false, null);
        this._level.viewport.shakeS(0.2, 0.75, 1.0);
        this._level.viewport.bumpAng(1.57, cast 1);
        return;
    };
        atk1.dynOnTouchEntity = (inf) -> {
        var var14: Bool;
        var var10: LevelMap;
        var var94: Bool;
        var var138: Int;
        var var30: Int;
        var var31: Int;
        var var32: Int;
        var var140: LevelMap;
        var var17: LevelMap;
        var var38: Bool;
        var var226: LevelMap;
        var var228: Int;
        var var231: Int;
        var var41: Bool;
        var var42: SpotFlags;
        var var236: Int;
        var var242: LevelMap;
        var var36: LevelMap;
        var var45: Bool;
        var var333: LevelMap;
        var var335: Int;
        var var338: Int;
        var var46: Bool;
        var var343: SpotFlags;
        var var347: Int;
        var var352: Bool;
        var var355: Int;
        var var356: Int;
        var var358: Int;
        var var360: Int;
        var var361: Bool;
        var var362: Int;
        var var363: Int;
        var var364: Int;
        var var365: Int;
        var var367: Int;
        var var371: Int;
        var var50: Int;
        var var51: Int;
        var var372: Bool;
        var var53: Int;
        var var375: LevelMap;
        var wid2: Int;
        var var394: Bool;
        var wid3: Int;
        var var408: LevelMap;
        var var59: Bool;
        var var462: LevelMap;
        var var464: Int;
        var wid4: Int;
        var var467: Int;
        var var61: Bool;
        var var472: SpotFlags;
        var var476: Int;
        var var482: Int;
        var var488: Int;
        var var491: LevelMap;
        var wid5: Int;
        var var513: Bool;
        var wid6: Int;
        var var527: LevelMap;
        var var582: Bool;
        var var584: LevelMap;
        var var586: Int;
        var wid7: Int;
        var var589: Int;
        var var592: Bool;
        var var595: SpotFlags;
        var var599: Int;
        var var605: Int;
        var var609: Int;
        var var610: Int;
        var var611: Int;
        var var612: Int;
        var var62: ((Int, Int) -> Bool);
        var var618: Int;
        var var619: Int;
        var var621: Int;
        var var623: Int;
        var var624: Bool;
        var var625: Int;
        var var626: Int;
        var var627: Int;
        var var628: Int;
        var var632: Int;
        var var636: Int;
        var var637: Int;
        var var638: Int;
        var var639: Bool;
        var var642: Int;
        var var646: Int;
        var var652: Int;
        var var656: Int;
        var var6: Entity = this;
        if (!Std.is(inf, en.inter.Door) && !Std.is(inf, en.active.EtheralDoorSocle)) {
            var14 = false;
        } else {
            if (this._level == null) {
                var10 = null;
            } else {
                var10 = this._level.map;
            }
            var infCx: Int = inf.cx;
            var infCy: Int = inf.cy;
            var14 = infCx < 0 || infCx >= var10.wid || infCy < 0 || infCy >= var10.hei || var10.collisions[infCx + infCy * var10.wid] & 1 != 0;
        }
        if (var14) {
            var94 = this.sightCheckCase(inf.cx - 1, inf.cy, false, null) || this.sightCheckCase(inf.cx + 1, inf.cy, false, null);
        } else {
            var var103: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var var117: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var var126: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
            var var137: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
            if (null != null) {
                var138 = var103;
                var30 = var117;
                var31 = var126;
                var32 = var137;
                if (var6._level == null) {
                    var140 = null;
                } else {
                    var140 = var6._level.map;
                }
                if (var103 >= 0 && var103 < var140.wid && var117 >= 0 && var117 < var140.hei) {
                    if (var103 < 0 || var103 >= var140.wid || var117 < 0 || var117 >= var140.hei || var140.collisions[var103 + var117 * var140.wid] & 1 != 0 && var140.collisions[var103 + var117 * var140.wid] & 4 == 0) {
                        if (false) {
                            if (var6._level == null) {
                                var17 = null;
                            } else {
                                var17 = var6._level.map;
                            }
                            if (var103 >= 0 && var103 < var17.wid && var117 >= 0 && var117 < var17.hei) {
                                if (var17.collisions[var103 + var117 * var17.wid] & 8 != 0) {
                                    if (var103 < 0 || var103 >= var17.wid || var117 + 1 < 0 || var117 + 1 >= var17.hei || var17.collisions[var103 + (var117 + 1) * var17.wid] & 1 != 0) {
                                        var38 = var103 >= 0 && var103 < var17.wid && var117 - 1 >= 0 && var117 - 1 < var17.hei && var17.collisions[var103 + (var117 - 1) * var17.wid] & 512 != 0;
                                    } else {
                                        var38 = true;
                                    }
                                } else {
                                    var38 = false;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = false;
                        }
                    } else {
                        var38 = true;
                    }
                } else {
                    if (false) {
                        if (var6._level == null) {
                            var17 = null;
                        } else {
                            var17 = var6._level.map;
                        }
                        if (var103 >= 0 && var103 < var17.wid && var117 >= 0 && var117 < var17.hei) {
                            if (var17.collisions[var103 + var117 * var17.wid] & 8 != 0) {
                                if (var103 < 0 || var103 >= var17.wid || var117 + 1 < 0 || var117 + 1 >= var17.hei || var17.collisions[var103 + (var117 + 1) * var17.wid] & 1 != 0) {
                                    var38 = var103 >= 0 && var103 < var17.wid && var117 - 1 >= 0 && var117 - 1 < var17.hei && var17.collisions[var103 + (var117 - 1) * var17.wid] & 512 != 0;
                                } else {
                                    var38 = true;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = false;
                        }
                    } else {
                        var38 = false;
                    }
                }
                if (!var38) {
                    if (var6._level == null) {
                        var226 = null;
                    } else {
                        var226 = var6._level.map;
                    }
                    var228 = cast(null, Int);
                    var231 = var103 + var117 * var226.wid;
                    if (var231 >= var226.fastSpots.length) {
                        var41 = false;
                    } else {
                        var42 = var226.fastSpots[var231];
                        if (var42 != null) {
                            if (var228 > 31) {
                                var236 = var42.high;
                            } else {
                                var236 = var42.low;
                            }
                            var41 = var236 & 1 << var228 != 0;
                        } else {
                            var41 = false;
                        }
                    }
                } else {
                    var41 = true;
                }
                if (var41) {
                    if (var6._level == null) {
                        var242 = null;
                    } else {
                        var242 = var6._level.map;
                    }
                    if (var126 >= 0 && var126 < var242.wid && var137 >= 0 && var137 < var242.hei) {
                        if (var126 < 0 || var126 >= var242.wid || var137 < 0 || var137 >= var242.hei || var242.collisions[var126 + var137 * var242.wid] & 1 != 0 && var242.collisions[var126 + var137 * var242.wid] & 4 == 0) {
                            if (false) {
                                if (var6._level == null) {
                                    var36 = null;
                                } else {
                                    var36 = var6._level.map;
                                }
                                if (var126 >= 0 && var126 < var36.wid && var137 >= 0 && var137 < var36.hei) {
                                    if (var36.collisions[var126 + var137 * var36.wid] & 8 != 0) {
                                        if (var126 < 0 || var126 >= var36.wid || var137 + 1 < 0 || var137 + 1 >= var36.hei || var36.collisions[var126 + (var137 + 1) * var36.wid] & 1 != 0) {
                                            var45 = var126 >= 0 && var126 < var36.wid && var137 - 1 >= 0 && var137 - 1 < var36.hei && var36.collisions[var126 + (var137 - 1) * var36.wid] & 512 != 0;
                                        } else {
                                            var45 = true;
                                        }
                                    } else {
                                        var45 = false;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        } else {
                            var45 = true;
                        }
                    } else {
                        if (false) {
                            if (var6._level == null) {
                                var36 = null;
                            } else {
                                var36 = var6._level.map;
                            }
                            if (var126 >= 0 && var126 < var36.wid && var137 >= 0 && var137 < var36.hei) {
                                if (var36.collisions[var126 + var137 * var36.wid] & 8 != 0) {
                                    if (var126 < 0 || var126 >= var36.wid || var137 + 1 < 0 || var137 + 1 >= var36.hei || var36.collisions[var126 + (var137 + 1) * var36.wid] & 1 != 0) {
                                        var45 = var126 >= 0 && var126 < var36.wid && var137 - 1 >= 0 && var137 - 1 < var36.hei && var36.collisions[var126 + (var137 - 1) * var36.wid] & 512 != 0;
                                    } else {
                                        var45 = true;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        } else {
                            var45 = false;
                        }
                    }
                    if (!var45) {
                        if (var6._level == null) {
                            var333 = null;
                        } else {
                            var333 = var6._level.map;
                        }
                        var335 = cast(null, Int);
                        var338 = var126 + var137 * var333.wid;
                        if (var338 >= var333.fastSpots.length) {
                            var46 = false;
                        } else {
                            var343 = var333.fastSpots[var338];
                            if (var343 != null) {
                                if (var335 > 31) {
                                    var347 = var343.high;
                                } else {
                                    var347 = var343.low;
                                }
                                var46 = var347 & 1 << var335 != 0;
                            } else {
                                var46 = false;
                            }
                        }
                    } else {
                        var46 = true;
                    }
                    var352 = !var46;
                } else {
                    var352 = true;
                }
                if (var352) {
                    var94 = false;
                } else {
                    var355 = var137 - var117;
                    var356 = var126 - var103;
                    var358 = (var355 < 0 ? -var355 : var355);
                    var360 = (var356 < 0 ? -var356 : var356);
                    var361 = var358 > var360;
                    if (var358 > var360) {
                        var138 = var117;
                        var30 = var103;
                        var31 = var137;
                        var32 = var126;
                    }
                    if (var31 < var138) {
                        var362 = var138;
                        var138 = var31;
                        var31 = var362;
                        var363 = var30;
                        var30 = var32;
                        var32 = var363;
                    }
                    var364 = var31 - var138;
                    var365 = var32 - var30;
                    var367 = Math.floor((var32 - var30 < 0 ? -var365 : var365));
                    var371 = Math.floor(var364 / 2.0);
                    var50 = var30;
                    var51 = (var30 < var32 ? 1 : -1);
                    var372 = true;
                    if (var361) {
                        var53 = var31 + 1;
                        for (var373 in var138...var53) {
                            if (var6._level == null) {
                                var375 = null;
                            } else {
                                var375 = var6._level.map;
                            }
                            if (var50 >= 0 && var50 < var375.wid && var373 >= 0 && var373 < var375.hei) {
                                if (var50 >= 0 && var50 < var375.wid && var373 >= 0 && var373 < var375.hei) {
                                    wid2 = var375.wid;
                                    var394 = var375.collisions[var50 + var373 * var375.wid] & 1 != 0;
                                } else {
                                    var394 = true;
                                }
                                if (var394) {
                                    wid3 = var375.wid;
                                    if (var375.collisions[var50 + var373 * var375.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var408 = null;
                                            } else {
                                                var408 = var6._level.map;
                                            }
                                            if (var50 >= 0 && var50 < var408.wid && var373 >= 0 && var373 < var408.hei) {
                                                if (var408.collisions[var50 + var373 * var408.wid] & 8 != 0) {
                                                    if (var50 < 0 || var50 >= var408.wid || var373 + 1 < 0 || var373 + 1 >= var408.hei || var408.collisions[var50 + (var373 + 1) * var408.wid] & 1 != 0) {
                                                        var59 = var50 >= 0 && var50 < var408.wid && var373 - 1 >= 0 && var373 - 1 < var408.hei && var408.collisions[var50 + (var373 - 1) * var408.wid] & 512 != 0;
                                                    } else {
                                                        var59 = true;
                                                    }
                                                } else {
                                                    var59 = false;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = true;
                                    }
                                } else {
                                    var59 = true;
                                }
                            } else {
                                if (false) {
                                    if (var6._level == null) {
                                        var408 = null;
                                    } else {
                                        var408 = var6._level.map;
                                    }
                                    if (var50 >= 0 && var50 < var408.wid && var373 >= 0 && var373 < var408.hei) {
                                        if (var408.collisions[var50 + var373 * var408.wid] & 8 != 0) {
                                            if (var50 < 0 || var50 >= var408.wid || var373 + 1 < 0 || var373 + 1 >= var408.hei || var408.collisions[var50 + (var373 + 1) * var408.wid] & 1 != 0) {
                                                var59 = var50 >= 0 && var50 < var408.wid && var373 - 1 >= 0 && var373 - 1 < var408.hei && var408.collisions[var50 + (var373 - 1) * var408.wid] & 512 != 0;
                                            } else {
                                                var59 = true;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = false;
                                    }
                                } else {
                                    var59 = false;
                                }
                            }
                            if (!var59) {
                                if (var6._level == null) {
                                    var462 = null;
                                } else {
                                    var462 = var6._level.map;
                                }
                                var464 = cast(null, Int);
                                wid4 = var462.wid;
                                var467 = var50 + var373 * var462.wid;
                                if (var467 >= var462.fastSpots.length) {
                                    var61 = false;
                                } else {
                                    var472 = var462.fastSpots[var467];
                                    if (var472 != null) {
                                        if (var464 > 31) {
                                            var476 = var472.high;
                                        } else {
                                            var476 = var472.low;
                                        }
                                        var61 = var476 & 1 << var464 != 0;
                                    } else {
                                        var61 = false;
                                    }
                                }
                            } else {
                                var61 = true;
                            }
                            if (!var61) {
                                var372 = false;
                                break;
                            }
                            var482 = var371 - var367;
                            var371 = var482;
                            if (var482 < 0) {
                                var50 += var51;
                                var371 += var364;
                            }
                        }
                    } else {
                        var488 = var31 + 1;
                        for (var489 in var138...var488) {
                            if (var6._level == null) {
                                var491 = null;
                            } else {
                                var491 = var6._level.map;
                            }
                            if (var489 >= 0 && var489 < var491.wid && var50 >= 0 && var50 < var491.hei) {
                                if (var489 >= 0 && var489 < var491.wid && var50 >= 0 && var50 < var491.hei) {
                                    wid5 = var491.wid;
                                    var513 = var491.collisions[var489 + var50 * var491.wid] & 1 != 0;
                                } else {
                                    var513 = true;
                                }
                                if (var513) {
                                    wid6 = var491.wid;
                                    if (var491.collisions[var489 + var50 * var491.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var527 = null;
                                            } else {
                                                var527 = var6._level.map;
                                            }
                                            if (var489 >= 0 && var489 < var527.wid && var50 >= 0 && var50 < var527.hei) {
                                                if (var527.collisions[var489 + var50 * var527.wid] & 8 != 0) {
                                                    if (var489 < 0 || var489 >= var527.wid || var50 + 1 < 0 || var50 + 1 >= var527.hei || var527.collisions[var489 + (var50 + 1) * var527.wid] & 1 != 0) {
                                                        var582 = var489 >= 0 && var489 < var527.wid && var50 - 1 >= 0 && var50 - 1 < var527.hei && var527.collisions[var489 + (var50 - 1) * var527.wid] & 512 != 0;
                                                    } else {
                                                        var582 = true;
                                                    }
                                                } else {
                                                    var582 = false;
                                                }
                                            } else {
                                                var582 = false;
                                            }
                                        } else {
                                            var582 = false;
                                        }
                                    } else {
                                        var582 = true;
                                    }
                                } else {
                                    var582 = true;
                                }
                            } else {
                                if (false) {
                                    if (var6._level == null) {
                                        var527 = null;
                                    } else {
                                        var527 = var6._level.map;
                                    }
                                    if (var489 >= 0 && var489 < var527.wid && var50 >= 0 && var50 < var527.hei) {
                                        if (var527.collisions[var489 + var50 * var527.wid] & 8 != 0) {
                                            if (var489 < 0 || var489 >= var527.wid || var50 + 1 < 0 || var50 + 1 >= var527.hei || var527.collisions[var489 + (var50 + 1) * var527.wid] & 1 != 0) {
                                                var582 = var489 >= 0 && var489 < var527.wid && var50 - 1 >= 0 && var50 - 1 < var527.hei && var527.collisions[var489 + (var50 - 1) * var527.wid] & 512 != 0;
                                            } else {
                                                var582 = true;
                                            }
                                        } else {
                                            var582 = false;
                                        }
                                    } else {
                                        var582 = false;
                                    }
                                } else {
                                    var582 = false;
                                }
                            }
                            if (!var582) {
                                if (var6._level == null) {
                                    var584 = null;
                                } else {
                                    var584 = var6._level.map;
                                }
                                var586 = cast(null, Int);
                                wid7 = var584.wid;
                                var589 = var489 + var50 * var584.wid;
                                if (var589 >= var584.fastSpots.length) {
                                    var592 = false;
                                } else {
                                    var595 = var584.fastSpots[var589];
                                    if (var595 != null) {
                                        if (var586 > 31) {
                                            var599 = var595.high;
                                        } else {
                                            var599 = var595.low;
                                        }
                                        var592 = var599 & 1 << var586 != 0;
                                    } else {
                                        var592 = false;
                                    }
                                }
                            } else {
                                var592 = true;
                            }
                            if (!var592) {
                                var372 = false;
                                break;
                            }
                            var605 = var371 - var367;
                            var371 = var605;
                            if (var605 < 0) {
                                var50 += var51;
                                var371 += var364;
                            }
                        }
                    }
                    var94 = var372;
                }
            } else {
                var609 = var103;
                var610 = var117;
                var611 = var126;
                var612 = var137;
                if (false) {
                    var62 = this.isPositionEmptyWithoutOneWay;
                } else {
                    var62 = this.isPositionEmpty;
                }
                if (var62(var103, var117) && var62(var126, var137)) {
                    var618 = var137 - var117;
                    var619 = var126 - var103;
                    var621 = (var618 < 0 ? -var618 : var618);
                    var623 = (var619 < 0 ? -var619 : var619);
                    var624 = var621 > var623;
                    if (var621 > var623) {
                        var609 = var117;
                        var610 = var103;
                        var611 = var137;
                        var612 = var126;
                    }
                    if (var611 < var609) {
                        var625 = var609;
                        var609 = var611;
                        var611 = var625;
                        var626 = var610;
                        var610 = var612;
                        var612 = var626;
                    }
                    var627 = var611 - var609;
                    var628 = var612 - var610;
                    var632 = Math.floor((var612 - var610 < 0 ? -var628 : var628));
                    var636 = Math.floor(var627 / 2.0);
                    var637 = var610;
                    var638 = (var610 < var612 ? 1 : -1);
                    var639 = true;
                    if (var624) {
                        var642 = var611 + 1;
                        for (var643 in var609...var642) {
                            if (!var62(var637, var643)) {
                                var639 = false;
                                break;
                            }
                            var646 = var636 - var632;
                            var636 = var646;
                            if (var646 < 0) {
                                var637 += var638;
                                var636 += var627;
                            }
                        }
                    } else {
                        var652 = var611 + 1;
                        for (var653 in var609...var652) {
                            if (!var62(var653, var637)) {
                                var639 = false;
                                break;
                            }
                            var656 = var636 - var632;
                            var636 = var656;
                            if (var656 < 0) {
                                var637 += var638;
                                var636 += var627;
                            }
                        }
                    }
                    var94 = var639;
                } else {
                    var94 = false;
                }
            }
        }
        if (var94) {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf1.power, null, inf);
        }
        return;
    };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc3");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addFrontRect(inf2.radius, 3.0, null, null, null);
        atk2.dynOnChargeStart = () -> {
        var loop2: AnimManager = this.spr.get_anim().play(inf2.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
        }
        atk2.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk2.dynOnChargeComplete = () -> this._level.fx.playEnmAnim("fxEarthQuakerAtkA/FxEarthQuakerAtkA", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk2.getCastSpeed(), null);
        atk2.dynOnAttackAnim = () -> {
        var var66: Float;
        var var72: Float;
        var var75: Int;
        var pf: Platform;
        var var83: Float;
        var play2: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        atk2.playReleaseSfx(null, null, false, 0.0, null);
        var var47: Float = cast(inf2.props.bump, Float) * this.dir;
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            var var53: Int = (var47 > 0.0 ? 1 : -1);
            var var63: Float = 0.5 + (this.dx + this.bdx + (var47 < 0.0 ? -var47 : var47)) * 5.0;
            if (this.get_pf() == null) {
                var66 = 0.0;
            } else {
                var72 = this.cx + this.xr;
                if (var53 == -1) {
                    var75 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var75 = pf.left + pf.wid - 1 + 1;
                }
                var83 = var72 - var75;
                var66 = (var83 < 0.0 ? -var83 : var83);
            }
            if (var63 < var66) {
                this.bump(var47, 0.0, true);
            }
        }
        return;
    };
        atk2.dynOnExecute = (inf) -> {
        atk2.playHitSfx(null, null, false, 0.0, null);
        var var9: en.mob.Earthquaker = this;
        var var26: Float = this.cx + this.xr;
        var var31: Int = this.dir * 24;
        var var16: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = inf2;
        var9.legHitAt(var26 * 24.0 + var31 * var16.radius * 0.5, (this.cy + this.yr) * 24.0, true);
        var oldSkill: OldSkill = this.getOldSkill("cc4");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "cc4";
        }
        var var51: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        this.queueAttack(var51, false, null);
        this._level.viewport.shakeS(0.2, 0.75, 1.0);
        this._level.viewport.bumpAng(1.57, cast 1);
        return;
    };
        atk2.dynOnTouchEntity = (inf) -> {
        var var14: Bool;
        var var10: LevelMap;
        var var94: Bool;
        var var138: Int;
        var var30: Int;
        var var31: Int;
        var var32: Int;
        var var140: LevelMap;
        var var17: LevelMap;
        var var38: Bool;
        var var226: LevelMap;
        var var228: Int;
        var var231: Int;
        var var41: Bool;
        var var42: SpotFlags;
        var var236: Int;
        var var242: LevelMap;
        var var36: LevelMap;
        var var45: Bool;
        var var333: LevelMap;
        var var335: Int;
        var var338: Int;
        var var46: Bool;
        var var343: SpotFlags;
        var var347: Int;
        var var352: Bool;
        var var355: Int;
        var var356: Int;
        var var358: Int;
        var var360: Int;
        var var361: Bool;
        var var362: Int;
        var var363: Int;
        var var364: Int;
        var var365: Int;
        var var367: Int;
        var var371: Int;
        var var50: Int;
        var var51: Int;
        var var372: Bool;
        var var53: Int;
        var var375: LevelMap;
        var wid2: Int;
        var var394: Bool;
        var wid3: Int;
        var var408: LevelMap;
        var var59: Bool;
        var var462: LevelMap;
        var var464: Int;
        var wid4: Int;
        var var467: Int;
        var var61: Bool;
        var var472: SpotFlags;
        var var476: Int;
        var var482: Int;
        var var488: Int;
        var var491: LevelMap;
        var wid5: Int;
        var var513: Bool;
        var wid6: Int;
        var var527: LevelMap;
        var var582: Bool;
        var var584: LevelMap;
        var var586: Int;
        var wid7: Int;
        var var589: Int;
        var var592: Bool;
        var var595: SpotFlags;
        var var599: Int;
        var var605: Int;
        var var609: Int;
        var var610: Int;
        var var611: Int;
        var var612: Int;
        var var62: ((Int, Int) -> Bool);
        var var618: Int;
        var var619: Int;
        var var621: Int;
        var var623: Int;
        var var624: Bool;
        var var625: Int;
        var var626: Int;
        var var627: Int;
        var var628: Int;
        var var632: Int;
        var var636: Int;
        var var637: Int;
        var var638: Int;
        var var639: Bool;
        var var642: Int;
        var var646: Int;
        var var652: Int;
        var var656: Int;
        var var6: Entity = this;
        if (!Std.is(inf, en.inter.Door) && !Std.is(inf, en.active.EtheralDoorSocle)) {
            var14 = false;
        } else {
            if (this._level == null) {
                var10 = null;
            } else {
                var10 = this._level.map;
            }
            var infCx: Int = inf.cx;
            var infCy: Int = inf.cy;
            var14 = infCx < 0 || infCx >= var10.wid || infCy < 0 || infCy >= var10.hei || var10.collisions[infCx + infCy * var10.wid] & 1 != 0;
        }
        if (var14) {
            var94 = this.sightCheckCase(inf.cx - 1, inf.cy, false, null) || this.sightCheckCase(inf.cx + 1, inf.cy, false, null);
        } else {
            var var103: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var var117: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var var126: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
            var var137: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
            if (null != null) {
                var138 = var103;
                var30 = var117;
                var31 = var126;
                var32 = var137;
                if (var6._level == null) {
                    var140 = null;
                } else {
                    var140 = var6._level.map;
                }
                if (var103 >= 0 && var103 < var140.wid && var117 >= 0 && var117 < var140.hei) {
                    if (var103 < 0 || var103 >= var140.wid || var117 < 0 || var117 >= var140.hei || var140.collisions[var103 + var117 * var140.wid] & 1 != 0 && var140.collisions[var103 + var117 * var140.wid] & 4 == 0) {
                        if (false) {
                            if (var6._level == null) {
                                var17 = null;
                            } else {
                                var17 = var6._level.map;
                            }
                            if (var103 >= 0 && var103 < var17.wid && var117 >= 0 && var117 < var17.hei) {
                                if (var17.collisions[var103 + var117 * var17.wid] & 8 != 0) {
                                    if (var103 < 0 || var103 >= var17.wid || var117 + 1 < 0 || var117 + 1 >= var17.hei || var17.collisions[var103 + (var117 + 1) * var17.wid] & 1 != 0) {
                                        var38 = var103 >= 0 && var103 < var17.wid && var117 - 1 >= 0 && var117 - 1 < var17.hei && var17.collisions[var103 + (var117 - 1) * var17.wid] & 512 != 0;
                                    } else {
                                        var38 = true;
                                    }
                                } else {
                                    var38 = false;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = false;
                        }
                    } else {
                        var38 = true;
                    }
                } else {
                    if (false) {
                        if (var6._level == null) {
                            var17 = null;
                        } else {
                            var17 = var6._level.map;
                        }
                        if (var103 >= 0 && var103 < var17.wid && var117 >= 0 && var117 < var17.hei) {
                            if (var17.collisions[var103 + var117 * var17.wid] & 8 != 0) {
                                if (var103 < 0 || var103 >= var17.wid || var117 + 1 < 0 || var117 + 1 >= var17.hei || var17.collisions[var103 + (var117 + 1) * var17.wid] & 1 != 0) {
                                    var38 = var103 >= 0 && var103 < var17.wid && var117 - 1 >= 0 && var117 - 1 < var17.hei && var17.collisions[var103 + (var117 - 1) * var17.wid] & 512 != 0;
                                } else {
                                    var38 = true;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = false;
                        }
                    } else {
                        var38 = false;
                    }
                }
                if (!var38) {
                    if (var6._level == null) {
                        var226 = null;
                    } else {
                        var226 = var6._level.map;
                    }
                    var228 = cast(null, Int);
                    var231 = var103 + var117 * var226.wid;
                    if (var231 >= var226.fastSpots.length) {
                        var41 = false;
                    } else {
                        var42 = var226.fastSpots[var231];
                        if (var42 != null) {
                            if (var228 > 31) {
                                var236 = var42.high;
                            } else {
                                var236 = var42.low;
                            }
                            var41 = var236 & 1 << var228 != 0;
                        } else {
                            var41 = false;
                        }
                    }
                } else {
                    var41 = true;
                }
                if (var41) {
                    if (var6._level == null) {
                        var242 = null;
                    } else {
                        var242 = var6._level.map;
                    }
                    if (var126 >= 0 && var126 < var242.wid && var137 >= 0 && var137 < var242.hei) {
                        if (var126 < 0 || var126 >= var242.wid || var137 < 0 || var137 >= var242.hei || var242.collisions[var126 + var137 * var242.wid] & 1 != 0 && var242.collisions[var126 + var137 * var242.wid] & 4 == 0) {
                            if (false) {
                                if (var6._level == null) {
                                    var36 = null;
                                } else {
                                    var36 = var6._level.map;
                                }
                                if (var126 >= 0 && var126 < var36.wid && var137 >= 0 && var137 < var36.hei) {
                                    if (var36.collisions[var126 + var137 * var36.wid] & 8 != 0) {
                                        if (var126 < 0 || var126 >= var36.wid || var137 + 1 < 0 || var137 + 1 >= var36.hei || var36.collisions[var126 + (var137 + 1) * var36.wid] & 1 != 0) {
                                            var45 = var126 >= 0 && var126 < var36.wid && var137 - 1 >= 0 && var137 - 1 < var36.hei && var36.collisions[var126 + (var137 - 1) * var36.wid] & 512 != 0;
                                        } else {
                                            var45 = true;
                                        }
                                    } else {
                                        var45 = false;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        } else {
                            var45 = true;
                        }
                    } else {
                        if (false) {
                            if (var6._level == null) {
                                var36 = null;
                            } else {
                                var36 = var6._level.map;
                            }
                            if (var126 >= 0 && var126 < var36.wid && var137 >= 0 && var137 < var36.hei) {
                                if (var36.collisions[var126 + var137 * var36.wid] & 8 != 0) {
                                    if (var126 < 0 || var126 >= var36.wid || var137 + 1 < 0 || var137 + 1 >= var36.hei || var36.collisions[var126 + (var137 + 1) * var36.wid] & 1 != 0) {
                                        var45 = var126 >= 0 && var126 < var36.wid && var137 - 1 >= 0 && var137 - 1 < var36.hei && var36.collisions[var126 + (var137 - 1) * var36.wid] & 512 != 0;
                                    } else {
                                        var45 = true;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        } else {
                            var45 = false;
                        }
                    }
                    if (!var45) {
                        if (var6._level == null) {
                            var333 = null;
                        } else {
                            var333 = var6._level.map;
                        }
                        var335 = cast(null, Int);
                        var338 = var126 + var137 * var333.wid;
                        if (var338 >= var333.fastSpots.length) {
                            var46 = false;
                        } else {
                            var343 = var333.fastSpots[var338];
                            if (var343 != null) {
                                if (var335 > 31) {
                                    var347 = var343.high;
                                } else {
                                    var347 = var343.low;
                                }
                                var46 = var347 & 1 << var335 != 0;
                            } else {
                                var46 = false;
                            }
                        }
                    } else {
                        var46 = true;
                    }
                    var352 = !var46;
                } else {
                    var352 = true;
                }
                if (var352) {
                    var94 = false;
                } else {
                    var355 = var137 - var117;
                    var356 = var126 - var103;
                    var358 = (var355 < 0 ? -var355 : var355);
                    var360 = (var356 < 0 ? -var356 : var356);
                    var361 = var358 > var360;
                    if (var358 > var360) {
                        var138 = var117;
                        var30 = var103;
                        var31 = var137;
                        var32 = var126;
                    }
                    if (var31 < var138) {
                        var362 = var138;
                        var138 = var31;
                        var31 = var362;
                        var363 = var30;
                        var30 = var32;
                        var32 = var363;
                    }
                    var364 = var31 - var138;
                    var365 = var32 - var30;
                    var367 = Math.floor((var32 - var30 < 0 ? -var365 : var365));
                    var371 = Math.floor(var364 / 2.0);
                    var50 = var30;
                    var51 = (var30 < var32 ? 1 : -1);
                    var372 = true;
                    if (var361) {
                        var53 = var31 + 1;
                        for (var373 in var138...var53) {
                            if (var6._level == null) {
                                var375 = null;
                            } else {
                                var375 = var6._level.map;
                            }
                            if (var50 >= 0 && var50 < var375.wid && var373 >= 0 && var373 < var375.hei) {
                                if (var50 >= 0 && var50 < var375.wid && var373 >= 0 && var373 < var375.hei) {
                                    wid2 = var375.wid;
                                    var394 = var375.collisions[var50 + var373 * var375.wid] & 1 != 0;
                                } else {
                                    var394 = true;
                                }
                                if (var394) {
                                    wid3 = var375.wid;
                                    if (var375.collisions[var50 + var373 * var375.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var408 = null;
                                            } else {
                                                var408 = var6._level.map;
                                            }
                                            if (var50 >= 0 && var50 < var408.wid && var373 >= 0 && var373 < var408.hei) {
                                                if (var408.collisions[var50 + var373 * var408.wid] & 8 != 0) {
                                                    if (var50 < 0 || var50 >= var408.wid || var373 + 1 < 0 || var373 + 1 >= var408.hei || var408.collisions[var50 + (var373 + 1) * var408.wid] & 1 != 0) {
                                                        var59 = var50 >= 0 && var50 < var408.wid && var373 - 1 >= 0 && var373 - 1 < var408.hei && var408.collisions[var50 + (var373 - 1) * var408.wid] & 512 != 0;
                                                    } else {
                                                        var59 = true;
                                                    }
                                                } else {
                                                    var59 = false;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = true;
                                    }
                                } else {
                                    var59 = true;
                                }
                            } else {
                                if (false) {
                                    if (var6._level == null) {
                                        var408 = null;
                                    } else {
                                        var408 = var6._level.map;
                                    }
                                    if (var50 >= 0 && var50 < var408.wid && var373 >= 0 && var373 < var408.hei) {
                                        if (var408.collisions[var50 + var373 * var408.wid] & 8 != 0) {
                                            if (var50 < 0 || var50 >= var408.wid || var373 + 1 < 0 || var373 + 1 >= var408.hei || var408.collisions[var50 + (var373 + 1) * var408.wid] & 1 != 0) {
                                                var59 = var50 >= 0 && var50 < var408.wid && var373 - 1 >= 0 && var373 - 1 < var408.hei && var408.collisions[var50 + (var373 - 1) * var408.wid] & 512 != 0;
                                            } else {
                                                var59 = true;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = false;
                                    }
                                } else {
                                    var59 = false;
                                }
                            }
                            if (!var59) {
                                if (var6._level == null) {
                                    var462 = null;
                                } else {
                                    var462 = var6._level.map;
                                }
                                var464 = cast(null, Int);
                                wid4 = var462.wid;
                                var467 = var50 + var373 * var462.wid;
                                if (var467 >= var462.fastSpots.length) {
                                    var61 = false;
                                } else {
                                    var472 = var462.fastSpots[var467];
                                    if (var472 != null) {
                                        if (var464 > 31) {
                                            var476 = var472.high;
                                        } else {
                                            var476 = var472.low;
                                        }
                                        var61 = var476 & 1 << var464 != 0;
                                    } else {
                                        var61 = false;
                                    }
                                }
                            } else {
                                var61 = true;
                            }
                            if (!var61) {
                                var372 = false;
                                break;
                            }
                            var482 = var371 - var367;
                            var371 = var482;
                            if (var482 < 0) {
                                var50 += var51;
                                var371 += var364;
                            }
                        }
                    } else {
                        var488 = var31 + 1;
                        for (var489 in var138...var488) {
                            if (var6._level == null) {
                                var491 = null;
                            } else {
                                var491 = var6._level.map;
                            }
                            if (var489 >= 0 && var489 < var491.wid && var50 >= 0 && var50 < var491.hei) {
                                if (var489 >= 0 && var489 < var491.wid && var50 >= 0 && var50 < var491.hei) {
                                    wid5 = var491.wid;
                                    var513 = var491.collisions[var489 + var50 * var491.wid] & 1 != 0;
                                } else {
                                    var513 = true;
                                }
                                if (var513) {
                                    wid6 = var491.wid;
                                    if (var491.collisions[var489 + var50 * var491.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var527 = null;
                                            } else {
                                                var527 = var6._level.map;
                                            }
                                            if (var489 >= 0 && var489 < var527.wid && var50 >= 0 && var50 < var527.hei) {
                                                if (var527.collisions[var489 + var50 * var527.wid] & 8 != 0) {
                                                    if (var489 < 0 || var489 >= var527.wid || var50 + 1 < 0 || var50 + 1 >= var527.hei || var527.collisions[var489 + (var50 + 1) * var527.wid] & 1 != 0) {
                                                        var582 = var489 >= 0 && var489 < var527.wid && var50 - 1 >= 0 && var50 - 1 < var527.hei && var527.collisions[var489 + (var50 - 1) * var527.wid] & 512 != 0;
                                                    } else {
                                                        var582 = true;
                                                    }
                                                } else {
                                                    var582 = false;
                                                }
                                            } else {
                                                var582 = false;
                                            }
                                        } else {
                                            var582 = false;
                                        }
                                    } else {
                                        var582 = true;
                                    }
                                } else {
                                    var582 = true;
                                }
                            } else {
                                if (false) {
                                    if (var6._level == null) {
                                        var527 = null;
                                    } else {
                                        var527 = var6._level.map;
                                    }
                                    if (var489 >= 0 && var489 < var527.wid && var50 >= 0 && var50 < var527.hei) {
                                        if (var527.collisions[var489 + var50 * var527.wid] & 8 != 0) {
                                            if (var489 < 0 || var489 >= var527.wid || var50 + 1 < 0 || var50 + 1 >= var527.hei || var527.collisions[var489 + (var50 + 1) * var527.wid] & 1 != 0) {
                                                var582 = var489 >= 0 && var489 < var527.wid && var50 - 1 >= 0 && var50 - 1 < var527.hei && var527.collisions[var489 + (var50 - 1) * var527.wid] & 512 != 0;
                                            } else {
                                                var582 = true;
                                            }
                                        } else {
                                            var582 = false;
                                        }
                                    } else {
                                        var582 = false;
                                    }
                                } else {
                                    var582 = false;
                                }
                            }
                            if (!var582) {
                                if (var6._level == null) {
                                    var584 = null;
                                } else {
                                    var584 = var6._level.map;
                                }
                                var586 = cast(null, Int);
                                wid7 = var584.wid;
                                var589 = var489 + var50 * var584.wid;
                                if (var589 >= var584.fastSpots.length) {
                                    var592 = false;
                                } else {
                                    var595 = var584.fastSpots[var589];
                                    if (var595 != null) {
                                        if (var586 > 31) {
                                            var599 = var595.high;
                                        } else {
                                            var599 = var595.low;
                                        }
                                        var592 = var599 & 1 << var586 != 0;
                                    } else {
                                        var592 = false;
                                    }
                                }
                            } else {
                                var592 = true;
                            }
                            if (!var592) {
                                var372 = false;
                                break;
                            }
                            var605 = var371 - var367;
                            var371 = var605;
                            if (var605 < 0) {
                                var50 += var51;
                                var371 += var364;
                            }
                        }
                    }
                    var94 = var372;
                }
            } else {
                var609 = var103;
                var610 = var117;
                var611 = var126;
                var612 = var137;
                if (false) {
                    var62 = this.isPositionEmptyWithoutOneWay;
                } else {
                    var62 = this.isPositionEmpty;
                }
                if (var62(var103, var117) && var62(var126, var137)) {
                    var618 = var137 - var117;
                    var619 = var126 - var103;
                    var621 = (var618 < 0 ? -var618 : var618);
                    var623 = (var619 < 0 ? -var619 : var619);
                    var624 = var621 > var623;
                    if (var621 > var623) {
                        var609 = var117;
                        var610 = var103;
                        var611 = var137;
                        var612 = var126;
                    }
                    if (var611 < var609) {
                        var625 = var609;
                        var609 = var611;
                        var611 = var625;
                        var626 = var610;
                        var610 = var612;
                        var612 = var626;
                    }
                    var627 = var611 - var609;
                    var628 = var612 - var610;
                    var632 = Math.floor((var612 - var610 < 0 ? -var628 : var628));
                    var636 = Math.floor(var627 / 2.0);
                    var637 = var610;
                    var638 = (var610 < var612 ? 1 : -1);
                    var639 = true;
                    if (var624) {
                        var642 = var611 + 1;
                        for (var643 in var609...var642) {
                            if (!var62(var637, var643)) {
                                var639 = false;
                                break;
                            }
                            var646 = var636 - var632;
                            var636 = var646;
                            if (var646 < 0) {
                                var637 += var638;
                                var636 += var627;
                            }
                        }
                    } else {
                        var652 = var611 + 1;
                        for (var653 in var609...var652) {
                            if (!var62(var653, var637)) {
                                var639 = false;
                                break;
                            }
                            var656 = var636 - var632;
                            var636 = var656;
                            if (var656 < 0) {
                                var637 += var638;
                                var636 += var627;
                            }
                        }
                    }
                    var94 = var639;
                } else {
                    var94 = false;
                }
            }
        }
        if (var94) {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, inf);
        }
        return;
    };
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc4");
        var bodyOff: Int = Std.int(cast(inf3.props.x, Float));
        var len: Float = cast(inf3.props.distance, Float) - bodyOff;
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        var a: tool.Area = new tool.Area((len - 1.0) * 24.0, cast 48);
        a.setRelativePos(this, (len * 0.5 + bodyOff) * 24.0, 24.0);
        atk3.areas.push(a);
        atk3.dynOnChargeStart = () -> {
        var d: Int;
        var var71: Int;
        var var30: LevelMap;
        var var32: LevelMap;
        var var36: Bool;
        if (!this.moveBlocked()) {
            this.lookAt(this.aTarget);
        }
        var loop2: AnimManager = this.spr.get_anim().play(inf3.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf3.chargeAnimSpd, Float);
        }
        atk3.playChargeSfx(null, null, false, 0.0, null);
        var x: Int = this.cx + this.dir * bodyOff;
        if (len > 0.0) {
            var var63: Int = Std.int(len + 0.5);
            d = (var63 < len ? var63 + 1 : var63);
        } else {
            if (len < 0.0) {
                var71 = Std.int(len - 0.5);
                d = (var71 < len ? var71 + 1 : var71);
            } else {
                d = 0;
            }
        }
        while (true) {
            if (this._level == null) {
                var30 = null;
            } else {
                var30 = this._level.map;
            }
            var cy2: Int = this.cy;
            if (!(x < 0 || x >= var30.wid || cy2 < 0 || cy2 >= var30.hei || var30.collisions[x + cy2 * var30.wid] & 1 != 0)) {
                if (this._level == null) {
                    var32 = null;
                } else {
                    var32 = this._level.map;
                }
                var var104: Int = this.cy + 1;
                var36 = x < 0 || x >= var32.wid || var104 < 0 || var104 >= var32.hei || var32.collisions[x + var104 * var32.wid] & 1 != 0;
            } else {
                var36 = false;
            }
            if (!var36) {
                break;
            }
            var var120: Int = d;
            d--;
            if (var120 <= 0) {
                break;
            }
            var var122: en.mob.Earthquaker = this;
            var var123: pr.Level = var122._level;
            var fx2: Fx = var122._level.fx;
            var var124: Float = x;
            var var129: en.mob.Earthquaker = this;
            var cy3: Int = var129.cy;
            var var135: Float = (var129.cy + 1) * 24;
            var var137: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = inf3;
            var charge2: Float = var137.charge;
            fx2.groundAreaAnnounce((var124 + 0.5) * 24.0, var135, 16724787, 0.0, var137.charge);
            x += this.dir;
        }
        return;
    };
        atk3.dynOnChargeComplete = () -> this._level.fx.playEnmAnim("fxEarthQuakerAtkC/fxEarthQuakerAtkC", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk3.getCastSpeed(), null);
        atk3.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf3.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf3.execAnimSpd, Float);
        }
        atk3.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk3.dynOnExecute = (inf) -> {
        var var56: Float;
        var var62: Float;
        var var65: Int;
        var pf: Platform;
        var var73: Float;
        var d: Int;
        var var123: Int;
        var var28: LevelMap;
        var var30: LevelMap;
        var var34: Bool;
        atk3.playHitSfx(null, null, false, 0.0, null);
        var var39: Float = cast(inf3.props.bump, Float) * this.dir;
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            var var43: Int = (var39 > 0.0 ? 1 : -1);
            var var53: Float = 0.5 + (this.dx + this.bdx + (var39 < 0.0 ? -var39 : var39)) * 5.0;
            if (this.get_pf() == null) {
                var56 = 0.0;
            } else {
                var62 = this.cx + this.xr;
                if (var43 == -1) {
                    var65 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var65 = pf.left + pf.wid - 1 + 1;
                }
                var73 = var62 - var65;
                var56 = (var73 < 0.0 ? -var73 : var73);
            }
            if (var53 < var56) {
                this.bump(var39, 0.0, true);
            }
        }
        this.legHitAt((this.cx + this.xr) * 24.0 + this.dir * 24 * 3, (this.cy + this.yr) * 24.0, true);
        var x: Int = this.cx + this.dir * bodyOff;
        if (len > 0.0) {
            var var114: Int = Std.int(len + 0.5);
            d = (var114 < len ? var114 + 1 : var114);
        } else {
            if (len < 0.0) {
                var123 = Std.int(len - 0.5);
                d = (var123 < len ? var123 + 1 : var123);
            } else {
                d = 0;
            }
        }
        while (true) {
            if (this._level == null) {
                var28 = null;
            } else {
                var28 = this._level.map;
            }
            var cy2: Int = this.cy;
            if (!(x < 0 || x >= var28.wid || cy2 < 0 || cy2 >= var28.hei || var28.collisions[x + cy2 * var28.wid] & 1 != 0)) {
                if (this._level == null) {
                    var30 = null;
                } else {
                    var30 = this._level.map;
                }
                var var156: Int = this.cy + 1;
                var34 = x < 0 || x >= var30.wid || var156 < 0 || var156 >= var30.hei || var30.collisions[x + var156 * var30.wid] & 1 != 0;
            } else {
                var34 = false;
            }
            if (!var34) {
                break;
            }
            var var172: Int = d;
            d--;
            if (var172 <= 0) {
                break;
            }
            var var174: en.mob.Earthquaker = this;
            var var175: pr.Level = var174._level;
            var fx2: Fx = var174._level.fx;
            var var176: Float = x;
            var var181: en.mob.Earthquaker = this;
            var cy3: Int = var181.cy;
            fx2.groundExplosion((var176 + 0.5) * 24.0, (var181.cy + 1) * 24, 15620369, Math.random() * 0.15);
            x += this.dir;
        }
        this._level.viewport.bumpAng(1.57, cast 2);
        this._level.viewport.shakeS(0.2, 1.0, 1.2);
        return;
    };
        atk3.dynOnTouchEntity = (inf) -> {
        var var14: Bool;
        var var10: LevelMap;
        var var94: Bool;
        var var138: Int;
        var var30: Int;
        var var31: Int;
        var var32: Int;
        var var140: LevelMap;
        var var17: LevelMap;
        var var38: Bool;
        var var226: LevelMap;
        var var228: Int;
        var var231: Int;
        var var41: Bool;
        var var42: SpotFlags;
        var var236: Int;
        var var242: LevelMap;
        var var36: LevelMap;
        var var45: Bool;
        var var333: LevelMap;
        var var335: Int;
        var var338: Int;
        var var46: Bool;
        var var343: SpotFlags;
        var var347: Int;
        var var352: Bool;
        var var355: Int;
        var var356: Int;
        var var358: Int;
        var var360: Int;
        var var361: Bool;
        var var362: Int;
        var var363: Int;
        var var364: Int;
        var var365: Int;
        var var367: Int;
        var var371: Int;
        var var50: Int;
        var var51: Int;
        var var372: Bool;
        var var53: Int;
        var var375: LevelMap;
        var wid2: Int;
        var var394: Bool;
        var wid3: Int;
        var var408: LevelMap;
        var var59: Bool;
        var var462: LevelMap;
        var var464: Int;
        var wid4: Int;
        var var467: Int;
        var var61: Bool;
        var var472: SpotFlags;
        var var476: Int;
        var var482: Int;
        var var488: Int;
        var var491: LevelMap;
        var wid5: Int;
        var var513: Bool;
        var wid6: Int;
        var var527: LevelMap;
        var var582: Bool;
        var var584: LevelMap;
        var var586: Int;
        var wid7: Int;
        var var589: Int;
        var var592: Bool;
        var var595: SpotFlags;
        var var599: Int;
        var var605: Int;
        var var609: Int;
        var var610: Int;
        var var611: Int;
        var var612: Int;
        var var62: ((Int, Int) -> Bool);
        var var618: Int;
        var var619: Int;
        var var621: Int;
        var var623: Int;
        var var624: Bool;
        var var625: Int;
        var var626: Int;
        var var627: Int;
        var var628: Int;
        var var632: Int;
        var var636: Int;
        var var637: Int;
        var var638: Int;
        var var639: Bool;
        var var642: Int;
        var var646: Int;
        var var652: Int;
        var var656: Int;
        var var6: Entity = this;
        if (!Std.is(inf, en.inter.Door) && !Std.is(inf, en.active.EtheralDoorSocle)) {
            var14 = false;
        } else {
            if (this._level == null) {
                var10 = null;
            } else {
                var10 = this._level.map;
            }
            var infCx: Int = inf.cx;
            var infCy: Int = inf.cy;
            var14 = infCx < 0 || infCx >= var10.wid || infCy < 0 || infCy >= var10.hei || var10.collisions[infCx + infCy * var10.wid] & 1 != 0;
        }
        if (var14) {
            var94 = this.sightCheckCase(inf.cx - 1, inf.cy, false, null) || this.sightCheckCase(inf.cx + 1, inf.cy, false, null);
        } else {
            var var103: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var var117: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var var126: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
            var var137: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
            if (null != null) {
                var138 = var103;
                var30 = var117;
                var31 = var126;
                var32 = var137;
                if (var6._level == null) {
                    var140 = null;
                } else {
                    var140 = var6._level.map;
                }
                if (var103 >= 0 && var103 < var140.wid && var117 >= 0 && var117 < var140.hei) {
                    if (var103 < 0 || var103 >= var140.wid || var117 < 0 || var117 >= var140.hei || var140.collisions[var103 + var117 * var140.wid] & 1 != 0 && var140.collisions[var103 + var117 * var140.wid] & 4 == 0) {
                        if (false) {
                            if (var6._level == null) {
                                var17 = null;
                            } else {
                                var17 = var6._level.map;
                            }
                            if (var103 >= 0 && var103 < var17.wid && var117 >= 0 && var117 < var17.hei) {
                                if (var17.collisions[var103 + var117 * var17.wid] & 8 != 0) {
                                    if (var103 < 0 || var103 >= var17.wid || var117 + 1 < 0 || var117 + 1 >= var17.hei || var17.collisions[var103 + (var117 + 1) * var17.wid] & 1 != 0) {
                                        var38 = var103 >= 0 && var103 < var17.wid && var117 - 1 >= 0 && var117 - 1 < var17.hei && var17.collisions[var103 + (var117 - 1) * var17.wid] & 512 != 0;
                                    } else {
                                        var38 = true;
                                    }
                                } else {
                                    var38 = false;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = false;
                        }
                    } else {
                        var38 = true;
                    }
                } else {
                    if (false) {
                        if (var6._level == null) {
                            var17 = null;
                        } else {
                            var17 = var6._level.map;
                        }
                        if (var103 >= 0 && var103 < var17.wid && var117 >= 0 && var117 < var17.hei) {
                            if (var17.collisions[var103 + var117 * var17.wid] & 8 != 0) {
                                if (var103 < 0 || var103 >= var17.wid || var117 + 1 < 0 || var117 + 1 >= var17.hei || var17.collisions[var103 + (var117 + 1) * var17.wid] & 1 != 0) {
                                    var38 = var103 >= 0 && var103 < var17.wid && var117 - 1 >= 0 && var117 - 1 < var17.hei && var17.collisions[var103 + (var117 - 1) * var17.wid] & 512 != 0;
                                } else {
                                    var38 = true;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = false;
                        }
                    } else {
                        var38 = false;
                    }
                }
                if (!var38) {
                    if (var6._level == null) {
                        var226 = null;
                    } else {
                        var226 = var6._level.map;
                    }
                    var228 = cast(null, Int);
                    var231 = var103 + var117 * var226.wid;
                    if (var231 >= var226.fastSpots.length) {
                        var41 = false;
                    } else {
                        var42 = var226.fastSpots[var231];
                        if (var42 != null) {
                            if (var228 > 31) {
                                var236 = var42.high;
                            } else {
                                var236 = var42.low;
                            }
                            var41 = var236 & 1 << var228 != 0;
                        } else {
                            var41 = false;
                        }
                    }
                } else {
                    var41 = true;
                }
                if (var41) {
                    if (var6._level == null) {
                        var242 = null;
                    } else {
                        var242 = var6._level.map;
                    }
                    if (var126 >= 0 && var126 < var242.wid && var137 >= 0 && var137 < var242.hei) {
                        if (var126 < 0 || var126 >= var242.wid || var137 < 0 || var137 >= var242.hei || var242.collisions[var126 + var137 * var242.wid] & 1 != 0 && var242.collisions[var126 + var137 * var242.wid] & 4 == 0) {
                            if (false) {
                                if (var6._level == null) {
                                    var36 = null;
                                } else {
                                    var36 = var6._level.map;
                                }
                                if (var126 >= 0 && var126 < var36.wid && var137 >= 0 && var137 < var36.hei) {
                                    if (var36.collisions[var126 + var137 * var36.wid] & 8 != 0) {
                                        if (var126 < 0 || var126 >= var36.wid || var137 + 1 < 0 || var137 + 1 >= var36.hei || var36.collisions[var126 + (var137 + 1) * var36.wid] & 1 != 0) {
                                            var45 = var126 >= 0 && var126 < var36.wid && var137 - 1 >= 0 && var137 - 1 < var36.hei && var36.collisions[var126 + (var137 - 1) * var36.wid] & 512 != 0;
                                        } else {
                                            var45 = true;
                                        }
                                    } else {
                                        var45 = false;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        } else {
                            var45 = true;
                        }
                    } else {
                        if (false) {
                            if (var6._level == null) {
                                var36 = null;
                            } else {
                                var36 = var6._level.map;
                            }
                            if (var126 >= 0 && var126 < var36.wid && var137 >= 0 && var137 < var36.hei) {
                                if (var36.collisions[var126 + var137 * var36.wid] & 8 != 0) {
                                    if (var126 < 0 || var126 >= var36.wid || var137 + 1 < 0 || var137 + 1 >= var36.hei || var36.collisions[var126 + (var137 + 1) * var36.wid] & 1 != 0) {
                                        var45 = var126 >= 0 && var126 < var36.wid && var137 - 1 >= 0 && var137 - 1 < var36.hei && var36.collisions[var126 + (var137 - 1) * var36.wid] & 512 != 0;
                                    } else {
                                        var45 = true;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        } else {
                            var45 = false;
                        }
                    }
                    if (!var45) {
                        if (var6._level == null) {
                            var333 = null;
                        } else {
                            var333 = var6._level.map;
                        }
                        var335 = cast(null, Int);
                        var338 = var126 + var137 * var333.wid;
                        if (var338 >= var333.fastSpots.length) {
                            var46 = false;
                        } else {
                            var343 = var333.fastSpots[var338];
                            if (var343 != null) {
                                if (var335 > 31) {
                                    var347 = var343.high;
                                } else {
                                    var347 = var343.low;
                                }
                                var46 = var347 & 1 << var335 != 0;
                            } else {
                                var46 = false;
                            }
                        }
                    } else {
                        var46 = true;
                    }
                    var352 = !var46;
                } else {
                    var352 = true;
                }
                if (var352) {
                    var94 = false;
                } else {
                    var355 = var137 - var117;
                    var356 = var126 - var103;
                    var358 = (var355 < 0 ? -var355 : var355);
                    var360 = (var356 < 0 ? -var356 : var356);
                    var361 = var358 > var360;
                    if (var358 > var360) {
                        var138 = var117;
                        var30 = var103;
                        var31 = var137;
                        var32 = var126;
                    }
                    if (var31 < var138) {
                        var362 = var138;
                        var138 = var31;
                        var31 = var362;
                        var363 = var30;
                        var30 = var32;
                        var32 = var363;
                    }
                    var364 = var31 - var138;
                    var365 = var32 - var30;
                    var367 = Math.floor((var32 - var30 < 0 ? -var365 : var365));
                    var371 = Math.floor(var364 / 2.0);
                    var50 = var30;
                    var51 = (var30 < var32 ? 1 : -1);
                    var372 = true;
                    if (var361) {
                        var53 = var31 + 1;
                        for (var373 in var138...var53) {
                            if (var6._level == null) {
                                var375 = null;
                            } else {
                                var375 = var6._level.map;
                            }
                            if (var50 >= 0 && var50 < var375.wid && var373 >= 0 && var373 < var375.hei) {
                                if (var50 >= 0 && var50 < var375.wid && var373 >= 0 && var373 < var375.hei) {
                                    wid2 = var375.wid;
                                    var394 = var375.collisions[var50 + var373 * var375.wid] & 1 != 0;
                                } else {
                                    var394 = true;
                                }
                                if (var394) {
                                    wid3 = var375.wid;
                                    if (var375.collisions[var50 + var373 * var375.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var408 = null;
                                            } else {
                                                var408 = var6._level.map;
                                            }
                                            if (var50 >= 0 && var50 < var408.wid && var373 >= 0 && var373 < var408.hei) {
                                                if (var408.collisions[var50 + var373 * var408.wid] & 8 != 0) {
                                                    if (var50 < 0 || var50 >= var408.wid || var373 + 1 < 0 || var373 + 1 >= var408.hei || var408.collisions[var50 + (var373 + 1) * var408.wid] & 1 != 0) {
                                                        var59 = var50 >= 0 && var50 < var408.wid && var373 - 1 >= 0 && var373 - 1 < var408.hei && var408.collisions[var50 + (var373 - 1) * var408.wid] & 512 != 0;
                                                    } else {
                                                        var59 = true;
                                                    }
                                                } else {
                                                    var59 = false;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = true;
                                    }
                                } else {
                                    var59 = true;
                                }
                            } else {
                                if (false) {
                                    if (var6._level == null) {
                                        var408 = null;
                                    } else {
                                        var408 = var6._level.map;
                                    }
                                    if (var50 >= 0 && var50 < var408.wid && var373 >= 0 && var373 < var408.hei) {
                                        if (var408.collisions[var50 + var373 * var408.wid] & 8 != 0) {
                                            if (var50 < 0 || var50 >= var408.wid || var373 + 1 < 0 || var373 + 1 >= var408.hei || var408.collisions[var50 + (var373 + 1) * var408.wid] & 1 != 0) {
                                                var59 = var50 >= 0 && var50 < var408.wid && var373 - 1 >= 0 && var373 - 1 < var408.hei && var408.collisions[var50 + (var373 - 1) * var408.wid] & 512 != 0;
                                            } else {
                                                var59 = true;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = false;
                                    }
                                } else {
                                    var59 = false;
                                }
                            }
                            if (!var59) {
                                if (var6._level == null) {
                                    var462 = null;
                                } else {
                                    var462 = var6._level.map;
                                }
                                var464 = cast(null, Int);
                                wid4 = var462.wid;
                                var467 = var50 + var373 * var462.wid;
                                if (var467 >= var462.fastSpots.length) {
                                    var61 = false;
                                } else {
                                    var472 = var462.fastSpots[var467];
                                    if (var472 != null) {
                                        if (var464 > 31) {
                                            var476 = var472.high;
                                        } else {
                                            var476 = var472.low;
                                        }
                                        var61 = var476 & 1 << var464 != 0;
                                    } else {
                                        var61 = false;
                                    }
                                }
                            } else {
                                var61 = true;
                            }
                            if (!var61) {
                                var372 = false;
                                break;
                            }
                            var482 = var371 - var367;
                            var371 = var482;
                            if (var482 < 0) {
                                var50 += var51;
                                var371 += var364;
                            }
                        }
                    } else {
                        var488 = var31 + 1;
                        for (var489 in var138...var488) {
                            if (var6._level == null) {
                                var491 = null;
                            } else {
                                var491 = var6._level.map;
                            }
                            if (var489 >= 0 && var489 < var491.wid && var50 >= 0 && var50 < var491.hei) {
                                if (var489 >= 0 && var489 < var491.wid && var50 >= 0 && var50 < var491.hei) {
                                    wid5 = var491.wid;
                                    var513 = var491.collisions[var489 + var50 * var491.wid] & 1 != 0;
                                } else {
                                    var513 = true;
                                }
                                if (var513) {
                                    wid6 = var491.wid;
                                    if (var491.collisions[var489 + var50 * var491.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var527 = null;
                                            } else {
                                                var527 = var6._level.map;
                                            }
                                            if (var489 >= 0 && var489 < var527.wid && var50 >= 0 && var50 < var527.hei) {
                                                if (var527.collisions[var489 + var50 * var527.wid] & 8 != 0) {
                                                    if (var489 < 0 || var489 >= var527.wid || var50 + 1 < 0 || var50 + 1 >= var527.hei || var527.collisions[var489 + (var50 + 1) * var527.wid] & 1 != 0) {
                                                        var582 = var489 >= 0 && var489 < var527.wid && var50 - 1 >= 0 && var50 - 1 < var527.hei && var527.collisions[var489 + (var50 - 1) * var527.wid] & 512 != 0;
                                                    } else {
                                                        var582 = true;
                                                    }
                                                } else {
                                                    var582 = false;
                                                }
                                            } else {
                                                var582 = false;
                                            }
                                        } else {
                                            var582 = false;
                                        }
                                    } else {
                                        var582 = true;
                                    }
                                } else {
                                    var582 = true;
                                }
                            } else {
                                if (false) {
                                    if (var6._level == null) {
                                        var527 = null;
                                    } else {
                                        var527 = var6._level.map;
                                    }
                                    if (var489 >= 0 && var489 < var527.wid && var50 >= 0 && var50 < var527.hei) {
                                        if (var527.collisions[var489 + var50 * var527.wid] & 8 != 0) {
                                            if (var489 < 0 || var489 >= var527.wid || var50 + 1 < 0 || var50 + 1 >= var527.hei || var527.collisions[var489 + (var50 + 1) * var527.wid] & 1 != 0) {
                                                var582 = var489 >= 0 && var489 < var527.wid && var50 - 1 >= 0 && var50 - 1 < var527.hei && var527.collisions[var489 + (var50 - 1) * var527.wid] & 512 != 0;
                                            } else {
                                                var582 = true;
                                            }
                                        } else {
                                            var582 = false;
                                        }
                                    } else {
                                        var582 = false;
                                    }
                                } else {
                                    var582 = false;
                                }
                            }
                            if (!var582) {
                                if (var6._level == null) {
                                    var584 = null;
                                } else {
                                    var584 = var6._level.map;
                                }
                                var586 = cast(null, Int);
                                wid7 = var584.wid;
                                var589 = var489 + var50 * var584.wid;
                                if (var589 >= var584.fastSpots.length) {
                                    var592 = false;
                                } else {
                                    var595 = var584.fastSpots[var589];
                                    if (var595 != null) {
                                        if (var586 > 31) {
                                            var599 = var595.high;
                                        } else {
                                            var599 = var595.low;
                                        }
                                        var592 = var599 & 1 << var586 != 0;
                                    } else {
                                        var592 = false;
                                    }
                                }
                            } else {
                                var592 = true;
                            }
                            if (!var592) {
                                var372 = false;
                                break;
                            }
                            var605 = var371 - var367;
                            var371 = var605;
                            if (var605 < 0) {
                                var50 += var51;
                                var371 += var364;
                            }
                        }
                    }
                    var94 = var372;
                }
            } else {
                var609 = var103;
                var610 = var117;
                var611 = var126;
                var612 = var137;
                if (false) {
                    var62 = this.isPositionEmptyWithoutOneWay;
                } else {
                    var62 = this.isPositionEmpty;
                }
                if (var62(var103, var117) && var62(var126, var137)) {
                    var618 = var137 - var117;
                    var619 = var126 - var103;
                    var621 = (var618 < 0 ? -var618 : var618);
                    var623 = (var619 < 0 ? -var619 : var619);
                    var624 = var621 > var623;
                    if (var621 > var623) {
                        var609 = var117;
                        var610 = var103;
                        var611 = var137;
                        var612 = var126;
                    }
                    if (var611 < var609) {
                        var625 = var609;
                        var609 = var611;
                        var611 = var625;
                        var626 = var610;
                        var610 = var612;
                        var612 = var626;
                    }
                    var627 = var611 - var609;
                    var628 = var612 - var610;
                    var632 = Math.floor((var612 - var610 < 0 ? -var628 : var628));
                    var636 = Math.floor(var627 / 2.0);
                    var637 = var610;
                    var638 = (var610 < var612 ? 1 : -1);
                    var639 = true;
                    if (var624) {
                        var642 = var611 + 1;
                        for (var643 in var609...var642) {
                            if (!var62(var637, var643)) {
                                var639 = false;
                                break;
                            }
                            var646 = var636 - var632;
                            var636 = var646;
                            if (var646 < 0) {
                                var637 += var638;
                                var636 += var627;
                            }
                        }
                    } else {
                        var652 = var611 + 1;
                        for (var653 in var609...var652) {
                            if (!var62(var653, var637)) {
                                var639 = false;
                                break;
                            }
                            var656 = var636 - var632;
                            var636 = var656;
                            if (var656 < 0) {
                                var637 += var638;
                                var636 += var627;
                            }
                        }
                    }
                    var94 = var639;
                } else {
                    var94 = false;
                }
            }
        }
        if (var94) {
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf3.power, null);
            a.addTag(7);
            a.addTag(9);
            tool.atk.AttackUtils.hit(a, inf);
        }
        return;
    };
        var inf4: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("earthquake");
        var atk4: tool.skill.OldMobSkill = super.createOldMobSkill(inf4);
        a = new tool.Area(inf4.radius * 2.0 * 24.0, cast 96);
        a.setRelativePos(this, 0.0, 0.0);
        atk4.areas.push(a);
        atk4.dynOnChargeStart = () -> {
        var var31: LevelMap;
        var fallCy2: Int;
        var cy2: Int;
        var var35: LevelMap;
        var var27: Float;
        var var38: Bool;
        var var119: Int;
        var var123: Int;
        var loop2: AnimManager = this.spr.get_anim().play(inf4.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf4.chargeAnimSpd, Float);
        }
        atk4.playChargeSfx(null, null, false, 0.0, null);
        this.fallCxs = cast hl.types.ArrayBase.allocI32(new hl.Bytes(0), 0);
        this.fallCy = this.cy;
        var r: Int = Std.int(inf4.radius);
        var var68: Int = this.cx + r;
        for (x in this.cx - r...var68) {
            if (this._level == null) {
                var31 = null;
            } else {
                var31 = this._level.map;
            }
            fallCy2 = this.fallCy;
            if (!(x < 0 || x >= var31.wid || fallCy2 < 0 || fallCy2 >= var31.hei || var31.collisions[x + fallCy2 * var31.wid] & 1 != 0)) {
                cy2 = this.cy;
                if (this._level == null) {
                    var35 = null;
                } else {
                    var35 = this._level.map;
                }
                var27 = cy2 - var35.getCeilY(x, this.fallCy, null, null);
                var38 = (var27 < 0.0 ? -var27 : var27) <= 7.0;
            } else {
                var38 = false;
            }
            if (var38) {
                this.fallCxs.push(x);
            }
        }
        Lib.shuffleArray((cast this.fallCxs : Array<Dynamic>), Std.random);
        var fallCxs2: Array<Int> = this.fallCxs;
        var fallCxsLength: Int = this.fallCxs.length;
        var propsChance: Float = cast(inf4.props.chance, Float);
        var var112: Float = fallCxsLength * propsChance;
        if (var112 > 0.0) {
            var var116: Int = Std.int(var112 + 0.5);
            var119 = (var116 < var112 ? var116 + 1 : var116);
        } else {
            if (var112 < 0.0) {
                var123 = Std.int(var112 - 0.5);
                var119 = (var123 < var112 ? var123 + 1 : var123);
            } else {
                var119 = 0;
            }
        }
        this.fallCxs = (cast fallCxs2.splice(0, var119) : Array<Int>);
        return;
    };
        atk4.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf4.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf4.execAnimSpd, Float);
        }
        atk4.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk4.dynOnExecute = (inf) -> {
        var var66: en.mob.Earthquaker;
        var var67: pr.Level;
        var fx2: Fx;
        var var72: Float;
        var var23: LevelMap;
        var var77: en.mob.Earthquaker;
        var fallCy2: Int;
        var var81: Float;
        var var28: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        this.legHitAt((this.cx + this.xr) * 24.0 + 60.0 * this.dir, (this.cy + this.yr) * 24.0, true);
        atk4.playHitSfx(null, null, false, 0.0, null);
        this._level.viewport.bumpAng(0.0, cast 3);
        this._level.viewport.shakeS(1.0, 0.2, 1.0);
        for (x in this.fallCxs) {
            var66 = this;
            var67 = var66._level;
            fx2 = var66._level.fx;
            var72 = (x + 0.5) * 24.0;
            if (this._level == null) {
                var23 = null;
            } else {
                var23 = this._level.map;
            }
            var77 = this;
            fallCy2 = var77.fallCy;
            var81 = var23.getCeilY(x, var77.fallCy, null, null) * 24;
            var28 = inf4;
            props2 = var28.props;
            fx2.wallFragmentAnnounce(var72, var81, cast(var28.props.delay, Float), 4146016);
        }
        this._level.game.delayer.addS(null, this.fallRocks, cast(inf4.props.delay, Float));
        return;
    };
    }

    public override function getMoveSpeedMul(): Float {
        var var21: Int;
        var var9: Bool;
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        if (this.spr.groupName == "walk") {
            var var14: Int = this.spr.frame - en.mob.Earthquaker.FOOT_GROUND_F0;
            if ((var14 < 0 ? -var14 : var14) > 1) {
                var21 = this.spr.frame - en.mob.Earthquaker.FOOT_GROUND_F1;
                var9 = (var21 < 0 ? -var21 : var21) <= 1;
            } else {
                var9 = true;
            }
        } else {
            var9 = false;
        }
        return moveSpeedMul * (var9 ? 0.34 : 1.0);
    }

    public override function isMovingAtWalkSpeed(): Bool {
        var dx2: Float = this.dx;
        return (dx2 < 0.0 ? -dx2 : dx2) >= 0.03;
    }

    public function legHitAt(x: Float, y: Float, isHeavy: Bool): Void {
        var var9: LevelMap;
        var var15: LevelMap;
        var var58: Bool;
        var hcx: Int = Std.int(x / 24.0);
        var hcy: Int = Std.int((y - 5.0) / 24.0);
        if (this._level == null) {
            var9 = null;
        } else {
            var9 = this._level.map;
        }
        if (hcx < 0 || hcx >= var9.wid || hcy + 1 < 0 || hcy + 1 >= var9.hei || var9.collisions[hcx + (hcy + 1) * var9.wid] & 1 != 0) {
            if (this._level == null) {
                var15 = null;
            } else {
                var15 = this._level.map;
            }
            var58 = !(hcx < 0 || hcx >= var15.wid || hcy < 0 || hcy >= var15.hei || var15.collisions[hcx + hcy * var15.wid] & 1 != 0);
        } else {
            var58 = false;
        }
        if (var58) {
            this._level.fx.earthquakerLeg(x, y, isHeavy, 1711940, 11376235);
        }
    }

    public function fallRocks(): Void {
        var atk: tool.atk.AttackData;
        var b: en.bu.WallFragment;
        var var41: Float;
        var var20: LevelMap;
        var fx2: Fx;
        var bCx: Int;
        var bCx2: Float;
        var bXr: Float;
        var var51: Float;
        var bCy: Int;
        var bCy2: Float;
        var bYr: Float;
        var var59: Float;
        var bHei: Float;
        var var63: Float;
        var bCy3: Int;
        var bCy4: Float;
        var bYr2: Float;
        var var67: Float;
        var bHei2: Float;
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("earthquake");
        for (x in this.fallCxs) {
            atk = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
            b = new en.bu.WallFragment(this, atk, 1.57, cast(inf.props.speed, Float) * (0.8 + Math.random() * 0.3999999999999999), 4146016);
            b.init();
            var41 = (x + (0.3 + Math.random() * 0.5)) * 24.0;
            if (this._level == null) {
                var20 = null;
            } else {
                var20 = this._level.map;
            }
            b.initOrigin(var41, var20.getCeilY(x, this.fallCy, null, null) * 24);
            fx2 = this._level.fx;
            bCx = b.cx;
            bCx2 = b.cx;
            bXr = b.xr;
            var51 = bCx2 + b.xr;
            bCy = b.cy;
            bCy2 = b.cy;
            bYr = b.yr;
            var59 = (bCy2 + b.yr) * 24.0;
            bHei = b.hei;
            var63 = var59 - b.hei * 0.5;
            bCy3 = b.cy;
            bCy4 = b.cy;
            bYr2 = b.yr;
            var67 = bCy4 + b.yr;
            bHei2 = b.hei;
            fx2.wallFragmentExplosion(var51 * 24.0, var63, var67 * 24.0 - b.hei * 0.5 - 15.0, b.color);
        }
    }

    public override function postUpdate(): Void {
        var var11: Float;
        var var37: Float;
        var var44: Float;
        var var57: Float;
        super.postUpdate();
        if (this.spr.groupName == "walk" && this.spr.frame != this.lastFrame && (this.spr.frame == en.mob.Earthquaker.FOOT_GROUND_F0 || this.spr.frame == en.mob.Earthquaker.FOOT_GROUND_F1)) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                var11 = 99999.0;
            } else {
                if (gameHero == null) {
                    var37 = 99999.0;
                } else {
                    var44 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var57 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                    var37 = var44 * var44 + var57 * var57;
                }
                var11 = Math.sqrt(var37);
            }
            var var65: Float = 1.0 - var11 / 20.0;
            var int: Float = (var65 < 0.0 ? 0.0 : (var65 > 1.0 ? 1.0 : var65));
            this.legHitAt((this.cx + this.xr) * 24.0 + this.dir * 24 * (this.spr.frame == en.mob.Earthquaker.FOOT_GROUND_F0 ? 2.1 : 1.1), (this.cy + this.yr) * 24.0, false);
            this._level.viewport.bumpAng(-1.57, int);
            this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/active/active_turret_heavy.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 0.6, null, null);
        }
        this.lastFrame = this.spr.frame;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        super.setAffectS(97, 3.0, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Earthquaker.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Earthquaker.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var out6: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var out7: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out8: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var fallCxs2: Array<Int> = this.fallCxs;
        if (fallCxs2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var17: Int = fallCxs2.length + 1;
            if (var17 >= 0 && var17 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var17;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var17);
                @:privateAccess out5.pos += 4;
            }
            for (var50 in fallCxs2) {
                if (var50 >= 0 && var50 < 128) {
                    out6 = __ctx.out;
                    if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                        (@:privateAccess out6.__expand(0));
                    }
                    b5 = (@:privateAccess out6.b);
                    pos5 = (@:privateAccess out6.pos);
                    @:privateAccess out6.pos = pos5 + 1;
                    b5[pos5] = var50;
                } else {
                    out7 = __ctx.out;
                    if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                        (@:privateAccess out7.__expand(0));
                    }
                    b6 = (@:privateAccess out7.b);
                    pos6 = (@:privateAccess out7.pos);
                    @:privateAccess out7.pos = pos6 + 1;
                    b6[pos6] = 128;
                    out8 = __ctx.out;
                    if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                        (@:privateAccess out8.__expand(0));
                    }
                    (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), var50);
                    @:privateAccess out8.pos += 4;
                }
            }
        }
        var fallCy2: Int = this.fallCy;
        if (fallCy2 >= 0 && fallCy2 < 128) {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out9.b);
            var pos7: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos7 + 1;
            b7[pos7] = fallCy2;
        } else {
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out10.b);
            var pos8: Int = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos8 + 1;
            b8[pos8] = 128;
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.size) < (@:privateAccess out11.pos) + 4) {
                (@:privateAccess out11.__expand(0));
            }
            (@:privateAccess out11.b).setI32((@:privateAccess out11.pos), fallCy2);
            @:privateAccess out11.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("fallCxs");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.fieldsNames.push("fallCy");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Earthquaker.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.lastFrame = -1;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var8: Array<Int>;
        var input3: haxe.io.Bytes;
        var inPos3: Int;
        var var12: Int;
        var e0: Int;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var16: Int = input2.get(inPos2);
        if (var16 == 128) {
            var16 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var16 == 0) {
            var8 = null;
        } else {
            var8 = ([] : Array<Int>);
            var var29: Int = var16 - 1;
            for (var10 in 0...var29) {
                input3 = __ctx.input;
                inPos3 = __ctx.inPos;
                var12 = inPos3;
                __ctx.inPos = inPos3 + 1;
                e0 = input3.get(inPos3);
                if (e0 == 128) {
                    e0 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var8[var10] = e0;
            }
        }
        this.fallCxs = var8;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var43: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var45: Int = input4.get(inPos4);
        if (var45 == 128) {
            var45 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.fallCy = var45;
    }

    public static function __anon_27856(inf: __ClosureCtx_12902, atk: Float): Void {
        (switch (inf) { case __ClosureCtx_12902.Ctx(_, __param, _): __param; }).playHitSfx(null, null, false, 0.0, null);
        var var9: en.mob.Earthquaker = (switch (inf) { case __ClosureCtx_12902.Ctx(_, _, __param): __param; });
        var var26: Float = (switch (inf) { case __ClosureCtx_12902.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_12902.Ctx(_, _, __param): __param; }).xr;
        var var31: Int = (switch (inf) { case __ClosureCtx_12902.Ctx(_, _, __param): __param; }).dir * 24;
        var var16: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = (switch (inf) { case __ClosureCtx_12902.Ctx(__param, _, _): __param; });
        var9.legHitAt(var26 * 24.0 + var31 * var16.radius * 0.5, ((switch (inf) { case __ClosureCtx_12902.Ctx(_, _, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_12902.Ctx(_, _, __param): __param; }).yr) * 24.0, true);
        var oldSkill: OldSkill = (switch (inf) { case __ClosureCtx_12902.Ctx(_, _, __param): __param; }).getOldSkill("cc2");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "cc2";
        }
        var var51: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        (switch (inf) { case __ClosureCtx_12902.Ctx(_, _, __param): __param; }).queueAttack(var51, false, null);
        (switch (inf) { case __ClosureCtx_12902.Ctx(_, _, __param): __param; })._level.viewport.shakeS(0.2, 0.5, 1.0);
    }
}
