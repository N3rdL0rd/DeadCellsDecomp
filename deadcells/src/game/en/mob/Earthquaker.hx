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
        var var18: Bool;
        var var51: LevelMap;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        var18 = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var51 = (this._level == null ? null : this._level.map);
                        var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var51 = (this._level == null ? null : this._level.map);
                    var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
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
            return this.cd.fastCheck.exists(2086666240);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var var18: Bool;
        var var51: LevelMap;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        var18 = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var51 = (this._level == null ? null : this._level.map);
                        var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var51 = (this._level == null ? null : this._level.map);
                    var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
                } else {
                    var18 = false;
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (!var18) {
            return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var var18: Bool;
        var var51: LevelMap;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        var18 = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var51 = (this._level == null ? null : this._level.map);
                        var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var51 = (this._level == null ? null : this._level.map);
                    var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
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
        var anim: AnimManager = this.spr.get_anim();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        anim.registerStateAnim("walk", 1, this._infos.props.walkAnimSpeed, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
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
        super.applyAttackResult(a);
        if (a.hitResult == HitResult.Block) {
            if (!this.cd.fastCheck.exists(2088763392)) {
                var var10: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
                var10 = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
                var10[0] = cast { inner: 16777215, outer: (5359871 : Null<Int>) };
                var glowDatas = hl.types.ArrayObj.alloc(var10);
                ((cast this.spr.getShader(GlowKey) : GlowKey)).setGlowDatas((cast glowDatas));
                this.cd._setF(2088763392, 0.06 * this.cd.baseFps, false);
            }
            if (!this.cd._hasSetF(2090860544, 0.1 * this.cd.baseFps, false)) {
                super.colorBlink(16777215, 0.45, 0.1);
            }
            if (a.source != null && Std.is(a.source, en.Hero)) {
                var rtMotion1412Target = this._level.lAudio;
                var rtMotion1412Loader = hxd.Res.get_loader();
                rtMotion1412Target.playEventAt(rtMotion1412Loader.loadCache("sfx/weapon/weapon_shield_block.wav", hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            }
            if (a.hasTag(18) || a.source != null && Std.is(a.source, en.Hero) && a.carrier == null && !a.hasTag(14) && !a.hasTag(29)) {
                var aSource2: Entity;
                aSource2 = a.source;
                a.source.bump(((aSource2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aSource2.cx + aSource2.xr) * 24.0 ? -1 : 1))) * 0.09, 0.0, null);
                a.source.setAffectS(8, 0.15);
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
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("fxEarthQuakerAtkA/FxEarthQuakerAtkA", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk.getCastSpeed(), null);
        };
        atk.dynOnAttackAnim = () -> {
        var var66: Float;
        var var75: Int;
        var pf: Platform;
        var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        atk.playReleaseSfx(null, null);
        var var47: Float = cast(inf.props.bump, Float) * this.dir;
        if (this.life > 0 && !this.destroyed) {
            var var53: Int = (var47 > 0.0 ? 1 : -1);
            var var63: Float = 0.5 + (this.dx + this.bdx + (var47 < 0.0 ? -var47 : var47)) * 5.0;
            if (this.get_pf() == null) {
                var66 = 0.0;
            } else {
                var var72: Float = this.cx + this.xr;
                if (var53 == -1) {
                    var75 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var75 = pf.left + pf.wid - 1 + 1;
                }
                var66 = hxd.Math.abs((var72 - var75 : Float));
            }
            if (var63 < var66) {
                this.bump(var47, 0.0, true);
            }
        }
        return;
    };
        atk.dynOnExecute = function(__lam0: Float): Void {
            atk.playHitSfx(null, null);
            this.legHitAt((this.cx + this.xr) * 24.0 + (this.dir * 24) * inf.radius * 0.5, (this.cy + this.yr) * 24.0, true);
            var oldSkill: OldSkill = this.getOldSkill("cc2");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "cc2";
            }
            this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
            this._level.viewport.shakeS(0.2, 0.5, 1.0);
        };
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
        var tr0_rtFlag0:Bool = false;
        var tr0_rtLimit0:Null<Int> = null;
        var tr0_rtOwner0:Entity = this;
        var tr0_var13: Bool;
        if (Std.is(this_, en.inter.Door) || Std.is(this_, en.active.EtheralDoorSocle)) {
            if (this._level == null) {
                tr0_var9 = null;
            } else {
                tr0_var9 = this._level.map;
            }
            var tr0_eCx: Int = this_.cx;
            var tr0_eCy: Int = this_.cy;
            tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
        } else {
            tr0_var13 = false;
        }
        if (tr0_var13) {
            var94 = this.sightCheckCase(this_.cx - 1, this_.cy, (null : Null<Int>)) || this.sightCheckCase(this_.cx + 1, this_.cy, (null : Null<Int>));
        } else {
            var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var tr0_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var tr0_var115: Int = Std.int((this_.cx + this_.xr) * 24.0 / 24.0);
            var tr0_var126: Int = Std.int(((this_.cy + this_.yr) * 24.0 - this_.hei * 0.5) / 24.0);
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
                    if (tr0_rtFlag0) {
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
                        if (tr0_rtFlag0) {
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
                    var94 = false;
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
                                if (tr0_rtFlag0) {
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
                                if (tr0_rtFlag0) {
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
                    var94 = tr0_var361;
                }
            } else {
                var tr0_var598: Int = tr0_var95;
                var tr0_var599: Int = tr0_var106;
                var tr0_var600: Int = tr0_var115;
                var tr0_var601: Int = tr0_var126;
                var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                    var94 = false;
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
                    var94 = tr0_var626;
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
        atk1.playChargeSfx(null, null);
        return;
    };
        atk1.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("fxEarthQuakerAtkB/fxEarthQuakerAtkB", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk1.getCastSpeed(), null);
        };
        atk1.dynOnAttackAnim = () -> {
        var var66: Float;
        var var75: Int;
        var pf: Platform;
        var play2: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        atk1.playReleaseSfx(null, null);
        var var47: Float = cast(inf1.props.bump, Float) * this.dir;
        if (this.life > 0 && !this.destroyed) {
            var var53: Int = (var47 > 0.0 ? 1 : -1);
            var var63: Float = 0.5 + (this.dx + this.bdx + (var47 < 0.0 ? -var47 : var47)) * 5.0;
            if (this.get_pf() == null) {
                var66 = 0.0;
            } else {
                var var72: Float = this.cx + this.xr;
                if (var53 == -1) {
                    var75 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var75 = pf.left + pf.wid - 1 + 1;
                }
                var66 = hxd.Math.abs((var72 - var75 : Float));
            }
            if (var63 < var66) {
                this.bump(var47, 0.0, true);
            }
        }
        return;
    };
        atk1.dynOnExecute = (inf) -> {
        atk1.playHitSfx(null, null);
        this.legHitAt((this.cx + this.xr) * 24.0 + (this.dir * 24) * inf1.radius * 0.5, (this.cy + this.yr) * 24.0, true);
        var oldSkill: OldSkill = this.getOldSkill("cc3");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "cc3";
        }
        this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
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
        var tr1_var9: level.LevelMap;
        var tr1_var129: level.LevelMap;
        var tr1_var16: level.LevelMap;
        var tr1_var215: level.LevelMap;
        var tr1_var41: level.LevelTypes.SpotFlags;
        var tr1_var231: level.LevelMap;
        var tr1_var35: level.LevelMap;
        var tr1_var322: level.LevelMap;
        var tr1_var332: level.LevelTypes.SpotFlags;
        var tr1_var354: Int;
        var tr1_var364: level.LevelMap;
        var tr1_var397: level.LevelMap;
        var tr1_var451: level.LevelMap;
        var tr1_var461: level.LevelTypes.SpotFlags;
        var tr1_var480: level.LevelMap;
        var tr1_var516: level.LevelMap;
        var tr1_var573: level.LevelMap;
        var tr1_var584: level.LevelTypes.SpotFlags;
        var tr1_var615: Int;
        var tr1_rtFlag0:Bool = false;
        var tr1_rtLimit0:Null<Int> = null;
        var tr1_rtOwner0:Entity = this;
        var tr1_var13: Bool;
        if (Std.is(inf, en.inter.Door) || Std.is(inf, en.active.EtheralDoorSocle)) {
            if (this._level == null) {
                tr1_var9 = null;
            } else {
                tr1_var9 = this._level.map;
            }
            var tr1_eCx: Int = inf.cx;
            var tr1_eCy: Int = inf.cy;
            tr1_var13 = tr1_var9.hasColl(tr1_eCx, tr1_eCy);
        } else {
            tr1_var13 = false;
        }
        if (tr1_var13) {
            var94 = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
        } else {
            var tr1_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var tr1_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var tr1_var115: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
            var tr1_var126: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
            if (tr1_rtLimit0 != null) {
                var tr1_var127: Int = tr1_var95;
                var tr1_var29: Int = tr1_var106;
                var tr1_var30: Int = tr1_var115;
                var tr1_var31: Int = tr1_var126;
                if ((this : Entity)._level == null) {
                    tr1_var129 = null;
                } else {
                    tr1_var129 = (this : Entity)._level.map;
                }
                var tr1_var37: Bool;
                if (!(tr1_var95 >= 0 && tr1_var95 < tr1_var129.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var129.hei) || tr1_var129.hasColl(tr1_var95, tr1_var106) && tr1_var129.collisions[tr1_var95 + tr1_var106 * tr1_var129.wid] & 4 == 0) {
                    if (tr1_rtFlag0) {
                        if ((this : Entity)._level == null) {
                            tr1_var16 = null;
                        } else {
                            tr1_var16 = (this : Entity)._level.map;
                        }
                        if (tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var16.hei) {
                            if (tr1_var16.collisions[tr1_var95 + tr1_var106 * tr1_var16.wid] & 8 != 0) {
                                if (tr1_var16.hasColl(tr1_var95, tr1_var106 + 1)) {
                                    var tr1_rtIndex = tr1_var106 - 1;
                                    tr1_var37 = tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var16.hei && tr1_var16.collisions[tr1_var95 + (tr1_rtIndex) * tr1_var16.wid] & 512 != 0;
                                } else {
                                    tr1_var37 = true;
                                }
                            } else {
                                tr1_var37 = false;
                            }
                        } else {
                            tr1_var37 = false;
                        }
                    } else {
                        tr1_var37 = false;
                    }
                } else {
                    tr1_var37 = true;
                }
                var tr1_var40: Bool;
                if (!tr1_var37) {
                    if ((this : Entity)._level == null) {
                        tr1_var215 = null;
                    } else {
                        tr1_var215 = (this : Entity)._level.map;
                    }
                    var tr1_var217: Int = cast(tr1_rtLimit0, Int);
                    var tr1_var220: Int = tr1_var95 + tr1_var106 * tr1_var215.wid;
                    if (tr1_var220 >= tr1_var215.fastSpots.length) {
                        tr1_var40 = false;
                    } else {
                        tr1_var41 = tr1_var215.fastSpots[tr1_var220];
                        if (tr1_var41 != null && (tr1_var217 > 31 ? tr1_var41.high : tr1_var41.low) & 1 << tr1_var217 != 0) { tr1_var40 = true; } else { tr1_var40 = false; }
                    }
                } else {
                    tr1_var40 = true;
                }
                var tr1_var341: Bool;
                if (tr1_var40) {
                    if ((this : Entity)._level == null) {
                        tr1_var231 = null;
                    } else {
                        tr1_var231 = (this : Entity)._level.map;
                    }
                    var tr1_var44: Bool;
                    if (!(tr1_var115 >= 0 && tr1_var115 < tr1_var231.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var231.hei) || tr1_var231.hasColl(tr1_var115, tr1_var126) && tr1_var231.collisions[tr1_var115 + tr1_var126 * tr1_var231.wid] & 4 == 0) {
                        if (tr1_rtFlag0) {
                            if ((this : Entity)._level == null) {
                                tr1_var35 = null;
                            } else {
                                tr1_var35 = (this : Entity)._level.map;
                            }
                            if (tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var35.hei) {
                                if (tr1_var35.collisions[tr1_var115 + tr1_var126 * tr1_var35.wid] & 8 != 0) {
                                    if (tr1_var35.hasColl(tr1_var115, tr1_var126 + 1)) {
                                        var tr1_rtIndex = tr1_var126 - 1;
                                        tr1_var44 = tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var35.hei && tr1_var35.collisions[tr1_var115 + (tr1_rtIndex) * tr1_var35.wid] & 512 != 0;
                                    } else {
                                        tr1_var44 = true;
                                    }
                                } else {
                                    tr1_var44 = false;
                                }
                            } else {
                                tr1_var44 = false;
                            }
                        } else {
                            tr1_var44 = false;
                        }
                    } else {
                        tr1_var44 = true;
                    }
                    var tr1_var45: Bool;
                    if (!tr1_var44) {
                        if ((this : Entity)._level == null) {
                            tr1_var322 = null;
                        } else {
                            tr1_var322 = (this : Entity)._level.map;
                        }
                        var tr1_var324: Int = cast(tr1_rtLimit0, Int);
                        var tr1_var327: Int = tr1_var115 + tr1_var126 * tr1_var322.wid;
                        if (tr1_var327 >= tr1_var322.fastSpots.length) {
                            tr1_var45 = false;
                        } else {
                            tr1_var332 = tr1_var322.fastSpots[tr1_var327];
                            if (tr1_var332 != null && (tr1_var324 > 31 ? tr1_var332.high : tr1_var332.low) & 1 << tr1_var324 != 0) { tr1_var45 = true; } else { tr1_var45 = false; }
                        }
                    } else {
                        tr1_var45 = true;
                    }
                    tr1_var341 = !tr1_var45;
                } else {
                    tr1_var341 = true;
                }
                if (tr1_var341) {
                    var94 = false;
                } else {
                    var tr1_var344: Int = tr1_var126 - tr1_var106;
                    var tr1_var345: Int = tr1_var115 - tr1_var95;
                    var tr1_var347: Int = (tr1_var344 < 0 ? -tr1_var344 : tr1_var344);
                    var tr1_var349: Int = (tr1_var345 < 0 ? -tr1_var345 : tr1_var345);
                    var tr1_var350: Bool = tr1_var347 > tr1_var349;
                    if (tr1_var350) {
                        tr1_var127 = tr1_var106;
                        tr1_var29 = tr1_var95;
                        tr1_var30 = tr1_var126;
                        tr1_var31 = tr1_var115;
                    }
                    if (tr1_var30 < tr1_var127) {
                        var tr1_var351: Int = tr1_var127;
                        tr1_var127 = tr1_var30;
                        tr1_var30 = tr1_var351;
                        var tr1_var352: Int = tr1_var29;
                        tr1_var29 = tr1_var31;
                        tr1_var31 = tr1_var352;
                    }
                    var tr1_var353: Int = tr1_var30 - tr1_var127;
                    var tr1_var354: Int = tr1_var31 - tr1_var29;
                    var tr1_var356T: Int = (tr1_var354 < 0 ? -tr1_var354 : tr1_var354);
                    var tr1_var356: Int = Math.floor(tr1_var356T);
                    var tr1_var360: Int = Math.floor(tr1_var353 / 2.0);
                    var tr1_var49: Int = tr1_var29;
                    var tr1_var50: Int = (tr1_var29 < tr1_var31 ? 1 : -1);
                    var tr1_var361: Bool = true;
                    if (tr1_var350) {
                        for (tr1_var362 in tr1_var127...(tr1_var30 + 1)) {
                            if (tr1_rtOwner0._level == null) {
                                tr1_var364 = null;
                            } else {
                                tr1_var364 = tr1_rtOwner0._level.map;
                            }
                            var tr1_var58: Bool;
                            if (!(tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei) || (tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei ? tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 1 != 0 : true) && tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 4 == 0) {
                                if (tr1_rtFlag0) {
                                    if (tr1_rtOwner0._level == null) {
                                        tr1_var397 = null;
                                    } else {
                                        tr1_var397 = tr1_rtOwner0._level.map;
                                    }
                                    if (tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var397.hei) {
                                        if (tr1_var397.collisions[tr1_var49 + tr1_var362 * tr1_var397.wid] & 8 != 0) {
                                            if (tr1_var397.hasColl(tr1_var49, tr1_var362 + 1)) {
                                                var tr1_rtIndex = tr1_var362 - 1;
                                                tr1_var58 = tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var397.hei && tr1_var397.collisions[tr1_var49 + (tr1_rtIndex) * tr1_var397.wid] & 512 != 0;
                                            } else {
                                                tr1_var58 = true;
                                            }
                                        } else {
                                            tr1_var58 = false;
                                        }
                                    } else {
                                        tr1_var58 = false;
                                    }
                                } else {
                                    tr1_var58 = false;
                                }
                            } else {
                                tr1_var58 = true;
                            }
                            var tr1_var60: Bool;
                            if (!tr1_var58) {
                                if (tr1_rtOwner0._level == null) {
                                    tr1_var451 = null;
                                } else {
                                    tr1_var451 = tr1_rtOwner0._level.map;
                                }
                                var tr1_var453: Int = cast(tr1_rtLimit0, Int);
                                var tr1_var456: Int = tr1_var49 + tr1_var362 * tr1_var451.wid;
                                if (tr1_var456 >= tr1_var451.fastSpots.length) {
                                    tr1_var60 = false;
                                } else {
                                    tr1_var461 = tr1_var451.fastSpots[tr1_var456];
                                    if (tr1_var461 != null && (tr1_var453 > 31 ? tr1_var461.high : tr1_var461.low) & 1 << tr1_var453 != 0) { tr1_var60 = true; } else { tr1_var60 = false; }
                                }
                            } else {
                                tr1_var60 = true;
                            }
                            if (!tr1_var60) {
                                tr1_var361 = false;
                                break;
                            }
                            var tr1_var471: Int = tr1_var360 - tr1_var356;
                            tr1_var360 = tr1_var471;
                            if (tr1_var471 < 0) {
                                tr1_var49 += tr1_var50;
                                tr1_var360 += tr1_var353;
                            }
                        }
                    } else {
                        for (tr1_var478 in tr1_var127...(tr1_var30 + 1)) {
                            if (tr1_rtOwner0._level == null) {
                                tr1_var480 = null;
                            } else {
                                tr1_var480 = tr1_rtOwner0._level.map;
                            }
                            var tr1_var571: Bool;
                            if (!(tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei) || (tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei ? tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 1 != 0 : true) && tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 4 == 0) {
                                if (tr1_rtFlag0) {
                                    if (tr1_rtOwner0._level == null) {
                                        tr1_var516 = null;
                                    } else {
                                        tr1_var516 = tr1_rtOwner0._level.map;
                                    }
                                    if (tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var516.hei) {
                                        if (tr1_var516.collisions[tr1_var478 + tr1_var49 * tr1_var516.wid] & 8 != 0) {
                                            if (tr1_var516.hasColl(tr1_var478, tr1_var49 + 1)) {
                                                var tr1_rtIndex = tr1_var49 - 1;
                                                tr1_var571 = tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var516.hei && tr1_var516.collisions[tr1_var478 + (tr1_rtIndex) * tr1_var516.wid] & 512 != 0;
                                            } else {
                                                tr1_var571 = true;
                                            }
                                        } else {
                                            tr1_var571 = false;
                                        }
                                    } else {
                                        tr1_var571 = false;
                                    }
                                } else {
                                    tr1_var571 = false;
                                }
                            } else {
                                tr1_var571 = true;
                            }
                            var tr1_var581: Bool;
                            if (!tr1_var571) {
                                if (tr1_rtOwner0._level == null) {
                                    tr1_var573 = null;
                                } else {
                                    tr1_var573 = tr1_rtOwner0._level.map;
                                }
                                var tr1_var575: Int = cast(tr1_rtLimit0, Int);
                                var tr1_var578: Int = tr1_var478 + tr1_var49 * tr1_var573.wid;
                                if (tr1_var578 >= tr1_var573.fastSpots.length) {
                                    tr1_var581 = false;
                                } else {
                                    tr1_var584 = tr1_var573.fastSpots[tr1_var578];
                                    if (tr1_var584 != null && (tr1_var575 > 31 ? tr1_var584.high : tr1_var584.low) & 1 << tr1_var575 != 0) { tr1_var581 = true; } else { tr1_var581 = false; }
                                }
                            } else {
                                tr1_var581 = true;
                            }
                            if (!tr1_var581) {
                                tr1_var361 = false;
                                break;
                            }
                            var tr1_var594: Int = tr1_var360 - tr1_var356;
                            tr1_var360 = tr1_var594;
                            if (tr1_var594 < 0) {
                                tr1_var49 += tr1_var50;
                                tr1_var360 += tr1_var353;
                            }
                        }
                    }
                    var94 = tr1_var361;
                }
            } else {
                var tr1_var598: Int = tr1_var95;
                var tr1_var599: Int = tr1_var106;
                var tr1_var600: Int = tr1_var115;
                var tr1_var601: Int = tr1_var126;
                var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                if (!(tr1_var61(tr1_var95, tr1_var106) && tr1_var61(tr1_var115, tr1_var126))) {
                    var94 = false;
                } else {
                    var tr1_var605: Int = tr1_var126 - tr1_var106;
                    var tr1_var606: Int = tr1_var115 - tr1_var95;
                    var tr1_var608: Int = (tr1_var605 < 0 ? -tr1_var605 : tr1_var605);
                    var tr1_var610: Int = (tr1_var606 < 0 ? -tr1_var606 : tr1_var606);
                    var tr1_var611: Bool = tr1_var608 > tr1_var610;
                    if (tr1_var611) {
                        tr1_var598 = tr1_var106;
                        tr1_var599 = tr1_var95;
                        tr1_var600 = tr1_var126;
                        tr1_var601 = tr1_var115;
                    }
                    if (tr1_var600 < tr1_var598) {
                        var tr1_var612: Int = tr1_var598;
                        tr1_var598 = tr1_var600;
                        tr1_var600 = tr1_var612;
                        var tr1_var613: Int = tr1_var599;
                        tr1_var599 = tr1_var601;
                        tr1_var601 = tr1_var613;
                    }
                    var tr1_var614: Int = tr1_var600 - tr1_var598;
                    var tr1_var615: Int = tr1_var601 - tr1_var599;
                    var tr1_var619T: Int = (tr1_var615 < 0 ? -tr1_var615 : tr1_var615);
                    var tr1_var619: Int = Math.floor(tr1_var619T);
                    var tr1_var623: Int = Math.floor(tr1_var614 / 2.0);
                    var tr1_var624: Int = tr1_var599;
                    var tr1_var625: Int = (tr1_var599 < tr1_var601 ? 1 : -1);
                    var tr1_var626: Bool = true;
                    if (tr1_var611) {
                        for (tr1_var630 in tr1_var598...(tr1_var600 + 1)) {
                            if (!tr1_var61(tr1_var624, tr1_var630)) {
                                tr1_var626 = false;
                                break;
                            }
                            var tr1_var633: Int = tr1_var623 - tr1_var619;
                            tr1_var623 = tr1_var633;
                            if (tr1_var633 < 0) {
                                tr1_var624 += tr1_var625;
                                tr1_var623 += tr1_var614;
                            }
                        }
                    } else {
                        for (tr1_var640 in tr1_var598...(tr1_var600 + 1)) {
                            if (!tr1_var61(tr1_var640, tr1_var624)) {
                                tr1_var626 = false;
                                break;
                            }
                            var tr1_var643: Int = tr1_var623 - tr1_var619;
                            tr1_var623 = tr1_var643;
                            if (tr1_var643 < 0) {
                                tr1_var624 += tr1_var625;
                                tr1_var623 += tr1_var614;
                            }
                        }
                    }
                    var94 = tr1_var626;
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
        atk2.playChargeSfx(null, null);
        return;
    };
        atk2.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("fxEarthQuakerAtkA/FxEarthQuakerAtkA", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk2.getCastSpeed(), null);
        };
        atk2.dynOnAttackAnim = () -> {
        var var66: Float;
        var var75: Int;
        var pf: Platform;
        var play2: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        atk2.playReleaseSfx(null, null);
        var var47: Float = cast(inf2.props.bump, Float) * this.dir;
        if (this.life > 0 && !this.destroyed) {
            var var53: Int = (var47 > 0.0 ? 1 : -1);
            var var63: Float = 0.5 + (this.dx + this.bdx + (var47 < 0.0 ? -var47 : var47)) * 5.0;
            if (this.get_pf() == null) {
                var66 = 0.0;
            } else {
                var var72: Float = this.cx + this.xr;
                if (var53 == -1) {
                    var75 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var75 = pf.left + pf.wid - 1 + 1;
                }
                var66 = hxd.Math.abs((var72 - var75 : Float));
            }
            if (var63 < var66) {
                this.bump(var47, 0.0, true);
            }
        }
        return;
    };
        atk2.dynOnExecute = (inf) -> {
        atk2.playHitSfx(null, null);
        this.legHitAt((this.cx + this.xr) * 24.0 + (this.dir * 24) * inf2.radius * 0.5, (this.cy + this.yr) * 24.0, true);
        var oldSkill: OldSkill = this.getOldSkill("cc4");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "cc4";
        }
        this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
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
        var tr2_var9: level.LevelMap;
        var tr2_var129: level.LevelMap;
        var tr2_var16: level.LevelMap;
        var tr2_var215: level.LevelMap;
        var tr2_var41: level.LevelTypes.SpotFlags;
        var tr2_var231: level.LevelMap;
        var tr2_var35: level.LevelMap;
        var tr2_var322: level.LevelMap;
        var tr2_var332: level.LevelTypes.SpotFlags;
        var tr2_var354: Int;
        var tr2_var364: level.LevelMap;
        var tr2_var397: level.LevelMap;
        var tr2_var451: level.LevelMap;
        var tr2_var461: level.LevelTypes.SpotFlags;
        var tr2_var480: level.LevelMap;
        var tr2_var516: level.LevelMap;
        var tr2_var573: level.LevelMap;
        var tr2_var584: level.LevelTypes.SpotFlags;
        var tr2_var615: Int;
        var tr2_rtFlag0:Bool = false;
        var tr2_rtLimit0:Null<Int> = null;
        var tr2_rtOwner0:Entity = this;
        var tr2_var13: Bool;
        if (Std.is(inf, en.inter.Door) || Std.is(inf, en.active.EtheralDoorSocle)) {
            if (this._level == null) {
                tr2_var9 = null;
            } else {
                tr2_var9 = this._level.map;
            }
            var tr2_eCx: Int = inf.cx;
            var tr2_eCy: Int = inf.cy;
            tr2_var13 = tr2_var9.hasColl(tr2_eCx, tr2_eCy);
        } else {
            tr2_var13 = false;
        }
        if (tr2_var13) {
            var94 = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
        } else {
            var tr2_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var tr2_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var tr2_var115: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
            var tr2_var126: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
            if (tr2_rtLimit0 != null) {
                var tr2_var127: Int = tr2_var95;
                var tr2_var29: Int = tr2_var106;
                var tr2_var30: Int = tr2_var115;
                var tr2_var31: Int = tr2_var126;
                if ((this : Entity)._level == null) {
                    tr2_var129 = null;
                } else {
                    tr2_var129 = (this : Entity)._level.map;
                }
                var tr2_var37: Bool;
                if (!(tr2_var95 >= 0 && tr2_var95 < tr2_var129.wid && tr2_var106 >= 0 && tr2_var106 < tr2_var129.hei) || tr2_var129.hasColl(tr2_var95, tr2_var106) && tr2_var129.collisions[tr2_var95 + tr2_var106 * tr2_var129.wid] & 4 == 0) {
                    if (tr2_rtFlag0) {
                        if ((this : Entity)._level == null) {
                            tr2_var16 = null;
                        } else {
                            tr2_var16 = (this : Entity)._level.map;
                        }
                        if (tr2_var95 >= 0 && tr2_var95 < tr2_var16.wid && tr2_var106 >= 0 && tr2_var106 < tr2_var16.hei) {
                            if (tr2_var16.collisions[tr2_var95 + tr2_var106 * tr2_var16.wid] & 8 != 0) {
                                if (tr2_var16.hasColl(tr2_var95, tr2_var106 + 1)) {
                                    var tr2_rtIndex = tr2_var106 - 1;
                                    tr2_var37 = tr2_var95 >= 0 && tr2_var95 < tr2_var16.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var16.hei && tr2_var16.collisions[tr2_var95 + (tr2_rtIndex) * tr2_var16.wid] & 512 != 0;
                                } else {
                                    tr2_var37 = true;
                                }
                            } else {
                                tr2_var37 = false;
                            }
                        } else {
                            tr2_var37 = false;
                        }
                    } else {
                        tr2_var37 = false;
                    }
                } else {
                    tr2_var37 = true;
                }
                var tr2_var40: Bool;
                if (!tr2_var37) {
                    if ((this : Entity)._level == null) {
                        tr2_var215 = null;
                    } else {
                        tr2_var215 = (this : Entity)._level.map;
                    }
                    var tr2_var217: Int = cast(tr2_rtLimit0, Int);
                    var tr2_var220: Int = tr2_var95 + tr2_var106 * tr2_var215.wid;
                    if (tr2_var220 >= tr2_var215.fastSpots.length) {
                        tr2_var40 = false;
                    } else {
                        tr2_var41 = tr2_var215.fastSpots[tr2_var220];
                        if (tr2_var41 != null && (tr2_var217 > 31 ? tr2_var41.high : tr2_var41.low) & 1 << tr2_var217 != 0) { tr2_var40 = true; } else { tr2_var40 = false; }
                    }
                } else {
                    tr2_var40 = true;
                }
                var tr2_var341: Bool;
                if (tr2_var40) {
                    if ((this : Entity)._level == null) {
                        tr2_var231 = null;
                    } else {
                        tr2_var231 = (this : Entity)._level.map;
                    }
                    var tr2_var44: Bool;
                    if (!(tr2_var115 >= 0 && tr2_var115 < tr2_var231.wid && tr2_var126 >= 0 && tr2_var126 < tr2_var231.hei) || tr2_var231.hasColl(tr2_var115, tr2_var126) && tr2_var231.collisions[tr2_var115 + tr2_var126 * tr2_var231.wid] & 4 == 0) {
                        if (tr2_rtFlag0) {
                            if ((this : Entity)._level == null) {
                                tr2_var35 = null;
                            } else {
                                tr2_var35 = (this : Entity)._level.map;
                            }
                            if (tr2_var115 >= 0 && tr2_var115 < tr2_var35.wid && tr2_var126 >= 0 && tr2_var126 < tr2_var35.hei) {
                                if (tr2_var35.collisions[tr2_var115 + tr2_var126 * tr2_var35.wid] & 8 != 0) {
                                    if (tr2_var35.hasColl(tr2_var115, tr2_var126 + 1)) {
                                        var tr2_rtIndex = tr2_var126 - 1;
                                        tr2_var44 = tr2_var115 >= 0 && tr2_var115 < tr2_var35.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var35.hei && tr2_var35.collisions[tr2_var115 + (tr2_rtIndex) * tr2_var35.wid] & 512 != 0;
                                    } else {
                                        tr2_var44 = true;
                                    }
                                } else {
                                    tr2_var44 = false;
                                }
                            } else {
                                tr2_var44 = false;
                            }
                        } else {
                            tr2_var44 = false;
                        }
                    } else {
                        tr2_var44 = true;
                    }
                    var tr2_var45: Bool;
                    if (!tr2_var44) {
                        if ((this : Entity)._level == null) {
                            tr2_var322 = null;
                        } else {
                            tr2_var322 = (this : Entity)._level.map;
                        }
                        var tr2_var324: Int = cast(tr2_rtLimit0, Int);
                        var tr2_var327: Int = tr2_var115 + tr2_var126 * tr2_var322.wid;
                        if (tr2_var327 >= tr2_var322.fastSpots.length) {
                            tr2_var45 = false;
                        } else {
                            tr2_var332 = tr2_var322.fastSpots[tr2_var327];
                            if (tr2_var332 != null && (tr2_var324 > 31 ? tr2_var332.high : tr2_var332.low) & 1 << tr2_var324 != 0) { tr2_var45 = true; } else { tr2_var45 = false; }
                        }
                    } else {
                        tr2_var45 = true;
                    }
                    tr2_var341 = !tr2_var45;
                } else {
                    tr2_var341 = true;
                }
                if (tr2_var341) {
                    var94 = false;
                } else {
                    var tr2_var344: Int = tr2_var126 - tr2_var106;
                    var tr2_var345: Int = tr2_var115 - tr2_var95;
                    var tr2_var347: Int = (tr2_var344 < 0 ? -tr2_var344 : tr2_var344);
                    var tr2_var349: Int = (tr2_var345 < 0 ? -tr2_var345 : tr2_var345);
                    var tr2_var350: Bool = tr2_var347 > tr2_var349;
                    if (tr2_var350) {
                        tr2_var127 = tr2_var106;
                        tr2_var29 = tr2_var95;
                        tr2_var30 = tr2_var126;
                        tr2_var31 = tr2_var115;
                    }
                    if (tr2_var30 < tr2_var127) {
                        var tr2_var351: Int = tr2_var127;
                        tr2_var127 = tr2_var30;
                        tr2_var30 = tr2_var351;
                        var tr2_var352: Int = tr2_var29;
                        tr2_var29 = tr2_var31;
                        tr2_var31 = tr2_var352;
                    }
                    var tr2_var353: Int = tr2_var30 - tr2_var127;
                    var tr2_var354: Int = tr2_var31 - tr2_var29;
                    var tr2_var356T: Int = (tr2_var354 < 0 ? -tr2_var354 : tr2_var354);
                    var tr2_var356: Int = Math.floor(tr2_var356T);
                    var tr2_var360: Int = Math.floor(tr2_var353 / 2.0);
                    var tr2_var49: Int = tr2_var29;
                    var tr2_var50: Int = (tr2_var29 < tr2_var31 ? 1 : -1);
                    var tr2_var361: Bool = true;
                    if (tr2_var350) {
                        for (tr2_var362 in tr2_var127...(tr2_var30 + 1)) {
                            if (tr2_rtOwner0._level == null) {
                                tr2_var364 = null;
                            } else {
                                tr2_var364 = tr2_rtOwner0._level.map;
                            }
                            var tr2_var58: Bool;
                            if (!(tr2_var49 >= 0 && tr2_var49 < tr2_var364.wid && tr2_var362 >= 0 && tr2_var362 < tr2_var364.hei) || (tr2_var49 >= 0 && tr2_var49 < tr2_var364.wid && tr2_var362 >= 0 && tr2_var362 < tr2_var364.hei ? tr2_var364.collisions[tr2_var49 + tr2_var362 * tr2_var364.wid] & 1 != 0 : true) && tr2_var364.collisions[tr2_var49 + tr2_var362 * tr2_var364.wid] & 4 == 0) {
                                if (tr2_rtFlag0) {
                                    if (tr2_rtOwner0._level == null) {
                                        tr2_var397 = null;
                                    } else {
                                        tr2_var397 = tr2_rtOwner0._level.map;
                                    }
                                    if (tr2_var49 >= 0 && tr2_var49 < tr2_var397.wid && tr2_var362 >= 0 && tr2_var362 < tr2_var397.hei) {
                                        if (tr2_var397.collisions[tr2_var49 + tr2_var362 * tr2_var397.wid] & 8 != 0) {
                                            if (tr2_var397.hasColl(tr2_var49, tr2_var362 + 1)) {
                                                var tr2_rtIndex = tr2_var362 - 1;
                                                tr2_var58 = tr2_var49 >= 0 && tr2_var49 < tr2_var397.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var397.hei && tr2_var397.collisions[tr2_var49 + (tr2_rtIndex) * tr2_var397.wid] & 512 != 0;
                                            } else {
                                                tr2_var58 = true;
                                            }
                                        } else {
                                            tr2_var58 = false;
                                        }
                                    } else {
                                        tr2_var58 = false;
                                    }
                                } else {
                                    tr2_var58 = false;
                                }
                            } else {
                                tr2_var58 = true;
                            }
                            var tr2_var60: Bool;
                            if (!tr2_var58) {
                                if (tr2_rtOwner0._level == null) {
                                    tr2_var451 = null;
                                } else {
                                    tr2_var451 = tr2_rtOwner0._level.map;
                                }
                                var tr2_var453: Int = cast(tr2_rtLimit0, Int);
                                var tr2_var456: Int = tr2_var49 + tr2_var362 * tr2_var451.wid;
                                if (tr2_var456 >= tr2_var451.fastSpots.length) {
                                    tr2_var60 = false;
                                } else {
                                    tr2_var461 = tr2_var451.fastSpots[tr2_var456];
                                    if (tr2_var461 != null && (tr2_var453 > 31 ? tr2_var461.high : tr2_var461.low) & 1 << tr2_var453 != 0) { tr2_var60 = true; } else { tr2_var60 = false; }
                                }
                            } else {
                                tr2_var60 = true;
                            }
                            if (!tr2_var60) {
                                tr2_var361 = false;
                                break;
                            }
                            var tr2_var471: Int = tr2_var360 - tr2_var356;
                            tr2_var360 = tr2_var471;
                            if (tr2_var471 < 0) {
                                tr2_var49 += tr2_var50;
                                tr2_var360 += tr2_var353;
                            }
                        }
                    } else {
                        for (tr2_var478 in tr2_var127...(tr2_var30 + 1)) {
                            if (tr2_rtOwner0._level == null) {
                                tr2_var480 = null;
                            } else {
                                tr2_var480 = tr2_rtOwner0._level.map;
                            }
                            var tr2_var571: Bool;
                            if (!(tr2_var478 >= 0 && tr2_var478 < tr2_var480.wid && tr2_var49 >= 0 && tr2_var49 < tr2_var480.hei) || (tr2_var478 >= 0 && tr2_var478 < tr2_var480.wid && tr2_var49 >= 0 && tr2_var49 < tr2_var480.hei ? tr2_var480.collisions[tr2_var478 + tr2_var49 * tr2_var480.wid] & 1 != 0 : true) && tr2_var480.collisions[tr2_var478 + tr2_var49 * tr2_var480.wid] & 4 == 0) {
                                if (tr2_rtFlag0) {
                                    if (tr2_rtOwner0._level == null) {
                                        tr2_var516 = null;
                                    } else {
                                        tr2_var516 = tr2_rtOwner0._level.map;
                                    }
                                    if (tr2_var478 >= 0 && tr2_var478 < tr2_var516.wid && tr2_var49 >= 0 && tr2_var49 < tr2_var516.hei) {
                                        if (tr2_var516.collisions[tr2_var478 + tr2_var49 * tr2_var516.wid] & 8 != 0) {
                                            if (tr2_var516.hasColl(tr2_var478, tr2_var49 + 1)) {
                                                var tr2_rtIndex = tr2_var49 - 1;
                                                tr2_var571 = tr2_var478 >= 0 && tr2_var478 < tr2_var516.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var516.hei && tr2_var516.collisions[tr2_var478 + (tr2_rtIndex) * tr2_var516.wid] & 512 != 0;
                                            } else {
                                                tr2_var571 = true;
                                            }
                                        } else {
                                            tr2_var571 = false;
                                        }
                                    } else {
                                        tr2_var571 = false;
                                    }
                                } else {
                                    tr2_var571 = false;
                                }
                            } else {
                                tr2_var571 = true;
                            }
                            var tr2_var581: Bool;
                            if (!tr2_var571) {
                                if (tr2_rtOwner0._level == null) {
                                    tr2_var573 = null;
                                } else {
                                    tr2_var573 = tr2_rtOwner0._level.map;
                                }
                                var tr2_var575: Int = cast(tr2_rtLimit0, Int);
                                var tr2_var578: Int = tr2_var478 + tr2_var49 * tr2_var573.wid;
                                if (tr2_var578 >= tr2_var573.fastSpots.length) {
                                    tr2_var581 = false;
                                } else {
                                    tr2_var584 = tr2_var573.fastSpots[tr2_var578];
                                    if (tr2_var584 != null && (tr2_var575 > 31 ? tr2_var584.high : tr2_var584.low) & 1 << tr2_var575 != 0) { tr2_var581 = true; } else { tr2_var581 = false; }
                                }
                            } else {
                                tr2_var581 = true;
                            }
                            if (!tr2_var581) {
                                tr2_var361 = false;
                                break;
                            }
                            var tr2_var594: Int = tr2_var360 - tr2_var356;
                            tr2_var360 = tr2_var594;
                            if (tr2_var594 < 0) {
                                tr2_var49 += tr2_var50;
                                tr2_var360 += tr2_var353;
                            }
                        }
                    }
                    var94 = tr2_var361;
                }
            } else {
                var tr2_var598: Int = tr2_var95;
                var tr2_var599: Int = tr2_var106;
                var tr2_var600: Int = tr2_var115;
                var tr2_var601: Int = tr2_var126;
                var tr2_var61: ((Int, Int) -> Bool) = (tr2_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                if (!(tr2_var61(tr2_var95, tr2_var106) && tr2_var61(tr2_var115, tr2_var126))) {
                    var94 = false;
                } else {
                    var tr2_var605: Int = tr2_var126 - tr2_var106;
                    var tr2_var606: Int = tr2_var115 - tr2_var95;
                    var tr2_var608: Int = (tr2_var605 < 0 ? -tr2_var605 : tr2_var605);
                    var tr2_var610: Int = (tr2_var606 < 0 ? -tr2_var606 : tr2_var606);
                    var tr2_var611: Bool = tr2_var608 > tr2_var610;
                    if (tr2_var611) {
                        tr2_var598 = tr2_var106;
                        tr2_var599 = tr2_var95;
                        tr2_var600 = tr2_var126;
                        tr2_var601 = tr2_var115;
                    }
                    if (tr2_var600 < tr2_var598) {
                        var tr2_var612: Int = tr2_var598;
                        tr2_var598 = tr2_var600;
                        tr2_var600 = tr2_var612;
                        var tr2_var613: Int = tr2_var599;
                        tr2_var599 = tr2_var601;
                        tr2_var601 = tr2_var613;
                    }
                    var tr2_var614: Int = tr2_var600 - tr2_var598;
                    var tr2_var615: Int = tr2_var601 - tr2_var599;
                    var tr2_var619T: Int = (tr2_var615 < 0 ? -tr2_var615 : tr2_var615);
                    var tr2_var619: Int = Math.floor(tr2_var619T);
                    var tr2_var623: Int = Math.floor(tr2_var614 / 2.0);
                    var tr2_var624: Int = tr2_var599;
                    var tr2_var625: Int = (tr2_var599 < tr2_var601 ? 1 : -1);
                    var tr2_var626: Bool = true;
                    if (tr2_var611) {
                        for (tr2_var630 in tr2_var598...(tr2_var600 + 1)) {
                            if (!tr2_var61(tr2_var624, tr2_var630)) {
                                tr2_var626 = false;
                                break;
                            }
                            var tr2_var633: Int = tr2_var623 - tr2_var619;
                            tr2_var623 = tr2_var633;
                            if (tr2_var633 < 0) {
                                tr2_var624 += tr2_var625;
                                tr2_var623 += tr2_var614;
                            }
                        }
                    } else {
                        for (tr2_var640 in tr2_var598...(tr2_var600 + 1)) {
                            if (!tr2_var61(tr2_var640, tr2_var624)) {
                                tr2_var626 = false;
                                break;
                            }
                            var tr2_var643: Int = tr2_var623 - tr2_var619;
                            tr2_var623 = tr2_var643;
                            if (tr2_var643 < 0) {
                                tr2_var624 += tr2_var625;
                                tr2_var623 += tr2_var614;
                            }
                        }
                    }
                    var94 = tr2_var626;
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
        if (!this.moveBlocked()) {
            this.lookAt(this.aTarget);
        }
        var loop2: AnimManager = this.spr.get_anim().play(inf3.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf3.chargeAnimSpd, Float);
        }
        atk3.playChargeSfx(null, null);
        var x: Int = this.cx + this.dir * bodyOff;
        if (len > 0.0) {
            var var63: Int = Std.int(len + 0.5);
            d = (var63 < len ? var63 + 1 : var63);
        } else {
            if (len < 0.0) {
                var var71: Int = Std.int(len - 0.5);
                d = (var71 < len ? var71 + 1 : var71);
            } else {
                d = 0;
            }
        }
        while (true) {
            if (!(!((this._level == null ? null : this._level.map).hasColl(x, this.cy)) ? (this._level == null ? null : this._level.map).hasColl(x, this.cy + 1) : false)) {
                break;
            }
            var var120: Int = d;
            d--;
            if (var120 <= 0) {
                break;
            }
            this._level.fx.groundAreaAnnounce((x + 0.5) * 24.0, (this.cy + 1) * 24, 16724787, 0.0, inf3.charge);
            x += this.dir;
        }
        return;
    };
        atk3.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("fxEarthQuakerAtkC/fxEarthQuakerAtkC", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk3.getCastSpeed(), null);
        };
        atk3.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf3.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf3.execAnimSpd, Float);
        }
        atk3.playReleaseSfx(null, null);
        return;
    };
        atk3.dynOnExecute = (inf) -> {
        var var56: Float;
        var var65: Int;
        var pf: Platform;
        var d: Int;
        atk3.playHitSfx(null, null);
        var var39: Float = cast(inf3.props.bump, Float) * this.dir;
        if (this.life > 0 && !this.destroyed) {
            var var43: Int = (var39 > 0.0 ? 1 : -1);
            var var53: Float = 0.5 + (this.dx + this.bdx + (var39 < 0.0 ? -var39 : var39)) * 5.0;
            if (this.get_pf() == null) {
                var56 = 0.0;
            } else {
                var var62: Float = this.cx + this.xr;
                if (var43 == -1) {
                    var65 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var65 = pf.left + pf.wid - 1 + 1;
                }
                var56 = hxd.Math.abs((var62 - var65 : Float));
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
                var var123: Int = Std.int(len - 0.5);
                d = (var123 < len ? var123 + 1 : var123);
            } else {
                d = 0;
            }
        }
        while (true) {
            if (!(!((this._level == null ? null : this._level.map).hasColl(x, this.cy)) ? (this._level == null ? null : this._level.map).hasColl(x, this.cy + 1) : false)) {
                break;
            }
            var var172: Int = d;
            d--;
            if (var172 <= 0) {
                break;
            }
            this._level.fx.groundExplosion((x + 0.5) * 24.0, (this.cy + 1) * 24, 15620369, Math.random() * 0.15);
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
        var tr3_var9: level.LevelMap;
        var tr3_var129: level.LevelMap;
        var tr3_var16: level.LevelMap;
        var tr3_var215: level.LevelMap;
        var tr3_var41: level.LevelTypes.SpotFlags;
        var tr3_var231: level.LevelMap;
        var tr3_var35: level.LevelMap;
        var tr3_var322: level.LevelMap;
        var tr3_var332: level.LevelTypes.SpotFlags;
        var tr3_var354: Int;
        var tr3_var364: level.LevelMap;
        var tr3_var397: level.LevelMap;
        var tr3_var451: level.LevelMap;
        var tr3_var461: level.LevelTypes.SpotFlags;
        var tr3_var480: level.LevelMap;
        var tr3_var516: level.LevelMap;
        var tr3_var573: level.LevelMap;
        var tr3_var584: level.LevelTypes.SpotFlags;
        var tr3_var615: Int;
        var tr3_rtFlag0:Bool = false;
        var tr3_rtLimit0:Null<Int> = null;
        var tr3_rtOwner0:Entity = this;
        var tr3_var13: Bool;
        if (Std.is(inf, en.inter.Door) || Std.is(inf, en.active.EtheralDoorSocle)) {
            if (this._level == null) {
                tr3_var9 = null;
            } else {
                tr3_var9 = this._level.map;
            }
            var tr3_eCx: Int = inf.cx;
            var tr3_eCy: Int = inf.cy;
            tr3_var13 = tr3_var9.hasColl(tr3_eCx, tr3_eCy);
        } else {
            tr3_var13 = false;
        }
        if (tr3_var13) {
            var94 = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
        } else {
            var tr3_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var tr3_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var tr3_var115: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
            var tr3_var126: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
            if (tr3_rtLimit0 != null) {
                var tr3_var127: Int = tr3_var95;
                var tr3_var29: Int = tr3_var106;
                var tr3_var30: Int = tr3_var115;
                var tr3_var31: Int = tr3_var126;
                if ((this : Entity)._level == null) {
                    tr3_var129 = null;
                } else {
                    tr3_var129 = (this : Entity)._level.map;
                }
                var tr3_var37: Bool;
                if (!(tr3_var95 >= 0 && tr3_var95 < tr3_var129.wid && tr3_var106 >= 0 && tr3_var106 < tr3_var129.hei) || tr3_var129.hasColl(tr3_var95, tr3_var106) && tr3_var129.collisions[tr3_var95 + tr3_var106 * tr3_var129.wid] & 4 == 0) {
                    if (tr3_rtFlag0) {
                        if ((this : Entity)._level == null) {
                            tr3_var16 = null;
                        } else {
                            tr3_var16 = (this : Entity)._level.map;
                        }
                        if (tr3_var95 >= 0 && tr3_var95 < tr3_var16.wid && tr3_var106 >= 0 && tr3_var106 < tr3_var16.hei) {
                            if (tr3_var16.collisions[tr3_var95 + tr3_var106 * tr3_var16.wid] & 8 != 0) {
                                if (tr3_var16.hasColl(tr3_var95, tr3_var106 + 1)) {
                                    var tr3_rtIndex = tr3_var106 - 1;
                                    tr3_var37 = tr3_var95 >= 0 && tr3_var95 < tr3_var16.wid && tr3_rtIndex >= 0 && tr3_rtIndex < tr3_var16.hei && tr3_var16.collisions[tr3_var95 + (tr3_rtIndex) * tr3_var16.wid] & 512 != 0;
                                } else {
                                    tr3_var37 = true;
                                }
                            } else {
                                tr3_var37 = false;
                            }
                        } else {
                            tr3_var37 = false;
                        }
                    } else {
                        tr3_var37 = false;
                    }
                } else {
                    tr3_var37 = true;
                }
                var tr3_var40: Bool;
                if (!tr3_var37) {
                    if ((this : Entity)._level == null) {
                        tr3_var215 = null;
                    } else {
                        tr3_var215 = (this : Entity)._level.map;
                    }
                    var tr3_var217: Int = cast(tr3_rtLimit0, Int);
                    var tr3_var220: Int = tr3_var95 + tr3_var106 * tr3_var215.wid;
                    if (tr3_var220 >= tr3_var215.fastSpots.length) {
                        tr3_var40 = false;
                    } else {
                        tr3_var41 = tr3_var215.fastSpots[tr3_var220];
                        if (tr3_var41 != null && (tr3_var217 > 31 ? tr3_var41.high : tr3_var41.low) & 1 << tr3_var217 != 0) { tr3_var40 = true; } else { tr3_var40 = false; }
                    }
                } else {
                    tr3_var40 = true;
                }
                var tr3_var341: Bool;
                if (tr3_var40) {
                    if ((this : Entity)._level == null) {
                        tr3_var231 = null;
                    } else {
                        tr3_var231 = (this : Entity)._level.map;
                    }
                    var tr3_var44: Bool;
                    if (!(tr3_var115 >= 0 && tr3_var115 < tr3_var231.wid && tr3_var126 >= 0 && tr3_var126 < tr3_var231.hei) || tr3_var231.hasColl(tr3_var115, tr3_var126) && tr3_var231.collisions[tr3_var115 + tr3_var126 * tr3_var231.wid] & 4 == 0) {
                        if (tr3_rtFlag0) {
                            if ((this : Entity)._level == null) {
                                tr3_var35 = null;
                            } else {
                                tr3_var35 = (this : Entity)._level.map;
                            }
                            if (tr3_var115 >= 0 && tr3_var115 < tr3_var35.wid && tr3_var126 >= 0 && tr3_var126 < tr3_var35.hei) {
                                if (tr3_var35.collisions[tr3_var115 + tr3_var126 * tr3_var35.wid] & 8 != 0) {
                                    if (tr3_var35.hasColl(tr3_var115, tr3_var126 + 1)) {
                                        var tr3_rtIndex = tr3_var126 - 1;
                                        tr3_var44 = tr3_var115 >= 0 && tr3_var115 < tr3_var35.wid && tr3_rtIndex >= 0 && tr3_rtIndex < tr3_var35.hei && tr3_var35.collisions[tr3_var115 + (tr3_rtIndex) * tr3_var35.wid] & 512 != 0;
                                    } else {
                                        tr3_var44 = true;
                                    }
                                } else {
                                    tr3_var44 = false;
                                }
                            } else {
                                tr3_var44 = false;
                            }
                        } else {
                            tr3_var44 = false;
                        }
                    } else {
                        tr3_var44 = true;
                    }
                    var tr3_var45: Bool;
                    if (!tr3_var44) {
                        if ((this : Entity)._level == null) {
                            tr3_var322 = null;
                        } else {
                            tr3_var322 = (this : Entity)._level.map;
                        }
                        var tr3_var324: Int = cast(tr3_rtLimit0, Int);
                        var tr3_var327: Int = tr3_var115 + tr3_var126 * tr3_var322.wid;
                        if (tr3_var327 >= tr3_var322.fastSpots.length) {
                            tr3_var45 = false;
                        } else {
                            tr3_var332 = tr3_var322.fastSpots[tr3_var327];
                            if (tr3_var332 != null && (tr3_var324 > 31 ? tr3_var332.high : tr3_var332.low) & 1 << tr3_var324 != 0) { tr3_var45 = true; } else { tr3_var45 = false; }
                        }
                    } else {
                        tr3_var45 = true;
                    }
                    tr3_var341 = !tr3_var45;
                } else {
                    tr3_var341 = true;
                }
                if (tr3_var341) {
                    var94 = false;
                } else {
                    var tr3_var344: Int = tr3_var126 - tr3_var106;
                    var tr3_var345: Int = tr3_var115 - tr3_var95;
                    var tr3_var347: Int = (tr3_var344 < 0 ? -tr3_var344 : tr3_var344);
                    var tr3_var349: Int = (tr3_var345 < 0 ? -tr3_var345 : tr3_var345);
                    var tr3_var350: Bool = tr3_var347 > tr3_var349;
                    if (tr3_var350) {
                        tr3_var127 = tr3_var106;
                        tr3_var29 = tr3_var95;
                        tr3_var30 = tr3_var126;
                        tr3_var31 = tr3_var115;
                    }
                    if (tr3_var30 < tr3_var127) {
                        var tr3_var351: Int = tr3_var127;
                        tr3_var127 = tr3_var30;
                        tr3_var30 = tr3_var351;
                        var tr3_var352: Int = tr3_var29;
                        tr3_var29 = tr3_var31;
                        tr3_var31 = tr3_var352;
                    }
                    var tr3_var353: Int = tr3_var30 - tr3_var127;
                    var tr3_var354: Int = tr3_var31 - tr3_var29;
                    var tr3_var356T: Int = (tr3_var354 < 0 ? -tr3_var354 : tr3_var354);
                    var tr3_var356: Int = Math.floor(tr3_var356T);
                    var tr3_var360: Int = Math.floor(tr3_var353 / 2.0);
                    var tr3_var49: Int = tr3_var29;
                    var tr3_var50: Int = (tr3_var29 < tr3_var31 ? 1 : -1);
                    var tr3_var361: Bool = true;
                    if (tr3_var350) {
                        for (tr3_var362 in tr3_var127...(tr3_var30 + 1)) {
                            if (tr3_rtOwner0._level == null) {
                                tr3_var364 = null;
                            } else {
                                tr3_var364 = tr3_rtOwner0._level.map;
                            }
                            var tr3_var58: Bool;
                            if (!(tr3_var49 >= 0 && tr3_var49 < tr3_var364.wid && tr3_var362 >= 0 && tr3_var362 < tr3_var364.hei) || (tr3_var49 >= 0 && tr3_var49 < tr3_var364.wid && tr3_var362 >= 0 && tr3_var362 < tr3_var364.hei ? tr3_var364.collisions[tr3_var49 + tr3_var362 * tr3_var364.wid] & 1 != 0 : true) && tr3_var364.collisions[tr3_var49 + tr3_var362 * tr3_var364.wid] & 4 == 0) {
                                if (tr3_rtFlag0) {
                                    if (tr3_rtOwner0._level == null) {
                                        tr3_var397 = null;
                                    } else {
                                        tr3_var397 = tr3_rtOwner0._level.map;
                                    }
                                    if (tr3_var49 >= 0 && tr3_var49 < tr3_var397.wid && tr3_var362 >= 0 && tr3_var362 < tr3_var397.hei) {
                                        if (tr3_var397.collisions[tr3_var49 + tr3_var362 * tr3_var397.wid] & 8 != 0) {
                                            if (tr3_var397.hasColl(tr3_var49, tr3_var362 + 1)) {
                                                var tr3_rtIndex = tr3_var362 - 1;
                                                tr3_var58 = tr3_var49 >= 0 && tr3_var49 < tr3_var397.wid && tr3_rtIndex >= 0 && tr3_rtIndex < tr3_var397.hei && tr3_var397.collisions[tr3_var49 + (tr3_rtIndex) * tr3_var397.wid] & 512 != 0;
                                            } else {
                                                tr3_var58 = true;
                                            }
                                        } else {
                                            tr3_var58 = false;
                                        }
                                    } else {
                                        tr3_var58 = false;
                                    }
                                } else {
                                    tr3_var58 = false;
                                }
                            } else {
                                tr3_var58 = true;
                            }
                            var tr3_var60: Bool;
                            if (!tr3_var58) {
                                if (tr3_rtOwner0._level == null) {
                                    tr3_var451 = null;
                                } else {
                                    tr3_var451 = tr3_rtOwner0._level.map;
                                }
                                var tr3_var453: Int = cast(tr3_rtLimit0, Int);
                                var tr3_var456: Int = tr3_var49 + tr3_var362 * tr3_var451.wid;
                                if (tr3_var456 >= tr3_var451.fastSpots.length) {
                                    tr3_var60 = false;
                                } else {
                                    tr3_var461 = tr3_var451.fastSpots[tr3_var456];
                                    if (tr3_var461 != null && (tr3_var453 > 31 ? tr3_var461.high : tr3_var461.low) & 1 << tr3_var453 != 0) { tr3_var60 = true; } else { tr3_var60 = false; }
                                }
                            } else {
                                tr3_var60 = true;
                            }
                            if (!tr3_var60) {
                                tr3_var361 = false;
                                break;
                            }
                            var tr3_var471: Int = tr3_var360 - tr3_var356;
                            tr3_var360 = tr3_var471;
                            if (tr3_var471 < 0) {
                                tr3_var49 += tr3_var50;
                                tr3_var360 += tr3_var353;
                            }
                        }
                    } else {
                        for (tr3_var478 in tr3_var127...(tr3_var30 + 1)) {
                            if (tr3_rtOwner0._level == null) {
                                tr3_var480 = null;
                            } else {
                                tr3_var480 = tr3_rtOwner0._level.map;
                            }
                            var tr3_var571: Bool;
                            if (!(tr3_var478 >= 0 && tr3_var478 < tr3_var480.wid && tr3_var49 >= 0 && tr3_var49 < tr3_var480.hei) || (tr3_var478 >= 0 && tr3_var478 < tr3_var480.wid && tr3_var49 >= 0 && tr3_var49 < tr3_var480.hei ? tr3_var480.collisions[tr3_var478 + tr3_var49 * tr3_var480.wid] & 1 != 0 : true) && tr3_var480.collisions[tr3_var478 + tr3_var49 * tr3_var480.wid] & 4 == 0) {
                                if (tr3_rtFlag0) {
                                    if (tr3_rtOwner0._level == null) {
                                        tr3_var516 = null;
                                    } else {
                                        tr3_var516 = tr3_rtOwner0._level.map;
                                    }
                                    if (tr3_var478 >= 0 && tr3_var478 < tr3_var516.wid && tr3_var49 >= 0 && tr3_var49 < tr3_var516.hei) {
                                        if (tr3_var516.collisions[tr3_var478 + tr3_var49 * tr3_var516.wid] & 8 != 0) {
                                            if (tr3_var516.hasColl(tr3_var478, tr3_var49 + 1)) {
                                                var tr3_rtIndex = tr3_var49 - 1;
                                                tr3_var571 = tr3_var478 >= 0 && tr3_var478 < tr3_var516.wid && tr3_rtIndex >= 0 && tr3_rtIndex < tr3_var516.hei && tr3_var516.collisions[tr3_var478 + (tr3_rtIndex) * tr3_var516.wid] & 512 != 0;
                                            } else {
                                                tr3_var571 = true;
                                            }
                                        } else {
                                            tr3_var571 = false;
                                        }
                                    } else {
                                        tr3_var571 = false;
                                    }
                                } else {
                                    tr3_var571 = false;
                                }
                            } else {
                                tr3_var571 = true;
                            }
                            var tr3_var581: Bool;
                            if (!tr3_var571) {
                                if (tr3_rtOwner0._level == null) {
                                    tr3_var573 = null;
                                } else {
                                    tr3_var573 = tr3_rtOwner0._level.map;
                                }
                                var tr3_var575: Int = cast(tr3_rtLimit0, Int);
                                var tr3_var578: Int = tr3_var478 + tr3_var49 * tr3_var573.wid;
                                if (tr3_var578 >= tr3_var573.fastSpots.length) {
                                    tr3_var581 = false;
                                } else {
                                    tr3_var584 = tr3_var573.fastSpots[tr3_var578];
                                    if (tr3_var584 != null && (tr3_var575 > 31 ? tr3_var584.high : tr3_var584.low) & 1 << tr3_var575 != 0) { tr3_var581 = true; } else { tr3_var581 = false; }
                                }
                            } else {
                                tr3_var581 = true;
                            }
                            if (!tr3_var581) {
                                tr3_var361 = false;
                                break;
                            }
                            var tr3_var594: Int = tr3_var360 - tr3_var356;
                            tr3_var360 = tr3_var594;
                            if (tr3_var594 < 0) {
                                tr3_var49 += tr3_var50;
                                tr3_var360 += tr3_var353;
                            }
                        }
                    }
                    var94 = tr3_var361;
                }
            } else {
                var tr3_var598: Int = tr3_var95;
                var tr3_var599: Int = tr3_var106;
                var tr3_var600: Int = tr3_var115;
                var tr3_var601: Int = tr3_var126;
                var tr3_var61: ((Int, Int) -> Bool) = (tr3_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                if (!(tr3_var61(tr3_var95, tr3_var106) && tr3_var61(tr3_var115, tr3_var126))) {
                    var94 = false;
                } else {
                    var tr3_var605: Int = tr3_var126 - tr3_var106;
                    var tr3_var606: Int = tr3_var115 - tr3_var95;
                    var tr3_var608: Int = (tr3_var605 < 0 ? -tr3_var605 : tr3_var605);
                    var tr3_var610: Int = (tr3_var606 < 0 ? -tr3_var606 : tr3_var606);
                    var tr3_var611: Bool = tr3_var608 > tr3_var610;
                    if (tr3_var611) {
                        tr3_var598 = tr3_var106;
                        tr3_var599 = tr3_var95;
                        tr3_var600 = tr3_var126;
                        tr3_var601 = tr3_var115;
                    }
                    if (tr3_var600 < tr3_var598) {
                        var tr3_var612: Int = tr3_var598;
                        tr3_var598 = tr3_var600;
                        tr3_var600 = tr3_var612;
                        var tr3_var613: Int = tr3_var599;
                        tr3_var599 = tr3_var601;
                        tr3_var601 = tr3_var613;
                    }
                    var tr3_var614: Int = tr3_var600 - tr3_var598;
                    var tr3_var615: Int = tr3_var601 - tr3_var599;
                    var tr3_var619T: Int = (tr3_var615 < 0 ? -tr3_var615 : tr3_var615);
                    var tr3_var619: Int = Math.floor(tr3_var619T);
                    var tr3_var623: Int = Math.floor(tr3_var614 / 2.0);
                    var tr3_var624: Int = tr3_var599;
                    var tr3_var625: Int = (tr3_var599 < tr3_var601 ? 1 : -1);
                    var tr3_var626: Bool = true;
                    if (tr3_var611) {
                        for (tr3_var630 in tr3_var598...(tr3_var600 + 1)) {
                            if (!tr3_var61(tr3_var624, tr3_var630)) {
                                tr3_var626 = false;
                                break;
                            }
                            var tr3_var633: Int = tr3_var623 - tr3_var619;
                            tr3_var623 = tr3_var633;
                            if (tr3_var633 < 0) {
                                tr3_var624 += tr3_var625;
                                tr3_var623 += tr3_var614;
                            }
                        }
                    } else {
                        for (tr3_var640 in tr3_var598...(tr3_var600 + 1)) {
                            if (!tr3_var61(tr3_var640, tr3_var624)) {
                                tr3_var626 = false;
                                break;
                            }
                            var tr3_var643: Int = tr3_var623 - tr3_var619;
                            tr3_var623 = tr3_var643;
                            if (tr3_var643 < 0) {
                                tr3_var624 += tr3_var625;
                                tr3_var623 += tr3_var614;
                            }
                        }
                    }
                    var94 = tr3_var626;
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
        var var38: Bool;
        var var119: Int;
        var loop2: AnimManager = this.spr.get_anim().play(inf4.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf4.chargeAnimSpd, Float);
        }
        atk4.playChargeSfx(null, null);
        this.fallCxs = ([] : Array<Int>);
        this.fallCy = this.cy;
        var r: Int = Std.int(inf4.radius);
        for (x in this.cx - r...this.cx + r) {
            if (!((this._level == null ? null : this._level.map).hasColl(x, this.fallCy))) {
                var var27: Float = this.cy - (this._level == null ? null : this._level.map).getCeilY(x, this.fallCy, null, null);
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
        var var112: Float = this.fallCxs.length * cast(inf4.props.chance, Float);
        if (var112 > 0.0) {
            var var116: Int = Std.int(var112 + 0.5);
            var119 = (var116 < var112 ? var116 + 1 : var116);
        } else {
            if (var112 < 0.0) {
                var var123: Int = Std.int(var112 - 0.5);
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
        atk4.playReleaseSfx(null, null);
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
        atk4.playHitSfx(null, null);
        this._level.viewport.bumpAng(0.0, cast 3);
        this._level.viewport.shakeS(1.0, 0.2, 1.0);
        for (x in this.fallCxs) {
            this._level.fx.wallFragmentAnnounce((x + 0.5) * 24.0, (this._level == null ? null : this._level.map).getCeilY(x, this.fallCy, null, null) * 24, cast(inf4.props.delay, Float), 4146016);
        }
        this._level.game.delayer.addS(null, this.fallRocks, cast(inf4.props.delay, Float));
        return;
    };
    }

    public override function getMoveSpeedMul(): Float {
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        var var9: Bool;
        if (this.spr.groupName == "walk") {
            var var14: Int = this.spr.frame - en.mob.Earthquaker.FOOT_GROUND_F0;
            if ((var14 < 0 ? -var14 : var14) > 1) {
                var var21: Int;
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
        var hcx: Int = Std.int(x / 24.0);
        var hcy: Int = Std.int((y - 5.0) / 24.0);
        var var9: LevelMap = (this._level == null ? null : this._level.map);
        var var58: Bool;
        if (var9.hasColl(hcx, hcy + 1)) {
            var var15: LevelMap = (this._level == null ? null : this._level.map);
            var58 = !(var15.hasColl(hcx, hcy));
        } else {
            var58 = false;
        }
        if (var58) {
            this._level.fx.earthquakerLeg(x, y, isHeavy, 1711940, 11376235);
        }
    }

    public function fallRocks(): Void {
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("earthquake");
        for (x in this.fallCxs) {
            var atk: tool.atk.AttackData;
            atk = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
            var b: en.bu.WallFragment;
            b = new en.bu.WallFragment(this, atk, 1.57, cast(inf.props.speed, Float) * (0.8 + Math.random() * 0.3999999999999999), 4146016);
            b.init();
            var var41: Float;
            var41 = (x + (0.3 + Math.random() * 0.5)) * 24.0;
            var var20: LevelMap = (this._level == null ? null : this._level.map);
            b.initOrigin(var41, var20.getCeilY(x, this.fallCy, null, null) * 24);
            var fx2: Fx;
            fx2 = this._level.fx;
            var bCx: Int;
            bCx = b.cx;
            var bCx2: Float;
            bCx2 = b.cx;
            var bXr: Float;
            bXr = b.xr;
            var var51: Float;
            var51 = bCx2 + b.xr;
            var bCy: Int;
            bCy = b.cy;
            var bCy2: Float;
            bCy2 = b.cy;
            var bYr: Float;
            bYr = b.yr;
            var var59: Float;
            var59 = (bCy2 + b.yr) * 24.0;
            var bHei: Float;
            bHei = b.hei;
            var var63: Float;
            var63 = var59 - b.hei * 0.5;
            var bCy3: Int;
            bCy3 = b.cy;
            var bCy4: Float;
            bCy4 = b.cy;
            var bYr2: Float;
            bYr2 = b.yr;
            var var67: Float;
            var67 = bCy4 + b.yr;
            var bHei2: Float;
            bHei2 = b.hei;
            fx2.wallFragmentExplosion(var51 * 24.0, var63, var67 * 24.0 - b.hei * 0.5 - 15.0, b.color);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.spr.groupName == "walk" && this.spr.frame != this.lastFrame && (this.spr.frame == en.mob.Earthquaker.FOOT_GROUND_F0 || this.spr.frame == en.mob.Earthquaker.FOOT_GROUND_F1)) {
            var gameHero: en.Hero = this._level.game.hero;
            var var11: Float;
            if (gameHero == null) {
                var11 = 99999.0;
            } else {
                var var37: Float;
                if (gameHero == null) {
                    var37 = 99999.0;
                } else {
                    var var44: Float;
                    var44 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var var57: Float;
                    var57 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                    var37 = var44 * var44 + var57 * var57;
                }
                var11 = Math.sqrt(var37);
            }
            var var65: Float = 1.0 - var11 / 20.0;
            var int: Float = (var65 < 0.0 ? 0.0 : (var65 > 1.0 ? 1.0 : var65));
            this.legHitAt((this.cx + this.xr) * 24.0 + this.dir * 24 * (this.spr.frame == en.mob.Earthquaker.FOOT_GROUND_F0 ? 2.1 : 1.1), (this.cy + this.yr) * 24.0, false);
            this._level.viewport.bumpAng(-1.57, int);
            var audioTmp2 = this._level.lAudio;
            var loaderTmp2 = hxd.Res.get_loader();
            audioTmp2.playEventAt((cast loaderTmp2.loadCache("sfx/active/active_turret_heavy.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 0.6, null, null);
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
                var out3: haxe.io.BytesBuffer;
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                var b3: hl.Bytes;
                b3 = (@:privateAccess out3.b);
                var pos3: Int;
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var17;
            } else {
                var out4: haxe.io.BytesBuffer;
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                var b4: hl.Bytes;
                b4 = (@:privateAccess out4.b);
                var pos4: Int;
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                var out5: haxe.io.BytesBuffer;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var17);
                @:privateAccess out5.pos += 4;
            }
            for (var50 in fallCxs2) {
                if (var50 >= 0 && var50 < 128) {
                    var out6: haxe.io.BytesBuffer;
                    out6 = __ctx.out;
                    if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                        (@:privateAccess out6.__expand(0));
                    }
                    var b5: hl.Bytes;
                    b5 = (@:privateAccess out6.b);
                    var pos5: Int;
                    pos5 = (@:privateAccess out6.pos);
                    @:privateAccess out6.pos = pos5 + 1;
                    b5[pos5] = var50;
                } else {
                    var out7: haxe.io.BytesBuffer;
                    out7 = __ctx.out;
                    if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                        (@:privateAccess out7.__expand(0));
                    }
                    var b6: hl.Bytes;
                    b6 = (@:privateAccess out7.b);
                    var pos6: Int;
                    pos6 = (@:privateAccess out7.pos);
                    @:privateAccess out7.pos = pos6 + 1;
                    b6[pos6] = 128;
                    var out8: haxe.io.BytesBuffer;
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
        super.unserialize(__ctx);
        var var16: Int = __ctx.input.get(__ctx.inPos++);
        if (var16 == 128) {
            var16 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var8: Array<Int>;
        if (var16 == 0) {
            var8 = null;
        } else {
            var8 = ([] : Array<Int>);
            var var29: Int = var16 - 1;
            for (var10 in 0...var29) {
                var e0: Int;
                e0 = __ctx.input.get(__ctx.inPos++);
                if (e0 == 128) {
                    e0 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var8[var10] = e0;
            }
        }
        this.fallCxs = var8;
        var var45: Int = __ctx.input.get(__ctx.inPos++);
        if (var45 == 128) {
            var45 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.fallCy = var45;
    }

    public static function __anon_27856(inf: __ClosureCtx_12902, atk: Float): Void {
        (switch (inf) { case __ClosureCtx_12902.Ctx(_, __param, _): __param; }).playHitSfx(null, null);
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
