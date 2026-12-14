// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

enum __ClosureCtx_13172 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: tool.skill.OldMobSkill, arg2: en.mob.HauntedArmor);
}

class HauntedArmor extends en.Mob {
    public static var __eclids: Array<Int> = [62075, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.HauntedArmor);

    public var canWakeUp: Bool;
    public var awaken: Bool;
    public var throwInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var throwAtk: tool.skill.OldMobSkill;
    public var fakeStatue: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, canWakeUp: Bool) {
        super(lvl, x, y, "HauntedArmor", dmgTier, lifeTier);
        this.canWakeUp = canWakeUp;
        this.awaken = false;
        super.set_targetable(false);
        super.setAffectS(5, 99999.0, 0.0, null);
        this.hei = 72.0;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, canWakeUp: Bool): en.mob.HauntedArmor {
        var e: en.mob.HauntedArmor = new en.mob.HauntedArmor(lvl, x, y, dmgTier, lifeTier, canWakeUp);
        e.init();
        return e;
    }

    public override function setPosPixel(x: Float, y: Float): Void {
        super.setPosPixel(x, y);
        var fakeStatue2: HSprite = this.fakeStatue;
        fakeStatue2.posChanged = true;
        fakeStatue2.x = this.spr.x;
        fakeStatue2.posChanged = true;
        fakeStatue2.y = this.spr.y;
    }

    public function shouldRun(): Bool {
        var var12: Bool;
        var dir2: Int;
        var var15: Int;
        if (this.aTarget != null) {
            var aTarget2: Entity = this.aTarget;
            var var21: Float = aTarget2.cx + aTarget2.xr - (this.cx + this.xr);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var12 = (var21 < 0.0 ? -var21 : var21) > cast(this._infos.props.far, Float);
        } else {
            var12 = false;
        }
        if (var12) {
            var aTarget3: Entity = this.aTarget;
            dir2 = this.dir;
            if (aTarget3 == null) {
                var15 = this.dir;
            } else {
                var15 = ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
        } else {
            return false;
        }
        return dir2 == var15;
    }

    public override function getMoveSpeedMul(): Float {
        var var9: Null<Float>;
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        if (this.shouldRun()) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var9 = this._infos.props.speed;
        } else {
            var9 = cast 1;
        }
        return moveSpeedMul * cast(var9, Float);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/HauntedArmor.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/HauntedArmor0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("statuePose", 6, null, () -> !this.awaken, true, null);
        this.spr.get_anim().registerStateAnim("fall", 4, null, function(): Bool {
        var get2: LevelMap;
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
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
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
        return !var18;
    }, true, null);
        this.spr.get_anim().registerStateAnim("stun", 3, null, () -> this.affects[8].length > 0, true, null);
        this.spr.get_anim().registerStateAnim("land", 2, null, function(): Bool {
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
        this.spr.get_anim().registerStateAnim("run", 1, null, function(): Bool {
        if (this.shouldRun()) {
            return this.isWalking();
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
        this.spr.get_anim().registerTransition("statuePose", "idle", "statueToIdle", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunToIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "walk", "idleToWalk", null, null, null);
        this.spr.get_anim().registerTransition("atk", "idle", "atkToIdle", null, null, null);
        this.spr.color.w = 0.0;
        var var121: Null<Int> = 0;
        var var123: Null<Float> = 0.5;
        var var125: Null<Float> = 1.0;
        if (var125 == null) {
            var125 = 0.0;
        }
        if (var123 == null) {
            var123 = 0.0;
        }
        if (var121 == null) {
            var121 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "hauntedArmorStatue", var121, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var123, Float);
        pivot2.centerFactorY = cast(var125, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.fakeStatue = hSprite;
        var fakeStatue2: HSprite = this.fakeStatue;
        fakeStatue2.posChanged = true;
        fakeStatue2.x = (this.cx + this.xr) * 24.0;
        fakeStatue2.posChanged = true;
        fakeStatue2.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        this._level.scroller.addChildAt(this.fakeStatue, Const.DP_ROOM_WALLS);
        this._level.lDisp.applyLayerConf(this.fakeStatue, "MainBackWalls");
        super.disableOutline();
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        var fakeStatue2: HSprite = this.fakeStatue;
        if (fakeStatue2 != null && fakeStatue2.parent != null) {
            fakeStatue2.parent.removeChild(fakeStatue2);
        }
        this.fakeStatue = null;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var ccInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc");
        var ccAtk: tool.skill.OldMobSkill = super.createOldMobSkill(ccInf);
        ccAtk.addFrontRect(ccInf.radius, cast(ccInf.props.height, Float), null, null, null);
        ccAtk.dynOnChargeStart = () -> {
        this.spr.get_anim().play("idleToAtk", null, null).play(ccInf.chargeAnim, 99999, true);
        ccAtk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        ccAtk.dynOnExecute = (__anon_28044).bind(__ClosureCtx_13172.Ctx(ccInf, ccAtk, this), _);
        ccAtk.dynOnTouchEntity = (this_) -> tool.atk.AttackUtils.createFromMobAndHit(this, ccInf.power, null, this_);
        this.throwInf = super.getOldSkillInfos("throw");
        this.throwAtk = super.createOldMobSkill(this.throwInf);
        this.throwAtk.dynOnChargeStart = function() {
        this.throwAtk.playChargeSfx(null, null, false, 0.0, null);
        this.spr.get_anim().play(this.throwInf.chargeAnim, null, null);
    };
        this.throwAtk.dynOnExecute = function(ratio: Float) {
        this.throwAxe();
        this.throwAtk.playReleaseSfx(null, null, false, 0.0, null);
    };
    }

    public override function fixedUpdate(): Void {
        var var8: Float;
        var var32: Float;
        var var38: Float;
        var var51: Float;
        super.fixedUpdate();
        if (!this.awaken && this._level.game.hero.get_pf() != null && this._level.game.hero.get_pf() == super.get_pf()) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                var8 = 99999.0;
            } else {
                if (gameHero == null) {
                    var32 = 99999.0;
                } else {
                    var38 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var51 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                    var32 = var38 * var38 + var51 * var51;
                }
                var8 = Math.sqrt(var32);
            }
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            if (var8 < cast(this._infos.props.near, Float) && this._level.game.hero.canBeDetected()) {
                this.awake();
            }
        }
    }

    public override function inDetectArea(e: Entity): Bool {
        var d: Float;
        var var6: Float;
        var var68: Float;
        var var75: Float;
        var var88: Float;
        var var21: Bool;
        var var18: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var120: Bool;
        var var129: Int;
        var var142: Int;
        var var151: Int;
        var var164: Int;
        var var165: Int;
        var var31: Int;
        var var32: Int;
        var var33: Int;
        var var167: LevelMap;
        var var24: LevelMap;
        var var39: Bool;
        var var253: LevelMap;
        var var255: Int;
        var var258: Int;
        var var42: Bool;
        var var43: SpotFlags;
        var var263: Int;
        var var269: LevelMap;
        var var37: LevelMap;
        var var46: Bool;
        var var360: LevelMap;
        var var362: Int;
        var var365: Int;
        var var47: Bool;
        var var370: SpotFlags;
        var var374: Int;
        var var379: Bool;
        var var382: Int;
        var var383: Int;
        var var385: Int;
        var var387: Int;
        var var388: Bool;
        var var389: Int;
        var var390: Int;
        var var391: Int;
        var var392: Int;
        var var394: Int;
        var var398: Int;
        var var51: Int;
        var var52: Int;
        var var399: Bool;
        var var54: Int;
        var var402: LevelMap;
        var wid2: Int;
        var var421: Bool;
        var wid3: Int;
        var var435: LevelMap;
        var var60: Bool;
        var var489: LevelMap;
        var var491: Int;
        var wid4: Int;
        var var494: Int;
        var var62: Bool;
        var var499: SpotFlags;
        var var503: Int;
        var var509: Int;
        var var515: Int;
        var var518: LevelMap;
        var wid5: Int;
        var var540: Bool;
        var wid6: Int;
        var var554: LevelMap;
        var var609: Bool;
        var var611: LevelMap;
        var var613: Int;
        var wid7: Int;
        var var616: Int;
        var var619: Bool;
        var var622: SpotFlags;
        var var626: Int;
        var var632: Int;
        var var636: Int;
        var var637: Int;
        var var638: Int;
        var var639: Int;
        var var63: ((Int, Int) -> Bool);
        var var643: Int;
        var var644: Int;
        var var646: Int;
        var var648: Int;
        var var649: Bool;
        var var650: Int;
        var var651: Int;
        var var652: Int;
        var var653: Int;
        var var657: Int;
        var var661: Int;
        var var662: Int;
        var var663: Int;
        var var664: Bool;
        var var667: Int;
        var var671: Int;
        var var677: Int;
        var var681: Int;
        var var687: LevelMap;
        var var708: Bool;
        var var719: Float;
        if (super.isFacing(e)) {
            d = cast 15;
        } else {
            d = cast 7;
        }
        if (e == null) {
            var6 = 99999.0;
        } else {
            if (e == null) {
                var68 = 99999.0;
            } else {
                var75 = this.cx + this.xr - (e.cx + e.xr);
                var88 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                var68 = var75 * var75 + var88 * var88;
            }
            var6 = Math.sqrt(var68);
        }
        if (d >= var6) {
            var seeThroughOneWays2: Bool = super.seeThroughOneWays(e);
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var21 = false;
            } else {
                if (this._level == null) {
                    var18 = null;
                } else {
                    var18 = this._level.map;
                }
                eCx = e.cx;
                eCy = e.cy;
                var21 = eCx < 0 || eCx >= var18.wid || eCy < 0 || eCy >= var18.hei || var18.collisions[eCx + eCy * var18.wid] & 1 != 0;
            }
            if (var21) {
                var120 = super.sightCheckCase(e.cx - 1, e.cy, false, null) || super.sightCheckCase(e.cx + 1, e.cy, false, null);
            } else {
                var129 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var142 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var151 = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var164 = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (null != null) {
                    var165 = var129;
                    var31 = var142;
                    var32 = var151;
                    var33 = var164;
                    if (this._level == null) {
                        var167 = null;
                    } else {
                        var167 = this._level.map;
                    }
                    if (var129 >= 0 && var129 < var167.wid && var142 >= 0 && var142 < var167.hei) {
                        if (var129 < 0 || var129 >= var167.wid || var142 < 0 || var142 >= var167.hei || var167.collisions[var129 + var142 * var167.wid] & 1 != 0 && var167.collisions[var129 + var142 * var167.wid] & 4 == 0) {
                            if (seeThroughOneWays2) {
                                if (this._level == null) {
                                    var24 = null;
                                } else {
                                    var24 = this._level.map;
                                }
                                if (var129 >= 0 && var129 < var24.wid && var142 >= 0 && var142 < var24.hei) {
                                    if (var24.collisions[var129 + var142 * var24.wid] & 8 != 0) {
                                        if (var129 < 0 || var129 >= var24.wid || var142 + 1 < 0 || var142 + 1 >= var24.hei || var24.collisions[var129 + (var142 + 1) * var24.wid] & 1 != 0) {
                                            var39 = var129 >= 0 && var129 < var24.wid && var142 - 1 >= 0 && var142 - 1 < var24.hei && var24.collisions[var129 + (var142 - 1) * var24.wid] & 512 != 0;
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
                                var39 = false;
                            }
                        } else {
                            var39 = true;
                        }
                    } else {
                        if (seeThroughOneWays2) {
                            if (this._level == null) {
                                var24 = null;
                            } else {
                                var24 = this._level.map;
                            }
                            if (var129 >= 0 && var129 < var24.wid && var142 >= 0 && var142 < var24.hei) {
                                if (var24.collisions[var129 + var142 * var24.wid] & 8 != 0) {
                                    if (var129 < 0 || var129 >= var24.wid || var142 + 1 < 0 || var142 + 1 >= var24.hei || var24.collisions[var129 + (var142 + 1) * var24.wid] & 1 != 0) {
                                        var39 = var129 >= 0 && var129 < var24.wid && var142 - 1 >= 0 && var142 - 1 < var24.hei && var24.collisions[var129 + (var142 - 1) * var24.wid] & 512 != 0;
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
                            var39 = false;
                        }
                    }
                    if (!var39) {
                        if (this._level == null) {
                            var253 = null;
                        } else {
                            var253 = this._level.map;
                        }
                        var255 = cast(null, Int);
                        var258 = var129 + var142 * var253.wid;
                        if (var258 >= var253.fastSpots.length) {
                            var42 = false;
                        } else {
                            var43 = var253.fastSpots[var258];
                            if (var43 != null) {
                                if (var255 > 31) {
                                    var263 = var43.high;
                                } else {
                                    var263 = var43.low;
                                }
                                var42 = var263 & 1 << var255 != 0;
                            } else {
                                var42 = false;
                            }
                        }
                    } else {
                        var42 = true;
                    }
                    if (var42) {
                        if (this._level == null) {
                            var269 = null;
                        } else {
                            var269 = this._level.map;
                        }
                        if (var151 >= 0 && var151 < var269.wid && var164 >= 0 && var164 < var269.hei) {
                            if (var151 < 0 || var151 >= var269.wid || var164 < 0 || var164 >= var269.hei || var269.collisions[var151 + var164 * var269.wid] & 1 != 0 && var269.collisions[var151 + var164 * var269.wid] & 4 == 0) {
                                if (seeThroughOneWays2) {
                                    if (this._level == null) {
                                        var37 = null;
                                    } else {
                                        var37 = this._level.map;
                                    }
                                    if (var151 >= 0 && var151 < var37.wid && var164 >= 0 && var164 < var37.hei) {
                                        if (var37.collisions[var151 + var164 * var37.wid] & 8 != 0) {
                                            if (var151 < 0 || var151 >= var37.wid || var164 + 1 < 0 || var164 + 1 >= var37.hei || var37.collisions[var151 + (var164 + 1) * var37.wid] & 1 != 0) {
                                                var46 = var151 >= 0 && var151 < var37.wid && var164 - 1 >= 0 && var164 - 1 < var37.hei && var37.collisions[var151 + (var164 - 1) * var37.wid] & 512 != 0;
                                            } else {
                                                var46 = true;
                                            }
                                        } else {
                                            var46 = false;
                                        }
                                    } else {
                                        var46 = false;
                                    }
                                } else {
                                    var46 = false;
                                }
                            } else {
                                var46 = true;
                            }
                        } else {
                            if (seeThroughOneWays2) {
                                if (this._level == null) {
                                    var37 = null;
                                } else {
                                    var37 = this._level.map;
                                }
                                if (var151 >= 0 && var151 < var37.wid && var164 >= 0 && var164 < var37.hei) {
                                    if (var37.collisions[var151 + var164 * var37.wid] & 8 != 0) {
                                        if (var151 < 0 || var151 >= var37.wid || var164 + 1 < 0 || var164 + 1 >= var37.hei || var37.collisions[var151 + (var164 + 1) * var37.wid] & 1 != 0) {
                                            var46 = var151 >= 0 && var151 < var37.wid && var164 - 1 >= 0 && var164 - 1 < var37.hei && var37.collisions[var151 + (var164 - 1) * var37.wid] & 512 != 0;
                                        } else {
                                            var46 = true;
                                        }
                                    } else {
                                        var46 = false;
                                    }
                                } else {
                                    var46 = false;
                                }
                            } else {
                                var46 = false;
                            }
                        }
                        if (!var46) {
                            if (this._level == null) {
                                var360 = null;
                            } else {
                                var360 = this._level.map;
                            }
                            var362 = cast(null, Int);
                            var365 = var151 + var164 * var360.wid;
                            if (var365 >= var360.fastSpots.length) {
                                var47 = false;
                            } else {
                                var370 = var360.fastSpots[var365];
                                if (var370 != null) {
                                    if (var362 > 31) {
                                        var374 = var370.high;
                                    } else {
                                        var374 = var370.low;
                                    }
                                    var47 = var374 & 1 << var362 != 0;
                                } else {
                                    var47 = false;
                                }
                            }
                        } else {
                            var47 = true;
                        }
                        var379 = !var47;
                    } else {
                        var379 = true;
                    }
                    if (var379) {
                        var120 = false;
                    } else {
                        var382 = var164 - var142;
                        var383 = var151 - var129;
                        var385 = (var382 < 0 ? -var382 : var382);
                        var387 = (var383 < 0 ? -var383 : var383);
                        var388 = var385 > var387;
                        if (var385 > var387) {
                            var165 = var142;
                            var31 = var129;
                            var32 = var164;
                            var33 = var151;
                        }
                        if (var32 < var165) {
                            var389 = var165;
                            var165 = var32;
                            var32 = var389;
                            var390 = var31;
                            var31 = var33;
                            var33 = var390;
                        }
                        var391 = var32 - var165;
                        var392 = var33 - var31;
                        var394 = Math.floor((var33 - var31 < 0 ? -var392 : var392));
                        var398 = Math.floor(var391 / 2.0);
                        var51 = var31;
                        var52 = (var31 < var33 ? 1 : -1);
                        var399 = true;
                        if (var388) {
                            var54 = var32 + 1;
                            for (var400 in var165...var54) {
                                if (this._level == null) {
                                    var402 = null;
                                } else {
                                    var402 = this._level.map;
                                }
                                if (var51 >= 0 && var51 < var402.wid && var400 >= 0 && var400 < var402.hei) {
                                    if (var51 >= 0 && var51 < var402.wid && var400 >= 0 && var400 < var402.hei) {
                                        wid2 = var402.wid;
                                        var421 = var402.collisions[var51 + var400 * var402.wid] & 1 != 0;
                                    } else {
                                        var421 = true;
                                    }
                                    if (var421) {
                                        wid3 = var402.wid;
                                        if (var402.collisions[var51 + var400 * var402.wid] & 4 == 0) {
                                            if (seeThroughOneWays2) {
                                                if (this._level == null) {
                                                    var435 = null;
                                                } else {
                                                    var435 = this._level.map;
                                                }
                                                if (var51 >= 0 && var51 < var435.wid && var400 >= 0 && var400 < var435.hei) {
                                                    if (var435.collisions[var51 + var400 * var435.wid] & 8 != 0) {
                                                        if (var51 < 0 || var51 >= var435.wid || var400 + 1 < 0 || var400 + 1 >= var435.hei || var435.collisions[var51 + (var400 + 1) * var435.wid] & 1 != 0) {
                                                            var60 = var51 >= 0 && var51 < var435.wid && var400 - 1 >= 0 && var400 - 1 < var435.hei && var435.collisions[var51 + (var400 - 1) * var435.wid] & 512 != 0;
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
                                    if (seeThroughOneWays2) {
                                        if (this._level == null) {
                                            var435 = null;
                                        } else {
                                            var435 = this._level.map;
                                        }
                                        if (var51 >= 0 && var51 < var435.wid && var400 >= 0 && var400 < var435.hei) {
                                            if (var435.collisions[var51 + var400 * var435.wid] & 8 != 0) {
                                                if (var51 < 0 || var51 >= var435.wid || var400 + 1 < 0 || var400 + 1 >= var435.hei || var435.collisions[var51 + (var400 + 1) * var435.wid] & 1 != 0) {
                                                    var60 = var51 >= 0 && var51 < var435.wid && var400 - 1 >= 0 && var400 - 1 < var435.hei && var435.collisions[var51 + (var400 - 1) * var435.wid] & 512 != 0;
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
                                if (!var60) {
                                    if (this._level == null) {
                                        var489 = null;
                                    } else {
                                        var489 = this._level.map;
                                    }
                                    var491 = cast(null, Int);
                                    wid4 = var489.wid;
                                    var494 = var51 + var400 * var489.wid;
                                    if (var494 >= var489.fastSpots.length) {
                                        var62 = false;
                                    } else {
                                        var499 = var489.fastSpots[var494];
                                        if (var499 != null) {
                                            if (var491 > 31) {
                                                var503 = var499.high;
                                            } else {
                                                var503 = var499.low;
                                            }
                                            var62 = var503 & 1 << var491 != 0;
                                        } else {
                                            var62 = false;
                                        }
                                    }
                                } else {
                                    var62 = true;
                                }
                                if (!var62) {
                                    var399 = false;
                                    break;
                                }
                                var509 = var398 - var394;
                                var398 = var509;
                                if (var509 < 0) {
                                    var51 += var52;
                                    var398 += var391;
                                }
                            }
                        } else {
                            var515 = var32 + 1;
                            for (var516 in var165...var515) {
                                if (this._level == null) {
                                    var518 = null;
                                } else {
                                    var518 = this._level.map;
                                }
                                if (var516 >= 0 && var516 < var518.wid && var51 >= 0 && var51 < var518.hei) {
                                    if (var516 >= 0 && var516 < var518.wid && var51 >= 0 && var51 < var518.hei) {
                                        wid5 = var518.wid;
                                        var540 = var518.collisions[var516 + var51 * var518.wid] & 1 != 0;
                                    } else {
                                        var540 = true;
                                    }
                                    if (var540) {
                                        wid6 = var518.wid;
                                        if (var518.collisions[var516 + var51 * var518.wid] & 4 == 0) {
                                            if (seeThroughOneWays2) {
                                                if (this._level == null) {
                                                    var554 = null;
                                                } else {
                                                    var554 = this._level.map;
                                                }
                                                if (var516 >= 0 && var516 < var554.wid && var51 >= 0 && var51 < var554.hei) {
                                                    if (var554.collisions[var516 + var51 * var554.wid] & 8 != 0) {
                                                        if (var516 < 0 || var516 >= var554.wid || var51 + 1 < 0 || var51 + 1 >= var554.hei || var554.collisions[var516 + (var51 + 1) * var554.wid] & 1 != 0) {
                                                            var609 = var516 >= 0 && var516 < var554.wid && var51 - 1 >= 0 && var51 - 1 < var554.hei && var554.collisions[var516 + (var51 - 1) * var554.wid] & 512 != 0;
                                                        } else {
                                                            var609 = true;
                                                        }
                                                    } else {
                                                        var609 = false;
                                                    }
                                                } else {
                                                    var609 = false;
                                                }
                                            } else {
                                                var609 = false;
                                            }
                                        } else {
                                            var609 = true;
                                        }
                                    } else {
                                        var609 = true;
                                    }
                                } else {
                                    if (seeThroughOneWays2) {
                                        if (this._level == null) {
                                            var554 = null;
                                        } else {
                                            var554 = this._level.map;
                                        }
                                        if (var516 >= 0 && var516 < var554.wid && var51 >= 0 && var51 < var554.hei) {
                                            if (var554.collisions[var516 + var51 * var554.wid] & 8 != 0) {
                                                if (var516 < 0 || var516 >= var554.wid || var51 + 1 < 0 || var51 + 1 >= var554.hei || var554.collisions[var516 + (var51 + 1) * var554.wid] & 1 != 0) {
                                                    var609 = var516 >= 0 && var516 < var554.wid && var51 - 1 >= 0 && var51 - 1 < var554.hei && var554.collisions[var516 + (var51 - 1) * var554.wid] & 512 != 0;
                                                } else {
                                                    var609 = true;
                                                }
                                            } else {
                                                var609 = false;
                                            }
                                        } else {
                                            var609 = false;
                                        }
                                    } else {
                                        var609 = false;
                                    }
                                }
                                if (!var609) {
                                    if (this._level == null) {
                                        var611 = null;
                                    } else {
                                        var611 = this._level.map;
                                    }
                                    var613 = cast(null, Int);
                                    wid7 = var611.wid;
                                    var616 = var516 + var51 * var611.wid;
                                    if (var616 >= var611.fastSpots.length) {
                                        var619 = false;
                                    } else {
                                        var622 = var611.fastSpots[var616];
                                        if (var622 != null) {
                                            if (var613 > 31) {
                                                var626 = var622.high;
                                            } else {
                                                var626 = var622.low;
                                            }
                                            var619 = var626 & 1 << var613 != 0;
                                        } else {
                                            var619 = false;
                                        }
                                    }
                                } else {
                                    var619 = true;
                                }
                                if (!var619) {
                                    var399 = false;
                                    break;
                                }
                                var632 = var398 - var394;
                                var398 = var632;
                                if (var632 < 0) {
                                    var51 += var52;
                                    var398 += var391;
                                }
                            }
                        }
                        var120 = var399;
                    }
                } else {
                    var636 = var129;
                    var637 = var142;
                    var638 = var151;
                    var639 = var164;
                    if (seeThroughOneWays2) {
                        var63 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var63 = this.isPositionEmpty;
                    }
                    if (var63(var129, var142) && var63(var151, var164)) {
                        var643 = var164 - var142;
                        var644 = var151 - var129;
                        var646 = (var643 < 0 ? -var643 : var643);
                        var648 = (var644 < 0 ? -var644 : var644);
                        var649 = var646 > var648;
                        if (var646 > var648) {
                            var636 = var142;
                            var637 = var129;
                            var638 = var164;
                            var639 = var151;
                        }
                        if (var638 < var636) {
                            var650 = var636;
                            var636 = var638;
                            var638 = var650;
                            var651 = var637;
                            var637 = var639;
                            var639 = var651;
                        }
                        var652 = var638 - var636;
                        var653 = var639 - var637;
                        var657 = Math.floor((var639 - var637 < 0 ? -var653 : var653));
                        var661 = Math.floor(var652 / 2.0);
                        var662 = var637;
                        var663 = (var637 < var639 ? 1 : -1);
                        var664 = true;
                        if (var649) {
                            var667 = var638 + 1;
                            for (var668 in var636...var667) {
                                if (!var63(var662, var668)) {
                                    var664 = false;
                                    break;
                                }
                                var671 = var661 - var657;
                                var661 = var671;
                                if (var671 < 0) {
                                    var662 += var663;
                                    var661 += var652;
                                }
                            }
                        } else {
                            var677 = var638 + 1;
                            for (var678 in var636...var677) {
                                if (!var63(var678, var662)) {
                                    var664 = false;
                                    break;
                                }
                                var681 = var661 - var657;
                                var661 = var681;
                                if (var681 < 0) {
                                    var662 += var663;
                                    var661 += var652;
                                }
                            }
                        }
                        var120 = var664;
                    } else {
                        var120 = false;
                    }
                }
            }
        } else {
            var120 = false;
        }
        if (var120) {
            if (this._level == null) {
                var687 = null;
            } else {
                var687 = this._level.map;
            }
            var eCx2: Int = e.cx;
            var eCy2: Int = e.cy;
            var708 = !(eCx2 < 0 || eCx2 >= var687.wid || eCy2 < 0 || eCy2 >= var687.hei || var687.collisions[eCx2 + eCy2 * var687.wid] & 1 != 0);
        } else {
            var708 = false;
        }
        if (var708) {
            var var717: Float = e.cx + e.xr - (this.cx + this.xr);
            var719 = (var717 < 0.0 ? -var717 : var717);
        } else {
            return false;
        }
        return var719 < cast(this.throwInf.props.triggerDistance, Float);
    }

    public override function getAltEliteForm(): String {
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        return this._infos.id;
    }

    public override function onEliteWakeUp(): Void {
        this.endAwake();
        this.spr.color.w = 1.0;
        this.fakeStatue.color.w = 0.0;
    }

    public override function behaviourAi(): Void {
        var aTarget2: Entity;
        var var15: Bool;
        var var13: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var100: Bool;
        var var107: Int;
        var var118: Int;
        var var127: Int;
        var var138: Int;
        var var139: Int;
        var var31: Int;
        var var32: Int;
        var var33: Int;
        var var141: LevelMap;
        var var18: LevelMap;
        var var39: Bool;
        var var227: LevelMap;
        var var229: Int;
        var var232: Int;
        var var41: Bool;
        var var42: SpotFlags;
        var var238: Int;
        var var244: LevelMap;
        var var37: LevelMap;
        var var44: Bool;
        var var335: LevelMap;
        var var337: Int;
        var var340: Int;
        var var45: Bool;
        var var345: SpotFlags;
        var var349: Int;
        var var354: Bool;
        var var357: Int;
        var var358: Int;
        var var360: Int;
        var var362: Int;
        var var363: Bool;
        var var364: Int;
        var var365: Int;
        var var366: Int;
        var var367: Int;
        var var369: Int;
        var var373: Int;
        var var49: Int;
        var var50: Int;
        var var374: Bool;
        var var52: Int;
        var var377: LevelMap;
        var wid2: Int;
        var var396: Bool;
        var wid3: Int;
        var var410: LevelMap;
        var var58: Bool;
        var var464: LevelMap;
        var var466: Int;
        var wid4: Int;
        var var469: Int;
        var var60: Bool;
        var var474: SpotFlags;
        var var478: Int;
        var var484: Int;
        var var490: Int;
        var var493: LevelMap;
        var wid5: Int;
        var var515: Bool;
        var wid6: Int;
        var var529: LevelMap;
        var var584: Bool;
        var var586: LevelMap;
        var var588: Int;
        var wid7: Int;
        var var591: Int;
        var var594: Bool;
        var var597: SpotFlags;
        var var601: Int;
        var var607: Int;
        var var611: Int;
        var var612: Int;
        var var613: Int;
        var var614: Int;
        var var61: ((Int, Int) -> Bool);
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
        var aTarget3: Entity;
        var var671: Float;
        var var675: Bool;
        var aTarget4: Entity;
        var var677: Int;
        var var691: Int;
        if (super.moveBlocked()) {
            return;
        }
        if (this.aTarget != null && this.threatList.length != 0 && this.isOnScreen) {
            if (this.aTarget.canBeDetected()) {
                aTarget2 = this.aTarget;
                if (!Std.is(aTarget2, en.inter.Door) && !Std.is(aTarget2, en.active.EtheralDoorSocle)) {
                    var15 = false;
                } else {
                    if (this._level == null) {
                        var13 = null;
                    } else {
                        var13 = this._level.map;
                    }
                    cx2 = aTarget2.cx;
                    cy2 = aTarget2.cy;
                    var15 = cx2 < 0 || cx2 >= var13.wid || cy2 < 0 || cy2 >= var13.hei || var13.collisions[cx2 + cy2 * var13.wid] & 1 != 0;
                }
                if (var15) {
                    var100 = super.sightCheckCase(aTarget2.cx - 1, aTarget2.cy, false, null) || super.sightCheckCase(aTarget2.cx + 1, aTarget2.cy, false, null);
                } else {
                    var107 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var118 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var127 = Std.int((aTarget2.cx + aTarget2.xr) * 24.0 / 24.0);
                    var138 = Std.int(((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5) / 24.0);
                    if (null != null) {
                        var139 = var107;
                        var31 = var118;
                        var32 = var127;
                        var33 = var138;
                        if (this._level == null) {
                            var141 = null;
                        } else {
                            var141 = this._level.map;
                        }
                        if (var107 >= 0 && var107 < var141.wid && var118 >= 0 && var118 < var141.hei) {
                            if (var107 < 0 || var107 >= var141.wid || var118 < 0 || var118 >= var141.hei || var141.collisions[var107 + var118 * var141.wid] & 1 != 0 && var141.collisions[var107 + var118 * var141.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var18 = null;
                                    } else {
                                        var18 = this._level.map;
                                    }
                                    if (var107 >= 0 && var107 < var18.wid && var118 >= 0 && var118 < var18.hei) {
                                        if (var18.collisions[var107 + var118 * var18.wid] & 8 != 0) {
                                            if (var107 < 0 || var107 >= var18.wid || var118 + 1 < 0 || var118 + 1 >= var18.hei || var18.collisions[var107 + (var118 + 1) * var18.wid] & 1 != 0) {
                                                var39 = var107 >= 0 && var107 < var18.wid && var118 - 1 >= 0 && var118 - 1 < var18.hei && var18.collisions[var107 + (var118 - 1) * var18.wid] & 512 != 0;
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
                                    var39 = false;
                                }
                            } else {
                                var39 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var18 = null;
                                } else {
                                    var18 = this._level.map;
                                }
                                if (var107 >= 0 && var107 < var18.wid && var118 >= 0 && var118 < var18.hei) {
                                    if (var18.collisions[var107 + var118 * var18.wid] & 8 != 0) {
                                        if (var107 < 0 || var107 >= var18.wid || var118 + 1 < 0 || var118 + 1 >= var18.hei || var18.collisions[var107 + (var118 + 1) * var18.wid] & 1 != 0) {
                                            var39 = var107 >= 0 && var107 < var18.wid && var118 - 1 >= 0 && var118 - 1 < var18.hei && var18.collisions[var107 + (var118 - 1) * var18.wid] & 512 != 0;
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
                                var39 = false;
                            }
                        }
                        if (!var39) {
                            if (this._level == null) {
                                var227 = null;
                            } else {
                                var227 = this._level.map;
                            }
                            var229 = cast(null, Int);
                            var232 = var107 + var118 * var227.wid;
                            if (var232 >= var227.fastSpots.length) {
                                var41 = false;
                            } else {
                                var42 = var227.fastSpots[var232];
                                if (var42 != null) {
                                    if (var229 > 31) {
                                        var238 = var42.high;
                                    } else {
                                        var238 = var42.low;
                                    }
                                    var41 = var238 & 1 << var229 != 0;
                                } else {
                                    var41 = false;
                                }
                            }
                        } else {
                            var41 = true;
                        }
                        if (var41) {
                            if (this._level == null) {
                                var244 = null;
                            } else {
                                var244 = this._level.map;
                            }
                            if (var127 >= 0 && var127 < var244.wid && var138 >= 0 && var138 < var244.hei) {
                                if (var127 < 0 || var127 >= var244.wid || var138 < 0 || var138 >= var244.hei || var244.collisions[var127 + var138 * var244.wid] & 1 != 0 && var244.collisions[var127 + var138 * var244.wid] & 4 == 0) {
                                    if (false) {
                                        if (this._level == null) {
                                            var37 = null;
                                        } else {
                                            var37 = this._level.map;
                                        }
                                        if (var127 >= 0 && var127 < var37.wid && var138 >= 0 && var138 < var37.hei) {
                                            if (var37.collisions[var127 + var138 * var37.wid] & 8 != 0) {
                                                if (var127 < 0 || var127 >= var37.wid || var138 + 1 < 0 || var138 + 1 >= var37.hei || var37.collisions[var127 + (var138 + 1) * var37.wid] & 1 != 0) {
                                                    var44 = var127 >= 0 && var127 < var37.wid && var138 - 1 >= 0 && var138 - 1 < var37.hei && var37.collisions[var127 + (var138 - 1) * var37.wid] & 512 != 0;
                                                } else {
                                                    var44 = true;
                                                }
                                            } else {
                                                var44 = false;
                                            }
                                        } else {
                                            var44 = false;
                                        }
                                    } else {
                                        var44 = false;
                                    }
                                } else {
                                    var44 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var37 = null;
                                    } else {
                                        var37 = this._level.map;
                                    }
                                    if (var127 >= 0 && var127 < var37.wid && var138 >= 0 && var138 < var37.hei) {
                                        if (var37.collisions[var127 + var138 * var37.wid] & 8 != 0) {
                                            if (var127 < 0 || var127 >= var37.wid || var138 + 1 < 0 || var138 + 1 >= var37.hei || var37.collisions[var127 + (var138 + 1) * var37.wid] & 1 != 0) {
                                                var44 = var127 >= 0 && var127 < var37.wid && var138 - 1 >= 0 && var138 - 1 < var37.hei && var37.collisions[var127 + (var138 - 1) * var37.wid] & 512 != 0;
                                            } else {
                                                var44 = true;
                                            }
                                        } else {
                                            var44 = false;
                                        }
                                    } else {
                                        var44 = false;
                                    }
                                } else {
                                    var44 = false;
                                }
                            }
                            if (!var44) {
                                if (this._level == null) {
                                    var335 = null;
                                } else {
                                    var335 = this._level.map;
                                }
                                var337 = cast(null, Int);
                                var340 = var127 + var138 * var335.wid;
                                if (var340 >= var335.fastSpots.length) {
                                    var45 = false;
                                } else {
                                    var345 = var335.fastSpots[var340];
                                    if (var345 != null) {
                                        if (var337 > 31) {
                                            var349 = var345.high;
                                        } else {
                                            var349 = var345.low;
                                        }
                                        var45 = var349 & 1 << var337 != 0;
                                    } else {
                                        var45 = false;
                                    }
                                }
                            } else {
                                var45 = true;
                            }
                            var354 = !var45;
                        } else {
                            var354 = true;
                        }
                        if (var354) {
                            var100 = false;
                        } else {
                            var357 = var138 - var118;
                            var358 = var127 - var107;
                            var360 = (var357 < 0 ? -var357 : var357);
                            var362 = (var358 < 0 ? -var358 : var358);
                            var363 = var360 > var362;
                            if (var360 > var362) {
                                var139 = var118;
                                var31 = var107;
                                var32 = var138;
                                var33 = var127;
                            }
                            if (var32 < var139) {
                                var364 = var139;
                                var139 = var32;
                                var32 = var364;
                                var365 = var31;
                                var31 = var33;
                                var33 = var365;
                            }
                            var366 = var32 - var139;
                            var367 = var33 - var31;
                            var369 = Math.floor((var33 - var31 < 0 ? -var367 : var367));
                            var373 = Math.floor(var366 / 2.0);
                            var49 = var31;
                            var50 = (var31 < var33 ? 1 : -1);
                            var374 = true;
                            if (var363) {
                                var52 = var32 + 1;
                                for (var375 in var139...var52) {
                                    if (this._level == null) {
                                        var377 = null;
                                    } else {
                                        var377 = this._level.map;
                                    }
                                    if (var49 >= 0 && var49 < var377.wid && var375 >= 0 && var375 < var377.hei) {
                                        if (var49 >= 0 && var49 < var377.wid && var375 >= 0 && var375 < var377.hei) {
                                            wid2 = var377.wid;
                                            var396 = var377.collisions[var49 + var375 * var377.wid] & 1 != 0;
                                        } else {
                                            var396 = true;
                                        }
                                        if (var396) {
                                            wid3 = var377.wid;
                                            if (var377.collisions[var49 + var375 * var377.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var410 = null;
                                                    } else {
                                                        var410 = this._level.map;
                                                    }
                                                    if (var49 >= 0 && var49 < var410.wid && var375 >= 0 && var375 < var410.hei) {
                                                        if (var410.collisions[var49 + var375 * var410.wid] & 8 != 0) {
                                                            if (var49 < 0 || var49 >= var410.wid || var375 + 1 < 0 || var375 + 1 >= var410.hei || var410.collisions[var49 + (var375 + 1) * var410.wid] & 1 != 0) {
                                                                var58 = var49 >= 0 && var49 < var410.wid && var375 - 1 >= 0 && var375 - 1 < var410.hei && var410.collisions[var49 + (var375 - 1) * var410.wid] & 512 != 0;
                                                            } else {
                                                                var58 = true;
                                                            }
                                                        } else {
                                                            var58 = false;
                                                        }
                                                    } else {
                                                        var58 = false;
                                                    }
                                                } else {
                                                    var58 = false;
                                                }
                                            } else {
                                                var58 = true;
                                            }
                                        } else {
                                            var58 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var410 = null;
                                            } else {
                                                var410 = this._level.map;
                                            }
                                            if (var49 >= 0 && var49 < var410.wid && var375 >= 0 && var375 < var410.hei) {
                                                if (var410.collisions[var49 + var375 * var410.wid] & 8 != 0) {
                                                    if (var49 < 0 || var49 >= var410.wid || var375 + 1 < 0 || var375 + 1 >= var410.hei || var410.collisions[var49 + (var375 + 1) * var410.wid] & 1 != 0) {
                                                        var58 = var49 >= 0 && var49 < var410.wid && var375 - 1 >= 0 && var375 - 1 < var410.hei && var410.collisions[var49 + (var375 - 1) * var410.wid] & 512 != 0;
                                                    } else {
                                                        var58 = true;
                                                    }
                                                } else {
                                                    var58 = false;
                                                }
                                            } else {
                                                var58 = false;
                                            }
                                        } else {
                                            var58 = false;
                                        }
                                    }
                                    if (!var58) {
                                        if (this._level == null) {
                                            var464 = null;
                                        } else {
                                            var464 = this._level.map;
                                        }
                                        var466 = cast(null, Int);
                                        wid4 = var464.wid;
                                        var469 = var49 + var375 * var464.wid;
                                        if (var469 >= var464.fastSpots.length) {
                                            var60 = false;
                                        } else {
                                            var474 = var464.fastSpots[var469];
                                            if (var474 != null) {
                                                if (var466 > 31) {
                                                    var478 = var474.high;
                                                } else {
                                                    var478 = var474.low;
                                                }
                                                var60 = var478 & 1 << var466 != 0;
                                            } else {
                                                var60 = false;
                                            }
                                        }
                                    } else {
                                        var60 = true;
                                    }
                                    if (!var60) {
                                        var374 = false;
                                        break;
                                    }
                                    var484 = var373 - var369;
                                    var373 = var484;
                                    if (var484 < 0) {
                                        var49 += var50;
                                        var373 += var366;
                                    }
                                }
                            } else {
                                var490 = var32 + 1;
                                for (var491 in var139...var490) {
                                    if (this._level == null) {
                                        var493 = null;
                                    } else {
                                        var493 = this._level.map;
                                    }
                                    if (var491 >= 0 && var491 < var493.wid && var49 >= 0 && var49 < var493.hei) {
                                        if (var491 >= 0 && var491 < var493.wid && var49 >= 0 && var49 < var493.hei) {
                                            wid5 = var493.wid;
                                            var515 = var493.collisions[var491 + var49 * var493.wid] & 1 != 0;
                                        } else {
                                            var515 = true;
                                        }
                                        if (var515) {
                                            wid6 = var493.wid;
                                            if (var493.collisions[var491 + var49 * var493.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var529 = null;
                                                    } else {
                                                        var529 = this._level.map;
                                                    }
                                                    if (var491 >= 0 && var491 < var529.wid && var49 >= 0 && var49 < var529.hei) {
                                                        if (var529.collisions[var491 + var49 * var529.wid] & 8 != 0) {
                                                            if (var491 < 0 || var491 >= var529.wid || var49 + 1 < 0 || var49 + 1 >= var529.hei || var529.collisions[var491 + (var49 + 1) * var529.wid] & 1 != 0) {
                                                                var584 = var491 >= 0 && var491 < var529.wid && var49 - 1 >= 0 && var49 - 1 < var529.hei && var529.collisions[var491 + (var49 - 1) * var529.wid] & 512 != 0;
                                                            } else {
                                                                var584 = true;
                                                            }
                                                        } else {
                                                            var584 = false;
                                                        }
                                                    } else {
                                                        var584 = false;
                                                    }
                                                } else {
                                                    var584 = false;
                                                }
                                            } else {
                                                var584 = true;
                                            }
                                        } else {
                                            var584 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var529 = null;
                                            } else {
                                                var529 = this._level.map;
                                            }
                                            if (var491 >= 0 && var491 < var529.wid && var49 >= 0 && var49 < var529.hei) {
                                                if (var529.collisions[var491 + var49 * var529.wid] & 8 != 0) {
                                                    if (var491 < 0 || var491 >= var529.wid || var49 + 1 < 0 || var49 + 1 >= var529.hei || var529.collisions[var491 + (var49 + 1) * var529.wid] & 1 != 0) {
                                                        var584 = var491 >= 0 && var491 < var529.wid && var49 - 1 >= 0 && var49 - 1 < var529.hei && var529.collisions[var491 + (var49 - 1) * var529.wid] & 512 != 0;
                                                    } else {
                                                        var584 = true;
                                                    }
                                                } else {
                                                    var584 = false;
                                                }
                                            } else {
                                                var584 = false;
                                            }
                                        } else {
                                            var584 = false;
                                        }
                                    }
                                    if (!var584) {
                                        if (this._level == null) {
                                            var586 = null;
                                        } else {
                                            var586 = this._level.map;
                                        }
                                        var588 = cast(null, Int);
                                        wid7 = var586.wid;
                                        var591 = var491 + var49 * var586.wid;
                                        if (var591 >= var586.fastSpots.length) {
                                            var594 = false;
                                        } else {
                                            var597 = var586.fastSpots[var591];
                                            if (var597 != null) {
                                                if (var588 > 31) {
                                                    var601 = var597.high;
                                                } else {
                                                    var601 = var597.low;
                                                }
                                                var594 = var601 & 1 << var588 != 0;
                                            } else {
                                                var594 = false;
                                            }
                                        }
                                    } else {
                                        var594 = true;
                                    }
                                    if (!var594) {
                                        var374 = false;
                                        break;
                                    }
                                    var607 = var373 - var369;
                                    var373 = var607;
                                    if (var607 < 0) {
                                        var49 += var50;
                                        var373 += var366;
                                    }
                                }
                            }
                            var100 = var374;
                        }
                    } else {
                        var611 = var107;
                        var612 = var118;
                        var613 = var127;
                        var614 = var138;
                        if (false) {
                            var61 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var61 = this.isPositionEmpty;
                        }
                        if (var61(var107, var118) && var61(var127, var138)) {
                            var618 = var138 - var118;
                            var619 = var127 - var107;
                            var621 = (var618 < 0 ? -var618 : var618);
                            var623 = (var619 < 0 ? -var619 : var619);
                            var624 = var621 > var623;
                            if (var621 > var623) {
                                var611 = var118;
                                var612 = var107;
                                var613 = var138;
                                var614 = var127;
                            }
                            if (var613 < var611) {
                                var625 = var611;
                                var611 = var613;
                                var613 = var625;
                                var626 = var612;
                                var612 = var614;
                                var614 = var626;
                            }
                            var627 = var613 - var611;
                            var628 = var614 - var612;
                            var632 = Math.floor((var614 - var612 < 0 ? -var628 : var628));
                            var636 = Math.floor(var627 / 2.0);
                            var637 = var612;
                            var638 = (var612 < var614 ? 1 : -1);
                            var639 = true;
                            if (var624) {
                                var642 = var613 + 1;
                                for (var643 in var611...var642) {
                                    if (!var61(var637, var643)) {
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
                                var652 = var613 + 1;
                                for (var653 in var611...var652) {
                                    if (!var61(var653, var637)) {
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
                            var100 = var639;
                        } else {
                            var100 = false;
                        }
                    }
                }
            } else {
                var100 = false;
            }
        } else {
            super.behaviour_platformPatrol();
            return;
        }
        if (var100) {
            if (this.throwAtk.isReady()) {
                aTarget3 = this.aTarget;
                var671 = aTarget3.cx + aTarget3.xr - (this.cx + this.xr);
                var675 = (var671 < 0.0 ? -var671 : var671) < cast(this.throwInf.props.triggerDistance, Float);
            } else {
                var675 = false;
            }
            if (var675) {
                aTarget4 = this.aTarget;
                if (aTarget4 == null) {
                    var677 = this.dir;
                } else {
                    var677 = ((aTarget4.cx + aTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                var691 = (var677 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var691) {
                    this.onDirChange(var691);
                }
                this.dir = var691;
                this.throwAtk.prepare(null);
                return;
            }
            if (this.move.canGoto(this.aTarget.cx, this.aTarget.cy)) {
                this.move.goto(this.aTarget.cx, this.aTarget.cy);
                return;
            }
        }
        super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
    }

    public override function canApplyRepelling(): Bool {
        if (super.canApplyRepelling()) {
            return this.awaken;
        }
        return false;
    }

    public override function aiLocked(): Bool {
        if (!super.aiLocked()) {
            return !this.awaken;
        }
        return true;
    }

    public function awake(): Void {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        var var31: (Void -> Float);
        var var33: ((Float) -> Void);
        if (this.life <= 0) {
            return;
        }
        var fadeTime: Float = 0.1;
        var tw2: Tweenie = this.tw;
        var var7: (Void -> Dynamic) = () -> this.spr.color.w;
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (_setV) -> this.spr.color.w = cast(_setV, Float);
        var10 = var9;
        var _tween: Tween = tw2.create_(var8, var10, null, 1.0, TType.TLinear, fadeTime * 1000.0);
        var tw3: Tweenie = this.tw;
        var var30: (Void -> Dynamic) = () -> this.fakeStatue.color.w;
        if (var30 == null) {
            var31 = null;
        } else {
            var31 = () -> cast(var30(), Float);
        }
        var var32: ((Dynamic) -> Void) = (_setV) -> this.fakeStatue.color.w = cast(_setV, Float);
        var33 = var32;
        _tween = tw3.create_(var31, var33, null, 0.0, TType.TLinear, fadeTime * 2.0 * 1000.0);
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_HauntedArmor_Awake.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
        this.delayer.addS(null, () -> this.endAwake(), fadeTime);
    }

    public function endAwake(): Void {
        this.awaken = true;
        super.set_targetable(true);
        super.removeAllAffects(5);
        super.lookAt(this._level.game.hero);
        if (Main.ME.options.outlineMobs) {
            super.enableOutline();
        }
        var animDuration: Int = (this.spr.lib.groups.get("statueToIdle") : LibGroup).anim.length;
        super.lockAiF(animDuration);
        super.setAffectS(120, animDuration / 30.0 / 2.0, 0.9, null);
    }

    public function throwAxe(): Void {
        var var7: Float;
        var var38: Float;
        var var44: Float;
        var var57: Float;
        var var76: Float;
        var var36: String;
        var var27: Array<Float>;
        var var91: Float;
        var var99: Float;
        var var104: Float;
        var var116: Float;
        var var129: Float;
        var var147: Float;
        var var163: Float;
        var var171: Float;
        var angle: Float = cast(this.throwInf.props.ang, Float);
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            var7 = 99999.0;
        } else {
            if (aTarget2 == null) {
                var38 = 99999.0;
            } else {
                var44 = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                var57 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei);
                var38 = var44 * var44 + var57 * var57;
            }
            var7 = Math.sqrt(var38);
        }
        var dist: Float = var7 + cast(this.throwInf.props.distance, Float);
        var speed: Float = Math.sqrt(this.gravity * dist / (2.0 * Math.cos(angle) * Math.sin(angle)));
        var throwInfPower: Dynamic = this.throwInf.power;
        if (throwInfPower == null) {
            var76 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(throwInfPower);
            switch (typeof2) {
                case TInt, TFloat:
                    var76 = cast(throwInfPower, Float);
                case TBool:
                    var76 = (cast(throwInfPower, Bool) == true ? 1.0 : 0.0);
                case TClass(var24):
                    if (var24 != hl.types.ArrayBase) {
                        if (var24 != String) {
                            var76 = 0.0;
                        } else {
                            if (throwInfPower == null) {
                                var36 = null;
                            } else {
                                var36 = Std.string(throwInfPower);
                            }
                            var76 = cast(Std.parseInt("0x" + var36.substr(1, 999)), Int);
                        }
                    } else {
                        var27 = throwInfPower;
                        if (var27.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var91 = var27[0];
                                if (null == null) {
                                    var99 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var104 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var104;
                                    var99 = 0.9 + ((Std.int(var104) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var116 = var91 * var99;
                                if (Type.typeof(var27[0]) == Type.ValueType.TInt) {
                                    var129 = Std.int((var116 > 0.0 ? var116 + 0.5 : (var116 < 0.0 ? var116 - 0.5 : 0.0)));
                                } else {
                                    var129 = var116;
                                }
                                var76 = var129;
                            } else {
                                var76 = var27[0];
                            }
                        } else {
                            if (false) {
                                var76 = (var27[0] + var27[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var147 = var27[0];
                                    var76 = var147 + Math.random() * (var27[1] - var147);
                                } else {
                                    var163 = var27[0];
                                    var171 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var171;
                                    var76 = var163 + ((Std.int(var171) & 1073741823) : Int) % 10007 / 10007.0 * (var27[1] - var163);
                                }
                            }
                        }
                    }
                default:
                    var76 = 0.0;
            }
        }
        (new en.mob.HauntedArmorAxe(this, angle, speed, var76, cast(this.throwInf.props.tick, Float), cast(this.throwInf.props.power2, Float))).init();
    }

    public override function onBreach(a: tool.atk.AttackData): Void {
        super.onBreach(a);
        this.spr.get_anim().play("hit", null, null);
    }

    public override function createBodyPart(): Array<en.BodyPart> {
        var bodyPartArray: Array<en.BodyPart> = ([] : Array<en.BodyPart>);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var flesh12: Null<Int> = this._infos.flesh1;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var var14: hl.Bytes = new hl.Bytes(8);
        var14.setI32(0 << 2, cast(flesh12, Int));
        var14.setI32(0 + 1 << 2, cast(this._infos.flesh2, Int));
        bodyPartArray = en.BodyPart.fromEntity(this, cast hl.types.ArrayBase.allocI32(var14, 2), (this.sprScaleX + this.sprScaleY) * 0.5, cast 1, false, null, false, "bodyPartHauntedArmor", null);
        return bodyPartArray;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.fakeStatue != null) {
            var fakeStatue2: HSprite = this.fakeStatue;
            fakeStatue2.posChanged = true;
            fakeStatue2.x = this.spr.x;
            fakeStatue2.posChanged = true;
            fakeStatue2.y = this.spr.y;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.HauntedArmor.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.HauntedArmor.__clid;
    }

    public static function __anon_28044(_arg: __ClosureCtx_13172, ccInf: Float): Void {
        (switch (_arg) { case __ClosureCtx_13172.Ctx(_, _, __param): __param; }).spr.get_anim().play((switch (_arg) { case __ClosureCtx_13172.Ctx(__param, _, _): __param; }).execAnim, null, null);
        (switch (_arg) { case __ClosureCtx_13172.Ctx(_, __param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
    }
}
