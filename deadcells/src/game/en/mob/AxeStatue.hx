// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.GlowKey;
import shader.Stone;
class AxeStatue extends en.Mob {
    public static var __eclids: Array<Int> = [22484, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.AxeStatue);

    public var isAwake: Bool;
    public var awakeningDistance: Float;
    public var antichamber: en.inter.zdoor.TumulusAntichamberZDoor;
    public var hideSpr: HSprite;
    public var isRevealed: Bool;
    public var glowShader: GlowKey;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.awakeningDistance = 3.0;
        super(lvl, x, y, "AxeStatue", dmgTier, lifeTier);
        this.hei = 144.0;
        this.radius = 36.0;
        this.useRectHitbox = true;
        this.isAwake = false;
        this.isRevealed = false;
        this.disableDeathSplatter = true;
        super.disableAllPhysics(true);
        super.hide(0.8);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.AxeStatue {
        var e: en.mob.AxeStatue = new en.mob.AxeStatue(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function init(): Void {
        var var11: Room;
        var var12: LevelMap;
        var var13: Room;
        var var23: LevelMap;
        super.init();
        for (zDoor in (cast pr.Level.inlineL41(this._level.entitiesByClass, 48490) : Array<en.inter.zdoor.TumulusAntichamberZDoor>)) {
            if (this._level == null) {
                var11 = null;
            } else {
                if (this._level == null) {
                    var12 = null;
                } else {
                    var12 = this._level.map;
                }
                var11 = var12.getRoomAt(this.cx, this.cy);
            }
            if (zDoor._level == null) {
                var13 = null;
            } else {
                if (zDoor._level == null) {
                    var23 = null;
                } else {
                    var23 = zDoor._level.map;
                }
                var13 = var23.getRoomAt(zDoor.cx, zDoor.cy);
            }
            if (var11 == var13) {
                this.antichamber = zDoor;
                break;
            }
        }
    }

    public function enablePhysics(): Void {
        this.collisionMode = CollisionMode.Normal;
        this.hasGravity = true;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        this.baseWeight = cast(this._infos.weight, Float);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Statue4.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "inactive", 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Statue40_n.png", hxd.res.Image) : hxd.res.Image)));
        this.sprScaleX = 1.0;
        this.sprScaleY = 1.0;
        this.spr.get_anim().registerStateAnim("stun", 10, null, function(): Bool {
        if (this.isAwake) {
            if (this.cd != null && this.cd.fastCheck.exists(46137344)) {
                return true;
            }
            return this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15;
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
        var var3: LevelMap;
        var var27: LevelMap;
        var arg0Cx: Int;
        var var29: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var53: LevelMap;
        var var55: Int;
        var var56: Int;
        var var71: Bool;
        var var75: Bool;
        if (this.isAwake) {
            if (this._level != null) {
                if (this._level == null) {
                    var3 = null;
                } else {
                    var3 = this._level.map;
                }
                if (var3 != null) {
                    if (this._level == null) {
                        var27 = null;
                    } else {
                        var27 = this._level.map;
                    }
                    arg0Cx = this.cx;
                    var29 = this.cy + 1;
                    if (arg0Cx < 0 || arg0Cx >= var27.wid || var29 < 0 || var29 >= var27.hei || var27.collisions[arg0Cx + var29 * var27.wid] & 1 != 0) {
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
                                    var53 = null;
                                } else {
                                    var53 = this._level.map;
                                }
                                var55 = this.cx;
                                var56 = this.cy;
                                var18 = var55 >= 0 && var55 < var53.wid && var56 >= 0 && var56 < var53.hei && var53.collisions[var55 + var56 * var53.wid] & 512 != 0;
                            } else {
                                var18 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var53 = null;
                            } else {
                                var53 = this._level.map;
                            }
                            var55 = this.cx;
                            var56 = this.cy;
                            var18 = var55 >= 0 && var55 < var53.wid && var56 >= 0 && var56 < var53.hei && var53.collisions[var55 + var56 * var53.wid] & 512 != 0;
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
            var71 = !var18;
        } else {
            var71 = false;
        }
        if (var71) {
            var75 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !var75;
    }, true, null);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var var3: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var52: LevelMap;
        var var54: Int;
        var var55: Int;
        if (this.isAwake) {
            if (this._level != null) {
                if (this._level == null) {
                    var3 = null;
                } else {
                    var3 = this._level.map;
                }
                if (var3 != null) {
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
                                    var52 = null;
                                } else {
                                    var52 = this._level.map;
                                }
                                var54 = this.cx;
                                var55 = this.cy;
                                var18 = var54 >= 0 && var54 < var52.wid && var55 >= 0 && var55 < var52.hei && var52.collisions[var54 + var55 * var52.wid] & 512 != 0;
                            } else {
                                var18 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var52 = null;
                            } else {
                                var52 = this._level.map;
                            }
                            var54 = this.cx;
                            var55 = this.cy;
                            var18 = var54 >= 0 && var54 < var52.wid && var55 >= 0 && var55 < var52.hei && var52.collisions[var54 + var55 * var52.wid] & 512 != 0;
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
        } else {
            var18 = false;
        }
        if (var18) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("walk", 2, null, function(): Bool {
        var var3: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var52: LevelMap;
        var var54: Int;
        var var55: Int;
        var var21: Bool;
        if (this.isAwake) {
            if (this._level != null) {
                if (this._level == null) {
                    var3 = null;
                } else {
                    var3 = this._level.map;
                }
                if (var3 != null) {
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
                                    var52 = null;
                                } else {
                                    var52 = this._level.map;
                                }
                                var54 = this.cx;
                                var55 = this.cy;
                                var18 = var54 >= 0 && var54 < var52.wid && var55 >= 0 && var55 < var52.hei && var52.collisions[var54 + var55 * var52.wid] & 512 != 0;
                            } else {
                                var18 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var52 = null;
                            } else {
                                var52 = this._level.map;
                            }
                            var54 = this.cx;
                            var55 = this.cy;
                            var18 = var54 >= 0 && var54 < var52.wid && var55 >= 0 && var55 < var52.hei && var52.collisions[var54 + var55 * var52.wid] & 512 != 0;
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
        } else {
            var18 = false;
        }
        if (var18) {
            var arg0Dx: Float = this.dx;
            var21 = (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) >= 0.001;
        } else {
            var21 = false;
        }
        if (var21 && !this.isUnconscious() && !this.moveBlocked()) {
            return !this.aiLocked();
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("idle", 1, null, () -> this.isAwake, true, null);
        this.spr.get_anim().registerStateAnim("inactive", 0, null, () -> !this.isAwake, true, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        if (this.hidden) {
            this.hideSpr = Assets.getSprMob("AxeStatue", false);
            this.hideSpr.get_anim().play("inactive", null, null);
            this.hideSpr.setFrame(0);
            this.hideSpr.get_anim().stopWithoutStateAnims(null, null);
            (cast this.hideSpr.addShader(new Stone(3.0, 1.25)) : Stone);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var var35: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            var35[0] = cast { inner: cast(this._infos.props.color, Int) };
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var35);
            this.glowShader = new GlowKey(colorsData);
            (cast this.hideSpr.addShader(this.glowShader) : GlowKey);
            this._level.scroller.addChildAt(this.hideSpr, Const.DP_ROOM_BACK_FX);
            this.hideSpr.blendMode = h2d.BlendMode.None;
            this._level.lDisp.applyLayerConf(this.hideSpr, "MainProps");
            var hideSpr2: HSprite = this.hideSpr;
            hideSpr2.posChanged = true;
            hideSpr2.x = (this.cx + this.xr) * 24.0;
            hideSpr2.posChanged = true;
            hideSpr2.y = (this.cy + this.yr) * 24.0;
        }
    }

    public override function onDie(): Void {
        super.onDie();
        if (this.lastAtkData != null) {
            this._level.fx.axeStatueDeath(this.lastAtkData.getHitX(), this.lastAtkData.getHitY(), this.radius * 2.0, this.hei, this.lastAtkData.dirSourceToTarget(), (this.cy + this.yr) * 24.0);
        }
        this._level.viewport.shakeS(1.2, 1.2, 0.5);
        if (this.antichamber != null) {
            this.antichamber.decrementNbOfDefenders();
        }
    }

    public override function getMoveSpeedMul(): Float {
        return super.getMoveSpeedMul() * (this.aTarget != null ? 1.8 : 1.0);
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.isRevealed = true;
        this.hidden = false;
        this.visible = true;
        this.isAwake = true;
        this.hideSpr.set_visible(false);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function canReceiveAttack(a: tool.atk.AttackData): Bool {
        return this.isAwake;
    }

    public override function canApplyRepelling(): Bool {
        if (this.isAwake) {
            return super.canApplyRepelling();
        }
        return false;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("stomp");
        var stompOffset: Float = -inf.radius * 0.5 + 3.0;
        var stomp: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        stomp.addFrontRect(inf.radius, cast(inf.props.height, Float), stompOffset, inf.props.distance, false);
        stomp.dynOnChargeStart = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        play2.play("loadAtkA", 99999, true);
        stomp.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        stomp.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        play2.play("atkALoadIdle", 1, true);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float) * 2.0;
        }
        return;
    };
        stomp.dynOnExecute = (_arg) -> stomp.playReleaseSfx(null, null, false, 0.0, null);
        stomp.dynOnChargeComplete = () -> {
        var stompCenterX: Float = (this.cx + this.xr) * 24.0 - stompOffset * 24.0 * this.dir;
        var stompRadius: Float = (inf.radius + 2.0) * 24.0;
        this._level.fx.axeStatueStomp(stompCenterX, (this.cy + 1) * 24, stompRadius, 8945266);
        this._level.viewport.shakeS(0.0, 1.0, 0.5);
        return;
    };
        stomp.dynOnTouchEntity = (this_) -> {
        var var18: Int;
        var var22: Float;
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        a.addTag(7);
        tool.atk.AttackUtils.hit(a, this_);
        if (a.isSuccess()) {
            if (this_ == null) {
                var18 = this.dir;
            } else {
                var22 = this.cx + this.xr;
                var18 = ((this_.cx + this_.xr) * 24.0 < var22 * 24.0 ? -1 : 1);
            }
            var propsBump: Float = cast(inf.props.bump, Float);
            this_.bump(var18 * propsBump, 0.1, null);
            var propsDuration: Float = cast(inf.props.duration, Float);
            this_.setAffectS(8, propsDuration, 0.0, null);
        }
        return;
    };
        stomp.applyOnTouchOtherMobsMethod = true;
        stomp.dynOnTouchOtherMobs = (this_) -> {
        var var8: Int;
        var var19: Float;
        var mob: en.mob.AxeStatue = Std.downcast(this_, en.mob.AxeStatue);
        if (mob == null) {
            if (this_ == null) {
                var8 = this.dir;
            } else {
                var19 = this.cx + this.xr;
                var8 = ((this_.cx + this_.xr) * 24.0 < var19 * 24.0 ? -1 : 1);
            }
            var propsBump: Float = cast(inf.props.bump, Float);
            this_.bump(var8 * propsBump, 0.1, null);
            var propsDuration: Float = cast(inf.props.duration, Float);
            this_.setAffectS(8, propsDuration, 0.0, null);
        }
        return;
    };
        var slashOffset: Int = 3;
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("slash");
        var slash: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        slash.addFrontRect(inf1.radius, cast(inf1.props.height, Float), (slashOffset : Float), inf1.props.distance, false);
        slash.dynOnChargeStart = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
        }
        play2.play("loadAtkB", 99999, true);
        slash.playChargeSfx(null, null, false, 0.0, null);
        this._level.fx.chargeStarFree((this.cx + this.xr) * 24.0 - this.dir * 24 * 2.8, (this.cy + this.yr) * 24.0 - 72.0, inf1.charge, 10862801);
        return;
    };
        slash.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        play2.playCustomSequence("atkBLoadIdle", 0, 31, true);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf1.execAnimSpd, Float) * 2.0;
        }
        return;
    };
        slash.dynOnChargeComplete = () -> {
        slash.playReleaseSfx(null, null, false, 0.0, null);
        this._level.fx.playEnmAnim("FxStatueAtkB/fxStatueAtkB", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 + 7.0, this.dir, cast 1, 1.25 * slash.getCastSpeed(), true, 0.8);
        return;
    };
        slash.dynOnTouchEntity = (inf) -> {
        var var14: Bool;
        var var10: LevelMap;
        var var102: Bool;
        var var146: Int;
        var var30: Int;
        var var31: Int;
        var var32: Int;
        var var148: LevelMap;
        var var17: LevelMap;
        var var38: Bool;
        var var234: LevelMap;
        var var236: Int;
        var var239: Int;
        var var41: Bool;
        var var42: SpotFlags;
        var var244: Int;
        var var250: LevelMap;
        var var36: LevelMap;
        var var45: Bool;
        var var341: LevelMap;
        var var343: Int;
        var var346: Int;
        var var46: Bool;
        var var351: SpotFlags;
        var var355: Int;
        var var360: Bool;
        var var363: Int;
        var var364: Int;
        var var366: Int;
        var var368: Int;
        var var369: Bool;
        var var370: Int;
        var var371: Int;
        var var372: Int;
        var var373: Int;
        var var375: Int;
        var var379: Int;
        var var50: Int;
        var var51: Int;
        var var380: Bool;
        var var53: Int;
        var var383: LevelMap;
        var wid2: Int;
        var var402: Bool;
        var wid3: Int;
        var var416: LevelMap;
        var var59: Bool;
        var var470: LevelMap;
        var var472: Int;
        var wid4: Int;
        var var475: Int;
        var var61: Bool;
        var var480: SpotFlags;
        var var484: Int;
        var var490: Int;
        var var496: Int;
        var var499: LevelMap;
        var wid5: Int;
        var var521: Bool;
        var wid6: Int;
        var var535: LevelMap;
        var var590: Bool;
        var var592: LevelMap;
        var var594: Int;
        var wid7: Int;
        var var597: Int;
        var var600: Bool;
        var var603: SpotFlags;
        var var607: Int;
        var var613: Int;
        var var617: Int;
        var var618: Int;
        var var619: Int;
        var var620: Int;
        var var62: ((Int, Int) -> Bool);
        var var626: Int;
        var var627: Int;
        var var629: Int;
        var var631: Int;
        var var632: Bool;
        var var633: Int;
        var var634: Int;
        var var635: Int;
        var var636: Int;
        var var640: Int;
        var var644: Int;
        var var645: Int;
        var var646: Int;
        var var647: Bool;
        var var650: Int;
        var var654: Int;
        var var660: Int;
        var var664: Int;
        var var681: Int;
        var var687: Float;
        var cdInst: tool.Cooldown.CdInst;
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
            var102 = this.sightCheckCase(inf.cx - 1, inf.cy, false, null) || this.sightCheckCase(inf.cx + 1, inf.cy, false, null);
        } else {
            var var111: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var var125: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var var134: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
            var var145: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
            if (null != null) {
                var146 = var111;
                var30 = var125;
                var31 = var134;
                var32 = var145;
                if (var6._level == null) {
                    var148 = null;
                } else {
                    var148 = var6._level.map;
                }
                if (var111 >= 0 && var111 < var148.wid && var125 >= 0 && var125 < var148.hei) {
                    if (var111 < 0 || var111 >= var148.wid || var125 < 0 || var125 >= var148.hei || var148.collisions[var111 + var125 * var148.wid] & 1 != 0 && var148.collisions[var111 + var125 * var148.wid] & 4 == 0) {
                        if (false) {
                            if (var6._level == null) {
                                var17 = null;
                            } else {
                                var17 = var6._level.map;
                            }
                            if (var111 >= 0 && var111 < var17.wid && var125 >= 0 && var125 < var17.hei) {
                                if (var17.collisions[var111 + var125 * var17.wid] & 8 != 0) {
                                    if (var111 < 0 || var111 >= var17.wid || var125 + 1 < 0 || var125 + 1 >= var17.hei || var17.collisions[var111 + (var125 + 1) * var17.wid] & 1 != 0) {
                                        var38 = var111 >= 0 && var111 < var17.wid && var125 - 1 >= 0 && var125 - 1 < var17.hei && var17.collisions[var111 + (var125 - 1) * var17.wid] & 512 != 0;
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
                        if (var111 >= 0 && var111 < var17.wid && var125 >= 0 && var125 < var17.hei) {
                            if (var17.collisions[var111 + var125 * var17.wid] & 8 != 0) {
                                if (var111 < 0 || var111 >= var17.wid || var125 + 1 < 0 || var125 + 1 >= var17.hei || var17.collisions[var111 + (var125 + 1) * var17.wid] & 1 != 0) {
                                    var38 = var111 >= 0 && var111 < var17.wid && var125 - 1 >= 0 && var125 - 1 < var17.hei && var17.collisions[var111 + (var125 - 1) * var17.wid] & 512 != 0;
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
                        var234 = null;
                    } else {
                        var234 = var6._level.map;
                    }
                    var236 = cast(null, Int);
                    var239 = var111 + var125 * var234.wid;
                    if (var239 >= var234.fastSpots.length) {
                        var41 = false;
                    } else {
                        var42 = var234.fastSpots[var239];
                        if (var42 != null) {
                            if (var236 > 31) {
                                var244 = var42.high;
                            } else {
                                var244 = var42.low;
                            }
                            var41 = var244 & 1 << var236 != 0;
                        } else {
                            var41 = false;
                        }
                    }
                } else {
                    var41 = true;
                }
                if (var41) {
                    if (var6._level == null) {
                        var250 = null;
                    } else {
                        var250 = var6._level.map;
                    }
                    if (var134 >= 0 && var134 < var250.wid && var145 >= 0 && var145 < var250.hei) {
                        if (var134 < 0 || var134 >= var250.wid || var145 < 0 || var145 >= var250.hei || var250.collisions[var134 + var145 * var250.wid] & 1 != 0 && var250.collisions[var134 + var145 * var250.wid] & 4 == 0) {
                            if (false) {
                                if (var6._level == null) {
                                    var36 = null;
                                } else {
                                    var36 = var6._level.map;
                                }
                                if (var134 >= 0 && var134 < var36.wid && var145 >= 0 && var145 < var36.hei) {
                                    if (var36.collisions[var134 + var145 * var36.wid] & 8 != 0) {
                                        if (var134 < 0 || var134 >= var36.wid || var145 + 1 < 0 || var145 + 1 >= var36.hei || var36.collisions[var134 + (var145 + 1) * var36.wid] & 1 != 0) {
                                            var45 = var134 >= 0 && var134 < var36.wid && var145 - 1 >= 0 && var145 - 1 < var36.hei && var36.collisions[var134 + (var145 - 1) * var36.wid] & 512 != 0;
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
                            if (var134 >= 0 && var134 < var36.wid && var145 >= 0 && var145 < var36.hei) {
                                if (var36.collisions[var134 + var145 * var36.wid] & 8 != 0) {
                                    if (var134 < 0 || var134 >= var36.wid || var145 + 1 < 0 || var145 + 1 >= var36.hei || var36.collisions[var134 + (var145 + 1) * var36.wid] & 1 != 0) {
                                        var45 = var134 >= 0 && var134 < var36.wid && var145 - 1 >= 0 && var145 - 1 < var36.hei && var36.collisions[var134 + (var145 - 1) * var36.wid] & 512 != 0;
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
                            var341 = null;
                        } else {
                            var341 = var6._level.map;
                        }
                        var343 = cast(null, Int);
                        var346 = var134 + var145 * var341.wid;
                        if (var346 >= var341.fastSpots.length) {
                            var46 = false;
                        } else {
                            var351 = var341.fastSpots[var346];
                            if (var351 != null) {
                                if (var343 > 31) {
                                    var355 = var351.high;
                                } else {
                                    var355 = var351.low;
                                }
                                var46 = var355 & 1 << var343 != 0;
                            } else {
                                var46 = false;
                            }
                        }
                    } else {
                        var46 = true;
                    }
                    var360 = !var46;
                } else {
                    var360 = true;
                }
                if (var360) {
                    var102 = false;
                } else {
                    var363 = var145 - var125;
                    var364 = var134 - var111;
                    var366 = (var363 < 0 ? -var363 : var363);
                    var368 = (var364 < 0 ? -var364 : var364);
                    var369 = var366 > var368;
                    if (var366 > var368) {
                        var146 = var125;
                        var30 = var111;
                        var31 = var145;
                        var32 = var134;
                    }
                    if (var31 < var146) {
                        var370 = var146;
                        var146 = var31;
                        var31 = var370;
                        var371 = var30;
                        var30 = var32;
                        var32 = var371;
                    }
                    var372 = var31 - var146;
                    var373 = var32 - var30;
                    var375 = Math.floor((var32 - var30 < 0 ? -var373 : var373));
                    var379 = Math.floor(var372 / 2.0);
                    var50 = var30;
                    var51 = (var30 < var32 ? 1 : -1);
                    var380 = true;
                    if (var369) {
                        var53 = var31 + 1;
                        for (var381 in var146...var53) {
                            if (var6._level == null) {
                                var383 = null;
                            } else {
                                var383 = var6._level.map;
                            }
                            if (var50 >= 0 && var50 < var383.wid && var381 >= 0 && var381 < var383.hei) {
                                if (var50 >= 0 && var50 < var383.wid && var381 >= 0 && var381 < var383.hei) {
                                    wid2 = var383.wid;
                                    var402 = var383.collisions[var50 + var381 * var383.wid] & 1 != 0;
                                } else {
                                    var402 = true;
                                }
                                if (var402) {
                                    wid3 = var383.wid;
                                    if (var383.collisions[var50 + var381 * var383.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var416 = null;
                                            } else {
                                                var416 = var6._level.map;
                                            }
                                            if (var50 >= 0 && var50 < var416.wid && var381 >= 0 && var381 < var416.hei) {
                                                if (var416.collisions[var50 + var381 * var416.wid] & 8 != 0) {
                                                    if (var50 < 0 || var50 >= var416.wid || var381 + 1 < 0 || var381 + 1 >= var416.hei || var416.collisions[var50 + (var381 + 1) * var416.wid] & 1 != 0) {
                                                        var59 = var50 >= 0 && var50 < var416.wid && var381 - 1 >= 0 && var381 - 1 < var416.hei && var416.collisions[var50 + (var381 - 1) * var416.wid] & 512 != 0;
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
                                        var416 = null;
                                    } else {
                                        var416 = var6._level.map;
                                    }
                                    if (var50 >= 0 && var50 < var416.wid && var381 >= 0 && var381 < var416.hei) {
                                        if (var416.collisions[var50 + var381 * var416.wid] & 8 != 0) {
                                            if (var50 < 0 || var50 >= var416.wid || var381 + 1 < 0 || var381 + 1 >= var416.hei || var416.collisions[var50 + (var381 + 1) * var416.wid] & 1 != 0) {
                                                var59 = var50 >= 0 && var50 < var416.wid && var381 - 1 >= 0 && var381 - 1 < var416.hei && var416.collisions[var50 + (var381 - 1) * var416.wid] & 512 != 0;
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
                                    var470 = null;
                                } else {
                                    var470 = var6._level.map;
                                }
                                var472 = cast(null, Int);
                                wid4 = var470.wid;
                                var475 = var50 + var381 * var470.wid;
                                if (var475 >= var470.fastSpots.length) {
                                    var61 = false;
                                } else {
                                    var480 = var470.fastSpots[var475];
                                    if (var480 != null) {
                                        if (var472 > 31) {
                                            var484 = var480.high;
                                        } else {
                                            var484 = var480.low;
                                        }
                                        var61 = var484 & 1 << var472 != 0;
                                    } else {
                                        var61 = false;
                                    }
                                }
                            } else {
                                var61 = true;
                            }
                            if (!var61) {
                                var380 = false;
                                break;
                            }
                            var490 = var379 - var375;
                            var379 = var490;
                            if (var490 < 0) {
                                var50 += var51;
                                var379 += var372;
                            }
                        }
                    } else {
                        var496 = var31 + 1;
                        for (var497 in var146...var496) {
                            if (var6._level == null) {
                                var499 = null;
                            } else {
                                var499 = var6._level.map;
                            }
                            if (var497 >= 0 && var497 < var499.wid && var50 >= 0 && var50 < var499.hei) {
                                if (var497 >= 0 && var497 < var499.wid && var50 >= 0 && var50 < var499.hei) {
                                    wid5 = var499.wid;
                                    var521 = var499.collisions[var497 + var50 * var499.wid] & 1 != 0;
                                } else {
                                    var521 = true;
                                }
                                if (var521) {
                                    wid6 = var499.wid;
                                    if (var499.collisions[var497 + var50 * var499.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var535 = null;
                                            } else {
                                                var535 = var6._level.map;
                                            }
                                            if (var497 >= 0 && var497 < var535.wid && var50 >= 0 && var50 < var535.hei) {
                                                if (var535.collisions[var497 + var50 * var535.wid] & 8 != 0) {
                                                    if (var497 < 0 || var497 >= var535.wid || var50 + 1 < 0 || var50 + 1 >= var535.hei || var535.collisions[var497 + (var50 + 1) * var535.wid] & 1 != 0) {
                                                        var590 = var497 >= 0 && var497 < var535.wid && var50 - 1 >= 0 && var50 - 1 < var535.hei && var535.collisions[var497 + (var50 - 1) * var535.wid] & 512 != 0;
                                                    } else {
                                                        var590 = true;
                                                    }
                                                } else {
                                                    var590 = false;
                                                }
                                            } else {
                                                var590 = false;
                                            }
                                        } else {
                                            var590 = false;
                                        }
                                    } else {
                                        var590 = true;
                                    }
                                } else {
                                    var590 = true;
                                }
                            } else {
                                if (false) {
                                    if (var6._level == null) {
                                        var535 = null;
                                    } else {
                                        var535 = var6._level.map;
                                    }
                                    if (var497 >= 0 && var497 < var535.wid && var50 >= 0 && var50 < var535.hei) {
                                        if (var535.collisions[var497 + var50 * var535.wid] & 8 != 0) {
                                            if (var497 < 0 || var497 >= var535.wid || var50 + 1 < 0 || var50 + 1 >= var535.hei || var535.collisions[var497 + (var50 + 1) * var535.wid] & 1 != 0) {
                                                var590 = var497 >= 0 && var497 < var535.wid && var50 - 1 >= 0 && var50 - 1 < var535.hei && var535.collisions[var497 + (var50 - 1) * var535.wid] & 512 != 0;
                                            } else {
                                                var590 = true;
                                            }
                                        } else {
                                            var590 = false;
                                        }
                                    } else {
                                        var590 = false;
                                    }
                                } else {
                                    var590 = false;
                                }
                            }
                            if (!var590) {
                                if (var6._level == null) {
                                    var592 = null;
                                } else {
                                    var592 = var6._level.map;
                                }
                                var594 = cast(null, Int);
                                wid7 = var592.wid;
                                var597 = var497 + var50 * var592.wid;
                                if (var597 >= var592.fastSpots.length) {
                                    var600 = false;
                                } else {
                                    var603 = var592.fastSpots[var597];
                                    if (var603 != null) {
                                        if (var594 > 31) {
                                            var607 = var603.high;
                                        } else {
                                            var607 = var603.low;
                                        }
                                        var600 = var607 & 1 << var594 != 0;
                                    } else {
                                        var600 = false;
                                    }
                                }
                            } else {
                                var600 = true;
                            }
                            if (!var600) {
                                var380 = false;
                                break;
                            }
                            var613 = var379 - var375;
                            var379 = var613;
                            if (var613 < 0) {
                                var50 += var51;
                                var379 += var372;
                            }
                        }
                    }
                    var102 = var380;
                }
            } else {
                var617 = var111;
                var618 = var125;
                var619 = var134;
                var620 = var145;
                if (false) {
                    var62 = this.isPositionEmptyWithoutOneWay;
                } else {
                    var62 = this.isPositionEmpty;
                }
                if (var62(var111, var125) && var62(var134, var145)) {
                    var626 = var145 - var125;
                    var627 = var134 - var111;
                    var629 = (var626 < 0 ? -var626 : var626);
                    var631 = (var627 < 0 ? -var627 : var627);
                    var632 = var629 > var631;
                    if (var629 > var631) {
                        var617 = var125;
                        var618 = var111;
                        var619 = var145;
                        var620 = var134;
                    }
                    if (var619 < var617) {
                        var633 = var617;
                        var617 = var619;
                        var619 = var633;
                        var634 = var618;
                        var618 = var620;
                        var620 = var634;
                    }
                    var635 = var619 - var617;
                    var636 = var620 - var618;
                    var640 = Math.floor((var620 - var618 < 0 ? -var636 : var636));
                    var644 = Math.floor(var635 / 2.0);
                    var645 = var618;
                    var646 = (var618 < var620 ? 1 : -1);
                    var647 = true;
                    if (var632) {
                        var650 = var619 + 1;
                        for (var651 in var617...var650) {
                            if (!var62(var645, var651)) {
                                var647 = false;
                                break;
                            }
                            var654 = var644 - var640;
                            var644 = var654;
                            if (var654 < 0) {
                                var645 += var646;
                                var644 += var635;
                            }
                        }
                    } else {
                        var660 = var619 + 1;
                        for (var661 in var617...var660) {
                            if (!var62(var661, var645)) {
                                var647 = false;
                                break;
                            }
                            var664 = var644 - var640;
                            var644 = var664;
                            if (var664 < 0) {
                                var645 += var646;
                                var644 += var635;
                            }
                        }
                    }
                    var102 = var647;
                } else {
                    var102 = false;
                }
            }
        }
        if (!var102 || inf.cd.fastCheck.exists(1923088384 | (this.__uid & 2097151))) {
            return;
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf1.power, null);
        a.addTag(22);
        tool.atk.AttackUtils.hit(a, inf);
        if (a.isSuccess()) {
            if (inf == null) {
                var681 = this.dir;
            } else {
                var687 = this.cx + this.xr;
                var681 = ((inf.cx + inf.xr) * 24.0 < var687 * 24.0 ? -1 : 1);
            }
            var propsBump: Float = cast(inf1.props.bump, Float);
            inf.bump(var681 * propsBump, 0.0, null);
            var infCd: tool.Cooldown = inf.cd;
            var var707: Int = 1923088384 | (this.__uid & 2097151);
            var var715: Float = Math.ffloor(0.5 * inf.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = infCd.fastCheck.get(var707);
            if (get2 == null || var715 >= get2.frames || !false) {
                if (var715 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        infCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        infCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var715;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(var707, var715);
                        infCd.fastCheck.set(var707, cdInst);
                        infCd.cdList.push(cdInst);
                    }
                }
            }
        }
        return;
    };
    }

    public override function playDamageSounds(a: tool.atk.AttackData): Void {
        var snd: hxd.res.Sound;
        var cd4: tool.Cooldown;
        var var114: Float;
        var var118: Bool;
        var var123: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown;
        var var50: Float;
        var var25: Bool;
        var var55: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cd3: tool.Cooldown;
        var var78: Float;
        var var82: Bool;
        var var87: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        if (this.life <= 0) {
            this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_statue_die.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        } else {
            var dotCd: Float = 0.25;
            var var44: Int = Type.enumIndex(a.dmgType);
            switch (var44) {
                case 2, 11:
                    cd4 = this.cd;
                    var114 = dotCd * this.cd.baseFps;
                    if (cd4.fastCheck.exists(583008256)) {
                        var118 = true;
                    } else {
                        var123 = Math.ffloor(var114 * 1000.0) / 1000.0;
                        get4 = cd4.fastCheck.get(583008256);
                        if (get4 == null || var123 >= get4.frames || !false) {
                            if (var123 <= 0.0 && get4 != null) {
                                if (get4 != null) {
                                    cd4.cdList.remove(get4);
                                    get4.frames = 0.0;
                                    cd4.fastCheck.remove(get4.k);
                                }
                            } else {
                                if (get4 != null) {
                                    get4.frames = var123;
                                } else {
                                    cdInst3 = new tool.Cooldown.CdInst(583008256, var123);
                                    cd4.fastCheck.set(583008256, cdInst3);
                                    cd4.cdList.push(cdInst3);
                                }
                            }
                        }
                        var118 = false;
                    }
                    if (!var118) {
                        snd = (cast hxd.Res.get_loader().loadCache("sfx/weapon/hit_blood.wav", hxd.res.Sound) : hxd.res.Sound);
                    } else {
                        snd = null;
                    }
                case 3:
                    cd2 = this.cd;
                    var50 = dotCd * this.cd.baseFps;
                    if (cd2.fastCheck.exists(585105408)) {
                        var25 = true;
                    } else {
                        var55 = Math.ffloor(var50 * 1000.0) / 1000.0;
                        get2 = cd2.fastCheck.get(585105408);
                        if (get2 == null || var55 >= get2.frames || !false) {
                            if (var55 <= 0.0 && get2 != null) {
                                if (get2 != null) {
                                    cd2.cdList.remove(get2);
                                    get2.frames = 0.0;
                                    cd2.fastCheck.remove(get2.k);
                                }
                            } else {
                                if (get2 != null) {
                                    get2.frames = var55;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(585105408, var55);
                                    cd2.fastCheck.set(585105408, cdInst);
                                    cd2.cdList.push(cdInst);
                                }
                            }
                        }
                        var25 = false;
                    }
                    if (!var25) {
                        snd = (cast hxd.Res.get_loader().loadCache("sfx/weapon/hit_poison.wav", hxd.res.Sound) : hxd.res.Sound);
                    } else {
                        snd = null;
                    }
                case 5:
                    cd3 = this.cd;
                    var78 = dotCd * this.cd.baseFps;
                    if (cd3.fastCheck.exists(587202560)) {
                        var82 = true;
                    } else {
                        var87 = Math.ffloor(var78 * 1000.0) / 1000.0;
                        get3 = cd3.fastCheck.get(587202560);
                        if (get3 == null || var87 >= get3.frames || !false) {
                            if (var87 <= 0.0 && get3 != null) {
                                if (get3 != null) {
                                    cd3.cdList.remove(get3);
                                    get3.frames = 0.0;
                                    cd3.fastCheck.remove(get3.k);
                                }
                            } else {
                                if (get3 != null) {
                                    get3.frames = var87;
                                } else {
                                    cdInst2 = new tool.Cooldown.CdInst(587202560, var87);
                                    cd3.fastCheck.set(587202560, cdInst2);
                                    cd3.cdList.push(cdInst2);
                                }
                            }
                        }
                        var82 = false;
                    }
                    if (!var82) {
                        snd = (cast hxd.Res.get_loader().loadCache("sfx/weapon/hit_fire.wav", hxd.res.Sound) : hxd.res.Sound);
                    } else {
                        snd = null;
                    }
                default:
                    snd = (cast hxd.Res.get_loader().loadCache("sfx/enm/enm_zmb_dmg.wav", hxd.res.Sound) : hxd.res.Sound);
            }
            if (snd != null) {
                this._level.lAudio.playEventAt(snd, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.75, null, null);
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function behaviourAi(): Void {
        var aTarget2: Entity;
        var dir2: Int;
        var var6: Int;
        var var4: Bool;
        var aTarget3: Entity;
        var var32: Float;
        var var34: Float;
        var var41: Float;
        var var54: Float;
        var var17: Bool;
        if (this.isAwake) {
            super.behaviourAi();
            if (this.aTarget != null) {
                aTarget2 = this.aTarget;
                dir2 = this.dir;
                if (aTarget2 == null) {
                    var6 = this.dir;
                } else {
                    var6 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                var4 = dir2 == var6;
            } else {
                var4 = false;
            }
            if (var4 && super.get_pf() == this.aTarget.get_pf()) {
                aTarget3 = this.aTarget;
                if (aTarget3 == null) {
                    var32 = 99999.0;
                } else {
                    if (aTarget3 == null) {
                        var34 = 99999.0;
                    } else {
                        var41 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                        var54 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                        var34 = var41 * var41 + var54 * var54;
                    }
                    var32 = Math.sqrt(var34);
                }
                var17 = var32 <= 4.0;
            } else {
                var17 = false;
            }
            if (var17) {
                this.move.stop();
            }
        }
    }

    public override function getSkillSpeedMul(): Float {
        return (this.elite ? 1.4 : 1.0);
    }

    public override function reveal(): Void {
        if (this.isRevealed) {
            return;
        }
        this.isRevealed = true;
        this._level.cm.__beginNewQueue();
        this._level.cm.__add(() -> this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_statue_wake.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null), 0, null);
        this._level.cm.__add(function() {
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var glowInnerColor2: Null<Int> = this._infos.glowInnerColor;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        this.changeStatueGlowColor(cast(glowInnerColor2, Int), cast(this._infos.glowOuterColor, Int));
    }, 0, null);
        this._level.cm.__add(() -> this._level.viewport.shakeS(1.2, 1.2, 2.0), 0, null);
        this._level.cm.__add(function() {
        var var7: LevelMap;
        var fx2: Fx = this._level.fx;
        var var20: Float = this.cx + this.xr;
        if (this._level == null) {
            var7 = null;
        } else {
            var7 = this._level.map;
        }
        var var28: Int = var7.getCeilY(this.cx, this.cy, null, null) * 24;
        var var30: Float = this.radius / 2.0;
        fx2.lightningBolt(var20 * 24.0, var28, (this.cx + this.xr) * 24.0 + Math.random() * var30 * (Std.random(2) * 2 - 1), (this.cy + this.yr) * 24.0 - this.hei * 0.75, 5.0 + Math.random() * 5.0, 16711680, 16744448, null, null, null);
    }, 0, null);
        this._level.cm.__add(() -> this._level.fx.statueExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 10197915, 14671839, this.radius * 2.0, this.hei, (this.cy + this.yr) * 24.0, 50), 0, null);
        this._level.cm.__add(__anon_27376, 400, null);
        this._level.cm.__add(function() {
        var var7: LevelMap;
        var fx2: Fx = this._level.fx;
        var var20: Float = this.cx + this.xr;
        if (this._level == null) {
            var7 = null;
        } else {
            var7 = this._level.map;
        }
        var var28: Int = var7.getCeilY(this.cx, this.cy, null, null) * 24;
        var var30: Float = this.radius / 2.0;
        fx2.lightningBolt(var20 * 24.0, var28, (this.cx + this.xr) * 24.0 + Math.random() * var30 * (Std.random(2) * 2 - 1), (this.cy + this.yr) * 24.0 - this.hei * 0.75, 5.0 + Math.random() * 5.0, 16711680, 16744448, null, null, null);
    }, 0, null);
        this._level.cm.__add(() -> this._level.fx.statueExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 10197915, 14671839, this.radius * 2.0, this.hei, (this.cy + this.yr) * 24.0, 50), 0, null);
        this._level.cm.__add(__anon_27379, 400, null);
        this._level.cm.__add(function() {
        var var7: LevelMap;
        var fx2: Fx = this._level.fx;
        var var20: Float = this.cx + this.xr;
        if (this._level == null) {
            var7 = null;
        } else {
            var7 = this._level.map;
        }
        var var28: Int = var7.getCeilY(this.cx, this.cy, null, null) * 24;
        var var30: Float = this.radius / 2.0;
        fx2.lightningBolt(var20 * 24.0, var28, (this.cx + this.xr) * 24.0 + Math.random() * var30 * (Std.random(2) * 2 - 1), (this.cy + this.yr) * 24.0 - this.hei * 0.75, 5.0 + Math.random() * 5.0, 16711680, 16744448, null, null, null);
    }, 0, null);
        this._level.cm.__add(() -> this._level.fx.statueExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 10197915, 14671839, this.radius * 2.0, this.hei, (this.cy + this.yr) * 24.0, 50), 0, null);
        this._level.cm.__add(__anon_27382, 400, null);
        this._level.cm.__add(() -> this._level.fx.statueExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 10197915, 14671839, this.radius * 2.0, this.hei, (this.cy + this.yr) * 24.0, 200), 0, null);
        this._level.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.hideSpr.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.hideSpr.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var4, var6, null, 0.0, 400.0);
    }, 0, null);
        this._level.cm.__add(__anon_27387, 200, null);
        this._level.cm.__add(() -> this.hidden = false, 0, null);
        this._level.cm.__add(() -> this.enableRepelling(), 0, null);
        if (this.revealer != null) {
            this._level.cm.__add(function() {
        var var3: Int;
        var arg0Revealer: Entity = this.revealer;
        if (arg0Revealer == null) {
            var3 = this.dir;
        } else {
            var3 = ((arg0Revealer.cx + arg0Revealer.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var var18: Int = (var3 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var18) {
            this.onDirChange(var18);
        }
        this.dir = var18;
    }, 0, null);
            this._level.cm.__add(() -> this.addThreat(this.revealer, 100.0), 0, null);
        }
        this._level.cm.__add(() -> this.visible = true, 0, null);
        this._level.cm.__add(() -> this.lockAiS(this.revealDurationS), 0, null);
        this._level.cm.__add(function() {
        var var9: Float;
        var cdInst: tool.Cooldown.CdInst;
        var arg0Cd: tool.Cooldown = this.cd;
        var arg0Cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(262144000);
        if (get2 == null) {
            var9 = 0.0;
        } else {
            var9 = get2.frames;
        }
        var var25: Float = Math.ffloor(var9 / this.cd.baseFps * 0.75 * arg0Cd2.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(260046848);
        if (get3 == null || var25 >= get3.frames || !false) {
            if (var25 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    arg0Cd.cdList.remove(get3);
                    get3.frames = 0.0;
                    arg0Cd.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var25;
                } else {
                    cdInst = new tool.Cooldown.CdInst(260046848, var25);
                    arg0Cd.fastCheck.set(260046848, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
        this._level.cm.__add(() -> this.isAwake = true, 0, null);
        this._level.cm.__add(() -> this.enablePhysics(), 0, null);
    }

    public override function fixedUpdate(): Void {
        var var9: Bool;
        var var31: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var47: Bool;
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(262144000)) {
            var cd2: tool.Cooldown = this.cd;
            var var25: Float = 0.06 * this.cd.baseFps;
            if (cd2.fastCheck.exists(507510784)) {
                var9 = true;
            } else {
                var31 = Math.ffloor(var25 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(507510784);
                if (get2 == null || var31 >= get2.frames || !false) {
                    if (var31 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var31;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(507510784, var31);
                            cd2.fastCheck.set(507510784, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var9 = false;
            }
            var47 = !var9;
        } else {
            var47 = false;
        }
        if (var47) {
            this._level.fx.riseFromGround((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.cd._getRatio(262144000), null);
        }
        if (!super.aiLocked() && !super.hasSkillCharging() && (this.spr.groupName == "atk" || this.spr.groupName == "hit" || this.spr.groupName == "atkLoad")) {
            this.spr.get_anim().stopWithStateAnims();
        }
    }

    public function changeStatueGlowColor(inner: Int, outer: Int): Void {
        if (this.glowShader != null) {
            var var6: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            var6[0] = cast { inner: inner, outer: outer };
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var6);
            this.glowShader.setGlowDatas(colorsData);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.AxeStatue.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.AxeStatue.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.isAwake ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("isAwake");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.AxeStatue.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.awakeningDistance = 3.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.isAwake = input2.get(inPos2) != 0;
    }

    public static function __anon_27376(): Void {
    }

    public static function __anon_27379(): Void {
    }

    public static function __anon_27382(): Void {
    }

    public static function __anon_27387(): Void {
    }
}
