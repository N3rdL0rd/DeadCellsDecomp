// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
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
import shader.GlowKey;
class DeathMage extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.DeathMage {
        var e: en.mob.DeathMage = new en.mob.DeathMage(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [64883, 32068, 38538];
    public var atk: tool.skill.OldMobSkill;
    public var book: HSprite;
    public var dodge: OldSkill;
    public var dodgeInfos: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var blink: OldSkill;
    public var blinkInfos: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var blinkTcx: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.blinkTcx = 0;
        super(lvl, x, y, "DeathMage", dmgTier, lifeTier);
        this.hei = 57.599999999999994;
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.DeathMage);

    public override function init(): Void {
        super.init();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/deathMage.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/deathMage0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("dodge", 12, null, () -> this.cd.fastCheck.exists(-2143289344));
        this.spr.get_anim().registerStateAnim("stun", 11, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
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
    });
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
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, function(): Bool {
        var get2: LevelMap;
        var var25: LevelMap;
        var arg0Cx: Int;
        var var27: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var50: LevelMap;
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
                                var50 = null;
                            } else {
                                var50 = this._level.map;
                            }
                            var52 = this.cx;
                            var53 = this.cy;
                            var18 = var52 >= 0 && var52 < var50.wid && var53 >= 0 && var53 < var50.hei && var50.collisions[var52 + var53 * var50.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var50 = null;
                        } else {
                            var50 = this._level.map;
                        }
                        var52 = this.cx;
                        var53 = this.cy;
                        var18 = var52 >= 0 && var52 < var50.wid && var53 >= 0 && var53 < var50.hei && var50.collisions[var52 + var53 * var50.wid] & 512 != 0;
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
    });
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("*", "dodgeLoad", "idleDodgeLoad", null, null, null);
        this.spr.get_anim().registerTransition("dodge", "*", "dodgeIdle", null, null, null);
        this.spr.get_anim().registerTransition("*", "atkLoad", "idleAtkLoad", null, null, null);
        this.spr.get_anim().registerTransition("atk", "*", "atkIdle", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        var anim: AnimManager = this.spr.get_anim();
        var var142_src = ["land"];
        var var30: Array<String> = ["idle", "walk"];
        for (var142 in var142_src) {
            for (var145 in var30) {
                anim.registerTransition(var142, var145, "rise", 1.0, false, null);
            }
        }
        var get3: SpriteLib = Assets.lib.get("atlas/deathMageBook.atlas");
        var var156: Null<Int> = 0;
        var var158: Null<Float> = 0.5;
        var var160: Null<Float> = 0.5;
        if (var160 == null) {
            var160 = 0.0;
        }
        if (var158 == null) {
            var158 = 0.0;
        }
        if (var156 == null) {
            var156 = 0;
        }
        var hSprite: HSprite = new HSprite(get3, "idle", var156, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var158, Float);
        pivot2.centerFactorY = cast(var160, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.book = hSprite;
        this._level.scroller.addChildAt(this.book, Const.DP_ROOM_MAIN);
        var book2: HSprite = this.book;
        book2.posChanged = true;
        var var176: Float;
        if (this.spr != null) {
            var176 = this.spr.x;
        } else {
            var176 = (this.cx + this.xr) * 24.0;
        }
        book2.x = var176;
        book2.posChanged = true;
        var var184: Float;
        if (this.spr != null) {
            var184 = this.spr.y;
        } else {
            var184 = (this.cy + this.yr) * 24.0;
        }
        book2.y = var184;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var glowInnerColor2: Int = cast(this._infos.glowInnerColor, Int);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = [{ inner: glowInnerColor2, outer: this._infos.glowOuterColor }];
        var glowShader: GlowKey = new GlowKey(colorsData);
        (cast this.book.addShader(glowShader) : GlowKey);
    }

    public override function dispose(): Void {
        super.dispose();
        var book2: HSprite = this.book;
        if (book2 != null && book2.parent != null) {
            book2.parent.removeChild(book2);
        }
        this.book = null;
        this.atk = null;
        this.blink = null;
        this.blinkInfos = null;
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 72.0;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shoot");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        this.atk = atk;
        atk.canUse = () -> !this.cd.fastCheck.exists(-2143289344);
        atk.addSurroundingCircle((cast 11) * 1.5);
        atk.canUseOn = (this_) -> {
        var var5: Float = this.cx - this_.cx;
        return (var5 < 0.0 ? -var5 : var5) >= cast(inf.props.triggerDistance, Float);
    };
        atk.dynOnChargeStart = () -> {
        var cdInst: tool.Cooldown.CdInst;
        this.lookAt(this.aTarget);
        atk.playChargeSfx(null, null, false, 0.0, null);
        var loop2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        var cd2: tool.Cooldown = this.cd;
        var var52: Float = Math.ffloor(inf.charge * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-2141192192);
        if (get2 == null || !(var52 < get2.frames) || !false) {
            if (var52 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var52;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-2141192192, var52);
                    cd2.fastCheck.set(-2141192192, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        return;
    };
        atk.dynOnCharging = function(r: Float) {
        var var10: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var arg0Cd: tool.Cooldown = this.cd;
        var var21: Float = 0.03 * this.cd.baseFps;
        if (arg0Cd.fastCheck.exists(987758592)) {
            var10 = true;
        } else {
            var var24: Float = Math.ffloor(var21 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(987758592);
            if (get2 == null || !(var24 < get2.frames) || !false) {
                if (var24 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var24;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(987758592, var24);
                        arg0Cd.fastCheck.set(987758592, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
            var10 = false;
        }
        if (!var10) {
            this._level.fx.deathMageBookCharge(this, this.book.x - this.dir * 7, this.book.y - 24.0, 2727382);
        }
    };
        atk.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        return;
    };
        atk.dynOnExecute = (this_) -> {
        var cdInst: tool.Cooldown.CdInst;
        atk.playReleaseSfx(null, null, false, 0.0, null);
        this.createSkull(this.dir);
        this.createSkull(-this.dir);
        this._level.fx.deathMageInvoke(this.book.x, this.book.y - 24.0, 3629000);
        this.cd._setS(-2136997888, 0.7, false);
        return;
    };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("blink");
        var s: OldSkill = super.createOldSkill(inf1.id, null);
        this.blink = s;
        this.blinkInfos = inf1;
        s.setTimers(inf1.charge, inf1.coolDown, null);
        s.useSoundsFromMob(inf1);
        s.dynOnChargeStart = () -> {
        var var51: Int;
        var var66: Float;
        var var75: Int;
        var pf: Platform;
        var var92: Float;
        var var98: Float;
        var var103: Int;
        var pf2: Platform;
        var var113: Float;
        var var29: Bool;
        var var126: Float;
        var var136: Int;
        var pf3: Platform;
        var var31: Float;
        var loop2: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
        }
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            var51 = this.dir;
        } else {
            var var56: Float = this.cx + this.xr;
            var51 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var56 * 24.0 ? -1 : 1);
        }
        var bdir: Int = -var51;
        if (this.get_pf() == null) {
            var66 = 0.0;
        } else {
            var var72: Float = this.cx + this.xr;
            if (bdir == -1) {
                var75 = this.get_pf().left;
            } else {
                pf = this.get_pf();
                var75 = pf.left + pf.wid - 1 + 1;
            }
            var var83: Float = var72 - var75;
            var66 = (var83 < 0.0 ? -var83 : var83);
        }
        var propsRange: Float = cast(inf1.props.range, Int);
        if (propsRange >= var66) {
            if (this.get_pf() == null) {
                var92 = 0.0;
            } else {
                var98 = this.cx + this.xr;
                if (-bdir == -1) {
                    var103 = this.get_pf().left;
                } else {
                    pf2 = this.get_pf();
                    var103 = pf2.left + pf2.wid - 1 + 1;
                }
                var113 = var98 - var103;
                var92 = (var113 < 0.0 ? -var113 : var113);
            }
            var29 = var92 >= cast(inf1.props.distance, Float);
        } else {
            var29 = false;
        }
        if (var29) {
            bdir *= -1;
        }
        var cx2: Int = this.cx;
        if (this.get_pf() == null) {
            var126 = 0.0;
        } else {
            var var132: Float = this.cx + this.xr;
            if (bdir == -1) {
                var136 = this.get_pf().left;
            } else {
                pf3 = this.get_pf();
                var136 = pf3.left + pf3.wid - 1 + 1;
            }
            var var145: Float = var132 - var136;
            var126 = (var145 < 0.0 ? -var145 : var145);
        }
        var var149: Float = var126 - 1.0;
        var propsDistance: Float = cast(inf1.props.distance, Float);
        var var154: Float = cx2;
        var var155: Float = bdir;
        if (var149 < propsDistance) {
            var31 = var149;
        } else {
            var31 = propsDistance;
        }
        var var158: Int = Std.int(var154 + var155 * var31);
        this.blinkTcx = var158;
        this._level.fx.chargeStarFree((this.blinkTcx + 0.5) * 24.0, (this.cy + this.yr) * 24.0 - 5.0, inf1.charge, 1282002);
        s.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        s.dynOnAttackAnim = () -> {
        var loop2: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        s.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        s.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 3569090); };
        s.dynOnExecute = function(_arg: Float) {
        var cdInst: tool.Cooldown.CdInst;
        this.cd._setS(-2143289344, 3.0, false);
        var var42: Int = ((this.cx < this.blinkTcx ? -1 : 1) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var42) {
            this.onDirChange(var42);
        }
        this.dir = var42;
        tool.OnionSkin.fromEntity(this, null, 16711680, 0.6, false);
    };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("dodge");
        var s1: OldSkill = super.createOldSkill(inf2.id, null);
        this.dodge = s1;
        this.dodgeInfos = inf2;
        s1.setTimers(inf2.charge, inf2.coolDown, inf2.lockAiAfter);
        s1.useSoundsFromMob(inf2);
        s1.dynOnChargeStart = () -> {
        var loop2: AnimManager = this.spr.get_anim().play(inf2.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
        }
        s1.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        s1.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        s1.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        s1.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 3569090); };
        s1.dynOnExecute = (inf) -> {
        var var5: Int;
        var var6: Float;
        var var51: Int;
        var var72: Int;
        var var83: Float;
        var var86: Float;
        var var92: Float;
        var var95: Int;
        var pf: Platform;
        var var103: Float;
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            var5 = this.dir;
        } else {
            var6 = this.cx;
            var6 += this.xr;
            var6 *= 24.0;
            var5 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var6 ? -1 : 1);
        }
        var var41: Int = (var5 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var41) {
            this.onDirChange(var41);
        }
        this.dir = var41;
        var aTarget3: Entity = this.aTarget;
        var6 = cast(inf2.props.bump, Float);
        if (aTarget3 == null) {
            var51 = this.dir;
        } else {
            var var57: Float = this.cx + this.xr;
            var51 = ((aTarget3.cx + aTarget3.xr) * 24.0 < var57 * 24.0 ? -1 : 1);
        }
        var6 *= -var51;
        var life2: Int = this.life;
        if (life2 > 0) {
            var destroyed2: Bool = this.destroyed;
            if (!destroyed2) {
                var72 = (var6 > 0.0 ? 1 : -1);
                var83 = 0.5 + (this.dx + this.bdx + (var6 < 0.0 ? -var6 : var6)) * 5.0;
                if (this.get_pf() == null) {
                    var86 = 0.0;
                } else {
                    var92 = this.cx + this.xr;
                    if (var72 == -1) {
                        var95 = this.get_pf().left;
                    } else {
                        pf = this.get_pf();
                        var95 = pf.left + pf.wid - 1 + 1;
                    }
                    var103 = var92 - var95;
                    var86 = (var103 < 0.0 ? -var103 : var103);
                }
                if (var83 < var86) {
                    this.bump(var6, 0.0, true);
                }
            }
        }
        tool.OnionSkin.fromEntity(this, null, 16711680, 0.6, false);
        return;
    };
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (super.canBeHitBy(by)) {
            return !this.cd.fastCheck.exists(-2143289344);
        }
        return false;
    }

    public function createSkull(sdir: Int): Void {
        var e: en.mob.Skull = new en.mob.Skull(this._level, this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0));
        e.init();
        e.setNemesisTarget(this.aTarget);
        e.moveDir = sdir;
        var var34: Int = (sdir >= 0 ? 1 : -1);
        if (e.onDirChange != null && e.dir != var34) {
            e.onDirChange(var34);
        }
        e.dir = var34;
        e.setPosPixel(this.book.x, this.book.y - 24.0);
        e.bump(sdir * 0.1, -(0.3 + Math.random() * 0.10000000000000003), null);
        e.floatLineY = (this.cy + this.yr) * 24.0 - 24.0 * (1.1 + Math.random() * 0.19999999999999996);
        e.unlockAi();
    }

    public override function inDetectArea(e: Entity): Bool {
        var var2: Float;
        if (e == null) {
            var2 = 99999.0;
        } else {
            var var16: Float;
            if (e == null) {
                var16 = 99999.0;
            } else {
                var var22: Float;
                var22 = this.cx + this.xr - (e.cx + e.xr);
                var var35: Float;
                var35 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                var16 = var22 * var22 + var35 * var35;
            }
            var2 = Math.sqrt(var16);
        }
        return var2 <= (cast 15) * (this.affects[33].length > 0 ? 0.4 : 1.0);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            if (anim.stack[0].group == "cast" && !super.aiLocked()) {
                this.spr.get_anim().stopWithStateAnims();
            }
        }
        if (!this.cd._hasSetF(-2134900736, 0.1 * this.cd.baseFps, false)) {
            this._level.fx.shooterOrb(this.get_shootX(), this.get_shootY(), 7819992);
        }
        if (this.cd.fastCheck.exists(-2143289344)) {
            this.spr.alpha = 0.5;
            if (!this.cd._hasSetF(-2132803584, 0.03 * this.cd.baseFps, false)) {
                tool.OnionSkin.fromEntity(this, null, 817080);
            }
        } else {
            if (super.isWalking() && !this.cd._hasSetF(-2130706432, 0.06 * this.cd.baseFps, false)) {
                tool.OnionSkin.fromEntity(this, null, 16348672);
            }
        }
        var bookLib: SpriteLib = this.book.lib;
        var sprGroupName: String = this.spr.groupName;
        if (sprGroupName != null && this.spr.frame >= 0 && bookLib.groups.exists(sprGroupName) && this.spr.frame < (bookLib.groups.get(sprGroupName) : LibGroup).frames.length) {
            var book2: HSprite = this.book;
            var sprGroupName2: String = this.spr.groupName;
            var sprFrame: Int = this.spr.frame;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (sprGroupName2 == null) {
                    book2.groupName = null;
                    book2.group = null;
                    book2.frameData = null;
                }
                if (book2.allocated && book2.lib != null) {
                    book2.lib.removeChild(book2);
                }
                book2.lib = null;
                if (book2.allocated) {
                    book2.lib.addChild(book2);
                }
                if (book2.pivot.isUndefined) {
                    var pivot2: SpritePivot;
                    pivot2 = book2.pivot;
                    pivot2.centerFactorX = book2.lib.defaultCenterX;
                    pivot2.centerFactorY = book2.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (sprGroupName2 != null && sprGroupName2 != book2.groupName) {
                book2.groupName = sprGroupName2;
            }
            if (!book2.destroyed && book2.lib != null && book2.groupName != null) {
                var lib3: SpriteLib;
                lib3 = book2.lib;
                var groupName2: String;
                groupName2 = book2.groupName;
                var var216: LibGroup;
                if (groupName2 == null) {
                    var216 = lib3.currentGroup;
                } else {
                    var216 = lib3.groups.get(groupName2);
                }
                book2.group = var216;
                var lib2: SpriteLib;
                lib2 = book2.lib;
                var groupName3: String;
                groupName3 = book2.groupName;
                var var220: LibGroup;
                if (groupName3 == null) {
                    var220 = lib2.currentGroup;
                } else {
                    var220 = lib2.groups.get(groupName3);
                }
                var var223: FrameData;
                if (var220 == null) {
                    var223 = null;
                } else {
                    var223 = var220.frames[sprFrame];
                }
                book2.frameData = var223;
                if (book2.frameData == null) {
                    throw 'Unknown frame: ${book2.groupName}($sprFrame)';
                }
                if (book2.rawTile == null) {
                    book2.rawTile = book2.lib.pages[book2.frameData.page].clone();
                } else {
                    book2.rawTile.setTexture(book2.lib.pages[book2.frameData.page].innerTex);
                }
                if (book2.lastPage != book2.frameData.page && book2.onPageChange != null) {
                    book2.onPageChange();
                }
                book2.lastPage = book2.frameData.page;
                book2.setFrame(sprFrame);
            } else {
                book2.setEmptyTexture();
            }
        } else {
            ui.Console.ME.logError('DeathMage book has no frame ${this.spr.groupName}#${this.spr.frame}');
        }
        var book3: HSprite = this.book;
        var x2: Float = book3.x;
        var var279: Float;
        if (this.cd.fastCheck.exists(-2136997888)) {
            var279 = this.book.x;
        } else {
            var var282: Float;
            if (this.spr != null) {
                var282 = this.spr.x;
            } else {
                var282 = (this.cx + this.xr) * 24.0;
            }
            var279 = var282 + this.dir * 25 + Math.cos(pr.Game.ME.ftime * 0.11) * 7.0;
        }
        book3.posChanged = true;
        var var302: Float = (var279 - this.book.x) * 0.07;
        book3.x = x2 + var302;
        var book4: HSprite = this.book;
        var y2: Float = book4.y;
        var var311: Float;
        if (this.cd.fastCheck.exists(-2136997888)) {
            var311 = this.book.y;
        } else {
            var var314: Float;
            if (this.spr != null) {
                var314 = this.spr.y;
            } else {
                var314 = (this.cy + this.yr) * 24.0;
            }
            var311 = var314 + Math.sin(pr.Game.ME.ftime * 0.17 + this.__uid) * 4.0;
        }
        book4.posChanged = true;
        var var336: Float = (var311 - this.book.y) * 0.07;
        book4.y = y2 + var336;
        if (this.cd.fastCheck.exists(-2141192192)) {
            var book5: HSprite = this.book;
            var var353: Float = book5.x + Math.random() * (Std.random(2) * 2 - 1);
            book5.posChanged = true;
            book5.x = var353;
            var book6: HSprite = this.book;
            var var368: Float = book6.y + Math.random() * 2.0 * (Std.random(2) * 2 - 1);
            book6.posChanged = true;
            book6.y = var368;
        }
        var book7: HSprite = this.book;
        book7.posChanged = true;
        book7.scaleX = this.spr.scaleX;
        var book8: HSprite = this.book;
        book8.posChanged = true;
        book8.scaleY = this.spr.scaleY;
        var book9: HSprite = this.book;
        book9.posChanged = true;
        book9.rotation = this.spr.rotation;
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
                var var81: LevelMap;
                if (this._level == null) {
                    var81 = null;
                } else {
                    var81 = this._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var var83: Int;
                var83 = this.cy + 1;
                var var106: LevelMap;
                var var108: Int;
                var var109: Int;
                if (cx2 < 0 || cx2 >= var81.wid || var83 < 0 || var83 >= var81.hei || var81.collisions[cx2 + var83 * var81.wid] & 1 != 0) {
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
                                var106 = null;
                            } else {
                                var106 = this._level.map;
                            }
                            var108 = this.cx;
                            var109 = this.cy;
                            var19 = var108 >= 0 && var108 < var106.wid && var109 >= 0 && var109 < var106.hei && var106.collisions[var108 + var109 * var106.wid] & 512 != 0;
                        } else {
                            var19 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var106 = null;
                        } else {
                            var106 = this._level.map;
                        }
                        var108 = this.cx;
                        var109 = this.cy;
                        var19 = var108 >= 0 && var108 < var106.wid && var109 >= 0 && var109 < var106.hei && var106.collisions[var108 + var109 * var106.wid] & 512 != 0;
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
            var var161: Bool;
            if (this.atk.getTouchingAreaFor(this.aTarget) != null) {
                var aTarget2: Entity;
                aTarget2 = this.aTarget;
                var var32: Bool;
                if (!Std.is(aTarget2, en.inter.Door) && !Std.is(aTarget2, en.active.EtheralDoorSocle)) {
                    var32 = false;
                } else {
                    var var129: LevelMap;
                    if (this._level == null) {
                        var129 = null;
                    } else {
                        var129 = this._level.map;
                    }
                    var cx3: Int;
                    cx3 = aTarget2.cx;
                    var cy2: Int;
                    cy2 = aTarget2.cy;
                    var32 = cx3 < 0 || cx3 >= var129.wid || cy2 < 0 || cy2 >= var129.hei || var129.collisions[cx3 + cy2 * var129.wid] & 1 != 0;
                }
                if (var32) {
                    var161 = super.sightCheckCase(aTarget2.cx - 1, aTarget2.cy, false, null) || super.sightCheckCase(aTarget2.cx + 1, aTarget2.cy, false, null);
                } else {
                    var var170: Int;
                    var170 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var var181: Int;
                    var181 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var var190: Int;
                    var190 = Std.int((aTarget2.cx + aTarget2.xr) * 24.0 / 24.0);
                    var var201: Int;
                    var201 = Std.int(((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5) / 24.0);
                    if (null != null) {
                        var var202: Int;
                        var202 = var170;
                        var var203: Int;
                        var203 = var181;
                        var var204: Int;
                        var204 = var190;
                        var var40: Int;
                        var40 = var201;
                        var var206: LevelMap;
                        if (this._level == null) {
                            var206 = null;
                        } else {
                            var206 = this._level.map;
                        }
                        var var239: LevelMap;
                        var var45: Bool;
                        if (var170 >= 0 && var170 < var206.wid && var181 >= 0 && var181 < var206.hei) {
                            if (var170 < 0 || var170 >= var206.wid || var181 < 0 || var181 >= var206.hei || var206.collisions[var170 + var181 * var206.wid] & 1 != 0 && var206.collisions[var170 + var181 * var206.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var239 = null;
                                    } else {
                                        var239 = this._level.map;
                                    }
                                    if (var170 >= 0 && var170 < var239.wid && var181 >= 0 && var181 < var239.hei) {
                                        if (var239.collisions[var170 + var181 * var239.wid] & 8 != 0) {
                                            if (var170 < 0 || var170 >= var239.wid || var181 + 1 < 0 || var181 + 1 >= var239.hei || var239.collisions[var170 + (var181 + 1) * var239.wid] & 1 != 0) {
                                                var45 = var170 >= 0 && var170 < var239.wid && var181 - 1 >= 0 && var181 - 1 < var239.hei && var239.collisions[var170 + (var181 - 1) * var239.wid] & 512 != 0;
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
                                if (this._level == null) {
                                    var239 = null;
                                } else {
                                    var239 = this._level.map;
                                }
                                if (var170 >= 0 && var170 < var239.wid && var181 >= 0 && var181 < var239.hei) {
                                    if (var239.collisions[var170 + var181 * var239.wid] & 8 != 0) {
                                        if (var170 < 0 || var170 >= var239.wid || var181 + 1 < 0 || var181 + 1 >= var239.hei || var239.collisions[var170 + (var181 + 1) * var239.wid] & 1 != 0) {
                                            var45 = var170 >= 0 && var170 < var239.wid && var181 - 1 >= 0 && var181 - 1 < var239.hei && var239.collisions[var170 + (var181 - 1) * var239.wid] & 512 != 0;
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
                        var var48: Bool;
                        if (!var45) {
                            var var293: LevelMap;
                            if (this._level == null) {
                                var293 = null;
                            } else {
                                var293 = this._level.map;
                            }
                            var var295: Int;
                            var295 = cast(null, Int);
                            var var298: Int;
                            var298 = var170 + var181 * var293.wid;
                            if (var298 >= var293.fastSpots.length) {
                                var48 = false;
                            } else {
                                var var49: SpotFlags;
                                var49 = var293.fastSpots[var298];
                                if (var49 != null) {
                                    var var303: Int;
                                    if (var295 > 31) {
                                        var303 = var49.high;
                                    } else {
                                        var303 = var49.low;
                                    }
                                    var48 = var303 & 1 << var295 != 0;
                                } else {
                                    var48 = false;
                                }
                            }
                        } else {
                            var48 = true;
                        }
                        var var419: Bool;
                        if (var48) {
                            var var309: LevelMap;
                            if (this._level == null) {
                                var309 = null;
                            } else {
                                var309 = this._level.map;
                            }
                            var var21: LevelMap;
                            var var51: Bool;
                            if (var190 >= 0 && var190 < var309.wid && var201 >= 0 && var201 < var309.hei) {
                                if (var190 < 0 || var190 >= var309.wid || var201 < 0 || var201 >= var309.hei || var309.collisions[var190 + var201 * var309.wid] & 1 != 0 && var309.collisions[var190 + var201 * var309.wid] & 4 == 0) {
                                    if (false) {
                                        if (this._level == null) {
                                            var21 = null;
                                        } else {
                                            var21 = this._level.map;
                                        }
                                        if (var190 >= 0 && var190 < var21.wid && var201 >= 0 && var201 < var21.hei) {
                                            if (var21.collisions[var190 + var201 * var21.wid] & 8 != 0) {
                                                if (var190 < 0 || var190 >= var21.wid || var201 + 1 < 0 || var201 + 1 >= var21.hei || var21.collisions[var190 + (var201 + 1) * var21.wid] & 1 != 0) {
                                                    var51 = var190 >= 0 && var190 < var21.wid && var201 - 1 >= 0 && var201 - 1 < var21.hei && var21.collisions[var190 + (var201 - 1) * var21.wid] & 512 != 0;
                                                } else {
                                                    var51 = true;
                                                }
                                            } else {
                                                var51 = false;
                                            }
                                        } else {
                                            var51 = false;
                                        }
                                    } else {
                                        var51 = false;
                                    }
                                } else {
                                    var51 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var21 = null;
                                    } else {
                                        var21 = this._level.map;
                                    }
                                    if (var190 >= 0 && var190 < var21.wid && var201 >= 0 && var201 < var21.hei) {
                                        if (var21.collisions[var190 + var201 * var21.wid] & 8 != 0) {
                                            if (var190 < 0 || var190 >= var21.wid || var201 + 1 < 0 || var201 + 1 >= var21.hei || var21.collisions[var190 + (var201 + 1) * var21.wid] & 1 != 0) {
                                                var51 = var190 >= 0 && var190 < var21.wid && var201 - 1 >= 0 && var201 - 1 < var21.hei && var21.collisions[var190 + (var201 - 1) * var21.wid] & 512 != 0;
                                            } else {
                                                var51 = true;
                                            }
                                        } else {
                                            var51 = false;
                                        }
                                    } else {
                                        var51 = false;
                                    }
                                } else {
                                    var51 = false;
                                }
                            }
                            var var52: Bool;
                            if (!var51) {
                                var var400: LevelMap;
                                if (this._level == null) {
                                    var400 = null;
                                } else {
                                    var400 = this._level.map;
                                }
                                var var402: Int;
                                var402 = cast(null, Int);
                                var var405: Int;
                                var405 = var190 + var201 * var400.wid;
                                if (var405 >= var400.fastSpots.length) {
                                    var52 = false;
                                } else {
                                    var var410: SpotFlags;
                                    var410 = var400.fastSpots[var405];
                                    if (var410 != null) {
                                        var var414: Int;
                                        if (var402 > 31) {
                                            var414 = var410.high;
                                        } else {
                                            var414 = var410.low;
                                        }
                                        var52 = var414 & 1 << var402 != 0;
                                    } else {
                                        var52 = false;
                                    }
                                }
                            } else {
                                var52 = true;
                            }
                            var419 = !var52;
                        } else {
                            var419 = true;
                        }
                        if (var419) {
                            var161 = false;
                        } else {
                            var var422: Int;
                            var422 = var201 - var181;
                            var var423: Int;
                            var423 = var190 - var170;
                            var var425: Int;
                            var425 = (var422 < 0 ? -var422 : var422);
                            var var427: Int;
                            var427 = (var423 < 0 ? -var423 : var423);
                            var var428: Bool;
                            var428 = var425 > var427;
                            if (var425 > var427) {
                                var202 = var181;
                                var203 = var170;
                                var204 = var201;
                                var40 = var190;
                            }
                            if (var204 < var202) {
                                var var429: Int;
                                var429 = var202;
                                var202 = var204;
                                var204 = var429;
                                var var430: Int;
                                var430 = var203;
                                var203 = var40;
                                var40 = var430;
                            }
                            var var431: Int;
                            var431 = var204 - var202;
                            var var432: Int;
                            var432 = var40 - var203;
                            var var434: Int;
                            var434 = Math.floor((var40 - var203 < 0 ? -var432 : var432));
                            var var438: Int;
                            var438 = Math.floor(var431 / 2.0);
                            var var56: Int;
                            var56 = var203;
                            var var57: Int;
                            var57 = (var203 < var40 ? 1 : -1);
                            var var439: Bool;
                            var439 = true;
                            if (var428) {
                                var var59: Int;
                                var59 = var204 + 1;
                                for (var440 in var202...var59) {
                                    var var442: LevelMap;
                                    if (this._level == null) {
                                        var442 = null;
                                    } else {
                                        var442 = this._level.map;
                                    }
                                    var var475: LevelMap;
                                    var var65: Bool;
                                    if (var56 >= 0 && var56 < var442.wid && var440 >= 0 && var440 < var442.hei) {
                                        var var461: Bool;
                                        if (var56 >= 0 && var56 < var442.wid && var440 >= 0 && var440 < var442.hei) {
                                            var wid2: Int;
                                            wid2 = var442.wid;
                                            var461 = var442.collisions[var56 + var440 * var442.wid] & 1 != 0;
                                        } else {
                                            var461 = true;
                                        }
                                        if (var461) {
                                            var wid3: Int;
                                            wid3 = var442.wid;
                                            if (var442.collisions[var56 + var440 * var442.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var475 = null;
                                                    } else {
                                                        var475 = this._level.map;
                                                    }
                                                    if (var56 >= 0 && var56 < var475.wid && var440 >= 0 && var440 < var475.hei) {
                                                        if (var475.collisions[var56 + var440 * var475.wid] & 8 != 0) {
                                                            if (var56 < 0 || var56 >= var475.wid || var440 + 1 < 0 || var440 + 1 >= var475.hei || var475.collisions[var56 + (var440 + 1) * var475.wid] & 1 != 0) {
                                                                var65 = var56 >= 0 && var56 < var475.wid && var440 - 1 >= 0 && var440 - 1 < var475.hei && var475.collisions[var56 + (var440 - 1) * var475.wid] & 512 != 0;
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
                                                var475 = null;
                                            } else {
                                                var475 = this._level.map;
                                            }
                                            if (var56 >= 0 && var56 < var475.wid && var440 >= 0 && var440 < var475.hei) {
                                                if (var475.collisions[var56 + var440 * var475.wid] & 8 != 0) {
                                                    if (var56 < 0 || var56 >= var475.wid || var440 + 1 < 0 || var440 + 1 >= var475.hei || var475.collisions[var56 + (var440 + 1) * var475.wid] & 1 != 0) {
                                                        var65 = var56 >= 0 && var56 < var475.wid && var440 - 1 >= 0 && var440 - 1 < var475.hei && var475.collisions[var56 + (var440 - 1) * var475.wid] & 512 != 0;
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
                                    var var67: Bool;
                                    if (!var65) {
                                        var var529: LevelMap;
                                        if (this._level == null) {
                                            var529 = null;
                                        } else {
                                            var529 = this._level.map;
                                        }
                                        var var531: Int;
                                        var531 = cast(null, Int);
                                        var wid4: Int;
                                        wid4 = var529.wid;
                                        var var534: Int;
                                        var534 = var56 + var440 * var529.wid;
                                        if (var534 >= var529.fastSpots.length) {
                                            var67 = false;
                                        } else {
                                            var fastSpots2: Array<SpotFlags>;
                                            fastSpots2 = cast var529.fastSpots;
                                            var var539: SpotFlags;
                                            var539 = var529.fastSpots[var534];
                                            if (var539 != null) {
                                                var var543: Int;
                                                if (var531 > 31) {
                                                    var543 = var539.high;
                                                } else {
                                                    var543 = var539.low;
                                                }
                                                var67 = var543 & 1 << var531 != 0;
                                            } else {
                                                var67 = false;
                                            }
                                        }
                                    } else {
                                        var67 = true;
                                    }
                                    if (!var67) {
                                        var439 = false;
                                        break;
                                    }
                                    var var549: Int;
                                    var549 = var438 - var434;
                                    var438 = var549;
                                    if (var549 < 0) {
                                        var56 += var57;
                                        var438 += var431;
                                    }
                                }
                            } else {
                                var var555: Int;
                                var555 = var204 + 1;
                                for (var556 in var202...var555) {
                                    var var558: LevelMap;
                                    if (this._level == null) {
                                        var558 = null;
                                    } else {
                                        var558 = this._level.map;
                                    }
                                    var var594: LevelMap;
                                    var var649: Bool;
                                    if (var556 >= 0 && var556 < var558.wid && var56 >= 0 && var56 < var558.hei) {
                                        var var580: Bool;
                                        if (var556 >= 0 && var556 < var558.wid && var56 >= 0 && var56 < var558.hei) {
                                            var wid5: Int;
                                            wid5 = var558.wid;
                                            var580 = var558.collisions[var556 + var56 * var558.wid] & 1 != 0;
                                        } else {
                                            var580 = true;
                                        }
                                        if (var580) {
                                            var wid6: Int;
                                            wid6 = var558.wid;
                                            if (var558.collisions[var556 + var56 * var558.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var594 = null;
                                                    } else {
                                                        var594 = this._level.map;
                                                    }
                                                    if (var556 >= 0 && var556 < var594.wid && var56 >= 0 && var56 < var594.hei) {
                                                        if (var594.collisions[var556 + var56 * var594.wid] & 8 != 0) {
                                                            if (var556 < 0 || var556 >= var594.wid || var56 + 1 < 0 || var56 + 1 >= var594.hei || var594.collisions[var556 + (var56 + 1) * var594.wid] & 1 != 0) {
                                                                var649 = var556 >= 0 && var556 < var594.wid && var56 - 1 >= 0 && var56 - 1 < var594.hei && var594.collisions[var556 + (var56 - 1) * var594.wid] & 512 != 0;
                                                            } else {
                                                                var649 = true;
                                                            }
                                                        } else {
                                                            var649 = false;
                                                        }
                                                    } else {
                                                        var649 = false;
                                                    }
                                                } else {
                                                    var649 = false;
                                                }
                                            } else {
                                                var649 = true;
                                            }
                                        } else {
                                            var649 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var594 = null;
                                            } else {
                                                var594 = this._level.map;
                                            }
                                            if (var556 >= 0 && var556 < var594.wid && var56 >= 0 && var56 < var594.hei) {
                                                if (var594.collisions[var556 + var56 * var594.wid] & 8 != 0) {
                                                    if (var556 < 0 || var556 >= var594.wid || var56 + 1 < 0 || var56 + 1 >= var594.hei || var594.collisions[var556 + (var56 + 1) * var594.wid] & 1 != 0) {
                                                        var649 = var556 >= 0 && var556 < var594.wid && var56 - 1 >= 0 && var56 - 1 < var594.hei && var594.collisions[var556 + (var56 - 1) * var594.wid] & 512 != 0;
                                                    } else {
                                                        var649 = true;
                                                    }
                                                } else {
                                                    var649 = false;
                                                }
                                            } else {
                                                var649 = false;
                                            }
                                        } else {
                                            var649 = false;
                                        }
                                    }
                                    var var659: Bool;
                                    if (!var649) {
                                        var var651: LevelMap;
                                        if (this._level == null) {
                                            var651 = null;
                                        } else {
                                            var651 = this._level.map;
                                        }
                                        var var653: Int;
                                        var653 = cast(null, Int);
                                        var wid7: Int;
                                        wid7 = var651.wid;
                                        var var656: Int;
                                        var656 = var556 + var56 * var651.wid;
                                        if (var656 >= var651.fastSpots.length) {
                                            var659 = false;
                                        } else {
                                            var fastSpots3: Array<SpotFlags>;
                                            fastSpots3 = cast var651.fastSpots;
                                            var var662: SpotFlags;
                                            var662 = var651.fastSpots[var656];
                                            if (var662 != null) {
                                                var var666: Int;
                                                if (var653 > 31) {
                                                    var666 = var662.high;
                                                } else {
                                                    var666 = var662.low;
                                                }
                                                var659 = var666 & 1 << var653 != 0;
                                            } else {
                                                var659 = false;
                                            }
                                        }
                                    } else {
                                        var659 = true;
                                    }
                                    if (!var659) {
                                        var439 = false;
                                        break;
                                    }
                                    var var672: Int;
                                    var672 = var438 - var434;
                                    var438 = var672;
                                    if (var672 < 0) {
                                        var56 += var57;
                                        var438 += var431;
                                    }
                                }
                            }
                            var161 = var439;
                        }
                    } else {
                        var var676: Int;
                        var676 = var170;
                        var var677: Int;
                        var677 = var181;
                        var var678: Int;
                        var678 = var190;
                        var var679: Int;
                        var679 = var201;
                        var var68: ((Int, Int) -> Bool);
                        if (false) {
                            var68 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var68 = this.isPositionEmpty;
                        }
                        if (var68(var170, var181) && var68(var190, var201)) {
                            var var683: Int;
                            var683 = var201 - var181;
                            var var684: Int;
                            var684 = var190 - var170;
                            var var686: Int;
                            var686 = (var683 < 0 ? -var683 : var683);
                            var var688: Int;
                            var688 = (var684 < 0 ? -var684 : var684);
                            var var689: Bool;
                            var689 = var686 > var688;
                            if (var686 > var688) {
                                var676 = var181;
                                var677 = var170;
                                var678 = var201;
                                var679 = var190;
                            }
                            if (var678 < var676) {
                                var var690: Int;
                                var690 = var676;
                                var676 = var678;
                                var678 = var690;
                                var var691: Int;
                                var691 = var677;
                                var677 = var679;
                                var679 = var691;
                            }
                            var var692: Int;
                            var692 = var678 - var676;
                            var var693: Int;
                            var693 = var679 - var677;
                            var var697: Int;
                            var697 = Math.floor((var679 - var677 < 0 ? -var693 : var693));
                            var var701: Int;
                            var701 = Math.floor(var692 / 2.0);
                            var var702: Int;
                            var702 = var677;
                            var var703: Int;
                            var703 = (var677 < var679 ? 1 : -1);
                            var var704: Bool;
                            var704 = true;
                            if (var689) {
                                var var707: Int;
                                var707 = var678 + 1;
                                for (var708 in var676...var707) {
                                    if (!var68(var702, var708)) {
                                        var704 = false;
                                        break;
                                    }
                                    var var711: Int;
                                    var711 = var701 - var697;
                                    var701 = var711;
                                    if (var711 < 0) {
                                        var702 += var703;
                                        var701 += var692;
                                    }
                                }
                            } else {
                                var var717: Int;
                                var717 = var678 + 1;
                                for (var718 in var676...var717) {
                                    if (!var68(var718, var702)) {
                                        var704 = false;
                                        break;
                                    }
                                    var var721: Int;
                                    var721 = var701 - var697;
                                    var701 = var721;
                                    if (var721 < 0) {
                                        var702 += var703;
                                        var701 += var692;
                                    }
                                }
                            }
                            var161 = var704;
                        } else {
                            var161 = false;
                        }
                    }
                }
            } else {
                var161 = false;
            }
            if (var161) {
                var aTarget3: Entity;
                aTarget3 = this.aTarget;
                var var728: Float;
                if (aTarget3 == null) {
                    var728 = 99999.0;
                } else {
                    var var730: Float;
                    if (aTarget3 == null) {
                        var730 = 99999.0;
                    } else {
                        var var740: Float;
                        var740 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                        var var753: Float;
                        var753 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                        var730 = var740 * var740 + var753 * var753;
                    }
                    var728 = Math.sqrt(var730);
                }
                if (cast(this.blinkInfos.props.range, Int) >= var728) {
                    if (this.move.hasTarget()) {
                        this.move.stop();
                    }
                    var var777: Entity;
                    var var779: Float;
                    var var781: Float;
                    var var791: Float;
                    var var805: Float;
                    var var813: Bool;
                    var var814: Entity;
                    var var815: Int;
                    var var829: Float;
                    var var833: Float;
                    var var837: Int;
                    var var838: Platform;
                    var var846: Float;
                    var var855: Bool;
                    if (this.blink.isReady()) {
                        if (this.affects[9].length <= 0) {
                            this.blink.prepare(null);
                        } else {
                            if (this.dodge.isReady()) {
                                var777 = this.aTarget;
                                if (var777 == null) {
                                    var779 = 99999.0;
                                } else {
                                    if (var777 == null) {
                                        var781 = 99999.0;
                                    } else {
                                        var791 = this.cx + this.xr - (var777.cx + var777.xr);
                                        var805 = this.cy + this.yr - 0.020833333333333332 * this.hei - (var777.cy + var777.yr - 0.020833333333333332 * var777.hei);
                                        var781 = var791 * var791 + var805 * var805;
                                    }
                                    var779 = Math.sqrt(var781);
                                }
                                var813 = var779 <= cast(this.dodgeInfos.props.triggerDistance, Float);
                            } else {
                                var813 = false;
                            }
                            if (var813) {
                                var814 = this.aTarget;
                                if (var814 == null) {
                                    var815 = this.dir;
                                } else {
                                    var815 = ((var814.cx + var814.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                }
                                if (super.get_pf() == null) {
                                    var829 = 0.0;
                                } else {
                                    var833 = this.cx + this.xr;
                                    if (-var815 == -1) {
                                        var837 = super.get_pf().left;
                                    } else {
                                        var838 = super.get_pf();
                                        var837 = var838.left + var838.wid - 1 + 1;
                                    }
                                    var846 = var833 - var837;
                                    var829 = (var846 < 0.0 ? -var846 : var846);
                                }
                                var855 = var829 >= cast(this.dodgeInfos.props.triggerDistance, Float) - 1.0;
                            } else {
                                var855 = false;
                            }
                            if (var855 && super.lookAtDelayed(this.aTarget)) {
                                this.dodge.prepare(null);
                            }
                        }
                    } else {
                        if (this.dodge.isReady()) {
                            var777 = this.aTarget;
                            if (var777 == null) {
                                var779 = 99999.0;
                            } else {
                                if (var777 == null) {
                                    var781 = 99999.0;
                                } else {
                                    var791 = this.cx + this.xr - (var777.cx + var777.xr);
                                    var805 = this.cy + this.yr - 0.020833333333333332 * this.hei - (var777.cy + var777.yr - 0.020833333333333332 * var777.hei);
                                    var781 = var791 * var791 + var805 * var805;
                                }
                                var779 = Math.sqrt(var781);
                            }
                            var813 = var779 <= cast(this.dodgeInfos.props.triggerDistance, Float);
                        } else {
                            var813 = false;
                        }
                        if (var813) {
                            var814 = this.aTarget;
                            if (var814 == null) {
                                var815 = this.dir;
                            } else {
                                var815 = ((var814.cx + var814.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                            }
                            if (super.get_pf() == null) {
                                var829 = 0.0;
                            } else {
                                var833 = this.cx + this.xr;
                                if (-var815 == -1) {
                                    var837 = super.get_pf().left;
                                } else {
                                    var838 = super.get_pf();
                                    var837 = var838.left + var838.wid - 1 + 1;
                                }
                                var846 = var833 - var837;
                                var829 = (var846 < 0.0 ? -var846 : var846);
                            }
                            var855 = var829 >= cast(this.dodgeInfos.props.triggerDistance, Float) - 1.0;
                        } else {
                            var855 = false;
                        }
                        if (var855 && super.lookAtDelayed(this.aTarget)) {
                            this.dodge.prepare(null);
                        }
                    }
                } else {
                    this.move.stop();
                }
            } else {
                if (super.lookAtDelayed(this.aTarget)) {
                    var var868: Float;
                    var868 = this.cx - this.aTarget.cx;
                    var var908: Bool;
                    if ((var868 < 0.0 ? -var868 : var868) >= 6.0) {
                        var aTarget4: Entity;
                        aTarget4 = this.aTarget;
                        var var873: Int;
                        if (aTarget4 == null) {
                            var873 = this.dir;
                        } else {
                            var873 = ((aTarget4.cx + aTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                        var var888: Float;
                        if (super.get_pf() == null) {
                            var888 = 0.0;
                        } else {
                            var var892: Float;
                            var892 = this.cx + this.xr;
                            var var895: Int;
                            if (var873 == -1) {
                                var895 = super.get_pf().left;
                            } else {
                                var pf: Platform;
                                pf = super.get_pf();
                                var895 = pf.left + pf.wid - 1 + 1;
                            }
                            var var904: Float;
                            var904 = var892 - var895;
                            var888 = (var904 < 0.0 ? -var904 : var904);
                        }
                        var908 = var888 > 1.0;
                    } else {
                        var908 = false;
                    }
                    if (var908) {
                        var aTarget5: Entity;
                        aTarget5 = this.aTarget;
                        var move2: tool.AutoMove;
                        move2 = this.move;
                        var cx4: Int;
                        cx4 = this.cx;
                        var var912: Int;
                        if (aTarget5 == null) {
                            var912 = this.dir;
                        } else {
                            var912 = ((aTarget5.cx + aTarget5.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                        move2.goto(cx4 + var912, this.cy);
                    } else {
                        this.move.stop();
                    }
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(-2143289344)) {
            super.disableRepellingForS(0.1, true);
            super.cancelVelocities();
            this.dx = (this.cx < this.blinkTcx ? 1 : -1) * cast(this.blinkInfos.props.speed, Float);
            if (this.cx == this.blinkTcx) {
                if (this.aTarget != null) {
                    super.lookAt(this.aTarget);
                }
                this.xr = 0.5;
                super.cancelVelocities();
                super.lockAiS(this.blinkInfos.lockAiAfter);
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._unsetK(-2143289344);
                this.spr.get_anim().stopWithStateAnims();
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.DeathMage.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.DeathMage.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var blinkTcx2: Int = this.blinkTcx;
        if (blinkTcx2 >= 0 && blinkTcx2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = blinkTcx2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), blinkTcx2);
            @:privateAccess out4.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("blinkTcx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.DeathMage.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.blinkTcx = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var var8: Int = __ctx.input.get(__ctx.inPos++);
        if (var8 == 128) {
            var8 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.blinkTcx = var8;
    }
}
