// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import ui.LifeBar;
class NunchuckThrowableMushroom extends en.mob.ThrowableMushroom {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.ThrowableMushroom.NunchuckThrowableMushroom);
    public static var __eclids: Array<Int> = [59492, 55332, 32068, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, dmgTier, lifeTier);
        super.lockAiS(99999.0);
        super.setAffectS(5, 99999.0, 0.0, null);
        if (this.onDirChange != null && this.dir != -1) {
            this.onDirChange(-1);
        }
        this.dir = -1;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.ThrowableMushroom.NunchuckThrowableMushroom {
        var e: en.mob.ThrowableMushroom.NunchuckThrowableMushroom = new en.mob.ThrowableMushroom.NunchuckThrowableMushroom(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function onCineEnd(): Void {
        super.unlockAi();
        super.removeAllAffects(5);
    }

    public override function dropLoot(): Void {
        var var4: User;
        var var23: User;
        var var30: User;
        super.dropLoot();
        if (this._level == null) {
            var4 = null;
        } else {
            var4 = this._level.game.user;
        }
        var hasRevealedItem2: Bool = var4.itemMeta.hasRevealedItem("Bobby");
        if (!hasRevealedItem2) {
            if (this._level == null) {
                var23 = null;
            } else {
                var23 = this._level.game.user;
            }
            var23.itemMeta.unlockItem("Bobby");
            if (this._level == null) {
                var30 = null;
            } else {
                var30 = this._level.game.user;
            }
            var30.itemMeta.unlockItem("BobbyFlame");
            var r: String = Cdb.getBlueprintRarity("Bobby");
            this._level.game.log.blueprint("Bobby", r, true, false);
            this.delayer.addS(null, () -> this._level.game.log.head("BobbyFlame"), 2.0);
            this._level.viewport.shakeS(0.4, 0.4, 0.6);
            Boot.ME.slowMo(1.5, 0.4, true, null);
        }
    }

    public override function getCLID(): Int {
        return en.mob.ThrowableMushroom.NunchuckThrowableMushroom.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.ThrowableMushroom.NunchuckThrowableMushroom.__eclids;
    }
}

class ThrowableMushroom extends en.Mob {
    public static var __eclids: Array<Int> = [55332, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.ThrowableMushroom);

    public var hidingSkill: tool.skill.OldMobSkill;
    public var hidingSkillInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var chargingSkill: tool.skill.OldMobSkill;
    public var chargingSkillInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var gotoLaurelSkill: tool.skill.OldMobSkill;
    public var gotoLaurelSkillInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var landExplosionSkill: tool.skill.OldMobSkill;
    public var chargingDir: Int;
    public var chargingCX: Int;
    public var chargingCY: Int;
    public var gardener: en.mob.boss.GardenerBoss;
    public var laurelCalling: en.mob.Pitcher;
    public var inHand: Bool;
    public var launching: Bool;
    public var fromBoss: Bool;
    public var oneChargeYet: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.oneChargeYet = false;
        super(lvl, x, y, "ThrowableMushroom", dmgTier, lifeTier);
        this.hei = 24.0;
        this.radius = 16.32;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.ThrowableMushroom {
        var e: en.mob.ThrowableMushroom = new en.mob.ThrowableMushroom(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get3: SpriteLib = Assets.lib.get("atlas/Hardy.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get3, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Hardy0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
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
    }, true, null);
        this.spr.get_anim().registerStateAnim("stun", 10, null, function(): Bool {
        var var8: Float;
        var var7: Bool;
        var var20: Array<Dynamic>;
        if (this.cd.fastCheck.exists(780140544)) {
            var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(780140544);
            if (get2 == null) {
                var8 = 0.0;
            } else {
                var8 = get2.frames;
            }
            var7 = var8 / this.cd.baseFps > 0.15;
        } else {
            var7 = false;
        }
        if (!var7) {
            var20 = this.affects[8];
        } else {
            return true;
        }
        return var20.length > 0 && this.getHighestAffectDurationS(8) > 0.15;
    }, true, null);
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
    }, true, null);
        this.spr.get_anim().registerStateAnim("charge", 5, 1.5, () -> this.cd.fastCheck.exists(134217728), true, null);
        if (!this.fromBoss) {
            this.spr.get_anim().registerStateAnim("shield2", 3, null, () -> this.cd.fastCheck.exists(203423744), true, null);
        }
        this.spr.get_anim().registerStateAnim("run", 2, 1.1, () -> this.isWalking() && this.laurelCalling != null, true, null);
        this.spr.get_anim().registerStateAnim("walk", 1, 1.1, function(): Bool {
        if (this.isWalking()) {
            return !this.cd.fastCheck.exists(203423744);
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "jumpLoad", "idleJumpLoad", cast 1, null, null);
        if (!this.fromBoss) {
            this.spr.get_anim().registerTransition("shield2", "idle", "shield3", null, null, null);
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.hidingSkillInf = super.getOldSkillInfos("hide");
        this.hidingSkill = super.createOldMobSkill(this.hidingSkillInf);
        this.hidingSkill.addFrontRect(this.hidingSkillInf.radius, 4.0, null, null, null);
        this.hidingSkill.canUse = function(): Bool {
        if (!this.fromBoss && this.laurelCalling == null && !this.launching && !this.cd.fastCheck.exists(134217728) && !this.cd.fastCheck.exists(203423744) && !this.cd.fastCheck.exists(2063597568)) {
            return this.targetSeesMe();
        }
        return false;
    };
        this.hidingSkill.dynOnChargeStart = function() {
        this._level.fx.wakeUp(this, 12303359);
        var play2: AnimManager = this.spr.get_anim().play(this.hidingSkillInf.chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(this.hidingSkillInf.chargeAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        this.hidingSkill.playChargeSfx(null, null, false, 0.0, null);
    };
        this.hidingSkill.dynOnChargeComplete = function() {
        this.hidingSkill.playReleaseSfx(null, null, false, 0.0, null);
        this.startHiding();
    };
        this.chargingSkillInf = super.getOldSkillInfos("charge");
        this.chargingSkill = super.createOldMobSkill(this.chargingSkillInf);
        this.chargingSkill.addFrontRect(this.chargingSkillInf.radius, 4.0, null, null, null);
        this.chargingSkill.lockControlsAfterUseS = 0.0;
        this.chargingSkill.canUse = function(): Bool {
        if (this.laurelCalling == null && !this.launching && !this.cd.fastCheck.exists(134217728) && !this.cd.fastCheck.exists(203423744) && this.get_pf() != null) {
            return this.isOnSamePf(this.aTarget);
        }
        return false;
    };
        this.chargingSkill.dynOnChargeStart = function() {
        var var51: Int;
        var var69: Int;
        var arg0Cd: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(2063597568);
        if (get2 != null) {
            arg0Cd.cdList.remove(get2);
            get2.frames = 0.0;
            arg0Cd.fastCheck.remove(get2.k);
        }
        var play2: AnimManager = this.spr.get_anim().play(this.chargingSkillInf.chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(this.chargingSkillInf.chargeAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        var arg0ATarget: Entity = this.aTarget;
        if (arg0ATarget == null) {
            var51 = this.dir;
        } else {
            var51 = ((arg0ATarget.cx + arg0ATarget.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        this.chargingDir = var51;
        var var64: Int = (this.chargingDir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var64) {
            this.onDirChange(var64);
        }
        this.dir = var64;
        var pf: Platform = this.get_pf();
        if (this.dir == -1) {
            var69 = pf.left;
        } else {
            var69 = pf.left + pf.wid - 1;
        }
        this.chargingCX = var69;
        this.chargingCY = this.get_pf().walkY;
        this.chargingSkill.playChargeSfx(null, null, false, 0.0, null);
        this._level.fx.wakeUp(this);
    };
        this.chargingSkill.dynOnChargeComplete = function() {
        var cdInst: tool.Cooldown.CdInst;
        var arg0Cd: tool.Cooldown = this.cd;
        var var27: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(134217728);
        if (get2 == null || var27 >= get2.frames || !false) {
            if (var27 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    arg0Cd.cdList.remove(get2);
                    get2.frames = 0.0;
                    arg0Cd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var27;
                } else {
                    cdInst = new tool.Cooldown.CdInst(134217728, var27);
                    arg0Cd.fastCheck.set(134217728, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
        this._level.fx.landDirt((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0);
        this.spr.get_anim().stopWithStateAnims();
        this.chargingSkill.playReleaseSfx(1.0, () -> this.cd.fastCheck.exists(134217728), true, 0.1, null);
        this.chargingSkill.startCooldown(null);
    };
        this.gotoLaurelSkillInf = super.getOldSkillInfos("gotoLaurel");
        this.gotoLaurelSkill = super.createOldMobSkill(this.gotoLaurelSkillInf);
        this.gotoLaurelSkill.dynOnCharging = function(_arg: Float) {
        var var12: Bool;
        if (this.laurelCalling != null) {
            var arg0LaurelCalling: en.mob.Pitcher = this.laurelCalling;
            var12 = !(arg0LaurelCalling.life > 0 && !arg0LaurelCalling.destroyed);
        } else {
            var12 = true;
        }
        if (var12 || this.laurelCalling.get_pf() != this.get_pf()) {
            this.gotoLaurelSkill.interrupt();
        }
        this.lookAt(this.laurelCalling);
    };
        this.gotoLaurelSkill.dynOnChargeComplete = function() {
        var var17: Bool;
        if (this.laurelCalling != null) {
            var arg0LaurelCalling: en.mob.Pitcher = this.laurelCalling;
            var17 = !(arg0LaurelCalling.life > 0 && !arg0LaurelCalling.destroyed);
        } else {
            var17 = true;
        }
        if (!var17 && this.laurelCalling.get_pf() == this.get_pf()) {
            this.gotoLaurelSkill.playReleaseSfx(null, null, false, 0.0, null);
            this.move.goto(this.laurelCalling.cx, this.laurelCalling.cy);
            return;
        }
        this.gotoLaurelSkill.interrupt();
    };
        var landExplosionSkillInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("landExplosion");
        this.landExplosionSkill = super.createOldMobSkill(landExplosionSkillInf);
    }

    public override function canUseAggressiveTeleport(): Bool {
        if (!this.cd.fastCheck.exists(134217728) && this.laurelCalling == null) {
            return super.canUseAggressiveTeleport();
        }
        return false;
    }

    public override function inDetectArea(e: Entity): Bool {
        var var7: Float;
        var var69: Float;
        var var76: Float;
        var var89: Float;
        var var15: Bool;
        var var21: Bool;
        var var19: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var123: Bool;
        var var132: Int;
        var var145: Int;
        var var154: Int;
        var var167: Int;
        var var168: Int;
        var var30: Int;
        var var31: Int;
        var var32: Int;
        var var170: LevelMap;
        var var23: LevelMap;
        var var38: Bool;
        var var256: LevelMap;
        var var258: Int;
        var var261: Int;
        var var41: Bool;
        var var42: SpotFlags;
        var var266: Int;
        var var272: LevelMap;
        var var36: LevelMap;
        var var45: Bool;
        var var363: LevelMap;
        var var365: Int;
        var var368: Int;
        var var46: Bool;
        var var373: SpotFlags;
        var var377: Int;
        var var382: Bool;
        var var385: Int;
        var var386: Int;
        var var388: Int;
        var var390: Int;
        var var391: Bool;
        var var392: Int;
        var var393: Int;
        var var394: Int;
        var var395: Int;
        var var397: Int;
        var var401: Int;
        var var50: Int;
        var var51: Int;
        var var402: Bool;
        var var53: Int;
        var var405: LevelMap;
        var wid2: Int;
        var var424: Bool;
        var wid3: Int;
        var var438: LevelMap;
        var var59: Bool;
        var var492: LevelMap;
        var var494: Int;
        var wid4: Int;
        var var497: Int;
        var var61: Bool;
        var var502: SpotFlags;
        var var506: Int;
        var var512: Int;
        var var518: Int;
        var var521: LevelMap;
        var wid5: Int;
        var var543: Bool;
        var wid6: Int;
        var var557: LevelMap;
        var var612: Bool;
        var var614: LevelMap;
        var var616: Int;
        var wid7: Int;
        var var619: Int;
        var var622: Bool;
        var var625: SpotFlags;
        var var629: Int;
        var var635: Int;
        var var639: Int;
        var var640: Int;
        var var641: Int;
        var var642: Int;
        var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool);
        var var646: Int;
        var var647: Int;
        var var649: Int;
        var var651: Int;
        var var652: Bool;
        var var653: Int;
        var var654: Int;
        var var655: Int;
        var var656: Int;
        var var660: Int;
        var var664: Int;
        var var665: Int;
        var var666: Int;
        var var667: Bool;
        var var670: Int;
        var var674: Int;
        var var680: Int;
        var var684: Int;
        var var690: LevelMap;
        var d: Float = cast 15;
        if (e.cy >= this.cy - 2 && this.cy + 1 >= e.cy) {
            if (e == null) {
                var7 = 99999.0;
            } else {
                if (e == null) {
                    var69 = 99999.0;
                } else {
                    var76 = this.cx + this.xr - (e.cx + e.xr);
                    var89 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var69 = var76 * var76 + var89 * var89;
                }
                var7 = Math.sqrt(var69);
            }
            var15 = var7 <= d;
        } else {
            var15 = false;
        }
        if (var15) {
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var21 = false;
            } else {
                if (this._level == null) {
                    var19 = null;
                } else {
                    var19 = this._level.map;
                }
                eCx = e.cx;
                eCy = e.cy;
                var21 = eCx < 0 || eCx >= var19.wid || eCy < 0 || eCy >= var19.hei || var19.collisions[eCx + eCy * var19.wid] & 1 != 0;
            }
            if (var21) {
                var123 = super.sightCheckCase(e.cx - 1, e.cy, false, null) || super.sightCheckCase(e.cx + 1, e.cy, false, null);
            } else {
                var132 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var145 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var154 = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var167 = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (null != null) {
                    var168 = var132;
                    var30 = var145;
                    var31 = var154;
                    var32 = var167;
                    if (this._level == null) {
                        var170 = null;
                    } else {
                        var170 = this._level.map;
                    }
                    if (var132 >= 0 && var132 < var170.wid && var145 >= 0 && var145 < var170.hei) {
                        if (var132 < 0 || var132 >= var170.wid || var145 < 0 || var145 >= var170.hei || var170.collisions[var132 + var145 * var170.wid] & 1 != 0 && var170.collisions[var132 + var145 * var170.wid] & 4 == 0) {
                            if (this._level == null) {
                                var23 = null;
                            } else {
                                var23 = this._level.map;
                            }
                            if (var132 >= 0 && var132 < var23.wid && var145 >= 0 && var145 < var23.hei) {
                                if (var23.collisions[var132 + var145 * var23.wid] & 8 != 0) {
                                    if (var132 < 0 || var132 >= var23.wid || var145 + 1 < 0 || var145 + 1 >= var23.hei || var23.collisions[var132 + (var145 + 1) * var23.wid] & 1 != 0) {
                                        var38 = var132 >= 0 && var132 < var23.wid && var145 - 1 >= 0 && var145 - 1 < var23.hei && var23.collisions[var132 + (var145 - 1) * var23.wid] & 512 != 0;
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
                            var38 = true;
                        }
                    } else {
                        if (this._level == null) {
                            var23 = null;
                        } else {
                            var23 = this._level.map;
                        }
                        if (var132 >= 0 && var132 < var23.wid && var145 >= 0 && var145 < var23.hei) {
                            if (var23.collisions[var132 + var145 * var23.wid] & 8 != 0) {
                                if (var132 < 0 || var132 >= var23.wid || var145 + 1 < 0 || var145 + 1 >= var23.hei || var23.collisions[var132 + (var145 + 1) * var23.wid] & 1 != 0) {
                                    var38 = var132 >= 0 && var132 < var23.wid && var145 - 1 >= 0 && var145 - 1 < var23.hei && var23.collisions[var132 + (var145 - 1) * var23.wid] & 512 != 0;
                                } else {
                                    var38 = true;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = false;
                        }
                    }
                    if (!var38) {
                        if (this._level == null) {
                            var256 = null;
                        } else {
                            var256 = this._level.map;
                        }
                        var258 = cast(null, Int);
                        var261 = var132 + var145 * var256.wid;
                        if (var261 >= var256.fastSpots.length) {
                            var41 = false;
                        } else {
                            var42 = var256.fastSpots[var261];
                            if (var42 != null) {
                                if (var258 > 31) {
                                    var266 = var42.high;
                                } else {
                                    var266 = var42.low;
                                }
                                var41 = var266 & 1 << var258 != 0;
                            } else {
                                var41 = false;
                            }
                        }
                    } else {
                        var41 = true;
                    }
                    if (var41) {
                        if (this._level == null) {
                            var272 = null;
                        } else {
                            var272 = this._level.map;
                        }
                        if (var154 >= 0 && var154 < var272.wid && var167 >= 0 && var167 < var272.hei) {
                            if (var154 < 0 || var154 >= var272.wid || var167 < 0 || var167 >= var272.hei || var272.collisions[var154 + var167 * var272.wid] & 1 != 0 && var272.collisions[var154 + var167 * var272.wid] & 4 == 0) {
                                if (this._level == null) {
                                    var36 = null;
                                } else {
                                    var36 = this._level.map;
                                }
                                if (var154 >= 0 && var154 < var36.wid && var167 >= 0 && var167 < var36.hei) {
                                    if (var36.collisions[var154 + var167 * var36.wid] & 8 != 0) {
                                        if (var154 < 0 || var154 >= var36.wid || var167 + 1 < 0 || var167 + 1 >= var36.hei || var36.collisions[var154 + (var167 + 1) * var36.wid] & 1 != 0) {
                                            var45 = var154 >= 0 && var154 < var36.wid && var167 - 1 >= 0 && var167 - 1 < var36.hei && var36.collisions[var154 + (var167 - 1) * var36.wid] & 512 != 0;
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
                                var45 = true;
                            }
                        } else {
                            if (this._level == null) {
                                var36 = null;
                            } else {
                                var36 = this._level.map;
                            }
                            if (var154 >= 0 && var154 < var36.wid && var167 >= 0 && var167 < var36.hei) {
                                if (var36.collisions[var154 + var167 * var36.wid] & 8 != 0) {
                                    if (var154 < 0 || var154 >= var36.wid || var167 + 1 < 0 || var167 + 1 >= var36.hei || var36.collisions[var154 + (var167 + 1) * var36.wid] & 1 != 0) {
                                        var45 = var154 >= 0 && var154 < var36.wid && var167 - 1 >= 0 && var167 - 1 < var36.hei && var36.collisions[var154 + (var167 - 1) * var36.wid] & 512 != 0;
                                    } else {
                                        var45 = true;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        }
                        if (!var45) {
                            if (this._level == null) {
                                var363 = null;
                            } else {
                                var363 = this._level.map;
                            }
                            var365 = cast(null, Int);
                            var368 = var154 + var167 * var363.wid;
                            if (var368 >= var363.fastSpots.length) {
                                var46 = false;
                            } else {
                                var373 = var363.fastSpots[var368];
                                if (var373 != null) {
                                    if (var365 > 31) {
                                        var377 = var373.high;
                                    } else {
                                        var377 = var373.low;
                                    }
                                    var46 = var377 & 1 << var365 != 0;
                                } else {
                                    var46 = false;
                                }
                            }
                        } else {
                            var46 = true;
                        }
                        var382 = !var46;
                    } else {
                        var382 = true;
                    }
                    if (var382) {
                        var123 = false;
                    } else {
                        var385 = var167 - var145;
                        var386 = var154 - var132;
                        var388 = (var385 < 0 ? -var385 : var385);
                        var390 = (var386 < 0 ? -var386 : var386);
                        var391 = var388 > var390;
                        if (var388 > var390) {
                            var168 = var145;
                            var30 = var132;
                            var31 = var167;
                            var32 = var154;
                        }
                        if (var31 < var168) {
                            var392 = var168;
                            var168 = var31;
                            var31 = var392;
                            var393 = var30;
                            var30 = var32;
                            var32 = var393;
                        }
                        var394 = var31 - var168;
                        var395 = var32 - var30;
                        var397 = Math.floor((var32 - var30 < 0 ? -var395 : var395));
                        var401 = Math.floor(var394 / 2.0);
                        var50 = var30;
                        var51 = (var30 < var32 ? 1 : -1);
                        var402 = true;
                        if (var391) {
                            var53 = var31 + 1;
                            for (var403 in var168...var53) {
                                if (this._level == null) {
                                    var405 = null;
                                } else {
                                    var405 = this._level.map;
                                }
                                if (var50 >= 0 && var50 < var405.wid && var403 >= 0 && var403 < var405.hei) {
                                    if (var50 >= 0 && var50 < var405.wid && var403 >= 0 && var403 < var405.hei) {
                                        wid2 = var405.wid;
                                        var424 = var405.collisions[var50 + var403 * var405.wid] & 1 != 0;
                                    } else {
                                        var424 = true;
                                    }
                                    if (var424) {
                                        wid3 = var405.wid;
                                        if (var405.collisions[var50 + var403 * var405.wid] & 4 == 0) {
                                            if (this._level == null) {
                                                var438 = null;
                                            } else {
                                                var438 = this._level.map;
                                            }
                                            if (var50 >= 0 && var50 < var438.wid && var403 >= 0 && var403 < var438.hei) {
                                                if (var438.collisions[var50 + var403 * var438.wid] & 8 != 0) {
                                                    if (var50 < 0 || var50 >= var438.wid || var403 + 1 < 0 || var403 + 1 >= var438.hei || var438.collisions[var50 + (var403 + 1) * var438.wid] & 1 != 0) {
                                                        var59 = var50 >= 0 && var50 < var438.wid && var403 - 1 >= 0 && var403 - 1 < var438.hei && var438.collisions[var50 + (var403 - 1) * var438.wid] & 512 != 0;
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
                                            var59 = true;
                                        }
                                    } else {
                                        var59 = true;
                                    }
                                } else {
                                    if (this._level == null) {
                                        var438 = null;
                                    } else {
                                        var438 = this._level.map;
                                    }
                                    if (var50 >= 0 && var50 < var438.wid && var403 >= 0 && var403 < var438.hei) {
                                        if (var438.collisions[var50 + var403 * var438.wid] & 8 != 0) {
                                            if (var50 < 0 || var50 >= var438.wid || var403 + 1 < 0 || var403 + 1 >= var438.hei || var438.collisions[var50 + (var403 + 1) * var438.wid] & 1 != 0) {
                                                var59 = var50 >= 0 && var50 < var438.wid && var403 - 1 >= 0 && var403 - 1 < var438.hei && var438.collisions[var50 + (var403 - 1) * var438.wid] & 512 != 0;
                                            } else {
                                                var59 = true;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = false;
                                    }
                                }
                                if (!var59) {
                                    if (this._level == null) {
                                        var492 = null;
                                    } else {
                                        var492 = this._level.map;
                                    }
                                    var494 = cast(null, Int);
                                    wid4 = var492.wid;
                                    var497 = var50 + var403 * var492.wid;
                                    if (var497 >= var492.fastSpots.length) {
                                        var61 = false;
                                    } else {
                                        var502 = var492.fastSpots[var497];
                                        if (var502 != null) {
                                            if (var494 > 31) {
                                                var506 = var502.high;
                                            } else {
                                                var506 = var502.low;
                                            }
                                            var61 = var506 & 1 << var494 != 0;
                                        } else {
                                            var61 = false;
                                        }
                                    }
                                } else {
                                    var61 = true;
                                }
                                if (!var61) {
                                    var402 = false;
                                    break;
                                }
                                var512 = var401 - var397;
                                var401 = var512;
                                if (var512 < 0) {
                                    var50 += var51;
                                    var401 += var394;
                                }
                            }
                        } else {
                            var518 = var31 + 1;
                            for (var519 in var168...var518) {
                                if (this._level == null) {
                                    var521 = null;
                                } else {
                                    var521 = this._level.map;
                                }
                                if (var519 >= 0 && var519 < var521.wid && var50 >= 0 && var50 < var521.hei) {
                                    if (var519 >= 0 && var519 < var521.wid && var50 >= 0 && var50 < var521.hei) {
                                        wid5 = var521.wid;
                                        var543 = var521.collisions[var519 + var50 * var521.wid] & 1 != 0;
                                    } else {
                                        var543 = true;
                                    }
                                    if (var543) {
                                        wid6 = var521.wid;
                                        if (var521.collisions[var519 + var50 * var521.wid] & 4 == 0) {
                                            if (this._level == null) {
                                                var557 = null;
                                            } else {
                                                var557 = this._level.map;
                                            }
                                            if (var519 >= 0 && var519 < var557.wid && var50 >= 0 && var50 < var557.hei) {
                                                if (var557.collisions[var519 + var50 * var557.wid] & 8 != 0) {
                                                    if (var519 < 0 || var519 >= var557.wid || var50 + 1 < 0 || var50 + 1 >= var557.hei || var557.collisions[var519 + (var50 + 1) * var557.wid] & 1 != 0) {
                                                        var612 = var519 >= 0 && var519 < var557.wid && var50 - 1 >= 0 && var50 - 1 < var557.hei && var557.collisions[var519 + (var50 - 1) * var557.wid] & 512 != 0;
                                                    } else {
                                                        var612 = true;
                                                    }
                                                } else {
                                                    var612 = false;
                                                }
                                            } else {
                                                var612 = false;
                                            }
                                        } else {
                                            var612 = true;
                                        }
                                    } else {
                                        var612 = true;
                                    }
                                } else {
                                    if (this._level == null) {
                                        var557 = null;
                                    } else {
                                        var557 = this._level.map;
                                    }
                                    if (var519 >= 0 && var519 < var557.wid && var50 >= 0 && var50 < var557.hei) {
                                        if (var557.collisions[var519 + var50 * var557.wid] & 8 != 0) {
                                            if (var519 < 0 || var519 >= var557.wid || var50 + 1 < 0 || var50 + 1 >= var557.hei || var557.collisions[var519 + (var50 + 1) * var557.wid] & 1 != 0) {
                                                var612 = var519 >= 0 && var519 < var557.wid && var50 - 1 >= 0 && var50 - 1 < var557.hei && var557.collisions[var519 + (var50 - 1) * var557.wid] & 512 != 0;
                                            } else {
                                                var612 = true;
                                            }
                                        } else {
                                            var612 = false;
                                        }
                                    } else {
                                        var612 = false;
                                    }
                                }
                                if (!var612) {
                                    if (this._level == null) {
                                        var614 = null;
                                    } else {
                                        var614 = this._level.map;
                                    }
                                    var616 = cast(null, Int);
                                    wid7 = var614.wid;
                                    var619 = var519 + var50 * var614.wid;
                                    if (var619 >= var614.fastSpots.length) {
                                        var622 = false;
                                    } else {
                                        var625 = var614.fastSpots[var619];
                                        if (var625 != null) {
                                            if (var616 > 31) {
                                                var629 = var625.high;
                                            } else {
                                                var629 = var625.low;
                                            }
                                            var622 = var629 & 1 << var616 != 0;
                                        } else {
                                            var622 = false;
                                        }
                                    }
                                } else {
                                    var622 = true;
                                }
                                if (!var622) {
                                    var402 = false;
                                    break;
                                }
                                var635 = var401 - var397;
                                var401 = var635;
                                if (var635 < 0) {
                                    var50 += var51;
                                    var401 += var394;
                                }
                            }
                        }
                        var123 = var402;
                    }
                } else {
                    var639 = var132;
                    var640 = var145;
                    var641 = var154;
                    var642 = var167;
                    isPositionEmptyWithoutOneWay2 = this.isPositionEmptyWithoutOneWay;
                    if (isPositionEmptyWithoutOneWay2(var132, var145) && isPositionEmptyWithoutOneWay2(var154, var167)) {
                        var646 = var167 - var145;
                        var647 = var154 - var132;
                        var649 = (var646 < 0 ? -var646 : var646);
                        var651 = (var647 < 0 ? -var647 : var647);
                        var652 = var649 > var651;
                        if (var649 > var651) {
                            var639 = var145;
                            var640 = var132;
                            var641 = var167;
                            var642 = var154;
                        }
                        if (var641 < var639) {
                            var653 = var639;
                            var639 = var641;
                            var641 = var653;
                            var654 = var640;
                            var640 = var642;
                            var642 = var654;
                        }
                        var655 = var641 - var639;
                        var656 = var642 - var640;
                        var660 = Math.floor((var642 - var640 < 0 ? -var656 : var656));
                        var664 = Math.floor(var655 / 2.0);
                        var665 = var640;
                        var666 = (var640 < var642 ? 1 : -1);
                        var667 = true;
                        if (var652) {
                            var670 = var641 + 1;
                            for (var671 in var639...var670) {
                                if (!isPositionEmptyWithoutOneWay2(var665, var671)) {
                                    var667 = false;
                                    break;
                                }
                                var674 = var664 - var660;
                                var664 = var674;
                                if (var674 < 0) {
                                    var665 += var666;
                                    var664 += var655;
                                }
                            }
                        } else {
                            var680 = var641 + 1;
                            for (var681 in var639...var680) {
                                if (!isPositionEmptyWithoutOneWay2(var681, var665)) {
                                    var667 = false;
                                    break;
                                }
                                var684 = var664 - var660;
                                var664 = var684;
                                if (var684 < 0) {
                                    var665 += var666;
                                    var664 += var655;
                                }
                            }
                        }
                        var123 = var667;
                    } else {
                        var123 = false;
                    }
                }
            }
        } else {
            var123 = false;
        }
        if (var123) {
            if (this._level == null) {
                var690 = null;
            } else {
                var690 = this._level.map;
            }
        } else {
            return false;
        }
        var eCx2: Int = e.cx;
        var eCy2: Int = e.cy;
        return !(eCx2 < 0 || eCx2 >= var690.wid || eCy2 < 0 || eCy2 >= var690.hei || var690.collisions[eCx2 + eCy2 * var690.wid] & 1 != 0);
    }

    public override function onTouch(e: Entity): Void {
        var var29: Int;
        var a: tool.atk.AttackData;
        super.onTouch(e);
        if (this.cd.fastCheck.exists(134217728) && e._targetable && super.isOpponent(e)) {
            if (e == null) {
                var29 = this.dir;
            } else {
                var29 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            if (var29 == this.dir) {
                this.chargingSkill.playHitSfx(null, null, false, 0.0, null);
                a = tool.atk.AttackUtils.createFromMobAndHit(this, this.chargingSkillInf.power, null, e);
                this._level.fx.playEnmAnim("fxPetHardyCharge/fxPetHardyCharge", (this.cx + this.xr) * 24.0 + this.dir * 24 * 1.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, null, null);
                if (a.isSuccess()) {
                    e.bump(cast(this.chargingSkillInf.props.x, Float) * this.dir, cast(this.chargingSkillInf.props.y, Float), null);
                }
                this.stopCharging();
            }
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
    }

    public override function setAffectS(x: Int, sec: Float, v: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        super.setAffectS(x, sec, v, ignoreResist);
        if (sec > 0.0) {
            switch (x) {
                case 8, 15, 16, 23:
                default:
                    return;
            }
            this.stopCharging();
        }
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        var var12: Bool;
        var var37: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var aSource: Entity;
        var fx2: Fx;
        var var56: Float;
        var var67: Float;
        var var68: Int;
        var var31: Null<Float>;
        super.applyAttackResult(a);
        if (a.hitResult == HitResult.Block) {
            var cd2: tool.Cooldown = this.cd;
            var var34: Float = 0.2 * this.cd.baseFps;
            if (cd2.fastCheck.exists(515899392)) {
                var12 = true;
            } else {
                var37 = Math.ffloor(var34 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(515899392);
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
                            cdInst = new tool.Cooldown.CdInst(515899392, var37);
                            cd2.fastCheck.set(515899392, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var12 = false;
            }
            if (!var12) {
                aSource = a.source;
                fx2 = this._level.fx;
                var56 = this.cx + this.xr;
                var67 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                if (aSource == null) {
                    var68 = this.dir;
                } else {
                    var68 = ((aSource.cx + aSource.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                fx2.hitLines(var56 * 24.0, var67, var68, 16777215, null);
            }
            if (this.fromBoss) {
                this.chargingSkill.interrupt();
                this.landExplosion();
            }
            if (!a.hasTag(18) && (a.source == null || !Std.is(a.source, en.Hero) || a.carrier != null || a.hasTag(14) || a.hasTag(29))) {
                if (!this.elite) {
                    super.lockAiS(0.5);
                }
            } else {
                var31 = 0.1;
                if (var31 == null) {
                    var31 = 0.35;
                }
                this._level.fx.customMask(2142719, cast(var31, Float), 0.04, 0.1, 0.15000000000000002, null);
                a.source.bump(-a.source.dir * 0.1, -0.3, null);
                a.source.setAffectS(8, 0.25, 0.0, null);
            }
        }
    }

    public function isOnSamePf(aTarget: Entity): Bool {
        var xmin: Int;
        var xmax: Int;
        var map2: LevelMap;
        var cy2: Int;
        var map3: LevelMap;
        var var43: Int;
        var var59: Bool;
        if (aTarget == null) {
            return false;
        }
        if (aTarget.get_pf() == super.get_pf()) {
            return true;
        }
        if (aTarget.cy == this.cy) {
            var cx3: Int = this.cx;
            var aTargetCx2: Int = aTarget.cx;
            if (cx3 < aTargetCx2) {
                xmin = cx3;
            } else {
                xmin = aTargetCx2;
            }
        } else {
            return false;
        }
        var cx2: Int = this.cx;
        var aTargetCx: Int = aTarget.cx;
        if (aTargetCx < cx2) {
            xmax = cx2;
        } else {
            xmax = aTargetCx;
        }
        for (x in xmin...xmax) {
            map2 = this._level.map;
            cy2 = this.cy;
            if (!(x < 0 || x >= map2.wid || cy2 < 0 || cy2 >= map2.hei || map2.collisions[x + cy2 * map2.wid] & 1 != 0)) {
                map3 = this._level.map;
                var43 = this.cy + 1;
                var59 = !(x < 0 || x >= map3.wid || var43 < 0 || var43 >= map3.hei || map3.collisions[x + var43 * map3.wid] & 1 != 0);
            } else {
                var59 = true;
            }
            if (var59) {
                return false;
            }
        }
        return true;
    }

    public function targetSeesMe(): Bool {
        var var12: Bool;
        var var7: LevelMap;
        var var98: Bool;
        var var137: Int;
        var var28: Int;
        var var29: Int;
        var var30: Int;
        var var139: LevelMap;
        var var15: LevelMap;
        var var36: Bool;
        var var225: LevelMap;
        var var227: Int;
        var var230: Int;
        var var39: Bool;
        var var40: SpotFlags;
        var var235: Int;
        var var241: LevelMap;
        var var34: LevelMap;
        var var43: Bool;
        var var332: LevelMap;
        var var334: Int;
        var var337: Int;
        var var44: Bool;
        var var342: SpotFlags;
        var var346: Int;
        var var351: Bool;
        var var354: Int;
        var var355: Int;
        var var357: Int;
        var var359: Int;
        var var360: Bool;
        var var361: Int;
        var var362: Int;
        var var363: Int;
        var var364: Int;
        var var366: Int;
        var var370: Int;
        var var48: Int;
        var var49: Int;
        var var371: Bool;
        var var51: Int;
        var var374: LevelMap;
        var wid2: Int;
        var var393: Bool;
        var wid3: Int;
        var var407: LevelMap;
        var var57: Bool;
        var var461: LevelMap;
        var var463: Int;
        var wid4: Int;
        var var466: Int;
        var var59: Bool;
        var var471: SpotFlags;
        var var475: Int;
        var var481: Int;
        var var487: Int;
        var var490: LevelMap;
        var wid5: Int;
        var var512: Bool;
        var wid6: Int;
        var var526: LevelMap;
        var var581: Bool;
        var var583: LevelMap;
        var var585: Int;
        var wid7: Int;
        var var588: Int;
        var var591: Bool;
        var var594: SpotFlags;
        var var598: Int;
        var var604: Int;
        var var608: Int;
        var var609: Int;
        var var610: Int;
        var var611: Int;
        var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool);
        var var615: Int;
        var var616: Int;
        var var618: Int;
        var var620: Int;
        var var621: Bool;
        var var622: Int;
        var var623: Int;
        var var624: Int;
        var var625: Int;
        var var629: Int;
        var var633: Int;
        var var634: Int;
        var var635: Int;
        var var636: Bool;
        var var639: Int;
        var var643: Int;
        var var649: Int;
        var var653: Int;
        var var669: Int;
        var aTarget4: Entity;
        var var675: Float;
        var var677: Float;
        var var687: Float;
        var var700: Float;
        var aTarget2: Entity = this.aTarget;
        if (!Std.is(this, en.inter.Door) && !Std.is(this, en.active.EtheralDoorSocle)) {
            var12 = false;
        } else {
            if (aTarget2._level == null) {
                var7 = null;
            } else {
                var7 = aTarget2._level.map;
            }
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            var12 = cx2 < 0 || cx2 >= var7.wid || cy2 < 0 || cy2 >= var7.hei || var7.collisions[cx2 + cy2 * var7.wid] & 1 != 0;
        }
        if (var12) {
            var98 = aTarget2.sightCheckCase(this.cx - 1, this.cy, false, null) || aTarget2.sightCheckCase(this.cx + 1, this.cy, false, null);
        } else {
            var var105: Int = Std.int((aTarget2.cx + aTarget2.xr) * 24.0 / 24.0);
            var var116: Int = Std.int(((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5) / 24.0);
            var var125: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var var136: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            if (null != null) {
                var137 = var105;
                var28 = var116;
                var29 = var125;
                var30 = var136;
                if (aTarget2._level == null) {
                    var139 = null;
                } else {
                    var139 = aTarget2._level.map;
                }
                if (var105 >= 0 && var105 < var139.wid && var116 >= 0 && var116 < var139.hei) {
                    if (var105 < 0 || var105 >= var139.wid || var116 < 0 || var116 >= var139.hei || var139.collisions[var105 + var116 * var139.wid] & 1 != 0 && var139.collisions[var105 + var116 * var139.wid] & 4 == 0) {
                        if (aTarget2._level == null) {
                            var15 = null;
                        } else {
                            var15 = aTarget2._level.map;
                        }
                        if (var105 >= 0 && var105 < var15.wid && var116 >= 0 && var116 < var15.hei) {
                            if (var15.collisions[var105 + var116 * var15.wid] & 8 != 0) {
                                if (var105 < 0 || var105 >= var15.wid || var116 + 1 < 0 || var116 + 1 >= var15.hei || var15.collisions[var105 + (var116 + 1) * var15.wid] & 1 != 0) {
                                    var36 = var105 >= 0 && var105 < var15.wid && var116 - 1 >= 0 && var116 - 1 < var15.hei && var15.collisions[var105 + (var116 - 1) * var15.wid] & 512 != 0;
                                } else {
                                    var36 = true;
                                }
                            } else {
                                var36 = false;
                            }
                        } else {
                            var36 = false;
                        }
                    } else {
                        var36 = true;
                    }
                } else {
                    if (aTarget2._level == null) {
                        var15 = null;
                    } else {
                        var15 = aTarget2._level.map;
                    }
                    if (var105 >= 0 && var105 < var15.wid && var116 >= 0 && var116 < var15.hei) {
                        if (var15.collisions[var105 + var116 * var15.wid] & 8 != 0) {
                            if (var105 < 0 || var105 >= var15.wid || var116 + 1 < 0 || var116 + 1 >= var15.hei || var15.collisions[var105 + (var116 + 1) * var15.wid] & 1 != 0) {
                                var36 = var105 >= 0 && var105 < var15.wid && var116 - 1 >= 0 && var116 - 1 < var15.hei && var15.collisions[var105 + (var116 - 1) * var15.wid] & 512 != 0;
                            } else {
                                var36 = true;
                            }
                        } else {
                            var36 = false;
                        }
                    } else {
                        var36 = false;
                    }
                }
                if (!var36) {
                    if (aTarget2._level == null) {
                        var225 = null;
                    } else {
                        var225 = aTarget2._level.map;
                    }
                    var227 = cast(null, Int);
                    var230 = var105 + var116 * var225.wid;
                    if (var230 >= var225.fastSpots.length) {
                        var39 = false;
                    } else {
                        var40 = var225.fastSpots[var230];
                        if (var40 != null) {
                            if (var227 > 31) {
                                var235 = var40.high;
                            } else {
                                var235 = var40.low;
                            }
                            var39 = var235 & 1 << var227 != 0;
                        } else {
                            var39 = false;
                        }
                    }
                } else {
                    var39 = true;
                }
                if (var39) {
                    if (aTarget2._level == null) {
                        var241 = null;
                    } else {
                        var241 = aTarget2._level.map;
                    }
                    if (var125 >= 0 && var125 < var241.wid && var136 >= 0 && var136 < var241.hei) {
                        if (var125 < 0 || var125 >= var241.wid || var136 < 0 || var136 >= var241.hei || var241.collisions[var125 + var136 * var241.wid] & 1 != 0 && var241.collisions[var125 + var136 * var241.wid] & 4 == 0) {
                            if (aTarget2._level == null) {
                                var34 = null;
                            } else {
                                var34 = aTarget2._level.map;
                            }
                            if (var125 >= 0 && var125 < var34.wid && var136 >= 0 && var136 < var34.hei) {
                                if (var34.collisions[var125 + var136 * var34.wid] & 8 != 0) {
                                    if (var125 < 0 || var125 >= var34.wid || var136 + 1 < 0 || var136 + 1 >= var34.hei || var34.collisions[var125 + (var136 + 1) * var34.wid] & 1 != 0) {
                                        var43 = var125 >= 0 && var125 < var34.wid && var136 - 1 >= 0 && var136 - 1 < var34.hei && var34.collisions[var125 + (var136 - 1) * var34.wid] & 512 != 0;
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
                        if (aTarget2._level == null) {
                            var34 = null;
                        } else {
                            var34 = aTarget2._level.map;
                        }
                        if (var125 >= 0 && var125 < var34.wid && var136 >= 0 && var136 < var34.hei) {
                            if (var34.collisions[var125 + var136 * var34.wid] & 8 != 0) {
                                if (var125 < 0 || var125 >= var34.wid || var136 + 1 < 0 || var136 + 1 >= var34.hei || var34.collisions[var125 + (var136 + 1) * var34.wid] & 1 != 0) {
                                    var43 = var125 >= 0 && var125 < var34.wid && var136 - 1 >= 0 && var136 - 1 < var34.hei && var34.collisions[var125 + (var136 - 1) * var34.wid] & 512 != 0;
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
                    if (!var43) {
                        if (aTarget2._level == null) {
                            var332 = null;
                        } else {
                            var332 = aTarget2._level.map;
                        }
                        var334 = cast(null, Int);
                        var337 = var125 + var136 * var332.wid;
                        if (var337 >= var332.fastSpots.length) {
                            var44 = false;
                        } else {
                            var342 = var332.fastSpots[var337];
                            if (var342 != null) {
                                if (var334 > 31) {
                                    var346 = var342.high;
                                } else {
                                    var346 = var342.low;
                                }
                                var44 = var346 & 1 << var334 != 0;
                            } else {
                                var44 = false;
                            }
                        }
                    } else {
                        var44 = true;
                    }
                    var351 = !var44;
                } else {
                    var351 = true;
                }
                if (var351) {
                    var98 = false;
                } else {
                    var354 = var136 - var116;
                    var355 = var125 - var105;
                    var357 = (var354 < 0 ? -var354 : var354);
                    var359 = (var355 < 0 ? -var355 : var355);
                    var360 = var357 > var359;
                    if (var357 > var359) {
                        var137 = var116;
                        var28 = var105;
                        var29 = var136;
                        var30 = var125;
                    }
                    if (var29 < var137) {
                        var361 = var137;
                        var137 = var29;
                        var29 = var361;
                        var362 = var28;
                        var28 = var30;
                        var30 = var362;
                    }
                    var363 = var29 - var137;
                    var364 = var30 - var28;
                    var366 = Math.floor((var30 - var28 < 0 ? -var364 : var364));
                    var370 = Math.floor(var363 / 2.0);
                    var48 = var28;
                    var49 = (var28 < var30 ? 1 : -1);
                    var371 = true;
                    if (var360) {
                        var51 = var29 + 1;
                        for (var372 in var137...var51) {
                            if (aTarget2._level == null) {
                                var374 = null;
                            } else {
                                var374 = aTarget2._level.map;
                            }
                            if (var48 >= 0 && var48 < var374.wid && var372 >= 0 && var372 < var374.hei) {
                                if (var48 >= 0 && var48 < var374.wid && var372 >= 0 && var372 < var374.hei) {
                                    wid2 = var374.wid;
                                    var393 = var374.collisions[var48 + var372 * var374.wid] & 1 != 0;
                                } else {
                                    var393 = true;
                                }
                                if (var393) {
                                    wid3 = var374.wid;
                                    if (var374.collisions[var48 + var372 * var374.wid] & 4 == 0) {
                                        if (aTarget2._level == null) {
                                            var407 = null;
                                        } else {
                                            var407 = aTarget2._level.map;
                                        }
                                        if (var48 >= 0 && var48 < var407.wid && var372 >= 0 && var372 < var407.hei) {
                                            if (var407.collisions[var48 + var372 * var407.wid] & 8 != 0) {
                                                if (var48 < 0 || var48 >= var407.wid || var372 + 1 < 0 || var372 + 1 >= var407.hei || var407.collisions[var48 + (var372 + 1) * var407.wid] & 1 != 0) {
                                                    var57 = var48 >= 0 && var48 < var407.wid && var372 - 1 >= 0 && var372 - 1 < var407.hei && var407.collisions[var48 + (var372 - 1) * var407.wid] & 512 != 0;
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
                                if (aTarget2._level == null) {
                                    var407 = null;
                                } else {
                                    var407 = aTarget2._level.map;
                                }
                                if (var48 >= 0 && var48 < var407.wid && var372 >= 0 && var372 < var407.hei) {
                                    if (var407.collisions[var48 + var372 * var407.wid] & 8 != 0) {
                                        if (var48 < 0 || var48 >= var407.wid || var372 + 1 < 0 || var372 + 1 >= var407.hei || var407.collisions[var48 + (var372 + 1) * var407.wid] & 1 != 0) {
                                            var57 = var48 >= 0 && var48 < var407.wid && var372 - 1 >= 0 && var372 - 1 < var407.hei && var407.collisions[var48 + (var372 - 1) * var407.wid] & 512 != 0;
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
                            if (!var57) {
                                if (aTarget2._level == null) {
                                    var461 = null;
                                } else {
                                    var461 = aTarget2._level.map;
                                }
                                var463 = cast(null, Int);
                                wid4 = var461.wid;
                                var466 = var48 + var372 * var461.wid;
                                if (var466 >= var461.fastSpots.length) {
                                    var59 = false;
                                } else {
                                    var471 = var461.fastSpots[var466];
                                    if (var471 != null) {
                                        if (var463 > 31) {
                                            var475 = var471.high;
                                        } else {
                                            var475 = var471.low;
                                        }
                                        var59 = var475 & 1 << var463 != 0;
                                    } else {
                                        var59 = false;
                                    }
                                }
                            } else {
                                var59 = true;
                            }
                            if (!var59) {
                                var371 = false;
                                break;
                            }
                            var481 = var370 - var366;
                            var370 = var481;
                            if (var481 < 0) {
                                var48 += var49;
                                var370 += var363;
                            }
                        }
                    } else {
                        var487 = var29 + 1;
                        for (var488 in var137...var487) {
                            if (aTarget2._level == null) {
                                var490 = null;
                            } else {
                                var490 = aTarget2._level.map;
                            }
                            if (var488 >= 0 && var488 < var490.wid && var48 >= 0 && var48 < var490.hei) {
                                if (var488 >= 0 && var488 < var490.wid && var48 >= 0 && var48 < var490.hei) {
                                    wid5 = var490.wid;
                                    var512 = var490.collisions[var488 + var48 * var490.wid] & 1 != 0;
                                } else {
                                    var512 = true;
                                }
                                if (var512) {
                                    wid6 = var490.wid;
                                    if (var490.collisions[var488 + var48 * var490.wid] & 4 == 0) {
                                        if (aTarget2._level == null) {
                                            var526 = null;
                                        } else {
                                            var526 = aTarget2._level.map;
                                        }
                                        if (var488 >= 0 && var488 < var526.wid && var48 >= 0 && var48 < var526.hei) {
                                            if (var526.collisions[var488 + var48 * var526.wid] & 8 != 0) {
                                                if (var488 < 0 || var488 >= var526.wid || var48 + 1 < 0 || var48 + 1 >= var526.hei || var526.collisions[var488 + (var48 + 1) * var526.wid] & 1 != 0) {
                                                    var581 = var488 >= 0 && var488 < var526.wid && var48 - 1 >= 0 && var48 - 1 < var526.hei && var526.collisions[var488 + (var48 - 1) * var526.wid] & 512 != 0;
                                                } else {
                                                    var581 = true;
                                                }
                                            } else {
                                                var581 = false;
                                            }
                                        } else {
                                            var581 = false;
                                        }
                                    } else {
                                        var581 = true;
                                    }
                                } else {
                                    var581 = true;
                                }
                            } else {
                                if (aTarget2._level == null) {
                                    var526 = null;
                                } else {
                                    var526 = aTarget2._level.map;
                                }
                                if (var488 >= 0 && var488 < var526.wid && var48 >= 0 && var48 < var526.hei) {
                                    if (var526.collisions[var488 + var48 * var526.wid] & 8 != 0) {
                                        if (var488 < 0 || var488 >= var526.wid || var48 + 1 < 0 || var48 + 1 >= var526.hei || var526.collisions[var488 + (var48 + 1) * var526.wid] & 1 != 0) {
                                            var581 = var488 >= 0 && var488 < var526.wid && var48 - 1 >= 0 && var48 - 1 < var526.hei && var526.collisions[var488 + (var48 - 1) * var526.wid] & 512 != 0;
                                        } else {
                                            var581 = true;
                                        }
                                    } else {
                                        var581 = false;
                                    }
                                } else {
                                    var581 = false;
                                }
                            }
                            if (!var581) {
                                if (aTarget2._level == null) {
                                    var583 = null;
                                } else {
                                    var583 = aTarget2._level.map;
                                }
                                var585 = cast(null, Int);
                                wid7 = var583.wid;
                                var588 = var488 + var48 * var583.wid;
                                if (var588 >= var583.fastSpots.length) {
                                    var591 = false;
                                } else {
                                    var594 = var583.fastSpots[var588];
                                    if (var594 != null) {
                                        if (var585 > 31) {
                                            var598 = var594.high;
                                        } else {
                                            var598 = var594.low;
                                        }
                                        var591 = var598 & 1 << var585 != 0;
                                    } else {
                                        var591 = false;
                                    }
                                }
                            } else {
                                var591 = true;
                            }
                            if (!var591) {
                                var371 = false;
                                break;
                            }
                            var604 = var370 - var366;
                            var370 = var604;
                            if (var604 < 0) {
                                var48 += var49;
                                var370 += var363;
                            }
                        }
                    }
                    var98 = var371;
                }
            } else {
                var608 = var105;
                var609 = var116;
                var610 = var125;
                var611 = var136;
                isPositionEmptyWithoutOneWay2 = aTarget2.isPositionEmptyWithoutOneWay;
                if (isPositionEmptyWithoutOneWay2(var105, var116) && isPositionEmptyWithoutOneWay2(var125, var136)) {
                    var615 = var136 - var116;
                    var616 = var125 - var105;
                    var618 = (var615 < 0 ? -var615 : var615);
                    var620 = (var616 < 0 ? -var616 : var616);
                    var621 = var618 > var620;
                    if (var618 > var620) {
                        var608 = var116;
                        var609 = var105;
                        var610 = var136;
                        var611 = var125;
                    }
                    if (var610 < var608) {
                        var622 = var608;
                        var608 = var610;
                        var610 = var622;
                        var623 = var609;
                        var609 = var611;
                        var611 = var623;
                    }
                    var624 = var610 - var608;
                    var625 = var611 - var609;
                    var629 = Math.floor((var611 - var609 < 0 ? -var625 : var625));
                    var633 = Math.floor(var624 / 2.0);
                    var634 = var609;
                    var635 = (var609 < var611 ? 1 : -1);
                    var636 = true;
                    if (var621) {
                        var639 = var610 + 1;
                        for (var640 in var608...var639) {
                            if (!isPositionEmptyWithoutOneWay2(var634, var640)) {
                                var636 = false;
                                break;
                            }
                            var643 = var633 - var629;
                            var633 = var643;
                            if (var643 < 0) {
                                var634 += var635;
                                var633 += var624;
                            }
                        }
                    } else {
                        var649 = var610 + 1;
                        for (var650 in var608...var649) {
                            if (!isPositionEmptyWithoutOneWay2(var650, var634)) {
                                var636 = false;
                                break;
                            }
                            var653 = var633 - var629;
                            var633 = var653;
                            if (var653 < 0) {
                                var634 += var635;
                                var633 += var624;
                            }
                        }
                    }
                    var98 = var636;
                } else {
                    var98 = false;
                }
            }
        }
        if (var98) {
            var aTarget3: Entity = this.aTarget;
            var669 = ((this.cx + this.xr) * 24.0 < (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1);
        } else {
            return false;
        }
        if (var669 != this.aTarget.dir) {
            if (!this.cd.fastCheck.exists(134217728)) {
                aTarget4 = this.aTarget;
                if (aTarget4 == null) {
                    var675 = 99999.0;
                } else {
                    if (aTarget4 == null) {
                        var677 = 99999.0;
                    } else {
                        var687 = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                        var700 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget4.cy + aTarget4.yr - 0.020833333333333332 * aTarget4.hei);
                        var677 = var687 * var687 + var700 * var700;
                    }
                    var675 = Math.sqrt(var677);
                }
            } else {
                return false;
            }
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            return var675 <= cast(this._infos.props.near, Float);
        }
        return true;
    }

    public override function behaviourAi(): Void {
        var var20: Bool;
        var var18: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var129: Bool;
        var var136: Int;
        var var147: Int;
        var var156: Int;
        var var167: Int;
        var var168: Int;
        var var36: Int;
        var var37: Int;
        var var38: Int;
        var var170: LevelMap;
        var var23: LevelMap;
        var var44: Bool;
        var var256: LevelMap;
        var var258: Int;
        var var261: Int;
        var var47: Bool;
        var var48: SpotFlags;
        var var266: Int;
        var var272: LevelMap;
        var var42: LevelMap;
        var var50: Bool;
        var var363: LevelMap;
        var var365: Int;
        var var368: Int;
        var var51: Bool;
        var var373: SpotFlags;
        var var377: Int;
        var var382: Bool;
        var var385: Int;
        var var386: Int;
        var var388: Int;
        var var390: Int;
        var var391: Bool;
        var var392: Int;
        var var393: Int;
        var var394: Int;
        var var395: Int;
        var var397: Int;
        var var401: Int;
        var var55: Int;
        var var56: Int;
        var var402: Bool;
        var var58: Int;
        var var405: LevelMap;
        var wid2: Int;
        var var424: Bool;
        var wid3: Int;
        var var438: LevelMap;
        var var64: Bool;
        var var492: LevelMap;
        var var494: Int;
        var wid4: Int;
        var var497: Int;
        var var66: Bool;
        var var502: SpotFlags;
        var var506: Int;
        var var512: Int;
        var var518: Int;
        var var521: LevelMap;
        var wid5: Int;
        var var543: Bool;
        var wid6: Int;
        var var557: LevelMap;
        var var612: Bool;
        var var614: LevelMap;
        var var616: Int;
        var wid7: Int;
        var var619: Int;
        var var622: Bool;
        var var625: SpotFlags;
        var var629: Int;
        var var635: Int;
        var var639: Int;
        var var640: Int;
        var var641: Int;
        var var642: Int;
        var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool);
        var var646: Int;
        var var647: Int;
        var var649: Int;
        var var651: Int;
        var var652: Bool;
        var var653: Int;
        var var654: Int;
        var var655: Int;
        var var656: Int;
        var var660: Int;
        var var664: Int;
        var var665: Int;
        var var666: Int;
        var var667: Bool;
        var var670: Int;
        var var674: Int;
        var var680: Int;
        var var684: Int;
        var aTarget4: Entity;
        var var709: Float;
        var var711: Float;
        var var721: Float;
        var var734: Float;
        var targetSeeMe: Bool;
        var aTarget5: Entity;
        var dir2: Int;
        var var753: Int;
        var var766: Bool;
        var cd2: tool.Cooldown;
        var var776: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cd4: tool.Cooldown;
        var get4: tool.Cooldown.CdInst;
        var cd3: tool.Cooldown;
        var var806: Float;
        var var814: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        if (this.launching) {
            return;
        }
        if (this.laurelCalling != null) {
            var laurelCalling2: en.mob.Pitcher = this.laurelCalling;
            if (laurelCalling2.life > 0 && !laurelCalling2.destroyed && this.laurelCalling.tHardy == this && this.laurelCalling.get_pf() == super.get_pf() && this.move.goto(this.laurelCalling.cx, this.laurelCalling.cy)) {
                return;
            }
            this.laurelCalling = null;
            this.finishedLaunchAt(this.cx, this.cy, false, null);
        }
        var seeTarget: Bool = this.aTarget != null && this.inDetectArea(this.aTarget) && this.aTarget.canBeDetected();
        if (seeTarget) {
            var aTarget2: Entity = this.aTarget;
            if (!Std.is(this, en.inter.Door) && !Std.is(this, en.active.EtheralDoorSocle)) {
                var20 = false;
            } else {
                if (aTarget2._level == null) {
                    var18 = null;
                } else {
                    var18 = aTarget2._level.map;
                }
                cx2 = this.cx;
                cy2 = this.cy;
                var20 = cx2 < 0 || cx2 >= var18.wid || cy2 < 0 || cy2 >= var18.hei || var18.collisions[cx2 + cy2 * var18.wid] & 1 != 0;
            }
            if (var20) {
                var129 = aTarget2.sightCheckCase(this.cx - 1, this.cy, false, null) || aTarget2.sightCheckCase(this.cx + 1, this.cy, false, null);
            } else {
                var136 = Std.int((aTarget2.cx + aTarget2.xr) * 24.0 / 24.0);
                var147 = Std.int(((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5) / 24.0);
                var156 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var167 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                if (null != null) {
                    var168 = var136;
                    var36 = var147;
                    var37 = var156;
                    var38 = var167;
                    if (aTarget2._level == null) {
                        var170 = null;
                    } else {
                        var170 = aTarget2._level.map;
                    }
                    if (var136 >= 0 && var136 < var170.wid && var147 >= 0 && var147 < var170.hei) {
                        if (var136 < 0 || var136 >= var170.wid || var147 < 0 || var147 >= var170.hei || var170.collisions[var136 + var147 * var170.wid] & 1 != 0 && var170.collisions[var136 + var147 * var170.wid] & 4 == 0) {
                            if (aTarget2._level == null) {
                                var23 = null;
                            } else {
                                var23 = aTarget2._level.map;
                            }
                            if (var136 >= 0 && var136 < var23.wid && var147 >= 0 && var147 < var23.hei) {
                                if (var23.collisions[var136 + var147 * var23.wid] & 8 != 0) {
                                    if (var136 < 0 || var136 >= var23.wid || var147 + 1 < 0 || var147 + 1 >= var23.hei || var23.collisions[var136 + (var147 + 1) * var23.wid] & 1 != 0) {
                                        var44 = var136 >= 0 && var136 < var23.wid && var147 - 1 >= 0 && var147 - 1 < var23.hei && var23.collisions[var136 + (var147 - 1) * var23.wid] & 512 != 0;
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
                            var44 = true;
                        }
                    } else {
                        if (aTarget2._level == null) {
                            var23 = null;
                        } else {
                            var23 = aTarget2._level.map;
                        }
                        if (var136 >= 0 && var136 < var23.wid && var147 >= 0 && var147 < var23.hei) {
                            if (var23.collisions[var136 + var147 * var23.wid] & 8 != 0) {
                                if (var136 < 0 || var136 >= var23.wid || var147 + 1 < 0 || var147 + 1 >= var23.hei || var23.collisions[var136 + (var147 + 1) * var23.wid] & 1 != 0) {
                                    var44 = var136 >= 0 && var136 < var23.wid && var147 - 1 >= 0 && var147 - 1 < var23.hei && var23.collisions[var136 + (var147 - 1) * var23.wid] & 512 != 0;
                                } else {
                                    var44 = true;
                                }
                            } else {
                                var44 = false;
                            }
                        } else {
                            var44 = false;
                        }
                    }
                    if (!var44) {
                        if (aTarget2._level == null) {
                            var256 = null;
                        } else {
                            var256 = aTarget2._level.map;
                        }
                        var258 = cast(null, Int);
                        var261 = var136 + var147 * var256.wid;
                        if (var261 >= var256.fastSpots.length) {
                            var47 = false;
                        } else {
                            var48 = var256.fastSpots[var261];
                            if (var48 != null) {
                                if (var258 > 31) {
                                    var266 = var48.high;
                                } else {
                                    var266 = var48.low;
                                }
                                var47 = var266 & 1 << var258 != 0;
                            } else {
                                var47 = false;
                            }
                        }
                    } else {
                        var47 = true;
                    }
                    if (var47) {
                        if (aTarget2._level == null) {
                            var272 = null;
                        } else {
                            var272 = aTarget2._level.map;
                        }
                        if (var156 >= 0 && var156 < var272.wid && var167 >= 0 && var167 < var272.hei) {
                            if (var156 < 0 || var156 >= var272.wid || var167 < 0 || var167 >= var272.hei || var272.collisions[var156 + var167 * var272.wid] & 1 != 0 && var272.collisions[var156 + var167 * var272.wid] & 4 == 0) {
                                if (aTarget2._level == null) {
                                    var42 = null;
                                } else {
                                    var42 = aTarget2._level.map;
                                }
                                if (var156 >= 0 && var156 < var42.wid && var167 >= 0 && var167 < var42.hei) {
                                    if (var42.collisions[var156 + var167 * var42.wid] & 8 != 0) {
                                        if (var156 < 0 || var156 >= var42.wid || var167 + 1 < 0 || var167 + 1 >= var42.hei || var42.collisions[var156 + (var167 + 1) * var42.wid] & 1 != 0) {
                                            var50 = var156 >= 0 && var156 < var42.wid && var167 - 1 >= 0 && var167 - 1 < var42.hei && var42.collisions[var156 + (var167 - 1) * var42.wid] & 512 != 0;
                                        } else {
                                            var50 = true;
                                        }
                                    } else {
                                        var50 = false;
                                    }
                                } else {
                                    var50 = false;
                                }
                            } else {
                                var50 = true;
                            }
                        } else {
                            if (aTarget2._level == null) {
                                var42 = null;
                            } else {
                                var42 = aTarget2._level.map;
                            }
                            if (var156 >= 0 && var156 < var42.wid && var167 >= 0 && var167 < var42.hei) {
                                if (var42.collisions[var156 + var167 * var42.wid] & 8 != 0) {
                                    if (var156 < 0 || var156 >= var42.wid || var167 + 1 < 0 || var167 + 1 >= var42.hei || var42.collisions[var156 + (var167 + 1) * var42.wid] & 1 != 0) {
                                        var50 = var156 >= 0 && var156 < var42.wid && var167 - 1 >= 0 && var167 - 1 < var42.hei && var42.collisions[var156 + (var167 - 1) * var42.wid] & 512 != 0;
                                    } else {
                                        var50 = true;
                                    }
                                } else {
                                    var50 = false;
                                }
                            } else {
                                var50 = false;
                            }
                        }
                        if (!var50) {
                            if (aTarget2._level == null) {
                                var363 = null;
                            } else {
                                var363 = aTarget2._level.map;
                            }
                            var365 = cast(null, Int);
                            var368 = var156 + var167 * var363.wid;
                            if (var368 >= var363.fastSpots.length) {
                                var51 = false;
                            } else {
                                var373 = var363.fastSpots[var368];
                                if (var373 != null) {
                                    if (var365 > 31) {
                                        var377 = var373.high;
                                    } else {
                                        var377 = var373.low;
                                    }
                                    var51 = var377 & 1 << var365 != 0;
                                } else {
                                    var51 = false;
                                }
                            }
                        } else {
                            var51 = true;
                        }
                        var382 = !var51;
                    } else {
                        var382 = true;
                    }
                    if (var382) {
                        var129 = false;
                    } else {
                        var385 = var167 - var147;
                        var386 = var156 - var136;
                        var388 = (var385 < 0 ? -var385 : var385);
                        var390 = (var386 < 0 ? -var386 : var386);
                        var391 = var388 > var390;
                        if (var388 > var390) {
                            var168 = var147;
                            var36 = var136;
                            var37 = var167;
                            var38 = var156;
                        }
                        if (var37 < var168) {
                            var392 = var168;
                            var168 = var37;
                            var37 = var392;
                            var393 = var36;
                            var36 = var38;
                            var38 = var393;
                        }
                        var394 = var37 - var168;
                        var395 = var38 - var36;
                        var397 = Math.floor((var38 - var36 < 0 ? -var395 : var395));
                        var401 = Math.floor(var394 / 2.0);
                        var55 = var36;
                        var56 = (var36 < var38 ? 1 : -1);
                        var402 = true;
                        if (var391) {
                            var58 = var37 + 1;
                            for (var403 in var168...var58) {
                                if (aTarget2._level == null) {
                                    var405 = null;
                                } else {
                                    var405 = aTarget2._level.map;
                                }
                                if (var55 >= 0 && var55 < var405.wid && var403 >= 0 && var403 < var405.hei) {
                                    if (var55 >= 0 && var55 < var405.wid && var403 >= 0 && var403 < var405.hei) {
                                        wid2 = var405.wid;
                                        var424 = var405.collisions[var55 + var403 * var405.wid] & 1 != 0;
                                    } else {
                                        var424 = true;
                                    }
                                    if (var424) {
                                        wid3 = var405.wid;
                                        if (var405.collisions[var55 + var403 * var405.wid] & 4 == 0) {
                                            if (aTarget2._level == null) {
                                                var438 = null;
                                            } else {
                                                var438 = aTarget2._level.map;
                                            }
                                            if (var55 >= 0 && var55 < var438.wid && var403 >= 0 && var403 < var438.hei) {
                                                if (var438.collisions[var55 + var403 * var438.wid] & 8 != 0) {
                                                    if (var55 < 0 || var55 >= var438.wid || var403 + 1 < 0 || var403 + 1 >= var438.hei || var438.collisions[var55 + (var403 + 1) * var438.wid] & 1 != 0) {
                                                        var64 = var55 >= 0 && var55 < var438.wid && var403 - 1 >= 0 && var403 - 1 < var438.hei && var438.collisions[var55 + (var403 - 1) * var438.wid] & 512 != 0;
                                                    } else {
                                                        var64 = true;
                                                    }
                                                } else {
                                                    var64 = false;
                                                }
                                            } else {
                                                var64 = false;
                                            }
                                        } else {
                                            var64 = true;
                                        }
                                    } else {
                                        var64 = true;
                                    }
                                } else {
                                    if (aTarget2._level == null) {
                                        var438 = null;
                                    } else {
                                        var438 = aTarget2._level.map;
                                    }
                                    if (var55 >= 0 && var55 < var438.wid && var403 >= 0 && var403 < var438.hei) {
                                        if (var438.collisions[var55 + var403 * var438.wid] & 8 != 0) {
                                            if (var55 < 0 || var55 >= var438.wid || var403 + 1 < 0 || var403 + 1 >= var438.hei || var438.collisions[var55 + (var403 + 1) * var438.wid] & 1 != 0) {
                                                var64 = var55 >= 0 && var55 < var438.wid && var403 - 1 >= 0 && var403 - 1 < var438.hei && var438.collisions[var55 + (var403 - 1) * var438.wid] & 512 != 0;
                                            } else {
                                                var64 = true;
                                            }
                                        } else {
                                            var64 = false;
                                        }
                                    } else {
                                        var64 = false;
                                    }
                                }
                                if (!var64) {
                                    if (aTarget2._level == null) {
                                        var492 = null;
                                    } else {
                                        var492 = aTarget2._level.map;
                                    }
                                    var494 = cast(null, Int);
                                    wid4 = var492.wid;
                                    var497 = var55 + var403 * var492.wid;
                                    if (var497 >= var492.fastSpots.length) {
                                        var66 = false;
                                    } else {
                                        var502 = var492.fastSpots[var497];
                                        if (var502 != null) {
                                            if (var494 > 31) {
                                                var506 = var502.high;
                                            } else {
                                                var506 = var502.low;
                                            }
                                            var66 = var506 & 1 << var494 != 0;
                                        } else {
                                            var66 = false;
                                        }
                                    }
                                } else {
                                    var66 = true;
                                }
                                if (!var66) {
                                    var402 = false;
                                    break;
                                }
                                var512 = var401 - var397;
                                var401 = var512;
                                if (var512 < 0) {
                                    var55 += var56;
                                    var401 += var394;
                                }
                            }
                        } else {
                            var518 = var37 + 1;
                            for (var519 in var168...var518) {
                                if (aTarget2._level == null) {
                                    var521 = null;
                                } else {
                                    var521 = aTarget2._level.map;
                                }
                                if (var519 >= 0 && var519 < var521.wid && var55 >= 0 && var55 < var521.hei) {
                                    if (var519 >= 0 && var519 < var521.wid && var55 >= 0 && var55 < var521.hei) {
                                        wid5 = var521.wid;
                                        var543 = var521.collisions[var519 + var55 * var521.wid] & 1 != 0;
                                    } else {
                                        var543 = true;
                                    }
                                    if (var543) {
                                        wid6 = var521.wid;
                                        if (var521.collisions[var519 + var55 * var521.wid] & 4 == 0) {
                                            if (aTarget2._level == null) {
                                                var557 = null;
                                            } else {
                                                var557 = aTarget2._level.map;
                                            }
                                            if (var519 >= 0 && var519 < var557.wid && var55 >= 0 && var55 < var557.hei) {
                                                if (var557.collisions[var519 + var55 * var557.wid] & 8 != 0) {
                                                    if (var519 < 0 || var519 >= var557.wid || var55 + 1 < 0 || var55 + 1 >= var557.hei || var557.collisions[var519 + (var55 + 1) * var557.wid] & 1 != 0) {
                                                        var612 = var519 >= 0 && var519 < var557.wid && var55 - 1 >= 0 && var55 - 1 < var557.hei && var557.collisions[var519 + (var55 - 1) * var557.wid] & 512 != 0;
                                                    } else {
                                                        var612 = true;
                                                    }
                                                } else {
                                                    var612 = false;
                                                }
                                            } else {
                                                var612 = false;
                                            }
                                        } else {
                                            var612 = true;
                                        }
                                    } else {
                                        var612 = true;
                                    }
                                } else {
                                    if (aTarget2._level == null) {
                                        var557 = null;
                                    } else {
                                        var557 = aTarget2._level.map;
                                    }
                                    if (var519 >= 0 && var519 < var557.wid && var55 >= 0 && var55 < var557.hei) {
                                        if (var557.collisions[var519 + var55 * var557.wid] & 8 != 0) {
                                            if (var519 < 0 || var519 >= var557.wid || var55 + 1 < 0 || var55 + 1 >= var557.hei || var557.collisions[var519 + (var55 + 1) * var557.wid] & 1 != 0) {
                                                var612 = var519 >= 0 && var519 < var557.wid && var55 - 1 >= 0 && var55 - 1 < var557.hei && var557.collisions[var519 + (var55 - 1) * var557.wid] & 512 != 0;
                                            } else {
                                                var612 = true;
                                            }
                                        } else {
                                            var612 = false;
                                        }
                                    } else {
                                        var612 = false;
                                    }
                                }
                                if (!var612) {
                                    if (aTarget2._level == null) {
                                        var614 = null;
                                    } else {
                                        var614 = aTarget2._level.map;
                                    }
                                    var616 = cast(null, Int);
                                    wid7 = var614.wid;
                                    var619 = var519 + var55 * var614.wid;
                                    if (var619 >= var614.fastSpots.length) {
                                        var622 = false;
                                    } else {
                                        var625 = var614.fastSpots[var619];
                                        if (var625 != null) {
                                            if (var616 > 31) {
                                                var629 = var625.high;
                                            } else {
                                                var629 = var625.low;
                                            }
                                            var622 = var629 & 1 << var616 != 0;
                                        } else {
                                            var622 = false;
                                        }
                                    }
                                } else {
                                    var622 = true;
                                }
                                if (!var622) {
                                    var402 = false;
                                    break;
                                }
                                var635 = var401 - var397;
                                var401 = var635;
                                if (var635 < 0) {
                                    var55 += var56;
                                    var401 += var394;
                                }
                            }
                        }
                        var129 = var402;
                    }
                } else {
                    var639 = var136;
                    var640 = var147;
                    var641 = var156;
                    var642 = var167;
                    isPositionEmptyWithoutOneWay2 = aTarget2.isPositionEmptyWithoutOneWay;
                    if (isPositionEmptyWithoutOneWay2(var136, var147) && isPositionEmptyWithoutOneWay2(var156, var167)) {
                        var646 = var167 - var147;
                        var647 = var156 - var136;
                        var649 = (var646 < 0 ? -var646 : var646);
                        var651 = (var647 < 0 ? -var647 : var647);
                        var652 = var649 > var651;
                        if (var649 > var651) {
                            var639 = var147;
                            var640 = var136;
                            var641 = var167;
                            var642 = var156;
                        }
                        if (var641 < var639) {
                            var653 = var639;
                            var639 = var641;
                            var641 = var653;
                            var654 = var640;
                            var640 = var642;
                            var642 = var654;
                        }
                        var655 = var641 - var639;
                        var656 = var642 - var640;
                        var660 = Math.floor((var642 - var640 < 0 ? -var656 : var656));
                        var664 = Math.floor(var655 / 2.0);
                        var665 = var640;
                        var666 = (var640 < var642 ? 1 : -1);
                        var667 = true;
                        if (var652) {
                            var670 = var641 + 1;
                            for (var671 in var639...var670) {
                                if (!isPositionEmptyWithoutOneWay2(var665, var671)) {
                                    var667 = false;
                                    break;
                                }
                                var674 = var664 - var660;
                                var664 = var674;
                                if (var674 < 0) {
                                    var665 += var666;
                                    var664 += var655;
                                }
                            }
                        } else {
                            var680 = var641 + 1;
                            for (var681 in var639...var680) {
                                if (!isPositionEmptyWithoutOneWay2(var681, var665)) {
                                    var667 = false;
                                    break;
                                }
                                var684 = var664 - var660;
                                var664 = var684;
                                if (var684 < 0) {
                                    var665 += var666;
                                    var664 += var655;
                                }
                            }
                        }
                        var129 = var667;
                    } else {
                        var129 = false;
                    }
                }
            }
        } else {
            var129 = false;
        }
        if (var129) {
            var aTarget3: Entity = this.aTarget;
            if (((this.cx + this.xr) * 24.0 < (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1) != this.aTarget.dir) {
                if (!this.cd.fastCheck.exists(134217728)) {
                    aTarget4 = this.aTarget;
                    if (aTarget4 == null) {
                        var709 = 99999.0;
                    } else {
                        if (aTarget4 == null) {
                            var711 = 99999.0;
                        } else {
                            var721 = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                            var734 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget4.cy + aTarget4.yr - 0.020833333333333332 * aTarget4.hei);
                            var711 = var721 * var721 + var734 * var734;
                        }
                        var709 = Math.sqrt(var711);
                    }
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    targetSeeMe = var709 <= cast(this._infos.props.near, Float);
                } else {
                    targetSeeMe = false;
                }
            } else {
                targetSeeMe = true;
            }
        } else {
            targetSeeMe = false;
        }
        if (this.cd.fastCheck.exists(134217728)) {
            if (seeTarget) {
                aTarget5 = this.aTarget;
                dir2 = this.dir;
                if (aTarget5 == null) {
                    var753 = this.dir;
                } else {
                    var753 = ((aTarget5.cx + aTarget5.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                var766 = dir2 == var753;
            } else {
                var766 = false;
            }
            if (var766) {
                cd2 = this.cd;
                var776 = Math.ffloor(cast(this.chargingSkillInf.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(134217728);
                if (get2 == null || var776 >= get2.frames || !false) {
                    if (var776 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var776;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(134217728, var776);
                            cd2.fastCheck.set(134217728, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
            }
        } else {
            if (!this.cd.fastCheck.exists(203423744) && !this.fromBoss) {
                super.behaviourAi();
            } else {
                if (seeTarget && targetSeeMe) {
                    if (this.cd.fastCheck.exists(2065694720)) {
                        cd4 = this.cd;
                        get4 = cd4.fastCheck.get(2065694720);
                        if (get4 != null) {
                            cd4.cdList.remove(get4);
                            get4.frames = 0.0;
                            cd4.fastCheck.remove(get4.k);
                        }
                    }
                } else {
                    cd3 = this.cd;
                    var806 = cast(this.hidingSkillInf.props.duration, Float) * this.cd.baseFps;
                    if (!cd3.fastCheck.exists(2065694720)) {
                        var814 = Math.ffloor(var806 * 1000.0) / 1000.0;
                        get3 = cd3.fastCheck.get(2065694720);
                        if (get3 == null || var814 >= get3.frames || !false) {
                            if (var814 <= 0.0 && get3 != null) {
                                if (get3 != null) {
                                    cd3.cdList.remove(get3);
                                    get3.frames = 0.0;
                                    cd3.fastCheck.remove(get3.k);
                                }
                            } else {
                                if (get3 != null) {
                                    get3.frames = var814;
                                } else {
                                    cdInst2 = new tool.Cooldown.CdInst(2065694720, var814);
                                    cd3.fastCheck.set(2065694720, cdInst2);
                                    cd3.cdList.push(cdInst2);
                                }
                            }
                        }
                    }
                }
                if (this.aTarget != null) {
                    super.lookAtDelayed(this.aTarget);
                }
            }
        }
    }

    public override function getMoveSpeedMul(): Float {
        var var2: Null<Float>;
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        if (!this.cd.fastCheck.exists(203423744) && (this.spr.groupName == null || this.spr.groupName.length < 7 || this.spr.groupName.substr(0, 6) != "shield")) {
            if (this.cd.fastCheck.exists(134217728)) {
                var2 = this.chargingSkillInf.props.speed;
            } else {
                if (this.laurelCalling != null) {
                    var2 = this.gotoLaurelSkillInf.props.speed;
                } else {
                    var2 = cast 1;
                }
            }
        } else {
            var2 = cast 0;
        }
        return moveSpeedMul * cast(var2, Float);
    }

    public override function canBeRevealedBy(h: en.Hero): Bool {
        return false;
    }

    public function startHiding(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var24: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(203423744);
        if (get2 == null || var24 >= get2.frames || !false) {
            if (var24 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var24;
                } else {
                    cdInst = new tool.Cooldown.CdInst(203423744, var24);
                    cd2.fastCheck.set(203423744, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.spr.get_anim().stopWithStateAnims();
        this.setAffectS(96, 99999.0, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), null);
        this.setAffectS(97, 99999.0, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), null);
        this.bumpResistance = 99999.0;
    }

    public function stopHiding(): Void {
        if (this.life <= 0 || this.destroyed) {
            return;
        }
        this.hidingSkill.interrupt();
        if (this.cd.fastCheck.exists(203423744)) {
            super.lockAiS(this.hidingSkillInf.lockAiAfter);
        }
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(203423744);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        super.removeAllAffects(96);
        super.removeAllAffects(97);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        this.bumpResistance = cast(this._infos.props.bumpResistance, Float);
        this.hidingSkill.startCooldown(null);
    }

    public function stopCharging(fromWall: Bool = false): Void {
        var cdInst: tool.Cooldown.CdInst;
        if (this.life <= 0 || this.destroyed) {
            return;
        }
        if (this.cd.fastCheck.exists(134217728)) {
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0 + this.dir * 0 * 5, (this.cy + this.yr) * 24.0, this.dir);
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0 + this.dir * 5, (this.cy + this.yr) * 24.0, this.dir);
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0 + this.dir * 2 * 5, (this.cy + this.yr) * 24.0, this.dir);
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0 + this.dir * 3 * 5, (this.cy + this.yr) * 24.0, this.dir);
        }
        if (this.cd.fastCheck.exists(134217728)) {
            super.lockAiS(this.chargingSkillInf.lockAiAfter);
            var cd2: tool.Cooldown = this.cd;
            var var119: Float = Math.ffloor(this.chargingSkillInf.lockAiAfter * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(780140544);
            if (get2 == null || var119 >= get2.frames || !false) {
                if (var119 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var119;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(780140544, var119);
                        cd2.fastCheck.set(780140544, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        if (this.fromBoss && fromWall) {
            this.bumpIntoTheAir();
        }
        var cd3: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(134217728);
        if (get3 != null) {
            cd3.cdList.remove(get3);
            get3.frames = 0.0;
            cd3.fastCheck.remove(get3.k);
        }
        this.chargingSkill.interrupt();
        this.chargingSkill.startCooldown(null);
        this.hidingSkill.startCooldown(null);
    }

    public function bumpIntoTheAir(): Void {
        var cdInst: tool.Cooldown.CdInst;
        this.chargingSkill.interrupt();
        var cd2: tool.Cooldown = this.cd;
        var var20: Float = Math.ffloor(1.2 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(782237696);
        if (get2 == null || var20 >= get2.frames || !false) {
            if (var20 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var20;
                } else {
                    cdInst = new tool.Cooldown.CdInst(782237696, var20);
                    cd2.fastCheck.set(782237696, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        super.bump(-0.9 * this.chargingDir, -0.9, null);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "charging" && !(0.0 < this.chargingSkill.chargeF)) {
            this.stopCharging();
        } else {
            if (k == "cancelHide") {
                this.stopHiding();
            }
        }
    }

    public override function canApplyRepelling(): Bool {
        if (!this.cd.fastCheck.exists(134217728) && !this.launching) {
            return super.canApplyRepelling();
        }
        return false;
    }

    public function laurelCalled(l: en.mob.Pitcher): Void {
        var var2: Int;
        if (l == null) {
            var2 = this.dir;
        } else {
            var2 = ((l.cx + l.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var var25: Int = (var2 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var25) {
            this.onDirChange(var25);
        }
        this.dir = var25;
        this._level.fx.wakeUp(this);
        this.hidingSkill.interrupt();
        this.chargingSkill.interrupt();
        this.stopCharging();
        this.stopHiding();
        this.laurelCalling = l;
        super.queueAttack(this.gotoLaurelSkill, false, null);
    }

    public function prepareForLaunch(): Void {
        super.hide(0.0);
        this.inHand = true;
        var lifeBar2: LifeBar = this.lifeBar;
        lifeBar2.visible = false;
        lifeBar2.outline.visible = lifeBar2.lastMax.visible = lifeBar2.bar.visible = lifeBar2.bg.visible = lifeBar2.visible;
        for (var22 in lifeBar2.lines) {
            var22.visible = lifeBar2.visible;
        }
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(203423744);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        super.removeAllAffects(23);
        super.removeAllAffects(96);
        super.removeAllAffects(97);
        this.setAffectS(5, 99999.0, 0.0, null);
    }

    public function startLaunch(): Void {
        this.launching = true;
    }

    public function finishedLaunchAt(cx: Int, cy: Int, succesful: Bool, target: Entity): Void {
        var var44: Int;
        var cdInst: tool.Cooldown.CdInst;
        if (this.life <= 0 || this.destroyed || !this.launching && !this.inHand) {
            return;
        }
        super.setPosCase(cx, cy, null, null);
        this.launching = false;
        this.inHand = false;
        this.laurelCalling = null;
        this.hidden = false;
        super.enableRepelling();
        this.visible = true;
        if (this.lifeBar != null) {
            var lifeBar2: LifeBar = this.lifeBar;
            lifeBar2.visible = false;
            lifeBar2.outline.visible = lifeBar2.lastMax.visible = lifeBar2.bar.visible = lifeBar2.bg.visible = lifeBar2.visible;
            for (var41 in lifeBar2.lines) {
                var41.visible = lifeBar2.visible;
            }
        }
        super.removeAllAffects(5);
        if (target != null) {
            if (target == null) {
                var44 = this.dir;
            } else {
                var44 = ((target.cx + target.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var var55: Int = (var44 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var55) {
                this.onDirChange(var55);
            }
            this.dir = var55;
        }
        if (succesful) {
            this.landExplosion();
            var cd2: tool.Cooldown = this.cd;
            var var65: Float = Math.ffloor(2.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1493172224);
            if (get2 == null || var65 >= get2.frames || !false) {
                if (var65 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var65;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1493172224, var65);
                        cd2.fastCheck.set(1493172224, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public function landExplosion(): Void {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var59: Float;
        var var61: Float;
        var var69: Float;
        var var82: Float;
        var var92: Float;
        var var94: Float;
        var var103: Float;
        var var118: Float;
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("landExplosion");
        var r: Float = inf.radius;
        this._level.fx.minorDeflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, r * 24.0, 16711680, null);
        this._level.viewport.shakeS(0.15, 0.25, 0.25);
        this.landExplosionSkill.playChargeSfx(null, null, false, 0.0, null);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        if (this._team == null) {
            e = null;
        } else {
            var var55: tool.Team = this._team;
            e = var55.opponentsIterator.reset(var55);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (e1 == null) {
                var59 = 99999.0;
            } else {
                if (e1 == null) {
                    var61 = 99999.0;
                } else {
                    var69 = this.cx + this.xr - (e1.cx + e1.xr);
                    var82 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e1.cy + e1.yr - 0.020833333333333332 * e1.hei);
                    var61 = var69 * var69 + var82 * var82;
                }
                var59 = Math.sqrt(var61);
            }
            if (r >= var59) {
                tool.atk.AttackUtils.hit(a, e1);
            }
        }
        for (entity in this._level.listCurrentQuadElements) {
            if (entity == null) {
                var92 = 99999.0;
            } else {
                if (entity == null) {
                    var94 = 99999.0;
                } else {
                    var103 = this.cx + this.xr - (entity.cx + entity.xr);
                    var118 = this.cy + this.yr - 0.020833333333333332 * this.hei - (entity.cy + entity.yr - 0.020833333333333332 * entity.hei);
                    var94 = var103 * var103 + var118 * var118;
                }
                var92 = Math.sqrt(var94);
            }
            if (var92 < inf.radius) {
                tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, entity);
            }
        }
        if (this.fromBoss) {
            super.kill();
        }
    }

    public override function fixedUpdate(): Void {
        var dir2: Int;
        var var45: Float;
        var var49: Float;
        var var51: Int;
        var pf: Platform;
        var var58: Float;
        var var19: Bool;
        var pf2: Platform;
        var lMap2: LevelMap;
        var var66: Int;
        var walkY2: Int;
        var lMap3: LevelMap;
        var var84: Int;
        var var87: Int;
        var var102: Bool;
        var lMap4: LevelMap;
        var var110: Int;
        var walkY3: Int;
        var lMap5: LevelMap;
        var var136: Int;
        var var139: Int;
        var map2: LevelMap;
        var var163: Int;
        var cy2: Int;
        var var29: Bool;
        if (this.cd.fastCheck.exists(134217728)) {
            var var32: Int = (this.chargingDir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var32) {
                this.onDirChange(var32);
            }
            this.dir = var32;
            if (!this.cd.fastCheck.exists(782237696)) {
                this.dx += this.chargingDir * cast(this.chargingSkillInf.props.speed, Float);
            }
            if (super.get_pf() != null) {
                dir2 = this.dir;
                if (super.get_pf() == null) {
                    var45 = 0.0;
                } else {
                    var49 = this.cx + this.xr;
                    if (dir2 == -1) {
                        var51 = super.get_pf().left;
                    } else {
                        pf = super.get_pf();
                        var51 = pf.left + pf.wid - 1 + 1;
                    }
                    var58 = var49 - var51;
                    var45 = (var58 < 0.0 ? -var58 : var58);
                }
                var19 = var45 <= 1.5;
            } else {
                var19 = false;
            }
            if (var19) {
                pf2 = super.get_pf();
                if (this.dir == -1) {
                    lMap2 = pf2.lMap;
                    var66 = pf2.left - 1;
                    walkY2 = pf2.walkY;
                    if (!(var66 < 0 || var66 >= lMap2.wid || walkY2 < 0 || walkY2 >= lMap2.hei || lMap2.collisions[var66 + walkY2 * lMap2.wid] & 1 != 0)) {
                        lMap3 = pf2.lMap;
                        var84 = pf2.left - 1;
                        var87 = pf2.walkY + 1;
                        var102 = !(var84 < 0 || var84 >= lMap3.wid || var87 < 0 || var87 >= lMap3.hei || lMap3.collisions[var84 + var87 * lMap3.wid] & 1 != 0);
                    } else {
                        var102 = false;
                    }
                } else {
                    lMap4 = pf2.lMap;
                    var110 = pf2.left + pf2.wid - 1 + 1;
                    walkY3 = pf2.walkY;
                    if (!(var110 < 0 || var110 >= lMap4.wid || walkY3 < 0 || walkY3 >= lMap4.hei || lMap4.collisions[var110 + walkY3 * lMap4.wid] & 1 != 0)) {
                        lMap5 = pf2.lMap;
                        var136 = pf2.left + pf2.wid - 1 + 1;
                        var139 = pf2.walkY + 1;
                        var102 = !(var136 < 0 || var136 >= lMap5.wid || var139 < 0 || var139 >= lMap5.hei || lMap5.collisions[var136 + var139 * lMap5.wid] & 1 != 0);
                    } else {
                        var102 = false;
                    }
                }
            } else {
                var102 = false;
            }
            if (!var102) {
                map2 = this._level.map;
                var163 = this.cx + this.dir * (this.fromBoss ? 2 : 1);
                cy2 = this.cy;
                var29 = var163 < 0 || var163 >= map2.wid || cy2 < 0 || cy2 >= map2.hei || map2.collisions[var163 + cy2 * map2.wid] & 1 != 0;
            } else {
                var29 = true;
            }
            if (var29) {
                this.stopCharging(this.fromBoss);
            }
        }
        super.fixedUpdate();
    }

    public override function postUpdate(): Void {
        var var6: String;
        var var18: Bool;
        var var35: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var53: Bool;
        if (this.launching) {
            return;
        }
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            var6 = anim.stack[0].group;
        } else {
            var6 = null;
        }
        if (var6 == "charge") {
            var cd2: tool.Cooldown = this.cd;
            var var30: Float = 0.1 * this.cd.baseFps;
            if (cd2.fastCheck.exists(987758592)) {
                var18 = true;
            } else {
                var35 = Math.ffloor(var30 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(987758592);
                if (get2 == null || var35 >= get2.frames || !false) {
                    if (var35 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var35;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(987758592, var35);
                            cd2.fastCheck.set(987758592, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var18 = false;
            }
            var53 = !var18;
        } else {
            var53 = false;
        }
        if (var53) {
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, -this.dir);
        }
        super.postUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.ThrowableMushroom.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.ThrowableMushroom.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.oneChargeYet = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
