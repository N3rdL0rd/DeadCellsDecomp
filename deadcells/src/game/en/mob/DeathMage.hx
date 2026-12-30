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
                if ((var26.hasColl(arg0Cx, var28)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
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
                if ((var26.hasColl(arg0Cx, var28)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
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
                if ((var25.hasColl(arg0Cx, var27)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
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
        var hSprite: HSprite = new HSprite(get3, "idle", var156);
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
        var var176: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        book2.x = var176;
        book2.posChanged = true;
        var var184: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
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
        atk.playChargeSfx(null, null);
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
        atk.playReleaseSfx(null, null);
        this.createSkull(this.dir);
        this.createSkull(-this.dir);
        this._level.fx.deathMageInvoke(this.book.x, this.book.y - 24.0, 3629000);
        this.cd._setF(-2136997888, 0.7 * this.cd.baseFps, false);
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
            var var56: Float = (this.cx + this.xr) * 24.0;
            var51 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var56 ? -1 : 1);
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
                var var113Local = var98 - var103;
                var92 = (var113Local < 0.0 ? -var113Local : var113Local);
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
        s.playChargeSfx(null, null);
        return;
    };
        s.dynOnAttackAnim = () -> {
        var loop2: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        s.playReleaseSfx(null, null);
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
        s1.playChargeSfx(null, null);
        return;
    };
        s1.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        s1.playReleaseSfx(null, null);
        return;
    };
        s1.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 3569090); };
        s1.dynOnExecute = (inf) -> {
        var var5: Int;
        var var51: Int;
        var var95: Int;
        var pf: Platform;
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            var5 = this.dir;
        } else {
            var rtCenter = (this.cx + this.xr) * 24.0;
            var5 = ((aTarget2.cx + aTarget2.xr) * 24.0 < rtCenter ? -1 : 1);
        }
        var var41: Int = (var5 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var41) {
            this.onDirChange(var41);
        }
        this.dir = var41;
        {
            var aTarget3: Entity = this.aTarget;
            var var6 = cast(inf2.props.bump, Float) * -(aTarget3 == null ? this.dir : ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var life2: Int = this.life;
            if (life2 > 0) {
                var destroyed2: Bool = this.destroyed;
                if (!destroyed2) {
                    var var72 = (var6 > 0.0 ? 1 : -1);
                    var var86: Float;
                    var var83 = 0.5 + (this.dx + this.bdx + (var6 < 0.0 ? -var6 : var6)) * 5.0;
                    if (this.get_pf() == null) {
                        var86 = 0.0;
                    } else {
                        var var92 = this.cx + this.xr;
                        if (var72 == -1) {
                            var95 = this.get_pf().left;
                        } else {
                            pf = this.get_pf();
                            var95 = pf.left + pf.wid - 1 + 1;
                        }
                        var var103Local = var92 - var95;
                        var86 = (var103Local < 0.0 ? -var103Local : var103Local);
                    }
                    if (var83 < var86) {
                        this.bump(var6, 0.0, true);
                    }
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
        var sprFrame: Int = this.spr.frame;
        if (sprGroupName != null && sprFrame >= 0 && bookLib.groups.exists(sprGroupName) && sprFrame < (bookLib.groups.get(sprGroupName) : LibGroup).frames.length) {
            this.book.set(null, this.spr.groupName, this.spr.frame);
        } else {
            ui.Console.ME.logError('DeathMage book has no frame ${this.spr.groupName}#${this.spr.frame}');
        }
        var book3: HSprite = this.book;
        var x2: Float = book3.x;
        var targetX: Float = this.cd.fastCheck.exists(-2136997888) ? this.book.x : (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) + this.dir * 25 + Math.cos(pr.Game.ME.ftime * 0.11) * 7.0;
        book3.posChanged = true;
        book3.x = x2 + (targetX - this.book.x) * 0.07;
        var book4: HSprite = this.book;
        var y2: Float = book4.y;
        var targetY: Float = this.cd.fastCheck.exists(-2136997888) ? this.book.y : (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) + Math.sin(pr.Game.ME.ftime * 0.17 + this.__uid) * 4.0;
        book4.posChanged = true;
        book4.y = y2 + (targetY - this.book.y) * 0.07;
        if (this.cd.fastCheck.exists(-2141192192)) {
            var book5: HSprite = this.book;
            var nx: Float = book5.x + Math.random() * (Std.random(2) * 2 - 1);
            book5.posChanged = true;
            book5.x = nx;
            var book6: HSprite = this.book;
            var ny: Float = book6.y + Math.random() * 2.0 * (Std.random(2) * 2 - 1);
            book6.posChanged = true;
            book6.y = ny;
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
        var var19: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (!var19) {
            return;
        }
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
        } else {
            var var161: Bool;
            if (this.atk.getTouchingAreaFor(this.aTarget) != null) {
                var aTarget2: Entity = this.aTarget;
                var var32: Bool;
                var tr0_rtFlag0:Bool = false;
                var tr0_rtLimit0:Null<Int> = null;
                var tr0_rtOwner0:Entity = this;
                var tr0_var13: Bool;
                if (Std.is(aTarget2, en.inter.Door) || Std.is(aTarget2, en.active.EtheralDoorSocle)) {
                    var tr0_var9: level.LevelMap;
                    if (this._level == null) {
                        tr0_var9 = null;
                    } else {
                        tr0_var9 = this._level.map;
                    }
                    var tr0_eCx: Int = aTarget2.cx;
                    var tr0_eCy: Int = aTarget2.cy;
                    tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    tr0_var13 = false;
                }
                if (tr0_var13) {
                    var161 = super.sightCheckCase(aTarget2.cx - 1, aTarget2.cy, (null : Null<Int>)) || super.sightCheckCase(aTarget2.cx + 1, aTarget2.cy, (null : Null<Int>));
                } else {
                    var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var tr0_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var tr0_var115: Int = Std.int((aTarget2.cx + aTarget2.xr) * 24.0 / 24.0);
                    var tr0_var126: Int = Std.int(((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5) / 24.0);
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
                            if (tr0_rtFlag0) {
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
                                if (tr0_rtFlag0) {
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
                            var161 = false;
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
                                        if (tr0_rtFlag0) {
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
                                        if (tr0_rtFlag0) {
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
                            var161 = tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = tr0_var95;
                        var tr0_var599: Int = tr0_var106;
                        var tr0_var600: Int = tr0_var115;
                        var tr0_var601: Int = tr0_var126;
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                            var161 = false;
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
                            var161 = tr0_var626;
                        }
                    }
                }
            } else {
                var161 = false;
            }
            if (var161) {
                var aTarget3: Entity = this.aTarget;
                var var728: Float;
                if (aTarget3 == null) {
                    var728 = 99999.0;
                } else {
                    var var730: Float;
                    if (aTarget3 == null) {
                        var730 = 99999.0;
                    } else {
                        var ctlHalf = 0.020833333333333332;
                        var var740: Float = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                        var var753: Float = this.cy + this.yr - ctlHalf * this.hei - (aTarget3.cy + aTarget3.yr - ctlHalf * aTarget3.hei);
                        var730 = var740 * var740 + var753 * var753;
                    }
                    var728 = Math.sqrt(var730);
                }
                if (cast(this.blinkInfos.props.range, Int) >= var728) {
                    if (this.move.hasTarget()) {
                        this.move.stop();
                    }
                    var var779: Float;
                    var var781: Float;
                    var var813: Bool;
                    var var829: Float;
                    var var837: Int;
                    var var855: Bool;
                    if (this.blink.isReady() && this.affects[9].length <= 0) {
                            this.blink.prepare(null);
                        } else {
                            if (this.dodge.isReady()) {
                                var var777 = this.aTarget;
                                if (var777 == null) {
                                    var779 = 99999.0;
                                } else {
                                    if (var777 == null) {
                                        var781 = 99999.0;
                                    } else {
                                        var ctlHalf = 0.020833333333333332;
                                        var var791 = this.cx + this.xr - (var777.cx + var777.xr);
                                        var var805 = this.cy + this.yr - ctlHalf * this.hei - (var777.cy + var777.yr - ctlHalf * var777.hei);
                                        var781 = var791 * var791 + var805 * var805;
                                    }
                                    var779 = Math.sqrt(var781);
                                }
                                var813 = var779 <= cast(this.dodgeInfos.props.triggerDistance, Float);
                            } else {
                                var813 = false;
                            }
                            if (var813) {
                                var var814 = this.aTarget;
                    var var815 = (var814 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (var814.cx + var814.xr) * 24.0 ? -1 : 1));
                                if (super.get_pf() == null) {
                                    var829 = 0.0;
                                } else {
                                    var var833 = this.cx + this.xr;
                                    if (-var815 == -1) {
                                        var837 = super.get_pf().left;
                                    } else {
                                        var var838 = super.get_pf();
                                        var837 = var838.left + var838.wid - 1 + 1;
                                    }
                                    var var846 = var833 - var837;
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
                    var var868: Float = this.cx - this.aTarget.cx;
                    var var908: Bool;
                    if ((var868 < 0.0 ? -var868 : var868) >= 6.0) {
                        var aTarget4: Entity = this.aTarget;
                        var var873: Int = (aTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1));
                        var var888: Float;
                        if (super.get_pf() == null) {
                            var888 = 0.0;
                        } else {
                            var var892: Float = this.cx + this.xr;
                            var var895: Int;
                            if (var873 == -1) {
                                var895 = super.get_pf().left;
                            } else {
                                var pf: Platform = super.get_pf();
                                var895 = pf.left + pf.wid - 1 + 1;
                            }
                            var var904: Float = var892 - var895;
                            var888 = (var904 < 0.0 ? -var904 : var904);
                        }
                        var908 = var888 > 1.0;
                    } else {
                        var908 = false;
                    }
                    if (var908) {
                        var aTarget5: Entity = this.aTarget;
                        var move2: tool.AutoMove = this.move;
                        move2.goto(this.cx + (aTarget5 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget5.cx + aTarget5.xr) * 24.0 ? -1 : 1)), this.cy);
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
