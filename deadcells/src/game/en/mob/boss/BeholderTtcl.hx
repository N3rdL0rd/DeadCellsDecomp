// This file has been completely decompiled.
package en.mob.boss;

import level.LevelAudio.Event;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.LifeBar;

enum __ClosureCtx_14508 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: en.mob.boss.BeholderTtcl);
}

class BeholderTtcl extends en.Mob {
    public static var __eclids: Array<Int> = [31357, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.BeholderTtcl);

    public var bldr: en.mob.boss.Beholder;
    public var _isInGround: Bool;
    public var heiC: Int;
    public var bLevel: Int;
    public var destX: Null<Int>;
    public var idLevel: String;
    public var fxSweep: HSprite;
    public var fxSweepVisible: Bool;
    public var timeLeftOffGround: Float;
    public var strokeAtk: tool.skill.OldMobSkill;
    public var isStrokeAttk: Bool;
    public var sweepEnable: Bool;
    public var isSweepingAttk: Bool;
    public var shouldCheckSweep: Bool;
    public var sweepArea: tool.Area;
    public var sweepAtk: tool.skill.OldMobSkill;
    public var sweepBeginX: Int;
    public var sweepEndX: Int;
    public var resistRoot: Float;
    public var resistStun: Float;
    public var hurtParent: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.resistStun = 0.2;
        this.resistRoot = 0.6;
        super(lvl, x, y, "BeholderTtcl", dmgTier, lifeTier);
        this.heiC = 4;
        this.hei = 0.0;
        this.radius = 0.0;
        this.isAlwaysUpdated = true;
        this._isInGround = true;
        if (this._isInGround) {
            super.removeAllAffects(23);
            super.removeAllAffects(8);
            super.removeAllAffects(15);
            super.setAffectS(5, 99999.0);
            super.removeAllAffects(88);
        } else {
            super.setAffectResist(23, 0.0);
            super.setAffectResist(46, 0.0);
            super.setAffectResist(8, this.resistStun);
            super.setAffectResist(15, this.resistRoot);
            super.removeAllAffects(5);
        }
        this.bLevel = 1;
        this.sweepEnable = false;
        this.multGlobalCD = 0.0;
        this.hurtParent = 0.0;
        super.lockAiS(2.0);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.boss.BeholderTtcl {
        var e: en.mob.boss.BeholderTtcl = new en.mob.boss.BeholderTtcl(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        switch (k) {
            case "endSweeping":
                if (this.isSweepingAttk) {
                    this._isInGround = true;
                    if (this._isInGround) {
                        super.removeAllAffects(23);
                        super.removeAllAffects(8);
                        super.removeAllAffects(15);
                        super.setAffectS(5, 99999.0);
                        super.removeAllAffects(88);
                    } else {
                        super.setAffectResist(23, 0.0);
                        super.setAffectResist(46, 0.0);
                        super.setAffectResist(8, this.resistStun);
                        super.setAffectResist(15, this.resistRoot);
                        super.removeAllAffects(5);
                    }
                    this.isSweepingAttk = false;
                    this.shouldCheckSweep = false;
                    this.sweepAtk.startCooldown(null);
                    this.radius = 0.0;
                    this.hei = this.radius;
                    var tw2: Tweenie;
                    tw2 = this.tw;
                    var var17: (Void -> Dynamic);
                    var17 = () -> this.sprScaleY;
                    var var18: (Void -> Float);
                    if (var17 == null) {
                        var18 = null;
                    } else {
                        var18 = () -> cast(var17(), Float);
                    }
                    var var19: ((Dynamic) -> Void);
                    var19 = (var1) -> this.sprScaleY = cast(var1, Float);
                    var var20: ((Float) -> Void);
                    var20 = var19;
                    tw2.create_(var18, var20, null, 0.0, null, 50.0);
                    var oldSkillInfos: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                    oldSkillInfos = super.getOldSkillInfos("sweep");
                    var var94: Int;
                    var94 = 0;
                    var get2: Array<en.mob.boss.BeholderTtcl>;
                    get2 = cast this._level.entitiesByClass.get(31357);
                    while (true) {
                        if (var94 >= get2.length) {
                            break;
                        }
                        var var31: en.mob.boss.BeholderTtcl;
                        var31 = get2[var94];
                        var94++;
                        var31.sweepAtk.startCooldown(oldSkillInfos.coolDown * (0.45 + Math.random() * 0.10000000000000003));
                    }
                }
            case "levelUp":
                if (this.iceClones != null) {
                    var var106: Int;
                    var106 = 0;
                    var iceClones2: Array<{ var e: HSprite; var followHead: Bool; var notActualClone: Bool; var offX: Float; var offY: Float; var scaleBonus: Float; }>;
                    iceClones2 = cast this.iceClones;
                    while (true) {
                        if (var106 >= iceClones2.length) {
                            break;
                        }
                        var var35: { var e: HSprite; var followHead: Bool; var notActualClone: Bool; var offX: Float; var offY: Float; var scaleBonus: Float; };
                        var35 = iceClones2[var106];
                        var106++;
                        var e2: HSprite;
                        e2 = var35.e;
                        if (e2 != null && e2.parent != null) {
                            e2.parent.removeChild(e2);
                        }
                    }
                }
                this.iceClones = null;
                var bLevel2: Int = this.bLevel;
                var var38: String = switch (bLevel2) {
                    case 1: "A";
                    case 2: "B";
                    case 3: "C";
                    default: "A";
                }
                this.idLevel = var38;
                var get3: SpriteLib = Assets.lib.get("atlas/beholder.atlas");
                var var117: String = "groundTentacleIdle" + this.idLevel;
                var loader: hxd.res.Loader = hxd.Res.get_loader();
                super.initSprite(get3, var117, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/beholder_n.png", hxd.res.Image) : hxd.res.Image)));
                this.spr.get_anim().registerStateAnim("groundTentacleIdle" + this.idLevel, 0, this.getSpeedAnim(), null);
                this.spr.get_anim().registerTransition("groundTentacleAtk" + this.idLevel, "groundTentacleIdle" + this.idLevel, "groundTentacleAtkIdle" + this.idLevel, null, null, null);
                this.sprScaleY = (this._isInGround ? 0.0 : 1.0);
            case "offGround":
                if (this.isStrokeAttk) {
                    this.delayer.cancelEverything();
                    this._isInGround = true;
                    if (this._isInGround) {
                        super.removeAllAffects(23);
                        super.removeAllAffects(8);
                        super.removeAllAffects(15);
                        super.setAffectS(5, 99999.0);
                        super.removeAllAffects(88);
                    } else {
                        super.setAffectResist(23, 0.0);
                        super.setAffectResist(46, 0.0);
                        super.setAffectResist(8, this.resistStun);
                        super.setAffectResist(15, this.resistRoot);
                        super.removeAllAffects(5);
                    }
                    this.isStrokeAttk = false;
                    var tw3: Tweenie;
                    tw3 = this.tw;
                    var var168: (Void -> Dynamic);
                    var168 = () -> this.sprScaleY;
                    var var169: (Void -> Float);
                    if (var168 == null) {
                        var169 = null;
                    } else {
                        var169 = () -> cast(var168(), Float);
                    }
                    var var170: ((Dynamic) -> Void);
                    var170 = (var1) -> this.sprScaleY = cast(var1, Float);
                    var var171: ((Float) -> Void);
                    var171 = var170;
                    tw3.create_(var169, var171, null, 0.0, null, 50.0);
                    this.radius = 0.0;
                    this.hei = this.radius;
                    super.unlockAi();
                    this.strokeAtk.startCooldown(null);
                    var strokeAtk2: tool.skill.OldMobSkill;
                    strokeAtk2 = this.strokeAtk;
                    var var186: Float;
                    var186 = 1.0 + Math.random();
                    var bLevel3: Int;
                    bLevel3 = this.bLevel;
                    var var196: Float;
                    switch (bLevel3) {
                        case 1:
                            var196 = 1.0;
                        case 2:
                            var196 = 0.5;
                        case 3:
                            var196 = 0.0;
                        default:
                            throw "this bLevel " + this.bLevel + " is not handled";
                    }
                    strokeAtk2.coolDownF *= var186 * var196;
                }
        }
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        var var9: Float;
        var get2: tool.Cooldown.CdInst;
        var var22: Float;
        var cd2: tool.Cooldown;
        super.onAffectChange(x, isActive);
        if (x == 133) {
            var anim: AnimManager = this.fxSweep.get_anim();
            if (isActive) {
                var9 = super.get_slowFactor();
            } else {
                var9 = 0.5;
            }
            anim.genSpeed = var9;
        }
        if ((x == 23 || x == 8 || x == 15) && this.isStrokeAttk) {
            if (isActive) {
                get2 = this.cd.fastCheck.get(-1675624448);
                if (get2 == null) {
                    var22 = 0.0;
                } else {
                    var22 = get2.frames;
                }
                this.timeLeftOffGround = var22 / this.cd.baseFps;
                cd2 = this.cd;
                cd2._unsetK(-1675624448);
                this.fxSweep.get_anim().genSpeed = 0.0;
            } else {
                this.fxSweep.get_anim().genSpeed = 0.5;
                this.cd._setS(-1675624448, this.timeLeftOffGround, false);
            }
        }
        if (x == 24) {
            this.fxSweep.get_anim().genSpeed = (isActive ? 0.05 : 0.5);
        }
    }

    public function levelUp(): Int {
        this.bLevel++;
        var bLevel2: Int = this.bLevel;
        this.bLevel = (bLevel2 < 3 ? bLevel2 : 3);
        this.resistStun = this.bLevel * 0.2;
        var tLock: Int = 2;
        var oldRatio: Float = super.getLifeRatio();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var life2: Dynamic = this._infos.life;
        var var72: Float;
        if (life2 == null) {
            var72 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(life2);
            switch (typeof2) {
                case TInt, TFloat:
                    var72 = cast(life2, Float);
                case TBool:
                    var72 = (cast(life2, Bool) == true ? 1.0 : 0.0);
                case TClass(var21):
                    if (var21 != hl.types.ArrayBase) {
                        if (var21 != String) {
                            var72 = 0.0;
                        } else {
                            var var35: String;
                            if (life2 == null) {
                                var35 = null;
                            } else {
                                var35 = Std.string(life2);
                            }
                            var72 = cast(Std.parseInt("0x" + var35.substr(1, 999)), Int);
                        }
                    } else {
                        var var24: Array<Float>;
                        var24 = life2;
                        if (var24.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var var87: Float;
                                var87 = var24[0];
                                var var28: Float;
                                if (null == null) {
                                    var28 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var97: Float;
                                    var97 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var97;
                                    var28 = 0.9 + ((Std.int(var97) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var109: Float;
                                var109 = var87 * var28;
                                var var122: Float;
                                if (Type.typeof(var24[0]) == Type.ValueType.TInt) {
                                    var122 = Std.int((var109 > 0.0 ? var109 + 0.5 : (var109 < 0.0 ? var109 - 0.5 : 0.0)));
                                } else {
                                    var122 = var109;
                                }
                                var72 = var122;
                            } else {
                                var72 = var24[0];
                            }
                        } else {
                            if (false) {
                                var72 = (var24[0] + var24[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var var140: Float;
                                    var140 = var24[0];
                                    var72 = var140 + Math.random() * (var24[1] - var140);
                                } else {
                                    var var156: Float;
                                    var156 = var24[0];
                                    var var164: Float;
                                    var164 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var164;
                                    var72 = var156 + ((Std.int(var164) & 1073741823) : Int) % 10007 / 10007.0 * (var24[1] - var156);
                                }
                            }
                        }
                    }
                default:
                    var72 = 0.0;
            }
        }
        super.initLife(Const.scaleMobLifeToTier(var72, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0) + (this.bLevel - 1)), null);
        this.life = Const.getIdealMobTier(Std.int(this.maxLife * oldRatio));
        super.cleanDOT();
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(-1673527296, tLock * this.cd.baseFps, false);
        this.move.stop();
        if (this.isSweepingAttk) {
            if (this.isSweepingAttk) {
                this._isInGround = true;
                if (this._isInGround) {
                    super.removeAllAffects(23);
                    super.removeAllAffects(8);
                    super.removeAllAffects(15);
                    super.setAffectS(5, 99999.0);
                    super.removeAllAffects(88);
                } else {
                    super.setAffectResist(23, 0.0);
                    super.setAffectResist(46, 0.0);
                    super.setAffectResist(8, this.resistStun);
                    super.setAffectResist(15, this.resistRoot);
                    super.removeAllAffects(5);
                }
                this.isSweepingAttk = false;
                this.shouldCheckSweep = false;
                this.sweepAtk.startCooldown(null);
                this.radius = 0.0;
                this.hei = this.radius;
                var tw2: Tweenie;
                tw2 = this.tw;
                var var50: (Void -> Dynamic);
                var50 = () -> this.sprScaleY;
                var var51: (Void -> Float);
                if (var50 == null) {
                    var51 = null;
                } else {
                    var51 = () -> cast(var50(), Float);
                }
                var var52: ((Dynamic) -> Void);
                var52 = (var1) -> this.sprScaleY = cast(var1, Float);
                var var53: ((Float) -> Void);
                var53 = var52;
                tw2.create_(var51, var53, null, 0.0, null, 50.0);
                var oldSkillInfos: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                oldSkillInfos = super.getOldSkillInfos("sweep");
                for (var60 in (cast this._level.entitiesByClass.get(31357) : Array<en.mob.boss.BeholderTtcl>)) {
                    var60.sweepAtk.startCooldown(oldSkillInfos.coolDown * (0.45 + Math.random() * 0.10000000000000003));
                }
            }
        } else {
            if (this.isStrokeAttk && this.isStrokeAttk) {
                this.delayer.cancelEverything();
                this._isInGround = true;
                if (this._isInGround) {
                    super.removeAllAffects(23);
                    super.removeAllAffects(8);
                    super.removeAllAffects(15);
                    super.setAffectS(5, 99999.0);
                    super.removeAllAffects(88);
                } else {
                    super.setAffectResist(23, 0.0);
                    super.setAffectResist(46, 0.0);
                    super.setAffectResist(8, this.resistStun);
                    super.setAffectResist(15, this.resistRoot);
                    super.removeAllAffects(5);
                }
                this.isStrokeAttk = false;
                var tw3: Tweenie;
                tw3 = this.tw;
                var var300: (Void -> Dynamic);
                var300 = () -> this.sprScaleY;
                var var301: (Void -> Float);
                if (var300 == null) {
                    var301 = null;
                } else {
                    var301 = () -> cast(var300(), Float);
                }
                var var302: ((Dynamic) -> Void);
                var302 = (var1) -> this.sprScaleY = cast(var1, Float);
                var var303: ((Float) -> Void);
                var303 = var302;
                tw3.create_(var301, var303, null, 0.0, null, 50.0);
                this.radius = 0.0;
                this.hei = this.radius;
                super.unlockAi();
                this.strokeAtk.startCooldown(null);
                var strokeAtk2: tool.skill.OldMobSkill;
                strokeAtk2 = this.strokeAtk;
                var var318: Float;
                var318 = 1.0 + Math.random();
                var bLevel3: Int;
                bLevel3 = this.bLevel;
                var var328: Float;
                switch (bLevel3) {
                    case 1:
                        var328 = 1.0;
                    case 2:
                        var328 = 0.5;
                    case 3:
                        var328 = 0.0;
                    default:
                        throw "this bLevel " + this.bLevel + " is not handled";
                }
                strokeAtk2.coolDownF *= var318 * var328;
            }
        }
        for (c in this.oldSkills) {
            if (c.chargeF > 0.0) {
                c.interrupt();
            }
        }
        this.strokeAtk.resetCoolDown();
        if (this.sweepAtk != null) {
            this.sweepAtk.resetCoolDown();
        }
        super.unlockAi();
        super.lockAiS(tLock);
        return this.bLevel;
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (this.iceClones != null) {
            for (var6 in this.iceClones) {
                var e2: HSprite;
                e2 = var6.e;
                if (e2 != null && e2.parent != null) {
                    e2.parent.removeChild(e2);
                }
            }
        }
        this.iceClones = null;
        var bLevel2: Int = this.bLevel;
        var var13: String = switch (bLevel2) {
            case 1: "A";
            case 2: "B";
            case 3: "C";
            default: "A";
        }
        this.idLevel = var13;
        var get2: SpriteLib = Assets.lib.get("atlas/beholder.atlas");
        var var50: String = "groundTentacleIdle" + this.idLevel;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, var50, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/beholder_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("groundTentacleIdle" + this.idLevel, 0, this.getSpeedAnim(), null);
        this.spr.get_anim().registerTransition("groundTentacleAtk" + this.idLevel, "groundTentacleIdle" + this.idLevel, "groundTentacleAtkIdle" + this.idLevel, null, null, null);
        this.sprScaleY = (this._isInGround ? 0.0 : 1.0);
        var hSprite: HSprite = new HSprite(Assets.fxEnemy, "fxDashBeholderA", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.fxSweep = hSprite;
        var fxSweepPivot: SpritePivot = this.fxSweep.pivot;
        fxSweepPivot.centerFactorX = 1.0;
        fxSweepPivot.centerFactorY = 1.0;
        fxSweepPivot.usingFactor = true;
        fxSweepPivot.isUndefined = false;
        this.fxSweep.get_anim().play("fxDashBeholderA", null, null).loop(null);
        this.fxSweep.get_anim().genSpeed = 0.5;
        this.fxSweep.alpha = 0.0;
        this._level.scroller.addChildAt(this.fxSweep, Const.DP_ROOM_MAIN);
        super.set_easeSpritePos(true);
    }

    public override function init(): Void {
        this.fxSweepVisible = false;
        this.isSweepingAttk = false;
        this.isStrokeAttk = false;
        super.init();
        this.delayer.addS(null, function() {
        var e: Event = this._level.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_beholder_tentacleloop.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        e.volume = 0.0;
        e.holdWhile(this.isAlive, true, 0.25, function(chan: hxd.snd.Channel) {
        var sqSpeed: Float = this.dx * this.dx + this.dy * this.dy;
        var target: Float = (sqSpeed > 0.0 ? 0.33 : 0.0);
        chan.set_volume(chan.volume + (target - chan.volume) * 0.1);
        });
    }, Math.random() * 0.33);
    }

    public function getSpeedAnim(): Float {
        var bLevel2: Int = this.bLevel;
        switch (bLevel2) {
            case 1:
                return 1.0;
            case 2:
                return 1.5;
            case 3:
                return 2.0;
            default:
                return 1.0;
        }
    }

    public function enableSweep(): Void {
        this.sweepEnable = true;
        this.initSkills();
    }

    public override function initSkills(): Void {
        super.initSkills();
        var strokeArea: tool.Area = new tool.Area(48.0, (this.heiC * 24 : Float));
        strokeArea.setRelativePos(this, 0.0, 0.0);
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("stroke");
        this.strokeAtk = super.createOldMobSkill(inf);
        this.strokeAtk.areas.push(strokeArea);
        this.strokeAtk.dynOnChargeStart = function(): Void { this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_charge.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null); };
        this.strokeAtk.dynOnExecute = function(__lam0: Float): Void { __anon_29050(__ClosureCtx_14508.Ctx(inf, this), __lam0); };
        this.strokeAtk.dynOnTouchEntity = function(this_): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        };
        this.strokeAtk.dynOnInterrupt = function(_arg: Float) {
        var var56: Float;
        if (this.isStrokeAttk) {
            this.delayer.cancelEverything();
            this._isInGround = true;
            if (this._isInGround) {
                this.removeAllAffects(23);
                this.removeAllAffects(8);
                this.removeAllAffects(15);
                this.setAffectS(5, 99999.0);
                this.removeAllAffects(88);
            } else {
                this.setAffectResist(23, 0.0);
                this.setAffectResist(46, 0.0);
                this.setAffectResist(8, this.resistStun);
                this.setAffectResist(15, this.resistRoot);
                this.removeAllAffects(5);
            }
            this.isStrokeAttk = false;
            this.tw.create_(function(): Dynamic {
                return this.sprScaleY;
            }, function(var1: Dynamic): Void {
                this.sprScaleY = cast(var1, Float);
            }, null, 0.0, null, 50.0);
            this.radius = 0.0;
            this.hei = this.radius;
            this.unlockAi();
            this.strokeAtk.startCooldown(null);
            var arg0StrokeAtk: tool.skill.OldMobSkill = this.strokeAtk;
            var var50: Float = 1.0 + Math.random();
            var arg0BLevel: Int = this.bLevel;
            switch (arg0BLevel) {
                case 1:
                    var56 = 1.0;
                case 2:
                    var56 = 0.5;
                case 3:
                    var56 = 0.0;
                default:
                    throw "this bLevel " + this.bLevel + " is not handled";
            }
            arg0StrokeAtk.coolDownF *= var50 * var56;
        }
    };
        this.strokeAtk.canUse = function(): Bool {
        if (!this.isSweepingAttk && !this.cd.fastCheck.exists(-1673527296) && !this.bldr.cd.fastCheck.exists(-1671430144)) {
            return !this.bldr.cd.fastCheck.exists(-1669332992);
        }
        return false;
    };
        if (this.sweepEnable) {
            this.sweepArea = new tool.Area(24.0, 0.5 * this.heiC * 24.0);
            this.sweepArea.setRelativePos(this, 0.0, 0.0);
            var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("sweep");
            this.sweepAtk = super.createOldMobSkill(inf1);
            this.sweepAtk.dynOnExecute = (inf) -> {
        var var26: Int;
        var pf2: Platform;
        var var75: Int;
        this.isSweepingAttk = true;
        if (Std.random(2) == 0) {
            var26 = this.get_pf().left + 1;
        } else {
            var pf: Platform = this.get_pf();
            var26 = pf.left + pf.wid - 1 - 1;
        }
        this.sweepBeginX = var26;
        var aTarget2: Entity = this.aTarget;
        var var38: Float = aTarget2.cx + aTarget2.xr;
        var var44: Float = aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei;
        var var49: Float = this.sweepBeginX + 0.5;
        var var53: Float = this.aTarget.cy + 0.5;
        var var59: Float = Math.sqrt((var38 - var49) * (var38 - var49) + (var44 - var53) * (var44 - var53));
        var propsDistance: Float = cast(inf1.props.distance, Float);
        if (var59 < propsDistance) {
            var sweepBeginX2: Int = this.sweepBeginX;
            if (sweepBeginX2 == this.get_pf().left + 1) {
                pf2 = this.get_pf();
                var75 = pf2.left + pf2.wid - 1 - 1;
            } else {
                var75 = this.get_pf().left + 1;
            }
            this.sweepBeginX = var75;
        }
        this.move.goto(this.sweepBeginX, this.cy);
        return;
    };
            this.sweepAtk.canUse = function(): Bool {
        if (this.get_pf() == null) {
            return false;
        }
        if (this.isStrokeAttk) {
            return false;
        }
        var var9: Array<en.mob.boss.BeholderTtcl> = pr.Level.inlineL41(this._level.entitiesByClass, 31357);
        for (ttcl in var9) {
            if (ttcl.isSweepingAttk) {
                return false;
            }
        }
        return !this.cd.fastCheck.exists(-1673527296);
    };
        }
    }

    public override function inDetectArea(e: Entity): Bool {
        return true;
    }

    public override function behaviourAi(): Void {
        if (this.life <= 0 || this.destroyed || super.aiLocked() || this.isSweepingAttk || this.isStrokeAttk || this.cd.fastCheck.exists(-1673527296)) {
            return;
        }
        if (!super.hasSkillCharging() && !this.isSweepingAttk) {
            if (!this.strokeAtk.isReady()) {
                if (super.get_pf() != null && (this.destX == null || this.cx == this.destX)) {
                    var left2: Int;
                    left2 = super.get_pf().left;
                    var pf: Platform;
                    pf = super.get_pf();
                    this.destX = left2 + Std.random(pf.left + pf.wid - 1 - left2 + 1);
                } else {
                    this.move.goto(cast(this.destX, Int), this.cy);
                }
            } else {
                super.behaviourAi();
            }
        }
        var var48: Bool;
        if (this.aTarget != null) {
            var aTarget2: Entity = this.aTarget;
            var48 = aTarget2.life > 0 && !aTarget2.destroyed;
        } else {
            var48 = false;
        }
        if (var48 && !super.hasSkillCharging() && !this.isStrokeAttk && !this.isSweepingAttk) {
            if (this.sweepAtk != null && this.sweepAtk.isReady() && this.sweepAtk.canUse()) {
                this.sweepAtk.prepare(null);
            } else {
                if (this.strokeAtk != null && this.strokeAtk.isReady() && this.strokeAtk.getTouchingAreaFor(this.aTarget) != null && super._isOnScreen() && this.strokeAtk.canUse()) {
                    this.strokeAtk.prepareOnOwnerTarget(null, null);
                }
            }
        }
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (!this._isInGround) {
            return super.canBeHitBy(by);
        }
        return false;
    }

    public override function canHaveRepellingWith(e: Entity): Bool {
        return !Std.is(e, en.mob.boss.BeholderTtcl);
    }

    public override function getMoveSpeedMul(): Float {
        if (this.isSweepingAttk) {
            return super.getMoveSpeedMul() * this.bLevel;
        }
        return super.getMoveSpeedMul() * (this.strokeAtk.coolDownF > 0.0 ? 0.5 : 1.0) * this.bLevel * 0.75;
    }

    public override function onDie(): Void {
        super.onDie();
        if (this.bldr != null && this.bldr.life > 0 && !this.bldr.isDying) {
            this.bldr.onTtclDeath(this);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var fxSweep2: HSprite = this.fxSweep;
        if (fxSweep2 != null && fxSweep2.parent != null) {
            fxSweep2.parent.removeChild(fxSweep2);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.isSweepingAttk) {
            this.updateSweepingAttk();
        }
    }

    public function updateSweepingAttk(): Void {
        if (this.cx == this.sweepBeginX && this._isInGround) {
            this._level.fx.attackAnnounce(this);
            this.shouldCheckSweep = true;
            if (super.get_pf() == null) {
                if (this.isSweepingAttk) {
                    this._isInGround = true;
                    if (this._isInGround) {
                        super.removeAllAffects(23);
                        super.removeAllAffects(8);
                        super.removeAllAffects(15);
                        super.setAffectS(5, 99999.0);
                        super.removeAllAffects(88);
                    } else {
                        super.setAffectResist(23, 0.0);
                        super.setAffectResist(46, 0.0);
                        super.setAffectResist(8, this.resistStun);
                        super.setAffectResist(15, this.resistRoot);
                        super.removeAllAffects(5);
                    }
                    this.isSweepingAttk = false;
                    this.shouldCheckSweep = false;
                    this.sweepAtk.startCooldown(null);
                    this.radius = 0.0;
                    this.hei = this.radius;
                    var tw2: Tweenie;
                    tw2 = this.tw;
                    var var15: (Void -> Dynamic);
                    var15 = () -> this.sprScaleY;
                    var var16: (Void -> Float);
                    if (var15 == null) {
                        var16 = null;
                    } else {
                        var16 = () -> cast(var15(), Float);
                    }
                    var var17: ((Dynamic) -> Void);
                    var17 = (var1) -> this.sprScaleY = cast(var1, Float);
                    var var18: ((Float) -> Void);
                    var18 = var17;
                    tw2.create_(var16, var18, null, 0.0, null, 50.0);
                    var oldSkillInfos: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                    oldSkillInfos = super.getOldSkillInfos("sweep");
                    for (var29 in (cast this._level.entitiesByClass.get(31357) : Array<en.mob.boss.BeholderTtcl>)) {
                        var29.sweepAtk.startCooldown(oldSkillInfos.coolDown * (0.45 + Math.random() * 0.10000000000000003));
                    }
                }
                return;
            }
            var var95: Int;
            if (this.sweepBeginX == super.get_pf().left + 1) {
                var pf: Platform;
                pf = super.get_pf();
                var95 = pf.left + pf.wid - 1 - 1;
            } else {
                var95 = super.get_pf().left + 1;
            }
            this.sweepEndX = var95;
            this.move.goto(this.sweepEndX, this.cy);
            this._isInGround = false;
            if (this._isInGround) {
                super.removeAllAffects(23);
                super.removeAllAffects(8);
                super.removeAllAffects(15);
                super.setAffectS(5, 99999.0);
                super.removeAllAffects(88);
            } else {
                super.setAffectResist(23, 0.0);
                super.setAffectResist(46, 0.0);
                super.setAffectResist(8, this.resistStun);
                super.setAffectResist(15, this.resistRoot);
                super.removeAllAffects(5);
            }
            this.hei = this.heiC * 24;
            this.radius = this.hei * 0.25;
            var _tween: Tween = Tweenie.inlineL357(this.tw, function(): Dynamic {
                return this.sprScaleY;
            }, function(_setV: Dynamic): Void {
                this.sprScaleY = cast(_setV, Float);
            }, null, 1.0, 50.0);
            this.spr.get_anim().play("groundTentacleDash" + this.idLevel, null, null).loop(null);
            var var149: Int = ((this.sweepBeginX < this.sweepEndX ? 1 : -1) >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var149) {
                this.onDirChange(var149);
            }
            this.dir = var149;
        } else {
            if (this.cx == this.sweepEndX && !this._isInGround) {
                this.shouldCheckSweep = false;
                if (this.isSweepingAttk) {
                    this._isInGround = true;
                    if (this._isInGround) {
                        super.removeAllAffects(23);
                        super.removeAllAffects(8);
                        super.removeAllAffects(15);
                        super.setAffectS(5, 99999.0);
                        super.removeAllAffects(88);
                    } else {
                        super.setAffectResist(23, 0.0);
                        super.setAffectResist(46, 0.0);
                        super.setAffectResist(8, this.resistStun);
                        super.setAffectResist(15, this.resistRoot);
                        super.removeAllAffects(5);
                    }
                    this.isSweepingAttk = false;
                    this.shouldCheckSweep = false;
                    this.sweepAtk.startCooldown(null);
                    this.radius = 0.0;
                    this.hei = this.radius;
                    var tw4: Tweenie;
                    tw4 = this.tw;
                    var var183: (Void -> Dynamic);
                    var183 = () -> this.sprScaleY;
                    var var184: (Void -> Float);
                    if (var183 == null) {
                        var184 = null;
                    } else {
                        var184 = () -> cast(var183(), Float);
                    }
                    var var185: ((Dynamic) -> Void);
                    var185 = (var1) -> this.sprScaleY = cast(var1, Float);
                    var var186: ((Float) -> Void);
                    var186 = var185;
                    tw4.create_(var184, var186, null, 0.0, null, 50.0);
                    var oldSkillInfos2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                    oldSkillInfos2 = super.getOldSkillInfos("sweep");
                    for (var204 in (cast this._level.entitiesByClass.get(31357) : Array<en.mob.boss.BeholderTtcl>)) {
                        var204.sweepAtk.startCooldown(oldSkillInfos2.coolDown * (0.45 + Math.random() * 0.10000000000000003));
                    }
                }
            } else {
                if (!this.move.hasTarget()) {
                    this.shouldCheckSweep = false;
                    if (!this._isInGround) {
                        this.move.goto(this.sweepEndX, this.cy);
                    } else {
                        this.move.goto(this.sweepBeginX, this.cy);
                    }
                }
            }
        }
        var var39: Bool;
        if (this.shouldCheckSweep) {
            var dx2: Float = this.dx;
            var39 = (dx2 < 0.0 ? -dx2 : dx2) >= 0.05;
        } else {
            var39 = false;
        }
        if (var39) {
            var var41: tool.Team.TeamIterator;
            if (this._team == null) {
                var41 = null;
            } else {
                var var233: tool.Team;
                var233 = this._team;
                var41 = var233.opponentsIterator.reset(var233);
            }
            while (var41.hasNext()) {
                var next2: Entity;
                next2 = var41.next();
                var var238: Float;
                if (next2 == null) {
                    var238 = 99999.0;
                } else {
                    var var247: Float;
                    var247 = this.cx + this.xr - (next2.cx + next2.xr);
                    var var260: Float;
                    var260 = this.cy + this.yr - 0.020833333333333332 * this.hei - (next2.cy + next2.yr - 0.020833333333333332 * next2.hei);
                    var238 = var247 * var247 + var260 * var260;
                }
                if (var238 <= 9.0) {
                    var var265: Int;
                    if (next2 == null) {
                        var265 = this.dir;
                    } else {
                        var265 = ((next2.cx + next2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    if (var265 == this.dir) {
                        this.hitSweep(next2);
                    }
                }
            }
        }
    }

    public override function contactAttack(e: Entity): Void {
        super.contactAttack(e);
    }

    public function hitSweep(e: Entity): Void {
        var var3: Int;
        if (e == null) {
            var3 = this.dir;
        } else {
            var3 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        if (var3 != this.dir) {
            return;
        }
        if (e.isDodgingWithoutParry()) {
            return;
        }
        var sweepArea2: tool.Area = this.sweepArea;
        var var49: Bool;
        if (e.life > 0 && !e.destroyed) {
            if (e.useRectHitbox) {
                if (sweepArea2.isCircle) {
                    var var52: Float;
                    if (sweepArea2.relativeTo == null) {
                        var52 = sweepArea2.x;
                    } else {
                        var relativeTo2: Entity;
                        relativeTo2 = sweepArea2.relativeTo;
                        var52 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + sweepArea2.x * sweepArea2.relativeTo.dir;
                    }
                    var var16: Bool;
                    if (var52 >= (e.cx + e.xr) * 24.0 - e.radius - sweepArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                        var var81: Float;
                        if (sweepArea2.relativeTo == null) {
                            var81 = sweepArea2.x;
                        } else {
                            var relativeTo3: Entity;
                            relativeTo3 = sweepArea2.relativeTo;
                            var81 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + sweepArea2.x * sweepArea2.relativeTo.dir;
                        }
                        var16 = var81 < (e.cx + e.xr) * 24.0 + e.radius + sweepArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        var16 = false;
                    }
                    var var20: Bool;
                    if (var16) {
                        var var112: Float;
                        if (sweepArea2.relativeTo == null) {
                            var112 = sweepArea2.y;
                        } else {
                            if (sweepArea2.relativeTo.affects[0].length > 0) {
                                var relativeTo4: Entity;
                                relativeTo4 = sweepArea2.relativeTo;
                                var112 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - sweepArea2.relativeTo.hei * 0.5 + sweepArea2.y;
                            } else {
                                var relativeTo5: Entity;
                                relativeTo5 = sweepArea2.relativeTo;
                                var112 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + sweepArea2.y;
                            }
                        }
                        var20 = var112 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - sweepArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        var20 = false;
                    }
                    if (var20) {
                        var var169: Float;
                        if (sweepArea2.relativeTo == null) {
                            var169 = sweepArea2.y;
                        } else {
                            if (sweepArea2.relativeTo.affects[0].length > 0) {
                                var relativeTo6: Entity;
                                relativeTo6 = sweepArea2.relativeTo;
                                var169 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - sweepArea2.relativeTo.hei * 0.5 + sweepArea2.y;
                            } else {
                                var relativeTo7: Entity;
                                relativeTo7 = sweepArea2.relativeTo;
                                var169 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + sweepArea2.y;
                            }
                        }
                        var49 = var169 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + sweepArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        var49 = false;
                    }
                } else {
                    var var231: Float;
                    if (sweepArea2.relativeTo == null) {
                        var231 = sweepArea2.x;
                    } else {
                        var relativeTo8: Entity;
                        relativeTo8 = sweepArea2.relativeTo;
                        var231 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + sweepArea2.x * sweepArea2.relativeTo.dir;
                    }
                    var var282: Bool;
                    if (var231 >= (e.cx + e.xr) * 24.0 - e.radius - sweepArea2.widPx * 0.5) {
                        var var257: Float;
                        if (sweepArea2.relativeTo == null) {
                            var257 = sweepArea2.x;
                        } else {
                            var relativeTo9: Entity;
                            relativeTo9 = sweepArea2.relativeTo;
                            var257 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + sweepArea2.x * sweepArea2.relativeTo.dir;
                        }
                        var282 = var257 < (e.cx + e.xr) * 24.0 + e.radius + sweepArea2.widPx * 0.5;
                    } else {
                        var282 = false;
                    }
                    var var337: Bool;
                    if (var282) {
                        var var284: Float;
                        if (sweepArea2.relativeTo == null) {
                            var284 = sweepArea2.y;
                        } else {
                            if (sweepArea2.relativeTo.affects[0].length > 0) {
                                var relativeTo10: Entity;
                                relativeTo10 = sweepArea2.relativeTo;
                                var284 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - sweepArea2.relativeTo.hei * 0.5 + sweepArea2.y;
                            } else {
                                var relativeTo11: Entity;
                                relativeTo11 = sweepArea2.relativeTo;
                                var284 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + sweepArea2.y;
                            }
                        }
                        var337 = var284 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - sweepArea2.heiPx * 0.5;
                    } else {
                        var337 = false;
                    }
                    if (var337) {
                        var var339: Float;
                        if (sweepArea2.relativeTo == null) {
                            var339 = sweepArea2.y;
                        } else {
                            if (sweepArea2.relativeTo.affects[0].length > 0) {
                                var relativeTo12: Entity;
                                relativeTo12 = sweepArea2.relativeTo;
                                var339 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - sweepArea2.relativeTo.hei * 0.5 + sweepArea2.y;
                            } else {
                                var relativeTo13: Entity;
                                relativeTo13 = sweepArea2.relativeTo;
                                var339 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + sweepArea2.y;
                            }
                        }
                        var49 = var339 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + sweepArea2.heiPx * 0.5;
                    } else {
                        var49 = false;
                    }
                }
            } else {
                if (sweepArea2.isCircle) {
                    var var397: Float;
                    if (sweepArea2.relativeTo == null) {
                        var397 = sweepArea2.x;
                    } else {
                        var relativeTo14: Entity;
                        relativeTo14 = sweepArea2.relativeTo;
                        var397 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + sweepArea2.x * sweepArea2.relativeTo.dir;
                    }
                    var var413: Float;
                    if (sweepArea2.relativeTo == null) {
                        var413 = sweepArea2.y;
                    } else {
                        if (sweepArea2.relativeTo.affects[0].length > 0) {
                            var relativeTo15: Entity;
                            relativeTo15 = sweepArea2.relativeTo;
                            var413 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - sweepArea2.relativeTo.hei * 0.5 + sweepArea2.y;
                        } else {
                            var relativeTo16: Entity;
                            relativeTo16 = sweepArea2.relativeTo;
                            var413 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + sweepArea2.y;
                        }
                    }
                    var var455: Float;
                    var455 = (e.cx + e.xr) * 24.0;
                    var var465: Float;
                    var465 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    var49 = (var397 - var455) * (var397 - var455) + (var413 - var465) * (var413 - var465) <= (sweepArea2.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (sweepArea2.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                } else {
                    var var493: Float;
                    if (sweepArea2.relativeTo == null) {
                        var493 = sweepArea2.x;
                    } else {
                        var relativeTo17: Entity;
                        relativeTo17 = sweepArea2.relativeTo;
                        var493 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + sweepArea2.x * sweepArea2.relativeTo.dir;
                    }
                    var var551: Bool;
                    if ((e.cx + e.xr) * 24.0 >= var493 - sweepArea2.widPx * 0.5 - e.radius * 0.75) {
                        var var523: Float;
                        if (sweepArea2.relativeTo == null) {
                            var523 = sweepArea2.x;
                        } else {
                            var relativeTo18: Entity;
                            relativeTo18 = sweepArea2.relativeTo;
                            var523 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + sweepArea2.x * sweepArea2.relativeTo.dir;
                        }
                        var551 = (e.cx + e.xr) * 24.0 < var523 + sweepArea2.widPx * 0.5 + e.radius * 0.75;
                    } else {
                        var551 = false;
                    }
                    var var609: Bool;
                    if (var551) {
                        var var554: Float;
                        if (sweepArea2.relativeTo == null) {
                            var554 = sweepArea2.y;
                        } else {
                            if (sweepArea2.relativeTo.affects[0].length > 0) {
                                var relativeTo19: Entity;
                                relativeTo19 = sweepArea2.relativeTo;
                                var554 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - sweepArea2.relativeTo.hei * 0.5 + sweepArea2.y;
                            } else {
                                var relativeTo20: Entity;
                                relativeTo20 = sweepArea2.relativeTo;
                                var554 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + sweepArea2.y;
                            }
                        }
                        var609 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= var554 - sweepArea2.heiPx * 0.5 - e.radius * 0.75;
                    } else {
                        var609 = false;
                    }
                    if (var609) {
                        var var612: Float;
                        if (sweepArea2.relativeTo == null) {
                            var612 = sweepArea2.y;
                        } else {
                            if (sweepArea2.relativeTo.affects[0].length > 0) {
                                var relativeTo21: Entity;
                                relativeTo21 = sweepArea2.relativeTo;
                                var612 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - sweepArea2.relativeTo.hei * 0.5 + sweepArea2.y;
                            } else {
                                var relativeTo22: Entity;
                                relativeTo22 = sweepArea2.relativeTo;
                                var612 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + sweepArea2.y;
                            }
                        }
                        var49 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < var612 + sweepArea2.heiPx * 0.5 + e.radius * 0.75;
                    } else {
                        var49 = false;
                    }
                }
            }
        } else {
            var49 = false;
        }
        if (var49 && !e.cd.fastCheck.exists(591396864)) {
            var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("sweep");
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, e);
            var eCd: tool.Cooldown = e.cd;
            eCd._setF(591396864, 0.3 * e.cd.baseFps, false);
            var adjustedWeightFactor: Float = super.getAdjustedWeightFactor(e);
            var pow_: Float = (adjustedWeightFactor > 1.0 ? 1.0 : adjustedWeightFactor);
            var var720: Float = (0.3 + Math.random() * 0.04999999999999999) * ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1) * pow_;
            e.bump(var720, 0.0, null);
            if (Std.is(e, en.Hero)) {
                Boot.ME.slowMo(0.4, 0.3, true, null);
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._setF(2078277632, 0.2 * this.cd.baseFps, false);
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.bldr != null && this.bldr.life > 0 && this.cd.fastCheck.exists(-1673527296) && !this.cd._hasSetF(1797259264, 0.2 * this.cd.baseFps, false)) {
            var bldr3: en.mob.boss.Beholder = this.bldr;
            var bldr2: en.mob.boss.Beholder = this.bldr;
            this._level.fx.lightningBolt((bldr3.cx + bldr3.xr) * 24.0, (bldr2.cy + bldr2.yr) * 24.0 - bldr2.hei * 0.5, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 0.0, 2739096, 12536545, null, true, null);
        }
        if (this.lifeBar != null) {
            var lifeBar2: LifeBar = this.lifeBar;
            lifeBar2.visible = !this._isInGround;
            lifeBar2.outline.visible = lifeBar2.lastMax.visible = lifeBar2.bar.visible = lifeBar2.bg.visible = lifeBar2.visible;
            for (var111 in lifeBar2.lines) {
                var111.visible = lifeBar2.visible;
            }
        }
        if (this._isInGround && !this.cd._hasSetF(-1667235840, 0.0025 * this.cd.baseFps, false)) {
            this._level.fx.dirtSpout((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, (this.dx != 0.0 ? 20.0 : 10.0));
        }
        var fxSweep2: HSprite = this.fxSweep;
        fxSweep2.posChanged = true;
        fxSweep2.x = this.spr.x;
        fxSweep2.posChanged = true;
        fxSweep2.y = this.spr.y;
        if (!this._isInGround && this.isSweepingAttk && this.dx != 0.0) {
            var fxSweep3: HSprite = this.fxSweep;
            fxSweep3.posChanged = true;
            fxSweep3.scaleX = this.dir;
            if (!this.fxSweepVisible) {
                this.fxSweepVisible = true;
                var tw2: Tweenie;
                tw2 = this.tw;
                var var38: (Void -> Dynamic);
                var38 = () -> this.fxSweep.alpha;
                var var39: (Void -> Float);
                if (var38 == null) {
                    var39 = null;
                } else {
                    var39 = () -> cast(var38(), Float);
                }
                var var40: ((Dynamic) -> Void);
                var40 = (var1) -> this.fxSweep.alpha = cast(var1, Float);
                var var41: ((Float) -> Void);
                var41 = var40;
                tw2.create_(var39, var41, null, 0.5, null, 200.0);
            }
        } else {
            if (this.fxSweepVisible) {
                this.fxSweepVisible = false;
                var tw3: Tweenie;
                tw3 = this.tw;
                var var188: (Void -> Dynamic);
                var188 = () -> this.fxSweep.alpha;
                var var189: (Void -> Float);
                if (var188 == null) {
                    var189 = null;
                } else {
                    var189 = () -> cast(var188(), Float);
                }
                var var190: ((Dynamic) -> Void);
                var190 = (var1) -> this.fxSweep.alpha = cast(var1, Float);
                var var191: ((Float) -> Void);
                var191 = var190;
                tw3.create_(var189, var191, null, 0.0, null, 200.0);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.BeholderTtcl.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.boss.BeholderTtcl.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.bldr);
        var var5: Int = (this._isInGround ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var5;
        var heiC2: Int = this.heiC;
        if (heiC2 >= 0 && heiC2 < 128) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = heiC2;
        } else {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out4.b);
            var pos4: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos4 + 1;
            b4[pos4] = 128;
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                (@:privateAccess out5.__expand(0));
            }
            (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), heiC2);
            @:privateAccess out5.pos += 4;
        }
        var bLevel2: Int = this.bLevel;
        if (bLevel2 >= 0 && bLevel2 < 128) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = bLevel2;
        } else {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out7.b);
            var pos6: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos6 + 1;
            b6[pos6] = 128;
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                (@:privateAccess out8.__expand(0));
            }
            (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), bLevel2);
            @:privateAccess out8.pos += 4;
        }
        if (this.destX == null) {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out9.b);
            var pos7: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos7 + 1;
            b7[pos7] = 0;
        } else {
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out10.b);
            var pos8: Int = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos8 + 1;
            b8[pos8] = 1;
            var destX2: Int = cast(this.destX, Int);
            if (destX2 >= 0 && destX2 < 128) {
                var out11: haxe.io.BytesBuffer;
                out11 = __ctx.out;
                if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                    (@:privateAccess out11.__expand(0));
                }
                var b9: hl.Bytes;
                b9 = (@:privateAccess out11.b);
                var pos9: Int;
                pos9 = (@:privateAccess out11.pos);
                @:privateAccess out11.pos = pos9 + 1;
                b9[pos9] = destX2;
            } else {
                var out12: haxe.io.BytesBuffer;
                out12 = __ctx.out;
                if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                    (@:privateAccess out12.__expand(0));
                }
                var b10: hl.Bytes;
                b10 = (@:privateAccess out12.b);
                var pos10: Int;
                pos10 = (@:privateAccess out12.pos);
                @:privateAccess out12.pos = pos10 + 1;
                b10[pos10] = 128;
                var out13: haxe.io.BytesBuffer;
                out13 = __ctx.out;
                if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                    (@:privateAccess out13.__expand(0));
                }
                (@:privateAccess out13.b).setI32((@:privateAccess out13.pos), destX2);
                @:privateAccess out13.pos += 4;
            }
        }
        var idLevel2: String = this.idLevel;
        if (idLevel2 == null) {
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                (@:privateAccess out14.__expand(0));
            }
            var b11: hl.Bytes = (@:privateAccess out14.b);
            var pos11: Int = (@:privateAccess out14.pos);
            @:privateAccess out14.pos = pos11 + 1;
            b11[pos11] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(idLevel2, null);
            var var146: Int = ofString2.length + 1;
            if (var146 >= 0 && var146 < 128) {
                var out15: haxe.io.BytesBuffer;
                out15 = __ctx.out;
                if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                    (@:privateAccess out15.__expand(0));
                }
                var b12: hl.Bytes;
                b12 = (@:privateAccess out15.b);
                var pos12: Int;
                pos12 = (@:privateAccess out15.pos);
                @:privateAccess out15.pos = pos12 + 1;
                b12[pos12] = var146;
            } else {
                var out16: haxe.io.BytesBuffer;
                out16 = __ctx.out;
                if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                    (@:privateAccess out16.__expand(0));
                }
                var b13: hl.Bytes;
                b13 = (@:privateAccess out16.b);
                var pos13: Int;
                pos13 = (@:privateAccess out16.pos);
                @:privateAccess out16.pos = pos13 + 1;
                b13[pos13] = 128;
                var out17: haxe.io.BytesBuffer;
                out17 = __ctx.out;
                if ((@:privateAccess out17.size) < (@:privateAccess out17.pos) + 4) {
                    (@:privateAccess out17.__expand(0));
                }
                (@:privateAccess out17.b).setI32((@:privateAccess out17.pos), var146);
                @:privateAccess out17.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var timeLeftOffGround2: Float = this.timeLeftOffGround;
        var out18: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out18.size) < (@:privateAccess out18.pos) + 4) {
            (@:privateAccess out18.__expand(0));
        }
        if ((@:privateAccess out18.pos) & 3 == 0) {
            (@:privateAccess out18.b).setF32((@:privateAccess out18.pos), timeLeftOffGround2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, timeLeftOffGround2);
            ((@:privateAccess out18.b)).blit((@:privateAccess out18.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out18.pos += 4;
        var var205: Int = (this.sweepEnable ? 1 : 0);
        var out19: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
            (@:privateAccess out19.__expand(0));
        }
        var b14: hl.Bytes = (@:privateAccess out19.b);
        var pos14: Int = (@:privateAccess out19.pos);
        @:privateAccess out19.pos = pos14 + 1;
        b14[pos14] = var205;
        var resistRoot2: Float = this.resistRoot;
        var out20: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out20.size) < (@:privateAccess out20.pos) + 4) {
            (@:privateAccess out20.__expand(0));
        }
        if ((@:privateAccess out20.pos) & 3 == 0) {
            (@:privateAccess out20.b).setF32((@:privateAccess out20.pos), resistRoot2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, resistRoot2);
            ((@:privateAccess out20.b)).blit((@:privateAccess out20.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out20.pos += 4;
        var resistStun2: Float = this.resistStun;
        var out21: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out21.size) < (@:privateAccess out21.pos) + 4) {
            (@:privateAccess out21.__expand(0));
        }
        if ((@:privateAccess out21.pos) & 3 == 0) {
            (@:privateAccess out21.b).setF32((@:privateAccess out21.pos), resistStun2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, resistStun2);
            ((@:privateAccess out21.b)).blit((@:privateAccess out21.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out21.pos += 4;
        var hurtParent2: Float = this.hurtParent;
        var out22: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out22.size) < (@:privateAccess out22.pos) + 4) {
            (@:privateAccess out22.__expand(0));
        }
        if ((@:privateAccess out22.pos) & 3 == 0) {
            (@:privateAccess out22.b).setF32((@:privateAccess out22.pos), hurtParent2);
        } else {
            var bytesAlignBuffer4: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer4.setF32(0, hurtParent2);
            ((@:privateAccess out22.b)).blit((@:privateAccess out22.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out22.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("bldr");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.boss.Beholder"));
        schema.fieldsNames.push("_isInGround");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("heiC");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("bLevel");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("destX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.fieldsNames.push("idLevel");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("timeLeftOffGround");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("sweepEnable");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("resistRoot");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("resistStun");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("hurtParent");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.boss.BeholderTtcl.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.resistRoot = 0.6;
        this.resistStun = 0.2;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.bldr = (cast __ctx.getRef(en.mob.boss.Beholder, en.mob.boss.Beholder.__clid) : en.mob.boss.Beholder);
        this._isInGround = __ctx.input.get(__ctx.inPos++) != 0;
        if (this._isInGround) {
            super.removeAllAffects(23);
            super.removeAllAffects(8);
            super.removeAllAffects(15);
            super.setAffectS(5, 99999.0);
            super.removeAllAffects(88);
        } else {
            super.setAffectResist(23, 0.0);
            super.setAffectResist(46, 0.0);
            super.setAffectResist(8, this.resistStun);
            super.setAffectResist(15, this.resistRoot);
            super.removeAllAffects(5);
        }
        var var47: Int = __ctx.input.get(__ctx.inPos++);
        if (var47 == 128) {
            var47 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.heiC = var47;
        var var58: Int = __ctx.input.get(__ctx.inPos++);
        if (var58 == 128) {
            var58 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.bLevel = var58;
        var get2: Int = __ctx.input.get(__ctx.inPos++);
        if (get2 == 0) {
            this.destX = null;
        } else {
            var var75: Int = __ctx.input.get(__ctx.inPos++);
            if (var75 == 128) {
                var75 = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            this.destX = var75;
        }
        var var87: Int = __ctx.input.get(__ctx.inPos++);
        if (var87 == 128) {
            var87 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var19: String;
        if (var87 == 0) {
            var19 = null;
        } else {
            var19 = __ctx.input.getString(__ctx.inPos, var87 - 1, null);
            __ctx.inPos += var87 - 1;
        }
        this.idLevel = var19;
        var float4: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.timeLeftOffGround = float4;
        this.sweepEnable = __ctx.input.get(__ctx.inPos++) != 0;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.resistRoot = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.resistStun = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.hurtParent = float3;
    }

    public static function __anon_29050(inf: __ClosureCtx_14508, this_: Float): Void {
        (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; })._isInGround = false;
        if ((switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; })._isInGround) {
            (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).removeAllAffects(23);
            (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).removeAllAffects(8);
            (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).removeAllAffects(15);
            (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).setAffectS(5, 99999.0);
            (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).removeAllAffects(88);
        } else {
            (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).setAffectResist(23, 0.0);
            (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).setAffectResist(46, 0.0);
            (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).setAffectResist(8, (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).resistStun);
            (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).setAffectResist(15, (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).resistRoot);
            (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).removeAllAffects(5);
        }
        (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).isStrokeAttk = true;
        var tw2: Tweenie = (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).tw;
        var var12: (Void -> Dynamic) = () -> (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).sprScaleY;
        var var13: (Void -> Float);
        if (var12 == null) {
            var13 = null;
        } else {
            var13 = () -> cast(var12(), Float);
        }
        var var14: ((Dynamic) -> Void) = (this_) -> (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).sprScaleY = cast(this_, Float);
        var var15: ((Float) -> Void);
        var15 = var14;
        var _tween: Tween = Tweenie.inlineL357(tw2, var13, var15, null, 1.0, 50.0);
        var lockAiAfter2: Float = (switch (inf) { case __ClosureCtx_14508.Ctx(__param, _): __param; }).lockAiAfter;
        var bLevel2: Int = (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).bLevel;
        var var92: Float;
        switch (bLevel2) {
            case 1:
                var92 = 1.0;
            case 2:
                var92 = 0.75;
            case 3:
                var92 = 0.5;
            default:
                throw "this bLevel " + (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).bLevel + " is not handled";
        }
        (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).lockAiS(lockAiAfter2 * var92 + 0.5);
        (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).hei = (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).heiC * 24;
        (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).radius = (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).hei * 0.25;
        (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; })._level.fx.tentacleOut(((switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).xr) * 24.0, ((switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).yr) * 24.0, 20.0);
        var anim: AnimManager = (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).spr.get_anim();
        anim.play("groundTentacleAtk" + (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).idLevel, null, null).loop(null);
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].playDuration = 30.0;
        }
        var cd2: tool.Cooldown = (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).cd;
        var cd3: tool.Cooldown = (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).cd;
        var lockAiAfter3: Float = (switch (inf) { case __ClosureCtx_14508.Ctx(__param, _): __param; }).lockAiAfter;
        var bLevel3: Int = (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).bLevel;
        var var158: Float;
        switch (bLevel3) {
            case 1:
                var158 = 1.0;
            case 2:
                var158 = 0.75;
            case 3:
                var158 = 0.5;
            default:
                throw "this bLevel " + (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }).bLevel + " is not handled";
        }
        cd2._setF(-1675624448, lockAiAfter3 * var158 * cd3.baseFps, false);
        (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; })._level.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_beholder_tentaclepop.wav", hxd.res.Sound) : hxd.res.Sound), (switch (inf) { case __ClosureCtx_14508.Ctx(_, __param): __param; }), null, null, null);
    }
}
