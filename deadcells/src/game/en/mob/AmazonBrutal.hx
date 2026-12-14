// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Platform;
import level.Room;
import libs.data.GetText;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBatch;

enum __ClosureCtx_12019 {
    Ctx(arg0: en.mob.AmazonBrutal, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; });
}

enum __ClosureCtx_12022 {
    Ctx(arg0: en.mob.AmazonBrutal, arg1: tool.skill.OldMobSkill, arg2: Array<Dynamic>);
}

enum __ClosureCtx_12032 {
    Ctx(arg0: en.mob.AmazonBrutal, arg1: OldSkill);
}

enum __ClosureCtx_12043 {
    Ctx(arg0: GameCinematic, arg1: en.mob.AmazonBrutal);
}

class AmazonBrutal extends en.mob.AmazonBase {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.AmazonBrutal);
    public static var __eclids: Array<Int> = [38651, 31269, 32068, 38538];

    public var tryToPreventDeathBool: Bool;
    public var forcedTp: Bool;
    public var earlyDashPhase: Bool;
    public var skillsPattern: Array<String>;
    public var targetWall: { var cx: Int; var cy: Int; var h: Int; };
    public var targetWallPos: { var x: Int; var y: Int; };
    public var cineTargetWallPos: { var x: Int; var y: Int; };
    public var lastWall: { var cx: Int; var cy: Int; var h: Int; };
    public var walking: Bool;
    public var wallSide: String;
    public var spotInBossRoom: tool.CPoint;
    public var infTeleport: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var hitCountOnDash: Int;
    public var stoppedDashFromFrost: Bool;
    public var brutalBossRushModifiers: { var dashChargeMultiplier: Float; var dashSpeedMultiplier: Float; };
    public var sbFx: HSpriteBatch;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, reveal: Bool) {
        this.stoppedDashFromFrost = false;
        this.hitCountOnDash = 0;
        this.wallSide = "";
        this.walking = false;
        this.lastWall = null;
        this.skillsPattern = ["dashAtk", "dashAtk", "melee"];
        this.earlyDashPhase = false;
        this.forcedTp = false;
        this.tryToPreventDeathBool = false;
        super(lvl, x, y, "AmazonBrutal", dmgTier, lifeTier, reveal);
        this.isAlwaysUpdated = true;
        this.hei = 52.800000000000004;
        this.radius = 36.0;
        this.brutalBossRushModifiers = { dashSpeedMultiplier: 1.0, dashChargeMultiplier: 1.0 };
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, reveal: Bool): en.mob.AmazonBrutal {
        var e: en.mob.AmazonBrutal = new en.mob.AmazonBrutal(lvl, x, y, dmgTier, lifeTier, reveal);
        e.init();
        return e;
    }

    public override function init(): Void {
        super.init();
        this.setAffectS(64, 99999.0, 0.0, null);
    }

    public override function registerToManager(): Void {
        this.manager.amazonBrutal = this;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var fxServante: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxServante);
        if (fxServante != null) {
            if (fxServante.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbFx = new HSpriteBatch(fxServante.pages[0], null);
            this.sbFx.blendMode = h2d.BlendMode.Add;
            this.sbFx.hasRotationScale = true;
            this._level.scroller.addChildAt(this.sbFx, Const.DP_FOREGROUND_FX);
        }
        var get2: SpriteLib = Assets.lib.get("atlas/ServanteC.atlas");
        var var54: Int = Const.DP_ROOM_MAIN;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, var54, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/ServanteC0_n.png", hxd.res.Image) : hxd.res.Image)));
        super.setColorMap("ServanteC", "default", null);
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var var2: LevelMap;
        var var24: LevelMap;
        var arg0Cx: Int;
        var var26: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var49: LevelMap;
        var var51: Int;
        var var52: Int;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var24 = null;
                } else {
                    var24 = this._level.map;
                }
                arg0Cx = this.cx;
                var26 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var24.wid || var26 < 0 || var26 >= var24.hei || var24.collisions[arg0Cx + var26 * var24.wid] & 1 != 0) {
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
                                var49 = null;
                            } else {
                                var49 = this._level.map;
                            }
                            var51 = this.cx;
                            var52 = this.cy;
                            var18 = var51 >= 0 && var51 < var49.wid && var52 >= 0 && var52 < var49.hei && var49.collisions[var51 + var52 * var49.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var49 = null;
                        } else {
                            var49 = this._level.map;
                        }
                        var51 = this.cx;
                        var52 = this.cy;
                        var18 = var51 >= 0 && var51 < var49.wid && var52 >= 0 && var52 < var49.hei && var49.collisions[var51 + var52 * var49.wid] & 512 != 0;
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
        if (!var18 && !this.dashPhase && !this.hasSkillCharging()) {
            return !this.onWall;
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15, true, null);
        this.spr.get_anim().registerStateAnim("stun", 9, null, () -> this.cd.fastCheck.exists(555745280), true, null);
        this.spr.get_anim().registerStateAnim("rise", 8, null, function(): Bool {
        var var2: LevelMap;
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
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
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
        this.spr.get_anim().registerStateAnim("run", 4, null, function(): Bool {
        if (this.isWalking()) {
            return !this.dashPhase;
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, () -> !this.dashPhase, true, null);
        var anim: AnimManager = this.spr.get_anim();
        var var39: Array<String> = ["idle"];
        var var118_src = ["land"];
        for (var118 in var118_src) {
            for (var122 in var39) {
                anim.registerTransition(var118, var122, "rise", 1.0, false, null);
            }
        }
        this.spr.get_anim().registerTransition("stun", "idle", "rise", null, null, null);
        this.spr.get_anim().play("sit", null, null).loop(null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var playCcAtkBump: (({ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }) -> Void) = function(inf) {
        var cdInst: tool.Cooldown.CdInst;
        var speedBump: Null<Float> = inf.props.bump;
        if (this.inBossRoom()) {
            speedBump = cast(inf.props.bump, Float) + 0.4;
            var arg0Cd: tool.Cooldown = this.cd;
            var var31: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(1688207360);
            if (get2 == null || var31 >= get2.frames || !false) {
                if (var31 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var31;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1688207360, var31);
                        arg0Cd.fastCheck.set(1688207360, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
        }
        var gameHero: en.Hero = this._level.game.hero;
        var var57: Float = (gameHero.cx + gameHero.xr) * 24.0 - (this.cx + this.xr) * 24.0;
        var distWithHero: Float = (var57 < 0.0 ? -var57 : var57) * 0.041666666666666664;
        var distCoeff: Float = (distWithHero - cast(inf.props.triggerDelay, Float)) / (cast(inf.props.triggerDelay2, Float) - cast(inf.props.triggerDelay, Float));
        distCoeff = (distCoeff < 0.0 ? 0.0 : (distCoeff > 1.0 ? 1.0 : distCoeff));
        this.bump(cast(speedBump, Float) * this.dir * distCoeff, 0.0, null);
    };
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("atkC");
        var a: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        var w: Float = inf.radius * 24.0;
        var h: Float = 96.0;
        var area: tool.Area = new tool.Area(w, h);
        area.setRelativePos(this, w * 0.5, this.hei / 2.0 - h / 2.0);
        a.areas.push(area);
        a.canUse = () -> !this._level.game.hasCinematic();
        a.dynOnChargeStart = () -> {
        this.cancelVelocities();
        this.lookAt(this.aTarget);
        this.spr.get_anim().play("atkC", null, null);
        a.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        a.dynOnAttackAnim = () -> {
        playCcAtkBump(inf);
        a.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        a.fxStartFrame = 10;
        a.dynOnFxFrame = () -> {
        var var8: Float;
        var var36: Float;
        var fx2: Fx = this._level.fx;
        var sbFx2: HSpriteBatch = this.sbFx;
        var var6: DynamicLoadAtlas = DynamicLoadAtlas.FxServante;
        if (this.spr != null) {
            var8 = this.spr.x;
        } else {
            var8 = (this.cx + this.xr) * 24.0;
        }
        if (this.spr != null) {
            var36 = this.spr.y;
        } else {
            var36 = (this.cy + this.yr) * 24.0;
        }
        var p: HParticle = fx2.playDynamicAtlasAnim(sbFx2, var6, "fxServanteCAtkC", var8, var36, this.dir, false, false, 1.0, a.getCastSpeed());
        this._level.fx.attachToEntity(p, this, null, null);
        return;
    };
        a.dynOnExecute = (__anon_27037).bind(__ClosureCtx_12019.Ctx(this, inf), _);
        a.dynOnTouchEntity = (__anon_27038).bind(__ClosureCtx_12019.Ctx(this, inf), _);
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("atkB");
        var a1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        w = inf1.radius * 24.0;
        h = 48.0;
        var area1: tool.Area = new tool.Area(w, h);
        area1.setRelativePos(this, w * 0.5, this.hei / 2.0 - h / 2.0);
        a1.areas.push(area1);
        a1.canUse = () -> !this._level.game.hasCinematic();
        a1.dynOnChargeStart = () -> {
        this.cancelVelocities();
        this.lookAt(this.aTarget);
        this.spr.get_anim().play("atkB", null, null);
        a1.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        a1.dynOnAttackAnim = () -> {
        playCcAtkBump(inf1);
        a1.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        a1.fxStartFrame = 12;
        a1.dynOnFxFrame = () -> {
        var var8: Float;
        var var36: Float;
        var fx2: Fx = this._level.fx;
        var sbFx2: HSpriteBatch = this.sbFx;
        var var6: DynamicLoadAtlas = DynamicLoadAtlas.FxServante;
        if (this.spr != null) {
            var8 = this.spr.x;
        } else {
            var8 = (this.cx + this.xr) * 24.0;
        }
        if (this.spr != null) {
            var36 = this.spr.y;
        } else {
            var36 = (this.cy + this.yr) * 24.0;
        }
        var p: HParticle = fx2.playDynamicAtlasAnim(sbFx2, var6, "fxServanteCAtkB", var8, var36, this.dir, false, false, 1.0, a1.getCastSpeed());
        this._level.fx.attachToEntity(p, this, null, null);
        return;
    };
        a1.dynOnChargeComplete = function() {
        var oldSkill: OldSkill = this.getOldSkill("atkC");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "atkC";
        }
        this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
    };
        a1.dynOnTouchEntity = (inf) -> {
        var power2: Dynamic = inf1.power;
        var var18: Int = Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, power2, var18);
        tool.atk.AttackUtils.hit(a, inf);
        return;
    };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("atkA");
        var a2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        w = inf2.radius * 24.0;
        h = 48.0;
        var area11: tool.Area = new tool.Area(w, h);
        area11.setRelativePos(this, w * 0.5, this.hei / 2.0 - h / 2.0);
        a2.areas.push(area11);
        a2.canUse = () -> !this._level.game.hasCinematic();
        a2.dynOnChargeStart = () -> {
        this.cancelVelocities();
        this.spr.get_anim().play("atkA", null, null);
        a2.playChargeSfx(null, null, false, 0.0, null);
        this.lookAt(this.aTarget);
        return;
    };
        a2.dynOnAttackAnim = () -> {
        playCcAtkBump(inf2);
        a2.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        a2.fxStartFrame = 12;
        a2.dynOnFxFrame = () -> {
        var var8: Float;
        var var36: Float;
        var fx2: Fx = this._level.fx;
        var sbFx2: HSpriteBatch = this.sbFx;
        var var6: DynamicLoadAtlas = DynamicLoadAtlas.FxServante;
        if (this.spr != null) {
            var8 = this.spr.x;
        } else {
            var8 = (this.cx + this.xr) * 24.0;
        }
        if (this.spr != null) {
            var36 = this.spr.y;
        } else {
            var36 = (this.cy + this.yr) * 24.0;
        }
        var p: HParticle = fx2.playDynamicAtlasAnim(sbFx2, var6, "fxServanteCAtkA", var8, var36, this.dir, false, false, 1.0, a2.getCastSpeed());
        this._level.fx.attachToEntity(p, this, null, null);
        return;
    };
        a2.dynOnChargeComplete = function() {
        var oldSkill: OldSkill = this.getOldSkill("atkB");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "atkB";
        }
        this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
    };
        a2.dynOnTouchEntity = (inf) -> {
        var power2: Dynamic = inf2.power;
        var var18: Int = Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, power2, var18);
        tool.atk.AttackUtils.hit(a, inf);
        return;
    };
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("dashAtk");
        var a3: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        var distToTarget: Array<Float> = [0.0];
        var angleToTarget: Array<Float> = [0.0];
        var fxStartY: Array<Float> = [0.0];
        var spinFeedbackStarted: Array<Dynamic> = [false];
        var startSpinFeedback: (Void -> Void) = (__anon_27051).bind(__ClosureCtx_12022.Ctx(this, a3, spinFeedbackStarted));
        a3.dynOnChargeStart = () -> {
        var var9: Float;
        var var1: Array<Dynamic> = spinFeedbackStarted;
        var1[0] = false;
        var var8: tool.skill.OldMobSkill = a3;
        var bossRushModifiers2: { var enabled: Bool; var modifiersEnabled: Bool; } = this.bossRushModifiers;
        if (bossRushModifiers2.modifiersEnabled) {
            var9 = this.brutalBossRushModifiers.dashChargeMultiplier;
        } else {
            var9 = 1.0;
        }
        var8.setChargeMul(var9);
        this.spr.get_anim().play("wallJump", null, null).onEnd(startSpinFeedback);
        this.spr.get_anim().play(inf3.execAnim, 99999, true);
        a3.playChargeSfx(null, null, false, 0.0, null);
        var var84: Float = 3.141592653589793 + Math.atan2((this.cy + this.yr) * 24.0 - this.hei * 0.5 - this.targetWallPos.y * 24, (this.cx + this.xr) * 24.0 - this.targetWallPos.x * 24);
        var var30: Array<Float> = angleToTarget;
        var30[0] = var84;
        var var94: Float = this.cx + this.xr;
        var var104: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
        var var110: Float = this.targetWallPos.x + 0.5;
        var var115: Float = this.targetWallPos.y + 0.5;
        var var121: Float = Math.sqrt((var94 - var110) * (var94 - var110) + (var104 - var115) * (var104 - var115));
        var var122: Array<Float> = distToTarget;
        var122[0] = var121;
        var var128: Array<Float> = fxStartY;
        var128[0] = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        return;
    };
        a3.dynOnCharging = (inf) -> {
        var propsTriggerDelay: Float = cast(inf3.props.triggerDelay, Float);
        if (propsTriggerDelay < inf) {
            this._level.fx.amazonBrutalDash((this.cx + this.xr) * 24.0, fxStartY[0], distToTarget[0] * 24.0, angleToTarget[0], inf, 15637265);
        }
        return;
    };
        a3.dynOnExecute = (this_) -> {
        this.earlyDashPhase = false;
        this.spinning = true;
        this.onWall = false;
        startSpinFeedback();
        return;
    };
        this.infTeleport = super.getOldSkillInfos("teleport");
        var s: OldSkill = super.createOldSkill(this.infTeleport.id, function(_arg: Float) {
        this.earlyDashPhase = false;
        this.interruptRunningEliteSkills();
    });
        s.ignoreUnconsciousness = true;
        s.ignoreInterrupt = true;
        s.useSoundsFromMob(this.infTeleport);
        s.setTimers(this.infTeleport.charge, this.infTeleport.coolDown, null);
        s.dynOnCharging = function(r: Float) {
        var var16: Bool;
        var var39: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var55: Bool;
        if (r > 0.3 && !this.onWall) {
            this.spr.get_anim().play(this.infTeleport.chargeAnim, null, null);
        }
        if (r >= 0.4) {
            var arg0Cd: tool.Cooldown = this.cd;
            var cdBaseFps: Float = this.cd.baseFps;
            if (arg0Cd.fastCheck.exists(-1740636160)) {
                var16 = true;
            } else {
                var39 = Math.ffloor(cdBaseFps * 1000.0) / 1000.0;
                get2 = arg0Cd.fastCheck.get(-1740636160);
                if (get2 == null || var39 >= get2.frames || !false) {
                    if (var39 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            arg0Cd.cdList.remove(get2);
                            get2.frames = 0.0;
                            arg0Cd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var39;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-1740636160, var39);
                            arg0Cd.fastCheck.set(-1740636160, cdInst);
                            arg0Cd.cdList.push(cdInst);
                        }
                    }
                }
                var16 = false;
            }
            var55 = !var16;
        } else {
            var55 = false;
        }
        if (var55) {
            var o: tool.OnionSkin = tool.OnionSkin.fromEntity(this, null, 16776960, cast 1, this.infTeleport.charge * 0.8, false);
            var var66: Float = (this.teleportTo.cx + 0.5) * 24.0;
            var var71: Int = (this.teleportTo.cy + 1) * 24;
            o.posChanged = true;
            o.x = var66;
            o.posChanged = true;
            o.y = var71;
            this._level.fx.dust_effect((this.teleportTo.cx + 0.5) * 24.0, (this.teleportTo.cy + 1) * 24 - 15.0, 1.0, 12299659);
        }
        this._level.fx.chargeCaster(this, r, 15286550);
    };
        s.dynOnInterrupt = (_arg) -> this.tpResistance(false);
        s.dynOnChargeStart = () -> {
        var cdInst: tool.Cooldown.CdInst;
        var var156: String;
        var var169: String;
        var var188: Int;
        var d: Float;
        this.tpResistance(true);
        var cd2: tool.Cooldown = this.cd;
        var var63: Float = Math.ffloor((this.infTeleport.charge + this.infTeleport.coolDown) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1061158912);
        if (get2 == null || var63 >= get2.frames || !false) {
            if (var63 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var63;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1061158912, var63);
                    cd2.fastCheck.set(1061158912, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_tp_charge.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        var cd3: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(-1719664640);
        if (get3 != null) {
            cd3.cdList.remove(get3);
            get3.frames = 0.0;
            cd3.fastCheck.remove(get3.k);
        }
        var cd4: tool.Cooldown = this.cd;
        var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(-1717567488);
        if (get4 != null) {
            cd4.cdList.remove(get4);
            get4.frames = 0.0;
            cd4.fastCheck.remove(get4.k);
        }
        if (this.onWall) {
            this.spr.get_anim().play("wallJump", null, null);
        } else {
            this.spr.get_anim().play(this.infTeleport.chargeAnim, null, null);
        }
        if (this.teleportTo == null) {
            this.teleportTo = new tool.CPoint(0, 0);
        }
        var var3: Bool = this.fledChase;
        if (var3) {
            var teleportTo2: tool.CPoint = this.teleportTo;
            var chaseFleeSpotX: Int = this.manager.getChaseFleeSpotX(2);
            var chaseFleeSpotY: Int = this.manager.getChaseFleeSpotY(2);
            teleportTo2.cx = chaseFleeSpotX;
            teleportTo2.cy = chaseFleeSpotY;
        } else {
            var3 = this.tpAwayFromHeroBool;
            if (var3) {
                this.pickASpotToTP(this.endBossFightBool);
                this.endBossFightBool = false;
                this.tpAwayFromHeroBool = false;
                this.spinning = false;
                this.dashPhase = false;
                this.walking = false;
            } else {
                if (this.inBossRoom()) {
                    var156 = this.skillsPattern[this.currentSkill];
                    if (var156 != "dashAtk") {
                        this.teleportCloseToHero(true);
                    } else {
                        if (this.cd.fastCheck.exists(1056964608)) {
                            var169 = this.skillsPattern[this.currentSkill];
                            if (var169 == "dashAtk") {
                                this.findSpotInBossRoom();
                                this.teleportTo.cx = this.spotInBossRoom.cx;
                                this.teleportTo.cy = this.spotInBossRoom.cy;
                            }
                        }
                    }
                } else {
                    if (this.cd.fastCheck.exists(1056964608)) {
                        var169 = this.skillsPattern[this.currentSkill];
                        if (var169 == "dashAtk") {
                            this.findSpotInBossRoom();
                            this.teleportTo.cx = this.spotInBossRoom.cx;
                            this.teleportTo.cy = this.spotInBossRoom.cy;
                        }
                    }
                }
            }
        }
        var teleportToCx: Int = this.teleportTo.cx;
        if (this.cx < teleportToCx) {
            var188 = 1;
        } else {
            var teleportToCx2: Int = this.teleportTo.cx;
            if (teleportToCx2 < this.cx) {
                var188 = -1;
            } else {
                var188 = this.dir;
            }
        }
        var var196: Int = (var188 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var196) {
            this.onDirChange(var196);
        }
        this.dir = var196;
        this._level.fx.entityTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.teleportTo.cx + 0.5) * 24.0, (this.teleportTo.cy + 0.5) * 24.0, 9711313);
        if (this.inBossRoom()) {
            this.addAfterImage((this.teleportTo.cx + 4 * this.dir * -1) * 24, (this.teleportTo.cy - 4) * 24, this.dir);
        }
        var chargeF2: Float = s.chargeF;
        if (chargeF2 > 0.0) {
            d = s.framesToSec(s.chargeF);
        } else {
            d = 0.0;
        }
        this._level.fx.teleportArrival((this.teleportTo.cx + 0.5) * 24.0, (this.teleportTo.cy + 0.5) * 24.0, d, 15286550);
        this._level.fx.aggressiveTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.teleportTo.cx + 0.5) * 24.0, (this.teleportTo.cy + 0.5) * 24.0, 15286550, d * 0.7, d * 0.3);
        return;
    };
        s.dynOnChargeComplete = (__anon_27060).bind(__ClosureCtx_12032.Ctx(this, s));
    }

    public function findSpotInBossRoom(): Void {
        var var8: Room;
        var var10: LevelMap;
        var var40: Room;
        var var42: LevelMap;
        var var54: Room;
        var var56: LevelMap;
        var var70: Room;
        var var72: LevelMap;
        var var91: Room;
        var var93: LevelMap;
        var var113: Room;
        var var115: LevelMap;
        var var128: Room;
        var var130: LevelMap;
        var var144: Room;
        var var146: LevelMap;
        if (this.spotInBossRoom == null) {
            this.spotInBossRoom = new tool.CPoint(0, 0);
        }
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero._level == null) {
            var8 = null;
        } else {
            if (gameHero._level == null) {
                var10 = null;
            } else {
                var10 = gameHero._level.map;
            }
            var8 = var10.getRoomAt(gameHero.cx, gameHero.cy);
        }
        if (var8 == null) {
            tool.log.LogUtils.logWarning("Hero not in a room when searching for a spot", cast { fileName: "src/en/mob/AmazonBrutal.hx", lineNumber: 384, className: "en.mob.AmazonBrutal", methodName: "findSpotInBossRoom" });
            return;
        }
        var gameHero2: en.Hero = this._level.game.hero;
        if (gameHero2._level == null) {
            var40 = null;
        } else {
            if (gameHero2._level == null) {
                var42 = null;
            } else {
                var42 = gameHero2._level.map;
            }
            var40 = var42.getRoomAt(gameHero2.cx, gameHero2.cy);
        }
        var markerDashMode: Marker = var40.getMarker("CustomEntity", "dashMode", false);
        var gameHero3: en.Hero = this._level.game.hero;
        var heroCy: Int = this._level.game.hero.cy;
        if (gameHero3._level == null) {
            var54 = null;
        } else {
            if (gameHero3._level == null) {
                var56 = null;
            } else {
                var56 = gameHero3._level.map;
            }
            var54 = var56.getRoomAt(gameHero3.cx, gameHero3.cy);
        }
        if (heroCy < var54.y + markerDashMode.cy + markerDashMode.height - 4) {
            var gameHero5: en.Hero = this._level.game.hero;
            if (gameHero5._level == null) {
                var70 = null;
            } else {
                if (gameHero5._level == null) {
                    var72 = null;
                } else {
                    var72 = gameHero5._level.map;
                }
                var70 = var72.getRoomAt(gameHero5.cx, gameHero5.cy);
            }
            var var80: Int = var70.y + markerDashMode.cy + markerDashMode.height;
            var random2: Int = Std.random(3);
            this.spotInBossRoom.cy = var80 - 5 - random2;
        } else {
            var gameHero6: en.Hero = this._level.game.hero;
            if (gameHero6._level == null) {
                var91 = null;
            } else {
                if (gameHero6._level == null) {
                    var93 = null;
                } else {
                    var93 = gameHero6._level.map;
                }
                var91 = var93.getRoomAt(gameHero6.cx, gameHero6.cy);
            }
            var var101: Int = var91.y + markerDashMode.cy + markerDashMode.height;
            var random3: Int = Std.random(3);
            this.spotInBossRoom.cy = var101 - 2 - random3;
        }
        var gameHero7: en.Hero = this._level.game.hero;
        var cx2: Float = this.cx;
        if (gameHero7._level == null) {
            var113 = null;
        } else {
            if (gameHero7._level == null) {
                var115 = null;
            } else {
                var115 = gameHero7._level.map;
            }
            var113 = var115.getRoomAt(gameHero7.cx, gameHero7.cy);
        }
        var var23: Float = var113.x + markerDashMode.cx;
        if (var23 + markerDashMode.width / 2.0 < cx2) {
            var gameHero4: en.Hero = this._level.game.hero;
            if (gameHero4._level == null) {
                var128 = null;
            } else {
                if (gameHero4._level == null) {
                    var130 = null;
                } else {
                    var130 = gameHero4._level.map;
                }
                var128 = var130.getRoomAt(gameHero4.cx, gameHero4.cy);
            }
            this.spotInBossRoom.cx = var128.x + markerDashMode.cx + 1;
        } else {
            var gameHero8: en.Hero = this._level.game.hero;
            if (gameHero8._level == null) {
                var144 = null;
            } else {
                if (gameHero8._level == null) {
                    var146 = null;
                } else {
                    var146 = gameHero8._level.map;
                }
                var144 = var146.getRoomAt(gameHero8.cx, gameHero8.cy);
            }
            var spotInBossRoom2: tool.CPoint = this.spotInBossRoom;
            var var153: Int = var144.x + markerDashMode.cx;
            spotInBossRoom2.cx = var153 + markerDashMode.width - 1;
        }
        this.targetWall = { cx: this.spotInBossRoom.cx, cy: this.spotInBossRoom.cy, h: 1 };
        this.getWallPosition();
    }

    public function getWallPosition(): { var x: Int; var y: Int; } {
        var offsetX: Int = 0;
        var map2: LevelMap = this._level.map;
        var var22: Int = this.targetWall.cx - 1;
        var targetWallCy: Int = this.targetWall.cy;
        if (var22 < 0 || var22 >= map2.wid || targetWallCy < 0 || targetWallCy >= map2.hei || map2.collisions[var22 + targetWallCy * map2.wid] & 1 != 0) {
            offsetX = 0;
        } else {
            var map3: LevelMap = this._level.map;
            var var41: Int = this.targetWall.cx + 1;
            var targetWallCy2: Int = this.targetWall.cy;
            if (var41 < 0 || var41 >= map3.wid || targetWallCy2 < 0 || targetWallCy2 >= map3.hei || map3.collisions[var41 + targetWallCy2 * map3.wid] & 1 != 0) {
                offsetX = -1;
            }
        }
        if (offsetX == 0) {
            if (this._level.game.hero.cx < this.targetWall.cx) {
                offsetX = -1;
            } else {
                if (this.targetWall.cx < this._level.game.hero.cx) {
                    offsetX = 0;
                } else {
                    if (this.targetWall.cx < this.cx) {
                        offsetX = 0;
                    } else {
                        if (this.cx < this.targetWall.cx) {
                            offsetX = -1;
                        } else {
                            if (this.cx == this.targetWall.cx) {
                                return null;
                            }
                        }
                    }
                }
            }
        }
        if (offsetX == 0) {
            this.wallSide = "left";
        }
        if (offsetX == -1) {
            this.wallSide = "right";
        }
        var var89: Float = this.targetWall.h / 2.0;
        return { x: this.targetWall.cx + offsetX, y: this.targetWall.cy + Std.int(var89) };
    }

    public function startClimbing(): Void {
        var cd2: tool.Cooldown;
        var var49: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        if (!this.cd.fastCheck.exists(-1715470336)) {
            super.cancelVelocities();
            this.ignoreGround = null;
            super.disableRepellingForS(99999.0, true);
            this.hasGravity = false;
            this.spr.get_anim().play("wallLand", null, null).stopOnLastFrame();
            if (this.wallSide == "right") {
                if (this.onDirChange != null && this.dir != -1) {
                    this.onDirChange(-1);
                }
                this.dir = -1;
            } else {
                if (this.wallSide == "left") {
                    if (this.onDirChange != null && this.dir != 1) {
                        this.onDirChange(1);
                    }
                    this.dir = 1;
                }
            }
            this.onWall = true;
            if (this.nextIsTPBool) {
                super.tpAwayFromHero(0.1, true);
                return;
            }
            if (!this.cd.fastCheck.exists(153092096)) {
                cd2 = this.cd;
                var49 = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(-1715470336);
                if (get2 == null || var49 >= get2.frames || !false) {
                    if (var49 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var49;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-1715470336, var49);
                            cd2.fastCheck.set(-1715470336, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
            }
        }
    }

    public function nextSkill(): Void {
        this.hitCountOnDash = 0;
        this.currentSkill++;
        if (this.skillsPattern.length - 1 < this.currentSkill) {
            this.currentSkill = 0;
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        var cd5: tool.Cooldown;
        var cd3: tool.Cooldown;
        var var123: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cd6: tool.Cooldown;
        var cd7: tool.Cooldown;
        var var158: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        super.onCooldownEnd(k, subIndex);
        switch (k) {
            case "nextIsDash":
                this.findSpotInBossRoom();
                this.startDashPhase({ cx: this.spotInBossRoom.cx, cy: this.spotInBossRoom.cy, h: 1 });
                return;
            case "nextIsDashFromHeroAir":
                this.currentSkill = 0;
                this.findSpotInBossRoom();
                this.startDashPhase({ cx: this.spotInBossRoom.cx, cy: this.spotInBossRoom.cy, h: 1 }, true);
                var cd2: tool.Cooldown = this.cd;
                var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1719664640);
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
                return;
            case "nextSkill":
                var cd4: tool.Cooldown = this.cd;
                var get3: tool.Cooldown.CdInst = cd4.fastCheck.get(618659840);
                if (get3 != null) {
                    cd4.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd4.fastCheck.remove(get3.k);
                }
                this.nextSkill();
                return;
            case "tpAway":
                if (this._level.game.hasCinematic()) {
                    return;
                }
                super.removeAllAffects(8);
                if (!this.manager.openedDoors) {
                    this.tpAwayFromHeroBool = true;
                }
                super.getOldSkill("teleport").prepare(null);
                if (this.manager.activeAmazon.length > 1) {
                    this.nextSkill();
                }
                return;
            case "tpInsideBossRoom":
                if (!super.insideRoom() && !this.cd.fastCheck.exists(1048576000)) {
                    super.unlockAi();
                    this.tpAwayFromHeroBool = false;
                    super.getOldSkill("teleport").prepare(null);
                }
                return;
            case "wallLandCd":
                if (this.manager.activeAmazon.length == 1) {
                    cd5 = this.cd;
                    cd3 = this.cd;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    var123 = Math.ffloor(cast(this._infos.props.duration, Float) * cd3.baseFps * 1000.0) / 1000.0;
                    get4 = cd5.fastCheck.get(-1721761792);
                    if (get4 == null || var123 >= get4.frames || !false) {
                        if (var123 <= 0.0 && get4 != null) {
                            if (get4 != null) {
                                cd5.cdList.remove(get4);
                                get4.frames = 0.0;
                                cd5.fastCheck.remove(get4.k);
                            }
                        } else {
                            if (get4 != null) {
                                get4.frames = var123;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(-1721761792, var123);
                                cd5.fastCheck.set(-1721761792, cdInst);
                                cd5.cdList.push(cdInst);
                            }
                        }
                    }
                    cd6 = this.cd;
                    cd7 = this.cd;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    var158 = Math.ffloor(cast(this._infos.props.duration, Float) * cd7.baseFps * 1000.0) / 1000.0;
                    get5 = cd6.fastCheck.get(618659840);
                    if (get5 == null || var158 >= get5.frames || !false) {
                        if (var158 <= 0.0 && get5 != null) {
                            if (get5 != null) {
                                cd6.cdList.remove(get5);
                                get5.frames = 0.0;
                                cd6.fastCheck.remove(get5.k);
                            }
                        } else {
                            if (get5 != null) {
                                get5.frames = var158;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(618659840, var158);
                                cd6.fastCheck.set(618659840, cdInst2);
                                cd6.cdList.push(cdInst2);
                            }
                        }
                    }
                }
                return;
            case "wantCcAttack":
                this.currentSkill = 0;
                this.findSpotInBossRoom();
                this.startDashPhase({ cx: this.spotInBossRoom.cx, cy: this.spotInBossRoom.cy, h: 1 }, true);
                var cd8: tool.Cooldown = this.cd;
                var get6: tool.Cooldown.CdInst = cd8.fastCheck.get(-1717567488);
                if (get6 != null) {
                    cd8.cdList.remove(get6);
                    get6.frames = 0.0;
                    cd8.fastCheck.remove(get6.k);
                }
                return;
            default:
                return;
        }
    }

    public function stopDashPhase(): Void {
        var cdInst: tool.Cooldown.CdInst;
        if (this.onWall || this.dashPhase) {
            this.move.stop();
            super.enableAllPhysics();
            if (this.onWall) {
                this.onWall = false;
            }
            var cd2: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(153092096);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
            this.allowHitOverlapAnims = true;
            this.spinning = false;
            this.earlyDashPhase = false;
            this.dashPhase = false;
            this.collisionMode = CollisionMode.Normal;
            var cd3: tool.Cooldown = this.cd;
            var var36: Float = Math.ffloor(3.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(155189248);
            if (get3 == null || var36 >= get3.frames || !false) {
                if (var36 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var36;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(155189248, var36);
                        cd3.fastCheck.set(155189248, cdInst);
                        cd3.cdList.push(cdInst);
                    }
                }
            }
            if (!this.stoppedDashFromFrost) {
                this.spr.get_anim().stopWithStateAnims();
            } else {
                this.stoppedDashFromFrost = false;
            }
        }
    }

    public function startDashPhase(_targetWall: { var cx: Int; var cy: Int; var h: Int; }, forceTP: Bool = false): Void {
        var cd4: tool.Cooldown;
        var cd5: tool.Cooldown;
        var infTeleportCharge2: Float;
        var var122: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cd3: tool.Cooldown;
        var cd2: tool.Cooldown;
        var infTeleportCharge: Float;
        var var72: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        this.earlyDashPhase = true;
        super.disableAllPhysics(true);
        this.collisionMode = CollisionMode.Normal;
        this.frict = 0.99;
        this.targetWallPos = this.getWallPosition();
        if (!this.dashPhase && this.manager.currentHeroRoom != null && this.manager.currentHeroRoom.rType == "Boss") {
            this.dashPhase = true;
            this.onWall = true;
            if (this.manager.activeAmazon.length != 1 && !forceTP && (!this.cd.fastCheck.exists(155189248) || this.manager.activeAmazon.length == 1)) {
                if (this.manager.activeAmazon.length != 1) {
                    cd4 = this.cd;
                    cd5 = this.cd;
                    infTeleportCharge2 = this.infTeleport.charge;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    var122 = Math.ffloor((infTeleportCharge2 + cast(this._infos.props.duration, Float)) * cd5.baseFps * 1000.0) / 1000.0;
                    get3 = cd4.fastCheck.get(153092096);
                    if (get3 == null || var122 >= get3.frames || !false) {
                        if (var122 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd4.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd4.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var122;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(153092096, var122);
                                cd4.fastCheck.set(153092096, cdInst2);
                                cd4.cdList.push(cdInst2);
                            }
                        }
                    }
                    return;
                }
            } else {
                if (this.teleportTo == null) {
                    this.teleportTo = new tool.CPoint(0, 0);
                }
                this.teleportTo.cx = this.spotInBossRoom.cx;
                this.teleportTo.cy = this.spotInBossRoom.cy;
                cd3 = this.cd;
                cd2 = this.cd;
                infTeleportCharge = this.infTeleport.charge;
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var72 = Math.ffloor((infTeleportCharge + cast(this._infos.props.duration, Float)) * cd2.baseFps * 1000.0) / 1000.0;
                get2 = cd3.fastCheck.get(153092096);
                if (get2 == null || var72 >= get2.frames || !false) {
                    if (var72 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd3.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd3.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var72;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(153092096, var72);
                            cd3.fastCheck.set(153092096, cdInst);
                            cd3.cdList.push(cdInst);
                        }
                    }
                }
                if (this.cd.fastCheck.exists(155189248)) {
                    this.startClimbing();
                }
                super.getOldSkill("teleport").prepare(null);
                return;
            }
        }
        this.dashPhase = true;
        this.allowHitOverlapAnims = false;
        super.unlockAi();
        super.lookAtDelayed(this.aTarget);
        this.lastWall = _targetWall;
        this.targetWall = _targetWall;
        this.move = new tool.mv.MvFly(this);
        this.move.speed = this.getDashSpeed();
        var oldSkill: OldSkill = super.getOldSkill("dashAtk");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "dashAtk";
        }
        Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
    }

    public function getDashSpeed(): Float {
        var var6: Float;
        var propsSpeed: Float = cast(super.getOldSkillInfos("dashAtk").props.speed, Float);
        if (this.bossRushModifiers.modifiersEnabled) {
            var6 = this.brutalBossRushModifiers.dashSpeedMultiplier;
        } else {
            var6 = 1.0;
        }
        return propsSpeed * var6;
    }

    public function forceMeleePhase(): Void {
        this.currentSkill = 2;
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
    }

    public override function canBeBreach(a: tool.atk.AttackData): Bool {
        if (super.hasSkillCharging() || this.dashPhase) {
            if (this.affects[42].length <= 0 && a.dmgType == DamageType.Physical) {
                return true;
            }
        }
        return false;
    }

    public override function getChargingOldSkill(): OldSkill {
        if (this.dashPhase) {
            return super.getOldSkill("dashAtk");
        }
        return super.getChargingOldSkill();
    }

    public override function setAffectS(x: Int, sec: Float, val: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        var stopDashAndNextAtkIfAlone: (Void -> Void) = function() {
        this.stopDashPhase();
        if (this.manager.activeAmazon.length == 1) {
            this.nextSkill();
        }
    };
        if (this.spinning) {
            switch (x) {
                case 8:
                    if (sec < 0.5) {
                        return;
                    }
                    stopDashAndNextAtkIfAlone();
                    super.setAffectS(x, sec, val, ignoreResist);
                    return;
                case 15:
                    super.popText(GetText.inlineL113(Lang.t, "Résiste", null), 2651298);
                    return;
                case 23:
                    if (sec < 0.5) {
                        return;
                    }
                    this.stoppedDashFromFrost = true;
                    stopDashAndNextAtkIfAlone();
                    super.setAffectS(x, sec, val, ignoreResist);
                    return;
                default:
                    super.setAffectS(x, sec, val, ignoreResist);
                    return;
            }
        }
        super.setAffectS(x, sec, val, ignoreResist);
    }

    public override function onTouch(e: Entity): Void {
        var var9: Bool;
        var var26: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var42: Bool;
        super.onTouch(e);
        if (super.isOpponent(e) && e._targetable && this.spinning) {
            var eCd: tool.Cooldown = e.cd;
            var cdBaseFps: Float = e.cd.baseFps;
            if (eCd.fastCheck.exists(1650458624)) {
                var9 = true;
            } else {
                var26 = Math.ffloor(cdBaseFps * 1000.0) / 1000.0;
                get2 = eCd.fastCheck.get(1650458624);
                if (get2 == null || var26 >= get2.frames || !false) {
                    if (var26 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            eCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            eCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var26;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1650458624, var26);
                            eCd.fastCheck.set(1650458624, cdInst);
                            eCd.cdList.push(cdInst);
                        }
                    }
                }
                var9 = false;
            }
            var42 = !var9;
        } else {
            var42 = false;
        }
        if (var42) {
            tool.atk.AttackUtils.createFromMobAndHit(this, super.getOldSkillInfos("dashAtk").power, null, e);
        }
    }

    public override function behaviourAi(): Void {
        if (this.affects[23].length > 0) {
            return;
        }
        if (!this.didIntroduce) {
            return;
        }
        if (this.manager.activeAmazon.length == 1 && this.manager.currentHeroRoom != null && this.manager.currentHeroRoom.rType == "Boss") {
            this.behaviourAloneBossFight();
        } else {
            this.duringChaseOrBossFightWithSisters();
        }
    }

    public function behaviourAloneBossFight(): Void {
        var var16: LevelMap;
        var var55: LevelMap;
        var cx2: Int;
        var var59: Int;
        var yr2: Float;
        var var19: LevelMap;
        var groundYr: Float;
        var var28: Bool;
        var var84: LevelMap;
        var var86: Int;
        var var87: Int;
        var startedTeleport: Bool;
        var cd2: tool.Cooldown;
        var var110: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cd3: tool.Cooldown;
        var get3: tool.Cooldown.CdInst;
        if (!this.cd.fastCheck.exists(1042284544) && !this.cd.fastCheck.exists(618659840) && !this._level.game.hasCinematic()) {
            if (!super.insideRoom() && !this.cd.fastCheck.exists(1056964608)) {
                super.tpInsideBossRoom(0.1);
                return;
            }
            if (this.skillsPattern[this.currentSkill] == "melee") {
                if (this._level != null) {
                    if (this._level == null) {
                        var16 = null;
                    } else {
                        var16 = this._level.map;
                    }
                    if (var16 != null) {
                        if (this._level == null) {
                            var55 = null;
                        } else {
                            var55 = this._level.map;
                        }
                        cx2 = this.cx;
                        var59 = this.cy + 1;
                        if (cx2 < 0 || cx2 >= var55.wid || var59 < 0 || var59 >= var55.hei || var55.collisions[cx2 + var59 * var55.wid] & 1 != 0) {
                            yr2 = this.yr;
                            if (this._level == null) {
                                var19 = null;
                            } else {
                                var19 = this._level.map;
                            }
                            groundYr = var19.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr2 >= groundYr && this.dy == 0.0) {
                                var28 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var84 = null;
                                    } else {
                                        var84 = this._level.map;
                                    }
                                    var86 = this.cx;
                                    var87 = this.cy;
                                    var28 = var86 >= 0 && var86 < var84.wid && var87 >= 0 && var87 < var84.hei && var84.collisions[var86 + var87 * var84.wid] & 512 != 0;
                                } else {
                                    var28 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var84 = null;
                                } else {
                                    var84 = this._level.map;
                                }
                                var86 = this.cx;
                                var87 = this.cy;
                                var28 = var86 >= 0 && var86 < var84.wid && var87 >= 0 && var87 < var84.hei && var84.collisions[var86 + var87 * var84.wid] & 512 != 0;
                            } else {
                                var28 = false;
                            }
                        }
                    } else {
                        var28 = false;
                    }
                } else {
                    var28 = false;
                }
                if (!var28) {
                    startedTeleport = this.forceTeleport();
                    if (!startedTeleport) {
                        if (!this.cd.fastCheck.exists(-1717567488)) {
                            cd2 = this.cd;
                            var110 = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
                            get2 = cd2.fastCheck.get(-1717567488);
                            if (get2 == null || var110 >= get2.frames || !false) {
                                if (var110 <= 0.0 && get2 != null) {
                                    if (get2 != null) {
                                        cd2.cdList.remove(get2);
                                        get2.frames = 0.0;
                                        cd2.fastCheck.remove(get2.k);
                                    }
                                } else {
                                    if (get2 != null) {
                                        get2.frames = var110;
                                    } else {
                                        cdInst = new tool.Cooldown.CdInst(-1717567488, var110);
                                        cd2.fastCheck.set(-1717567488, cdInst);
                                        cd2.cdList.push(cdInst);
                                    }
                                }
                            }
                        }
                    } else {
                        cd3 = this.cd;
                        get3 = cd3.fastCheck.get(-1717567488);
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    }
                } else {
                    this.meleeAtk();
                    return;
                }
                return;
            }
            if (this.skillsPattern[this.currentSkill] == "dashAtk" && (!this.dashPhase || this.onWall && !this.earlyDashPhase) && !this.cd.fastCheck.exists(153092096) && !this.cd.fastCheck.exists(-1715470336)) {
                this.findSpotInBossRoom();
                this.startDashPhase({ cx: this.spotInBossRoom.cx, cy: this.spotInBossRoom.cy, h: 1 });
                return;
            }
            if (this.dashPhase && !this.earlyDashPhase && !this.cd.fastCheck.exists(1061158912) && super.insideRoom() && this.spinning) {
                this.dashPhaseSpinning();
                return;
            }
            if (this.targetWallPos == null || !this.dashPhase && !this.onWall) {
                this.stopDashPhase();
            }
            if (!this.spinning && this.dashPhase && !this.earlyDashPhase && !this.onWall) {
                this.stopDashPhase();
                this.forceMeleePhase();
                return;
            }
            if (!this.walking && !this.forcedTp && this.onWall && this.dashPhase && !this.cd.fastCheck.exists(153092096) && !this.cd.fastCheck.exists(-1715470336)) {
                this.stopDashPhase();
                this.forceMeleePhase();
                return;
            }
            return;
        } else {
            return;
        }
    }

    public function duringChaseOrBossFightWithSisters(): Void {
        var cd2: tool.Cooldown;
        var var218: Float;
        var var222: Bool;
        var var225: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var243: Bool;
        var var29: LevelMap;
        var var141: LevelMap;
        var cx2: Int;
        var var145: Int;
        var yr2: Float;
        var var32: LevelMap;
        var groundYr: Float;
        var var22: Bool;
        var var170: LevelMap;
        var var172: Int;
        var var173: Int;
        var aTarget2: Entity;
        var var253: Int;
        var var267: Int;
        var oldSkill: OldSkill;
        var var300: Float;
        var aTarget3: Entity;
        var var306: Int;
        var var321: Float;
        var var325: Float;
        var var328: Int;
        var pf: Platform;
        var var336: Float;
        var move2: tool.AutoMove;
        var pf2: Platform;
        var aTarget4: Entity;
        var var351: Int;
        var var365: Int;
        var pf3: Platform;
        if (this.cd.fastCheck.exists(618659840)) {
            return;
        }
        if (this.cd.fastCheck.exists(1048576000)) {
            return;
        }
        if (this.dashPhase && !this.earlyDashPhase && !this.cd.fastCheck.exists(1061158912) && super.insideRoom()) {
            this.dashPhaseSpinning();
        }
        if (this.nextIsTPBool && !this.dashPhase && !this._level.game.hasCinematic() && !this.cd.fastCheck.exists(1061158912)) {
            super.tpAwayFromHero(0.1, true);
            return;
        }
        if (super.insideRoom() && this.manager.currentHeroRoom != null && this.manager.currentHeroRoom.rType == "Boss" && this.tpAwayFromHeroBool && !this.cd.fastCheck.exists(1044381696) && !this._level.game.hasCinematic() && !this.cd.fastCheck.exists(1061158912)) {
            this.nextIsTPBool = true;
            return;
        }
        if (this.skillsPattern[this.currentSkill] == "melee") {
            this.meleeAtk();
            return;
        }
        if (this.targetWallPos == null && (this.dashPhase || this.onWall)) {
            this.stopDashPhase();
        }
        if (this.didIntroduce != false && !this.cd.fastCheck.exists(1042284544) && !this._level.game.hasCinematic() && !this.cd.fastCheck.exists(1048576000) && this.aTarget != null) {
            if (this.nemesisTarget == null) {
                super.setNemesisTarget(pr.Game.ME.hero);
            }
        } else {
            return;
        }
        if (this.skillsPattern[this.currentSkill] == "dashAtk" && (!this.dashPhase || this.onWall && !this.earlyDashPhase) && !this.cd.fastCheck.exists(153092096) && !this.cd.fastCheck.exists(-1715470336) && super.insideRoom()) {
            this.findSpotInBossRoom();
            this.startDashPhase({ cx: this.spotInBossRoom.cx, cy: this.spotInBossRoom.cy, h: 1 });
            return;
        }
        if (!this.dashPhase) {
            var diffY: Int = this.cy - this.aTarget.cy;
            if (!super.inBossRoom()) {
                if (diffY <= 2 && diffY >= -6) {
                    if (this.aTarget != null && super.canTeleportNow() && this.aTarget.get_pf() != null && super.get_pf() != this.aTarget.get_pf() && super.getOldSkill("teleport").isReady() && !this.cd.fastCheck.exists(-2097152000)) {
                        cd2 = this.cd;
                        var218 = 0.3 * this.cd.baseFps;
                        if (cd2.fastCheck.exists(-2092957696)) {
                            var222 = true;
                        } else {
                            var225 = Math.ffloor(var218 * 1000.0) / 1000.0;
                            get2 = cd2.fastCheck.get(-2092957696);
                            if (get2 == null || var225 >= get2.frames || !false) {
                                if (var225 <= 0.0 && get2 != null) {
                                    if (get2 != null) {
                                        cd2.cdList.remove(get2);
                                        get2.frames = 0.0;
                                        cd2.fastCheck.remove(get2.k);
                                    }
                                } else {
                                    if (get2 != null) {
                                        get2.frames = var225;
                                    } else {
                                        cdInst = new tool.Cooldown.CdInst(-2092957696, var225);
                                        cd2.fastCheck.set(-2092957696, cdInst);
                                        cd2.cdList.push(cdInst);
                                    }
                                }
                            }
                            var222 = false;
                        }
                        var243 = !var222;
                    } else {
                        var243 = false;
                    }
                    if (var243 && !super.moveBlocked()) {
                        this.forceTeleport();
                    }
                } else {
                    if (this._level != null) {
                        if (this._level == null) {
                            var29 = null;
                        } else {
                            var29 = this._level.map;
                        }
                        if (var29 != null) {
                            if (this._level == null) {
                                var141 = null;
                            } else {
                                var141 = this._level.map;
                            }
                            cx2 = this.cx;
                            var145 = this.cy + 1;
                            if (cx2 < 0 || cx2 >= var141.wid || var145 < 0 || var145 >= var141.hei || var141.collisions[cx2 + var145 * var141.wid] & 1 != 0) {
                                yr2 = this.yr;
                                if (this._level == null) {
                                    var32 = null;
                                } else {
                                    var32 = this._level.map;
                                }
                                groundYr = var32.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                                if (yr2 >= groundYr && this.dy == 0.0) {
                                    var22 = true;
                                } else {
                                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                        if (this._level == null) {
                                            var170 = null;
                                        } else {
                                            var170 = this._level.map;
                                        }
                                        var172 = this.cx;
                                        var173 = this.cy;
                                        var22 = var172 >= 0 && var172 < var170.wid && var173 >= 0 && var173 < var170.hei && var170.collisions[var172 + var173 * var170.wid] & 512 != 0;
                                    } else {
                                        var22 = false;
                                    }
                                }
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var170 = null;
                                    } else {
                                        var170 = this._level.map;
                                    }
                                    var172 = this.cx;
                                    var173 = this.cy;
                                    var22 = var172 >= 0 && var172 < var170.wid && var173 >= 0 && var173 < var170.hei && var170.collisions[var172 + var173 * var170.wid] & 512 != 0;
                                } else {
                                    var22 = false;
                                }
                            }
                        } else {
                            var22 = false;
                        }
                    } else {
                        var22 = false;
                    }
                    if (var22 && this.aTarget != null && this.aTarget.get_pf() != null && super.get_pf() != this.aTarget.get_pf() && super.getOldSkill("teleport").isReady()) {
                        if (this.hasFight) {
                            super.findTPSpotBehindHero(true);
                        } else {
                            super.pickASpotToTP(false);
                        }
                        if (this.teleportTo.cy != this.cy) {
                            super.getOldSkill("teleport").prepare(null);
                        }
                    }
                }
            }
            if (this.aTarget != null && this.aTarget.get_pf() == super.get_pf()) {
                this.dy = 0.0;
                aTarget2 = this.aTarget;
                if (aTarget2 == null) {
                    var253 = this.dir;
                } else {
                    var253 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                var267 = (var253 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var267) {
                    this.onDirChange(var267);
                }
                this.dir = var267;
                if (Math.abs(this.aTarget.cx - this.cx) < 5.0 && super.hasSkillCharging() == false && this.queuedOldSkill == null) {
                    oldSkill = super.getOldSkill("atkA");
                    if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "atkA";
                    }
                    Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                } else {
                    if (super.get_pf() != null) {
                        this.move.goto(this.aTarget.cx, super.get_pf().walkY);
                    }
                }
            } else {
                if (this.aTarget != null) {
                    var300 = this.cx - this.aTarget.cx;
                    if ((var300 < 0.0 ? -var300 : var300) <= 3.0) {
                        this.move.stop();
                    } else {
                        aTarget3 = this.aTarget;
                        if (aTarget3 == null) {
                            var306 = this.dir;
                        } else {
                            var306 = ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                        if (super.get_pf() == null) {
                            var321 = 0.0;
                        } else {
                            var325 = this.cx + this.xr;
                            if (var306 == -1) {
                                var328 = super.get_pf().left;
                            } else {
                                pf = super.get_pf();
                                var328 = pf.left + pf.wid - 1 + 1;
                            }
                            var336 = var325 - var328;
                            var321 = (var336 < 0.0 ? -var336 : var336);
                        }
                        if (var321 <= 1.0) {
                            super.lookAtDelayed(this.aTarget);
                            super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                        } else {
                            if (super.get_pf() != null) {
                                move2 = this.move;
                                pf2 = super.get_pf();
                                aTarget4 = this.aTarget;
                                if (aTarget4 == null) {
                                    var351 = this.dir;
                                } else {
                                    var351 = ((aTarget4.cx + aTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                }
                                if (var351 == -1) {
                                    var365 = pf2.left;
                                } else {
                                    var365 = pf2.left + pf2.wid - 1;
                                }
                                pf3 = super.get_pf();
                                move2.goto(var365, pf3.walkY);
                            }
                        }
                    }
                }
            }
        }
        if (this.dashPhase && !this.onWall && !super.insideRoom() && !this.cd.fastCheck.exists(153092096) && !this.cd.fastCheck.exists(-1715470336)) {
            this.stopDashPhase();
        }
    }

    public function meleeAtk(): Void {
        var gameHero: en.Hero;
        var var26: LevelMap;
        var var114: LevelMap;
        var cx2: Int;
        var var118: Int;
        var yr2: Float;
        var var28: LevelMap;
        var groundYr: Float;
        var var34: Bool;
        var var145: LevelMap;
        var var147: Int;
        var var148: Int;
        var cd2: tool.Cooldown;
        var var189: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var oldSkill: OldSkill;
        var cd3: tool.Cooldown;
        var get3: tool.Cooldown.CdInst;
        var cd4: tool.Cooldown;
        var get4: tool.Cooldown.CdInst;
        var anim: AnimManager;
        var var262: String;
        var cd5: tool.Cooldown;
        var var276: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var dir2: Int;
        var cd6: tool.Cooldown;
        var get6: tool.Cooldown.CdInst;
        var anim2: AnimManager;
        var var334: String;
        if (this.aTarget != null && !this._level.game.hasCinematic()) {
            if (this.dashPhase) {
                this.stopDashPhase();
                super.tpInsideBossRoom(0.1);
                return;
            }
            this.dy = 0.0;
            var is2: Bool = Std.is(this.move, tool.mv.MobWalk);
            if (!is2) {
                this.move = new tool.mv.MobWalk(this);
                this.hasGravity = true;
            }
            if (!(2.5 >= Math.abs(this.aTarget.cy + this.aTarget.yr - (this.cy + this.yr))) && !(0.7 < Math.abs(this.aTarget.cx + this.aTarget.xr - (this.cx + this.xr)))) {
                if (this.manager.currentHeroRoom != null && this.manager.currentHeroRoom.rType == "Boss" && !this.cd.fastCheck.exists(1042284544) && !this._level.game.hasCinematic() && !this.cd.fastCheck.exists(1048576000) && this.aTarget != null) {
                    gameHero = this._level.game.hero;
                    if (gameHero._level != null) {
                        if (gameHero._level == null) {
                            var26 = null;
                        } else {
                            var26 = gameHero._level.map;
                        }
                        if (var26 != null) {
                            if (gameHero._level == null) {
                                var114 = null;
                            } else {
                                var114 = gameHero._level.map;
                            }
                            cx2 = gameHero.cx;
                            var118 = gameHero.cy + 1;
                            if (cx2 < 0 || cx2 >= var114.wid || var118 < 0 || var118 >= var114.hei || var114.collisions[cx2 + var118 * var114.wid] & 1 != 0) {
                                yr2 = gameHero.yr;
                                if (gameHero._level == null) {
                                    var28 = null;
                                } else {
                                    var28 = gameHero._level.map;
                                }
                                groundYr = var28.getGroundYr(gameHero.cx, gameHero.cy, gameHero.xr, gameHero.yr);
                                if (yr2 >= groundYr && gameHero.dy == 0.0) {
                                    var34 = true;
                                } else {
                                    if (!gameHero.ignoreSlopes && Math.abs(gameHero.dy) < 0.1) {
                                        if (gameHero._level == null) {
                                            var145 = null;
                                        } else {
                                            var145 = gameHero._level.map;
                                        }
                                        var147 = gameHero.cx;
                                        var148 = gameHero.cy;
                                        var34 = var147 >= 0 && var147 < var145.wid && var148 >= 0 && var148 < var145.hei && var145.collisions[var147 + var148 * var145.wid] & 512 != 0;
                                    } else {
                                        var34 = false;
                                    }
                                }
                            } else {
                                if (!gameHero.ignoreSlopes && Math.abs(gameHero.dy) < 0.1) {
                                    if (gameHero._level == null) {
                                        var145 = null;
                                    } else {
                                        var145 = gameHero._level.map;
                                    }
                                    var147 = gameHero.cx;
                                    var148 = gameHero.cy;
                                    var34 = var147 >= 0 && var147 < var145.wid && var148 >= 0 && var148 < var145.hei && var145.collisions[var147 + var148 * var145.wid] & 512 != 0;
                                } else {
                                    var34 = false;
                                }
                            }
                        } else {
                            var34 = false;
                        }
                    } else {
                        var34 = false;
                    }
                } else {
                    var34 = false;
                }
                if (var34) {
                    this.nextSkill();
                    this.walking = false;
                    if (this.skillsPattern[this.currentSkill] == "dashAtk" && (!this.dashPhase || this.onWall && !this.earlyDashPhase) && !this.cd.fastCheck.exists(153092096) && !this.cd.fastCheck.exists(-1715470336)) {
                        this.findSpotInBossRoom();
                        this.startDashPhase({ cx: this.spotInBossRoom.cx, cy: this.spotInBossRoom.cy, h: 1 }, true);
                    }
                    return;
                }
            } else {
                if (this.aTarget.cx + this.aTarget.xr < this.cx + this.xr) {
                    if (this.onDirChange != null && this.dir != -1) {
                        this.onDirChange(-1);
                    }
                    this.dir = -1;
                } else {
                    if (this.onDirChange != null && this.dir != 1) {
                        this.onDirChange(1);
                    }
                    this.dir = 1;
                }
            }
            if (super.insideRoom() && this.queuedOldSkill == null) {
                if (!this.cd.fastCheck.exists(-1719664640)) {
                    cd2 = this.cd;
                    var189 = Math.ffloor(2.5 * this.cd.baseFps * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(-1719664640);
                    if (get2 == null || var189 >= get2.frames || !false) {
                        if (var189 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var189;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(-1719664640, var189);
                                cd2.fastCheck.set(-1719664640, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                }
                if (this.aTarget.get_pf() == super.get_pf() && Math.abs(this.aTarget.cx - this.cx) < 5.0 && !super.hasSkillCharging()) {
                    oldSkill = super.getOldSkill("atkA");
                    if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "atkA";
                    }
                    Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                    cd3 = this.cd;
                    get3 = cd3.fastCheck.get(-1717567488);
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                    cd4 = this.cd;
                    get4 = cd4.fastCheck.get(-1719664640);
                    if (get4 != null) {
                        cd4.cdList.remove(get4);
                        get4.frames = 0.0;
                        cd4.fastCheck.remove(get4.k);
                    }
                } else {
                    if (Math.abs(this.aTarget.cx - this.cx) < 5.0) {
                        anim = this.spr.get_anim();
                        if (!anim.destroyed && anim.stack.length > 0) {
                            var262 = anim.stack[0].group;
                        } else {
                            var262 = null;
                        }
                        if (var262 == "run") {
                            this.spr.get_anim().stopWithStateAnims();
                        }
                        if (!this.cd.fastCheck.exists(-1717567488)) {
                            cd5 = this.cd;
                            var276 = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
                            get5 = cd5.fastCheck.get(-1717567488);
                            if (get5 == null || var276 >= get5.frames || !false) {
                                if (var276 <= 0.0 && get5 != null) {
                                    if (get5 != null) {
                                        cd5.cdList.remove(get5);
                                        get5.frames = 0.0;
                                        cd5.fastCheck.remove(get5.k);
                                    }
                                } else {
                                    if (get5 != null) {
                                        get5.frames = var276;
                                    } else {
                                        cdInst2 = new tool.Cooldown.CdInst(-1717567488, var276);
                                        cd5.fastCheck.set(-1717567488, cdInst2);
                                        cd5.cdList.push(cdInst2);
                                    }
                                }
                            }
                        }
                        return;
                    }
                    dir2 = this.dir;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    this.dx = dir2 * cast(this._infos.props.speed, Float);
                    if (this.frict >= 0.99) {
                        super.enableAllPhysics();
                    }
                    if (this.cd.fastCheck.exists(-1717567488)) {
                        cd6 = this.cd;
                        get6 = cd6.fastCheck.get(-1717567488);
                        if (get6 != null) {
                            cd6.cdList.remove(get6);
                            get6.frames = 0.0;
                            cd6.fastCheck.remove(get6.k);
                        }
                    }
                    anim2 = this.spr.get_anim();
                    if (!anim2.destroyed && anim2.stack.length > 0) {
                        var334 = anim2.stack[0].group;
                    } else {
                        var334 = null;
                    }
                    if (var334 != "run") {
                        this.walking = true;
                        this.spr.get_anim().play("run", null, null).loop(null);
                    }
                }
            }
            return;
        }
    }

    public function dashPhaseSpinning(): Void {
        var var75: String;
        if (!this.dashPhase || !this.spinning || this.targetWallPos == null) {
            return;
        }
        var is2: Bool = Std.is(this.move, tool.mv.MvFly);
        if (!is2) {
            this.move = new tool.mv.MvFly(this);
        }
        var offsetX: Int = 0;
        if (this.wallSide == "right") {
            offsetX = 1;
        } else {
            if (this.wallSide == "left") {
                offsetX = 0;
            }
        }
        var var13: Float = (this.targetWallPos.x + offsetX) * 24;
        var var14: Float = this.cy * 24;
        var var42: Float = (this.cx + this.xr) * 24.0;
        var var50: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        if (Math.sqrt((var42 - var13) * (var42 - var13) + (var50 - var14) * (var50 - var14)) <= 48.0) {
            super.cancelVelocities();
            super.setPosPixel((this.targetWallPos.x + offsetX) * 24, this.cy * 24);
            this.walking = false;
            this.spinning = false;
            this.move.stop();
            this.startClimbing();
        } else {
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                var75 = anim.stack[0].group;
            } else {
                var75 = null;
            }
            if (var75 != "spinAtk") {
                this.spr.get_anim().play("spinAtk", null, null).loop(null);
            }
            this.move.gotoPixel((this.targetWallPos.x + offsetX) * 24, this.targetWallPos.y * 24, true);
        }
    }

    public function cineDashPhaseSpinning(): Void {
        var cd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var85: String;
        if (!this.cd.fastCheck.exists(511705088)) {
            return;
        }
        var var9: Float = this.cineTargetWallPos.x * 24;
        var var10: Float = this.cineTargetWallPos.y * 24;
        var var40: Float = (this.cx + this.xr) * 24.0;
        var var48: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        if (Math.sqrt((var40 - var9) * (var40 - var9) + (var48 - var10) * (var48 - var10)) <= 48.0) {
            if (this.cd.fastCheck.exists(511705088)) {
                cd2 = this.cd;
                get2 = cd2.fastCheck.get(511705088);
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            }
            super.cancelVelocities();
            this.hasGravity = true;
            this.move.stop();
            super.enableAllPhysics();
            this._level.viewport.shakeS(1.0, 0.2, 0.5);
            this.spr.get_anim().play("jumpLand", null, null).stopOnLastFrame();
            super.bump(0.7, 0.0, null);
            this.cineTargetWallPos = null;
        } else {
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                var85 = anim.stack[0].group;
            } else {
                var85 = null;
            }
            if (var85 != "spinAtk") {
                this.spr.get_anim().play("spinAtk", null, null).loop(null);
            }
            this.move.gotoPixel(this.cineTargetWallPos.x * 24, this.cineTargetWallPos.y * 24, true);
        }
    }

    public function forceTeleport(): Bool {
        var x2: Int;
        var var57: tool.DecisionHelper.DecisionElement;
        var var86: Int;
        var var88: tool.DecisionHelper.DecisionElement;
        var item2: Int;
        var var115: tool.DecisionHelper.DecisionElement;
        var var149: Int;
        var var152: tool.DecisionHelper.DecisionElement;
        var dhElementsCount5: Int;
        var item3: Int;
        var var183: Int;
        var var185: Int;
        var var187: tool.DecisionHelper.DecisionElement;
        var teleportTo2: tool.CPoint;
        var walkY2: Int;
        var pfCells: Array<Int> = ([] : Array<Int>);
        if (this.aTarget != null && this.aTarget.get_pf() != null) {
            var pf: Platform = this.aTarget.get_pf();
            var x: { function hasNext(): Bool; function next(): Int; } = new IntIterator(pf.left, pf.left + pf.wid - 1 + 1);
            while (x.hasNext()) {
                x2 = x.next();
                pfCells.push(x2);
            }
            var dh: tool.DecisionHelper = new tool.DecisionHelper((cast pfCells : Array<Dynamic>));
            var dhElementsCount: Int = dh.elementsCount;
            for (var53 in 0...dhElementsCount) {
                if (!dh.all[var53].out) {
                    var57 = dh.all[var53];
                    var57.score += (cast(dh.all[var53].item, Int) == this.aTarget.cx ? -10.0 : 0.0);
                }
            }
            var dhElementsCount2: Int = dh.elementsCount;
            for (var70 in 0...dhElementsCount2) {
                if (!dh.all[var70].out) {
                    var86 = (cast(dh.all[var70].item, Int) : Int) - this.aTarget.cx;
                    var88 = dh.all[var70];
                    var88.score += ((var86 < 0 ? -var86 : var86) < 3 ? -5.0 : 0.0);
                }
            }
            var dhElementsCount3: Int = dh.elementsCount;
            for (var99 in 0...dhElementsCount3) {
                if (!dh.all[var99].out) {
                    item2 = cast(dh.all[var99].item, Int);
                    var115 = dh.all[var99];
                    var115.score += (this.aTarget.dir == -1 && this.aTarget.cx < item2 || this.aTarget.dir == 1 && item2 < this.aTarget.cx ? 3.0 : 0.0);
                }
            }
            var dhElementsCount4: Int = dh.elementsCount;
            for (var133 in 0...dhElementsCount4) {
                if (!dh.all[var133].out) {
                    var149 = (cast(dh.all[var133].item, Int) : Int) - this.aTarget.cx;
                    var152 = dh.all[var133];
                    var152.score += -(var149 < 0 ? -var149 : var149);
                }
            }
            for (sis in this.manager.activeAmazon) {
                if (sis != null && sis.amazon != this) {
                    dhElementsCount5 = dh.elementsCount;
                    for (var169 in 0...dhElementsCount5) {
                        if (!dh.all[var169].out) {
                            item3 = cast(dh.all[var169].item, Int);
                            var183 = item3 - (sis.amazon.cx : Int);
                            var185 = item3 - (sis.amazon.cx : Int);
                            var187 = dh.all[var169];
                            var187.score += 1.0 / ((var183 < 0 ? -var183 : var183) * (var185 < 0 ? -var185 : var185)) * -35.0;
                        }
                    }
                }
            }
            var x1: Null<Int> = dh.getBest();
            if (x1 != null) {
                this.walking = false;
                if (this.teleportTo == null) {
                    this.teleportTo = new tool.CPoint(0, 0);
                }
                teleportTo2 = this.teleportTo;
                walkY2 = this.aTarget.get_pf().walkY;
                teleportTo2.cx = cast(x1, Int);
                teleportTo2.cy = walkY2;
                super.getOldSkill("teleport").prepare(null);
                return true;
            }
        }
        return false;
    }

    public function scream(): Void {
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_amazon_b_yell.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
    }

    public override function onLeaveMap(): Void {
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(511705088)) {
            this.cineDashPhaseSpinning();
        }
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.aTarget != null && Std.is(this.aTarget, en.Hero) && this.nemesisTarget != this.aTarget) {
            super.setNemesisTarget(this.aTarget);
        }
    }

    public override function fixedUpdate(): Void {
        var var9: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var24: Float = 0.06 * this.cd.baseFps;
        if (cd2.fastCheck.exists(597688320)) {
            var9 = true;
        } else {
            var var27: Float = Math.ffloor(var24 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(597688320);
            if (get2 == null || var27 >= get2.frames || !false) {
                if (var27 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var27;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(597688320, var27);
                        cd2.fastCheck.set(597688320, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (var9 && this.cd.fastCheck.exists(1688207360)) {
            tool.OnionSkin.fromEntity(this, null, 16711680, 0.15);
        }
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        var basePrevent: Bool = super.tryToPreventDeath(a, prevLife);
        if (basePrevent) {
            return true;
        }
        this.life = 1;
        this._level.viewport.track(this, null);
        super.lockAiS(99999.0);
        var teleportSkill: OldSkill = super.getOldSkill("teleport");
        teleportSkill.ignoreInterrupt = false;
        super.interruptSkills();
        teleportSkill.ignoreInterrupt = true;
        if (this.spinning || this.onWall) {
            this.stopDashPhase();
        }
        super.cancelVelocities();
        super.setPosCase(this.cx + this.dir, this.cy, null, null);
        this.setAffectS(27, 99999.0, 0.0, null);
        this.setAffectS(80, 99999.0, 0.0, null);
        this.setAffectS(76, 99999.0, 0.0, null);
        Boot.ME.slowMo(1.5, 0.3, true, false);
        super.enableRepelling();
        super.enableAllPhysics();
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        gc.cm.__add(() -> this.startDeathAnim(), 0, null);
        gc.cm.__add(function() {
        var arg0Cd: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(-1719664640);
        if (get2 != null) {
            arg0Cd.cdList.remove(get2);
            get2.frames = 0.0;
            arg0Cd.fastCheck.remove(get2.k);
        }
    }, 0, null);
        gc.cm.__add(function() {
        var arg0Cd: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(-1717567488);
        if (get2 != null) {
            arg0Cd.cdList.remove(get2);
            get2.frames = 0.0;
            arg0Cd.fastCheck.remove(get2.k);
        }
    }, 0, null);
        gc.cm.__add(() -> this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_amazon_defeat.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        if (this.manager.activeAmazon.length == 1) {
            gc.cm.__add((__anon_27067).bind(__ClosureCtx_12043.Ctx(gc, this)), 0, null);
            gc.cm.__add(__anon_27069, 0, "deathAnim");
            gc.cm.__add((__anon_27070).bind(__ClosureCtx_12043.Ctx(gc, this)), 0, null);
            gc.cm.__add((__anon_27072).bind(__ClosureCtx_12043.Ctx(gc, this)), 0, null);
        } else {
            gc.cm.__add(() -> this.checkForBossRushEnrage(), 0, null);
            gc.cm.__add(() -> this.spr.get_anim().play("death", null, null).stopOnLastFrame(), 0, null);
            gc.cm.__add(__anon_27076, 1300, null);
            gc.cm.__add((__anon_27077).bind(__ClosureCtx_12043.Ctx(gc, this)), 0, null);
            gc.cm.__add((__anon_27079).bind(__ClosureCtx_12043.Ctx(gc, this)), 0, null);
        }
        gc.cm.__add(__anon_27081, 350, null);
        gc.cm.__add(() -> this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_amazon_die.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        gc.cm.__add(() -> this.kill(), 0, null);
        gc.cm.__add(() -> gc.destroyed = true, 0, null);
        return true;
    }

    public override function onDie(): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.onDie();
        this._level.fx.heavyMobDeath(this, 6785688);
        en.BodyPart.fromEntity(this, [5669022], 2.0, null, null, null, null, null, null);
        en.BodyPart.fromEntity(this, [5669022], 2.0, null, null, null, null, null, null);
        Boot.ME.slowMo(1.5, 0.35, true, false);
        if (this._level.game.hero != null) {
            var heroCd: tool.Cooldown = this._level.game.hero.cd;
            var var67: Float = Math.ffloor(this._level.game.hero.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(1809842176);
            if (get2 == null || var67 >= get2.frames || !false) {
                if (var67 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        heroCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        heroCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var67;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1809842176, var67);
                        heroCd.fastCheck.set(1809842176, cdInst);
                        heroCd.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public override function applyBossRushModifier(bossRushProps: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }): Void {
        super.applyBossRushModifier(bossRushProps);
        super.setColorMap("ServanteC", "bossRushHard", null);
        if (bossRushProps.speed != null) {
            this.brutalBossRushModifiers.dashSpeedMultiplier = cast(bossRushProps.speed, Float);
        }
        if (bossRushProps.charge != null) {
            this.brutalBossRushModifiers.dashChargeMultiplier = cast(bossRushProps.charge, Float);
        }
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.sbFx != null) {
            var sbFx2: HSpriteBatch = this.sbFx;
            if (sbFx2 != null && sbFx2.parent != null) {
                sbFx2.parent.removeChild(sbFx2);
            }
            this.sbFx = null;
        }
    }

    public override function getCLID(): Int {
        return en.mob.AmazonBrutal.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var fbits: Int;
        var out5: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var out6: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out7: haxe.io.BytesBuffer;
        var out8: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out9: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var out10: haxe.io.BytesBuffer;
        var out11: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var out12: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var out13: haxe.io.BytesBuffer;
        var out16: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var out17: haxe.io.BytesBuffer;
        var b14: hl.Bytes;
        var pos14: Int;
        var out18: haxe.io.BytesBuffer;
        var out20: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos16: Int;
        var out21: haxe.io.BytesBuffer;
        var b17: hl.Bytes;
        var pos17: Int;
        var out22: haxe.io.BytesBuffer;
        var bytesAlignBuffer: hl.Bytes;
        var bytesAlignBuffer2: hl.Bytes;
        super.serialize(__ctx);
        var var3: Int = (this.forcedTp ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var var27: Int = (this.earlyDashPhase ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out3.b);
        var pos3: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos3 + 1;
        b3[pos3] = var27;
        var v: { var x: Int; var y: Int; } = this.targetWallPos;
        if (v == null) {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out4.b);
            var pos4: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos4 + 1;
            b4[pos4] = 0;
        } else {
            fbits = 0;
            var var46: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                out5 = __ctx.out;
                if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                    (@:privateAccess out5.__expand(0));
                }
                b5 = (@:privateAccess out5.b);
                pos5 = (@:privateAccess out5.pos);
                @:privateAccess out5.pos = pos5 + 1;
                b5[pos5] = var46;
            } else {
                out6 = __ctx.out;
                if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                    (@:privateAccess out6.__expand(0));
                }
                b6 = (@:privateAccess out6.b);
                pos6 = (@:privateAccess out6.pos);
                @:privateAccess out6.pos = pos6 + 1;
                b6[pos6] = 128;
                out7 = __ctx.out;
                if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                    (@:privateAccess out7.__expand(0));
                }
                (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), var46);
                @:privateAccess out7.pos += 4;
            }
            var vX: Int = v.x;
            if (vX >= 0 && vX < 128) {
                out8 = __ctx.out;
                if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                    (@:privateAccess out8.__expand(0));
                }
                b7 = (@:privateAccess out8.b);
                pos7 = (@:privateAccess out8.pos);
                @:privateAccess out8.pos = pos7 + 1;
                b7[pos7] = vX;
            } else {
                out9 = __ctx.out;
                if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                    (@:privateAccess out9.__expand(0));
                }
                b8 = (@:privateAccess out9.b);
                pos8 = (@:privateAccess out9.pos);
                @:privateAccess out9.pos = pos8 + 1;
                b8[pos8] = 128;
                out10 = __ctx.out;
                if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                    (@:privateAccess out10.__expand(0));
                }
                (@:privateAccess out10.b).setI32((@:privateAccess out10.pos), vX);
                @:privateAccess out10.pos += 4;
            }
            var vY: Int = v.y;
            if (vY >= 0 && vY < 128) {
                out11 = __ctx.out;
                if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                    (@:privateAccess out11.__expand(0));
                }
                b9 = (@:privateAccess out11.b);
                pos9 = (@:privateAccess out11.pos);
                @:privateAccess out11.pos = pos9 + 1;
                b9[pos9] = vY;
            } else {
                out12 = __ctx.out;
                if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                    (@:privateAccess out12.__expand(0));
                }
                b10 = (@:privateAccess out12.b);
                pos10 = (@:privateAccess out12.pos);
                @:privateAccess out12.pos = pos10 + 1;
                b10[pos10] = 128;
                out13 = __ctx.out;
                if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                    (@:privateAccess out13.__expand(0));
                }
                (@:privateAccess out13.b).setI32((@:privateAccess out13.pos), vY);
                @:privateAccess out13.pos += 4;
            }
        }
        var var138: Int = (this.walking ? 1 : 0);
        var out14: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
            (@:privateAccess out14.__expand(0));
        }
        var b11: hl.Bytes = (@:privateAccess out14.b);
        var pos11: Int = (@:privateAccess out14.pos);
        @:privateAccess out14.pos = pos11 + 1;
        b11[pos11] = var138;
        var wallSide2: String = this.wallSide;
        if (wallSide2 == null) {
            var out15: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                (@:privateAccess out15.__expand(0));
            }
            var b12: hl.Bytes = (@:privateAccess out15.b);
            var pos12: Int = (@:privateAccess out15.pos);
            @:privateAccess out15.pos = pos12 + 1;
            b12[pos12] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(wallSide2, null);
            var var158: Int = ofString2.length + 1;
            if (var158 >= 0 && var158 < 128) {
                out16 = __ctx.out;
                if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                    (@:privateAccess out16.__expand(0));
                }
                b13 = (@:privateAccess out16.b);
                pos13 = (@:privateAccess out16.pos);
                @:privateAccess out16.pos = pos13 + 1;
                b13[pos13] = var158;
            } else {
                out17 = __ctx.out;
                if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                    (@:privateAccess out17.__expand(0));
                }
                b14 = (@:privateAccess out17.b);
                pos14 = (@:privateAccess out17.pos);
                @:privateAccess out17.pos = pos14 + 1;
                b14[pos14] = 128;
                out18 = __ctx.out;
                if ((@:privateAccess out18.size) < (@:privateAccess out18.pos) + 4) {
                    (@:privateAccess out18.__expand(0));
                }
                (@:privateAccess out18.b).setI32((@:privateAccess out18.pos), var158);
                @:privateAccess out18.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        __ctx.addKnownRef(this.spotInBossRoom);
        var v1: { var dashChargeMultiplier: Float; var dashSpeedMultiplier: Float; } = this.brutalBossRushModifiers;
        if (v1 == null) {
            var out19: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                (@:privateAccess out19.__expand(0));
            }
            var b15: hl.Bytes = (@:privateAccess out19.b);
            var pos15: Int = (@:privateAccess out19.pos);
            @:privateAccess out19.pos = pos15 + 1;
            b15[pos15] = 0;
        } else {
            fbits = 0;
            var var203: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                out20 = __ctx.out;
                if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                    (@:privateAccess out20.__expand(0));
                }
                b16 = (@:privateAccess out20.b);
                pos16 = (@:privateAccess out20.pos);
                @:privateAccess out20.pos = pos16 + 1;
                b16[pos16] = var203;
            } else {
                out21 = __ctx.out;
                if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                    (@:privateAccess out21.__expand(0));
                }
                b17 = (@:privateAccess out21.b);
                pos17 = (@:privateAccess out21.pos);
                @:privateAccess out21.pos = pos17 + 1;
                b17[pos17] = 128;
                out22 = __ctx.out;
                if ((@:privateAccess out22.size) < (@:privateAccess out22.pos) + 4) {
                    (@:privateAccess out22.__expand(0));
                }
                (@:privateAccess out22.b).setI32((@:privateAccess out22.pos), var203);
                @:privateAccess out22.pos += 4;
            }
            var v1DashChargeMultiplier: Float = v1.dashChargeMultiplier;
            var out23: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out23.size) < (@:privateAccess out23.pos) + 4) {
                (@:privateAccess out23.__expand(0));
            }
            if ((@:privateAccess out23.pos) & 3 == 0) {
                (@:privateAccess out23.b).setF32((@:privateAccess out23.pos), v1DashChargeMultiplier);
            } else {
                bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer.setF32(0, v1DashChargeMultiplier);
                ((@:privateAccess out23.b)).blit((@:privateAccess out23.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out23.pos += 4;
            var v1DashSpeedMultiplier: Float = v1.dashSpeedMultiplier;
            var out24: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out24.size) < (@:privateAccess out24.pos) + 4) {
                (@:privateAccess out24.__expand(0));
            }
            if ((@:privateAccess out24.pos) & 3 == 0) {
                (@:privateAccess out24.b).setF32((@:privateAccess out24.pos), v1DashSpeedMultiplier);
            } else {
                bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer2.setF32(0, v1DashSpeedMultiplier);
                ((@:privateAccess out24.b)).blit((@:privateAccess out24.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out24.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("forcedTp");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("earlyDashPhase");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("targetWallPos");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var7: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(2);
        var7[0] = cast { name: "x", opt: false, type: hxbit.PropTypeDesc.PInt };
        var7[1] = cast { name: "y", opt: false, type: hxbit.PropTypeDesc.PInt };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var7)));
        schema.fieldsNames.push("walking");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("wallSide");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("spotInBossRoom");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.CPoint"));
        schema.fieldsNames.push("brutalBossRushModifiers");
        var schemaFieldsTypes2: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var60: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(2);
        var60[0] = cast { name: "dashChargeMultiplier", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var60[1] = cast { name: "dashSpeedMultiplier", opt: false, type: hxbit.PropTypeDesc.PFloat };
        schemaFieldsTypes2.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var60)));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.AmazonBrutal.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.tryToPreventDeathBool = false;
        this.forcedTp = false;
        this.earlyDashPhase = false;
        this.skillsPattern = ["dashAtk", "dashAtk", "melee"];
        this.lastWall = null;
        this.walking = false;
        this.wallSide = "";
        this.hitCountOnDash = 0;
        this.stoppedDashFromFrost = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var13: String;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.forcedTp = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.earlyDashPhase = input3.get(inPos3) != 0;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var34: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var36: Int = input4.get(inPos4);
        if (var36 == 128) {
            var36 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var36;
        if (var36 == 0) {
            this.targetWallPos = null;
        } else {
            fbits--;
            var input5: haxe.io.Bytes = __ctx.input;
            var inPos5: Int = __ctx.inPos;
            var var45: Int = inPos5;
            __ctx.inPos = inPos5 + 1;
            var x: Int = input5.get(inPos5);
            if (x == 128) {
                x = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var input6: haxe.io.Bytes = __ctx.input;
            var inPos6: Int = __ctx.inPos;
            var var11: Int = inPos6;
            __ctx.inPos = inPos6 + 1;
            var y: Int = input6.get(inPos6);
            if (y == 128) {
                y = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            this.targetWallPos = { x: x, y: y };
        }
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        __ctx.inPos = inPos7 + 1;
        this.walking = input7.get(inPos7) != 0;
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos;
        var var72: Int = inPos8;
        __ctx.inPos = inPos8 + 1;
        var var74: Int = input8.get(inPos8);
        if (var74 == 128) {
            var74 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var74 == 0) {
            var13 = null;
        } else {
            var13 = __ctx.input.getString(__ctx.inPos, var74 - 1, null);
            __ctx.inPos += var74 - 1;
        }
        this.wallSide = var13;
        this.spotInBossRoom = (cast __ctx.getRef(tool.CPoint, tool.CPoint.__clid) : tool.CPoint);
        var input9: haxe.io.Bytes = __ctx.input;
        var inPos9: Int = __ctx.inPos;
        var var92: Int = inPos9;
        __ctx.inPos = inPos9 + 1;
        var var94: Int = input9.get(inPos9);
        if (var94 == 128) {
            var94 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        fbits = var94;
        if (var94 == 0) {
            this.brutalBossRushModifiers = null;
        } else {
            fbits--;
            var dashChargeMultiplier: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var dashSpeedMultiplier: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.brutalBossRushModifiers = { dashChargeMultiplier: dashChargeMultiplier, dashSpeedMultiplier: dashSpeedMultiplier };
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.AmazonBrutal.__eclids;
    }

    public static function __anon_27037(arg0: __ClosureCtx_12019, inf: Float): Void {
        var var27: Float;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_12019.Ctx(__param, _): __param; }).cd;
        var bossRushModifiers2: { var enabled: Bool; var modifiersEnabled: Bool; } = (switch (arg0) { case __ClosureCtx_12019.Ctx(__param, _): __param; }).bossRushModifiers;
        if (bossRushModifiers2.enabled) {
            var bossRushModifiers3: { var enabled: Bool; var modifiersEnabled: Bool; } = (switch (arg0) { case __ClosureCtx_12019.Ctx(__param, _): __param; }).bossRushModifiers;
            if (!bossRushModifiers3.modifiersEnabled) {
                var27 = cast((switch (arg0) { case __ClosureCtx_12019.Ctx(_, __param): __param; }).props.stunTime, Float) * 1.4;
            } else {
                var27 = cast((switch (arg0) { case __ClosureCtx_12019.Ctx(_, __param): __param; }).props.stunTime, Float);
            }
        } else {
            var27 = cast((switch (arg0) { case __ClosureCtx_12019.Ctx(_, __param): __param; }).props.stunTime, Float);
        }
        var var37: Float = Math.ffloor(var27 * (switch (arg0) { case __ClosureCtx_12019.Ctx(__param, _): __param; }).cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(618659840);
        if (get2 == null || var37 >= get2.frames || !false) {
            if (var37 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var37;
                } else {
                    cdInst = new tool.Cooldown.CdInst(618659840, var37);
                    cd2.fastCheck.set(618659840, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var activeAmazonLength: Int = (switch (arg0) { case __ClosureCtx_12019.Ctx(__param, _): __param; }).manager.activeAmazon.length;
        if (activeAmazonLength == 1) {
            var cd3: tool.Cooldown = (switch (arg0) { case __ClosureCtx_12019.Ctx(__param, _): __param; }).cd;
            var var68: Float = Math.ffloor(cast((switch (arg0) { case __ClosureCtx_12019.Ctx(_, __param): __param; }).props.stunTime, Float) * (switch (arg0) { case __ClosureCtx_12019.Ctx(__param, _): __param; }).cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(-1721761792);
            if (get3 == null || var68 >= get3.frames || !false) {
                if (var68 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var68;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(-1721761792, var68);
                        cd3.fastCheck.set(-1721761792, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
        }
        (switch (arg0) { case __ClosureCtx_12019.Ctx(__param, _): __param; }).move.stop();
    }

    public static function __anon_27038(arg0: __ClosureCtx_12019, inf: Entity): Void {
        var power2: Dynamic = (switch (arg0) { case __ClosureCtx_12019.Ctx(_, __param): __param; }).power;
        var var18: Int = Std.int(((switch (arg0) { case __ClosureCtx_12019.Ctx(__param, _): __param; }).brutalityTier + (switch (arg0) { case __ClosureCtx_12019.Ctx(__param, _): __param; }).survivalTier + (switch (arg0) { case __ClosureCtx_12019.Ctx(__param, _): __param; }).tacticTier) / 3.0);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob((switch (arg0) { case __ClosureCtx_12019.Ctx(__param, _): __param; }), power2, var18);
        tool.atk.AttackUtils.hit(a, inf);
    }

    public static function __anon_27051(arg0: __ClosureCtx_12022): Void {
        var var5: Bool = (switch (arg0) { case __ClosureCtx_12022.Ctx(_, _, __param): __param; })[0];
        if (var5) {
            return;
        }
        var var14: Array<Dynamic> = (switch (arg0) { case __ClosureCtx_12022.Ctx(_, _, __param): __param; });
        var14[0] = true;
        (switch (arg0) { case __ClosureCtx_12022.Ctx(_, __param, _): __param; }).playReleaseSfx(null, function(): Bool {
        var oldSkill: OldSkill;
        if (!(switch (arg0) { case __ClosureCtx_12022.Ctx(__param, _, _): __param; }).spinning) {
            oldSkill = (switch (arg0) { case __ClosureCtx_12022.Ctx(__param, _, _): __param; }).getOldSkill("dashAtk");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "dashAtk";
            }
        } else {
            return true;
        }
        return Std.downcast(oldSkill, tool.skill.OldMobSkill).chargeF > 0.0;
    }, true, 0.0, null);
    }

    public static function __anon_27060(arg0: __ClosureCtx_12032): Void {
        var var128: String;
        var var131: tool.Cooldown;
        var var38: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        (switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; })._level.fx.entityTeleport(((switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).hei * 0.5, ((switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).teleportTo.cx + 0.5) * 24.0 * 24.0, (((switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).teleportTo.cy + 0.5) * 24.0 + 1.0) * 24.0 - (switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).hei * 0.5, 16612096);
        (switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).spr.get_anim().play((switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).infTeleport.execAnim, null, null).onEnd(() -> (switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).spr.get_anim().stopWithStateAnims());
        if (!(switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).tpAwayFromHeroBool) {
            if ((switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).fledChase) {
                (switch (arg0) { case __ClosureCtx_12032.Ctx(_, __param): __param; }).playReleaseSfx(null, null, false, 0.0, null);
                (switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).setPosCase((switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).teleportTo.cx, (switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).teleportTo.cy, null, null);
            } else {
                (switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).setPosCase((switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).teleportTo.cx, (switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).teleportTo.cy, null, null);
                (switch (arg0) { case __ClosureCtx_12032.Ctx(_, __param): __param; }).playReleaseSfx(null, null, false, 0.0, null);
            }
        } else {
            (switch (arg0) { case __ClosureCtx_12032.Ctx(_, __param): __param; }).playReleaseSfx(null, null, false, 0.0, null);
            (switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).setPosCase((switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).teleportTo.cx, (switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).teleportTo.cy, null, null);
        }
        (switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).nextIsTPBool = false;
        (switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).onWall = false;
        if (!(switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).cd.fastCheck.exists(1056964608)) {
            if ((switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).cd.fastCheck.exists(153092096)) {
                var128 = (switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).skillsPattern[(switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).currentSkill];
                if (var128 == "dashAtk") {
                    (switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).startClimbing();
                    var131 = (switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).cd;
                    var38 = var131.fastCheck.get(1056964608);
                    if (var38 != null) {
                        var131.cdList.remove(var38);
                        var38.frames = 0.0;
                        var131.fastCheck.remove(var38.k);
                    }
                }
            }
        } else {
            var128 = (switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).skillsPattern[(switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).currentSkill];
            if (var128 == "dashAtk") {
                (switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).startClimbing();
                var131 = (switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).cd;
                var38 = var131.fastCheck.get(1056964608);
                if (var38 != null) {
                    var131.cdList.remove(var38);
                    var38.frames = 0.0;
                    var131.fastCheck.remove(var38.k);
                }
            }
        }
        (switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).tpResistance(false);
        if (!(switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).onWall) {
            var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).cd;
            var var158: Float = Math.ffloor(cast((switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).infTeleport.props.stunTime, Float) * (switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(618659840);
            if (get2 == null || var158 >= get2.frames || !false) {
                if (var158 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var158;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(618659840, var158);
                        cd2.fastCheck.set(618659840, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        (switch (arg0) { case __ClosureCtx_12032.Ctx(__param, _): __param; }).unlockAi();
    }

    public static function __anon_27067(gc: __ClosureCtx_12043): Void {
        (switch (gc) { case __ClosureCtx_12043.Ctx(_, __param): __param; }).spr.get_anim().play("death", null, null).onEnd(() -> (switch (gc) { case __ClosureCtx_12043.Ctx(__param, _): __param; }).cm.signal("deathAnim")).stopOnLastFrame();
    }

    public static function __anon_27069(): Void {
    }

    public static function __anon_27070(gc: __ClosureCtx_12043): Void {
        (switch (gc) { case __ClosureCtx_12043.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_12043.Ctx(_, __param): __param; })._level.viewport.shakeS(0.1, 1.1, 3.0), 1600, null);
    }

    public static function __anon_27072(gc: __ClosureCtx_12043): Void {
        (switch (gc) { case __ClosureCtx_12043.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_12043.Ctx(_, __param): __param; })._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/stomp_floorbreak.wav", hxd.res.Sound) : hxd.res.Sound), ((switch (gc) { case __ClosureCtx_12043.Ctx(_, __param): __param; }).cx + (switch (gc) { case __ClosureCtx_12043.Ctx(_, __param): __param; }).xr) * 24.0, ((switch (gc) { case __ClosureCtx_12043.Ctx(_, __param): __param; }).cy + (switch (gc) { case __ClosureCtx_12043.Ctx(_, __param): __param; }).yr) * 24.0 - (switch (gc) { case __ClosureCtx_12043.Ctx(_, __param): __param; }).hei * 0.5, null, null, null), 1600, null);
    }

    public static function __anon_27076(): Void {
    }

    public static function __anon_27077(gc: __ClosureCtx_12043): Void {
        (switch (gc) { case __ClosureCtx_12043.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_12043.Ctx(_, __param): __param; })._level.viewport.shakeS(0.1, 1.1, 3.0), 1600, null);
    }

    public static function __anon_27079(gc: __ClosureCtx_12043): Void {
        (switch (gc) { case __ClosureCtx_12043.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_12043.Ctx(_, __param): __param; })._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/stomp_floorbreak.wav", hxd.res.Sound) : hxd.res.Sound), ((switch (gc) { case __ClosureCtx_12043.Ctx(_, __param): __param; }).cx + (switch (gc) { case __ClosureCtx_12043.Ctx(_, __param): __param; }).xr) * 24.0, ((switch (gc) { case __ClosureCtx_12043.Ctx(_, __param): __param; }).cy + (switch (gc) { case __ClosureCtx_12043.Ctx(_, __param): __param; }).yr) * 24.0 - (switch (gc) { case __ClosureCtx_12043.Ctx(_, __param): __param; }).hei * 0.5, null, null, null), 1600, null);
    }

    public static function __anon_27081(): Void {
    }
}
